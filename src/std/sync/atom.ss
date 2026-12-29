;;; -*- Gerbil -*-
;;; © fare, vyzo
;;; Atoms in the style of Clojure: shared, synchronous, independent state
;;; Backed by native SRFI-230 :std/sync/atomic (wait-free deref, lock-free CAS
;;; fast path with monotonic %AtomManaged promotion for validators/watchers,
;;; and wait-free hardware fetch-add AtomicCounter).

(import :std/error
        ./atomic
        ./mutex-guard)

(export atom
        atom-deref
        (rename: Atom? atom?)
        (rename: swap! atom-swap!)
        (rename: swap-values! atom-swap-values!)
        (rename: reset! atom-reset!)
        (rename: reset-values! atom-reset-values!)
        (rename: compare-and-set! atom-compare-and-set!)
        atom-validator
        atom-validator-set!
        (rename: add-watch! atom-add-watch!)
        (rename: remove-watch! atom-remove-watch!)
        atom-increment!
        (struct-out AtomicCounter)
        increment-atomic-counter!
        increment-atomic-counter-by-1!)

;; Monotonic promotion marker: once an Atom has a validator or watcher, its
;; `box` transitions permanently from a raw value to an `%AtomManaged` wrapper
;; holding the inner `AtomicBox`, preventing any unmanaged CAS from racing with
;; validator/watcher execution while keeping `atom-deref` 100% wait-free.
(defstruct %AtomManaged ((val :- AtomicBox))
  final: #t)

(defstruct Atom
  ((mx       :- :mutex)
   (box      :- AtomicBox)
   validator
   watchers)
  final: #t)

(def (atom (initial-value (void)) validator: (validator #f))
  (let ((mx (make-mutex 'atom)))
    (if validator
      (Atom mx (make-atomic-box (%AtomManaged (make-atomic-box initial-value))) validator (hash))
      (Atom mx (make-atomic-box initial-value) #f (hash)))))

;; Wait-free acquire deref in both unmanaged and managed states.
(def (atom-deref (a : Atom))
  (let ((cur (atomic-box-ref a.box 'acquire)))
    (if (%AtomManaged? cur)
      (atomic-box-ref (%AtomManaged-val cur) 'acquire)
      cur)))

(def (atom-validator (a : Atom))
  (with-owned-mutex-wait a.mx
    a.validator))

;; Promote `a` monotonically to `%AtomManaged` under `a.mx` and return the inner
;; `AtomicBox` holding the current value.
(def (%atom-promote-locked! (a :- Atom))
  => AtomicBox
  (let loop ((cur (atomic-box-ref a.box 'acquire)))
    (if (%AtomManaged? cur)
      (%AtomManaged-val cur)
      (let* ((inner (make-atomic-box cur))
             (managed (%AtomManaged inner))
             (prev (atomic-box-compare-and-swap! a.box cur managed 'acquire-release)))
        (if (eq? prev cur)
          inner
          (begin
            (atomic-pause!)
            (loop prev)))))))

(def (atom-validator-set! (a : Atom) validator)
  (with-owned-mutex-wait a.mx
    (when validator
      (%atom-promote-locked! a))
    (set! a.validator validator)))

;; Internal helper to be called while holding `a.mx` on a promoted `%AtomManaged` atom.
(def (%update-managed-locked! (a :- Atom) (inner :- AtomicBox) new-val (values? #t))
  (let ((old-val (atomic-box-ref inner 'relaxed))
        (validator a.validator)
        (watchers a.watchers))
    (when validator
      (unless (validator new-val)
        (raise-bad-argument update-atom! "valid atom value" new-val)))
    (atomic-box-set! inner new-val 'release)
    (hash-for-each (lambda (key watch) (watch key a old-val new-val)) watchers)
    (if values?
      (values old-val new-val)
      new-val)))

(def (%swap-impl! (a : Atom) compute values?)
  (let ((box a.box))
    (let loop ((cur (atomic-box-ref box 'acquire)))
      (if (%AtomManaged? cur)
        (with-owned-mutex-wait a.mx
          (let* ((inner (%AtomManaged-val cur))
                 (old-val (atomic-box-ref inner 'relaxed)))
            (%update-managed-locked! a inner (compute old-val) values?)))
        (let* ((new-val (compute cur))
               (prev (atomic-box-compare-and-swap! box cur new-val 'acquire-release)))
          (if (eq? prev cur)
            (if values?
              (values cur new-val)
              new-val)
            (begin
              (atomic-pause!)
              (loop prev))))))))

;; analog to Clojure swap-values!, returning (values old-val new-val)
(def* swap-values!
  ((a f)
   (%swap-impl! a f #t))
  ((a f val)
   (%swap-impl! a (lambda (cur) (f cur val)) #t))
  ((a f val . rest)
   (%swap-impl! a (lambda (cur) (apply f cur val rest)) #t)))

;; same as Clojure swap!
(def* swap!
  ((a f)
   (%swap-impl! a f #f))
  ((a f val)
   (%swap-impl! a (lambda (cur) (f cur val)) #f))
  ((a f val . rest)
   (%swap-impl! a (lambda (cur) (apply f cur val rest)) #f)))

;; analog to Clojure reset-values!, returning (values old-val new-val)
(def (reset-values! (a : Atom) new-val)
  (let ((box a.box))
    (let loop ((cur (atomic-box-ref box 'acquire)))
      (if (%AtomManaged? cur)
        (with-owned-mutex-wait a.mx
          (%update-managed-locked! a (%AtomManaged-val cur) new-val #t))
        (let ((prev (atomic-box-compare-and-swap! box cur new-val 'acquire-release)))
          (if (eq? prev cur)
            (values cur new-val)
            (begin
              (atomic-pause!)
              (loop prev))))))))

;; same as Clojure reset!
(def (reset! (a : Atom) new-val)
  (let ((box a.box))
    (let loop ((cur (atomic-box-ref box 'acquire)))
      (if (%AtomManaged? cur)
        (with-owned-mutex-wait a.mx
          (%update-managed-locked! a (%AtomManaged-val cur) new-val #f))
        (let ((prev (atomic-box-compare-and-swap! box cur new-val 'acquire-release)))
          (if (eq? prev cur)
            new-val
            (begin
              (atomic-pause!)
              (loop prev))))))))

;; same as Clojure compare-and-set!
(def (compare-and-set! (a : Atom) old-val new-val)
  => :boolean
  (let ((box a.box))
    (let loop ((cur (atomic-box-ref box 'acquire)))
      => :boolean
      (cond
       ((%AtomManaged? cur)
        (if (with-owned-mutex-wait a.mx
              (let ((inner (%AtomManaged-val cur)))
                (and (eq? (atomic-box-ref inner 'relaxed) old-val)
                     (begin
                       (%update-managed-locked! a inner new-val #f)
                       #t))))
          #t
          #f))
       ((not (eq? cur old-val))
        #f)
       (else
        (let ((prev (atomic-box-compare-and-swap! box old-val new-val 'acquire-release)))
          (if (eq? prev old-val)
            #t
            (if (%AtomManaged? prev)
              (loop prev)
              #f))))))))

;; same as Clojure add-watch
(def (add-watch! (a : Atom) key fn)
  (with-owned-mutex-wait a.mx
    (%atom-promote-locked! a)
    (hash-put! a.watchers key fn)))

;; same as Clojure remove-watch
(def (remove-watch! (a : Atom) key)
  (with-owned-mutex-wait a.mx
    (hash-remove! a.watchers key)))

(def (atom-increment! atom (increment 1))
  (swap! atom + increment))

;; Wait-free hardware fetch-add counter backed by a 128B-padded SRFI-230 AtomicFxBox.
(defstruct AtomicCounter ((v :- AtomicFxBox))
  final: #t
  constructor: :init!)

(defmethod {:init! AtomicCounter}
  (lambda (self (initial-value : :fixnum := 0))
    (set! self.v (make-padded-atomic-fxbox initial-value))))

(def (increment-atomic-counter! (counter : AtomicCounter) (increment : :fixnum := 1))
  => :fixnum
  (atomic-fxbox+/fetch! counter.v increment 'acquire-release))

(def (increment-atomic-counter-by-1! (counter : AtomicCounter))
  => :fixnum
  (atomic-fxbox+/fetch! counter.v 1 'acquire-release))
