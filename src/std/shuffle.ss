;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; shuffling

(import :gerbil/runtime/thread)
(export #t)

(def __shuffle-rng-seed-mx (make-mutex 'shuffle-rng-seed))

(def (%thread-default-rng)
  (let ((rs (thread-local-ref '__gerbil-shuffle-rng #f)))
    (if rs
      rs
      (let ((new-rs (make-random-source)))
        (do-with-lock __shuffle-rng-seed-mx
          (random-source-randomize! new-rs))
        (thread-local-set! '__gerbil-shuffle-rng new-rs)
        new-rs))))

(def (shuffle (lst : :list) (rng #f))
  => :list
  (vector->list
   (vector-shuffle!
    (list->vector lst)
    (or rng (%thread-default-rng)))))

(def (vector-shuffle (vec : :vector) (rng #f))
  => :vector
  (vector-shuffle! (vector-copy vec) (or rng (%thread-default-rng))))

(def (vector-shuffle! (vec : :vector) (rng #f))
  => :vector
  (def random-integer
    (random-source-make-integers (or rng (%thread-default-rng))))
  (let (len (vector-length vec))
    (do ((i 0 (##fx+ i 1)))
        ((##fx= i len) vec)
      (let* ((j (##fx+ i (random-integer (##fx- len i))))
             (iv (##vector-ref vec i)))
        (##vector-set! vec i (##vector-ref vec j))
        (##vector-set! vec j iv)))))
