;;; -*- Gerbil -*-
;;; Two distinct signatures share a unary call on a fixnum.
(import :std/test
        (only-in :gerbil/runtime/error contract-violation-error?))
(export main)

(deftype Choice (U (Fn (:t) :boolean) (Fn (:fixnum) :t)))

(def (choose flag)
  (: (if flag pair? fxzero?) Choice))

(def (optional (pred :? (Fn (:t) :boolean)))
  (and pred (pred '())))

(def (criterion (p : (U :char (Fn (:char) :boolean))))
  (if (char? p) (eq? p #\a) (p #\a)))

(def (main)
  (check ((choose #t) 0) => #f)
  (check ((choose #f) 0) => #t)
  (check (optional #f) => #f)
  (check (optional null?) => #t)
  (check (criterion #\a) => #t)
  (check (criterion char-numeric?) => #f)
  ;; Exercise the runtime entry without a known implementation.
  (for-each (lambda (f)
              (check-exception (f 42) contract-violation-error?)
              (check-exception (f (lambda (_) 'wrong)) contract-violation-error?))
            [optional criterion]))
