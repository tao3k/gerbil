;;; -*- Gerbil -*-
;;; © fare, vyzo
;;; libcrypto public key signatures
(import :std/error
        ./error)
(cond-expand
  (,(compilation-target? C)
   (import :std/ffi
           ./libcrypto))
  (,(compilation-target? js)
   (import ./evp)))
(export #t)

(defstruct PrivKey
  ((type : :fixnum)
   (key :- :foreign))
  transparent: #f)

(defstruct PubKey
  ((type : :fixnum)
   (key :- :foreign))
  transparent: #f)

(def (generate-ed25519-key)
  => PrivKey
  (let (ctx (check-pointer generate-ed25519-key (EVP_PKEY_CTX_new_id EVP_PKEY_ED25519 #f)))
    (unwind-protect!
      (begin
        ;; 1 on success; 0 or a negative value is a failure
        (with-libcrypto-error generate-ed25519-key
          (EVP_PKEY_keygen_init ctx))
        (PrivKey EVP_PKEY_ED25519
                 (check-pointer generate-ed25519-key (EVP_PKEY_keygen ctx))))
      (foreign-release! ctx))))

(def (private-key->private-bytes (pk : PrivKey))
  => :u8vector
  (key->bytes pk.key EVP_PKEY_get_raw_private_key))

(def (private-key->public-bytes (pk : PrivKey))
  => :u8vector
  (key->bytes pk.key EVP_PKEY_get_raw_public_key))

(def (public-key->bytes (pk : PubKey))
  => :u8vector
  (key->bytes pk.key EVP_PKEY_get_raw_public_key))

(defrule (key->bytes pkey get_raw)
  (let (bytes (make-u8vector (get_raw pkey #f)))
    (with-libcrypto-error key->bytes
      (get_raw pkey bytes)
      (cut > <> 0))
    bytes))

(def (bytes->ed25519-private-key (bytes : :u8vector))
  => PrivKey
  (bytes->private-key EVP_PKEY_ED25519 bytes))

(def (bytes->ed25519-public-key (bytes : :u8vector))
  => PubKey
  (bytes->public-key EVP_PKEY_ED25519 bytes))

(def (bytes->private-key (type  : :fixnum)
                         (bytes : :u8vector))
  => PrivKey
  (PrivKey type
           (check-pointer bytes->private-key
                          (EVP_PKEY_new_raw_private_key type #f bytes))))
(def (bytes->public-key (type  : :fixnum)
                        (bytes : :u8vector))
  => PubKey
  (PubKey type
          (check-pointer bytes->public-key
                         (EVP_PKEY_new_raw_public_key type #f bytes))))

(def (digest-sign! (pk    : PrivKey)
                   (bytes : :u8vector)
                   (sig   : :u8vector := (make-u8vector 256)))
  => :u8vector
  (let (mctx (check-pointer digest-sign! (EVP_MD_CTX_new)))
    (with-libcrypto-error digest-sign! (EVP_DigestSignInit mctx pk.key))
    (let (len (with-libcrypto-error digest-sign!
                (EVP_DigestSign mctx sig bytes)))
      (when (fx< len (u8vector-length sig))
        (u8vector-shrink! sig len))
      (foreign-release! mctx)
      sig)))

;; Sign a data slice into caller-owned storage. Return the signature length without
;; shrinking the buffer, so cache-backed storage can be returned at full capacity.
(def (digest-sign-range! (pk    : PrivKey)
                        (bytes : :u8vector)
                        (start :~ (in-range-inclusive? 0 (u8vector-length bytes)) :- :fixnum)
                        (end   :~ (in-range-inclusive? start (u8vector-length bytes)) :- :fixnum)
                        (sig   : :u8vector))
  => (:- :fixnum) ; the signature length is bounded by the length of sig
  (let (mctx (check-pointer digest-sign-range! (EVP_MD_CTX_new)))
    (unwind-protect!
      (begin
        (with-libcrypto-error digest-sign-range! (EVP_DigestSignInit mctx pk.key))
        (with-libcrypto-error digest-sign-range!
          (EVP_DigestSignRange mctx sig bytes start end)))
      (foreign-release! mctx))))

;; Verify data and signature slices without allocating copies of either vector.
(def (digest-verify-range! (pk        : PubKey)
                          (bytes     : :u8vector)
                          (start     :~ (in-range-inclusive? 0 (u8vector-length bytes)) :- :fixnum)
                          (end       :~ (in-range-inclusive? start (u8vector-length bytes)) :- :fixnum)
                          (sig       : :u8vector)
                          (sig-start :~ (in-range-inclusive? 0 (u8vector-length sig)) :- :fixnum := 0)
                          (sig-end   :~ (in-range-inclusive? sig-start (u8vector-length sig)) :- :fixnum := (u8vector-length sig)))
  => :boolean
  (let (mctx (check-pointer digest-verify-range! (EVP_MD_CTX_new)))
    (unwind-protect!
      (begin
        (with-libcrypto-error digest-verify-range! (EVP_DigestVerifyInit mctx pk.key))
        (fx= 1 (EVP_DigestVerifyRange mctx sig sig-start sig-end bytes start end)))
      (foreign-release! mctx))))

(def (digest-verify! (pk    : PubKey)
                     (bytes : :u8vector)
                     (sig   : :u8vector))
  => :boolean
  (let (mctx (check-pointer digest-verify! (EVP_MD_CTX_new)))
    (with-libcrypto-error digest-verify!
      (EVP_DigestVerifyInit mctx pk.key))
    (begin0 (fx= 1 (EVP_DigestVerify mctx sig bytes))
      (foreign-release! mctx))))
