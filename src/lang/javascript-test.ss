;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; :javascript unit-tests
;;;
;;; The programs are in javascript/test. They print, and the text has to be the same as in the
;;; file next to it, which is what node prints for the same program. Only `interop` and `modules`
;;; use modules of Gerbil, so these aren't from node.
(export javascript-program-test
        javascript-compiled-test
        javascript-interop-test
        javascript-repl-test
        javascript-syntax-test)
(import :std/test
        :std/error
        (only-in :std/source this-source-file)
        (only-in :std/io/tempfile make-temporary-file-name)
        (only-in :gerbil/compiler compile-module)
        (only-in :javascript/repl js-eval make-js-context)
        (only-in :javascript js-get js-put! js-call js-new js-await js-bytes Uint8Array)
        "./javascript/test/interop.js")

(def directory
  (path-expand "javascript/test" (path-directory (this-source-file))))

(def (output-of program)
  (call-with-output-string ""
    (lambda (port)
      (parameterize ((current-output-port port))
        (eval `(import ,(path-expand program directory)))))))

;; the same program, compiled by gxc
(def (output-of-compiled name)
  (let* ((source (make-temporary-file-name "javascript")) (output (path-expand "lib" source)))
    (dynamic-wind
      (lambda ()
        (create-directory* output)
        (call-with-output-file (path-expand "gerbil.pkg" source) (cut write '(package: javascript-compiled) <>))
        (copy-file (path-expand (string-append name ".js") directory) (path-expand (string-append name ".js") source)))
      (lambda ()
        (compile-module (path-expand (string-append name ".js") source) [output-dir: output invoke-gsc: #t optimize: #t])
        (add-load-path! output)
        (call-with-output-string ""
          (lambda (port)
            (parameterize ((current-output-port port))
              (eval `(import ,(string->symbol (string-append ":javascript-compiled/" name))))))))
      (lambda () (delete-file-or-directory source #t)))))

(def (file->string name)
  (call-with-input-file (path-expand name directory)
    (lambda (port) (read-line port #f))))

(defrule (check-program name)
  (test-case name
    (check (output-of (string-append name ".js")) => (file->string (string-append name ".txt")))))

(def javascript-program-test
  (test-suite ":javascript programs"
    (check-program "control")
    (check-program "variables")
    (check-program "evaluation")
    (check-program "caches")
    (check-program "numbers")
    (check-program "indexes")
    (check-program "types")
    (check-program "groups")
    (check-program "classes")
    (check-program "builtins")
    (check-program "async")
    (check-program "async-generators")
    (check-program "regexp")
    (check-program "proxy")
    (check-program "binary")
    ;; interop.js is loaded already, so it prints nothing here
    (check-program "modules")
    ;; the rule for America/New_York, as the files for time zones aren't on every system. The
    ;; test case runs later, so the variable is set and restored in it.
    (test-case "date"
      (let (tz (getenv "TZ" #f))
        (dynamic-wind
          (cut setenv "TZ" "EST5EDT,M3.2.0,M11.1.0")
          (lambda () (check (output-of "date.js") => (file->string "date.txt")))
          (lambda () (if tz (setenv "TZ" tz) (setenv "TZ"))))
        (check (getenv "TZ" #f) => tz)))))

(def javascript-compiled-test
  (test-suite ":javascript compiled programs"
    (test-case "control"
      (check (output-of-compiled "control") => (file->string "control.txt")))
    (test-case "variables"
      (check (output-of-compiled "variables") => (file->string "variables.txt")))
    (test-case "evaluation"
      (check (output-of-compiled "evaluation") => (file->string "evaluation.txt")))
    (test-case "caches"
      (check (output-of-compiled "caches") => (file->string "caches.txt")))
    (test-case "numbers"
      (check (output-of-compiled "numbers") => (file->string "numbers.txt")))
    (test-case "indexes"
      (check (output-of-compiled "indexes") => (file->string "indexes.txt")))
    (test-case "types"
      (check (output-of-compiled "types") => (file->string "types.txt")))
    (test-case "groups"
      (check (output-of-compiled "groups") => (file->string "groups.txt")))
    (test-case "classes"
      (check (output-of-compiled "classes") => (file->string "classes.txt")))
    (test-case "async-generators"
      (check (output-of-compiled "async-generators") => (file->string "async-generators.txt")))))

(def javascript-interop-test
  (test-suite ":javascript and Gerbil"
    (test-case "lists and vectors are iterable"
      (check (total [1 2 3]) => 6)
      (check (total #(1 2.5)) => 3.5))
    (test-case "objects"
      (let (account (js-new Account "me"))
        (check (js-get account 'owner) => "me")
        (check (js-get (js-call (js-call account 'deposit 5) 'deposit 7) 'balance) => 12)
        (js-put! account "owner" "you")
        (check (js-get account 'owner) => "you"))
      (check (js-get (js-get config 'list) 2) => 3))
    (test-case "bytes"
      (let* ((bytes (u8vector 1 2 3)) (array (js-new Uint8Array bytes)))
        (js-put! array 0 257)
        (check bytes => (u8vector 1 2 3))
        (js-put! array 1 9)
        (check bytes => (u8vector 1 9 3))
        (check (js-bytes (js-call array 'subarray 1)) => (u8vector 9 3))))
    (test-case "promises and errors"
      (check (js-await (slow #f)) => "done")
      (check (try (js-await (slow #t)) (catch (Error? e) (Error-message e))) => "late")
      (check (try (js-get #!void 'x) (catch (Error? e) (Error-message e)))
             => "can't read `x` of undefined"))))

;; each text is an input of its own
(def (last-value . texts)
  (let (context (make-js-context))
    (let loop ((texts texts))
      (match texts
        ([text] (js-eval text context))
        ([text . texts] (js-eval text context) (loop texts))))))

(def javascript-repl-test
  (test-suite ":javascript/repl"
    (test-case "variables stay"
      (check (last-value "let a = 1" "a += 2" "a") => 3))
    (test-case "import * as"
      (check (last-value "import * as g from ':gerbil/core'" "g.list(1, 2)") => [1 2])
      (check (last-value "import * as g from ':gerbil/core'" "let x" "g['list->u8vector'](g.list(1, 2))")
             => (u8vector 1 2))
      (check (last-value "import * as g from ':gerbil/core'" "const h = g" "h === g") => #t)
      (check (last-value "import * as g from ':gerbil/core'" "var g = {list: 5}" "g.list") => 5))
    (test-case "a step past 2^53 rounds"
      (check (last-value "function f() { let x = 9007199254740990; x += 3; return x - 9007199254740990; }"
                         "String(f())")
             => "2")
      (check (last-value "function f() { let x = 9007199254740990; x++; x++; x++; return x - 9007199254740990; }"
                         "String(f())")
             => "2"))))

(def (compile-error text)
  (let (path (path-expand (string-append "javascript-test-" (number->string (random-integer 1000000000)) ".js")
                          (or (getenv "TMPDIR" #f) "/tmp")))
    (dynamic-wind
      (lambda () (call-with-output-file path (cut display (string-append "#lang :javascript\n" text "\n") <>)))
      (lambda ()
        (try (eval `(import ,path)) #f
             (catch (e) (call-with-output-string "" (cut display-exception e <>)))))
      (lambda () (delete-file path)))))

(defrule (check-error text message)
  (check (string-contains (compile-error text) message) ? values))

(def javascript-syntax-test
  (test-suite ":javascript errors"
    (test-case "when it's compiled"
      (check-error "let x = ;" "@2.9\n--- Syntax Error: expected an expression, but found `;`")
      (check-error "console.log(nope)" "@2.13\n--- Syntax Error: Reference to unbound identifier")
      (check-error "let r = /(/;" "@2.9\n--- Syntax Error: "))
    (test-case "when it runs"
      (check-error "const a = 1; a = 2;" "`a` is a constant")
      (check-error "null.x" "can't read `x` of null")
      (check-error "await import(String(1))" "import() needs the text of the specifier"))))
