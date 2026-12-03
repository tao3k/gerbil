;;; -*- Gerbil -*-
;;; © vyzo
;;; address string conversions
(import :std/interface
        :std/encoding/hex
        :std/string/stringer
        :std/format/ascii
        ./types)
(export #t)

(def (ip4-address->string (addr : IP4Address))
  => :string
  (string-append
   (number->string
    (u8vector-ref addr.bytes 0))
   "."
   (number->string
    (u8vector-ref addr.bytes 1))
   "."
   (number->string
    (u8vector-ref addr.bytes 2))
   "."
   (number->string
    (u8vector-ref addr.bytes 3))))

;; see RFC4291
(def (ip6-address->string (addr : IP6Address))
  => :string
  (let ((ip6 addr.bytes))
    (def (group-val (i :- :fixnum))
      => :fixnum
      (let ((idx (fxarithmetic-shift-left i 1)))
        (fxior (fxarithmetic-shift-left (u8vector-ref ip6 idx) 8)
               (u8vector-ref ip6 (fx+ idx 1)))))
    (def (group-len (v :- :fixnum))
      => :fixnum
      (cond
       ((fx< v #x10) 1)
       ((fx< v #x100) 2)
       ((fx< v #x1000) 3)
       (else 4)))
    (def (write-group! (out :- :string) (pos :- :fixnum) (v :- :fixnum))
      => :fixnum
      (cond
       ((fx< v #x10)
        (string-set! out pos (hex v))
        (fx+ pos 1))
       ((fx< v #x100)
        (string-set! out pos (hex (fxarithmetic-shift-right v 4)))
        (string-set! out (fx+ pos 1) (hex (fxand v #xf)))
        (fx+ pos 2))
       ((fx< v #x1000)
        (string-set! out pos (hex (fxarithmetic-shift-right v 8)))
        (string-set! out (fx+ pos 1) (hex (fxand (fxarithmetic-shift-right v 4) #xf)))
        (string-set! out (fx+ pos 2) (hex (fxand v #xf)))
        (fx+ pos 3))
       (else
        (string-set! out pos (hex (fxarithmetic-shift-right v 12)))
        (string-set! out (fx+ pos 1) (hex (fxand (fxarithmetic-shift-right v 8) #xf)))
        (string-set! out (fx+ pos 2) (hex (fxand (fxarithmetic-shift-right v 4) #xf)))
        (string-set! out (fx+ pos 3) (hex (fxand v #xf)))
        (fx+ pos 4))))
    ;; Find the first zero run (matching original RFC4291 compression behavior)
    (let-values (((zstart zend)
                  (let find-z ((i 0 :- :fixnum))
                    (cond
                     ((fx= i 8) (values -1 -1))
                     ((fx= (group-val i) 0)
                      (let scan-end ((j (fx+ i 1) :- :fixnum))
                        (if (and (fx< j 8) (fx= (group-val j) 0))
                          (scan-end (fx+ j 1))
                          (values i j))))
                     (else (find-z (fx+ i 1)))))))
      ;; Pass 1: compute exact output length
      (let ((total-len
             (if (fx< zstart 0)
               (let lp ((i 0 :- :fixnum) (acc 7 :- :fixnum))
                 (if (fx< i 8)
                   (lp (fx+ i 1) (fx+ acc (group-len (group-val i))))
                   acc))
               (let ((prefix-len
                      (let lp ((i 0 :- :fixnum) (acc 0 :- :fixnum))
                        (if (fx< i zstart)
                          (lp (fx+ i 1)
                              (fx+ acc (group-len (group-val i)) (if (fx> i 0) 1 0)))
                          acc)))
                     (suffix-len
                      (let lp ((i zend :- :fixnum) (acc 0 :- :fixnum))
                        (if (fx< i 8)
                          (lp (fx+ i 1)
                              (fx+ acc (group-len (group-val i)) (if (fx> i zend) 1 0)))
                          acc))))
                 (fx+ prefix-len 2 suffix-len)))))
        ;; Pass 2: fill single pre-sized output string
        (let ((out (make-string total-len)))
          (if (fx< zstart 0)
            (let lp ((i 0 :- :fixnum) (pos 0 :- :fixnum))
              (when (fx< i 8)
                (let ((p (if (fx> i 0)
                           (begin (string-set! out pos #\:) (fx+ pos 1))
                           pos)))
                  (lp (fx+ i 1) (write-group! out p (group-val i))))))
            (let ((pos (let lp ((i 0 :- :fixnum) (pos 0 :- :fixnum))
                         (if (fx< i zstart)
                           (let ((p (if (fx> i 0)
                                      (begin (string-set! out pos #\:) (fx+ pos 1))
                                      pos)))
                             (lp (fx+ i 1) (write-group! out p (group-val i))))
                           pos))))
              (string-set! out pos #\:)
              (string-set! out (fx+ pos 1) #\:)
              (let lp ((i zend :- :fixnum) (pos (fx+ pos 2) :- :fixnum))
                (when (fx< i 8)
                  (let ((p (if (fx> i zend)
                             (begin (string-set! out pos #\:) (fx+ pos 1))
                             pos)))
                    (lp (fx+ i 1) (write-group! out p (group-val i))))))))
          out)))))

(def (inet-address->string (addr : InetAddress))
  => :string
  (string-append
   (to-string addr.net)
   ":"
   (number->string addr.port)))

(def (dns-address->string (addr : DNSAddress))
  => :string
  (string-append
   addr.host
   ":"
   (number->string addr.port)))

(implement Stringer
  (IP4Address
   (to-string __ip4-address->string))
  (IP6Address
   (to-string __ip6-address->string))
  (InetAddress
   (to-string
    (lambda (self)
      (string-append (to-string self.net)
                     ":" (number->string self.port)))))
  (UnixAddress
   (to-string &UnixAddress-path))
  (DNSAddress
   (to-string
    (lambda (self)
      (string-append self.host
                     ":" (number->string self.port))))))

(def (address->string (addr : Address))
  => :string
  (let (str (to-string addr))
    (string-append (symbol->string addr.domain) ":" str)))
