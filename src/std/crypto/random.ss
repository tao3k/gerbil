;;; -*- Gerbil -*-
;;; © vyzo
;;; libcrypto randomness
(export #t)

(def (random-bytes (len : :fixnum) (strength 0 : :fixnum))
  => :u8vector
  (let (bytes (make-u8vector len))
    (random-bytes! bytes strength)
    bytes))

(cond-expand
  (,(compilation-target? C)
   (import ./libcrypto
           ./error)

   (def (random-bytes! (bytes : :u8vector) (strength 0 : :fixnum))
     => :void
       (if (fx> strength 0)
         (with-libcrypto-error random-bytes!
           (RAND_bytes bytes))
         (with-libcrypto-error random-bytes!
           (RAND_priv_bytes bytes strength)))))
  (,(compilation-target? js)
   ;; getRandomValues is the same for all strengths, and limited to 64 KB
   (def (random-bytes! (bytes : :u8vector) (strength 0 : :fixnum))
     => :void
     (##inline-host-statement
      "for (let i = 0; i < @1@.@elems@.length; i += 65536) globalThis.crypto.getRandomValues(@1@.@elems@.subarray(i, i + 65536));"
      bytes))))
