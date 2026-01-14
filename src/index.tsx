import SystemUptime from './NativeSystemUptime';

export function getUptimeMs(): number {
  return SystemUptime.getUptimeMs();
}

export function getUptimeUs(): number {
  return SystemUptime.getUptimeUs();
}
