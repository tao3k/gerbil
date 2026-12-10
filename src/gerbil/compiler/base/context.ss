;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; Gerbil compiler context parameters, session carrier, symbol table & identifier helpers
prelude: "../../core"
package: gerbil/compiler/base
namespace: gxc

(import "../../core/expander"
        "../../expander"
        (only-in "../../runtime/gambit"
                 macro-unused-obj
                 macro-gc-hash-table-flags
                 macro-gc-hash-table-flag-need-rehash))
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
(def current-compile-canonical-object?
  (make-parameter #f))
(def current-rt-cutoff-provenance-hook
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

