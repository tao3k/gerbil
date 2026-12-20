#!/bin/sh
# Expand each source module with the checkout's compiler settings.
set -eu

if [ "$#" -eq 0 ]; then
    echo "Usage: $0 FILE ..." >&2
    exit 2
fi

root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
if [ ! -x "$root/build/bin/gxi" ]; then
    echo "Missing $root/build/bin/gxi; build stage1 first." >&2
    exit 1
fi

for file do
    "$root/run.sh" env GERBIL_HOME="$root/build" \
        GERBIL_LOADPATH="$root/build/lib:${GERBIL_LOADPATH:+$GERBIL_LOADPATH:}$root/src" \
        GERBIL_CHECK_SOURCE="$file" "$root/build/bin/gxi" \
        -e '(import :gerbil/expander :gerbil/compiler)' \
        -e '(parameterize ((current-compilation-target (quote C))
                           (current-expander-compiling? #t))
              (import-module (path-expand (getenv "GERBIL_CHECK_SOURCE")) #t))'
done
