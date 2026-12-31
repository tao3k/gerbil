;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Kernel-native owned-mutex guards and thread-group utilities for SMP
;;; synchronization primitives.
;;;
;;; Built directly on Gambit production's kernel `##with-mutex`
;;; (`##mutex-lock-defer!` + `thread-intr-defer` + automatic abandoned-mutex
;;; recovery and interrupt draining) and public `mutex-lock!` / `mutex-unlock!`
;;; / `condition-variable-*` primitives — zero hand-rolled BTQ spinlocks.

(export %mx-owned-by?
        %mx-unlock-if-owned!
        %with-idempotent-cleanup
        %mx-lock-owned-timeout!
        %mx-lock-owned!
        %cv-wait-relock-timeout!
        %cv-wait-relock!
        %cv-signal!
        %cv-broadcast!
        %cv-notify!
        %call-with-owned-mutex-wait
        %call-with-owned-mutex-timed
        with-deferred-mutex
        with-owned-mutex-wait
        with-owned-mutex-timed
        %tgroup-detach-from-parent!)

(extern namespace: #f
  ##with-mutex
  ##absent-object)

(def (%mx-owned-by? (mx :- :mutex) (self :- :thread))
  => :boolean
  (eq? (mutex-state mx) self))

(def (%mx-unlock-if-owned! (mx :- :mutex) (self :- :thread))
  => :void
  (when (eq? (mutex-state mx) self)
    (mutex-unlock! mx))
  (void))

;; Acquire `mx` as owned by the current thread with optional timeout (`#f`, `#t`,
;; `#!void`, or `absent-obj` => infinite wait; `time` or `real` => deadline).
;; Transparently recovers Gambit `abandoned-mutex-exception` (ownership has
;; already been transferred to `current-thread`).
(def (%mx-lock-owned-timeout! (mx :- :mutex) timeout)
  => :boolean
  (let ((tm (if (or (not timeout)
                    (eq? timeout #t)
                    (eq? timeout #!void)
                    (eq? timeout (##absent-object)))
              #f
              timeout)))
    (if (with-catch
          (lambda (e)
            (if (abandoned-mutex-exception? e)
              #t
              (raise e)))
          (lambda ()
            (mutex-lock! mx tm)))
      #t
      #f)))

(defrules %mx-lock-owned! ()
  ((_ mx)
   (%mx-lock-owned-timeout! mx #f))
  ((_ mx tm)
   (%mx-lock-owned-timeout! mx tm)))

;; Atomically unlock `mx`, wait on `cv` until signaled or `deadline` expires,
;; and reacquire `mx` as owned before returning `ready?`.
(def (%cv-wait-relock-timeout! (mx :- :mutex) (cv :- :condvar) deadline)
  => :boolean
  (let ((ready?
         (if (or (not deadline)
                 (eq? deadline #t)
                 (eq? deadline #!void)
                 (eq? deadline (##absent-object)))
           (mutex-unlock! mx cv)
           (mutex-unlock! mx cv deadline))))
    (%mx-lock-owned-timeout! mx #f)
    (if ready? #t #f)))

(defrules %cv-wait-relock! ()
  ((_ mx cv)
   (%cv-wait-relock-timeout! mx cv #f))
  ((_ mx cv deadline)
   (%cv-wait-relock-timeout! mx cv deadline)))

(defrule (%cv-signal! cv)
  (condition-variable-signal! cv))

(defrule (%cv-broadcast! cv)
  (condition-variable-broadcast! cv))

(defrule (%cv-notify! cv broadcast?)
  (if broadcast?
    (condition-variable-broadcast! cv)
    (condition-variable-signal! cv)))

;; Short critical section guarded by Gambit's kernel `##with-mutex`:
;; atomically acquires `mx` owned by current thread with `thread-intr-defer`,
;; runs `body ...`, unlocks `mx` automatically on normal exit or unwind, and
;; drains deferred interrupts once unlocked.
(defrule (with-deferred-mutex mx-expr body ...)
  (##with-mutex mx-expr (lambda () body ...)))

;; Runs an idempotent `fini` thunk on both normal exit and raised exception,
;; including async `thread-interrupt!` arriving right at `fini`'s own entry
;; poll point (where a pre-set `unwinding` flag would skip cleanup).
(def {R} (%with-idempotent-cleanup (thunk : (Fn () R)) (fini : (Fn () :t)))
  => (:- R)
  (let ((E (current-exception-handler)))
    (with-exception-handler
     (lambda (e)
       (##with-exception-handler E
         (lambda ()
           (fini)
           (E e))))
     (lambda ()
       (let ((res (thunk)))
         (fini)
         res)))))

;; Cancellable wait scope holding owned `mx` across `%cv-wait-relock!` loops.
;; Uses `%with-idempotent-cleanup` so `mx` is unlocked before outer exception
;; handlers (including uncaught thread termination) run, never abandoning `mx`.
(def {R} (%call-with-owned-mutex-wait (mx :- :mutex) (thunk : (Fn () R)))
  => (:- R)
  (let* ((self (current-thread))
         (already-owned? (%mx-owned-by? mx self)))
    (%with-idempotent-cleanup
      (lambda ()
        (%mx-lock-owned-timeout! mx #f)
        (thunk))
      (lambda ()
        (unless already-owned?
          (%mx-unlock-if-owned! mx self))))))

(def {R} (%call-with-owned-mutex-timed (mx :- :mutex) deadline (thunk : (Fn () R)))
  (let* ((self (current-thread))
         (already-owned? (%mx-owned-by? mx self)))
    (%with-idempotent-cleanup
      (lambda ()
        (and (%mx-lock-owned-timeout! mx deadline)
             (thunk)))
      (lambda ()
        (unless already-owned?
          (%mx-unlock-if-owned! mx self))))))

(defrule (with-owned-mutex-wait mx-expr body ...)
  (%call-with-owned-mutex-wait mx-expr (lambda () body ...)))

(defrule (with-owned-mutex-timed mx-expr deadline-expr body ...)
  (%call-with-owned-mutex-timed mx-expr deadline-expr (lambda () body ...)))

;; Unlink a finished/empty child thread-group from its parent's tgroups deque
;; so repeated with-nursery / parallel-* / with-actor-nursery calls never
;; accumulate dead child thread-groups.
(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-lock-tgroup!
    macro-unlock-tgroup!
    macro-tgroup-tgroups
    macro-tgroups-tgroups-deq-next-set!
    macro-tgroups-tgroups-deq-prev-set!
    macro-tgroup-tgroups-deq-next
    macro-tgroup-tgroups-deq-prev
    macro-tgroup-tgroups-deq-next-set!
    macro-tgroup-tgroups-deq-prev-set!)
  (def (%tgroup-detach-from-parent! (tgroup :- :thread-group) parent)
    => :void
    (when (and parent (##not (##eq? tgroup parent)))
      (let ()
        (declare (not interrupts-enabled) (not safe))
        (macro-lock-tgroup! parent)
        (let ((deq (macro-tgroup-tgroups parent))
              (nxt (macro-tgroup-tgroups-deq-next tgroup))
              (prv (macro-tgroup-tgroups-deq-prev tgroup)))
          (when (and nxt prv)
            (if (##eq? prv deq)
              (macro-tgroups-tgroups-deq-next-set! deq nxt)
              (macro-tgroup-tgroups-deq-next-set! prv nxt))
            (if (##eq? nxt deq)
              (macro-tgroups-tgroups-deq-prev-set! deq prv)
              (macro-tgroup-tgroups-deq-prev-set! nxt prv))
            (macro-tgroup-tgroups-deq-next-set! tgroup #f)
            (macro-tgroup-tgroups-deq-prev-set! tgroup #f)))
        (macro-unlock-tgroup! parent)))
    (void)))
 (else
  (def (%tgroup-detach-from-parent! (tgroup :- :thread-group) parent)
    => :void
    (void))))
