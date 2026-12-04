;;; -*- Gerbil -*-
;;; © vyzo
;;; delimited input buffers
(import :std/error
        :std/interface
        :std/sync/atomic
        ../interface
        ./types
        ./macros
        ./buffer
        ./input)
(export #t)
(declare (not safe) (mostly-fixnum))

(defrule (__check-delimited-open! where delimited-buffer)
  (using (delim delimited-buffer :- delimited-input-buffer)
    (when delim.closed?
      (raise-io-closed where "buffer closed"))))

(defrule (__delim-input! where delim)
  (let ((inp (struct-atomic-ref delimited-input-buffer delim input acquire)))
    (unless inp
      (raise-io-closed where "buffer closed"))
    inp))

(def (bio-delimited-read (delim  : delimited-input-buffer)
                         (output : :u8vector)
                         (start  :~ (in-range-inclusive? 0 (u8vector-length output))
                                 :- :fixnum)
                         (end    :~ (in-range-inclusive? start (u8vector-length output))
                                 :- :fixnum)
                         (need   :~ nonnegative-fixnum?
                                 :- :fixnum))
  => :fixnum
  (__check-delimited-open! delimited-read delim)
  (let ((inp (__delim-input! delimited-read delim))
        (remaining delim.remaining))
    (cond
     ((and (fx= start end) (fx= need 0))
      0)
     ((and (zero? remaining) (fx= need 0))
      0)
     ((<= need remaining)
      (let* ((want (fx- end start))
             (end
              (if (<= want remaining)
                end
                (fx+ start remaining)))
             (read (__bio-input-buffer-read inp output start end need)))
        (set! delim.remaining (- remaining read))
        read))
     (else
      (raise-io-error bio-delimited-read "input limit exceeded" need remaining)))))

(def (bio-delimited-read-u8 (delim : delimited-input-buffer))
  (__check-delimited-open! delimited-read-u8 delim)
  (let ((inp (__delim-input! delimited-read-u8 delim))
        (remaining delim.remaining))
    (if (> remaining 0)
      (let (u8 (__bio-input-buffer-read-u8 inp))
        (unless (eof-object? u8)
          (set! delim.remaining (- remaining 1)))
        u8)
      '#!eof)))

(def (bio-delimited-peek-u8 (delim : delimited-input-buffer))
  (__check-delimited-open! delimited-peek-u8 delim)
  (let ((inp (__delim-input! delimited-peek-u8 delim))
        (remaining delim.remaining))
    (if (> remaining 0)
      (__bio-input-buffer-peek-u8 inp)
      '#!eof)))

(def (bio-delimited-put-back (delim : delimited-input-buffer) previous-input)
  => :void
  (__check-delimited-open! delimited-put-back delim)
  (let* ((inp (__delim-input! delimited-put-back delim))
         (remaining delim.remaining)
         (added (cond ((pair? previous-input) (length previous-input))
                      ((null? previous-input) 0)
                      (else 1)))
         (new-remaining (+ added remaining)))
    (__bio-input-buffer-put-back inp previous-input)
    (set! delim.remaining new-remaining)))

(def (bio-delimited-skip (delim : delimited-input-buffer)
                         (count :~ nonnegative-fixnum? :- :fixnum))
  => :void
  (__check-delimited-open! delimited-skip delim)
  (let ((inp (__delim-input! delimited-skip delim))
        (remaining delim.remaining))
    (if (<= count remaining)
      (begin
        (__bio-input-buffer-skip inp count)
        (set! delim.remaining (- remaining count))
        (void))
      (raise-io-error BufferedReader-read-bytes "input limit exceeded" count remaining))))

(def (bio-delimited-delimit-input (delim : delimited-input-buffer)
                                  (limit :~ nonnegative-integer? :- :integer))
  => BufferedReader
  (__check-delimited-open! delimited-delimit-input delim)
  (when (> limit delim.remaining)
    (raise-io-error bio-delimited-delimit-input "input limit exceeded" limit delim.remaining))
  (BufferedReader (make-delimited-input-buffer delim limit limit #f)))

(def (bio-delimited-available (delim : delimited-input-buffer)) => :fixnum
  (__check-delimited-open! delimited-available delim)
  (let ((inp (__delim-input! delimited-available delim)))
    (min delim.remaining
         (__bio-input-buffer-available inp))))

(def +delimited-skip-step+ 1073741824) ; 1 GiB fixnum-safe skip chunk

(def (bio-delimited-close (delim : delimited-input-buffer))
  => :void
  (when (%bio-try-claim-close! delimited-input-buffer delim)
    (let ((inp (%bio-take-field! delimited-input-buffer delim input)))
      (set! delim.remaining 0)
      (when inp
        ;; Dispatch Closer::close (not raw InputBuffer::close) so the underlying
        ;; buffer claims close atomically and returns any cached u8vector once.
        (__bio-closer-close inp)))))

(def (bio-delimited-detach! (delim : delimited-input-buffer))
  (when (%bio-try-claim-close! delimited-input-buffer delim)
    (let ((inp (%bio-take-field! delimited-input-buffer delim input))
          (rem delim.remaining))
      (set! delim.remaining 0)
      (when (and inp (> rem 0))
        (let loop ((rem rem))
          (when (> rem 0)
            (let ((step (if (> rem +delimited-skip-step+)
                          +delimited-skip-step+
                          (:- rem :fixnum))))
              (__bio-input-buffer-skip inp step)
              (loop (- rem step)))))))))

(implement
  (Closer
   (delimited-input-buffer
    (close __bio-delimited-close)))
  (Reader
   (delimited-input-buffer
    (read __bio-delimited-read)))
  (PeekableReader
   (delimited-input-buffer
    (read-u8 __bio-delimited-read-u8)
    (peek-u8 __bio-delimited-peek-u8)))
  (BufferedReader
   (delimited-input-buffer
    (available __bio-delimited-available)
    (skip      __bio-delimited-skip)
    (put-back  __bio-delimited-put-back)
    (delimit   __bio-delimited-delimit-input)))
  (DetachableBuffer
   (delimited-input-buffer
    (detach! __bio-delimited-detach!))))

(def (bio-delimit-input (bio : basic-input-buffer)
                        (limit :~ nonnegative-integer? :- :integer))
  => BufferedReader
  (__check-buffer-open! bio-delimit-input bio)
  (BufferedReader (make-delimited-input-buffer bio limit limit #f)))

(defmethod {delimit basic-input-buffer}
  __bio-delimit-input
  interface: BufferedReader)
