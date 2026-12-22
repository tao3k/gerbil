# Community and Contributing

Gerbil is developed in the open. Questions, bug reports and patches are all welcome.

## Where to ask

- **Chat**: the [Gerbil room](https://matrix.to/#/#gerbil-scheme_community:gitter.im) on
  Matrix is the place for questions and support. It is the same room as
  [gerbil-scheme on Gitter](https://gitter.im/gerbil-scheme/community).
- **Development chat**: the [core room](https://matrix.to/#/#gerbil-scheme-core:gitter.im) on
  Matrix, for work on Gerbil itself.
- **Mailing list**: [gerbil-users](https://groups.google.com/a/hackzen.org/g/gerbil-users).

## Where the code is

Gerbil lives on its own server, [git.cons.io](https://git.cons.io):

- [the source](https://git.cons.io/mighty-gerbils/gerbil), with this documentation in `doc/`
  and next to the modules in `src/`
- [the issues](https://git.cons.io/mighty-gerbils/gerbil/issues)
- [the pull requests](https://git.cons.io/mighty-gerbils/gerbil/pulls)
- [the releases](https://git.cons.io/mighty-gerbils/gerbil/releases)
- [the package directory](https://git.cons.io/mighty-gerbils/gerbil-directory), a list of
  packages for Gerbil

## Reporting a bug

Look through [the issues](https://git.cons.io/mighty-gerbils/gerbil/issues) first, then open a
new one. Say what you ran, what you expected and what happened, and add the output of
`gerbil version`. If you aren't sure that it is a bug, ask in the chat.

Documentation that is missing, out of date or unclear is a bug too.

## Sending a change

1. Register on [git.cons.io](https://git.cons.io). A new account may need more rights before it
   can open a pull request: ask in the chat.
2. Fork [the repository](https://git.cons.io/mighty-gerbils/gerbil) and make the change.
3. Open a pull request.

You can also send a patch to the mailing list.

[CONTRIBUTING.md](https://git.cons.io/mighty-gerbils/gerbil/src/branch/master/CONTRIBUTING.md)
has the details: branch names, how the documentation and the standard library are organised,
and what a pull request should have. [Hacking on the standard
library](hacking-on-the-stdlib.md) shows how to build and test a change to it.
