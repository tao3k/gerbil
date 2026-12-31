;;; -*- Gerbil -*-
;;; © vyzo
;;; buffered channels (Vyukov lock-free bounded MPMC ring + packed tail + Dekker
;;; SeqCst lazy waiter parking + overflow FIFO handoff; unbounded mutex fallback)
(import :std/error
        :std/interface
        :std/time/timeout
        :std/struct/queue
        :std/iter/interface
        ./atomic
        ./mutex-guard)
(export ChannelOf
        Channel
        Channel?
        (rename: make-Channel make-channel)
        channel-put
        channel-try-put
        channel-sync
        channel-sync*
        channel-get
        channel-try-get
        channel-close
        channel-closed?)

;;; Packed 61-bit `tail` layout (64-bit fixnum, bounded Vyukov ring mode):
;;;   bit 0 (`1`)    : CLOSED_BIT   (set atomically by channel-close under mx)
;;;   bit 1 (`2`)    : OVERFLOW_BIT (set under mx by channel-sync when ring full;
;;;                                  cleared under mx when overflow queue drains)
;;;   bits [2..60]   : monotonic producer ticket `pos = tail >>> 2` (step = 4)
;;;
;;; Formally verified in verification/gambit-smp-formal/gerbil/smp-sync-and-caches/
;;; (VyukovChannelRefutation.lean, vyukov_channel_game.qnt, vyukov_channel_pso.c).

(def %CHAN-CLOSED-BIT   1)
(def %CHAN-OVERFLOW-BIT 2)
(def %CHAN-FLAG-MASK    3)
(def %CHAN-POS-SHIFT    2)
(def %CHAN-POS-STEP     4)
(def %CHAN-MAX-RING-CAP 65536)
(def %CHAN-RING-SUPPORTED? (fixnum? #x100000000))

;; Private unforgeable sentinels (never collide with user values including #f/#!eof)
(def %CHAN-EMPTY  (vector 'chan-empty))
(def %CHAN-FULL   (vector 'chan-full))
(def %CHAN-CLOSED (vector 'chan-closed))

(definline (%power-of-two? (n :- :fixnum))
  (and (fx> n 0) (fx= (fxand n (fx- n 1)) 0)))

;; For power-of-two rings with cap >= 32, stride physical index by 17
;; (gcd(17, 2^k) = 1 => exact bijection on 0..cap-1). Consecutive tickets land
;; 17 vector slots (= 136 bytes > 128B Apple Silicon cache line) apart in both
;; `slots` and `seqs`, eliminating adjacent-ticket false sharing at zero memory cost.
(definline (%ring-idx (cap :- :fixnum) (mask :- :fixnum) (pos :- :fixnum))
  (if (fx>= mask 31)
    (fxand (fx* pos 17) mask)
    (if (fx>= mask 0)
      (fxand pos mask)
      (fxremainder pos cap))))

(definline (%chan-backoff (spins :- :fixnum))
  (let ((n (if (fx< spins 6) (fxarithmetic-shift-left 1 spins) 64)))
    (let lp ((k n))
      (when (fx> k 0)
        (atomic-pause!)
        (lp (fx- k 1))))))

(deftemplate {T} ChannelOf
  (struct ()
    ;; Private storage: `q` serves both unbounded channels and rare `channel-sync`
    ;; overflow items on bounded channels (protected by `mx`). Sending validates
    ;; the element contract before locking or publishing.
    ((q            :- Queue)
     (mx           :- :mutex)
     (cv           :- :condvar)
     (send-cv      :- :condvar)
     (limit        :- (Maybe :fixnum))
     (closed       :- AtomicFxBox)
     ;; Lock-free bounded Vyukov ring fields (active iff cap > 0)
     (cap          :- :fixnum)
     (mask         :- :fixnum)
     (slots        :- (Maybe :vector))
     (seqs         :- (Maybe :vector))
     (head         :- (Maybe AtomicFxBox))
     (tail         :- (Maybe AtomicFxBox))
     (send-waiters :- (Maybe AtomicFxBox))
     (recv-waiters :- (Maybe AtomicFxBox)))
    constructor: :init!
    final: #t))

(definstance Channel (ChannelOf :t))

(defmethod {:init! ChannelOf::template}
  (lambda (self (limit :? :fixnum := #f))
    (set! self.q (Queue))
    (set! self.mx (make-mutex 'channel))
    (set! self.cv (make-condition-variable 'channel-recv))
    (set! self.send-cv (make-condition-variable 'channel-send))
    (set! self.limit limit)
    (set! self.closed (make-atomic-fxbox 0))
    (if (and %CHAN-RING-SUPPORTED?
             limit
             (fx>= limit 2)
             (fx<= limit %CHAN-MAX-RING-CAP))
      (let* ((cap limit)
             (mask (if (%power-of-two? cap) (fx- cap 1) -1))
             (slots (make-vector cap #f))
             (seqs (make-vector cap #f)))
        (let lp ((pos 0))
          (when (fx< pos cap)
            (##vector-set! seqs (%ring-idx cap mask pos) (make-atomic-fxbox pos))
            (lp (fx+ pos 1))))
        (set! self.cap cap)
        (set! self.mask mask)
        (set! self.slots slots)
        (set! self.seqs seqs)
        (set! self.head (make-padded-atomic-fxbox 0))
        (set! self.tail (make-padded-atomic-fxbox 0))
        (set! self.send-waiters (make-padded-atomic-fxbox 0))
        (set! self.recv-waiters (make-padded-atomic-fxbox 0)))
      (begin
        (set! self.cap 0)
        (set! self.mask -1)
        (set! self.slots #f)
        (set! self.seqs #f)
        (set! self.head #f)
        (set! self.tail #f)
        (set! self.send-waiters #f)
        (set! self.recv-waiters #f)))))

(definline (%channel-eof? (ch :- ChannelOf::template))
  (if (fx> ch.cap 0)
    (not (fx= (fxand (atomic-fxbox-ref (:- ch.tail AtomicFxBox) 'acquire)
                     %CHAN-CLOSED-BIT)
              0))
    (not (fx= (atomic-fxbox-ref ch.closed 'acquire) 0))))

;;; Non-interruptible 3-instruction Vyukov producer claim + slot store + seq publish.
;;; Async interrupts cannot strike between tail-CAS and seq-store.
(def (%ring-claim-and-publish! (tail :- AtomicFxBox) (raw :- :fixnum)
                               (seq-box :- AtomicFxBox) (pos :- :fixnum)
                               (slots :- :vector) (idx :- :fixnum)
                               val)
  (declare (not interrupts-enabled))
  (let ((prev (atomic-fxbox-compare-and-swap!
               tail raw (fx+ raw %CHAN-POS-STEP) 'acquire-release)))
    (if (fx= prev raw)
      (begin
        (##vector-set! slots idx val)
        (atomic-fxbox-set! seq-box (fx+ pos 1) 'sequentially-consistent)
        #t)
      #f)))

;;; Non-interruptible 4-instruction Vyukov consumer claim + load + slot clear + seq publish.
;;; Clears `slots[idx]` to `#f` immediately for zero GC retention.
(def (%ring-claim-and-consume! (head :- AtomicFxBox) (pos :- :fixnum)
                               (seq-box :- AtomicFxBox) (cap :- :fixnum)
                               (slots :- :vector) (idx :- :fixnum))
  (declare (not interrupts-enabled))
  (let ((prev (atomic-fxbox-compare-and-swap!
               head pos (fx+ pos 1) 'acquire-release)))
    (if (fx= prev pos)
      (let ((val (##vector-ref slots idx)))
        (##vector-set! slots idx #f)
        (atomic-fxbox-set! seq-box (fx+ pos cap) 'sequentially-consistent)
        val)
      %CHAN-EMPTY)))

;;; Lock-free bounded ring try-put core (never acquires `ch.mx`).
;;; Returns `#t` on success, `%CHAN-FULL` if full or overflow active, `%CHAN-CLOSED` if closed.
(def (%ring-try-put-raw! (ch :- ChannelOf::template) val)
  (let ((cap ch.cap)
        (mask ch.mask)
        (slots (:- ch.slots :vector))
        (seqs (:- ch.seqs :vector))
        (tail (:- ch.tail AtomicFxBox)))
    (let loop ((spins 0))
      (let ((raw (atomic-fxbox-ref tail 'acquire)))
        (cond
         ((not (fx= (fxand raw %CHAN-CLOSED-BIT) 0))
          %CHAN-CLOSED)
         ((not (fx= (fxand raw %CHAN-OVERFLOW-BIT) 0))
          %CHAN-FULL)
         (else
          (let* ((pos (fxarithmetic-shift-right raw %CHAN-POS-SHIFT))
                 (idx (%ring-idx cap mask pos))
                 (seq-box (:- (##vector-ref seqs idx) AtomicFxBox))
                 (seq (atomic-fxbox-ref seq-box 'acquire))
                 (diff (fx- seq pos)))
            (cond
             ((fx= diff 0)
              (if (%ring-claim-and-publish! tail raw seq-box pos slots idx val)
                #t
                (begin
                  (%chan-backoff spins)
                  (loop (fx+ spins 1)))))
             ((fx< diff 0)
              %CHAN-FULL)
             (else
              (%chan-backoff spins)
              (loop (fx+ spins 1)))))))))))

;;; Fast-path bounded ring try-put (caller does NOT hold `ch.mx`).
(def (%ring-try-put! (ch :- ChannelOf::template) val)
  (let ((r (%ring-try-put-raw! ch val)))
    (when (and (eq? r #t)
               (fx> (atomic-fxbox-ref (:- ch.recv-waiters AtomicFxBox) 'sequentially-consistent) 0))
      ;; SeqCst Dekker wake (pairs with SeqCst seq-store in %ring-claim-and-publish!)
      (with-deferred-mutex ch.mx
        (%cv-broadcast! ch.cv)))
    r))

;;; Lock-free bounded ring try-get core (never acquires `ch.mx`).
;;; Returns dequeued element or `%CHAN-EMPTY` if ring currently has no ready item.
(def (%ring-try-get-raw! (ch :- ChannelOf::template))
  (let ((cap ch.cap)
        (mask ch.mask)
        (slots (:- ch.slots :vector))
        (seqs (:- ch.seqs :vector))
        (head (:- ch.head AtomicFxBox))
        (tail (:- ch.tail AtomicFxBox)))
    (let loop ((spins 0))
      (let* ((pos (atomic-fxbox-ref head 'acquire))
             (idx (%ring-idx cap mask pos))
             (seq-box (:- (##vector-ref seqs idx) AtomicFxBox))
             (seq (atomic-fxbox-ref seq-box 'acquire))
             (diff (fx- seq (fx+ pos 1))))
        (cond
         ((fx= diff 0)
          (let ((val (%ring-claim-and-consume! head pos seq-box cap slots idx)))
            (if (not (eq? val %CHAN-EMPTY))
              val
              (begin
                (%chan-backoff spins)
                (loop (fx+ spins 1))))))
         ((fx< diff 0)
          ;; Check if an in-flight non-interruptible producer already claimed `pos`.
          (let ((tpos (fxarithmetic-shift-right (atomic-fxbox-ref tail 'acquire) %CHAN-POS-SHIFT)))
            (if (and (fx< pos tpos) (fx< spins 64))
              (begin
                (atomic-pause!)
                (loop (fx+ spins 1)))
              %CHAN-EMPTY)))
         (else
          (%chan-backoff spins)
          (loop (fx+ spins 1))))))))

;;; Fast-path bounded ring try-get (caller does NOT hold `ch.mx`).
(def (%ring-try-get! (ch :- ChannelOf::template))
  (let ((val (%ring-try-get-raw! ch)))
    (when (and (not (eq? val %CHAN-EMPTY))
               (fx> (atomic-fxbox-ref (:- ch.send-waiters AtomicFxBox) 'sequentially-consistent) 0)
               (fx= (fxand (atomic-fxbox-ref (:- ch.tail AtomicFxBox) 'acquire) %CHAN-OVERFLOW-BIT) 0))
      (with-deferred-mutex ch.mx
        (%cv-broadcast! ch.send-cv)))
    val))

;;; Called with `ch.mx` held when ring returned `%CHAN-EMPTY` in bounded ring mode.
;;; Drains any remaining pre-close/pre-overflow ring items, then drains `ch.q`
;;; (clearing OVERFLOW_BIT when `ch.q` empties), or returns `#!eof` / `%CHAN-EMPTY`.
(def (%ring-drain-locked! (ch :- ChannelOf::template))
  (let ((head (:- ch.head AtomicFxBox))
        (tail (:- ch.tail AtomicFxBox))
        (send-waiters (:- ch.send-waiters AtomicFxBox)))
    (let loop ()
      (let ((v (%ring-try-get-raw! ch)))
        (if (not (eq? v %CHAN-EMPTY))
          (begin
            (when (and (fx> (atomic-fxbox-ref send-waiters 'sequentially-consistent) 0)
                       (fx= (fxand (atomic-fxbox-ref tail 'acquire) %CHAN-OVERFLOW-BIT) 0))
              (%cv-broadcast! ch.send-cv))
            v)
          (let* ((raw (atomic-fxbox-ref tail 'sequentially-consistent))
                 (tpos (fxarithmetic-shift-right raw %CHAN-POS-SHIFT))
                 (hpos (atomic-fxbox-ref head 'sequentially-consistent)))
            (cond
             ((fx< hpos tpos)
              ;; Producer won tail-CAS inside non-interruptible section; let it publish.
              (atomic-pause!)
              (loop))
             ((non-empty-queue? ch.q)
              (let ((next (dequeue! ch.q)))
                (when (queue-empty? ch.q)
                  (atomic-fxbox-and/fetch! tail (fxnot %CHAN-OVERFLOW-BIT) 'sequentially-consistent)
                  (when (fx> (atomic-fxbox-ref send-waiters 'sequentially-consistent) 0)
                    (%cv-broadcast! ch.send-cv)))
                next))
             ((not (fx= (fxand raw %CHAN-CLOSED-BIT) 0))
              #!eof)
             (else
              %CHAN-EMPTY))))))))

(def (%chan-waiter-reg! (wbox :- AtomicFxBox) (reg-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (atomic-fxbox+/fetch! wbox 1 'sequentially-consistent)
  (##vector-set! reg-box 0 #t)
  (void))

(def (%chan-waiter-unreg! (wbox :- AtomicFxBox) (reg-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (when (##vector-ref reg-box 0)
    (##vector-set! reg-box 0 #f)
    (atomic-fxbox-/fetch! wbox 1 'sequentially-consistent))
  (void))

(def {T} (channel-put (ch  : (ChannelOf T))
                      (val : T)
                      (timeo #f))
  (if (fx> ch.cap 0)
    (let ((r (%ring-try-put! ch val)))
      (cond
       ((eq? r #t) #t)
       ((eq? r %CHAN-CLOSED)
        (raise-io-closed channel-put "channel is closed" ch))
       (else
        (let ((timeo (timeout->abs-timeout timeo value: seconds->time))
              (send-waiters (:- ch.send-waiters AtomicFxBox))
              (recv-waiters (:- ch.recv-waiters AtomicFxBox))
              (reg-box (##vector #f)))
          (%with-idempotent-cleanup
            (lambda ()
              (with-owned-mutex-wait ch.mx
                (%chan-waiter-reg! send-waiters reg-box)
                (let loop ()
                  (let ((r2 (%ring-try-put-raw! ch val)))
                    (cond
                     ((eq? r2 #t)
                      (when (fx> (atomic-fxbox-ref recv-waiters 'sequentially-consistent) 0)
                        (%cv-broadcast! ch.cv))
                      #t)
                     ((eq? r2 %CHAN-CLOSED)
                      (raise-io-closed channel-put "channel is closed" ch))
                     ((%cv-wait-relock! ch.mx ch.send-cv timeo)
                      (loop))
                     (else #f))))))
            (lambda ()
              (%chan-waiter-unreg! send-waiters reg-box)))))))
    ;; Unbounded / large-limit mutex fallback
    (let (timeo (timeout->abs-timeout timeo value: seconds->time))
      (with-owned-mutex-wait ch.mx
        (let loop ()
          (cond
           ((%channel-eof? ch)
            (raise-io-closed channel-put "channel is closed" ch))
           ((let (limit ch.limit)
              (if limit (fx< ch.q.length limit) #t))
            (enqueue! ch.q val)
            (when (fx= ch.q.length 1)
              (%cv-broadcast! ch.cv))
            #t)
           ((%cv-wait-relock! ch.mx ch.send-cv timeo)
            (loop))
           (else #f)))))))

(def {T} (channel-try-put (ch  : (ChannelOf T))
                          (val : T))
  (if (fx> ch.cap 0)
    (let ((r (%ring-try-put! ch val)))
      (cond
       ((eq? r #t) #t)
       ((eq? r %CHAN-CLOSED)
        (raise-io-closed channel-try-put "channel is closed" ch))
       (else #f)))
    (with-owned-mutex-wait ch.mx
      (cond
       ((%channel-eof? ch)
        (raise-io-closed channel-try-put "channel is closed" ch))
       ((let (limit ch.limit)
          (if limit (fx< ch.q.length limit) #t))
        (enqueue! ch.q val)
        (when (fx= ch.q.length 1)
          (%cv-broadcast! ch.cv))
        #t)
       (else #f)))))

(def {T} (channel-sync (ch  : (ChannelOf T))
                       (val : T))
  (if (fx> ch.cap 0)
    (let ((r (%ring-try-put! ch val)))
      (cond
       ((eq? r #t) (void))
       ((eq? r %CHAN-CLOSED)
        (raise-io-closed channel-sync "channel is closed" ch))
       (else
        (let ((tail (:- ch.tail AtomicFxBox)))
          (with-owned-mutex-wait ch.mx
            (when (not (fx= (fxand (atomic-fxbox-ref tail 'sequentially-consistent)
                                   %CHAN-CLOSED-BIT)
                            0))
              (raise-io-closed channel-sync "channel is closed" ch))
            (atomic-fxbox-ior/fetch! tail %CHAN-OVERFLOW-BIT 'sequentially-consistent)
            (enqueue! ch.q val)
            (%cv-broadcast! ch.cv))))))
    (with-owned-mutex-wait ch.mx
      (cond
       ((%channel-eof? ch)
        (raise-io-closed channel-sync "channel is closed" ch))
       (else
        (enqueue! ch.q val)
        (%cv-broadcast! ch.cv))))))

(def {T} (channel-sync* (ch : (ChannelOf T)) . vals)
  (let* ((check (if (Channel? ch) identity (template-input-check ch (ChannelOf T) 0)))
         (vals (if (eq? check identity) vals (map check vals))))
    (if (fx> ch.cap 0)
      (let ((tail (:- ch.tail AtomicFxBox)))
        (with-owned-mutex-wait ch.mx
          (when (not (fx= (fxand (atomic-fxbox-ref tail 'sequentially-consistent)
                                 %CHAN-CLOSED-BIT)
                          0))
            (raise-io-closed channel-sync* "channel is closed" ch))
          (unless (null? vals)
            (atomic-fxbox-ior/fetch! tail %CHAN-OVERFLOW-BIT 'sequentially-consistent)
            (for-each (cut enqueue! ch.q <>) vals)
            (%cv-broadcast! ch.cv))))
      (with-owned-mutex-wait ch.mx
        (cond
         ((%channel-eof? ch)
          (raise-io-closed channel-sync* "channel is closed" ch))
         (else
          (unless (null? vals)
            (for-each (cut enqueue! ch.q <>) vals)
            (%cv-broadcast! ch.cv))))))))

;; Called with `ch.mx` held and a nonempty queue (mutex fallback mode).
(definline (%dequeue-locked! (ch :- ChannelOf::template))
  (let* ((limit ch.limit)
         (full? (and limit (fx= ch.q.length limit)))
         (next (dequeue! ch.q)))
    (when full?
      (%cv-broadcast! ch.send-cv))
    next))

(def* {T D} channel-get
  (((ch : (ChannelOf T)))
   => (:- (U T :eof))
   (channel-get ch #f #!eof))
  (((ch : (ChannelOf T)) timeo)
   => (:- (U T :eof :false))
   (channel-get ch timeo #f))
  (((ch : (ChannelOf T))
    timeo
    (default : D))
   => (:- (U T :eof D))
   (if (fx> ch.cap 0)
     (let ((v (%ring-try-get! ch)))
       (if (not (eq? v %CHAN-EMPTY))
         v
         (let ((timeo (timeout->abs-timeout timeo value: seconds->time))
               (recv-waiters (:- ch.recv-waiters AtomicFxBox))
               (reg-box (##vector #f)))
           (%with-idempotent-cleanup
             (lambda ()
               (with-owned-mutex-wait ch.mx
                 (%chan-waiter-reg! recv-waiters reg-box)
                 (let loop ()
                   (let ((v2 (%ring-drain-locked! ch)))
                     (cond
                      ((not (eq? v2 %CHAN-EMPTY)) v2)
                      ((%cv-wait-relock! ch.mx ch.cv timeo)
                       (loop))
                      (else default))))))
             (lambda ()
               (%chan-waiter-unreg! recv-waiters reg-box))))))
     (let (timeo (timeout->abs-timeout timeo value: seconds->time))
       (with-owned-mutex-wait ch.mx
         (let loop ()
           (cond
            ((non-empty-queue? ch.q)
             (%dequeue-locked! ch))
            ((%channel-eof? ch)
             #!eof)
            ((%cv-wait-relock! ch.mx ch.cv timeo)
             (loop))
            (else default))))))))

(def* {T D} channel-try-get
  (((ch : (ChannelOf T)))
   => (:- (U T :eof :false))
   (channel-try-get ch #f))
  (((ch      : (ChannelOf T))
    (default : D))
   => (:- (U T :eof D))
   (if (fx> ch.cap 0)
     (let ((v (%ring-try-get! ch)))
       (if (not (eq? v %CHAN-EMPTY))
         v
         (let ((raw (atomic-fxbox-ref (:- ch.tail AtomicFxBox) 'acquire)))
           (if (fx= (fxand raw %CHAN-FLAG-MASK) 0)
             default
             (with-owned-mutex-wait ch.mx
               (let ((v2 (%ring-drain-locked! ch)))
                 (if (eq? v2 %CHAN-EMPTY) default v2)))))))
     (with-owned-mutex-wait ch.mx
       (if (non-empty-queue? ch.q)
         (%dequeue-locked! ch)
         (if (%channel-eof? ch) #!eof default))))))

(def {T} (channel-close (ch : (ChannelOf T)))
  => :void
  (unless (%channel-eof? ch)
    (with-deferred-mutex ch.mx
      (when (fx> ch.cap 0)
        (atomic-fxbox-ior/fetch! (:- ch.tail AtomicFxBox)
                                 %CHAN-CLOSED-BIT
                                 'sequentially-consistent))
      (atomic-fxbox-set! ch.closed 1 'release)
      (%cv-broadcast! ch.cv)
      (%cv-broadcast! ch.send-cv)))
  (void))

(def {T} (channel-closed? (ch : (ChannelOf T)))
  => :boolean
  (%channel-eof? ch))

(implement Iterator ChannelOf::template
  (next!
   (lambda (self)
     (channel-get self #f #!eof))))
