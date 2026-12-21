# #lang :javascript: notes for agents

Read [javascript.md](../javascript.md) first; it's the whole reference. The parser has [notes of its own](parser/AGENTS.md).

## Layout

| | |
|---|---|
| `../javascript.ss` | the prelude: what `#lang :javascript` uses |
| `reader.ss` | text to a list of forms, at phase 1 |
| `parser.ss`, `parser/` | text to structs |
| `compiler.ss` | structs to forms. The comment at its top says how statements work |
| `types.ss` | which local variables are always numbers, for the compiler |
| `ordered.ss` | a hash table in the order of insertion |
| `object.ss` | objects, shapes, functions, arrays, and reading and writing properties |
| `operator.ss` | type conversion and operators |
| `cache.ss` | inline caches for properties, methods and `new` |
| `runtime.ss` | what compiled code calls: calls, classes, iteration, generators, `try` |
| `promise.ss` | promises, async functions, the event loop |
| `pattern.ss`, `unicode.ss` | regular expressions as closures, and the tables for `\p{...}` |
| `normalize.ss` | `String.prototype.normalize` |
| `builtins/` | the global variables. `define.ss` has the macros |
| `repl.ss` | the REPL, which also runs files |
| `test/` | programs, and next to each what node prints for it |

## Decisions

- **Functions are plain procedures**, so a call is a call in Gerbil, and code is as fast as Scheme. There's no hidden `this`
  argument. A function that mentions `this` is a `JSFunction` with a `method` that takes `this` first, and it's stored in
  properties like that (`stored-value`). As a value it's always the procedure (`property-value`). Its JSFunction is found in a weak table.
- **Code from the compiler only uses names with the prefix `js%`**, and variables of its own that start with or contain `%`. These can't be
  identifiers, so a program can define `list` or `if_`, and nothing clashes.
- All parameters are optional, and there's always a rest. gxc makes Gambit's `#!optional` of that for C, so a call doesn't make a list.
- **No continuations for `return`, `break` and `continue`.** Each statement is compiled with the code for what follows. Continuations are
  only for generators and async functions.
- A variable only gets the check for use before its declaration if that's possible from the text (`lexical-names`).
- **`length` and `name` aren't with the closure**, but in a table by its code (`described` in `object.ss`), so that making a closure costs nothing.
  They become properties on first use. A function that's only called isn't described at all (`value-names`), as Gambit then knows its calls.
- **A site in the code caches where a property is** (`cache.ss`). An entry is valid as long as the object has the shape, and the
  prototypes up to the property are the same and have the same shapes. So nothing is told when a prototype changes. It's only right if
  a shape says everything about a property but its value: a change of flags has to make another shape, and an exotic object has to start
  with `exotic-shape` or a shape of its own, never `empty-shape`.
- The sites are variables of the module, not literals, as those of a compiled module are constants, and the garbage collector may not look in them for pointers.
- Keys are a fixnum, an interned symbol, or a JSSymbol. Use `string->key` or `to-key`, never `string->symbol`.
- Objects that behave differently implement the interface `Exotic`. Only a Proxy is also known to `find-property`, as it needs `this`.
- A Proxy for a function is a procedure, whose JSFunction has the JSProxy as its prototype.
- `import * as ns` is an import with the prefix `ns%`, and `ns.x` a variable. There's only an object if `ns` is used in another way.
- Operators and `a[i]` are macros for the usual case, with fixnums or an element that's there, and call a procedure for the others.
  With `(wide?)` a fixnum has enough bits for 32-bit operators, which isn't so in JavaScript.
- **Local variables that are always numbers have a type** (`types.ss`): `int` is a fixnum, `float` a flonum, and `number` one of both. It comes
  from all the assignments, which are in the scope of the declaration. Operators on them become `int<`, `float+` and so on, without
  checks, so a wrong type isn't an error but garbage. A parameter, a BigInt, a name that is declared twice in the scope, and
  one that can be read before it has a value have no type. An `int` only stays one with the `++` of `for (let i = ...; i < n; i++)`, where `n` is an
  `int` and nothing else assigns `i`, and the same with `--` and `>`. Any other step or sum is checked, as a fixnum can have more
  bits than 2^53, and a Number past that rounds.
- Assignments `o.a = 1; o.b = x;` one after the other become one `cached-put-all!` if the values can't do anything (`put-group`), so a constructor
  checks the prototypes once.
- Typed arrays read the memory of the `u8vector` directly, with the `read` and `write!` of their Kind. In JavaScript and on a big-endian
  machine these are `general-read` and `general-write!`.
- The elements of an array can be a plain procedure where a property has the JSFunction. So `a[0]()` uses `get-method`.
- Bytes are a `u8vector`. The `convert` of a typed array's Kind runs before the size is checked, as it can call the program.
- A top-level `var` is defined where it's declared if nothing uses it before (`module-direct-vars`), and otherwise first.
- A builtin that a module assigns, as in `Number = 12`, gets a variable of that module (`own-global`), as Gerbil doesn't assign
  imported names. So other modules, and `(5).constructor`, still have the builtin.
- Expected output in `test/` is from node, and not from us.

## Traps

- `[x . (f y)]` is a list of three elements, not a `cons`.
- `undefined?`, `nullish?` and `done?` are macros, so they can't be arguments.
- In a lambda, `_` can be there only once: not `(lambda (_ x . _) ...)`.
- `'||` is the empty symbol; `||` the operator is `(string->symbol "||")`.
- The arguments of a call are evaluated in no fixed order in Gerbil. In `compiler.ss`, use `in-order`.
- A macro that uses an argument twice doubles the code of nested calls at each level. Use `in-variables` for its arguments.
- A literal `#f` as a procedure is an error of types when it's compiled, even if the call never runs.
- A literal can't be mutated in compiled code, though it works in the interpreter. `described` uses `##vector-set!` for that.
- The `.ssi` of a compiled module calls `load-module`, so `../javascript.ss` has to export it. Programs that only run interpreted
  don't show such mistakes, so there's also `javascript-compiled-test`.
- `js===` isn't `eq?` for a flonum: NaN can be the same object on both sides.
- gxc knows types, and refuses a call of a variable that can't be a procedure where JavaScript has a TypeError when it runs,
  as in `const f = 5; f()`. So calls of a variable go through `js%callee`, which hides the type.
- `:gerbil/core` doesn't have `HashTable`, so import it from `:gerbil/runtime/hash`. Its `Promise` is a type, so `../javascript.ss` leaves it out.
- After a change in `object.ss`, rebuild everything after it in `../build.ss`, as it has macros.

## Checking a change

Run `./build.sh test lang/javascript-test.ss`. For a new program, put it in `test/`, and make the `.txt` with node, from the same
file without its first line.

## Not there yet

- What is listed under [Differences](../javascript.md#differences).
- In random samples of test262 (run on the language, not only on the parser), 86% to 89% of the tests pass. Most of the rest
  is under Differences. Known bugs: a static method with the name `prototype` should be an error, and a getter whose key is a
  symbol has no name. `Object.getOwnPropertyNames(f)` doesn't list a `prototype` that nothing used yet.
- The JavaScript target of Gerbil wasn't tried.
- Caches for getters and setters, and for `new` of a function that isn't a class, which still looks up its `prototype`.
- Parameters, properties and elements have no type, so arithmetic with them checks each time, and a flonum in a variable that isn't typed is a new object.
- `normalize` makes fixnums up to 2^53 where the compiler runs, which has to be looked at for the JavaScript target. `o[key]` with a string interns it each time.
