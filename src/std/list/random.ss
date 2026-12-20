;;; -*- Gerbil -*-
;;; © vyzo
;;; list random access
(export #t)

;; Check for a nonempty input without walking the list before length.
(def {T} (list-random-ref (lst :~ pair? : (List T)))
  => T
  (let* ((len (length lst))
         (idx (random-integer len)))
    (list-ref lst idx)))

;; TODO shuffle
