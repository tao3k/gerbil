;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler basic env
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "../core/expander"
        "../expander"
        (only-in "../runtime/thread" system-thread-group)
        (only-in "../runtime/gambit"
                 macro-lock-mutex!
                 macro-unlock-mutex!
                 macro-lock-thread!
                 macro-unlock-thread!
                 macro-btq-owner
                 macro-btq-link!
                 macro-mutex-state-not-abandoned
                 macro-mutex-lock!
                 macro-mutex-unlock!
                 macro-unused-obj
                 macro-gc-hash-table-flags
                 macro-gc-hash-table-flag-need-rehash
                 ##thread-abandoned-mutex-action!))
(export #t)
(extern namespace: #f
        __table::t unused-obj
        make-gc-table &gc-table-gcht __gc-table-rehash! gc-table-clear! gc-table-length
        make-symbolic-table symbolic-table-ref symbolic-table-set! symbolic-table-delete!
        raw-table-copy raw-table-for-each &raw-table-count &raw-table-table &raw-table-seed)

(def __DEBUG-COMPILE
  (and (string? __DEBUG)
       (string-contains __DEBUG "compilation")))

(defsyntax (ast-case stx)
  (macro-expand-syntax-case stx 'stx-eq? 'stx-e 'quote))

(defsyntax (ast-rules stx)
  (syntax-case stx ()
    ((_ ids clause ...)
     (identifier-list? #'ids)
     (with-syntax (((clause ...)
                    (stx-map (lambda (clause)
                               (syntax-case clause ()
                                 ((hd body)
                                  #'(hd (syntax body)))
                                 ((hd fender body)
                                  #'(hd fender (syntax body)))))
                             #'(clause ...))))
       #'(lambda ($stx)
           (ast-case $stx ids clause ...))))))

(def current-compile-symbol-table
  (make-parameter #f))
(def current-compile-runtime-sections
  (make-parameter #f))
(def current-compile-runtime-names
  (make-parameter #f))
(def current-compile-local-counter
  (make-parameter #f))
(def current-compile-section
  (make-parameter 0))
(def current-compile-output-dir
  (make-parameter #f))
(def current-compile-invoke-gsc
  (make-parameter #f))
(def current-compile-fast-runtime
  (make-parameter #f))
(def current-compile-gsc-options
  (make-parameter #f))
(def current-compile-keep-scm
  (make-parameter #f))
(def current-compile-verbose
  (make-parameter
   (alet (verbosity (getenv "GERBIL_BUILD_VERBOSE" #f))
     (or (string->number verbosity)
         verbosity))))
(def current-compile-optimize
  (make-parameter #f))
(def current-compile-debug
  (make-parameter #f))
(def current-compile-generate-ssxi
  (make-parameter #f))
(def current-compile-static
  (make-parameter #f))
(def current-compile-timestamp
  (make-parameter #f))
(def current-compile-decls
  (make-parameter #f))
(def current-compile-context
  (make-parameter #f))
;; Thread-local resizable source-context stack & mutable pass/session carrier
;; `#(buf top local-env path-type active? symtab local-type mutators opt-overlay type-changed phi)`
;; populated by `compile-e`, `defcompile-method`, and `with-compile-*` without
;; per-AST-node `parameterize` / pair / closure allocation; source traces are
;; materialized lazily only by `raise-compile-error` and `current-compile-context-list`.
(def current-compile-context-stack
  (make-parameter #f))

(def (make-compile-context-stack)
  ;; 14-slot thread-private carrier:
  ;;   0: src-buf   1: src-top   2: local-env   3: path-type   4: active?
  ;;   5: symtab    6: local-type  7: mutators  8: overlay     9: type-changed?
  ;;  10: phi      11: cached phi=0 verified gc-table id-cache (or #f)
  ;;  12: boolean-context? (bool)  13: decls-unsafe? (bool)
  (##vector (##make-vector 64 #f) 0 [] [] #f #f #f #f #f #f 0 #f #f #f))

(def (compile-context-stack-push! stk src)
  (let* ((buf (##vector-ref stk 0))
         (top (##vector-ref stk 1))
         (cap (##vector-length buf)))
    (if (##fx< top cap)
      (begin
        (##vector-set! buf top src)
        (##vector-set! stk 1 (##fx+ top 1)))
      (let* ((ncap (##fx* cap 2))
             (nbuf (##make-vector ncap #f)))
        (let lp ((i 0))
          (when (##fx< i cap)
            (##vector-set! nbuf i (##vector-ref buf i))
            (lp (##fx+ i 1))))
        (##vector-set! nbuf top src)
        (##vector-set! stk 0 nbuf)
        (##vector-set! stk 1 (##fx+ top 1))))))

(def (compile-context-stack-pop! stk)
  (let ((top (##fx- (##vector-ref stk 1) 1)))
    (##vector-set! (##vector-ref stk 0) top #f)
    (##vector-set! stk 1 top)))

(def (compile-context-stack-restore! stk saved-top)
  (let ((buf (##vector-ref stk 0))
        (top (##vector-ref stk 1)))
    (let lp ((i saved-top))
      (when (##fx< i top)
        (##vector-set! buf i #f)
        (lp (##fx+ i 1))))
    (##vector-set! stk 1 saved-top)))

(def (current-compile-context-list (default '(compile)))
  (let ((base (or (current-compile-context) default))
        (stk (current-compile-context-stack)))
    (if (and stk (##fx> (##vector-ref stk 1) 0))
      (let ((buf (##vector-ref stk 0))
            (top (##vector-ref stk 1)))
        (let lp ((i 0) (acc base))
          (if (##fx< i top)
            (lp (##fx+ i 1) (cons (list '@ (##vector-ref buf i)) acc))
            acc)))
      base)))
(def current-compile-parallel
  (make-parameter #f))
(def current-compile-bundle-libdir
  (make-parameter #f))
(def current-dynamic-stage-cas-hook
  (make-parameter #f))

;; quote-syntax lifts
(def current-compile-lift
  (make-parameter #f))
(def current-compile-marks
  (make-parameter #f))
(def current-compile-identifiers
  (make-parameter #f))
(def current-compile-boolean-context
  (make-parameter #f))

(def (make-bound-identifier-table)
  (def (hash-e id)
    (symbol-hash (stx-e id)))
  (make-hash-table test: bound-identifier=? hash: hash-e))

;; locally scoped identifiers, branch path-type facts & optimizer session params
(def current-compile-local-env
  (make-parameter []))

(def current-compile-path-type
  (make-parameter []))

(def current-compile-optimizer-overlay
  (make-parameter #f))

(def current-compile-mutators
  (make-parameter #f))

(def current-compile-local-type
  (make-parameter #f))

(def current-compile-type-changed?
  (make-parameter #f))

;; Unwrap a `HashTable::t` wrapping `symbol-hash-table::t` to its direct raw
;; `symbol-hash-table::t` for O(1) `symbolic-table-*` access without interface
;; dispatch; non-symbolic tables (e.g. `make-hash-table-eq` in unit tests) pass
;; through untouched and fall back to generic `hash-*`.
(def (compile-unwrap-symtab ht)
  (if (##structure? ht)
    (let ((stid (##type-id (##structure-type ht))))
      (cond
       ((##eq? stid 'symbol-hash-table::t) ht)
       ((##eq? stid 'HashTable::t)
        (let ((obj (##unchecked-structure-ref ht 1 #f #f)))
          (if (and (##structure? obj)
                   (##eq? (##type-id (##structure-type obj)) 'symbol-hash-table::t))
            obj
            ht)))
       (else ht)))
    ht))

;; Verify direct-slot offsets for `raw-table` (`__table::t` / `symbol-hash-table::t`)
;; at module load time so `symbolic-table-ref/inline*` fails closed on layout changes.
(let ((fields (##type-fields __table::t)))
  (unless (and (eq? (vector-ref fields 0) 'table)
               (eq? (vector-ref fields 3) 'count)
               (eq? (vector-ref fields 15) 'seed))
    (error "raw-table slot offset mismatch" fields)))

;; Exported runtime unused-slot sentinel so `symbolic-table-ref/inline*` and
;; `compile-symtab-get*` work identically in both compiled `gsc` code and
;; interpreted `gxi` callers while hoisting the binding outside the probe loop.
(def +compile-unused-obj+ unused-obj)

;; Direct-slot power-of-2 quadratic bitmask lookup for `symbol-hash-table::t`
;; (slots 1=table, 2=count, 6=seed verified against `__table::t` above).
;; Matches `runtime/table.ss` `__table-ref` semantics including tombstone
;; traversal (`macro-deleted-obj` != symbol key and != `+compile-unused-obj+`)
;; and `count == 0` empty-table fast return without cross-module calls.
(defrules symbolic-table-ref/inline-hash ()
  ((_ tab-expr sym-expr hash-expr default-expr)
   (let ((__tab tab-expr))
     (if (##fx= (##unchecked-structure-ref __tab 2 #f #f) 0)
       default-expr
       (let* ((__table (##unchecked-structure-ref __tab 1 #f #f))
              (__seed  (##unchecked-structure-ref __tab 6 #f #f))
              (__unused +compile-unused-obj+)
              (__k     sym-expr)
              (__h     (##fxxor hash-expr __seed))
              (__size  (##vector-length __table))
              (__mask  (##fx- __size 1))
              (__start (##fxand (##fxarithmetic-shift-left __h 1) (##fx- __size 2))))
         (let loop ((__probe __start) (__i 1))
           (let ((__tk (##vector-ref __table __probe)))
             (cond
              ((##eq? __tk __k)
               (##vector-ref __table (##fx+ __probe 1)))
              ((##eq? __tk __unused)
               default-expr)
              (else
               (loop (##fxand (##fx+ __probe (##fxarithmetic-shift-left __i 1)) __mask)
                     (##fx+ __i 1)))))))))))

(defrules symbolic-table-ref/inline ()
  ((_ tab-expr sym-expr default-expr)
   (let ((__tab tab-expr)
         (__k sym-expr))
     (if (or (##fx= (##unchecked-structure-ref __tab 2 #f #f) 0)
             (not (or (##symbol? __k) (##keyword? __k))))
       default-expr
       (symbolic-table-ref/inline-hash __tab __k (##symbol-hash __k) default-expr)))))

(def (compile-symtab-get tab sym)
  (declare (not safe))
  (if (and (##structure? tab)
           (##eq? (##type-id (##structure-type tab)) 'symbol-hash-table::t))
    (symbolic-table-ref/inline tab sym #f)
    (hash-get tab sym)))

(defrule (compile-symtab-get* tab-expr sym-expr)
  (let ((tab tab-expr)
        (sym sym-expr))
    (if (and (##structure? tab)
             (##eq? (##type-id (##structure-type tab)) 'symbol-hash-table::t))
      (symbolic-table-ref/inline tab sym #f)
      (hash-get tab sym))))

(def (compile-symtab-put! tab sym val)
  (if (and (##structure? tab)
           (##eq? (##type-id (##structure-type tab)) 'symbol-hash-table::t))
    (symbolic-table-set! tab sym val)
    (hash-put! tab sym val)))

(def (compile-symtab-remove! tab sym)
  (if (and (##structure? tab)
           (##eq? (##type-id (##structure-type tab)) 'symbol-hash-table::t))
    (symbolic-table-delete! tab sym)
    (hash-remove! tab sym)))

;; Locate the live key slot index (even fixnum) for `key` inside a raw
;; `symbol-hash-table::t` backing vector, or `#f` if absent.
(def (compile-symtab-find-slot tab key)
  (declare (not safe))
  (let* ((vec (&raw-table-table tab))
         (len (##vector-length vec)))
    (let lp ((i 0))
      (cond
       ((##fx>= i len) #f)
       ((##eq? (##vector-ref vec i) key) i)
       (else (lp (##fx+ i 2)))))))

(def (compile-local-env-ref)
  (let ((stk (current-compile-context-stack)))
    (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
      (##vector-ref stk 2)
      (current-compile-local-env))))

(def (compile-path-type-ref)
  (let ((stk (current-compile-context-stack)))
    (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
      (##vector-ref stk 3)
      (current-compile-path-type))))

(def (compile-symbol-table-ref)
  (let ((stk (current-compile-context-stack)))
    (if (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4))
      (##vector-ref stk 5)
      (current-compile-symbol-table))))

(def (compile-local-type-ref)
  (let ((stk (current-compile-context-stack)))
    (if (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4))
      (##vector-ref stk 6)
      (current-compile-local-type))))

(def (compile-mutators-ref)
  (let ((stk (current-compile-context-stack)))
    (if (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4))
      (##vector-ref stk 7)
      (current-compile-mutators))))

(def (compile-optimizer-overlay-ref)
  (let ((stk (current-compile-context-stack)))
    (if (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4))
      (##vector-ref stk 8)
      (current-compile-optimizer-overlay))))

(def (compile-type-changed-ref)
  (let ((stk (current-compile-context-stack)))
    (if (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4))
      (##vector-ref stk 9)
      (current-compile-type-changed?))))

(def (compile-expander-phi-ref)
  (let ((stk (current-compile-context-stack)))
    (if (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4))
      (##vector-ref stk 10)
      (current-expander-phi))))

(def (compile-active-id-cache st phi)
  (declare (not safe))
  (and st
       (##fx= phi 0)
       (let ((c (if (and (##structure? st)
                         (##eq? (##type-id (##structure-type st)) 'gxc#symbol-table::t))
                  (&symbol-table-id-cache st)
                  (and (symbol-table? st) (symbol-table-id-cache st)))))
         (and (##structure? c)
              (##eq? (##type-id (##structure-type c)) 'gerbil#__gc-table::t)
              c))))

(def (compile-decls-unsafe-list? decls)
  (let lp ((rest decls))
    (if (##pair? rest)
      (let ((decl (##car rest)))
        (cond
         ((and (##pair? decl)
               (##eq? (##car decl) 'not)
               (##pair? (##cdr decl))
               (##eq? (##cadr decl) 'safe)
               (##null? (##cddr decl)))
          #t)
         ((and (##pair? decl)
               (##eq? (##car decl) 'safe)
               (##null? (##cdr decl)))
          #f)
         (else (lp (##cdr rest)))))
      #f)))

(def (compile-boolean-context/stk stk)
  (declare (not safe))
  (if (and stk (##fx>= (##vector-length stk) 14) (##vector-ref stk 4))
    (##vector-ref stk 12)
    (and (current-compile-boolean-context) #t)))

(def (compile-decls-unsafe?/stk stk)
  (declare (not safe))
  (if (and stk (##fx>= (##vector-length stk) 14) (##vector-ref stk 4))
    (##vector-ref stk 13)
    (compile-decls-unsafe-list? (current-compile-decls))))

(def (set-compile-decls!/stk decls stk)
  (current-compile-decls decls)
  (when (and stk (##fx>= (##vector-length stk) 14) (##vector-ref stk 4))
    (##vector-set! stk 13 (compile-decls-unsafe-list? decls))))

(defrule (with-compile-boolean-context/stk stk-expr new-val body ...)
  (let ((stk stk-expr)
        (val (and new-val #t)))
    (if (and stk (##fx>= (##vector-length stk) 14) (##vector-ref stk 4))
      (let ((saved (##vector-ref stk 12)))
        (if (##eq? saved val)
          (begin body ...)
          (begin
            (##vector-set! stk 12 val)
            (unwind-protect
              (parameterize ((current-compile-boolean-context val))
                body ...)
              (##vector-set! stk 12 saved)))))
      (parameterize ((current-compile-boolean-context val))
        body ...))))

(defrule (with-compile-decls/stk stk-expr new-decls body ...)
  (let ((stk stk-expr)
        (decls new-decls))
    (if (and stk (##fx>= (##vector-length stk) 14) (##vector-ref stk 4))
      (let ((saved (##vector-ref stk 13))
            (unsafe? (compile-decls-unsafe-list? decls)))
        (##vector-set! stk 13 unsafe?)
        (unwind-protect
          (parameterize ((current-compile-decls decls))
            body ...)
          (##vector-set! stk 13 saved)))
      (parameterize ((current-compile-decls decls))
        body ...))))

(defrule (with-compile-expander-phi new-phi body ...)
  (let ((val new-phi)
        (stk (current-compile-context-stack)))
    (if (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4))
      (let* ((saved (##vector-ref stk 10))
             (has-idc? (##fx>= (##vector-length stk) 12))
             (saved-idc (and has-idc? (##vector-ref stk 11))))
        (##vector-set! stk 10 val)
        (when has-idc?
          (##vector-set! stk 11
            (if (##fx= val 0)
              (compile-active-id-cache (##vector-ref stk 5) 0)
              #f)))
        (unwind-protect
          (parameterize ((current-expander-phi val))
            body ...)
          (begin
            (##vector-set! stk 10 saved)
            (when has-idc?
              (##vector-set! stk 11 saved-idc)))))
      (parameterize ((current-expander-phi val))
        body ...))))

(defrule (with-compile-local-env/stk stk-expr new-env body ...)
  (let ((stk stk-expr)
        (val new-env))
    (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
      (let ((saved (##vector-ref stk 2)))
        (##vector-set! stk 2 val)
        (let ((res (begin body ...)))
          (##vector-set! stk 2 saved)
          res))
      (parameterize ((current-compile-local-env val))
        body ...))))

(defrule (with-compile-local-env new-env body ...)
  (with-compile-local-env/stk (current-compile-context-stack) new-env body ...))

(defrule (with-compile-path-type/stk stk-expr new-path body ...)
  (let ((stk stk-expr)
        (val new-path))
    (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
      (let ((saved (##vector-ref stk 3)))
        (##vector-set! stk 3 val)
        (let ((res (begin body ...)))
          (##vector-set! stk 3 saved)
          res))
      (parameterize ((current-compile-path-type val))
        body ...))))

(defrule (with-compile-path-type new-path body ...)
  (with-compile-path-type/stk (current-compile-context-stack) new-path body ...))

(defstruct symbol-table (gensyms bindings id-cache)
  id: gxc#symbol-table::t
  constructor: :init!)

(defmethod {:init! symbol-table}
  (lambda (self)
    (struct-instance-init! self
      (make-hash-table-symbolic)
      (make-hash-table-symbolic)
      (make-gc-table 512))))

;; Thread-private direct Gambit GCHT lookup/insert for `syntax-quote` keys.
;; Interrupts are disabled around `need-rehash` check + `##gc-hash-table-*` so
;; GC cannot relocate keys between check and probe, while avoiding atomic load
;; barriers and `HashTable` interface dispatch.
;; Direct-slot backing gcht accessor matching `(+gc-table-slot-gcht+) == 1` in
;; `src/gerbil/runtime/table.ss`; `cache` is verified as `gerbil#__gc-table::t`
;; by `compile-active-id-cache` so this eliminates cross-module `&gc-table-gcht`
;; calls while always reloading fresh post-rehash backing tables from the container.
(defrule (id-cache-gcht cache)
  (##unchecked-structure-ref cache 1 #f #f))

;; Split into non-looping leaf fast path + slow rehash helper.
(def (id-cache-ref-slow cache id)
  (declare (not safe) (not interrupts-enabled))
  (let loop ()
    (let ((gcht (id-cache-gcht cache)))
      (if (##fx= 0 (##fxand (macro-gc-hash-table-flags gcht)
                            (macro-gc-hash-table-flag-need-rehash)))
        (let ((v (##gc-hash-table-ref gcht id)))
          (if (##eq? v (macro-unused-obj)) #f v))
        (begin
          (__gc-table-rehash! cache gcht)
          (loop))))))

;; Inline non-looping leaf fast-path probe wrapped in an interrupt-masked scope
;; so GC cannot relocate keys between `need-rehash` check and `##gc-hash-table-ref`,
;; eliminating cross-procedure `id-cache-ref` calls in hot identifier lookups.
(defrule (id-cache-ref/inline cache-expr id-expr)
  (let ((c cache-expr)
        (k id-expr))
    (let ()
      (declare (not safe) (not interrupts-enabled))
      (let ((gcht (id-cache-gcht c)))
        (if (##fx= 0 (##fxand (macro-gc-hash-table-flags gcht)
                              (macro-gc-hash-table-flag-need-rehash)))
          (let ((v (##gc-hash-table-ref gcht k)))
            (if (##eq? v (macro-unused-obj)) #f v))
          (id-cache-ref-slow c k))))))

(def (id-cache-ref cache id)
  (id-cache-ref/inline cache id))

(def (id-cache-set!-slow cache id val)
  (declare (not safe) (not interrupts-enabled))
  (let loop ()
    (let ((gcht (id-cache-gcht cache)))
      (if (##fx= 0 (##fxand (macro-gc-hash-table-flags gcht)
                            (macro-gc-hash-table-flag-need-rehash)))
        (when (##gc-hash-table-set! gcht id val)
          (__gc-table-rehash! cache gcht)
          (loop))
        (begin
          (__gc-table-rehash! cache gcht)
          (loop))))))

(def (id-cache-set! cache id val)
  (declare (not safe) (not interrupts-enabled))
  (let ((gcht (id-cache-gcht cache)))
    (if (##fx= 0 (##fxand (macro-gc-hash-table-flags gcht)
                          (macro-gc-hash-table-flag-need-rehash)))
      (when (##gc-hash-table-set! gcht id val)
        (__gc-table-rehash! cache gcht)
        (id-cache-set!-slow cache id val))
      (id-cache-set!-slow cache id val))))

(def (symbol-table-invalidate-id-cache! (st (compile-symbol-table-ref)))
  (when (symbol-table? st)
    (let ((cache (symbol-table-id-cache st)))
      (when (and cache (fx> (gc-table-length cache) 0))
        (gc-table-clear! cache)))))

(def (raise-compile-error message stx . details)
  (let (ctx (current-compile-context-list))
    (apply raise-syntax-error ctx message stx details)))

(def (verbose . args)
  (when (current-compile-verbose)
    (with-verbose-mutex (apply displayln args))))

(def __verbose-mutex (make-mutex 'compiler/driver))
(defrules with-verbose-mutex ()
  ((_ expr)
   (with-lock __verbose-mutex (lambda () expr))))

;; these characters are restricted to avoid confusing shells and other tools
(def module-path-reserved-chars
  ":#<>&!?*;()[]{}|'`\"\\")

(def (module-id->path-string id)
  (let* ((str (if (symbol? id) (symbol->string id) id))
         (len (string-length str))
         (res (make-string len)))
    (let lp ((i 0))
      (if (fx< i len)
        (let* ((char (string-ref str i))
               (xchar (if (string-index module-path-reserved-chars char)
                        #\_ char)))
          (string-set! res i xchar)
          (lp (fx1+ i)))
        res))))

(def (map* proc maybe-improper-list)
  (let recur ((rest maybe-improper-list))
    (match rest
      ([hd . rest]
       (cons (proc hd)
             (recur rest)))
      ([] [])
      (tail (proc tail)))))

(def (symbol-in-local-scope?/stk sym stk)
  (or ;; either not a gensym reference (in which case it is global)
    (not (gensym-reference? sym))
    ;; or it should be in the local env
    (let ((le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                (##vector-ref stk 2)
                (current-compile-local-env))))
      (memq sym le))))

(def (symbol-in-local-scope? sym)
  (symbol-in-local-scope?/stk sym (current-compile-context-stack)))

(def (gensym-reference? sym)
  (declare (not safe))
  (let* ((str (##symbol->string sym))
         (len (##string-length str)))
    (and (##fx>= len 4)
         (##char=? (##string-ref str 0) #\_)
         (##char=? (##string-ref str 1) #\%)
         (##char=? (##string-ref str (##fx- len 2)) #\%)
         (##char=? (##string-ref str (##fx- len 1)) #\_))))

(def (strip-trailing-digits str)
  (let lp ((i (string-length str)))
    (if (and (fx> i 0)
             (let (c (string-ref str (fx1- i)))
               (and (char>=? c #\0) (char<=? c #\9))))
      (lp (fx1- i))
      (substring str 0 i))))

(def (next-compile-local-counter!)
  (let (b (current-compile-local-counter))
    (and b
         (let (n (unbox b))
           (set-box! b (fx1+ n))
           n))))

(def (generate-compiler-temporary (prefix '__tmp))
  (let (n (next-compile-local-counter!))
    (if n
      (make-symbol prefix "$" (number->string n))
      (let (name (core-module-next-gensym-suffix! prefix))
        (if name
          (string->symbol name)
          (make-symbol (gensym prefix)))))))

(def (generate-compiler-lifted-id sym (suffix ""))
  (let* ((base (if (interned-symbol? sym)
                 sym
                 (strip-trailing-digits (symbol->string sym))))
         (n (next-compile-local-counter!)))
    (if n
      (make-symbol base suffix "__$" (number->string n))
      (make-symbol base suffix (gensym '__)))))

;; Shared single-miss resolution helper returning `(values gid local?)` directly
;; so `identifier-symbol+local?/stk` resolves misses with at most one cache probe.
(def (generate-runtime-binding-id-miss/stk id stk stk-len cache)
  (declare (not safe))
  (let ((st (if (and (##fx>= stk-len 11) (##vector-ref stk 4))
              (##vector-ref stk 5)
              (current-compile-symbol-table)))
        (bind (resolve-identifier id)))
    (if bind
      (let* ((eid (binding-id bind))
             (ht (and st (symbol-table-bindings st)))
             (local? (and (local-binding? bind) #t))
             (gid
              (cond
               ((interned-symbol? eid) eid)
               ((expander-table-ref ht eid))
               (local?
                (let* ((n (next-compile-local-counter!))
                       (gid (if n
                              (string->symbol
                               (string-append "_%"
                                              (strip-trailing-digits (symbol->string eid))
                                              "$"
                                              (number->string n)
                                              "%_"))
                              (generate-runtime-gensym-reference eid))))
                  (expander-table-set! ht eid gid)
                  gid))
               ((module-binding? bind)
                (let (gid
                      (cond
                       ((module-context-ns (module-binding-context bind))
                        => (lambda (ns)
                             (string->symbol (string-append ns "#" (symbol->string eid)))))
                       (else (generate-runtime-gensym-reference eid))))
                  (expander-table-set! ht eid gid)
                  gid))
               (else
                ;; module bindings have been mapped in collect-bindings.
                (raise-compile-error "Cannot compile reference to uninterned binding"
                                     id eid bind)))))
        (when cache
          (id-cache-set! cache id (if local? (cons gid #t) gid)))
        (values gid local?))
      (let ((e (&AST-e id)))
        (if (interned-symbol? e)
          ;; implicit extern or optimizer introduced symbol
          (values e #f)
          ;; gensymed reference, where did you get this one?
          (raise-compile-error "Cannot compile reference to uninterned identifier"
                               id))))))

(def (generate-runtime-binding-id/stk id stk)
  (declare (not safe))
  (cond
   ((##symbol? id)
    (if (interned-symbol? id)
      id
      (raise-compile-error "Cannot compile reference to uninterned identifier" id)))
   ((and (##structure? id)
         (##eq? (##type-id (##structure-type id)) 'gx#syntax-quote::t))
    (let* ((stk-len (if stk (##vector-length stk) 0))
           (active12? (and (##fx>= stk-len 12) (##vector-ref stk 4)))
           (cache (if active12?
                    (##vector-ref stk 11)
                    (let* ((active? (and (##fx>= stk-len 11) (##vector-ref stk 4)))
                           (st (if active? (##vector-ref stk 5) (current-compile-symbol-table)))
                           (phi (if active? (##vector-ref stk 10) (current-expander-phi))))
                      (compile-active-id-cache st phi))))
           (hit (and cache (id-cache-ref/inline cache id))))
      (if hit
        (if (##symbol? hit) hit (##car hit))
        (let-values (((gid _local?) (generate-runtime-binding-id-miss/stk id stk stk-len cache)))
          gid))))
   (else
    (let ((e (stx-e id)))
      (if (interned-symbol? e)
        ;; implicit extern or optimizer introduced symbol
        e
        ;; gensymed reference, where did you get this one?
        (raise-compile-error "Cannot compile reference to uninterned identifier"
                             id))))))

(def (generate-runtime-binding-id id)
  (generate-runtime-binding-id/stk id (current-compile-context-stack)))

(def identifier-symbol/stk generate-runtime-binding-id/stk)

(def (identifier-symbol+local?/stk id stk)
  (declare (not safe))
  (cond
   ((##symbol? id)
    (let ((le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                (##vector-ref stk 2)
                (current-compile-local-env))))
      (values id (and (memq id le) #t))))
   ((and (##structure? id)
         (##eq? (##type-id (##structure-type id)) 'gx#syntax-quote::t))
    (let* ((stk-len (if stk (##vector-length stk) 0))
           (cache (if (and (##fx>= stk-len 12) (##vector-ref stk 4))
                    (##vector-ref stk 11)
                    (let* ((active? (and (##fx>= stk-len 11) (##vector-ref stk 4)))
                           (st (if active? (##vector-ref stk 5) (current-compile-symbol-table)))
                           (phi (if active? (##vector-ref stk 10) (current-expander-phi))))
                      (compile-active-id-cache st phi))))
           (hit (and cache (id-cache-ref/inline cache id))))
      (if hit
        (if (##symbol? hit)
          (values hit #f)
          (values (##car hit) #t))
        (generate-runtime-binding-id-miss/stk id stk stk-len cache))))
   (else
    (let ((sym (stx-e id))
          (le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                (##vector-ref stk 2)
                (current-compile-local-env))))
      (values sym (and (memq sym le) #t))))))

(def (identifier-symbol+local? id)
  (identifier-symbol+local?/stk id (current-compile-context-stack)))

(def (generate-runtime-binding-id*/stk id stk)
  (if (or (##symbol? id)
          (and (##structure? id)
               (##eq? (##type-id (##structure-type id)) 'gx#syntax-quote::t))
          (identifier? id))
    (generate-runtime-binding-id/stk id stk)
    (generate-runtime-temporary)))

(def (generate-runtime-binding-id* id)
  (generate-runtime-binding-id*/stk id (current-compile-context-stack)))

(def (generate-runtime-temporary (top #f))
  (let* ((n (next-compile-local-counter!))
         (tag (if n
                (string-append "t" (number->string n))
                (symbol->string (gensym)))))
    (if top
      (let* ((ctx (core-context-top (current-expander-context)))
             ;; Fall back to `expander-context-id` when `namespace: #f` so deterministic
             ;; compile-local counters never collide on `|[1~1]#_tN_|` across runtime modules.
             (ns (or (module-context-ns ctx)
                     (and (module-context? ctx)
                          (symbol->string (expander-context-id ctx)))))
             (phi (current-expander-phi))
             (sec (current-compile-section)))
        (if ns
          (if (fxpositive? phi)
            (string->symbol
             (string-append ns "[" (number->string phi) "~" (number->string sec) "]#_" tag "_"))
            (string->symbol (string-append ns "#_" tag "_")))
          (if (fxpositive? phi)
            (string->symbol
             (string-append "[" (number->string phi) "~" (number->string sec) "]#_" tag "_"))
            (string->symbol (string-append "_" tag "_")))))
      (string->symbol (string-append "_" tag "_")))))

(def (generate-runtime-gensym-reference sym (quote? #f))
  (let (ht (symbol-table-gensyms (current-compile-symbol-table)))
    (cond
     ((expander-table-ref ht sym))
     (else
      (let* ((s (symbol->string sym))
             (g (if quote?
                  (let ((ts (current-compile-timestamp)))
                    (string->symbol
                     (string-append "__" s "__"
                                    (if (integer? ts)
                                      (number->string ts)
                                      (object->string ts)))))
                  (string->symbol (string-append "_%" s "%_")))))
        (expander-table-set! ht sym g)
        g)))))

(def (generate-runtime-identifier id)
  (generate-runtime-identifier-key (core-identifier-key id)))

(def (generate-runtime-identifier-key key)
  (cond
   ((interned-symbol? key) key)
   ((uninterned-symbol? key)
    (generate-runtime-gensym-reference key))
   (else
    (match key
      ([eid . mark]
       (cond
        ((core-expander-mark-subst-ref mark eid)
         => (lambda (id)
              (if (interned-symbol? id) id
                  (generate-runtime-gensym-reference id))))
        (else
         (generate-runtime-identifier-key eid))))))))

(def (runtime-identifier=?/stk id1 id2 stk)
  (declare (not safe))
  (##eq? (if (##symbol? id1) id1 (generate-runtime-binding-id/stk id1 stk))
         (if (##symbol? id2) id2 (generate-runtime-binding-id/stk id2 stk))))

(def (runtime-identifier=? id1 id2)
  (runtime-identifier=?/stk id1 id2 (current-compile-context-stack)))

(def (identifier-symbol stx)
  (if (syntax-quote? stx)
    (generate-runtime-binding-id stx)
    (stx-e stx)))

(def (runtime-identifier-properties id)
  (let* ((bind (resolve-identifier id))
         (runtime-props
          (cond
           ((runtime-binding? bind)
            (let* ((props
                    (cond
                     ((runtime-binding-macro bind)
                      => (lambda (macro-id)
                           [macro: (generate-runtime-identifier macro-id)]))

                     (else [])))
                   (props
                    (cond
                     ((runtime-binding-type bind)
                      => (lambda (type)
                           (cond
                            ((method-ref type ':repr)
                             => (lambda (method)
                                  (let (repr (method type))
                                    [type: repr :: props])))
                            (else
                             (raise-compile-error "unrepresentable type" id type)))))
                     (else props))))
              props))
           (else []))))
         (cond
          ((binding-properties bind)
           => (lambda (props)
                (let loop ((rest props) (acc runtime-props))
                  (match rest
                    ([key value . tail]
                     (loop tail
                           (cond
                            ((method-ref value ':repr)
                             => (lambda (method)
                                  (let (repr (method value))
                                    [key repr :: acc])))
                            (else
                             [key ['quote value] :: acc]))))
                    (else acc)))))
          (else runtime-props))))

;; Parallel build support: a fixed worker pool starts when the first job is
;; submitted, allowing native compilation to overlap with Scheme expansion.
;; Job dependencies are tracked via completion handles rather than blocked
;; threads.
(def (available-build-cores)
  (let* ((value (getenv "GERBIL_BUILD_CORES" #f))
         (configured (and value (string->number value))))
    (if (and (integer? configured) (> configured 0))
      configured
      (max 1 (##core-count)))))

;; (`inv_SingleSourcePCoreProbeNoRedundantFork`,
;; `inv_SingleSourceGscHeapCapBounded`, `inv_UserExplicitCapPreserved`):
;; Single authoritative P-core & host RAM introspection primitives (resolved via
;; PATH `sysctl` on Darwin, never hardcoding `/usr/sbin/sysctl` for Nix/sandbox
;; portability) and canonical native Gambit per-worker `GAMBOPT` hard heap
;; ceiling (`h<KB>`) shared across `gerbil/compiler/driver`, `:std/make`,
;; `:std/make/broker`, `:std/make/test-engine`, `build-libgerbil.ss`, and `gxtest`.
(def (read-sysctl-int key)
  (with-catch
   (lambda (e)
     (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
       #f
       (raise e)))
   (lambda ()
     (let ((p (open-process [path: "sysctl"
                             arguments: (list "-n" key)
                             stdin-redirection: #f
                             stdout-redirection: #t
                             stderr-redirection: #f])))
       (unwind-protect
         (let ((line (read-line p)))
           (and (string? line) (string->number line)))
         (begin
           (with-catch void (lambda () (process-status p)))
           (with-catch void (lambda () (close-port p)))))))))

;; Runtime OS predicates so `src/bootstrap` stays platform-independent across
;; Linux, Darwin, BSD, and Windows regardless of the host that runs bootstrap.sh.
(def __compiler-os-string
  (delay-atomic
   (let* ((st (system-type))
          (os (and (pair? st) (pair? (cdr st)) (pair? (cddr st)) (caddr st))))
     (if (symbol? os) (symbol->string os) ""))))

(def (compiler-os-darwin?)
  (string-prefix? "darwin" (force __compiler-os-string)))

(def (compiler-os-linux?)
  (string-prefix? "linux" (force __compiler-os-string)))

(def (compiler-os-visualc?)
  (let ((s (force __compiler-os-string)))
    (or (string-prefix? "visualc" s)
        (string-prefix? "mingw" s)
        (string-prefix? "msvc" s)
        (string-prefix? "msys" s)
        (string-prefix? "win" s))))

(def (compiler-os-freebsd-or-netbsd?)
  (let ((s (force __compiler-os-string)))
    (or (string-prefix? "freebsd" s)
        (string-prefix? "netbsd" s))))

(def __available-perf-cores-promise
  (delay-atomic
    (let ((hw (max 1 (##core-count))))
      (if (compiler-os-darwin?)
        (let ((n (read-sysctl-int "hw.perflevel0.physicalcpu")))
          (if (and (fixnum? n) (fx> n 0) (fx<= n hw)) n hw))
        hw))))

(def (available-perf-cores)
  (force __available-perf-cores-promise))

(def __available-host-mem-mb-promise
  (delay-atomic
    (cond
      ((compiler-os-darwin?)
       (let ((bytes (read-sysctl-int "hw.memsize")))
         (if (and (integer? bytes) (> bytes 0))
           (max 256 (quotient bytes (* 1024 1024)))
           4096)))
      ((compiler-os-linux?)
       (if (file-exists? "/proc/meminfo")
         (with-catch
          (lambda (e)
            (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
              4096
              (raise e)))
          (lambda ()
            (call-with-input-file "/proc/meminfo"
              (lambda (port)
                (let loop ()
                  (let ((line (read-line port)))
                    (cond
                     ((eof-object? line) 4096)
                     ((string-prefix? "MemTotal:" line)
                      (let* ((parts (filter (lambda (s) (fx> (string-length s) 0))
                                            (string-split line #\space)))
                             (kb (and (pair? (cdr parts)) (string->number (cadr parts)))))
                        (if (and (integer? kb) (> kb 0))
                          (max 256 (quotient kb 1024))
                          4096)))
                     (else (loop)))))))))
         4096))
      (else 4096))))

(def (available-host-mem-mb)
  (force __available-host-mem-mb-promise))

(def (worker-gambopt-flag-digits? tok prefix-ch)
  (let ((len (string-length tok)))
    (and (fx>= len 2)
         (eqv? (string-ref tok 0) prefix-ch)
         (let lp ((i 1))
           (or (fx= i len)
               (let ((c (string-ref tok i)))
                 (and (char>=? c #\0) (char<=? c #\9) (lp (fx1+ i)))))))))

(def (worker-heap-cap-kb (slots 1) (host-mem-mb #f))
  (let* ((raw-mb (or host-mem-mb (available-host-mem-mb)))
         (mb (if (and (fixnum? raw-mb) (fx> raw-mb 512)) raw-mb 512))
         (s (fxmax 1 slots))
         (share-mb (fxquotient (fx* mb 3) (fx* s 4))))
    (fx* (fxmax 512 (fxmin 2048 share-mb)) 1024)))

(def (worker-gambopt (existing #f) (live-ratio #f) (max-heap-kb #f) (procs 1))
  (let* ((raw-tokens (if (and (string? existing) (fx> (string-length existing) 0))
                       (filter (lambda (s) (fx> (string-length s) 0))
                               (string-split existing #\,))
                       []))
         (kept (filter (lambda (tok) (not (worker-gambopt-flag-digits? tok #\p))) raw-tokens))
         (has-live? (ormap (lambda (tok)
                             (or (worker-gambopt-flag-digits? tok #\l)
                                 (string-prefix? "live-ratio=" tok)))
                           kept))
         (has-heap? (ormap (lambda (tok)
                             (or (worker-gambopt-flag-digits? tok #\h)
                                 (string-prefix? "max-heap=" tok)))
                           kept))
         (eff-procs (if (and (fixnum? procs) (fx> procs 1)) procs 1))
         (extra (append [(string-append "p" (number->string eff-procs))]
                        (if (and live-ratio (fx> live-ratio 0) (not has-live?))
                          [(string-append "l" (number->string live-ratio))]
                          [])
                        (if (and max-heap-kb (fx> max-heap-kb 0) (not has-heap?))
                          [(string-append "h" (number->string max-heap-kb))]
                          []))))
    (string-join (append kept extra) ",")))

(def (env-with-worker-gambopt (base-env #f) (live-ratio 60) (max-heap-kb #f))
  (let* ((env (if base-env
                base-env
                (map (lambda (entry) (string-append (car entry) "=" (cdr entry)))
                     (get-environment-variables))))
         (existing (let lp ((rest env))
                     (cond
                      ((null? rest) #f)
                      ((string-prefix? "GAMBOPT=" (car rest))
                       (substring (car rest) 8 (string-length (car rest))))
                      (else (lp (cdr rest))))))
         (filtered (filter (lambda (s) (not (string-prefix? "GAMBOPT=" s))) env))
         (gopt (worker-gambopt existing live-ratio max-heap-kb)))
    (cons (string-append "GAMBOPT=" gopt) filtered)))

;; Cross-Process POSIX FIFO Token-Bucket Jobserver (GNU Make / Cargo protocol).
;; Single canonical implementation shared across `compile-executor`, `:std/make`,
;; `:std/make/broker`, and `gxtest` (Rule 4d — zero C-FFI, 100% native Gambit FIFO I/O).
;;
;; Deadlock-Free Self-Token Theorem:
;;   - Root creates private FIFO (`create-fifo`) pre-filled with `max(0, capacity - 1)` '+' bytes
;;     and exports `GERBIL_JOBSERVER=<fifo-path>`, unlinking it in `unwind-protect` on exit.
;;   - Every process holds 1 implicit self-token (worker/slot 0 NEVER touches the FIFO).
;;   - Extra concurrency slots (`index >= 1`) acquire 1 '+' byte before work and return it
;;     exact-once in `unwind-protect`, keeping total tree concurrency <= capacity while allowing
;;     long-tail critical paths to dynamically reclaim tokens freed by finished sibling processes.
(def __jobserver-mx (make-mutex 'gerbil/jobserver))
(def __jobserver-path #f)
(def __jobserver-port #f)
(def __jobserver-seq 0)

(def (jobserver-os-err? e)
  (or (os-exception? e)
      (no-such-file-or-directory-exception? e)))

(def (jobserver-close-cached-locked!)
  (when __jobserver-port
    (let ((p __jobserver-port))
      (set! __jobserver-port #f)
      (set! __jobserver-path #f)
      (with-catch void (lambda () (close-port p))))))

(def (jobserver-port-locked)
  (let ((path (getenv "GERBIL_JOBSERVER" #f)))
    (cond
     ((not (and (string? path) (fx> (string-length path) 0) (file-exists? path)))
      (jobserver-close-cached-locked!)
      #f)
     ((and __jobserver-port (equal? path __jobserver-path))
      __jobserver-port)
     (else
      (jobserver-close-cached-locked!)
      (let ((p (with-catch
                (lambda (e)
                  (if (jobserver-os-err? e) #f (raise e)))
                (lambda ()
                  (open-file (list path: path direction: 'input-output buffering: #f))))))
        (when p
          (input-port-timeout-set! p 0)
          (set! __jobserver-path path)
          (set! __jobserver-port p))
        p)))))

(def (jobserver-active?)
  (let ((path (getenv "GERBIL_JOBSERVER" #f)))
    (and (string? path)
         (fx> (string-length path) 0)
         (file-exists? path))))

(def (jobserver-try-acquire!)
  (with-lock __jobserver-mx
    (lambda ()
      (let ((p (jobserver-port-locked)))
        (and p
             (with-catch
              (lambda (e)
                (if (jobserver-os-err? e)
                  (begin (jobserver-close-cached-locked!) #f)
                  (raise e)))
              (lambda ()
                (input-port-timeout-set! p 0)
                (eqv? (read-u8 p) 43))))))))

(def (jobserver-release!)
  (with-lock __jobserver-mx
    (lambda ()
      (let ((p (jobserver-port-locked)))
        (when p
          (with-catch
           (lambda (e)
             (if (jobserver-os-err? e)
               (jobserver-close-cached-locked!)
               (raise e)))
           (lambda ()
             (write-u8 43 p))))))))

;; Native OS Pressure Telemetry & Memory-/Load-Weighted Closed-Loop
;; AIMD Admission Governor (single canonical implementation shared across
;; `compile-executor`, `:std/make` Stage-0 worker pool, and `gxtest` — Rule 4d).
;;
;; Forward-Progress Floor Theorem (`inv_AdmittedConcurrencyWithinAimdCap`,
;; `inv_MemoryBudgetNeverBreached`, `inv_JobserverTokenConserved`):
;;   - Slot `0` (implicit self-token) ALWAYS executes immediately without touching the FIFO
;;     or blocking on pressure, while recording its active slot & memory weight.
;;   - Extra slots (`index >= 1`) when `active-slots > 0` must satisfy:
;;       (1) `active-slots < W_eff` (AIMD load/memory concurrency cap),
;;       (2) `reserved-mem-mb + est-mem-mb <= max(512, avail-mem-mb - mem-low-mb)`, AND
;;       (3) POSIX FIFO jobserver token (when active),
;;     releasing every reservation and FIFO token exact-once in `unwind-protect`.
(def current-pressure-probe (make-parameter #f))
(def __pressure-mx (make-mutex 'gerbil/pressure))
(def __pressure-last-ts 0.0)
(def __pressure-cached #f)
(def +pressure-sample-interval+ 2.0)

(def (parse-first-flonum str)
  (let ((len (string-length str)))
    (let skip ((i 0))
      (cond
       ((fx>= i len) #f)
       ((let ((c (string-ref str i)))
          (or (and (char>=? c #\0) (char<=? c #\9)) (eqv? c #\.)))
        (let scan ((j i))
          (if (and (fx< j len)
                   (let ((c (string-ref str j)))
                     (or (and (char>=? c #\0) (char<=? c #\9)) (eqv? c #\.))))
            (scan (fx1+ j))
            (string->number (substring str i j)))))
       (else (skip (fx1+ i)))))))

(def (parse-last-integer str)
  (let ((len (string-length str)))
    (let skip-end ((j len))
      (cond
       ((fx<= j 0) #f)
       ((let ((c (string-ref str (fx1- j))))
          (and (char>=? c #\0) (char<=? c #\9)))
        (let scan ((i (fx1- j)))
          (if (and (fx> i 0)
                   (let ((c (string-ref str (fx1- i))))
                     (and (char>=? c #\0) (char<=? c #\9))))
            (scan (fx1- i))
            (string->number (substring str i j)))))
       (else (skip-end (fx1- j)))))))

(def (read-host-loadavg-1m)
  (cond
    ((compiler-os-linux?)
     (if (file-exists? "/proc/loadavg")
       (with-catch
        (lambda (e) (if (jobserver-os-err? e) 0.0 (raise e)))
        (lambda ()
          (call-with-input-file "/proc/loadavg"
            (lambda (p)
              (let* ((ln (read-line p))
                     (v (and (string? ln) (parse-first-flonum ln))))
                (if (real? v) (exact->inexact v) 0.0))))))
       0.0))
    ((compiler-os-darwin?)
     (with-catch
      (lambda (e) (if (jobserver-os-err? e) 0.0 (raise e)))
      (lambda ()
        (let ((p (open-process [path: "sysctl"
                                arguments: ["-n" "vm.loadavg"]
                                stdin-redirection: #f
                                stdout-redirection: #t
                                stderr-redirection: #f])))
          (unwind-protect
            (let* ((ln (read-line p))
                   (v (and (string? ln) (parse-first-flonum ln))))
              (if (real? v) (exact->inexact v) 0.0))
            (begin
              (with-catch void (lambda () (process-status p)))
              (with-catch void (lambda () (close-port p)))))))))
    (else 0.0)))

(def (read-host-avail-mem-mb total-mb)
  (let ((fallback (fxmax 256 (fxquotient total-mb 2))))
    (cond
      ((compiler-os-linux?)
       (if (file-exists? "/proc/meminfo")
         (with-catch
          (lambda (e) (if (jobserver-os-err? e) fallback (raise e)))
          (lambda ()
            (call-with-input-file "/proc/meminfo"
              (lambda (port)
                (let loop ()
                  (let ((line (read-line port)))
                    (cond
                     ((eof-object? line) fallback)
                     ((string-prefix? "MemAvailable:" line)
                      (let ((kb (parse-first-flonum line)))
                        (if (and (real? kb) (> kb 0))
                          (fxmax 128 (inexact->exact (truncate (/ kb 1024))))
                          fallback)))
                     (else (loop)))))))))
         fallback))
      ((compiler-os-darwin?)
       (with-catch
        (lambda (e) (if (jobserver-os-err? e) fallback (raise e)))
        (lambda ()
          (let ((p (open-process [path: "vm_stat"
                                  arguments: []
                                  stdin-redirection: #f
                                  stdout-redirection: #t
                                  stderr-redirection: #f])))
            (unwind-protect
              (let lp ((page-bytes 16384) (avail-pages 0) (seen-any? #f))
                (let ((line (read-line p)))
                  (if (eof-object? line)
                    (if seen-any?
                      (fxmax 128 (quotient (* avail-pages page-bytes) (* 1024 1024)))
                      fallback)
                    (cond
                     ((string-contains line "page size of")
                      (let ((ps (parse-last-integer line)))
                        (lp (if (and (integer? ps) (> ps 0)) ps page-bytes)
                            avail-pages seen-any?)))
                     ((or (string-prefix? "Pages free:" line)
                          (string-prefix? "Pages inactive:" line)
                          (string-prefix? "Pages speculative:" line)
                          (string-prefix? "Pages purgeable:" line))
                      (let ((n (parse-last-integer line)))
                        (lp page-bytes
                            (if (and (integer? n) (> n 0)) (+ avail-pages n) avail-pages)
                            #t)))
                     (else (lp page-bytes avail-pages seen-any?))))))
              (begin
                (with-catch void (lambda () (process-status p)))
                (with-catch void (lambda () (close-port p)))))))))
      (else fallback))))

(def (sample-host-pressure! (force? #f))
  (let ((probe (current-pressure-probe)))
    (if probe
      (probe)
      (let ((now (time->seconds (current-time))))
        (with-lock __pressure-mx
          (lambda ()
            (if (and (not force?)
                     __pressure-cached
                     (< (- now __pressure-last-ts) +pressure-sample-interval+))
              __pressure-cached
              (let* ((total-mb (available-host-mem-mb))
                     (load-1m (read-host-loadavg-1m))
                     (avail-mb (read-host-avail-mem-mb total-mb))
                     (sample (vector load-1m avail-mb total-mb)))
                (set! __pressure-last-ts now)
                (set! __pressure-cached sample)
                sample))))))))

(def __admission-mx (make-mutex 'gerbil/admission))
(def __admission-eff-cap #f)
(def __admission-active-slots 0)
(def __admission-implicit-held? #f)
(def __admission-reserved-mem-mb 0)
(def __admission-last-aimd-ts 0.0)
(def __admission-last-avail-mb #f)
(def __admission-last-total-mb #f)

(def (admission-reset!)
  (with-lock __admission-mx
    (lambda ()
      (set! __admission-eff-cap #f)
      (set! __admission-active-slots 0)
      (set! __admission-implicit-held? #f)
      (set! __admission-reserved-mem-mb 0)
      (set! __admission-last-aimd-ts 0.0)
      (set! __admission-last-avail-mb #f)
      (set! __admission-last-total-mb #f))))

(def (admission-active-slots)
  (with-lock __admission-mx (lambda () __admission-active-slots)))

(def (admission-reserved-mem-mb)
  (with-lock __admission-mx (lambda () __admission-reserved-mem-mb)))

(def (admission-aimd-update-locked! configured-cap sample now)
  (let* ((cap (fxmax 1 configured-cap))
         (cur-eff (if (and (fixnum? __admission-eff-cap)
                           (fx>= __admission-eff-cap 1)
                           (fx<= __admission-eff-cap cap))
                    __admission-eff-cap
                    cap))
         (load-1m (vector-ref sample 0))
         (avail-mb (fxmax 128 (vector-ref sample 1)))
         (total-mb (fxmax 256 (vector-ref sample 2)))
         (hw-cores (max 1 (##core-count)))
         (mem-low (fxmax 512 (fxquotient total-mb 6)))
         (mem-mid (fxquotient (fx* mem-low 3) 2))
         ;; Separate hard memory-OOM floor (`1`) from soft CPU-load floor (`floor(2*cap/3)`):
         ;; normal C builds naturally drive 1-minute loadavg to ~1.5-2.0x hw-cores, so only
         ;; genuinely heavy external CPU contention (> 2.5x / 4.0x hw-cores) trims concurrency
         ;; to `cpu-load-floor`, avoiding TCP-Vegas self-throttling on dedicated/CI hosts;
         ;; genuine memory exhaustion still contracts multiplicatively all the way to `1`.
         (cpu-load-floor (fxmax 1 (fxmin cap (fxquotient (fx* cap 2) 3))))
         (next-eff
          (cond
           ((fx< avail-mb mem-low)
            (fxmax 1 (fxquotient cur-eff 2)))
           ((> load-1m (* 4.0 hw-cores))
            (fxmax cpu-load-floor (fxquotient cur-eff 2)))
           ((fx< avail-mb mem-mid)
            (let ((half-cap (fxmax 1 (fxquotient (fx+ cap 1) 2))))
              (if (fx> cur-eff half-cap) (fx1- cur-eff) cur-eff)))
           ((> load-1m (* 2.5 hw-cores))
            (if (fx> cur-eff cpu-load-floor) (fx1- cur-eff) cur-eff))
           ((and (<= load-1m (* 2.0 hw-cores))
                 (fx>= avail-mb mem-mid))
            (fxmin cap (fx1+ cur-eff)))
           (else cur-eff))))
    (set! __admission-eff-cap next-eff)
    (set! __admission-last-aimd-ts now)
    (set! __admission-last-avail-mb avail-mb)
    (set! __admission-last-total-mb total-mb)
    (values next-eff avail-mb total-mb)))

;; Refresh host pressure OUTSIDE `__admission-mx` so Darwin `sysctl`/`vm_stat`
;; subprocesses never block sibling compiler workers on `__admission-mx`.
(def (admission-refresh-aimd! configured-cap)
  (let* ((cap (fxmax 1 configured-cap))
         (now (time->seconds (current-time)))
         (probe? (and (current-pressure-probe) #t)))
    (let-values (((fresh? eff avail total)
                  (with-lock __admission-mx
                    (lambda ()
                      (if (and (not probe?)
                               (fixnum? __admission-eff-cap)
                               __admission-last-avail-mb
                               (< (- now __admission-last-aimd-ts) +pressure-sample-interval+))
                        (values #t
                                (fxmin cap (fxmax 1 __admission-eff-cap))
                                __admission-last-avail-mb
                                __admission-last-total-mb)
                        (values #f #f #f #f))))))
      (if fresh?
        (values eff avail total)
        (let ((sample (sample-host-pressure! probe?)))
          (with-lock __admission-mx
            (lambda ()
              (admission-aimd-update-locked! cap sample now))))))))

(def (admission-effective-cap (configured-cap (available-build-cores)))
  (let-values (((eff _avail _total) (admission-refresh-aimd! configured-cap)))
    eff))

(def (compile-job-est-mem-mb name weight)
  (let ((tag (and (pair? name) (car name)))
        (w (if (and (fixnum? weight) (fx> weight 0)) weight 0)))
    (case tag
      ((compile-module-object compile-executable-object)
       (fxmax 128 (fxmin 3072 (fx+ 128 (fxquotient w 8192)))))
      ((generate-module-c generate-executable-c compile-file)
       (fxmax 64 (fxmin 512 (fx+ 64 (fxquotient w 8192)))))
      ((link-executable prepare-link link-package-bundle) 256)
      (else 128))))

;; Unified closed-loop AIMD + memory-weighted + POSIX FIFO jobserver admission.
;; Returns `#f` when caller should back off, or reservation vector `#(used-fifo? mem-mb implicit?)`.
;; Every process holds 1 GNU-Make implicit self-token (`__admission-implicit-held?`),
;; granted atomically to whichever worker enters while `__admission-active-slots == 0`
;; (guaranteeing both strict `<= 1` concurrency when the parent FIFO has 0 free tokens
;; AND deadlock-free forward progress even if worker 0 is idle and worker k >= 1 holds
;; the only runnable task under memory pressure or 0 free FIFO tokens).
(def (admission-try-acquire! slot-index configured-cap (mem-mb 128))
  (let ((m (if (and (fixnum? mem-mb) (fx> mem-mb 0)) mem-mb 64)))
    (let ((fast-tok
           (with-lock __admission-mx
             (lambda ()
               (if (and (not __admission-implicit-held?)
                        (fxzero? __admission-active-slots))
                 (begin
                   (set! __admission-implicit-held? #t)
                   (set! __admission-active-slots (fx1+ __admission-active-slots))
                   (set! __admission-reserved-mem-mb (fx+ __admission-reserved-mem-mb m))
                   (vector #f m #t))
                 #f)))))
      (or fast-tok
          ;; Extra concurrent slot: enforce AIMD concurrency cap, memory budget, and POSIX FIFO token.
          (let-values (((eff avail-mb total-mb) (admission-refresh-aimd! configured-cap)))
            (let ((allowed?
                   (with-lock __admission-mx
                     (lambda ()
                       (let* ((mem-low (fxmax 512 (fxquotient total-mb 6)))
                              (mem-budget (fxmax 512 (fx- avail-mb mem-low))))
                         (and (fx< __admission-active-slots eff)
                              (fx<= (fx+ __admission-reserved-mem-mb m) mem-budget)))))))
              (and allowed?
                   (let ((js-on? (jobserver-active?)))
                     (if (and js-on? (not (jobserver-try-acquire!)))
                       #f
                       (let ((committed?
                              (with-lock __admission-mx
                                (lambda ()
                                  (let* ((eff2 (or __admission-eff-cap (fxmax 1 configured-cap)))
                                         (avail2 (or __admission-last-avail-mb (available-host-mem-mb)))
                                         (total2 (or __admission-last-total-mb (available-host-mem-mb)))
                                         (mem-low (fxmax 512 (fxquotient total2 6)))
                                         (mem-budget (fxmax 512 (fx- avail2 mem-low))))
                                    (if (and (fx< __admission-active-slots eff2)
                                             (fx<= (fx+ __admission-reserved-mem-mb m) mem-budget))
                                      (begin
                                        (set! __admission-active-slots (fx1+ __admission-active-slots))
                                        (set! __admission-reserved-mem-mb (fx+ __admission-reserved-mem-mb m))
                                        #t)
                                      #f))))))
                         (if committed?
                           (vector js-on? m #f)
                           (begin
                             (when js-on? (jobserver-release!))
                             #f))))))))))))

(def (admission-release! token)
  (when (vector? token)
    (let ((used-fifo? (vector-ref token 0))
          (m (vector-ref token 1))
          (implicit? (and (fx>= (vector-length token) 3) (vector-ref token 2))))
      (with-lock __admission-mx
        (lambda ()
          (when implicit?
            (set! __admission-implicit-held? #f))
          (when (fx> __admission-active-slots 0)
            (set! __admission-active-slots (fx1- __admission-active-slots)))
          (set! __admission-reserved-mem-mb
                (fxmax 0 (fx- __admission-reserved-mem-mb m)))))
      (when used-fifo?
        (jobserver-release!)))))

;; Acyclic host DRR coordinator hook registered by `:std/make/host-scheduler`
;; so `compile-executor`, `:std/make` Stage-0 workers, and `jobserver-with-token`
;; share one cross-agent fair-queued CPU+RAM coordinator (`inv_BoundedOvertakeNoConvoyStarvation`).
(def +host-scheduler-with-slot-hook+ #f)
(def (register-host-scheduler-hook! fn)
  (set! +host-scheduler-with-slot-hook+ fn))

(def (admission-with-slot slot-index configured-cap mem-mb thunk)
  (let ((body
         (lambda ()
           (let ((tok #f))
             (let wait ()
               (let ((t (admission-try-acquire! slot-index configured-cap mem-mb)))
                 (if t
                   (set! tok t)
                   (begin
                     (thread-sleep! 0.015)
                     (wait)))))
             (unwind-protect
               (thunk)
               (when tok
                 (let ((t tok))
                   (set! tok #f)
                   (admission-release! t))))))))
    (let ((hook +host-scheduler-with-slot-hook+))
      (if hook
        (hook slot-index mem-mb body)
        (body)))))

(def (jobserver-with-token slot-index thunk (mem-mb 128))
  (admission-with-slot slot-index (available-build-cores) mem-mb thunk))

(def (jobserver-with-root capacity thunk (force-new? #f))
  (let ((cap (if (fixnum? capacity) (fxmax 1 capacity) 1)))
    (if (or (fx<= cap 1) (and (not force-new?) (jobserver-active?)))
      (thunk)
      (let* ((tmpdir (let ((d (getenv "TMPDIR" #f)))
                       (if (and (string? d) (fx> (string-length d) 0)) d "/tmp")))
             (seq (with-lock __jobserver-mx
                    (lambda ()
                      (set! __jobserver-seq (fx1+ __jobserver-seq))
                      __jobserver-seq)))
             (fifo-path (path-expand
                         (string-append "gerbil-js-"
                                        (number->string (##os-getpid)) "-"
                                        (number->string seq) ".fifo")
                         tmpdir))
             (prev-env (getenv "GERBIL_JOBSERVER" #f))
             (root-port #f))
        (when (file-exists? fifo-path)
          (with-catch void (lambda () (delete-file fifo-path))))
        (create-fifo fifo-path)
        (unwind-protect
          (begin
            (set! root-port (open-file (list path: fifo-path direction: 'input-output buffering: #f)))
            (input-port-timeout-set! root-port 0)
            (let fill ((i 1))
              (when (fx< i cap)
                (write-u8 43 root-port)
                (fill (fx1+ i))))
            (setenv "GERBIL_JOBSERVER" fifo-path)
            (thunk))
          (begin
            (if prev-env
              (setenv "GERBIL_JOBSERVER" prev-env)
              (setenv "GERBIL_JOBSERVER"))
            (with-lock __jobserver-mx
              (lambda ()
                (when (equal? __jobserver-path fifo-path)
                  (jobserver-close-cached-locked!))))
            (when root-port
              (with-catch void (lambda () (close-port root-port))))
            (when (file-exists? fifo-path)
              (with-catch void (lambda () (delete-file fifo-path))))))))))

(def __available-cores (available-build-cores))
(defstruct compile-executor (submit close abort pending))
(defstruct compile-job-handle (owner completed? failed? dependents))
(defstruct compile-job-record (body name handle remaining failed? weight))
(def __compile-executor #f)
(def __compile-executor-mx (make-mutex 'compile-executor-lifecycle))
(def __compile-executor-cleanups [])

(def (register-compile-executor-cleanup! thunk)
  (with-lock __compile-executor-mx
    (lambda ()
      (set! __compile-executor-cleanups
            (cons thunk __compile-executor-cleanups)))))

;; Shared single-source owned-mutex & condvar helpers (stage0-bootstrap-safe in gxc namespace).
(include "../runtime/smp-sync-impl.ss")

(def (open-compile-executor)
  (def mx (make-mutex 'compile-worker-pool))
  (def cv (make-condition-variable 'compile-worker-pool))
  (def front [])
  (def back [])
  (def closing? #f)
  (def active 0)
  (def first-error? #f)
  (def first-error #f)

  (def (broadcast!)
    (__runtime-cv-broadcast! cv))

  ;; Online LPT extraction: pop highest-weight job from ready list (O(1) head
  ;; pop when all queued weights are 0 so FIFO order is preserved for unweighted jobs).
  ;; When `max-mem-mb` is a fixnum, restrict candidates to jobs whose estimated memory
  ;; fits `<= max-mem-mb` (eliminating head-of-line memory blocking while strictly
  ;; preserving `inv_MemoryBudgetNeverBreached`). Returns `#f` if no ready job fits.
  (def (pop-heaviest-ready! (max-mem-mb #f))
    (let ((fits? (lambda (j)
                   (or (not max-mem-mb)
                       (fx<= (compile-job-est-mem-mb (compile-job-record-name j)
                                                     (compile-job-record-weight j))
                             max-mem-mb)))))
      (if (and (not max-mem-mb) (null? (cdr front)))
        (let ((head (car front)))
          (set! front [])
          head)
        (let loop ((rest front) (best #f) (best-w -1))
          (if (null? rest)
            (if (not best)
              #f
              (if (eq? best (car front))
                (begin
                  (set! front (cdr front))
                  best)
                (let rebuild ((xs front) (acc []))
                  (cond
                   ((null? xs) (set! front (reverse! acc)) best)
                   ((eq? (car xs) best)
                    (set! front (append (reverse! acc) (cdr xs)))
                    best)
                   (else (rebuild (cdr xs) (cons (car xs) acc)))))))
            (let* ((cand (car rest))
                   (cw (compile-job-record-weight cand)))
              (if (and (fits? cand) (or (not best) (fx> cw best-w)))
                (loop (cdr rest) cand cw)
                (loop (cdr rest) best best-w))))))))

  (def (submit! thunk name dependencies (weight 0))
    (unless (and (list? dependencies) (andmap compile-job-handle? dependencies))
      (error "Invalid compiler task dependencies" name))
    (set! dependencies
          (if (or (null? dependencies) (null? (cdr dependencies)))
            dependencies
            (let ((seen (make-hash-table-eq)))
              (let loop ((rest dependencies) (acc []))
                (match rest
                  ([dep . tl]
                   (if (hash-get seen dep)
                     (loop tl acc)
                     (begin
                       (hash-put! seen dep #t)
                       (loop tl (cons dep acc)))))
                  (else (reverse! acc)))))))
    (match (make-compile-job thunk name)
      ([body job-name]
       (let* ((handle (make-compile-job-handle mx #f #f []))
              (job (make-compile-job-record body job-name handle 0 #f (if (fixnum? weight) weight 0))))
         (with-lock mx
           (lambda ()
             (when (and closing? (not (memq (current-thread) workers)))
               (error "Compiler executor is closing" name))
             (for-each
              (lambda (dep)
                (unless (eq? (compile-job-handle-owner dep) mx)
                  (error "Compiler dependency belongs to a different executor" name)))
              dependencies)
             (let* ((waiting (filter (lambda (dep) (not (compile-job-handle-completed? dep)))
                                     dependencies))
                    (links (map (lambda (dep)
                                  (cons dep (cons job (compile-job-handle-dependents dep))))
                                waiting))
                    (queue (if (null? waiting) (cons job back) back)))
               (set! (compile-job-record-remaining job) (length waiting))
               (set! (compile-job-record-failed? job)
                     (ormap compile-job-handle-failed? dependencies))
               (for-each
                (lambda (entry)
                  (set! (compile-job-handle-dependents (car entry)) (cdr entry)))
                links)
               (set! back queue)
               (broadcast!))))
         handle))))

  ;; Async-interrupt-safe dequeue recording the claimed job into `job-box`
  ;; atomically alongside `active += 1` so the caller's `unwind-protect` never
  ;; leaks `active` or abandons `mx`.
  (def (next-job-into! job-box)
    (let loop ()
      (let* ((self (##current-thread))
             (state (##vector 0))
             (eh (##current-exception-handler))
             (res
              (##with-exception-handler
               (lambda (e)
                 (declare (not interrupts-enabled))
                 (__runtime-mx-unlock-if-held! mx self state)
                 (eh e))
               (lambda ()
                 (__runtime-mx-lock-into! mx self state)
                 (let wait ()
                   (cond
                    ((pair? back)
                     (let ()
                       (declare (not interrupts-enabled))
                       (set! front (append front (reverse! back)))
                       (set! back []))
                     (wait))
                    ((pair? front)
                     (let ()
                       (declare (not interrupts-enabled))
                       (let* ((job (pop-heaviest-ready!))
                              (pre-failed? (compile-job-record-failed? job)))
                         (set! active (fx1+ active))
                         (##vector-set! job-box 0 job)
                         (__runtime-mx-unlock-if-held! mx self state)
                         (cons job pre-failed?))))
                    ((and closing? (fxzero? active))
                     (__runtime-mx-unlock-if-held! mx self state)
                     #f)
                    (else
                     (let ()
                       (declare (not interrupts-enabled))
                       (##vector-set! state 0 3)
                       (__runtime-cv-wait! mx cv))
                     'retry)))))))
        (if (eq? res 'retry)
          (loop)
          res))))

  ;; Wait without popping until a ready job exists (`'ready`) or executor drains (`'done`).
  (def (wait-ready-or-closing?)
    (let loop ()
      (let* ((self (##current-thread))
             (state (##vector 0))
             (eh (##current-exception-handler))
             (res
              (##with-exception-handler
               (lambda (e)
                 (declare (not interrupts-enabled))
                 (__runtime-mx-unlock-if-held! mx self state)
                 (eh e))
               (lambda ()
                 (__runtime-mx-lock-into! mx self state)
                 (cond
                  ((or (pair? back) (pair? front))
                   (__runtime-mx-unlock-if-held! mx self state)
                   'ready)
                  ((and closing? (fxzero? active))
                   (__runtime-mx-unlock-if-held! mx self state)
                   'done)
                  (else
                   (let ()
                     (declare (not interrupts-enabled))
                     (##vector-set! state 0 3)
                     (__runtime-cv-wait! mx cv))
                   'retry))))))
        (if (eq? res 'retry)
          (loop)
          res))))

  ;; Non-blocking job claim for extra jobserver-gated workers (`index >= 1`):
  ;; returns `(cons job pre-failed?)`, `'empty`, or `#f` (closing and drained).
  (def (try-next-job-into! job-box (max-mem-mb #f))
    (let* ((self (##current-thread))
           (state (##vector 0))
           (eh (##current-exception-handler)))
      (##with-exception-handler
       (lambda (e)
         (declare (not interrupts-enabled))
         (__runtime-mx-unlock-if-held! mx self state)
         (eh e))
       (lambda ()
         (__runtime-mx-lock-into! mx self state)
         (when (pair? back)
           (set! front (append front (reverse! back)))
           (set! back []))
         (cond
          ((pair? front)
           (let ()
             (declare (not interrupts-enabled))
             (let ((job (pop-heaviest-ready! max-mem-mb)))
               (if (not job)
                 (begin
                   (__runtime-mx-unlock-if-held! mx self state)
                   'empty)
                 (let ((pre-failed? (compile-job-record-failed? job)))
                   (set! active (fx1+ active))
                   (##vector-set! job-box 0 job)
                   (__runtime-mx-unlock-if-held! mx self state)
                   (cons job pre-failed?))))))
          ((and closing? (fxzero? active))
           (__runtime-mx-unlock-if-held! mx self state)
           #f)
          (else
           (__runtime-mx-unlock-if-held! mx self state)
           'empty))))))

  ;; Uninterruptible exactly-once job completion keyed on `done-box`.
  ;; Call (broadcast!) inside the uninterruptible lock section so a
  ;; deferred interrupt exiting __runtime-mx-call-uninterruptible! cannot lose wakeup.
  (def (complete-once! job done-box success? value)
    (__runtime-mx-call-uninterruptible!
     mx
     (lambda ()
       (unless (##vector-ref done-box 0)
         (##vector-set! done-box 0 #t)
         (let* ((handle (compile-job-record-handle job))
                (dependents (compile-job-handle-dependents handle))
                (ready (filter (lambda (dep) (fx= (compile-job-record-remaining dep) 1))
                               dependents))
                (queue (append ready back)))
           (when (and (not success?) (not first-error?))
             (set! first-error? #t)
             (set! first-error value))
           (set! (compile-job-handle-completed? handle) #t)
           (set! (compile-job-handle-failed? handle) (not success?))
           (for-each
            (lambda (dep)
              (unless success? (set! (compile-job-record-failed? dep) #t))
              (set! (compile-job-record-remaining dep)
                    (fx1- (compile-job-record-remaining dep))))
            dependents)
           (set! (compile-job-handle-dependents handle) [])
           (set! back queue))
         (set! active (fx1- active))
         (broadcast!)))))

  (def (run-claimed-entry! entry done-box has-err-box err-box)
    (let ((job (car entry))
          (pre-failed? (cdr entry)))
      (with-catch
       (lambda (err)
         (##vector-set! has-err-box 0 #t)
         (##vector-set! err-box 0 err))
       (lambda ()
         (unless pre-failed?
           (with-verbose-mutex
            (displayln "... execute compile job " (compile-job-record-name job)))
           ((compile-job-record-body job)))))
      (complete-once! job done-box
                      (and (not pre-failed?) (not (##vector-ref has-err-box 0)))
                      (##vector-ref err-box 0))))

  ;; Peek estimated memory weights (MB) across ready jobs under `mx` without popping:
  ;; `peek-ready-mem-mb` returns the heaviest LPT job's estimate; `peek-min-ready-mem-mb`
  ;; returns the lightest ready job's estimate so tight memory budgets avoid head-of-line blocking.
  (def (peek-ready-mem-mb)
    (with-lock mx
      (lambda ()
        (let ((best #f) (best-w -1))
          (for-each
            (lambda (j)
              (let ((w (compile-job-record-weight j)))
                (when (or (not best) (fx> w best-w))
                  (set! best j)
                  (set! best-w w))))
            front)
          (for-each
            (lambda (j)
              (let ((w (compile-job-record-weight j)))
                (when (or (not best) (fx> w best-w))
                  (set! best j)
                  (set! best-w w))))
            back)
          (if best
            (compile-job-est-mem-mb (compile-job-record-name best) best-w)
            128)))))

  (def (peek-min-ready-mem-mb)
    (with-lock mx
      (lambda ()
        (let ((min-m #f))
          (let ((scan
                 (lambda (j)
                   (let ((m (compile-job-est-mem-mb (compile-job-record-name j)
                                                    (compile-job-record-weight j))))
                     (when (or (not min-m) (fx< m min-m))
                       (set! min-m m))))))
            (for-each scan front)
            (for-each scan back))
          (or min-m 128)))))

  ;; Every worker acquires a unified AIMD + memory-weighted + POSIX FIFO admission
  ;; reservation BEFORE claiming ready work and releases exact-once in `unwind-protect`.
  ;; When `__admission-active-slots == 0`, the first worker to arrive receives the
  ;; process's single implicit self-token (forward-progress floor, zero deadlock,
  ;; and strictly `<= 1` concurrency when the parent FIFO has 0 free tokens).
  (def (worker index)
    (let ((cap (max 1 (available-build-cores))))
      (let loop ()
        (let ((st (wait-ready-or-closing?)))
          (when (eq? st 'ready)
            (let* ((tok-max (admission-try-acquire! index cap (peek-ready-mem-mb)))
                   (mem-limit #f)
                   (admit-tok
                    (or tok-max
                        (let ((min-m (peek-min-ready-mem-mb)))
                          (let ((tok-min (admission-try-acquire! index cap min-m)))
                            (when tok-min
                              (set! mem-limit min-m))
                            tok-min)))))
              (if (not admit-tok)
                (begin
                  (thread-sleep! 0.015)
                  (loop))
                (let ((job-box (##vector #f))
                      (done-box (##vector #f))
                      (has-err-box (##vector #f))
                      (err-box (##vector #f)))
                  (let ((continue?
                         (unwind-protect
                           (let ((entry (try-next-job-into! job-box mem-limit)))
                             (cond
                              ((pair? entry)
                               (run-claimed-entry! entry done-box has-err-box err-box)
                               #t)
                              ((eq? entry 'empty)
                               #t)
                              (else #f)))
                           (begin
                             (let ((job (##vector-ref job-box 0)))
                               (when job
                                 (complete-once! job done-box #f
                                                 (if (##vector-ref has-err-box 0)
                                                   (##vector-ref err-box 0)
                                                   'compile-worker-aborted))))
                             (when admit-tok
                               (let ((t admit-tok))
                                 (set! admit-tok #f)
                                 (admission-release! t)))))))
                    (when continue?
                      (loop)))))))))))

  ;; Spawn compiler executor workers in the process `system-thread-group` so
  ;; lazy initialization from inside an ephemeral `:std/sync/nursery` or
  ;; `:std/actor/nursery` worker does not bind the shared pool to that nursery's
  ;; thread-group teardown.
  (def workers
    (let (tg (system-thread-group))
      (map (lambda (index) (make-thread (lambda () (worker index)) `(compile-worker ,index) tg))
           (iota (max 1 (available-build-cores))))))
  (for-each thread-start! workers)

  (def (close!)
    (__runtime-mx-call-uninterruptible!
     mx
     (lambda ()
       (set! closing? #t)
       (broadcast!)))
    (let ((join-has-err? #f)
          (join-err #f))
      (for-each
       (lambda (w)
         (with-catch
          (lambda (e)
            (unless join-has-err?
              (set! join-has-err? #t)
              (set! join-err e)))
          (cut join! w)))
       workers)
      (let-values (((err? err)
                    (with-lock mx (lambda () (values first-error? first-error)))))
        (cond
         (err? (raise err))
         (join-has-err? (raise join-err))))))

  (def (abort!)
    (__runtime-mx-call-uninterruptible!
     mx
     (lambda ()
       (set! closing? #t)
       (set! front [])
       (set! back [])))
    (broadcast!)
    (for-each
     (lambda (w)
       (with-catch void (cut join! w)))
     workers))

  (def (pending-count)
    (with-lock mx
      (lambda ()
        (fx+ (length front) (length back)))))

  (make-compile-executor submit! close! abort! pending-count))

(def (compile-executor-pending-count)
  (let (executor (with-lock __compile-executor-mx (lambda () __compile-executor)))
    (if executor
      ((compile-executor-pending executor))
      0)))

(def (current-or-open-compile-executor)
  (with-lock __compile-executor-mx
    (lambda ()
      (unless __compile-executor
        (set! __compile-executor (open-compile-executor)))
      __compile-executor)))

(def (add-compile-job! thunk (name (current-compile-context)) (dependencies []) (weight 0))
  (let (executor (current-or-open-compile-executor))
    ((compile-executor-submit executor) thunk name dependencies weight)))

(def (execute-pending-compile-jobs!)
  (let (executor (with-lock __compile-executor-mx (lambda () __compile-executor)))
    (when executor
      (unwind-protect
        ((compile-executor-close executor))
        (let (cleanups
              (with-lock __compile-executor-mx
                (lambda ()
                  (when (eq? __compile-executor executor)
                    (set! __compile-executor #f))
                  __compile-executor-cleanups)))
          (for-each (lambda (fn) (with-catch void fn)) cleanups))))))

(def (abort-pending-compile-jobs!)
  (let (executor (with-lock __compile-executor-mx (lambda () __compile-executor)))
    (when executor
      (unwind-protect
        ((compile-executor-abort executor))
        (let (cleanups
              (with-lock __compile-executor-mx
                (lambda ()
                  (when (eq? __compile-executor executor)
                    (set! __compile-executor #f))
                  __compile-executor-cleanups)))
          (for-each (lambda (fn) (with-catch void fn)) cleanups))))))

(def (make-compile-job thunk name)
  ;; Capture compiler parameters at submission time so pooled workers observe
  ;; the same dynamic environment as per-job threads did.
  (let ((dir (current-directory))
        (out-port (current-output-port))
        (err-port (current-error-port))
        (target (current-compilation-target))
        (output-dir (current-compile-output-dir))
        (invoke-gsc (current-compile-invoke-gsc))
        (fast-runtime (current-compile-fast-runtime))
        (gsc-options (current-compile-gsc-options))
        (keep-scm (current-compile-keep-scm))
        (verbose (current-compile-verbose))
        (optimize (current-compile-optimize))
        (debug (current-compile-debug))
        (generate-ssxi (current-compile-generate-ssxi))
        (static (current-compile-static))
        (timestamp (current-compile-timestamp))
        (decls (current-compile-decls))
        (context (current-compile-context-list #f))
        (parallel (current-compile-parallel))
        (bundle-libdir (current-compile-bundle-libdir)))
    [(lambda ()
       (parameterize ((current-directory dir)
                      (current-output-port out-port)
                      (current-error-port err-port)
                      (current-compilation-target target)
                      (current-compile-output-dir output-dir)
                      (current-compile-invoke-gsc invoke-gsc)
                      (current-compile-fast-runtime fast-runtime)
                      (current-compile-gsc-options gsc-options)
                      (current-compile-keep-scm keep-scm)
                      (current-compile-verbose verbose)
                      (current-compile-optimize optimize)
                      (current-compile-debug debug)
                      (current-compile-generate-ssxi generate-ssxi)
                      (current-compile-static static)
                      (current-compile-timestamp timestamp)
                      (current-compile-decls decls)
                      (current-compile-context context)
                      (current-compile-parallel parallel)
                      (current-compile-bundle-libdir bundle-libdir))
         (thunk)))
     name]))

(defrules go! ()
  ((_ expr)
   (spawn (lambda () expr))))

(def (join! thread)
  (with-catch
   (lambda (exn)
     (if (uncaught-exception? exn)
       (raise (uncaught-exception-reason exn))
       (raise exn)))
   (cut thread-join! thread)))
