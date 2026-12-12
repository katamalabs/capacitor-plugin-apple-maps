const ionic = require('@ionic/eslint-config/recommended');

module.exports = [
  { ignores: ['.build/**', 'build/**', 'dist/**', 'example-app/**', 'site/**'] },
  ...ionic,
];
