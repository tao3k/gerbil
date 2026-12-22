# The Gerbil release process

A release must identify the Gerbil sources, the generated bootstrap
and the exact Gambit revision that went into the build. A developer
with only the source archive should be able to build that combination
without a Git checkout.

## Prepare the candidate

1. Review the [pull requests](https://git.cons.io/mighty-gerbils/gerbil/pulls)
   and [open issues](https://git.cons.io/mighty-gerbils/gerbil/issues)
   for release blockers. Agree on the target branch and tag.
2. Update the changelog, migration notes and installation instructions.
   Call out changes to source compatibility, generated interfaces,
   package layout and supported platforms.
3. If the language implementation changed, check the
   [bootstrap](bootstrap.md) against the release candidate. Review the
   generated changes separately.
4. Verify the pinned Gambit revision. From a clean checkout with the
   submodule initialized, compare these three values.

```sh
git rev-parse HEAD:src/gambit
git -C src/gambit rev-parse HEAD
grep '^readonly default_gambit_tag=' configure
```

The first is the Git submodule revision recorded by Gerbil. The second
is the actual working checkout. The third is the default selected by
`configure` for a development build. Resolve any discrepancy before
generating the release manifest.

## Validate a clean build

Build and test on the supported targets, including Linux x86-64 and
macOS arm64. Use fresh build directories to catch dependencies on
stale compiler interfaces or locally installed libraries. Coordinate
additional platform coverage with the [core team](../guide/community.md).

- Build from the checked-in bootstrap and run `make check`. Record any
  prerequisites, feature flags and tests that require external services.
- Test the installation from outside the source tree. Check
  `gerbil version`, run a script and build and test a small package.
- Build the site and check the [Getting started](../guide/getting-started.md)
  commands with the candidate. Verify any additional backends that will ship.
- Check the packaging recipes and availability of matching releases
  for separately distributed libraries.

## Stamp the release

The top-level `MANIFEST` records the Gerbil version, Gambit version and
UTC timestamp of the Gambit commit. It serves a different purpose from
a project's [manifest.ss](build.md#version-manifests).

For example, to prepare the v0.19 release commit, run the following
from the repository root with the release sources checked out.

```sh
tag=v0.19
./manifest.sh "$tag"
cat MANIFEST
```

Review the release-only change and commit `MANIFEST` with the release
stamp. Once that change has landed, identify the exact release commit.
Tag that commit and verify the tag before building artifacts.

## Package the sources

A Git archive of the main repository alone omits the contents of
`src/gambit`. Include the submodule at the revision recorded by the
release tag. The following example uses a fresh temporary directory
to assemble the two trees. Run it from the Gerbil repository with
both revisions available locally.

```sh
set -eu
tag=v0.19
name="gerbil-$tag"
stage=$(mktemp -d)
pin=$(git rev-parse "$tag:src/gambit")
git archive --prefix="$name/" -o "$stage/gerbil.tar" "$tag"
git -C src/gambit archive --prefix="$name/src/gambit/" -o "$stage/gambit.tar" "$pin"
tar -xf "$stage/gerbil.tar" -C "$stage"
tar -xf "$stage/gambit.tar" -C "$stage"
test -f "$stage/$name/MANIFEST"
test -f "$stage/$name/src/gambit/configure"
tar -czf "$name.tar.gz" -C "$stage" "$name"
```

Unpack the result outside any checkout and repeat the source build.
When `configure` finds both `MANIFEST` and `src/gambit/configure`, it
uses the recorded stamps and the bundled source. Check the version
reported by the installed program against the release tag.

## Publish and follow up

- Publish the release notes, source archive and verified binary packages
  on the [release page](https://git.cons.io/mighty-gerbils/gerbil/releases).
  Verify the downloadable files and their checksums. A workflow configured
  on one hosting service may not run on another.
- Remove `MANIFEST` in a follow-up commit on the development line so
  ordinary checkouts resume deriving versions from Git. Keep the
  release tag on the stamped commit.
- Update external package recipes with the final revision and archive
  checksums. Verify the published documentation and links, then send
  the announcement to the [community](../guide/community.md).
