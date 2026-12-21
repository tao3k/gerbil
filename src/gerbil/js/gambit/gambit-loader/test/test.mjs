// Test the loader. To test it with a native gsc too, set GSC to its path.
import fs from 'fs';
import os from 'os';
import path from 'path';
import { pathToFileURL } from 'url';
import loader from 'gambit-loader';
import plugin from 'gambit-loader/vite';
import { createGambit } from 'gambit-scheme';

const gsc = process.env.GSC;
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'gambit-loader-test-'));
const source = '(define (fib n) (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))';
const file = path.join(tmp, 'the fib.scm');
fs.writeFileSync(file, source);
let failures = 0;

async function test(name, expected, run) {
  let result;
  try { result = await run(); } catch (exn) { result = exn.message; }
  const ok = expected instanceof RegExp ? expected.test(result) : result === expected;
  if (!ok) failures++;
  console.log(ok ? 'ok  ' : 'FAIL', name, ok ? '' : result);
}

async function runFib(code) {
  const module = path.join(tmp, `${Math.random()}.mjs`);
  fs.writeFileSync(module, code);
  const gambit = await createGambit();
  await gambit.load((await import(pathToFileURL(module))).default);
  return gambit.eval('(fib 20)');
}

const webpack = (source, options = {}) => new Promise((resolve, reject) => {
  loader.call({
    async: () => (error, code) => (error ? reject(error) : resolve(code)),
    getOptions: () => options,
    resourcePath: file
  }, source);
});

await test('webpack', 6765, async () => runFib(await webpack(source)));
await test('vite', 6765, async () =>
  runFib((await plugin().transform(source, `${file}?v=1`)).code));
await test('vite, another file', null, () => plugin().transform('', '/main.js'));
await test('error', /the fib\.scm: .*EOF/, () => webpack('(define (x'));
await test('after an error', 6765, async () => runFib(await webpack(source)));
if (gsc) await test('native', 6765, async () => runFib(await webpack(source, { gsc })));

fs.rmSync(tmp, { recursive: true });
console.log(failures ? `${failures} FAILED` : 'all ok');
process.exitCode = failures ? 1 : 0;
