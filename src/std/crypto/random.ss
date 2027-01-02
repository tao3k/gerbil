;;; -*- Gerbil -*-
;;; © vyzo
;;; libcrypto randomness
(import :std/error)
(export #t)

(def (random-bytes (len : :fixnum) (strength 0 : :fixnum))
  => :u8vector
  (when (fx< len 0)
    (raise-bad-argument random-bytes "non-negative fixnum length" len))
  (let (bytes (make-u8vector len))
    (random-bytes! bytes strength)
    bytes))

(cond-expand
  (,(compilation-target? C)
   (import ./libcrypto
           ./error)

   (def (random-bytes! (bytes : :u8vector) (strength 0 : :fixnum))
     => :void
     (when (fx< strength 0)
       (raise-bad-argument random-bytes! "non-negative fixnum strength" strength))
     ;; the private generator; a strength of 0 is its default security strength
     (with-libcrypto-error random-bytes!
       (RAND_priv_bytes bytes strength))))
  (,(compilation-target? js)
   ;; getRandomValues is the same for all strengths, and limited to 64 KB
   (def (random-bytes! (bytes : :u8vector) (strength 0 : :fixnum))
     => :void
     (##inline-host-statement
      "for (let i = 0; i < @1@.@elems@.length; i += 65536) globalThis.crypto.getRandomValues(@1@.@elems@.subarray(i, i + 65536));"
      bytes))))
