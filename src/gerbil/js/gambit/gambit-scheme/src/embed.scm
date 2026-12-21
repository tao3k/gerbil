;;; The npm package gambit-scheme: start gambit and hand its evaluator to javascript; see
;;; index.js

(##include "~~lib/_gambit#.scm")

(##namespace ("gambit-scheme#" eval-string load-compiled compile-to-file
              exception->string thread-exception-handler main))

;; evaluate all the forms in a string and return the value of the last one
(define (eval-string str)
  (let ((port (open-input-string str)))
    (let loop ((result (void)))
      (let ((form (read port)))
        (if (eof-object? form)
          result
          (loop (eval form)))))))

;; load a compiled module
(define (load-compiled path)
  (load path)
  (void))

;; compile a file to a directory with the compiler, which index.js loads on first use
(define (compile-to-file input directory)
  (if (##not ((##eval 'compile-file-to-target)
              input
              options: '((target js))
              output: directory))
    (error "the compilation failed")))

(define (exception->string exn)
  (call-with-output-string (lambda (port) (display-exception exn port))))

;; There is no console to debug an error in a thread with, so print it and end the thread;
;; thread-join! raises it again. The default starts a repl, which fails to read, forever.
(define (thread-exception-handler exn continue)
  (let ((port (current-error-port)))
    (display-exception exn port)
    (force-output port))
  (continue exn))

(define (main)
  (with-exception-catcher
   (lambda (exn)
     (##inline-host-statement "_failed(@scm2host@(@1@));" (exception->string exn)))
   (lambda ()
     (##primordial-exception-handler-hook-set! thread-exception-handler)
     ;; these become javascript functions that return a promise; see loader.js
     (##inline-host-statement "embed({ evaluate: @1@, load: @2@, compileFile: @3@ });"
                              eval-string load-compiled compile-to-file)))
  ;; gambit exits when this returns, so wait forever
  (let ((forever (make-mutex)))
    (mutex-lock! forever)
    (mutex-lock! forever)))

(main)
