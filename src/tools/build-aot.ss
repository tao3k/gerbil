#!/usr/bin/env gxi
;; -*- Gerbil -*-
;; Link standalone AOT Gerbil tools (gxpkg, gxtags, gxtest, gxdoc,
;; gxensemble, gxrun, gxhttpd) directly from the modules and static
;; objects already compiled by tools/build.ss and build-libgerbil.ss tools.
(import :gerbil/compiler
        :gerbil/expander)

(def aot-tools
  '("gxpkg" "gxtags" "gxtest" "gxdoc" "gxensemble" "gxrun" "gxhttpd"))

(def (main . args)
  (unless (null? args)
    (error "unexpected arguments" args))
  (let* ((srcdir (current-directory))
         (build-prefix (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
         (libdir (path-expand "lib" build-prefix))
         (bindir (path-expand "bin" build-prefix)))
    (displayln ">>> Building AOT tools " (string-join aot-tools " "))
    (let (staging
          (create-temporary-directory
           [path: (path-expand ".aot-tool" bindir) permissions: #o700]))
      (unwind-protect
        (begin
          (for-each
            (lambda (tool)
              (let ((src (path-expand (string-append tool ".ss") srcdir))
                    (out (path-expand tool staging)))
                (displayln "... link exe " tool " -> " out)
                (compile-exe src
                             [output-file: out
                              output-dir: libdir
                              invoke-gsc: #t
                              debug: #f
                              parallel: #t])))
            aot-tools)
          (execute-pending-compile-jobs!)
          (for-each
            (lambda (tool)
              (rename-file (path-expand tool staging)
                           (path-expand tool bindir) #t))
            aot-tools))
        (delete-file-or-directory staging #t)))))
