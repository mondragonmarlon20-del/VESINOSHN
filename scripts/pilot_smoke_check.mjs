import { accessSync } from 'node:fs';
import process from 'node:process';
import { spawnSync } from 'node:child_process';

const args = process.argv.slice(2);
const deviceId = readArgValue(args, '--device') || 'RFCT40R6Q9Z';
const packageName = readArgValue(args, '--package') || 'hn.vecino.vecino_hn';

const adbPath = `${process.env.LOCALAPPDATA}\\Android\\Sdk\\platform-tools\\adb.exe`;

try {
  accessSync(adbPath);
} catch {
  console.error(`ADB no encontrado en ${adbPath}`);
  process.exit(1);
}

const devicesResult = runAdb(['devices']);
assertSuccess(devicesResult, 'No fue posible listar dispositivos ADB.');

const targetDeviceResult = runAdb(['-s', deviceId, 'shell', 'pm', 'list', 'packages']);
if (targetDeviceResult.exitCode !== 0) {
  console.error(`No se pudo consultar el dispositivo ${deviceId}.`);
  if (targetDeviceResult.stderr.trim().length > 0) {
    console.error(targetDeviceResult.stderr.trim());
  }

  const connectedDevices = listConnectedDevices(devicesResult.stdout);
  if (connectedDevices.length === 0) {
    console.error('No hay dispositivos ADB conectados.');
    console.error('Conecta el telefono, acepta el prompt de depuracion USB y vuelve a ejecutar.');
  } else {
    console.error(`Dispositivos detectados: ${connectedDevices.join(', ')}`);
    console.error('Ajusta --device al ID correcto y vuelve a ejecutar.');
  }

  process.exit(targetDeviceResult.exitCode || 1);
}

const packagesResult = runAdb(['-s', deviceId, 'shell', 'pm', 'list', 'packages', packageName]);
if (!packagesResult.stdout.includes(`package:${packageName}`)) {
  console.error(`La app ${packageName} no esta instalada en ${deviceId}.`);
  process.exit(1);
}

assertSuccess(
  runAdb(['-s', deviceId, 'shell', 'monkey', '-p', packageName, '-c', 'android.intent.category.LAUNCHER', '1']),
  `No se pudo abrir ${packageName} en ${deviceId}.`,
);

console.log(`Smoke QA OK: ${packageName} en ${deviceId}.`);

function runAdb(args) {
  const result = spawnSync(adbPath, args, { encoding: 'utf8' });

  if (result.error) {
    throw result.error;
  }

  return {
    exitCode: result.status ?? 1,
    stdout: result.stdout ?? '',
    stderr: result.stderr ?? '',
  };
}

function assertSuccess(result, message) {
  if (result.exitCode !== 0) {
    console.error(message);
    if (result.stderr.trim().length > 0) {
      console.error(result.stderr.trim());
    }
    process.exit(result.exitCode || 1);
  }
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

function listConnectedDevices(adbDevicesOutput) {
  return adbDevicesOutput
    .split(/\r?\n/)
    .map((line) => line.trim())
    .filter((line) => line.length > 0)
    .filter((line) => !line.startsWith('List of devices attached'))
    .map((line) => line.split(/\s+/)[0])
    .filter(Boolean);
}