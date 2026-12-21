#!/bin/sh
# Compile gambit's compiler to js. Run it with the gerbil being built:
#   ./run.sh src/gerbil/js/gambit/gambit-scheme/build-gsc.sh <output-dir>
# Then use it with node, for instance:
#   export GAMBIT_LIB=<output-dir>/lib
#   node <output-dir>/gsc.js -target js -c hello.scm
# It can't link programs with -exe, which runs a shell script. Instead, do:
#   node <output-dir>/gsc.js -target js -link -o hello_.js hello.js
#   cat hello_.js <output-dir>/lib/_gambit.js hello.js > hello-exe.js
set -eu
out="${1:?usage: build-gsc.sh <output-dir>}"
mkdir -p "${out}/gsc" "${out}/lib"
out="$(cd "${out}"; pwd -P)"
here="$(cd "$(dirname "$0")"; pwd -P)"
gambit="$(cd "${here}/../../../../gambit"; pwd -P)"

# The native code back ends are left out. The C back end is not, as the rest of the
# compiler uses parts of it.
modules="_host _utils _source _parms _env _ptree1 _ptree2 _gvm _back _front _prims
         _t-c-1 _t-c-2 _t-c-3 _t-univ-1 _t-univ-2 _t-univ-3 _t-univ-4 _gsclib _gsc"

# as in gambit's gsc/makefile.in, but with type-cast as defined in gsc.scm
prelude="(##namespace(\"c#\"))(##include\"${gambit}/lib/header.scm\")"
prelude="${prelude}(declare (not inline-primitives ##type ##type-cast))"
export out prelude

cd "${gambit}/gsc"
for file in "${here}/src/gsc.scm" $(printf '%s.scm ' ${modules}); do echo "${file}"; done |
    xargs -P "${GERBIL_BUILD_CORES:-$(nproc)}" -I '{}' sh -c '
        echo "... compile $1"
        gsc -target js -prelude "${prelude}" -o "${out}/gsc/$(basename "$1" .scm).js" -c "$1"
    ' sh '{}'

cd "${out}/gsc"
gsc -target js -exe -o "${out}/gsc.js" gsc.js $(printf '%s.js ' ${modules})

# the files that programs include, and the runtime to link them with
(cd "${gambit}/lib" && find . -name '*.scm' -o -name '*.sld' | tar cf - -T -) |
    tar xf - -C "${out}/lib"
cp "$(gsc -e '(display (path-expand "~~lib/_gambit.js"))')" "${out}/lib"
