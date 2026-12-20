;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Message-oriented input
(import :std/error
        :std/interface
        :std/vector/u8vector
        ../interface
        ../bio/cache
        ./util)
(export new-message-reader)

(defstruct message-reader-controller
  ((source    :- Reader)
   (limit     :- :fixnum)
   (remaining :- :fixnum)
   (announced :- :fixnum)
   (consumed  :- :fixnum)
   (state     :- :symbol)
   (view      :- BufferedReader)
   (closed?   :- :boolean)
   (failed?   :- :boolean))
  final: #t)

;; Standalone storage keeps all extension reads on the guarded interface path.
(defstruct message-reader-view
  ((buf   :- :u8vector)
   (rlo   :- :fixnum)
   (rhi   :- :fixnum)
   (owner :- message-reader-controller))
  final: #t)

;; Explicitly requested delimiters allocate a view, never another payload buffer.
;; They are borrowed for the current message only, just like ordinary bio delimiters.
(defstruct message-delimited-view
  ((input     :- BufferedReader)
   (remaining :- :fixnum)
   (limit     :- :fixnum))
  final: #t)

(defrule (check-message-reader-open! where controller)
  (using (owner controller :- message-reader-controller)
    (when (or owner.closed? owner.failed?)
      (raise-io-closed where "message reader is closed"))))

(def (message-reader-fail! (owner : message-reader-controller)
                          (exn   : :t))
  => :t
  (set! owner.failed? #t)
  (raise exn))

(def (message-reader-read-source (owner  : message-reader-controller)
                                (output : :u8vector)
                                (start  : :fixnum)
                                (end    : :fixnum)
                                (need   : :fixnum))
  => (:- :fixnum)
  (with-catch
   (cut message-reader-fail! owner <>)
   (lambda () (owner.source.read output start end need))))

(def (message-reader-fill! (view : message-reader-view)
                          (buf  : :u8vector)
                          (rhi  : :fixnum)
                          (need : :fixnum))
  => :fixnum
  (using (owner view.owner :- message-reader-controller)
    (check-message-reader-open! message-reader-fill! owner)
    (when (eq? owner.state 'none)
      (raise-contract-violation message-reader-fill! "next-message must be called before reading"))
    (when (eq? owner.state 'oversize)
      (raise-message-size-error message-reader-fill! owner.announced owner.limit))
    (let (remaining owner.remaining)
      (cond
       ((fxzero? remaining) 0)
       (else
        (let* ((capacity (fx- (u8vector-length buf) rhi))
               (want (fxmin remaining capacity))
               (need (fxmin need want))
               (read (message-reader-read-source owner buf rhi (fx+ rhi want) need)))
          (when (fxzero? read)
            (set! owner.failed? #t)
            (raise-premature-end-of-input message-reader-fill!))
          (set! view.rhi (fx+ rhi read))
          (set! owner.remaining (fx- remaining read))
          read))))))

(def (message-reader-read (view   : message-reader-view)
                         (output : :u8vector)
                         (start  :~ (in-range? 0 (u8vector-length output))
                                 :- :fixnum)
                         (end    :~ (in-range-inclusive? start (u8vector-length output))
                                 :- :fixnum)
                         (need   :~ (in-range-inclusive? 0 (fx- end start))
                                 :- :fixnum))
  => :fixnum
  (using (owner view.owner :- message-reader-controller)
    (check-message-reader-open! message-reader-read owner)
    (when (eq? owner.state 'none)
      (raise-contract-violation message-reader-read "next-message must be called before reading"))
    (when (eq? owner.state 'oversize)
      (raise-message-size-error message-reader-read owner.announced owner.limit))
    (let (available (fx+ (fx- view.rhi view.rlo) owner.remaining))
      (when (fx> need available)
        (raise-io-error message-reader-read "read need exceeds current message" need: need remaining: available)))
    (let loop ((cursor start :- :fixnum) (read 0 :- :fixnum))
      => :fixnum
      (let ((buffered (fx- view.rhi view.rlo))
            (want (fx- end cursor)))
        (cond
         ((or (fxzero? want)
              (and (fxzero? buffered) (fxzero? owner.remaining)))
          (set! owner.consumed (fx+ owner.consumed read))
          read)
         ((fx> buffered 0)
          (let (take (fxmin want buffered))
            (subu8vector-move! view.buf view.rlo (fx+ view.rlo take) output cursor)
            (set! view.rlo (fx+ view.rlo take))
            (loop (fx+ cursor take) (fx+ read take))))
         (else
          (message-reader-fill! view view.buf view.rhi (fxmax 0 (fx- need read)))
          (loop cursor read)))))))

(def (message-reader-read-u8 (view : message-reader-view))
  => (U :fixnum :eof)
  (using (owner view.owner :- message-reader-controller)
    (check-message-reader-open! message-reader-read-u8 owner)
    (when (eq? owner.state 'none)
      (raise-contract-violation message-reader-read-u8 "next-message must be called before reading"))
    (when (eq? owner.state 'oversize)
      (raise-message-size-error message-reader-read-u8 owner.announced owner.limit))
    (let ((rlo view.rlo)
          (rhi view.rhi))
      (cond
       ((fx< rlo rhi)
        (let ((next (u8vector-ref view.buf rlo))
              (rlo (fx+ rlo 1)))
          (set! view.rlo rlo)
          (set! owner.consumed (fx+ owner.consumed 1))
          next))
       ((fxzero? owner.remaining) '#!eof)
       (else
        (message-reader-fill! view view.buf view.rhi 0)
        (message-reader-read-u8 view))))))

(def (message-reader-peek-u8 (view : message-reader-view))
  => (U :fixnum :eof)
  (using (owner view.owner :- message-reader-controller)
    (check-message-reader-open! message-reader-peek-u8 owner)
    (when (eq? owner.state 'none)
      (raise-contract-violation message-reader-peek-u8 "next-message must be called before reading"))
    (when (eq? owner.state 'oversize)
      (raise-message-size-error message-reader-peek-u8 owner.announced owner.limit))
    (when (and (fx= view.rlo view.rhi) (fx> owner.remaining 0))
      (message-reader-fill! view view.buf view.rhi 0))
    (if (fx< view.rlo view.rhi)
      (u8vector-ref view.buf view.rlo)
      '#!eof)))

(def (message-reader-put-back (view           : message-reader-view)
                             (previous-input : (U :fixnum (List :fixnum))))
  => :void
  (let* ((owner view.owner)
         (count (if (list? previous-input) (length previous-input) 1))
         (have (fx- view.rhi view.rlo)))
    (using (owner :- message-reader-controller)
      (check-message-reader-open! message-reader-put-back owner)
      (when (fx> count owner.consumed)
        (raise-contract-violation message-reader-put-back "cannot put back more bytes than were read" count owner.consumed))
      (when (fx> (fx+ have count) (u8vector-length view.buf))
        (raise-contract-violation message-reader-put-back "put-back exceeds fixed message buffer capacity" count))
      ;; Keep the fetched suffix in place; consumed bytes provide put-back space.
      (set! view.rlo (fx- view.rlo count))
      (if (list? previous-input)
        (let (cursor view.rlo)
          (for-each (lambda ((byte :- :fixnum))
                      (u8vector-set! view.buf cursor byte)
                      (set! cursor (fx+ cursor 1)))
                    previous-input))
        (u8vector-set! view.buf view.rlo previous-input))
      (set! owner.consumed (fx- owner.consumed count)))))

(def (message-reader-skip (view  : message-reader-view)
                         (count :~ nonnegative-fixnum? :- :fixnum))
  => :void
  (using (owner view.owner :- message-reader-controller)
    (check-message-reader-open! message-reader-skip owner)
    (when (eq? owner.state 'none)
      (raise-contract-violation message-reader-skip "next-message must be called before skipping"))
    (when (eq? owner.state 'oversize)
      (raise-message-size-error message-reader-skip owner.announced owner.limit))
    (let (available (fx+ (fx- view.rhi view.rlo) owner.remaining))
      (when (fx> count available)
        (raise-io-error message-reader-skip "skip exceeds current message" count: count remaining: available)))
    (let loop ((left count))
      (unless (fxzero? left)
        (when (fx= view.rlo view.rhi)
          (message-reader-fill! view view.buf view.rhi 0))
        (let (take (fxmin left (fx- view.rhi view.rlo)))
          (set! view.rlo (fx+ view.rlo take))
          (set! owner.consumed (fx+ owner.consumed take))
          (loop (fx- left take)))))))

(def (message-reader-delimit (view  : message-reader-view)
                            (limit :~ nonnegative-integer? :- :integer))
  => BufferedReader
  (check-message-reader-open! message-reader-delimit view.owner)
  ;; A borrowed delimiter cannot consume more than one portable-sized message.
  (let (limit (:- (min limit maximum-message-size-limit) :fixnum))
    (BufferedReader (make-message-delimited-view (BufferedReader view) limit limit))))

(defrule (check-message-delimited-open! where view)
  (using (delim view :- message-delimited-view)
    ;; Also validate the owner when the delimiter has reached its own EOF.
    (delim.input.available)))

(def (message-delimited-read (view   : message-delimited-view)
                            (output : :u8vector)
                            (start  : :fixnum)
                            (end    : :fixnum)
                            (need   : :fixnum))
  => :fixnum
  (check-message-delimited-open! message-delimited-read view)
  (when (fx> need view.remaining)
    (raise-io-error message-delimited-read "input limit exceeded" need view.remaining))
  (let* ((count (fxmin (fx- end start) view.remaining))
         (read (view.input.read output start (fx+ start count) need)))
    (set! view.remaining (fx- view.remaining read))
    read))

(def (message-delimited-peek-u8 (view : message-delimited-view))
  => (U :fixnum :eof)
  (check-message-delimited-open! message-delimited-peek-u8 view)
  (if (fxzero? view.remaining) '#!eof (view.input.peek-u8)))

(def (message-delimited-read-u8 (view : message-delimited-view))
  => (U :fixnum :eof)
  (check-message-delimited-open! message-delimited-read-u8 view)
  (if (fxzero? view.remaining)
    '#!eof
    (let (byte (view.input.read-u8))
      (unless (eof-object? byte)
        (set! view.remaining (fx- view.remaining 1)))
      byte)))

(def (message-delimited-put-back (view           : message-delimited-view)
                                (previous-input : (U :fixnum (List :fixnum))))
  => :void
  (check-message-delimited-open! message-delimited-put-back view)
  (let (count (if (list? previous-input) (length previous-input) 1))
    (when (fx> count (fx- view.limit view.remaining))
      (raise-contract-violation message-delimited-put-back "put-back exceeds consumed delimiter input" count))
    (view.input.put-back previous-input)
    (set! view.remaining (fx+ view.remaining count))))

(def (message-delimited-skip (view  : message-delimited-view)
                            (count : :fixnum))
  => :void
  (check-message-delimited-open! message-delimited-skip view)
  (when (fx> count view.remaining)
    (raise-io-error message-delimited-skip "input limit exceeded" count view.remaining))
  (view.input.skip count)
  (set! view.remaining (fx- view.remaining count)))

(def (message-delimited-available (view : message-delimited-view))
  => :fixnum
  (check-message-delimited-open! message-delimited-available view)
  (fxmin view.remaining (view.input.available)))

(def (message-delimited-delimit (view  : message-delimited-view)
                               (limit : :integer))
  => BufferedReader
  (check-message-delimited-open! message-delimited-delimit view)
  (let (limit (:- (min limit view.remaining) :fixnum))
    (BufferedReader (make-message-delimited-view (BufferedReader view) limit limit))))

;; Borrowed views never consume input or close their owner.
(def (message-delimited-close (view : message-delimited-view))
  => :void
  (void))

(implement Closer message-delimited-view
  (close __message-delimited-close))

(implement Reader message-delimited-view
  (read __message-delimited-read))

(implement PeekableReader message-delimited-view
  (read-u8 __message-delimited-read-u8)
  (peek-u8 __message-delimited-peek-u8))

(implement BufferedReader message-delimited-view
  (put-back  __message-delimited-put-back)
  (skip      __message-delimited-skip)
  (available __message-delimited-available)
  (delimit   __message-delimited-delimit))

(implement Delimited message-delimited-view
  (remaining (lambda (self) self.remaining)))

(def (message-reader-available (view : message-reader-view))
  => :fixnum
  (check-message-reader-open! message-reader-available view.owner)
  (fx- view.rhi view.rlo))

(def (message-reader-controller-reader (owner : message-reader-controller))
  => BufferedReader
  (check-message-reader-open! message-reader-controller-reader owner)
  owner.view)

;; Fill the existing frame buffer without consuming payload. Call before reading
;; the current message (peeking is allowed); skipped/oversized/EOF frames cannot
;; expose storage as though they contained a complete payload.
(def (message-reader-controller-payload-buffer (owner : message-reader-controller))
  => :u8vector
  (check-message-reader-open! message-reader-controller-payload-buffer owner)
  (when (eq? owner.state 'oversize)
    (raise-message-size-error message-reader-controller-payload-buffer owner.announced owner.limit))
  (using (view (&interface-instance-object owner.view) :- message-reader-view)
    (unless (and (eq? owner.state 'ready) (fxzero? owner.consumed) (fx= view.rlo 4))
      (raise-contract-violation message-reader-controller-payload-buffer
                                "payload buffer requires an unread current message"))
    (let loop ()
      (unless (fxzero? owner.remaining)
        (message-reader-fill! view view.buf view.rhi owner.remaining)
        (loop)))
    view.buf))

(def (message-reader-controller-next (owner : message-reader-controller))
  => :t
  (check-message-reader-open! message-reader-controller-next owner)
  (using (view (&interface-instance-object owner.view) :- message-reader-view)
    (when (or (fx> owner.remaining 0) (fx< view.rlo view.rhi))
      (raise-contract-violation message-reader-controller-next "current message has unread payload"))
    (if (eq? owner.state 'eof)
      '#!eof
      (let* ((buf view.buf)
             (first (message-reader-read-source owner buf 0 4 0)))
        (cond
         ((fxzero? first)
          (set! owner.state 'eof)
          '#!eof)
         (else
          (when (fx< first 4)
            (message-reader-read-source owner buf first 4 (fx- 4 first)))
          ;; A u32 can be a bignum on 32-bit Gambit; validate before narrowing.
          (let (size (u8vector-u32-ref buf 0 big))
            (when (> size maximum-message-size-limit)
              (set! owner.failed? #t)
              (raise-message-size-error message-reader-controller-next
                                        size maximum-message-size-limit))
            (using (size :- :fixnum)
              (set! view.rlo 4)
              (set! view.rhi 4)
              (set! owner.remaining size)
              (set! owner.announced size)
              (set! owner.consumed 0)
              (set! owner.state (if (fx> size owner.limit) 'oversize 'ready))
              size))))))))

(def (message-reader-controller-skip (owner : message-reader-controller))
  => :void
  (check-message-reader-open! message-reader-controller-skip owner)
  (when (eq? owner.state 'none)
    (raise-contract-violation message-reader-controller-skip "next-message must be called before skipping"))
  (unless (eq? owner.state 'eof)
    (using (view (&interface-instance-object owner.view) :- message-reader-view)
      (set! view.rlo 0)
      (set! view.rhi 0)
      (let ((buf view.buf)
            (buflen (u8vector-length view.buf)))
        (let loop ((remaining owner.remaining))
          (cond
           ((fxzero? remaining)
            (set! owner.remaining 0)
            (set! owner.consumed 0)
            (set! owner.state 'ready)
            (void))
           (else
            (let* ((want (fxmin remaining buflen))
                   (read (message-reader-read-source owner buf 0 want want)))
              (when (fxzero? read)
                (set! owner.failed? #t)
                (raise-premature-end-of-input message-reader-controller-skip))
              (loop (fx- remaining read))))))))))

(def (message-reader-controller-close (owner : message-reader-controller))
  => :void
  (unless owner.closed?
    (set! owner.closed? #t)
    (using (view (&interface-instance-object owner.view) :- message-reader-view)
      (set! view.rlo 0)
      (set! view.rhi 0)
      (let (buf view.buf)
        (set! view.buf #f)
        (buffer-cache.put! buf)))
    (let (source owner.source)
      (set! owner.source #f)
      (using (source :- Reader)
        (source.close)))))

(def (message-reader-view-close (view : message-reader-view))
  => :void
  (void))

(implement Closer
  (message-reader-controller
   (close __message-reader-controller-close))
  (message-reader-view
   (close __message-reader-view-close)))

(implement MessageReader message-reader-controller
  (reader         __message-reader-controller-reader)
  (payload-buffer __message-reader-controller-payload-buffer)
  (next-message   __message-reader-controller-next)
  (skip-message   __message-reader-controller-skip))

(implement
  (Reader
   (message-reader-view
    (read __message-reader-read)))
  (PeekableReader
   (message-reader-view
    (read-u8 __message-reader-read-u8)
    (peek-u8 __message-reader-peek-u8)))
  (BufferedReader
   (message-reader-view
    (put-back  __message-reader-put-back)
    (skip      __message-reader-skip)
    (delimit   __message-reader-delimit)
    (available __message-reader-available))))

(def (new-message-reader (source : Reader)
                        (limit  : :fixnum))
  => MessageReader
  (let* ((frame-size (:- (message-buffer-capacity (fx+ limit 4)) :fixnum))
         (frame-buffer (buffer-cache.get frame-size)))
    (with-catch
     (lambda (exn)
       (buffer-cache.put! frame-buffer)
       (raise exn))
     (lambda ()
       (let* ((owner (make-message-reader-controller source limit 0 0 0 'none #f #f #f))
              (view (make-message-reader-view frame-buffer 0 0 owner)))
         (using (owner :- message-reader-controller)
           (set! owner.view (BufferedReader view))
           (MessageReader owner)))))))
