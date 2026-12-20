(import (rename-in :test/nominal-provider (Point P) (Point? P?) (point current)
                   (accept accept-rich) (callback stored-callback))
        (only-in :gerbil/runtime/error contract-violation-error?))
(export #t)

;; Re-export a type declaration whose defining identifier belongs to another
;; module. A third process must still retrieve that module's canonical P.
(def saved current
  : P)

(def (known-point?) (P? current))
(def (replace! value) (set! current value))
(def (adapt! value) (set! view value))

;; The provider's setter can invalidate a predicate established by the client.
(def (still-point? change!)
  (and (P? untyped)
       (begin (change!) (P? untyped))))

;; Both the raw constructor and the method declaration come from the provider's
;; SSI. Its optional keyword predicate is private to the provider.
(defmethod {permit P}
  (lambda (self low value cap: limit) (+ low value limit))
  interface: Gate)

(def (exercise bad)
  (let (replacement (P 11))
    (replace! replacement)
    (Point-x-set! current 13)
    (adapt! current)
    (and (check-callable-declarations accept-rich stored-callback View)
         (= (.x (make-Point 4)) 4)
         (= (current.View::value) 13)
         (= (replacement.Gate::permit 2 3) 12)
         (with-catch contract-violation-error?
           (lambda () (replacement.Gate::permit 2 1) #f))
         (with-catch contract-violation-error?
           (lambda () (replacement.Gate::permit 2 3 cap: 256) #f))
         (= (invoke values) 7)
         (known-point?) (= (Point-x current) 13)
         (not (View? current)) (is-View? current) (View? view)
         (with-catch contract-violation-error? (lambda () (replace! bad) #f))
         (eq? current replacement)
         (not (still-point? (lambda () (replace-untyped! bad)))))))
