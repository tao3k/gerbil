# JavaScript in Gerbil

Use `#lang :javascript` to write a Gerbil module in JavaScript. Compile it
like any other Gerbil module. Gerbil and JavaScript modules can import
each other.

```javascript
#lang :javascript
import { "string-upcase" as upcase } from ":gerbil/core";

export class Greeter {
  #count = 0;
  constructor(name) { this.name = name; }
  greet() { return `${upcase("hello")}, ${this.name} (${++this.#count})`; }
}
export const total = xs => { let sum = 0; for (const x of xs) sum += x; return sum; };
```

```scheme
(import "./greeter.js" (only-in :javascript js-new js-call))
(def g (js-new Greeter "Ada"))
(js-call g 'greet)     ; => "HELLO, Ada (1)"
(total [1 2 3])        ; => 6, as a list is iterable
```

The first line is `#lang :javascript`. The name of the file can end in `.js`, and then it's part of the name in an `import`.
The syntax is that of a module in ECMAScript 2026, read by [`:javascript/parser`](javascript/parser.md). So the code is always strict,
and `await` works at the top level.

- [Values](#values): what each type of JavaScript is in Gerbil
- [Using Gerbil from JavaScript](#using-gerbil-from-javascript)
- [Using JavaScript from Gerbil](#using-javascript-from-gerbil): `js-new`, `js-call`, `js-get`, `js-put!`, `js-await`
- [Global Variables](#global-variables)
- [The REPL](#the-repl)
- [Differences](#differences): what isn't there, and what is different on purpose

## Values

| JavaScript | Gerbil |
|---|---|
| `undefined` | `#!void` |
| `null` | `'()` |
| `true`, `false` | `#t`, `#f` |
| Number | a fixnum up to 2⁵³ - 1, or a flonum. Which of them isn't visible in JavaScript |
| String | a string, where an element is a code point |
| BigInt | a struct with an integer |
| Symbol | a struct, and not a symbol of Gerbil |
| function | a procedure. All parameters are optional, and it takes any number of arguments |
| class | a procedure that raises a `TypeError`, as it needs `new` |
| object | a struct with a prototype |
| Array | a struct with a vector |
| Error | an object that is also an `Error` of `:std/error` |
| ArrayBuffer, typed array | a struct with a `u8vector` |
| variable, `export` | a variable with the same name. `export default` is `default` |

## Using Gerbil from JavaScript

A specifier that starts with `:` is a module of a library, and any other is a file, as a string is in Gerbil's `import`. Names that aren't an
identifier in JavaScript are a string:

```javascript
import { iota, "hash-ref" as hashRef } from ":gerbil/core";
import { "make-point" as Point, "Point::t" as PointClass } from "./shapes";
```

- Procedures are called as they are. Their number of arguments is checked, so wrap one before it's a callback:
  `xs.map(x => add1(x))`, as `map` passes three arguments.
- `new f(x)` works for any procedure that returns an object, such as the constructor of a struct.
- `object.slot` reads a slot of a struct or class, `object.slot = x` sets it, and `object.method(x)` calls a method.
- `x instanceof PointClass` works with the type of a class, whose name ends in `::t`.
- Lists, vectors, strings and hash tables work in `for (... of ...)`, `...spread`, and patterns. A hash table gives arrays
  with a key and a value.
- `catch` gets any object that was raised. An `Error` of Gerbil is an `instanceof Error` and has a `message`. Errors of the
  system become a `TypeError`, `RangeError` or `ReferenceError`.
- Only the [global variables](#global-variables) are there without an `import`. Any other name that isn't defined is an error when
  the module is compiled, except in `typeof name`, which is `"undefined"`.
- `import * as ns from "./shapes"` imports all variables. `ns.f(x)` is as fast as `f(x)`, and `ns["make-point"]` works for any name. A name
  after the dot that the module doesn't export is an error when the program is compiled.
- `import("./shapes")` needs a literal string. The module is loaded with the others, and not when the call runs.
- `new Uint8Array(v)` with a `u8vector` has the same bytes, and not a copy.

Macros can't be used.

## Using JavaScript from Gerbil

A function is a procedure, so call it. For objects, `:javascript` exports these. A key is a symbol, a string or an integer.

```scheme
(js-new class arg ...)          ; new class(arg, ...)
(js-call object key arg ...)    ; object[key](arg, ...)
(js-get object key)             ; object[key]
(js-put! object key value)      ; object[key] = value
(js-await promise)              ; runs the event loop until it's settled
(js-bytes object)               ; the u8vector of an ArrayBuffer, typed array or DataView
```

`js-await` returns the value of a promise, or raises its reason. An async function only goes on while the event loop runs. That's in
`js-await`, and at the end of each module in JavaScript, until no timers or jobs are left.

Import them with `only-in`, as the module also has everything that the code of a program in JavaScript needs.

## Global Variables

Values and functions: `undefined`, `NaN`, `Infinity`, `globalThis`, `isNaN`, `isFinite`, `parseInt`, `parseFloat`, `encodeURI`,
`encodeURIComponent`, `decodeURI`, `decodeURIComponent`.

Objects: `Math`, `JSON`, `Reflect`.

Classes: `Object`, `Function`, `Array`, `String`, `Number`, `Boolean`, `Symbol`, `BigInt`, `RegExp`, `Date`, `Map`, `Set`, `WeakMap`,
`WeakSet`, `Iterator`, `Promise`, `Proxy`, `ArrayBuffer`, `DataView`, and the twelve typed arrays from `Int8Array` to `Float64Array`.
The errors are `Error`, `TypeError`, `RangeError`, `ReferenceError`, `SyntaxError`, `URIError`, `EvalError` and `AggregateError`.

From outside of ECMAScript: `console` with `log`, `info`, `debug`, `warn` and `error`, `setTimeout`, `setInterval`, `clearTimeout`,
`clearInterval`, `queueMicrotask`, `structuredClone`, `performance.now()`, and `TextEncoder` and `TextDecoder` for UTF-8.

## The REPL

```shell
gxi src/lang/javascript/repl.ss            # a REPL
gxi src/lang/javascript/repl.ss program.js # runs a file
```

Input goes on over several lines until it's complete, and an empty line ends it early. `import` and `await` work. Variables stay,
and can be declared again. Ctrl-D ends it.

## Differences

Not there:

- a string with one half of a surrogate pair, which is an error when the module is compiled
- `import()` of something that isn't a literal string
- `Intl`, `WeakRef`, `FinalizationRegistry`, `SharedArrayBuffer`, `Atomics`, an ArrayBuffer that can be resized
- `eval`, and `Function` with text

Different:

- The elements of a string are code points, so `"😀".length` is 1 and not 2.
- Arrays have no holes: what wasn't set is `undefined`, and `in` finds it.
- `null` is the empty list, so `for (x of null)` does nothing.
- The methods of `Array.prototype` work on a copy if `this` isn't an array, and write it back. Subclasses get a plain array from
  `map` and the like.
- A new property of `globalThis` isn't a variable.
- `Date` uses the time zone in `TZ` or `/etc/localtime`, and shows its short name, such as `PST`. The methods `toLocale...` always
  write dates as in America, and ignore their arguments.
- There are no objects around primitive values: `new Number(1)` is `1`.
- An element of an array can't have a getter or setter, and is always writable, enumerable and configurable, unless the array is frozen.
- `super(...)` calls the class in `extends`, also after `Object.setPrototypeOf` has changed it.
- `arguments` doesn't change with the parameters, as always in strict code, and a function's `toString` doesn't show its code.
- The methods of `Promise` don't use a `then` or `resolve` that a program has replaced.
- Modules can't import each other in a circle.
- `console.log` breaks lines a bit differently than node.
