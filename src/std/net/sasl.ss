;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; SASL authentication mechanisms

(import :std/error
        :std/encoding/base64
        :std/crypto/digest
        :std/crypto/hmac
        :std/crypto/kdf
        (only-in :std/crypto/libcrypto OPENSSL_cleanse EVP_sha1 EVP_sha256 EVP_sha512)
        :std/crypto/random)
(export ScramContext?
        scram-sha-1-begin
        scram-sha-256-begin
        scram-client-first-message
        scram-client-first-server-message!
        scram-client-final-message
        scram-client-final-server-message!)

;; SCRAM RFC 5802
(defstruct ScramContext
  ((h    :- :procedure)  ; digest function (sha1/sha256)
   (hmac :- :procedure)  ; hmac function (hmac-sha1/hmac-sha256)
   (user :- :string)
   (pass :- :string)
   (nonce :- :string := #f)
   (cfm  :- :string := #f)
   (sfm  :- :string := #f)
   (r    :- :string := #f)
   (s    :- :u8vector := #f)
   (i    :- :fixnum := 0)
   (p    :- :string := #f)
   (v    :- :string := #f))
  constructor: :init!
  final: #t)

(defmethod {:init! ScramContext}
  (lambda (self (h :- :procedure) (hmac :- :procedure) (user : :string) (pass : :string))
    => :void
    (set! self.h h)
    (set! self.hmac hmac)
    (set! self.user user)
    (set! self.pass pass)
    (set! self.i 0)))

(def (scram-sha-1-begin (user : :string) (pass : :string))
  => ScramContext
  (ScramContext sha1 hmac-sha1 user pass))

;; SCRAM-SHA-256 RFC 7677
(def (scram-sha-256-begin (user : :string) (pass : :string))
  => ScramContext
  (ScramContext sha256 hmac-sha256 user pass))

(def max-scram-iterations 1000000)

(def (scram-escape-username (user : :string))
  => :string
  (let ((len (string-length user)))
    (let scan ((i 0))
      (cond
       ((fx>= i len) user)
       ((let ((c (string-ref user i)))
          (or (char=? c #\=) (char=? c #\,)))
        (let ((out (open-output-string)))
          (let emit ((j 0))
            (when (fx< j len)
              (let ((c (string-ref user j)))
                (cond
                 ((char=? c #\=) (display "=3D" out))
                 ((char=? c #\,) (display "=2C" out))
                 (else (write-char c out))))
              (emit (fx1+ j))))
          (get-output-string out)))
       (else (scan (fx1+ i)))))))

(def (scram-parse-iterations (str : :string))
  => :fixnum
  (let ((len (string-length str)))
    (when (fx= len 0)
      (fail scram-client-first-server-message!
            "Invalid server message; empty iteration count" str))
    (let lp ((idx 0) (acc 0))
      (if (fx< idx len)
        (let ((c (char->integer (string-ref str idx))))
          (unless (and (fx>= c 48) (fx<= c 57))
            (fail scram-client-first-server-message!
                  "Invalid server message; non-decimal iteration count" str))
          (let ((nxt (+ (* acc 10) (fx- c 48))))
            (when (> nxt max-scram-iterations)
              (fail scram-client-first-server-message!
                    "Invalid server message; iteration count exceeds maximum" str max-scram-iterations))
            (lp (fx1+ idx) nxt)))
        (begin
          (when (fx< acc 1)
            (fail scram-client-first-server-message!
                  "Invalid server message; iteration count must be >= 1" str))
          (:- acc :fixnum))))))

(def (scram-string-equal-ct? (a : :string) (b : :string))
  => :boolean
  (let ((ba (string->utf8 a))
        (bb (string->utf8 b)))
    (let ((la (u8vector-length ba))
          (lb (u8vector-length bb)))
      (if (fx= la lb)
        (let lp ((i 0) (diff 0))
          (if (fx< i la)
            (lp (fx1+ i) (fxior diff (fxxor (u8vector-ref ba i) (u8vector-ref bb i))))
            (fx= diff 0)))
        #f))))

(def (valid-scram-nonce? (nonce : :string))
  => :boolean
  (let ((len (string-length nonce)))
    (and (fx> len 0)
         (let loop ((i 0 :- :fixnum))
           (if (fx< i len)
             (let ((c (##char->integer (##string-ref nonce i))))
               (and (fx>= c #x21) (fx<= c #x7e) (not (fx= c #x2c))
                    (loop (fx+ i 1))))
             #t)))))

(def (scram-client-first-message (ctx : ScramContext) (nonce :? :string := #f))
  => :string
  (def (first-message cfm)
    (string-append "n,," cfm))

  (when (and nonce (not (valid-scram-nonce? nonce)))
    (raise-bad-argument scram-client-first-message "RFC 5802 printable non-comma nonce" nonce))
  (let* ((nonce (or nonce (base64-encode (random-bytes 16))))
         (cfm (string-append "n=" (scram-escape-username ctx.user)
                              ",r=" nonce)))
    (set! ctx.cfm cfm)
    (set! ctx.nonce nonce)
    (first-message cfm)))

(def (scram-client-first-server-message! (ctx : ScramContext) (sfm : :string))
  => :void
  (let ((nonce ctx.nonce))
    (unless (string? nonce)
      (fail scram-client-first-server-message!
            "Invalid SCRAM state; client-first-message not generated"))
    (let* ((msg (scram-parse-message sfm))
           (r (or (aget "r" msg)
                  (fail scram-client-first-server-message!
                        "Invalid server message; missing nonce" msg)))
           (s-str (or (aget "s" msg)
                      (fail scram-client-first-server-message!
                            "Invalid server message; missing salt" msg)))
           (_ (unless (base64-decoded-length s-str)
                (fail scram-client-first-server-message!
                      "Invalid server message; malformed base64 salt" s-str)))
           (s (base64-decode s-str))
           (i (scram-parse-iterations
               (or (aget "i" msg)
                   (fail scram-client-first-server-message!
                         "Invalid server message; missing iteration count" msg)))))
      (unless (and (valid-scram-nonce? r)
                   (fx> (string-length r) (string-length nonce))
                   (string-prefix? nonce r))
        (fail scram-client-first-server-message!
              "Invalid server nonce" r nonce))
      (set! ctx.sfm sfm)
      (set! ctx.r r)
      (set! ctx.s s)
      (set! ctx.i i)
      (void))))

(def (scram-client-final-message (ctx : ScramContext))
  => :string
  (def (final-message csm p)
    (string-append csm ",p=" p))

  (with ((ScramContext h hmac user passwd _ cfm sfm r s i) ctx)
    (unless (and (string? cfm) (string? sfm) (string? r) (u8vector? s) (fx>= i 1))
      (fail scram-client-final-message
            "Invalid SCRAM state; server-first-message not processed"))
    (let ((csm           (string-append "c=biws,r=" r))
          (salted-passwd #f)
          (client-key    #f)
          (stored-key    #f)
          (client-sign   #f)
          (client-proof  #f)
          (server-key    #f)
          (server-sign   #f))
      (:- (unwind-protect
            (begin
              (set! salted-passwd (scram-Hi hmac passwd s i))
              (set! client-key (hmac salted-passwd (string->utf8 "Client Key")))
              (set! stored-key (h client-key))
              (let ((auth-message (string->utf8 (string-append cfm "," sfm "," csm))))
                (set! client-sign (hmac stored-key auth-message))
                (set! client-proof (bytes-xor client-key client-sign))
                (let ((p (base64-encode client-proof)))
                  (set! server-key (hmac salted-passwd (string->utf8 "Server Key")))
                  (set! server-sign (hmac server-key auth-message))
                  (let ((v (base64-encode server-sign)))
                    (set! ctx.p p)
                    (set! ctx.v v)
                    (final-message csm p)))))
            (begin
              (when (u8vector? salted-passwd) (OPENSSL_cleanse salted-passwd))
              (when (u8vector? client-key) (OPENSSL_cleanse client-key))
              (when (u8vector? stored-key) (OPENSSL_cleanse stored-key))
              (when (u8vector? client-sign) (OPENSSL_cleanse client-sign))
              (when (u8vector? client-proof) (OPENSSL_cleanse client-proof))
              (when (u8vector? server-key) (OPENSSL_cleanse server-key))
              (when (u8vector? server-sign) (OPENSSL_cleanse server-sign))))
          :string))))

(def (scram-client-final-server-message! (ctx : ScramContext) (smsg : :string))
  => :void
  (let* (msg (scram-parse-message smsg))
    (cond
     ((aget "e" msg)
      => (lambda (what)
           (fail scram-client-final-server-message!
                 "Authentication failed" what)))
     ((aget "v" msg)
      => (lambda (v)
           (let (verifier ctx.v)
             (unless (and (string? verifier) (scram-string-equal-ct? v verifier))
               (fail scram-client-final-server-message!
                     "Authentication failed; invalid server signature")))))
     (else
      (fail scram-client-final-server-message!
            "Malformed server message; missing verifier or error" msg)))))

(def (scram-Hi (hmac : :procedure) (passwd : :string) (salt : :u8vector) (count : :fixnum))
  => :u8vector
  (unless (fx>= count 1)
    (raise-bad-argument scram-Hi "positive iteration count" count))
  (let ((key (string->utf8 passwd))
        (cur-u #f)
        (hi-out #f)
        (ok? #f))
    (:- (unwind-protect
          (cond
           ((eq? hmac hmac-sha256)
            (let ((res (pbkdf2-hmac key salt count 32 (EVP_sha256))))
              (set! ok? #t)
              res))
           ((eq? hmac hmac-sha1)
            (let ((res (pbkdf2-hmac key salt count 20 (EVP_sha1))))
              (set! ok? #t)
              res))
           ((eq? hmac hmac-sha512)
            (let ((res (pbkdf2-hmac key salt count 64 (EVP_sha512))))
              (set! ok? #t)
              res))
           (else
            (let* ((u1 (hmac key (u8vector-append salt '#u8(0 0 0 1))))
                   (hi (u8vector-copy u1)))
              (set! cur-u u1)
              (set! hi-out hi)
              (let lp ((i 1) (ui u1))
                (if (fx< i count)
                  (let ((ui+1 (hmac key ui)))
                    (OPENSSL_cleanse ui)
                    (set! cur-u ui+1)
                    (bytes-xor! hi ui+1)
                    (lp (fx1+ i) ui+1))
                  (begin
                    (set! ok? #t)
                    hi))))))
          (begin
            (OPENSSL_cleanse key)
            (when (u8vector? cur-u) (OPENSSL_cleanse cur-u))
            (when (and (not ok?) (u8vector? hi-out)) (OPENSSL_cleanse hi-out))))
        :u8vector)))

(def (bytes-xor! (dst : :u8vector) (src : :u8vector))
  => :void
  (let ((len (u8vector-length dst))
        (len-b (u8vector-length src)))
    (if (fx= len len-b)
      (let lp ((i 0))
        (when (fx< i len)
          (##u8vector-set! dst i (##fxxor (##u8vector-ref dst i) (##u8vector-ref src i)))
          (lp (fx1+ i))))
      (BUG 'bytes-xor! "Cannot xor bytes; length mismatch" dst src))))

(def (bytes-xor (a : :u8vector) (b : :u8vector))
  => :u8vector
  (let ((len (u8vector-length a))
        (len-b (u8vector-length b)))
    (if (fx= len len-b)
      (let (res (make-u8vector len))
        (let lp ((i 0))
          (if (fx< i len)
            (begin
              (##u8vector-set! res i (##fxxor (##u8vector-ref a i) (##u8vector-ref b i)))
              (lp (fx1+ i)))
            res)))
      (BUG 'bytes-xor "Cannot xor bytes; length mismatch" a b))))

(def (scram-parse-message (msg : :string))
  => :list
  (try
   (let ((seen (make-hash-table-string)))
     (let loop ((parts (string-split msg #\,)) (acc []))
       (if (null? parts)
         (reverse! acc)
         (let ((str (car parts)))
           (cond
            ((string-index str #\=)
             => (lambda (ix)
                  (when (fx= ix 0)
                    (fail scram-parse-message "Empty attribute name" str))
                  (let ((k (substring str 0 ix))
                        (v (substring str (fx1+ ix) (string-length str))))
                    (when (string=? k "m")
                      (fail scram-parse-message "Unsupported mandatory SCRAM extension" str))
                    (when (hash-key? seen k)
                      (fail scram-parse-message "Duplicate SCRAM attribute" k))
                    (hash-put! seen k #t)
                    (loop (cdr parts) (cons (cons k v) acc)))))
            (else
             (fail scram-parse-message "Malformed attribute" str)))))))
   (catch (e)
     (if (io-error? e)
       (raise e)
       (fail scram-parse-message "Malformed message" msg e)))))

(defrule (fail where what irritants ...)
  (raise-io-error where what irritants ...))
