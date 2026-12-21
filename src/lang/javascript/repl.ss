;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; a REPL for JavaScript, and a way to run a file
;;;
;;;   gxi javascript/repl.ss             the REPL
;;;   gxi javascript/repl.ss file.js     runs a module that starts with #lang :javascript
(import :std/error
        :gerbil/expander
        :javascript/parser
        (only-in :std/text/parser/base location-xoff)
        :javascript/object
        :javascript/operator
        :javascript/runtime
        :javascript/promise
        :javascript/compiler
        :javascript/builtins/data)
(export main js-repl js-eval make-js-context)

(def (main . args)
  (match args
    ([] (js-repl))
    ([file . _]
     (try (eval `(import ,(path-expand file)))
          (catch (e) (show-error e) (exit 1))))))

;; a top level with the names of a module in JavaScript, and no others
(def (make-js-context)
  (let (top (make-top-context))
    (parameterize ((current-expander-context top))
      (eval-syntax '(import :javascript)))
    top))

;; the names from `import * as` in each context
(def context-namespaces (make-hash-table-eq weak-keys: #t))

;; An object that was made now stays, so it has no code any more
(def (without-defined namespaces forms)
  (map (lambda (p)
         (if (find (lambda (form)
                     (match form
                       (['js%def name . _] (eq? name (car p)))
                       (else #f)))
                   forms)
           [(car p)]
           p))
       namespaces))

;; Evaluates the text of a module, and returns the value of its last expression. `context` keeps
;; the variables.
(def (js-eval text (context (make-js-context)))
  (parameterize ((current-expander-context context))
    (let* ((module (parse-module text))
           (earlier (or (hash-get context-namespaces context) []))
           (forms (compile-module module #t earlier)))
      (let loop ((rest forms) (value (undefined)))
        (match rest
          ([form . rest] (loop rest (eval form)))
          (else
           (hash-put! context-namespaces context (without-defined (module-namespaces module earlier) forms))
           value))))))

(def (js-repl)
  (let (context (make-js-context))
    (displayln "JavaScript in Gerbil. An empty line ends an unfinished input, and Ctrl-D the REPL.")
    (let loop ()
      (let (text (read-input))
        (when text
          (unless (string-empty? (trim text))
            (try
             (let (value (js-eval text context))
               (displayln (inspect value))
               (with-catch show-error run-event-loop!))
             (catch (e) (show-error e))))
          (loop))))
    (newline)))

(def (show-error e)
  (let (e (if (RuntimeException? e) (caught e) e))
    (cond
     ((ParsecError? e) (displayln "SyntaxError: " (Error-message e)))
     ((JSObject? e)    (displayln "Uncaught " (inspect e)))
     ((or (Error? e) (##exception? e)) (display-exception e))
     (else (displayln "Uncaught " (inspect e))))))

(def (##exception? e) (and (object? e) (not (JSObject? e))))

;; The text of one input, or #f at the end. An object literal is an expression here, and not a block.
(def (read-input)
  (let loop ((text "") (prompt "> "))
    (display prompt)
    (force-output)
    (let (line (read-line))
      (cond
       ((eof-object? line) (if (string-empty? text) #f text))
       (else
        (let (new (if (string-empty? text) line (string-append text "\n" line)))
          (cond
           ((and (string-prefix? "{" (trim new)) (valid? (string-append "(" new "\n)")))
            (string-append "(" new "\n)"))
           ((and (not (string-empty? line)) (unfinished? new)) (loop new "... "))
           (else new))))))))

(def (valid? text)
  (try (parse-module text) #t
       (catch (ParsecError? e) #f)))

;; whether the only thing wrong is that it ends too early
(def (unfinished? text)
  (try (parse-module text) #f
       (catch (ParsecError? e)
         (fx>= (location-xoff (ParsecError-location e)) (string-length text)))))
