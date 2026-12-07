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
(defrules fast-symtab-ref ()
  ((_ symtab key default)
   (let ((vec (##unchecked-structure-ref symtab 1 symbol-hash-table::t #f))
         (seed (##unchecked-structure-ref symtab 6 symbol-hash-table::t #f)))
     (let* ((h (fxxor (##symbol-hash key) seed))
            (size (##vector-length vec))
            (mask (fx- size 1))
            (start (fxand (fxarithmetic-shift-left h 1) (fx- size 2))))
       (let loop ((probe start) (i 1))
         (let ((k (##vector-ref vec probe)))
           (cond
            ((##eq? k key)
             (##vector-ref vec (fx+ probe 1)))
            ((##eq? k unused-obj)
             default)
            (else
             (loop (fxand (fx+ probe (fxarithmetic-shift-left i 1)) mask)
                   (fx+ i 1))))))))))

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
(def +lazy-cache-absent+ (##vector 'lazy-cache-absent))
(def +lazy-cache-miss+ (##vector 'lazy-cache-miss))
(def +default-resolve-arg+ (##vector 'default-resolve-arg))

(def (core-expander-invalidation-epoch)
  (__atomic-slot-load __expander-invalidation-epoch-cell 0 (__memory-order-code acquire)))

;; Caller must hold `__module-registry-mutex`.
(def (core-expander-bump-invalidation-epoch!)
  (let ((cur (__atomic-slot-load __expander-invalidation-epoch-cell 0 (__memory-order-code acquire))))
    (__atomic-slot-exchange! __expander-invalidation-epoch-cell 0 (fx1+ cur) (__memory-order-code release))))

(def (make-expander-lazy-cache)
  ;; 4-slot MRU cache: #(epoch gc-table m0k m0v m1k m1v m2k m2v m3k m3v)
  (##vector (core-expander-invalidation-epoch)
            (make-gc-table 16 __gc-table::t)
            #f #f #f #f #f #f #f #f))

;; expander context
(defstruct expander-context (id table)
  constructor: :init!
  print: (id))

(defstruct (root-context expander-context) ())
(defstruct (phi-context  expander-context) (super up down)
  print: ())
(defstruct (top-context phi-context) ())
(defstruct (module-context top-context) (ns path import export e code)
  print: ())
(defstruct (prelude-context top-context) (path import e)
  print: ())
;; 60-bit (64-bit host) / 28-bit (32-bit host) 2-hash Bloom signature for local-context keys.
;; Zero heap allocation, zero division, pure fixnum shifts and bitmasks.
(def +local-bloom-wide?+ (fixnum? (fxarithmetic-shift-left 1 59)))
(defrules local-bloom-sig ()
  ((_ sym)
   (let ((h (##symbol-hash sym)))
     (if +local-bloom-wide?+
       (fxior (fxarithmetic-shift-left 1 (fxand h 31))
              (fxarithmetic-shift-left 1 (fx+ 28 (fxand (fxarithmetic-shift-right h 5) 31))))
       (fxior (fxarithmetic-shift-left 1 (fxand h 15))
              (fxarithmetic-shift-left 1 (fx+ 12 (fxand (fxarithmetic-shift-right h 4) 15))))))))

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
    (struct-instance-init! self id (make-hash-table-symbolic) super)))

(defmethod {:init! local-context}
  (lambda (self (super (current-expander-context)))
    (set! (&expander-context-id self) 'L)
    (set! (&expander-context-table self) #f)
    (set! (&phi-context-super self) super)
    (set! (&phi-context-up self) #f)
    (set! (&phi-context-down self) #f)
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

(def (core-expand-expression-apply/env stx form hd phi ctx marks)
  (let ((bind (if (binding? form) form (resolve-identifier/env form phi ctx marks))))
    (cond
     ((core-expander-binding? bind)
      (core-apply-expander (&syntax-binding-e bind)
        (stx-wrap-source hd (stx-source stx))))
     ((syntax-binding? bind)
      (core-expand-expression
       (core-apply-expander (&syntax-binding-e bind)
         (stx-wrap-source hd (stx-source stx)))))
     (else
      (raise-syntax-error #f "Bad syntax; missing expander" stx form)))))

(def (core-expand-expression-apply stx form hd)
  (core-expand-expression-apply/env stx form hd
                                    (current-expander-phi)
                                    (current-expander-context)
                                    (current-expander-marks)))

(def (core-expand-expression/head/env stx hd bind pair? phi ctx marks)
  (if pair?
    (cond
     ((and (sealed-syntax? hd) (expression-form-binding? bind))
      hd)
     ((or (not bind) (not (core-expander-binding? bind)))
      (core-expand-expression-apply/env stx '%%app ['%%app . hd] phi ctx marks))
     ((eq? (&binding-id bind) '%#begin)
      (core-expand-block* hd (lambda (bad . _) (core-expand-expression-illegal stx bad))))
     ((expression-form-binding? bind)
      (core-expand-expression-apply/env stx bind hd phi ctx marks))
     ((direct-special-form-binding? bind)
      (core-expand-expression
       (core-expand-expression-apply/env stx bind hd phi ctx marks)))
     (else
      (core-expand-expression-illegal stx hd)))
    (cond
     ((core-expander-binding? bind)
      (core-expand-expression-illegal stx hd))
     ((identifier? hd)
      (core-expand-expression-apply/env stx '%%ref ['%%ref hd] phi ctx marks))
     ((stx-datum? hd)
      (core-expand-expression-apply/env stx '%#quote ['%#quote hd] phi ctx marks))
     (else
      (core-expand-expression-illegal stx hd)))))

(def (core-expand-expression/head stx hd bind pair?)
  (core-expand-expression/head/env stx hd bind pair?
                                   (current-expander-phi)
                                   (current-expander-context)
                                   (current-expander-marks)))

(def (core-expand-expression stx)
  (let ((phi (current-expander-phi))
        (ctx (current-expander-context))
        (marks (current-expander-marks)))
    (let-values (((hd bind pair?) (core-expand-head/bind/env stx phi ctx marks)))
      (core-expand-expression/head/env stx hd bind pair? phi ctx marks))))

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
              (let ((rstx (core-apply-expander (&syntax-binding-e bind) stx)))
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
              (let ((rstx (core-apply-expander (&syntax-binding-e bind) stx)))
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
(def (core-expand-block stx expand-special
                        (begin-form '%#begin)
                        (expand-e core-expand-expression))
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
                 (core-expand-block block expand-special #f expand-e))))
         (K rest (append rbody r))))))

  (def (expand-expression hd rest r)
    (K rest (cons (expand-e hd) r)))

  (def (K rest r)
    (core-syntax-case rest ()
      ((hd . rest)
       (let-values (((hd bind pair?) (core-expand-head/bind hd)))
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
             (K rest (cons (core-expand-expression/head hd hd bind pair?) r))
             (expand-expression hd rest r)))))
      (else
       (if begin-form
         (core-quote-syntax
          (core-cons begin-form
            (reverse r))
          (stx-source stx))
         r))))

  (core-syntax-case stx ()
    ((_ . body)
     (stx-list? body)
     (K body []))))

(def (core-expand-block* stx expand-special)
  (match (core-expand-block stx expand-special #f)
    ([] (raise-syntax-error #f "Bad syntax; empty block" stx))
    ([expr] expr)
    (body
     (core-quote-syntax
      (core-cons '%#begin
        (reverse body))
      (stx-source stx)))))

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
(def (core-apply-expander K stx (method 'apply-macro-expander))
  (def (wrap-result res)
    (cond
     ((stx-source stx) => (cut stx-wrap-source res <>))
     (else res)))
  (cond
   ((procedure? K)
    (wrap-result (K stx)))
   ((and (eq? method 'apply-macro-expander) (##structure? K))
    (let ((t (##structure-type K)))
      (cond
       ((##eq? t user-expander::t)
        (wrap-result (core-apply-user-expander K stx)))
       ((or (##eq? t core-expander::t)
            (##eq? t expression-form::t)
            (##eq? t special-form::t))
        (wrap-result (core-expander::apply-macro-expander K stx)))
       ((##eq? t macro-expander::t)
        (wrap-result (macro-expander::apply-macro-expander K stx)))
       ((##eq? t top-special-form::t)
        (wrap-result (top-special-form::apply-macro-expander K stx)))
       ((##eq? t module-special-form::t)
        (wrap-result (module-special-form::apply-macro-expander K stx)))
       ((##eq? t rename-macro-expander::t)
        (wrap-result (rename-macro-expander::apply-macro-expander K stx)))
       ((method-ref K method)
        => (lambda (m) (wrap-result (m K stx))))
       (else
        (raise-syntax-error #f "Bad syntax; no expander method" stx method)))))
   ((method-ref K method)
    => (lambda (m) (wrap-result (m K stx))))
   (else
    (raise-syntax-error #f "Bad syntax; no expander method" stx method))))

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

(def (core-apply-user-macro K stx ctx phi method)
  (let (mark (make-expander-mark #f ctx phi stx))
    (parameterize ((current-expander-marks
                    (cons mark (current-expander-marks))))
      (stx-apply-mark
       (core-apply-expander K (stx-apply-mark stx mark) method)
       mark))))

(defmethod {apply-macro-expander user-expander}
  core-apply-user-expander)

;;; identifier bindings
;; Fast exact-type `phi-context?` avoiding `##structure-instance-of?` superchain walks
;; on the six built-in expander context types while falling back soundly for custom subclasses.
(def (fast-phi-context? ctx)
  (and (##structure? ctx)
       (let ((t (##structure-type ctx)))
         (cond
          ((or (##eq? t local-context::t)
               (##eq? t module-context::t)
               (##eq? t prelude-context::t)
               (##eq? t top-context::t)
               (##eq? t phi-context::t))
           #t)
          ((##eq? t root-context::t) #f)
          (else (&phi-context? ctx))))))

(def (resolve-identifier/env stx phi ctx marks)
  (let ((initial-bind (core-resolve-identifier/env stx phi ctx marks)))
    (let lp ((bind initial-bind) (seen []))
      (if (##structure? bind)
        (let ((t (##structure-type bind)))
          (cond
           ((##eq? t import-binding::t)
            (lp (&import-binding-e bind) seen))
           ((##eq? t alias-binding::t)
            (when (memq bind seen)
              (raise-syntax-error #f "Cyclic alias definition" stx))
            (lp (core-resolve-identifier/env (&alias-binding-e bind) phi ctx marks)
                (cons bind seen)))
           (else bind)))
        bind))))

(def (resolve-identifier stx
                         (phi +default-resolve-arg+)
                         (ctx +default-resolve-arg+))
  (let ((phi (if (eq? phi +default-resolve-arg+) (current-expander-phi) phi)))
    (if (and (eq? ctx +default-resolve-arg+)
             (##structure? stx)
             (##eq? (##structure-type stx) syntax-quote::t))
      (let ((sym (&AST-e stx)))
        (if (symbol? sym)
          (let ((initial-bind
                 (core-resolve-binding sym phi 0
                                       (&syntax-quote-context stx)
                                       (&syntax-quote-marks stx))))
            (let lp ((bind initial-bind) (seen []))
              (if (##structure? bind)
                (let ((t (##structure-type bind)))
                  (cond
                   ((##eq? t import-binding::t)
                    (lp (&import-binding-e bind) seen))
                   ((##eq? t alias-binding::t)
                    (when (memq bind seen)
                      (raise-syntax-error #f "Cyclic alias definition" stx))
                    (lp (core-resolve-identifier (&alias-binding-e bind) phi
                                                 (current-expander-context))
                        (cons bind seen)))
                   (else bind)))
                bind)))
          (raise-syntax-error #f "Bad identifier" stx)))
      (let ((rctx (if (eq? ctx +default-resolve-arg+)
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
  (if (and (##structure? stx) (##eq? (##structure-type stx) syntax-quote::t))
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
        (case (##type-id (##structure-type e))
          ((gx#syntax-quote::t)
           (let (sym (&AST-e e))
             (if (symbol? sym)
               (core-resolve-binding sym phi 0
                                     (&syntax-quote-context e)
                                     (&syntax-quote-marks e))
               (raise-syntax-error #f "Bad identifier" stx))))
          ((gx#identifier-wrap::t)
           (core-resolve-binding (&AST-e e) phi phi ctx
                                 (if (null? marks)
                                   (&identifier-wrap-marks e)
                                   (foldl apply-mark (&identifier-wrap-marks e) marks))))
          ((gx#syntax-wrap::t)
           (let ((wm (&syntax-wrap-mark e))
                 (inner (&AST-e e)))
             (if (and (null? marks) (symbol? inner))
               (if (pair? wm)
                 (core-resolve-binding inner phi phi ctx wm)
                 ;; Zero-cons single-mark direct resolution (`inv_SingleMarkResolveZeroConsExactOracle`)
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
          ((gerbil#AST::t)
           (lp (&AST-e e) marks))
          (else
           (if (AST? e)
             (lp (&AST-e e) marks)
             (raise-syntax-error #f "Bad identifier" stx)))))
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

;; Wait-free Acquire load of an immutable symbolic raw-table substitution snapshot.
(def (core-expander-mark-subst-snapshot mark)
  (__atomic-struct-ref mark __expander-mark-slot-subst (__memory-order-code acquire)))

;; Wait-free symbol lookup against a published immutable substitution snapshot.
(def (core-expander-mark-subst-ref mark id)
  (let (subst (core-expander-mark-subst-snapshot mark))
    (and subst (expander-table-ref subst id))))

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

;; Ensure thread-private lazy/frozen resolution cache is coherent with the
;; global invalidation epoch once per resolution chain (`inv_MruCoherentWithEpoch`).
(def (core-expander-cache-prepare!)
  (let ((cache (current-expander-lazy-cache)))
    (when cache
      (let ((live-ep (core-expander-invalidation-epoch)))
        (unless (fx= (##vector-ref cache 0) live-ep)
          (gc-table-clear! (##vector-ref cache 1))
          (##vector-set! cache 0 live-ep)
          (##vector-set! cache 2 #f)
          (##vector-set! cache 3 #f)
          (##vector-set! cache 4 #f)
          (##vector-set! cache 5 #f)
          (##vector-set! cache 6 #f)
          (##vector-set! cache 7 #f)
          (##vector-set! cache 8 #f)
          (##vector-set! cache 9 #f))))
    cache))

;; Look up `ctx` in the 4-slot MRU of an already epoch-validated cache.
;; Returns the per-context `symbol-hash-table` if `ctx` is a hot frozen context,
;; else `#f`. Strictly ONLY `'frozen` contexts ever enter the MRU
;; (`inv_OnlyFrozenContextsEnterUnifiedMru`).
(def (core-expander-mru-find-tab cache ctx)
  (cond
   ((##eq? ctx (##vector-ref cache 2))
    (##vector-ref cache 3))
   ((##eq? ctx (##vector-ref cache 4))
    (let ((t (##vector-ref cache 5)))
      (##vector-set! cache 4 (##vector-ref cache 2))
      (##vector-set! cache 5 (##vector-ref cache 3))
      (##vector-set! cache 2 ctx)
      (##vector-set! cache 3 t)
      t))
   ((##eq? ctx (##vector-ref cache 6))
    (let ((t (##vector-ref cache 7)))
      (##vector-set! cache 6 (##vector-ref cache 4))
      (##vector-set! cache 7 (##vector-ref cache 5))
      (##vector-set! cache 4 (##vector-ref cache 2))
      (##vector-set! cache 5 (##vector-ref cache 3))
      (##vector-set! cache 2 ctx)
      (##vector-set! cache 3 t)
      t))
   ((##eq? ctx (##vector-ref cache 8))
    (let ((t (##vector-ref cache 9)))
      (##vector-set! cache 8 (##vector-ref cache 6))
      (##vector-set! cache 9 (##vector-ref cache 7))
      (##vector-set! cache 6 (##vector-ref cache 4))
      (##vector-set! cache 7 (##vector-ref cache 5))
      (##vector-set! cache 4 (##vector-ref cache 2))
      (##vector-set! cache 5 (##vector-ref cache 3))
      (##vector-set! cache 2 ctx)
      (##vector-set! cache 3 t)
      t))
   (else #f)))

;; Promote a strictly `'frozen` context into `cmap` and MRU slot 0.
(def (core-expander-mru-promote-frozen! cache ctx)
  (let* ((cmap (##vector-ref cache 1))
         (t (or (gc-table-ref cmap ctx #f)
                (let ((nt (make-symbolic-table 32 0)))
                  (gc-table-set! cmap ctx nt)
                  nt))))
    (##vector-set! cache 8 (##vector-ref cache 6))
    (##vector-set! cache 9 (##vector-ref cache 7))
    (##vector-set! cache 6 (##vector-ref cache 4))
    (##vector-set! cache 7 (##vector-ref cache 5))
    (##vector-set! cache 4 (##vector-ref cache 2))
    (##vector-set! cache 5 (##vector-ref cache 3))
    (##vector-set! cache 2 ctx)
    (##vector-set! cache 3 t)
    t))

;; Pure O(1) classifier for an open `.ss` source `module-context`.
;; By construction (`inv_SourceModuleNeverHasLazyImports`), `+lazy-imports-key+`
;; is only ever attached to `prelude-context`, compiled `.ssi` `module-context`,
;; or non-module REPL `top-context` — never to a `.ss` source `module-context`.
(def (core-source-module-context? ctx)
  (let ((p (&module-context-path ctx)))
    (and (string? p)
         (let ((n (string-length p)))
           (and (fx>= n 3)
                (eqv? (string-ref p (fx- n 1)) #\s)
                (eqv? (string-ref p (fx- n 2)) #\s)
                (eqv? (string-ref p (fx- n 3)) #\.))))))

(def (core-context-resolve-at ctx phi key)
  (core-context-resolve-at/cache ctx phi key +default-resolve-arg+))

(def (core-context-resolve-at/cache ctx phi key init-cache)
  (let ((sym? (symbol? key)))
    (if (fxzero? phi)
      (let lp ((ctx ctx) (cache init-cache))
        (let ((t (and (##structure? ctx) (##structure-type ctx))))
          (cond
           ((##eq? t local-context::t)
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
                                      (##eq? (##structure-type tab) symbol-hash-table::t))
                                 (fast-symtab-ref tab key #f))
                                (else
                                 (expander-table-ref tab key)))))
                        (let ((sup (&phi-context-super c)))
                          (and sup
                               (if (and (##structure? sup)
                                        (##eq? (##structure-type sup) local-context::t))
                                 (loc-lp sup)
                                 (lp sup cache))))))))
              (or (local-context-get ctx key)
                  (let ((sup (&phi-context-super ctx)))
                    (and sup (lp sup cache))))))
           ((and (##eq? t module-context::t) (core-source-module-context? ctx))
            ;; Open `.ss` source module fast path (`inv_SourceModuleNeverHasLazyImports`):
            ;; 1 direct probe, zero `##dynamic-ref`, zero MRU scan, zero `+lazy-imports-key+` probe.
            (let ((tab (&expander-context-table ctx)))
              (or (if (and sym? (##structure? tab) (##eq? (##structure-type tab) HashTable::t))
                    (let ((obj (##unchecked-structure-ref tab 1 HashTable::t #f)))
                      (if (and (##structure? obj) (##eq? (##structure-type obj) symbol-hash-table::t))
                        (and (fx> (##unchecked-structure-ref obj 2 symbol-hash-table::t #f) 0)
                             (fast-symtab-ref obj key #f))
                        (hash-get tab key)))
                    (expander-table-ref tab key))
                  (let ((sup (&phi-context-super ctx)))
                    (and sup (lp sup cache))))))
           ((##eq? t root-context::t)
            (let ((tab (&expander-context-table ctx)))
              (if (and sym? (##structure? tab) (##eq? (##structure-type tab) HashTable::t))
                (let ((obj (##unchecked-structure-ref tab 1 HashTable::t #f)))
                  (if (and (##structure? obj) (##eq? (##structure-type obj) symbol-hash-table::t))
                    (and (fx> (##unchecked-structure-ref obj 2 symbol-hash-table::t #f) 0)
                         (fast-symtab-ref obj key #f))
                    (hash-get tab key)))
                (expander-table-ref tab key))))
           (else
            (let* ((cache (if (and sym? (eq? cache +default-resolve-arg+))
                            (core-expander-cache-prepare!)
                            cache))
                   (mru-ctab (and sym? cache (not (eq? cache +default-resolve-arg+))
                                  (if (##eq? ctx (##vector-ref cache 2))
                                    (##vector-ref cache 3)
                                    (core-expander-mru-find-tab cache ctx)))))
              (if mru-ctab
                ;; Hot frozen-context MRU fast path: 1 inlined probe skips both
                ;; local `obj` and `+lazy-imports-key+` probes (`inv_UnifiedExpanderResolutionSound`).
                (let ((hit (fast-symtab-ref mru-ctab key +lazy-cache-absent+)))
                  (cond
                   ((eq? hit +lazy-cache-miss+)
                    (let ((sup (&phi-context-super ctx)))
                      (and sup (lp sup cache))))
                   ((not (eq? hit +lazy-cache-absent+))
                    hit)
                   (else
                    ;; Miss in frozen `ctab`: check local FIRST, then lazy
                    ;; (`inv_UnifiedCachePreservesLocalOverLazy`).
                    (let* ((tab (&expander-context-table ctx))
                           (obj (and (##structure? tab) (##eq? (##structure-type tab) HashTable::t)
                                     (let ((o (##unchecked-structure-ref tab 1 HashTable::t #f)))
                                       (and (##structure? o) (##eq? (##structure-type o) symbol-hash-table::t) o))))
                           (res (if obj
                                  (or (fast-symtab-ref obj key #f)
                                      (let ((lazy (fast-symtab-ref obj +lazy-imports-key+ #f)))
                                        (and lazy (__core-context-resolve-lazy ctx lazy key))))
                                  (or (expander-table-ref tab key)
                                      (let ((lazy (expander-table-ref tab +lazy-imports-key+)))
                                        (and lazy (__core-context-resolve-lazy ctx lazy key)))))))
                      (symbolic-table-set! mru-ctab key (or res +lazy-cache-miss+))
                      (or res
                          (let ((sup (&phi-context-super ctx)))
                            (and sup (lp sup cache))))))))
                (let ((tab (&expander-context-table ctx)))
                  (if (and sym? (##structure? tab) (##eq? (##structure-type tab) HashTable::t))
                    (let ((obj (##unchecked-structure-ref tab 1 HashTable::t #f)))
                      (if (and (##structure? obj) (##eq? (##structure-type obj) symbol-hash-table::t))
                        (let ((cnt (##unchecked-structure-ref obj 2 symbol-hash-table::t #f)))
                          (cond
                           ((fxzero? cnt)
                            (and (or (##eq? t module-context::t)
                                     (##eq? t prelude-context::t)
                                     (##eq? t top-context::t)
                                     (##eq? t phi-context::t)
                                     (&phi-context? ctx))
                                 (let ((sup (&phi-context-super ctx)))
                                   (and sup (lp sup cache)))))
                           ((and (##eq? t prelude-context::t) (fx= cnt 1))
                            (let ((lazy (fast-symtab-ref obj +lazy-imports-key+ #f)))
                              (if lazy
                                (or (if (and cache (vector? lazy) (eq? (##vector-ref lazy 0) 'frozen))
                                      (let* ((ctab (core-expander-mru-promote-frozen! cache ctx))
                                             (hit (fast-symtab-ref ctab key +lazy-cache-absent+)))
                                        (cond
                                         ((eq? hit +lazy-cache-miss+) #f)
                                         ((not (eq? hit +lazy-cache-absent+)) hit)
                                         (else
                                          (let ((res (__core-context-resolve-lazy ctx lazy key)))
                                            (symbolic-table-set! ctab key (or res +lazy-cache-miss+))
                                            res))))
                                      (__core-context-resolve-lazy ctx lazy key))
                                    (let ((sup (&phi-context-super ctx)))
                                      (and sup (lp sup cache))))
                                (or (fast-symtab-ref obj key #f)
                                    (let ((sup (&phi-context-super ctx)))
                                      (and sup (lp sup cache)))))))
                           (else
                            (or (fast-symtab-ref obj key #f)
                                (and (or (##eq? t module-context::t)
                                         (##eq? t prelude-context::t)
                                         (##eq? t top-context::t)
                                         (##eq? t phi-context::t)
                                         (&phi-context? ctx))
                                     (let ((lazy (fast-symtab-ref obj +lazy-imports-key+ #f)))
                                       (or (and lazy
                                                (if (and cache (vector? lazy) (eq? (##vector-ref lazy 0) 'frozen))
                                                  (let* ((ctab (core-expander-mru-promote-frozen! cache ctx))
                                                         (hit (fast-symtab-ref ctab key +lazy-cache-absent+)))
                                                    (cond
                                                     ((eq? hit +lazy-cache-miss+) #f)
                                                     ((not (eq? hit +lazy-cache-absent+)) hit)
                                                     (else
                                                      (let ((res (__core-context-resolve-lazy ctx lazy key)))
                                                        (symbolic-table-set! ctab key (or res +lazy-cache-miss+))
                                                        res))))
                                                  (__core-context-resolve-lazy ctx lazy key)))
                                           (let ((sup (&phi-context-super ctx)))
                                             (and sup (lp sup cache))))))))))
                        (or (hash-get tab key)
                            (and (or (##eq? t module-context::t)
                                     (##eq? t prelude-context::t)
                                     (##eq? t top-context::t)
                                     (##eq? t phi-context::t)
                                     (&phi-context? ctx))
                                 (let ((lazy (hash-get tab +lazy-imports-key+)))
                                   (or (and lazy (core-context-resolve-lazy/cached ctx lazy key cache))
                                       (let ((sup (&phi-context-super ctx)))
                                         (and sup (lp sup cache)))))))))
                    (or (expander-table-ref tab key)
                        (and (or (##eq? t module-context::t)
                                 (##eq? t prelude-context::t)
                                 (##eq? t top-context::t)
                                 (##eq? t phi-context::t)
                                 (&phi-context? ctx))
                             (let ((lazy (expander-table-ref tab +lazy-imports-key+)))
                               (or (and lazy (core-context-resolve-lazy/cached ctx lazy key cache))
                                   (let ((sup (&phi-context-super ctx)))
                                     (and sup (lp sup cache)))))))))))))))
      (let lp ((ctx ctx) (cache init-cache))
        (let ((t (and (##structure? ctx) (##structure-type ctx))))
          (if (##eq? t local-context::t)
            (if (not (##vector-ref (&local-context-root-box ctx) 1))
              ;; O(1) wait-free skip over all local-context frames when no local in this scope
              ;; tree has ever been phi-shifted (`inv_PhiShiftedFlagPrecedesUpPublish`).
              (let ((b (&local-context-boundary ctx)))
                (and b (lp b cache)))
              (let ((next-phi
                     (if (fxpositive? phi)
                       (__atomic-struct-ref ctx __phi-context-slot-up (__memory-order-code acquire))
                       (__atomic-struct-ref ctx __phi-context-slot-down (__memory-order-code acquire)))))
                (or (and next-phi
                         (let ((shifted (if (fx= phi 1)
                                          next-phi
                                          (if (fx= phi -1)
                                            next-phi
                                            (core-context-shift-existing next-phi (if (fxpositive? phi) (fx1- phi) (fx1+ phi)))))))
                           (and shifted
                                (let ((tab (&expander-context-table shifted)))
                                  (if (and sym? (##structure? tab) (##eq? (##structure-type tab) HashTable::t))
                                    (let ((obj (##unchecked-structure-ref tab 1 HashTable::t #f)))
                                      (if (and (##structure? obj) (##eq? (##structure-type obj) symbol-hash-table::t))
                                        (and (fx> (##unchecked-structure-ref obj 2 symbol-hash-table::t #f) 0)
                                             (fast-symtab-ref obj key #f))
                                        (hash-get tab key)))
                                    (expander-table-ref tab key))))))
                    (let ((sup (&phi-context-super ctx)))
                      (and sup (lp sup cache))))))
            (let* ((is-phi? (and t
                                 (or (##eq? t module-context::t)
                                     (##eq? t prelude-context::t)
                                     (##eq? t top-context::t)
                                     (##eq? t phi-context::t)
                                     (and (not (##eq? t root-context::t))
                                          (&phi-context? ctx)))))
                   (shifted (if is-phi?
                              (cond
                               ((fx= phi 1)
                                (__atomic-struct-ref ctx __phi-context-slot-up (__memory-order-code acquire)))
                               ((fx= phi -1)
                                (__atomic-struct-ref ctx __phi-context-slot-down (__memory-order-code acquire)))
                               (else
                                (core-context-shift-existing ctx phi)))
                              ctx)))
              (if (not shifted)
                (and is-phi?
                     (let ((sup (&phi-context-super ctx)))
                       (and sup (lp sup cache))))
                ;; Unified frozen-context MRU fast path for `phi != 0`
                ;; (`inv_UnifiedPhi0AndPhiNonZeroMruSound`): each `phi` level has a
                ;; distinct `shifted` context object; check slot 0 inline before 4-slot MRU.
                (let* ((src-mod? (and (##eq? t module-context::t) (core-source-module-context? ctx)))
                       (cache (if (and sym? (not src-mod?) (eq? cache +default-resolve-arg+))
                                (core-expander-cache-prepare!)
                                cache))
                       (mru-ctab (and sym? (not src-mod?) cache (not (eq? cache +default-resolve-arg+))
                                      (if (##eq? shifted (##vector-ref cache 2))
                                        (##vector-ref cache 3)
                                        (core-expander-mru-find-tab cache shifted)))))
                  (if mru-ctab
                    (let ((hit (fast-symtab-ref mru-ctab key +lazy-cache-absent+)))
                      (cond
                       ((eq? hit +lazy-cache-miss+)
                        (and is-phi?
                             (let ((sup (&phi-context-super ctx)))
                               (and sup (lp sup cache)))))
                       ((not (eq? hit +lazy-cache-absent+))
                        hit)
                       (else
                        (let* ((tab (&expander-context-table shifted))
                               (obj (and (##structure? tab) (##eq? (##structure-type tab) HashTable::t)
                                         (let ((o (##unchecked-structure-ref tab 1 HashTable::t #f)))
                                           (and (##structure? o) (##eq? (##structure-type o) symbol-hash-table::t) o))))
                               (res (if obj
                                      (or (fast-symtab-ref obj key #f)
                                          (let ((lazy (fast-symtab-ref obj +lazy-imports-key+ #f)))
                                            (and lazy (__core-context-resolve-lazy shifted lazy key))))
                                      (or (expander-table-ref tab key)
                                          (let ((lazy (expander-table-ref tab +lazy-imports-key+)))
                                            (and lazy (__core-context-resolve-lazy shifted lazy key)))))))
                          (symbolic-table-set! mru-ctab key (or res +lazy-cache-miss+))
                          (or res
                              (and is-phi?
                                   (let ((sup (&phi-context-super ctx)))
                                     (and sup (lp sup cache)))))))))
                    (or (let* ((st (if (eq? shifted ctx) t (and (##structure? shifted) (##structure-type shifted))))
                               (tab (&expander-context-table shifted)))
                          (if (and sym? (##structure? tab) (##eq? (##structure-type tab) HashTable::t))
                            (let ((obj (##unchecked-structure-ref tab 1 HashTable::t #f)))
                              (if (and (##structure? obj) (##eq? (##structure-type obj) symbol-hash-table::t))
                                (let ((cnt (##unchecked-structure-ref obj 2 symbol-hash-table::t #f)))
                                  (and (fx> cnt 0)
                                       (if src-mod?
                                         (fast-symtab-ref obj key #f)
                                         (or (fast-symtab-ref obj key #f)
                                             (and (not (##eq? st local-context::t))
                                                  (not (##eq? st root-context::t))
                                                  (let ((lazy (fast-symtab-ref obj +lazy-imports-key+ #f)))
                                                    (and lazy
                                                         (if (and cache (not (eq? cache +default-resolve-arg+))
                                                                  (vector? lazy) (eq? (##vector-ref lazy 0) 'frozen))
                                                           (let* ((ctab (core-expander-mru-promote-frozen! cache shifted))
                                                                  (hit (fast-symtab-ref ctab key +lazy-cache-absent+)))
                                                             (cond
                                                              ((eq? hit +lazy-cache-miss+) #f)
                                                              ((not (eq? hit +lazy-cache-absent+)) hit)
                                                              (else
                                                               (let ((res (__core-context-resolve-lazy shifted lazy key)))
                                                                 (symbolic-table-set! ctab key (or res +lazy-cache-miss+))
                                                                 res))))
                                                           (__core-context-resolve-lazy shifted lazy key)))))))))
                                (or (hash-get tab key)
                                    (and (not src-mod?)
                                         (not (##eq? st local-context::t))
                                         (not (##eq? st root-context::t))
                                         (let ((lazy (hash-get tab +lazy-imports-key+)))
                                           (and lazy (core-context-resolve-lazy/cached shifted lazy key cache)))))))
                            (or (expander-table-ref tab key)
                                (and (not src-mod?)
                                     (not (##eq? st local-context::t))
                                     (not (##eq? st root-context::t))
                                     (let ((lazy (expander-table-ref tab +lazy-imports-key+)))
                                       (and lazy (core-context-resolve-lazy/cached shifted lazy key cache)))))))
                        (and is-phi?
                             (let ((sup (&phi-context-super ctx)))
                               (and sup (lp sup cache)))))))))))))))

(def (core-resolve-binding-in ctx phi src-phi key (cache +default-resolve-arg+))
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
  (let lp ((ctx ctx) (src-phi src-phi) (rest marks) (cache +default-resolve-arg+))
    (if (pair? rest)
      (let* ((hd (car rest))
             (key (core-expander-mark-subst-ref hd id)))
        (if key
          (let ((c (if (eq? cache +default-resolve-arg+)
                     (core-expander-cache-prepare!)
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

(def (core-identifier-key stx)
  (cond
   ((symbol? stx)
    (match (current-expander-marks)
      ([hd . _] (cons stx hd))
      (else stx)))
   ((identifier? stx)
    (let* ((id (syntax-local-unwrap stx))
           (eid (stx-e id))
           (marks (stx-identifier-marks* id)))
      (match marks
        ([hd . _]
         (cons eid hd))
        (else eid))))
   (else
    (raise-syntax-error #f "Bad identifier" stx))))

;;; context ops
(cond-expand
  (gerbil-core
   (defrules &phi-context? ()
     ((_ ctx)
      (fx> (##structure-length ctx) 3))))
  (else
   (def &phi-context? phi-context?)))

(def (core-context-shift-up ctx super)
  (or (&phi-context-up ctx)
      (let (ctx+1 (make-phi-context (gensym 'phi) super))
        ;; Initialize back-pointer before release-publishing up link to concurrent readers.
        (set! (&phi-context-down ctx+1) ctx)
        (__atomic-struct-set! ctx __phi-context-slot-up ctx+1 (__memory-order-code release))
        ctx+1)))

(def (core-context-shift-down ctx super)
  (or (&phi-context-down ctx)
      (let (ctx-1 (make-phi-context (gensym 'phi) super))
        ;; Initialize back-pointer before release-publishing down link to concurrent readers.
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
    (let ((st (##structure-type tab)))
      (cond
       ((##eq? st symbol-hash-table::t)
        (and (symbol? key) (fast-symtab-ref tab key #f)))
       ((##eq? st HashTable::t)
        (let ((obj (##unchecked-structure-ref tab 1 HashTable::t #f)))
          (if (and (##structure? obj)
                   (##eq? (##structure-type obj) symbol-hash-table::t)
                   (symbol? key))
            (fast-symtab-ref obj key #f)
            (hash-get tab key))))
       (else
        (hash-get tab key))))
    (hash-get tab key)))

(def (expander-table-set! tab key val)
  (if (##structure? tab)
    (let ((st (##structure-type tab)))
      (cond
       ((##eq? st symbol-hash-table::t)
        (symbolic-table-set! tab key val))
       ((##eq? st HashTable::t)
        (let ((obj (##unchecked-structure-ref tab 1 HashTable::t #f)))
          (if (and (##structure? obj)
                   (##eq? (##structure-type obj) symbol-hash-table::t)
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
           (##eq? (##structure-type tab) symbol-hash-table::t))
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
       ((and (##structure? tab) (##eq? (##structure-type tab) symbol-hash-table::t))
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
  (if (and (##structure? ctx) (##eq? (##structure-type ctx) local-context::t))
    (local-context-get ctx key)
    (expander-table-ref (&expander-context-table ctx) key)))

(def (core-context-put! ctx key val)
  ;;(displayln `(core-context-put! ,(expander-context-id ctx) ,key ,val))
  (if (and (##structure? ctx) (##eq? (##structure-type ctx) local-context::t))
    (local-context-put! ctx key val)
    (expander-table-set! (&expander-context-table ctx) key val)))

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

(def (core-context-resolve-lazy/cached ctx lazy key cache)
  (if (and cache
           (vector? lazy)
           (eq? (vector-ref lazy 0) 'frozen)
           (symbol? key))
    (let ((live-ep (core-expander-invalidation-epoch))
          (cmap (vector-ref cache 1)))
      (unless (fx= (vector-ref cache 0) live-ep)
        (gc-table-clear! cmap)
        (vector-set! cache 0 live-ep)
        (vector-set! cache 2 #f)
        (vector-set! cache 3 #f)
        (vector-set! cache 4 #f)
        (vector-set! cache 5 #f)
        (vector-set! cache 6 #f)
        (vector-set! cache 7 #f)
        (vector-set! cache 8 #f)
        (vector-set! cache 9 #f))
      (let* ((ctab
              (cond
               ((eq? ctx (vector-ref cache 2))
                (vector-ref cache 3))
               ((eq? ctx (vector-ref cache 4))
                (let ((t (vector-ref cache 5)))
                  (vector-set! cache 4 (vector-ref cache 2))
                  (vector-set! cache 5 (vector-ref cache 3))
                  (vector-set! cache 2 ctx)
                  (vector-set! cache 3 t)
                  t))
               ((eq? ctx (vector-ref cache 6))
                (let ((t (vector-ref cache 7)))
                  (vector-set! cache 6 (vector-ref cache 4))
                  (vector-set! cache 7 (vector-ref cache 5))
                  (vector-set! cache 4 (vector-ref cache 2))
                  (vector-set! cache 5 (vector-ref cache 3))
                  (vector-set! cache 2 ctx)
                  (vector-set! cache 3 t)
                  t))
               ((eq? ctx (vector-ref cache 8))
                (let ((t (vector-ref cache 9)))
                  (vector-set! cache 8 (vector-ref cache 6))
                  (vector-set! cache 9 (vector-ref cache 7))
                  (vector-set! cache 6 (vector-ref cache 4))
                  (vector-set! cache 7 (vector-ref cache 5))
                  (vector-set! cache 4 (vector-ref cache 2))
                  (vector-set! cache 5 (vector-ref cache 3))
                  (vector-set! cache 2 ctx)
                  (vector-set! cache 3 t)
                  t))
               (else
                (let ((t (or (gc-table-ref cmap ctx #f)
                             (let ((nt (make-symbolic-table 32 0)))
                               (gc-table-set! cmap ctx nt)
                               nt))))
                  (vector-set! cache 8 (vector-ref cache 6))
                  (vector-set! cache 9 (vector-ref cache 7))
                  (vector-set! cache 6 (vector-ref cache 4))
                  (vector-set! cache 7 (vector-ref cache 5))
                  (vector-set! cache 4 (vector-ref cache 2))
                  (vector-set! cache 5 (vector-ref cache 3))
                  (vector-set! cache 2 ctx)
                  (vector-set! cache 3 t)
                  t))))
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
  (if (##eq? (##structure-type ctx) local-context::t)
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
    (if (and (##structure? ctx) (##eq? (##structure-type ctx) local-context::t))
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
                         (##eq? (##structure-type ctx) local-context::t))
                  (&local-context-boundary ctx)
                  ctx)))
    (cond
     ((stop? ctx) ctx)
     ((phi-context? ctx)
      (lp (&phi-context-super ctx)))
     (else #f))))

(def (core-context-root (ctx (current-expander-context)))
  (let lp ((ctx (if (and (##structure? ctx)
                         (##eq? (##structure-type ctx) local-context::t))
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

(def (core-quote-syntax stx
                        (src #f)
                        (ctx (current-expander-context))
                        (marks (current-expander-marks)))
  (if (##structure? stx)
    (cond
     ((sealed-syntax-unwrap stx))
     ((identifier? stx)
      (let (id (stx-unwrap stx marks))
        (make-syntax-quote (&AST-e id) (or (&AST-source id) src)
                           ctx (&identifier-wrap-marks id))))
     (else
      (make-syntax-quote (stx-e stx) (or (stx-source stx) src)
                         ctx (reverse marks))))
    (make-syntax-quote stx src ctx (reverse marks))))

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
