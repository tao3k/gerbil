// Run the tests in all the javascript engines that are installed:
//   node test/run.mjs [engine] ...
// bun, deno and node run the tests of the packages, and every engine runs everywhere.mjs.
// BUN, DENO, NODE, GJS and so on can have the path of an engine.
import { spawnSync } from 'child_process';
import fs from 'fs';
import path from 'path';
import { rolldown } from 'rolldown';

const ENGINES = {
  node: { run: ['--stack-size=3900'], packages: [] },
  bun: { run: [], packages: [] },
  deno: { run: ['run', '-A'], packages: ['run', '-A'] },
  gjs: { run: ['-m'] },                 // gnome's, with the engine of firefox
  qjs: { run: ['-m', '--std'] }
};

const js = path.resolve(import.meta.dirname, '..');
const bundle = path.join(js, 'test/dist/everywhere.mjs');
const build = await rolldown({ input: path.join(js, 'test/everywhere.mjs'), cwd: js,
                               platform: 'neutral', logLevel: 'silent',
                               resolve: { alias: {
                                 'gambit-scheme': path.join(js, 'gambit/gambit-scheme/dist/index.js'),
                                 'gambit-scheme/module': path.join(js, 'gambit/gambit-scheme/dist/module.js'),
                                 'gerbil-scheme': path.join(js, 'gerbil-scheme/dist/index.js'),
                                 'gerbil-scheme/runtime': path.join(js, 'gerbil-scheme/dist/runtime.js') } } });
await build.write({ file: bundle, codeSplitting: false });

const packages = ['gambit/gambit-scheme', 'gambit/gambit-loader', 'gerbil-scheme', 'gerbil-loader'];
let failures = 0;

function run(name, what, command, args, cwd) {
  const { stdout, stderr, status, error } =
    spawnSync(command, args, { cwd, encoding: 'utf8', timeout: 300_000 });
  // not all engines have an exit code
  const ok = !error && status === 0 && /^all (passed|ok)$/m.test(stdout);
  if (!ok) failures++;
  console.log(ok ? 'ok  ' : 'FAIL', name, what);
  if (!ok) console.log(error?.message ?? (stdout.replace(/^ok .*\n/gm, '') + stderr).slice(0, 3000));
}

const wanted = process.argv.slice(2);
for (const [name, { run: args, packages: packageArgs }] of Object.entries(ENGINES)) {
  if (wanted.length && !wanted.includes(name)) continue;
  const command = process.env[name.toUpperCase()] ?? name;
  if (spawnSync(command, ['--help']).error) {
    if (wanted.length) failures++;
    console.log('    ', name, 'is not installed');
    continue;
  }
  run(name, 'everywhere', command, [...args, bundle], js);
  for (const dir of packageArgs ? packages : []) {
    run(name, dir, command, [...packageArgs, 'test/test.mjs'], path.join(js, dir));
  }
}
process.exitCode = failures ? 1 : 0;
