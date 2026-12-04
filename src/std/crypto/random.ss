;;; -*- Gerbil -*-
;;; © vyzo
;;; libcrypto randomness
(import :std/error
        ./libcrypto
        ./error)
(export #t)

(def (random-bytes (len : :fixnum) (strength 0 : :fixnum))
  => :u8vector
  (when (fx< len 0)
    (raise-bad-argument random-bytes "non-negative fixnum length" len))
  (let (bytes (make-u8vector len))
    (random-bytes! bytes strength)
    bytes))

(def (random-bytes! (bytes : :u8vector) (strength 0 : :fixnum))
  => :void
  (when (fx< strength 0)
    (raise-bad-argument random-bytes! "non-negative fixnum strength" strength))
  (if (fx> strength 0)
    (with-libcrypto-error random-bytes!
      (RAND_priv_bytes bytes strength))
    (with-libcrypto-error random-bytes!
      (RAND_bytes bytes))))
