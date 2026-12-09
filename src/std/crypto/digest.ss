;;; -*- Gerbil -*-
;;; © vyzo
;;; libcrypto digests
(import :std/error
        :std/ffi
        :std/io
        :std/io/bio/cache
        ./libcrypto
        ./error)
(export #t)

(defstruct Digest
  ((type :- :foreign)  ; EVP_MD?
   (ctx  :- :foreign)  ; EVP_MD_CTX?
   (mx   :- :mutex))
  constructor: :init!
  transparent: #f)

(defmethod {:init! Digest}
  (lambda (self (type :~ EVP_MD? :- :foreign))
    (let ((ctx (check-pointer Digest:::init! (EVP_MD_CTX_new)))
          (ok? #f))
      (unwind-protect
        (begin
          (with-libcrypto-error Digest:::init! (EVP_DigestInit ctx type))
          (set! self.type type)
          (set! self.ctx ctx)
          (set! self.mx (make-mutex 'digest))
          (set! ok? #t))
        (unless ok?
          (foreign-release! ctx))))))

(def (digest-size digest)
  => :fixnum
  (: (cond
      ((Digest? digest)
       (EVP_MD_size (Digest-type digest)))
      ((EVP_MD? digest)
       (EVP_MD_size digest))
      (else
       (raise-bad-argument digest-size "digest or digest context" digest)))
     :fixnum))

(def (digest-name digest)
  => :string
  (: (cond
      ((Digest? digest)
       (EVP_MD_name (Digest-type digest)))
      ((EVP_MD? digest)
       (EVP_MD_name digest))
      (else
       (raise-bad-argument digest-name "digest or digest context" digest)))
     :string))

(def (digest-context (digest : Digest))
  => :foreign
  (cond
   ((Digest-ctx digest))
   (else
    (raise-contract-violation digest-context "finalized context" digest))))

(def (digest-copy (digest : Digest))
  => Digest
  (do-with-lock digest.mx :- Digest
    (let* ((ctx (digest-context digest))
           (klass (object-class digest))
           (copy (if (eq? klass Digest::t)
                   (make-instance klass digest.type)
                   (make-instance klass)))
           (ok? #f))
      (unwind-protect
        (begin
          (with-libcrypto-error digest-copy
            (EVP_MD_CTX_copy (Digest-ctx copy) ctx))
          (set! ok? #t)
          copy)
        (unless ok?
          (let ((copy-ctx (Digest-ctx copy)))
            (set! (Digest-ctx copy) #f)
            (when copy-ctx
              (foreign-release! copy-ctx))))))))

(def (digest-update! (digest : Digest)
                     (bytes  : :u8vector)
                     (start  :~ (in-range-inclusive? 0 (u8vector-length bytes))
                             :- :fixnum :=  0)
                     (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                             :- :fixnum := (u8vector-length bytes)))
  => :void
  (do-with-lock digest.mx
    (with-libcrypto-error digest-update!
      (EVP_DigestUpdate (digest-context digest) bytes start end))))

(def (digest-final! (digest : Digest)
                    (bytes  :? :u8vector := #f))
  => :u8vector
  (do-with-lock digest.mx :- :u8vector
    (let* ((ctx (digest-context digest))
           (size (EVP_MD_CTX_size ctx))
           (_ (unless (fx> size 0)
                (raise-bad-argument digest-final! "fixed-size EVP_MD" digest)))
           (bytes
            (if bytes
              (begin
                (unless (fx= (u8vector-length bytes) size)
                  (raise-contract-violation digest-final! "invalid u8vector size" bytes size))
                bytes)
              (make-u8vector size))))
      (unwind-protect
        (begin
          (with-libcrypto-error digest-final!
            (EVP_DigestFinal ctx bytes))
          bytes)
        (begin
          (set! digest.ctx #f)
          (foreign-release! ctx))))))

(def (digest-update-from-reader! (digest : Digest)
                                 (reader : Reader))
  => :integer
  (declare (mostly-fixnum))
  (do-with-lock digest.mx
    (digest-context digest))
  (let ((buffer (buffer-cache.get default-buffer-size)))
    (:- (unwind-protect
          (let loop ((count 0 :- :integer))
            => :integer
            (let (rd (reader.read buffer))
              (if (fx= rd 0)
                count
                (begin
                  (digest-update! digest buffer 0 rd)
                  (loop (+ count rd))))))
          (begin
            (OPENSSL_cleanse buffer)
            (buffer-cache.put! buffer)))
        :integer)))

(def (digest-from-reader! (digest : Digest)
                          (reader : Reader))
  (digest-update-from-reader! digest reader)
  (digest-final! digest))

(def (digest-bytes (type  :~ EVP_MD? :- :foreign)
                   (bytes : :u8vector)
                   (start :~ (in-range-inclusive? 0 (u8vector-length bytes))
                          :- :fixnum := 0)
                   (end   :~ (in-range-inclusive? start (u8vector-length bytes))
                          :- :fixnum := (u8vector-length bytes)))
  => :u8vector
  (let ((size (EVP_MD_size type)))
    (unless (fx> size 0)
      (raise-bad-argument digest-bytes "fixed-size EVP_MD" type))
    (let ((out (make-u8vector size)))
      (with-libcrypto-error digest-bytes
        (EVP_Digest type bytes start end out))
      out)))

(defsyntax-case defdigest ()
  ((_ name)
   (with-identifiers
       ((evp-digest #'name "EVP_" #'name)
        (md-handle  #'name "%evp-md-" #'name)
        (md-size    #'name "%evp-md-size-" #'name)
        (klass      #'name "Digest::" #'name)
        (available? #'name #'klass "-available?")
        (:init      ,:init!))
     #'(begin
         (def md-handle (evp-digest))
         (def md-size (if md-handle (EVP_MD_size md-handle) 0))
         (def (available?)
           => :boolean
           (and md-handle #t))
         (defstruct (klass Digest) ())
         (defmethod {:init! klass}
           (lambda (self)
             (let (type md-handle)
               (if type
                 (let ((ctx (check-pointer Digest:::init! (EVP_MD_CTX_new)))
                       (ok? #f))
                   (unwind-protect
                     (begin
                       (with-libcrypto-error Digest:::init! (EVP_DigestInit ctx type))
                       (set! (Digest-type self) type)
                       (set! (Digest-ctx self) ctx)
                       (set! (Digest-mx self) (make-mutex 'digest))
                       (set! ok? #t))
                     (unless ok?
                       (foreign-release! ctx))))
                 (raise-contract-violation Digest:::init! "digest is not available in this configuration" 'name)))))
         (def (name (bytes : :u8vector))
           => :u8vector
           (if (and md-handle (fx> md-size 0))
             (let ((out (make-u8vector md-size)))
               (with-libcrypto-error name
                 (EVP_Digest md-handle bytes 0 (u8vector-length bytes) out))
               out)
             (let (digest (klass))
               (digest-update! digest bytes)
               (digest-final! digest))))))))

(defdigest md5)
(defdigest sha1)
(defdigest sha224)
(defdigest sha256)
(defdigest sha384)
(defdigest sha512)
(defdigest ripemd160)
(defdigest whirlpool)

;;; blake2 variants only available since openssl 1.1.0-pre4. Will return #f before 1.1.0.
(defdigest blake2s256)
(defdigest blake2b512)

;; sha3 variants only available since 1.1.1-pre1. Will return #f before 1.1.0.
(defdigest sha3_224)
(defdigest sha3_256)
(defdigest sha3_384)
(defdigest sha3_512)
(defdigest shake128)
(defdigest shake256)

;; NB: keccak256 still not actually available as of openssl 3.0.0-alpha6. Will return #f.
(defdigest keccak256)
