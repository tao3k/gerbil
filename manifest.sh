#!/bin/sh
# Create a version MANIFEST so you can build a git-less tarball of Gerbil.
#
# Given an argument $1, use it as the gerbil_stamp_version, e.g. for a release.
# Otherwise, extract the gerbil_stamp_version from git.
#
# Commit the MANIFEST to git for a release and a release only.
# Delete it from git immediately after release.
# See doc/reference/dev/release.md for instructions.
#
# git grep MANIFEST will tell you which files care about the MANIFEST

# Image builds can write the manifest into their staging directory and stamp
# the submodule revision recorded by Gerbil, independently of its working tree.
gambit_revision=${3:-HEAD}
cat > "${2:-MANIFEST}" <<EOF
gerbil_stamp_version=${1:-$(git describe --tags --always)}
gambit_stamp_version=$(git -C src/gambit describe --tags --always "$gambit_revision")
gambit_stamp_ymd=$(TZ=UTC git -C src/gambit show -s --date='format-local:%Y%m%d' --format=%cd "$gambit_revision")
gambit_stamp_hms=$(TZ=UTC git -C src/gambit show -s --date='format-local:%H%M%S' --format=%cd "$gambit_revision")
EOF
