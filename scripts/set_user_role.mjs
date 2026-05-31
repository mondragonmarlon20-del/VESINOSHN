import process from 'node:process';
import { readFile } from 'node:fs/promises';
import { initializeApp, applicationDefault, cert, getApps } from 'firebase-admin/app';
import { getFirestore, FieldValue } from 'firebase-admin/firestore';

const args = process.argv.slice(2);
const wantsHelp = args.includes('--help') || args.includes('-h');

if (wantsHelp) {
  printHelp();
  process.exit(0);
}

const uid = readArgValue(args, '--uid');
const role = readArgValue(args, '--role') || 'moderador';
const projectId = process.env.FIREBASE_PROJECT_ID || 'vecinohn-hn';
const serviceAccountPath = process.env.GOOGLE_APPLICATION_CREDENTIALS || process.env.FIREBASE_SERVICE_ACCOUNT;

if (!uid) {
  console.error('Falta --uid.');
  printHelp();
  process.exit(1);
}

if (!['moderador', 'admin', 'vecino'].includes(role)) {
  console.error(`Rol no soportado: ${role}`);
  process.exit(1);
}

const serviceAccount = serviceAccountPath
  ? JSON.parse(await readFile(serviceAccountPath, 'utf8'))
  : null;
const app = getApps()[0] ?? initializeAdminApp(serviceAccount, projectId);
const db = getFirestore(app);

try {
  await db.collection('users').doc(uid).set(
    {
      uid,
      rol: role,
      estado_cuenta: 'activa',
      actualizado: FieldValue.serverTimestamp(),
    },
    { merge: true },
  );

  console.log(`Rol ${role} asignado a ${uid} en ${projectId}.`);
} catch (error) {
  handleError(error, serviceAccountPath);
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
  console.log(`Uso:\n  npm run user:role -- --uid <firebase_uid> [--role moderador]\n\nVariables opcionales:\n  FIREBASE_PROJECT_ID=vecinohn-hn\n  GOOGLE_APPLICATION_CREDENTIALS=C:\\ruta\\service-account.json\n\nNotas:\n  - Usa firebase-admin y no depende de reglas cliente.\n  - Si no hay service account, intenta Application Default Credentials.`);
}

function handleError(error, serviceAccountPath) {
  const message = error instanceof Error ? error.message : String(error);

  if (message.includes('Could not load the default credentials')) {
    console.error('No hay credenciales de Firebase Admin disponibles para ejecutar este script.');
    console.error('Configura una de estas opciones y vuelve a intentarlo:');
    console.error('  1. GOOGLE_APPLICATION_CREDENTIALS=C:\\ruta\\service-account.json');
    console.error('  2. FIREBASE_SERVICE_ACCOUNT=C:\\ruta\\service-account.json');
    if (serviceAccountPath) {
      console.error(`Ruta configurada actualmente: ${serviceAccountPath}`);
    }
    process.exit(1);
  }

  console.error(message);
  process.exit(1);
}