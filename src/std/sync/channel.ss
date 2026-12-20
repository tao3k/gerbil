;;; -*- Gerbil -*-
;;; © vyzo
;;; buffered channels
(import :std/error
        :std/interface
        :std/time/timeout
        :std/struct/queue
        :std/iter/interface)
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
    ((q     :- Queue)
     (mx    :- :mutex)
     (cv    :- :condvar)
     (limit :- (Maybe :fixnum))
     (eof   :- :boolean))
    constructor: :init!
    final: #t))

(definstance Channel (ChannelOf :t))

(defmethod {:init! ChannelOf::template}
  (lambda (self (limit :? :fixnum := #f))
    (set! self.q (Queue))
    (set! self.mx (make-mutex 'channel))
    (set! self.cv (make-condition-variable 'channel))
    (set! self.limit limit)))

(def {T} (channel-put (ch  : (ChannelOf T))
                      (val : T)
                      (timeo #f))
  ;; mutex-unlock! reads a real number as seconds from now, so the deadline is a time.
  (let (timeo (timeout->abs-timeout timeo value: seconds->time))
    (let loop ()
      (mutex-lock! ch.mx)
      (cond
       (ch.eof
        (mutex-unlock! ch.mx)
        (raise-io-closed channel-put "channel is closed" ch))
       ((let (limit ch.limit)
          (if limit (< ch.q.length limit) #t))
        (enqueue! ch.q val)
        (when (= ch.q.length 1)
          (condition-variable-broadcast! ch.cv)) ; unblock readers
        (mutex-unlock! ch.mx)
        #t)
       (else
        (if (mutex-unlock! ch.mx ch.cv timeo)
          (loop)
          #f))))))

(def {T} (channel-try-put (ch  : (ChannelOf T))
                          (val : T))
  (mutex-lock! ch.mx)
  (cond
   (ch.eof
    (mutex-unlock! ch.mx)
    (raise-io-closed channel-try-put "channel is closed" ch))
   ((let (limit ch.limit)
      (if limit (< ch.q.length limit) #t))
    (enqueue! ch.q val)
    (when (= ch.q.length 1)
      (condition-variable-broadcast! ch.cv)) ; unblock readers
    (mutex-unlock! ch.mx)
    #t)
   (else
    (mutex-unlock! ch.mx)
    #f)))

(def {T} (channel-sync (ch  : (ChannelOf T))
                       (val : T))
  (mutex-lock! ch.mx)
  (cond
   (ch.eof
    (mutex-unlock! ch.mx)
    (raise-io-closed channel-sync "channel is closed" ch))
   (else
    (enqueue! ch.q val)
    (condition-variable-broadcast! ch.cv)
    (mutex-unlock! ch.mx))))

(def {T} (channel-sync* (ch : (ChannelOf T)) . vals)
  (let* ((check (if (Channel? ch) identity (template-input-check ch (ChannelOf T) 0)))
         (vals (if (eq? check identity) vals (map check vals))))
    (mutex-lock! ch.mx)
    (cond
     (ch.eof
      (mutex-unlock! ch.mx)
      (raise-io-closed channel-sync* "channel is closed" ch))
     (else
      (unless (null? vals)
        (for-each (cut enqueue! ch.q <>) vals)
        (condition-variable-broadcast! ch.cv))
      (mutex-unlock! ch.mx)))))

;; Called with the mutex held and a nonempty queue. A writer can make
;; progress when this read takes a full queue below its limit.
(definline (dequeue-and-unlock! (ch :- ChannelOf::template))
  (let* ((limit ch.limit)
         (full? (and limit (= ch.q.length limit)))
         (next (dequeue! ch.q)))
    (when full?
      (condition-variable-broadcast! ch.cv))
    (mutex-unlock! ch.mx)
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
     (let loop ()
       (mutex-lock! ch.mx)
       (cond
        ((non-empty-queue? ch.q)
         (dequeue-and-unlock! ch))
        (ch.eof
         (mutex-unlock! ch.mx)
         #!eof)
        ((mutex-unlock! ch.mx ch.cv timeo)
         (loop))
        (else default))))))

(def* {T D} channel-try-get
  (((ch : (ChannelOf T)))
   => (:- (U T :eof :false))
   (channel-try-get ch #f))
  (((ch      : (ChannelOf T))
    (default : D))
   => (:- (U T :eof D))
   (mutex-lock! ch.mx)
   (if (non-empty-queue? ch.q)
     (dequeue-and-unlock! ch)
     (let (result (if ch.eof #!eof default))
       (mutex-unlock! ch.mx)
       result))))

(def {T} (channel-close (ch : (ChannelOf T)))
  => :void
  (unless ch.eof
    (mutex-lock! ch.mx)
    (set! ch.eof #t)
    (condition-variable-broadcast! ch.cv)
    (mutex-unlock! ch.mx)
    (void)))

(def {T} (channel-closed? (ch : (ChannelOf T)))
  ch.eof)

(implement Iterator ChannelOf::template
  (next!
   (lambda (self)
     (channel-get self #f #!eof))))
