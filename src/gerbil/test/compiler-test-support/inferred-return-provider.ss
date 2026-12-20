;;; -*- Gerbil -*-
;;; (C) Gerbil contributors
;;; Source-level inferred returns for separate compilation.
package: test
(import :std/error
        (only-in :gerbil/runtime/util foldl foldr agetq pgetq/else)
        (only-in :gerbil/runtime/error StackTrace-continuation))
(export #t)

(def (inferred-value (x : :fixnum)) 7)
(def (inferred-identity (x : :fixnum)) x)
(def (explicit-top (x : :fixnum)) => :t x)
(def (explicit-void (x : :fixnum)) => :void x)
(def (inferred-unknown (f : :procedure)) (f))
(def (inferred-abort (x : :fixnum)) (abort! (error "inferred abort" x)))
;; No caller-side abort assertions: these depend on the runtime's metadata.
(def (inferred-raise (x : :fixnum)) (raise x))
(def (inferred-error (x : :fixnum)) (error "inferred error" x))
(def (inferred-continuable (x : :fixnum)) (raise-continuable x))

(def (inferred-guard value)
  (unless (fixnum? value) (raise value))
  value)
;; Validate a concrete return using the surviving guard, even across a call.
(def (inferred-guard-call value callback) => :fixnum
  (unless (fixnum? value) (raise value))
  (callback)
  value)
(def flow-stable-module-value (explicit-top 31))
(def (inferred-module-guard)
  (unless (fixnum? flow-stable-module-value) (raise flow-stable-module-value))
  flow-stable-module-value)
(def flow-mutable-module-value (explicit-top 32))
(def (mutate-flow-module-value!)
  (set! flow-mutable-module-value "mutated"))
(def (mutable-module-guard)
  (unless (fixnum? flow-mutable-module-value) (raise flow-mutable-module-value))
  (mutate-flow-module-value!)
  (fixnum? flow-mutable-module-value))
(def (captured-mutation-guard value)
  (def (mutate!) (set! value "mutated"))
  (unless (fixnum? value) (raise value))
  (mutate!)
  (fixnum? value))
(def (returning-catcher)
  (with-catch (lambda (e) 33) (lambda () (raise 'caught))))
(def (heap-mutation-guard value)
  (unless (list? value) (raise value))
  (set-cdr! value 'tail)
  (list? value))

;; These concrete returns also check nonreturn inference without macro abort wrappers.
(def (context-error-result) => :string
  (raise-context-error context-error-result "context diagnostic" 'detail))
(def (raise-context-result exn) => :string
  (raise/context exn where: raise-context-result))
(def (checked-argument-result value) => :fixnum
  (check-argument (fixnum? value) "fixnum" value)
  27)

;; Run the same diagnostic checks interpreted and after separate compilation.
(def (check-error-diagnostics)
  (def exn (with-catch identity context-error-result))
  (unless (and (context-error? exn)
               (equal? (Error-irritants exn) '(context-error-result detail))
               (string? (Error-where exn))
               (string-contains (Error-where exn) "inferred-return-provider.ss")
               (continuation? (StackTrace-continuation exn)))
    (error "context diagnostic regression" exn))
  (let ((trace (StackTrace-continuation exn))
        (evaluations 0))
    (unless (eq? (with-catch identity
                   (lambda ()
                     (raise/context
                      (begin (set! evaluations (+ evaluations 1)) exn))))
                 exn)
      (error "raise/context lost exception identity"))
    (unless (and (= evaluations 1)
                 (eq? trace (StackTrace-continuation exn))
                 (eq? (with-exception-handler (lambda (e) 'resumed)
                        (lambda () (raise-continuable exn)))
                      'resumed)
                 (eq? trace (StackTrace-continuation exn)))
      (error "raising recaptured trace or reevaluated exception")))
  (let (rendered
        (parameterize ((dump-stack-trace? #t))
          (call-with-output-string "" (cut display-exception exn <>))))
    (unless (and (string-contains rendered "context diagnostic")
                 (string-contains rendered "inferred-return-provider.ss")
                 (string-contains rendered "detail")
                 (string-contains rendered "continuation backtrace"))
      (error "formatted diagnostic regression" rendered)))
  (unless (eq? (with-catch identity (lambda () (raise-context-result exn))) exn)
    (error "raise/context wrapper lost exception identity"))
  (let (failure (with-catch identity (lambda () (checked-argument-result 'bad))))
    (unless (and (contract-violation-error? failure)
                 (string? (Error-where failure))
                 (string-contains (Error-where failure) "inferred-return-provider.ss")
                 (continuation? (StackTrace-continuation failure))
                 (= (checked-argument-result 1) 27))
      (error "check-argument diagnostic regression" failure)))
  'ok)

(def inferred-lambda
  (lambda ((x : :fixnum)) x))

(def inferred-case
  (case-lambda
    (((x : :fixnum)) x)
    (((x : :fixnum) (y : :fixnum)) "two")))

(def (inferred-optional (x 9 : :fixnum)) x)
(def (inferred-keyword x: (x : :fixnum := 11)) x)
(def (inferred-keyword-alternate x: (x 11 : :fixnum)) x)
(def (inferred-rest (x : :fixnum) . rest) x)
(definline (inferred-inline (x : :fixnum)) x)

(def (inferred-let (x : :fixnum))
  (let done ((value x : :fixnum)) value))

(def (match-loop xs)
  (with-catch (lambda (_) 'failed)
    (lambda ()
      (let loop ((xs xs))
        (match xs
          ([hd . tail] (loop tail))
          (else 'done))))))

(def (loop-exits xs)
  (let loop ((xs xs))
    (cond
     ((pair? xs) (loop (cdr xs)))
     ((null? xs) 1)
     (else #f))))

(def (recursive-symbol xs)
  (if (pair? xs)
    (recursive-symbol (cdr xs))
    'done))

(def (nested-loop-exits step)
  (let outer ()
    (let inner ()
      (case (step)
        ((retry) (inner))
        ((restart) (outer))
        (else 'done)))))

(def (nested-loop-unknown step)
  (let outer ()
    (let inner ()
      (case (step)
        ((retry) (inner))
        ((restart) (outer))
        ((done) 'done)
        (else (step))))))

(def (match-pair-exit xs accept?)
  (let loop ((xs xs))
    (match xs
      ([hd . tail]
       (with ([k . v] hd)
         (if (accept? k) hd (loop tail))))
      (else #f))))

;; The same local procedure can be reached with different facts.
(def (shared-exit x choose?)
  (let loop ()
    (def (exit) x)
    (if (pair? x) (exit)
      (if (choose?) (exit) (loop)))))

(def (mutated-exit x choose?)
  (let loop ()
    (let (snapshot x)
      (if (pair? snapshot)
        (begin (set! x (choose?)) x)
        (loop)))))

(def (loop-unknown xs f)
  (let loop ((xs xs))
    (cond
     ((pair? xs) (loop (cdr xs)))
     ((null? xs) 1)
     (else (f)))))

(def (loop-nontail xs)
  (let loop ((xs xs))
    (if (pair? xs)
      (begin (loop (cdr xs)) "after")
      1)))

(def (inferred-maybe (flag : :boolean))
  (if flag 13 #f))

(def (inferred-forward (x : :fixnum))
  (inferred-later x))
(def (inferred-later (x : :fixnum)) x)

(def (try-reraises fail?)
  (try (if fail? (raise 'problem) 42)
       (catch (exn) (raise exn))))

(def (try-recovers fail?)
  (try (if fail? (raise 'problem) 42)
       (catch _ 'recovered)))

(def (try-always-raises)
  (try (raise 'problem)
       (catch (exn) (raise exn))))

(def (handler-or-thunk)
  (with-exception-handler (lambda (_) 'handled) (lambda () 42)))

;; These have no declared result. The consumer reads the inferred SSXI.
(def (fold-one xs)
  (foldl (lambda (x acc) 1) 'empty xs))

(def (fold-two xs ys)
  (foldr (lambda (x y acc) 2) 'empty xs ys))

(def (reverse-names (first : :symbol) (second : :symbol))
  (reverse! (cons first (cons second []))))

(def (alist-value xs)
  (agetq 'key (: xs (AList :symbol :fixnum))))

(def (plist-value-or-default xs)
  (pgetq/else 'key (: xs (PList :symbol :fixnum)) (lambda () 'missing)))
