# gxrun — Compiled module runner

```text
gerbil run [options] :module [argument ...]
gxrun [options] :module [argument ...]
```

Use either command to run a compiled module. For example, a supervisor can
give a worker a private Gerbil path and a shared library of uploaded modules.

```sh
GERBIL_PATH=/srv/workers/web-1 GERBIL_LOADPATH=/srv/releases/web/lib \
  gerbil run :site/web --port 8080
```

The runtime looks for `site/web` and its dependencies on the child's load
path. Deploy the compiler's module wrapper and runtime sections (for example,
`site/web.o1` and `site/web~0.o1`) under their canonical paths. The target
modules can run without source or `.ssi` files. In an installed Gerbil,
`GERBIL_LOADPATH` directories are searched before `$GERBIL_PATH/lib` and
the installation library.

By default, `gxrun :site/web` calls the runtime binding `site/web#main`.
For a renamed or re-exported `main`, or a module with a custom namespace,
pass the resolved runtime symbol explicitly, for example
`gxrun --entry 'site/worker#serve' :site/web --port 8080`.
Use `-L module` or `--load module` before the target to preload additional
runtime modules in order. Every argument after the target goes to the entry
procedure as a string, including arguments that begin with a dash.
For managed launches, `--require-version` and `--require-arch` check the
recorded Gerbil version and native target against the running installation
before any preload or target module executes. Pass `--allow-version-mismatch`
to run a module built with a different Gerbil version. A mismatched architecture
still stops the launch.
