# Bach, the Gerbil Universal Binary

Several Gerbil commands share an executable called `gerbil`, nicknamed **Bach**.
The name you invoke selects its entry point. In a typical installation
`gxi` and `gxc` are links to this binary. The interpreter and compiler
are built in. These two invocations both select the interpreter.

```sh
gerbil interactive -e '(displayln "hello")'
gxi -e '(displayln "hello")'
```

Other tools are compiled Gerbil modules. For example, `gerbil test`
selects `gxtest`, and Bach loads `:gerbil/tools/gxtest` and applies its
`main` procedure to the remaining arguments. Several common project
commands share one module. Both `gerbil build` and `gerbil pkg build`
invoke `gxpkg` with `build` as its first argument.

See the [Tools Reference](../tools/README.md) for the commands, their
short names and usage examples.
