# Gerbil development with Emacs

Gerbil mode extends `scheme-mode` with indentation, font locking and
commands for working with a running Gerbil. Gambit's inferior mode adds
debugger integration. A source installation puts both Lisp files under
`share/emacs/site-lisp` in the installation prefix.

## Setup

Adjust the prefix in this example. Emacs must also be able to find the
tools used by your project's `build.ss` script on `PATH`.

```elisp
(add-to-list 'load-path "/opt/gerbil/share/emacs/site-lisp")
(require 'gambit)
(require 'gerbil-mode)
(add-hook 'inferior-scheme-mode-hook #'gambit-inferior-mode)
(setq gerbil-program-name "/opt/gerbil/bin/gxi"
      gerbil-compiler-name "/opt/gerbil/bin/gxc"
      scheme-program-name gerbil-program-name)
```

Open a `.ss` file and run `M-x run-scheme`. If another mode claims the
extension, choose `M-x gerbil-mode` or put `;;; -*- Gerbil -*-` on the
first line of the file. For an executable script it goes just after
the shebang.

The same setup works in a distribution such as Doom Emacs. Put it in
your personal configuration and make sure the Scheme module is enabled.
Loading the Lisp files from the installation keeps the mode in step
with the language version you're editing.

## From the source buffer

| Key | Command | Effect |
| --- | --- | --- |
| `C-c C-e` | `scheme-send-definition` | Evaluate the current definition at the prompt |
| `C-c C-c` | `scheme-send-region` | Evaluate the region |
| `C-c C-i` | `gerbil-import-current-buffer` | Import the file as a module |
| `C-c C-r` | `gerbil-reload-current-buffer` | Reload the source module |
| `C-c C-f` | `gerbil-compile-current-buffer` | Compile the file with `gxc` |
| `C-c C-b` | `gerbil-build` | Find and run an enclosing `build.ss` |

Sending a definition evaluates it in the current REPL context. Importing
the file gives it its own module context. The distinction matters when
a definition depends on private bindings, macros or a particular
prelude. Use [`enter!`](./shell.md#enter-a-module) to work inside that
context. Save your changes before importing, reloading or compiling.

`C-c C-f` runs a single compiler invocation. For a project with several
libraries, use `C-c C-b` to build the dependencies too. The script must
be executable. When you need the package manager to set up a local
workspace, run `M-x compile` with `gerbil build` at the project root.

## Finding definitions

`gerbil tags` indexes exported bindings. Build a project index and a
separate index for the installed sources in a writable directory.

```sh
gerbil tags -o TAGS .
gerbil tags -o "$HOME/gerbil.TAGS" /opt/gerbil/src
```

Use `M-x visit-tags-table` to load a table and `M-.` to jump to a
definition. To load the installation index at startup, add

```elisp
(visit-tags-table (expand-file-name "~/gerbil.TAGS"))
```

`gerbil pkg retag` rebuilds the index for installed packages in the
active workspace.
