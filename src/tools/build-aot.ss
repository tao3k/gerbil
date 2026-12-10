#!/usr/bin/env gxi
;; -*- Gerbil -*-
;; Build native AOT Gerbil tools (gxpkg, gxtags, gxtest) with the Gerbil
;; runtime intact so they can load modules and sources at run time.
(import :gerbil/compiler
        (only-in :gerbil/compiler/base
                 available-build-cores
                 execute-pending-compile-jobs!)
        :gerbil/expander
        :std/build-config
        :std/make)

(def aot-tools
  '("gxpkg" "gxtags" "gxtest"))

(def aot-cc-options
  (append-options
    (cppflags "libssl" "")
    (cppflags "libcrypto" "")
    (if config-enable-zlib (cppflags "zlib" "") "")
    "-Wno-discarded-qualifiers"
    "-Wno-deprecated-declarations"
    "-Wno-implicit-function-declaration"))

(def aot-ld-options
  (append-options
    (ldflags "libssl" "-lssl")
    (ldflags "libcrypto" "-lcrypto")
    (if config-enable-zlib (ldflags "zlib" "-lz") "")))

(def (aot-tool tool)
  [exe: tool
   "-cc-options" aot-cc-options
   "-ld-options" aot-ld-options])

;; (`inv_AotToolIncrementalFreshnessSound`):
;; Check per-tool AOT binary freshness directly against the installed build/bin/<tool>,
;; tool/env sources & compiled artifacts, libgerbil shared library, stdlib bundle, and
;; compiler/linker options. Only stale tools compile in an isolated staging dir and
;; atomically replace build/bin/<tool> via `rename-file` (preserving Apple Silicon
;; vnode code-signature safety while turning no-op builds from ~59s into <0.3s!).
(def (aot-tool-sig-path build-prefix tool)
  (path-expand (string-append ".bundle-obj/aot-" tool ".sig") build-prefix))

(def (aot-tool-shared-libgerbil? libdir)
  (and (file-exists? (path-expand "libgerbil_.c" libdir))
       (file-exists? (path-expand (cond-expand (darwin "libgerbil.dylib") (else "libgerbil.so"))
                                  libdir))))

(def (aot-tool-expected-sig libdir shared-libgerbil?)
  (object->string (list 'aot-tool-v2 shared-libgerbil?
                        (if shared-libgerbil? "" aot-cc-options)
                        aot-ld-options libdir)))

(def (aot-tool-fresh? tool srcdir libdir bindir build-prefix shared-libgerbil?)
  (let* ((bin-path (path-expand tool bindir))
         (sig-path (aot-tool-sig-path build-prefix tool))
         (shlib (path-expand (cond-expand (darwin "libgerbil.dylib") (else "libgerbil.so")) libdir))
         (inputs
          (list (path-expand (string-append tool ".ss") srcdir)
                (path-expand "env.ss" srcdir)
                (path-expand "build-aot.ss" srcdir)
                (path-expand (string-append "gerbil/tools/" tool ".ssi") libdir)
                (path-expand (string-append "gerbil/tools/" tool ".scm") libdir)
                (path-expand (string-append "gerbil/tools/" tool "~0.scm") libdir)
                (path-expand "gerbil/tools/env.ssi" libdir)
                (path-expand "gerbil/tools/env.scm" libdir)
                (path-expand "libgerbil-std.o1" libdir)
                (path-expand "libgerbil_.c" libdir)
                shlib)))
    (and (file-exists? bin-path)
         ;; Must be a real compiled AOT binary, never a symlink to `gerbil`.
         (eq? (file-info-type (file-info bin-path #f)) 'regular)
         (file-exists? sig-path)
         (equal? (with-catch (lambda (_) #f)
                   (lambda () (call-with-input-file sig-path (cut read-line <> #f))))
                 (aot-tool-expected-sig libdir shared-libgerbil?))
         (not (ormap (lambda (dep)
                       (and (file-exists? dep)
                            (file-newer? dep bin-path)))
                     inputs)))))

(def (write-aot-tool-sig! build-prefix libdir tool shared-libgerbil?)
  (let* ((sig-path (aot-tool-sig-path build-prefix tool))
         (tmp-path (string-append sig-path ".tmp")))
    (create-directory* (path-directory sig-path))
    (call-with-output-file tmp-path
      (lambda (port) (display (aot-tool-expected-sig libdir shared-libgerbil?) port)))
    (rename-file tmp-path sig-path #t)))

;; (`inv_SingleVmToolsOrderingSound`): callable both standalone (`./build-aot.ss`)
;; and inside the same `gxi` VM immediately after `tools/build.ss` completes.
(def (build-aot-tools!)
  (let* ((srcdir (current-directory))
         (build-prefix (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
         (libdir (path-expand "lib" build-prefix))
         (bindir (path-expand "bin" build-prefix))
         (shared-libgerbil? (aot-tool-shared-libgerbil? libdir))
         (stale-tools (filter (lambda (t)
                                (not (aot-tool-fresh? t srcdir libdir bindir build-prefix shared-libgerbil?)))
                              aot-tools)))
    (if (null? stale-tools)
      (displayln ">>> AOT tools up to date (" (string-join aot-tools " ") ")")
      (begin
        (displayln ">>> Building AOT tools " (string-join stale-tools " "))
        (let ((staging
               (create-temporary-directory
                [path: (path-expand ".aot-tool" bindir) permissions: #o700]))
              (parallel? (> (available-build-cores) 1))
              ;; When linking against shared `libgerbil.{dylib,so}`, tool modules
              ;; contain no C FFI needing OpenSSL/zlib headers; omitting static-only
              ;; `aot-cc-options` lets `compile-exe` reuse 100% of `tools/build.ss`'s
              ;; freshly staged `.bundle-obj/gerbil/tools/*~0.{c,o}` objects.
              (gsc-opts (if shared-libgerbil?
                          ["-ld-options" aot-ld-options]
                          ["-cc-options" aot-cc-options "-ld-options" aot-ld-options])))
          (unwind-protect
            (begin
              ;; `tools/build.ss` already compiled `.ssi`/`.scm`/`static/*.scm` into `libdir`;
              ;; invoke `compile-exe` directly so we never clobber `libdir/gerbil/tools/*.scm`
              ;; with `invoke-gsc: #f` (which previously triggered an infinite ping-pong rebuild!).
              (for-each
                (lambda (tool)
                  (let ((srcpath (path-expand (string-append tool ".ss") srcdir))
                        (outpath (path-expand tool staging)))
                    (displayln "... compile exe " tool " -> " outpath)
                    (compile-exe srcpath
                                 [invoke-gsc: #t
                                  output-file: outpath
                                  debug: #f
                                  parallel: parallel?
                                  gsc-options: gsc-opts])))
                stale-tools)
              (when parallel?
                (execute-pending-compile-jobs!))
              (for-each
                (lambda (tool)
                  (rename-file (path-expand tool staging)
                               (path-expand tool bindir) #t)
                  (write-aot-tool-sig! build-prefix libdir tool shared-libgerbil?))
                stale-tools))
            (begin
              (gsc-worker-pool-shutdown!)
              (delete-file-or-directory staging #t))))))))

(def (main . args)
  (unless (null? args)
    (error "unexpected arguments" args))
  (build-aot-tools!))
