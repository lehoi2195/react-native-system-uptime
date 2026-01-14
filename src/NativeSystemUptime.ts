import { TurboModuleRegistry, type TurboModule } from 'react-native';

export interface Spec extends TurboModule {
  getUptimeMs(): number;
  getUptimeUs(): number;
}

export default TurboModuleRegistry.getEnforcing<Spec>('SystemUptime');
