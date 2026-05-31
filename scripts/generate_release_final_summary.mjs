import process from 'node:process';
import path from 'node:path';
import { mkdir, readFile, writeFile } from 'node:fs/promises';

const args = process.argv.slice(2);

if (args.includes('--help') || args.includes('-h')) {
  printHelp();
  process.exit(0);
}

const checklistEvidenceArg = readArgValue(args, '--checklist-evidence');
const pushSessionEvidenceArg = readArgValue(args, '--push-session-evidence');
const manualValidationArg = readArgValue(args, '--manual-validation');
const outputArg = readArgValue(args, '--output');

const checklistEvidencePath = resolvePath(
  checklistEvidenceArg || 'reports/release/release_ops_live_success.md',
);
const pushSessionEvidencePath = resolvePath(
  pushSessionEvidenceArg || 'reports/release/push_open_session_live.md',
);
const manualValidationPath = resolvePath(
  manualValidationArg || 'reports/release/push_open_manual_validation.md',
);
const outputPath = resolvePath(outputArg || 'reports/release/release_final_summary.md');

try {
  const checklistEvidence = await readFile(checklistEvidencePath, 'utf8');
  const pushSessionEvidence = await readFile(pushSessionEvidencePath, 'utf8');
  const manualValidation = await readFile(manualValidationPath, 'utf8');

  const checklistState = parseChecklistEvidence(checklistEvidence);
  const pushSessionState = parsePushSessionEvidence(pushSessionEvidence);
  const manualState = parseManualValidation(manualValidation);

  const finalVerdict = computeFinalVerdict({
    checklistState,
    pushSessionState,
    manualState,
  });

  const summary = buildSummary({
    checklistEvidencePath,
    pushSessionEvidencePath,
    manualValidationPath,
    checklistState,
    pushSessionState,
    manualState,
    finalVerdict,
  });

  await mkdir(path.dirname(outputPath), {
    recursive: true,
  });
  await writeFile(outputPath, summary, 'utf8');

  console.log(`Resumen final generado: ${toWorkspaceRelative(outputPath)}`);
  console.log(`Veredicto: ${finalVerdict}`);
} catch (error) {
  const message = error instanceof Error ? error.message : String(error);
  console.error('No se pudo generar el resumen final de release.');
  console.error(message);
  process.exit(1);
}

function readArgValue(inputArgs, name) {
  const inlineArg = inputArgs.find((arg) => arg.startsWith(`${name}=`));
  if (inlineArg) {
    return inlineArg.split('=')[1] || null;
  }

  const index = inputArgs.indexOf(name);
  if (index < 0 || index === inputArgs.length - 1) {
    return null;
  }

  return inputArgs[index + 1];
}

function resolvePath(value) {
  return path.isAbsolute(value) ? value : path.resolve(process.cwd(), value);
}

function toWorkspaceRelative(inputPath) {
  const relative = path.relative(process.cwd(), inputPath);
  return relative.split(path.sep).join('/');
}

function pickValue(content, prefix, fallback = '(no disponible)') {
  const line = content
    .split(/\r?\n/)
    .find((candidate) => candidate.trim().startsWith(prefix));
  if (!line) {
    return fallback;
  }

  return line.replace(prefix, '').trim();
}

function parseChecklistEvidence(content) {
  return {
    estado: pickValue(content, '- estado:'),
    inicio: pickValue(content, '- inicio:'),
    fin: pickValue(content, '- fin:'),
    duracion: pickValue(content, '- duracion:'),
    device: pickValue(content, '- device:'),
    opsLiveUid: pickValue(content, '- opsLiveUid:'),
    okSteps: content.match(/\[OK\]/g)?.length || 0,
    failSteps: content.match(/\[FAIL\]/g)?.length || 0,
  };
}

function parsePushSessionEvidence(content) {
  const pendingItems = content
    .split(/\r?\n/)
    .filter((line) => line.trim().startsWith('- [ ]'));

  return {
    estado: pickValue(content, '- estado:'),
    marker: pickValue(content, '- marker:'),
    inicio: pickValue(content, '- inicio:'),
    fin: pickValue(content, '- fin:'),
    device: pickValue(content, '- device:'),
    pendingItems,
  };
}

function parseManualValidation(content) {
  const totalCheckItems = content
    .split(/\r?\n/)
    .filter(
      (line) =>
        line.trim().startsWith('- [ ]') ||
        line.trim().startsWith('- [x]') ||
        line.trim().startsWith('- [X]'),
    ).length;

  const completedCheckItems = content
    .split(/\r?\n/)
    .filter((line) => line.trim().startsWith('- [x]') || line.trim().startsWith('- [X]')).length;

  const approvedMarked = /- \[(x|X)\] APROBADO/.test(content);
  const blockedMarked = /- \[(x|X)\] BLOQUEADO/.test(content);

  return {
    totalCheckItems,
    completedCheckItems,
    approvedMarked,
    blockedMarked,
  };
}

function computeFinalVerdict({
  checklistState,
  pushSessionState,
  manualState,
}) {
  if (checklistState.estado !== 'Exito') {
    return 'BLOQUEADO_CHECKLIST';
  }

  if (pushSessionState.estado !== 'Exito') {
    return 'BLOQUEADO_PUSH_SESSION';
  }

  if (manualState.blockedMarked) {
    return 'BLOQUEADO_MANUAL';
  }

  if (manualState.approvedMarked) {
    return 'APROBADO_RELEASE';
  }

  return 'PENDIENTE_APROBACION_MANUAL';
}

function buildSummary({
  checklistEvidencePath,
  pushSessionEvidencePath,
  manualValidationPath,
  checklistState,
  pushSessionState,
  manualState,
  finalVerdict,
}) {
  return [
    '# Resumen final de salida a release',
    '',
    `- generado_en: ${new Date().toISOString()}`,
    `- veredicto: ${finalVerdict}`,
    '',
    '## Evidencias fuente',
    `- checklist_live: ${toWorkspaceRelative(checklistEvidencePath)}`,
    `- push_open_session_live: ${toWorkspaceRelative(pushSessionEvidencePath)}`,
    `- validacion_manual: ${toWorkspaceRelative(manualValidationPath)}`,
    '',
    '## Estado checklist live',
    `- estado: ${checklistState.estado}`,
    `- inicio: ${checklistState.inicio}`,
    `- fin: ${checklistState.fin}`,
    `- duracion: ${checklistState.duracion}`,
    `- device: ${checklistState.device}`,
    `- ops_live_uid: ${checklistState.opsLiveUid}`,
    `- pasos_ok: ${checklistState.okSteps}`,
    `- pasos_fail: ${checklistState.failSteps}`,
    '',
    '## Estado push_open session',
    `- estado: ${pushSessionState.estado}`,
    `- marker: ${pushSessionState.marker}`,
    `- inicio: ${pushSessionState.inicio}`,
    `- fin: ${pushSessionState.fin}`,
    `- device: ${pushSessionState.device}`,
    `- checks_pendientes_en_reporte: ${pushSessionState.pendingItems.length}`,
    '',
    '## Estado validacion manual',
    `- checks_totales: ${manualState.totalCheckItems}`,
    `- checks_completados: ${manualState.completedCheckItems}`,
    `- aprobado_marcado: ${manualState.approvedMarked}`,
    `- bloqueado_marcado: ${manualState.blockedMarked}`,
    '',
    '## Cierre recomendado',
    ...(finalVerdict === 'APROBADO_RELEASE'
      ? [
          '- El release esta aprobado para salida segun la evidencia consolidada.',
        ]
      : [
          '- Completar y marcar la validacion manual en push_open_manual_validation.md.',
          '- Regenerar este resumen para actualizar veredicto.',
        ]),
    '',
  ].join('\n');
}

function printHelp() {
  console.log(`Uso:
  npm run release:final-summary -- [--checklist-evidence reports/release/release_ops_live_success.md] [--push-session-evidence reports/release/push_open_session_live.md] [--manual-validation reports/release/push_open_manual_validation.md] [--output reports/release/release_final_summary.md]

Descripcion:
  Consolida evidencias de release en un solo reporte con veredicto final.`);
}
