import process from 'node:process';
import path from 'node:path';
import { spawn } from 'node:child_process';
import { mkdir, writeFile } from 'node:fs/promises';

const args = process.argv.slice(2);

if (args.includes('--help') || args.includes('-h')) {
  printHelp();
  process.exit(0);
}

const uid = readArgValue(args, '--uid');
const coloniaId = readArgValue(args, '--colonia-id');
const device = readArgValue(args, '--device');
const packageName = readArgValue(args, '--package') || 'hn.vecino.vecino_hn';
const outputArg = readArgValue(args, '--output');
const markerArg = readArgValue(args, '--marker');
const dryRun = args.includes('--dry-run');
const withSmoke = args.includes('--with-smoke');

if (!uid) {
  console.error('Falta --uid.');
  printHelp();
  process.exit(1);
}

if (!coloniaId) {
  console.error('Falta --colonia-id.');
  printHelp();
  process.exit(1);
}

if (withSmoke && !device) {
  console.error('Falta --device para usar --with-smoke.');
  process.exit(1);
}

if (!dryRun && !process.env.GOOGLE_APPLICATION_CREDENTIALS && !process.env.FIREBASE_SERVICE_ACCOUNT) {
  console.error('Falta GOOGLE_APPLICATION_CREDENTIALS o FIREBASE_SERVICE_ACCOUNT para ejecutar en modo live.');
  process.exit(1);
}

const startedAt = new Date();
const marker = markerArg || buildMarker(startedAt);
const reportPath = outputArg
  ? resolvePath(outputArg)
  : path.resolve(process.cwd(), 'reports', 'release', `push_open_session_${marker}.md`);

const steps = [];

try {
  if (withSmoke) {
    await runStep(
      `npm run pilot:smoke -- --device ${device} --package ${packageName}`,
      steps,
    );
  }

  const directTitle = `[${marker}] Prueba directa UID`;
  const directBody = 'Valida llegada en bandeja y apertura desde notificacion del sistema.';
  const directCommand = dryRun
    ? `npm run notification:test -- --uid ${uid} --title "${directTitle}" --body "${directBody}" --dry-run`
    : `npm run notification:test -- --uid ${uid} --title "${directTitle}" --body "${directBody}"`;

  await runStep(directCommand, steps);

  const alertTitle = `[${marker}] Prueba alerta critica`;
  const alertBody = 'Toca para abrir VecinoHN y verificar flujo de alerta.';
  const alertCommand = dryRun
    ? `npm run alert:push -- --colonia-id ${coloniaId} --title "${alertTitle}" --body "${alertBody}" --send-fcm --dry-run`
    : `npm run alert:push -- --colonia-id ${coloniaId} --title "${alertTitle}" --body "${alertBody}" --send-fcm`;

  await runStep(alertCommand, steps);

  const summaryTitle = `[${marker}] Prueba resumen diario`;
  const summaryBody = 'Toca para abrir feed y validar push_open de resumen.';
  const summaryCommand = dryRun
    ? `npm run summary:push -- --colonia-id ${coloniaId} --title "${summaryTitle}" --body "${summaryBody}" --send-fcm --dry-run`
    : `npm run summary:push -- --colonia-id ${coloniaId} --title "${summaryTitle}" --body "${summaryBody}" --send-fcm`;

  await runStep(summaryCommand, steps);

  await writeReport({
    reportPath,
    status: 'Exito',
    startedAt,
    endedAt: new Date(),
    marker,
    uid,
    coloniaId,
    device,
    packageName,
    dryRun,
    withSmoke,
    steps,
  });

  console.log(`Sesion push_open completada. Reporte: ${path.relative(process.cwd(), reportPath)}`);
} catch (error) {
  const message = error instanceof Error ? error.message : String(error);

  await writeReport({
    reportPath,
    status: 'Fallo',
    startedAt,
    endedAt: new Date(),
    marker,
    uid,
    coloniaId,
    device,
    packageName,
    dryRun,
    withSmoke,
    steps,
    errorMessage: message,
  });

  console.error(`Sesion push_open fallo. Reporte: ${path.relative(process.cwd(), reportPath)}`);
  console.error(message);
  process.exit(1);
}

function printHelp() {
  console.log(`Uso:
  npm run release:push-open-session -- --uid <firebase_uid> --colonia-id <colonia_id> [--device <adb_id>] [--package hn.vecino.vecino_hn] [--with-smoke] [--dry-run] [--marker <id>] [--output reports/release/push_open_session.md]

Descripcion:
  Ejecuta una sesion guiada de validacion push_open enviando 3 notificaciones etiquetadas con un marker unico (directa UID, alerta critica y resumen diario) y genera un reporte Markdown para marcar evidencia manual en telefono.

Notas:
  - Modo live requiere GOOGLE_APPLICATION_CREDENTIALS o FIREBASE_SERVICE_ACCOUNT.
  - --with-smoke ejecuta primero pilot:smoke.
  - --dry-run no escribe en Firestore ni envia FCM reales.`);
}

function readArgValue(inputArgs, name) {
  const inline = inputArgs.find((arg) => arg.startsWith(`${name}=`));
  if (inline) {
    return inline.split('=')[1] || null;
  }

  const index = inputArgs.indexOf(name);
  if (index < 0 || index === inputArgs.length - 1) {
    return null;
  }

  return inputArgs[index + 1];
}

function buildMarker(date) {
  const yyyy = date.getFullYear();
  const mm = String(date.getMonth() + 1).padStart(2, '0');
  const dd = String(date.getDate()).padStart(2, '0');
  const hh = String(date.getHours()).padStart(2, '0');
  const mi = String(date.getMinutes()).padStart(2, '0');
  const ss = String(date.getSeconds()).padStart(2, '0');
  return `PUSHOPEN_${yyyy}${mm}${dd}_${hh}${mi}${ss}`;
}

function resolvePath(value) {
  return path.isAbsolute(value) ? value : path.resolve(process.cwd(), value);
}

function runCommand(command) {
  console.log(`\n> ${command}`);

  return new Promise((resolve, reject) => {
    const child = spawn(command, {
      shell: true,
      stdio: 'inherit',
      cwd: process.cwd(),
      env: process.env,
    });

    child.on('exit', (code) => {
      if (code === 0) {
        resolve();
        return;
      }

      reject(new Error(`Comando fallo con codigo ${code}: ${command}`));
    });

    child.on('error', (error) => {
      reject(error);
    });
  });
}

async function runStep(command, steps) {
  const started = new Date();

  try {
    await runCommand(command);
    steps.push({
      command,
      status: 'OK',
      started,
      ended: new Date(),
    });
  } catch (error) {
    steps.push({
      command,
      status: 'FAIL',
      started,
      ended: new Date(),
      error: error instanceof Error ? error.message : String(error),
    });
    throw error;
  }
}

async function writeReport({
  reportPath,
  status,
  startedAt,
  endedAt,
  marker,
  uid,
  coloniaId,
  device,
  packageName,
  dryRun,
  withSmoke,
  steps,
  errorMessage,
}) {
  await mkdir(path.dirname(reportPath), {
    recursive: true,
  });

  const lines = [];
  lines.push('# Sesion guiada de validacion push_open');
  lines.push('');
  lines.push(`- estado: ${status}`);
  lines.push(`- inicio: ${startedAt.toISOString()}`);
  lines.push(`- fin: ${endedAt.toISOString()}`);
  lines.push(`- marker: ${marker}`);
  lines.push(`- uid: ${uid}`);
  lines.push(`- colonia_id: ${coloniaId}`);
  lines.push(`- device: ${device || '(no especificado)'}`);
  lines.push(`- package: ${packageName}`);
  lines.push(`- dry_run: ${dryRun}`);
  lines.push(`- with_smoke: ${withSmoke}`);
  lines.push('');
  lines.push('## Pasos ejecutados');

  if (steps.length === 0) {
    lines.push('- No se ejecuto ningun paso.');
  } else {
    for (const [index, step] of steps.entries()) {
      lines.push(`${index + 1}. [${step.status}] ${step.command}`);
      if (step.error) {
        lines.push(`   error: ${step.error}`);
      }
    }
  }

  if (errorMessage) {
    lines.push('');
    lines.push('## Error final');
    lines.push(errorMessage);
  }

  lines.push('');
  lines.push('## Checklist manual en telefono');
  lines.push('- [ ] Bandeja sistema: notificacion directa UID con marker visible.');
  lines.push('- [ ] Apertura correcta al tocar notificacion directa UID.');
  lines.push('- [ ] Bandeja sistema: alerta critica con marker visible.');
  lines.push('- [ ] Apertura correcta al tocar alerta critica.');
  lines.push('- [ ] Bandeja sistema: resumen diario con marker visible.');
  lines.push('- [ ] Apertura correcta al tocar resumen diario hacia feed.');
  lines.push('- [ ] Sin crash ni freeze despues de las 3 aperturas.');
  lines.push('');
  lines.push('## Evidencia visual sugerida');
  lines.push('- captura_directa_bandeja:');
  lines.push('- captura_directa_apertura:');
  lines.push('- captura_alerta_bandeja:');
  lines.push('- captura_alerta_apertura:');
  lines.push('- captura_resumen_bandeja:');
  lines.push('- captura_resumen_apertura:');
  lines.push('');
  lines.push('## Resultado');
  lines.push('- [ ] APROBADO');
  lines.push('- [ ] BLOQUEADO');
  lines.push('- detalle:');
  lines.push('');

  await writeFile(reportPath, lines.join('\n'), 'utf8');
}