(import :std/test
        (only-in :gerbil/runtime/error contract-violation-error?))

(deftype @B B)
(deftype @C C)
(defclass A ((x : @B)))
(defclass B ((y : @C)))
(defclass C (z))

(defmethod {do-it C}
  (lambda (self a b)
    (+ (* a self.z) b)))

(interface Scale
  (scale (low : :fixnum)
         (high :~ (lambda (n) (and (fixnum? n) (>= n low)))))
  => :fixnum)

(def method-entries 0)
(defmethod {scale C}
  (lambda (self low high)
    (set! method-entries (fx1+ method-entries))
    (fx+ (fx+ self.z low) high))
  interface: Scale)

;; A callable slot with this exact name wins over the visible interface.
(defstruct Callable (Scale::scale))
(def (as-c (x : C))
  => C
  x)
(def* select
  ((x) => C (as-c x))
  ((x y) => B (B y: y)))
(def global-c (make-C z: 8))

(def (main)
  (let* ((c (C z: 3))
         (b (B y: c))
         (a (A x: b)))
    (using (a :- A)
      (check a.x =>  b)
      (check a.x.y => c)
      (check {a.x.y.do-it 1 2} => 5))
    (check a.x.y.z => 3)
    (check global-c.z => 8)
    (let (val (select c))
      (check val.z => 3)
      (set! val 42)
      (check-exception val.z exception?))
    (let (val (select #f c))
      (check val.y.z => 3))
    (let (count 0)
      (check (.x.y.z (begin (set! count (fx1+ count)) (: a A))) => 3)
      (check count => 1))
    (check (.z (as-c c)) => 3)
    (check (a.x.y.Scale::scale 1 2) => 6)
    (check (.Scale::scale (Scale c) 1 2) => 6)
    (check-exception (c.Scale::scale 3 2) contract-violation-error?)
    (let (wrapper (Scale c))
      (using (wrapper :- Scale)
        (check-exception (wrapper.scale 3 2) contract-violation-error?)))
    (check method-entries => 2)
    (let (val (make-Callable list))
      (check (val.Scale::scale 'slot) => '(slot))
      (check (procedure? val.Scale::scale) => #t)
      (set! val.Scale::scale vector)
      (check (val.Scale::scale 'slot) => '#(slot)))))
