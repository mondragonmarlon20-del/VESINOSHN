import process from 'node:process';
import { readFile } from 'node:fs/promises';
import { initializeApp, applicationDefault, cert, getApps } from 'firebase-admin/app';
import { FieldValue, getFirestore } from 'firebase-admin/firestore';
import { getMessaging } from 'firebase-admin/messaging';

const args = process.argv.slice(2);
if (args.includes('--help') || args.includes('-h')) {
  printHelp();
  process.exit(0);
}

const coloniaId = readArgValue(args, '--colonia-id');
const title = readArgValue(args, '--title') || 'Alerta critica en tu colonia';
const body =
  readArgValue(args, '--body') ||
  'Hay una alerta reciente en tu zona. Revisa el feed para ver el detalle.';
const type = readArgValue(args, '--type') || 'alerta_critica_confirmada';
const prioridad = readArgValue(args, '--priority') || 'alta';
const postId = readArgValue(args, '--post-id');
const sendFcm = args.includes('--send-fcm');
const dryRun = args.includes('--dry-run');
const projectId = process.env.FIREBASE_PROJECT_ID || 'vecinohn-hn';
const serviceAccountPath = process.env.GOOGLE_APPLICATION_CREDENTIALS || process.env.FIREBASE_SERVICE_ACCOUNT;

if (!coloniaId) {
  console.error('Falta --colonia-id.');
  printHelp();
  process.exit(1);
}

if (dryRun) {
  console.log('Dry run activo. No se consultara Firestore ni se enviaran pushes.');
  console.log(`Proyecto: ${projectId}`);
  console.log(`Colonia objetivo: ${coloniaId}`);
  console.log(`Tipo: ${type}`);
  console.log(`Prioridad: ${prioridad}`);
  console.log(`Incluye FCM real: ${sendFcm ? 'si (simulado)' : 'no'}`);
  process.exit(0);
}

try {
  const serviceAccount = serviceAccountPath
    ? JSON.parse(await readFile(serviceAccountPath, 'utf8'))
    : null;
  const app = getApps()[0] ?? initializeAdminApp(serviceAccount, projectId);
  const db = getFirestore(app);
  const messaging = getMessaging(app);

  const usersSnapshot = await db.collection('users').where('colonia_id', '==', coloniaId).get();
  if (usersSnapshot.empty) {
    console.log(`No se encontraron usuarios para la colonia ${coloniaId}.`);
    process.exit(0);
  }

  const recipients = usersSnapshot.docs.map((doc) => ({
    uid: doc.id,
    pushTokens: normalizeTokens(doc.data().push_tokens),
  }));

  console.log(`Colonia objetivo: ${coloniaId}`);
  console.log(`Usuarios encontrados: ${recipients.length}`);

  const batch = db.batch();
  for (const recipient of recipients) {
    const docRef = db.collection('notifications').doc();
    batch.set(docRef, {
      uid: recipient.uid,
      tipo: type,
      titulo: title,
      cuerpo: body,
      prioridad,
      leida: false,
      created_at: FieldValue.serverTimestamp(),
      ...(postId ? { post_id: postId } : {}),
      colonia_id: coloniaId,
    });
  }
  await batch.commit();

  console.log(`Notificaciones in-app creadas: ${recipients.length}`);

  if (sendFcm) {
    const tokens = recipients.flatMap((recipient) => recipient.pushTokens);
    if (tokens.length == 0) {
      console.log('No hay push_tokens para enviar FCM.');
      process.exit(0);
    }

    const chunks = chunk(tokens, 500);
    let sentCount = 0;
    for (const tokenChunk of chunks) {
      const response = await messaging.sendEachForMulticast({
        tokens: tokenChunk,
        notification: {
          title,
          body,
        },
        data: {
          tipo: type,
          ...(postId ? { post_id: postId } : {}),
          colonia_id: coloniaId,
        },
      });
      sentCount += response.successCount;
    }

    console.log(`Push FCM enviados: ${sentCount}`);
  }
} catch (error) {
  handleError(error);
}

function initializeAdminApp(serviceAccount, projectId) {
  if (serviceAccount) {
    return initializeApp({
      credential: cert(serviceAccount),
      projectId,
    });
  }

  return initializeApp({
    credential: applicationDefault(),
    projectId,
  });
}

function readArgValue(args, name) {
  const index = args.indexOf(name);
  if (index < 0 || index === args.length - 1) {
    return null;
  }

  return args[index + 1];
}

function normalizeTokens(rawTokens) {
  if (!Array.isArray(rawTokens)) {
    return [];
  }

  return rawTokens
    .filter((value) => typeof value === 'string')
    .map((value) => value.trim())
    .filter(Boolean);
}

function chunk(items, size) {
  const result = [];
  for (let index = 0; index < items.length; index += size) {
    result.push(items.slice(index, index + size));
  }
  return result;
}

function printHelp() {
  console.log(`Uso:\n  npm run alert:push -- --colonia-id <colonia_id> [--post-id <post_id>] [--title "Texto"] [--body "Texto"] [--type alerta_critica_confirmada] [--send-fcm] [--dry-run]\n\nVariables opcionales:\n  FIREBASE_PROJECT_ID=vecinohn-hn\n  GOOGLE_APPLICATION_CREDENTIALS=C:\\ruta\\service-account.json\n\nNotas:\n  - Crea documentos en notifications para todos los usuarios de la colonia indicada.\n  - Con --send-fcm tambien envia push real usando los push_tokens guardados.\n  - El payload usa tipo/post_id para abrir la app con push_open.\n  - Usa --dry-run para validar parametros sin escribir datos ni consultar Firebase.`);
}

function handleError(error) {
  const message = error instanceof Error ? error.message : String(error);

  if (message.includes('Could not load the default credentials')) {
    console.error('No se pudieron cargar credenciales administrativas de Google Cloud/Firebase.');
    console.error('Define GOOGLE_APPLICATION_CREDENTIALS con una service account JSON antes de ejecutar este script.');
    console.error('Ejemplo:');
    console.error('$env:GOOGLE_APPLICATION_CREDENTIALS="C:\\ruta\\service-account.json"');
    console.error('npm run alert:push -- --colonia-id bo_el_centro --post-id <post_id> --send-fcm');
    process.exit(1);
  }

  console.error('No se pudo emitir la alerta critica.');
  console.error(message);
  process.exit(1);
}
