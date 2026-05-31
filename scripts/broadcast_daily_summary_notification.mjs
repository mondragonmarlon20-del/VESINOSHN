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
const fecha = readArgValue(args, '--fecha');
const title = readArgValue(args, '--title') || 'Resumen diario disponible';
const body =
  readArgValue(args, '--body') ||
  'Ya esta listo tu resumen diario de la colonia. Abre VecinoHN para revisarlo.';
const prioridad = readArgValue(args, '--priority') || 'normal';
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
  console.log(`Fecha: ${fecha || '(hoy)'}`);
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
      tipo: 'resumen_diario',
      titulo: title,
      cuerpo: body,
      prioridad,
      leida: false,
      created_at: FieldValue.serverTimestamp(),
      colonia_id: coloniaId,
      ...(fecha ? { fecha } : {}),
    });
  }
  await batch.commit();
  console.log(`Notificaciones in-app creadas: ${recipients.length}`);

  if (sendFcm) {
    const tokens = recipients.flatMap((recipient) => recipient.pushTokens);
    if (tokens.length === 0) {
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
          tipo: 'resumen_diario',
          colonia_id: coloniaId,
          ...(fecha ? { fecha } : {}),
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
  console.log(`Uso:\n  npm run summary:push -- --colonia-id <colonia_id> [--fecha YYYY-MM-DD] [--title "Texto"] [--body "Texto"] [--send-fcm] [--dry-run]\n\nVariables opcionales:\n  FIREBASE_PROJECT_ID=vecinohn-hn\n  GOOGLE_APPLICATION_CREDENTIALS=C:\\ruta\\service-account.json\n\nNotas:\n  - Crea documentos tipo resumen_diario en notifications para todos los usuarios de la colonia indicada.\n  - Con --send-fcm tambien envia push real usando los push_tokens guardados.\n  - Usa --dry-run para validar parametros sin escribir datos ni consultar Firebase.`);
}

function handleError(error) {
  const message = error instanceof Error ? error.message : String(error);

  if (message.includes('Could not load the default credentials')) {
    console.error('No se pudieron cargar credenciales administrativas de Google Cloud/Firebase.');
    console.error('Define GOOGLE_APPLICATION_CREDENTIALS con una service account JSON antes de ejecutar este script.');
    console.error('Ejemplo:');
    console.error('$env:GOOGLE_APPLICATION_CREDENTIALS="C:\\ruta\\service-account.json"');
    console.error('npm run summary:push -- --colonia-id bo_el_centro --send-fcm');
    process.exit(1);
  }

  console.error('No se pudo emitir el resumen diario.');
  console.error(message);
  process.exit(1);
}
