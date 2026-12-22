#!/usr/bin/env gxi
;; -*- Gerbil -*-
(import :std/build-script)

;; v0.19 staging
(defbuild-script
  '("env"
    "gxrun"
    "gxensemble/options"
    "gxensemble/common"
    "gxensemble/identity"
    "gxensemble/alias"
    "gxensemble/agent"
    "gxensemble/cap"
    "gxensemble/addr"
    "gxensemble/console"
    "gxensemble/remote"
    "gxensemble/server"
    "gxensemble/dispatch"
    "gxensemble"
    "gxtest"
    "gxpkg"
    "gxdoc"
    "gxtags"
    "gxprof"

    "gxhttpd/opt"
    "gxhttpd/config"
    "gxhttpd/server"
    "gxhttpd"
    )
  libdir: (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
  bindir: (path-expand "bin" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
  debug: #f)
