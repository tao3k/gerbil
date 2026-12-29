;;; -*- Gerbil -*-
;;; © vyzo
;;; buffered channels (SRFI-230 atomic closed-state + owned-mutex SMP hardening)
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

(deftemplate {T} ChannelOf
  (struct ()
    ;; The queue is private storage. Sending checks the channel's element
    ;; contract before locking, including every value in a batch.
    ((q      :- Queue)
     (mx     :- :mutex)
     (cv     :- :condvar)
     (limit  :- (Maybe :fixnum))
     (closed :- AtomicFxBox))
    constructor: :init!
    final: #t))

(definstance Channel (ChannelOf :t))

(defmethod {:init! ChannelOf::template}
  (lambda (self (limit :? :fixnum := #f))
    (set! self.q (Queue))
    (set! self.mx (make-mutex 'channel))
    (set! self.cv (make-condition-variable 'channel))
    (set! self.limit limit)
    (set! self.closed (make-atomic-fxbox 0))))

(definline (%channel-eof? (ch :- ChannelOf::template))
  (not (fx= (atomic-fxbox-ref ch.closed 'acquire) 0)))

(def {T} (channel-put (ch  : (ChannelOf T))
                      (val : T)
                      (timeo #f))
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
         ((%cv-wait-relock! ch.mx ch.cv timeo)
          (loop))
         (else #f))))))

(def {T} (channel-try-put (ch  : (ChannelOf T))
                          (val : T))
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
     (else #f))))

(def {T} (channel-sync (ch  : (ChannelOf T))
                       (val : T))
  (with-owned-mutex-wait ch.mx
    (cond
     ((%channel-eof? ch)
      (raise-io-closed channel-sync "channel is closed" ch))
     (else
      (enqueue! ch.q val)
      (%cv-broadcast! ch.cv)))))

(def {T} (channel-sync* (ch : (ChannelOf T)) . vals)
  (let* ((check (if (Channel? ch) identity (template-input-check ch (ChannelOf T) 0)))
         (vals (if (eq? check identity) vals (map check vals))))
    (with-owned-mutex-wait ch.mx
      (cond
       ((%channel-eof? ch)
        (raise-io-closed channel-sync* "channel is closed" ch))
       (else
        (unless (null? vals)
          (for-each (cut enqueue! ch.q <>) vals)
          (%cv-broadcast! ch.cv)))))))

;; Called with `ch.mx` held and a nonempty queue. A writer can make progress
;; when this read takes a full queue below its limit.
(definline (%dequeue-locked! (ch :- ChannelOf::template))
  (let* ((limit ch.limit)
         (full? (and limit (fx= ch.q.length limit)))
         (next (dequeue! ch.q)))
    (when full?
      (%cv-broadcast! ch.cv))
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
          (else default)))))))

(def* {T D} channel-try-get
  (((ch : (ChannelOf T)))
   => (:- (U T :eof :false))
   (channel-try-get ch #f))
  (((ch      : (ChannelOf T))
    (default : D))
   => (:- (U T :eof D))
   (with-owned-mutex-wait ch.mx
     (if (non-empty-queue? ch.q)
       (%dequeue-locked! ch)
       (if (%channel-eof? ch) #!eof default)))))

(def {T} (channel-close (ch : (ChannelOf T)))
  => :void
  (unless (%channel-eof? ch)
    (with-deferred-mutex ch.mx
      (atomic-fxbox-set! ch.closed 1 'release)
      (%cv-broadcast! ch.cv)))
  (void))

(def {T} (channel-closed? (ch : (ChannelOf T)))
  => :boolean
  (%channel-eof? ch))

(implement Iterator ChannelOf::template
  (next!
   (lambda (self)
     (channel-get self #f #!eof))))
