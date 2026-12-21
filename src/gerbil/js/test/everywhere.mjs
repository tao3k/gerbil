// A test that needs nothing but javascript. test/run.mjs bundles it into a single file and
// runs that in every engine that it finds.
import { createGambit } from 'gambit-scheme';
import { createGerbil } from 'gerbil-scheme';
import { createGerbil as createRuntime } from 'gerbil-scheme/runtime';

const before = new Set(Reflect.ownKeys(globalThis));
let failures = 0;

async function test(name, expected, run) {
  let result;
  try { result = await run(); } catch (exn) { result = exn; }
  const ok = expected === Error ? result instanceof Error
    : JSON.stringify(result) === JSON.stringify(expected);
  if (!ok) failures++;
  console.log(`${ok ? 'ok  ' : 'FAIL'} ${name} ${ok ? '' : result?.stack ?? JSON.stringify(result)}`);
}

// a module from compile, for engines that can't import a string
const importCode = (code) => (0, eval)(`(${code.replace(/^export default /, '').replace(/;\s*$/, '')})`);

const gambit = await createGambit();
await test('gambit', [1, 4, 9], () => gambit.eval('(map (lambda (x) (* x x)) (list 1 2 3))'));
await test('gambit, bignum', '2432902008176640000', () =>
  gambit.eval('(let f ((n 20) (r 1)) (if (= n 0) (number->string r) (f (- n 1) (* n r))))'));
await test('gambit, error', Error, () => gambit.eval('(car 1)'));
await test('gambit, compile', 832040, async () => {
  await gambit.load(importCode(await gambit.compile(
    '(define (fib n) (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))', 'fib')));
  return gambit.eval('(fib 30)');
});

let output = '';
const gerbil = await createGerbil({ stdout: (text) => { output += text; } });
await test('gerbil', [1, 4, 9], () => gerbil.eval('(def (sq x) (* x x)) (map sq [1 2 3])'));
await test('callback and promise', [2, 3], async () =>
  (await gerbil.eval('(lambda (f) (map f [1 2]))'))(async (n) => n + 1));
await test('threads', [2, 4, 6], () => Promise.all([1, 2, 3].map((n) =>
  gerbil.eval(`(let (x ${n}) (thread-sleep! .05) (* 2 x))`))));
await test('output', 'héllo\n', async () => {
  await gerbil.eval('(displayln "héllo") (force-output)');
  return output;
});
const compiled = importCode(await gerbil.compile(`
  (export fib my-or make-adder)
  (def (fib n) (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))
  (def (make-adder n) (lambda (x) (+ x n)))
  (defrules my-or () ((_ a b) (let (t a) (if t t b))))`, 'sample'));
await test('compiled, with macros', [832040, 5], async () => {
  await gerbil.load(compiled);
  return gerbil.eval('(import :sample) (let (t 5) [(fib 30) (my-or #f t)])');
});
await test('runtime', [6765, 6], async () => {
  const { fib, 'make-adder': makeAdder } = await (await createRuntime()).import(compiled);
  return [await fib(20), await (await makeAdder(5))(1)];
});
await test('no new globals', [], () =>
  Reflect.ownKeys(globalThis).filter((key) => !before.has(key)).map(String));

console.log(failures ? `${failures} FAILED` : 'all passed');
