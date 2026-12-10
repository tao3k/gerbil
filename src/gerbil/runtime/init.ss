;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil runtime init
prelude: "../core"
package: gerbil/runtime
namespace: #f

(export #t)
(import "gambit" "system" "util" "loader" "control" "mop" "mop-system-classes" "error" "interface" "hash" "thread" "syntax" "eval"  "repl")

(def __scheme-source
  (make-parameter #f))

;; load the interpreter environment
(def (__load-gxi)
  (__current-compiler __compile-top)
  (__current-expander  gx#core-expand)
  (__atomic-slot-exchange! __eval-module-cell 0 gx#core-eval-module (__memory-order-code release))

  (def +readtable+ __*readtable*)
  ;; do this here so that import failures can report friendly error messages
  (let* ((core (gx#import-module ':gerbil/core))
         (pre  (gx#core-module->prelude-context core)))
    (gx#current-expander-module-prelude pre)
    (gx#core-bind-root-syntax! ':<core> pre #t)
    (gx#eval-syntax '(import :gerbil/core)))
  ;; avoid loops from phi evals
  (gx#current-expander-compile __compile-top-source)
  ;; hook the expander
  (##expand-source-set! __expand-source)
  (##macro-descr-set! __macro-descr)
  (__set-load-scheme! load-scheme)
  ;; hook the readtables
  (##main-readtable-set! __*readtable*)
  (for-each
    (lambda (port)
      (input-port-readtable-set! port +readtable+))
    (list ##stdin-port ##console-port))
  (for-each
    (lambda (port)
      (output-port-readtable-set! port
        (readtable-sharing-allowed?-set (output-port-readtable port) #t)))
    (list ##stdout-port ##console-port)))

;; bootstrap compatibility shim
(def (__gxi-init-interactive! cmdline)
  (void))

;; hook load to be able to load raw gambit code when the expander is hooked
(def (load-scheme path)
  (parameterize ((__scheme-source path))
    (load path)))

;; expander stuffs
(def (__expand-source src)
  (def (expand src)
    (__compile-top
     (gx#core-expand (__source->syntax src))))

  (def (no-expand src)
    (cond
     ((__scheme-source)
      src)
     ((##source? src)
      (let (code (##source-code src))
        (and (pair? code)
             (eq? __noexpand: (##car code))
             (##cdr code))))
     (else #f)))

  (cond
   ((no-expand src))
   (else
    (expand src))))

;; hook to make gambit macro expansion work with a hooked expander
;; ##macro-descr recurses into the expander through ##eval-top,
;; which breaks begin-foreign
(def (__macro-descr src def-syntax?)
  (def (fail!)
    (##raise-expression-parsing-exception
     'ill-formed-macro-transformer
     src))

  (def (make-descr size)
    (let (expander
          (parameterize ((__scheme-source 'macro))
            (##eval-top src ##interaction-cte)))
      (if (procedure? expander)
        (##make-macro-descr def-syntax? size expander src)
        (fail!))))

  (if def-syntax?
    (make-descr -1)
    (let (code (##source-code src))
      (if (and (##pair? code)
               (##memq (##source-code (##sourcify (##car code) src))
                       '(##lambda lambda)))
        (begin
          (##shape src src -3)
          (make-descr (##form-size (##sourcify (##cadr code) src))))
        (fail!)))))

(def (__source->syntax src)
  (let recur ((e src))
    (cond
     ((##source? e)
      (make-AST (recur (##source-code e)) (##source-locat e)))
     ((pair? e)
      (cons (recur (##car e))
            (recur (##cdr e))))
     ((vector? e)
      (vector-map recur e))
     ((box? e)
      (box (recur (unbox e))))
     (else e))))

(def (__compile-top-source stx)
  (cons __noexpand: (__compile-top stx)))

(def (__compile-top stx)
  (__compile (gx#core-compile-top-syntax stx)))

(def __modstate (make-hash-table-eq))
(def __modstate-ready-cell (vector (make-hash-table-symbolic))) ; CoW snapshot: ctx-id -> (ctx . result)
(def __modstate-mx (make-mutex 'import))
(def __modstate-cv (make-condition-variable 'import))
(def __modstate-wait-for (make-hash-table-eq)) ; waiting-thread -> owner-thread

;; Caller must hold `__modstate-mx`. Publishes `id -> (cons ctx result)` into an
;; immutable symbolic raw-table snapshot (zero GC lazy rehash on concurrent readers).
(def (__modstate-ready-publish! ctx result)
  (let ((id (gx#expander-context-id ctx)))
    (when (symbol? id)
      (let* ((cur (__atomic-slot-load __modstate-ready-cell 0 (__memory-order-code acquire)))
             (nxt (make-hash-table-symbolic size: (fx+ (hash-length cur) 1))))
        (hash-for-each (lambda (k v) (hash-put! nxt k v)) cur)
        (hash-put! nxt id (cons ctx result))
        (__atomic-slot-exchange! __modstate-ready-cell 0 nxt (__memory-order-code release))))))

(def (__modstate-cycle? self owner)
  (let lp ((cur owner) (seen []))
    (cond
     ((not cur) #f)
     ((eq? cur self) #t)
     ((memq cur seen) #f)
     (else (lp (hash-get __modstate-wait-for cur) (cons cur seen))))))

(def (__eval-import in)
  ;; Thread-local (ctx -> seen-iphis) memoization mirrors compile.ss / driver.ss so
  ;; diamond phi: +1 import DAGs execute in O(|V| * P) instead of exponential time.
  (def visited (make-hash-table-eq))
  (def (visit! src iphi)
    (let (seen (hash-get visited src))
      (if (and seen (memq iphi seen))
        #f
        (begin
          (hash-put! visited src (if seen (cons iphi seen) (list iphi)))
          #t))))
  (def (import1 in phi)
    (cond
     ((gx#module-import? in)
      (let (iphi (fx+ phi (gx#module-import-phi in)))
        (when (fxzero? iphi)
          (let (src (gx#module-export-context (gx#module-import-source in)))
            (when (visit! src 0)
              (eval1 src))))))
     ((gx#module-context? in)
      (when (and (fxzero? phi) (visit! in 0))
        (eval1 in)))
     ((gx#import-set? in)
      (let ((iphi (fx+ phi (gx#import-set-phi in)))
            (src (gx#import-set-source in)))
        (cond
         ((fxzero? iphi)
          (when (visit! src 0)
            (eval1 src)))
         ((fxpositive? iphi)
          (when (visit! src iphi)
            (for-each (lambda (in) (import1 in iphi))
                      (gx#module-context-import src)))))))
     (else
      (error "Unexpected import" in))))

  (def (eval1 ctx)
    (let* ((id (gx#expander-context-id ctx))
           (entry (and (symbol? id)
                       (hash-get (__atomic-slot-load __modstate-ready-cell 0 (__memory-order-code acquire))
                                 id))))
      (if (and entry (eq? (##car entry) ctx))
        (##cdr entry)
        (let loop ()
      (let ((claimed (##vector #f))
            (done-box (##vector #f #f)) ; #(completed? result)
            (eh (##current-exception-handler)))
        (let ((res
               (##with-exception-handler
                (lambda (exn)
                  (declare (not interrupts-enabled))
                  (when (##vector-ref claimed 0)
                    (__runtime-mx-call-uninterruptible!
                     __modstate-mx
                     (lambda ()
                       (when (##vector-ref claimed 0)
                         (##vector-set! claimed 0 #f)
                         (let ((cur (hash-get __modstate ctx)))
                           (when (and (pair? cur) (eq? (car cur) 'forcing))
                             (cond
                              ((##vector-ref done-box 0)
                               ;; Completed right before async interrupt; publish real result.
                               (let ((r (##vector-ref done-box 1)))
                                 (hash-put! __modstate ctx (list 'ready r))
                                 (__modstate-ready-publish! ctx r)))
                              ((terminated-thread-exception? exn)
                               ;; Do not poison __modstate permanently on async thread termination.
                               (hash-remove! __modstate ctx))
                              (else
                               (hash-put! __modstate ctx (list 'error exn))))
                             (__runtime-cv-broadcast! __modstate-cv)))))))
                  (eh exn))
                (lambda ()
                  (let ((decision
                         (let ((self (##current-thread))
                               (state (##vector 0))
                               (waiting? (##vector #f))
                               (inner-eh (##current-exception-handler)))
                           (##with-exception-handler
                            (lambda (e)
                              (declare (not interrupts-enabled))
                              (when (##vector-ref waiting? 0)
                                (##vector-set! waiting? 0 #f)
                                ;; State 2 = held in smp-sync-impl.ss (1 = acquiring, 3 = cv-wait).
                                (if (##fx= (##vector-ref state 0) 2)
                                  (hash-remove! __modstate-wait-for self)
                                  (__runtime-mx-call-uninterruptible!
                                   __modstate-mx
                                   (lambda () (hash-remove! __modstate-wait-for self)))))
                              (__runtime-mx-unlock-if-held! __modstate-mx self state)
                              (inner-eh e))
                            (lambda ()
                              (__runtime-mx-lock-into! __modstate-mx self state)
                              (cond
                               ((hash-get __modstate ctx)
                                => (lambda (st)
                                     (case (car st)
                                       ((forcing)
                                        (let ((owner (cdr st)))
                                          (if (__modstate-cycle? self owner)
                                            (begin
                                              (__runtime-mx-unlock-if-held! __modstate-mx self state)
                                              '(cycle))
                                            (begin
                                              (let ()
                                                (declare (not interrupts-enabled))
                                                (##vector-set! waiting? 0 #t)
                                                (hash-put! __modstate-wait-for self owner)
                                                (##vector-set! state 0 3)
                                                (__runtime-cv-wait! __modstate-mx __modstate-cv))
                                              (__runtime-mx-call-uninterruptible!
                                               __modstate-mx
                                               (lambda ()
                                                 (hash-remove! __modstate-wait-for self)
                                                 (##vector-set! waiting? 0 #f)))
                                              '(retry)))))
                                       ((ready)
                                        (__runtime-mx-unlock-if-held! __modstate-mx self state)
                                        (cons 'ready (cadr st)))
                                       ((error)
                                        (__runtime-mx-unlock-if-held! __modstate-mx self state)
                                        (cons 'error (cadr st)))
                                       (else
                                        (__runtime-mx-unlock-if-held! __modstate-mx self state)
                                        (cons 'unexpected st)))))
                               (else
                                (let ()
                                  (declare (not interrupts-enabled))
                                  (##vector-set! claimed 0 #t))
                                (hash-put! __modstate ctx (cons 'forcing self))
                                (__runtime-mx-unlock-if-held! __modstate-mx self state)
                                '(force))))))))
                    (if (eq? (car decision) 'force)
                      (let ((result (__call-with-runtime-barrier (lambda () (__eval-module ctx)))))
                        (let ()
                          (declare (not interrupts-enabled))
                          (##vector-set! done-box 1 result)
                          (##vector-set! done-box 0 #t))
                        (__runtime-mx-call-uninterruptible!
                         __modstate-mx
                         (lambda ()
                           (hash-put! __modstate ctx (list 'ready result))
                           (__modstate-ready-publish! ctx result)
                           (##vector-set! claimed 0 #f)
                           (__runtime-cv-broadcast! __modstate-cv)))
                        (cons 'ready result))
                      decision))))))
          (case (car res)
            ((ready) (cdr res))
            ((retry) (loop))
            ((cycle) (error "cyclic module import" (gx#expander-context-id ctx)))
            ((error) (raise (cdr res)))
            ((unexpected) (error "internal error; unexpected module state" (cdr res))))))))))

  (if (pair? in)
    (for-each (lambda (in) (import1 in 0)) in)
    (import1 in 0)))

(def __eval-module-cell (vector #f))

(def (__eval-module obj)
  (let ((fn (__atomic-slot-load __eval-module-cell 0 (__memory-order-code acquire))))
    (if fn
      (fn obj)
      (gx#core-eval-module obj))))

(def (__interrupt-handler)
  (when __DEBUG
    (newline (current-error-port))
    (display "--- continuation backtrace:" (current-error-port))
    (newline (current-error-port))
    (let (stack-trace-head
          (or (string->number (getenv "GERBIL_DEBUG_STACKTRACE" "10"))
              10))
      (continuation-capture
       (lambda (cont)
         (display-continuation-backtrace cont (current-error-port) 1 1 0 stack-trace-head)))))
  (##default-user-interrupt-handler))

;; Atomic double-checked once-initialization guards for runtime and expander init.
;; Release-publishes 1 strictly AFTER init completes under __init-mx so concurrent
;; callers either wait for completion or safely retry after a transient failure.
(def __init-mx (make-mutex 'gerbil-init))
(def __runtime-initialized-cell (vector 0))
(def __expander-loaded-cell (vector 0))
(def __expander-loaded #f)
(def __runtime-initialized #f)

(def (gerbil-runtime-init! builtin-modules)
  (when (##fx= (__atomic-fx-load __runtime-initialized-cell 0 (__memory-order-code acquire)) 0)
    (with-lock __init-mx
      (lambda ()
        (when (##fx= (__atomic-fx-load __runtime-initialized-cell 0 (__memory-order-code acquire)) 0)
          ;; set this to true, we want those stack traces in our programs
          (dump-stack-trace? #t)
          ;; initialize the load path
          (let* ((home (gerbil-home))
                 (libdir (path-expand "lib" home))
                 (userpath
                  (path-expand "lib" (gerbil-path)))
                 (loadpath
                  (if (getenv "GERBIL_BUILD_PREFIX" #f)
                    [libdir]
                    [userpath libdir]))
                 (loadpath
                  (cond
                   ((getenv "GERBIL_LOADPATH" #f)
                    => (lambda (envvar)
                         (append
                          (filter (lambda (x) (not (string-empty? x)))
                                  (string-split envvar #\:))
                          loadpath)))
                   (else loadpath))))
            (set-load-path! loadpath))

          ;; initialize the module registry under __load-mx
          (with-lock __load-mx
            (lambda ()
              (for-each
                (lambda (mod)
                  (hash-put! __modules mod 'builtin)
                  (hash-put! __modules (string-append mod "~0") 'builtin))
                builtin-modules)
              (__modules-ready-publish-builtins! builtin-modules)))

          ;; install wait-free stat-validated canonical `path-normalize` accelerator
          ;; (captures Gambit's original checked `path-normalize` once; zero recursion)
          (let ((orig (##global-var-ref (##make-global-var 'path-normalize))))
            (unless (eq? orig __gerbil-path-normalize)
              (##vector-set! __raw-path-normalize-cell 0 orig)
              (##global-var-set! (##make-global-var 'path-normalize) __gerbil-path-normalize)))

          ;; set the interrupt-handler
          (current-user-interrupt-handler __interrupt-handler)

          ;; set the readtable
          (current-readtable __*readtable*)

          ;; randomize the default random source
          (random-source-randomize! default-random-source)
          ;; publish initialized strictly AFTER all side effects complete
          (set! __runtime-initialized #t)
          (__atomic-fx-store! __runtime-initialized-cell 0 1 (__memory-order-code release)))))))

(def (gerbil-load-expander!)
  (when (##fx= (__atomic-fx-load __runtime-initialized-cell 0 (__memory-order-code acquire)) 0)
    (error "runtime has not been initialized"))
  (when (##fx= (__atomic-fx-load __expander-loaded-cell 0 (__memory-order-code acquire)) 0)
    (with-lock __init-mx
      (lambda ()
        (when (##fx= (__atomic-fx-load __expander-loaded-cell 0 (__memory-order-code acquire)) 0)
          (__load-gxi)
          ;; publish loaded strictly AFTER __load-gxi succeeds (idempotent & retryable)
          (set! __expander-loaded #t)
          (__atomic-fx-store! __expander-loaded-cell 0 1 (__memory-order-code release)))))))
