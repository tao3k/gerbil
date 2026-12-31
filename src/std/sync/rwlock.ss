;;; -*- Gerbil -*-
;;; © vyzo
;;; read-write locks (Per-VP 128B-padded striped reader counters + Dekker SeqCst writer handoff)
;;;
;;; Architecture:
;;;   - `wstate` (128B-padded AtomicFxBox):
;;;       bit 0     : WRITER_ACTIVE (1)
;;;       bits [1..]: queued writers count (unit 2, shift 1)
;;;     Read-mostly under read-dominated workloads -> stays Shared-clean in every core's L1D.
;;;   - `rslots` (vector of N 128B-padded AtomicFxBox, N = pow2 >= max(4, VPs)):
;;;     Each core updates ONLY its own private cache line on read-lock / read-unlock,
;;;     eliminating cross-core MESI cache-line bouncing on multi-core ARM64/x86-64.
;;;   - Cross-VP thread migration is exact via signed-delta sum `sum(rslots)` under
;;;     SeqCst Dekker ordering with `wstate` (verified by CBMC --mm pso in
;;;     verification/gambit-smp-formal/gerbil/smp-sync-and-caches/cbmc/striped_rwlock_migration_pso.c).
(import :std/error
        :std/interface
        ./atomic
        ./mutex-guard)
(export RWLock RWLock?
        (rename: make-RWLock make-rwlock)
        rwlock-read-lock!
        rwlock-read-unlock!
        rwlock-write-lock!
        rwlock-write-unlock!
        rwlock-readers
        rwlock-writers-waiting
        with-read-lock
        with-write-lock
        do-with-read-lock
        do-with-write-lock
        do-with-rwlock)

(def %RW-WRITER-ACTIVE    1)
(def %RW-WRITER-WAIT-UNIT 2)
(def %RW-WRITER-WAIT-SHIFT 1)

(def (%rw-next-pow2 (n :- :fixnum))
  => :fixnum
  (let lp ((p 1 :- :fixnum))
    => :fixnum
    (if (fx>= p n) p (lp (fxarithmetic-shift-left p 1)))))

(def (%rw-slot-count)
  => :fixnum
  (cond-expand
    (gerbil-smp
     (let ((vp (##current-vm-processor-count)))
       (if (fx<= vp 1) 1 (%rw-next-pow2 (if (fx> vp 4) vp 4)))))
    (else 1)))

(defstruct RWLock ((wstate :- AtomicFxBox)
                   (rslots :- :vector)
                   (rmask  :- :fixnum)
                   (mx     :- :mutex)
                   (rcv    :- :condvar)
                   (wcv    :- :condvar)
                   (writer :- :t))
  final: #t
  constructor: :init!)

(defmethod {:init! RWLock}
  (lambda (self (name 'rwlock))
    (let* ((ns (%rw-slot-count))
           (rslots (make-vector ns #f))
           (wst (make-padded-atomic-fxbox 0))
           (mx  (make-mutex name))
           (rcv (make-condition-variable (make-symbol name "-read-lock")))
           (wcv (make-condition-variable (make-symbol name "-write-lock"))))
      (let lp ((i 0 :- :fixnum))
        (when (fx< i ns)
          (##vector-set! rslots i (make-padded-atomic-fxbox 0))
          (lp (fx+ i 1))))
      (set! self.wstate wst)
      (set! self.rslots rslots)
      (set! self.rmask (fx- ns 1))
      (set! self.mx mx)
      (set! self.rcv rcv)
      (set! self.wcv wcv)
      (set! self.writer #f))))

(definline (%rwlock-local-slot (rw :- RWLock))
  (let ((mask rw.rmask))
    (:- (##vector-ref rw.rslots
                      (cond-expand
                        (gerbil-smp
                         (if (fx= mask 0) 0 (fxand (processor-id (current-processor)) mask)))
                        (else 0)))
        AtomicFxBox)))

(def (%rwlock-sum-readers (rw :- RWLock))
  => :fixnum
  (let* ((rslots rw.rslots)
         (ns (vector-length rslots)))
    (let lp ((i 0 :- :fixnum) (sum 0 :- :fixnum))
      => :fixnum
      (if (fx< i ns)
        (lp (fx+ i 1)
            (fx+ sum (atomic-fxbox-ref (:- (##vector-ref rslots i) AtomicFxBox)
                                       'sequentially-consistent)))
        sum))))

(def (rwlock-readers (rw : RWLock))
  => :fixnum
  (%rwlock-sum-readers rw))

(def (rwlock-writers-waiting (rw : RWLock))
  => :fixnum
  (fxarithmetic-shift-right
   (atomic-fxbox-ref rw.wstate 'sequentially-consistent)
   %RW-WRITER-WAIT-SHIFT))

(def (%rwlock-wake-writer! (rw :- RWLock))
  => :void
  (let ((self (current-thread)))
    (if (eq? (mutex-state rw.mx) self)
      (let ((w (atomic-fxbox-ref rw.wstate 'acquire)))
        (when (and (fx= (fxand w %RW-WRITER-ACTIVE) 0)
                   (fx> (fxarithmetic-shift-right w %RW-WRITER-WAIT-SHIFT) 0)
                   (fx= (%rwlock-sum-readers rw) 0))
          (%cv-signal! rw.wcv)))
      (with-deferred-mutex rw.mx
        (let ((w (atomic-fxbox-ref rw.wstate 'acquire)))
          (when (and (fx= (fxand w %RW-WRITER-ACTIVE) 0)
                     (fx> (fxarithmetic-shift-right w %RW-WRITER-WAIT-SHIFT) 0)
                     (fx= (%rwlock-sum-readers rw) 0))
            (%cv-signal! rw.wcv))))))
  (void))

;; Uninterruptible fast-path read commit into caller-owned `held-box`.
;; Returns #t if read lock committed (and `held-box[0]` set to #t), #f if a
;; writer is active or queued (rolling back the stripe counter).
(def (%rwlock-try-read-fast-into! (rw :- RWLock) (held-box :- :vector))
  => :boolean
  (declare (not interrupts-enabled))
  (let ((wst rw.wstate))
    (if (fx= (atomic-fxbox-ref wst 'acquire) 0)
      (let ((slot (%rwlock-local-slot rw)))
        (atomic-fxbox+/fetch! slot 1 'sequentially-consistent)
        (if (fx= (atomic-fxbox-ref wst 'sequentially-consistent) 0)
          (begin
            (##vector-set! held-box 0 #t)
            #t)
          (begin
            (atomic-fxbox-/fetch! slot 1 'sequentially-consistent)
            #f)))
      #f)))

(def (%rwlock-read-slow-commit! (rw :- RWLock) (held-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (atomic-fxbox+/fetch! (%rwlock-local-slot rw) 1 'sequentially-consistent)
  (##vector-set! held-box 0 #t)
  (void))

(def (%rwlock-read-lock-slow-into! (rw :- RWLock) (held-box :- :vector))
  => :void
  (let ((wst rw.wstate))
    (with-owned-mutex-wait rw.mx
      (let loop ()
        (if (fx= (atomic-fxbox-ref wst 'acquire) 0)
          ;; Acquire while holding mx so no writer can slip in concurrently.
          (%rwlock-read-slow-commit! rw held-box)
          (begin
            (%cv-wait-relock! rw.mx rw.rcv)
            (loop)))))))

(def (%rwlock-read-lock-into! (rw : RWLock) (held-box :- :vector))
  => :void
  (unless (%rwlock-try-read-fast-into! rw held-box)
    (when (and (not (fx= (atomic-fxbox-ref rw.wstate 'sequentially-consistent) 0))
               (fx= (%rwlock-sum-readers rw) 0))
      (%rwlock-wake-writer! rw))
    (%rwlock-read-lock-slow-into! rw held-box))
  (void))

(def (%rwlock-read-unlock-raw-from! (rw :- RWLock) (held-box :- :vector))
  => :boolean
  (declare (not interrupts-enabled))
  (if (##vector-ref held-box 0)
    (let ((slot (%rwlock-local-slot rw)))
      (##vector-set! held-box 0 #f)
      (atomic-fxbox-/fetch! slot 1 'sequentially-consistent)
      #t)
    #f))

(def (%rwlock-read-unlock-from! (rw :- RWLock) (held-box :- :vector))
  => :void
  (let ((self (current-thread)))
    (when (%rwlock-read-unlock-raw-from! rw held-box)
      (when (not (fx= (atomic-fxbox-ref rw.wstate 'sequentially-consistent) 0))
        (when (fx= (%rwlock-sum-readers rw) 0)
          (%rwlock-wake-writer! rw))))
    (%mx-unlock-if-owned! rw.mx self))
  (void))

;; Lock-free per-VP striped read fast path:
;;   - Touches ONLY this VP's private 128B-padded slot + Shared-clean `wstate`.
;;   - Zero cross-core cache-line bouncing, zero mutex, zero heap allocation.
(def (rwlock-read-lock! (rw : RWLock))
  => :void
  (let ((wst rw.wstate))
    (if (fx= (atomic-fxbox-ref wst 'acquire) 0)
      (let ((slot (%rwlock-local-slot rw)))
        (atomic-fxbox+/fetch! slot 1 'sequentially-consistent)
        (if (fx= (atomic-fxbox-ref wst 'sequentially-consistent) 0)
          (void)
          ;; A writer concurrently registered WRITER_WAIT or WRITER_ACTIVE: roll back.
          (begin
            (atomic-fxbox-/fetch! slot 1 'sequentially-consistent)
            (when (fx= (%rwlock-sum-readers rw) 0)
              (%rwlock-wake-writer! rw))
            (let ((held-box (##vector #f))
                  (done-box (##vector #f)))
              (%with-idempotent-cleanup
                (lambda ()
                  (%rwlock-read-lock-slow-into! rw held-box)
                  (##vector-set! done-box 0 #t))
                (lambda ()
                  (when (and (##vector-ref held-box 0)
                             (not (##vector-ref done-box 0)))
                    (%rwlock-read-unlock-from! rw held-box))))))))
      (let ((held-box (##vector #f))
            (done-box (##vector #f)))
        (%with-idempotent-cleanup
          (lambda ()
            (%rwlock-read-lock-slow-into! rw held-box)
            (##vector-set! done-box 0 #t))
          (lambda ()
            (when (and (##vector-ref held-box 0)
                       (not (##vector-ref done-box 0)))
              (%rwlock-read-unlock-from! rw held-box)))))))
  (void))

;; Lock-free per-VP striped read unlock with guarded underflow check and Dekker wakeup.
(def (rwlock-read-unlock! (rw : RWLock))
  => :void
  (let ((slot (%rwlock-local-slot rw)))
    (when (and (fx<= (atomic-fxbox-ref slot 'relaxed) 0)
               (fx<= (%rwlock-sum-readers rw) 0))
      (raise-context-error rwlock-read-unlock! "rwlock is not read locked" rw))
    (atomic-fxbox-/fetch! slot 1 'sequentially-consistent)
    (when (not (fx= (atomic-fxbox-ref rw.wstate 'sequentially-consistent) 0))
      (when (fx= (%rwlock-sum-readers rw) 0)
        (%rwlock-wake-writer! rw))))
  (void))

;; Uninterruptible writer-wait registration paired with `reg-box[0] = #t`
;; so an async interrupt can never leak an unmatched WRITER_WAIT_UNIT.
(def (%rwlock-writer-register! (wst :- AtomicFxBox) (reg-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (atomic-fxbox+/fetch! wst %RW-WRITER-WAIT-UNIT 'sequentially-consistent)
  (##vector-set! reg-box 0 #t)
  (void))

;; Uninterruptible transition to WRITER_ACTIVE under `rw.mx` once all reader stripes drain.
;; Writer MUST have already published WRITER_WAIT_UNIT (or WRITER_ACTIVE) before summing
;; `rslots` so no new fast-path reader can commit concurrently.
(def (%rwlock-writer-commit! (rw :- RWLock) (reg-box :- :vector) (held-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (let ((wst rw.wstate))
    (if (##vector-ref reg-box 0)
      (begin
        (atomic-fxbox+/fetch! wst (fx- %RW-WRITER-ACTIVE %RW-WRITER-WAIT-UNIT) 'acquire-release)
        (##vector-set! reg-box 0 #f))
      (atomic-fxbox+/fetch! wst %RW-WRITER-ACTIVE 'acquire-release))
    (set! rw.writer (current-thread))
    (##vector-set! held-box 0 #t))
  (void))

(def (%rwlock-write-unlock-body! (rw :- RWLock) (held-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (when (##vector-ref held-box 0)
    (##vector-set! held-box 0 #f)
    (unless rw.writer
      (raise-context-error rwlock-write-unlock! "rwlock is not write locked" rw))
    (set! rw.writer #f)
    (let* ((prev (atomic-fxbox-/fetch! rw.wstate %RW-WRITER-ACTIVE 'release))
           (after (fx- prev %RW-WRITER-ACTIVE)))
      (if (fx> (fxarithmetic-shift-right after %RW-WRITER-WAIT-SHIFT) 0)
        (%cv-signal! rw.wcv)
        (%cv-broadcast! rw.rcv))))
  (void))

;; Re-entrancy-safe atomic release of write ownership tracked by `held-box`.
;; Handles interrupts firing either while `rw.mx` is still held right after
;; `%rwlock-writer-commit!` or after `rw.mx` has been released.
(def (%rwlock-write-unlock-from! (rw :- RWLock) (held-box :- :vector))
  => :void
  (let ((self (current-thread)))
    (if (eq? (mutex-state rw.mx) self)
      (begin
        (%rwlock-write-unlock-body! rw held-box)
        (%mx-unlock-if-owned! rw.mx self))
      (with-deferred-mutex rw.mx
        (%rwlock-write-unlock-body! rw held-box))))
  (void))

(def (%rwlock-writer-cancel! (rw :- RWLock) (reg-box :- :vector))
  => :void
  (with-deferred-mutex rw.mx
    (let ((unreg?
           (let ()
             (declare (not interrupts-enabled))
             (if (##vector-ref reg-box 0)
               (begin
                 (##vector-set! reg-box 0 #f)
                 (atomic-fxbox-/fetch! rw.wstate %RW-WRITER-WAIT-UNIT 'sequentially-consistent)
                 #t)
               #f))))
      (when unreg?
        (let ((w (atomic-fxbox-ref rw.wstate 'acquire)))
          (cond
           ((fx= w 0)
            (%cv-broadcast! rw.rcv))
           ((and (fx= (fxand w %RW-WRITER-ACTIVE) 0)
                 (not rw.writer)
                 (fx> (fxarithmetic-shift-right w %RW-WRITER-WAIT-SHIFT) 0)
                 (fx= (%rwlock-sum-readers rw) 0))
            (%cv-signal! rw.wcv)))))))
  (void))

(def (%rwlock-write-lock-into! (rw : RWLock) (held-box :- :vector))
  => :void
  (let ((reg-box (##vector #f))
        (wst rw.wstate))
    (%with-idempotent-cleanup
      (lambda ()
        (with-owned-mutex-wait rw.mx
          ;; Publish WRITER_WAIT_UNIT (SeqCst) BEFORE scanning reader stripes so
          ;; every active reader's +1 happens-before our scan (Dekker contract).
          (%rwlock-writer-register! wst reg-box)
          (let loop ()
            (if (and (not rw.writer)
                     (fx= (%rwlock-sum-readers rw) 0))
              (%rwlock-writer-commit! rw reg-box held-box)
              (begin
                (%cv-wait-relock! rw.mx rw.wcv)
                (loop))))))
      (lambda ()
        (when (and (##vector-ref reg-box 0)
                   (not (##vector-ref held-box 0)))
          (%rwlock-writer-cancel! rw reg-box)))))
  (void))

(def (rwlock-write-lock! (rw : RWLock))
  => :void
  (let ((held-box (##vector #f))
        (done-box (##vector #f)))
    (%with-idempotent-cleanup
      (lambda ()
        (%rwlock-write-lock-into! rw held-box)
        (##vector-set! done-box 0 #t))
      (lambda ()
        (when (and (##vector-ref held-box 0)
                   (not (##vector-ref done-box 0)))
          (%rwlock-write-unlock-from! rw held-box)))))
  (void))

(def (rwlock-write-unlock! (rw : RWLock))
  => :void
  (with-deferred-mutex rw.mx
    (unless rw.writer
      (raise-context-error rwlock-write-unlock! "rwlock is not write locked" rw))
    (set! rw.writer #f)
    (let* ((prev (atomic-fxbox-/fetch! rw.wstate %RW-WRITER-ACTIVE 'release))
           (after (fx- prev %RW-WRITER-ACTIVE)))
      (if (fx> (fxarithmetic-shift-right after %RW-WRITER-WAIT-SHIFT) 0)
        (%cv-signal! rw.wcv)
        (%cv-broadcast! rw.rcv))))
  (void))

;; Zero-window scoped locking: installs the exception handler BEFORE calling
;; `enter-into!`, which sets `held-box[0] = #t` atomically under
;; `(not interrupts-enabled)`. Any async interrupt firing right after commit
;; (even before `enter-into!` returns) releases ownership cleanly and wakes peers.
(defrule (%do-with-rwlock-boxed rw expr enter-into! exit-from!)
  (let ((handler (current-exception-handler))
        (held-box (##vector #f)))
    (with-exception-handler
     (lambda (e)
       (with-catch void
         (lambda ()
           (when (##vector-ref held-box 0)
             (exit-from! rw held-box))
           (handler e)))
       ;; if the handler returns here the state is inconsistent -- we need to bail
       (##thread-end-with-uncaught-exception! e))
     (lambda ()
       (enter-into! rw held-box)
       (let (result expr)
         (exit-from! rw held-box)
         result)))))

;; Pair only completed entry with exit; entry may itself release a read lock.
(defrule (do-with-rwlock rw expr enter! exit!)
  (let (handler (current-exception-handler))
    (enter! rw)
    (with-exception-handler
     (lambda (e)
       (with-catch void
         (lambda ()
           (exit! rw)
           (handler e)))
       ;; if the handler returns here the state is inconsistent -- we need to bail
       (##thread-end-with-uncaught-exception! e))
     (lambda ()
       (let (result expr)
         (exit! rw)
         result)))))

(defrules do-with-read-lock ()
  ((_ rw expr)
   (%do-with-rwlock-boxed rw expr %rwlock-read-lock-into! %rwlock-read-unlock-from!))
  ((_ rw expr ~ type)
   (and (identifier? #'~)
        (member #'~ '(: :-) free-identifier=?))
   (~ (%do-with-rwlock-boxed rw expr %rwlock-read-lock-into! %rwlock-read-unlock-from!)
      type)))

(defrules do-with-write-lock ()
  ((_ rw expr)
   (%do-with-rwlock-boxed rw expr %rwlock-write-lock-into! %rwlock-write-unlock-from!))
  ((_ rw expr ~ type)
   (and (identifier? #'~)
        (member #'~ '(: :-) free-identifier=?))
   (~ (%do-with-rwlock-boxed rw expr %rwlock-write-lock-into! %rwlock-write-unlock-from!)
      type)))

(def {R} (with-read-lock (rw : RWLock) (proc : (Fn () R)))
  => R
  (do-with-read-lock rw (proc)))

(def {R} (with-write-lock (rw : RWLock) (proc : (Fn () R)))
  => R
  (do-with-write-lock rw (proc)))
