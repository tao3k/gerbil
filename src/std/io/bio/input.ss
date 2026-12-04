;;; -*- Gerbil -*-
;;; © vyzo
;;; buffered input
(import :std/error
        ../interface
        ./types
        ./buffer
        ./cache
        ./macros)
(export #t)

(defrule (__bio-input-advance! input-buffer new-rlo rhi)
  (using (bio input-buffer :- basic-input-buffer)
    (let (rlo new-rlo)
      (if (fx< rlo rhi)
        (set! bio.rlo rlo)
        (__bio-input-consume! bio)))))

(defrule (__bio-input-consume! input-buffer)
  (using (bio input-buffer :- basic-input-buffer)
    (set! bio.rlo 0)
    (set! bio.rhi 0)))

(defrule (__bio-input-normalize! input-buffer buf rlo rhi need)
  (using (bio input-buffer :- basic-input-buffer)
    (let (buflen (u8vector-length buf))
      (if (fx<= (fx+ rhi need) buflen)
        rhi
        (let (new-rhi (fx- rhi rlo))
          (subu8vector-move! buf rlo rhi buf 0)
          (set! bio.rlo 0)
          (set! bio.rhi new-rhi)
          new-rhi)))))

(defrules __bio-read ()
  ((_ input-buffer output output-start output-end input-need
      __fill!
      __read
      __retry)
   (using (bio input-buffer :- basic-input-buffer)
     (let* ((input-want (fx- output-end output-start))
            (rlo bio.rlo)
            (rhi bio.rhi)
            (rlo+want (fx+ rlo input-want))
            (rlo+need (fx+ rlo input-need))
            (buf bio.buf))
       (cond
        ((fx<= rlo+want rhi)
         ;; have wanted
         (subu8vector-move! buf rlo rlo+want output output-start)
         (__bio-input-advance! bio rlo+want rhi)
         input-want)
        ((and (fx> input-need 0) (fx<= rlo+need rhi))
         ;; have needed
         (subu8vector-move! buf rlo rlo+need output output-start)
         (__bio-input-advance! bio rlo+need rhi)
         input-need)
        ((fx< rlo rhi)
         ;; have some, try to read at least needed
         (subu8vector-move! buf rlo rhi output output-start)
         (__bio-input-consume! bio)
         (let* ((have (fx- rhi rlo))
                (output-start (fx+ output-start have))
                (input-need
                 (if (fx> input-need 0)
                   (if (fx> input-need have)
                     (fx- input-need have)
                     0)
                   0))
                (read (__read bio output output-start output-end input-need)))
           (fx+ have read)))
        ;; empty buffer (rlo=rhi=0)
        ((or (fx>= input-need (u8vector-length buf))
             (fx>= input-want (u8vector-length buf)))
         ;; needed/wanted bytes exceed buffer size, read unbuffered
         (__read bio output output-start output-end input-need))
        (else
         (let (read (__fill! bio buf 0 input-need))
           (if (fx> read 0)
             (__retry bio output output-start output-end input-need)
             0)))))))
  ((_ input-buffer output output-start output-end input-need)
   (__bio-read-bytes input-buffer output output-start output-end input-need
                     __bio-input-buffer-fill1
                     __bio-input-buffer-read
                     __bio-input-buffer-read)))

(defrules __bio-read-u8 ()
  ((_ input-buffer __fill!)
  (using (bio input-buffer :- basic-input-buffer)
    (let ((rlo bio.rlo)
          (rhi bio.rhi)
          (buf bio.buf))
      (if (fx< rlo rhi)
        (let ((u8 (u8vector-ref buf rlo))
              (rlo+1 (fx+ rlo 1)))
          (__bio-input-advance! bio rlo+1 rhi)
          u8)
        ;; empty buffer
        (let (read (__fill! bio buf 0 0))
          (if (fx> read 0)
            (let (u8 (u8vector-ref buf 0))
              (__bio-input-advance! bio 1 read)
              u8)
            '#!eof))))))
  ((_ input-buffer)
   (__bio-read-u8 input-buffer __bio-input-buffer-fill!)))

(defrules __bio-peek-u8 ()
  ((_ input-buffer __fill!)
   (using (bio input-buffer : basic-input-buffer)
     (let ((rlo bio.rlo)
           (rhi bio.rhi)
           (buf bio.buf))
       (if (fx< rlo rhi)
         (u8vector-ref buf rlo)
         ;; empty buffer
         (let (read (__fill! bio buf 0 0))
           (if (fx> read 0)
             (u8vector-ref buf 0)
             '#!eof))))))
  ((_ input-buffer)
   (__bio-peek-u8 input-buffer __bio-input-buffer-fill!)))

(def (bio-put-back (bio : basic-input-buffer) previous-input)
  => :void
  (__check-buffer-open! bio-put-back bio)
  (if (fixnum? previous-input)
    (__bio-put-back-one bio previous-input)
    (__bio-put-back-many bio previous-input)))

(def (%bio-grow-cap (buflen :- :fixnum) (total :- :fixnum))
  => :fixnum
  (let ((doubled (##fx+? buflen buflen)))
    (fxmax 4096 (if doubled (fxmax (:- doubled :fixnum) total) total))))

;; Ensure at least `need` bytes of headroom before `bio.rlo`. When shifting or
;; growing, right-align active bytes at the end of the buffer so repeated
;; `put-back` calls achieve amortized O(1) instead of O(n^2) memmoves.
(def (%bio-ensure-put-back! (bio :- basic-input-buffer) (need :- :fixnum))
  => :fixnum
  (let* ((rlo bio.rlo)
         (rhi bio.rhi)
         (buf bio.buf))
    (if (fx>= rlo need)
      (let ((new-rlo (fx- rlo need)))
        (set! bio.rlo new-rlo)
        new-rlo)
      (let* ((active (fx- rhi rlo))
             (total (fx+ active need))
             (buflen (u8vector-length buf)))
        (if (fx<= total buflen)
          (let ((dst (fx- buflen active)))
            (when (fx> active 0)
              (subu8vector-move! buf rlo rhi buf dst))
            (let ((new-rlo (fx- dst need)))
              (set! bio.rlo new-rlo)
              (set! bio.rhi buflen)
              new-rlo))
          (let* ((new-buflen (%bio-grow-cap buflen total))
                 (new-buf (make-u8vector new-buflen))
                 (was-cached? bio.cached?)
                 (dst (fx- new-buflen active))
                 (new-rlo (fx- dst need)))
            (when (fx> active 0)
              (subu8vector-move! buf rlo rhi new-buf dst))
            (set! bio.buf new-buf)
            (set! bio.cached? #f)
            (set! bio.rlo new-rlo)
            (set! bio.rhi new-buflen)
            (when was-cached?
              (buffer-cache.put! buf))
            new-rlo))))))

(def (bio-put-back-one (bio : basic-input-buffer) (u8 : :fixnum))
  (let ((rlo bio.rlo))
    (if (fx> rlo 0)
      (let ((new-rlo (fx- rlo 1)))
        (u8vector-set! bio.buf new-rlo u8)
        (set! bio.rlo new-rlo)
        (void))
      (let ((new-rlo (%bio-ensure-put-back! bio 1)))
        (u8vector-set! bio.buf new-rlo u8)
        (void)))))

(def (bio-put-back-many (bio : basic-input-buffer) (previous-input : :list))
  => :void
  (let ((prevlen (length previous-input)))
    (when (fx> prevlen 0)
      (let ((new-rlo (%bio-ensure-put-back! bio prevlen))
            (buf bio.buf))
        (let loop ((rest previous-input) (i new-rlo))
          (match rest
            ([u8 . rest]
             (u8vector-set! buf i u8)
             (loop rest (fx+ i 1)))
            (else (void))))))))

(defrules __bio-skip-input ()
  ((_ input-buffer count __read)
   (using (bio input-buffer :- basic-input-buffer)
     (when (fx> count 0)
       (let* ((rlo bio.rlo)
              (rhi bio.rhi)
              (have (fx- rhi rlo)))
         (if (fx>= have count)
           (let (rlo+count (fx+ rlo count))
             (__bio-input-advance! bio rlo+count rhi)
             (void))
           (begin
             (when (fx> have 0)
               (__bio-input-consume! bio))
             (let* ((buf bio.buf)
                    (buflen (u8vector-length buf)))
               (let loop ((skip (fx- count have)))
                 (cond
                  ((fx= skip 0) (void))
                  ((fx= buflen 0)
                   (let ((tmp (buffer-cache.get (fxmin skip default-buffer-size))))
                     (unwind-protect
                       (let ((tmplen (u8vector-length tmp)))
                         (let lp2 ((rem skip))
                           (cond
                            ((fx= rem 0) (void))
                            ((fx<= rem tmplen)
                             (__read bio tmp 0 rem rem)
                             (void))
                            (else
                             (__read bio tmp 0 tmplen tmplen)
                             (lp2 (fx- rem tmplen))))))
                       (buffer-cache.put! tmp))))
                  ((fx<= skip buflen)
                   (__read bio buf 0 skip skip)
                   (void))
                  (else
                   (__read bio buf 0 buflen buflen)
                   (loop (fx- skip buflen))))))))))))
  ((_ input-buffer count)
   (__bio-skip-input input-buffer count __bio-input-buffer-read)))

(defrules __bio-close-input ()
  ((_ input-buffer __close)
   (using (bio input-buffer :- basic-input-buffer)
     (when (%bio-try-claim-close! basic-buffer bio)
       (let ((buf (%bio-take-field! basic-buffer bio buf)))
         (unwind-protect
           (when (and buf bio.cached?)
             (buffer-cache.put! buf))
           (__close bio))))))
  ((_ input-buffer)
   (__bio-close-input input-buffer __bio-input-buffer-close)))

(def (bio-input-available (bio : basic-input-buffer))
  => :fixnum
  (__check-buffer-open! bio-input-available bio)
  (fx- bio.rhi bio.rlo))

(defmethod {put-back basic-input-buffer}
  __bio-put-back
  interface: BufferedReader)

(defmethod {available basic-input-buffer}
  __bio-input-available
  interface: BufferedReader)
