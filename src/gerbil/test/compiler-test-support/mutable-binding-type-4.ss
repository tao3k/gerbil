(import :std/test)
(def later (void))
(set! later (lambda () 1))

(def other 5)
(set! other (lambda () 2))

(def (get-local)
  (let (local (void))
    (set! local (lambda () 3))
    (local)))

(def (main)
  (check (later) => 1)
  (check (other) => 2)
  (check (get-local) => 3))
