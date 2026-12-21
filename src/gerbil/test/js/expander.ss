;;; -*- Gerbil -*-
;;; Expander smoke test: expand and evaluate gerbil code at runtime; see src/gerbil/js/build.sh
package: gerbil/test/js
(export main)
(import :gerbil/runtime/init :gerbil/expander/init
        (only-in :gerbil/expander/ast read-syntax-from-file __AST->datum))

(def runtime-modules
  '("gambit" "util" "table" "control" "system" "c3" "mop" "mop-system-classes" "error"
    "interface" "hash" "thread" "readtable" "repl" "loader" "init"))
(def expander-modules
  '("ast" "common" "stx" "index" "core" "top" "module" "compile" "root" "stxcase" "bootstrap" "init"))

(def builtin-modules
  ["gerbil/runtime" "gerbil/expander"
   (map (cut string-append "gerbil/runtime/" <>) runtime-modules) ...
   (map (cut string-append "gerbil/expander/" <>) expander-modules) ...])

;; expressions are evaluated in order, in the same top context
(def tests
  '(("(+ 1 2)" 3)
    ("(def (f x) (if (zero? x) 1 (* x (f (1- x)))))" #!void)
    ("(f 20)" 2432902008176640000)
    ("(match [1 2 3] ([a . b] b))" (2 3))
    ("(defstruct pt (x y))" #!void)
    ("(pt-x (make-pt 7 8))" 7)
    ("(defrules my-or () ((_ a b) (let (t a) (if t t b))))" #!void)
    ("(let (t 5) (my-or #f t))" 5)
    ("(defclass A (x))" #!void)
    ("(defmethod {hi A} (lambda (self) (@ self x)))" #!void)
    ("{hi (A x: 'hello)}" hello)))

(def (run-test str want)
  (let (got (with-catch
             (lambda (e) ['RAISED (with-output-to-string (cut display-exception e))])
             (lambda () (eval (with-input-from-string str read)))))
    (if (equal? got want)
      (begin (displayln "ok   " str) 0)
      (begin (displayln "FAIL " str) (write got) (newline) 1))))

(def reader-fails 0)
(defrule (chk name expr want)
  (let (got (with-catch (lambda (e) (list 'RAISED (with-output-to-string (lambda () (display-exception e))))) (lambda () expr)))
    (if (equal? got want) (displayln "ok   " name)
        (begin (set! reader-fails (+ reader-fails 1)) (displayln "FAIL " name) (write got) (newline)))))

(def (reader-tests)
  (chk "missing file" (with-catch error-message (lambda () (read-syntax-from-file "no-such-file.ss"))) "ENOENT (No such file or directory)")
  ;; js reads the files of the compiler without the reader, unless there is other syntax in them
  (for-each
   (lambda (text)
     (call-with-output-file "/tmp/smoke-interface.ssi" (cut write-string text <>))
     (chk (string-append "interface file " text)
          (map __AST->datum (read-syntax-from-file "/tmp/smoke-interface.ssi"))
          (call-with-input-string text read-all)))
   ["prelude: :gerbil/core ; comment\n(%#begin (spec: 0 a b) () -1 1+ 2^32 1.5 - + ... a@b ##c #t #f |x y| |z| A: :: \"q\\\"\\\\(\")"
    "('a ''b '(c '()) 'd)" "(a . b)" "#(1 2)" "#u8(1 2)" "(#!void #!eof)" "(#\\a #\\( #\\))" "(a |b c|: \"x\ty\" \"\\n\" \"λ\" λ)"
    "#|(|# (a [b] `(c ,d))" "(a #;b c)" ""])
  (chk "bad interface file"
       (begin (call-with-output-file "/tmp/smoke-interface.ssi" (cut write-string "(a (b)" <>))
              (with-catch (lambda (e) 'error) (lambda () (read-syntax-from-file "/tmp/smoke-interface.ssi"))))
       'error))

(def (main)
  (gerbil-runtime-init! builtin-modules)
  (gerbil-load-expander!)
  (reader-tests)
  (displayln "EXPANDER FAILS " (+ reader-fails (apply + (map (cut apply run-test <>) tests)))))
