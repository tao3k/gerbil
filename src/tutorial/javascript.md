<!-- Made from src/gerbil/js/README.html, the tutorial of the REPL, with pandoc. Keep the two in step. -->

# Gerbil in JavaScript

The REPL of this site is [Gerbil Scheme](https://cons.io), compiled to
JavaScript and running entirely in your browser. It can use everything the page can: the DOM,
`fetch`, timers and any JavaScript library. This tutorial starts with a little
Gerbil and then shows the ways to use JavaScript from it.

Press **run** on an example to send it to the REPL, which opens at the bottom of the page. The lines without a
`>` are the results. Go from top to bottom, as later examples use the
definitions in earlier ones.

1.  A little Gerbil
2.  JavaScript with a backslash: SIX
3.  Strings of JavaScript: `##host-eval`, `##host-exec`,
    `##host-decl`
4.  Callbacks, promises and errors
5.  How values convert
6.  Example: a counter
7.  Compile a module
8.  The standard library and the network
9.  Reference: all the `##host-` forms
10. Keys and limits

## 1. A little Gerbil

A call is a list with the procedure first, so JavaScript's `f(x, y)` is
`(f x y)`, and operators are ordinary procedures. `def` defines
variables and procedures, and everything is an expression.

```scheme
> (+ 1 2 3)
6
> (def (square x) (* x x))
> (square 12)
144
> (map square [1 2 3])
(1 4 9)
> (if (> 2 1) "yes" "no")
"yes"
```

`lambda` is JavaScript's `=>`, and `let` makes local
variables. Integers are as large as they need to be.

```scheme
> (map (lambda (x) (+ x 1)) [1 2 3])
(2 3 4)
> (let ((a 3) (b 4)) (+ (square a) (square b)))
25
> (expt 2 100)
1267650600228229401496703205376
```

There are hash tables, pattern matching, classes with methods, and macros, which add new
syntax to the language.

```scheme
> (def ages (hash (ann 31) (bob 27)))
> (hash-get ages 'bob)
27
> (match [1 2 3] ([first . rest] (list first rest)))
(1 (2 3))
> (defclass Point (x y))
> (defmethod {sum Point} (lambda (self) (+ (Point-x self) (Point-y self))))
> {sum (Point x: 3 y: 4)}
7
> (defrules unless* () ((_ test body) (if test #f body)))
> (unless* (= 1 2) "different")
"different"
```

On this site, `(@doc name)` shows the documentation of a name:

```scheme
> (@doc hash-ref)
```

## 2. JavaScript with a backslash: SIX

A backslash switches to *SIX*, the Scheme Infix eXtension, until the end of the
expression. It is JavaScript syntax, and it runs as JavaScript.

```scheme
> \1+2*3
7
> \Math.max(3,10,7)
10
> \"gerbil".toUpperCase()
"GERBIL"
> \[1,2,3].map(n => n*n)
#(1 4 9)
```

Inside it, another backslash switches back to Scheme, for one expression. This is how to
pass values to JavaScript, and it works in procedures and macros too.

```scheme
> (def x 20)
> \Math.sqrt(\(* x 5))
10
> (def (root n) \Math.sqrt(\n))
> (map root [1 4 9])
(1 2 3)
```

JavaScript functions are procedures in Gerbil, so they can be given a name.

```scheme
> (def js-max \Math.max)
> (js-max 1 5 3)
5
```

Objects, arrow functions, spread, optional chaining, `??` and regular
expressions are as in JavaScript. An object that comes back to Gerbil is a
`#<foreign>`, so take what you need from it in JavaScript.

```scheme
> \({name: "gerbil", legs: 4}).legs
4
> \({x: \x}).x
20
> \[1,2,3].map((n, i) => n*i)
#(0 2 6)
> \Math.max(...[3,10,7])
10
> \(undefined?.length ?? 0)
0
> \"a-b-c".replace(/-/g,"+")
"a+b+c"
```

A template literal is in backquotes, as in JavaScript. Inside it, `${…}` is
JavaScript, so `${\x}` is the value of a Scheme expression.

```scheme
> (def name "gerbil")
> \(`Hello, ${\name}!`)
"Hello, gerbil!"
> \(`x is ${\x}, and twice that is ${\(* 2 x)}`)
"x is 20, and twice that is 40"
> \(`${(\name).toUpperCase()} is ${\x} years old`)
"GERBIL is 20 years old"
```

SIX is a subset of JavaScript. Keep these rules in mind:

- **Spaces end the expression**, except in brackets. Write `\a+b` or
  `\(a + b)`, not `\a + b`.
- The backslash inside reads one Scheme datum, which ends at a space or a bracket, so
  `\x*2` is a variable with the name `x*2`, and `\a.b`
  one with the name `a.b`. Write `\(\x)*2` and
  `(\a).b`.
- Write `\typeof(x)`, with brackets.
- The body of an arrow function in braces has the statements of SIX, such as
  `return`, but not `const`, `let` or `class`,
  and there is no `import`. For these, use a string, as in the next
  section.

```scheme
> \(1 < 2 ? "less" : "more")
"less"
> \(\x)*2
40
> \typeof(1)
"number"
> \((n => { return n + 1; })(41))
42
```

## 3. Strings of JavaScript

`##host-eval` takes any JavaScript expression as a string and returns its value.
`@1@` stands for the first argument after the string, `@2@` for the
second and so on. The arguments are Scheme expressions.

```scheme
> (##host-eval "@1@ + @2@" 1 2)
3
> (##host-eval "[...@1@].reverse().join('')" "gerbil")
"libreg"
> (map (##host-eval "(n) => n ** 2") [1 2 3])
(1 4 9)
> (##host-eval "JSON.stringify({name: @1@, tags: @2@})" "x" ["a" "b"])
"{\"name\":\"x\",\"tags\":[\"a\",\"b\"]}"
```

`##host-exec` is for statements. It returns nothing, and its variables are local.

```scheme
> (##host-exec "for (let i = 0; i < @1@; i++) console.log('line ' + i);" 3)
> (##host-exec "document.title = @1@;" "Hello from Gerbil")
> \document.title
"Hello from Gerbil"
```

`##host-decl` adds declarations to the page, for use in all the other
forms. It takes no arguments.

```scheme
> (##host-decl "function greet(name) { return `Hello, ${name}!`; }")
> \greet("world")
"Hello, world!"
> (##host-eval "greet(@1@)" "Gerbil")
"Hello, Gerbil!"
```

These three also have names without the `##`: `host-eval`,
`host-exec` and `host-decl`.

## 4. Callbacks, promises and errors

A Scheme procedure can be used wherever JavaScript wants a function.

```scheme
> (def clicks 0)
> (def button \document.createElement("button"))
> \(\button).addEventListener("click", \(lambda (event) (set! clicks (+ clicks 1))))
> \(\button).click()
> \(\button).click()
> clicks
2
```

In JavaScript such a function always returns a promise, so methods that need the
answer at once, like `sort` or `filter`, can't use it. Use a
JavaScript function for those, or `await` the result.

```scheme
> (##host-eval "await @1@(5)" square)
25
```

In the other direction there is nothing to do: Gerbil waits for a promise and
returns its value. Other Scheme threads run in the meantime.

```scheme
> \fetch("index.html").then(function (r) { return r.status; })
200
> (##host-eval "new Promise((resolve) => setTimeout(() => resolve('done'), 200))")
"done"
```

A JavaScript exception, or a promise that fails, is an error in Gerbil. If nothing
catches it, the prompt shows a number, such as `1>`; type `,t` to
get back to the top.

```scheme
> (with-catch error-message (lambda () (##host-eval "nope.x")))
"ReferenceError: nope is not defined"
> (with-catch error-message (lambda () (##host-exec "throw new Error('boom');")))
"Error: boom"
```

## 5. How values convert

| Gerbil | to JavaScript | and back |
|----|----|----|
| fixnum, flonum | number | an exact integer if it is whole and within ±2<sup>29</sup>, or else a flonum |
| larger integer | number, so it loses digits | a `BigInt` becomes an exact integer |
| fraction, `1/2` | number | flonum |
| `#t`, `#f` | boolean | the same |
| string | string | string |
| symbol, keyword | string | string |
| character | number, its code | integer |
| vector, list | array | vector |
| `u8vector`, `f64vector` and so on | `Uint8Array`, `Float64Array` and so on | the same |
| `(void)` | `undefined` | `(void)` |
| `#<absent>` | `null` | `#<absent>` |
| procedure | function that returns a promise | procedure |
| class instance, Gerbil hash table | the Scheme object itself | the same object |
| `#<foreign>` | the JavaScript object in it | any other object, such as a DOM element, becomes a `#<foreign>` |

```scheme
> (##host-eval "@1@" '(1 "two" three))
#(1 "two" "three")
> (##host-eval "[true, undefined, 1.5, 2n ** 70n]")
#(#t #!void 1.5 1180591620717411303424)
> (##host-eval "new Uint8Array([1, 2])")
#u8(1 2)
```

Two procedures stop the conversion. `(scheme obj)` passes a Scheme object through
JavaScript unchanged, and in JavaScript `foreign(obj)` returns an object to Gerbil
unchanged.

```scheme
> (##host-eval "@1@" (scheme '(1 2)))
(1 2)
> (def js-array (##host-eval "foreign([1, 2, 3])"))
> (##host-exec "@1@.push(4);" js-array)
> \(\js-array).length
4
```

## 6. Example: a counter

This puts a button in the box below. The REPL is in a frame of this page, so it reaches the box through `parent`. Try it, then change it.

<div id="playground" style="border: 1px dashed; padding: 1rem; margin-left: 2rem; min-height: 1.5rem"></div>

```scheme
> (def count 0)
> (def (element tag) \document.createElement(\tag))
> (def (text! node str) \(\node).textContent=\str)
> (def counter (element "button"))
> (def (show!)
    (text! counter (string-append "clicked " (number->string count) " times")))
> (def (clicked! event)
    (set! count (+ count 1))
    (show!))
> (show!)
"clicked 0 times"
> \(\counter).addEventListener("click", \clicked!)
> \parent.document.querySelector("gerbil-doc").shadowRoot.getElementById("playground").replaceChildren(\counter)
```

## 7. Compile a module

The Gerbil compiler is here too. Modules are files, and you can make one in the editor with
the **+** tab or write it from the prompt:

```scheme
> (call-with-output-file "/hello.ss"
    (lambda (port)
      (display "package: demo
  (export greet twice)
  (def (greet name) (string-append \"Hello, \" name \"!\"))
  (defrules twice () ((_ expr) (begin expr expr)))" port)))
```

Import the compiler, which takes a moment the first time, then compile the module to the
directory `/lib` and import the result.

```scheme
> (import :gerbil/compiler)
> (compile-module "/hello.ss" [target: 'js output-dir: "/lib"])
> (add-load-path! "/lib")
> (import :demo/hello)
> (greet "module")
"Hello, module!"
> (twice (displayln "ha"))
ha
ha
```

The compiler turns Gerbil into the Scheme that Gambit understands, which you can read in
`/lib/demo/hello~0.scm`, also from the **+** tab. Here that Scheme is
interpreted. Add `optimize: #t` to the options for the optimizer, which takes
longer.

If a module has an error, type `,t` before you go on. Until then the prompt is
still inside that module, where even `+` may be undefined.

## 8. The standard library and the network

The modules of `:std` load when you import them, which takes a moment the first
time.

```scheme
> (import :std/encoding/json)
> (json->string (hash (name "gerbil") (tags ["a" "b"])))
"{\"name\":\"gerbil\",\"tags\":[\"a\",\"b\"]}"
```

A page can't open sockets. With a *socket proxy* that you can use, Gerbil can:
choose **Network…** in the **+** tab of the prompt, and type its address and your
token. The proxy connects to the hosts on its list, and it **can read everything**, also with
HTTPS, so only use one that you trust. Then this works, if `example.com:443` is on
the list:

```scheme
> (import :std/net/http/client)
> (Request-status (http-get "https://example.com/"))
200
```

## 9. Reference: all the \##host- forms

### Forms to use at the prompt

|  |  |
|----|----|
| `\expression` | SIX: evaluate infix JavaScript, with
`\expr` inside for Scheme values |
| `(##host-eval "expression" arg ...)` | evaluate any JavaScript
expression, with `@1@` for the first argument and so on |
| `(##host-exec "statements" arg ...)` | run statements; returns nothing |
| `(##host-decl "declarations")` | declare global functions and
variables |

In all of these, the JavaScript has to be a literal string. To run a string that you
computed, use a procedure from the next table.

### Procedures underneath

These are Gambit's primitives. They take computed strings, but they are sharp: **a
JavaScript error in them stops the prompt for good**, and you have to reload the page. They
also don't wait for promises, except where noted.

|  |  |
|----|----|
| `(##host-eval-dynamic str)` | evaluate an expression in the global
scope. If it is a function you get a procedure, and calling that is safe and waits for
promises. |
| `(##host-exec-dynamic str)` | run statements in the global scope |
| `(##host-define-function-dynamic name params expr)` | define a global
JavaScript function that returns the value of `expr`; `params` is a list
of strings |
| `(##host-define-procedure-dynamic name params stmts)` | the same, for
statements |
| `(##host-function-call name args)` | call a function made with
`##host-define-function-dynamic`; `args` is a vector |
| `(##host-procedure-call name args)` | the same, for
`##host-define-procedure-dynamic` |
| `(##host-function-memoized box)` | the box holds a string with a
function; returns it as a procedure, and evaluates the string only the first time |

```scheme
> (##host-eval-dynamic (string-append "6" "*" "7"))
42
> (def add (##host-eval-dynamic "(a, b) => a + b"))
> (add 1 2)
3
> (##host-exec-dynamic "globalThis.answer = 42;")
> \answer
42
> (##host-define-function-dynamic "area" ["w" "h"] "w * h")
> (##host-function-call "area" (vector 3 4))
12
> (##host-define-procedure-dynamic "log2" ["a" "b"] "console.log(a, b);")
> (##host-procedure-call "log2" (vector "one" "two"))
> (def double (##host-function-memoized (box "(n) => 2 * n")))
> (double 21)
42
```

### Internals

`##host-eval-expand`, `##host-exec-expand`,
`##host-decl-expand`, `##host-create-header`,
`##host-convert-param` and the counter `##host-fn-counter` are parts of
Gambit's own versions of the macros. You don't need them.

### In compiled code only

These put JavaScript directly in the output of the compiler, so they don't exist at the
prompt. They need a module that is compiled with `gxc -target js`. They are the
fastest, but nothing is converted for you: the arguments are the runtime's own objects.

|                                                   |                        |
|---------------------------------------------------|------------------------|
| `(##inline-host-expression "expression" arg ...)` | an expression          |
| `(##inline-host-statement "statements" arg ...)`  | statements             |
| `(##inline-host-declaration "declarations")`      | code at the top level of the program |

In them, convert with `@scm2host@(@1@)` for an argument and
`@host2scm@(...)` for the result:

```scheme
(def (js-upper str)
  (##inline-host-expression
   "@host2scm@(@scm2host@(@1@).toUpperCase())" str))
```

## 10. Keys and limits

|  |  |
|----|----|
| <span class="kbd">Enter</span> | send the line to the prompt |
| <span class="kbd">↑</span> <span class="kbd">↓</span> | earlier and later input |
| <span class="kbd">Ctrl</span> <span class="kbd">L</span> | clear the prompt |
| <span class="kbd">Ctrl</span> <span class="kbd">S</span> | in the editor: save the file |
| <span class="kbd">Ctrl</span> <span class="kbd">Enter</span> | in the editor: save the file and load it |

- The **+** tab in this pane makes new files. **Files are only in memory**, so
  reloading the page deletes them.
- SIX and the `##host-` forms in sections 2 and 3 only work at the prompt and in
  files that you load there, not yet in compiled modules.
