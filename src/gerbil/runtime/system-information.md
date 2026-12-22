# System information

`(gerbil-system)` identifies the system as `gerbil-gambit`.
`(gerbil-runtime-smp?)` reports whether this build has the SMP runtime.
`(gerbil-home)` honors `GERBIL_HOME` and otherwise expands the installation
path `~~`. `(gerbil-path)` honors `GERBIL_PATH` and defaults to
`~/.gerbil`. See the [loader](loader.md) for the module search path.

Include the build manifest in a diagnostic report when two installations
behave differently. It identifies the component versions behind the command,
which is especially useful for an executable built separately from the
installed interpreter.

## Version and build manifests

`gerbil-system-manifest` lists the system layers as pairs of name and
version strings. `(gerbil-system-version-string)` formats that manifest.
An application may install a separate manifest, for example to show its
own version above the Gerbil and Gambit versions.

| Procedure | Meaning |
| --- | --- |
| `(build-manifest)`, `(build-manifest-set! layers)` | Read or replace the active list of layers |
| `(build-manifest/head)` | A one-element list containing the first layer. Requires a nonempty manifest |
| `(build-manifest/layer name)` | A list containing the named layer or an empty list |
| `(display-build-manifest manifest port)` | Display the layers. Defaults to the active manifest and current output port |
| `(build-manifest-string manifest)` | Return the same text as a string. Defaults to the active manifest |
| `(gerbil-greeting)`, `(gerbil-greeting-set! text)` | Read or set the interactive greeting |

```scheme
(build-manifest-string '(("Tally" . "1.0") ("Gerbil" . "v0.19")))
;; "Tally 1.0 on Gerbil v0.19"
```
