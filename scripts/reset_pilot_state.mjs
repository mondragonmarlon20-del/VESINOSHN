import { readFile } from 'node:fs/promises';
import process from 'node:process';
import { applicationDefault, cert, getApps, initializeApp } from 'firebase-admin/app';
import { FieldValue, Timestamp, getFirestore } from 'firebase-admin/firestore';

const args = new Set(process.argv.slice(2));
const wantsHelp = args.has('--help') || args.has('-h');
const isDryRun = args.has('--dry-run');
const resetAllPosts = args.has('--all-posts');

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

const reports = await db.collection('reports').count().get();
const queue = await db.collection('moderation_queue').count().get();
const postIds = resetAllPosts
  ? await listAllPostIds(db)
  : seed.posts.map((post) => post.id);

if (isDryRun) {
  console.log(`[dry-run] Proyecto: ${projectId}`);
  console.log(`[dry-run] Seed file: ${seedPath}`);
  console.log(`[dry-run] Reports a eliminar: ${reports.data().count}`);
  console.log(`[dry-run] Casos de moderacion a eliminar: ${queue.data().count}`);
  console.log(`[dry-run] Posts a restaurar: ${postIds.length}`);
  console.log(`[dry-run] Alcance posts: ${resetAllPosts ? 'todos' : 'solo seed'}`);
  process.exit(0);
}

await deleteCollection(db, 'reports');
await deleteCollection(db, 'moderation_queue');
await resetPosts(db, postIds);

console.log(`Estado piloto reiniciado en ${projectId}.`);
console.log(`Reports eliminados: ${reports.data().count}`);
console.log(`Casos de moderacion eliminados: ${queue.data().count}`);
console.log(`Posts restaurados: ${postIds.length}`);
console.log(`Alcance posts: ${resetAllPosts ? 'todos' : 'solo seed'}`);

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

async function listAllPostIds(db) {
  const snapshot = await db.collection('posts').select().get();
  return snapshot.docs.map((doc) => doc.id);
}

async function deleteCollection(db, collectionName) {
  while (true) {
    const snapshot = await db.collection(collectionName).limit(200).get();
    if (snapshot.empty) {
      return;
    }

    const batch = db.batch();
    for (const doc of snapshot.docs) {
      batch.delete(doc.ref);
    }
    await batch.commit();
  }
}

async function resetPosts(db, postIds) {
  const now = Timestamp.now();

  for (let index = 0; index < postIds.length; index += 200) {
    const batch = db.batch();
    const slice = postIds.slice(index, index + 200);

    for (const postId of slice) {
      batch.set(
        db.collection('posts').doc(postId),
        {
          estado: 'published',
          reportes_count: 0,
          moderado_manual: false,
          updated_at: now,
          last_reset_at: FieldValue.serverTimestamp(),
        },
        { merge: true },
      );
    }

    await batch.commit();
  }
}

function printHelp() {
  console.log(`Uso:\n  npm run reset:pilot -- [--dry-run] [--all-posts]\n\nVariables opcionales:\n  FIREBASE_PROJECT_ID=vecinohn-hn\n  SEED_FILE=SEED_DATOS_PILOTO.json\n  GOOGLE_APPLICATION_CREDENTIALS=C:\\ruta\\service-account.json\n\nNotas:\n  - Elimina todos los documentos de reports y moderation_queue.\n  - Por defecto restaura solo los posts del seed.\n  - Con --all-posts restaura todos los documentos de posts.`);
}