// Check that a raylibr package built by build-webr.sh works in webR.
//
//   npm install webr@0.6.0    # the version the website uses
//   node <path to>/check-webr.mjs <path to>/raylibr_<version>.tgz
//
// Run it from the directory with node_modules/. The build itself can't detect
// a missing function: undefined symbols in a side module only fail when they
// are called.

import { execFileSync } from 'node:child_process';
import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { dirname, join } from 'node:path';

const tgz = process.argv[2];
const require = createRequire(join(process.cwd(), 'check.js'));
const dist = dirname(require.resolve('webr'));

function fail(message) {
  console.error(`ERROR: ${message}`);
  process.exit(1);
}

// 1. Every function raylibr imports must be provided by webR or by raylibr itself
const so = new WebAssembly.Module(
  execFileSync('tar', ['-xOzf', tgz, 'raylibr/libs/raylibr.so'], { maxBuffer: 2 ** 28 })
);
const names = (list) => new Set(list.map((x) => x.name));
const own = names(WebAssembly.Module.exports(so));
const webr = names(WebAssembly.Module.exports(new WebAssembly.Module(readFileSync(join(dist, 'R.wasm')))));
const js = new Set(readFileSync(join(dist, 'R.js'), 'utf8').match(/[\w$]+/g));

const missing = WebAssembly.Module.imports(so)
  .filter((x) => x.kind === 'function' || x.module.startsWith('GOT'))
  .map((x) => x.name)
  .filter((name) => !(
    own.has(name) || webr.has(name) || js.has(name) || js.has(`_${name}`) ||
    own.has(`__em_js__${name}`) ||     // JavaScript in raylib's sources (EM_JS)
    /^invoke_[a-z]+$/.test(name) ||    // made by Emscripten's dynamic linker
    name === 'emscripten_longjmp'
  ));
if (missing.length > 0) fail(`raylibr.so needs functions that nothing provides: ${missing.join(', ')}`);
console.log('All imported functions are available.');

// 2. The package must load, and its compiled code must run
const { WebR } = require('webr');
const webR = new WebR({ interactive: false });
try {
  await webR.init();
  await webR.installPackages(['Rcpp'], { quiet: true });
  await webR.FS.writeFile('/tmp/raylibr.tgz', new Uint8Array(readFileSync(tgz)));
  const version = await webR.evalRString(`{
    untar("/tmp/raylibr.tgz", exdir = .libPaths()[1], tar = "internal")
    library(raylibr)
    stopifnot(identical(as.numeric(vector2_add(c(1, 2), c(3, 4))), c(4, 6)))
    as.character(packageVersion("raylibr"))
  }`);
  console.log(`raylibr ${version} loads in webR.`);
} catch (e) {
  fail(`raylibr doesn't work in webR: ${e.message}`);
}
process.exit(0);
