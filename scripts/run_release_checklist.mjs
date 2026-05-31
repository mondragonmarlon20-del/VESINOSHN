import process from 'node:process';
import { spawn } from 'node:child_process';
import { mkdir, writeFile } from 'node:fs/promises';
import path from 'node:path';

const args = process.argv.slice(2);

if (args.includes('--help') || args.includes('-h')) {
  printHelp();
  process.exit(0);
}

const device = readArgValue(args, '--device');
const packageName = readArgValue(args, '--package') || 'hn.vecino.vecino_hn';
const skipFlutter = args.includes('--skip-flutter');
const skipSmoke = args.includes('--skip-smoke');
const runCriticalWidgets = args.includes('--critical-widgets');
const runOpsDryRun = args.includes('--ops-dry-run');
const opsColoniaId = readArgValue(args, '--ops-colonia-id');
const opsUid = readArgValue(args, '--ops-uid');
const runOpsLive = args.includes('--ops-live');
const opsLiveColoniaId = readArgValue(args, '--ops-live-colonia-id');
const opsLiveUid = readArgValue(args, '--ops-live-uid');
const evidenceFlag = args.includes('--evidence');
const evidenceFileArg = readArgValue(args, '--evidence-file');
const writeEvidence = evidenceFlag || Boolean(evidenceFileArg);

if (runOpsDryRun && runOpsLive) {
  console.error('No puedes usar --ops-dry-run y --ops-live al mismo tiempo.');
  process.exit(1);
}

const startedAt = new Date();
const steps = [];
const optionsSummary = {
  skipFlutter,
  skipSmoke,
  runCriticalWidgets,
  runOpsDryRun,
  runOpsLive,
  device: device || '(no especificado)',
  packageName,
  opsColoniaId: opsColoniaId || '(no especificado)',
  opsUid: opsUid || '(no especificado)',
  opsLiveColoniaId: opsLiveColoniaId || '(no especificado)',
  opsLiveUid: opsLiveUid || '(no especificado)',
};

let evidencePath = null;
if (writeEvidence) {
  evidencePath = resolveEvidencePath({
    evidenceFileArg,
    startedAt,
  });
}

try {
  if (!skipFlutter) {
    await runStep('flutter analyze', steps);
    await runStep('flutter test', steps);
  }

  await runStep('npm run pilot:check', steps);

  if (runCriticalWidgets) {
    await runCriticalWidgetChecks(steps);
  }

  if (runOpsDryRun) {
    await runOpsDryRunChecks({
      opsColoniaId,
      opsUid,
      steps,
    });
  }

  if (runOpsLive) {
    await runOpsLiveChecks({
      opsLiveColoniaId,
      opsLiveUid,
      steps,
    });
  }

  if (!skipSmoke) {
    if (!device) {
      throw new Error('Falta --device para ejecutar smoke QA. Usa --skip-smoke si no tienes dispositivo.');
    }

    await runStep(`npm run pilot:smoke -- --device ${device} --package ${packageName}`, steps);
  }

  if (writeEvidence && evidencePath) {
    await writeEvidenceReport({
      evidencePath,
      status: 'exito',
      startedAt,
      endedAt: new Date(),
      optionsSummary,
      steps,
    });
    console.log(`Evidencia escrita en: ${path.relative(process.cwd(), evidencePath)}`);
  }

  console.log('Checklist release completado con exito.');
} catch (error) {
  const message = error instanceof Error ? error.message : String(error);

  if (writeEvidence && evidencePath) {
    await writeEvidenceReport({
      evidencePath,
      status: 'fallo',
      startedAt,
      endedAt: new Date(),
      optionsSummary,
      steps,
      failureMessage: message,
    });
    console.error(`Evidencia escrita en: ${path.relative(process.cwd(), evidencePath)}`);
  }

  console.error('Checklist release fallo.');
  console.error(message);
  process.exit(1);
}

function readArgValue(inputArgs, name) {
  const index = inputArgs.indexOf(name);
  if (index < 0 || index === inputArgs.length - 1) {
    return null;
  }

  return inputArgs[index + 1];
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

async function runStep(command, stepResults) {
  const started = new Date();

  try {
    await runCommand(command);
    stepResults.push({
      command,
      status: 'ok',
      started,
      ended: new Date(),
    });
  } catch (error) {
    stepResults.push({
      command,
      status: 'fallo',
      started,
      ended: new Date(),
      error: error instanceof Error ? error.message : String(error),
    });
    throw error;
  }
}

function printHelp() {
  console.log(`Uso:\n  npm run release:checklist -- --device RFCT40R6Q9Z [--package hn.vecino.vecino_hn]\n\nOpciones:\n  --device <id>              Dispositivo ADB para smoke QA (requerido salvo --skip-smoke).\n  --package <id>             Package Android para smoke QA (default: hn.vecino.vecino_hn).\n  --skip-flutter             Omite flutter analyze y flutter test.\n  --skip-smoke               Omite npm run pilot:smoke.\n  --critical-widgets         Ejecuta widget checks clave de moderacion/notificaciones/feed.\n  --ops-dry-run              Ejecuta notificaciones operativas en modo dry-run.\n  --ops-colonia-id <id>      Colonia usada por alert:push y summary:push en dry-run (requerida con --ops-dry-run).\n  --ops-uid <uid>            UID opcional para notification:test en dry-run.\n  --ops-live                 Ejecuta notificaciones operativas reales (Firestore + FCM) con credenciales admin.\n  --ops-live-colonia-id <id> Colonia usada por alert:push y summary:push en modo real (requerida con --ops-live).\n  --ops-live-uid <uid>       UID obligatorio para notification:test en modo real.\n  --evidence                 Escribe reporte markdown en reports/release/.\n  --evidence-file <p>        Ruta personalizada para reporte markdown.\n\nSecuencia ejecutada:\n  1) flutter analyze\n  2) flutter test\n  3) npm run pilot:check\n  4) (opcional) critical widget checks\n  5) (opcional) operational dry-run checks\n  6) (opcional) operational live checks\n  7) npm run pilot:smoke -- --device <id> --package <id>\n\nEjemplos:\n  npm run release:checklist -- --device RFCT40R6Q9Z\n  npm run release:checklist -- --skip-smoke\n  npm run release:checklist -- --critical-widgets --skip-smoke\n  npm run release:checklist -- --ops-dry-run --ops-colonia-id bo_el_centro --skip-smoke\n  npm run release:checklist -- --ops-live --ops-live-colonia-id bo_el_centro --ops-live-uid <firebase_uid> --skip-smoke\n  npm run release:checklist -- --skip-smoke --evidence\n  npm run release:checklist -- --skip-smoke --evidence-file reports/release/manual.md\n  npm run release:checklist -- --device RFCT40R6Q9Z --package hn.vecino.vecino_hn`);
}

async function runCriticalWidgetChecks(stepResults) {
  const testNames = [
    'opens kept visible moderation resolution in focused feed from notifications',
    'refreshes notifications and clears feed badge after mark all read',
    'shows own colonia posts before vecinas autorizadas',
  ];

  for (const testName of testNames) {
    await runStep(
      `flutter test test/widget_test.dart --plain-name "${testName}"`,
      stepResults,
    );
  }
}

async function runOpsDryRunChecks({
  opsColoniaId,
  opsUid,
  steps,
}) {
  if (!opsColoniaId) {
    throw new Error('Falta --ops-colonia-id para ejecutar --ops-dry-run.');
  }

  const notificationTestCommand = opsUid
    ? `npm run notification:test -- --uid ${opsUid} --dry-run`
    : 'npm run notification:test -- --dry-run';

  await runStep(notificationTestCommand, steps);
  await runStep(`npm run alert:push -- --colonia-id ${opsColoniaId} --dry-run`, steps);
  await runStep(`npm run summary:push -- --colonia-id ${opsColoniaId} --dry-run`, steps);
}

async function runOpsLiveChecks({
  opsLiveColoniaId,
  opsLiveUid,
  steps,
}) {
  if (!opsLiveColoniaId) {
    throw new Error('Falta --ops-live-colonia-id para ejecutar --ops-live.');
  }

  if (!opsLiveUid) {
    throw new Error('Falta --ops-live-uid para ejecutar --ops-live.');
  }

  if (!process.env.GOOGLE_APPLICATION_CREDENTIALS && !process.env.FIREBASE_SERVICE_ACCOUNT) {
    throw new Error(
      'Falta GOOGLE_APPLICATION_CREDENTIALS o FIREBASE_SERVICE_ACCOUNT para ejecutar --ops-live.',
    );
  }

  await runStep(`npm run notification:test -- --uid ${opsLiveUid}`, steps);
  await runStep(`npm run alert:push -- --colonia-id ${opsLiveColoniaId} --send-fcm`, steps);
  await runStep(`npm run summary:push -- --colonia-id ${opsLiveColoniaId} --send-fcm`, steps);
}

function resolveEvidencePath({
  evidenceFileArg,
  startedAt,
}) {
  if (evidenceFileArg) {
    if (path.isAbsolute(evidenceFileArg)) {
      return evidenceFileArg;
    }

    return path.resolve(process.cwd(), evidenceFileArg);
  }

  const fileName = `release_checklist_${formatDateForFile(startedAt)}.md`;
  return path.resolve(process.cwd(), 'reports', 'release', fileName);
}

function formatDateForFile(date) {
  const yyyy = date.getFullYear();
  const mm = String(date.getMonth() + 1).padStart(2, '0');
  const dd = String(date.getDate()).padStart(2, '0');
  const hh = String(date.getHours()).padStart(2, '0');
  const mi = String(date.getMinutes()).padStart(2, '0');
  const ss = String(date.getSeconds()).padStart(2, '0');
  return `${yyyy}${mm}${dd}_${hh}${mi}${ss}`;
}

function formatIso(date) {
  return date.toISOString();
}

function formatDurationMs(ms) {
  const seconds = Math.max(0, Math.round(ms / 1000));
  const minutes = Math.floor(seconds / 60);
  const remainingSeconds = seconds % 60;
  return `${minutes}m ${remainingSeconds}s`;
}

async function writeEvidenceReport({
  evidencePath,
  status,
  startedAt,
  endedAt,
  optionsSummary,
  steps,
  failureMessage,
}) {
  await mkdir(path.dirname(evidencePath), {
    recursive: true,
  });

  const totalMs = endedAt.getTime() - startedAt.getTime();
  const headerStatus = status === 'exito' ? 'Exito' : 'Fallo';

  const optionsLines = Object.entries(optionsSummary).map(
    ([key, value]) => `- ${key}: ${value}`,
  );

  const stepLines = steps.map((step, index) => {
    const stepMs = step.ended.getTime() - step.started.getTime();
    const symbol = step.status === 'ok' ? 'OK' : 'FAIL';
    const base = `${index + 1}. [${symbol}] ${step.command} (${formatDurationMs(stepMs)})`;
    if (step.error) {
      return `${base}\n   error: ${step.error}`;
    }

    return base;
  });

  const content = [
    '# Evidencia de release checklist',
    '',
    `- estado: ${headerStatus}`,
    `- inicio: ${formatIso(startedAt)}`,
    `- fin: ${formatIso(endedAt)}`,
    `- duracion: ${formatDurationMs(totalMs)}`,
    '',
    '## Opciones usadas',
    ...optionsLines,
    '',
    '## Pasos ejecutados',
    ...(stepLines.length > 0 ? stepLines : ['- No se ejecuto ningun paso.']),
    '',
    ...(failureMessage
      ? [
          '## Error final',
          failureMessage,
          '',
        ]
      : []),
    '## Validaciones manuales restantes',
    ...(optionsSummary.runOpsLive
      ? [
          '- Confirmar visualmente en telefono la recepcion y apertura desde bandeja del sistema para las notificaciones reales enviadas.',
        ]
      : [
          '- Validar push real en dispositivo (recepcion fuera de la app y apertura desde bandeja del sistema).',
          '- Confirmar flujo en dos sesiones reales cuando aplique.',
        ]),
    '',
  ].join('\n');

  await writeFile(evidencePath, content, 'utf8');
}
