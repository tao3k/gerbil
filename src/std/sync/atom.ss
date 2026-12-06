;;; -*- Gerbil -*-
;;; © fare, vyzo
;;; Atoms in the style of clojure: shared, synchronous, independent state

;; NB: Compared to the Clojure atom API, we:
;; - Do not support the meta field and the functions alter-meta! reset-meta!
;; - Replace swap-vals! and reset-vals! by swap-values! and reset-values!
;;   returning values rather than vectors.
;; - Rename add-watch and remove-watch to add-watch! and remove-watch!
;; - Do not have generic functions that work on multiple kinds of "references"
;;   but only one set of functions for atoms.
;; - Also export atom-increment! and atomic-counter for the common case.

(import :std/error
        :gerbil/runtime/util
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
        atomic-counter-ref
        atomic-counter-set!
        increment-atomic-counter!
        increment-atomic-counter-by-1!)

;; Linearizable Lock-Free-to-Managed Atom Architecture (verified by Model 30):
;;   - Fast mode: `Atom.val` holds the raw user value directly (zero wrapper,
;;     zero mutex, zero hash-table allocation). Every fast-path mutation
;;     (`swap!`, `swap-values!`, `reset!`, `reset-values!`, `compare-and-set!`,
;;     `atom-increment!`) updates `Atom.val` exclusively via single-word CAS
;;     (`old -> new`).
;;   - Monotonic promotion (`%atom-promote-managed!`): on first `add-watch!` or
;;     non-#f `atom-validator-set!` (or construction with `validator:`), CAS
;;     atomically replaces raw `Atom.val` with an unforgeable `%AtomManaged`
;;     box. Once promoted, NO in-flight fast-path CAS can succeed because `old`
;;     is never a `%AtomManaged`, eliminating validator-bypass TOCTOU,
;;     watcher-bypass TOCTOU, and fast-vs-locked clobber races.
;;   - Managed mode: all mutations serialize under owned `with-owned-mutex-wait`
;;     (`box.mx`), validate before release-storing `box.val` (keeping
;;     `atom-deref` wait-free), snapshot the immutable CoW `watchers` alist,
;;     release `box.mx`, and invoke watchers outside the lock (re-entrant safe).
(defstruct Atom (val)
  final: #t)

(defstruct %AtomManaged
  ((mx :- :mutex)
   val
   validator
   watchers)
  final: #t)

;; 1-cycle inline tag check: rejects immediates/pairs/vectors/strings with zero
;; call or memory load, and checks exact final type identity in one pointer eq?.
(defrule (%atom-managed? v)
  (let ((__v v))
    (and (##structure? __v)
         (##eq? (##structure-type __v) %AtomManaged::t))))

(def (atom (initial-value (void)) validator: (validator #f))
  (if validator
    (begin
      (unless (procedure? validator)
        (raise-bad-argument atom "procedure or #f validator" validator))
      (unless (validator initial-value)
        (raise-bad-argument atom "invalid initial atom value" initial-value))
      (Atom (%AtomManaged (make-mutex 'atom) initial-value validator '())))
    (Atom initial-value)))

(def (%atom-promote-managed! (a :- Atom))
  => %AtomManaged
  (let ((cur (struct-atomic-ref Atom a val acquire)))
    (if (%atom-managed? cur)
      (:- cur %AtomManaged)
      (let ((cand (%AtomManaged (make-mutex 'atom) cur #f '())))
        (let loop ((v cur))
          (if (%atom-managed? v)
            (:- v %AtomManaged)
            (begin
              (struct-atomic-set! %AtomManaged cand val v release)
              (let ((prev (struct-atomic-cas! Atom a val v cand acquire-release)))
                (if (##eq? prev v)
                  cand
                  (begin
                    (__cpu-relax!)
                    (loop prev)))))))))))

;; Persistent CoW alist helpers for `%AtomManaged.watchers` (`equal?` keys).
(def (%watchers-put ws key fn)
  (let loop ((xs ws) (prefix '()))
    (cond
     ((##null? xs)
      (cons (cons key fn) ws))
     ((equal? (##caar xs) key)
      (let rebuild ((p prefix) (res (cons (cons key fn) (##cdr xs))))
        (if (##null? p)
          res
          (rebuild (##cdr p) (cons (##car p) res)))))
     (else
      (loop (##cdr xs) (cons (##car xs) prefix))))))

(def (%watchers-remove ws key)
  (let loop ((xs ws) (prefix '()))
    (cond
     ((##null? xs) ws)
     ((equal? (##caar xs) key)
      (let rebuild ((p prefix) (res (##cdr xs)))
        (if (##null? p)
          res
          (rebuild (##cdr p) (cons (##car p) res)))))
     (else
      (loop (##cdr xs) (cons (##car xs) prefix))))))

(def (%notify-watchers (a :- Atom) ws old new)
  (let loop ((xs ws))
    (when (##pair? xs)
      (let ((entry (##car xs)))
        ((##cdr entry) (##car entry) a old new))
      (loop (##cdr xs)))))

;; Commit `new-val` inside owned `box.mx`; caller notifies returned CoW `ws` outside lock.
(def (%managed-commit-locked! (box :- %AtomManaged) new-val)
  (let ((validator (&%AtomManaged-validator box)))
    (when validator
      (unless (validator new-val)
        (raise-bad-argument update-atom! "valid atom value" new-val)))
    (let ((old (&%AtomManaged-val box))
          (ws (&%AtomManaged-watchers box)))
      (struct-atomic-set! %AtomManaged box val new-val release)
      (values old new-val ws))))

;; Wait-free SRFI-230 acquire load in both Fast and Managed modes.
(def (atom-deref (a : Atom))
  (let ((v (struct-atomic-ref Atom a val acquire)))
    (if (%atom-managed? v)
      (struct-atomic-ref %AtomManaged (:- v %AtomManaged) val acquire)
      v)))

(def (atom-validator (a : Atom))
  (let ((v (struct-atomic-ref Atom a val acquire)))
    (if (%atom-managed? v)
      (struct-atomic-ref %AtomManaged (:- v %AtomManaged) validator acquire)
      #f)))

(def (atom-validator-set! (a : Atom) v)
  (when (and v (not (procedure? v)))
    (raise-bad-argument atom-validator-set! "procedure or #f validator" v))
  (let ((cur (struct-atomic-ref Atom a val acquire)))
    (cond
     ((%atom-managed? cur)
      (let ((box (:- cur %AtomManaged)))
        (with-owned-mutex-wait (&%AtomManaged-mx box)
          (when v
            (let ((val (&%AtomManaged-val box)))
              (unless (v val)
                (raise-bad-argument atom-validator-set! "current atom value fails validator" val))))
          (struct-atomic-set! %AtomManaged box validator v release))))
     (v
      (let ((box (%atom-promote-managed! a)))
        (with-owned-mutex-wait (&%AtomManaged-mx box)
          (let ((val (&%AtomManaged-val box)))
            (unless (v val)
              (raise-bad-argument atom-validator-set! "current atom value fails validator" val)))
          (struct-atomic-set! %AtomManaged box validator v release))))
     (else (void)))))

;; analog to Clojure swap-values!, but returning (values old-val new-val) rather than [old-val new-val]
;; In managed mode, compute `f` outside `box.mx` on an acquire snapshot and verify
;; eq? identity on commit, eliminating self-re-entrant clobber/deadlock and ABBA deadlock (Model 64).
(def* swap-values!
  (((a : Atom) f)
   (let loop ()
     (let ((old (struct-atomic-ref Atom a val acquire)))
       (if (%atom-managed? old)
         (let ((box (:- old %AtomManaged)))
           (let mloop ()
             (let* ((cur (struct-atomic-ref %AtomManaged box val acquire))
                    (new (f cur)))
               (let-values (((ok? ov nv ws)
                             (with-owned-mutex-wait (&%AtomManaged-mx box)
                               (if (##eq? (&%AtomManaged-val box) cur)
                                 (let-values (((o n w) (%managed-commit-locked! box new)))
                                   (values #t o n w))
                                 (values #f #f #f '())))))
                 (if ok?
                   (begin
                     (when (##pair? ws) (%notify-watchers a ws ov nv))
                     (values ov nv))
                   (begin (__cpu-relax!) (mloop)))))))
         (let ((new (f old)))
           (if (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old)
             (values old new)
             (begin (__cpu-relax!) (loop))))))))
  (((a : Atom) f val)
   (let loop ()
     (let ((old (struct-atomic-ref Atom a val acquire)))
       (if (%atom-managed? old)
         (let ((box (:- old %AtomManaged)))
           (let mloop ()
             (let* ((cur (struct-atomic-ref %AtomManaged box val acquire))
                    (new (f cur val)))
               (let-values (((ok? ov nv ws)
                             (with-owned-mutex-wait (&%AtomManaged-mx box)
                               (if (##eq? (&%AtomManaged-val box) cur)
                                 (let-values (((o n w) (%managed-commit-locked! box new)))
                                   (values #t o n w))
                                 (values #f #f #f '())))))
                 (if ok?
                   (begin
                     (when (##pair? ws) (%notify-watchers a ws ov nv))
                     (values ov nv))
                   (begin (__cpu-relax!) (mloop)))))))
         (let ((new (f old val)))
           (if (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old)
             (values old new)
             (begin (__cpu-relax!) (loop))))))))
  (((a : Atom) f val . rest)
   (let loop ()
     (let ((old (struct-atomic-ref Atom a val acquire)))
       (if (%atom-managed? old)
         (let ((box (:- old %AtomManaged)))
           (let mloop ()
             (let* ((cur (struct-atomic-ref %AtomManaged box val acquire))
                    (new (apply f cur val rest)))
               (let-values (((ok? ov nv ws)
                             (with-owned-mutex-wait (&%AtomManaged-mx box)
                               (if (##eq? (&%AtomManaged-val box) cur)
                                 (let-values (((o n w) (%managed-commit-locked! box new)))
                                   (values #t o n w))
                                 (values #f #f #f '())))))
                 (if ok?
                   (begin
                     (when (##pair? ws) (%notify-watchers a ws ov nv))
                     (values ov nv))
                   (begin (__cpu-relax!) (mloop)))))))
         (let ((new (apply f old val rest)))
           (if (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old)
             (values old new)
             (begin (__cpu-relax!) (loop)))))))))

(def* swap-value!
  (((a : Atom) f)
   (let loop ()
     (let ((old (struct-atomic-ref Atom a val acquire)))
       (if (%atom-managed? old)
         (let ((box (:- old %AtomManaged)))
           (let mloop ()
             (let* ((cur (struct-atomic-ref %AtomManaged box val acquire))
                    (new (f cur)))
               (let-values (((ok? ov nv ws)
                             (with-owned-mutex-wait (&%AtomManaged-mx box)
                               (if (##eq? (&%AtomManaged-val box) cur)
                                 (let-values (((o n w) (%managed-commit-locked! box new)))
                                   (values #t o n w))
                                 (values #f #f #f '())))))
                 (if ok?
                   (begin
                     (when (##pair? ws) (%notify-watchers a ws ov nv))
                     nv)
                   (begin (__cpu-relax!) (mloop)))))))
         (let ((new (f old)))
           (if (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old)
             new
             (begin (__cpu-relax!) (loop))))))))
  (((a : Atom) f val)
   (let loop ()
     (let ((old (struct-atomic-ref Atom a val acquire)))
       (if (%atom-managed? old)
         (let ((box (:- old %AtomManaged)))
           (let mloop ()
             (let* ((cur (struct-atomic-ref %AtomManaged box val acquire))
                    (new (f cur val)))
               (let-values (((ok? ov nv ws)
                             (with-owned-mutex-wait (&%AtomManaged-mx box)
                               (if (##eq? (&%AtomManaged-val box) cur)
                                 (let-values (((o n w) (%managed-commit-locked! box new)))
                                   (values #t o n w))
                                 (values #f #f #f '())))))
                 (if ok?
                   (begin
                     (when (##pair? ws) (%notify-watchers a ws ov nv))
                     nv)
                   (begin (__cpu-relax!) (mloop)))))))
         (let ((new (f old val)))
           (if (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old)
             new
             (begin (__cpu-relax!) (loop))))))))
  (((a : Atom) f val . rest)
   (let loop ()
     (let ((old (struct-atomic-ref Atom a val acquire)))
       (if (%atom-managed? old)
         (let ((box (:- old %AtomManaged)))
           (let mloop ()
             (let* ((cur (struct-atomic-ref %AtomManaged box val acquire))
                    (new (apply f cur val rest)))
               (let-values (((ok? ov nv ws)
                             (with-owned-mutex-wait (&%AtomManaged-mx box)
                               (if (##eq? (&%AtomManaged-val box) cur)
                                 (let-values (((o n w) (%managed-commit-locked! box new)))
                                   (values #t o n w))
                                 (values #f #f #f '())))))
                 (if ok?
                   (begin
                     (when (##pair? ws) (%notify-watchers a ws ov nv))
                     nv)
                   (begin (__cpu-relax!) (mloop)))))))
         (let ((new (apply f old val rest)))
           (if (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old)
             new
             (begin (__cpu-relax!) (loop)))))))))

;; same as Clojure swap!
(def* swap!
  (((a : Atom) f)
   (swap-value! a f))
  (((a : Atom) f val)
   (swap-value! a f val))
  (((a : Atom) f val . rest)
   (apply swap-value! a f val rest)))

;; analog to Clojure reset-values!, but returning (values old-val new-val) rather than [old-val new-val]
(def (reset-values! (a : Atom) new-val)
  (let loop ()
    (let ((old (struct-atomic-ref Atom a val acquire)))
      (if (%atom-managed? old)
        (let ((box (:- old %AtomManaged)))
          (let-values (((ov nv ws)
                        (with-owned-mutex-wait (&%AtomManaged-mx box)
                          (%managed-commit-locked! box new-val))))
            (when (##pair? ws) (%notify-watchers a ws ov nv))
            (values ov nv)))
        (if (##eq? (struct-atomic-cas! Atom a val old new-val acquire-release) old)
          (values old new-val)
          (begin (__cpu-relax!) (loop)))))))

;; same as Clojure reset!
(def (reset! (a : Atom) new-val)
  (let loop ()
    (let ((old (struct-atomic-ref Atom a val acquire)))
      (if (%atom-managed? old)
        (let ((box (:- old %AtomManaged)))
          (let-values (((ov nv ws)
                        (with-owned-mutex-wait (&%AtomManaged-mx box)
                          (%managed-commit-locked! box new-val))))
            (when (##pair? ws) (%notify-watchers a ws ov nv))
            nv))
        (if (##eq? (struct-atomic-cas! Atom a val old new-val acquire-release) old)
          new-val
          (begin (__cpu-relax!) (loop)))))))

;; same as Clojure compare-and-set!
(def (compare-and-set! (a : Atom) old-val new-val)
  (let loop ()
    (let ((cur (struct-atomic-ref Atom a val acquire)))
      (if (%atom-managed? cur)
        (let ((box (:- cur %AtomManaged)))
          (let-values (((ok? ov nv ws)
                        (with-owned-mutex-wait (&%AtomManaged-mx box)
                          (if (eq? (&%AtomManaged-val box) old-val)
                            (let-values (((o n w) (%managed-commit-locked! box new-val)))
                              (values #t o n w))
                            (values #f #f #f '())))))
            (when (and ok? (##pair? ws))
              (%notify-watchers a ws ov nv))
            ok?))
        (if (##not (##eq? cur old-val))
          #f
          (let ((prev (struct-atomic-cas! Atom a val old-val new-val acquire-release)))
            (cond
             ((##eq? prev old-val) #t)
             ((%atom-managed? prev) (loop))
             (else #f))))))))

;; same as Clojure add-watch
(def (add-watch! (a : Atom) key fn)
  (let ((box (%atom-promote-managed! a)))
    (with-owned-mutex-wait (&%AtomManaged-mx box)
      (set! (&%AtomManaged-watchers box)
        (%watchers-put (&%AtomManaged-watchers box) key fn)))))

;; same as Clojure remove-watch (monotonic: never demotes %AtomManaged!)
(def (remove-watch! (a : Atom) key)
  (let ((cur (struct-atomic-ref Atom a val acquire)))
    (when (%atom-managed? cur)
      (let ((box (:- cur %AtomManaged)))
        (with-owned-mutex-wait (&%AtomManaged-mx box)
          (set! (&%AtomManaged-watchers box)
            (%watchers-remove (&%AtomManaged-watchers box) key)))))))

(def (atom-increment! (a : Atom) (increment 1))
  (let loop ()
    (let ((old (struct-atomic-ref Atom a val acquire)))
      (if (%atom-managed? old)
        (let ((box (:- old %AtomManaged)))
          (let-values (((ov nv ws)
                        (with-owned-mutex-wait (&%AtomManaged-mx box)
                          (%managed-commit-locked! box (+ (&%AtomManaged-val box) increment)))))
            (when (##pair? ws) (%notify-watchers a ws ov nv))
            nv))
        (let ((new (+ old increment)))
          (if (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old)
            new
            (begin (__cpu-relax!) (loop))))))))

(defstruct AtomicCounter (v) final: #t constructor: :init!)
(defmethod {:init! AtomicCounter}
  (lambda (self (initial-value : :fixnum := 0))
    (struct-instance-init! self (vector initial-value))))

(def (atomic-counter-ref (counter : AtomicCounter)) => :fixnum
  (:- (__atomic-fx-load (AtomicCounter-v counter) 0 (__memory-order-code acquire)) :fixnum))

(def (atomic-counter-set! (counter : AtomicCounter) (val : :fixnum)) => :void
  (__atomic-fx-store! (AtomicCounter-v counter) 0 val (__memory-order-code release))
  (void))

;; Single-instruction hardware atomic fetch-add (ldaddal / lock xadd) via C23 SRFI-230.
(def (increment-atomic-counter! (counter : AtomicCounter) (increment : :fixnum := 1)) => :fixnum
  (:- (__atomic-fx-fetch-add! (AtomicCounter-v counter) 0 increment (__memory-order-code acquire-release)) :fixnum))

(def (increment-atomic-counter-by-1! (counter : AtomicCounter)) => :fixnum
  (:- (__atomic-fx-fetch-add! (AtomicCounter-v counter) 0 1 (__memory-order-code acquire-release)) :fixnum))
