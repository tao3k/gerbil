# Packages and dependencies

The package manager is available as `gerbil pkg` or `gxpkg`. A package
name identifies a repository, for example `git.cons.io/mighty-gerbils/gerbil-utils`.
An import names a module. A single repository can provide many modules
and their names needn't resemble the repository URL.

## A project and its dependencies

Run these commands in the directory containing `gerbil.pkg`.
[Getting started](./getting-started.md) shows how to create a project.

```sh
gerbil deps
gerbil deps add git.cons.io/mighty-gerbils/gerbil-utils
gerbil deps install
gerbil build
```

The first command lists declared dependencies. `-a` adds one to the
`depend:` list in `gerbil.pkg`. `-i` installs the recorded dependencies.
Use `-a -i` together to do both. The package file is a property list.
For the greeting project it might now read

```scheme
(package: example
 depend: ("git.cons.io/mighty-gerbils/gerbil-utils"))
```

Append `@tag` to a repository name to select a particular Git tag.
Commit the package file with your code. After checking out the project
on another machine, run `gerbil deps install` followed by `gerbil build`.

`gerbil deps update` updates dependencies. `gerbil deps remove name` removes
a declaration. Uninstalling an installed package is a separate operation.

## Work on a dependency

If you have the dependency checked out next to your project, link it
into the workspace in place of installing it from the network.

```sh
pkg=git.cons.io/mighty-gerbils/gerbil-utils
gerbil pkg link "$pkg" "$PWD/../gerbil-utils"
gerbil pkg build "$pkg"
gerbil pkg list
```

A link points to your working tree. Changes to a module still require
a build. Use `gerbil pkg unlink "$pkg"` to remove the link.

## Manage a workspace

`gerbil pkg list` shows the packages in the active workspace. This
is usually the project's `.gerbil` directory when run at the project
root. To inspect your global workspace from the same directory, use
`gerbil pkg list -g` or `gerbil pkg list --global-env`. An explicit
[`GERBIL_PATH`](./env-vars.md#gerbil_path) takes precedence.

| Command | Operation |
| --- | --- |
| `gerbil pkg install name` | Fetch and build a package |
| `gerbil pkg update name` | Update an installed package |
| `gerbil pkg build name` | Rebuild one installed or linked package |
| `gerbil pkg build all` | Rebuild all installed packages |
| `gerbil pkg clean name` | Remove build products |
| `gerbil pkg uninstall name` | Remove an installed package |
| `gerbil pkg retag` | Regenerate the workspace's tags |

Install packages from sources you trust. Builds run with your privileges.
Both the build script and macro expansion can execute code.

## Find and publish packages

`gerbil pkg search keyword ...` searches the
[Mighty Gerbils directory](https://git.cons.io/mighty-gerbils/gerbil-directory)
and any directories you've configured. All the keywords must match.
Use `gerbil pkg dir list` to list directories and `gerbil pkg dir add URL` to
add a repository containing a `package-list` file or a direct URL to
the list. It's an association list from package names to property lists
with a `description:` entry.

A package doesn't have to appear in a directory to be installable.
Publish the repository with its `gerbil.pkg` and `build.ss`. The usual
way to write `build.ss` is to import `:std/build-script` and use
`defbuild-script`. That gives the package manager the actions it needs to
inspect the build specification, build the package and clean its outputs.
