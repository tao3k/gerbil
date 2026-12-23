# Multicall Binaries

## Overview

The `:std/cli/multicall` module builds a single binary whose first command-line
argument selects one of several registered _entry points_ (subcommands),
like the `gerbil` binary itself, `git`, or `busybox`.
An entry point can supply a help string and a `:std/cli/getopt` specification
for parsing its arguments and displaying help. With a fixed command tree, an
application can use getopt directly. Multicall adds a registry so that each
module can contribute its command and handler when imported. The executable
selects the modules and can configure a default entry point.

```scheme
(import :std/cli/multicall)
```

Entry points are registered in a single global table, `entry-points`,
indexed by symbol. The module itself registers `help`, `meta` and `version`.

### Dispatch

`(dispatch-entry-point arg ...)` selects an entry point as follows:

1. With no arguments, call the `multicall-default` entry point with no arguments.
2. If the first argument names a registered entry point, call it with the
   remaining arguments.
3. If the default is `help`, report the unrecognized first argument on stderr and show general help.
4. If the application passed `fallback: #t`, call the `multicall-default` entry point with _all_ the
   arguments, as if its name had been typed first.
   This includes a first argument that looks like an option, such as `-w`.
5. Otherwise, raise an [`UnknownCommand`](#unknowncommand) error.

An unregistered `multicall-default` raises an "Unknown command" error naming it.
In every case the selected entry point's name is pushed, as a string,
onto `current-program` while it runs.
A registered command always takes precedence over the default: to pass a
registered command name to the default, name the default explicitly.

With the stock default, `prog` and `prog help` show general help and exit 0.
`prog typo extra` reports the typo on stderr, shows general help on stdout,
and exits 1. A non-help default rejects the typo unless fallback is enabled.
`prog help a b` follows the registered topic path without running the command.

### Example

An `otp` command where `otp github` shows codes for keys matching `github`,
while `otp help`, `otp version` and `otp add ...` remain subcommands:

```scheme
(import :std/cli/multicall :std/cli/getopt)
(export main)

(define-entry-point (keys . patterns)
  (help: "Show codes for keys matching the patterns"
   getopt: [(rest-arguments 'patterns help: "key name patterns")])
  ...)

(define-entry-point (add name secret)
  (help: "Add a key"
   getopt: [(argument 'name) (argument 'secret)])
  ...)

;; `otp` alone = `otp keys`, showing all codes; `otp github` = `otp keys github`.
(define-multicall-main default: 'keys fallback: #t)
```

`otp help` still runs the `help` subcommand. A key literally named like a
subcommand must be selected explicitly, as in `otp keys help`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`EntryPoints`](#entry-point-registry), [`entry-point`](#entry-point-registry), [`entry-points`](#entry-point-registry), [`entry-points-getopt-spec`](#entry-point-registry) | Register commands in a shared table. |
| [`define-entry-point`](#define-entry-point) | Define a named command. |
| [`define-multicall-main`](#define-multicall-main) | Define the main dispatcher. |
| [`->getopt-spec`](#-getopt-spec) | Build a parser specification. |
| [`call-entry-point`](#call-entry-point) | Invoke a registered command. |
| [`call-with-processed-command-line`](#call-with-processed-command-line) | Process the command line before dispatch. |
| [`current-program`](#current-program-and-current-program-string), [`current-program-string`](#current-program-and-current-program-string) | Inspect the current program name. |
| [`dispatch-entry-point`](#dispatch-entry-point) | Select a command. |
| [`help`](#help-meta-and-version), [`meta`](#help-meta-and-version), [`version`](#help-meta-and-version) | Provide built-in commands. |
| [`multicall-default`](#multicall-default-and-set-default-entry-point), [`multicall-default-set!`](#multicall-default-and-set-default-entry-point), [`multicall-fallback?`](#multicall-default-and-set-default-entry-point), [`multicall-fallback?-set!`](#multicall-default-and-set-default-entry-point), [`set-default-entry-point!`](#multicall-default-and-set-default-entry-point) | Choose a default command. |
| [`UnknownCommand`](#unknowncommand), [`unknown-command-error?`](#unknowncommand) | The error of an unregistered command. |
| [`raise-unknown-command`](#raise-unknown-command) | Report an unregistered command. |
| [`register-entry-point`](#register-entry-point) | Add a command to the registry. |

## Reference

### Types and templates

#### Entry point registry

```scheme def
(definstance EntryPoints (Table :symbol entry-point))
(defstruct entry-point (name function help getopt) transparent: #t)
(def (entry-points-getopt-spec (h entry-points)))
```

`entry-points` maps each registered name (a symbol) to an
`(entry-point name function help getopt)` record. The fields hold the command
name, handler procedure, help string and argument specification.
`(entry-points-getopt-spec [table])` returns a list of command specifiers
sorted by name. It uses the global registry when called without a table.

#### UnknownCommand

```scheme def
(deferror-class UnknownCommand (command program) unknown-command-error?)
```

The error of a command that names no entry point. `UnknownCommand-command` is
the command as given, a string or symbol, and `UnknownCommand-program` is the
program path as a string, such as `"prog sub"`. Its message is the line that
the command line prints, `PROGRAM: Unknown command COMMAND.`, and its irritants
are `[command]`. `unknown-command-error?` recognizes it.

### Macros

#### define-entry-point

```scheme def
(define-entry-point (id . formals) (options ...) body ...)
```

Defines the procedure `id` with the given formals and body, and registers it
as an entry point via `register-entry-point` with `id: 'id` and the options,
typically `help: string` and `getopt: spec`.
The getopt results are passed to the procedure as positional and keyword arguments.

#### define-multicall-main

```scheme def
(define-multicall-main)
(define-multicall-main ctx)
(define-multicall-main default: name opts ...)
(define-multicall-main ctx default: name opts ...)
```

Defines `main` as `call-entry-point`. An optional context identifier `ctx`
supplies the lexical context for the generated name.

For a script invoked as `gxi demo.ss`, set the display name before defining
`main` so help and diagnostics include the script that defines the commands:

```scheme
(import :std/cli/multicall :std/source)
(current-program [(this-source-file) (car (command-line))])
(define-multicall-main)
```

With `default:`, module initialization calls `set-default-entry-point!` with
the given name. An omitted `fallback:` then defaults to `#f`. The bare form
preserves the current dispatch settings.

### Procedures

#### ->getopt-spec

```scheme def
(def (->getopt-spec spec))
```

The list of getopt specifiers for the `getopt:` of an entry point, to
`(apply getopt ...)` or `(apply command ...)`: a list is flattened; a getopt
parser gives its specifiers (see `getopt->specifiers`); a
natural number `n` gives `n` positional `argument`s `arg1` ... `argn`; `#f`
gives a `rest-arguments` named `rest`, which describes the unparsed arguments
in `help`. Anything else is an error.

#### call-entry-point

```scheme def
(def (call-entry-point . args))
```

`(begin-print-exit (apply dispatch-entry-point args))`: dispatches, then prints
the result and exits with a status reflecting it, printing any error and
exiting with status 2 (see `:std/cli/print-exit`). An `UnknownCommand` is the
exception: it prints only its message, one line on stderr, and exits with
status 1, as `help` does for an unknown topic.

#### call-with-processed-command-line

```scheme def
(def (call-with-processed-command-line processor command-line function))
```

Parses the list of strings `command-line` with `processor` and calls
`function` with the selected path and parsed hash for a command tree, or with the
corresponding positional and keyword arguments for a leaf
(see [getopt](getopt.md)). `processor` is a getopt parser, or a spec for
`->getopt-spec` to make one from, except that `#f` calls `function` with
`command-line` itself, unparsed, options included.

#### current-program and current-program-string

```scheme def
(def current-program (make-parameter [(car (command-line))]))
(def (current-program-string (program (current-program))))
```

`current-program` holds the program name and the successive subcommands used
to invoke the current entry point, most recent first; the dispatcher pushes the
selected entry point's name. `current-program-string` returns them in order,
separated by spaces, for usage and help messages.

#### dispatch-entry-point

```scheme def
(def (dispatch-entry-point . args))
```

Dispatches the string arguments as described in [Dispatch](#dispatch) and returns the
entry point's result. Errors, including getopt errors, propagate to the caller.
Use this to call the dispatcher from your own `main` or from tests.

#### help, meta and version

```scheme def
(def (help . topics))
(def (meta))
(def (version all?: (all? #f) layer: (layer #f)))
```

Predefined entry points: `help` prints the build manifest and help for all
entry points or the deepest recognized command in the topic path. An unknown
topic at any depth prints the recognized path and first unknown token on
stderr and returns zero values (exit 1 through `main`). A direct call to
`help` uses the current program as its root. `meta` prints the space-separated names of all
entry points, for shell completion; `version` prints the build manifest head,
all layers (`-a`), or the given layer (`-l`).

#### multicall-default and set-default-entry-point!

```scheme def
(defmutable multicall-default 'help : :symbol)
(def (multicall-default-set! (new-value : :symbol)))
(defmutable multicall-fallback? #f : :boolean)
(def (multicall-fallback?-set! (new-value : :boolean)))
(def (set-default-entry-point! (name : :symbol) fallback: (fallback? : :boolean := #f)))
```

The name of the entry point called with no arguments when no arguments are
given, and, with `fallback: #t`, with all arguments when the first argument isn't a registered
entry point (see [Dispatch](#dispatch)).

`multicall-fallback?` says whether an unrecognized first argument goes to the
default entry point. `multicall-default-set!` and `multicall-fallback?-set!`
change one setting each. `set-default-entry-point!` sets both, and resets the
fallback to `#f` unless `fallback:` is given. These are global settings, not
parameters.

#### raise-unknown-command

```scheme def
(def (raise-unknown-command command (program (current-program-string))))
```

Raises an [`UnknownCommand`](#unknowncommand) for `command`, a string or
symbol, and `program`. The dispatcher calls this when neither a registered entry point nor
the fallback handles a command, and when `multicall-default` is not
registered.

#### register-entry-point

```scheme def
(def (register-entry-point function
                           id: (id #f) name: (name #f) help: (help #f)
                           getopt: (getopt #f)))
```

Registers `function` as the entry point named `(make-symbol name)`, or if no
`name` is given, the symbol made of the `easy-shell-character?` characters
(from `:std/cli/shell`) of `id`.
`getopt` is any spec accepted by `->getopt-spec`: a list of getopt specifiers,
a `getopt` parser, a natural number, or `#f` (the default) to pass the command
line to `function` unparsed. It parses the command line for dispatch and
describes the entry point in `help`. For a parser with subcommands, the
handler receives two arguments: the selected path (a list of symbols relative
to the entry point) and the parsed options hash, including positional arguments
by id. For example, `tree leaf x` gives the `tree` handler the path `(leaf)`.
