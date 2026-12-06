;;; -*- Gerbil -*-
;;; © vyzo
;;; OS Devices
(import :std/error
        :std/ffi
        :std/sync/atomic
        :std/sync/mutex-guard
        :std/time/timeout
        ./error)
(export #t)

;; _gambit#.scm
(extern namespace: #f
  macro-direction-in macro-direction-out macro-direction-inout
  macro-port-name
  macro-raw-device-port?
  macro-raw-device-port-rdevice-condvar
  macro-raw-device-port-wdevice-condvar
  macro-raw-device-port-specific
  macro-raw-device-port-id
  macro-raw-device-port-type)

(def DIRECTION-IN    #b01)
(def DIRECTION-OUT   #b10)
(def DIRECTION-INOUT #b11)

(defstruct OSDevice
  ((raw     :- :raw-device-port)
   ;; Note: a file descriptor is represented as a fixnum for the
   ;;       simple reason that it is physically impossible to overflow
   ;;       as you would run out of memory with that many file descriptors
   (fd      :- :fixnum)
   (dir     :- :fixnum))
  print: (fd))

(def (__open-raw-device (id        :- :symbol)
                        (fd        :- :fixnum)
                        (direction :- :fixnum))
  => :raw-device-port
  (: (##make-psettings
      direction '() '()
      (lambda ()
        (##fail-check-settings 1 __open-raw-device direction id fd))
      (lambda (psettings)
        (let (device
              (##os-device-open-raw-from-fd fd (##psettings->device-flags psettings)))
          (if (##fixnum? device)
            (##raise-os-exception #f device __open-raw-device direction id fd)
            (##make-raw-device-port direction device id [id fd] fd)))))
     :raw-device-port))

;; Transfer raw fd ownership to a Gambit raw-device-port without double-closing fd
;; if an error or async interrupt hits after __open-raw-device succeeds (Model 61).
(def (__make-os-device-from-fd (id        :- :symbol)
                               (fd        :- :fixnum)
                               (direction :- :fixnum)
                               (ctor      :- :procedure))
  (let ((raw #f)
        (owned? #f))
    (unwind-protect!
      (begin
        (let ()
          (declare (not interrupts-enabled))
          (set! raw (__open-raw-device id fd direction)))
        (let ((dev (ctor raw fd direction)))
          (set! owned? #t)
          dev))
      (unless owned?
        (if raw
          (ignore-errors (close-port raw))
          (ignore-errors (__close-fd fd)))))))

;; dev.dir packs direction mask (bits 0..1) and active-syscall refcount (bits 2.., step 4).
;; Acquire-load direction mask so concurrent device-close on another VP is immediately visible.
(def (__device-dir (dev :- OSDevice))
  => :fixnum
  (##fxand (:- (struct-atomic-ref OSDevice dev dir acquire) :fixnum) DIRECTION-INOUT))

(def (%device-acquire-dir! (dev :- OSDevice) (required :- :fixnum) held-box)
  (declare (not interrupts-enabled))
  (let loop ()
    (let* ((old (:- (struct-atomic-ref OSDevice dev dir acquire) :fixnum))
           (d (##fxand old DIRECTION-INOUT)))
      (if (if (##fx= required 0)
            (##fx> d 0)
            (##fx= (##fxand d required) required))
        (let ((next (##fx+? old 4)))
          (if next
            (if (##fx= (:- (struct-atomic-cas! OSDevice dev dir old next acquire-release) :fixnum) old)
              (begin
                (##vector-set! held-box 0 #t)
                #t)
              (loop))
            'overflow))
        #f))))

(def (%device-drain-close-box! close-box)
  (let ((raw (let ()
               (declare (not interrupts-enabled))
               (let ((v (##vector-ref close-box 0)))
                 (##vector-set! close-box 0 #f)
                 v))))
    (when raw
      (unwind-protect!
        (close-port raw)
        (%device-signal-io-condvars! raw DIRECTION-INOUT)))))

(def (%device-release-dir! (dev :- OSDevice) held-box)
  (let ((close-box (##vector #f)))
    (unwind-protect!
      (begin
        (let ()
          (declare (not interrupts-enabled))
          (when (##vector-ref held-box 0)
            (##vector-set! held-box 0 #f)
            (let loop ()
              (let* ((old (:- (struct-atomic-ref OSDevice dev dir acquire) :fixnum))
                     (next (##fx- old 4)))
                (if (##fx= (:- (struct-atomic-cas! OSDevice dev dir old next sequentially-consistent) :fixnum) old)
                  (when (##fx= next 0)
                    (##vector-set! close-box 0
                      (struct-atomic-swap! OSDevice dev raw #f sequentially-consistent)))
                  (loop))))))
        (%device-drain-close-box! close-box))
      (%device-drain-close-box! close-box))))

;; Hold an active-syscall refcount on dev.dir across expr so concurrent device-close
;; defers closing the underlying fd until the last in-flight syscall exits (Models 61, 63).
(defsyntax-case do-check-device-open ()
  ((_ where dev expr)
   (identifier? #'dev)
   #'(let ((__dev dev)
           (__held (##vector #f)))
       (unwind-protect!
         (let ((__acq (%device-acquire-dir! __dev 0 __held)))
           (cond
            ((##eq? __acq #t) expr)
            ((##eq? __acq 'overflow)
             (raise-io-error where "device active syscall count overflow" __dev))
            (else
             (raise-io-closed where "device closed"))))
         (%device-release-dir! __dev __held))))
  ((_ where dev expr rest ...)
   #'(do-check-device-open where dev (begin expr rest ...))))

(defsyntax-case do-check-device-direction ()
  ((_ where dev direction expr)
   (identifier? #'dev)
   #'(let ((__dev dev)
           (__req direction)
           (__held (##vector #f)))
       (unwind-protect!
         (let ((__acq (%device-acquire-dir! __dev __req __held)))
           (cond
            ((##eq? __acq #t) expr)
            ((##eq? __acq 'overflow)
             (raise-io-error where "device active syscall count overflow" __dev))
            (else
             (raise-io-closed where "device does not allow io" device: __dev direction: (__device-dir __dev)))))
         (%device-release-dir! __dev __held))))
  ((_ where dev direction expr rest ...)
   #'(do-check-device-direction where dev direction (begin expr rest ...))))

(defrule (do-check-device-input where dev expr rest ...)
  (do-check-device-direction where dev DIRECTION-IN expr rest ...))
(defrule (do-check-device-output where dev expr rest ...)
  (do-check-device-direction where dev DIRECTION-OUT expr rest ...))

(defrule (check-device-buffer-range! where buf start end)
  (let ((__len (u8vector-length buf)))
    (unless (and (fx>= start 0) (fx<= start end) (fx<= end __len))
      (raise-bad-argument where "valid u8vector slice range"
                          buffer-length: __len start: start end: end))))

(def (device-read (dev          : OSDevice)
                  (output       : :u8vector)
                  (output-start : :fixnum)
                  (output-end   : :fixnum))
  => :fixnum
  (check-device-buffer-range! device-read output output-start output-end)
  (:- (do-check-device-input device-read dev
        (do-syscall
          (__read dev.fd output output-start (fx- output-end output-start))
          EAGAIN EWOULDBLOCK))
      :fixnum))

(def (device-write (dev         : OSDevice)
                   (input       : :u8vector)
                   (input-start : :fixnum)
                   (input-end   : :fixnum))
  => :fixnum
  (check-device-buffer-range! device-write input input-start input-end)
  (:- (do-check-device-output device-write dev
        (do-syscall
         (__write dev.fd input input-start (fx- input-end input-start))
         EAGAIN EWOULDBLOCK))
      :fixnum))

(def (%device-signal-io-condvars! raw cleared)
  (let ((rcv (macro-raw-device-port-rdevice-condvar raw))
        (wcv (macro-raw-device-port-wdevice-condvar raw)))
    (when (and rcv (fx> (fxand cleared DIRECTION-IN) 0))
      (%cv-broadcast! rcv))
    (when (and wcv (fx> (fxand cleared DIRECTION-OUT) 0))
      (%cv-broadcast! wcv))))

(def (device-close (dev : OSDevice) (direction : :fixnum := DIRECTION-INOUT))
  => :void
  (let ((mask (fxand direction DIRECTION-INOUT))
        (close-box (##vector #f))
        (wake-raw-box (##vector #f))
        (wake-mask-box (##vector 0))
        (half-raw-box (##vector #f))
        (half-mask-box (##vector 0)))
    (def (drain-wake!)
      (let ((raw #f) (cmask 0))
        (let ()
          (declare (not interrupts-enabled))
          (set! raw (##vector-ref wake-raw-box 0))
          (set! cmask (##vector-ref wake-mask-box 0))
          (##vector-set! wake-raw-box 0 #f)
          (##vector-set! wake-mask-box 0 0))
        (when (and raw (fx> cmask 0))
          (%device-signal-io-condvars! raw cmask))))
    (unwind-protect!
      (begin
        ;; Run direction CAS and raw-port ownership swap uninterruptibly so an async
        ;; ##thread-intr! between dir->0 and close-port cannot orphan the OS fd (Model 63).
        (let ()
          (declare (not interrupts-enabled))
          (let loop ()
            (let* ((old (:- (struct-atomic-ref OSDevice dev dir acquire) :fixnum))
                   (cleared (##fxand old mask)))
              (unless (##fx= cleared 0)
                (let ((new (##fxand old (##fxnot mask))))
                  (if (##fx= (:- (struct-atomic-cas! OSDevice dev dir old new sequentially-consistent) :fixnum) old)
                    (if (##fx= (##fxand new DIRECTION-INOUT) 0)
                      (if (##fx= new 0)
                        (##vector-set! close-box 0
                          (struct-atomic-swap! OSDevice dev raw #f sequentially-consistent))
                        (let ((r (struct-atomic-ref OSDevice dev raw acquire)))
                          (when r
                            (##vector-set! wake-raw-box 0 r)
                            (##vector-set! wake-mask-box 0 DIRECTION-INOUT))))
                      (let ((r (struct-atomic-ref OSDevice dev raw acquire)))
                        (when r
                          (##vector-set! half-raw-box 0 r)
                          (##vector-set! half-mask-box 0 cleared)
                          (##vector-set! wake-raw-box 0 r)
                          (##vector-set! wake-mask-box 0 cleared))))
                    (loop)))))))
        (let ((hraw (##vector-ref half-raw-box 0))
              (hmask (:- (##vector-ref half-mask-box 0) :fixnum)))
          (when hraw
            (when (fx> (fxand hmask DIRECTION-IN) 0)
              (ignore-errors (close-input-port hraw)))
            (when (fx> (fxand hmask DIRECTION-OUT) 0)
              (ignore-errors (close-output-port hraw)))))
        (%device-drain-close-box! close-box)
        (drain-wake!))
      (unwind-protect!
        (%device-drain-close-box! close-box)
        (drain-wake!)))))

(defrule (with-error-device-close dev body rest ...)
  (with-error (device-close dev)
    body rest ...))

(def (device-closed? (dev : OSDevice))
  => :boolean
  (fx= (__device-dir dev) 0))

;; Snapshot the raw-device-port atomically once so a concurrent device-close
;; setting dev.raw = #f can never cause macro-raw-device-port-*device-condvar
;; to dereference #f.
(def (__device-input-condvar where (dev :- OSDevice))
  (do-check-device-input where dev
    (let ((raw (struct-atomic-ref OSDevice dev raw acquire)))
      (if raw
        (let ((ioc (macro-raw-device-port-rdevice-condvar raw)))
          (if ioc
            ioc
            (raise-io-closed where "device closed")))
        (raise-io-closed where "device closed")))))

(def (__device-output-condvar where (dev :- OSDevice))
  (do-check-device-output where dev
    (let ((raw (struct-atomic-ref OSDevice dev raw acquire)))
      (if raw
        (let ((ioc (macro-raw-device-port-wdevice-condvar raw)))
          (if ioc
            ioc
            (raise-io-closed where "device closed")))
        (raise-io-closed where "device closed")))))

(def (device-wait-input! (dev : OSDevice) (timeo : IOTimeout))
  (let ((ioc (__device-input-condvar device-wait-input! dev)))
    (##wait-for-io! ioc (device-timeout timeo))))

(def (device-wait-output! (dev : OSDevice) (timeo : IOTimeout))
  (let ((ioc (__device-output-condvar device-wait-output! dev)))
    (##wait-for-io! ioc (device-timeout timeo))))

(def (device-timeout (timeo : IOTimeout))
  (timeout->abs-timeout timeo #t))

(def (__close-fd (fd :- :fixnum))
  => :fixnum
  ;; Never retry close(2) on EINTR: POSIX/Linux/macOS may already have released
  ;; and reassigned `fd` to another thread (Model 56).
  (let ((r (__close fd)))
    (cond
     ((not (fxnegative? r)) r)
     ((fx= (fx- r) EINTR) 0)
     (else
      (let ((errno (fx- r)))
        (raise-os-error __close errno args: [fd]))))))

(C-ffi-macrology)
(C-include "<errno.h>"
           "<limits.h>"
           "<unistd.h>")

(def-C-syscall (__read (fd    :- :fixnum)
                       (buf   :- :u8vector)
                       (start :- :fixnum)
                       (count :- :fixnum))
  "({ ___SCMOBJ ___temp; ssize_t _res; ___WORD _s = ___INT(___ARG3); ___WORD _n = ___INT(___ARG4);
      if (!___U8VECTORP(___ARG2) || _s < 0 || _n < 0 || _n > INT_MAX ||
          (size_t)_s > (size_t)___U8VECTORSIZE(___ARG2) ||
          (size_t)_n > (size_t)___U8VECTORSIZE(___ARG2) - (size_t)_s) {
        errno = EINVAL; _res = -1;
      } else {
        _res = read(___arg1, (void*)(___U8VECTOR_AS(__uint8_t*, ___ARG2) + _s), (size_t)_n);
      }
      _res; })")

(def-C-syscall (__write (fd    :- :fixnum)
                        (buf   :- :u8vector)
                        (start :- :fixnum)
                        (count :- :fixnum))
  "({ ___SCMOBJ ___temp; ssize_t _res; ___WORD _s = ___INT(___ARG3); ___WORD _n = ___INT(___ARG4);
      if (!___U8VECTORP(___ARG2) || _s < 0 || _n < 0 || _n > INT_MAX ||
          (size_t)_s > (size_t)___U8VECTORSIZE(___ARG2) ||
          (size_t)_n > (size_t)___U8VECTORSIZE(___ARG2) - (size_t)_s) {
        errno = EINVAL; _res = -1;
      } else {
        _res = write(___arg1, (const void*)(___U8VECTOR_AS(__uint8_t*, ___ARG2) + _s), (size_t)_n);
      }
      _res; })")

(def-C-syscall (__close (fd    :- :fixnum))
  "close(___arg1)")
