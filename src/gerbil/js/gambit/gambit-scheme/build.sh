#!/bin/sh
# Compile the scheme code of the npm package gambit-scheme: gambit and its compiler.
#   build.sh <gambit-dir> <output-dir>
# It needs the source of gambit, and in PATH a gsc with the js target (configure
# --enable-targets=js). The result is in <output-dir>/gambit-scheme. Then make dist with
#   BUILD_DIR=<output-dir> pnpm build
set -eu
gambit="${1:?usage: build.sh <gambit-dir> <output-dir>}"
out="${2:?usage: build.sh <gambit-dir> <output-dir>}"
mkdir -p "${out}/gambit-scheme/compiler"
out="$(cd "${out}/gambit-scheme"; pwd -P)"
gambit="$(cd "${gambit}"; pwd -P)"
here="$(cd "$(dirname "$0")"; pwd -P)"

gambit_js="$(gsc -i -e '(display (path-expand "~~lib/_gambit.js"))')"
link_js="${out}/embed_.js"
gambit_src="${here}/src"
. "${here}/names.sh"

# The compiler. The native code back ends are left out. The C back end is not, as the rest
# of the compiler uses parts of it.
compiler="_host _utils _source _parms _env _ptree1 _ptree2 _gvm _back _front _prims
          _t-c-1 _t-c-2 _t-c-3 _t-univ-1 _t-univ-2 _t-univ-3 _t-univ-4 _gsclib"

# as in gambit's gsc/makefile.in, but with type-cast as defined in gsc.scm
prelude="(##namespace(\"c#\"))(##include\"${gambit}/lib/header.scm\")"
prelude="${prelude}(declare (not inline-primitives ##type ##type-cast))"
export out prelude

# These are modules to load later, not to link. The numbers keep them in order.
(cd "${gambit}/gsc"
 i=100
 for file in "${here}/src/gsc.scm" $(printf '%s.scm ' ${compiler}); do
     i=$((i + 1)); echo "${i} ${file}"
 done |
     xargs -P "${GAMBIT_BUILD_CORES:-1}" -L 1 sh -c '
         echo "... compile $2"
         rm -f "${out}/compiler/$1.js"
         gsc -target js -prelude "${prelude}" -o "${out}/compiler/$1.js" "$2"
     ' sh)

# gambit itself
cd "${out}"
gsc -target js -c -o embed.js "${here}/src/embed.scm"
gsc -target js -link -o embed_.js embed.js
program_js embed.js > program.js
module program.js > gambit.js
register_names > registers
cp "${gambit}/LICENSE-2.0.txt" "${gambit}/LGPL.txt" .
