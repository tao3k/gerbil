;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; SRFI-230 Atomic Operations backed directly by Gambit production's native
;;; kernel ##atomic-* primitives (Generational Immix GC card-marking + Yuasa
;;; SATB concurrent write barriers, immediate-only fast paths for flag/fxbox).

(import :std/error)
;; Every operation in :std/sync/atomic is O(1) straight-line with zero loops or
;; blocking; disabling interrupt polls across the module ensures callers inside
;; `(declare (not interrupts-enabled))` critical sections (e.g. Completion
;; publishing and RWLock commit/register) cannot be preempted mid-transition.
(declare (not interrupts-enabled))
(export
  memory-order
  memory-order?
  AtomicFlag
  make-atomic-flag
  make-padded-atomic-flag
  atomic-flag?
  atomic-flag-test-and-set!
  atomic-flag-clear!
  AtomicBox
  make-atomic-box
  make-padded-atomic-box
  atomic-box?
  atomic-box-ref
  atomic-box-set!
  atomic-box-swap!
  atomic-box-compare-and-swap!
  AtomicFxBox
  make-atomic-fxbox
  make-padded-atomic-fxbox
  atomic-fxbox?
  atomic-fxbox-ref
  atomic-fxbox-set!
  atomic-fxbox-swap!
  atomic-fxbox-compare-and-swap!
  atomic-fxbox+/fetch!
  atomic-fxbox-/fetch!
  atomic-fxbox-and/fetch!
  atomic-fxbox-ior/fetch!
  atomic-fxbox-xor/fetch!
  atomic-fxbox-fetch-add!
  atomic-fxbox-fetch-sub!
  atomic-fxbox-fetch-and!
  atomic-fxbox-fetch-ior!
  atomic-fxbox-fetch-xor!
  AtomicPair
  make-atomic-pair
  make-padded-atomic-pair
  atomic-pair?
  atomic-pair-ref
  atomic-pair-set!
  atomic-pair-swap!
  atomic-pair-compare-and-swap!
  atomic-fence
  atomic-fence!
  atomic-pause!)

(extern namespace: #f
  ##atomic-fence
  ##atomic-flag-test-and-set!
  ##atomic-flag-clear!
  ##atomic-box-ref
  ##atomic-box-set!
  ##atomic-box-swap!
  ##atomic-box-compare-and-swap!
  ##atomic-fxbox-set!
  ##atomic-fxbox-swap!
  ##atomic-fxbox-compare-and-swap!
  ##atomic-fxbox+/fetch!
  ##atomic-fxbox-/fetch!
  ##atomic-fxbox-and/fetch!
  ##atomic-fxbox-ior/fetch!
  ##atomic-fxbox-xor/fetch!
  ##atomic-pair-ref
  ##atomic-pair-compare-and-swap!)

;;; Memory Order Protocol (SRFI-230)
;;;   0 = relaxed
;;;   1 = acquire
;;;   2 = release
;;;   3 = acquire-release
;;;   4 = sequentially-consistent

(defsyntax (memory-order stx)
  (syntax-case stx ()
    ((_ sym)
     (let ((s (stx-e #'sym)))
       (if (memq s '(relaxed acquire release acquire-release sequentially-consistent))
         #''sym
         (raise-syntax-error #f "invalid SRFI-230 memory-order" stx #'sym))))))

(def (memory-order? obj)
  => :boolean
  (and (symbol? obj)
       (or (eq? obj 'relaxed)
           (eq? obj 'acquire)
           (eq? obj 'release)
           (eq? obj 'acquire-release)
           (eq? obj 'sequentially-consistent))))

(defrule (order->code order-expr where)
  (let ((__ord order-expr))
    (cond
     ((eq? __ord 'sequentially-consistent) 4)
     ((eq? __ord 'acquire) 1)
     ((eq? __ord 'release) 2)
     ((eq? __ord 'acquire-release) 3)
     ((eq? __ord 'relaxed) 0)
     (else (raise-bad-argument where "SRFI-230 memory-order" __ord)))))

;;;----------------------------------------------------------------------------
;;; Opaque disjoint atomic types (slot 1 is the atomic ___SCMOBJ word).
;;; Cache-line-isolated subtypes extend each base type with 15 padding words
;;; (128 bytes total on 64-bit: full Apple Silicon 128B and x86-64 2x64B
;;; false-sharing isolation) while preserving slot 1 layout and predicates.
;;;----------------------------------------------------------------------------

(defstruct AtomicFlag (state)
  name: atomic-flag)

(defstruct (PaddedAtomicFlag AtomicFlag)
  (p0 p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14)
  name: padded-atomic-flag
  final: #t)

(def atomic-flag? AtomicFlag?)

(defstruct AtomicBox (val)
  name: atomic-box)

(defstruct (PaddedAtomicBox AtomicBox)
  (p0 p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14)
  name: padded-atomic-box
  final: #t)

(def atomic-box? AtomicBox?)

(defstruct AtomicFxBox (val)
  name: atomic-fxbox)

(defstruct (PaddedAtomicFxBox AtomicFxBox)
  (p0 p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14)
  name: padded-atomic-fxbox
  final: #t)

(def atomic-fxbox? AtomicFxBox?)

(defstruct AtomicPair (cell)
  name: atomic-pair)

(defstruct (PaddedAtomicPair AtomicPair)
  (p0 p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14)
  name: padded-atomic-pair
  final: #t)

(def atomic-pair? AtomicPair?)

;;;----------------------------------------------------------------------------
;;; Memory fence
;;;----------------------------------------------------------------------------

(def (atomic-fence (mo : :symbol := 'sequentially-consistent))
  => :void
  (##atomic-fence (order->code mo 'atomic-fence))
  (void))

(def atomic-fence! atomic-fence)

;; Architecture-appropriate hardware spin-wait hint (ARM64 yield/isb, x86 pause).
;; Checks compiled vs interpreted once at load time so source-interpreted
;; bootstrap (`build.sh stdlib`) never evaluates `##c-code`, while compiled
;; `.o1` modules execute inline `___CPU_RELAX()`.
(cond-expand
  (gerbil-smp
   (extern %atomic-pause!)
   (begin-foreign
     (namespace ("std/sync/atomic#" %atomic-pause! %compiled?))
     (define %compiled? (##not (##interp-procedure? (lambda () #f))))
     (define (%atomic-pause!)
       (declare (not interrupts-enabled))
       (if %compiled?
         (##c-code "___CPU_RELAX(); ___RESULT = ___VOID;")
         (##void))))
   (def (atomic-pause!)
     => :void
     (%atomic-pause!)))
  (else
   (def (atomic-pause!)
     => :void
     (void))))

;;;----------------------------------------------------------------------------
;;; Atomic flags
;;;----------------------------------------------------------------------------

(def (make-atomic-flag)
  => AtomicFlag
  (make-AtomicFlag 0))

(def (make-padded-atomic-flag)
  => AtomicFlag
  (make-PaddedAtomicFlag 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0))

(def (atomic-flag-test-and-set! (flag : AtomicFlag) (mo : :symbol := 'sequentially-consistent))
  => (:- :boolean)
  (##atomic-flag-test-and-set! flag (order->code mo 'atomic-flag-test-and-set!)))

(def (atomic-flag-clear! (flag : AtomicFlag) (mo : :symbol := 'sequentially-consistent))
  => :void
  (##atomic-flag-clear! flag (order->code mo 'atomic-flag-clear!))
  (void))

;;;----------------------------------------------------------------------------
;;; Atomic boxes
;;;----------------------------------------------------------------------------

(def (make-atomic-box obj)
  => AtomicBox
  (make-AtomicBox obj))

(def (make-padded-atomic-box obj)
  => AtomicBox
  (make-PaddedAtomicBox obj 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0))

(def (atomic-box-ref (box : AtomicBox) (mo : :symbol := 'sequentially-consistent))
  (##atomic-box-ref box (order->code mo 'atomic-box-ref)))

(def (atomic-box-set! (box : AtomicBox) obj (mo : :symbol := 'sequentially-consistent))
  => :void
  (##atomic-box-set! box obj (order->code mo 'atomic-box-set!))
  (void))

(def (atomic-box-swap! (box : AtomicBox) obj (mo : :symbol := 'sequentially-consistent))
  (##atomic-box-swap! box obj (order->code mo 'atomic-box-swap!)))

(def (atomic-box-compare-and-swap! (box : AtomicBox) expected desired
                                   (mo : :symbol := 'sequentially-consistent))
  (##atomic-box-compare-and-swap!
   box expected desired (order->code mo 'atomic-box-compare-and-swap!)))

;;;----------------------------------------------------------------------------
;;; Atomic fixnum boxes (immediate-only primitives: zero SATB/WB tax)
;;;----------------------------------------------------------------------------

(def (make-atomic-fxbox (fx : :fixnum))
  => AtomicFxBox
  (make-AtomicFxBox fx))

(def (make-padded-atomic-fxbox (fx : :fixnum))
  => AtomicFxBox
  (make-PaddedAtomicFxBox fx 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0))

(def (atomic-fxbox-ref (fxbox : AtomicFxBox) (mo : :symbol := 'sequentially-consistent))
  => (:- :fixnum)
  (##atomic-box-ref fxbox (order->code mo 'atomic-fxbox-ref)))

(def (atomic-fxbox-set! (fxbox : AtomicFxBox) (fx : :fixnum)
                        (mo : :symbol := 'sequentially-consistent))
  => :void
  (##atomic-fxbox-set! fxbox fx (order->code mo 'atomic-fxbox-set!))
  (void))

(def (atomic-fxbox-swap! (fxbox : AtomicFxBox) (fx : :fixnum)
                         (mo : :symbol := 'sequentially-consistent))
  => (:- :fixnum)
  (##atomic-fxbox-swap! fxbox fx (order->code mo 'atomic-fxbox-swap!)))

(def (atomic-fxbox-compare-and-swap! (fxbox : AtomicFxBox)
                                     (expected : :fixnum)
                                     (desired : :fixnum)
                                     (mo : :symbol := 'sequentially-consistent))
  => (:- :fixnum)
  (##atomic-fxbox-compare-and-swap!
   fxbox expected desired (order->code mo 'atomic-fxbox-compare-and-swap!)))

(def (atomic-fxbox+/fetch! (fxbox : AtomicFxBox) (delta : :fixnum)
                           (mo : :symbol := 'sequentially-consistent))
  => (:- :fixnum)
  (##atomic-fxbox+/fetch! fxbox delta (order->code mo 'atomic-fxbox+/fetch!)))

(def (atomic-fxbox-/fetch! (fxbox : AtomicFxBox) (delta : :fixnum)
                           (mo : :symbol := 'sequentially-consistent))
  => (:- :fixnum)
  (##atomic-fxbox-/fetch! fxbox delta (order->code mo 'atomic-fxbox-/fetch!)))

(def (atomic-fxbox-and/fetch! (fxbox : AtomicFxBox) (mask : :fixnum)
                              (mo : :symbol := 'sequentially-consistent))
  => (:- :fixnum)
  (##atomic-fxbox-and/fetch! fxbox mask (order->code mo 'atomic-fxbox-and/fetch!)))

(def (atomic-fxbox-ior/fetch! (fxbox : AtomicFxBox) (mask : :fixnum)
                              (mo : :symbol := 'sequentially-consistent))
  => (:- :fixnum)
  (##atomic-fxbox-ior/fetch! fxbox mask (order->code mo 'atomic-fxbox-ior/fetch!)))

(def (atomic-fxbox-xor/fetch! (fxbox : AtomicFxBox) (mask : :fixnum)
                              (mo : :symbol := 'sequentially-consistent))
  => (:- :fixnum)
  (##atomic-fxbox-xor/fetch! fxbox mask (order->code mo 'atomic-fxbox-xor/fetch!)))

(def atomic-fxbox-fetch-add! atomic-fxbox+/fetch!)
(def atomic-fxbox-fetch-sub! atomic-fxbox-/fetch!)
(def atomic-fxbox-fetch-and! atomic-fxbox-and/fetch!)
(def atomic-fxbox-fetch-ior! atomic-fxbox-ior/fetch!)
(def atomic-fxbox-fetch-xor! atomic-fxbox-xor/fetch!)

;;;----------------------------------------------------------------------------
;;; Atomic pairs (immutable pair pointer swap: wait-free ref/set!/swap!,
;;; lock-free linearizable CAS, DRF-0 acquire cell load, zero tearing/ABA)
;;;----------------------------------------------------------------------------

(def (make-atomic-pair a b)
  => AtomicPair
  (make-AtomicPair (##cons a b)))

(def (make-padded-atomic-pair a b)
  => AtomicPair
  (make-PaddedAtomicPair (##cons a b) 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0))

(def (atomic-pair-ref (ap : AtomicPair) (mo : :symbol := 'sequentially-consistent))
  => (Values :t :t)
  (let ((cell (##atomic-pair-ref ap (order->code mo 'atomic-pair-ref))))
    (values (##car cell) (##cdr cell))))

(def (atomic-pair-set! (ap : AtomicPair) a b (mo : :symbol := 'sequentially-consistent))
  => :void
  (##atomic-box-set! ap (##cons a b) (order->code mo 'atomic-pair-set!))
  (void))

(def (atomic-pair-swap! (ap : AtomicPair) a b (mo : :symbol := 'sequentially-consistent))
  => (Values :t :t)
  (let* ((code (order->code mo 'atomic-pair-swap!))
         (swap-code (cond ((fx= code 0) 1) ; relaxed -> acquire before car/cdr
                          ((fx= code 2) 3) ; release -> acq-rel before car/cdr
                          (else code)))
         (old (##atomic-box-swap! ap (##cons a b) swap-code)))
    (values (##car old) (##cdr old))))

(def (atomic-pair-compare-and-swap! (ap : AtomicPair) exp-a exp-b new-a new-b
                                    (mo : :symbol := 'sequentially-consistent))
  => (Values :t :t)
  (let* ((code (order->code mo 'atomic-pair-compare-and-swap!))
         (cur (##atomic-pair-ref ap code)))
    ;; Lazy cons allocation: 0 heap allocations when current pair mismatches.
    (if (and (eq? (##car cur) exp-a)
             (eq? (##cdr cur) exp-b))
      (let ((old (##atomic-pair-compare-and-swap!
                  ap exp-a exp-b (##cons new-a new-b) code)))
        (values (##car old) (##cdr old)))
      (values (##car cur) (##cdr cur)))))
