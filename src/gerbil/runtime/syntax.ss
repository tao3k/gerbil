;;; -*- Gerbil -*-
;;; © vyzo
;;; syntax and ASTs
prelude: "../core"
package: gerbil/runtime
namespace: #f

(export #t)
(import "gambit" "util" "mop" "error" "system" "hash" "thread")

(declare (not safe))

(defrules core-ast-case ()
  ((_ expr body ...)
   (let ($e expr)
     (core-ast-case% $e body ...))))

(defsyntax (core-ast-case% stx)
  (def (generate1 hd tgt K E kws)
    (with-syntax ((tgt tgt))
      (syntax-case hd ()
        ((hd . rest)
         (with-syntax* (($tgt (genident '$tgt))
                        ($hd  (genident '$hd))
                        ($tl  (genident '$tl))
                        (body (generate1 #'hd #'$hd (generate1 #'rest #'$tl K E kws) E kws))
                        (E E))
           #'(if (__AST-pair? tgt)
               (let* (($tgt (__AST-e tgt))
                      ($hd  (##car $tgt))
                      ($tl  (##cdr $tgt)))
                 body)
               E)))
        (id
         (identifier? #'id)
         (cond
          ((underscore? #'id) K)
          ((find (cut bound-identifier=? <> #'id) (syntax->list kws))
           (with-syntax ((K K) (E E))
             #'(if (and (__AST-id? tgt) (eq? (__AST-e tgt) 'id))
                 K E)))
          (else
           (with-syntax ((K K))
             #'(let ((id tgt)) K)))))
        (hd
         (with-syntax ((K K) (E E))
           #'(if (equal? (__AST-e tgt) 'hd) K E))))))

  (syntax-case stx ()
    ((_ tgt kws clause ...)
     (let recur ((rest #'(clause ...)))
       (match rest
         ([hd . rest]
          (with-syntax* (($E (genident '$E))
                         (E #'($E))
                         (continue (recur rest))
                         (body
                          (syntax-case hd (else)
                            ((else expr ...) #'(begin expr ...))
                            ((pat expr)
                             (generate1 #'pat #'tgt #'expr #'E #'kws))
                            ((pat fender expr)
                             (generate1 #'pat #'tgt #'(if fender expr E) #'E #'kws)))))
            #'(let ($E (lambda () continue))
                body)))
         ([] #'(__raise-syntax-error #f "Bad syntax; malformed ast clause" tgt)))))))


;; we really don't want stack traces in syntax error, they are worse than useless.
;; so SyntaxError extends just Exception
(defclass (SyntaxError Exception StackTrace)
  (message irritants where context phi marks)
  final: #t)

(defmethod {display-exception SyntaxError}
  (lambda (self port)
    (def (location)
      (def (from-irritants)
        (let lp ((rest self.irritants))
          (match rest
            ([hd . rest]
             (or (__AST-source hd)
                 (lp rest)))
            (else #f))))

      (def (from-context)
        (let lp ((rest self.where))
          (match rest
            ([hd . rest]
             (match hd
               (['@ loc]
                (or (__AST-source loc)
                    (lp rest)))
               (else (lp rest))))
            (else #f))))

      (or (from-irritants) (from-context)))

    (let (out (open-output-string))
      (parameterize ((current-output-port out))
        (newline)
        (display        "*** ERROR IN ")
        (cond
         ((location)
          => (lambda (loc)
               (##display-locat loc #t out)))
         (else (display "?")))
        (newline)
        (displayln        "--- Syntax Error: " self.message)
        (cond
         (self.where
          => (lambda (where)
               (displayln "--- Context: ")
               (let lp ((rest where))
                 (match rest
                   ([hd . rest]
                    (match hd
                      (['@ ctx]
                       (cond
                        ((__AST-source ctx)
                         => (lambda (loc)
                              (display " at ")
                              (##display-locat loc #t out)
                              (newline)
                              (lp rest)))
                        ((AST? ctx)
                         (display " at ")
                         (__pp-syntax ctx)
                         (lp rest))
                        (else (lp rest))))
                      (else
                       (displayln " at " hd)
                       (lp rest))))
                   (else (void)))))))
        (match self.irritants
          ([stx . rest]
           (display     "... form:   ")
           (__pp-syntax stx)
           (for-each
             (lambda (detail)
               (display "... detail: ")
               (write (__AST->datum detail))
               (cond
                ((__AST-source detail)
                 => (lambda (loc)
                      (display " at ")
                      (##display-locat loc #t out))))
               (newline))
             rest))
          (else (void)))
        (when __DEBUG
          (alet (cont self.continuation)
            (display "--- continuation backtrace:")
            (newline)
            (display-continuation-backtrace cont))))
      (write-string (get-output-string out) port))))

(seal-class! SyntaxError::t)

;; expander hook
(def (make-syntax-error message irritants where context marks phi)
  (SyntaxError message: message
               irritants: irritants
               where: where
               context: context
               marks: marks
               phi: phi))

(def syntax-error? SyntaxError?)

(def (__raise-syntax-error where message stx . details)
  (raise
    (make-syntax-error message (cons stx details) where #f #f #f)))

;;; ASTs
(defstruct AST (e source)
  id:   gerbil#AST::t ;; FIXME
  name: syntax
  print: (e))

(define (__AST-e stx)
  (if (AST? stx)
    (&AST-e stx)
    stx))

(define (__AST-source stx)
  (let lp ((src stx))
    (cond
     ((AST? src)
      (lp (&AST-source src)))
     ((##locat? src) src)
     (else #f))))

(def (__AST e src-stx)
  (let (src (__AST-source src-stx))
    (if (or (AST? e) (not src)) e
        (AST e src))))

(def (__AST-eq? stx obj)
  (eq? (__AST-e stx) obj))

(def (__AST-pair? stx)
  (pair? (__AST-e stx)))

(def (__AST-null? stx)
  (null? (__AST-e stx)))

(def (__AST-datum? stx)
  (let (e (__AST-e stx))
    (or (number? e)
        (string? e)
        (char? e)
        (keyword? e)
        (boolean? e)
        (eq? e #!void))))

(def (__AST-id? stx)
  (symbol? (__AST-e stx)))

(def (__AST-id-list? stx (tail? __AST-null?))
  (let lp ((rest stx))
    (core-ast-case rest ()
      ((hd . rest)
       (and (__AST-id? hd)
            (lp rest)))
      (rest (tail? rest)))))

(def (__AST-bind-list? stx)
  (__AST-id-list? stx (lambda (e) (or (__AST-null? e) (__AST-id? e)))))

(def (__AST-list? stx (tail? __AST-null?))
  (let lp ((rest stx))
    (core-ast-case rest ()
      ((_ . rest)
       (lp rest))
      (rest (tail? rest)))))

(def (__AST->list stx)
  (core-ast-case stx ()
    ((hd . rest)
     (cons hd (__AST->list rest)))
    (rest (__AST-e rest))))

(def (__AST->datum stx)
  (cond
   ((AST? stx)
    (__AST->datum (__AST-e stx)))
   ((pair? stx)
    (cons (__AST->datum (car stx))
          (__AST->datum (cdr stx))))
   ((vector? stx)
    (vector-map __AST->datum stx))
   ((box? stx)
    (box (__AST->datum (unbox stx))))
   (else stx)))

(def (get-readenv port)
  (##make-readenv port
                  (current-readtable)
                  __wrap-syntax
                  __unwrap-syntax
                  #f '() #f))

(def (read-syntax (in (current-input-port)))
  (let (e (##read-datum-or-eof (get-readenv in)))
    (if (eof-object? (__AST-e e))
      (__AST-e e)
      e)))

;; Stat-validated bounded AST cache for `read-syntax-from-file`
;; (`inv_AstCacheFreshEditNeverStale`, `inv_AstCacheMatchesOracleAndCustomRtBypass`,
;; `inv_AstCacheBoundedCapacity`).
;; Only active for the default Gerbil readtable (`__*readtable*`), enforces a
;; 2.0s mtime stability window (strictly exceeding Gambit's 1s integer
;; `file-info-last-modification-time` resolution) so same-second same-size
;; overwrites are never cached stale, re-verifies stat after reading, and
;; returns a fresh top-level list spine copy.
(def +syntax-read-cache-max+ 512)
(def __syntax-read-cache-mx (make-mutex 'runtime/syntax-read-cache))
(def __syntax-read-cache (make-hash-table))
(def __syntax-read-cache-hits 0)
(def __syntax-read-cache-misses 0)

(def (syntax-read-cache-stats)
  (with-lock __syntax-read-cache-mx
    (lambda ()
      (vector __syntax-read-cache-hits
              __syntax-read-cache-misses
              (hash-length __syntax-read-cache)))))

(def (syntax-read-cache-clear!)
  (with-lock __syntax-read-cache-mx
    (lambda ()
      (hash-clear! __syntax-read-cache)
      (set! __syntax-read-cache-hits 0)
      (set! __syntax-read-cache-misses 0)))
  (void))

(def (__syntax-file-stat-if-stable norm-path)
  (with-catch
   (lambda (exn)
     (if (terminated-thread-exception? exn)
       (raise exn)
       #f))
   (lambda ()
     (let ((fi (file-info norm-path #t)))
       (and (eq? (file-info-type fi) 'regular)
            (let ((mt (time->seconds (file-info-last-modification-time fi)))
                  (now (time->seconds (current-time))))
              (and (< (+ mt 2.0) now)
                   (vector (file-info-device fi)
                           (file-info-inode fi)
                           (file-info-size fi)
                           mt))))))))

(def (read-syntax-from-file path)
  (let* ((norm (__path-normalize-fast path))
         (rt (current-readtable))
         (default-rt? (eq? rt __*readtable*))
         (st (and default-rt? (__syntax-file-stat-if-stable norm)))
         (cached
          (and st
               (with-lock __syntax-read-cache-mx
                 (lambda ()
                   (let ((entry (hash-get __syntax-read-cache norm)))
                     (if (and entry (equal? (car entry) st))
                       (begin
                         (set! __syntax-read-cache-hits (fx1+ __syntax-read-cache-hits))
                         (cdr entry))
                       #f)))))))
    (if cached
      (append cached '())
      (let (r (##read-all-as-a-begin-expr-from-path
               norm
               rt
               __wrap-syntax
               __unwrap-syntax))
        (if (vector? r)
          (let ((forms (cdr (__AST-e (vector-ref r 1)))))
            (when (and default-rt? st)
              (let ((st2 (__syntax-file-stat-if-stable norm)))
                (when (and st2 (equal? st st2))
                  (let ((snap (append forms '())))
                    (with-lock __syntax-read-cache-mx
                      (lambda ()
                        (set! __syntax-read-cache-misses (fx1+ __syntax-read-cache-misses))
                        (when (fx>= (hash-length __syntax-read-cache) +syntax-read-cache-max+)
                          (hash-clear! __syntax-read-cache))
                        (hash-put! __syntax-read-cache norm (cons st snap))))))))
            forms)
          (error (err-code->string r) path))))))

(def (__wrap-syntax re e)
  (if (eof-object? e) e
      (make-AST e (##readenv->locat re))))

(def (__unwrap-syntax re e)
  (__AST-e e))

(def (__pp-syntax stx)
  (pp (__AST->datum stx)))

(def (__make-readtable)
  (let (rt (##make-standard-readtable))
    (macro-readtable-write-extended-read-macros?-set! rt #t)
    (__readtable-bracket-keyword-set! rt '@list)
    (__readtable-brace-keyword-set! rt '@method)
    (##readtable-char-sharp-handler-set! rt #\! __read-sharp-bang)
    rt))

(def (__readtable-bracket-keyword-set! rt kw)
  (macro-readtable-bracket-handler-set! rt kw))
(def (__readtable-brace-keyword-set! rt kw)
  (macro-readtable-brace-handler-set! rt kw))
(def (__read-sharp-bang re next start-pos)
  (if (eq? start-pos 0)
    (let* ((line (##read-line (macro-readenv-port re) #\newline #f (##greatest-fixnum)))
           (script-line (substring line 1 (string-length line))))
      (macro-readenv-script-line-set! re script-line)
      (##script-marker))
    (##read-sharp-bang re next start-pos)))
(set! ##readtable-setup-for-language! void)

(def __*readtable*
  (__make-readtable))

(def source-location?
  ##locat?)

(def (source-location-path? obj)
  (and (source-location? obj)
       (string? (##locat-container obj))))

(def (source-location-path obj)
  (and (##locat? obj)
       (##container->path (##locat-container obj))))
