;;; © Gerbil contributors
;;; :std/crypto/random: the private generator, at the requested strength
(import :std/test
        :std/error
        ./random)
(export random-test)

(def random-test
  (test-suite "test :std/crypto/random"
    (test-case "random-bytes fills the vector"
      (check (u8vector-length (random-bytes 64)) => 64)
      (check (u8vector-length (random-bytes 0)) => 0)
      ;; 32 random bytes are all zero with probability 2^-256
      (check (equal? (random-bytes 32) (make-u8vector 32 0)) => #f))

    (test-case "a strength the generator has is honoured"
      (check (u8vector-length (random-bytes 32 128)) => 32)
      (check (u8vector-length (random-bytes 32 256)) => 32))

    (cond-expand
      (,(compilation-target? C)
       (test-case "a strength above the generator's is an error"
         (check-exception (random-bytes 32 1024) true)))
      (else))))
