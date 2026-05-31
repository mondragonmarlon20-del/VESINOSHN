import { readFile } from 'node:fs/promises';
import process from 'node:process';
import { initializeApp, applicationDefault, cert, getApps } from 'firebase-admin/app';
import { getFirestore, FieldValue, Timestamp } from 'firebase-admin/firestore';

const args = new Set(process.argv.slice(2));
const wantsHelp = args.has('--help') || args.has('-h');
const isDryRun = args.has('--dry-run');

if (wantsHelp) {
  printHelp();
  process.exit(0);
}

const projectId = process.env.FIREBASE_PROJECT_ID || 'vecinohn-hn';
const seedPath = process.env.SEED_FILE || 'SEED_DATOS_PILOTO.json';
const serviceAccountPath = process.env.GOOGLE_APPLICATION_CREDENTIALS || process.env.FIREBASE_SERVICE_ACCOUNT;

const seed = JSON.parse(await readFile(seedPath, 'utf8'));
const serviceAccount = serviceAccountPath
  ? JSON.parse(await readFile(serviceAccountPath, 'utf8'))
  : null;
const app = getApps()[0] ?? initializeAdminApp(serviceAccount, projectId);
const db = getFirestore(app);

if (isDryRun) {
  console.log(`[dry-run] Proyecto: ${projectId}`);
  console.log(`[dry-run] Archivo seed: ${seedPath}`);
  console.log(`[dry-run] Colonias: ${seed.colonias.length}`);
  console.log(`[dry-run] Resumenes diarios: ${(seed.daily_summaries || []).length}`);
  console.log(`[dry-run] Posts: ${seed.posts.length}`);
  process.exit(0);
}

await upsertColonias(db, seed.colonias);
await upsertDailySummaries(db, seed.daily_summaries || []);
await upsertPosts(db, seed.posts);

console.log(`Seed completado en ${projectId}.`);
console.log(`Colonias cargadas: ${seed.colonias.length}`);
console.log(`Resumenes diarios cargados: ${(seed.daily_summaries || []).length}`);
console.log(`Posts cargados: ${seed.posts.length}`);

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

async function upsertColonias(db, colonias) {
  const batch = db.batch();

  for (const colonia of colonias) {
    const ref = db.collection('colonias').doc(colonia.id);
    batch.set(
      ref,
      {
        ...colonia,
        actualizado: FieldValue.serverTimestamp(),
        creado: FieldValue.serverTimestamp(),
      },
      { merge: true },
    );
  }

  await batch.commit();
}

async function upsertDailySummaries(db, dailySummaries) {
  if (dailySummaries.length === 0) {
    return;
  }

  const batch = db.batch();
  const now = Timestamp.now();

  for (const summary of dailySummaries) {
    const ref = db.collection('daily_summaries').doc(summary.id);
    batch.set(
      ref,
      {
        ...summary,
        created_at: now,
      },
      { merge: true },
    );
  }

  await batch.commit();
}

async function upsertPosts(db, posts) {
  const batch = db.batch();
  const now = Timestamp.now();

  for (const post of posts) {
    const ref = db.collection('posts').doc(post.id);
    batch.set(
      ref,
      {
        ...post,
        uid: 'seed-system',
        created_at: now,
        updated_at: now,
        moderado_manual: false,
        moderado_por_ia: false,
        prioridad: post.urgente ? 'alta' : 'normal',
        reportes_count: 0,
        comentarios_count: 0,
        likes_count: 0,
      },
      { merge: true },
    );
  }

  await batch.commit();
}

function printHelp() {
  console.log(`Uso:\n  npm run seed:firestore -- [--dry-run]\n\nVariables opcionales:\n  FIREBASE_PROJECT_ID=vecinohn-hn\n  SEED_FILE=SEED_DATOS_PILOTO.json\n  GOOGLE_APPLICATION_CREDENTIALS=C:\\ruta\\service-account.json\n\nNotas:\n  - El script carga colonias, resumenes diarios y posts desde SEED_DATOS_PILOTO.json.\n  - Requiere credenciales administrativas válidas de Firebase/Google Cloud.`);
}
