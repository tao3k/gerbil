;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler optimization passes
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "../core/expander"
        "../expander"
        "../runtime/c3"
        "base"
        "compile")
(export #t (import: "../core/expander")
        current-compile-path-type
        current-compile-optimizer-overlay
        current-compile-mutators
        current-compile-local-type
        current-compile-type-changed?)
(extern namespace: #f
        make-symbolic-table symbolic-table-ref symbolic-table-set! symbolic-table-delete!
        raw-table-copy raw-table-for-each &raw-table-count)

(def current-compile-optimizer-info
  (make-parameter #f))
(def current-compile-class-methods-overlay
  (make-parameter #f))
(def current-compile-optimizer-delta
  (make-parameter #f))

(defstruct optimizer-info (type classes ssxi methods)
  constructor: :init!)

(defmethod {:init! optimizer-info}
  (lambda (self)
    (struct-instance-init! self (make-hash-table-eq) (make-hash-table-eq) (make-hash-table-eq) (make-hash-table-eq))))

;; Lock-free 64-shard immutable COW snapshot + thread-private overlay (v2).
;; Published shard tables are strictly immutable; readers never acquire locks and
;; commits COW-clone only the touched shards before an atomic snapshot swap.
(def +optimizer-shard-count+ 64)
(def +optimizer-shard-mask+ (fx1- +optimizer-shard-count+))
(def +optimizer-cleared+ (gensym 'optimizer-cleared))
(def +shared-optimizer-info-box+ (box #f))
(def +shared-optimizer-snapshot-box+ (box #f))

;; Demand-driven `.ssxi.ss` loader hooks populated by `gerbil/compiler/optimize`.
;; Returns `#t` when a deferred namespace `.ssxi.ss` was loaded and the calling
;; thread's private `optimizer-overlay` snapshot pointer was refreshed.
(def __optimizer-demand-load-sym! (lambda (_sym) #f))
(def __optimizer-deferred-table-ref (lambda () #f))

(def (__set-optimizer-demand-load-sym! fn)
  (set! __optimizer-demand-load-sym! fn))

(def (__set-optimizer-deferred-table-ref! fn)
  (set! __optimizer-deferred-table-ref fn))

(defstruct optimizer-overlay (snapshot type classes class-names methods prim-classes demand-cache)
  final: #t)

(def (make-optimizer-demand-cache)
  (##vector #f (make-symbolic-table #f 0)))

;; Thread-private RCU-guarded negative demand-load cache:
;; caches confirmed non-deferred symbols keyed by the immutable RCU deferred
;; table pointer identity (`+deferred-ssxi-by-ns-cell+`). Whenever another
;; thread publishes a new RCU table (adding or purging deferred namespaces),
;; the pointer comparison mismatches and resets the negative table before probe.
(def (optimizer-overlay-demand-load-sym! ov sym)
  (let ((cur-def-tbl (__optimizer-deferred-table-ref)))
    (cond
     ((not cur-def-tbl)
      (__optimizer-demand-load-sym! sym))
     ((##fx= (hash-length cur-def-tbl) 0)
      #f)
     (else
      (let ((dc (&optimizer-overlay-demand-cache ov)))
        (if (and dc (##eq? cur-def-tbl (##vector-ref dc 0)))
          (let ((neg (##vector-ref dc 1)))
            (if (and (##fx> (&raw-table-count neg) 0)
                     (symbolic-table-ref neg sym #f))
              #f
              (if (__optimizer-demand-load-sym! sym)
                #t
                (begin
                  (when (##eq? cur-def-tbl (__optimizer-deferred-table-ref))
                    (symbolic-table-set! neg sym #t))
                  #f))))
          (begin
            (when dc
              (##vector-set! dc 0 cur-def-tbl)
              (##vector-set! dc 1 (make-symbolic-table #f 0)))
            (if (__optimizer-demand-load-sym! sym)
              #t
              (begin
                (when (and dc (##eq? cur-def-tbl (__optimizer-deferred-table-ref)))
                  (symbolic-table-set! (##vector-ref dc 1) sym #t))
                #f)))))))))

(def +optimizer-prim-class-count+ 16)

(def (make-optimizer-prim-class-cache)
  (##make-vector +optimizer-prim-class-count+ #f))

(def (optimizer-prim-class-index sym)
  (declare (not safe))
  (cond
   ((##eq? sym 't::t) 0)
   ((##eq? sym 'false::t) 1)
   ((##eq? sym 'true::t) 2)
   ((##eq? sym 'fixnum::t) 3)
   ((##eq? sym 'string::t) 4)
   ((##eq? sym 'symbol::t) 5)
   ((##eq? sym 'pair::t) 6)
   ((##eq? sym 'null::t) 7)
   ((##eq? sym 'void::t) 8)
   ((##eq? sym 'boolean::t) 9)
   ((##eq? sym 'procedure::t) 10)
   ((##eq? sym 'char::t) 11)
   ((##eq? sym 'flonum::t) 12)
   ((##eq? sym 'vector::t) 13)
   ((##eq? sym 'keyword::t) 14)
   ((##eq? sym 'list::t) 15)
   (else #f)))

(def (optimizer-overlay-clear-prim-classes! ov)
  (declare (not safe))
  (let ((pc (&optimizer-overlay-prim-classes ov)))
    (when pc
      (let lp ((i 0))
        (when (##fx< i +optimizer-prim-class-count+)
          (##vector-set! pc i #f)
          (lp (##fx+ i 1)))))))

(def (optimizer-overlay-set-snapshot! ov snap)
  (&optimizer-overlay-snapshot-set! ov snap)
  (optimizer-overlay-clear-prim-classes! ov))

(def (make-sharded-table)
  (let (v (make-vector +optimizer-shard-count+))
    (let lp ((i 0))
      (when (fx< i +optimizer-shard-count+)
        (vector-set! v i (make-hash-table-eq))
        (lp (fx1+ i))))
    v))

(def (sharded-get vec key)
  (hash-get (vector-ref vec (fxand (eq?-hash key) +optimizer-shard-mask+)) key))

(def (sharded-copy-with-updates vec updates)
  (if (null? updates)
    vec
    (let ((buckets (make-hash-table-eq)))
      (for-each
       (lambda (kv)
         (let* ((k (car kv))
                (idx (fxand (eq?-hash k) +optimizer-shard-mask+)))
           (hash-put! buckets idx (cons kv (hash-ref buckets idx [])))))
       updates)
      (let (new-vec (vector-copy vec))
        (hash-for-each
         (lambda (idx kvs)
           (let (ht (hash-copy (vector-ref vec idx)))
             (for-each
              (lambda (kv)
                (let ((k (car kv)) (v (cdr kv)))
                  (if (eq? v +optimizer-cleared+)
                    (hash-remove! ht k)
                    (hash-put! ht k v))))
              (reverse kvs))
             (vector-set! new-vec idx ht)))
         buckets)
        new-vec))))

(def (make-sharded-symbolic-table)
  (let (v (make-vector +optimizer-shard-count+))
    (let lp ((i 0))
      (when (fx< i +optimizer-shard-count+)
        (vector-set! v i (make-symbolic-table #f 0))
        (lp (fx1+ i))))
    v))

(def (sharded-symbolic-get vec sym)
  (declare (not safe))
  (and (##symbol? sym)
       (let* ((h (##symbol-hash sym))
              (shard (##vector-ref vec (##fxand h 63))))
         (symbolic-table-ref/inline-hash shard sym h #f))))

(def (sharded-symbolic-copy-with-updates vec updates)
  (if (null? updates)
    vec
    (let ((buckets (make-hash-table-eq)))
      (for-each
       (lambda (kv)
         (let* ((k (car kv))
                (idx (fxand (##symbol-hash k) +optimizer-shard-mask+)))
           (hash-put! buckets idx (cons kv (hash-ref buckets idx [])))))
       updates)
      (let (new-vec (vector-copy vec))
        (hash-for-each
         (lambda (idx kvs)
           (let (ht (raw-table-copy (vector-ref vec idx)))
             (for-each
              (lambda (kv)
                (let ((k (car kv)) (v (cdr kv)))
                  (if (eq? v +optimizer-cleared+)
                    (symbolic-table-delete! ht k)
                    (symbolic-table-set! ht k v))))
              (reverse kvs))
             (vector-set! new-vec idx ht)))
         buckets)
        new-vec))))

(def (optimizer-overlay-lookup-type ov sym)
  (declare (not safe))
  (and (##symbol? sym)
       (let ((ov-type (&optimizer-overlay-type ov))
             (h (##symbol-hash sym)))
         (if (##fx= (##unchecked-structure-ref ov-type 2 #f #f) 0)
           (symbolic-table-ref/inline-hash
            (##vector-ref (##vector-ref (&optimizer-overlay-snapshot ov) 0) (##fxand h 63))
            sym h #f)
           (let ((v (symbolic-table-ref/inline-hash ov-type sym h #!void)))
             (cond
              ((##eq? v +optimizer-cleared+) #f)
              ((not (##eq? v #!void)) v)
              (else
               (symbolic-table-ref/inline-hash
                (##vector-ref (##vector-ref (&optimizer-overlay-snapshot ov) 0) (##fxand h 63))
                sym h #f))))))))

(def (optimizer-overlay-lookup-class ov sym)
  (declare (not safe))
  (and (##symbol? sym)
       (let ((idx (optimizer-prim-class-index sym)))
         (if idx
           (let* ((pc (&optimizer-overlay-prim-classes ov))
                  (cached (and pc (##vector-ref pc idx))))
             (or cached
                 (let* ((ov-cls (&optimizer-overlay-classes ov))
                        (h (##symbol-hash sym))
                        (res (if (##fx= (##unchecked-structure-ref ov-cls 2 #f #f) 0)
                               (symbolic-table-ref/inline-hash
                                (##vector-ref (##vector-ref (&optimizer-overlay-snapshot ov) 1) (##fxand h 63))
                                sym h #f)
                               (or (symbolic-table-ref/inline-hash ov-cls sym h #f)
                                   (symbolic-table-ref/inline-hash
                                    (##vector-ref (##vector-ref (&optimizer-overlay-snapshot ov) 1) (##fxand h 63))
                                    sym h #f)))))
                   (when (and res pc)
                     (##vector-set! pc idx res))
                   res)))
           (let ((ov-cls (&optimizer-overlay-classes ov))
                 (h (##symbol-hash sym)))
             (if (##fx= (##unchecked-structure-ref ov-cls 2 #f #f) 0)
               (symbolic-table-ref/inline-hash
                (##vector-ref (##vector-ref (&optimizer-overlay-snapshot ov) 1) (##fxand h 63))
                sym h #f)
               (or (symbolic-table-ref/inline-hash ov-cls sym h #f)
                   (symbolic-table-ref/inline-hash
                    (##vector-ref (##vector-ref (&optimizer-overlay-snapshot ov) 1) (##fxand h 63))
                    sym h #f))))))))

;;; optimizer-info: types
(defstruct !type (id)
  equal: #t print: #t)

(defstruct (!abort !type) ()
  constructor: :init!
  equal: #t)

(defstruct (!alias !type) ()
  equal: #t)

;; A value type, not a class or a callable descriptor.
(defstruct (!nullable-type !type) (base)
  equal: #t)

(def (nullable-type type)
  (cond
   ((not type) #f)
   ((!nullable-type? type) type)
   ((memq (!type-id type) '(t false)) type)
   (else (make-!nullable-type 'nullable type))))

(defclass !signature (return effect arguments unchecked origin)
  final: #t equal: #t print: #t)

(defstruct (!procedure !type) ((signature :? !signature))
  equal: #t print: #t)

;;; MOP
(defstruct (!class-meta !type) (class)
  constructor: :init!)

(defstruct (!class !type)
  (super ;; ListOf Symbol; super type runtime identifiers
   precedence-list ;; ListOf Symbol; linearized super precendence list
   slots ;; ListOf Symbol; direct class slots
   fields ;; ListOf Symbol; slot field layout for direct/struct instances
   constructor  ;; OrFalse Symbol; constructor method
   struct? ;; Boolean; is it a struct?
   final?  ;; Boolean; is it a final class?
   system? ;; Boolean; is it a system class?
   metaclass ;; OrFalse Symbol; the metaclass of the class
   methods) ;; Map Symbol -> Symbol; known method implementations
  constructor: :init!
  equal: #t
  print: (super precedence-list))

(defstruct (!predicate !procedure) ()
  constructor: :init!
  equal: #t)
(defstruct (!constructor !procedure)()
  constructor: :init!
  equal: #t)
(defstruct (!accessor !procedure) (slot checked?)
  constructor: :init!
  equal: #t)
(defstruct (!mutator !procedure) (slot checked?)
  constructor: :init!
  equal: #t)

;; interfaces
(defstruct (!interface !type)
  (methods) ;; ListOf Symbol; list of interface methods
  equal: #t)

;; procedures
(defstruct (!lambda !procedure) (arity dispatch inline inline-typedecl)
  constructor: :init!
  equal: #t)
(defstruct (!case-lambda !procedure) (clauses)
  constructor: :init!
  equal: #t)
(defstruct (!kw-lambda !procedure) (table dispatch)
  equal: #t constructor: :init!)
(defstruct (!kw-lambda-primary !procedure) (keys main)
  equal: #t constructor: :init!)

;; primitive markers (necessary to avoid unsound call optimizations)
(defclass !primitive ()
  equal: #t)

(defstruct (!primitive-predicate !primitive !procedure) ()
  constructor: :init!
  equal: #t)

(defstruct (!primitive-lambda !primitive !lambda) ()
  constructor: :init!
  equal: #t)
(defstruct (!primitive-case-lambda !primitive !case-lambda) ()
  constructor: :init!
  equal: #t)

;;; methods
(defmethod {:init! !abort}
  (lambda (self)
    (set! self.id 'abort)))

(defmethod {:init! !class-meta}
  (lambda (self klass)
    (set! self.id 'class)
    (set! self.class klass)))

(defmethod {:init! !class}
  (case-lambda
    ((self id super slots ctor-method struct? final? system? metaclass)
     ;; 1. check finality
     (let lp ((rest super))
       (match rest
         ([super-id . rest]
          (when (!class-final? (optimizer-resolve-class `(!class ,id) super-id))
            (raise-compile-error "cannot extend final class"
                                 `(!class ,id) super-id))
          (lp rest))
         (else (void))))

     (let* ((ctor-method
             (or ctor-method
                 ;; 2. check/infer from super constructor method name
                 (let lp ((rest super) (method #f))
                   (match rest
                     ([super-id . rest]
                      (let (klass (optimizer-resolve-class `(!class ,id) super-id))
                        (cond
                         ((!class-constructor klass)
                          => (lambda (ctor-method)
                               (if method
                                 (if (eq? ctor-method method)
                                   (lp rest ctor-method)
                                   (raise-compile-error "conflicting implicit constructor methods"
                                                        `(!class ,id) method ctor-method))
                                 (lp rest ctor-method))))
                         (else
                          (lp rest method)))))
                     (else method)))))
            ((values precedence-list base-struct)
             ;; 3. compute super precedence list
             (c4-linearize [] super
                           get-precedence-list:
                           (lambda (klass-id)
                             (cons klass-id
                                   (!class-precedence-list
                                    (optimizer-resolve-class `(!class ,id) klass-id))))
                           struct:
                           (lambda (klass-id)
                             (!class-struct?
                              (optimizer-resolve-class `(!class ,id) klass-id)))
                           eq: eq?
                           get-name: identity))
            (precedence-list
             (cond
              ((memq id '(t object class)) precedence-list)
              ((memq 'object::t precedence-list)
               precedence-list)
              (system?
               (if (memq 't::t precedence-list)
                 precedence-list
                 (append precedence-list '(t::t))))
              (else
               (let loop ((tail precedence-list) (head []))
                 (match tail
                   ([hd . rest]
                    (if (eq? hd 't::t)
                      (foldl cons (cons 'object::t tail) head)
                      (loop rest (cons hd head))))
                   (else
                    (foldl cons '(object::t t::t) head)))))))
            (fields
             ;; 4. compute slot->field mapping for direct instances/structs
             (compute-class-fields `(!class ,id) precedence-list slots)))
       (set! self.id id)
       (set! self.super super)
       (set! self.precedence-list precedence-list)
       (set! self.slots slots)
       (set! self.fields fields)
       (set! self.constructor ctor-method)
       (set! self.struct? struct?)
       (set! self.final? final?)
       (set! self.system? system?)
       (set! self.metaclass metaclass)))

    ;; ssxi loader
    ((self id super precedence-list slots fields constructor struct? final? system? metaclass methods)
     (set! self.id id)
     (set! self.super super)
     (set! self.precedence-list precedence-list)
     (set! self.slots slots)
     (set! self.fields fields)
     (set! self.constructor constructor)
     (set! self.struct? struct?)
     (set! self.final? final?)
     (set! self.system? system?)
     (set! self.metaclass metaclass)
     (when methods
       (set! self.methods (list->hash-table-eq methods))))))

(def (compute-class-fields where precedence-list direct-slots)
  (c4-compute-class-slots precedence-list direct-slots
    (lambda (mixin)
      (!class-fields (optimizer-resolve-class where mixin)))
    (lambda (slot-list slot-table)
      (cdr slot-list))))

(def (!class-slot->field-offset klass slot)
  (let lp ((rest (!class-fields klass)) (offset 1))
    (match rest
      ([s . rest]
       (if (eq? s slot)
         offset
         (lp rest (fx1+ offset))))
      (else
       (raise-compile-error "unknown class slot" (!type-id klass) (!class-fields klass) slot)))))

(def (!class-slot-find-struct klass slot)
  (if (!class-struct-slot? klass slot)
    klass
    (let lp ((rest (!class-precedence-list klass)))
      (match rest
        ([super . rest]
         (let (super-class
               (optimizer-resolve-class
                `(!class-slot-find-struct ,(!type-id klass) ,slot)
                super))
           (if (!class-struct-slot? super-class slot)
             super-class
             (lp rest))))
        (else #f)))))

(def (!class-struct-slot? klass slot)
  (and (!class-struct? klass) (memq slot (!class-fields klass))))

(defmethod {:init! !predicate}
  (lambda (self id)
    (set! self.id id)
    (set! self.signature
      (!signature return: 'boolean::t
                  effect: '(pure predicate)
                  arguments: '(t::t)))))

(defmethod {:init! !constructor}
  (lambda (self id)
    (set! self.id id)
    (set! self.signature
      (!signature return: id
                  effect: '(alloc)))))

(defmethod {:init! !accessor}
  (lambda (self id slot checked?)
    (set! self.id id)
    (set! self.slot slot)
    (set! self.checked? checked?)
    (set! self.signature
      (!signature return: 't::t
                  effect: '(pure)
                  arguments: [id]))))

(defmethod {:init! !mutator}
  (lambda (self id slot checked?)
    (set! self.id id)
    (set! self.slot slot)
    (set! self.checked? checked?)
    (set! self.signature
      (!signature return: 'void::t
                  effect: '(mut)
                  arguments: [id 't::t]))))

(defmethod {:init! !lambda}
  (lambda (self arity dispatch signature: (signature #f))
    (set! self.id 'procedure)
    (set! self.arity arity)
    (set! self.dispatch dispatch)
    (set! self.signature signature)))

(defmethod {:init! !case-lambda}
  (lambda (self clauses signature: (signature #f))
    (set! self.id 'procedure)
    (set! self.signature signature)
    (set! self.clauses clauses)))

(defmethod {:init! !kw-lambda}
  (lambda (self tab dispatch)
    (set! self.id 'procedure)
    (set! self.table tab)
    (set! self.dispatch dispatch)))

(defmethod {:init! !kw-lambda-primary}
  (lambda (self keys main)
    (set! self.id 'procedure)
    (set! self.keys keys)
    (set! self.main main)))

(defmethod {:init! !primitive-lambda}
  !lambda:::init!)

(defmethod {:init! !primitive-case-lambda}
  !case-lambda:::init!)

(defmethod {:init! !primitive-predicate}
  (lambda (self id)
    (set! self.id id)
    (set! self.signature
      (!signature return: 'boolean::t
                  effect: '(pure)
                  arguments: '(t::t)))))

(def (clone-!class-with-methods klass new-methods)
  (##structure !class::t
               (!type-id klass)
               (!class-super klass)
               (!class-precedence-list klass)
               (!class-slots klass)
               (!class-fields klass)
               (!class-constructor klass)
               (!class-struct? klass)
               (!class-final? klass)
               (!class-system? klass)
               (!class-metaclass klass)
               new-methods))

(def (clone-!lambda-with-inline type rules)
  (##structure (##structure-type type)
               (!type-id type)
               (!procedure-signature type)
               (!lambda-arity type)
               (!lambda-dispatch type)
               rules
               (!lambda-inline-typedecl type)))

(def (!class-method-table klass)
  (let (ov (current-compile-class-methods-overlay))
    (if ov
      (or (hash-get ov klass)
          (let* ((base (!class-methods klass))
                 (tab (if base (hash-copy base) (make-hash-table-eq))))
            (hash-put! ov klass tab)
            tab))
      (cond
       ((!class-methods klass))
       (else
        (let (tab (make-hash-table-eq))
          (set! (!class-methods klass) tab)
          tab))))))

(def (!class-lookup-method klass method)
  (let (ov (current-compile-class-methods-overlay))
    (cond
     ((and ov (hash-get ov klass))
      => (lambda (tab) (hash-get tab method)))
     ((!class-methods klass)
      => (lambda (tab) (hash-get tab method)))
     (else #f))))

(def (!type-subtype? type-a type-b)
  (and type-a type-b
       (or (eq? type-a type-b)
            (eq? (!type-id type-b) 't)
            (and (!nullable-type? type-a)
                 (not (!nullable-type? type-b))
                 (!type-subtype? (!nullable-type-base type-a) type-b)
                 (!type-subtype? (optimizer-resolve-class 'subtype 'false::t) type-b))
            (and (!nullable-type? type-b)
                 (or (eq? (!type-id type-a) 'false)
                     (!type-subtype?
                      (if (!nullable-type? type-a)
                        (!nullable-type-base type-a)
                        type-a)
                      (!nullable-type-base type-b))))
           (and (!procedure? type-a)
                (eq? (!type-id type-b) 'procedure))
           (and (!class? type-a)
                (!class? type-b)
                (!class-subclass? type-a type-b))
           ;; ugly, need to unify interfaces and classes
           (and (!interface? type-a)
                (eq? (!type-id type-b) 'interface-descriptor::t))
           )))

(def (!class-subclass? klass-a klass-b)
  (or (eq? (!type-id klass-a) (!type-id klass-b))
      (let ((klass-id-b (!type-id klass-b))
            (precedence-list (!class-precedence-list klass-a)))
        (let loop ((rest precedence-list))
          (match rest
            ([klass-name . rest]
             (or (eq? (!type-id (optimizer-resolve-class `(subclass? ,klass-a ,klass-b) klass-name))
                      klass-id-b)
                 (loop rest)))
            (else #f))))))

;; These are concrete primitive representations, not extensible class families.
;; In particular, number, integer, boolean, immediate and sequence are NOT leaves:
;; the system hierarchy itself has multiple inheritance.
(def (!class-primitive-leaf? klass)
  (memq (!type-id klass)
        '(char true false eof void null fixnum bignum ratnum cpxnum
          stflonum haflonum symbol keyword pair vector string
          u8vector s8vector u16vector s16vector u32vector s32vector
          u64vector s64vector f32vector f64vector)))

(def (!class-struct-base klass)
  (if (!class-struct? klass)
    klass
    (let loop ((rest (!class-precedence-list klass)))
      (match rest
        ([name . rest]
         (let (super (optimizer-resolve-class 'struct-base name))
           (if (!class-struct? super) super (loop rest))))
        (else #f)))))

;; Lack of a subtype relationship is not a disjointness proof. An unknown
;; intersection must retain its runtime check, even if no common subclass has
;; been declared in this compilation unit yet.
(def (!type-disjoint? type-a type-b)
  (cond
   ((or (not type-a) (not type-b)
        (!abort? type-a) (!abort? type-b)
        (!nullable-type? type-a) (!nullable-type? type-b)) #f)
   ((or (!type-subtype? type-a type-b) (!type-subtype? type-b type-a)) #f)
   ((!procedure? type-a)
    (!type-disjoint? (optimizer-resolve-class 'disjoint 'procedure::t) type-b))
   ((!procedure? type-b)
    (!type-disjoint? type-a (optimizer-resolve-class 'disjoint 'procedure::t)))
   ((and (!class? type-a) (!class? type-b))
    (cond
     ((or (!class-final? type-a) (!class-final? type-b)
          (!class-primitive-leaf? type-a) (!class-primitive-leaf? type-b)) #t)
     (else
      (let ((base-a (!class-struct-base type-a))
            (base-b (!class-struct-base type-b)))
        ;; C4 requires a single compatible struct tail, including through mixins.
        (and base-a base-b
             (not (!class-subclass? base-a base-b))
             (not (!class-subclass? base-b base-a)))))))
   (else #f)))

(def (!interface-instance? type)
  (and (!class? type)
       (memq 'interface-instance::t (!class-precedence-list type))))

(def (!procedure-origin proc)
  (let* ((p (if (!procedure? proc) proc (: proc !procedure)))
         (sig (&!procedure-signature p)))
    (and sig (&!signature-origin sig))))

;; utilities
(def (optimizer-record-delta! entry)
  (alet (delta (current-compile-optimizer-delta))
    (set-box! delta (cons entry (unbox delta)))))

(def (optimizer-declare-type!/stk sym type local? stk)
  (unless (!type? type)
    (error "bad declaration: expected !type" sym type))
  (verbose "declare-type " sym " " type)
  (let* ((active? (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4)))
         (ov (and (not local?) (if active? (##vector-ref stk 8) (current-compile-optimizer-overlay))))
         (changed? (if active? (##vector-ref stk 9) (current-compile-type-changed?))))
    (if ov
      (let* ((ov-type (&optimizer-overlay-type ov))
             (ov-prev (if (##fx= (&raw-table-count ov-type) 0)
                        #!void
                        (symbolic-table-ref ov-type sym #!void))))
        (if (##eq? ov-prev type)
          ;; Identical object already stored in overlay: skip type-key & table
          ;; write (SATB barrier), while preserving non-local delta recording.
          (optimizer-record-delta! ['type sym type])
          (begin
            (when (and changed? (not (unbox changed?)))
              (let ((prev (cond
                           ((##eq? ov-prev +optimizer-cleared+) #f)
                           ((not (##eq? ov-prev #!void)) ov-prev)
                           (else
                            (sharded-symbolic-get (##vector-ref (&optimizer-overlay-snapshot ov) 0) sym)))))
                (when (and (not (##eq? prev type))
                           (or (not prev)
                               (not (equal? (optimizer-type-key prev)
                                            (optimizer-type-key type)))))
                  (set-box! changed? #t))))
            (symbolic-table-set! ov-type sym type)
            (optimizer-record-delta! ['type sym type]))))
      (let* ((table (if local?
                      (if active? (##vector-ref stk 6) (current-compile-local-type))
                      (optimizer-info-type (current-compile-optimizer-info))))
             (raw? (and (##structure? table)
                        (##eq? (##type-id (##structure-type table)) 'symbol-hash-table::t)))
             (prev (if raw?
                     (if (##fx= (&raw-table-count table) 0)
                       #f
                       (symbolic-table-ref table sym #f))
                     (hash-get table sym))))
        (if (and local? (##eq? prev type))
          ;; Identical local binding type: skip type-key, equal?, and write barrier.
          (void)
          (begin
            (when (and changed? (not (unbox changed?)) (not (##eq? prev type)))
              (when (or (not prev)
                        (not (equal? (optimizer-type-key prev)
                                     (optimizer-type-key type))))
                (set-box! changed? #t)))
            (unless (##eq? prev type)
              (if raw?
                (symbolic-table-set! table sym type)
                (hash-put! table sym type)))
            (unless local?
              (optimizer-record-delta! ['type sym type]))))))))

(def (optimizer-declare-type! sym type (local? #f))
  (optimizer-declare-type!/stk sym type local? (current-compile-context-stack)))

(def (optimizer-declare-class! sym type)
  (unless (!class? type)
    (error "bad declaration: expected !class" sym type))
  (let ((ov (compile-optimizer-overlay-ref)))
    (verbose "declare-class " sym " " (struct->list type))
    (if ov
      (begin
        (symbolic-table-set! (&optimizer-overlay-classes ov) sym type)
        (hash-put! (&optimizer-overlay-class-names ov) type sym)
        (let ((idx (optimizer-prim-class-index sym))
              (pc (&optimizer-overlay-prim-classes ov)))
          (when (and idx pc)
            (##vector-set! pc idx type)))
        (optimizer-record-delta! ['class sym type]))
      (let (table (optimizer-info-classes (current-compile-optimizer-info)))
        (hash-put! table sym type)
        (hash-put! table type sym)
        (optimizer-record-delta! ['class sym type])))))

(def (optimizer-declare-builtin-class! sym type)
  (unless (!class? type)
    (error "bad declaration: expected !class" sym type))
  (let ((ov (compile-optimizer-overlay-ref)))
    (if ov
      (unless (optimizer-lookup-class sym)
        (verbose "declare-builtin-class " sym " " (struct->list type))
        (symbolic-table-set! (&optimizer-overlay-classes ov) sym type)
        (hash-put! (&optimizer-overlay-class-names ov) type sym)
        (let ((idx (optimizer-prim-class-index sym))
              (pc (&optimizer-overlay-prim-classes ov)))
          (when (and idx pc)
            (##vector-set! pc idx type)))
        (optimizer-record-delta! ['builtin-class sym type]))
      (let (table (optimizer-info-classes (current-compile-optimizer-info)))
        (unless (hash-get table sym)
          (verbose "declare-builtin-class " sym " " (struct->list type))
          (hash-put! table sym type)
          (hash-put! table type sym)
          (optimizer-record-delta! ['builtin-class sym type]))))))

(def (optimizer-clear-type! sym)
  (verbose "clear-type " sym)
  (compile-symtab-remove! (compile-local-type-ref) sym)
  (let (ov (compile-optimizer-overlay-ref))
    (if ov
      (symbolic-table-set! (&optimizer-overlay-type ov) sym +optimizer-cleared+)
      (hash-remove! (optimizer-info-type (current-compile-optimizer-info)) sym)))
  (optimizer-record-delta! ['clear-type sym]))

(def (optimizer-declare-method! type-t method sym (rebind? #f))
  (let (ov (compile-optimizer-overlay-ref))
    (if ov
      (symbolic-table-set! (&optimizer-overlay-methods ov) sym #t)
      (hash-put! (optimizer-info-methods (current-compile-optimizer-info)) sym #t)))
  (let (klass (optimizer-lookup-class type-t))
    (if klass
      (let (vtab (!class-method-table klass))
        (cond
         ((hash-get vtab method) =>
          (lambda (existing)
            (cond
             (rebind?
              (verbose "declare-method: rebind existing method" type-t " " method)
              (hash-put! vtab method sym)
              (optimizer-record-delta! ['method type-t method sym rebind?]))
             ((eq? existing sym)
              (optimizer-record-delta! ['method-flag sym]))
             (else
              (raise-compile-error
               "declare-method: duplicate method declaration"
               `(bind-method! ,type-t ,method ,sym) method)))))
         (else
          (verbose "declare-method " type-t " " method " => " sym)
          (hash-put! vtab method sym)
          (optimizer-record-delta! ['method type-t method sym rebind?]))))
      (begin
        (optimizer-record-delta! ['method-flag sym])
        (verbose "declare-method: unknown class"  type-t)))))

(def (optimizer-overlay-refresh-snapshot! ov)
  (let ((latest (unbox +shared-optimizer-snapshot-box+)))
    (and (vector? latest)
         (not (eq? (optimizer-overlay-snapshot ov) latest))
         (begin
           (optimizer-overlay-set-snapshot! ov latest)
           #t))))

(def (optimizer-lookup-type/stk sym stk)
  (let* ((active? (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4)))
         (pt (if active? (##vector-ref stk 3) (compile-path-type-ref)))
         (ht (if active? (##vector-ref stk 6) (current-compile-local-type))))
    (or (and (pair? pt) (agetq sym pt))
        (and ht
             (if (and (##structure? ht)
                      (##eq? (##type-id (##structure-type ht)) 'symbol-hash-table::t))
               (symbolic-table-ref/inline ht sym #f)
               (hash-get ht sym)))
        (let ((ov (if active? (##vector-ref stk 8) (current-compile-optimizer-overlay))))
          (if ov
            (or (optimizer-overlay-lookup-type ov sym)
                (and (optimizer-overlay-refresh-snapshot! ov)
                     (optimizer-overlay-lookup-type ov sym))
                (and (optimizer-overlay-demand-load-sym! ov sym)
                     (optimizer-overlay-lookup-type ov sym)))
            (let (info (current-compile-optimizer-info))
              (or (hash-get (optimizer-info-type info) sym)
                  (let (snap (unbox +shared-optimizer-snapshot-box+))
                    (and (eq? info (unbox +shared-optimizer-info-box+))
                         (vector? snap)
                         (sharded-symbolic-get (##vector-ref snap 0) sym))))))))))

(def (optimizer-lookup-type sym)
  (optimizer-lookup-type/stk sym (current-compile-context-stack)))

(def (optimizer-resolve-type/stk sym stk)
  (let lp ((cur sym) (seen '()))
    (if (memq cur seen)
      #f
      (alet (type (optimizer-lookup-type/stk cur stk))
        (if (!alias? type)
          (lp (!type-id type) (cons cur seen))
          type)))))

(def (optimizer-resolve-type sym)
  (optimizer-resolve-type/stk sym (current-compile-context-stack)))

(def (optimizer-lookup-class/stk sym stk)
  (let ((ov (if (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4))
              (##vector-ref stk 8)
              (current-compile-optimizer-overlay))))
    (if ov
      (or (optimizer-overlay-lookup-class ov sym)
          (and (optimizer-overlay-refresh-snapshot! ov)
               (optimizer-overlay-lookup-class ov sym))
          (and (optimizer-overlay-demand-load-sym! ov sym)
               (optimizer-overlay-lookup-class ov sym)))
      (let (info (current-compile-optimizer-info))
        (or (hash-get (optimizer-info-classes info) sym)
            (let (snap (unbox +shared-optimizer-snapshot-box+))
              (and (eq? info (unbox +shared-optimizer-info-box+))
                   (vector? snap)
                   (sharded-symbolic-get (##vector-ref snap 1) sym))))))))

(def (optimizer-lookup-class sym)
  (optimizer-lookup-class/stk sym (current-compile-context-stack)))

(def (optimizer-resolve-class/stk where sym stk) => !class
  (let ((c (optimizer-lookup-class/stk sym stk)))
    (cond
     ((!class? c) c)
     (c (: c !class))
     (else
      (abort! (raise-compile-error "unknown class" where sym))))))

(def (optimizer-resolve-class where sym) => !class
  (optimizer-resolve-class/stk where sym (current-compile-context-stack)))

(def (optimizer-lookup-class-name/stk klass stk)
  (let ((ov (if (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4))
              (##vector-ref stk 8)
              (current-compile-optimizer-overlay))))
    (if ov
      (or (hash-get (&optimizer-overlay-class-names ov) klass)
          (sharded-get (##vector-ref (&optimizer-overlay-snapshot ov) 3) klass))
      (let (info (current-compile-optimizer-info))
        (or (hash-get (optimizer-info-classes info) klass)
            (let (snap (unbox +shared-optimizer-snapshot-box+))
              (and (eq? info (unbox +shared-optimizer-info-box+))
                   (vector? snap)
                   (sharded-get (##vector-ref snap 3) klass))))))))

(def (optimizer-lookup-class-name klass)
  (optimizer-lookup-class-name/stk klass (current-compile-context-stack)))

;; Type expressions are deliberately separate from class descriptor names.
(def (optimizer-resolve-type-expression/stk where expr stk)
  (cond
   ((not expr) #f)
   ((##symbol? expr)
    (optimizer-resolve-class/stk where expr stk))
   ((and (##pair? expr)
         (##eq? (##car expr) 'nullable)
         (##pair? (##cdr expr))
         (##null? (##cddr expr)))
    (nullable-type (optimizer-resolve-type-expression/stk where (##cadr expr) stk)))
   (else
    (optimizer-resolve-class/stk where expr stk))))

(def (optimizer-resolve-type-expression where expr)
  (optimizer-resolve-type-expression/stk where expr (current-compile-context-stack)))

(def (optimizer-type-expression/stk type stk)
  (cond
   ((!nullable-type? type)
    (alet (base (optimizer-type-expression/stk (!nullable-type-base type) stk))
      ['nullable base]))
   ((!procedure? type) 'procedure::t)
   (else (optimizer-lookup-class-name/stk type stk))))

(def (optimizer-type-expression type)
  (optimizer-type-expression/stk type (current-compile-context-stack)))

(def (type-expression->datum stx)
  (ast-case stx ()
    ((head base)
     (eq? (stx-e #'head) 'nullable)
     ['nullable (type-expression->datum #'base)])
    (_ (identifier-symbol stx))))

;; A compound rest type is one type expression, not two positional entries.
(def (map-type-expressions proc types)
  (ast-case types ()
    ((head base)
     (eq? (stx-e #'head) 'nullable)
     (proc types))
    ((head . tail)
     (cons (proc #'head) (map-type-expressions proc #'tail)))
    (() [])
    (_ (proc types))))

(def (optimizer-lookup-method type-t method)
  (!class-lookup-method (optimizer-resolve-class 'lookup-method type-t) method))

(def (optimizer-top-level-method? sym)
  (and (##symbol? sym)
       (let (ov (compile-optimizer-overlay-ref))
         (if ov
           (or (let ((ov-m (&optimizer-overlay-methods ov)))
                 (and (##fx> (&raw-table-count ov-m) 0)
                      (symbolic-table-ref ov-m sym #f)))
               (sharded-symbolic-get (##vector-ref (&optimizer-overlay-snapshot ov) 2) sym))
           (let (info (current-compile-optimizer-info))
             (or (hash-get (optimizer-info-methods info) sym)
                 (let (snap (unbox +shared-optimizer-snapshot-box+))
                   (and (eq? info (unbox +shared-optimizer-info-box+))
                        (vector? snap)
                        (sharded-symbolic-get (##vector-ref snap 2) sym)))))))))

(def (optimizer-type-key t)
  (let loop ((t t) (seen []))
    (cond
     ((and t (memq t seen)) #f)
     ((symbol? t)
      (loop (optimizer-lookup-type t) (cons t seen)))
     ((!lambda? t)
      (using (t :- !lambda)
        (if t.dispatch
          (loop t.dispatch (cons t seen))
          (cons 'procedure (and t.signature t.signature.return)))))
     ((!kw-lambda? t)
      (using (t :- !kw-lambda)
        (loop t.dispatch (cons t seen))))
     ((!kw-lambda-primary? t)
      (using (t :- !kw-lambda-primary)
        (loop t.main (cons t seen))))
     ((!procedure? t)
      (cons 'procedure
            (using (t :- !procedure)
              (and t.signature t.signature.return))))
     ((!nullable-type? t)
      (optimizer-type-expression t))
     ((!type? t)
      (!type-id t))
     (else #f))))

(def (optimizer-current-types)
  (let* ((ov (compile-optimizer-overlay-ref))
         (ht2 (current-compile-local-type))
         (merged (make-hash-table-eq)))
    (if ov
      (let (shards (vector-ref (&optimizer-overlay-snapshot ov) 0))
        (let lp ((i 0))
          (when (fx< i +optimizer-shard-count+)
            (raw-table-for-each (vector-ref shards i)
                                (lambda (k v) (hash-put! merged k v)))
            (lp (fx1+ i))))
        (raw-table-for-each
         (&optimizer-overlay-type ov)
         (lambda (k v)
           (if (eq? v +optimizer-cleared+)
             (hash-remove! merged k)
             (hash-put! merged k v)))))
      (alet (ht1 (optimizer-info-type (current-compile-optimizer-info)))
        (hash-for-each (lambda (k v) (hash-put! merged k v)) ht1)))
    (when ht2
      (hash-for-each (lambda (k v) (hash-put! merged k v)) ht2))
    (let (result (hash->list merged))
      (for-each (lambda (p)
                  (set-cdr! p (optimizer-type-key (cdr p))))
                result)
      (list-sort (lambda (a b)
                   (string<? (symbol->string (car a))
                             (symbol->string (car b))))
                 result))))
