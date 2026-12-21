# gambit-scheme

[Gambit Scheme](https://gambitscheme.org) and its compiler, in JavaScript. It runs in
browsers, workers and node, it adds nothing to the global scope, and a page can have as many
as it wants.

```js
import { createGambit } from 'gambit-scheme';

const gambit = await createGambit();

await gambit.eval('(+ 1 2)');                          // 3
await gambit.eval('(define (square x) (* x x))');
await gambit.eval('(map square (list 1 2 3))');        // [1, 4, 9]
```

## Functions

Procedures become functions that return promises, and JavaScript functions are procedures
in Scheme. Scheme waits for the promises that they return.

```js
const square = await gambit.eval('square');
await square(12);                                      // 144

const each = await gambit.eval('(lambda (f) (map f (list 1 2 3)))');
await each((n) => n + 1);                              // [2, 3, 4]
```

An error in Scheme rejects the promise.

## Compile

Compiled code is much faster than `gambit.eval`. `compile` returns the source of a
JavaScript module. Save it, as part of your build:

```js
const code = await gambit.compile('(define (fib n) ...)', 'fib');
fs.writeFileSync('fib.js', code);
```

Then load it, without the compiler. This doesn't need `eval`.

```js
import fib from './fib.js';
await gambit.load(fib);
await gambit.eval('(fib 30)');                         // 832040
```

The compiler is in a file of its own, which is only loaded on the first call of `compile`.
To use the native compiler instead, give the output of `gsc -target js` to `toModule` from
`gambit-scheme/module`. It has to be the same version of Gambit.

## Options

```js
const gambit = await createGambit({
  stdout: (text) => { output.textContent += text; },   // the default is console.log
  stderr: (text) => {},                                // the default is console.error
  env: { NAME: 'value' }                               // for (getenv "NAME")
});
```

## Files

Scheme sees a file system in memory, `gambit.fs`, with functions such as `writeFileSync`,
`readFileSync`, `readdirSync` and `unlinkSync`.

```js
gambit.fs.writeFileSync('/hello.scm', '(define greeting "hello")');
await gambit.eval('(load "/hello.scm") greeting');     // "hello"
```

In node, it can also read the real files. It never changes them.

```js
import fs from 'fs';
const gambit = await createGambit({ disk: fs });
```

## Limits

- The libraries in Gambit's `lib` directory, such as `(srfi 1)`, aren't included, so
  `import` and `define-library` don't work yet.
- With a content security policy that forbids `eval`, all of the above works, but not
  Gambit's forms for strings of JavaScript, such as `##host-eval`.
- Very deep recursion that isn't a loop can overflow the JavaScript stack, after which that
  Gambit can't be used anymore. In node, `--stack-size` helps.
- Vite and rollup warn about `eval`. It is never called: it keeps other minifiers from
  spending minutes on code that is already minified.
