import {
  androidPlatform,
  androidEmulator,
} from '@react-native-harness/platform-android';
import {
  applePlatform,
  appleSimulator,
} from '@react-native-harness/platform-apple';

const config = {
  entryPoint: './index.js',
  appRegistryComponentName: 'NitroFetchExample',

  runners: [
    androidPlatform({
      name: 'android',
      device: androidEmulator('Pixel_8_API_35'), // Your Android emulator name
      bundleId: 'nitrofetch.example', // Your Android bundle ID
    }),
    applePlatform({
      name: 'ios',
      device: appleSimulator(
        process.env.HARNESS_IOS_DEVICE ?? 'iPhone 18 Pro',
        process.env.HARNESS_IOS_VERSION ?? '27.0'
      ),
      bundleId: 'nitrofetch.example', // Your iOS bundle ID
    }),
  ],
  defaultRunner: 'android',
  bridgeTimeout: 180000,
  // react-native-harness 1.x times out each test after 5s by default; the
  // alpha.25 runner these suites were written for had no per-test limit.
  // Several tests wait on purpose: the prefetch TTL test sleeps 8s past the
  // 5s cache default, and the unreachable-host WebSocket test allows 15s for
  // DNS to fail. 30s covers the longest of those waits.
  testTimeout: 30000,
};

export default config;
