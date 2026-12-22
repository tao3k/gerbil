;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; JavaScript from Gerbil, in compiled modules.
;;;
;;; In the js target these are JavaScript's own objects and functions: (js "…" arg ...) is
;;; an expression of JavaScript, with @1@ for the first argument and so on, and the others
;;; get, set and call the properties of objects. Values convert as at the prompt: strings,
;;; numbers and booleans are the same, lists and vectors become arrays, procedures become
;;; functions, and other objects of JavaScript are #<foreign>. A promise is waited for.
;;; A function that js-get or js-global gives stays a function of JavaScript, a #<foreign>,
;;; so that it can go back: call it with js-apply, or make an object with js-new, which also
;;; takes the name of a global, as in (js-new 'Date 0).
;;;
;;; In C the objects are hash tables with string keys, so code that only makes and reads
;;; objects works in both; the rest raises an error there.
;;;
;;; The reader reads \expr, JavaScript in infix syntax (SIX), as (six.infix ast), and this
;;; module has the macro for it: \(document.title = \title) is the same as
;;; (js "document.title = @1@" title). Inside the infix, \datum is an expression of Gerbil,
;;; and `...` is a template literal of JavaScript, with ${...} as more infix, so
;;; \(`${\n} left`). Outside parentheses the infix ends at a space, and \ reads one datum,
;;; so \a.b is the symbol a.b: write \(\x + 2) and \((\o).name).
(export js js! js-object js-object* js-get js-put! js-call js-apply js-new js-global
        js-key six.infix)


;; The name of a property: a string, from a string, a symbol or a keyword, or an integer.
(def (js-key key)
  (cond
   ((string? key) key)
   ((symbol? key) (symbol->string key))
   ((keyword? key) (keyword->string key))
   ((fixnum? key) key)
   (else (error "Bad property name" key))))

;; (js-object name: value ...): an object, with keywords as the names of its properties.
(defsyntax (js-object stx)
  (syntax-case stx ()
    ((_ . body)
     (let loop ((rest #'body) (pairs []))
       (syntax-case rest ()
         (() (with-syntax (((pair ...) (reverse pairs)))
               #'(js-object* (list pair ...))))
         ((key value . more)
          (stx-keyword? #'key)
          (with-syntax ((name (keyword->string (stx-e #'key))))
            (loop #'more (cons #'(cons name value) pairs)))))))))

(cond-expand
  (,(compilation-target? C)
   (defsyntax (js stx)
     (syntax-case stx ()
       ((_ code arg ...) (stx-string? #'code)
        #'(error "JavaScript is only in the js target" code))))

   (defsyntax (js! stx)
     (syntax-case stx ()
       ((_ code arg ...) (stx-string? #'code)
        #'(error "JavaScript is only in the js target" code))))

   (defsyntax (six.infix stx)
     (syntax-case stx ()
       ((_ ast) #'(error "JavaScript is only in the js target" 'ast))))

   (def (js-object* pairs)
     (let (table (make-hash-table))
       (for-each (lambda (pair) (hash-put! table (js-key (car pair)) (cdr pair))) pairs)
       table))

   (def (js-get object . keys)
     (let loop ((object object) (keys keys))
       (if (null? keys) object
           (loop (hash-ref object (js-key (car keys)) (void)) (cdr keys)))))

   (def (js-put! object key value)
     (hash-put! object (js-key key) value))

   (def (js-call object method . args)
     (apply (hash-ref object (js-key method)) args))

   (def (js-apply function . args)
     (apply function args))

   (def (js-new constructor . args)
     (error "JavaScript is only in the js target" constructor))

   (def (js-global name)
     (error "JavaScript is only in the js target" name)))

  (,(compilation-target? js)
   ;; Mark the use of a descriptor in gsc's output. A quoted box in user
   ;; data has exactly the same representation, but no such use.
   (defsyntax (js-descriptor stx)
     (syntax-case stx ()
       ((_ descr)
        (if (current-expander-compiling?)
          #'(##inline-host-expression "/*host-function*/@1@" 'descr)
          #''descr))))

   ;; Evaluates a string of JavaScript, as an async function: it raises the errors of
   ;; JavaScript here and waits for promises (see gerbil/js/init.ss).
   (def js-eval-descr (js-descriptor #&"(async (code) => (1, eval)(code))"))
   (def (js-eval code)
     ((##host-function-memoized js-eval-descr) code))

   ;; The function of the source in a box, which it evaluates the first time.
   (def (js-function descr)
     (when (string? (unbox descr))
       (set-box! descr (js-eval (unbox descr))))
     (unbox descr))

   ;; (js "…@1@…" arg ...) and (js! "statements" arg ...): the code becomes a function of
   ;; the arguments, evaluated once; @n@ is the nth.
   (begin-syntax
     (def (js-source code count statements?)
       (let* ((params (let loop ((i count) (params []))
                        (if (= i 0) params (loop (- i 1) (cons (string-append "_" (number->string i)) params)))))
              (body (let loop ((i count) (code code))
                      (if (= i 0) code
                          (loop (- i 1) (string-replace-all code (string-append "@" (number->string i) "@")
                                                            (string-append "_" (number->string i)))))))
              (async (if (string-search "await" body) "async " "")))
         (string-append "(" async "("
                        (join params)
                        ") => " (if statements? (string-append "{ " body " }") (string-append "(" body ")"))
                        ")")))
     (def (join strings)
       (if (null? strings) ""
           (foldl (lambda (s acc) (string-append acc ", " s)) (car strings) (cdr strings))))
     (def (string-search pattern string)
       (let ((n (string-length string)) (k (string-length pattern)))
         (let loop ((i 0))
           (cond ((> (+ i k) n) #f)
                 ((string=? (substring string i (+ i k)) pattern) i)
                 (else (loop (+ i 1)))))))
     (def (string-replace-all string from to)
       (let loop ((rest string) (out ""))
         (let (i (string-search from rest))
           (if i
             (loop (substring rest (+ i (string-length from)) (string-length rest))
                   (string-append out (substring rest 0 i) to))
             (string-append out rest))))))

   (defsyntax (js stx)
     (syntax-case stx ()
       ((_ code arg ...) (stx-string? #'code)
        ;; one box for each place in the code, so that it is evaluated once
        (with-syntax ((descr (box (js-source (stx-e #'code) (stx-length #'(arg ...)) #f))))
          #'((js-function (js-descriptor descr)) arg ...)))))

   (defsyntax (js! stx)
     (syntax-case stx ()
       ((_ code arg ...) (stx-string? #'code)
        (with-syntax ((descr (box (js-source (stx-e #'code) (stx-length #'(arg ...)) #t))))
          #'(begin ((js-function (js-descriptor descr)) arg ...) (void))))))

   ;; SIX, as in the REPL (gerbil/js/init.ss): gambit's expander of SIX works on datums,
   ;; so the expressions of Gerbil in the ast get names, and are put back afterwards with
   ;; their lexical context. An expression of Gerbil is a datum that isn't a node of SIX,
   ;; as \datum reads, or a quasiquote, as `datum reads with the old syntax of SIX.
   (defsyntax (six.infix stx)
     (def exprs [])
     (def (gerbil-expr stx)
       (let (name (gensym))
         (set! exprs (cons (cons name stx) exprs))
         name))
     ;; stx-car and stx-cdr, not stx-e, so that the parts keep the marks of the macro
     (def (items stx)
       (if (stx-pair? stx) (cons (stx-car stx) (items (stx-cdr stx))) []))
     (def (six-head stx)
       (and (stx-pair? stx)
            (let (head (stx-e (stx-car stx)))
              (and (symbol? head)
                   (let (str (symbol->string head))
                     (and (>= (string-length str) 4)
                          (string=? (substring str 0 4) "six.")))
                   head))))
     (def (name-node stx)
       (let ((head (six-head stx))
             (parts (cdr (items stx))))
         (case head
           ((six.identifier six.literal six.regex) (syntax->datum stx))
           ;; the type and the parameters, then the body
           ((six.procedure)
            (cons head (append (map syntax->datum (list (car parts) (cadr parts)))
                               (map name-exprs (cddr parts)))))
           ;; the identifier, the type and dimensions, then the value
           ((six.define-variable)
            (cons head (append (list (name-exprs (car parts)))
                               (map syntax->datum (list (cadr parts) (caddr parts)))
                               (map name-exprs (cdddr parts)))))
           (else (cons head (map name-exprs parts))))))
     (def (name-exprs stx)
       (cond
        ((six-head stx) (name-node stx))
        ((and (stx-pair? stx) (eq? (stx-e (stx-car stx)) 'quasiquote) (stx-pair? (stx-cdr stx)))
         (gerbil-expr (stx-car (stx-cdr stx))))
        ((or (stx-pair? stx) (symbol? (stx-e stx))) (gerbil-expr stx))
        (else (syntax->datum stx))))
     (syntax-case stx ()
       ((macro ast)
        (let* ((ast (name-exprs #'ast))
               (call (_six/six-expand#six.infix-js-expand
                      (##sourcify (list 'six.infix ast) (##make-source #f #f)))))
          (if (pair? (car call))
            ;; ((##host-function-memoized 'descr) name ...)
            (with-syntax ((descr (cadr (cadar call)))
                          ((arg ...) (map (lambda (name) (cdr (assq name exprs))) (cdr call))))
              #'((js-function (js-descriptor descr)) arg ...))
            ;; it raises an error
            (datum->syntax #'macro call))))))

   (def (js-object* pairs)
     ((js-function object-descr) (map (lambda (pair) (list (js-key (car pair)) (cdr pair))) pairs)))
   (def object-descr (js-descriptor #&"(pairs) => Object.fromEntries(pairs)"))

   ;; a value of JavaScript for Gerbil, but a function stays one of JavaScript
   (def (js-get1 object key)
     (##inline-host-expression
      "((x) => typeof x === 'function' ? @host2foreign@(x) : @host2scm@(x))(@scm2host@(@1@)[@scm2host@(@2@)])"
      object key))
   (def (js-get object . keys)
     (let loop ((object object) (keys keys))
       (if (null? keys) object (loop (js-get1 object (js-key (car keys))) (cdr keys)))))

   (def (js-put! object key value)
     ((js-function put-descr) object (js-key key) value)
     (void))
   (def put-descr (js-descriptor #&"(object, key, value) => { object[key] = value; }"))

   (def (js-call object method . args)
     (apply (js-function call-descr) object (js-key method) args))
   (def call-descr (js-descriptor #&"(object, method, ...args) => object[method](...args)"))

   (def (js-apply function . args)
     (apply (js-function apply-descr) function args))
   (def apply-descr (js-descriptor #&"(f, ...args) => f(...args)"))

   (def (js-new constructor . args)
     (when (procedure? constructor)
       (error "js-new takes a function of JavaScript, from js-get or js-global, or a name"
              constructor))
     (let (constructor (if (or (string? constructor) (symbol? constructor))
                         (js-global constructor)
                         constructor))
       (apply (js-function new-descr) constructor args)))
   (def new-descr (js-descriptor #&"(constructor, ...args) => new constructor(...args)"))

   (def (js-global name)
     (##inline-host-expression
      "((x) => typeof x === 'function' ? @host2foreign@(x) : @host2scm@(x))(globalThis[@scm2host@(@1@)])"
      (js-key name)))))
