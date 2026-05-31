import process from 'node:process';
import { readFile } from 'node:fs/promises';
import { initializeApp, applicationDefault, cert, getApps } from 'firebase-admin/app';
import { FieldValue, getFirestore } from 'firebase-admin/firestore';

const args = process.argv.slice(2);
const wantsHelp = args.includes('--help') || args.includes('-h');

if (wantsHelp) {
  printHelp();
  process.exit(0);
}

const uid = readArgValue(args, '--uid');
const title = readArgValue(args, '--title') || 'Notificacion de prueba';
const body =
  readArgValue(args, '--body') ||
  'Esta notificacion fue creada desde un script admin para validar el centro de notificaciones.';
const tipo = readArgValue(args, '--type') || 'moderacion';
const prioridad = readArgValue(args, '--priority') || 'normal';
const postId = readArgValue(args, '--post-id');
const coloniaId = readArgValue(args, '--colonia-id');
const dryRun = args.includes('--dry-run');
const projectId = process.env.FIREBASE_PROJECT_ID || 'vecinohn-hn';
const serviceAccountPath = process.env.GOOGLE_APPLICATION_CREDENTIALS || process.env.FIREBASE_SERVICE_ACCOUNT;

if (!uid && !dryRun) {
  console.error('Falta --uid.');
  printHelp();
  process.exit(1);
}

if (dryRun) {
  console.log('Dry run activo para notification:test. No se creara ningun documento.');
  console.log(`Proyecto: ${projectId}`);
  console.log(`uid objetivo: ${uid || '(no especificado)'}`);
  process.exit(0);
}

try {
  const serviceAccount = serviceAccountPath
    ? JSON.parse(await readFile(serviceAccountPath, 'utf8'))
    : null;
  const app = getApps()[0] ?? initializeAdminApp(serviceAccount, projectId);
  const db = getFirestore(app);

  const notification = {
    uid,
    tipo,
    titulo: title,
    cuerpo: body,
    prioridad,
    leida: false,
    created_at: FieldValue.serverTimestamp(),
  };

  if (postId) {
    notification.post_id = postId;
  }

  if (coloniaId) {
    notification.colonia_id = coloniaId;
  }

  const docRef = await db.collection('notifications').add(notification);

  console.log(`Notificacion creada para ${uid} en ${projectId}.`);
  console.log(`Doc ID: ${docRef.id}`);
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

function printHelp() {
  console.log(`Uso:\n  npm run notification:test -- --uid <firebase_uid> [--title \"Texto\"] [--body \"Texto\"] [--type moderacion] [--dry-run]\n\nVariables opcionales:\n  FIREBASE_PROJECT_ID=vecinohn-hn\n  GOOGLE_APPLICATION_CREDENTIALS=C:\\ruta\\service-account.json\n\nNotas:\n  - Usa firebase-admin y no depende de reglas cliente.\n  - Si no hay service account, intenta Application Default Credentials.\n  - Crea la notificacion como no leida para que aparezca en el badge del feed.\n  - Con --dry-run valida parametros sin escribir en Firestore.`);
}

function handleError(error) {
  const message = error instanceof Error ? error.message : String(error);

  if (message.includes('Could not load the default credentials')) {
    console.error('No se pudieron cargar credenciales administrativas de Google Cloud/Firebase.');
    console.error('Define GOOGLE_APPLICATION_CREDENTIALS con una service account JSON antes de ejecutar este script.');
    console.error('Ejemplo:');
    console.error('$env:GOOGLE_APPLICATION_CREDENTIALS="C:\\ruta\\service-account.json"');
    console.error('npm run notification:test -- --uid <firebase_uid>');
    process.exit(1);
  }

  console.error('No se pudo crear la notificacion de prueba.');
  console.error(message);
  process.exit(1);
}