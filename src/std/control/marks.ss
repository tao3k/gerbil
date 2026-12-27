;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Native-first SRFI-226 O(1) Tail-Preserving Continuation Marks delegated
;;; directly to Gambit production's official `srfi/226` runtime module.

(import ./runtime)
(export
  make-continuation-mark-key
  continuation-mark-key?
  with-continuation-mark
  with-continuation-marks
  call-with-continuation-mark
  call-with-continuation-marks
  current-continuation-marks
  continuation-marks
  continuation-mark-set?
  continuation-mark-set->list
  continuation-mark-set->list*
  continuation-mark-set-first
  continuation-mark-set->iterator
  call-with-immediate-continuation-mark)

(extern namespace: #f
  srfi/226#make-continuation-mark-key
  srfi/226#continuation-mark-key?
  srfi/226#%call-with-continuation-mark
  srfi/226#%call-with-continuation-marks
  srfi/226#current-continuation-marks
  srfi/226#continuation-marks
  srfi/226#continuation-mark-set?
  srfi/226#continuation-mark-set->list
  srfi/226#continuation-mark-set->list*
  srfi/226#continuation-mark-set-first
  srfi/226#continuation-mark-set->iterator
  srfi/226#call-with-immediate-continuation-mark)

(def make-continuation-mark-key srfi/226#make-continuation-mark-key)
(def continuation-mark-key? srfi/226#continuation-mark-key?)
(def call-with-continuation-mark srfi/226#%call-with-continuation-mark)
(def call-with-continuation-marks srfi/226#%call-with-continuation-marks)
(def current-continuation-marks srfi/226#current-continuation-marks)
(def continuation-marks srfi/226#continuation-marks)
(def continuation-mark-set? srfi/226#continuation-mark-set?)
(def continuation-mark-set->list srfi/226#continuation-mark-set->list)
(def continuation-mark-set->list* srfi/226#continuation-mark-set->list*)
(def continuation-mark-set-first srfi/226#continuation-mark-set-first)
(def continuation-mark-set->iterator srfi/226#continuation-mark-set->iterator)
(def call-with-immediate-continuation-mark srfi/226#call-with-immediate-continuation-mark)

;; Expand directly to `srfi/226#%call-with-continuation-mark(s)` in tail position
;; so Gambit's native return-address check achieves O(1) tail-frame mark replacement.
(defrules with-continuation-mark ()
  ((_ key val expr)
   (srfi/226#%call-with-continuation-mark key val (lambda () expr))))

(defrules with-continuation-marks ()
  ((_ ((k v) ...) body ...)
   (srfi/226#%call-with-continuation-marks
    (list (cons k v) ...)
    (lambda () body ...))))
