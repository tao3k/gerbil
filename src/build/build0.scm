(load "build/build0-lib.scm")

(define (largest-files-first paths)
  (let ((entries (map (lambda (path) (cons (file-size path) path))
                      paths)))
    (map cdr
         (list-sort! (lambda (a b) (> (car a) (car b)))
                     entries))))

(let ((files (largest-files-first (call-with-input-file ".build.stage0" read-all-as-lines)))
      (debug? (getenv "GERBIL_DEBUG" #f)))
  (if (persistent-gsc-workers-supported?)
    (parallel-gsc-build files
                        (if debug? '(debug-source track-scheme) '())
                        (if debug? "-g" ""))
    (parallel-build
     files
     (let ((options
            (if debug?
              '("-debug-source" "-track-scheme" "-cc-options" "-g" "-e" "(include \"~~lib/_gambit#.scm\")")
              '("-e" "(include \"~~lib/_gambit#.scm\")"))))
       (compiler options))
     false)))
