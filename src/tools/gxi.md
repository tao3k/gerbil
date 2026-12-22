# gxi — Interpreter

```text
gerbil interactive [options] [file | :module | -] [argument ...]
gxi [options] [file | :module | -] [argument ...]
```

With no arguments `gxi` opens a REPL. A file argument loads a script.
A module name beginning with `:` imports a module. If the script defines
`main` or the module exports it, the interpreter calls it with the remaining
arguments as strings.

```sh
gxi -e '(displayln (+ 20 22))'
gxi -L :std/format -e '(displayln (format "answer = %a" 42))'
gxi -L :std/format -
```

The first two commands print `42` and `answer = 42`. The final `-` in the
third command enters the REPL after importing `:std/format`.

| Option | Effect |
| --- | --- |
| `-l`, `--lang module` | Choose the language before evaluating any forms. |
| `-L`, `--load module-or-file` | Import a module or load a file before continuing. |
| `-e`, `--eval expression` | Evaluate one expression. Repeat to evaluate several in order. |
| `-v`, `--version` | Print the system version. |
| `-h`, `--help` | Show usage. |

Use [gerbil env gxi](gxpkg.md#env) to work with a project's compiled
libraries. For a module deployed without its expansion metadata, use
[gxrun](gxrun.md).
