;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil thread primitives
prelude: "../core"
package: gerbil/runtime
namespace: #f

(import "gambit" "util" "control" "error" "table" "hash")
(export #t)

;; the system thread group
(def __system_thread-group
   (make-thread-group 'system))

(def (system-thread-group) => :thread-group
  __system_thread-group)

(def (make-system-thread (thunk : :procedure) (name : :symbol)) => :thread
  (make-thread (cut thread-main thunk) name (system-thread-group)))

(def (system-thread! (thunk : :procedure) (name : :symbol)) => :thread
  (thread-start! (make-system-thread thunk name)))

(def (system-actor! (thunk : :procedure) (name : :symbol)) => :thread
  (spawn-actor thunk [] name (system-thread-group)))

;; spawn an actor thread apply f to args
(def (spawn (f : :procedure) . args)
  => :thread
  (spawn-actor f args '#!void #f))

;; spawn a named actor thread
(def (spawn/name name (f : :procedure) . args)
  => :thread
  (spawn-actor f args name #f))

;; spawn a named actor thread with a new thread group
(def (spawn/group name (f : :procedure) . args)
  => :thread
  (let (tgroup (make-thread-group name))
    (spawn-actor f args name tgroup)))

(def (spawn-actor (f      : :procedure)
                  (args   : :list)
                  (name   : :t)
                  (tgroup :? :thread-group))
  => :thread
  (let* ((thunk (if (null? args) f (cut apply f args)))
         (thunk (cut with-exception-stack-trace thunk))
         (tgroup (or tgroup (current-thread-group))))
    (thread-start!
     (thread-init!
      (construct-actor-thread #f #f)
      (cut thread-main thunk) name tgroup))))

(def (spawn-thread thunk (name absent-obj) (tgroup absent-obj))
  (thread-start!
   (make-thread (cut thread-main thunk) name tgroup)))

(def (thread-main thunk)
  ;; install an abortive handler to force stack unwinding
  ;; this ensures that unwind-protect finalizers are invoked if
  ;; the actor exits with an unhandled exception.
  ;; debugging: when the unhandled-actor-exception-hook is set, then
  ;; it is invoked with the continuation and exception before unwinding
  ;; the stack.
  ;; in particular, set the hook to dump-stack-trace! to dump the
  ;; continuation backtrace together with the exception to ##stderr-port
  (with-exception-handler
   (lambda (exn)
     (##continuation-capture
      (lambda (cont)
        (let ((hook (unhandled-actor-exception-hook)))
          (when (procedure? hook)
            (with-catch void (cut hook cont exn))))
        (##thread-control-state-set! #f)
        ;; unwind stack and continue with the primordial exception handler
        ;; see discussion in gambit#295 about ##continuation-last
        (##continuation-graft
         (##continuation-last cont)
         ##primordial-exception-handler
         exn))))
   (lambda ()
     (let ((res (thunk)))
       (##thread-control-state-set! #f)
       res))))

;;; thread locals
(def (thread-local-ref key (default absent-obj))
  (let (tab (thread-local-table))
    (hash-ref tab key default)))

(def (thread-local-get key)
  (thread-local-ref key #f))

(def (thread-local-set! key value)
  (let (tab (thread-local-table))
    (hash-put! tab key value)))

(def (thread-local-delete! key)
  (let (tab (thread-local-table))
    (hash-remove! tab key)))

(def (thread-local-table)
  (let (thr (current-thread))
    (cond
     ((actor-thread? thr)
      (cond
       ((actor-thread-locals thr))
       (else
        (let (tab (make-hash-table-eq))
          (actor-thread-locals-set! thr tab)
          tab))))
     ((eq? thr ##primordial-thread)
      __primordial-thread-locals)
     (else
      (let* ((idx (##fxand (eq-hash thr) 15))
             (lk (##vector-ref __thread-locals-locks idx))
             (shard (##vector-ref __thread-locals-shards idx))
             (hit (__do-inline-lock! lk (hash-get shard thr))))
        (or hit
            (let ((tab (make-hash-table-eq)))
              (__do-inline-lock! lk
                (or (hash-get shard thr)
                    (begin
                      (hash-put! shard thr tab)
                      tab))))))))))

(def __primordial-thread-locals
  (make-hash-table-eq))
(def __thread-locals-shard-count 16)
(def __thread-locals-shards
  (let ((v (make-vector __thread-locals-shard-count #f)))
    (let lp ((i 0))
      (when (##fx< i __thread-locals-shard-count)
        (##vector-set! v i (make-hash-table-eq weak-keys: #t))
        (lp (##fx+ i 1))))
    v))
;; Pad each shard inline lock to 256 bytes (32 words on 64-bit) to prevent
;; inter-core false sharing when non-actor threads access thread-local state.
(def __thread-locals-locks
  (let ((v (make-vector __thread-locals-shard-count #f)))
    (let lp ((i 0))
      (when (##fx< i __thread-locals-shard-count)
        (##vector-set! v i (make-vector 32 #f))
        (lp (##fx+ i 1))))
    v))

;;; actor debug hooks
;; Atomic cell avoids weak-memory data races and check-then-call TOCTOU
;; between unhandled-actor-exception-hook-set! and concurrent thread-main unwind.
(def __unhandled-actor-exception-hook-cell
  (vector #f))

(def (unhandled-actor-exception-hook)
  (__atomic-slot-load __unhandled-actor-exception-hook-cell 0 (__memory-order-code acquire)))

(def/c (unhandled-actor-exception-hook-set! (new-value :? :procedure))
  (__atomic-slot-exchange! __unhandled-actor-exception-hook-cell 0 new-value (__memory-order-code release))
  (void))

;;; utitilities
(def (current-thread-group)
  (thread-thread-group (current-thread)))

(def (with-lock (mx : :mutex) (proc : :procedure))
  ;; Use ##with-exception-handler directly so mx is unlocked uninterruptibly
  ;; BEFORE any outer Gerbil wrap-runtime-exception handler runs (Model 50).
  (let ((handler (##current-exception-handler))
        (self (##current-thread))
        (state (##vector 0)))
    (##with-exception-handler
     (lambda (e)
       (declare (not interrupts-enabled))
       (__runtime-mx-unlock-if-held! mx self state)
       (handler e)
       ;; if a non-abortive handler returns here the state is inconsistent -- we need to bail
       (##thread-end-with-uncaught-exception! e))
     (lambda ()
       (__runtime-mx-lock-into! mx self state)
       (let (result (__call-with-runtime-barrier proc))
         (__runtime-mx-unlock-if-held! mx self state)
         result)))))

(def (with-dynamic-lock (mx : :mutex) (proc : :procedure))
  (__with-dynamic-mutex-lock mx proc))

;; utilities for exception printing
(def (with-exception-stack-trace (thunk : :procedure)
                                 (error-port : :port := (current-error-port)))
  (with-exception-handler
   (let (E (current-exception-handler))
     (lambda (exn)
       (continuation-capture
        (lambda (cont)
          (when (dump-stack-trace?)
            (dump-stack-trace! cont exn error-port))
          (E exn)))))
   thunk))

(def (dump-stack-trace! cont exn (error-port (current-error-port)))
  (let ((out (open-output-string)))
    (fix-port-width! out)
    (display "*** Unhandled exception in " out)
    (display (current-thread) out)
    (newline out)
    (display-exception exn out)

    ;; only do that if there no stack trace in the exception already
    (unless (StackTrace? exn)
      (display "Continuation backtrace: " out)
      (newline out)
      (display-continuation-backtrace cont out))
    (##write-string (get-output-string out) error-port)))

(def (thread-dead? (thread : :thread)) => :boolean
  (not (macro-thread-end-condvar thread)))

;; actor thread type
(extern
  actor-thread? construct-actor-thread
  actor-thread-state actor-thread-state-set!
  actor-thread-locals actor-thread-locals-set!)
(begin-foreign
  (define-type-of-thread actor-thread
    constructor: construct-actor-thread
    id: actor::t
    state
    locals))

;; Dynamically probe the 1-based structure slot index and runtime type descriptor
;; of `actor-thread.state` once at module init (zero hardcoded Gambit thread-struct
;; offsets), backing lock-free cross-thread acquire/release publication of ActorState.
(def __actor-thread-state-probe
  (let* ((sentinel (##cons 'actor-state-probe '()))
         (probe (construct-actor-thread sentinel #f))
         (len (##structure-length probe)))
    (let lp ((i 1))
      (cond
       ((##fx>= i len)
        (error "unable to locate actor-thread state slot"))
       ((##eq? (##unchecked-structure-ref probe i #f #f) sentinel)
        (##cons (##structure-type probe) i))
       (else (lp (##fx+ i 1)))))))

(def __actor-thread-type (##car __actor-thread-state-probe))
(def __actor-thread-state-slot (##cdr __actor-thread-state-probe))

(def (actor-thread-state-acquire thr)
  (declare (not interrupts-enabled))
  (if (and (##structure? thr)
           (or (##eq? (##structure-type thr) __actor-thread-type)
               (##structure-instance-of? thr 'actor::t)))
    (__atomic-struct-ref thr __actor-thread-state-slot (__memory-order-code acquire))
    #f))

(def (actor-thread-state-release-set! thr val)
  (unless (and (##structure? thr)
               (or (##eq? (##structure-type thr) __actor-thread-type)
                   (##structure-instance-of? thr 'actor::t)))
    (raise-contract-violation-error "expected actor-thread"
      context: 'actor-thread-state-release-set!
      contract: 'actor-thread?
      value: thr))
  (__atomic-struct-set! thr __actor-thread-state-slot val (__memory-order-code release))
  (void))
