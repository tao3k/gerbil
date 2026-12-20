# Evaluating code at runtime

`eval` evaluates a form in the interaction environment. It can't see
the lexical scope of its caller. Try this at the prompt.

```scheme
(def scale 2)
(let (scale 10)
  (eval '(* 3 scale)))               ; 6
```

The symbol `scale` in the quoted form resolves to the top-level binding.
The local binding would have been visible to an ordinary reference in
the body of the `let`. To use it here, pass it as an argument.

```scheme
(let (scale 10)
  ((eval '(lambda (n) (* 3 n))) scale))  ; 30
```

This distinction is useful when embedding Gerbil in an application.
Have the user supply a procedure and give it the application data as
ordinary arguments. You can evaluate the code once and call the
procedure many times.

## A compiled program with a user-supplied policy

Suppose a program reads a file containing a predicate that selects
events. Save the predicate in `select.scm`.

```scheme
(lambda (event)
  (eq? (car event) 'miss))
```

Here is the whole program, `events.ss`.

```scheme
(import :gerbil/expander)
(export main)

(def (read-policy path)
  (let (form (call-with-input-file path read))
    (: (eval form) :procedure)))

(def (main path)
  (gerbil-load-expander!)
  (let (accept? (read-policy path))
    (for-each
     (lambda (event)
       (when (accept? event)
         (displayln (cadr event))))
     [['hit "/"] ['miss "/lost"] ['hit "/index"]])))
```

```sh
gxc -exe -o events events.ss
./events select.scm
```

The program prints `/lost`. Change `'miss` to `'hit` in `select.scm`
and run the same binary again. The policy now selects `/` and `/index`.

The import links the expander into the program. `gerbil-load-expander!`
initializes it so that `eval` can expand Gerbil forms. The interpreter
already does this at startup. The cast checks that the result is a
procedure. Its arity is checked when the program calls it.

The expander loads module interfaces at runtime, starting with
`:gerbil/core`. If you deploy the executable away from its installation,
include the matching libraries on its [load path](./env-vars.md#gerbil_loadpath).
When testing an uninstalled build, run the program through the
checkout's `./run.sh` as well as compiling it there.

## Names and modules

A definition in a compiled module has a module binding. Writing its
unqualified name inside a quoted expression doesn't capture that binding.
For example, `(eval '(read-policy "select.scm"))` doesn't refer to the
private definition in `events.ss`.

For a policy that needs a library, import the library into the
interaction environment after loading the expander. For example,
`(eval '(import :std/format))` makes `format` available to subsequent
evaluations. For a policy that needs one of your private procedures,
pass it as another argument. That keeps the interface independent of
the module's compiled names.

Only evaluate code you trust. A predicate read this way can perform I/O,
load libraries and modify state with the privileges of the running program.
If all you need is a list of event names, use `read` and validate the data.
