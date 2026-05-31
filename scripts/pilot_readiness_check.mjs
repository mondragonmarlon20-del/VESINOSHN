import { readFile } from 'node:fs/promises';
import { existsSync } from 'node:fs';
import process from 'node:process';

const requiredFiles = [
  'SEED_DATOS_PILOTO.json',
  'firestore.rules',
  'storage.rules',
  '.github/workflows/flutter_ci.yml',
  'test/security/rules_safety_test.dart',
  'test/features/moderation/application/moderation_access_test.dart',
];

const failures = [];

for (const filePath of requiredFiles) {
  if (!existsSync(filePath)) {
    failures.push(`Falta archivo requerido: ${filePath}`);
  }
}

const firestoreRules = existsSync('firestore.rules') ? await readFile('firestore.rules', 'utf8') : '';
const storageRules = existsSync('storage.rules') ? await readFile('storage.rules', 'utf8') : '';
const ciWorkflow = existsSync('.github/workflows/flutter_ci.yml')
  ? await readFile('.github/workflows/flutter_ci.yml', 'utf8')
  : '';
const seed = existsSync('SEED_DATOS_PILOTO.json') ? JSON.parse(await readFile('SEED_DATOS_PILOTO.json', 'utf8')) : null;

assertContains(firestoreRules, 'match /{document=**} {', 'Firestore rules no tienen deny-all final.');
assertContains(firestoreRules, 'allow read, write: if false;', 'Firestore rules no cierran el acceso por defecto.');
assertContains(firestoreRules, "rol in ['admin', 'moderador']", 'Firestore rules no contemplan moderador/admin.');
assertContains(storageRules, 'match /user_uploads/{uid}/{allPaths=**}', 'Storage rules no tienen uploads de usuario.');
assertContains(storageRules, 'match /post_uploads/{uid}/{allPaths=**}', 'Storage rules no tienen uploads de posts.');
assertContains(storageRules, 'allow read, write: if false;', 'Storage rules no cierran el acceso por defecto.');
assertContains(ciWorkflow, 'flutter analyze', 'El workflow CI no corre analyze.');
assertContains(ciWorkflow, 'flutter test', 'El workflow CI no corre tests.');
assertContains(ciWorkflow, 'flutter build apk --debug', 'El workflow CI no valida build debug.');

if (!seed || !Array.isArray(seed.posts) || seed.posts.length === 0) {
  failures.push('El seed piloto no contiene posts validos.');
}

if (failures.length > 0) {
  console.error('Pilot readiness check fallo:');
  for (const failure of failures) {
    console.error(`- ${failure}`);
  }
  process.exit(1);
}

console.log('Pilot readiness check OK.');
console.log(`Seed posts: ${seed.posts.length}`);
console.log('Rules, CI y pruebas minimas estan presentes.');

function assertContains(content, expected, failureMessage) {
  if (!content.includes(expected)) {
    failures.push(failureMessage);
  }
}