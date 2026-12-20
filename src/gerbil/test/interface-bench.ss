;;; -*- Gerbil -*-
;;; © vyzo
;;; simple benchmark for evaluating cast and satisfies? performance
(import :gerbil/runtime/gambit
        :std/iter
        :std/interface)
(export main)

(interface A
  (a)
  (b)
  (c)
  (d))

(defstruct A-impl ())
(defmethod {a A-impl} (lambda (self) (void)) interface: A)
(defmethod {b A-impl} (lambda (self) (void)) interface: A)
(defmethod {c A-impl} (lambda (self) (void)) interface: A)
(defmethod {d A-impl} (lambda (self) (void)) interface: A)

(def (do-cast obj niters)
  (for (i (in-range niters))
    (A obj)))

(def (do-try-cast obj niters)
  (for (i (in-range niters))
    (is-A? obj)))

(def (do-check-cast obj niters)
  (let (obj (A obj))
    (for (i (in-range niters))
      (A obj))))

(def (yield-and-run caster obj niters)
  (thread-yield!)
  (caster obj niters))

(def (cast-benchmark niters nthreads caster)
  (if (> nthreads 1)
    (let ((obj (A-impl))
          (threads  []))
      (for (i (in-range nthreads))
        (set! threads (cons (spawn yield-and-run caster obj niters) threads)))
      (for (thread threads)
        (thread-join! thread)))
    (caster (A-impl) niters)))

(def (main . args)
  (match args
    (["cast" threads iters]
     (let ((threads (string->number threads))
           (iters (string->number iters)))
       (time (cast-benchmark iters threads do-cast))))
    (["try-cast" threads iters]
     (let ((threads (string->number threads))
           (iters (string->number iters)))
       (time (cast-benchmark iters threads do-try-cast))))
    (["check-cast" threads iters]
     (let ((threads (string->number threads))
           (iters (string->number iters)))
       (time (cast-benchmark iters threads do-check-cast))))))
