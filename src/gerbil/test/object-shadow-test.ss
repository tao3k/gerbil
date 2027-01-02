;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Regression tests for canonical .o1 atomic emission, directory-scan .o2+
;;; shadow elimination, and complete `gerbil clean` (.oN) artifact cleanup.

(import :std/test
        :std/misc/process
        :std/string/misc
        :std/io/tempfile
        :std/make)
(export object-shadow-test)

(def (write-module-source path val)
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p)
      (parameterize ((current-output-port p))
        (displayln "(export get-val)")
        (displayln "(def (get-val) " val ")")))))

(def (run-gxc-compile libdir src)
  (let (gxc (path-expand "bin/gxc" (gerbil-home)))
    (run-process [gxc "-d" libdir src])))

(def (run-load-eval libdir modname)
  (let* ((gxi (path-expand "bin/gxi" (gerbil-home)))
         (out (run-process
               [gxi "-e" (string-append
                          "(add-load-path! " (object->string libdir) ") "
                          "(import :" modname ") "
                          "(display (get-val))")])))
    (string-trim-eol out)))

(def object-shadow-test
  (test-suite "test canonical .o1 emission and .oN shadow elimination"
    (test-case "repeated compile replaces canonical .o1 and purges gapped .o2/.o7 shadow files"
      (call-with-temporary-directory "object-shadow-compile-"
       (lambda (tmp)
         (let* ((srcdir (path-expand "src" tmp))
                (libdir (path-expand "lib" tmp))
                (src (path-expand "shadowmod.ss" srcdir)))
           (create-directory* srcdir)
           (create-directory* libdir)
           ;; Step 1: compile v1 -> produces canonical shadowmod~0.o1
           (write-module-source src 111)
           (run-gxc-compile libdir src)
           (let ((o1 (path-expand "shadowmod~0.o1" libdir))
                 (o2 (path-expand "shadowmod~0.o2" libdir))
                 (o7 (path-expand "shadowmod~0.o7" libdir)))
             (check (file-exists? o1) => #t)
             (check (file-exists? o2) => #f)
             (check (run-load-eval libdir "shadowmod") => "111")
             ;; Step 2: plant stale high-numbered .o2 and gapped .o7 copies of v1
             (copy-file o1 o2)
             (copy-file o1 o7)
             (check (file-exists? o2) => #t)
             (check (file-exists? o7) => #t)
             ;; Step 3: recompile v2 -> must atomically replace .o1 AND purge .o2 and .o7
             (write-module-source src 222)
             (run-gxc-compile libdir src)
             (check (file-exists? o1) => #t)
             (check (file-exists? o2) => #f)
             (check (file-exists? o7) => #f)
             ;; Gambit must load v2 from canonical .o1 (zero shadowing)
             (check (run-load-eval libdir "shadowmod") => "222"))))))

    (test-case "std/make clean removes .o1 and gapped .o5/.o9 shadow files"
      (call-with-temporary-directory "object-shadow-clean-"
       (lambda (tmp)
         (let* ((srcdir (path-expand "src" tmp))
                (libdir (path-expand "lib" tmp))
                (src (path-expand "cleanmod.ss" srcdir)))
           (create-directory* srcdir)
           (create-directory* libdir)
           (write-module-source src 333)
           (make '("cleanmod") srcdir: srcdir libdir: libdir verbose: #f)
           (let ((o1 (path-expand "cleanmod~0.o1" libdir))
                 (o5 (path-expand "cleanmod~0.o5" libdir))
                 (o9 (path-expand "cleanmod~0.o9" libdir))
                 (ssi (path-expand "cleanmod.ssi" libdir)))
             (check (file-exists? o1) => #t)
             (check (file-exists? ssi) => #t)
             (copy-file o1 o5)
             (copy-file o1 o9)
             (make-clean '("cleanmod") srcdir: srcdir libdir: libdir)
             (check (file-exists? ssi) => #f)
             (check (file-exists? o1) => #f)
             (check (file-exists? o5) => #f)
             (check (file-exists? o9) => #f))))))))
