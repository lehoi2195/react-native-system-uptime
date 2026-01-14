import { Text, View, StyleSheet } from 'react-native';
import { getUptimeMs, getUptimeUs } from 'react-native-system-uptime';

export default function App() {
  return (
    <View style={styles.container}>
      <Text>Welcome to React Native System Uptime Module!</Text>

      <Text>Uptime (ms): {getUptimeMs()}</Text>
      <Text>Uptime (us): {getUptimeUs()}</Text>
      <Text>
        Last reboot: {new Date(Date.now() - getUptimeMs()).toString()}
      </Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
});
