;;; -*- Gerbil -*-
package: test
(export #t)

(def {R} (retain (x : R)) => R x)
(def {R} (retain-pair (x :~ pair? : R)) => R x)

(def* {R} run
  (((thunk : (Fn () R))) => R (thunk))
  (((thunk : (Fn () R)) parameter value)
   => R
   (:- (##parameterize1 parameter value thunk) R))
  (((thunk : (Fn () R)) parameter value . rest)
   => R
   (run (cut apply run thunk rest) parameter value)))

;; Observable so the client can distinguish one check from a checked wrapper
;; calling an implementation that checks its argument again.
(def validations 0)
(def (valid-entry? value)
  (set! validations (1+ validations))
  (pair? value))

(def {T} (verified-entry (x :~ valid-entry? : T)) => T x)

(def checked-retain retain : (Fn {T} (T) T))

;; T occurs only in input positions. The returned lambda has no annotations.
(def {T} (comparing (key  : (Fn (T) :string))
                    (less : (Fn (:string :string) :boolean)))
  => (Fn (T T) :boolean)
  (lambda (x y) (less (key x) (key y))))

(def before? (comparing symbol->string string<?))

(defstruct Point (x))
(def (origin)
  => Point
  (Point 0))

(def {A B} (select-key (ignored : A) value: (value : B))
  => B
  value)
