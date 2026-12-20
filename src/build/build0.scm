(load "build/build0-lib.scm")

(define (largest-files-first paths)
  (let ((entries (map (lambda (path) (cons (file-size path) path))
                      paths)))
    (map cdr
         (list-sort! (lambda (a b) (> (car a) (car b)))
                     entries))))

(parallel-build
 (largest-files-first (call-with-input-file ".build.stage0" read-all-as-lines))
 (let ((options
        (if (getenv "GERBIL_DEBUG" #f)
          '("-debug-source" "-track-scheme" "-cc-options" "-g" "-e" "(include \"~~lib/_gambit#.scm\")")
          '("-e" "(include \"~~lib/_gambit#.scm\")"))))
   (compiler options))
 false)
