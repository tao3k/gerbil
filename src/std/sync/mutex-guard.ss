;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Async-interrupt-safe internal owned-mutex guards for SMP synchronization primitives.
;;;
;;; Why owned mutexes instead of `macro-mutex-lock-anonymously!`:
;;; Under Gambit SMP, when a contended mutex transfers ownership in
;;; `##mutex-unlock-out-of-line!`, the mutex state is updated BEFORE the woken
;;; waiter runs `##thread-resume-execution!`. If an async `##thread-intr!` arrives
;;; during that run-queue handoff window, Gambit dispatches the interrupt before
;;; `##thread-locked-mutex-action!`. For an anonymous (`not-owned`) mutex, the
;;; interrupted thread cannot detect ownership and Gambit never abandons it,
;;; permanently deadlocking the mutex.
;;;
;;; Using owned mutexes (`macro-mutex-lock! mx #f self`) lets us:
;;;   1. Keep an inline, zero-allocation fast path (`%mx-trylock-owned!`) for
;;;      uncontended critical sections.
;;;   2. Detect and release handoff-owned mutexes on cancellable wait paths
;;;      (`with-internal-mutex-cancellable!`), or defer async interrupts across
;;;      short unlock/cleanup/wakeup critical sections until `mx` is unlocked and
;;;      any condvar signal has been issued (`with-internal-mutex-uninterruptible!`).
;;;   3. Self-heal transparently if a peer is hard-terminated during mutex handoff
;;;      (Gambit marks the owned mutex `abandoned`, never deadlocking survivors).

(export %mx-trylock-owned!
        %mx-owned-by?
        %mx-unlock-if-owned!
        %mx-unlock-owned!
        %mx-unlock!
        %mx-lock-owned-timeout!
        %mx-lock-owned!
        %cv-wait!
        %cv-wait-relock-timeout!
        %cv-wait-relock!
        %cv-signal!
        %cv-broadcast!
        %cv-notify!
        %mx-call-uninterruptible!
        %mx-call-cancellable!
        %call-with-owned-mutex-wait
        %call-with-owned-mutex-timed
        with-internal-mutex-uninterruptible!
        with-internal-mutex-cancellable!
        with-owned-mutex-wait
        with-owned-mutex-timed)

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-lock-mutex!
    macro-unlock-mutex!
    macro-lock-thread!
    macro-unlock-thread!
    macro-btq-owner
    macro-btq-link!
    macro-mutex-state-not-abandoned
    macro-mutex-lock!
    macro-mutex-unlock!
    ##absrel-timeout->timeout
    ##absent-object
    ##mutex-signal-and-condvar-wait!
    ##condvar-signal-no-reschedule!
    ##thread-abandoned-mutex-action!)

  ;; Capture the runtime type descriptor of Gambit's abandoned-mutex-exception
  ;; once at load time so non-interruptible handlers can identify it with zero
  ;; allocation and zero ___POLL checks.
  (def %abandoned-mutex-exc-type
    (##structure-type
     (##continuation-capture
      (lambda (k)
        (##with-exception-handler
         (lambda (e) (##continuation-return k e))
         (lambda () (##thread-abandoned-mutex-action!)))))))

  (def (%abandoned-mutex-exc? e)
    (declare (not safe) (not interrupts-enabled))
    (and (##structure? e)
         (##eq? (##structure-type e) %abandoned-mutex-exc-type)))

  ;; Non-blocking inline owned trylock (zero allocation, zero ___POLL).
  ;; Succeeds iff `mx` is unlocked/not-abandoned; otherwise returns #f so the
  ;; caller enters the contended owned-lock slow path.
  (def (%mx-trylock-owned! mx self)
    (declare (not safe) (not interrupts-enabled))
    (##check-heap-limit)
    (macro-lock-mutex! mx)
    (if (##eq? (macro-btq-owner mx) (macro-mutex-state-not-abandoned))
      (begin
        (macro-lock-thread! self)
        (macro-btq-link! mx self)
        (macro-unlock-thread! self)
        (macro-unlock-mutex! mx)
        #t)
      (begin
        (macro-unlock-mutex! mx)
        #f)))

  ;; Exact lock-synchronized ownership check (safe on weak-memory ARM64).
  (def (%mx-owned-by? mx self)
    (declare (not safe) (not interrupts-enabled))
    (macro-lock-mutex! mx)
    (let ((owned? (##eq? (macro-btq-owner mx) self)))
      (macro-unlock-mutex! mx)
      owned?))

  ;; Release `mx` iff currently owned by `self` (used on interrupt unwind).
  (def (%mx-unlock-if-owned! mx self)
    (declare (not safe) (not interrupts-enabled))
    (when (%mx-owned-by? mx self)
      (macro-mutex-unlock! mx)))

  ;; Release an owned mutex unconditionally without requiring `_gambit#.scm`
  ;; at call sites (compiled helper, zero ___POLL).
  (def (%mx-unlock-owned! mx)
    (declare (not safe) (not interrupts-enabled))
    (macro-mutex-unlock! mx))

  ;; Contended/timed owned mutex acquire (zero ___POLL).
  ;; Handles Gambit `abandoned-mutex-exception` transparently (Gambit already
  ;; transferred ownership to `self`), returns `#f` on timeout expiry without
  ;; holding `mx`, and releases `mx` via `%mx-unlock-if-owned!` if an async
  ;; `##thread-intr!` arrives during wait or handoff.
  (def (%mx-lock-owned-slow! mx timeout self)
    (declare (not interrupts-enabled))
    (let ((has-err? #f)
          (err-val #f)
          (done? #f)
          (acquired? #f)
          (already-owned? (%mx-owned-by? mx self)))
      (let loop ()
        (##continuation-capture
         (lambda (cont)
           (##with-exception-handler
            (lambda (e)
              (declare (not interrupts-enabled))
              (if (%abandoned-mutex-exc? e)
                (begin
                  (when (%mx-owned-by? mx self)
                    (set! acquired? #t)
                    (set! done? #t))
                  (##continuation-return cont #f))
                (begin
                  (unless already-owned?
                    (%mx-unlock-if-owned! mx self))
                  (set! has-err? #t)
                  (set! err-val e)
                  (##continuation-return cont #f))))
            (lambda ()
              (declare (not interrupts-enabled))
              (let ((ok? (macro-mutex-lock! mx timeout self)))
                (set! acquired? ok?)
                (set! done? #t))
              #t))))
        (unless (or done? has-err?)
          (loop)))
      (when has-err?
        (raise err-val))
      acquired?))

  ;; Acquire `mx` as owned by current thread with optional timeout (`#f`, `#t`,
  ;; `#!void`, or `absent-obj` => infinite wait; `time` or `real` => deadline).
  (def (%mx-lock-owned-timeout! mx timeout)
    (declare (not interrupts-enabled))
    (let ((self (##current-thread)))
      (if (%mx-trylock-owned! mx self)
        #t
        (let ((tm (if (or (##not timeout)
                          (##eq? timeout #t)
                          (##eq? timeout #!void)
                          (##eq? timeout (##absent-object)))
                    #f
                    timeout)))
          (%mx-lock-owned-slow! mx tm self)))))

  ;; Atomically unlock `mx`, wait on `cv` until signaled or `deadline` expires,
  ;; and reacquire `mx` as owned before returning `ready?` (`#t` signaled, `#f`
  ;; timed out). On async `##thread-intr!` during wait or relock, ensures `mx`
  ;; is never abandoned before propagating to the enclosing `with-owned-mutex-wait`.
  (def (%cv-wait-relock-timeout! mx cv deadline)
    (declare (not interrupts-enabled))
    (let* ((wait-tm
            (if (or (##not deadline)
                    (##eq? deadline #t)
                    (##eq? deadline #!void)
                    (##eq? deadline (##absent-object)))
              #t
              (##absrel-timeout->timeout deadline)))
           (ready? (##mutex-signal-and-condvar-wait! mx cv wait-tm)))
      (%mx-lock-owned-timeout! mx #f)
      ready?))

  ;; Contended slow path for unlock/cleanup/wakeup critical sections.
  ;; Defers any async ##thread-intr! until `mx` is acquired and `thunk` finishes
  ;; (unlocking `mx` and issuing any condvar wakeup), then re-raises the first
  ;; deferred interrupt cleanly. Declared (not interrupts-enabled) at entry so
  ;; callers like `%rwlock-read-unlock-if-held!` have zero ___POLL window between
  ;; atomic state mutation and acquiring `mx`.
  (def (%mx-call-uninterruptible! mx self thunk)
    (declare (not interrupts-enabled))
    (let ((has-err? #f)
          (err-val #f)
          (done? #f)
          (in-thunk? #f)
          (res #!void))
      (let loop ()
        (##continuation-capture
         (lambda (cont)
           (##with-exception-handler
            (lambda (e)
              (declare (not interrupts-enabled))
              (if in-thunk?
                (begin
                  (%mx-unlock-if-owned! mx self)
                  (set! done? #t)
                  (unless has-err?
                    (set! has-err? #t)
                    (set! err-val e)))
                (unless (or has-err? (%abandoned-mutex-exc? e))
                  (set! has-err? #t)
                  (set! err-val e)))
              (##continuation-return cont #f))
            (lambda ()
              (declare (not interrupts-enabled))
              (unless (%mx-owned-by? mx self)
                (macro-mutex-lock! mx #f self))
              (set! in-thunk? #t)
              (set! res (thunk))
              (set! done? #t)
              #t))))
        (unless done?
          (loop)))
      (when has-err?
        (raise err-val))
      res))

  ;; Contended slow path for cancellable wait/acquire steps.
  ;; If an async ##thread-intr! arrives during contended wait or right after
  ;; `##mutex-unlock-out-of-line!` handed `mx` to `self`, releases `mx` if owned
  ;; and propagates the interrupt without executing `thunk`.
  (def (%mx-call-cancellable! mx self thunk)
    (declare (not interrupts-enabled))
    (let ((has-err? #f)
          (err-val #f)
          (done? #f)
          (already-owned? (%mx-owned-by? mx self))
          (res #!void))
      (let loop ()
        (##continuation-capture
         (lambda (cont)
           (##with-exception-handler
            (lambda (e)
              (declare (not interrupts-enabled))
              (if (%abandoned-mutex-exc? e)
                (##continuation-return cont #f)
                (begin
                  (unless already-owned?
                    (%mx-unlock-if-owned! mx self))
                  (set! has-err? #t)
                  (set! err-val e)
                  (##continuation-return cont #f))))
            (lambda ()
              (declare (not interrupts-enabled))
              (unless (%mx-owned-by? mx self)
                (macro-mutex-lock! mx #f self))
              (set! res (thunk))
              (set! done? #t)
              #t))))
        (unless (or done? has-err?)
          (loop)))
      (when has-err?
        (raise err-val))
      res))

  ;; Execute `body ...` under owned internal mutex `mx`, deferring async
  ;; interrupts on contention until `body ...` has unlocked `mx` and signaled.
  ;; Zero closure allocation on the uncontended fast path, and zero ___POLL
  ;; between caller state mutation and mutex acquisition.
  ;; Contract: `body ...` MUST release `mx` via `(%mx-unlock! mx)`.
  (defrule (with-internal-mutex-uninterruptible! mx-expr body ...)
    (let ((__mx mx-expr)
          (__self (##current-thread)))
      (declare (not interrupts-enabled))
      (if (%mx-trylock-owned! __mx __self)
        (begin body ...)
        (%mx-call-uninterruptible!
         __mx __self
         (lambda ()
           (declare (not interrupts-enabled))
           body ...)))))

  ;; Inline SMP mutex unlock and condvar wait/signal primitives.
  ;; Centralizes `##mutex-signal-and-condvar-wait!` and `##condvar-signal-no-reschedule!`
  ;; so stdlib synchronization modules never duplicate externs or cond-expand boilerplate.
  (defrule (%mx-unlock! mx)
    (macro-mutex-unlock! mx))

  (defrules %mx-lock-owned! ()
    ((_ mx)
     (%mx-lock-owned-timeout! mx #f))
    ((_ mx tm)
     (%mx-lock-owned-timeout! mx tm)))

  (defrules %cv-wait! ()
    ((_ mx cv)
     (##mutex-signal-and-condvar-wait! mx cv #t))
    ((_ mx cv tm)
     (##mutex-signal-and-condvar-wait! mx cv tm)))

  (defrules %cv-wait-relock! ()
    ((_ mx cv)
     (%cv-wait-relock-timeout! mx cv #f))
    ((_ mx cv deadline)
     (%cv-wait-relock-timeout! mx cv deadline)))

  (defrule (%cv-signal! cv)
    (##condvar-signal-no-reschedule! cv #f))

  (defrule (%cv-broadcast! cv)
    (##condvar-signal-no-reschedule! cv #t))

  (defrule (%cv-notify! cv broadcast?)
    (##condvar-signal-no-reschedule! cv broadcast?))

  ;; Compiled Pillar 2 owned-mutex dynamic-wind helpers.
  ;; Centralizes the `(not interrupts-enabled)` acquire wrapper and unwind
  ;; cleanup thunk inside `mutex-guard.ss` so EVERY call site in stdlib has
  ;; ZERO `___POLL` between `##dynamic-wind` exit and `%mx-unlock-if-owned!`
  ;; (verified at compile time by Layer 1 Rule 3b), while `thunk` executes
  ;; normally with caller interrupts enabled.
  (def (%call-with-owned-mutex-wait mx thunk)
    (declare (not interrupts-enabled))
    (let* ((self (##current-thread))
           (already-owned? (%mx-owned-by? mx self)))
      (with-unwind-protect
        (lambda ()
          (declare (not interrupts-enabled))
          (%mx-lock-owned-timeout! mx #f)
          (thunk))
        (lambda ()
          (declare (not interrupts-enabled))
          (unless already-owned?
            (%mx-unlock-if-owned! mx self))))))

  (def (%call-with-owned-mutex-timed mx deadline thunk)
    (declare (not interrupts-enabled))
    (let* ((self (##current-thread))
           (already-owned? (%mx-owned-by? mx self)))
      (with-unwind-protect
        (lambda ()
          (declare (not interrupts-enabled))
          (and (%mx-lock-owned-timeout! mx deadline)
               (thunk)))
        (lambda ()
          (declare (not interrupts-enabled))
          (unless already-owned?
            (%mx-unlock-if-owned! mx self))))))

  ;; Execute `body ...` under owned mutex `mx` with full dynamic exception
  ;; unwinding (`with-unwind-protect`), supporting `%cv-wait-relock!` and nested
  ;; locks. Uninterruptible `%mx-unlock-if-owned!` releases `mx` iff still owned
  ;; by the current thread, eliminating both bare-mutex abandonment and
  ;; out-of-line `mutex-state` races.
  (defrule (with-owned-mutex-wait mx-expr body ...)
    (%call-with-owned-mutex-wait mx-expr (lambda () body ...)))

  ;; Timed variant of `with-owned-mutex-wait`: evaluates `body ...` iff `mx` is
  ;; acquired before `deadline-expr` expires; otherwise returns `#f` without
  ;; holding `mx`.
  (defrule (with-owned-mutex-timed mx-expr deadline-expr body ...)
    (%call-with-owned-mutex-timed mx-expr deadline-expr (lambda () body ...)))

  ;; Execute `body ...` under owned internal mutex `mx`, releasing `mx` cleanly
  ;; if an async interrupt cancels a contended wait or handoff.
  ;; Zero closure allocation on the uncontended fast path.
  ;; Contract: `body ...` MUST release `mx` via `(%mx-unlock! mx)` or
  ;; `(%cv-wait! mx cv [tm])`.
  (defrule (with-internal-mutex-cancellable! mx-expr body ...)
    (let ((__mx mx-expr)
          (__self (##current-thread)))
      (declare (not interrupts-enabled))
      (if (%mx-trylock-owned! __mx __self)
        (begin body ...)
        (%mx-call-cancellable!
         __mx __self
         (lambda ()
           (declare (not interrupts-enabled))
           body ...))))))

 (else
  (def (%mx-trylock-owned! mx self) #f)
  (def (%mx-owned-by? mx self) (eq? (mutex-state mx) self))
  (def (%mx-unlock-if-owned! mx self)
    (when (eq? (mutex-state mx) self)
      (mutex-unlock! mx)))
  (def (%mx-unlock-owned! mx)
    (mutex-unlock! mx))
  (def (%mx-lock-owned-timeout! mx timeout)
    (if (or (not timeout) (eq? timeout #t) (eq? timeout #!void) (eq? timeout (##absent-object)))
      (mutex-lock! mx)
      (mutex-lock! mx timeout)))
  (def (%cv-wait-relock-timeout! mx cv deadline)
    (let ((ready?
           (if (or (not deadline) (eq? deadline #t) (eq? deadline #!void) (eq? deadline (##absent-object)))
             (mutex-unlock! mx cv)
             (mutex-unlock! mx cv deadline))))
      (mutex-lock! mx)
      ready?))
  (defrule (%mx-unlock! mx)
    (mutex-unlock! mx))
  (defrules %mx-lock-owned! ()
    ((_ mx)
     (%mx-lock-owned-timeout! mx #f))
    ((_ mx tm)
     (%mx-lock-owned-timeout! mx tm)))
  (defrules %cv-wait! ()
    ((_ mx cv)
     (mutex-unlock! mx cv))
    ((_ mx cv tm)
     (let ((__tm tm))
       (cond
        ((eq? __tm #t) (mutex-unlock! mx cv))
        ((flonum? __tm) (mutex-unlock! mx cv (seconds->time __tm)))
        (else (mutex-unlock! mx cv __tm))))))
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
  (def (%mx-call-uninterruptible! mx self thunk)
    (mutex-lock! mx)
    (thunk))
  (def (%mx-call-cancellable! mx self thunk)
    (mutex-lock! mx)
    (thunk))
  (defrule (with-internal-mutex-uninterruptible! mx-expr body ...)
    (begin
      (mutex-lock! mx-expr)
      body ...))
  (defrule (with-internal-mutex-cancellable! mx-expr body ...)
    (begin
      (mutex-lock! mx-expr)
      body ...))
  (def (%call-with-owned-mutex-wait mx thunk)
    (let ((self (current-thread)))
      (with-unwind-protect
        (lambda ()
          (%mx-lock-owned-timeout! mx #f)
          (thunk))
        (lambda ()
          (%mx-unlock-if-owned! mx self)))))
  (def (%call-with-owned-mutex-timed mx deadline thunk)
    (let ((self (current-thread)))
      (with-unwind-protect
        (lambda ()
          (and (%mx-lock-owned-timeout! mx deadline)
               (thunk)))
        (lambda ()
          (%mx-unlock-if-owned! mx self)))))
  (defrule (with-owned-mutex-wait mx-expr body ...)
    (%call-with-owned-mutex-wait mx-expr (lambda () body ...)))
  (defrule (with-owned-mutex-timed mx-expr deadline-expr body ...)
    (%call-with-owned-mutex-timed mx-expr deadline-expr (lambda () body ...)))))
