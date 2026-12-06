#!/bin/sh
set -e
cd $(dirname "$0")

die() {
  echo "install failed"
  exit 1
}

install() {
    local prefix="${1}"
    mkdir -p "${prefix}" || die
    # Model 48 (`inv_AtomicInstallPreservesCodeSig`):
    # Unlink existing binaries/DSO bundles before copying so Apple Silicon macOS
    # never keeps stale vnode code-signature caches (SIGKILL on exec/dlopen).
    rm -rf "${prefix}/bin" || die
    rm -f "${prefix}/lib/"*.dylib "${prefix}/lib/"*.so "${prefix}/lib/"*.o1 || die
    if [ "$(uname -s)" = Darwin ]; then
        cp -a -c build/* "${prefix}" 2>/dev/null || cp -a build/* "${prefix}" || die
    else
        cp -a build/* "${prefix}" || die
    fi
    install_src "${prefix}" || die
    mkdir -p "${prefix}/share/emacs/site-lisp" || die
    cp etc/gerbil-mode.el "${prefix}/share/emacs/site-lisp" || die
    cp src/gambit/misc/gambit.el "${prefix}/share/emacs/site-lisp" || die
}

install_src() {
    local prefix="${1}"
    mkdir -p "${prefix}/src" || die
    touch "${prefix}/src/gerbil.pkg" || die
    install_src_files src/gerbil/core "${prefix}" || die
    install_src_files src/gerbil/runtime "${prefix}" || die
    install_src_files src/gerbil/expander "${prefix}" || die
    install_src_files src/gerbil/compiler "${prefix}" || die
    mkdir -p "${prefix}/src/gerbil" || die
    cp src/gerbil/*.ss "${prefix}/src/gerbil" || die
    install_src_files src/std "${prefix}" || die
    install_src_files src/tools "${prefix}" || die
    install_src_files src/lang/gerbil "${prefix}" || die
    install_src_files src/tutorial "${prefix}" || die
}

# Single-pass batch tar pipeline (eliminates 2,000+ sequential mkdir/dirname/cp forks).
install_src_files() {
    local src="${1}"
    local dest="${2}"
    find "${src}" \( -name '*.ss' -o -name '*.ssi' -o -name '*.scm' -o -name '*.c' -o -name '*.h' \) \
        ! -path '*/.gerbil/*' ! -name 'build.ss' -print0 \
    | tar --null -T - -cf - \
    | (cd "${dest}" && tar -xf -) || die
}

link_version() {
    local base="${1}"
    local version="${2}"
    (cd "${base}" && rm -f current && ln -sf "${version}" current) || die
    (cd "${base}" && rm -f bin && ln -sf current/bin bin) || die
    (cd "${base}" && rm -f lib && ln -sf current/lib lib) || die
    (cd "${base}" && rm -f include && ln -sf current/include include) || die
    (cd "${base}" && rm -f src && ln -sf current/src src) || die
    (cd "${base}" && rm -f share && ln -sf current/share share) || die
}

if [ -e build-env.sh ]; then
    . ./build-env.sh
else
    echo "build-env.sh does not exist; did you run configure?"
    die
fi

install "${DESTDIR}${GERBIL_PREFIX}"

GERBIL_BASE=$(dirname "${GERBIL_PREFIX}")
if [ "${GERBIL_BASE}/${GERBIL_VERSION}" = "${GERBIL_PREFIX}" ]; then
    link_version "${DESTDIR}${GERBIL_BASE}" "${GERBIL_VERSION}"
fi
