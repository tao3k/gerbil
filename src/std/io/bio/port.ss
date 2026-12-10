;;; -*- Gerbil -*-
;;; © vyzo
;;; Buffered IO for builtin ports
(import :std/error
        :std/interface
        :std/iter
        :std/sync/atomic
        ../interface
        ./types
        ./buffer
        ./cache
        ./macros
        ./input
        ./delimited
        ./output)
(export
  port-read
  port-read-u8
  port-peek-u8
  port-skip
  port-put-back
  port-put-back-one
  port-put-back-many
  port-available
  port-delimit
  port-close-input
  port-input-buffer-detach!
  port-write
  port-write-u8
  port-flush
  port-close-output
  port-detach!
  string-port-input-buffer-detach!
  string-port-output-buffer-detach!
  utf8-complete-prefix-end)
(declare (not safe))

(defrule (__check-port-open! where port-buffer)
  (using (pio port-buffer :- basic-port-buffer)
    (when pio.closed?
      (raise-io-closed where "buffer closed"))))

;;; ---------------------------------------------------------------------------
;;; Internal helpers shared by port-input-buffer and string-port-input-buffer

;; Prepend chars encoded in buf[lo..hi] (UTF-8) to the char port's internal read buffer.
(def (restore-chars-to-port! (port :- :port) (buf :- :u8vector) (lo :- :fixnum) (hi :- :fixnum))
  => :void
  (using (port port : :character-port)
    (do-with-lock port.mutex
      (let* ((remaining (utf8->string buf lo hi))
             (n         (string-length remaining))
             (existing  (fx- port.rhi port.rlo)))
        (cond
         ((fx>= port.rlo n)
          (let (new-rlo (fx- port.rlo n))
            (string-copy! port.rbuf new-rlo remaining 0 n)
            (set! port.rlo new-rlo)))
         (else
          (let* ((new-len  (fx+ n existing))
                 (new-rbuf (make-string new-len)))
            (string-copy! new-rbuf 0 remaining 0 n)
            (when (fx> existing 0)
              (string-copy! new-rbuf n port.rbuf port.rlo port.rhi))
            (set! port.rbuf new-rbuf)
            (set! port.rlo 0)
            (set! port.rhi new-len))))))))

;; Prepend bytes in buf[lo..hi] to the byte port's internal read buffer.
(def (restore-bytes-to-port! (port :- :port) (buf :- :u8vector) (lo :- :fixnum) (hi :- :fixnum))
  => :void
  (using (port port : :byte-port)
    (do-with-lock port.mutex
      (let* ((count    (fx- hi lo))
             (existing (fx- port.rhi port.rlo)))
        (cond
         ((fx>= port.rlo count)
          (let (new-rlo (fx- port.rlo count))
            (subu8vector-move! buf lo hi port.rbuf new-rlo)
            (set! port.rlo new-rlo)))
         (else
          (let* ((new-size (fx+ count existing))
                 (new-buf  (make-u8vector new-size)))
            (subu8vector-move! buf lo hi new-buf 0)
            (when (fx> existing 0)
              (subu8vector-move! port.rbuf port.rlo port.rhi new-buf count))
            (set! port.rbuf new-buf)
            (set! port.rlo 0)
            (set! port.rhi new-size))))))))

;;; ---------------------------------------------------------------------------
;;; port-input-buffer: wraps a binary or textual port with a putback buffer

;; Read directly from the underlying port (no putback handling).
(def (__port-read-raw (pio    :- port-input-buffer)
                      (output :- :u8vector)
                      (start  :- :fixnum)
                      (end    :- :fixnum)
                      (need   :- :fixnum))
  => :fixnum
  (let ((port pio.port))
    (unless port
      (raise-io-closed port-read "buffer closed"))
    (let* ((port-need (if (fx> need 0) need 1))
           ;; need=0 still uses port-need=1 to attempt a read; EOF returns 0
           ;; which satisfies need=0, so the check below works correctly.
           (rd        (read-subu8vector output start end port port-need)))
      (if (fx< rd need)
        (raise-premature-end-of-input port-read)
        rd))))

;; Read bytes from the port into output[start..end], satisfying at least `need` bytes.
(def (port-read (pio    : port-input-buffer)
                (output : :u8vector)
                (start  :~ (in-range-inclusive? 0 (u8vector-length output))
                        :- :fixnum)
                (end    :~ (in-range-inclusive? start (u8vector-length output))
                        :- :fixnum)
                (need   :~ nonnegative-fixnum?
                        :- :fixnum))
  => :fixnum
  (__check-port-open! port-read pio)
  (let ((pb0 (struct-atomic-ref port-input-buffer pio putback acquire)))
    (cond
     ((and (fx= start end) (fx= need 0))
      0)
     (pb0
      ;; we have some putback
      (let ((have (fx- pio.rhi pio.rlo))
            (want (fx- end start)))
        (cond
         ((fx< have want)
          (let ((pb (%bio-take-field! port-input-buffer pio putback)))
            (unless pb
              (raise-io-closed port-read "buffer closed"))
            (subu8vector-move! pb pio.rlo pio.rhi output start)
            (set! pio.rlo 0)
            (set! pio.rhi 0)
            (buffer-cache.put! pb))
          (let* ((start (fx+ start have))
                 (need  (fxmax 0 (fx- need have)))
                 (rd    (__port-read-raw pio output start end need)))
            (fx+ have rd)))
         ((fx= have want)
          (let ((pb (%bio-take-field! port-input-buffer pio putback)))
            (unless pb
              (raise-io-closed port-read "buffer closed"))
            (subu8vector-move! pb pio.rlo pio.rhi output start)
            (set! pio.rlo 0)
            (set! pio.rhi 0)
            (buffer-cache.put! pb))
          have)
         (else
          (let (putback-end (fx+ pio.rlo want))
            (subu8vector-move! pb0 pio.rlo putback-end output start)
            (set! pio.rlo putback-end)
            want)))))
     (else
      (__port-read-raw pio output start end need)))))

(def (port-read-u8 (pio : port-input-buffer))
  (__check-port-open! read-u8 pio)
  (let ((pb0 (struct-atomic-ref port-input-buffer pio putback acquire)))
    (if pb0
      (let* ((u8    (u8vector-ref pb0 pio.rlo))
             (rlo+1 (fx+ pio.rlo 1)))
        (if (fx= rlo+1 pio.rhi)
          (let ((pb (%bio-take-field! port-input-buffer pio putback)))
            (when pb
              (set! pio.rlo 0)
              (set! pio.rhi 0)
              (buffer-cache.put! pb)))
          (set! pio.rlo rlo+1))
        u8)
      (let ((port pio.port))
        (unless port
          (raise-io-closed read-u8 "buffer closed"))
        (read-u8 port)))))

(def (port-peek-u8 (pio : port-input-buffer))
  (__check-port-open! read-u8 pio)
  (let ((pb0 (struct-atomic-ref port-input-buffer pio putback acquire)))
    (if pb0
      (u8vector-ref pb0 pio.rlo)
      (let ((port pio.port))
        (unless port
          (raise-io-closed read-u8 "buffer closed"))
        (peek-u8 port)))))

(def (port-skip (pio   : port-input-buffer)
                (count :~ nonnegative-fixnum? :- :fixnum))
  => :void
  (__check-port-open! port-skip pio)
  (let loop ((remaining count))
    (if pio.putback
      (let (have (fx- pio.rhi pio.rlo))
        (cond
         ((fx<= have remaining)
          (let ((pb (%bio-take-field! port-input-buffer pio putback)))
            (set! pio.rlo 0)
            (set! pio.rhi 0)
            (when pb
              (buffer-cache.put! pb)))
          (loop (fx- remaining have)))
         (else
          (set! pio.rlo (fx+ pio.rlo remaining)))))
      (when (fx> remaining 0)
        (let ((buf (buffer-cache.get (fxmin remaining default-buffer-size))))
          (unwind-protect
            (let ((buflen (u8vector-length buf)))
              (let drain ((rem remaining))
                (when (fx> rem 0)
                  (let* ((port pio.port)
                         (_ (unless port (raise-io-closed port-skip "buffer closed")))
                         (step (fxmin rem buflen))
                         (rd (read-subu8vector buf 0 step port 1)))
                    (when (fx= rd 0)
                      (raise-premature-end-of-input port-skip))
                    (drain (fx- rem rd))))))
            (buffer-cache.put! buf)))))))

(def (%port-byte? o)
  (byte? o))

(def (port-put-back (pio : port-input-buffer) (previous-input :~ (previous-input? %port-byte?)))
  => :void
  (__check-port-open! port-put-back pio)
  (if (fixnum? previous-input)
    (__port-put-back-one pio previous-input)
    (__port-put-back-many pio previous-input)))

(def (%port-putback-grow-size where (cur-len :- :fixnum) (min-need :- :fixnum))
  => :fixnum
  (let ((dbl (##fx+? cur-len cur-len)))
    (cond
     ((and dbl (fx>= dbl min-need)) dbl)
     ((fx>= min-need cur-len) min-need)
     (else
      (raise-bad-argument where "putback buffer size overflow" min-need)))))

;; Prepend a single byte in LIFO order (right-aligned for amortized O(1) push).
(def (port-put-back-one (pio : port-input-buffer) (u8 : :fixnum) (min-size 16 : :fixnum))
  => :void
  (let ((pb (struct-atomic-ref port-input-buffer pio putback acquire)))
    (if pb
      (let* ((rlo pio.rlo)
             (rhi pio.rhi)
             (pblen (u8vector-length pb))
             (have (fx- rhi rlo)))
        (cond
         ((fx> rlo 0)
          (let ((new-rlo (fx- rlo 1)))
            (u8vector-set! pb new-rlo u8)
            (set! pio.rlo new-rlo)))
         ((fx< have pblen)
          ;; Right-align existing bytes so subsequent single-byte putbacks are O(1).
          (let* ((new-rlo (fx- pblen have))
                 (put-at (fx- new-rlo 1)))
            (subu8vector-move! pb rlo rhi pb new-rlo)
            (u8vector-set! pb put-at u8)
            (set! pio.rlo put-at)
            (set! pio.rhi pblen)))
         (else
          (let ((min-need (##fx+? pblen (fxmax 1 min-size))))
            (unless min-need
              (raise-bad-argument port-put-back-one "putback buffer size overflow" pblen))
            (let* ((new-buf (buffer-cache.get (%port-putback-grow-size port-put-back-one pblen min-need)))
                   (nlen (u8vector-length new-buf))
                   (dst (fx- nlen have))
                   (put-at (fx- dst 1)))
              (subu8vector-move! pb rlo rhi new-buf dst)
              (u8vector-set! new-buf put-at u8)
              (let ((swapped?
                     (let ()
                       (declare (not interrupts-enabled))
                       (if (and (not pio.closed?)
                                (eq? (struct-atomic-cas! port-input-buffer pio putback pb new-buf sequentially-consistent) pb))
                         (begin
                           (set! pio.rlo put-at)
                           (set! pio.rhi nlen)
                           #t)
                         #f))))
                (if swapped?
                  (buffer-cache.put! pb)
                  (begin
                    (buffer-cache.put! new-buf)
                    (raise-io-closed port-put-back-one "buffer closed")))))))))
      (let* ((buf (buffer-cache.get (fxmax 16 min-size)))
             (blen (u8vector-length buf))
             (put-at (fx- blen 1)))
        (u8vector-set! buf put-at u8)
        (let ((installed?
               (let ()
                 (declare (not interrupts-enabled))
                 (if (and (not pio.closed?)
                          (eq? (struct-atomic-cas! port-input-buffer pio putback #f buf sequentially-consistent) #f))
                   (begin
                     (set! pio.rlo put-at)
                     (set! pio.rhi blen)
                     #t)
                   #f))))
          (unless installed?
            (buffer-cache.put! buf)
            (raise-io-closed port-put-back-one "buffer closed")))))))

;; Prepend a list of bytes in list order (right-aligned for amortized O(1) push).
(def (port-put-back-many (pio : port-input-buffer) (previous-input : :list))
  => :void
  (def (fill! buf off lst)
    (let lp ((rest lst) (i off))
      (match rest
        ([u8 . rest]
         (u8vector-set! buf i u8)
         (lp rest (fx+ i 1)))
        (else (void)))))
  (let ((prevlen (length previous-input)))
    (when (fx> prevlen 0)
      (let ((pb (struct-atomic-ref port-input-buffer pio putback acquire)))
        (if pb
          (let* ((rlo pio.rlo)
                 (rhi pio.rhi)
                 (have (fx- rhi rlo))
                 (need-len (##fx+? prevlen have))
                 (pblen (u8vector-length pb)))
            (unless need-len
              (raise-bad-argument port-put-back-many "putback buffer size overflow" prevlen))
            (cond
             ((fx>= rlo prevlen)
              (let ((new-rlo (fx- rlo prevlen)))
                (fill! pb new-rlo previous-input)
                (set! pio.rlo new-rlo)))
             ((fx<= need-len pblen)
              (let* ((dst (fx- pblen have))
                     (put-at (fx- dst prevlen)))
                (subu8vector-move! pb rlo rhi pb dst)
                (fill! pb put-at previous-input)
                (set! pio.rlo put-at)
                (set! pio.rhi pblen)))
             (else
              (let* ((new-buf (buffer-cache.get (%port-putback-grow-size port-put-back-many pblen need-len)))
                     (nlen (u8vector-length new-buf))
                     (dst (fx- nlen have))
                     (put-at (fx- dst prevlen)))
                (subu8vector-move! pb rlo rhi new-buf dst)
                (fill! new-buf put-at previous-input)
                (let ((swapped?
                       (let ()
                         (declare (not interrupts-enabled))
                         (if (and (not pio.closed?)
                                  (eq? (struct-atomic-cas! port-input-buffer pio putback pb new-buf sequentially-consistent) pb))
                           (begin
                             (set! pio.rlo put-at)
                             (set! pio.rhi nlen)
                             #t)
                           #f))))
                  (if swapped?
                    (buffer-cache.put! pb)
                    (begin
                      (buffer-cache.put! new-buf)
                      (raise-io-closed port-put-back-many "buffer closed"))))))))
          (let* ((buf (buffer-cache.get (fxmax 16 prevlen)))
                 (blen (u8vector-length buf))
                 (put-at (fx- blen prevlen)))
            (fill! buf put-at previous-input)
            (let ((installed?
                   (let ()
                     (declare (not interrupts-enabled))
                     (if (and (not pio.closed?)
                              (eq? (struct-atomic-cas! port-input-buffer pio putback #f buf sequentially-consistent) #f))
                       (begin
                         (set! pio.rlo put-at)
                         (set! pio.rhi blen)
                         #t)
                       #f))))
              (unless installed?
                (buffer-cache.put! buf)
                (raise-io-closed port-put-back-many "buffer closed")))))))))

;; Bytes readable without blocking: putback content plus whatever the port has buffered.
(def (port-available (pio : port-input-buffer))
  => :fixnum
  (__check-port-open! port-available pio)
  (let (putback (if pio.putback (fx- pio.rhi pio.rlo) 0))
    (let (port pio.port)
      (unless port
        (raise-io-closed port-available "buffer closed"))
      (using (port port : :byte-port)
        (do-with-lock port.mutex
          (fx+ putback (fx- port.rhi port.rlo)))))))

(def (port-delimit (pio   : port-input-buffer)
                   (limit :~ nonnegative-integer? :- :integer))
  => BufferedReader
  (__check-port-open! port-delimit-input pio)
  (BufferedReader (make-delimited-input-buffer pio limit limit #f)))

;; Close the port-input-buffer AND the underlying port.
(def (port-close-input (pio : port-input-buffer))
  => :void
  (when (%bio-try-claim-close! port-input-buffer pio)
    (let ((putback (%bio-take-field! port-input-buffer pio putback))
          (port (%bio-take-field! port-input-buffer pio port))
          (exn #f))
      (unwind-protect
        (when putback
          (buffer-cache.put! putback))
        (when port
          (with-catch (lambda (e) (set! exn e)) (cut close-input-port port))))
      (when exn (raise exn)))))

;; Release the port-input-buffer without closing the underlying port.
;; Any unconsumed putback bytes are restored to the port's internal read buffer.
(def (port-input-buffer-detach! (pio : port-input-buffer))
  => :void
  (when (%bio-try-claim-close! port-input-buffer pio)
    (let ((putback (%bio-take-field! port-input-buffer pio putback))
          (port (%bio-take-field! port-input-buffer pio port))
          (rlo pio.rlo)
          (rhi pio.rhi))
      (unwind-protect
        (when (and putback port (fx< rlo rhi))
          (if (binary-port? port)
            (restore-bytes-to-port! port putback rlo rhi)
            (restore-chars-to-port! port putback rlo rhi)))
        (when putback
          (buffer-cache.put! putback))))))

;;; ---------------------------------------------------------------------------
;;; string-port-input-buffer: lazily fills byte buffer from a textual port

;; Encode chars from the textual port into buf[rhi..], returning bytes written.
;;
;; `need` is informational: __bio-read drives the retry loop when fill returns
;; fewer bytes than needed, so we don't loop here.
;;
;; Safety invariant: chars-max = (buflen - rhi) / 4 (no fxmax 1).
;; Fill buf[rhi..] with UTF-8 bytes read from the underlying textual port.
;; chars-max = (buflen - rhi) / 4 ensures no overflow even if every char
;; encodes to 4 bytes.  Returns 0 on EOF or when fewer than 4 bytes remain
;; (the caller will compact and retry, restoring rhi = 0).
(def (string-port-fill! (spib :- string-port-input-buffer)
                        (buf  :- :u8vector)
                        (rhi  :- :fixnum)
                        (need :- :fixnum))
  => :fixnum
  (let* ((buflen    (u8vector-length buf))
         (cbuf      spib.cbuf)
         (chars-max (fxmin (string-length cbuf) (fxquotient (fx- buflen rhi) 4)))
         (n         (if (fx> chars-max 0)
                      (read-substring cbuf 0 chars-max spib.port)
                      0)))
    (if (fx= n 0)
      0
      (let (wrote
            (let encode ((i 0 :- :fixnum) (pos rhi :- :fixnum))
              => :fixnum
              (if (fx< i n)
                (let* ((c   (char->integer (string-ref cbuf i)))
                       (pos (cond
                              ((fx<= c #x7f)
                               (u8vector-set! buf pos c)
                               (fx+ pos 1))
                              ((fx<= c #x7ff)
                               (u8vector-set! buf pos
                                              (fxior #xc0 (fxarithmetic-shift-right c 6)))
                               (u8vector-set! buf (fx+ pos 1)
                                              (fxior #x80 (fxand c #x3f)))
                               (fx+ pos 2))
                              ((fx<= c #xffff)
                               (u8vector-set! buf pos
                                              (fxior #xe0 (fxarithmetic-shift-right c 12)))
                               (u8vector-set! buf (fx+ pos 1)
                                              (fxior #x80 (fxand (fxarithmetic-shift-right c 6) #x3f)))
                               (u8vector-set! buf (fx+ pos 2)
                                              (fxior #x80 (fxand c #x3f)))
                               (fx+ pos 3))
                              (else
                               (u8vector-set! buf pos
                                              (fxior #xf0 (fxarithmetic-shift-right c 18)))
                               (u8vector-set! buf (fx+ pos 1)
                                              (fxior #x80 (fxand (fxarithmetic-shift-right c 12) #x3f)))
                               (u8vector-set! buf (fx+ pos 2)
                                              (fxior #x80 (fxand (fxarithmetic-shift-right c 6) #x3f)))
                               (u8vector-set! buf (fx+ pos 3)
                                              (fxior #x80 (fxand c #x3f)))
                               (fx+ pos 4)))))
                  (encode (fx+ i 1) pos))
                (fx- pos rhi))))
        (set! spib.rhi (fx+ rhi wrote))
        wrote))))

;; Called as __read by __bio-read (buffer guaranteed empty) and by
;; __bio-skip-input.  Fills the internal byte buffer from the Gambit port,
;; then dispatches via __string-port-read-bytes.  Raises premature EOF when need > 0.
(def (__string-port-read! (spib   :- string-port-input-buffer)
                          (output :- :u8vector)
                          (start  :- :fixnum)
                          (end    :- :fixnum)
                          (need   :- :fixnum))
  => :fixnum
  (let (rd (string-port-fill! spib spib.buf 0 need))
    (cond
     ((fx> rd 0)
      (__string-port-read-bytes spib output start end need))
     ((fx> need 0)
      (raise-premature-end-of-input string-port-read))
     (else 0))))

;; Entry point and __retry for __bio-read.  Delegates to __bio-read; when the
;; buffer empties, __bio-read calls __string-port-read! to refill.
(def (__string-port-read-bytes (spib   :- string-port-input-buffer)
                               (output :- :u8vector)
                               (start  :- :fixnum)
                               (end    :- :fixnum)
                               (need   :- :fixnum))
  => :fixnum
  (__bio-read spib output start end need
              string-port-fill!
              __string-port-read!
              __string-port-read-bytes))

(def (string-port-read (spib   : string-port-input-buffer)
                       (output : :u8vector)
                       (start  :~ (in-range-inclusive? 0 (u8vector-length output))
                               :- :fixnum)
                       (end    :~ (in-range-inclusive? start (u8vector-length output))
                               :- :fixnum)
                       (need   :~ nonnegative-fixnum?
                               :- :fixnum))
  => :fixnum
  (__check-buffer-open! string-port-read spib)
  (if (and (fx= start end) (fx= need 0))
    0
    (__string-port-read-bytes spib output start end need)))

(def (string-port-read-u8 (spib : string-port-input-buffer))
  (__check-buffer-open! string-port-read-u8 spib)
  (__bio-read-u8 spib string-port-fill!))

(def (string-port-peek-u8 (spib : string-port-input-buffer))
  (__check-buffer-open! string-port-peek-u8 spib)
  (__bio-peek-u8 spib string-port-fill!))

(def (string-port-skip (spib  : string-port-input-buffer)
                       (count :~ nonnegative-fixnum? :- :fixnum))
  => :void
  (__check-buffer-open! string-port-skip spib)
  (__bio-skip-input spib count __string-port-read!))

;; Bytes buffered and immediately readable; put-back bytes live in buf[rlo..rhi]
;; alongside freshly-filled data, so rhi-rlo already includes them.
(def (string-port-available (spib :- string-port-input-buffer))
  => :fixnum
  (__check-buffer-open! string-port-available spib)
  (fx- spib.rhi spib.rlo))

(defrule (string-port-close-impl! input-buffer)
  (using (spib input-buffer :- string-port-input-buffer)
    (set! spib.port #f)
    (set! spib.cbuf #f)))

(def (string-port-close (spib : string-port-input-buffer))
  => :void
  (__bio-close-input spib string-port-close-impl!))

;; Release without closing the port.  Unconsumed bytes in buf[rlo..rhi] are
;; decoded as UTF-8 and prepended to the port's char buffer so the port
;; continues to deliver the same content.
(def (string-port-input-buffer-detach! (spib : string-port-input-buffer))
  => :void
  (when (%bio-try-claim-close! string-port-input-buffer spib)
    (let ((buf (%bio-take-field! string-port-input-buffer spib buf))
          (port spib.port)
          (rlo spib.rlo)
          (rhi spib.rhi))
      (set! spib.port #f)
      (set! spib.cbuf #f)
      (unwind-protect
        (when (and buf port (fx< rlo rhi))
          (restore-chars-to-port! port buf rlo rhi))
        (when (and buf spib.cached?)
          (buffer-cache.put! buf))))))

;;; ---------------------------------------------------------------------------
;;; port-output-buffer: wraps an output port

(def (port-write (pio   : port-output-buffer)
                 (input : :u8vector)
                 (start :~ (in-range-inclusive? 0 (u8vector-length input))
                        :- :fixnum)
                 (end   :~ (in-range-inclusive? start (u8vector-length input))
                        :- :fixnum))
  => :fixnum
  (__check-port-open! port-write pio)
  (write-subu8vector input start end pio.port))

(def (port-write-u8 (pio : port-output-buffer) (u8 :~ byte? :- :fixnum))
  => :fixnum
  (__check-port-open! port-write-u8 pio)
  (write-u8 u8 pio.port)
  1)

(def (port-flush (pio : port-output-buffer))
  => :void
  (__check-port-open! port-flush pio)
  (force-output pio.port))

(def (port-close-output (pio : port-output-buffer))
  => :void
  (when (%bio-try-claim-close! port-output-buffer pio)
    (let ((port (%bio-take-field! port-output-buffer pio port))
          (flush-exn #f)
          (close-exn #f))
      (when port
        (with-catch (lambda (e) (set! flush-exn e)) (cut force-output port))
        (with-catch (lambda (e) (set! close-exn e)) (cut close-output-port port)))
      (cond
       ((or close-exn flush-exn) => raise)))))

;; Flush buffered output and release without closing the underlying port.
(def (port-detach! (pio : port-output-buffer))
  => :void
  (when (%bio-try-claim-close! port-output-buffer pio)
    (let ((port (%bio-take-field! port-output-buffer pio port)))
      (when port
        (force-output port)))))

;;; ---------------------------------------------------------------------------
;;; string-port-output-buffer: drains UTF-8 byte buffer into a textual port

;; Return the index of the first byte of any incomplete trailing UTF-8 sequence
;; in buf[0..whi].  Returns whi if all sequences are complete (or all orphaned).
;;
;; Defensive against malformed data: a valid sequence has at most 3 continuation
;; bytes, so we scan back at most 3.  If we see a 4th continuation byte (or reach
;; i=0 while still scanning continuations), those bytes are orphaned and there is
;; no pending incomplete sequence — return whi so they get flushed and the decoder
;; handles the error.  Without this limit, a buffer of pure continuation bytes
;; would incorrectly return 0 and stall indefinitely.
(def (utf8-complete-prefix-end (buf :- :u8vector) (whi :- :fixnum))
  => :fixnum
  (if (fx= whi 0)
    0
    (let search ((i (fx- whi 1)) (cont 0))
      (let (b (u8vector-ref buf i))
        (cond
         ((fx< b #x80)
          ;; ASCII byte; everything up to whi is complete
          whi)
         ((fx< b #xc0)
          ;; continuation byte; keep scanning back, but only up to 3 deep
          (if (and (fx> i 0) (fx< cont 3))
            (search (fx- i 1) (fx+ cont 1))
            ;; orphaned continuation(s) — no pending incomplete sequence
            whi))
         (else
          ;; leading byte; check whether its full sequence fits within whi
          (let (char-len (cond ((fx< b #xe0) 2)
                               ((fx< b #xf0) 3)
                               (else 4)))
            (if (fx<= (fx+ i char-len) whi)
              whi   ; sequence is complete
              i))))))));; incomplete: starts at i

;; Flush complete UTF-8 sequences from buf[0..whi] to the textual port.
;; Any trailing partial sequence (0–3 bytes) is compacted to buf[0..].
(def (string-port-drain! (spob :- string-port-output-buffer) (buf :- :u8vector) (whi :- :fixnum))
  => :void
  (let (complete (utf8-complete-prefix-end buf whi))
    (when (fx> complete 0)
      (write-string (utf8->string buf 0 complete) spob.port))
    (let (tail (fx- whi complete))
      (when (fx> tail 0)
        (subu8vector-move! buf complete whi buf 0))
      (__bio-output-advance! spob tail))))

;; Chunked UTF-8-preserving write loop for string-port-output-buffer.
;; Unlike generic __bio-write, handles trailing incomplete UTF-8 bytes (whi = 1..3)
;; without infinite recursion and never splits valid multi-byte UTF-8 across direct
;; unbuffered write-string calls.
(def (string-port-write-bytes (spob  :- string-port-output-buffer)
                              (input :- :u8vector)
                              (start :- :fixnum)
                              (end   :- :fixnum))
  => :fixnum
  (let ((total (fx- end start)))
    (let loop ((pos start :- :fixnum))
      (when (fx< pos end)
        (let* ((buf (let ((b spob.buf))
                      (if (fx< (u8vector-length b) 4)
                        (bio-output-reserve! spob 4)
                        b)))
               (buflen (u8vector-length buf))
               (whi spob.whi)
               (avail (fx- buflen whi)))
          (if (fx> avail 0)
            (let* ((n (fxmin avail (fx- end pos)))
                   (new-whi (fx+ whi n)))
              (subu8vector-move! input pos (fx+ pos n) buf whi)
              (__bio-output-advance! spob new-whi)
              (when (fx= new-whi buflen)
                (string-port-drain! spob buf new-whi))
              (loop (fx+ pos n)))
            (begin
              (string-port-drain! spob buf whi)
              (when (fx= spob.whi (u8vector-length spob.buf))
                (bio-output-reserve! spob 4))
              (loop pos))))))
    total))

(def (string-port-write (spob  : string-port-output-buffer)
                        (input : :u8vector)
                        (start :~ (in-range-inclusive? 0 (u8vector-length input))
                               :- :fixnum)
                        (end   :~ (in-range-inclusive? start (u8vector-length input))
                               :- :fixnum))
  => :fixnum
  (__check-buffer-open! string-port-write spob)
  (string-port-write-bytes spob input start end))

(def (string-port-write-u8 (spob : string-port-output-buffer) (u8 :~ byte? :- :fixnum))
  => :fixnum
  (__check-buffer-open! string-port-write-u8 spob)
  (let* ((buf (let ((b spob.buf))
                (if (fx< (u8vector-length b) 4)
                  (bio-output-reserve! spob 4)
                  b)))
         (whi spob.whi)
         (buflen (u8vector-length buf)))
    (if (fx< whi buflen)
      (begin
        (u8vector-set! buf whi u8)
        (__bio-output-advance! spob (fx+ whi 1))
        1)
      (begin
        (string-port-drain! spob buf whi)
        (let* ((buf (if (fx< spob.whi (u8vector-length spob.buf))
                      spob.buf
                      (bio-output-reserve! spob 4)))
               (whi spob.whi))
          (u8vector-set! buf whi u8)
          (__bio-output-advance! spob (fx+ whi 1))
          1)))))

(def (string-port-flush (spob : string-port-output-buffer))
  => :void
  (__check-buffer-open! string-port-flush spob)
  (__bio-flush-output spob __string-port-drain!))

(defrule (string-port-output-close-impl! output-buffer)
  (using (spob output-buffer :- string-port-output-buffer)
    (set! spob.port #f)))

(def (string-port-close-output (spob : string-port-output-buffer))
  => :void
  (let ((trailing? #f))
    (__bio-close-output spob
                        string-port-output-close-impl!
                        (lambda (s buf whi)
                          (__string-port-drain! s buf whi)
                          (when (fx> (using (s s :- string-port-output-buffer) s.whi) 0)
                            (set! trailing? #t))))
    (when trailing?
      (raise-io-error string-port-close-output "incomplete trailing UTF-8 sequence"))))

;; Flush buffered output and release without closing the underlying port.
(def (string-port-output-buffer-detach! (spob : string-port-output-buffer))
  => :void
  (when (%bio-try-claim-close! string-port-output-buffer spob)
    (let ((buf (%bio-take-field! string-port-output-buffer spob buf))
          (whi spob.whi)
          (trailing? #f))
      (unwind-protect
        (when (and buf (fx> whi 0))
          (__string-port-drain! spob buf whi)
          (when (fx> spob.whi 0)
            (set! trailing? #t)))
        (begin
          (set! spob.port #f)
          (when (and buf spob.cached?)
            (buffer-cache.put! buf))))
      (when trailing?
        (raise-io-error string-port-output-buffer-detach! "incomplete trailing UTF-8 sequence")))))

;;; ---------------------------------------------------------------------------
;;; Interface implementations

(implement
  (Closer
   (port-input-buffer
    (close __port-close-input))
   (port-output-buffer
    (close __port-close-output))
   (string-port-input-buffer
    (close __string-port-close))
   (string-port-output-buffer
    (close __string-port-close-output)))
  (Reader
   (port-input-buffer
    (read __port-read))
   (string-port-input-buffer
    (read __string-port-read)))
  (PeekableReader
   (port-input-buffer
    (read-u8 __port-read-u8)
    (peek-u8 __port-peek-u8))
   (string-port-input-buffer
    (read-u8 __string-port-read-u8)
    (peek-u8 __string-port-peek-u8)))
  (BufferedReader
   (port-input-buffer
    (available __port-available)
    (skip      __port-skip)
    (put-back  __port-put-back)
    (delimit   __port-delimit))
   (string-port-input-buffer
    (available __string-port-available)
    (skip      __string-port-skip)))
  (Writer
   (port-output-buffer
    (write __port-write))
   (string-port-output-buffer
    (write __string-port-write)))
  (BufferedWriter
   (port-output-buffer
    (write-u8 __port-write-u8)
    (flush    __port-flush))
   (string-port-output-buffer
    (write-u8 __string-port-write-u8)
    (flush    __string-port-flush)))
  (InputBuffer
   (string-port-input-buffer
    (fill! string-port-fill!)
    (close void)))
  (OutputBuffer
   (string-port-output-buffer
    (drain! __string-port-drain!)
    (close void)))
  (DetachableBuffer
   (port-input-buffer
    (detach! __port-input-buffer-detach!))
   (port-output-buffer
    (detach! __port-detach!))
   (string-port-input-buffer
    (detach! __string-port-input-buffer-detach!))
   (string-port-output-buffer
    (detach! __string-port-output-buffer-detach!))))
