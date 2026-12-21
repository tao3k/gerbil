# gerbil-loader

Import [Gerbil Scheme](https://cons.io) modules in JavaScript. What a module exports is
what you can import.

```sh
npm install gerbil-scheme
npm install --save-dev gerbil-loader
```

```scheme
;; fib.ss
(export fib make-adder greeting)
(def (fib n) (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))
(def (make-adder n) (lambda (x) (+ x n)))
(def greeting "hello")
```

```js
import { fib, makeAdder, greeting } from './fib.ss';

await fib(30);                                         // 832040
await (await makeAdder(5))(1);                         // 6
greeting;                                              // "hello"
```

The modules are compiled when you build, so you don't need to install Gerbil, and the page
only gets Gerbil's runtime.

## vite and rollup

```js
// vite.config.js
import gerbil from 'gerbil-loader/vite';
export default { plugins: [gerbil()] };
```

## webpack and rspack

```js
// webpack.config.js
export default {
  module: { rules: [{ test: /\.ss$/, use: 'gerbil-loader' }] }
};
```

## What you get

- **Functions** return promises. You can give them JavaScript functions as callbacks.
- **Values** are copied when the module is loaded. A later `set!` in Gerbil doesn't change
  them in JavaScript.
- **Lists** become arrays, but arrays become vectors. Use `vector->list` in Gerbil if you
  need a list.
- **Macros** aren't exported to JavaScript. Other Gerbil modules can use them.

## Names

Each export has its own name and one in camel case:

| Gerbil | JavaScript |
|---|---|
| `make-adder` | `makeAdder` |
| `string->list` | `stringToList` |
| `point?` | `isPoint` |
| `reset!` | `reset` |

If two exports would get the same name in camel case, or another export has that name
already, there is only the exact one, which always works:

```js
import { "make-adder" as makeAdder } from './fib.ss';
```

## Modules

Gerbil modules can import each other by path, `(import "util")`, and if there is a
`gerbil.pkg` with `(package: my/app)`, by name, `(import :my/app/util)`. The standard
library, `:std/...`, comes from gerbil-scheme: the loader imports each of its modules that
your code imports from `gerbil-scheme/std/...`, so the bundle only has those. The modules that
need C, such as `:std/ffi` and processes, aren't there.

They all run in one Gerbil, also when you import them from different JavaScript files. To
use it yourself:

```js
import { gerbil } from 'gerbil-scheme/shared';
```
