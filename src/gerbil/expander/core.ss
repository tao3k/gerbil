;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil/expander driver
prelude: "../core"
package: gerbil/expander
namespace: gx

(export #t)
(import "common" "stx"
        (only-in "../runtime/util"
                 __atomic-slot-load __atomic-slot-exchange!
                 __atomic-fence-release! __memory-order-code))
(extern namespace: #f
  ##primordial-thread
  __compile-top __compile-top-source __eval-import
  HashTable::t symbol-hash-table::t make-symbol-hash-table symbolic-hash unused-obj
  make-local-symbolic-hash-table make-symbolic-hash-table/unseeded
  symbolic-table-ref symbolic-table-set! make-symbolic-table raw-table-for-each
  __gc-table::t make-gc-table gc-table-ref gc-table-set! gc-table-clear!)
(declare (not safe))

;; Inlined direct power-of-2 bitmask probe for `symbol-hash-table::t` with a
;; verified `symbol?` key: 1-branch-on-hit, zero cross-module calls, and exact
;; tombstone handling (since a symbol key can never be `eq?` to `deleted-obj`).
(defrules fast-symtab-ref/u ()
  ((_ symtab key default unused)
   (let ((vec (##unchecked-structure-ref symtab 1 #f #f))
         (seed (##unchecked-structure-ref symtab 6 #f #f)))
     (let ((size (##vector-length vec)))
       (if (fxzero? size)
         default
         (let* ((h (fxxor (##symbol-hash key) seed))
                (mask (fx- size 1))
                (start (fxand (fxarithmetic-shift-left h 1) (fx- size 2))))
           (let loop ((probe start) (i 1))
             (let ((k (##vector-ref vec probe)))
               (cond
                ((##eq? k key)
                 (##vector-ref vec (fx+ probe 1)))
                ((##eq? k unused)
                 default)
                (else
                 (loop (fxand (fx+ probe (fxarithmetic-shift-left i 1)) mask)
                       (fx+ i 1))))))))))))

(defrules fast-symtab-ref ()
  ((_ symtab key default)
   (let ((unused unused-obj))
     (fast-symtab-ref/u symtab key default unused))))

;;; expander environment
(def current-expander-context
  (make-parameter #f))
(def current-expander-marks
  (make-parameter []))
(def current-expander-phi
  (make-parameter 0))
(def current-expander-path
  (make-parameter []))
(def current-expander-included-files
  (make-parameter #f))

(def current-expander-eval
  (make-parameter #f))
(def current-expander-compile
  (make-parameter #f))

(def current-expander-module-eval
  (make-parameter #f))
(def current-expander-module-import
  (make-parameter #f))
(def current-expander-module-prelude
  (make-parameter #f))

(def current-expander-allow-rebind?
  (make-parameter #f))

(def current-expander-compiling?
  (make-parameter #f))

(def current-compilation-target
  (make-parameter #f))

;; Per-expansion thread-private resolution cache for strictly immutable `'frozen`
;; contexts (`#(epoch gc-table mru0-ctx mru0-ctab mru1-ctx mru1-ctab)`), guarded
;; by the global monotonic invalidation epoch (`inv_EpochGuardSound`, `inv_MruCoherentWithEpoch`).
;; Stored in a thread-private wait-free L1 + 16-shard weak-key table rather than
;; Gambit's dynamic environment so the hot resolution working set (`phi`, `ctx`,
;; `marks`) stays within Gambit's 3-slot `##dynamic-ref` MRU cache and spawned
;; child threads never inherit a parent thread's mutable cache.
(def __primordial-expander-lazy-cache-cell (##vector #f))
(def +expander-lazy-cache-l1-size+ 64)
(def +expander-lazy-cache-l1-mask+ 63)
(def __expander-lazy-cache-l1 (make-vector +expander-lazy-cache-l1-size+ #f))
(def +expander-lazy-cache-shards+ 16)
(def +expander-lazy-cache-shard-mask+ 15)
(def __expander-lazy-cache-tables
  (let ((v (make-vector +expander-lazy-cache-shards+ #f)))
    (let lp ((i 0))
      (when (fx< i +expander-lazy-cache-shards+)
        (vector-set! v i (make-hash-table-eq weak-keys: #t))
        (lp (fx1+ i))))
    v))
(def __expander-lazy-cache-locks
  (let ((v (make-vector +expander-lazy-cache-shards+ #f)))
    (let lp ((i 0))
      (when (fx< i +expander-lazy-cache-shards+)
        (vector-set! v i (make-mutex 'expander/lazy-cache))
        (lp (fx1+ i))))
    v))

(def current-expander-lazy-cache
  (case-lambda
    (()
     (let ((thr (current-thread)))
       (if (##eq? thr ##primordial-thread)
         (##vector-ref __primordial-expander-lazy-cache-cell 0)
         (let* ((h (eq-hash thr))
                (l1-idx (fxand h +expander-lazy-cache-l1-mask+))
                (entry (__atomic-slot-load __expander-lazy-cache-l1 l1-idx
                                           (__memory-order-code acquire))))
           (if (and (pair? entry) (##eq? (##car entry) thr))
             (##cdr entry)
             (let* ((s-idx (fxand h +expander-lazy-cache-shard-mask+))
                    (val (with-lock (##vector-ref __expander-lazy-cache-locks s-idx)
                           (lambda ()
                             (hash-get (##vector-ref __expander-lazy-cache-tables s-idx) thr)))))
               (when val
                 (__atomic-slot-exchange! __expander-lazy-cache-l1 l1-idx
                                          (cons thr val)
                                          (__memory-order-code release)))
               val))))))
    ((val)
     (let ((thr (current-thread)))
       (if (##eq? thr ##primordial-thread)
         (##vector-set! __primordial-expander-lazy-cache-cell 0 val)
         (let* ((h (eq-hash thr))
                (l1-idx (fxand h +expander-lazy-cache-l1-mask+))
                (s-idx (fxand h +expander-lazy-cache-shard-mask+)))
           (with-lock (##vector-ref __expander-lazy-cache-locks s-idx)
             (lambda ()
               (let ((tab (##vector-ref __expander-lazy-cache-tables s-idx)))
                 (if val
                   (hash-put! tab thr val)
                   (hash-remove! tab thr)))))
           (if val
             (__atomic-slot-exchange! __expander-lazy-cache-l1 l1-idx
                                      (cons thr val)
                                      (__memory-order-code release))
             (let ((cur (__atomic-slot-load __expander-lazy-cache-l1 l1-idx
                                            (__memory-order-code acquire))))
               (when (and (pair? cur) (##eq? (##car cur) thr))
                 (__atomic-slot-exchange! __expander-lazy-cache-l1 l1-idx #f
                                          (__memory-order-code release)))))))
       (void)))))

(def __expander-invalidation-epoch-cell (##vector 0))
(def __expander-invalidation-epoch-mutex (make-mutex 'expander/invalidation-epoch))
(def +lazy-cache-absent+ (##vector 'lazy-cache-absent))
(def +lazy-cache-miss+ (##vector 'lazy-cache-miss))
(def +default-resolve-arg+ (##vector 'default-resolve-arg))
(defrules +internal-default-arg+ ()
  ((_) '__gx#default-resolve-arg__))

;; 60-bit (64-bit host) / 28-bit (32-bit host) 2-hash Bloom signature for local-context keys.
;; Zero heap allocation, zero division, zero global loads, pure fixnum shifts and bitmasks.
(def +local-bloom-wide?+ (fixnum? (fxarithmetic-shift-left 1 59)))
(defrules local-bloom-sig ()
  ((_ sym)
   (let ((h (##symbol-hash sym)))
     (if (##fixnum? 576460752303423488)
       (fxior (fxarithmetic-shift-left 1 (fxand h 31))
              (fxarithmetic-shift-left 1 (fx+ 28 (fxand (fxarithmetic-shift-right h 5) 31))))
       (fxior (fxarithmetic-shift-left 1 (fxand h 15))
              (fxarithmetic-shift-left 1 (fx+ 12 (fxand (fxarithmetic-shift-right h 4) 15))))))))

(def (core-expander-invalidation-epoch)
  (__atomic-slot-load __expander-invalidation-epoch-cell 0 (__memory-order-code acquire)))

;; Linearizable leaf-locked epoch increment (`inv_AncestorMutationBumpsEpochAndFlushesAllThreads`).
(def (core-expander-bump-invalidation-epoch!)
  (with-lock __expander-invalidation-epoch-mutex
    (lambda ()
      (let ((cur (__atomic-slot-load __expander-invalidation-epoch-cell 0 (__memory-order-code acquire))))
        (__atomic-slot-exchange! __expander-invalidation-epoch-cell 0 (fx1+ cur) (__memory-order-code release))))))

(defrules core-expander-dm-index ()
  ((_ ctx)
   (let ((id (&expander-context-id ctx)))
     (if (symbol? id) (fxand (##symbol-hash id) 255) 0))))

(def (make-expander-lazy-cache)
  ;; 31-slot unified thread-private cache (slots 0..28 preserve legacy ABI):
  ;;   0: epoch
  ;;   1: single-cmap (gc-table, ONLY for non-recursive `core-context-get/lazy`)
  ;;   2..9: slot-0..3 mirror `(m0k m0t m1k m1t m2k m2t m3k m3t)` (updated on cold promote/refresh only)
  ;;   10: chain-cmap (gc-table: ctx -> #(ctx ctab ver-or-#f ref-mode app-mode quote-mode))
  ;;   11..14: version mirror `(m0v m1v m2v m3v)` (`#f` for chain-frozen, fixnum for versioned source/phi)
  ;;   15..18: immutable singleton copies `(unused-obj +lazy-imports-key+ +lazy-cache-absent+ +lazy-cache-miss+)`
  ;;   19..26: direct-hook mode mirror `(s0-ref s0-app s1-ref s1-app s2-ref s2-app s3-ref s3-app)`
  ;;   27..28: precomputed Bloom signatures `(sig-%%ref sig-%%app)`
  ;;   29: 256-slot non-rotating direct-mapped table (`dm-vec`, zero writes on hit!)
  ;;   30: precomputed Bloom signature `sig-%#quote`
  (##vector (core-expander-invalidation-epoch)
            (make-gc-table 16 __gc-table::t)
            #f #f #f #f #f #f #f #f
            (make-gc-table 16 __gc-table::t)
            #f #f #f #f
            unused-obj +lazy-imports-key+ +lazy-cache-absent+ +lazy-cache-miss+
            'uncomputed 'uncomputed
            'uncomputed 'uncomputed
            'uncomputed 'uncomputed
            'uncomputed 'uncomputed
            (local-bloom-sig '%%ref)
            (local-bloom-sig '%%app)
            (make-vector 256 #f)
            (local-bloom-sig '%#quote)))

;; expander context
(defstruct expander-context (id table)
  constructor: :init!
  print: (id))

(defstruct (root-context expander-context) ())
;; Unified `phi-context` with monotonic `mut-ver` (slot 6) inherited by
;; `top-context`, `module-context`, `prelude-context`, and `local-context`,
;; enabling uniform versioned whole-chain caching for both open `.ss` source
;; `module-context` and open shifted `phi-context` (`M.up`).
(defstruct (phi-context  expander-context) (super up down mut-ver)
  print: ())
(defstruct (top-context phi-context) ())
;; Leaf module-context with cached unwrapped `raw-symtab` and precomputed `src-mod?`
;; (inherits monotonic `mut-ver` from `phi-context` slot 6).
(defstruct (module-context top-context) (ns path import export e code raw-symtab src-mod?)
  print: ())
(defstruct (prelude-context top-context) (path import e)
  print: ())

;; Local lexical scope context with:
;;   - O(1) `boundary` pointer to first non-local ancestor (`inv_BoundaryPointsToNonLocal`)
;;   - Per-scope-tree `root-box` `#(mut-ver phi-shifted?)` for zero cross-tree pollution
;;     (`inv_NoCrossTreePollution`) and wait-free `phi != 0` skip (`inv_PhiShiftedFlagPrecedesUpPublish`)
;;   - Hierarchical 2-hash Bloom masks (`self-bloom`, `chain-bloom`) guarded by `snap-ver`
;;     (`inv_ChainBloomSupersetWhenFresh`, `inv_StaleParentTaintsChild`)
;;   - Zero-allocation 2-slot inline storage (`k0/v0`, `k1/v1`) spilling lazily to a bare
;;     unwrapped `symbol-hash-table::t` (`inv_SpillPreservesAllInlineBindings`,
;;     `inv_RebindInlineDoesNotDuplicateOrSpill`).
(defstruct (local-context phi-context)
  (boundary root-box snap-ver self-bloom chain-bloom has-child? k0 v0 k1 v1)
  print: ())

(defmethod {:init! phi-context}
  (lambda (self id (super (current-expander-context)))
    (struct-instance-init! self id (make-hash-table-symbolic) super #f #f 0)))

(defmethod {:init! local-context}
  (lambda (self (super (current-expander-context)))
    (set! (&expander-context-id self) 'L)
    (set! (&expander-context-table self) #f)
    (set! (&phi-context-super self) super)
    (set! (&phi-context-up self) #f)
    (set! (&phi-context-down self) #f)
    (set! (&phi-context-mut-ver self) 0)
    (set! (&local-context-self-bloom self) 0)
    (set! (&local-context-has-child? self) #f)
    (set! (&local-context-k0 self) unused-obj)
    (set! (&local-context-v0 self) #f)
    (set! (&local-context-k1 self) unused-obj)
    (set! (&local-context-v1 self) #f)
    (if (and (##structure? super)
             (##eq? (##structure-type super) local-context::t))
      (begin
        (set! (&local-context-has-child? super) #t)
        (let* ((rbox (&local-context-root-box super))
               (cur-ver (__atomic-slot-load rbox 0 (__memory-order-code acquire)))
               (fresh? (fx= (&local-context-snap-ver super) cur-ver)))
          (set! (&local-context-boundary self) (&local-context-boundary super))
          (set! (&local-context-root-box self) rbox)
          (set! (&local-context-snap-ver self) (if fresh? cur-ver -1))
          (set! (&local-context-chain-bloom self) (if fresh? (&local-context-chain-bloom super) 0))))
      (begin
        (set! (&local-context-boundary self) super)
        (set! (&local-context-root-box self) (##vector 0 #f))
        (set! (&local-context-snap-ver self) 0)
        (set! (&local-context-chain-bloom self) 0)))))

;; bindings
(defstruct binding (id key phi properties)
  print: (id)
  constructor: :init!)

(defmethod {:init! binding}
  (lambda (self id key phi)
    (set! self.id id)
    (set! self.key key)
    (set! self.phi phi)))

;; runtime bindings
(defstruct (runtime-binding binding) (type macro)
  print: ())
(defstruct (local-binding runtime-binding) ())
(defstruct (top-binding runtime-binding) ())
(defstruct (module-binding top-binding) (context)
  print: ())
(defstruct (extern-binding top-binding) ())

(defmethod {:init! runtime-binding}
  binding:::init!)
(defmethod {:init! local-binding}
  binding:::init!)
(defmethod {:init! top-binding}
  binding:::init!)
(defmethod {:init! module-binding}
  (lambda (self id key phi ctx)
    (binding:::init! self id key phi)
    (set! self.context ctx)))
(defmethod {:init! extern-binding}
  binding:::init!)

;; compile time bindings
(defstruct (syntax-binding binding) (e)
  final: #t print: ())
(defstruct (import-binding binding) (e context weak?)
  final: #t print: ())
(defstruct (alias-binding binding) (e)
  final: #t print: (e))

(defmethod {:init! syntax-binding}
  (lambda (self id key phi e)
    (binding:::init! self id key phi)
    (set! self.e e)))
(defmethod {:init! import-binding}
  (lambda (self id key phi e ctx weak?)
    (binding:::init! self id key phi)
    (set! self.e e)
    (set! self.context ctx)
    (set! self.weak? weak?)))
(defmethod {:init! alias-binding}
  (lambda (self id key phi e)
    (binding:::init! self id key phi)
    (set! self.e e)))

;; expanders [syntax-binding-e]
(defstruct expander (e)
  print: ())

;; core syntax
(defstruct (core-expander expander) (id compile-top)
  print: (id))
;; expressions
(defstruct (expression-form core-expander) ())
;; special forms
(defstruct (special-form core-expander) ())
(defstruct (definition-form special-form) ())
(defstruct (top-special-form special-form) ())
(defstruct (module-special-form top-special-form) ())

;; cond-expand features
(defstruct (feature-expander expander) ())
(defstruct (private-feature-expander feature-expander) ())
;; sugar-reserved
(defstruct (reserved-expander expander) ())

;; raw macros
(defstruct (macro-expander expander) ())
(defstruct (rename-macro-expander macro-expander) ())

;; user macros  -- [phi displaced] mark algebra
(defstruct (user-expander macro-expander) (context phi)
  print: ())
(defstruct expander-mark (subst context phi trace)
  print: ())

;; syntax errors
(extern namespace: #f make-syntax-error __atomic-struct-ref __atomic-struct-set!)
(def (raise-syntax-error ctx message stx . details)
  (let (ctx (cond
             (ctx)
             ((core-context-top)
              => (lambda (ctx)
                   `(expand ,(expander-context-id ctx))))
             (else #f)))
    (raise
     (make-syntax-error message (cons stx details) ctx
                        (current-expander-context)
                        (current-expander-marks)
                        (current-expander-phi)))))

;;; expander driver
(def (eval-syntax stx (expression? #f))
  (eval-syntax* (core-expand stx expression?)))

(def (eval-syntax+1 stx (expression? #f))
  (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
    (eval-syntax stx expression?)))

(def (eval-expression+1 stx)
  (eval-syntax+1 stx #t))

(def (core-fast-eval-ignored? hd)
  (and (memq hd '(%#begin-syntax %#module %#export %#provide %#define-syntax
                  %#define-alias %#define-runtime %#extern %#declare))
       #t))

(def (core-fast-eval-ref-symbol id)
  (and (identifier? id)
       (let (sym (cond
                  ((resolve-identifier id) => &binding-id)
                  (else (stx-e id))))
         (and (symbol? sym) sym))))

;; Pure zero-side-effect pre-check: verify an expanded core expression can be
;; evaluated directly without Gambit's ##eval compiler (every %#ref is bound
;; and every %#call head resolves to a bound procedure). Rejecting up front
;; guarantees fallback to ##eval never double-executes argument side effects.
(def (core-fast-eval-expr-ready? stx)
  (and (stx-pair? stx)
       (let ((hd (stx-e (stx-car stx)))
             (rest (stx-cdr stx)))
         (cond
          ((eq? hd '%#begin-annotation)
           (and (stx-pair? rest)
                (let (r2 (stx-cdr rest))
                  (and (stx-pair? r2)
                       (stx-null? (stx-cdr r2))
                       (core-fast-eval-expr-ready? (stx-car r2))))))
          ((or (eq? hd '%#quote) (eq? hd '%#quote-syntax))
           (and (stx-pair? rest)
                (stx-null? (stx-cdr rest))))
          ((eq? hd '%#ref)
           (and (stx-pair? rest)
                (stx-null? (stx-cdr rest))
                (let (sym (core-fast-eval-ref-symbol (stx-car rest)))
                  (and sym
                       (not (##unbound? (##global-var-ref (##make-global-var sym))))))))
          ((eq? hd '%#lambda)
           (and (stx-pair? rest)
                (stx-null? (stx-car rest))
                (let (r2 (stx-cdr rest))
                  (and (stx-pair? r2)
                       (stx-null? (stx-cdr r2))
                       (core-fast-eval-expr-ready? (stx-car r2))))))
          ((eq? hd '%#call)
           (and (stx-pair? rest)
                (let ((rator (stx-car rest))
                      (args (stx-cdr rest)))
                  (and (stx-pair? rator)
                       (eq? (stx-e (stx-car rator)) '%#ref)
                       (let (r1 (stx-cdr rator))
                         (and (stx-pair? r1)
                              (stx-null? (stx-cdr r1))
                              (let (sym (core-fast-eval-ref-symbol (stx-car r1)))
                                (and sym
                                     (let (fn (##global-var-ref (##make-global-var sym)))
                                       (and (not (##unbound? fn))
                                            (procedure? fn)))))))
                       (let lp ((r args))
                         (cond
                          ((stx-null? r) #t)
                          ((stx-pair? r)
                           (and (core-fast-eval-expr-ready? (stx-car r))
                                (lp (stx-cdr r))))
                          (else #f)))))))
          (else #f)))))

;; Compile a zero-arg closed fast-eval-ready expression into a pure thunk.
;; Lexical symbol resolution (`core-fast-eval-ref-symbol`) and `%#quote-syntax`
;; are frozen at definition-site `eval-syntax*` time, while global variable
;; values are read late via `##global-var-ref` at invocation time so Scheme
;; late-binding and SMP immutability are preserved without `##eval`.
(def (core-fast-eval-compile-thunk stx)
  (let ((hd (stx-e (stx-car stx)))
        (rest (stx-cdr stx)))
    (cond
     ((eq? hd '%#begin-annotation)
      (core-fast-eval-compile-thunk (stx-car (stx-cdr rest))))
     ((eq? hd '%#quote)
      (let ((val (syntax->datum (stx-car rest))))
        (lambda () val)))
     ((eq? hd '%#quote-syntax)
      (let ((sq (core-quote-syntax (stx-car rest))))
        (lambda () sq)))
     ((eq? hd '%#ref)
      (let* ((sym (core-fast-eval-ref-symbol (stx-car rest)))
             (gv (##make-global-var sym)))
        (lambda ()
          (let ((val (##global-var-ref gv)))
            (when (##unbound? val)
              (error "Unbound global variable" sym))
            val))))
     ((eq? hd '%#lambda)
      (let ((inner (core-fast-eval-compile-thunk (stx-car (stx-cdr rest)))))
        (lambda () inner)))
     ((eq? hd '%#call)
      (let* ((rator (stx-car rest))
             (sym (core-fast-eval-ref-symbol (stx-car (stx-cdr rator))))
             (gv (##make-global-var sym))
             (arg-thunks
              (let lp ((r (stx-cdr rest)) (acc []))
                (if (stx-null? r)
                  (reverse acc)
                  (lp (stx-cdr r) (cons (core-fast-eval-compile-thunk (stx-car r)) acc))))))
        (cond
         ((null? arg-thunks)
          (lambda ()
            (let ((fn (##global-var-ref gv)))
              (when (##unbound? fn) (error "Unbound global variable" sym))
              (unless (procedure? fn) (error "Operator is not a PROCEDURE" fn))
              (fn))))
         ((null? (cdr arg-thunks))
          (let ((a0 (car arg-thunks)))
            (lambda ()
              (let ((fn (##global-var-ref gv)))
                (when (##unbound? fn) (error "Unbound global variable" sym))
                (unless (procedure? fn) (error "Operator is not a PROCEDURE" fn))
                (fn (a0))))))
         ((null? (cddr arg-thunks))
          (let ((a0 (car arg-thunks))
                (a1 (cadr arg-thunks)))
            (lambda ()
              (let ((fn (##global-var-ref gv)))
                (when (##unbound? fn) (error "Unbound global variable" sym))
                (unless (procedure? fn) (error "Operator is not a PROCEDURE" fn))
                (let* ((v0 (a0)) (v1 (a1)))
                  (fn v0 v1))))))
         ((null? (cdddr arg-thunks))
          (let ((a0 (car arg-thunks))
                (a1 (cadr arg-thunks))
                (a2 (caddr arg-thunks)))
            (lambda ()
              (let ((fn (##global-var-ref gv)))
                (when (##unbound? fn) (error "Unbound global variable" sym))
                (unless (procedure? fn) (error "Operator is not a PROCEDURE" fn))
                (let* ((v0 (a0)) (v1 (a1)) (v2 (a2)))
                  (fn v0 v1 v2))))))
         (else
          (lambda ()
            (let ((fn (##global-var-ref gv)))
              (when (##unbound? fn) (error "Unbound global variable" sym))
              (unless (procedure? fn) (error "Operator is not a PROCEDURE" fn))
              (let ((args (let lp ((r arg-thunks) (acc []))
                            (if (null? r)
                              (reverse acc)
                              (lp (cdr r) (cons ((car r)) acc))))))
                (apply fn args)))))))))))

(def (core-fast-eval-expr! stx)
  (let ((hd (stx-e (stx-car stx)))
        (rest (stx-cdr stx)))
    (cond
     ((eq? hd '%#begin-annotation)
      (core-fast-eval-expr! (stx-car (stx-cdr rest))))
     ((eq? hd '%#quote)
      (syntax->datum (stx-car rest)))
     ((eq? hd '%#quote-syntax)
      (core-quote-syntax (stx-car rest)))
     ((eq? hd '%#ref)
      (let* ((sym (core-fast-eval-ref-symbol (stx-car rest)))
             (val (##global-var-ref (##make-global-var sym))))
        (when (##unbound? val)
          (error "Unbound global variable" sym))
        val))
     ((eq? hd '%#lambda)
      (core-fast-eval-compile-thunk (stx-car (stx-cdr rest))))
     ((eq? hd '%#call)
      (let* ((rator (stx-car rest))
             (sym (core-fast-eval-ref-symbol (stx-car (stx-cdr rator))))
             (fn (##global-var-ref (##make-global-var sym)))
             (args (let lp ((r (stx-cdr rest)) (acc []))
                     (if (stx-null? r)
                       (reverse acc)
                       (lp (stx-cdr r) (cons (core-fast-eval-expr! (stx-car r)) acc))))))
        (when (##unbound? fn)
          (error "Unbound global variable" sym))
        (unless (procedure? fn)
          (error "Operator is not a PROCEDURE" fn))
        (apply fn args))))))

;; Evaluate top-level forms sequentially so %#begin subforms (e.g. load-module
;; or define-values) make new global bindings visible to subsequent subforms.
(def (core-fast-eval-top stx compile)
  (if (stx-pair? stx)
    (let ((hd (stx-e (stx-car stx)))
          (rest (stx-cdr stx)))
      (cond
       ((core-fast-eval-ignored? hd) #!void)
       ((and (eq? hd '%#import) (list? (stx-e rest)))
        (__eval-import (stx-e rest)))
       ((and (eq? hd '%#begin) (stx-list? rest))
        (if (stx-null? rest)
          #!void
          (let lp ((body rest))
            (let ((form (stx-car body))
                  (tail (stx-cdr body)))
              (if (stx-null? tail)
                (core-fast-eval-top form compile)
                (begin
                  (core-fast-eval-top form compile)
                  (lp tail)))))))
       ((core-fast-eval-expr-ready? stx)
        (core-fast-eval-expr! stx))
       (else
        (##eval (compile stx)))))
    (##eval (compile stx))))

(def (eval-syntax* stx)
  (let (compile (current-expander-compile))
    (if (and (eq? (current-expander-eval) ##eval)
             (or (eq? compile __compile-top)
                 (eq? compile __compile-top-source)))
      (core-fast-eval-top stx compile)
      ((current-expander-eval)
       (compile stx)))))

(def (core-expand stx (expression? #f))
  (if expression?
    (core-expand-expression stx)
    (core-expand-top stx)))

(def (core-expand-top stx)
  (let (stx (core-expand* stx))
    (core-syntax-case stx ()
      ((form . _)
       (core-bound-identifier? form)
       stx)
      (else
       (core-expand-expression stx)))))

(def (core-expand-expression-illegal stx hd)
  (raise-syntax-error #f "Bad syntax; illegal expression" stx hd))

;; Canonical binding IDs for :gerbil/core's dotted %%ref / %%app macros.
(def +core-ref-dotted-id+ '|gerbil/core/contract/using~Using[:0:]#%%ref-dotted|)
(def +core-app-dotted-id+ '|gerbil/core/contract/using~Using[:0:]#%%app-dotted|)

;; Pure zero-allocation dotted-symbol classifier matching `dotted-identifier?`
;; in `gerbil/core/contract/using` (`inv_DottedSymbolClassifierExact`):
;; true iff `sym` has length > 2, contains at least one `#\.`, has no leading
;; or trailing `#\.`, and contains no consecutive `".."`.
(def (core-dotted-symbol? sym)
  (and (symbol? sym)
       (let* ((str (##symbol->string sym))
              (len (##string-length str)))
         (and (fx> len 2)
              (let lp ((i 0) (saw-dot? #f))
                (if (fx< i len)
                  (if (##char=? (##string-ref str i) #\.)
                    (if (or (fx= i 0)
                            (fx= (fx+ i 1) len)
                            (##char=? (##string-ref str (fx+ i 1)) #\.))
                      #f
                      (lp (fx+ i 1) #t))
                    (lp (fx+ i 1) saw-dot?))
                  saw-dot?))))))

;; Canonical + env-threaded core expression expander hooks populated once by `top.ss`
;; (`inv_CoreExprCanonicalProcGuard`). Dispatch fires ONLY when both the exact
;; `expression-form::t` descriptor and canonical procedure pointer match.
(def __core-expand-call%-canon #f)
(def __core-expand-call%/env #f)
(def __core-expand-if%-canon #f)
(def __core-expand-if%/env #f)
(def __core-expand-ref%-canon #f)
(def __core-expand-ref%/env #f)
(def __core-expand-setq%-canon #f)
(def __core-expand-setq%/env #f)
(def __core-expand-quote%-canon #f)
(def __core-expand-quote%/env #f)
(def __core-expand-quote-syntax%-canon #f)
(def __core-expand-quote-syntax%/env #f)
(def __core-expand-begin-annotation%-canon #f)
(def __core-expand-begin-annotation%/env #f)
(def __core-expand-expression%-canon #f)
(def __core-expand-expression%/env #f)
(def __core-expand-lambda%-canon #f)
(def __core-expand-lambda%/env #f)
(def __core-expand-let-values%-canon #f)
(def __core-expand-let-values%/env #f)
(def __core-expand-letrec-values%-canon #f)
(def __core-expand-letrec-values%/env #f)
(def __core-expand-letrec*-values%-canon #f)
(def __core-expand-letrec*-values%/env #f)

(def (__register-core-expr-env-hooks!
      call-c call-e if-c if-e ref-c ref-e setq-c setq-e
      quote-c quote-e qstx-c qstx-e ann-c ann-e expr-c expr-e
      lam-c lam-e letv-c letv-e letrec-c letrec-e letrecs-c letrecs-e)
  (set! __core-expand-call%-canon call-c)
  (set! __core-expand-call%/env call-e)
  (set! __core-expand-if%-canon if-c)
  (set! __core-expand-if%/env if-e)
  (set! __core-expand-ref%-canon ref-c)
  (set! __core-expand-ref%/env ref-e)
  (set! __core-expand-setq%-canon setq-c)
  (set! __core-expand-setq%/env setq-e)
  (set! __core-expand-quote%-canon quote-c)
  (set! __core-expand-quote%/env quote-e)
  (set! __core-expand-quote-syntax%-canon qstx-c)
  (set! __core-expand-quote-syntax%/env qstx-e)
  (set! __core-expand-begin-annotation%-canon ann-c)
  (set! __core-expand-begin-annotation%/env ann-e)
  (set! __core-expand-expression%-canon expr-c)
  (set! __core-expand-expression%/env expr-e)
  (set! __core-expand-lambda%-canon lam-c)
  (set! __core-expand-lambda%/env lam-e)
  (set! __core-expand-let-values%-canon letv-c)
  (set! __core-expand-let-values%/env letv-e)
  (set! __core-expand-letrec-values%-canon letrec-c)
  (set! __core-expand-letrec-values%/env letrec-e)
  (set! __core-expand-letrec*-values%-canon letrecs-c)
  (set! __core-expand-letrec*-values%/env letrecs-e))

(def (core-direct-ref-mode bind)
  (and (##structure? bind)
       (##eq? (##type-id (##structure-type bind)) 'gx#syntax-binding::t)
       (let ((K (&syntax-binding-e bind)))
         (and (##structure? K)
              (let ((ktid (##type-id (##structure-type K))))
                (cond
                 ((and (##eq? ktid 'gx#user-expander::t)
                       (##eq? (&binding-id bind) +core-ref-dotted-id+)
                       (fxzero? (&user-expander-phi K)))
                  'dotted)
                 ((and (##eq? ktid 'gx#rename-macro-expander::t)
                       (##eq? (&expander-e K) '%#ref))
                  'rename)
                 (else #f)))))))

(def (core-direct-app-mode bind)
  (and (##structure? bind)
       (##eq? (##type-id (##structure-type bind)) 'gx#syntax-binding::t)
       (let ((K (&syntax-binding-e bind)))
         (and (##structure? K)
              (let ((ktid (##type-id (##structure-type K))))
                (cond
                 ((and (##eq? ktid 'gx#user-expander::t)
                       (##eq? (&binding-id bind) +core-app-dotted-id+)
                       (fxzero? (&user-expander-phi K)))
                  'dotted)
                 ((and (##eq? ktid 'gx#rename-macro-expander::t)
                       (##eq? (&expander-e K) '%#call))
                  'rename)
                 (else #f)))))))

(def (core-direct-quote-mode bind)
  (and (##structure? bind)
       (##eq? (##type-id (##structure-type bind)) 'gx#syntax-binding::t)
       (let ((K (&syntax-binding-e bind)))
         (and (##structure? K)
              (##eq? (##type-id (##structure-type K)) 'gx#expression-form::t)
              (##eq? (&core-expander-id K) '%#quote)
              __core-expand-quote%-canon
              (##eq? (&expander-e K) __core-expand-quote%-canon)
              'direct))))

;; Coherent O(1) zero-write-barrier direct-mapped hook-mode lookup for `'%%ref` (`kind = 'ref`),
;; `'%%app` (`kind = 'app`), and `'%#quote` (`kind = 'quote`).
;; Guards:
;;   - `phi == 0` only
;;   - Every mark in `marks` must have `#f` subst snapshot (`inv_MarksSubstSafety`)
;;     and newest mark (if any) must have `phi == 0`
;;   - `local-context` bypassed ONLY when `snap-ver` matches `root-box[0]` and
;;     precomputed Bloom signature proves absence (`inv_LocalShadowNeverBypassed`)
;;   - `alias-binding` is NEVER cached as direct (`inv_AliasBindingNeverCachedDirect`)
;;   - Direct-mapped hit performs ZERO `##vector-set!` writes (`inv_DirectMappedHitZeroWrites`)
;;   - Source-module writeback requires matching `snap-ver` (`inv_SourcePutCoherentEvenWhenDmEvicted`)
(def (core-resolve-direct-hook-mode/env kind phi ctx marks)
  (if (not (fxzero? phi))
    'fallback
    (let ((target
           (if (null? marks)
             ctx
             (let check-marks ((rest marks))
               (if (pair? rest)
                 (if (core-expander-mark-subst-snapshot (car rest))
                   #f
                   (check-marks (cdr rest)))
                 (let ((m0 (car marks)))
                   (and (fxzero? (&expander-mark-phi m0))
                        (&expander-mark-context m0))))))))
      (if (not target)
        'fallback
        (let ((cache (fast-expander-cache-prepare!)))
          (if (not cache)
            'fallback
            (let ((b
                   (if (and (##structure? target)
                            (##eq? (##type-id (##structure-type target)) 'gx#local-context::t))
                     (let* ((rbox (&local-context-root-box target))
                            (cur-ver (##vector-ref rbox 0))
                            (sig (##vector-ref cache
                                               (cond
                                                ((##eq? kind 'ref) 27)
                                                ((##eq? kind 'app) 28)
                                                (else 30)))))
                       (and (fx= (&local-context-snap-ver target) cur-ver)
                            (not (fx= (fxand (&local-context-chain-bloom target) sig) sig))
                            (&local-context-boundary target)))
                     target)))
              (if (not b)
                'fallback
                (let* ((dm-vec (##vector-ref cache 29))
                       (dm-idx (core-expander-dm-index b))
                       (dm-e (##vector-ref dm-vec dm-idx))
                       (entry
                        (if (and dm-e (##eq? (##vector-ref dm-e 0) b))
                          (let ((v (##vector-ref dm-e 2)))
                            (if (or (not v) (fx= v (&phi-context-mut-ver b)))
                              dm-e
                              (core-expander-mru-refresh-source! cache b dm-idx)))
                          (core-expander-dm-find-entry cache b dm-idx))))
                  (if (not entry)
                    'fallback
                    (let* ((eslot (cond
                                   ((##eq? kind 'ref) 3)
                                   ((##eq? kind 'app) 4)
                                   (else 5)))
                           (mode (##vector-ref entry eslot)))
                      (cond
                       ((or (##eq? mode 'dotted) (##eq? mode 'rename) (##eq? mode 'direct)) mode)
                       ((##eq? mode 'custom) 'fallback)
                       (else
                        (let* ((sym (cond
                                     ((##eq? kind 'ref) '%%ref)
                                     ((##eq? kind 'app) '%%app)
                                     (else '%#quote)))
                               (snap-ver (##vector-ref entry 2))
                               (raw-bind (core-context-resolve-at/cache b 0 sym cache))
                               (eff-bind
                                (let unwrap-imp ((x raw-bind))
                                  (if (and (##structure? x)
                                           (##eq? (##type-id (##structure-type x)) 'gx#import-binding::t))
                                    (unwrap-imp (&import-binding-e x))
                                    x)))
                               (computed
                                (or (cond
                                     ((##eq? kind 'ref) (core-direct-ref-mode eff-bind))
                                     ((##eq? kind 'app) (core-direct-app-mode eff-bind))
                                     (else (core-direct-quote-mode eff-bind)))
                                    'custom)))
                          (when (or (not snap-ver) (fx= snap-ver (&phi-context-mut-ver b)))
                            (##vector-set! entry eslot computed)
                            (when (and (not (##eq? kind 'quote))
                                       (##eq? b (##vector-ref cache 2)))
                              (##vector-set! cache (if (##eq? kind 'ref) 19 20) computed)))
                          (if (##eq? computed 'custom) 'fallback computed)))))))))))))))

;; Env-threaded runtime-ref quoting reusing an already-resolved `bind` when available
;; (`inv_DirectRefFastPathMatchesOracle`). Lazily constructs the diagnostic `(%#ref id)`
;; syntax wrapper ONLY on the cold error branch to avoid transient heap allocation.
(def (core-quote-runtime-ref/env/bind id form bind phi ctx marks)
  (cond
   ((runtime-binding? bind)
    (core-quote-syntax/env id #f ctx marks))
   ((not bind)
    (if (or (core-context-rebind? (core-context-top ctx))
            (core-extern-symbol? (stx-e id)))
      (core-quote-syntax/env id #f ctx marks)
      (raise-syntax-error #f "Reference to unbound identifier"
                          (or form (stx-wrap-source ['%#ref id] (stx-source id)))
                          id)))
   (else
    (raise-syntax-error #f "Bad syntax; not a runtime binding"
                        (or form (stx-wrap-source ['%#ref id] (stx-source id)))
                        id))))

(def (core-quote-runtime-ref/env id form phi ctx marks)
  (core-quote-runtime-ref/env/bind id form
                                   (resolve-identifier/env id phi ctx marks)
                                   phi ctx marks))

;; Dispatch canonical `expression-form::t` bindings directly to their `/env`
;; expanders while falling back cleanly for subclasses or custom procedures
;; (`inv_CoreExprCanonicalProcGuard`). Symbol-first `cond` avoids loading
;; canonical proc globals on non-matching branches.
(def (core-expand-core-expr/env bind stx phi ctx marks)
  (let ((K (&syntax-binding-e bind)))
    (if (and (##structure? K)
             (##eq? (##type-id (##structure-type K)) 'gx#expression-form::t))
      (if (sealed-syntax? stx)
        stx
        (let ((id (&core-expander-id K))
              (proc (&expander-e K)))
          (cond
           ((##eq? id '%#call)
            (if (and (##eq? proc __core-expand-call%-canon) __core-expand-call%/env)
              (__core-expand-call%/env stx phi ctx marks)
              (core-apply-expander/env K stx 'apply-macro-expander marks)))
           ((##eq? id '%#if)
            (if (and (##eq? proc __core-expand-if%-canon) __core-expand-if%/env)
              (__core-expand-if%/env stx phi ctx marks)
              (core-apply-expander/env K stx 'apply-macro-expander marks)))
           ((##eq? id '%#ref)
            (if (and (##eq? proc __core-expand-ref%-canon) __core-expand-ref%/env)
              (__core-expand-ref%/env stx phi ctx marks)
              (core-apply-expander/env K stx 'apply-macro-expander marks)))
           ((##eq? id '%#quote)
            (if (and (##eq? proc __core-expand-quote%-canon) __core-expand-quote%/env)
              (__core-expand-quote%/env stx phi ctx marks)
              (core-apply-expander/env K stx 'apply-macro-expander marks)))
           ((##eq? id '%#let-values)
            (if (and (##eq? proc __core-expand-let-values%-canon) __core-expand-let-values%/env)
              (__core-expand-let-values%/env stx phi ctx marks)
              (core-apply-expander/env K stx 'apply-macro-expander marks)))
           ((##eq? id '%#lambda)
            (if (and (##eq? proc __core-expand-lambda%-canon) __core-expand-lambda%/env)
              (__core-expand-lambda%/env stx #t phi ctx marks)
              (core-apply-expander/env K stx 'apply-macro-expander marks)))
           ((##eq? id '%#begin-annotation)
            (if (and (##eq? proc __core-expand-begin-annotation%-canon) __core-expand-begin-annotation%/env)
              (__core-expand-begin-annotation%/env stx phi ctx marks)
              (core-apply-expander/env K stx 'apply-macro-expander marks)))
           ((##eq? id '%#set!)
            (if (and (##eq? proc __core-expand-setq%-canon) __core-expand-setq%/env)
              (__core-expand-setq%/env stx phi ctx marks)
              (core-apply-expander/env K stx 'apply-macro-expander marks)))
           ((##eq? id '%#letrec-values)
            (if (and (##eq? proc __core-expand-letrec-values%-canon) __core-expand-letrec-values%/env)
              (__core-expand-letrec-values%/env stx '%#letrec-values phi ctx marks)
              (core-apply-expander/env K stx 'apply-macro-expander marks)))
           ((##eq? id '%#letrec*-values)
            (if (and (##eq? proc __core-expand-letrec*-values%-canon) __core-expand-letrec*-values%/env)
              (__core-expand-letrec*-values%/env stx '%#letrec*-values phi ctx marks)
              (core-apply-expander/env K stx 'apply-macro-expander marks)))
           ((##eq? id '%#quote-syntax)
            (if (and (##eq? proc __core-expand-quote-syntax%-canon) __core-expand-quote-syntax%/env)
              (__core-expand-quote-syntax%/env stx phi ctx marks)
              (core-apply-expander/env K stx 'apply-macro-expander marks)))
           ((##eq? id '%#expression)
            (if (and (##eq? proc __core-expand-expression%-canon) __core-expand-expression%/env)
              (__core-expand-expression%/env stx phi ctx marks)
              (core-apply-expander/env K stx 'apply-macro-expander marks)))
           (else
            (core-apply-expander/env K stx 'apply-macro-expander marks)))))
      (core-apply-expander/env K stx 'apply-macro-expander marks))))

(def (core-expand-expression-apply/env stx form hd phi ctx marks)
  (let ((bind (if (binding? form) form (resolve-identifier/env form phi ctx marks))))
    (cond
     ((core-expander-binding? bind)
      (core-expand-core-expr/env bind
        (stx-wrap-source hd (stx-source stx))
        phi ctx marks))
     ((syntax-binding? bind)
      (core-expand-expression/env
       (core-apply-expander/env (&syntax-binding-e bind)
         (stx-wrap-source hd (stx-source stx))
         'apply-macro-expander
         marks)
       phi ctx marks))
     (else
      (raise-syntax-error #f "Bad syntax; missing expander" stx form)))))

(def (core-expand-expression-apply stx form hd)
  (core-expand-expression-apply/env stx form hd
                                    (current-expander-phi)
                                    (current-expander-context)
                                    (current-expander-marks)))

;; Single-unwrap expression head dispatcher receiving pre-unwrapped pair `(car . cdr)` or `#f`
;; (`inv_SingleUnwrapExprHeadMatchesOracle`, `inv_DirectQuoteMatchesOracle`).
(def (core-expand-expression/head/env/pe stx hd bind pe phi ctx marks)
  (if pe
    (cond
     ((and (sealed-syntax? hd) (expression-form-binding? bind))
      hd)
     ((or (not bind) (not (core-expander-binding? bind)))
      (let* ((cached-amode (core-resolve-direct-hook-mode/env 'app phi ctx marks))
             (app-bind (if (##eq? cached-amode 'fallback)
                         (resolve-identifier/env '%%app phi ctx marks)
                         #f))
             (amode (if (##eq? cached-amode 'fallback)
                      (and app-bind (core-direct-app-mode app-bind))
                      cached-amode)))
        (if amode
          (if (stx-list? (cdr pe))
            (let ((rator (car pe))
                  (args (cdr pe)))
              (if (and (identifier? rator)
                       (or (not bind) (runtime-binding? bind))
                       (or (eq? amode 'rename)
                           (not (core-dotted-symbol? (stx-e rator)))))
                ;; Verify `%%ref` is also direct before bypassing it for `rator`
                ;; (`inv_DirectAppRespectsCustomAppOrRefShadow`).
                (let* ((cached-rmode (core-resolve-direct-hook-mode/env 'ref phi ctx marks))
                       (rmode (if (##eq? cached-rmode 'fallback)
                                (let ((ref-bind (resolve-identifier/env '%%ref phi ctx marks)))
                                  (and ref-bind (core-direct-ref-mode ref-bind)))
                                cached-rmode)))
                  (if (or (eq? rmode 'rename)
                          (and (eq? rmode 'dotted)
                               (not (core-dotted-symbol? (stx-e rator)))))
                    (if (and (runtime-binding? bind) (&runtime-binding-macro bind))
                      ;; Preserve `runtime-binding-macro` dispatch (`inv_DirectAppPreservesRuntimeBindingMacro`).
                      (core-expand-expression/env
                       (stx-wrap-source (cons (&runtime-binding-macro bind) args)
                                        (stx-source stx))
                       phi ctx marks)
                      (let* ((qrat (core-quote-runtime-ref/env/bind
                                    rator #f bind phi ctx marks))
                             (rmarks (if (or (null? marks) (null? (cdr marks)))
                                       marks
                                       (reverse marks)))
                             (sqt syntax-quote::t)
                             (rator-expr
                              (##structure sqt
                               (cons (##structure sqt '%#ref #f ctx rmarks) [qrat])
                               (stx-source rator) ctx rmarks))
                             (eargs (let lp ((rest args) (acc []))
                                      (let ((p (stx-pair-e rest)))
                                        (if p
                                          (lp (cdr p)
                                              (cons (core-expand-expression/env (car p) phi ctx marks) acc))
                                          (reverse! acc))))))
                        (##structure sqt
                         (cons (##structure sqt '%#call #f ctx rmarks)
                               (cons rator-expr eargs))
                         (stx-source stx) ctx rmarks)))
                    ;; Custom `%%ref` shadow: route through `%#call` so `rator` runs user `%%ref`.
                    (if __core-expand-call%/env
                      (__core-expand-call%/env
                       (stx-wrap-source (cons '%#call hd) (stx-source stx))
                       phi ctx marks)
                      (core-expand-expression-apply/env stx (or app-bind '%%app) ['%%app . hd] phi ctx marks))))
                (if (and (eq? amode 'rename) __core-expand-call%/env)
                  (__core-expand-call%/env
                   (stx-wrap-source (cons '%#call hd) (stx-source stx))
                   phi ctx marks)
                  (core-expand-expression-apply/env stx (or app-bind '%%app) ['%%app . hd] phi ctx marks))))
            (core-expand-expression-apply/env stx (or app-bind '%%app) ['%%app . hd] phi ctx marks))
          (core-expand-expression-apply/env stx (or app-bind '%%app) ['%%app . hd] phi ctx marks))))
     ((eq? (&binding-id bind) '%#begin)
      (core-expand-block*/env hd (lambda (bad . _) (core-expand-expression-illegal stx bad))
                              phi ctx marks))
     ((expression-form-binding? bind)
      (core-expand-expression-apply/env stx bind hd phi ctx marks))
     ((direct-special-form-binding? bind)
      (core-expand-expression/env
       (core-expand-expression-apply/env stx bind hd phi ctx marks)
       phi ctx marks))
     (else
      (core-expand-expression-illegal stx hd)))
    (cond
     ((core-expander-binding? bind)
      (core-expand-expression-illegal stx hd))
     ((identifier? hd)
      (let* ((cached-rmode (core-resolve-direct-hook-mode/env 'ref phi ctx marks))
             (ref-bind (if (##eq? cached-rmode 'fallback)
                         (resolve-identifier/env '%%ref phi ctx marks)
                         #f))
             (rmode (if (##eq? cached-rmode 'fallback)
                      (and ref-bind (core-direct-ref-mode ref-bind))
                      cached-rmode)))
        (if (or (eq? rmode 'rename)
                (and (eq? rmode 'dotted)
                     (not (core-dotted-symbol? (stx-e hd)))))
          (core-quote-form/env
           '%#ref
           [(core-quote-runtime-ref/env/bind hd #f bind phi ctx marks)]
           (stx-source stx) ctx marks)
          (core-expand-expression-apply/env stx (or ref-bind '%%ref) ['%%ref hd] phi ctx marks))))
     (else
      (let ((e (stx-e hd)))
        (if (self-quoting? e)
          (if (##eq? (core-resolve-direct-hook-mode/env 'quote phi ctx marks) 'direct)
            (core-quote-form/env
             '%#quote
             [(if (vector? e) (syntax->datum hd) e)]
             (stx-source stx) ctx marks)
            (core-expand-expression-apply/env stx '%#quote ['%#quote hd] phi ctx marks))
          (core-expand-expression-illegal stx hd)))))))

(def (core-expand-expression/head/env stx hd bind pair? phi ctx marks)
  (core-expand-expression/head/env/pe stx hd bind (and pair? (stx-pair-e hd)) phi ctx marks))

(def (core-expand-expression/head stx hd bind pair?)
  (core-expand-expression/head/env stx hd bind pair?
                                   (current-expander-phi)
                                   (current-expander-context)
                                   (current-expander-marks)))

;; Zero-values-box fused head+expression driver using one single `(stx-pair-e cur)` per step
;; (`inv_SingleUnwrapExprHeadMatchesOracle`).
(def (core-expand-expression/env stx phi ctx marks)
  (let lp ((cur stx))
    (let ((pe (stx-pair-e cur)))
      (if pe
        (let ((hd (car pe)))
          (if (identifier? hd)
            (let ((bind (resolve-identifier/env hd phi ctx marks)))
              (cond
               ((or (not bind) (runtime-binding? bind) (core-expander-binding? bind))
                (core-expand-expression/head/env/pe stx cur bind pe phi ctx marks))
               ((syntax-binding? bind)
                (let ((rstx (core-apply-expander/env (&syntax-binding-e bind) cur
                                                     'apply-macro-expander marks)))
                  (if (eq? rstx cur)
                    (core-expand-expression/head/env/pe stx cur bind pe phi ctx marks)
                    (lp rstx))))
               (else
                (raise-syntax-error #f "Bad syntax; no binding for head" cur))))
            (core-expand-expression/head/env/pe stx cur #f pe phi ctx marks)))
        (if (identifier? cur)
          (let ((bind (resolve-identifier/env cur phi ctx marks)))
            (cond
             ((or (not bind) (runtime-binding? bind))
              (core-expand-expression/head/env/pe stx cur bind #f phi ctx marks))
             ((syntax-binding? bind)
              (let ((rstx (core-apply-expander/env (&syntax-binding-e bind) cur
                                                   'apply-macro-expander marks)))
                (if (eq? rstx cur)
                  (core-expand-expression/head/env/pe stx cur bind #f phi ctx marks)
                  (lp rstx))))
             (else
              (raise-syntax-error #f "Bad syntax; no binding for head" cur))))
          (core-expand-expression/head/env/pe stx cur #f #f phi ctx marks))))))

(def (core-expand-expression stx)
  (core-expand-expression/env stx
                              (current-expander-phi)
                              (current-expander-context)
                              (current-expander-marks)))

(def (core-expand-expression+1 stx)
  (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
    (let (stx (core-expand-expression stx))
      (values stx (eval-syntax* stx)))))

(def (core-expand* stx (stop? false))
  (let lp ((stx stx))
    (if (stop? stx) stx
        (let (rstx (core-expand1 stx))
          (if (eq? stx rstx) stx
              (lp rstx))))))

(def (core-expand1 stx)
  (def (step hd)
    (let (bind (resolve-identifier hd))
      (cond
       ((runtime-binding? bind) stx)
       ((syntax-binding? bind)
        (core-apply-expander (&syntax-binding-e bind) stx))
       ((not bind) stx)
       (else
        (raise-syntax-error #f "Bad syntax; no binding for head" stx)))))

  (let ((hd (stx-pair-car stx +stx-not-pair+)))
    (if (not (eq? hd +stx-not-pair+))
      (if (identifier? hd) (step hd) stx)
      (if (identifier? stx) (step stx) stx))))

;; Single-lookup fused head expander with explicit `(phi, ctx, marks)` threading
;; eliminating redundant `##dynamic-ref` calls across head resolution and
;; `%%app`/`%%ref` dispatch.
(def (core-expand-head/bind/env stx phi ctx marks)
  (let lp ((stx stx))
    (let ((hd (stx-pair-car stx +stx-not-pair+)))
      (if (not (eq? hd +stx-not-pair+))
        (if (identifier? hd)
          (let ((bind (resolve-identifier/env hd phi ctx marks)))
            (cond
             ((or (not bind) (runtime-binding? bind))
              (values stx bind #t))
             ((core-expander-binding? bind)
              (values stx bind #t))
             ((syntax-binding? bind)
              (let ((rstx (core-apply-expander/env (&syntax-binding-e bind) stx
                                                   'apply-macro-expander marks)))
                (if (eq? rstx stx)
                  (values stx bind #t)
                  (lp rstx))))
             (else
              (raise-syntax-error #f "Bad syntax; no binding for head" stx))))
          (values stx #f #t))
        (if (identifier? stx)
          (let ((bind (resolve-identifier/env stx phi ctx marks)))
            (cond
             ((or (not bind) (runtime-binding? bind))
              (values stx bind #f))
             ((syntax-binding? bind)
              (let ((rstx (core-apply-expander/env (&syntax-binding-e bind) stx
                                                   'apply-macro-expander marks)))
                (if (eq? rstx stx)
                  (values stx bind #f)
                  (lp rstx))))
             (else
              (raise-syntax-error #f "Bad syntax; no binding for head" stx))))
          (values stx #f #f))))))

(def (core-expand-head/bind stx)
  (core-expand-head/bind/env stx
                             (current-expander-phi)
                             (current-expander-context)
                             (current-expander-marks)))

(def (core-expand-head stx)
  (let-values (((hd _bind _pair?) (core-expand-head/bind stx)))
    hd))

;; block loop driver
;;  expand-special:  lambda (stx K rest rbody) =>> K
;;  expand-e:        lambda (stx) => stx ; expression expansion step
;;  begin-form: symbol?/#f
;;   if symbol?
;;      => syntax-quote; wrap begin-form
;;      => left-folded expanded body
(def (core-expand-block/env stx expand-special
                            begin-form expand-e phi ctx marks)
  (def (expand-splice hd body rest r)
    (if (stx-list? body)
      (K (stx-foldr cons rest body) r)
      (raise-syntax-error #f "Bad syntax; splice body isn't a list" stx hd)))

  (def (expand-cond-expand hd rest r)
    (K (cons (core-expand-cond-expand% hd) rest) r))

  (def (expand-include hd rest r)
    (core-syntax-case hd ()
      ((_ path)
       (stx-string? path)
       (let* ((rpath
               (core-resolve-path path (stx-source hd)))
              (block
               (core-expand-include% hd rpath))
              (rbody
               (parameterize ((current-expander-path
                               (cons rpath (current-expander-path))))
                 (core-expand-block/env block expand-special #f expand-e phi ctx marks))))
         (K rest (append rbody r))))))

  (def (expand-expression hd rest r)
    (K rest (cons (expand-e hd) r)))

  (def (K rest r)
    (core-syntax-case rest ()
      ((hd . rest)
       (let-values (((hd bind pair?) (core-expand-head/bind/env hd phi ctx marks)))
         (if (and pair? (special-form-binding? bind))
           (case (&binding-id bind)
             ((%#begin)
              (expand-splice hd (stx-cdr hd) rest r))
             ((%#cond-expand)
              (expand-cond-expand hd rest r))
             ((%#include)
              (expand-include hd rest r))
             (else
              (expand-special hd K rest r)))
           (if (eq? expand-e core-expand-expression)
             (K rest (cons (core-expand-expression/head/env hd hd bind pair? phi ctx marks) r))
             (expand-expression hd rest r)))))
      (else
       (if begin-form
         (core-quote-form/env begin-form (reverse r) (stx-source stx) ctx marks)
         r))))

  (core-syntax-case stx ()
    ((_ . body)
     (stx-list? body)
     (K body []))))

(def (core-expand-block stx expand-special
                        (begin-form '%#begin)
                        (expand-e core-expand-expression))
  (core-expand-block/env stx expand-special begin-form expand-e
                         (current-expander-phi)
                         (current-expander-context)
                         (current-expander-marks)))

(def (core-expand-block*/env stx expand-special phi ctx marks)
  (match (core-expand-block/env stx expand-special #f core-expand-expression phi ctx marks)
    ([] (raise-syntax-error #f "Bad syntax; empty block" stx))
    ([expr] expr)
    (body
     (core-quote-form/env '%#begin (reverse body) (stx-source stx) ctx marks))))

(def (core-expand-block* stx expand-special)
  (core-expand-block*/env stx expand-special
                          (current-expander-phi)
                          (current-expander-context)
                          (current-expander-marks)))

;; block [transient] special forms:
;;  (%#cond-expand ...)
;;  (%#include ...)

;; (%#cond-expand (<condition> form ...) ...)
(def (core-expand-cond-expand% stx)
  (def (satisfied? condition)
    (core-syntax-case condition (unquote)
      (id
       (identifier? id)
       (core-bound-identifier? id feature-binding?))
      ((unquote expr)
       (eval-syntax+1 expr))
      ((combinator . body)
       (stx-list? body)
       (case (stx-e combinator)
         ((not)     (not (stx-ormap satisfied? body)))
         ((and)     (stx-andmap satisfied? body))
         ((or)      (stx-ormap satisfied? body))
         ((defined) (stx-andmap core-resolve-identifier body))
         (else
          (raise-syntax-error #f "Bad syntax; bad cond-expannd combinator" stx combinator))))))

  (def (loop rest)
    (core-syntax-case rest ()
      ((hd . rest)
       (core-syntax-case hd ()
         ((condition . body)
          (cond
           ((stx-eq? condition 'else)
            (if (stx-null? rest) body
                (raise-syntax-error #f "Bad syntax; clauses after else" stx hd)))
           ((satisfied? condition)
            body)
           (else
            (loop rest))))))
      (() [])))

  (core-syntax-case stx ()
    ((_ . clauses)
     (stx-list? clauses)
      (core-cons 'begin
        (loop clauses)))))

;; (%#include path)
(def (core-expand-include% stx (rpath #f))
  (core-syntax-case stx ()
    ((_ path)
     (stx-string? path)
     (let (rpath
           (or rpath
               (core-resolve-path path (stx-source stx))))
       (if (member rpath (current-expander-path))
         (raise-syntax-error #f "Bad syntax; cyclic expansion" stx
                             (append (member rpath (reverse (current-expander-path))) [rpath]))
         (begin
           (alet (inc-box (current-expander-included-files))
             (set-box! inc-box (cons rpath (unbox inc-box))))
           (syntax-local-rewrap
            (stx-wrap-source
             (core-cons 'begin
               (read-syntax-from-file rpath))
             (stx-source stx)))))))))


;;; expander application
;; Direct exact-type dispatch for built-in expander structs + zero-closure `method-ref`
;; fallback for subclasses (`macro-object`, `syntax-pattern`, `import-expander`, custom
;; expanders), eliminating `bound-method-ref` variadic closure allocations on every macro call.
(def (core-apply-expander/env K stx method marks)
  (let ((res
         (cond
          ((procedure? K)
           (K stx))
          ((and (eq? method 'apply-macro-expander) (##structure? K))
           (let ((tid (##type-id (##structure-type K))))
             (cond
              ((##eq? tid 'gx#user-expander::t)
               (when __DEBUG-EXPANDER
                 (displayln "@expand " (syntax->datum stx))
                 (force-output))
               (core-apply-user-macro/env (&expander-e K) stx
                                          (&user-expander-context K)
                                          (&user-expander-phi K)
                                          'apply-macro-expander
                                          marks))
              ((or (##eq? tid 'gx#core-expander::t)
                   (##eq? tid 'gx#expression-form::t)
                   (##eq? tid 'gx#special-form::t))
               (if (sealed-syntax? stx)
                 stx
                 (let ((inner (&expander-e K)))
                   (if (procedure? inner)
                     (inner stx)
                     (core-apply-expander/env inner stx 'apply-macro-expander marks)))))
              ((##eq? tid 'gx#macro-expander::t)
               (let ((inner (&expander-e K)))
                 (if (procedure? inner)
                   (inner stx)
                   (core-apply-expander/env inner stx 'apply-macro-expander marks))))
              ((##eq? tid 'gx#top-special-form::t)
               (top-special-form::apply-macro-expander K stx))
              ((##eq? tid 'gx#module-special-form::t)
               (module-special-form::apply-macro-expander K stx))
              ((##eq? tid 'gx#rename-macro-expander::t)
               (rename-macro-expander::apply-macro-expander K stx))
              ((method-ref K method)
               => (lambda (m) (m K stx)))
              (else
               (raise-syntax-error #f "Bad syntax; no expander method" stx method)))))
          ((method-ref K method)
           => (lambda (m) (m K stx)))
          (else
           (raise-syntax-error #f "Bad syntax; no expander method" stx method)))))
    (if (and (##structure? res)
             (let ((rtid (##type-id (##structure-type res))))
               (or (##eq? rtid 'gx#syntax-wrap::t)
                   (##eq? rtid 'gerbil#AST::t)
                   (##eq? rtid 'gx#syntax-quote::t)
                   (##eq? rtid 'gx#identifier-wrap::t)
                   (AST? res))))
      res
      (let ((src (stx-source stx)))
        (if src (make-AST res src) res)))))

(def (core-apply-expander K stx (method 'apply-macro-expander))
  (core-apply-expander/env K stx method (current-expander-marks)))

(defmethod {apply-macro-expander expander}
  (lambda (self stx)
    (raise-syntax-error #f "Bad syntax; no applicable expander" stx)))

(defmethod {apply-macro-expander macro-expander}
  (lambda (self stx)
    (with ((macro-expander K) self)
      (core-apply-expander K stx))))

(defmethod {apply-macro-expander core-expander}
  (lambda (self stx)
    (if (sealed-syntax? stx) stx
        (with ((core-expander K) self)
          (core-apply-expander K stx)))))

(defmethod {apply-macro-expander top-special-form}
  (lambda (self stx (top? top-context?))
    (when (and __DEBUG-EXPANDER __DEBUG-VERBOSE)
      (displayln "@expand " (syntax->datum stx))
      (force-output))

    (if (top? (current-expander-context))
      (core-expander::apply-macro-expander self stx)
      (raise-syntax-error #f "Bad syntax; illegal context" stx))))

(defmethod {apply-macro-expander module-special-form}
  (lambda (self stx)
    (top-special-form::apply-macro-expander self stx module-context?)))

(defmethod {apply-macro-expander rename-macro-expander}
  (lambda (self stx)
    (with ((rename-macro-expander id) self)
      (core-syntax-case stx ()
        ((_ . body)
         (core-cons id body))))))

(def (core-apply-user-expander self stx (method 'apply-macro-expander))
  (when __DEBUG-EXPANDER
    (displayln "@expand " (syntax->datum stx))
    (force-output))

  (with ((user-expander K ctx phi) self)
    (core-apply-user-macro K stx ctx phi method)))

(def (core-apply-user-macro/env K stx ctx phi method marks)
  (let* ((mark (make-expander-mark #f ctx phi stx))
         (mstx (stx-apply-mark stx mark))
         (nmarks (cons mark marks)))
    (parameterize ((current-expander-marks nmarks))
      (let ((res (if (procedure? K)
                   (let ((r (K mstx)))
                     (if (and (##structure? r)
                              (let ((rtid (##type-id (##structure-type r))))
                                (or (##eq? rtid 'gx#syntax-wrap::t)
                                    (##eq? rtid 'gerbil#AST::t)
                                    (##eq? rtid 'gx#syntax-quote::t)
                                    (##eq? rtid 'gx#identifier-wrap::t)
                                    (AST? r))))
                       r
                       (let ((src (stx-source mstx)))
                         (if src (make-AST r src) r))))
                   (core-apply-expander/env K mstx method nmarks))))
        (stx-apply-mark res mark)))))

(def (core-apply-user-macro K stx ctx phi method)
  (core-apply-user-macro/env K stx ctx phi method (current-expander-marks)))

(defmethod {apply-macro-expander user-expander}
  core-apply-user-expander)

;;; identifier bindings
;; Fast exact-type `phi-context?` avoiding `##structure-instance-of?` superchain walks
;; and SMP `___binding_glo_load` on the six built-in expander context types while
;; falling back soundly for custom subclasses.
(def (fast-phi-context? ctx)
  (and (##structure? ctx)
       (let ((tid (##type-id (##structure-type ctx))))
         (cond
          ((or (##eq? tid 'gx#local-context::t)
               (##eq? tid 'gx#module-context::t)
               (##eq? tid 'gx#prelude-context::t)
               (##eq? tid 'gx#top-context::t)
               (##eq? tid 'gx#phi-context::t))
           #t)
          ((##eq? tid 'gx#root-context::t) #f)
          (else (&phi-context? ctx))))))

(def (resolve-identifier/env stx phi ctx marks)
  (let ((initial-bind (core-resolve-identifier/env stx phi ctx marks)))
    (let lp ((bind initial-bind) (seen []))
      (if (##structure? bind)
        (let ((tid (##type-id (##structure-type bind))))
          (cond
           ((##eq? tid 'gx#import-binding::t)
            (lp (&import-binding-e bind) seen))
           ((##eq? tid 'gx#alias-binding::t)
            (when (memq bind seen)
              (raise-syntax-error #f "Cyclic alias definition" stx))
            (lp (core-resolve-identifier/env (&alias-binding-e bind) phi ctx marks)
                (cons bind seen)))
           (else bind)))
        bind))))

(def (resolve-identifier stx
                         (phi (+internal-default-arg+))
                         (ctx (+internal-default-arg+)))
  (let ((phi (if (##eq? phi (+internal-default-arg+)) (current-expander-phi) phi)))
    (if (and (##eq? ctx (+internal-default-arg+))
             (##structure? stx)
             (##eq? (##type-id (##structure-type stx)) 'gx#syntax-quote::t))
      (let ((sym (&AST-e stx)))
        (if (symbol? sym)
          (let ((initial-bind
                 (core-resolve-binding sym phi 0
                                       (&syntax-quote-context stx)
                                       (&syntax-quote-marks stx))))
            (let lp ((bind initial-bind) (seen []))
              (if (##structure? bind)
                (let ((tid (##type-id (##structure-type bind))))
                  (cond
                   ((##eq? tid 'gx#import-binding::t)
                    (lp (&import-binding-e bind) seen))
                   ((##eq? tid 'gx#alias-binding::t)
                    (when (memq bind seen)
                      (raise-syntax-error #f "Cyclic alias definition" stx))
                    (lp (core-resolve-identifier (&alias-binding-e bind) phi
                                                 (current-expander-context))
                        (cons bind seen)))
                   (else bind)))
                bind)))
          (raise-syntax-error #f "Bad identifier" stx)))
      (let ((rctx (if (##eq? ctx (+internal-default-arg+))
                    (current-expander-context)
                    ctx)))
        (resolve-identifier/env stx phi rctx (current-expander-marks))))))

(def (bind-identifier! stx val
                       (rebind? #f)
                       (phi (current-expander-phi))
                       (ctx (current-expander-context)))
  (let (rebind?
        (cond
         ((not rebind?) core-context-rebind?)
         ((procedure? rebind?) rebind?)
         (else true)))
    (core-bind! (core-identifier-key stx) val rebind? phi ctx)))

(def (core-resolve-identifier/env stx phi ctx marks)
  (if (and (##structure? stx)
           (##eq? (##type-id (##structure-type stx)) 'gx#syntax-quote::t))
    (let ((sym (&AST-e stx)))
      (if (symbol? sym)
        (core-resolve-binding sym phi 0
                              (&syntax-quote-context stx)
                              (&syntax-quote-marks stx))
        (raise-syntax-error #f "Bad identifier" stx)))
    (let lp ((e stx) (marks marks))
      (cond
       ((symbol? e)
        (core-resolve-binding
         e phi phi ctx
         (if (or (null? marks) (null? (cdr marks))) marks (reverse marks))))
       ((##structure? e)
        (let ((etid (##type-id (##structure-type e))))
          (cond
           ((##eq? etid 'gx#syntax-wrap::t)
            (let* ((wm (&syntax-wrap-mark e))
                   (raw (&AST-e e))
                   (inner (if (and (##structure? raw)
                                   (##eq? (##type-id (##structure-type raw)) 'gerbil#AST::t))
                            (&AST-e raw)
                            raw)))
              (if (and (null? marks) (symbol? inner))
                (if (pair? wm)
                  (core-resolve-binding inner phi phi ctx wm)
                  ;; Zero-cons single-mark direct resolution with single-hop AST peel
                  (or (let ((key (core-expander-mark-subst-ref wm inner)))
                        (and key (core-resolve-binding-in ctx phi phi key)))
                      (core-resolve-binding-in (&expander-mark-context wm)
                                               phi
                                               (&expander-mark-phi wm)
                                               inner)))
                (lp inner
                    (if (pair? wm)
                      (apply-marks-outer wm marks)
                      (apply-mark wm marks))))))
           ((##eq? etid 'gx#identifier-wrap::t)
            (core-resolve-binding (&AST-e e) phi phi ctx
                                  (if (null? marks)
                                    (&identifier-wrap-marks e)
                                    (foldl apply-mark (&identifier-wrap-marks e) marks))))
           ((##eq? etid 'gerbil#AST::t)
            (lp (&AST-e e) marks))
           ((##eq? etid 'gx#syntax-quote::t)
            (let (sym (&AST-e e))
              (if (symbol? sym)
                (core-resolve-binding sym phi 0
                                      (&syntax-quote-context e)
                                      (&syntax-quote-marks e))
                (raise-syntax-error #f "Bad identifier" stx))))
           (else
            (if (AST? e)
              (lp (&AST-e e) marks)
              (raise-syntax-error #f "Bad identifier" stx))))))
       (else
        (raise-syntax-error #f "Bad identifier" stx))))))

(def (core-resolve-identifier stx
                              (phi (current-expander-phi))
                              (ctx (current-expander-context)))
  (core-resolve-identifier/env stx phi ctx (current-expander-marks)))

(def __expander-mark-subst-mutex (make-mutex 'expander/mark-subst))
(def __phi-context-shift-mutex (make-mutex 'expander/phi-shift))

(def __expander-mark-slot-subst 1)
(def __expander-context-slot-table 2)
(def __phi-context-slot-up 4)
(def __phi-context-slot-down 5)
(def __phi-context-slot-mut-ver 6)
(def __module-context-slot-mut-ver __phi-context-slot-mut-ver)

;; Extract unwrapped `symbol-hash-table::t` from a `HashTable::t` wrapper once at context init.
(def (core-extract-raw-symtab tab)
  (and (##structure? tab)
       (##eq? (##type-id (##structure-type tab)) 'HashTable::t)
       (let ((o (##unchecked-structure-ref tab 1 #f #f)))
         (and (##structure? o)
              (##eq? (##type-id (##structure-type o)) 'symbol-hash-table::t)
              o))))

;; Pure O(1) source-path classifier used once at `{:init! module-context}`:
;; classifies `.ss` source files, nested `.ss` submodules (`(Sub ... "/.../a.ss")`),
;; and interactive top-level submodules (`'Foo`) as open source contexts (`#t`),
;; and compiled `.ssi` files/submodules (or `#f` synthetic paths) as `#f`
;; (`inv_NestedSourceSubmoduleNeverBumpsGlobalEpoch`).
(def (core-source-path? p)
  (let ((leaf (if (pair? p) (last p) p)))
    (if (string? leaf)
      (let ((n (string-length leaf)))
        (and (fx>= n 3)
             (eqv? (string-ref leaf (fx- n 1)) #\s)
             (eqv? (string-ref leaf (fx- n 2)) #\s)
             (eqv? (string-ref leaf (fx- n 3)) #\.)))
      (symbol? leaf))))

;; Wait-free Acquire load of an immutable symbolic raw-table substitution snapshot.
(def (core-expander-mark-subst-snapshot mark)
  (__atomic-struct-ref mark __expander-mark-slot-subst (__memory-order-code acquire)))

;; Wait-free symbol lookup against a published immutable substitution snapshot.
(def (core-expander-mark-subst-ref mark id)
  (let (subst (core-expander-mark-subst-snapshot mark))
    (and subst
         (if (and (symbol? id) (##structure? subst))
           (let ((stid (##type-id (##structure-type subst))))
             (cond
              ((##eq? stid 'symbol-hash-table::t)
               (fast-symtab-ref subst id #f))
              ((##eq? stid 'HashTable::t)
               (let ((obj (##unchecked-structure-ref subst 1 #f #f)))
                 (if (and (##structure? obj)
                          (##eq? (##type-id (##structure-type obj)) 'symbol-hash-table::t))
                   (fast-symtab-ref obj id #f)
                   (hash-get subst id))))
              (else
               (expander-table-ref subst id))))
           (expander-table-ref subst id)))))

(def (core-context-shift-existing ctx phi)
  (let K ((ctx ctx) (phi phi))
    (cond
     ((fxzero? phi) ctx)
     ((fast-phi-context? ctx)
      (if (fxpositive? phi)
        (let (up (__atomic-struct-ref ctx __phi-context-slot-up (__memory-order-code acquire)))
          (and up (K up (fx1- phi))))
        (let (down (__atomic-struct-ref ctx __phi-context-slot-down (__memory-order-code acquire)))
          (and down (K down (fx1+ phi))))))
     (else ctx))))

;; Reset single-context (`slot 1`), whole-chain (`slot 10`), 256-slot direct-mapped
;; table (`slot 29`), and legacy mirror slots coherently on global invalidation epoch change
;; (`inv_EpochResetClearsDmVecAndCmap`).
(def (core-expander-cache-reset! cache live-ep)
  (let ((cmap (##vector-ref cache 1))
        (dm-vec (##vector-ref cache 29)))
    (gc-table-clear! cmap)
    (gc-table-clear! (##vector-ref cache 10))
    (let lp ((i 0))
      (when (fx< i 256)
        (##vector-set! dm-vec i #f)
        (lp (fx1+ i))))
    (##vector-set! cache 0 live-ep)
    (##vector-set! cache 2 #f)
    (##vector-set! cache 3 #f)
    (##vector-set! cache 4 #f)
    (##vector-set! cache 5 #f)
    (##vector-set! cache 6 #f)
    (##vector-set! cache 7 #f)
    (##vector-set! cache 8 #f)
    (##vector-set! cache 9 #f)
    (##vector-set! cache 11 #f)
    (##vector-set! cache 12 #f)
    (##vector-set! cache 13 #f)
    (##vector-set! cache 14 #f)
    (##vector-set! cache 19 'uncomputed)
    (##vector-set! cache 20 'uncomputed)
    (##vector-set! cache 21 'uncomputed)
    (##vector-set! cache 22 'uncomputed)
    (##vector-set! cache 23 'uncomputed)
    (##vector-set! cache 24 'uncomputed)
    (##vector-set! cache 25 'uncomputed)
    (##vector-set! cache 26 'uncomputed)
    cache))

;; Ensure thread-private lazy/whole-chain resolution cache is coherent with the
;; global invalidation epoch once per resolution chain (`inv_MruCoherentWithEpoch`).
(def (core-expander-cache-prepare!)
  (let ((cache (current-expander-lazy-cache)))
    (when cache
      (let ((live-ep (core-expander-invalidation-epoch)))
        (unless (fx= (##vector-ref cache 0) live-ep)
          (core-expander-cache-reset! cache live-ep))))
    cache))

;; Inline primordial-thread zero-call fast path for `core-expander-cache-prepare!`.
(defrules fast-expander-cache-prepare! ()
  ((_)
   (let ((c (if (##eq? (##current-thread) ##primordial-thread)
              (##vector-ref __primordial-expander-lazy-cache-cell 0)
              (current-expander-lazy-cache))))
     (when c
       (let ((live-ep (core-expander-invalidation-epoch)))
         (unless (fx= (##vector-ref c 0) live-ep)
           (core-expander-cache-reset! c live-ep))))
     c)))

;; Returns `'frozen` iff `ctx` and its ENTIRE super chain up to `root-context` are
;; strictly chain-frozen (`inv_OnlyEligibleContextsEnterWholeChainCache`), `'mutable`
;; if any ancestor currently holds a transient Pass 1/2 `'mutable` lazy sentinel
;; (`inv_SsiMutableGuardBlocksChainFrozenAndNegSentinel`), or `'open` otherwise.
;; Frozen-origin shifted `phi-context` (`mut-ver == -1`, shifted from `prelude-context`
;; or compiled `.ssi` `module-context`) is `'frozen` when its `lazy` is `#f` or `'frozen`.
(def (core-context-chain-status ctx)
  (let ((lkey +lazy-imports-key+)
        (unused unused-obj))
    (let lp ((c ctx))
      (cond
       ((not c) 'frozen)
       ((not (##structure? c)) 'open)
       (else
        (let ((tid (##type-id (##structure-type c))))
          (cond
           ((##eq? tid 'gx#root-context::t) 'frozen)
           ((##eq? tid 'gx#prelude-context::t)
            (let ((lazy (expander-table-ref (&expander-context-table c) lkey)))
              (cond
               ((not lazy) (lp (&phi-context-super c)))
               ((vector? lazy)
                (let ((tag (##vector-ref lazy 0)))
                  (cond
                   ((##eq? tag 'frozen) (lp (&phi-context-super c)))
                   ((##eq? tag 'mutable) 'mutable)
                   (else 'open))))
               (else 'open))))
           ((##eq? tid 'gx#module-context::t)
            (if (&module-context-src-mod? c)
              'open
              (let ((lazy (let ((raw (&module-context-raw-symtab c)))
                            (if raw
                              (fast-symtab-ref/u raw lkey #f unused)
                              (expander-table-ref (&expander-context-table c) lkey)))))
                (cond
                 ((not lazy) (lp (&phi-context-super c)))
                 ((vector? lazy)
                  (let ((tag (##vector-ref lazy 0)))
                    (cond
                     ((##eq? tag 'frozen) (lp (&phi-context-super c)))
                     ((##eq? tag 'mutable) 'mutable)
                     (else 'open))))
                 (else 'open)))))
           ((##eq? tid 'gx#phi-context::t)
            (let ((lazy (expander-table-ref (&expander-context-table c) lkey)))
              (cond
               ((vector? lazy)
                (let ((tag (##vector-ref lazy 0)))
                  (cond
                   ((##eq? tag 'frozen) (lp (&phi-context-super c)))
                   ((##eq? tag 'mutable) 'mutable)
                   (else 'open))))
               ((and (not lazy) (fx= (&phi-context-mut-ver c) -1))
                (lp (&phi-context-super c)))
               (else 'open))))
           (else 'open))))))))

(def (core-context-chain-frozen? ctx)
  (##eq? (core-context-chain-status ctx) 'frozen))

;; Install a non-evicting direct-mapped negative eligibility sentinel
;; `#(ctx #f #f 'custom 'custom 'custom)` into `dm-vec` for permanently
;; non-eligible contexts (`inv_NegSentinelNeverEvictsRealDmEntry`,
;; `inv_NegSentinelAlwaysMatchesOracle`). Never writes into `chain-cmap`
;; and never overwrites an occupied positive `dm-vec` entry.
(def (core-expander-dm-install-neg! cache ctx)
  (let* ((dm-vec (##vector-ref cache 29))
         (dm-idx (core-expander-dm-index ctx))
         (old (##vector-ref dm-vec dm-idx)))
    (when (or (not old) (not (##vector-ref old 1)))
      (##vector-set! dm-vec dm-idx
                     (##vector ctx #f #f 'custom 'custom 'custom)))))

;; Right-size whole-chain resolution cache tables by context kind to avoid
;; repeated `__raw-table-rehash!` cascades without over-allocating sparse
;; frozen macro-phase `phi-context`s: open source modules hold ~1k resolved
;; symbols (hint 1023), open shifted `phi-context`s hold ~100 (hint 127),
;; preludes/root hold ~400-500 (hint 511), and compiled `.ssi` modules and
;; frozen-origin macro `phi-context`s stay compact (hint 32).
(def (core-expander-make-chain-ctab ctx source?)
  (make-symbolic-table
   (let ((tid (##type-id (##structure-type ctx))))
     (cond
      (source?
       (if (##eq? tid 'gx#phi-context::t) 127 1023))
      ((or (##eq? tid 'gx#prelude-context::t)
           (##eq? tid 'gx#root-context::t))
       511)
      (else 32)))
   0))

;; Refresh a stale versioned `module-context` or `phi-context` whole-chain cache entry
;; after an out-of-band / cross-thread `mut-ver` mismatch (`inv_CrossThreadVersionMismatchRefreshesEntry`).
;; Returns the refreshed 6-slot entry `#(ctx ctab live-ver 'uncomputed 'uncomputed 'uncomputed)`.
(def (core-expander-mru-refresh-source! cache ctx dm-idx)
  (let* ((live-ver (&phi-context-mut-ver ctx))
         (nt (core-expander-make-chain-ctab ctx #t))
         (entry (##vector ctx nt live-ver 'uncomputed 'uncomputed 'uncomputed)))
    (gc-table-set! (##vector-ref cache 10) ctx entry)
    (##vector-set! (##vector-ref cache 29) dm-idx entry)
    (when (##eq? ctx (##vector-ref cache 2))
      (##vector-set! cache 3 nt)
      (##vector-set! cache 11 live-ver)
      (##vector-set! cache 19 'uncomputed)
      (##vector-set! cache 20 'uncomputed))
    entry))

;; Collision-miss fallback for the 256-slot direct-mapped cache: checks `chain-cmap`
;; (`slot 10`) without evicting any entry (`inv_DirectMappedCollisionPreservesCmapEntry`),
;; validates `mut-ver`, and installs the shared entry into `dm-vec[dm-idx]` with
;; 1 single write (zero writes on subsequent hits!).
(def (core-expander-dm-find-entry cache ctx dm-idx)
  (let ((prev (gc-table-ref (##vector-ref cache 10) ctx #f)))
    (if prev
      (let ((v (##vector-ref prev 2)))
        (if (or (not v) (fx= v (&phi-context-mut-ver ctx)))
          (begin
            (##vector-set! (##vector-ref cache 29) dm-idx prev)
            prev)
          (core-expander-mru-refresh-source! cache ctx dm-idx)))
      #f)))

;; Legacy wrapper returning the cached `ctab` for `ctx` via the direct-mapped cache.
(def (core-expander-mru-find-tab cache ctx)
  (let* ((dm-vec (##vector-ref cache 29))
         (dm-idx (core-expander-dm-index ctx))
         (dm-e (##vector-ref dm-vec dm-idx))
         (entry (if (and dm-e (##eq? (##vector-ref dm-e 0) ctx))
                  (let ((v (##vector-ref dm-e 2)))
                    (if (or (not v) (fx= v (&phi-context-mut-ver ctx)))
                      dm-e
                      (core-expander-mru-refresh-source! cache ctx dm-idx)))
                  (core-expander-dm-find-entry cache ctx dm-idx))))
    (and entry (##vector-ref entry 1))))

;; Promote a strictly chain-frozen context into `chain-cmap` (`slot 10`) and
;; 256-slot `dm-vec` (`slot 29`), mirroring slot 0 on cold promotion only.
(def (core-expander-mru-promote-frozen! cache ctx)
  (let* ((cmap (##vector-ref cache 10))
         (dm-idx (core-expander-dm-index ctx))
         (entry (or (gc-table-ref cmap ctx #f)
                    (let ((ne (##vector ctx (core-expander-make-chain-ctab ctx #f) #f 'uncomputed 'uncomputed 'uncomputed)))
                      (gc-table-set! cmap ctx ne)
                      ne)))
         (t (##vector-ref entry 1)))
    (##vector-set! (##vector-ref cache 29) dm-idx entry)
    ;; Cold-promote slot-0/slot-1 mirror for ABI observers (never runs on hot hits).
    (unless (##eq? ctx (##vector-ref cache 2))
      (##vector-set! cache 4 (##vector-ref cache 2))
      (##vector-set! cache 5 (##vector-ref cache 3))
      (##vector-set! cache 12 (##vector-ref cache 11))
      (##vector-set! cache 21 (##vector-ref cache 19))
      (##vector-set! cache 22 (##vector-ref cache 20))
      (##vector-set! cache 2 ctx)
      (##vector-set! cache 3 t)
      (##vector-set! cache 11 #f)
      (##vector-set! cache 19 (##vector-ref entry 3))
      (##vector-set! cache 20 (##vector-ref entry 4)))
    t))

;; Promote an open `.ss` source `module-context` or open shifted `phi-context` (`M.up`)
;; whose `super` is chain-frozen into `chain-cmap` (`slot 10`) and 256-slot `dm-vec`
;; (`slot 29`), validating `mut-ver` (slot 6).
(def (core-expander-mru-promote-source! cache ctx)
  (let* ((cmap (##vector-ref cache 10))
         (dm-idx (core-expander-dm-index ctx))
         (live-ver (&phi-context-mut-ver ctx))
         (prev (gc-table-ref cmap ctx #f))
         (entry (if (and prev (fx= (##vector-ref prev 2) live-ver))
                  prev
                  (let ((ne (##vector ctx (core-expander-make-chain-ctab ctx #t) live-ver 'uncomputed 'uncomputed 'uncomputed)))
                    (gc-table-set! cmap ctx ne)
                    ne)))
         (t (##vector-ref entry 1)))
    (##vector-set! (##vector-ref cache 29) dm-idx entry)
    (unless (##eq? ctx (##vector-ref cache 2))
      (##vector-set! cache 4 (##vector-ref cache 2))
      (##vector-set! cache 5 (##vector-ref cache 3))
      (##vector-set! cache 12 (##vector-ref cache 11))
      (##vector-set! cache 21 (##vector-ref cache 19))
      (##vector-set! cache 22 (##vector-ref cache 20)))
    (##vector-set! cache 2 ctx)
    (##vector-set! cache 3 t)
    (##vector-set! cache 11 live-ver)
    (##vector-set! cache 19 (##vector-ref entry 3))
    (##vector-set! cache 20 (##vector-ref entry 4))
    t))

;; Coherent O(1) in-place update on the mutating thread's direct-mapped / chain-cmap entry
;; after `(core-context-put! source-mod key val)` (`inv_SourcePutCoherentEvenWhenDmEvicted`).
;; Checks `dm-vec[dm-idx]` first and falls back to `chain-cmap` (`slot 10`) when evicted by
;; a hash collision, advancing `ver` ONLY when `cached-ver == prev-ver`, writing `+lazy-cache-absent+`
;; on unbind (`val = #f`), and selectively invalidating `'%%ref`/`'%%app`/`'%#quote` hook modes.
(def (core-expander-cache-on-source-put! ctx key val prev-ver next-ver)
  (let ((cache (if (##eq? (##current-thread) ##primordial-thread)
                 (##vector-ref __primordial-expander-lazy-cache-cell 0)
                 (current-expander-lazy-cache))))
    (when (and cache (not (##eq? key (##vector-ref cache 16))))
      (let* ((dm-vec (##vector-ref cache 29))
             (dm-e (##vector-ref dm-vec (core-expander-dm-index ctx)))
             (entry (if (and dm-e (##eq? (##vector-ref dm-e 0) ctx))
                      dm-e
                      (gc-table-ref (##vector-ref cache 10) ctx #f))))
        (when entry
          (let ((cv (##vector-ref entry 2)))
            (when (and cv (fx= cv prev-ver))
              (let ((absent (##vector-ref cache 17))
                    (ctab (##vector-ref entry 1))
                    (ref-key? (##eq? key '%%ref))
                    (app-key? (##eq? key '%%app))
                    (quote-key? (##eq? key '%#quote)))
                (when (symbol? key)
                  (symbolic-table-set! ctab key (if val val absent)))
                (##vector-set! entry 2 next-ver)
                (when ref-key? (##vector-set! entry 3 'uncomputed))
                (when app-key? (##vector-set! entry 4 'uncomputed))
                (when quote-key? (##vector-set! entry 5 'uncomputed))
                (when (##eq? ctx (##vector-ref cache 2))
                  (##vector-set! cache 11 next-ver)
                  (when ref-key? (##vector-set! cache 19 'uncomputed))
                  (when app-key? (##vector-set! cache 20 'uncomputed)))))))))))

;; Pure O(1) precomputed classifier for an open `.ss` source `module-context`.
(def (core-source-module-context? ctx)
  (&module-context-src-mod? ctx))

(def (core-context-resolve-at ctx phi key)
  (core-context-resolve-at/cache ctx phi key (+internal-default-arg+)))

(def (core-context-resolve-at/cache ctx phi key init-cache)
  (let ((sym? (symbol? key)))
    (let resolve-phi0 ((ctx ctx) (phi phi) (cache init-cache))
      (if (fxzero? phi)
        (let lp ((ctx ctx) (cache cache))
          (let ((tid (and (##structure? ctx) (##type-id (##structure-type ctx)))))
            (cond
             ((##eq? tid 'gx#local-context::t)
              (if sym?
                (let* ((sig (local-bloom-sig key))
                       (rbox (&local-context-root-box ctx))
                       (cur-ver (##vector-ref rbox 0)))
                  (let loc-lp ((c ctx))
                    (if (and (fx= (&local-context-snap-ver c) cur-ver)
                             (not (fx= (fxand (&local-context-chain-bloom c) sig) sig)))
                      ;; O(1) Bloom-proven jump directly to non-local boundary (`inv_FastResolvePhi0MatchesOracle`)
                      (let ((b (&local-context-boundary c)))
                        (and b (lp b cache)))
                      (or (and (fx= (fxand (&local-context-self-bloom c) sig) sig)
                               (let ((tab (&expander-context-table c)))
                                 (cond
                                  ((not tab)
                                   (cond
                                    ((##eq? (&local-context-k0 c) key) (&local-context-v0 c))
                                    ((##eq? (&local-context-k1 c) key) (&local-context-v1 c))
                                    (else #f)))
                                  ((and (##structure? tab)
                                        (##eq? (##type-id (##structure-type tab)) 'symbol-hash-table::t))
                                   (fast-symtab-ref tab key #f))
                                  (else
                                   (expander-table-ref tab key)))))
                          (let ((sup (&phi-context-super c)))
                            (and sup
                                 (if (and (##structure? sup)
                                          (##eq? (##type-id (##structure-type sup)) 'gx#local-context::t))
                                   (loc-lp sup)
                                   (lp sup cache))))))))
                (or (local-context-get ctx key)
                    (let ((sup (&phi-context-super ctx)))
                      (and sup (lp sup cache))))))
             ((##eq? tid 'gx#root-context::t)
              (let ((tab (&expander-context-table ctx)))
                (if (and sym? (##structure? tab)
                         (##eq? (##type-id (##structure-type tab)) 'HashTable::t))
                  (let ((obj (##unchecked-structure-ref tab 1 #f #f)))
                    (if (and (##structure? obj)
                             (##eq? (##type-id (##structure-type obj)) 'symbol-hash-table::t))
                      (and (fx> (##unchecked-structure-ref obj 2 #f #f) 0)
                           (if (and cache (not (##eq? cache (+internal-default-arg+))))
                             (fast-symtab-ref/u obj key #f (##vector-ref cache 15))
                             (fast-symtab-ref obj key #f)))
                      (hash-get tab key)))
                  (expander-table-ref tab key))))
             (else
              (let* ((cache (if (and sym? (##eq? cache (+internal-default-arg+)))
                              (fast-expander-cache-prepare!)
                              cache))
                     (has-cache? (and sym? cache (not (##eq? cache (+internal-default-arg+)))))
                     (dm-entry
                      (and has-cache?
                           (let* ((dm-vec (##vector-ref cache 29))
                                  (dm-idx (core-expander-dm-index ctx))
                                  (e (##vector-ref dm-vec dm-idx)))
                             (if (and e (##eq? (##vector-ref e 0) ctx))
                               (let ((v (##vector-ref e 2)))
                                 (if (or (not v) (fx= v (&phi-context-mut-ver ctx)))
                                   e
                                   (core-expander-mru-refresh-source! cache ctx dm-idx)))
                               (core-expander-dm-find-entry cache ctx dm-idx)))))
                     (mru-ctab (and dm-entry (##vector-ref dm-entry 1))))
                (if mru-ctab
                  ;; Hot whole-chain MRU fast path (`inv_WholeChainResolveMatchesOracle`):
                  ;; 1 single inlined probe covers `M -> P -> R`, `M.up -> P.up -> R`, or `P -> R`
                  ;; (including misses) with zero `___binding_glo_load` via cache-hoisted singletons!
                  (let* ((unused (##vector-ref cache 15))
                         (absent (##vector-ref cache 17))
                         (miss (##vector-ref cache 18))
                         (hit (fast-symtab-ref/u mru-ctab key absent unused)))
                    (cond
                     ((##eq? hit miss) #f)
                     ((not (##eq? hit absent)) hit)
                     (else
                      ;; Cold symbol miss in whole-chain MRU: resolve own -> lazy -> super once,
                      ;; store final chain result (preserving local-over-lazy-over-super shadowing).
                      (let* ((lkey (##vector-ref cache 16))
                             (snap-ver (and (##vector-ref dm-entry 2)
                                            (&phi-context-mut-ver ctx)))
                             (own-res
                              (cond
                               ((##eq? tid 'gx#module-context::t)
                                (let ((raw (&module-context-raw-symtab ctx)))
                                  (if raw
                                    (or (fast-symtab-ref/u raw key #f unused)
                                        (and (not (&module-context-src-mod? ctx))
                                             (let ((lazy (fast-symtab-ref/u raw lkey #f unused)))
                                               (and lazy (__core-context-resolve-lazy ctx lazy key)))))
                                    (let ((tab (&expander-context-table ctx)))
                                      (or (expander-table-ref tab key)
                                          (and (not (&module-context-src-mod? ctx))
                                               (let ((lazy (expander-table-ref tab lkey)))
                                                 (and lazy (__core-context-resolve-lazy ctx lazy key)))))))))
                               (else
                                (let* ((tab (&expander-context-table ctx))
                                       (obj (and (##structure? tab)
                                                 (##eq? (##type-id (##structure-type tab)) 'HashTable::t)
                                                 (let ((o (##unchecked-structure-ref tab 1 #f #f)))
                                                   (and (##structure? o)
                                                        (##eq? (##type-id (##structure-type o)) 'symbol-hash-table::t)
                                                        o)))))
                                  (if obj
                                    (or (fast-symtab-ref/u obj key #f unused)
                                        (and (not snap-ver)
                                             (let ((lazy (fast-symtab-ref/u obj lkey #f unused)))
                                               (and lazy (__core-context-resolve-lazy ctx lazy key)))))
                                    (or (expander-table-ref tab key)
                                        (and (not snap-ver)
                                             (let ((lazy (expander-table-ref tab lkey)))
                                               (and lazy (__core-context-resolve-lazy ctx lazy key))))))))))
                             (res (or own-res
                                      (let ((sup (&phi-context-super ctx)))
                                        (and sup (lp sup cache))))))
                        (when (or (not snap-ver) (fx= snap-ver (&phi-context-mut-ver ctx)))
                          (symbolic-table-set! mru-ctab key (or res miss)))
                        res))))
                  ;; Not yet in whole-chain cache: fast-bypass on direct-mapped negative
                  ;; eligibility sentinel (`dm-entry != #f`, `mru-ctab == #f`), or check
                  ;; eligibility once and cache positive/negative status.
                  (cond
                   ((and (##eq? tid 'gx#module-context::t) (&module-context-src-mod? ctx))
                    (let ((sup (&phi-context-super ctx)))
                      (if (and has-cache? (not dm-entry))
                        (let ((sup-status (core-context-chain-status sup)))
                          (if (##eq? sup-status 'frozen)
                            (let* ((unused (##vector-ref cache 15))
                                   (absent (##vector-ref cache 17))
                                   (miss (##vector-ref cache 18))
                                   (ctab (core-expander-mru-promote-source! cache ctx))
                                   (hit (fast-symtab-ref/u ctab key absent unused)))
                              (cond
                               ((##eq? hit miss) #f)
                               ((not (##eq? hit absent)) hit)
                               (else
                                (let* ((snap-ver (&phi-context-mut-ver ctx))
                                       (raw (&module-context-raw-symtab ctx))
                                       (own-res (if raw
                                                  (and (fx> (##unchecked-structure-ref raw 2 #f #f) 0)
                                                       (fast-symtab-ref/u raw key #f unused))
                                                  (expander-table-ref (&expander-context-table ctx) key)))
                                       (res (or own-res (and sup (lp sup cache)))))
                                  (when (fx= snap-ver (&phi-context-mut-ver ctx))
                                    (symbolic-table-set! ctab key (or res miss)))
                                  res))))
                            (begin
                              (when (##eq? sup-status 'open)
                                (core-expander-dm-install-neg! cache ctx))
                              (let ((raw (&module-context-raw-symtab ctx)))
                                (or (if (and sym? raw)
                                      (and (fx> (##unchecked-structure-ref raw 2 #f #f) 0)
                                           (fast-symtab-ref/u raw key #f (##vector-ref cache 15)))
                                      (expander-table-ref (&expander-context-table ctx) key))
                                    (and sup (lp sup cache)))))))
                        ;; Negative-sentinel hit or uncached mode: direct raw-symtab probe (zero unwrap!)
                        (let ((raw (&module-context-raw-symtab ctx)))
                          (or (if (and sym? raw)
                                (and (fx> (##unchecked-structure-ref raw 2 #f #f) 0)
                                     (if has-cache?
                                       (fast-symtab-ref/u raw key #f (##vector-ref cache 15))
                                       (fast-symtab-ref raw key #f)))
                                (expander-table-ref (&expander-context-table ctx) key))
                              (and sup (lp sup cache)))))))
                   (else
                    ;; Single unwrap for non-source contexts (`prelude-context`, compiled `.ssi`,
                    ;; `phi-context`, plain `top-context`, or uncached mode): skips `chain-status`
                    ;; on negative-sentinel hit (`dm-entry != #f`), promotes frozen-origin /
                    ;; chain-frozen contexts via `promote-frozen!` and open shifted `phi-context`
                    ;; (`M.up`, `mut-ver >= 0`, `lazy = #f`, chain-frozen `super`) via `promote-source!`.
                    (let* ((tab (&expander-context-table ctx))
                           (obj (if (and sym? (##eq? tid 'gx#module-context::t))
                                  (&module-context-raw-symtab ctx)
                                  (and sym? (##structure? tab)
                                       (##eq? (##type-id (##structure-type tab)) 'HashTable::t)
                                       (let ((o (##unchecked-structure-ref tab 1 #f #f)))
                                         (and (##structure? o)
                                              (##eq? (##type-id (##structure-type o)) 'symbol-hash-table::t)
                                              o)))))
                           (cnt (if obj (##unchecked-structure-ref obj 2 #f #f) -1))
                           (lkey (if has-cache? (##vector-ref cache 16) +lazy-imports-key+))
                           (unused (if has-cache? (##vector-ref cache 15) unused-obj))
                           (lazy (cond
                                  ((and obj (fx> cnt 0)) (fast-symtab-ref/u obj lkey #f unused))
                                  (obj #f)
                                  (else (expander-table-ref tab lkey))))
                           (lazy-tag (and (vector? lazy) (##vector-ref lazy 0)))
                           (check-elig? (and has-cache? (not dm-entry) (not (##eq? lazy-tag 'mutable))))
                           (cand-type?
                            (and check-elig?
                                 (or (and (##eq? tid 'gx#prelude-context::t)
                                          (or (not lazy) (##eq? lazy-tag 'frozen)))
                                     (and (##eq? tid 'gx#module-context::t)
                                          (or (not lazy) (##eq? lazy-tag 'frozen)))
                                     (and (##eq? tid 'gx#phi-context::t)
                                          (or (##eq? lazy-tag 'frozen) (not lazy))))))
                           (sup-status (if cand-type?
                                         (core-context-chain-status (&phi-context-super ctx))
                                         'open))
                           (frozen-cand?
                            (and cand-type?
                                 (##eq? sup-status 'frozen)
                                 (or (not (##eq? tid 'gx#phi-context::t))
                                     (##eq? lazy-tag 'frozen)
                                     (fx= (&phi-context-mut-ver ctx) -1))))
                           (versioned-phi-cand?
                            (and cand-type?
                                 (not frozen-cand?)
                                 (##eq? tid 'gx#phi-context::t)
                                 (not lazy)
                                 (##eq? sup-status 'frozen))))
                      (cond
                       (frozen-cand?
                        ;; Strictly chain-frozen context: promote into whole-chain cache (`inv_OnlyEligibleContextsEnterWholeChainCache`)
                        (let* ((absent (##vector-ref cache 17))
                               (miss (##vector-ref cache 18))
                               (ctab (core-expander-mru-promote-frozen! cache ctx))
                               (hit (fast-symtab-ref/u ctab key absent unused)))
                          (cond
                           ((##eq? hit miss) #f)
                           ((not (##eq? hit absent)) hit)
                           (else
                            (let* ((own-res
                                    (or (cond
                                         ((and obj (fx> cnt 0)) (fast-symtab-ref/u obj key #f unused))
                                         (obj #f)
                                         (else (expander-table-ref tab key)))
                                        (and lazy (__core-context-resolve-lazy ctx lazy key))))
                                   (sup (&phi-context-super ctx))
                                   (res (or own-res (and sup (lp sup cache)))))
                              (symbolic-table-set! ctab key (or res miss))
                              res)))))
                       (versioned-phi-cand?
                        ;; Open shifted `phi-context` (`M.up`, `mut-ver >= 0`, `lazy = #f`, chain-frozen `super`):
                        ;; promote into versioned whole-chain cache guarded by `phi-context` slot-6 `mut-ver`
                        ;; (`inv_OpenPhiContextMatchesOracle`, `inv_OpenPhiCrossThreadMutVerRefresh`).
                        (let* ((absent (##vector-ref cache 17))
                               (miss (##vector-ref cache 18))
                               (ctab (core-expander-mru-promote-source! cache ctx))
                               (hit (fast-symtab-ref/u ctab key absent unused)))
                          (cond
                           ((##eq? hit miss) #f)
                           ((not (##eq? hit absent)) hit)
                           (else
                            (let* ((snap-ver (&phi-context-mut-ver ctx))
                                   (own-res
                                    (cond
                                     ((and obj (fx> cnt 0)) (fast-symtab-ref/u obj key #f unused))
                                     (obj #f)
                                     (else (expander-table-ref tab key))))
                                   (sup (&phi-context-super ctx))
                                   (res (or own-res (and sup (lp sup cache)))))
                              (when (fx= snap-ver (&phi-context-mut-ver ctx))
                                (symbolic-table-set! ctab key (or res miss)))
                              res)))))
                       (else
                        ;; Plain mutable `top-context`, `'mutable` lazy, nested `Sub.up`,
                        ;; custom subclass, or uncached mode: NEVER enters whole-chain cache!
                        ;; Install non-evicting negative sentinel when permanently non-eligible
                        ;; (never while `'mutable` appears in `ctx` or its ancestor chain).
                        (when (and check-elig? (##eq? sup-status 'open))
                          (core-expander-dm-install-neg! cache ctx))
                        (or (cond
                             ((and obj (fx> cnt 0)) (fast-symtab-ref/u obj key #f unused))
                             (obj #f)
                             (else (expander-table-ref tab key)))
                            (and (or (##eq? tid 'gx#module-context::t)
                                     (##eq? tid 'gx#prelude-context::t)
                                     (##eq? tid 'gx#top-context::t)
                                     (##eq? tid 'gx#phi-context::t)
                                     (&phi-context? ctx))
                                 (or (and lazy (__core-context-resolve-lazy ctx lazy key))
                                     (let ((sup (&phi-context-super ctx)))
                                       (and sup (lp sup cache)))))))))))))))))
        ;; `phi != 0`: find the FIRST non-#f shifted context along the ancestor chain,
        ;; then delegate directly to `phi = 0` (`inv_PhiNonZeroReductionExact` — since
        ;; `shifted.super == shift(ctx.super, phi)` by construction of `core-context-shift-alloc/locked`,
        ;; eliminating all redundant ancestor `__atomic-struct-ref` calls and sharing the whole-chain cache!).
        (let shift-lp ((ctx ctx))
          (let ((tid (and (##structure? ctx) (##type-id (##structure-type ctx)))))
            (cond
             ((##eq? tid 'gx#local-context::t)
              (if (not (##vector-ref (&local-context-root-box ctx) 1))
                ;; O(1) wait-free skip over all local-context frames when no local in this scope
                ;; tree has ever been phi-shifted (`inv_PhiShiftedFlagPrecedesUpPublish`).
                (let ((b (&local-context-boundary ctx)))
                  (and b (shift-lp b)))
                (let ((next-phi
                       (if (fxpositive? phi)
                         (__atomic-struct-ref ctx __phi-context-slot-up (__memory-order-code acquire))
                         (__atomic-struct-ref ctx __phi-context-slot-down (__memory-order-code acquire)))))
                  (let ((shifted (and next-phi
                                      (cond
                                       ((fx= phi 1) next-phi)
                                       ((fx= phi -1) next-phi)
                                       (else (core-context-shift-existing
                                              next-phi (if (fxpositive? phi) (fx1- phi) (fx1+ phi))))))))
                    (if shifted
                      (resolve-phi0 shifted 0 cache)
                      (let ((sup (&phi-context-super ctx)))
                        (and sup (shift-lp sup))))))))
             ((##eq? tid 'gx#root-context::t)
              (resolve-phi0 ctx 0 cache))
             (else
              (let* ((is-phi? (and tid
                                   (or (##eq? tid 'gx#module-context::t)
                                       (##eq? tid 'gx#prelude-context::t)
                                       (##eq? tid 'gx#top-context::t)
                                       (##eq? tid 'gx#phi-context::t)
                                       (&phi-context? ctx))))
                     (shifted (if is-phi?
                                (cond
                                 ((fx= phi 1)
                                  (__atomic-struct-ref ctx __phi-context-slot-up (__memory-order-code acquire)))
                                 ((fx= phi -1)
                                  (__atomic-struct-ref ctx __phi-context-slot-down (__memory-order-code acquire)))
                                 (else
                                  (core-context-shift-existing ctx phi)))
                                ctx)))
                (if shifted
                  (resolve-phi0 shifted 0 cache)
                  (and is-phi?
                       (let ((sup (&phi-context-super ctx)))
                         (and sup (shift-lp sup))))))))))))))

(def (core-resolve-binding-in ctx phi src-phi key (cache (+internal-default-arg+)))
  (let lp ((phi phi) (dphi (fx- phi src-phi)))
    (cond
     ((core-context-resolve-at/cache ctx phi key cache))
     ((fxzero? dphi) #f)
     ;; phi-displaced macro
     ((fxpositive? dphi)
      (lp (fx1- phi) (fx1- dphi)))
     (else
      (lp (fx1+ phi) (fx1+ dphi))))))

;; identifier key:
;;  original source: id
;;  macro introduced: [id . top-mark] => subst => eid
(def (core-resolve-binding id phi src-phi ctx marks)
  (let lp ((ctx ctx) (src-phi src-phi) (rest marks) (cache (+internal-default-arg+)))
    (if (pair? rest)
      (let* ((hd (car rest))
             (key (core-expander-mark-subst-ref hd id)))
        (if key
          (let ((c (if (##eq? cache (+internal-default-arg+))
                     (fast-expander-cache-prepare!)
                     cache)))
            (or (core-resolve-binding-in ctx phi src-phi key c)
                (lp (&expander-mark-context hd)
                    (&expander-mark-phi hd)
                    (cdr rest)
                    c)))
          (lp (&expander-mark-context hd)
              (&expander-mark-phi hd)
              (cdr rest)
              cache)))
      (core-resolve-binding-in ctx phi src-phi id cache))))

(def (core-bind! key val
                 (rebind? false)
                 (phi (current-expander-phi))
                 (ctx (current-expander-context)))
  (def (update-binding xval)
    (cond
     ((or (rebind? ctx xval val)
          (and (import-binding? xval)
               (or (&import-binding-weak? xval)
                   (and (binding? val)
                        (not (import-binding? val)))))
          (and (extern-binding? xval)
               (runtime-binding? val)
               (eq? (&binding-id val) (&binding-id xval))))
      val)
     ((and (import-binding? val)
           (or (&import-binding-weak? val)
               (and (binding? xval)
                    (eq? (&binding-id val) (&binding-id xval)))))
      xval)
     ((and (import-binding? val)
           (binding? xval))
      ;; common case: be somewhat more friendly to the user at fault
      (raise-syntax-error #f "Bad binding; import conflict" key
                          [(&binding-id val) (expander-context-id (&import-binding-context val))]
                          [(&binding-id xval)
                           (if (import-binding? xval)
                             (expander-context-id (&import-binding-context xval))
                             xval)]))
     (else
      (raise-syntax-error #f "Bad binding; rebind conflict" key val xval))))

  (def (subst! key)
    (match key
      ([id . mark]
       (or (core-expander-mark-subst-ref mark id)
           (with-lock __expander-mark-subst-mutex
             (lambda ()
               (let (cur (core-expander-mark-subst-snapshot mark))
                 (or (and cur (expander-table-ref cur id))
                     ;; Clone into a fresh immutable symbolic raw-table (permanent
                     ;; symbol hash, zero GC lazy rehash on concurrent readers) and
                     ;; release-publish so readers stay wait-free.
                     (let ((eid (core-module-gensym (if (uninterned-symbol? id) '% id)))
                           (nxt (make-symbolic-hash-table/unseeded
                                 (if cur (fx+ (hash-length cur) 1) 2))))
                       (when cur
                         (hash-for-each (lambda (k v) (hash-put! nxt k v)) cur))
                       (hash-put! nxt id eid)
                       (__atomic-struct-set! mark __expander-mark-slot-subst nxt
                                             (__memory-order-code release))
                       eid)))))))
      (else key)))

  (when (and __DEBUG-EXPANDER __DEBUG-VERBOSE)
    (displayln "@bind " key)
    (force-output))

  (core-context-bind! (core-context-shift ctx phi)
                      (subst! key) val
                      update-binding))

;; Single-pass zero-throwaway-allocation identifier key extraction
;; (`inv_ZeroAllocQuoteAndKeyMatchesUnwrap`).
(def (core-identifier-key/env stx marks)
  (cond
   ((symbol? stx)
    (if (pair? marks)
      (cons stx (car marks))
      stx))
   ((##structure? stx)
    (let ((tid (##type-id (##structure-type stx))))
      (cond
       ((##eq? tid 'gerbil#AST::t)
        (let ((e (&AST-e stx)))
          (if (symbol? e)
            (if (pair? marks) (cons e (car marks)) e)
            (raise-syntax-error #f "Bad identifier" stx))))
       ((##eq? tid 'gx#syntax-wrap::t)
        (if (null? marks)
          (let* ((raw (&AST-e stx))
                 (e (if (and (##structure? raw)
                             (##eq? (##type-id (##structure-type raw)) 'gerbil#AST::t))
                      (&AST-e raw)
                      raw)))
            (if (symbol? e)
              (let ((wm (&syntax-wrap-mark stx)))
                (cons e (if (pair? wm) (car wm) wm)))
              (if (identifier? stx)
                (let* ((id (stx-unwrap stx marks))
                       (eid (stx-e id))
                       (imarks (stx-identifier-marks* id)))
                  (if (pair? imarks) (cons eid (car imarks)) eid))
                (raise-syntax-error #f "Bad identifier" stx))))
          (if (identifier? stx)
            (let* ((id (stx-unwrap stx marks))
                   (eid (stx-e id))
                   (imarks (stx-identifier-marks* id)))
              (if (pair? imarks) (cons eid (car imarks)) eid))
            (raise-syntax-error #f "Bad identifier" stx))))
       ((##eq? tid 'gx#identifier-wrap::t)
        (let ((e (&AST-e stx)))
          (if (symbol? e)
            (let ((imarks (if (null? marks)
                            (&identifier-wrap-marks stx)
                            (foldl apply-mark (&identifier-wrap-marks stx) marks))))
              (if (pair? imarks) (cons e (car imarks)) e))
            (raise-syntax-error #f "Bad identifier" stx))))
       ((##eq? tid 'gx#syntax-quote::t)
        (let ((e (&AST-e stx)))
          (if (symbol? e)
            (let ((imarks (&syntax-quote-marks stx)))
              (if (pair? imarks) (cons e (car imarks)) e))
            (raise-syntax-error #f "Bad identifier" stx))))
       ((identifier? stx)
        (let* ((id (stx-unwrap stx marks))
               (eid (stx-e id))
               (imarks (stx-identifier-marks* id)))
          (if (pair? imarks)
            (cons eid (car imarks))
            eid)))
       (else
        (raise-syntax-error #f "Bad identifier" stx)))))
   (else
    (raise-syntax-error #f "Bad identifier" stx))))

(def (core-identifier-key stx)
  (core-identifier-key/env stx (current-expander-marks)))

;;; context ops
(cond-expand
  (gerbil-core
   (defrules &phi-context? ()
     ((_ ctx)
      (fx> (##structure-length ctx) 3))))
  (else
   (def &phi-context? phi-context?)))

;; True iff `ctx` is an immutable/compiled origin (`prelude-context`, compiled `.ssi`
;; `module-context`, or an already frozen-origin `phi-context` with `mut-ver == -1`).
;; Propagated into shifted `phi-context` slot 6 (`-1`) before release-publishing `up`/`down`
;; (`inv_FrozenOriginPhiShiftsMarkedNegOne`).
(def (core-phi-origin-frozen? ctx)
  (and (##structure? ctx)
       (let ((tid (##type-id (##structure-type ctx))))
         (or (##eq? tid 'gx#prelude-context::t)
             (and (##eq? tid 'gx#module-context::t)
                  (not (&module-context-src-mod? ctx)))
             (and (##eq? tid 'gx#phi-context::t)
                  (fx= (&phi-context-mut-ver ctx) -1))))))

(def (core-context-shift-up ctx super)
  (or (&phi-context-up ctx)
      (let (ctx+1 (make-phi-context (gensym 'phi) super))
        ;; Stamp frozen-origin `mut-ver = -1` and back-pointer before release-publishing up link.
        (when (core-phi-origin-frozen? ctx)
          (set! (&phi-context-mut-ver ctx+1) -1))
        (set! (&phi-context-down ctx+1) ctx)
        (__atomic-struct-set! ctx __phi-context-slot-up ctx+1 (__memory-order-code release))
        ctx+1)))

(def (core-context-shift-down ctx super)
  (or (&phi-context-down ctx)
      (let (ctx-1 (make-phi-context (gensym 'phi) super))
        ;; Stamp frozen-origin `mut-ver = -1` and back-pointer before release-publishing down link.
        (when (core-phi-origin-frozen? ctx)
          (set! (&phi-context-mut-ver ctx-1) -1))
        (set! (&phi-context-up ctx-1) ctx)
        (__atomic-struct-set! ctx __phi-context-slot-down ctx-1 (__memory-order-code release))
        ctx-1)))

(def (core-context-shift-alloc/locked ctx delta make-delta-context)
  (let (existing (if (fxpositive? delta)
                   (&phi-context-up ctx)
                   (&phi-context-down ctx)))
    (or existing
        (let (super (&phi-context-super ctx))
          (if super
            (let ((super (core-context-shift/locked super delta)))
              ;; Mark scope-tree `phi-shifted?` BEFORE release-publishing `up`/`down`
              ;; (`inv_PhiShiftedFlagPrecedesUpPublish`).
              (when (and (##structure? ctx) (##eq? (##structure-type ctx) local-context::t))
                (__atomic-slot-exchange! (&local-context-root-box ctx) 1 #t
                                         (__memory-order-code release)))
              (make-delta-context ctx super))
            (error "Bad context" ctx))))))

(def (core-context-shift/locked ctx phi)
  (let K ((ctx ctx) (phi phi))
    (cond
     ((fxzero? phi) ctx)
     ((&phi-context? ctx)
      (if (fxpositive? phi)
        (let (up (or (&phi-context-up ctx)
                     (core-context-shift-alloc/locked ctx +1 core-context-shift-up)))
          (K up (fx1- phi)))
        (let (down (or (&phi-context-down ctx)
                       (core-context-shift-alloc/locked ctx -1 core-context-shift-down)))
          (K down (fx1+ phi)))))
     (else ctx))))

(def (core-context-shift-alloc ctx delta make-delta-context phi)
  (let (ctx+d
        (with-lock __phi-context-shift-mutex
          (lambda ()
            (core-context-shift-alloc/locked ctx delta make-delta-context))))
    (core-context-shift ctx+d (fx- phi delta))))

(def (core-context-shift ctx phi)
  (let K ((ctx ctx) (phi phi))
    (cond
     ((fxzero? phi) ctx)
     ((&phi-context? ctx)
      (if (fxpositive? phi)
        (let (up (__atomic-struct-ref ctx __phi-context-slot-up (__memory-order-code acquire)))
          (if up
            (K up (fx1- phi))
            (core-context-shift-alloc ctx +1 core-context-shift-up phi)))
        (let (down (__atomic-struct-ref ctx __phi-context-slot-down (__memory-order-code acquire)))
          (if down
            (K down (fx1+ phi))
            (core-context-shift-alloc ctx -1 core-context-shift-down phi)))))
     (else ctx))))

;; Direct symbolic-table lookup/store supporting both bare unwrapped
;; `symbol-hash-table::t` and `HashTable::t`-wrapped tables, with transparent
;; fallback to `hash-get` / `hash-put!` for non-symbol keys or custom tables
;; (`inv_SymbolicFallbackSafe`).
(def (expander-table-ref tab key)
  (if (##structure? tab)
    (let ((stid (##type-id (##structure-type tab))))
      (cond
       ((##eq? stid 'symbol-hash-table::t)
        (and (symbol? key) (fast-symtab-ref tab key #f)))
       ((##eq? stid 'HashTable::t)
        (let ((obj (##unchecked-structure-ref tab 1 #f #f)))
          (if (and (##structure? obj)
                   (##eq? (##type-id (##structure-type obj)) 'symbol-hash-table::t)
                   (symbol? key))
            (fast-symtab-ref obj key #f)
            (hash-get tab key))))
       (else
        (hash-get tab key))))
    (hash-get tab key)))

(def (expander-table-set! tab key val)
  (if (##structure? tab)
    (let ((stid (##type-id (##structure-type tab))))
      (cond
       ((##eq? stid 'symbol-hash-table::t)
        (symbolic-table-set! tab key val))
       ((##eq? stid 'HashTable::t)
        (let ((obj (##unchecked-structure-ref tab 1 #f #f)))
          (if (and (##structure? obj)
                   (##eq? (##type-id (##structure-type obj)) 'symbol-hash-table::t)
                   (symbol? key))
            (symbolic-table-set! obj key val)
            (hash-put! tab key val))))
       (else
        (hash-put! tab key val))))
    (hash-put! tab key val))
  val)

(def (local-context-get ctx key)
  (let ((tab (&expander-context-table ctx)))
    (cond
     ((not tab)
      (cond
       ((##eq? (&local-context-k0 ctx) key) (&local-context-v0 ctx))
       ((##eq? (&local-context-k1 ctx) key) (&local-context-v1 ctx))
       (else #f)))
     ((and (symbol? key)
           (##structure? tab)
           (##eq? (##type-id (##structure-type tab)) 'symbol-hash-table::t))
      (fast-symtab-ref tab key #f))
     (else
      (expander-table-ref tab key)))))

(def (local-context-spill-to-hash! ctx key val)
  (let ((ht (make-hash-table-eq))
        (tab (&expander-context-table ctx)))
    (if (not tab)
      (let ((k0 (&local-context-k0 ctx))
            (k1 (&local-context-k1 ctx)))
        (unless (##eq? k0 unused-obj)
          (hash-put! ht k0 (&local-context-v0 ctx)))
        (unless (##eq? k1 unused-obj)
          (hash-put! ht k1 (&local-context-v1 ctx))))
      (if (and (##structure? tab) (##eq? (##structure-type tab) symbol-hash-table::t))
        (raw-table-for-each tab (lambda (k v) (hash-put! ht k v)))
        (hash-for-each (lambda (k v) (hash-put! ht k v)) tab)))
    (hash-put! ht key val)
    ;; Release-publish populated table without clearing inline slots (`inv_SpillPreservesAllInlineBindings`).
    (__atomic-struct-set! ctx __expander-context-slot-table ht (__memory-order-code release))
    val))

(def (local-context-put! ctx key val)
  (let* ((sym? (symbol? key))
         (sig (if sym? (local-bloom-sig key) 0)))
    (when sym?
      (set! (&local-context-self-bloom ctx) (fxior (&local-context-self-bloom ctx) sig))
      (set! (&local-context-chain-bloom ctx) (fxior (&local-context-chain-bloom ctx) sig)))
    (let ((tab (&expander-context-table ctx)))
      (cond
       ((not tab)
        (if sym?
          (let ((k0 (&local-context-k0 ctx)))
            (cond
             ((or (##eq? k0 unused-obj) (##eq? k0 key))
              ;; In-place insert/rebind in slot 0 (`inv_RebindInlineDoesNotDuplicateOrSpill`)
              (set! (&local-context-v0 ctx) val)
              (set! (&local-context-k0 ctx) key))
             (else
              (let ((k1 (&local-context-k1 ctx)))
                (if (or (##eq? k1 unused-obj) (##eq? k1 key))
                  (begin
                    (set! (&local-context-v1 ctx) val)
                    (set! (&local-context-k1 ctx) key))
                  ;; 3rd distinct symbol key: prepare bare unwrapped `symbol-hash-table::t`
                  ;; containing k0, k1, and key BEFORE release-publishing (`inv_SpillPreservesAllInlineBindings`).
                  (let ((raw (make-symbol-hash-table (make-vector 8 unused-obj) 0 4 symbolic-hash eq? 0 #f)))
                    (symbolic-table-set! raw k0 (&local-context-v0 ctx))
                    (symbolic-table-set! raw k1 (&local-context-v1 ctx))
                    (symbolic-table-set! raw key val)
                    (__atomic-struct-set! ctx __expander-context-slot-table raw
                                          (__memory-order-code release))))))))
          (local-context-spill-to-hash! ctx key val)))
       ((and (##structure? tab) (##eq? (##type-id (##structure-type tab)) 'symbol-hash-table::t))
        (if sym?
          (symbolic-table-set! tab key val)
          (local-context-spill-to-hash! ctx key val)))
       (else
        (expander-table-set! tab key val))))
    ;; Late outer mutation after child creation: atomically bump per-tree version
    ;; (`inv_ChainBloomSupersetWhenFresh`, `inv_StaleParentTaintsChild`).
    (when (&local-context-has-child? ctx)
      (let* ((rbox (&local-context-root-box ctx))
             (cur (__atomic-slot-load rbox 0 (__memory-order-code acquire))))
        (__atomic-slot-exchange! rbox 0 (fx1+ cur) (__memory-order-code release))))
    val))

(def (core-context-get ctx key)
  (if (and (##structure? ctx) (##eq? (##type-id (##structure-type ctx)) 'gx#local-context::t))
    (local-context-get ctx key)
    (expander-table-ref (&expander-context-table ctx) key)))

;; Pre-publication write/remove helpers strictly for brand-new, thread-private
;; unpublished contexts (`{:init! prelude-context}`, `core-try-load-compiled-ssi`
;; guarded by `'mutable` lazy sentinel): avoids global invalidation epoch bumps
;; and cross-thread cache flushes (`inv_SsiInitMutableGuardPreventsEarlyCache`).
(def (core-context-init-put! ctx key val)
  (let ((tid (and (##structure? ctx) (##type-id (##structure-type ctx)))))
    (if (##eq? tid 'gx#module-context::t)
      (let ((raw (&module-context-raw-symtab ctx)))
        (if (and raw (symbol? key))
          (symbolic-table-set! raw key val)
          (expander-table-set! (&expander-context-table ctx) key val)))
      (expander-table-set! (&expander-context-table ctx) key val))
    val))

(def (core-context-init-remove! ctx key)
  (let ((tid (and (##structure? ctx) (##type-id (##structure-type ctx)))))
    (if (##eq? tid 'gx#module-context::t)
      (let ((raw (&module-context-raw-symtab ctx)))
        (if (and raw (symbol? key))
          (symbolic-table-delete! raw key)
          (hash-remove! (&expander-context-table ctx) key)))
      (hash-remove! (&expander-context-table ctx) key))
    (void)))

(def (core-context-put! ctx key val)
  ;;(displayln `(core-context-put! ,(expander-context-id ctx) ,key ,val))
  (let ((tid (and (##structure? ctx) (##type-id (##structure-type ctx)))))
    (cond
     ((##eq? tid 'gx#local-context::t)
      (local-context-put! ctx key val))
     ((and (##eq? tid 'gx#module-context::t) (&module-context-src-mod? ctx))
      (let ((raw (&module-context-raw-symtab ctx)))
        (if (and raw (symbol? key))
          (symbolic-table-set! raw key val)
          (expander-table-set! (&expander-context-table ctx) key val)))
      (let* ((prev-ver (&phi-context-mut-ver ctx))
             (next-ver (fx1+ prev-ver)))
        (__atomic-struct-set! ctx __phi-context-slot-mut-ver next-ver (__memory-order-code release))
        (core-expander-cache-on-source-put! ctx key val prev-ver next-ver))
      val)
     ((##eq? tid 'gx#phi-context::t)
      (let* ((tab (&expander-context-table ctx))
             (prev-ver (&phi-context-mut-ver ctx))
             (frozen-origin? (fx= prev-ver -1))
             (lazy-before (and (not frozen-origin?)
                               (not (eq? key +lazy-imports-key+))
                               (expander-table-ref tab +lazy-imports-key+))))
        (expander-table-set! tab key val)
        (if (or frozen-origin?
                (eq? key +lazy-imports-key+)
                (and (vector? lazy-before) (eq? (##vector-ref lazy-before 0) 'frozen)))
          (core-expander-bump-invalidation-epoch!)
          (let ((next-ver (fx1+ prev-ver)))
            (__atomic-struct-set! ctx __phi-context-slot-mut-ver next-ver (__memory-order-code release))
            (core-expander-cache-on-source-put! ctx key val prev-ver next-ver))))
      val)
     (else
      (expander-table-set! (&expander-context-table ctx) key val)
      ;; Bump global invalidation epoch when mutating any potentially chain-frozen context
      ;; (`inv_AncestorMutationBumpsEpochAndFlushesAllThreads`), while keeping plain `top-context`
      ;; zero-contention.
      (when (or (##eq? tid 'gx#root-context::t)
                (##eq? tid 'gx#prelude-context::t)
                (##eq? tid 'gx#module-context::t)
                (eq? key +lazy-imports-key+))
        (core-expander-bump-invalidation-epoch!))
      val))))

;; Private uninterned symbol sentinel keys stored inside compiled `.ssi` context tables
;; BEFORE publication (preserving exact `phi-context`/`module-context` struct ABI,
;; `symbolic-table` compatibility, and automatic GC reclamation on invalidation).
(def +lazy-imports-key+ (gensym 'lazy-imports))
(def +export-index-key+ (gensym 'export-index))

;; Lock-free read-only lazy import resolver hook populated by `gerbil/expander/module`.
;; Compiled `.ssi` contexts attach immutable lazy import descriptors under `+lazy-imports-key+`
;; before publication, eliminating eager import-binding explosion while staying 100% wait-free
;; across SMP cores (`inv_ZeroMutationAfterPublish`, `inv_LazyResolutionMatchesEagerOracle`).
(def __core-context-resolve-lazy (lambda (_ctx _lazy _key) #f))

(def (__set-core-context-resolve-lazy! fn)
  (set! __core-context-resolve-lazy fn))

;; Strictly single-context non-recursive lazy cache (`slot 1` ONLY; never reads or writes
;; whole-chain `chain-cmap` / MRU `slots 2..14`, `inv_SingleContextGetLazyIsolatedFromWholeChain`).
(def (core-context-resolve-lazy/cached ctx lazy key cache)
  (if (and cache
           (vector? lazy)
           (eq? (vector-ref lazy 0) 'frozen)
           (symbol? key))
    (let ((live-ep (core-expander-invalidation-epoch))
          (cmap (vector-ref cache 1)))
      (unless (fx= (vector-ref cache 0) live-ep)
        (core-expander-cache-reset! cache live-ep))
      (let* ((ctab (or (gc-table-ref cmap ctx #f)
                       (let ((nt (make-symbolic-table 32 0)))
                         (gc-table-set! cmap ctx nt)
                         nt)))
             (hit (fast-symtab-ref ctab key +lazy-cache-absent+)))
        (cond
         ((eq? hit +lazy-cache-miss+) #f)
         ((not (eq? hit +lazy-cache-absent+)) hit)
         (else
          (let ((res (__core-context-resolve-lazy ctx lazy key)))
            (symbolic-table-set! ctab key (or res +lazy-cache-miss+))
            res)))))
    (__core-context-resolve-lazy ctx lazy key)))

(def (core-context-get/lazy ctx key)
  (if (##eq? (##type-id (##structure-type ctx)) 'gx#local-context::t)
    (local-context-get ctx key)
    (let ((tab (&expander-context-table ctx)))
      (or (expander-table-ref tab key)
          (and (fast-phi-context? ctx)
               (let ((lazy (expander-table-ref tab +lazy-imports-key+)))
                 (and lazy
                      (core-context-resolve-lazy/cached
                       ctx lazy key (current-expander-lazy-cache)))))))))
(def (core-context-resolve ctx key)
  (let lp ((ctx ctx))
    (if (and (##structure? ctx) (##eq? (##type-id (##structure-type ctx)) 'gx#local-context::t))
      (or (local-context-get ctx key)
          (let ((sup (&phi-context-super ctx)))
            (and sup (lp sup))))
      (let ((tab (&expander-context-table ctx)))
        (cond
         ((expander-table-ref tab key))
         ((and (&phi-context? ctx)
               (expander-table-ref tab +lazy-imports-key+))
          => (lambda (lazy)
               (or (__core-context-resolve-lazy ctx lazy key)
                   (let ((sup (&phi-context-super ctx)))
                     (and sup (lp sup))))))
         ((and (&phi-context? ctx) (&phi-context-super ctx)) => lp)
         (else #f))))))

(def (core-context-bind! ctx key val rebind)
  (cond
   ((core-context-get/lazy ctx key)
    => (lambda (xval) (core-context-put! ctx key (rebind xval))))
   (else
    (core-context-put! ctx key val))))

(def (core-context-top (ctx (current-expander-context))
                       (stop? top-context?))
  (let lp ((ctx (if (and (##eq? stop? top-context?)
                         (##structure? ctx)
                         (##eq? (##type-id (##structure-type ctx)) 'gx#local-context::t))
                  (&local-context-boundary ctx)
                  ctx)))
    (cond
     ((stop? ctx) ctx)
     ((phi-context? ctx)
      (lp (&phi-context-super ctx)))
     (else #f))))

(def (core-context-root (ctx (current-expander-context)))
  (let lp ((ctx (if (and (##structure? ctx)
                         (##eq? (##type-id (##structure-type ctx)) 'gx#local-context::t))
                  (&local-context-boundary ctx)
                  ctx)))
    (if (phi-context? ctx)
      (lp (&phi-context-super ctx))
      ctx)))

(def (core-context-rebind? (ctx (current-expander-context)) . ignore)
  (or (current-expander-allow-rebind?)
      (and (top-context? ctx)
           (not (module-context? ctx))
           (not (prelude-context? ctx)))))

(def (core-context-namespace (ctx (current-expander-context)))
  (cond
   ((core-context-top ctx)
    => (lambda (ctx)
         (and (module-context? ctx)
              (&module-context-ns ctx))))
   (else #f)))

;;; etc
(def (expander-binding? bind (is? expander?))
  (and (syntax-binding? bind)
       (is? (&syntax-binding-e bind))))

(def (core-expander-binding? bind)
  (expander-binding? bind core-expander?))
(def (expression-form-binding? bind)
  (expander-binding? bind expression-form?))
(def (direct-special-form-binding? bind)
  (def (direct-special-form? obj)
    (direct-instance? special-form::t obj))
  (expander-binding? bind direct-special-form?))

(def (special-form-binding? bind)
  (expander-binding? bind special-form?))


(def (feature-binding? bind)
  (def (feature? e)
    (or (feature-expander? e)
        (module-context? e)))
  (expander-binding? bind feature?))

(def (private-feature-binding? bind)
  (expander-binding? bind private-feature-expander?))

(def (core-bound-identifier? id (bound? core-expander-binding?))
  (and (identifier? id)
       (bound? (resolve-identifier id))))

(def (core-identifier=? x y)
  (def (y=? xid)
    ((if (list? y) memq eq?) xid y))

  (let (bind (resolve-identifier x))
    (if (binding? bind)
      (y=? (&binding-id bind))
      (y=? (stx-e x)))))

(def (core-extern-symbol? e)
  (and (interned-symbol? e)
       (string-index (symbol->string e) #\#)))

;; Single-pass zero-throwaway-allocation syntax quoting (`inv_ZeroAllocQuoteAndKeyMatchesUnwrap`):
;; constructs `syntax-quote` directly for symbols, plain `AST`, `syntax-wrap`,
;; `identifier-wrap`, and returns sealed `syntax-quote` unchanged without allocating
;; a transient `identifier-wrap` via `stx-unwrap`.
(def (core-quote-syntax/env stx src ctx marks)
  (if (##structure? stx)
    (let ((tid (##type-id (##structure-type stx))))
      (if (##eq? tid 'gx#syntax-quote::t)
        stx
        (let ((sqt syntax-quote::t))
          (cond
           ((##eq? tid 'gerbil#AST::t)
            (let ((e (&AST-e stx)))
              (##structure sqt e (or (&AST-source stx) src) ctx
                           (if (or (null? marks) (null? (cdr marks)))
                             marks
                             (reverse marks)))))
           ((##eq? tid 'gx#identifier-wrap::t)
            (let ((e (&AST-e stx)))
              (if (symbol? e)
                (##structure sqt e (or (&AST-source stx) src) ctx
                             (if (null? marks)
                               (&identifier-wrap-marks stx)
                               (foldl apply-mark (&identifier-wrap-marks stx) marks)))
                (##structure sqt e (or (&AST-source stx) src) ctx
                             (if (or (null? marks) (null? (cdr marks)))
                               marks
                               (reverse marks))))))
           ((##eq? tid 'gx#syntax-wrap::t)
            (if (null? marks)
              (let* ((raw (&AST-e stx))
                     (ast? (and (##structure? raw)
                                (##eq? (##type-id (##structure-type raw)) 'gerbil#AST::t)))
                     (e (if ast? (&AST-e raw) raw)))
                (if (symbol? e)
                  (let ((wm (&syntax-wrap-mark stx)))
                    (##structure sqt e
                                 (or (if ast? (&AST-source raw) (&AST-source stx)) src)
                                 ctx
                                 (if (pair? wm) wm (cons wm '()))))
                  (let lp ((cur raw)
                           (m (let ((wm (&syntax-wrap-mark stx)))
                                (if (pair? wm) (apply-marks-outer wm '()) [wm])))
                           (csrc (&AST-source stx)))
                    (cond
                     ((symbol? cur)
                      (##structure sqt cur (or csrc src) ctx
                                   (if (or (null? m) (null? (cdr m))) m (reverse m))))
                     ((##structure? cur)
                      (let ((ctid (##type-id (##structure-type cur))))
                        (cond
                         ((##eq? ctid 'gx#syntax-quote::t) cur)
                         ((##eq? ctid 'gx#syntax-wrap::t)
                          (let ((iwm (&syntax-wrap-mark cur)))
                            (lp (&AST-e cur)
                                (if (pair? iwm) (apply-marks-outer iwm m) (apply-mark iwm m))
                                (&AST-source cur))))
                         ((##eq? ctid 'gx#identifier-wrap::t)
                          (let ((ie (&AST-e cur)))
                            (if (symbol? ie)
                              (##structure sqt ie (or (&AST-source cur) src) ctx
                                           (if (null? m)
                                             (&identifier-wrap-marks cur)
                                             (foldl apply-mark (&identifier-wrap-marks cur) m)))
                              (##structure sqt ie (or (&AST-source cur) src) ctx '()))))
                         ((##eq? ctid 'gerbil#AST::t)
                          (lp (&AST-e cur) m (&AST-source cur)))
                         (else
                          (if (AST? cur)
                            (lp (&AST-e cur) m (&AST-source cur))
                            (##structure sqt (stx-e stx) (or (stx-source stx) src) ctx '()))))))
                     (else
                      (##structure sqt (stx-e stx) (or (stx-source stx) src) ctx '()))))))
              (let lp ((cur stx) (m marks) (csrc (&AST-source stx)))
                (cond
                 ((symbol? cur)
                  (##structure sqt cur (or csrc src) ctx
                               (if (or (null? m) (null? (cdr m))) m (reverse m))))
                 ((##structure? cur)
                  (let ((ctid (##type-id (##structure-type cur))))
                    (cond
                     ((##eq? ctid 'gx#syntax-quote::t) cur)
                     ((##eq? ctid 'gx#syntax-wrap::t)
                      (let ((iwm (&syntax-wrap-mark cur)))
                        (lp (&AST-e cur)
                            (if (pair? iwm) (apply-marks-outer iwm m) (apply-mark iwm m))
                            (&AST-source cur))))
                     ((##eq? ctid 'gx#identifier-wrap::t)
                      (let ((ie (&AST-e cur)))
                        (if (symbol? ie)
                          (##structure sqt ie (or (&AST-source cur) src) ctx
                                       (if (null? m)
                                         (&identifier-wrap-marks cur)
                                         (foldl apply-mark (&identifier-wrap-marks cur) m)))
                          (##structure sqt (stx-e stx) (or (stx-source stx) src) ctx
                                       (if (or (null? marks) (null? (cdr marks)))
                                         marks
                                         (reverse marks))))))
                     ((##eq? ctid 'gerbil#AST::t)
                      (lp (&AST-e cur) m (&AST-source cur)))
                     (else
                      (if (AST? cur)
                        (lp (&AST-e cur) m (&AST-source cur))
                        (##structure sqt (stx-e stx) (or (stx-source stx) src) ctx
                                     (if (or (null? marks) (null? (cdr marks)))
                                       marks
                                       (reverse marks))))))))
                 (else
                  (##structure sqt (stx-e stx) (or (stx-source stx) src) ctx
                               (if (or (null? marks) (null? (cdr marks)))
                                 marks
                                 (reverse marks))))))))
           (else
            (cond
             ((sealed-syntax-unwrap stx))
             ((identifier? stx)
              (let (id (stx-unwrap stx marks))
                (##structure sqt (&AST-e id) (or (&AST-source id) src)
                             ctx (&identifier-wrap-marks id))))
             (else
              (##structure sqt (stx-e stx) (or (stx-source stx) src)
                           ctx (if (or (null? marks) (null? (cdr marks)))
                                 marks
                                 (reverse marks))))))))))
    (##structure syntax-quote::t stx src ctx (if (or (null? marks) (null? (cdr marks)))
                                               marks
                                               (reverse marks)))))

(def (core-quote-syntax stx
                        (src #f)
                        (ctx (current-expander-context))
                        (marks (current-expander-marks)))
  (core-quote-syntax/env stx src ctx marks))

;; Quote a core form `(head . args)` with explicit `(ctx, marks)` (zero `##dynamic-ref`,
;; single `syntax-quote::t` global load).
(def (core-quote-form/env head args src ctx marks)
  (let ((rmarks (if (or (null? marks) (null? (cdr marks)))
                  marks
                  (reverse marks)))
        (sqt syntax-quote::t))
    (##structure sqt
     (cons (##structure sqt head #f ctx rmarks) args)
     src ctx rmarks)))

;; Quote a core form `(head . args)` with a single read of `(current-expander-context)`
;; and `(current-expander-marks)` plus shared reversed marks.
(def (core-quote-form head args src)
  (core-quote-form/env head args src
                       (current-expander-context)
                       (current-expander-marks)))

(def (core-cons hd tl)
  (cons (core-quote-syntax hd) tl))

(def (core-list hd . rest)
  (cons (core-quote-syntax hd) rest))

(def (core-cons* hd . rest)
  (apply cons* (core-quote-syntax hd) rest))

(def (core-resolve-path stx-path (rel #f))
  (let ((path (stx-e stx-path))
        (reldir
         (let lp ((relsrc (or (stx-source stx-path) rel)))
            (cond
             ((AST? relsrc)
              (lp (or (stx-source relsrc)
                      (stx-e relsrc))))
             ((source-location-path? relsrc)
              (path-directory (source-location-path relsrc)))
             ((string? relsrc)
              (path-directory relsrc))
             ((not (null? (current-expander-path)))
              (path-directory (car (current-expander-path))))
             (else
              (current-directory))))))
    (path-expand path (__path-normalize-fast reldir))))

(def (core-deserialize-mark repr (ctx (current-expander-context)))
  (match repr
    ([phi . subs]
     (let (subst (and (not (null? subs)) (list->hash-table-symbolic subs)))
       (make-expander-mark subst ctx phi #f)))))

(def (syntax-local-rewrap stx)
  (stx-rewrap stx (current-expander-marks)))
(def (syntax-local-unwrap stx)
  (stx-unwrap stx (current-expander-marks)))
(def (syntax-local-introduce stx)
  (match (current-expander-marks)
    ([hd . _]
     (stx-apply-mark stx hd))
    (else stx)))
(def (syntax-local-temp sym)
  (syntax-local-introduce
   (let (det (core-module-next-gensym-suffix! sym))
     (if det
       (string->symbol det)
       (make-symbol (gensym sym))))))

(def (syntax-local-e stx (E raise-syntax-ref-error))
  (let (bind (resolve-identifier stx))
    (if (syntax-binding? bind)
      (&syntax-binding-e bind)
      (E stx))))

(def (syntax-local-value stx (E raise-syntax-ref-error))
  (let (e (syntax-local-e stx E))
    (if (expander? e)
      (expander-e e)
      e)))

(def (raise-syntax-ref-error stx)
  (raise-syntax-error #f "Bad syntax; not a syntax binding" stx))
