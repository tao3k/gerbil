# Deploying compiled Gerbil modules

`:std/ensemble/client/modules` resolves runtime dependencies on the client and
uploads compiled modules for [managed execution](../svc/sys/exec.md#launch-forms-and-backends).
This optional client module reads import metadata through the local expander
and locates compiled files through the runtime loader. The first upload or
REPL frontend initializes the expander through `gerbil-load-expander!`.
Concurrent callers wait for the same initialization.

```scheme
(import :std/ensemble/client/modules)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`runtime-import-contexts`](#import-planning), [`runtime-module-name`](#import-planning) | Select runtime imports and name their artifacts. |
| [`plan-service-module`](#plan-service-module) | Plan a service's dependencies for transfer or offline provisioning. |
| [`runtime-artifacts`](#runtime-artifacts) | Plan native files for a dependency graph. |
| [`service-module-artifacts`](#service-module-artifacts) | Resolve a factory entry and its native files. |
| [`upload-exec-module!`](#upload-exec-module) | Deploy a compiled module and return an `ExecModule`. |
| [`upload-service-module!`](#upload-service-module) | Upload an application factory and return a `ServiceModule`. |

## Reference

### Procedures

#### Import planning

```scheme def
(def (runtime-import-contexts (imports : List))
  => List)
(def (runtime-module-name (ctx : module-context))
  => :string)
```

`runtime-import-contexts` selects module contexts needed at phase zero from
the expander's import records. `runtime-module-name` returns the artifact
name for a module context.

#### plan-service-module

```scheme def
(def (plan-service-module (id       : :symbol)
                          (factory  : :symbol)
                          (requires : (List :symbol))
                          (skip?    : :procedure)
                          (visit    : :procedure))
  => ServiceModule)
```

`(plan-service-module module factory requires skip? visit) => ServiceModule`
visits native runtime dependencies in load order, including explicitly required
plugin modules. For each artifact, `visit` receives its Loader metadata and
source path. `skip?` identifies modules supplied by the target runtime.

#### runtime-artifacts

```scheme def
(def (runtime-artifacts (contexts : List)
                        (skip?    : :procedure))
  => List)
```

`runtime-artifacts` returns ordered pairs of canonical
runtime module names and local native paths. It follows the imported module
contexts and includes the native runtime section when present. The caller
supplies a predicate for modules already provided
by the destination. The interactive REPL uses the remote Loader's inventory,
while a fresh execution includes application dependencies from the client.

#### service-module-artifacts

```scheme def
(def (service-module-artifacts (id       : :symbol)
                               (factory  : :symbol)
                               (requires : (List :symbol))
                               (skip?    : :procedure)))
```

Returns two values: the qualified factory entry and the native files to
upload. It initializes the expander if needed and imports the module `id` and
each module in `requires` through the expander. A module that cannot be found
raises the expander's error. A dependency without a compiled `.o` file raises
a context error.

The entry is `factory` qualified with the module's namespace, unless the
module has no namespace or `factory` already contains `#`. The files come from
[`runtime-artifacts`](#runtime-artifacts) applied to the `requires` modules
followed by `id`, so they are in load order. `skip?` receives each module and
section name as a string and returns true for those the target already has.
[`plan-service-module`](#plan-service-module) calls this and then hashes the
files.

```scheme
> (let-values (((entry artifacts)
                (service-module-artifacts ':std/text/glob 'glob-match? []
                                          (lambda (name) (string-prefix? "gerbil/" name)))))
    (write entry) (newline)
    (for-each (lambda (a)
                (write (car a)) (display " ")
                (write (path-strip-directory (cdr a))) (newline))
              artifacts))
std/text/glob#glob-match?
"std/text/glob~0" "glob~0.o1"
"std/text/glob" "glob.o1"
```

#### upload-exec-module!

```scheme def
(def (upload-exec-module! (fs   : FS)
                          (id   : :symbol)
                          (main : :symbol := 'main)
                          host: (host : Host := (current-host)))
  => ExecModule)
```

`(upload-exec-module! fs ':pkg/module [main] host: (current-host)) => ExecModule`
requires a writable FS root named `share` backed by the Server's share
directory. Call it from a registered client actor with FS access. The optional
entry-point symbol defaults to `'main`. A bare symbol such as `'serve` uses
the module's declared namespace. With `namespace: #f` it stays bare.
A symbol containing `#`, such as `'site/worker#serve`, selects that exact
runtime binding, including one defined in a dependency. The runner looks up
the procedure when the execution starts. The Server receives native files,
including dependency wrappers and runtime sections, using compressed data
transfers. For each artifact the client uploads only the generation selected by
the runtime loader. For example, if it selects `.o3`, the client first touches
empty `.o1` and `.o2` files so the remote loader can find `.o3` by probing
consecutive filenames. Leave the local build tree stable during upload.

Each call creates a fresh directory under `share/` and returns its descriptor
after the final transfer commits. Existing groups keep their own release.
Use the descriptor in `ExecParams.program`, including in a persisted
`ExecutionSpec`. An upload failure attempts to remove its partial directory.
After stopping all users of a release, an administrator can reclaim it with
`(fs.delete "share" release.library recursive: #t)`.

#### upload-service-module!

```scheme def
(def (upload-service-module! (loader : Loader) (id : :symbol) (factory : :symbol)
                             host: (host : Host := (current-host)))
  => ServiceModule)
```

`(upload-service-module! loader ':pkg/service 'make-params host: (current-host))`
returns the qualified factory entry and its ordered Loader upload names.
The client compares the remote inventory with the local import graph and
names each uploaded artifact by its SHA-256 digest. Keep these uploads for
as long as a persistent service references them. The descriptor can be
passed directly to `control.start-service!`.
