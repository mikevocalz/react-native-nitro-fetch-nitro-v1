// Babel config for the `bob build` module target. It matches bob's default
// (its own preset only) and adds decorator parsing: Nitro V1 specs put
// @Apple/@Android decorators on `declare class` declarations, which the
// TypeScript transform removes after Babel has parsed them.
module.exports = {
  presets: [require.resolve('react-native-builder-bob/babel-preset')],
  plugins: [['@babel/plugin-syntax-decorators', { version: '2023-11' }]],
};
