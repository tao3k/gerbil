# Tools Reference

Run `gerbil` without arguments for a REPL. To invoke a tool, use
`gerbil command` or its short name. The two forms take the same arguments.
For example, `gerbil compile -exe hello.ss` and `gxc -exe hello.ss`
both compile an executable.

```sh
gerbil version
gerbil help
gerbil help compile
gerbil ensemble server -h
```

`gerbil help` lists the commands in your installation. Use `gerbil help command`
for the options of a command and `-h` for a particular subcommand.

## Running and compiling programs

| Command | Short name | Use it to |
| --- | --- | --- |
| [gerbil interactive](gxi.md) | `gxi` | Evaluate expressions, run a script or start a REPL. |
| [gerbil compile](gxc.md) | `gxc` | Compile modules or build an executable. |
| [gerbil run](gxrun.md) | `gxrun` | Invoke a compiled module directly, without its source. |

## Projects and packages

The [package manager](gxpkg.md) provides five commands directly under
`gerbil`. Run them in the project directory containing `gerbil.pkg`.
Use `gerbil new` in an empty directory to create that project.

| Command | Equivalent | Use it to |
| --- | --- | --- |
| [gerbil new](gxpkg.md#new) | `gxpkg new` | Create a project. |
| [gerbil deps](gxpkg.md#deps) | `gxpkg deps` | Declare and install project dependencies. |
| [gerbil build](gxpkg.md#build) | `gxpkg build` | Build libraries and programs. |
| [gerbil env](gxpkg.md#env) | `gxpkg env` | Run a command in the project's environment. |
| [gerbil clean](gxpkg.md#clean) | `gxpkg clean` | Remove build products. |
| [gerbil pkg](gxpkg.md#packages) | `gxpkg` | Search, install, link and update packages. |

## Development tools

| Command | Short name | Use it to |
| --- | --- | --- |
| [gerbil test](gxtest.md) | `gxtest` | Run test suites and select features. |
| [gerbil prof](gxprof.md) | `gxprof` | Sample a running program and analyze a saved profile. |
| [gerbil doc](gxdoc.md) | `gxdoc` | Show the documentation of a binding. |
| [gerbil tags](gxtags.md) | `gxtags` | Index definitions for Emacs or Vim. |

## Services

| Command | Short name | Use it to |
| --- | --- | --- |
| [gerbil httpd](gxhttpd.md) | `gxhttpd` | Configure and run an HTTP worker. |
| [gerbil ensemble](gxensemble.md) | `gxensemble` | Manage an operator profile, deploy servers and connect to services. |

See [Getting started](../guide/getting-started.md) for a complete project
and [Bach](../dev/bach.md) for how Gerbil dispatches commands.
