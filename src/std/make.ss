;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; Support for library build scripts — unified facade re-exporting the modular
;;; `:std/make/build/{settings,stage0-pool,fastpath,bundle,targets,engine}` stack.

(import :std/make/build/settings
        :std/make/build/stage0-pool
        :std/make/build/bundle
        :std/make/build/targets
        :std/make/build/deps
        :std/make/build/engine)
(export make
        make-clean
        build-directory-bundle!
        shell-config
        env-cppflags
        env-ldflags
        include-gambit-sharp
        pkg-config
        pkg-config-libs
        pkg-config-cflags
        ldflags
        cppflags
        append-options
        enable-shared?
        stage0-worker-pool-stats
        bundle-link-cas-stats
        bundle-delta-link-count
        make-priority-workq
        workq-put!
        workq-get!
        workq-close!
        compute-critical-path-weights
        discover-module-closure)
