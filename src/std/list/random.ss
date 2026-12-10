;;; -*- Gerbil -*-
;;; © vyzo
;;; list random access
(import :gerbil/runtime/thread)
(export #t)

(def __list-rng-seed-mx (make-mutex 'list-rng-seed))

(def (%thread-random-int (bound :- :fixnum)) => :fixnum
  (let ((rs (thread-local-ref '__gerbil-list-rng #f)))
    (unless rs
      (let ((new-rs (make-random-source)))
        (do-with-lock __list-rng-seed-mx
          (random-source-randomize! new-rs))
        (thread-local-set! '__gerbil-list-rng new-rs)
        (set! rs new-rs)))
    (:- ((random-source-make-integers rs) bound) :fixnum)))

(def (list-random-ref (lst : :pair))
  (let* ((len (length lst))
         (idx (%thread-random-int len)))
    (list-ref lst idx)))

;; TODO shuffle
