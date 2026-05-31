import process from 'node:process';
import path from 'node:path';
import { mkdir, readFile, writeFile } from 'node:fs/promises';

const args = process.argv.slice(2);

if (args.includes('--help') || args.includes('-h')) {
  printHelp();
  process.exit(0);
}

const sourceEvidenceArg = readArgValue(args, '--source-evidence');
const outputArg = readArgValue(args, '--output');
const sourceEvidencePath = sourceEvidenceArg
  ? resolvePath(sourceEvidenceArg)
  : path.resolve(process.cwd(), 'reports', 'release', 'release_ops_live_success.md');

try {
  const evidenceContent = await readFile(sourceEvidencePath, 'utf8');
  const metadata = extractEvidenceMetadata(evidenceContent);

  const outputPath = outputArg
    ? resolvePath(outputArg)
    : path.resolve(
        process.cwd(),
        'reports',
        'release',
        `push_open_manual_validation_${formatDateForFile(new Date())}.md`,
      );

  await mkdir(path.dirname(outputPath), {
    recursive: true,
  });

  const content = buildManualValidationForm({
    sourceEvidencePath,
    metadata,
  });

  await writeFile(outputPath, content, 'utf8');

  console.log(`Formulario de validacion generado: ${path.relative(process.cwd(), outputPath)}`);
} catch (error) {
  const message = error instanceof Error ? error.message : String(error);
  console.error('No se pudo generar el formulario de validacion manual.');
  console.error(message);
  process.exit(1);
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

function resolvePath(value) {
  return path.isAbsolute(value) ? value : path.resolve(process.cwd(), value);
}

function extractEvidenceMetadata(content) {
  const metadata = {
    estado: pickValue(content, '- estado:'),
    inicio: pickValue(content, '- inicio:'),
    fin: pickValue(content, '- fin:'),
    duracion: pickValue(content, '- duracion:'),
    device: pickValue(content, '- device:'),
    packageName: pickValue(content, '- packageName:'),
    opsLiveColoniaId: pickValue(content, '- opsLiveColoniaId:'),
    opsLiveUid: pickValue(content, '- opsLiveUid:'),
  };

  return metadata;
}

function pickValue(content, prefix) {
  const line = content
    .split(/\r?\n/)
    .find((candidate) => candidate.trim().startsWith(prefix));

  if (!line) {
    return '(no disponible)';
  }

  return line.replace(prefix, '').trim();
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

function buildManualValidationForm({
  sourceEvidencePath,
  metadata,
}) {
  return [
    '# Validacion manual push_open (OS level)',
    '',
    '## Contexto de corrida',
    `- evidencia base: ${toWorkspaceRelative(sourceEvidencePath)}`,
    `- estado checklist: ${metadata.estado}`,
    `- inicio: ${metadata.inicio}`,
    `- fin: ${metadata.fin}`,
    `- duracion: ${metadata.duracion}`,
    `- device: ${metadata.device}`,
    `- package: ${metadata.packageName}`,
    `- colonia ops-live: ${metadata.opsLiveColoniaId}`,
    `- uid ops-live: ${metadata.opsLiveUid}`,
    '',
    '## Instrucciones de llenado',
    '1. Ejecuta las pruebas en telefono real con la app en segundo plano o cerrada.',
    '2. Marca cada casilla solo cuando la evidencia visual sea clara.',
    '3. Adjunta referencias de capturas en la seccion de observaciones.',
    '',
    '## Checklist de validacion',
    '- [ ] ALERTA critica: llega a bandeja del sistema con titulo/cuerpo correctos.',
    '- [ ] ALERTA critica: al tocar, la app abre y enruta sin error.',
    '- [ ] RESUMEN diario: llega a bandeja del sistema con titulo/cuerpo correctos.',
    '- [ ] RESUMEN diario: al tocar, abre feed correctamente.',
    '- [ ] NOTIFICACION directa UID: llega a bandeja y abre app sin crash.',
    '- [ ] La app mantiene estabilidad despues de abrir desde notificacion (sin freeze).',
    '',
    '## Evidencia visual',
    '- captura 1 (bandeja alerta):',
    '- captura 2 (apertura alerta):',
    '- captura 3 (bandeja resumen):',
    '- captura 4 (apertura resumen):',
    '- captura 5 (bandeja notificacion directa):',
    '- captura 6 (apertura notificacion directa):',
    '',
    '## Observaciones',
    '-',
    '',
    '## Resultado final',
    '- [ ] APROBADO',
    '- [ ] BLOQUEADO',
    '- Motivo (si aplica):',
    '',
  ].join('\n');
}

function toWorkspaceRelative(inputPath) {
  const relative = path.relative(process.cwd(), inputPath);
  if (!relative || relative === '') {
    return '.';
  }

  return relative.split(path.sep).join('/');
}

function printHelp() {
  console.log(`Uso:\n  npm run release:manual-form -- [--source-evidence reports/release/release_ops_live_success.md] [--output reports/release/push_open_manual_validation.md]\n\nDescripcion:\n  Genera un formulario Markdown para validar manualmente la recepcion y apertura OS-level de notificaciones push, enlazado a una evidencia de release existente.`);
}
