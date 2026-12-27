#!/usr/bin/env gxi
;; -*- Gerbil -*-
;; Build standalone AOT Gerbil tools (gxpkg, gxtags, gxtest, gxdoc,
;; gxensemble, gxrun, gxhttpd) with the Gerbil runtime intact so they can
;; load modules and sources at run time.
(import :gerbil/compiler
        :gerbil/expander
        :std/make)

(def aot-tools
  '("gxpkg" "gxtags" "gxtest" "gxdoc" "gxensemble" "gxrun" "gxhttpd"))

(def (installed-rpath-options (build-libdir : :string))
  => List
  (let ((shared? (member "--enable-shared"
                         (string-split (configure-command-string) #\')))
        (install-prefix (getenv "GERBIL_PREFIX" #f)))
    (if (and shared? install-prefix (not (string-empty? install-prefix)))
      (let (install-libdir (path-expand "lib" install-prefix))
        (if (equal? install-libdir build-libdir)
          []
          ["-ld-options"
           (string-append (cond-expand (darwin "-Wl,-rpath,") (else "-Wl,-rpath="))
                          install-libdir)]))
      [])))

(def (aot-tool (tool : :string) (ld-opts : List))
  => List
  [exe: tool ld-opts ...])

(def (main . args)
  (unless (null? args)
    (error "unexpected arguments" args))
  (let* ((srcdir (current-directory))
         (build-prefix (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
         (libdir (path-expand "lib" build-prefix))
         (bindir (path-expand "bin" build-prefix))
         (ld-opts (installed-rpath-options libdir)))
    (displayln ">>> Building AOT tools " (string-join aot-tools " "))
    (let (staging
          (create-temporary-directory
           [path: (path-expand ".aot-tool" bindir) permissions: #o700]))
      (unwind-protect
        (begin
          (make (map (cut aot-tool <> ld-opts) aot-tools)
            srcdir: srcdir
            libdir: libdir
            bindir: staging
            force: #f
            debug: #f)
          (for-each
            (lambda (tool)
              (rename-file (path-expand tool staging)
                           (path-expand tool bindir) #t))
            aot-tools))
        (delete-file-or-directory staging #t)))))
