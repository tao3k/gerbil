# The Gerbil Build Tool

Building complex libraries and executables by invoking `gxc` quickly gets tedious. When you reach that point of complexity and you need a build tool, you can use the [`:std/make` library module](/reference/std/make.md) which provides a modest build tool that can handle reasonably complex project building.

## A Trivial Project

For illustration purposes, we'll make a hello world library module and an executable that uses it.

``` scheme
$ cat gerbil.pkg
(package: example)

$ cat util.ss
(export #t)
(def (hello who)
  (displayln "hello, " who))

$ cat hello.ss
(import :example/util)
(export main)

(def (main . args)
  (for-each hello args))
```

### The Standard Build Script Template

The recommended way to write a build script is to use the template provided by the standard library.
You can do this by importing `:std/build-script` and using the `defbuild-script` macro.

The macro defines a main function suitable for building packages either directly or through gpxkg.
The syntax is
``` scheme
(defbuild-script build-spec . settings)
```

Using this, the build script for our project is the following:

``` scheme
$ cat build.ss
#!/usr/bin/env gxi
(import :std/build-script)
(defbuild-script
  '("util"
    (exe: "hello")))
```

And we can build by invoking the script:
``` bash
$ chmod +x build.ss
$ ./build.ss
...
```

### Intermediate Build Scripts

Here is a build script that uses an environment variable to determine
whether to build an optimized fully static binary or a normally linked binary:

```bash
$ cat build.ss
#!/usr/bin/env gxi
(import :std/build-script)
(defbuild-script
  `("util"
    ,(if (getenv "GERBIL_BUILD_RELEASE" #f)
       '(optimized-static-exe: "hello")
       '(exe: "hello"))))
```

If you are in your development environment and building executables
for your host, then you can just invoke it as
```bash
$ ./build.ss
```

On the other hand, if you are building inside a docker container that
supports fully static binaries (say alpine or void linux), you can
just use the following to build an optimized fully static binary:
```bash
GERBIL_BUILD_RELEASE=t ./build.ss
```

::: tip Note
You may need to pass some linker flags in your build spec when using
`(optimized-static-exe: <module> "-ld-options" "...")`.  This may be
necessary because the compiler cannot tell in advance what the tree
shaker will eliminate and thus it is not prudent to automatically
link all stdlib foreign dependencies.
:::

## Using the Gerbil build tool

Normally, you should not run `build.ss` directly but you use the
`gerbil build` tool insted. This will run it for you with the proper build
environment:

```shell
$ gerbil build
...
```

Also note, you don't have to use `optimized-exe:` or `static-exe:`
explicitly in your build scripts, you can use `exe:` which is context
dependent.  If you invoke the build tool with the `--optimized` and/or
`--release` flags it will automatically translate `exe:` build specs
to `optimized-exe:`, `static-exe:` or `optimized-static-exe:` as
applicable.  You can also define `GERBIL_BUILD_OPTIMIZED` and
`GERBIL_BUILD_RELEASE` environment variables, which has the same effect.
During compilation and separate executable linking, `:std/make` and
`defbuild-script` enable parallel builds and content-addressed caching (CAS)
by default. Build artifacts—including module compilation outputs, package
bundles, per-module and executable stub `.c`/`.o` pairs, and incremental
link-stub (`__exe_.o`) objects keyed on the exact `#ifdef ___LINKER_INFO`
headers of all linked `.c` inputs and `libgerbil_.c`—are cached in
`<gerbil-path>/cas` (automatically bypassing modules with C-FFI
`#include`/`c-declare` directives and `-warnings` links), while compiling
uncached executable stubs concurrently with `gsc -link` and loading HTTP
remote-cache clients only on demand.

Environment variables and CLI flags control these defaults:
- `GERBIL_HOME` (`(gerbil-home)`) points to the Gerbil toolchain installation
  prefix (default: `"~~"`).
- `GERBIL_PATH` (`(gerbil-path)`) points to the workspace/user build state
  directory (`lib/`, `bin/`, `pkg/`, `cache/`, `cas/`). When unset and `git` is
  available on `PATH` inside a Git repository, it defaults to
  `<git-toplevel>/.gerbil` (cached per working directory); outside a Git
  repository it falls back to `~/.gerbil`. Pass `-g` / `--global-env` to target
  `~/.gerbil` explicitly even inside a Git repository.
- `GERBIL_BUILD_CORES=1` forces deterministic serial compilation (similar to
  `CARGO_BUILD_JOBS=1`); omit or set to `N` to control build concurrency.
- `GERBIL_CAS_DIR=<dir>` or `--cas-dir <dir>` overrides the CAS directory
  (default: `<gerbil-path>/cas`).
- `GERBIL_CAS_MAX_MB=<mb>` sets the soft LRU auto-GC budget for the CAS store
  (default: `512` MiB; `0` disables automatic LRU eviction), covering blobs,
  manifests, package snapshots, stat-cache shards, and `cache/gxtest-expand`.
  Compressible blobs and manifests (`>= 4 KiB`) are stored transparently with
  fast `zlib` level-1 framing, small outputs (`<= 2 KiB`) are inlined inside
  action manifests to avoid filesystem block fragmentation, and ephemeral builds
  under `/tmp` / `$TMPDIR` avoid polluting a persistent global `<gerbil-path>/cas`.
- `GERBIL_NO_CAS=1` or `--no-cas` disables CAS for a build or test run.
- Incremental builds automatically reconcile structural refactors (deleted,
  renamed, or moved source modules) by pruning orphaned `.ssi`/`.ssxi.ss`/
  `.bundle-obj` artifacts and relinking `libgerbil-bundle.o1`, while reusing
  CAS entries for all unchanged modules.
- `gerbil clean` (and `./build.ss clean`) removes build outputs, bundles,
  incremental caches (including `cache/gxtest-expand` and legacy `cache/cas`),
  and `<gerbil-path>/cas` cleanly (preserving installed dependencies under
  `<gerbil-path>/pkg`).
- `gxtest` / `gerbil test` defaults to true multicore SMP when Gerbil is built
  with SMP enabled (`(gerbil-runtime-smp?)`), and honors `GAMBOPT=p1` or
  `GERBIL_BUILD_CORES=1` for single-core execution.

So to build executables with full program optimization:
```shell
$ gerbil build --optimized
```

And to build optimized release executables, you can do this inside
your [docker build container](/guide/docker.md):
```shell
$ gerbil build --release --optimized
```

## Dependency Management and Build Isolation

So far we have illustrated projects without any package dependencies;
things get more interesting when we factor those in. The build tool
provides functionality to manage your project dependencies and build
your project cleanly in an isolated environment irrespective of the
current global state in `~/.gerbil`.

All this is best explained with an example, but first let's explicitly
state the problem so that you can understand what follows:
- The Gerbil build environment is dictated by the `GERBIL_PATH` environment variable.
- If you don't set this variable, it will default to `~/.gerbil`.
- This is totally fine for casual or interactive use, where you want
  to install things globally to access libraries in the interpreter
  and have binaries in your path.
- However, it is entirely inappropriate when building and assembling
  your project, as a dirty `~/.gerbil` can break the build and
  generally have unintended side effects because of state.
- Prior to Gerbil v0.18, the recommended best practice was to
  _manually_ set `GERBIL_PATH` on a per project basis to isolate your
  builds.
- This works, but it is poor developer UX; so in Gerbil v0.18 we have
  systematized it and unless you explicitly set `GERBIL_PATH` (you can
  still do that if you want full control of the build environment),
  when building a project locally the build tool will automatically
  create a build environment for your project and set `GERBIL_PATH`
  for relevant commands.

### A Simple Project with an External Dependency

### The Project Structure Source Code

So let's start over again: this time we'll build a primitive web
scrapper: it is a command line tool that takes a URL, makes an http
request and parses the html output using `parse-html` from the
[gerbil-libxml](https://git.cons.io/mighty-gerbils/gerbil-libxml)
package.

First, let's create the project:
```shell
$ mkdir scrape-it
$ cd scrape-it
$ gerbil new -n scraper
$ ls -lR
.:
total 16
-rwxr-xr-x 1 vyzo vyzo  144 Sep 24 11:33 build.ss
-rw-rw-r-- 1 vyzo vyzo   16 Sep 24 11:33 gerbil.pkg
-rw-rw-r-- 1 vyzo vyzo  478 Sep 24 11:33 Makefile
drwxrwxr-x 2 vyzo vyzo 4096 Sep 24 11:33 scraper

./scraper:
total 8
-rw-rw-r-- 1 vyzo vyzo 109 Sep 24 11:33 lib.ss
-rw-rw-r-- 1 vyzo vyzo 791 Sep 24 11:33 main.ss
```

Now let's add our dependency:
```shell
$ gerbil deps -a -i git.cons.io/mighty-gerbils/gerbil-libxml
... cloning git.cons.io/mighty-gerbils/gerbil-libxml
... pulling
... build git.cons.io/mighty-gerbils/gerbil-libxml
... compile foreign xml/_libxml
... copy ssi xml/_libxml
... compile loader xml/_libxml
... compile xml/libxml
... tagging packages
```

Next, we add the code for the scrapper:
```shell
 cat scraper/lib.ss
;;; -*- Gerbil -*-
(import :std/error
        :std/sugar
        :std/net/request
        :clan/xml/libxml)
(export #t)

(def (scrape url)
  (let (req (http-get url redirect: #t))
    (unless (= (request-status req) 200)
      (error "HTTP request did not succeed" status: (request-status-text req)))
    (let (content-type (assget "Content-Type"(request-headers req)))
      (unless (string-prefix? "text/html" content-type)
        (error "HTTP response did not return html" content-type: content-type)))
    (parse-html (request-text req))))

$ cat scraper/main.ss
;;; -*- Gerbil -*-
(import :std/error
        :std/sugar
        :std/cli/getopt
        :gerbil/gambit
        ./lib)
(export main)

;; build manifest; generated during the build
;; defines version-manifest which you can use for exact versioning
(include "../manifest.ss")

(def (main . args)
  (call-with-getopt scraper-main args
    program: "scraper"
    help: "A simple web scraper"
    (argument 'url help: "URL to scrape")))

(def* scraper-main
  ((opt)
   (scraper-main/options opt))
  ((cmd opt)
   (scraper-main/command cmd opt)))

;;; Implement this if your CLI doesn't have commands
(def (scraper-main/options opt)
  (let (sxml (scrape (hash-ref opt 'url)))
    (pretty-print sxml)))

;;; Implement this if your CLI has commands
(def (scraper-main/command cmd opt)
  (error "Implement me!"))

$ cat build.ss
#!/usr/bin/env gxi
;;; -*- Gerbil -*-
(import :std/build-script :std/make)

(defbuild-script
  `("scraper/lib"
    (exe: "scraper/main" bin: "scraper"
          "-cc-options" ,(shell-config "xml2-config" "--cflags")
          "-ld-options" ,(shell-config "xml2-config" "--libs"))))

```

And let's build it and run it:
```shell
$ gerbil build
... build in current directory
... compile scraper/main
... compile exe scraper/main -> /home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper
/tmp/gxc.1695545021.0991077/clan__xml___libxml.scm:
/tmp/gxc.1695545021.0991077/clan__xml__libxml.scm:
/tmp/gxc.1695545021.0991077/vyzo__scraper__lib.scm:
/tmp/gxc.1695545021.0991077/vyzo__scraper__main.scm:
/home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper.scmx:
/tmp/gxc.1695545021.0991077/clan__xml___libxml.c:
/tmp/gxc.1695545021.0991077/clan__xml__libxml.c:
/tmp/gxc.1695545021.0991077/vyzo__scraper__lib.c:
/tmp/gxc.1695545021.0991077/vyzo__scraper__main.c:
/home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper.c:
/home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper_.c:

$ gerbil env scraper http://hackzen.org
(*TOP* (html (head (title "(hackzen.org)")
                   (link (@ (rel "stylesheet") (type "text/css") (href "style.css"))))
             (body "\n    "
                   (h1 (@ (id "header")) "(hackzen.org)")
                   "\n    "
                   "\n    "
                   (div (a (@ (href "http://xkcd.com/297/")) (img (@ (src "parens.png")))))
                   "\n    "
                   (br)
                   (div (a (@ (href "robots.html")) "(robots)"))
                   "\n    "
                   (div (a (@ (href "gerbil/index.html")) "(gerbils)"))
                   "\n    "
                   (div (a (@ (href "humans.html")) "(humans)"))
                   "\n    "
                   (div (a (@ (href "nic9/index.html")) "[N1C#09]"))
                   "\n    "
                   (br)
                   (script (@ (src "harhar.js"))))))
```

So everything worked smoothly with the build, and the program works;
let's look at what happend under the hood.

### The Build Environment

The first thing that you should notice is that the build artifacts are
placed in a local `.gerbil` directory and not the global user
`~/.gerbil`.

Now let's look at what's in there:
```shell
$ ls -lR .gerbil/
.gerbil/:
total 12
drwxr-xr-x 2 vyzo vyzo 4096 Sep 24 11:43 bin
drwxr-xr-x 5 vyzo vyzo 4096 Sep 24 11:42 lib
drwxr-xr-x 3 vyzo vyzo 4096 Sep 24 11:34 pkg

.gerbil/bin:
total 220
-rwxrwxr-x 1 vyzo vyzo 222312 Sep 24 11:43 scraper

.gerbil/lib:
total 12
drwxr-xr-x 3 vyzo vyzo 4096 Sep 24 11:34 clan
drwxr-xr-x 2 vyzo vyzo 4096 Sep 24 11:43 static
drwxr-xr-x 3 vyzo vyzo 4096 Sep 24 11:42 vyzo

.gerbil/lib/clan:
total 4
drwxr-xr-x 2 vyzo vyzo 4096 Sep 24 11:34 xml

.gerbil/lib/clan/xml:
total 212
-rwxrwxr-x 1 vyzo vyzo 47448 Sep 24 11:34 libxml__0.o1
-rwxrwxr-x 1 vyzo vyzo 18656 Sep 24 11:34 libxml__1.o1
-rwxrwxr-x 1 vyzo vyzo 92472 Sep 24 11:34 _libxml.o1
-rwxrwxr-x 1 vyzo vyzo 17800 Sep 24 11:34 _libxml__rt.o1
-rwxrwxr-x 1 vyzo vyzo 18160 Sep 24 11:34 libxml__rt.o1
-rwxrwxr-x 1 vyzo vyzo  1543 Sep 24 11:34 _libxml.ssi
-rw-r--r-- 1 vyzo vyzo  4072 Sep 24 11:34 libxml.ssi
-rw-r--r-- 1 vyzo vyzo  1832 Sep 24 11:34 libxml.ssxi.ss

.gerbil/lib/static:
total 48
-rwxrwxr-x 1 vyzo vyzo 12419 Sep 24 11:34 clan__xml___libxml.scm
-rwxrwxr-x 1 vyzo vyzo 21371 Sep 24 11:34 clan__xml__libxml.scm
-rwxrwxr-x 1 vyzo vyzo  2109 Sep 24 11:42 vyzo__scraper__lib.scm
-rwxrwxr-x 1 vyzo vyzo  2404 Sep 24 11:43 vyzo__scraper__main.scm

.gerbil/lib/vyzo:
total 4
drwxr-xr-x 2 vyzo vyzo 4096 Sep 24 11:42 scraper

.gerbil/lib/vyzo/scraper:
total 64
-rwxrwxr-x 1 vyzo vyzo 19008 Sep 24 11:42 lib__0.o1
-rwxrwxr-x 1 vyzo vyzo 18488 Sep 24 11:42 lib__rt.o1
-rw-r--r-- 1 vyzo vyzo   293 Sep 24 11:42 lib.ssi
-rw-r--r-- 1 vyzo vyzo   108 Sep 24 11:42 lib.ssxi.ss
-rw-r--r-- 1 vyzo vyzo  2404 Sep 24 11:43 main__0.scm
-rw-r--r-- 1 vyzo vyzo   297 Sep 24 11:43 main__rt.scm
-rw-r--r-- 1 vyzo vyzo   738 Sep 24 11:43 main.ssi
-rw-r--r-- 1 vyzo vyzo   424 Sep 24 11:43 main.ssxi.ss

.gerbil/pkg:
total 8
drwxr-xr-x 3 vyzo vyzo 4096 Sep 24 11:34 git.cons.io
-rw-rw-r-- 1 vyzo vyzo 3599 Sep 24 11:34 TAGS

.gerbil/pkg/git.cons.io:
total 4
drwxr-xr-x 3 vyzo vyzo 4096 Sep 24 11:34 mighty-gerbils

.gerbil/pkg/git.cons.io/mighty-gerbils:
total 8
drwxrwxr-x 4 vyzo vyzo 4096 Sep 24 11:34 gerbil-libxml
-rw-rw-r-- 1 vyzo vyzo  131 Sep 24 11:34 gerbil-libxml.manifest

.gerbil/pkg/git.cons.io/mighty-gerbils/gerbil-libxml:
total 64
-rw-rw-r-- 1 vyzo vyzo   362 Sep 24 11:34 build-deps
-rwxrwxr-x 1 vyzo vyzo   306 Sep 24 11:34 build.ss
-rw-rw-r-- 1 vyzo vyzo    16 Sep 24 11:34 gerbil.pkg
-rw-rw-r-- 1 vyzo vyzo 11358 Sep 24 11:34 LICENSE-APACHE-2.0.txt
-rw-rw-r-- 1 vyzo vyzo 26430 Sep 24 11:34 LICENSE-LGPL.txt
-rw-rw-r-- 1 vyzo vyzo   172 Sep 24 11:34 manifest.ss
-rw-rw-r-- 1 vyzo vyzo  3535 Sep 24 11:34 README.md
drwxrwxr-x 2 vyzo vyzo  4096 Sep 24 11:34 xml

.gerbil/pkg/git.cons.io/mighty-gerbils/gerbil-libxml/xml:
total 28
-rw-rw-r-- 1 vyzo vyzo 12419 Sep 24 11:34 _libxml.scm
-rw-rw-r-- 1 vyzo vyzo  6351 Sep 24 11:34 libxml.ss
-rw-rw-r-- 1 vyzo vyzo  1543 Sep 24 11:34 _libxml.ssi
```

- `.gerbil/bin` contains the binary output.
- `.gerbil/lib` contains the library build artifacts.
- `.gerbil/pkg` contains the packages involved

The most important one here is the `.gerbil/pkg` directory, this is
where dependencies live.

### Version Manifests

You will notice a salient new file that appeared in our directory:
```shell
$ ll manifest.ss
-rw-rw-r-- 1 vyzo vyzo 205 Sep 24 11:43 manifest.ss

$ cat manifest.ss
(def version-manifest
     '(("scrape-it" . "unknown")
       ("Gerbil" . "0.17.0-309-g5ebf1095")
       ("Gambit" . "v4.9.5-40-g24201248")
       ("git.cons.io/mighty-gerbils/gerbil-libxml" . "b08e5d8")))
```

This file provides exact versioning for all parts of the project
involved, getting information from `git`.  For `gerbil-libxml` you'll
notice that the version is a commit hash, as at the time of writing
there are not any _version tags_ in the package (see next section).

Note that the version of our project (`scrape-it`) is unknow; that's
because we have not initialized a git repository for our project.
Once we do that, it stops being unknown and it points to the current commit:
```shell
$ git init
Initialized empty Git repository in /home/vyzo/src/vyzo/scratch/test/scrape-it/.git/

$ git add .
$ git status
On branch master

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
	new file:   .gitignore
	new file:   Makefile
	new file:   build.ss
	new file:   gerbil.pkg
	new file:   scraper/lib.ss
	new file:   scraper/main.ss

$ git commit -m "initial commit"
[master (root-commit) 0ba7240] initial commit
 6 files changed, 83 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 Makefile
 create mode 100755 build.ss
 create mode 100644 gerbil.pkg
 create mode 100644 scraper/lib.ss
 create mode 100644 scraper/main.ss

 $ gerbil clean
... clean current package
... remove /home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/lib/vyzo/scraper/lib.ssi
... remove /home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/lib/static/vyzo__scraper__lib.scm
... remove /home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper
... remove /home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/lib/static/vyzo__scraper__main.scm

$ gerbil build
... build in current directory
... compile scraper/lib
... compile scraper/main
... compile exe scraper/main -> /home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper
/tmp/gxc.1695546027.0358357/clan__xml___libxml.scm:
/tmp/gxc.1695546027.0358357/clan__xml__libxml.scm:
/tmp/gxc.1695546027.0358357/vyzo__scraper__lib.scm:
/tmp/gxc.1695546027.0358357/vyzo__scraper__main.scm:
/home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper.scmx:
/tmp/gxc.1695546027.0358357/clan__xml___libxml.c:
/tmp/gxc.1695546027.0358357/clan__xml__libxml.c:
/tmp/gxc.1695546027.0358357/vyzo__scraper__lib.c:
/tmp/gxc.1695546027.0358357/vyzo__scraper__main.c:
/home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper.c:
/home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper_.c:

$ cat manifest.ss
(def version-manifest
     '(("scrape-it" . "0ba7240")
       ("Gerbil" . "0.17.0-309-g5ebf1095")
       ("Gambit" . "v4.9.5-40-g24201248")
       ("git.cons.io/mighty-gerbils/gerbil-libxml" . "b08e5d8")))
```

We can integrate the version manifest into our program's cli so that
when a user reports a bug or there is some failure in your production
environment, you can query the binary to find the exact version and
know exactly what code was used to compile it.

Here, we add a `-v/--version` flag to print the version and exit:
```shell
$ cat scraper/main.ss
;;; -*- Gerbil -*-
(import :std/error
        :std/sugar
        :std/cli/getopt
        :gerbil/gambit
        ./lib)
(export main)

;; build manifest; generated during the build
;; defines version-manifest which you can use for exact versioning
(include "../manifest.ss")

(def (main . args)
  (call-with-getopt scraper-main args
    program: "scraper"
    help: "A simple web scraper"
    (flag 'version "-v" "--version" help: "display program version and exit")
    (optional-argument 'url help: "URL to scrape")))

(def* scraper-main
  ((opt)
   (scraper-main/options opt))
  ((cmd opt)
   (scraper-main/command cmd opt)))

;;; Implement this if your CLI doesn't have commands
(def (scraper-main/options opt)
  (when (hash-get opt 'version)
    (pretty-print version-manifest)
    (exit 0))
  (let (sxml (scrape (hash-ref opt 'url)))
    (pretty-print sxml)))

;;; Implement this if your CLI has commands
(def (scraper-main/command cmd opt)
  (error "Implement me!"))


$ gerbil build
... build in current directory
... compile scraper/main
... compile exe scraper/main -> /home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper
/tmp/gxc.1695546226.3194306/clan__xml___libxml.scm:
/tmp/gxc.1695546226.3194306/clan__xml__libxml.scm:
/tmp/gxc.1695546226.3194306/vyzo__scraper__lib.scm:
/tmp/gxc.1695546226.3194306/vyzo__scraper__main.scm:
/home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper.scmx:
/tmp/gxc.1695546226.3194306/clan__xml___libxml.c:
/tmp/gxc.1695546226.3194306/clan__xml__libxml.c:
/tmp/gxc.1695546226.3194306/vyzo__scraper__lib.c:
/tmp/gxc.1695546226.3194306/vyzo__scraper__main.c:
/home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper.c:
/home/vyzo/src/vyzo/scratch/test/scrape-it/.gerbil/bin/scraper_.c:

```

And voila:
```shell
$ gerbil env scraper -v
(("scrape-it" . "0ba7240")
 ("Gerbil" . "0.17.0-309-g5ebf1095")
 ("Gambit" . "v4.9.5-40-g24201248")
 ("git.cons.io/mighty-gerbils/gerbil-libxml" . "b08e5d8"))
```

### Semantic Versioning

As you've probably noticed, version information comes from `git`. The natural follow up question is "can we version packages".

The answer is "Yes, of course!". Gerbil uses tags for version and
implements _semantic versioning_ to select the correct version of your
packages when there differing versions specified.  You can request a
specific version of a package by simple appending `@<version-tag>` to
the package name when specifying a dependency. This will ensure that
the correct version of the code is checked out according to the
dependencies in the transitive package list.

The rules for version selection when there are different version of
the same package involved in the transitive dependency list are as
follows:
- Always select the latest semantic version, with tags of the form
  `vX[.Y[.Z]]` parsed as major, minor, and patch version
- The `master` and `main` branches are always considered versioned as
  higher than any semantic version tag.
- If the package version specifies two different branches or commit
  hashes, then it is considered a _hard_ conflict and the user has to
  intervene to resolve the issue.

Note that Gerbil's semantic versioning doesn't follow the strict
"different major versions are incompatible" rule. We considered this
and our long experience with developing production software has led us
to the conclusion that it simply doesn't work in practice -- see Go's
ugly required version appending once you are over v1 or the mess with
Rust.  What we advocate instead is for you to make a `v2` subpackage
within your package that implements forward functionality without
breaking the API of `v1` and so on for higher versions.

## Testing your package

So at this point you are naturally wondering how to run tests for your
package, given the build isolation properties of the tooling.

This is actually very simple: the `gerbil pkg env` command provides
you with the ability to run command with the local build GERBIL_PATH
set for you.

So in order to run your tests, all you have to do is:
```
$ gerbil pkg env gxtest ./...
```

## CAS Builds, Hermetic Tests & Workspace Daemon via `defbuild-script`

Every package using `(import :std/build-script)` and `(defbuild-script ...)` automatically gains content-addressed incremental builds, hermetic capability-isolated tests, and a warm workspace daemon with zero changes to existing `build.ss` files:

```bash
# Content-addressed pipelined build (reuses APFS clonefile CAS across clean rebuilds)
$ ./build.ss compile --cas

# Transparent read-through (and optional --push-cas write-through) remote CAS mirror (local dir or authenticated HTTP/1.1 REST URL)
$ ./build.ss compile --cas --remote-cas /path/to/shared-cas
$ ./build.ss compile --cas --remote-cas http://127.0.0.1:8989 --push-cas --auth-token "$CAS_TOKEN"

# Two-phase concurrent dependency install, deterministic manifest.lock & shared cross-project CAS via native gxpkg
$ gerbil deps -i                                # concurrent BFS fetch + hybrid workspace CAS build + writes manifest.lock
$ gerbil deps -i --frozen                       # deterministic CI mode (fails on missing/drifted manifest.lock; skips network if local SHA matches)
$ gerbil deps -i --remote-cas http://127.0.0.1:8989 --auth-token "$CAS_READ_TOKEN" --no-tags
$ gerbil build                                  # watch-safe manifest.ss + auto-attach to live daemon or in-process compiler-graph CAS (`--no-daemon`/`--no-cas` opt out)
$ gerbil pkg build --cas all

# Run a standalone zero-trust HTTP/1.1 Remote CAS server with optional read/write Bearer RBAC
$ ./build.ss cas serve --host 127.0.0.1 --port 8989 --auth-token "$READ_TOK" --write-token "$CI_WRITE_TOK"

# Build module dependencies and run auto-discovered *-test.ss with capability isolation & pass-only CAS
$ ./build.ss test
$ ./build.ss test --no-cache -r math

# Zero-C pure-Scheme Dev/Check Fast-Build Tier (skips gsc/cc/ld for pure-Scheme libraries while still compiling C FFI modules & exe targets natively)
$ ./build.ss --dev
$ ./build.ss compile --dev
$ ./build.ss test --dev
$ GERBIL_FAST_RUNTIME=interpreted ./build.ss          # works on any :std/make script

# Start single-owner warm workspace daemon (exclusive flock + kqueue/inotify speculative pre-warming + 30m idle TTL + 512MB post-GC high-watermark recycle + loopback RPC)
$ ./build.ss daemon start                     # or: ./build.ss watch
$ ./build.ss daemon start --max-heap-mb 256   # custom post-GC heap recycle ceiling (0 disables)

# While a daemon is running, `./build.ss compile --cas` and `./build.ss test` automatically
# attach via loopback RPC (< 1ms on 0-edit / pre-warmed builds; pass `--no-daemon` to bypass).
$ ./build.ss daemon build-and-test
$ ./build.ss daemon status
$ ./build.ss daemon reclaim
$ ./build.ss daemon stop

# Manage local CAS and zero-trust shared/remote binary cache mirrors
$ ./build.ss cas stats
$ ./build.ss cas gc --max-mb 1024
$ ./build.ss cas push /path/to/shared-cas
$ ./build.ss cas pull /path/to/shared-cas
```

Optional declarative keywords can also be passed directly to `defbuild-script` (`cas: #t`, `cas-dir:`, `remote-cas:`, `write-through-cas:`, `tests:`, `fixtures:`, `env-allowlist:`, `daemon-dir:`, `max-heap-mb:`, `roots:`, `exclude:`, `spec-cache:`, `spec-watch:`, `spec-branches:`, `dev-tier:`). `defbuild-script` lazily thunks its `build-spec` expression so non-spec commands (`meta`, `cas`, `daemon status`) and witness-cache hits pay zero spec evaluation cost; passing `(closure: "entry" ...)` / `roots: '("entry" ...)` resolves the transitive local package graph concurrently across CPU cores via `discover-module-closure` (`:std/make`), `(parallel-spec: thunk ...)` / `spec-branches:` evaluates independent spec branches concurrently with deterministic order-preserving deduplication, `spec-cache:` / `spec-watch:` (or exported `resolve-cached-build-spec`) persists content-fingerprinted witness-validated specs under `$GERBIL_PATH/cache/spec/` across `libdir` wipes and CAS restores while failing closed on any edit or corruption, and `--dev` / `dev-tier: #t` / `fast-runtime: #t` (or `GERBIL_FAST_RUNTIME=interpreted`) activates the **Zero-C Pure-Scheme Dev Tier**, emitting `.ssi`/`.ssib`/`~0.scm` directly for pure-Scheme modules while automatically compiling any C FFI (`begin-foreign` / `-ld-options`) module or executable natively, unlinking stale native `.oN`/bundle files on mode switch, isolating Stage-0/CompilerGraph/package CAS keys by tier, and failing closed under `GERBIL_BUILD_PREFIX`, `--release`, `--optimized`, and `GERBIL_CC_TIER=release|balanced`:

```scheme
#!/usr/bin/env gxi
(import :std/build-script)
(defbuild-script
  '("util"
    (exe: "hello"))
  cas: #t
  fixtures: '("testdata"))
```

### Composable Build & Daemon Libraries (`:std/make/*`)

Underneath `defbuild-script`, the underlying libraries are also directly composable for custom tooling:

- **`:std/hash/ordinal` & `:std/algorithm/{graph,scc,witness}`** (`make-ordinal-index`, `make-patched-index`, `make-compact-graph`, `compact-graph-reverse`, `compact-graph-dirty-cone`, `compact-graph-scc`, `scc-critical-path-weights`, `scc-break-cycle-edges`, `make-witness-tree`, `witness-tree-update`, `witness-tree-diff`, `scc-merkle-digests`): Zero-MOP, GC-friendly flat `u32vector` ordinal hash indexing with persistent Base+Patch snapshots, CSR compact directed graphs with `O(1)` acyclic direction fast-paths, iterative Tarjan SCC condensation, exact condensation critical-path LPT weights, persistent binary Witness Trees (`O(k log N)` incremental updates and diffs), and `O(V + E)` canonical SCC Merkle DAG digests shared across `:std/make`, `:std/make/cas`, and downstream graph/object/Datalog libraries.
- **`:std/make/vfs`** (`open-snapshot-vfs`, `vfs-observe`, `vfs-advance-epoch!`, `vfs-canonicalize-path`): 16-shard content-addressed file/directory observation with monotonic epochs and Salsa-style durability tiers.
- **`:std/make/memo`** (`make-memo-engine`, `memo-eval`, `memo-eval-batch`, `memo-need`, `memo-need-all`, `memo-observe-path`): Direct-style incremental memoization built natively on Gambit M:N green threads (`:std/sync/nursery` + `:std/sync/completion`), with single-flight deduplication, parallel fan-out, dynamic cycle detection, Salsa durability tiers, shallow value eviction, and Early Cutoff.
- **`:std/make/cas` (modularized into `:std/make/cas/{store,remote,stat-index,hooks}`)** (`open-cas-store`, `make-cas-http-remote`, `cas-with-lease`, `cas-lookup-manifest`, `cas-publish-manifest!`, `cas-materialize-manifest!`, `cas-sync-push!`, `cas-sync-pull!`, `cas-gc!`, `cas-file-stat-sig`, `cas-stat-cache-lookup`, `cas-stat-cache-put!`, `cas-stat-cache-flush!`): 16-shard content-addressed artifact store (`store`), lazy-HTTP zero-trust remote sync (`remote`), cross-process nanosecond 7-tuple `(dev, ino, size, mtime_sec, mtime_nsec, ctime_sec, ctime_nsec)` stat-validated digest shards with coarse-filesystem racy-timestamp causal guards and native libc SIMD marker classifiers (`stat-index`), and unified build-stage CAS hooks (`hooks`) providing zero-disk-read manifest-seeded handoff across Stage-0 (`'gerbil-stage0-deps-v1` / `'gerbil-stage0-out-v1` seeding `.scm` canonical digests & C-FFI flags), Stage-1/2 (`'dyn-stage-v1` / `'gerbil-exe-obj-cas-v2` seeding `.o` SHA-256 & `.c` `#ifdef ___LINKER_INFO` digests), and package bundle link CAS (`'gerbil-pkg-bundle-cas-v1` for `libgerbil-bundle.o1`), all sharing a single `CasStore` and `CasLease` lazily enabled by `:std/make` on `>= 4` dirty C-target modules alongside a `WitnessTree` package-level NO-OP snapshot fast-path in `.make-fastpath.db`.
- **`:std/make/cas-http`** (`start-cas-http-server!`, `stop-cas-http-server!`, `cas-http-server-url`, `cas-http-server-stats`): Zero-trust HTTP/1.1 REST Remote CAS server (`/cas/blobs/<digest>`, `/cas/manifests/<action-key>`) enforcing constant-time Bearer read/write RBAC (`401`/`403`), SHA-256 upload validation (`400`), and anti-dangling manifest checks (`412`).
- **`:std/make/broker`** (`make-resource-broker`, `broker-host-perf-cores`, `broker-host-total-mem-mb`, `broker-worker-heap-cap-kb`, `broker-worker-gambopt`, `broker-ensure-smp-vps!`, `broker-memo-hooks`, `broker-memo-key-hooks`, `broker-run-process`): Single global CPU + RSS memory-weight admission budget with asymmetric P-core/E-core tier separation (pinning in-process Scheme frontend VPs to P-cores to avoid E-core STW-GC stalls while scaling out-of-process native C compilation across all cores within the memory budget), native per-worker Gambit heap ceilings (`h<KB>`, `l60`, `p1` shared with persistent `gsc -i` compiler workers — which also self-recycle above a 50% post-GC live-heap watermark — while respecting explicit user `GAMBOPT` flags), cross-process POSIX FIFO token-bucket jobserver coordination (`GERBIL_JOBSERVER` shared across `gxtest`, `:std/make`, `compile-executor`, and `broker-run-process` with deadlock-free per-process self-tokens and dynamic critical-path tail token reclamation, plus shared-nothing `p1` persistent `gxtest` workers across all P+E host cores for multi-file runs at `cores >= 3`), and `gxexec: #t` process-group physical `waitpid` drain.
- **`:std/make/compiler-graph`** (`make-compiler-graph`, `compiler-graph-build!`, `compiler-graph-build-exes!`, `compiler-graph-pkg-digests`, `compiler-graph-advance-epoch!`, `compiler-graph-stats`): Two-phase pipelined Gerbil compiler graph separating `.ssi`/`.ssxi.ss` frontend emission from parallel native `gsc` compilation, with independent `interface-digest` and phase-1 `macro-digest` tracking plus full-binary and per-object (`.c`/`.o`) content-addressed executable CAS (`exe:`, `optimized-exe:`, `static-exe:`).
- **`:std/make/daemon`** (`open-workspace-daemon`, `workspace-daemon-build!`, `workspace-daemon-test!`, `workspace-daemon-build-and-test!`, `workspace-daemon-poll-watch!`, `workspace-daemon-reclaim-memory!`, `workspace-daemon-start-rpc!`, `workspace-daemon-rpc-request`, `workspace-daemon-try-port`, `workspace-daemon-stop!`): Single-owner workspace daemon guarded by exclusive `flock(2)` (`LOCK_EX`), native kernel file watching (`kqueue` `EVFILT_VNODE` on BSD/macOS and `inotify` on Linux) with event coalescing and overflow full-stat rescan recovery, atomic module + executable (`exe:`) builds with `O(1)` clean-epoch RPC fast-path, post-epoch GC page reclamation + high-watermark self-recycle, active-epoch cancellation/drain, and local loopback S-expression RPC.
- **`:std/os/zygote` & `gxtest` Resident Copy-on-Write Fork-Zygote** (`zygote-supported?`, `zygote-os-thread-count`, `zygote-single-threaded?`, `zygote-fork-safe`, `zygote-lock-open`, `zygote-unix-listen`, `zygote-unix-connect`, `zygote-sigchld-init!`, `zygote-poll-many`, `zygote-fd-read-nonblock`, `zygote-stat-signature`, `zygote-watch-table-stale?`, `gxtest-zygote-eligible?`, `gxtest-zygote-ffi-or-side-effect-module?`, `gxtest-zygote-collect-transitive-prewarm`, `gxtest-zygote-transitive-pure?`, `gxtest-zygote-record-watched!`, `gxtest-expand-cache-key`, `gxtest-prepare-module-cached`, `run-zygote-server`, `run-zygote-tests`): Fail-closed, zero-config multi-client multiplexed resident POSIX Copy-on-Write fork-zygote for `gerbil test` and `./build.ss test` (opt-out via `--no-zygote` or `--no-daemon`, bypassed under `--isolate`/`--cgroup`). Maintains a single-owner (`flock LOCK_EX`) single-threaded (`-:p1`) resident seed process anchored at a stable per-user `/tmp/gz-<uid>-<key>.sock` (`< 104` bytes, independent of per-test `TMPDIR` sandboxes so concurrent `xargs -P N`, `just`, `make -jN`, and `HermeticTestEngine` callers share one warm Zygote concurrently via `poll(2)` multiplexing and `SIGCHLD` self-pipe wakeups). Performs bottom-up transitive safe-subgraph pre-warming (evaluating all transitively pure modules once while keeping directly or transitively FFI/actor/signal/httpd/db/process modules strictly `.ssi` metadata-only so zero native/Metal/GCD state initializes before `fork()`), pairs execution with a fail-closed content-addressed binary test-expansion cache (`$GERBIL_PATH/cache/gxtest-expand/<sha256>.gxeb` keyed over test source bytes, includes, features, and transitive compile-time `.ssi`/`~1` interfaces while always executing live runtime code), validates `stat(2)` signatures across all loaded `.ssi` files, shared `.o1` bundles, and `gxtest` before every batch (releasing the listener immediately on recycle while draining in-flight sibling clients cleanly), verifies `zygote-os-thread-count == 1` in C atomically before every `fork()`, closes all server and sibling client FDs in every child, isolates `POLLHUP` disconnects strictly to the disconnecting client's children, and automatically retries any fatally signaled child once in a fresh `execve` subprocess (with `run-isolated-tests` unconditionally forwarding `--no-zygote` and `--no-daemon` to every isolated subprocess so `--no-zygote`, `--isolate`, `--cgroup`, hybrid fallback, and Zygote quarantine children never re-enter Zygote).
- **`:std/make/workspace`** (`make-workspace-package`, `make-workspace-graph`, `workspace-discover-packages`, `open-discovered-workspace`, `workspace-graph-validate!`, `workspace-graph-topo-layers`, `workspace-graph-build!`, `workspace-graph-test!`, `workspace-graph-advance-epoch!`, `workspace-graph-stats`): Multi-package parallel DAG build and test orchestrator with zero-config `gerbil.pkg`/`build.ss` monorepo discovery, sharing a single global VFS, CAS, and Broker across packages with deterministic Kahn cycle detection, cross-package interface Early Cutoff, and transitive runtime-digest executable CAS. (`gerbil pkg build --cas all` also builds independent topological package layers in parallel.)
- **Self-Hosting Gerbil Build Pipeline (`./build.sh`, `./install.sh`)**: Runs a conservation-law 3-stage parallel pipeline — accelerating every `gxi`/`gxc`/Stage-0 worker boot, macro expansion, and optimized compilation via direct `symbol-hash-table` expander context/export tables (`expander-table-ref` / `expander-table-set!` with transparent `hash-get`/`hash-put!` fallback), a direct two-pass compiled-`.ssi` fast loader (`core-try-load-compiled-ssi`) paired with fail-closed portable content-fingerprint binary `.ssib` v2 module interface snapshots (`gerbil-ssib-v2`, `emit-compiled-ssib!` / `core-try-read-binary-ssi`, validated against the 60-bit content fingerprint `#(total-bytes h1 h2)` passed directly from `core-import-module` for zero double-read so snapshots stay valid across `./install.sh`, CAS restore, and APFS CoW while strictly failing closed on same-second edits or corruption, archived in Stage-0/snapshot CAS and backfilled across `build/lib` by `build-bundle.ss`), a stat-validated bounded AST cache for `read-syntax-from-file` (`__syntax-read-cache`, 2.0s stability window exceeding 1s integer `st_mtime` resolution, custom-readtable bypass, fresh top-level spine copy, `syntax-read-cache-stats` / `syntax-read-cache-clear!`) paired with an RCU `gerbil.pkg` directory cache (`__module-pkg-dir-cell`), inlined direct power-of-2 bitmask symbolic-table probing (`fast-symtab-ref`) with unified frozen-context 4-slot MRU lookup (`core-expander-mru-find-tab` / `core-expander-mru-promote-frozen!`) and explicit `(phi, ctx, marks)` threading (`resolve-identifier/env` / `core-resolve-identifier/env`), and deduplicated `export-index` `(import: ...)` re-exports, immutable per-module per-phase export indices (`core-module-export-index`), zero-copy lock-free lazy `prelude-context` (`prelude-weak` over export-ordered `module-import` records with `__module-registry` ownership registration via `core-module->prelude-context` in `runtime/init.ss` and `main.ss`), lazy `top-context` `import-set` binding (`bind-top-lazy-import-set!`), wait-free read-only pre-resolved direct phase-table lazy import resolution (`core-context-resolve-lazy`, distinguishing `'frozen` published contexts from `'mutable` `top-context` and in-construction `.ssi` contexts), wait-free 64-shard CoW stat-validated canonical path normalization (`__path-normalize-fast` / `__gerbil-path-normalize` / `__clear-norm-path-cache!`, installed as the runtime-wide `path-normalize` accelerator during `gerbil-runtime-init!` with captured checked Gambit `path-normalize` fallback via `__raw-path-normalize-cell` to avoid Gambit's global `chdir()`/`getcwd()` CWD lock across all packages while failing closed on 2/3-arg calls, non-strings, relative paths, `/..`, trailing `/.`, missing files, and symlinks, paired with a `reload?: #f` registry-first `core-import-module` shortcut), fused `core-context-resolve-at` resolution (single `symbol-hash-table` unwrap, empty-table skip, `prelude-context` sole-slot lazy shortcut, and inlined `phi != 0` type dispatch), a `phi = 0` pointer-equality `local-context` fast path, hierarchical per-scope-tree 60-bit 2-hash Bloom filtering (`local-bloom-sig`, `self-bloom`, `chain-bloom`) with O(1) `boundary` skipping for both `phi = 0` and wait-free `phi != 0` resolution (guarded by an atomic per-tree `root-box` `#(mut-ver phi-shifted?)`, `snap-ver` late-outer-mutation invalidation, stale-parent `-1` grandchild taint propagation, and zero cross-tree pollution) paired with zero-allocation 2-slot inline local storage (`k0/v0`, `k1/v1`) that spills lazily and release-atomically to a bare unwrapped `symbol-hash-table::t` on the 3rd distinct symbol key (or fallback `HashTable` for non-symbol keys) and eliminates global `gensym` contention on `local-context` creation, an epoch-guarded 4-slot inline whole-chain MRU thread-private positive/negative resolution cache (`current-expander-lazy-cache`, backed by a thread-private primordial cell + wait-free 64-slot L1 + 16-shard weak-key table with an inline `fast-expander-cache-prepare!` primordial fast path, strictly isolating non-recursive `core-context-get/lazy` in `slot 1` from whole-chain `chain-cmap` in `slot 10` and collapsing `module-context -> prelude-context -> root-context` into a single `fast-symtab-ref` probe for both chain-frozen contexts (`core-context-chain-frozen?`) and open `.ss` source `module-context`s using precomputed `raw-symtab`/`src-mod?` and per-module monotonic `mut-ver` with coherent O(1) in-place MRU updates on `core-context-put!` and single-key `+lazy-cache-absent+` eviction on unbind, plus `phi != 0` shift-super delegation to `phi = 0` after the first non-`#f` shifted context and leaf-mutex linearizable `core-expander-bump-invalidation-epoch!` on frozen/root mutations so spawned child threads never inherit a parent's mutable cache and all single-context, whole-chain, and MRU slots clear coherently on epoch bumps), power-of-2 bitmask open-addressing raw/symbolic/string hash tables (`symbolic-table` / `string-table` inlining Gambit's `##symbol-hash` / `##string=?-hash` with division-free incremental quadratic probing), compact zero-PRNG `local-context` symbolic tables (`make-local-symbolic-hash-table` / `make-symbolic-hash-table/unseeded`), flattened depth-1 multi-mark `syntax-wrap` hygiene algebra (`apply-marks-outer` / `compose-outer-marks` / `stx-wrap-outer` / `stx-wrap-outer-list`, keeping nested macro wraps flat at depth 1 with exact involutive mark cancellation, direct `##structure-type` descriptor dispatch across `stx.ss`, single-hop plain-`AST::t` peeling inside `syntax-wrap::t` preserving inner `AST` source locations in `stx-unwrap` and unlocking zero-cons single-mark resolution in `core-resolve-identifier/env`, and single-traversal fused `stx-pair-e` paired with fused `syntax-case`/`core-syntax-case` pair matching via `stx-pair-e`/`stx-pair-car`/`stx-pair-cdr`/`+stx-not-pair+`, mark-peeled `syntax-split-splice*` with direct identity `(var ...)` / `(_ ...)` splice binding and proper-list `pair?` compound splice loops, shared-env `core-quote-form`, zero-splice `%%app-dotted` fast path, and single-pass `~let`/`let` expansion), env-threaded core expression expansion (`core-expand-expression/env`, `core-expand-core-expr/env` guarded by exact `expression-form::t` descriptor and canonical procedure identity, `/env` variants of `%#call`, `%#if`, `%#ref`, `%#set!`, `%#quote`, `%#quote-syntax`, `%#begin-annotation`, `%#expression`, `%#lambda`, `%#let-values`, `%#letrec-values`, `%#letrec*-values`, local blocks, and `free-identifier=?`), direct hygienic `%%ref` / `%%app` fast-path fusion (`core-dotted-symbol?`, `core-direct-ref-mode`, `core-direct-app-mode`, bypassing user-macro overhead on non-dotted identifiers while preserving custom `%%ref`/`%%app` shadows, dotted fallback, improper-list checks, and `runtime-binding-macro` dispatch), and fast single-resolution `using` / `with-class` / `with-interface` / `with-contract` / `%%ref-dotted` / `with-dispatch-arguments` expansion (`using-sigil-kind`, single-step contiguous distinct-variable class batch fusion `expand-using-class-batch` with duplicate-variable shadowing split, inline zero-match nullable checks `wrap-using-class-check`, direct `%#let-values`/`%#let-syntax` emission with core `%#call`/`%#ref` `make-type-env`, zero-`syntax-case` `contract-violation!`, and pure-positional parallel `%#let-values` dispatch in `with-dispatch-arguments` via `try-positional-fast` with direct nested `%#let-values` for optionals/keywords/rest), zero-`##eval` closed thunk compilation in `core-fast-eval` (`core-fast-eval-compile-thunk` freezing lexical `resolve-identifier`/`%#quote-syntax` at definition site while preserving late global binding), right-sized expander hash tables (`core-expander-make-chain-ctab` hints `1023`/`511`/`32` and source `module-context` `size: 127`), unified `phi-context` slot-6 `mut-ver` versioned whole-chain caching for open shifted `phi-context`s (`M.up`, `lazy = #f`, chain-frozen `super`), frozen-origin `phi-context` propagation (`mut-ver = -1` via `core-phi-origin-frozen?` for `prelude-context` and compiled `.ssi` shifts, unlocking whole-chain caching across `:gerbil/core/*` and `:std/*` macro phases with global epoch invalidation on frozen-origin mutation), nested source submodule `core-source-path?` classification (`(Sub ... "/.../a.ss")` and interactive symbols eliminating spurious cold epoch bumps), non-evicting direct-mapped negative eligibility sentinels (`core-expander-dm-install-neg!` guarded by 3-state `core-context-chain-status` so Pass 1/2 `'mutable` contexts are never cached positively or negatively), direct `identifier-wrap` mark folding in `stx-apply-mark`/`stx-wrap-outer-list` (`compose-outer-marks-list`) with zero-copy `stx-unwrap` fast return, paired with zero-epoch-bump pre-publication `.ssi` and `prelude-context` initialization (`core-context-init-put!`/`core-context-init-remove!` guarded by a Pass 1/2 `'mutable` lazy sentinel finalized in Pass 3) and a sharded thread-safe `format-contract-locat` cache eliminating repeated `##os-path-normalize-directory`/`getcwd()` syscalls in `contract-violation!`/`runtime-contract-violation!`/`nil-dereference!`, coherent whole-chain direct-hook mode caching (`core-resolve-direct-hook-mode/env` backed by a 31-slot thread-private cache with a 256-slot non-rotating symbol-hash direct-mapped table `dm-vec` sharing 6-slot `#(ctx ctab ver ref-mode app-mode quote-mode)` entries with `chain-cmap` for zero-write-barrier hits, bucket-collision preservation, evicted `core-context-put!` coherence, precomputed `%%ref`/`%%app`/`%#quote` Bloom signatures, mark-`subst` and `alias-binding` safety guards, and selective mutation/epoch invalidation), direct `%#quote` datum expansion bypass and single-unwrap zero-`values`-box `core-expand-expression/env` (`core-expand-expression/head/env/pe`, `core-direct-quote-mode`), single-step direct core sugar macro collapse (`let`, `let*`, `let*-values`, `letrec`, `letrec*`, `cond`, `and`, `or`, `when`, `unless` emitting `%#let-values`/`%#letrec-values`/`%#letrec*-values`/`%#if`/`%#begin`/`%#lambda`/`%#begin-annotation` directly in one hygienic step), exact `##type-id` symbol dispatch and cache-hoisted singletons (`fast-symtab-ref/u`, zero-`___binding_glo_load` hot syntax/context/expander checks), zero-throwaway-allocation `core-quote-syntax/env`/`core-identifier-key/env`, and single-pass `let-values`/`letrec-values`/`letrec*-values`/`lambda` binder unwrapping and fused bind+quote (`core-parse-bind-values`, `core-parse-let-bindings`, `core-bind-and-quote-parsed-values!/env`), allocation-free `stx-pair-car` (`+stx-not-pair+` sentinel preserving `(#f ...)` and `syntax-quote` sealing) paired with single-lookup fused head and expression expansion (`core-expand-head/bind`, `core-expand-expression/head`, `core-expand-block`) and deferred `current-expander-marks` lookup in `core-resolve-identifier`, direct exact-type `core-apply-expander` dispatch with zero-closure `method-ref` fallback for subclasses, exact-type `fast-phi-context?`, zero-parameter `syntax-quote` `resolve-identifier` with lazy `alias-binding` fallback, zero-allocation thread-local compile-context stacks (`current-compile-context-stack` materialized lazily only on `raise-compile-error` and unwound at pass entry via `unwind-protect`, carrying thread-private mutable `local-env`/`path-type`/`active?` pass-state slots via `with-compile-local-env` / `with-compile-path-type` plus pass-seeded `symbol-table`/`local-type`/`mutators`/`optimizer-overlay`/`type-changed?`/`expander-phi` session slots synchronized across `with-compile-expander-phi` and isolated via `current-compile-context-stack = #f` inside demand-load and `eval-in-ssxi-context` to collapse per-node `##dynamic-ref` overhead while preserving standalone external parameter semantics and exception-unwind hygiene), sealed and `__mop-method-epoch`-checked flat `symbolic-table` dispatch in `defcompile-method` / `compile-e` (`current-compile-pass-frame` with pre-resolved 17-slot top-8-tag mode dispatch in `make-compile-tag-cache` backed by a lock-free CAS `+compile-frame-handlers-box+` 4-arg `(self stx e frame)` handler registry, inline `compile-ast-e*`/`compile-ast-head-e` macros eliminating `gx#stx-e` calls on `syntax-quote` AST heads, cached `ctx-id` saved/restored across nested `%#module` unwinds, pure-leaf `void-method`/`identity-method`/`false-method`/`true-method` short-circuiting, fused `compile-e-fast` `gx#syntax-quote::t`/`gerbil#AST::t`/`##pair?` unwrapping, frame-threaded zero-closure `compile-e-each/frame` and structural-sharing `compile-e-map/share` / `xform-let-binds/share` across `::basic-xform` (with sealed-class leaf-bypass skipping pure-void / pure-identity `%#ref` and `%#quote` children inline via pre-unwrapped `compile-e-fast/pre` while keeping open-class epoch validation and `__DEBUG-COMPILE` intact, plus direct `compile-e-map/frame` and registered 4-arg `/frame` runtime codegen handlers across `compile.ss` eliminating double `%#ref` rator compilation and hot `ast-case` matching), direct RHS tag guards in `lift-top-lambdas` and `optimize-annotation/frame`, Pigeonhole-proven count+slot direct lookups for `special-procedure-optimizers-raw` and `basic-expression-type-special-raw`, direct AST destructuring across `basic-expression-type-eval/stk`, `expression-path-types/stk`, `extract-lambda-signature/stk`, `basic-expression-type-lambda/stk`, `greatest-common-type/stk`, `procedure-return-type/direct/stk`, `collect-type-*`, `refine-type-*`, `optimize-call/frame`, and `optimize-if/frame`, 14-slot `stk` carrier caching the verified `phi=0` `gerbil#__gc-table::t` `symbol-table-id-cache` in `stk[11]` (atomically cleared and unwound across `with-compile-expander-phi`, probed via direct slot-1 `id-cache-gcht` under interrupt-disabled `id-cache-ref`/`id-cache-set!` alongside inline `compile-symtab-get*`) plus `boolean-context?` (`stk[12]`) and `decls-unsafe?` (`stk[13]`) synchronized across `defcompile-method`, `with-compile-boolean-context/stk`, `with-compile-decls/stk`, and in-place `set-compile-decls!/stk`, non-leaf-first tag ordering in `compile-e-fast/pre`, `with-compile-local-env/stk` / `with-compile-path-type/stk`, `runtime-identifier=?/stk`, `symbol-in-local-scope?/stk`, and single-pass `xform-let-locals-push!/stk` / `xform-let-locals-binds/stk`), 4-vector lock-free COW optimizer snapshots (`snap[0..2]` raw `symbolic-table` shards for types/classes/methods paired with bijective reverse `snap[3]` `class-names`, thread-private empty-overlay count skips, a 16-slot thread-private overlay primitive class cache `prim-classes` updated on `optimizer-declare-class!`/`optimizer-declare-builtin-class!` and cleared on `optimizer-overlay-set-snapshot!`, a thread-private RCU-guarded negative demand-load cache `demand-cache` keyed by immutable `+deferred-ssxi-by-ns-cell+` pointer identity, `eq?` fixpoint and no-op write elision in `optimizer-declare-type!/stk` preserving non-local delta completeness, and unwrapped `symbol-hash-table::t` `local-type`/`mutators` access), direct-dispatch `stk`-threaded stateless expression-type evaluators (`basic-expression-type-eval/stk`, `apply-basic-expression-type`, `apply-raw-expression-type`, `apply-extract-lambda-signature`, `apply-basic-expression-top-level-type`), direct `!class?`/`!procedure?` type checks eliminating hot MOP `cast` calls paired with linearizable `ep1 == ep2` epoch-validated exact-type dispatch for `!procedure` `return-type`/`apply-return-type`/`optimize-call`/`check-arguments` (falling back to full MOP dispatch on overrides or custom subclasses), single-evaluation predicate classification (`predicate-classify-expr`), empty-mutator `apply-collect-mutable-type-info` bypass, empty-deferred-table `optimizer-demand-load-sym!` short-circuit, `symbolic-table` `symbol-table` maps with a thread-private direct-GCHT `phi=0` positive-only `syntax-quote` binding cache (`symbol-table-id-cache` with interrupt-disabled GC `need-rehash` handling, `identifier-symbol+local?/stk`, invalidated by `add-module-binding!` on uninterned updates) and direct `string->symbol` identifier synthesis, and path-type `parameterize` / `delay` elision in `optimize-if%` and `apply-path-type-if%` that eliminate eager `.ssi`/`prelude-context`/`top-context` `import-binding` materialization, redundant multi-hop lazy resolution cascades, and per-AST-node dynamic-environment allocations while failing closed to standard macro expansion and MOP dispatch on unsupported forms, demand-driven on-demand `.ssxi.ss` loading (`optimizer-prepare-session-ssxi!` / `optimizer-demand-load-ns!` backed by `;;; @ssxi-own-only` emission classification in `compile-ssxi-code`, `(mtime, size)`-validated header caching, lock-free RCU `+deferred-ssxi-by-ns-cell+`, re-entrant superclass loading, and post-commit deferral purge with stale overlay snapshot refresh while failing closed to eager loading for external `declare-method`, cross-module, `namespace: #f`, and legacy `.ssxi.ss` files), compact buffered non-debug `.scm` emission (`emit-scm-code` / `emit-scm-code/fast`, eliminating Gambit `write` `marktable` GC hash-table overhead on acyclic generated code via a per-call 64 KB char buffer — including zero-flush emission for `#!void`, printable/named ASCII characters, and escapable ASCII strings via `scm-string-emit-kind` — while flushing and delegating compound quoted datums, special/uninterned symbols, exotic strings/chars, read-macros, and depth overflows to Gambit `write` and preserving `pretty-print` line layout under `debug:`, paired with 64 KB chunked `##equal?` comparison in `files-byte-equal?`, `u8vector-range-equal?`, and streaming two-cursor `files-byte-equal-ignoring-timestamp?`, pair-first single-hop `compile-e-dispatch-tc!` / pair-specialized `compile-e-dispatch-tc-pair!` inlined across `compile-e-fast`, `compile-e-each/frame`, `compile-e-map/share`, and hoisted `compile-e-map/frame`, direct-slot inline `symbolic-table-ref/inline-hash` / `symbolic-table-ref/inline` probing with single-hash 64-shard lookup, compact `emit-scm-code` emission for `.ssi` and `.ssxi.ss` with hoisted ASCII symbol/keyword classification tables (`scm-plain-symbol-string?/tbl` / `scm-plain-keyword-string?/tbl`), stat-first `runtime-native-output-fresh?` short-circuiting ahead of multi-megabyte byte scans, and right-sized `512`-slot `id-cache` with inlined `id-cache-ref/inline` and single-miss `generate-runtime-binding-id-miss/stk`), and isolating multi-module Stage-0 Scheme expansion (`>= 4` dirty C-target `gxc:` specs) into compiled `:std/make/build/stage0-worker` processes forked via a build-scoped, single-threaded (`-:p1`) pre-warmed POSIX Copy-on-Write Fork-Zygote seed (`stage0-zygote-seed-main`, pre-initializing `:gerbil/compiler`, `(optimizer-info-init!)`, and read-only external dependencies strictly with `srcdir`/`libdir` excluded from `load-path`, verifying `zygote-single-threaded?` before every `zygote-fork-safe`, reaping all forked workers synchronously on shutdown, bypassing the Zygote for boosted `75%`-RAM retries, and falling back to direct compiled workers on unsupported hosts or `GERBIL_STAGE0_NO_ZYGOTE=1`) pinned to bounded-heap ceilings (`GAMBOPT=p1,h<cap>` omitting explicit `l<N>` so Gambit-SMP's native adaptive Immix and MemBalancer remain active alongside its verified `max_heap` concurrent-major trigger cap and thrash circuit breaker, recycling on `64` jobs or post-job live-heap `> min(1 GB, host RAM / 16)`, resolving packaged relative string imports (`"./foo.ss"`, `(export (import: "./foo.ss"))`, `prelude: "./pre.ss"`) via `core-resolve-imported-module-path` to fresh precompiled `.ssi` interfaces on `load-path` to eliminate quadratic source re-expansion, dispatching ready specs via a Critical-Path LPT priority queue `make-priority-workq` over `compute-critical-path-weights`, scaling Stage-0 concurrency proportionally via `bs-stage0-elastic-limit` (`clamp(total-cap - pending-native, fe-cap, s0-cap)`) so Stage-0 remains work-conserving across P-cores without starving while still reserving `total-cap - fe-cap` cores under heavy native backlog, returning `need-deps` for hidden macro imports without discarding warm workers unnecessarily, recovering single-module heap overflows via boosted one-shot retries, and shutting down before native tail drain so parent coordinator RSS stays flat) while governing every Stage-0, Stage-1 adaptive persistent `gsc -i` (`min(cores, P-cores, RAM-GB)` with Gambit native adaptive GC, in-process native incremental/flat Gambit linkfile emission `gsc-link-incremental` / `gsc-link-flat` with SMP parallel header parsing (`parse-gambit-link-infos-parallel` via `##vector-cas!`), a lock-free `(mtime, size)`-validated base link-index cache, optional `#ifdef ___LINKER_INFO` base linkfile emission (`emit-linker-info?` / `gambit-write-linker-info-header!` used by `build-libgerbil.ss` for `libgerbil_.c`) with exact 3-way global partitioning and atomic promotion while omitting dead metadata for final executable/bundle linkfiles and failing closed to warm/cold `gsc -link`, and 25% heap watermark `(##gc)` before 50% live-heap recycle), Stage-2 LPT-weighted (`4x`) `cc`, and `gxtest` slot through a single closed-loop AIMD (with separate hard memory floor `1` and soft CPU-load floor `floor(2*cap/3)`) + memory-weighted + POSIX FIFO jobserver admission governor (`sample-host-pressure!`, `admission-try-acquire!`, `admission-release!` with a slot-0 forward-progress floor) — shares staged `.bundle-obj/<rel>~0.{c,o}` objects (including `GERBIL_BUILD_PREFIX/.bundle-obj` `gerbil-std:` stages for AOT tools in `tools/build-aot.ss` under shared `libgerbil.{dylib,so}`, `-MD -MF` header depfile validation, `opt-sig-v2` flag/tier/toolchain binding, live in-flight `(c-job, obj-job)` DAG chaining, ABI-verified cross-package external precompiled `.bundle-obj/*.o` reuse via `extract-abi-cc-flags` so `exe:` links never recompile prebuilt external dependency packages over package-local `-I`/`-O` differences, in-batch cross-executable single-flight fallback static object deduplication via `+active-exe-static-jobs+` / `claim-exe-static-batch-entry!` / `gsc-exe-static-dedup-stats` with batch-owned staging surviving per-executable cleanup and strict `(scm, ref, link-opts, cc-opts, static-opts, cc-cfg)` flag isolation, `-O0` compilation of Gambit's auto-generated `<bin>__exe_.c` link table via `exe-link-table-cc-opts` (or single-invocation fused `cc` executable linking when link/exe CAS hooks, `-static`, and `GERBIL_GCC` driver overrides are absent), tiered dynamic C-backend & Gambit codegen de-bloat (`gsc-dynamic-cc-tier`, `gsc-dynamic-cc-opts`, `gsc-codegen-mode`, `gsc-skip-phi-native?`, `cleanup-stale-phi-native-artifacts!`, `gsc-resolve-fast-o0-cc-plan`, `gsc-fast-o0-cc-sig`, and `gsc-apply-unopt-cc-options`: emitting `(inlining-limit 0) (not inline-primitives)` for syntax phases `~1`/`~2` and `optimize: #f` modules, `(inlining-limit 0)` preserving `inline-primitives` for non-release `optimize: #t` dynamic packages, and full Gambit defaults for `GERBIL_BUILD_PREFIX` toolchain builds, `GERBIL_BUILD_OPTIMIZED=1`/`GERBIL_BUILD_RELEASE=1`, `GERBIL_CC_TIER=release`, and explicit user `-O1`/`-O2`/`-O3` flags; routing dynamic non-release package objects to fail-closed C23-probed Darwin `/usr/bin/clang -O0` by default or `gcc -Og` under `GERBIL_CC_TIER=balanced` with tier- and backend-isolated `'dyn-stage-v1` CAS keys and `GERBIL_FAST_CC=off` opt-out; skipping redundant native C/object compilation of `~1` macro-support phases in `fast`-tier shared-bundle builds while keeping `~1.scm` on disk, unlinking stale native `~1` objects on tier transitions, isolating Stage-0 CAS keys by `(fast-meta)`, and preserving native `~1` for toolchain/release/balanced/explicit-`-O1`/`-O2`/`-O3`/`-Os`/`-Og` (while allowing explicit `-O0`) and `GERBIL_FAST_META=native`), zero-waste bundle directory walking (`bundle-phase-scm-name?` skipping `.scm` reads for staged/phase units) paired with a 64 KB buffered native linkfile emitter (`make-c-buf-writer` / `gambit-write-nstring/buf!`), single-pass `%%app-dotted` dispatch (`expand-dotted-app` + zero-allocation `dotted-identifier?`) and fast `local-context` `phi != 0` resolution in `core-context-resolve-at`, parallel multi-threaded root-closure spec projection (`discover-module-closure` + lazy/closure/roots `defbuild-script`), two-tier `O(K)` incremental overlay package bundles (`libgerbil-bundle-delta.o1` + `libgerbil-bundle.o1`) linked via single-invocation fused `cc` (`bundle-fused-link!`), parallel `link-package-bundle` sub-DAG submission depending on `active-dynamic-stage-obj-jobs` so `libgerbil-bundle.o1` linking overlaps concurrently with `exe:` linking, and LPT-weighted fallback jobs) directly between package `libgerbil-bundle.o1` bundles and standalone `exe:` links (skipping duplicate full-package `gsc`/`cc` recompilation and redundant `exe:`-only bundle relinks), memoizes `shell-config` / `pkg-config` queries, uses stat-validated `.make-fastpath.db` (`make-fastpath-db-v2`, including clean `exe:` targets for `zero-thread-clean?` NO-OPs), `O(|Delta|)` incremental shared-`libdir` `.pkg-baseline.sexp` baseline stamps (`snap-write-baseline-stamp-incremental!`), and selective `libdir`-first incremental module resolution (with concurrent dirty-dependency waiting, macro-generated import re-expansion guards, transitive runtime `static/*.scm` completion/freshness barriers for `exe:` targets, sound `skip-gxc?` relinking when only transitive runtime bodies change, and compiler `-MD -MF` depfile-bound C-FFI object CAS), splits shared bundles into `libgerbil-std.o1` (expander/macro phases) plus a lazy companion `libgerbil-std0.o1` (never `dlopen`'d by `libgerbil.{dylib,so}` tools), executes native `gsc` compilation and bundle updates sequentially in one VM via `build-bundle.ss --after-plan`, records verified freshness stamps (`stdlib.stamp`, `.link-sig`, `libgerbil.stamp`, `lang.stamp`, `tools.stamp`) to skip redundant VMs across all four self-build stages without cross-invalidating `polydactyl`/`tools` artifacts, lazily loads extended CAS/test/daemon modules in `:std/build-script`, caches `libgerbil` topological module order, verifies per-tool AOT binaries (`gxpkg`, `gxtags`, `gxtest`) in one VM, and installs source trees in a single batch `tar` stream with code-signature-safe binary unlinking.

## Where to go from here

See the [Gerbil Universal Binary and Tools](bach.md) page for more
information about the Gerbil tooling.
