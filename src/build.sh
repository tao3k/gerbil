#!/bin/sh
set -eu
cd $(dirname "$0") # Change to this directory

#===============================================================================
# Assuming this script is run with: `cd $GERBIL_BASE/src && ./build.sh`
#===============================================================================

# utility to get number of cores from make -j
build_flags_cores() {
    for x in $1; do
        case $x in
            -j*)
                echo ${x##-j}
                break
                ;;
            *)
                ;;
        esac
    done
}

# Check for GERBIL_PREFIX being set
# This is necessary for the bach build script to set the correct RUNPATH in the
# gerbil binary.
if [ "x${GERBIL_PREFIX:-}" = "x" ]; then
    echo "GERBIL_PREFIX is not set"
    exit 1
fi

## global constants
readonly GERBIL_SOURCE="$(pwd -P)"
readonly GERBIL_BASE="$(dirname "${GERBIL_SOURCE}")"
readonly GERBIL_STAGE0="${GERBIL_BASE}/bootstrap"

export GERBIL_SOURCE GERBIL_STAGE0

## Build Environment
GERBIL_BUILD_PREFIX="${GERBIL_BASE}/build"
export GERBIL_BUILD_PREFIX

GERBIL_GSC="${GERBIL_BUILD_PREFIX}/bin/gsc"
export GERBIL_GSC

GERBIL_LOADPATH="${GERBIL_BUILD_PREFIX}/lib"
export GERBIL_LOADPATH

GAMBOPT="~~bin=${GERBIL_BUILD_PREFIX}/bin,~~lib=${GERBIL_BUILD_PREFIX}/lib,~~include=${GERBIL_BUILD_PREFIX}/include"
export GAMBOPT

PATH="${GERBIL_BUILD_PREFIX}/bin:${GERBIL_STAGE0}/bin:${PATH}"
export PATH

# required when --enable-shared
if [ "x${LD_LIBRARY_PATH:-}" = "x" ]; then
    LD_LIBRARY_PATH="${GERBIL_BUILD_PREFIX}/lib"
else
    LD_LIBRARY_PATH="${GERBIL_BUILD_PREFIX}/lib:${LD_LIBRARY_PATH}"
fi

DYLD_LIBRARY_PATH="$LD_LIBRARY_PATH"
DYLD_FALLBACK_LIBRARY_PATH="$LD_LIBRARY_PATH"

export LD_LIBRARY_PATH DYLD_LIBRARY_PATH DYLD_FALLBACK_LIBRARY_PATH

if [ "x${GERBIL_BUILD_FLAGS:-}" != "x" ]; then
    num_cores=$(build_flags_cores "${GERBIL_BUILD_FLAGS}")
    if [ "x${num_cores:-}" != "x" ]; then
        GERBIL_BUILD_CORES=${num_cores}
        export GERBIL_BUILD_CORES
    fi
fi

if [ -z "${GERBIL_BUILD_AOT_TOOLS:-}" ]; then
  case "$(uname -s)" in
    Darwin) GERBIL_BUILD_AOT_TOOLS=yes ;;
    *) GERBIL_BUILD_AOT_TOOLS=no ;;
  esac
fi
export GERBIL_BUILD_AOT_TOOLS

if [ "x${GERBIL_BUILD_CORES:-}" != "x" ]; then
    echo "--- using ${GERBIL_BUILD_CORES} cores for the build"
fi

#===============================================================================
## feedback
feedback_err() {
  (1>&2 echo "*** ERROR; ${1}")
}

feedback_low() {
  echo "[*] ${1}"
}

feedback_mid() {
  echo ">>> ${1}"
}

die() {
  local exitcode=$?
  feedback_err "build failed"
  exit $exitcode
}

target_setup() {
  local target="${1}"
  rm -rf "${target:?}/bin"  # warning: `:?` necessary for safety
  rm -rf "${target:?}/lib"  # warning: `:?` necessary for safety
  rm -rf "${target:?}/.bundle-obj"
  mkdir -p "${target}/bin"
  mkdir -p "${target}/lib"
  mkdir -p "${target}/include"
}

build_prepare() {
  feedback_mid "Preparing build"
  feedback_low "preparing ${GERBIL_STAGE0}"
  target_setup "${GERBIL_STAGE0}"
  feedback_low "preparing ${GERBIL_BUILD_PREFIX}"
  target_setup "${GERBIL_BUILD_PREFIX}"
}

build_gambit() {
  feedback_low "Building Gambit in ${GERBIL_BUILD_PREFIX}/gambit"
  feedback_mid "Building core gambit"
  (cd gambit && rm -rf boot gsc-boot) || die
  (cd gambit && m="make -j ${GERBIL_BUILD_CORES:-1}" && $m bootstrap && $m bootclean && $m lib-phase1 && $m core) || die

  feedback_mid "Installing Gambit to ${GERBIL_BUILD_PREFIX}"
  cp -v gambit/gsi/gsi "${GERBIL_STAGE0}/bin"
  cp -v gambit/gsc/gsc gambit/bin/gambuild-C "${GERBIL_BUILD_PREFIX}/bin"
  cp -v gambit/include/gambit.h gambit/include/gambit-not*.h "${GERBIL_BUILD_PREFIX}/include"
  cp -v gambit/lib/*\#.scm "${GERBIL_BUILD_PREFIX}/lib"
  if [ -d gambit/lib/_thread ]; then
      mkdir -p "${GERBIL_BUILD_PREFIX}/lib/_thread"
      cp -v gambit/lib/_thread/hdr-*.scm "${GERBIL_BUILD_PREFIX}/lib/_thread"
  fi
  cp -v gambit/lib/_define-syntax.scm "${GERBIL_BUILD_PREFIX}/lib"
  cp -v gambit/gsc/*\#.scm "${GERBIL_BUILD_PREFIX}/lib"
  cp -v gambit/lib/_gambit.c "${GERBIL_BUILD_PREFIX}/lib"
  for f in lib/libgambit.so lib/libgambit.a lib/libgambit.dylib\
           gsi/libgambitgsi.so gsi/libgambitgsi.a  gsi/libgambitgsi.dylib\
           gsc/libgambitgsc.so gsc/libgambitgsc.a gsc/libgambitgsc.dylib;
  do
      if [ -e gambit/$f ]; then
          cp -v gambit/$f "${GERBIL_BUILD_PREFIX}/lib"
      fi
  done
}

build_boot_gxi () {
  feedback_low "Compiling bootstrap gxi shim"
  (cd gerbil && ${CC:-cc} -O2 -o boot-gxi boot-gxi.c)
}

finalize_stage0 () {
  local target_lib="${1}"
  local target_bin="${2}"
  cp -v gerbil/boot/*.scm \
     "${target_lib}"
  cp -v gerbil/boot-gxi \
     "${target_bin}"
}

clean_stage0() {
  ## clean up stage0
  feedback_low "Cleaning up bootstrap"
  rm -rf "${GERBIL_STAGE0}"
}

finalize_stage1 () {
  local target_lib="${1}"
  local target_bin="${2}"
  cp -v gerbil/interactive/*.ss \
     "${target_lib}"
  (cd "${target_bin}" && ln -sf gerbil gxi)
  (cd "${target_bin}" && ln -sf gerbil gxc)
}

enable_gcc_fast_macro_flags() {
  case " ${CORCXXFLAGS_GAMBUILD:-} " in
    *" -ftrack-macro-expansion=0 "*) return 0 ;;
  esac
  local gambuild="${GERBIL_BUILD_PREFIX}/bin/gambuild-C"
  if [ -x "$gambuild" ]; then
    # GCC otherwise retains expansion history for Gambit's C macros, spiking RSS.
    if native_cc="$("$gambuild" C_COMPILER)" &&
       [ -n "$native_cc" ] &&
       (set -f; $native_cc -Werror -ftrack-macro-expansion=0 -x c -fsyntax-only /dev/null) >/dev/null 2>&1 &&
       native_flags="$("$gambuild" CORCXXFLAGS_GAMBUILD)"; then
      CORCXXFLAGS_GAMBUILD="-ftrack-macro-expansion=0 $native_flags"
      export CORCXXFLAGS_GAMBUILD
    fi
  fi
}

build_stage0 () {
  enable_gcc_fast_macro_flags
  local target_bin="${GERBIL_STAGE0}/bin"
  local target_lib="${GERBIL_STAGE0}/lib"

  ## feedback
  feedback_low "Building Gerbil bootstrap"

  ## gerbil bootstrap
  feedback_mid "preparing bootstrap"
  cp -R bootstrap/gerbil "${target_lib}"
  find "${target_lib}" -name \*.scm > .build.stage0

  feedback_mid "compiling bootstrap gerbil"
  GAMBOPT="${GAMBOPT:+${GAMBOPT},}p1" gsi ./build/build0.scm || die

  ## cleaning up
  rm -f .build.stage0

  ## finalize build
  feedback_mid "finalizing bootstrap"
  finalize_stage0 "${target_lib}" "${target_bin}"
}

build_stage1 () {
  enable_gcc_fast_macro_flags
  ## constants
  local target_bin="${GERBIL_BUILD_PREFIX}/bin"
  local target_lib="${GERBIL_BUILD_PREFIX}/lib"
  local target_lib_gerbil="${GERBIL_BUILD_PREFIX}/lib/gerbil"
  local target_lib_static="${GERBIL_BUILD_PREFIX}/lib/static"

  ## feedback
  feedback_low "Building Gerbil core"

  ## stage1 build
  feedback_mid "preparing core build"
  rm -rf "${target_lib_gerbil}" "${target_lib_static}"/gerbil__*
  mkdir -p "${target_lib_gerbil}"
  cp -v gerbil/builtin.ssxi.ss gerbil/builtin-inline-rules.ssxi.ss "${target_lib_gerbil}"
  mkdir -p "${target_lib_static}"

  feedback_mid "updating gerbil version"
  gsi ./build/build-version.scm || die

  GERBIL_HOME="${GERBIL_STAGE0}" # required by boot-gxi
  export GERBIL_HOME

  feedback_mid "compiling gerbil core"
  GAMBOPT="${GAMBOPT:+${GAMBOPT},}p1" "${GERBIL_STAGE0}/bin/boot-gxi" ./build/build1.ss || die

  feedback_mid "compiling gerbil bach"
  GAMBOPT="${GAMBOPT:+${GAMBOPT},}p1" GERBIL_LOADPATH="${GERBIL_STAGE0}/lib" "${GERBIL_STAGE0}/bin/boot-gxi" ./build/build-bach.ss || die

  ## unset GERBIL_HOME from its bootstrap value to avoid confusing the rest of the build
  unset GERBIL_HOME

  ## finalize build
  feedback_mid "finalizing build ${final:+${final_string}}"
  finalize_stage1 "${target_lib}" "${target_bin}"

  feedback_mid "compiling gerbil core native modules"
  "${target_bin}/gxi" -e '(parameterize ((__scheme-source #t)) (load "./build/build1-native.scm"))' || die

  feedback_mid "building gerbil core bundle"
  "${target_bin}/gxi" ./build/build-bundle.ss || die
}

build_stage1_bach () {
  enable_gcc_fast_macro_flags
  ## constants
  local target_bin="${GERBIL_BUILD_PREFIX}/bin"
  local target_lib="${GERBIL_BUILD_PREFIX}/lib"
  local target_lib_gerbil="${GERBIL_BUILD_PREFIX}/lib/gerbil"
  local target_lib_static="${GERBIL_BUILD_PREFIX}/lib/static"

  GERBIL_HOME="${GERBIL_STAGE0}" # required by boot-gxi
  export GERBIL_HOME

  feedback_mid "compiling gerbil bach"
  if [ -x "${target_bin}/gxi" ]; then
    unset GERBIL_HOME
    "${target_bin}/gxi" ./build/build-bach.ss || die
  else
    "${GERBIL_STAGE0}/bin/boot-gxi" ./build/build-bach.ss || die
  fi

  ## unset GERBIL_HOME from its bootstrap value to avoid confusing the rest of the build
  unset GERBIL_HOME

  ## finalize build
  feedback_mid "finalizing build ${final:+${final_string}}"
  finalize_stage1 "${target_lib}" "${target_bin}"
}

debug_stage1() {
    GERBIL_HOME="${GERBIL_STAGE0}" # required by boot-gxi
    export GERBIL_HOME

    gdb "${GERBIL_STAGE0}/bin/boot-gxi" ./build/build1.ss

    unset GERBIL_HOME
}

debug_stage1_bach() {
    GERBIL_HOME="${GERBIL_STAGE0}" # required by boot-gxi
    export GERBIL_HOME

    gdb "${GERBIL_STAGE0}/bin/boot-gxi" ./build/build-bach.ss

    unset GERBIL_HOME
}

## commands
build_stdlib () {
  feedback_low "Building stdlib"
  (
    cd std
    if [ "${GERBIL_BUILD_TARGET:-C}" = C ]; then
      enable_gcc_fast_macro_flags
      _std_bundle="${GERBIL_BUILD_PREFIX}/lib/libgerbil-std.o1"
      _std_bundle_sig="${GERBIL_BUILD_PREFIX}/.bundle-obj/libgerbil-std.o1.link-sig"
      _std0_bundle="${GERBIL_BUILD_PREFIX}/lib/libgerbil-std0.o1"
      _std0_bundle_sig="${GERBIL_BUILD_PREFIX}/.bundle-obj/libgerbil-std0.o1.link-sig"
      _std_stamp="${GERBIL_BUILD_PREFIX}/.bundle-obj/stdlib.stamp"
      _std_expected="target=${GERBIL_BUILD_TARGET:-C} build=${GERBIL_BUILD_PREFIX} prefix=${GERBIL_PREFIX:-${GERBIL_BUILD_PREFIX}}"
      # (`inv_StdlibFastPathSound`, `inv_SplitBundlePerPhaseFreshnessSound`):
      # skip booting `gxi` on pure NO-OP when stdlib.stamp matches target/prefix, debug is
      # off, both split bundles + verified link-sigs & fastpath DB exist, and no std source,
      # build-bundle.ss, core `.ssi`, `_gambit#.scm`, `gxc`/`gsc`, or emitted `lib/std/*.scm`
      # is newer than the verified stamp.
      if [ -z "${GERBIL_BUILD_DEBUG:-}" ] && \
         [ -f "$_std_stamp" ] && \
         [ "$(cat "$_std_stamp" 2>/dev/null)" = "$_std_expected" ] && \
         [ -f "$_std_bundle" ] && [ -f "$_std_bundle_sig" ] && \
         [ -f "$_std0_bundle" ] && [ -f "$_std0_bundle_sig" ] && \
         [ -f "${GERBIL_BUILD_PREFIX}/lib/std/make.ssi" ] && \
         [ -f "${GERBIL_BUILD_PREFIX}/lib/std/build-config.ssi" ] && \
         [ -f "${GERBIL_BUILD_PREFIX}/lib/std/build-script.ssi" ] && \
         [ -f "${GERBIL_BUILD_PREFIX}/lib/.make-fastpath.db" ] && \
         [ ! ../build/build-bundle.ss -nt "$_std_stamp" ] && \
         [ ! "${GERBIL_BUILD_PREFIX}/lib/_gambit#.scm" -nt "$_std_stamp" ] && \
         [ ! "${GERBIL_BUILD_PREFIX}/bin/gxc" -nt "$_std_stamp" ] && \
         [ ! "${GERBIL_BUILD_PREFIX}/bin/gsc" -nt "$_std_stamp" ] && \
         [ -z "$(find . \( -type d -o -name '*.ss' -o -name '*.c' -o -name '*.h' -o -name '*.scm' \) \
                      ! -name '*-test.ss' -newer "$_std_stamp" -print -quit 2>/dev/null)" ] && \
         [ -z "$(find "${GERBIL_BUILD_PREFIX}/lib/gerbil" \
                      ! -path '*/gerbil/tools/*' ! -path '*/gerbil/polydactyl*' \
                      -name '*.ssi' -newer "$_std_stamp" -print -quit 2>/dev/null)" ] && \
         [ -z "$(find "${GERBIL_BUILD_PREFIX}/lib/std" -name '*.scm' -newer "$_std_stamp" -print -quit 2>/dev/null)" ]; then
        echo "... up to date ${_std_bundle}"
        exit 0
      fi
      # Exit the expander frontend before starting native gsc/C compilation.
      # Disable CAS during Gerbil's own bootstrap build so cold builds never
      # hash/compress 400+ stdlib modules into `<repo>/.gerbil/cas`.
      plan_dir="$(mktemp -d "${TMPDIR:-/tmp}/gerbil-stdlib.XXXXXXXX")" || exit 1
      trap 'rm -rf -- "$plan_dir"' EXIT
      GERBIL_NO_CAS=1 gxi -:live-ratio=60 ./build.ss --emit-native "$plan_dir/output" || exit 1
      # (`inv_EmptyNativePlanSkipsExtraVMsSafely`): when zero native
      # compile jobs were emitted, skip the redundant `--compile-native` VM boot;
      # skip `build-bundle.ss` only when `libgerbil-std.o1` already exists and
      # is strictly newer than every core `.ssi` and emitted `.scm` output.
      if grep -q '(compilation-output (files) (gsc))' "$plan_dir/output" 2>/dev/null && \
         [ "$(wc -c < "$plan_dir/output")" -le 48 ]; then
        bundle="${GERBIL_BUILD_PREFIX}/lib/libgerbil-std.o1"
        bundle_sig="${GERBIL_BUILD_PREFIX}/.bundle-obj/libgerbil-std.o1.link-sig"
        std0_bundle="${GERBIL_BUILD_PREFIX}/lib/libgerbil-std0.o1"
        std0_sig="${GERBIL_BUILD_PREFIX}/.bundle-obj/libgerbil-std0.o1.link-sig"
        # (`inv_BundleVerifiedStampSound`, `inv_SplitBundlePerPhaseFreshnessSound`):
        # when `build-bundle.ss` verified `bundle-up-to-date?` / `std0-up-to-date?` and advanced
        # their link-sig stamps, compare core `.ssi` and `.scm` against the older verified stamp
        # so NO-OP skips redundant `build-bundle.ss` VMs without touching either `.o1` image.
        bundle_stamp="$bundle"
        if [ -f "$bundle" ] && [ -f "$bundle_sig" ] && [ "$bundle_sig" -nt "$bundle" ]; then
          bundle_stamp="$bundle_sig"
        fi
        std0_stamp="$std0_bundle"
        if [ -f "$std0_bundle" ] && [ -f "$std0_sig" ] && [ "$std0_sig" -nt "$std0_bundle" ]; then
          std0_stamp="$std0_sig"
        fi
        if [ -f "$bundle_stamp" ] && [ -f "$std0_stamp" ] && [ "$bundle_stamp" -nt "$std0_stamp" ]; then
          bundle_stamp="$std0_stamp"
        fi
        if [ ! -f "$bundle" ] || [ ! -f "$std0_bundle" ] || \
           [ "${GERBIL_BUILD_PREFIX}/lib/gerbil/compiler/driver.ssi" -nt "$bundle_stamp" ] || \
           [ -n "$(find "${GERBIL_BUILD_PREFIX}/lib/std" "${GERBIL_BUILD_PREFIX}/lib/gerbil" \
                        ! -path '*/gerbil/tools/*' ! -path '*/gerbil/polydactyl*' \
                        -name '*.scm' -newer "$bundle_stamp" -print -quit 2>/dev/null)" ]; then
          (cd .. && gxi ./build/build-bundle.ss) || exit 1
        else
          echo "... up to date ${bundle} (empty native plan)"
        fi
      else
        # (`inv_SingleVmPlanBundleOrdering`): execute native gsc compilation
        # and bundle update sequentially in a single `gxi` VM after the expander exits.
        (cd .. && gxi ./build/build-bundle.ss --after-plan "$plan_dir/output") || exit 1
      fi
      if [ -z "${GERBIL_BUILD_DEBUG:-}" ]; then
        mkdir -p "${GERBIL_BUILD_PREFIX}/.bundle-obj" || exit 1
        printf '%s\n' "$_std_expected" > "${_std_stamp}.tmp" || exit 1
        mv -f "${_std_stamp}.tmp" "$_std_stamp" || exit 1
      fi
    else
      GERBIL_NO_CAS=1 gxi ./build.ss
    fi
  ) || die
}

debug_stdlib () {
  ( cd std && gdb --args gxi ./build.ss ) || die
}

build_libgerbil () {
  feedback_low "Building libgerbil"
  enable_gcc_fast_macro_flags
  case "$(uname -s)" in
    Darwin) _lg_shlib_name="libgerbil.dylib" ;;
    *)      _lg_shlib_name="libgerbil.so" ;;
  esac
  _lg_shlib="${GERBIL_BUILD_PREFIX}/lib/${_lg_shlib_name}"
  _lg_link_sig="${GERBIL_BUILD_PREFIX}/.bundle-obj/${_lg_shlib_name}.link-sig"
  _lg_order="${GERBIL_BUILD_PREFIX}/.bundle-obj/libgerbil.order"
  _lg_stamp="${GERBIL_BUILD_PREFIX}/.bundle-obj/libgerbil.stamp"
  _lg_ldd="${GERBIL_BUILD_PREFIX}/lib/libgerbil.ldd"
  _lg_link_c="${GERBIL_BUILD_PREFIX}/lib/libgerbil_.c"
  _lg_static_dir="${GERBIL_BUILD_PREFIX}/lib/static"
  _lg_install_libdir="${GERBIL_PREFIX:-${GERBIL_BUILD_PREFIX}}/lib"
  _lg_ref="$_lg_shlib"
  if [ -f "$_lg_shlib" ] && [ -f "$_lg_stamp" ] && [ "$_lg_stamp" -nt "$_lg_shlib" ]; then
    _lg_ref="$_lg_stamp"
  fi
  # (`inv_LibgerbilFastPathSound`): skip booting `gxi` when libgerbil
  # and its verified caches/sigs exist, prefix matches, debug is off, and no
  # spec/config/script/_gambit.c or non-tools/non-polydactyl static/{dir,scm,c,o}
  # input is newer than the verified reference stamp.
  if [ -z "${GERBIL_BUILD_DEBUG:-}" ] && \
     [ -f "$_lg_shlib" ] && [ -f "$_lg_link_sig" ] && [ -f "$_lg_order" ] && \
     [ -f "$_lg_ldd" ] && [ -f "$_lg_link_c" ] && [ -d "$_lg_static_dir" ] && \
     grep -Fq "\"${_lg_install_libdir}\"" "$_lg_link_sig" 2>/dev/null && \
     [ ! std/build-spec.ss -nt "$_lg_ref" ] && \
     [ ! std/build-config.ss -nt "$_lg_ref" ] && \
     [ ! build/build-libgerbil.ss -nt "$_lg_ref" ] && \
     [ ! "${GERBIL_BUILD_PREFIX}/lib/_gambit.c" -nt "$_lg_ref" ] && \
     [ ! "$_lg_static_dir" -nt "$_lg_ref" ] && \
     [ -z "$(find "$_lg_static_dir" -maxdepth 1 \( -name '*.scm' -o -name '*.c' -o -name '*.o' \) \
                  ! -name 'gerbil__tools__*' ! -name 'gerbil__polydactyl*' \
                  -newer "$_lg_ref" -print -quit 2>/dev/null)" ]; then
    echo "... up to date ${_lg_shlib}"
  else
    gxi ./build/build-libgerbil.ss || die
    if [ -z "${GERBIL_BUILD_DEBUG:-}" ] && [ -f "$_lg_shlib" ]; then
      mkdir -p "${GERBIL_BUILD_PREFIX}/.bundle-obj" || die
      printf 'prefix=%s\n' "$_lg_install_libdir" > "${_lg_stamp}.tmp" || die
      mv -f "${_lg_stamp}.tmp" "$_lg_stamp" || die
    fi
  fi
}

build_lang () {
  feedback_low "Building languages"
  enable_gcc_fast_macro_flags
  _bl_stamp="${GERBIL_BUILD_PREFIX}/.bundle-obj/lang.stamp"
  _bl_expected="build=${GERBIL_BUILD_PREFIX}"
  _bl_bundle="${GERBIL_BUILD_PREFIX}/lib/libgerbil-std.o1"
  # (`inv_LangFastPathAndToolsPolydactylSound`): skip booting `gxi` when
  # `gerbil/polydactyl.{ssi,scm}` exist, lang.stamp matches, and no lang source/dir,
  # `_gambit#.scm`, `libgerbil-std.o1`, or upstream `.ssi` is newer than the stamp.
  if [ -f "$_bl_stamp" ] && \
     [ "$(cat "$_bl_stamp" 2>/dev/null)" = "$_bl_expected" ] && \
     [ -f "${GERBIL_BUILD_PREFIX}/lib/gerbil/polydactyl.ssi" ] && \
     [ -f "${GERBIL_BUILD_PREFIX}/lib/gerbil/polydactyl.scm" ] && \
     [ ! "$_bl_bundle" -nt "$_bl_stamp" ] && \
     [ ! "${GERBIL_BUILD_PREFIX}/lib/_gambit#.scm" -nt "$_bl_stamp" ] && \
     [ -z "$(find lang \( -type d -o -type f \) -newer "$_bl_stamp" -print -quit 2>/dev/null)" ] && \
     [ -z "$(find "${GERBIL_BUILD_PREFIX}/lib/std" "${GERBIL_BUILD_PREFIX}/lib/gerbil" \
                  ! -path '*/gerbil/tools/*' ! -path '*/gerbil/polydactyl*' \
                  -name '*.ssi' -newer "$_bl_stamp" -print -quit 2>/dev/null)" ]; then
    echo "... up to date gerbil languages"
    return 0
  fi
  (cd lang && gxi ./build.ss) || die
  mkdir -p "${GERBIL_BUILD_PREFIX}/.bundle-obj" || die
  printf '%s\n' "$_bl_expected" > "${_bl_stamp}.tmp" || die
  mv -f "${_bl_stamp}.tmp" "$_bl_stamp" || die
}

build_tools () {
  feedback_low "Building gerbil tools"
  enable_gcc_fast_macro_flags
  # (`inv_GxexecFreshnessSound`): recompile gxexec only when missing or stale.
  if [ ! -x "${GERBIL_BUILD_PREFIX}/bin/gxexec" ] || [ tools/gxexec.c -nt "${GERBIL_BUILD_PREFIX}/bin/gxexec" ]; then
    ${CC:-cc} -std=c11 -O2 -Wall -Wextra tools/gxexec.c -o "${GERBIL_BUILD_PREFIX}/bin/gxexec.tmp" || die
    mv -f "${GERBIL_BUILD_PREFIX}/bin/gxexec.tmp" "${GERBIL_BUILD_PREFIX}/bin/gxexec" || die
  fi
  case "$(uname -s)" in
    Darwin) _bt_shlib="${GERBIL_BUILD_PREFIX}/lib/libgerbil.dylib" ;;
    *)      _bt_shlib="${GERBIL_BUILD_PREFIX}/lib/libgerbil.so" ;;
  esac
  _bt_bundle="${GERBIL_BUILD_PREFIX}/lib/libgerbil-std.o1"
  _bt_link_c="${GERBIL_BUILD_PREFIX}/lib/libgerbil_.c"
  _bt_stamp="${GERBIL_BUILD_PREFIX}/.bundle-obj/tools.stamp"
  _bt_expected="aot=${GERBIL_BUILD_AOT_TOOLS:-no} build=${GERBIL_BUILD_PREFIX} prefix=${GERBIL_PREFIX:-${GERBIL_BUILD_PREFIX}}"
  # (`inv_ToolsFastPathSound`): skip booting `gxi` when the verified
  # tools.stamp matches current AOT/prefix mode, all tool outputs & AOT binaries
  # exist, and no tool source/dir, upstream `.ssi`, bundle, or libgerbil is newer.
  _bt_fast=no
  if [ -f "$_bt_stamp" ] && \
     [ "$(cat "$_bt_stamp" 2>/dev/null)" = "$_bt_expected" ] && \
     [ ! tools -nt "$_bt_stamp" ] && \
     [ ! tools/gxhttpd -nt "$_bt_stamp" ] && \
     [ ! std/build-config.ss -nt "$_bt_stamp" ] && \
     [ ! "$_bt_bundle" -nt "$_bt_stamp" ] && \
     [ ! "$_bt_shlib" -nt "$_bt_stamp" ] && \
     [ ! "$_bt_link_c" -nt "$_bt_stamp" ] && \
     [ -z "$(find tools -name '*.ss' -newer "$_bt_stamp" -print -quit 2>/dev/null)" ] && \
     [ -z "$(find "${GERBIL_BUILD_PREFIX}/lib/std" "${GERBIL_BUILD_PREFIX}/lib/gerbil" \
                  ! -path '*/gerbil/tools/*' ! -path '*/gerbil/polydactyl*' \
                  -name '*.ssi' -newer "$_bt_stamp" -print -quit 2>/dev/null)" ]; then
    _bt_fast=yes
    for _bt_mod in env gxtest gxpkg gxtags gxhttpd/opt gxhttpd/config gxhttpd/server gxhttpd; do
      if [ ! -f "${GERBIL_BUILD_PREFIX}/lib/gerbil/tools/${_bt_mod}.ssi" ]; then
        _bt_fast=no
        break
      fi
    done
    if [ "$_bt_fast" = yes ] && [ "${GERBIL_BUILD_AOT_TOOLS:-no}" = yes ]; then
      if [ ! -f "$_bt_shlib" ]; then
        _bt_fast=no
      else
        for _bt_bin in gxpkg gxtags gxtest; do
          if [ ! -x "${GERBIL_BUILD_PREFIX}/bin/${_bt_bin}" ] || \
             [ -L "${GERBIL_BUILD_PREFIX}/bin/${_bt_bin}" ] || \
             [ ! -f "${GERBIL_BUILD_PREFIX}/.bundle-obj/aot-${_bt_bin}.sig" ]; then
            _bt_fast=no
            break
          fi
        done
      fi
    fi
  fi
  if [ "$_bt_fast" = yes ]; then
    echo "... up to date gerbil tools"
    return 0
  fi
  # (`inv_SingleVmToolsOrderingSound`): run `tools/build.ss` followed by
  # `build-aot-tools!` in one single `gxi` VM when AOT tools are enabled.
  if [ "${GERBIL_BUILD_AOT_TOOLS:-no}" = yes ]; then
    (cd tools && GERBIL_NO_CAS=1 gxi -e '(load "./build.ss") (main) (gx#import-module (path-expand "build-aot.ss") #t #t) ((eval (quote gerbil/tools/build-aot#build-aot-tools!)))') || die
  else
    (cd tools && GERBIL_NO_CAS=1 gxi ./build.ss) || die
  fi
  for tool in tools/gx*.ss; do
      # Test modules are run by gxtest, not installed as commands.
      case "${tool}" in *-test.ss) continue ;; esac
      toolname=$(basename "${tool}" .ss)
      case "${GERBIL_BUILD_AOT_TOOLS:-no}:$toolname" in
        yes:gxpkg|yes:gxtags|yes:gxtest)
          test -x "${GERBIL_BUILD_PREFIX}/bin/$toolname" || die
          test ! -L "${GERBIL_BUILD_PREFIX}/bin/$toolname" || die
          ;;
        *)
          (cd "${GERBIL_BUILD_PREFIX}/bin" && ln -sf gerbil "${toolname}") || die
          ;;
      esac
  done
  mkdir -p "${GERBIL_BUILD_PREFIX}/.bundle-obj" || die
  printf '%s\n' "$_bt_expected" > "${_bt_stamp}.tmp" || die
  mv -f "${_bt_stamp}.tmp" "$_bt_stamp" || die
}

build_tags () {
  feedback_low "Building gerbil TAGS"
  gxtags gerbil std lang
}

build_doc () {
  feedback_low "Building gerbil hyperspec"
  (## For now we only support old node v18 with this option.
   ## TODO: update node support to a modern node with a modern SSL module.
   export NODE_OPTIONS=--openssl-legacy-provider
   cd "${GERBIL_BASE}/doc" &&
   npm install &&
   node_modules/vuepress/cli.js dev)
}

#===============================================================================
## main
build_gerbil() {
  feedback_low "Building Gerbil"
  build_prepare    || die
  build_gambit     || die
  build_boot_gxi   || die
  build_stage0     || die
  build_stage1     || die
  build_stdlib     || die
  build_libgerbil  || die
  build_lang       || die
  build_tools      || die
}

## handling command line
if [ "$#" -eq 0 ]; then
  build_gerbil
else
  case "$1" in
      "prepare")
         build_prepare || die
         ;;
      "gambit")
         build_gambit || die
         ;;
      "boot-gxi")
         build_boot_gxi || die
         ;;
      "stage0")
         build_stage0 || die
         ;;
      "stage1")
         build_stage1 || die
         ;;
      "stage1-bach")
         build_stage1_bach || die
         ;;
      "stage1-noopt")
         GERBIL_NOOPT=t build_stage1 || die
         ;;
      "stage1-debug")
         debug_stage1
         ;;
      "stage1-debug-bach")
         debug_stage1_bach
         ;;
      "stdlib")
         build_stdlib || die
         ;;
      "stdlib-debug")
         debug_stdlib || die
         ;;
      "libgerbil")
         build_libgerbil || die
         ;;
      "lang")
         build_lang || die
         ;;
      "tools")
         build_tools || die
         ;;
      "tags")
         build_tags || die
         ;;
      "doc")
         build_doc || die
         ;;
      "env")
         exec "$@"
         ;;
      "test")
         exec gerbil "$@"
         ;;
      "gdb")
         shift;
         exec gdb "$@"
         ;;
      *)
         feedback_err "Unknown command."
         feedback_err \
           "Correct usage: ./build.sh [prepare|gambit|boot-gxi|stage0|stage1|stdlib|libgerbil|lang|tools|tags]"
         die
         ;;
  esac
fi
feedback_low "Done"
