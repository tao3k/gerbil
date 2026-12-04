;;; -*- Gerbil -*-
;;; © vyzo
;;; read-write locks
(import :std/error
        :std/interface
        :gerbil/runtime/control
        :gerbil/runtime/util
        ./atomic
        ./mutex-guard)
(export RWLock RWLock?
        (rename: make-RWLock make-rwlock)
        rwlock-readers
        rwlock-read-lock!
        rwlock-read-unlock!
        rwlock-write-lock!
        rwlock-write-unlock!
        with-read-lock
        with-write-lock
        with-read-lock-released
        do-with-read-lock
        do-with-write-lock
        do-with-rwlock)

;; Per-processor cache-line-padded striped SMP RWLock (Linux percpu_rwsem style):
;;   cells layout (each hot slot separated by 16 words = 128 bytes on 64-bit,
;;   matching Apple Silicon L2 & x86_64 adjacent-line prefetch granularity):
;;     cells[0]             : 3-bit state bitmask:
;;                              bit 0 (1) = writer active (single source of truth;
;;                                          uncontended CAS 0 -> 1 / 1 -> 0 skips rw.mx)
;;                              bit 1 (2) = writer waiting (<==> rw.writers-waiting > 0, under rw.mx)
;;                              bit 2 (4) = reader waiting (<==> rw.readers-waiting > 0, under rw.mx)
;;     cells[16 + s*16]     : signed distributed reader count for stripe s
;;                            (s = 0..nstripes-1, indexed by ##current-processor-id).
;;
;; Readers stay 100% wait-free/lock-free with ZERO shared cache-line writes, and
;; uncontended writers acquire and release via a single SeqCst/release CAS on cells[0]
;; with ZERO rw.mx mutex acquisitions (accelerating sockets, files, and locked tables).
(def (%rwlock-next-pow2 (n : :fixnum))
  => :fixnum
  (let loop ((p 1))
    (if (fx>= p n) p (loop (fxarithmetic-shift-left p 1)))))

(defstruct RWLock ((sync            :- :t)
                   (name            :- :t)
                   (cells           :- :vector)
                   (nstripes        :- :fixnum)
                   (mask            :- :fixnum)
                   (writer          :- :thread)
                   (writers-waiting :- :fixnum)
                   (readers-waiting :- :fixnum))
  final: #t
  constructor: :init!)

(defmethod {:init! RWLock}
  (lambda (self (name 'rwlock) (stripes #f))
    (let* ((nstripes
            (if (and (fixnum? stripes) (fx> stripes 0))
              (%rwlock-next-pow2 (min 64 (:- stripes :fixnum)))
              (let ((p (##current-vm-processor-count)))
                (%rwlock-next-pow2 (min 64 (if (and (fixnum? p) (fx> p 0)) p 1))))))
           (cells (make-vector (fx+ 16 (fxarithmetic-shift-left nstripes 4)) 0)))
      ;; Defer mutex/condvar allocation until first slow-path contention (`%rwlock-ensure-sync!`)
      ;; so uncontended sockets, files, and read-heavy tables allocate zero sync primitives.
      (set! self.sync #f)
      (set! self.name name)
      (set! self.cells cells)
      (set! self.nstripes nstripes)
      (set! self.mask (fx- nstripes 1))
      (set! self.writer #f)
      (set! self.writers-waiting 0)
      (set! self.readers-waiting 0))))

;; Lazy CAS installation of `#(mx rcv wcv)` strictly before any slow-path waiter
;; publishes bit 1 (`writer_waiting`) or bit 2 (`reader_waiting`) in `cells[0]`.
(def (%rwlock-ensure-sync! (rw :- RWLock))
  => :vector
  (let ((s (struct-atomic-ref RWLock rw sync acquire)))
    (if s
      (:- s :vector)
      (let* ((nm rw.name)
             (cand (vector (make-mutex nm)
                           (make-condition-variable nm)
                           (make-condition-variable nm)))
             (prev (struct-atomic-cas! RWLock rw sync #f cand acquire-release)))
        (:- (if prev prev cand) :vector)))))

(definline (%rwlock-stripe-slot (mask :- :fixnum))
  (fx+ 16 (fxarithmetic-shift-left (fxand (##current-processor-id) mask) 4)))

;; Sum all per-processor reader stripes using the specified memory order code.
;; Declared (not interrupts-enabled) because it is invoked while holding owned rw.mx.
(def (%rwlock-sum-stripes (cells :- :vector) (nstripes :- :fixnum) (order-code :- :fixnum))
  => :fixnum
  (declare (not interrupts-enabled))
  (let loop ((s 0) (idx 16) (acc 0))
    (if (##fx< s nstripes)
      (loop (##fx+ s 1)
            (##fx+ idx 16)
            (##fx+ acc (:- (__atomic-fx-load cells idx order-code) :fixnum)))
      acc)))

(def (rwlock-readers (rw : RWLock))
  => :fixnum
  (let ((total (%rwlock-sum-stripes rw.cells rw.nstripes (__memory-order-code acquire))))
    (if (fx> total 0) total 0)))

(def (%rwlock-maybe-wake-writer! (rw :- RWLock))
  (declare (not interrupts-enabled))
  (let ((sync (struct-atomic-ref RWLock rw sync acquire)))
    (when sync
      (let ((mx (:- (##vector-ref (:- sync :vector) 0) :mutex))
            (wcv (:- (##vector-ref (:- sync :vector) 2) :condvar))
            (cells rw.cells)
            (nstripes rw.nstripes))
        (with-internal-mutex-uninterruptible! mx
          (let ((wake? (and (##fx> rw.writers-waiting 0)
                            (##fx= (%rwlock-sum-stripes cells nstripes (__memory-order-code sequentially-consistent)) 0))))
            (%mx-unlock! mx)
            (when wake?
              (%cv-signal! wcv))))))))

;; Non-interruptible Dekker fast path: prevents an async interrupt between
;; stripe fetch-add (+1) and rollback fetch-sub (-1) from stranding a phantom reader,
;; and atomically stores `flag-val` into `flag-box[0]` when provided.
(def (%rwlock-try-read-fast! (cells :- :vector) (mask :- :fixnum) flag-box flag-val)
  (declare (not interrupts-enabled))
  ;; Relaxed pre-check avoids dirtying stripe while writer is active/waiting;
  ;; formal Dekker synchronization happens on the SeqCst fetch-add + SeqCst load below.
  (if (##fx= (:- (__atomic-fx-load cells 0 (__memory-order-code relaxed)) :fixnum) 0)
    (let ((slot (##fx+ 16 (##fxarithmetic-shift-left (##fxand (##current-processor-id) mask) 4))))
      ;; SeqCst fetch-add + SeqCst load pairs with writer's SeqCst fetch-ior of writer-waiting (2)
      ;; or uncontended writer-active (1).
      (__atomic-fx-fetch-add! cells slot 1 (__memory-order-code sequentially-consistent))
      (if (##fx= (:- (__atomic-fx-load cells 0 (__memory-order-code sequentially-consistent)) :fixnum) 0)
        (begin
          (when flag-box (##vector-set! flag-box 0 flag-val))
          0)
        (begin
          ;; A writer became active or waiting concurrently: roll back on the
          ;; exact same stripe atomically without interrupt escape.
          (__atomic-fx-fetch-sub! cells slot 1 (__memory-order-code sequentially-consistent))
          1)))
    2))

(def (%rwlock-read-lock-inner! (rw :- RWLock) held-box)
  ;; Keep fast-path rollback + writer wake continuously uninterruptible (Model 45).
  (let ((acquired?
         (let ()
           (declare (not interrupts-enabled))
           (let ((rc (:- (%rwlock-try-read-fast! rw.cells rw.mask held-box #t) :fixnum)))
             (cond
              ((##fx= rc 0) #t)
              ((##fx= rc 1)
               (%rwlock-maybe-wake-writer! rw)
               #f)
              (else #f))))))
    (unless acquired?
      (%rwlock-read-lock-slow! rw held-box #t))))

(def (rwlock-read-lock! (rw : RWLock))
  (%rwlock-read-lock-inner! rw #f))

(def (%rwlock-read-lock-slow! (rw :- RWLock) flag-box flag-val)
  (let* ((sync (%rwlock-ensure-sync! rw))
         (cells rw.cells)
         (mask rw.mask)
         (mx (:- (##vector-ref sync 0) :mutex))
         (rcv (:- (##vector-ref sync 1) :condvar))
         (waiting? #f))
    (unwind-protect!
      (let slow-loop ()
        (let ((acquired?
               (with-internal-mutex-cancellable! mx
                 ;; Publish bit 2 (reader_waiting) with SeqCst BEFORE testing bits 0..1
                 ;; so no lock-free fast-path writer can CAS cells[0] 0 -> 1 concurrently.
                 (unless waiting?
                   (set! rw.readers-waiting (##fx+ rw.readers-waiting 1))
                   (set! waiting? #t)
                   (when (##fx= rw.readers-waiting 1)
                     (__atomic-fx-fetch-ior! cells 0 4 (__memory-order-code sequentially-consistent))))
                 (if (##fx= (##fxand (:- (__atomic-fx-load cells 0 (__memory-order-code sequentially-consistent)) :fixnum) 3) 0)
                   (let ((slot (%rwlock-stripe-slot mask)))
                     (__atomic-fx-fetch-add! cells slot 1 (__memory-order-code acquire-release))
                     (when flag-box (##vector-set! flag-box 0 flag-val))
                     (set! rw.readers-waiting (##fx- rw.readers-waiting 1))
                     (set! waiting? #f)
                     (when (##fx= rw.readers-waiting 0)
                       (__atomic-fx-fetch-and! cells 0 -5 (__memory-order-code release)))
                     (%mx-unlock! mx)
                     #t)
                   (begin
                     (%cv-wait! mx rcv)
                     #f)))))
          (if acquired?
            (void)
            (slow-loop))))
      (when waiting?
        (with-internal-mutex-uninterruptible! mx
          (when waiting?
            (set! waiting? #f)
            (set! rw.readers-waiting (##fx- rw.readers-waiting 1))
            (when (##fx= rw.readers-waiting 0)
              (__atomic-fx-fetch-and! cells 0 -5 (__memory-order-code release))))
          (%mx-unlock! mx))))))

(def (%rwlock-verify-unbalanced-unlock! (rw :- RWLock) (slot :- :fixnum))
  ;; Rare slow path: only reached when stripe went <= 0 AND lock-free sum < 0.
  ;; Freeze new fast-path readers via bit 1 under rw.mx so SeqCst scan is exact
  ;; even under concurrent cross-processor migrations.
  (let* ((sync (%rwlock-ensure-sync! rw))
         (cells rw.cells)
         (nstripes rw.nstripes)
         (mx (:- (##vector-ref sync 0) :mutex))
         (rcv (:- (##vector-ref sync 1) :condvar))
         (wcv (:- (##vector-ref sync 2) :condvar))
         (unbalanced? #f))
    (with-internal-mutex-uninterruptible! mx
      (let* ((set-bit? (##fx= (##fxand (:- (__atomic-fx-load cells 0 (__memory-order-code acquire)) :fixnum) 2) 0))
             (_ (when set-bit?
                  (__atomic-fx-fetch-ior! cells 0 2 (__memory-order-code sequentially-consistent))))
             (total (%rwlock-sum-stripes cells nstripes (__memory-order-code sequentially-consistent)))
             (wake-w? #f)
             (wake-r? #f))
        (cond
         ((##fx< total 0)
          (__atomic-fx-fetch-add! cells slot 1 (__memory-order-code relaxed))
          (set! unbalanced? #t))
         ((and (##fx= total 0) (##fx> rw.writers-waiting 0))
          (set! wake-w? #t)))
        (when (and set-bit? (##fx= rw.writers-waiting 0))
          (__atomic-fx-fetch-and! cells 0 -3 (__memory-order-code release))
          (when (and (##fx= (##fxand (:- (__atomic-fx-load cells 0 (__memory-order-code acquire)) :fixnum) 1) 0)
                     (##fx> rw.readers-waiting 0))
            (set! wake-r? #t)))
        (%mx-unlock! mx)
        (when wake-w?
          (%cv-signal! wcv))
        (when wake-r?
          (%cv-broadcast! rcv))))
    (when unbalanced?
      (raise-context-error rwlock-read-unlock! "rwlock is not read locked" rw))))

(def (rwlock-read-unlock! (rw : RWLock))
  (let ((cells rw.cells)
        (slot 0)
        (action 0))
    ;; Keep stripe decrement + Dekker writer-waiting load + wake uninterruptible (Model 45).
    ;; action: 0 = done, 1 = unbalanced under sync, 2 = verify unbalanced slow path.
    (let ()
      (declare (not interrupts-enabled))
      (set! slot (%rwlock-stripe-slot rw.mask))
      ;; SeqCst fetch-sub + SeqCst load pairs with writer's SeqCst fetch-ior of writer-waiting (2).
      (let* ((prev (:- (__atomic-fx-fetch-sub! cells slot 1 (__memory-order-code sequentially-consistent)) :fixnum))
             (ws (:- (__atomic-fx-load cells 0 (__memory-order-code sequentially-consistent)) :fixnum)))
        (cond
         ((and (##fx= ws 0) (##fx>= prev 1))
          (void))
         ((##fx> (##fxand ws 2) 0)
          ;; A writer publishing bit 2 already installed rw.sync before fetch-ior.
          (let ((sync (struct-atomic-ref RWLock rw sync acquire)))
            (if sync
              (let ((mx (:- (##vector-ref (:- sync :vector) 0) :mutex))
                    (wcv (:- (##vector-ref (:- sync :vector) 2) :condvar))
                    (nstripes rw.nstripes))
                (with-internal-mutex-uninterruptible! mx
                  (let* ((total (%rwlock-sum-stripes cells nstripes (__memory-order-code sequentially-consistent)))
                         (wake-w? #f))
                    (cond
                     ((##fx< total 0)
                      ;; Only undo `+1` when writers-waiting > 0 (bit 2 keeps fast-path readers
                      ;; frozen). If writers-waiting drained before we acquired mx, defer to
                      ;; %rwlock-verify-unbalanced-unlock! which re-sets bit 2 before rescanning
                      ;; (Model 53: prevents false unbalanced unlock & phantom +1 reader deadlock).
                      (if (##fx> rw.writers-waiting 0)
                        (begin
                          (__atomic-fx-fetch-add! cells slot 1 (__memory-order-code relaxed))
                          (set! action 1))
                        (set! action 2)))
                     ((and (##fx= total 0) (##fx> rw.writers-waiting 0))
                      (set! wake-w? #t)))
                    (%mx-unlock! mx)
                    (when wake-w?
                      (%cv-signal! wcv)))))
              (when (##fx< (%rwlock-sum-stripes cells rw.nstripes (__memory-order-code sequentially-consistent)) 0)
                (set! action 2)))))
         (else
          (when (##fx< (%rwlock-sum-stripes cells rw.nstripes (__memory-order-code sequentially-consistent)) 0)
            (set! action 2))))))
    (cond
     ((fx= action 1)
      (raise-context-error rwlock-read-unlock! "rwlock is not read locked" rw))
     ((fx= action 2)
      (%rwlock-verify-unbalanced-unlock! rw slot)))
    (void)))

(def (%rwlock-write-lock-slow! (rw :- RWLock) held-box)
  (let* ((sync (%rwlock-ensure-sync! rw))
         (cells rw.cells)
         (nstripes rw.nstripes)
         (mx (:- (##vector-ref sync 0) :mutex))
         (rcv (:- (##vector-ref sync 1) :condvar))
         (wcv (:- (##vector-ref sync 2) :condvar))
         (registered? #f))
    (unwind-protect!
      (let loop ()
        (let ((acquired?
               (with-internal-mutex-cancellable! mx
                 (unless registered?
                   (set! rw.writers-waiting (##fx+ rw.writers-waiting 1))
                   (set! registered? #t)
                   (when (##fx= rw.writers-waiting 1)
                     ;; Publish writer-waiting bit (2) with SeqCst before observing reader stripes.
                     (__atomic-fx-fetch-ior! cells 0 2 (__memory-order-code sequentially-consistent))))
                 ;; Bit 0 of cells[0] is the single source of truth for writer ownership
                 ;; (bit 1 is held by our writers-waiting >= 1 so no fast-path writer can race).
                 (if (and (##fx= (##fxand (:- (__atomic-fx-load cells 0 (__memory-order-code sequentially-consistent)) :fixnum) 1) 0)
                          (##fx= (%rwlock-sum-stripes cells nstripes (__memory-order-code sequentially-consistent)) 0))
                   (begin
                     (set! rw.writers-waiting (##fx- rw.writers-waiting 1))
                     (set! registered? #f)
                     ;; Set writer-active (1) BEFORE clearing writer-waiting (2) so bits 0..1
                     ;; are never both 0 during handoff and no reader can sneak in.
                     (__atomic-fx-fetch-ior! cells 0 1 (__memory-order-code acquire-release))
                     (when (##fx= rw.writers-waiting 0)
                       (__atomic-fx-fetch-and! cells 0 -3 (__memory-order-code release)))
                     (struct-atomic-set! RWLock rw writer (##current-thread) release)
                     (when held-box (##vector-set! held-box 0 #t))
                     (%mx-unlock! mx)
                     #t)
                   (begin
                     (%cv-wait! mx wcv)
                     #f)))))
          (if acquired?
            (void)
            (loop))))
      (when registered?
        (with-internal-mutex-uninterruptible! mx
          (if registered?
            (begin
              (set! registered? #f)
              (set! rw.writers-waiting (##fx- rw.writers-waiting 1))
              ;; Forward wakeup if another writer is still queued and lock is free,
              ;; otherwise clear writer-waiting bit and broadcast queued readers.
              (let* ((wactive? (##fx> (##fxand (:- (__atomic-fx-load cells 0 (__memory-order-code sequentially-consistent)) :fixnum) 1) 0))
                     (wake
                      (cond
                       ((##fx= rw.writers-waiting 0)
                        (__atomic-fx-fetch-and! cells 0 -3 (__memory-order-code release))
                        (if (and (##not wactive?) (##fx> rw.readers-waiting 0)) 2 0))
                       ((and (##not wactive?)
                             (##fx= (%rwlock-sum-stripes cells nstripes (__memory-order-code sequentially-consistent)) 0))
                        1)
                       (else 0))))
                (%mx-unlock! mx)
                (cond
                 ((##fx= wake 1) (%cv-signal! wcv))
                 ((##fx= wake 2) (%cv-broadcast! rcv)))))
            (%mx-unlock! mx)))))))

;; Zero-___POLL, zero-mutex lock-free uncontended write-lock fast path:
;; Claims cells[0] 0 -> 1 via SeqCst CAS and verifies all reader stripes == 0.
;; If active readers exist, rolls back 1 -> 0 (or clears bit 0 under rw.mx if a
;; waiter concurrently published bit 1/2) without ever leaking bit 0.
(def (%rwlock-try-write-fast! (rw :- RWLock) held-box)
  (declare (not interrupts-enabled))
  (let ((cells rw.cells))
    (if (##fx= (:- (__atomic-fx-cas! cells 0 0 1 (__memory-order-code sequentially-consistent)) :fixnum) 0)
      (if (##fx= (%rwlock-sum-stripes cells rw.nstripes (__memory-order-code sequentially-consistent)) 0)
        (begin
          (struct-atomic-set! RWLock rw writer (##current-thread) release)
          (when held-box (##vector-set! held-box 0 #t))
          #t)
        (if (##fx= (:- (__atomic-fx-cas! cells 0 1 0 (__memory-order-code acquire-release)) :fixnum) 1)
          #f
          (let* ((sync (:- (struct-atomic-ref RWLock rw sync acquire) :vector))
                 (mx (:- (##vector-ref sync 0) :mutex))
                 (rcv (:- (##vector-ref sync 1) :condvar))
                 (wcv (:- (##vector-ref sync 2) :condvar)))
            (with-internal-mutex-uninterruptible! mx
              (__atomic-fx-fetch-and! cells 0 -2 (__memory-order-code release))
              (let ((wake
                     (cond
                      ((and (##fx> rw.writers-waiting 0)
                            (##fx= (%rwlock-sum-stripes cells rw.nstripes (__memory-order-code sequentially-consistent)) 0))
                       1)
                      ((and (##fx= rw.writers-waiting 0)
                            (##fx> rw.readers-waiting 0))
                       2)
                      (else 0))))
                (%mx-unlock! mx)
                (cond
                 ((##fx= wake 1) (%cv-signal! wcv))
                 ((##fx= wake 2) (%cv-broadcast! rcv)))))
            #f)))
      #f)))

(def (%rwlock-write-lock-inner! (rw :- RWLock) held-box)
  (unless (%rwlock-try-write-fast! rw held-box)
    (%rwlock-write-lock-slow! rw held-box)))

(def (rwlock-write-lock! (rw : RWLock))
  (%rwlock-write-lock-inner! rw #f))

(def (rwlock-write-unlock! (rw : RWLock))
  (let ((cells rw.cells)
        (err? #f))
    (let ()
      (declare (not interrupts-enabled))
      (if (##fx= (##fxand (:- (__atomic-fx-load cells 0 (__memory-order-code acquire)) :fixnum) 1) 1)
        (begin
          (struct-atomic-set! RWLock rw writer #f relaxed)
          (let ((prev (:- (__atomic-fx-cas! cells 0 1 0 (__memory-order-code acquire-release)) :fixnum)))
            (unless (##fx= prev 1)
              (if (##fx= (##fxand prev 1) 0)
                (set! err? #t)
                (let ((sync (struct-atomic-ref RWLock rw sync acquire)))
                  (if sync
                    (let* ((sv (:- sync :vector))
                           (mx (:- (##vector-ref sv 0) :mutex))
                           (rcv (:- (##vector-ref sv 1) :condvar))
                           (wcv (:- (##vector-ref sv 2) :condvar)))
                      (with-internal-mutex-uninterruptible! mx
                        (if (##fx= (##fxand (:- (__atomic-fx-load cells 0 (__memory-order-code acquire)) :fixnum) 1) 1)
                          (let ((wake
                                 (begin
                                   (struct-atomic-set! RWLock rw writer #f relaxed)
                                   (__atomic-fx-fetch-and! cells 0 -2 (__memory-order-code release))
                                   (cond
                                    ((##fx> rw.writers-waiting 0) 1)
                                    ((##fx> rw.readers-waiting 0) 2)
                                    (else 0)))))
                            (%mx-unlock! mx)
                            (cond
                             ((##fx= wake 1) (%cv-signal! wcv))
                             ((##fx= wake 2) (%cv-broadcast! rcv))))
                          (begin
                            (set! err? #t)
                            (%mx-unlock! mx)))))
                    (set! err? #t)))))))
        (set! err? #t)))
    (when err?
      (raise-context-error rwlock-write-unlock! "rwlock is not write locked" rw))
    (void)))

;; Pair only completed entry with exit; entry may itself release a read lock.
;; Guard body with SRFI-226 runtime continuation barrier so delimited captures
;; cannot escape or re-enter the critical section without balancing unlock.
;; Standard read/write/inverse-read scopes dispatch directly to atomic flag-box
;; helpers (`with-read-lock`, `with-write-lock`, `with-read-lock-released`) so
;; async `##thread-intr!` cannot leak locks, double-unlock, or corrupt stripes.
(defrules do-with-rwlock (rwlock-read-lock! rwlock-read-unlock! rwlock-write-lock! rwlock-write-unlock!)
  ((_ rw expr rwlock-read-lock! rwlock-read-unlock!)
   (with-read-lock rw (lambda () expr)))
  ((_ rw expr rwlock-write-lock! rwlock-write-unlock!)
   (with-write-lock rw (lambda () expr)))
  ((_ rw expr rwlock-read-unlock! rwlock-read-lock!)
   (with-read-lock-released rw (lambda () expr)))
  ((_ rw expr enter! exit!)
   (let ((__rw rw)
         (handler (current-exception-handler))
         (entered? #f))
     (with-exception-handler
      (lambda (e)
        (declare (not interrupts-enabled))
        (when entered?
          (set! entered? #f)
          (exit! __rw))
        (handler e)
        ;; if a non-abortive handler returns here the state is inconsistent -- we need to bail
        (##thread-end-with-uncaught-exception! e))
      (lambda ()
        (enter! __rw)
        (set! entered? #t)
        (let (result (__call-with-runtime-barrier (lambda () expr)))
          (when entered?
            (set! entered? #f)
            (exit! __rw))
          result))))))

(defrules do-with-read-lock ()
  ((_ rw expr)
   (with-read-lock rw (lambda () expr)))
  ((_ rw expr ~ type)
   (and (identifier? #'~)
        (member #'~ '(: :-) free-identifier=?))
   (~ (with-read-lock rw (lambda () expr))
      type)))

(defrules do-with-write-lock ()
  ((_ rw expr)
   (with-write-lock rw (lambda () expr)))
  ((_ rw expr ~ type)
   (and (identifier? #'~)
        (member #'~ '(: :-) free-identifier=?))
   (~ (with-write-lock rw (lambda () expr))
      type)))

;; Atomic non-interruptible check-and-unlock helpers for async-interrupt-safe
;; with-read-lock / with-write-lock (zero window between lock acquisition/release
;; and held-box flag update, and zero interrupt abort during contended wakeup/unlock).
(def (%rwlock-read-unlock-if-held! (rw :- RWLock) held-box)
  (let ((cells rw.cells)
        (mask rw.mask))
    (declare (not interrupts-enabled))
    (when (##vector-ref held-box 0)
      (##vector-set! held-box 0 #f)
      (let* ((slot (##fx+ 16 (##fxarithmetic-shift-left (##fxand (##current-processor-id) mask) 4)))
             (_ (__atomic-fx-fetch-sub! cells slot 1 (__memory-order-code sequentially-consistent)))
             (ws (:- (__atomic-fx-load cells 0 (__memory-order-code sequentially-consistent)) :fixnum)))
        (when (##fx> (##fxand ws 2) 0)
          (let* ((sync (:- (struct-atomic-ref RWLock rw sync acquire) :vector))
                 (mx (:- (##vector-ref sync 0) :mutex))
                 (wcv (:- (##vector-ref sync 2) :condvar))
                 (nstripes rw.nstripes))
            (with-internal-mutex-uninterruptible! mx
              (let ((wake-w? (and (##fx= (%rwlock-sum-stripes cells nstripes (__memory-order-code sequentially-consistent)) 0)
                                  (##fx> rw.writers-waiting 0))))
                (%mx-unlock! mx)
                (when wake-w?
                  (%cv-signal! wcv))))))))))

(def (%rwlock-write-unlock-if-held! (rw :- RWLock) held-box)
  (let ((cells rw.cells))
    (declare (not interrupts-enabled))
    (when (##vector-ref held-box 0)
      (struct-atomic-set! RWLock rw writer #f relaxed)
      ;; Lock-free fast-path unlock when no writers or readers are waiting.
      (if (##fx= (:- (__atomic-fx-cas! cells 0 1 0 (__memory-order-code acquire-release)) :fixnum) 1)
        (##vector-set! held-box 0 #f)
        (let* ((sync (:- (struct-atomic-ref RWLock rw sync acquire) :vector))
               (mx (:- (##vector-ref sync 0) :mutex))
               (rcv (:- (##vector-ref sync 1) :condvar))
               (wcv (:- (##vector-ref sync 2) :condvar)))
          (with-internal-mutex-uninterruptible! mx
            (let ((wake
                   (if (##vector-ref held-box 0)
                     (begin
                       ;; Clear held-box ONLY while holding mx alongside bit 0 = 0
                       ;; so an async interrupt during contended mx wait can never lose unlock.
                       (##vector-set! held-box 0 #f)
                       (if (##fx= (##fxand (:- (__atomic-fx-load cells 0 (__memory-order-code acquire)) :fixnum) 1) 1)
                         (begin
                           (struct-atomic-set! RWLock rw writer #f relaxed)
                           (__atomic-fx-fetch-and! cells 0 -2 (__memory-order-code release))
                           (cond
                            ((##fx> rw.writers-waiting 0) 1)
                            ((##fx> rw.readers-waiting 0) 2)
                            (else 0)))
                         0))
                     0)))
              (%mx-unlock! mx)
              (cond
               ((##fx= wake 1) (%cv-signal! wcv))
               ((##fx= wake 2) (%cv-broadcast! rcv))))))))))

(def (with-read-lock (rw : RWLock) (proc : :procedure))
  (let ((handler (current-exception-handler))
        (held-box (vector #f)))
    (with-exception-handler
     (lambda (e)
       (declare (not interrupts-enabled))
       (%rwlock-read-unlock-if-held! rw held-box)
       (handler e)
       ;; if a non-abortive handler returns here the state is inconsistent -- we need to bail
       (##thread-end-with-uncaught-exception! e))
     (lambda ()
       (%rwlock-read-lock-inner! rw held-box)
       (let (result (__call-with-runtime-barrier proc))
         (%rwlock-read-unlock-if-held! rw held-box)
         result)))))

(def (with-write-lock (rw : RWLock) (proc : :procedure))
  (let ((handler (current-exception-handler))
        (held-box (vector #f)))
    (with-exception-handler
     (lambda (e)
       (declare (not interrupts-enabled))
       (%rwlock-write-unlock-if-held! rw held-box)
       (handler e)
       ;; if a non-abortive handler returns here the state is inconsistent -- we need to bail
       (##thread-end-with-uncaught-exception! e))
     (lambda ()
       (%rwlock-write-lock-inner! rw held-box)
       (let (result (__call-with-runtime-barrier proc))
         (%rwlock-write-unlock-if-held! rw held-box)
         result)))))

(def (%rwlock-read-release-into! (rw :- RWLock) rel-box)
  (let ((cells rw.cells)
        (mask rw.mask))
    (declare (not interrupts-enabled))
    (##vector-set! rel-box 0 #t)
    (let* ((slot (##fx+ 16 (##fxarithmetic-shift-left (##fxand (##current-processor-id) mask) 4)))
           (_ (__atomic-fx-fetch-sub! cells slot 1 (__memory-order-code sequentially-consistent)))
           (ws (:- (__atomic-fx-load cells 0 (__memory-order-code sequentially-consistent)) :fixnum)))
      (when (##fx> (##fxand ws 2) 0)
        (let* ((sync (:- (struct-atomic-ref RWLock rw sync acquire) :vector))
               (mx (:- (##vector-ref sync 0) :mutex))
               (wcv (:- (##vector-ref sync 2) :condvar))
               (nstripes rw.nstripes))
          (with-internal-mutex-uninterruptible! mx
            (let ((wake-w? (and (##fx= (%rwlock-sum-stripes cells nstripes (__memory-order-code sequentially-consistent)) 0)
                                (##fx> rw.writers-waiting 0))))
              (%mx-unlock! mx)
              (when wake-w?
                (%cv-signal! wcv)))))))))

(def (%rwlock-read-reacquire-slow! (rw :- RWLock) rel-box init-rc reraise?)
  (let ((has-err? #f)
        (err-val #f)
        (need-wake? (##fx= init-rc 1)))
    (let loop ()
      (when (##vector-ref rel-box 0)
        (##continuation-capture
         (lambda (cont)
           (##with-exception-handler
            (lambda (e)
              (declare (not interrupts-enabled))
              (unless has-err?
                (set! has-err? #t)
                (set! err-val e))
              (##continuation-return cont #f))
            (lambda ()
              (when need-wake?
                (let ()
                  (declare (not interrupts-enabled))
                  (set! need-wake? #f)
                  (%rwlock-maybe-wake-writer! rw)))
              (when (##vector-ref rel-box 0)
                (%rwlock-read-lock-slow! rw rel-box #f))))))
        (when (##vector-ref rel-box 0)
          (loop))))
    (when (and reraise? has-err?)
      (raise err-val))))

(def (%rwlock-read-reacquire-if-released! (rw :- RWLock) rel-box reraise?)
  ;; Keep fast-path rollback + writer wake continuously uninterruptible (Model 53),
  ;; matching %rwlock-read-lock-inner! so async interrupts never strand a waiting writer.
  (let ((fast-state
         (let ()
           (declare (not interrupts-enabled))
           (if (##not (##vector-ref rel-box 0))
             0
             (let ((rc (:- (%rwlock-try-read-fast! rw.cells rw.mask rel-box #f) :fixnum)))
               (cond
                ((##fx= rc 0) 0)
                ((##fx= rc 1)
                 (%rwlock-maybe-wake-writer! rw)
                 2)
                (else 2)))))))
    (unless (##fx= (:- fast-state :fixnum) 0)
      (%rwlock-read-reacquire-slow! rw rel-box fast-state reraise?))))

;; Async-interrupt-safe inverse read scope (temporarily relinquishes a held read lock
;; while executing `proc`, e.g. blocking on socket I/O so another thread can close the
;; socket, then restores the read lock on both normal return and exception unwind with
;; zero double-unlock or double-reacquire windows).
(def (with-read-lock-released (rw : RWLock) (proc : :procedure))
  (let ((handler (current-exception-handler))
        (rel-box (vector #f)))
    (with-exception-handler
     (lambda (e)
       (declare (not interrupts-enabled))
       (%rwlock-read-reacquire-if-released! rw rel-box #f)
       (handler e)
       ;; if a non-abortive handler returns here the state is inconsistent -- we need to bail
       (##thread-end-with-uncaught-exception! e))
     (lambda ()
       (%rwlock-read-release-into! rw rel-box)
       (let (result (__call-with-runtime-barrier proc))
         (%rwlock-read-reacquire-if-released! rw rel-box #t)
         result)))))

;; methods for the Locker interface
(implement Locker RWLock
  (read-lock!    __rwlock-read-lock!)
  (read-unlock!  __rwlock-read-unlock!)
  (write-lock!   __rwlock-write-lock!)
  (write-unlock! __rwlock-write-unlock!))

;; Scoped async-interrupt-safe Locker hooks used by locked-hash-table to bypass
;; dynamic-wind overhead and close contended-before-thunk lock leak windows.
(bind-method! RWLock::t 'Locker::with-read-lock __with-read-lock)
(bind-method! RWLock::t 'Locker::with-write-lock __with-write-lock)
