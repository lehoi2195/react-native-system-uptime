# react-native-system-uptime
A React Native TurboModule to get system uptime on iOS and Android devices. Get time since the device last restarted (system uptime).
Provides methods to retrieve the time since the last restart in milliseconds and microseconds.

## Installation

Required RCTNewArchEnabled

```sh
yarn add react-native-system-uptime
```


## Usage

```ts
import { getUptimeMs, getUptimeUs } from 'react-native-system-uptime';

const uptimeMs = getUptimeMs();
const uptimeUs = getUptimeUs();

console.log({ uptimeMs, uptimeUs });
```

With React state:

```tsx
import * as React from 'react';
import { Text } from 'react-native';
import { getUptimeMs } from 'react-native-system-uptime';

export function UptimeLabel() {
	const [uptimeMs, setUptimeMs] = React.useState(() => getUptimeMs());

	React.useEffect(() => {
		const id = setInterval(() => setUptimeMs(getUptimeMs()), 1000);
		return () => clearInterval(id);
	}, []);

	return <Text>Uptime: {Math.floor(uptimeMs)} ms</Text>;
}
```

## API

### `getUptimeMs(): number`

Returns milliseconds since the device booted.

### `getUptimeUs(): number`

Returns microseconds since the device booted.

## Notes

- Android uses `SystemClock.elapsedRealtime()`.
- iOS is computed from `KERN_BOOTTIME` (via `sysctl`) and the current time.
- If the native call fails, the module returns `-1`.


## Contributing

- [Development workflow](CONTRIBUTING.md#development-workflow)
- [Sending a pull request](CONTRIBUTING.md#sending-a-pull-request)
- [Code of conduct](CODE_OF_CONDUCT.md)

## License

MIT

---

Made with [create-react-native-library](https://github.com/callstack/react-native-builder-bob)
