;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil MOP
prelude: "../core"
package: gerbil/runtime
namespace: #f

(export #t)
(import "gambit" "util" "table" "c3")

;; Gambit structure rtd [runtime type descriptor]
;;  (define-type type
;;    (id      unprintable: equality-test:)
;;    (name    unprintable: equality-skip:)
;;    (flags   unprintable: equality-skip:)
;;    (super   unprintable: equality-skip:)
;;    (fields  unprintable: equality-skip:))
;;
;; Gerbil rtd on Gambit, extending the above (index, accessor, type)
;;  0  ##structure-type            : (Exactly ##type-type)
;;  1  ##type-id                   : Symbol ; sometimes uninterned
;;  2  ##type-name                 : Symbol
;;  3  ##type-flags                : Fixnum
;;  4  ##type-super                : Maybe StructTypeDescriptor
;;  5  ##type-fields               : (Vector [Symbol Fixnum default-value] ...) name flags default
;;  6  class-type-precedence-list  : (List TypeDescriptor) ; doesn't contain the class itself
;;  7  class-type-slot-vector      : (Vector Symbol) ; first is always __class
;;  8  class-type-slot-table       : (Table (Or Symbol Keyword) -> Fixnum)
;;  9  class-type-properties       : AList ; NB: not PList, despite the name "properties"
;; 10  class-type-constructor      : Maybe Symbol
;; 11  class-type-methods          : Maybe (Table Symbol => procedure)
;; 12  class-type-specializer      ; Maybe (Table Symbol -> procedure) specialized class procedure
;; 13  class-type-interface        ; Maybe PrototypeTable interface prototypes
;; 14  class-type-initializer      : Maybe Procedure ; cached constructor implementation

;; The ##type-fields contains 3 entries by Gambit structure field, field name, flags and default value
;;
;; Standard "properties" keys:
;; direct-slots:   (List Symbol)            list of direct slots in order, for inheritance
;; direct-supers:  (List TypeDescriptor)    list of direct supers in order, for introspection only
;; struct:         Bool                     is this a struct? i.e. only single inheritance for structs
;; final:          Bool                     is this class final? i.e. no subclasses allowed
;; equal:          (Or Bool (List Symbol))  all new slots will be compared during objects equal?
;; print:          (Or Bool (List Symbol))  all new slots will be printed when printing an object
;; transparent:    Bool                     is this class transparent? i.e. equal and print all slots
;; acyclic:        Bool                     is this class acyclic? i.e. can a serializer treat it as containing no cycles?

;; These type flags are defined by Gambit itself
(def type-flag-opaque 1) ;; if opaque, instances are only equal? if eq?
(def type-flag-extensible 2) ;; if 0, no type extension by Gambit
(def type-flag-macros 4) ;; if 1, Gambit generates macros for accessors -- irrelevant for Gerbil
(def type-flag-concrete 8) ;; aka constructor -- permits direct instances
(def type-flag-id 16) ;; if set we can compare by ##type-id and not just by eq? -- always set for Gerbl
;; These class type flags are Gerbil extensions
(def class-type-flag-struct 1024) ;; precedence-list always tail of subclass's precedence-list
(def class-type-flag-sealed 2048) ;; no new changes, subclasses or method definitions (implies final)
(def class-type-flag-metaclass 4096) ;; it is a class of classes, supporting the metaclass protocol
(def class-type-flag-system 8192) ;; it is a system class, non instantiable
(def class-type-flag-acyclic 16384) ;; instances are guaranteed to be acyclic

;; the root class
(def t::t
  (begin-annotation (@mop.system t ())
    (let ((flags (##fxior type-flag-extensible type-flag-id class-type-flag-system))
          (properties '((direct-slots:) (system: . #t)))
          (slot-table (make-symbolic-table #f 0)))
      (##structure
       #f                               ; type: class::t, set below
       't                               ; type-id
       't                               ; type-name
       flags                            ; type-flags
       #f                               ; type-super
       '#()                             ; type-fields
       []                               ; class-type-precedence-list
       '#(#f)                           ; class-type-slot-vector
       slot-table                       ; class-type-slot-table
       properties                       ; class-type-properties
       #f                               ; class-type-constructor
       #f                               ; class-type-methods
       #f                               ; class-type-specializer
       #f                               ; class-type-interface
       #f                               ; class-type-initializer
       ))))

;; the class metaclass
(def class::t
    (begin-annotation
        (@mop.class class               ; type-id
                    (t::t)              ; super
                    (id name flags super fields
                        precedence-list slot-vector slot-table
                        properties constructor methods
                        specializer interface initializer) ; slots
                    #f                  ; constructor method
                    #t                  ; struct?
                    #f                  ; final?
                    #f)                 ; metaclass
      (let* ((slots
              '(id name flags super fields
                   precedence-list slot-vector slot-table properties constructor methods
                   specializer interface initializer))
             (slot-vector
              (list->vector (cons #f slots)))
             (slot-table
              (let (slot-table (make-symbolic-table #f 0))
                (for-each
                  (lambda (slot field)
                    (symbolic-table-set! slot-table slot field)
                    (symbolic-table-set! slot-table (symbol->keyword slot) field))
                  slots
                  (iota (length slots) 1))
                slot-table))
             (flags
              (##fxior type-flag-extensible type-flag-concrete type-flag-id
                       class-type-flag-struct))
             (fields ;; exclude those from ##type-type because this is for Gambit type use
              ;; the field-flags of 5 mean "(1) not-printable, (4) not-equalable",
              ;; the drop of 5 is the number of type-type slots
              (list->vector (apply append (map (cut list <> 5 #f) (drop slots 5)))))
             (properties
              `((direct-slots: ,@slots) ;; include those from ##type-type because it's not a class
                (struct: . #t)))
             (t (##structure
                 #f                  ; type: self reference, set below
                 'class              ; type-id
                 'class              ; type-name
                 flags               ; type-flags
                 ##type-type         ; type-super
                 fields              ; type-fields
                 [t::t]              ; class-type-precedence-list
                 slot-vector         ; class-type-slot-vector
                 slot-table          ; class-type-slot-table
                 properties          ; class-type-properties
                 #f                  ; class-type-constructor
                 #f                  ; class-type-methods
                 #f                  ; class-type-specializer
                 #f                  ; class-type-interface
                 #f                  ; class-type-initializer
                 )))
        (##structure-type-set! t t)  ; self reference
        t)))

;; class::t mixes in t::t as all classes except itself
(##structure-type-set! t::t class::t)

;; standard objects
(def object::t
  (begin-annotation (@mop.system object (t::t))
    (let ((flags (##fxior type-flag-extensible type-flag-id class-type-flag-system))
          (properties '((direct-slots:) (system: . #t)))
          (slot-table (make-symbolic-table #f 0)))
      (##structure
       class::t                         ; type
       'object                          ; type-id
       'object                          ; type-name
       flags                            ; type-flags
       #f                               ; type-super
       '#()                             ; type-fields
       [t::t]                           ; class-type-precedence-list
       '#(#f)                           ; class-type-slot-vector
       slot-table                       ; class-type-slot-table
       properties                       ; class-type-properties
       #f                               ; class-type-constructor
       #f                               ; class-type-methods
       #f                               ; class-type-specializer
       #f                               ; class-type-interface
       #f                               ; class-type-initializer
       ))))

(def (class-type (klass : :class))
  => (:- :class)
  (##structure-type klass))

(def class-type?
  (begin-annotation (@mop.predicate class::t)
    (lambda (obj)
      (##structure-instance-of? obj 'class))))

(def (class-type=? (x : :class) (y : :class)) => :boolean
  (eq? (class-type-id x) (class-type-id y)))

(defrules fxflag-set? ()
  ((_ value flag)
   (or (identifier? #'flag) (stx-fixnum? #'flag))
   (##fx= (##fxand value flag) flag))
  ((_ value flag) (let (flag flag) (##fx= (##fxand value flag) flag))))
(defrules fxflag-unset? ()
  ((_ value flag)
   (or (identifier? #'flag) (stx-fixnum? #'flag))
   (##fx= (##fxand value flag) 0))
  ((_ value flag) (let (flag flag) (##fx= (##fxand value flag) 0))))

(def (type-opaque? (type :~ ##type? :- :t)) => :boolean
  (fxflag-set? (##type-flags type) type-flag-opaque))
(def (class-type-opaque? (klass : :class)) => :boolean
  (fxflag-set? (##type-flags klass) type-flag-opaque))
(def (type-extensible? (type :~ ##type? :- :t)) => :boolean
  (fxflag-set? (##type-flags type) type-flag-extensible))
(def (class-type-final? (type : :class)) => :boolean
  (fxflag-unset? (##type-flags type) type-flag-extensible))
(definline (class-type-abstract? (klass : :class)) => :boolean
  (fxflag-unset? (##type-flags klass) type-flag-concrete))
(def (class-type-struct? (klass : :class)) => :boolean
  (fxflag-set? (##type-flags klass) class-type-flag-struct))
(def (class-type-sealed? (klass : :class)) => :boolean
  (fxflag-set? (##type-flags klass) class-type-flag-sealed))
(def (class-type-metaclass? (klass : :class)) => :boolean
  (fxflag-set? (##type-flags klass) class-type-flag-metaclass))
(def (class-type-system? (klass : :class)) => :boolean
  (fxflag-set? (##type-flags klass) class-type-flag-system))
(def (class-type-acyclic? (klass : :class)) => :boolean
  (fxflag-set? (##type-flags klass) class-type-flag-acyclic))

;; Compute the flags and field-info and create a class type
(def (make-class-type-descriptor type-id type-name type-super
                                 precedence-list slot-vector properties
                                 constructor slot-table methods)
  => :class
  ;; compute a table of slots with print: or equal: or transparent: flag
  ;; ht: table to which to add according slots
  ;; key: either print: or equal: (both implied by transparent:)
  (def (make-props! key transparent?)
    (def ht (make-symbolic-table #f 0))
    (def (put-slots! ht slots)
      (for-each (cut symbolic-table-set! ht <> #t) slots))
    ;; #t means "all new slots of the current type" (i.e. equal: #t or print: #t)
    (def (put-all-new-slots! ht)
      (let (first (if (class-type? type-super)
                    (##vector-length (class-type-slot-vector type-super))
                    1))
        (let lp ((i first :- :fixnum))
          (when (< i (##vector-length slot-vector))
            (symbolic-table-set! ht (##vector-ref slot-vector i) #t)
            (lp (+ i 1))))))
    (def (put-alist! ht key alist)
      (cond ((agetq key alist transparent?) =>
             (lambda (v)
               (if (eq? v #t)
                 (put-all-new-slots! ht)
                 (put-slots! ht v))))))
    (put-alist! ht key properties)
    (for-each (lambda (mixin)
                (let (alist (class-type-properties mixin))
                  (if (eq? #t (agetq key alist transparent?))
                    (put-slots! ht (class-type-slot-list mixin))
                    (put-alist! ht key alist))))
              precedence-list)
    ht)

  (def (all-slots-property? key transparent?)
    (let (entry (assq key properties))
      (if entry (eq? (cdr entry) #t) transparent?)))

  (let* ((transparent?
	  (agetq transparent: properties
                 (if type-super
                   (not (type-opaque? type-super))
                   #t)))
         (all-slots-printable?
          (all-slots-property? print: transparent?))
         (printable
          (and (not all-slots-printable?) (make-props! print: transparent?)))
         (all-slots-equalable?
          (all-slots-property? equal: transparent?))
         (equalable
	  (and (not all-slots-equalable?) (make-props! equal: transparent?)))
         (first-new-field
          (if (class-type? type-super)
            (##vector-length (class-type-slot-vector type-super))
            1))
         (field-info-length (##fx* 3 (##fx- (##vector-length slot-vector) first-new-field)))
         (field-info (make-vector field-info-length #f))
         (_
          (let loop ((i first-new-field :- :fixnum)
                     (j 0 :- :fixnum))
            (when (< j field-info-length)
              (let* ((slot (##vector-ref slot-vector i))
                     (flags
                      (fxior (if (or all-slots-printable? (symbolic-table-ref printable slot #f)) 0 1)
                             (if (or all-slots-equalable? (symbolic-table-ref equalable slot #f)) 0 4))))
                (vector-set! field-info j slot)
                (vector-set! field-info (+ j 1) flags)
                (loop (+ i 1) (+ j 3))))))
         (struct? (agetq struct: properties))
         (final? (agetq final: properties))
         (metaclass
          (alet (metaclass (agetq metaclass: properties))
            (unless (class-type? metaclass)
              (error "metaclass is not a class type" class: type-id metaclass: metaclass))
            metaclass))
         (system? (agetq system: properties))
         ;; opaque? iff this level itself opts for eq? (equal: #f, or transparent: #f
         ;; when equal: isn't separately given), OR any direct parent is opaque.
         ;; eq?, once required, subsumes every per-slot test, so opacity is sticky:
         ;; it propagates via `or` down the whole descendant chain and cannot be
         ;; lifted by a later equal:/transparent: -- direct parents suffice (not the
         ;; full precedence-list) since each parent's own opaque? already transitively
         ;; reflects its own ancestry.
         ;; This allows Gambit to optimize equal? into eq?
         ;; TODO: direct-supers reaches this function only by way of the
         ;; direct-supers: entry that make-class-type happens to stuff into
         ;; `properties` for an unrelated reason (subclass tracking); it should
         ;; be its own explicit parameter to make-class-type-descriptor instead
         ;; of an incidental, easy-to-miss alist key.
         (opaque?
          (or (let (eq-entry (assq equal: properties))
                (if eq-entry
                  (not (cdr eq-entry))
                  (let (tr-entry (assq transparent: properties))
                    (and tr-entry (not (cdr tr-entry))))))
              (ormap type-opaque? (agetq direct-supers: properties []))))
         (acyclic? (agetq acyclic: properties))
         (type-flags
          (##fxior type-flag-id (if (or system? (agetq abstract: properties)) 0 type-flag-concrete)
                   (if final? 0 type-flag-extensible)
                   (if opaque? type-flag-opaque 0)
                   (if struct? class-type-flag-struct 0)
                   (if metaclass class-type-flag-metaclass 0)
                   (if system? class-type-flag-system 0)
                   (if acyclic? class-type-flag-acyclic 0)))
         (precedence-list
          (cond
           ((memq t::t precedence-list)
            => (lambda (tail)
                 (if (null? (cdr tail))
                   precedence-list
                   (error "BUG: t::t is not last in the precedence list" precedence-list: precedence-list))))
           (else (append precedence-list [t::t]))))
         (klass
          (if metaclass
            ;; check this
            (: (make-instance metaclass
                              type-id type-name type-flags type-super field-info
                              precedence-list slot-vector slot-table properties constructor methods
                              #f #f #f)
	       runtime: :class)
            ;; this we know is a class
	    (:- (##structure class::t
			     ;; gambit type fields
			     type-id type-name type-flags type-super field-info
			     ;; gerbil class fields
			     precedence-list slot-vector slot-table properties constructor methods
			     ;; specializer, interface and initializer
			     #f #f #f)
	        :class))))
    (for-each (lambda (super) (__register-subclass! super klass))
              (agetq direct-supers: properties []))
    klass))

(def (__register-subclass! parent klass)
  (__do-inline-lock! __class-type-properties-lock
    (let (props (&class-type-properties parent))
      (cond
       ((assq subclasses: props)
        => (lambda (entry) (set-cdr! entry (cons klass (cdr entry)))))
       (else
        (set! (&class-type-properties parent) (cons [subclasses: klass] props)))))))

;;; class type utilities
(defsyntax (defrefset stx)
  (syntax-case stx ()
    ((_ (slot field))
     (with-syntax* ((klass::t (core-quote-syntax 'class::t))
                    (ref (stx-identifier #'slot "class-type-" #'slot))
                    (&ref (stx-identifier #'slot "&" #'ref))
                    (setq (stx-identifier #'slot #'ref "-set!"))
                    (&setq (stx-identifier #'slot "&" #'setq)))
       #'(begin
           (def ref
             (begin-annotation (@mop.accessor klass::t slot #t)
               (lambda (klass)
                 (##structure-ref klass field class::t 'slot))))
           (def &ref
             (begin-annotation (@mop.accessor klass::t slot #f)
               (lambda (klass)
                 (##unchecked-structure-ref klass field class::t 'slot))))
           (def setq
             (begin-annotation (@mop.mutator klass::t slot #t)
               (lambda (klass val)
                 (##structure-set! klass val field class::t 'slot))))
           (def &setq
             (begin-annotation (@mop.mutator klass::t slot #f)
               (lambda (klass val)
                 (##unchecked-structure-set! klass val field class::t 'slot)))))))))

(defrules defrefset* ()
  ((_ (slot field) ...)
   (begin (defrefset (slot field)) ...)))

(defrefset*
  (id              1)
  (name            2)
  (flags           3)
  (super           4)
  (fields          5)
  (precedence-list 6)
  (slot-vector     7)
  (slot-table      8)
  (properties      9)
  (constructor    10)
  (methods        11)
  (specializer    12)
  (interface      13)
  (initializer    14))

(def (type-field-list type)
  => (:- (List :symbol))
  ;; Each Gambit field triple starts with its symbolic name.
  (def (fields->list (fields :- :vector))
    (let (fields-len (vector-length fields))
      (let loop ((i 0 :- :fixnum) (r []))
        (if (< i fields-len)
          (loop (+ i 3)
                (cons (vector-ref fields i) r))
          (reverse! r)))))
  (let loop ((type type))
    (cond
     ((##type? type)
      (cond
       ((eq? type ##type-type)
        [])
       ((##type-super type)
        => (lambda (super)
             (append (loop super) (fields->list (##type-fields type)))))
       (else
        (fields->list (##type-fields type)))))
     (else []))))

(def (class-type-field-list (klass : :class))
  => (:- (List :symbol))
  (def (get-fields! klass type)
    (let (fields (type-field-list type))
      (set! (class-type-properties klass)
        (cons (cons fields: fields)
              (class-type-properties klass)))
      fields))
  (let (props (class-type-properties klass))
    (cond
     ((agetq fields: props))
     ((agetq system-type: props)
      => (cut get-fields! klass <>))
     (else
      (get-fields! klass klass)))))

(def (class-type-slot-list (klass : :class))
  => (:- (List :symbol))
  (vector->list (class-type-slot-vector klass) 1))
(def (class-type-field-count (klass : :class))
  (##fx- (##vector-length (class-type-slot-vector klass)) 1))
(def (class-type-seal! (klass : :class)) => :void
  (__do-inline-lock! __class-type-properties-lock
    (begin
      (##unchecked-structure-set! klass (##fxior class-type-flag-sealed (##type-flags klass))
                                  3 class::t class-type-seal!)
      ;; Sealed dispatch may select a specialized implementation.
      (&class-type-initializer-set! klass #f)))
  (void))

;; TODO this should be per class lock; ok for now, but not SMP scalable
(def __class-type-properties-lock (__make-inline-lock))

(def (class-type-properties-put! (klass : :class) (key : :keyword) val)
  (__do-inline-lock! __class-type-properties-lock
    (let (props (&class-type-properties klass))
      (unless (assq key props)
	(set! (&class-type-properties klass)
	  (cons (cons key val) props))))))

;; extract an alist of (symbol . index) for the printable slots of a class descriptor,
;; sorted by increasing index.
(def (class-type-printable-slots (klass : :class))
  => (:- (AList :symbol :fixnum))
  (def (get-field-vector type)
    (let loop ((type type))
      (let (fields (##type-fields type))
        (cond
         ((##type-super type)
          => (lambda (super)
               (let (super-fields (loop super))
                 (vector-append super-fields fields))))
         (else fields)))))

  (def (get-printable-slot-alist type)
    (let* ((fields (get-field-vector type))
           (count  (vector-length fields)))
      (let loop ((i 0 :- :fixnum)
                 (offset 1 :- :fixnum)
                 (r []))
        (if (< i count)
          (let ((slot-name  (vector-ref fields i))
                (slot-flags (vector-ref fields (+ i 1)))
                (next-i     (+ i 3) :- :fixnum))
            (if (= (fxand slot-flags 1) 0) ;; printable flag
              (loop next-i
                    (+ offset 1)
                    (cons (cons slot-name offset) r))
              (loop next-i
                    (+ offset 1)
                    r)))
          (reverse! r)))))

  (def (get-printable-slots! klass type)
    (let (printable (get-printable-slot-alist type))
      (class-type-properties-put! klass printable-slots: printable)
      printable))

  (let (props (class-type-properties klass))
    (cond
     ((agetq printable-slots: props))
     ((agetq system-type: props)
      => (cut get-printable-slots! klass <>))
     (else
      (get-printable-slots! klass klass)))))

;; Is maybe-sub-struct a subclass of maybe-super-struct?
; : (OrFalse TypeDescriptor) (OrFalse TypeDescriptor) -> Bool
(def (substruct? (maybe-sub-struct : :class) (maybe-super-struct : :class))
  => :boolean
  (let (maybe-super-struct-id (##type-id maybe-super-struct))
    (let lp ((super-struct maybe-sub-struct)) => :boolean
      (cond
       ((not super-struct)
        #f)
       ((eq? maybe-super-struct-id (##type-id super-struct))
        #t)
       (else
        (lp (##type-super super-struct)))))))

;; Which is the most specific struct class if any that klass is or inherits from?
;; : TypeDescriptor -> (OrFalse StructTypeDescriptor)
(def (base-struct/1 klass)
  (cond
   ((class-type? klass)
    (if (class-type-struct? klass)
      klass
      (##type-super klass)))
   ((not klass) #f)
   (else (error "not a class or false" klass))))

;; Which is the most specific struct class if any that both klass1 and klass2 are or inherit from?
;; : TypeDescriptor TypeDescriptor -> (OrFalse StructTypeDescriptor)
(def (base-struct/2 klass1 klass2)
  (let ((s1 (base-struct/1 klass1))
        (s2 (base-struct/1 klass2)))
    (cond
     ((or (not s1) (and s2 (substruct? s1 s2))) s2)
     ((or (not s2) (and s1 (substruct? s2 s1))) s1)
     (else (error "bad mixin: incompatible struct bases" klass1 klass2 s1 s2)))))

;; Which is the most specific struct class if any that all argument classes are or inherit from?
;; : TypeDescriptor ... -> (OrFalse StructTypeDescriptor)
(def (base-struct/list all-supers)
  (match all-supers
    ([] #f)
    ([x] (base-struct/1 x))
    ([x y] (base-struct/2 x y))
    ([x y ...] (foldr base-struct/2 x y))))

(def (base-struct . all-supers)
  (base-struct/list all-supers))

;; Find the constructor method name for the TypeDescriptor
;; : (List TypeDescriptor) -> Symbol
(def (find-super-constructor super)
  (let lp ((rest super) (constructor #f))
    (match rest
      ([hd . rest]
       (cond
        ((&class-type-constructor hd)
         => (lambda (xconstructor)
              (if (or (not constructor) (eq? constructor xconstructor))
                (lp rest xconstructor)
                (error "conflicting implicit constructors" constructor xconstructor))))
        (else (lp rest constructor))))
      (else constructor))))

;; Given a struct super class (or false if none),
;; a list of super-classes (not including the class being created), and
;; a list of direct slots from the class being created,
;; return the slot-vector vector of slots (with #f in position 0) and the slot-table.
;; a table mapping symbol and keyword names to offset, and
;; : (OrFalse StructTypeDescriptor) (List TypeDescriptor) (List Symbol) \
;;   -> (Vector Symbol) (Table (Or Symbol Keyword) -> Fixnum)
(def (compute-class-slots class-precedence-list direct-slots)
  (c4-compute-class-slots class-precedence-list direct-slots
    (lambda (mixin)
      (agetq direct-slots: (&class-type-properties mixin) []))
    (lambda (slot-list slot-table)
      (values (list->vector slot-list) slot-table))))

;;; ClassTypeDescriptor
;; : Symbol Symbol (List TypeDescriptor) (List Symbol) Alist Constructor -> ClassTypeDescriptor
(def (make-class-type (id            : :symbol)
                      (name          : :symbol)
                      (direct-supers : (List :class))
                      (direct-slots  : (List :symbol))
                      (properties    : (AList :t :t))
                      (constructor   :~ (? (or not symbol?)) :- :symbol))
  => :class
  (cond
   ((find (? (not class-type?)) direct-supers)
    => (cut error "Illegal super class; not a class descriptor" <>))
   ((find __class-type-final? direct-supers)
    => (cut error "Cannot extend final class" <>)))

  (let* (((values precedence-list struct-super)
          (compute-precedence-list direct-supers))
         ((values slot-vector slot-table)
          (compute-class-slots precedence-list direct-slots))
         (properties
          [[direct-slots: . direct-slots]
           [direct-supers: . direct-supers]
           properties ...])
         (constructor* (or constructor (find-super-constructor direct-supers)))
         (precedence-list
          (if (or (agetq system: properties)
                  (memq object::t precedence-list))
            precedence-list
            (let loop ((tail precedence-list) (head []))
              (match tail
                ([hd . rest]
                 (if (eq? hd t::t)
                   (foldl cons (cons object::t tail) head)
                   (loop rest (cons hd head))))
                (else
                 (foldl cons [object::t t::t] head)))))))
    (make-class-type-descriptor id name struct-super
                                precedence-list slot-vector properties
                                constructor* slot-table #f)))

(def (class-precedence-list (klass : :class))
  => (:- (List :class))
  (cons klass (&class-type-precedence-list klass)))

;; class precedence list, excluding current class; super struct if any
;; (List TypeDescriptor) -> (List TypeDescriptor) (OrFalse TypeDescriptor)
(def (compute-precedence-list direct-supers)
  (c4-linearize [] direct-supers
                get-precedence-list: class-precedence-list
                struct: class-type-struct?
                eq: eq?
                get-name: ##type-name))

(def (make-class-predicate (klass : :class)) => :procedure
  (let (tid (##type-id klass))
    (cond
     ((class-type-final? klass) (cut ##structure-direct-instance-of? <> tid))
     ((class-type-struct? klass) (cut ##structure-instance-of? <> tid))
     (else (cut class-instance? klass <>)))))

;; Given a klass descriptor, a slot name (symbol), and three accessor-makers
;; for the respective cases of (a) the descriptor being a struct or final
;; (so all direct or indirect instances have the slot is at a fixed field),
;; (b) the field being part of the struct base of the class
;; (same as above but you have a more expensive argument class check to be safe)
;; or (c) the slot being a regular class slot (the more expensive code path),
;; return an accessor for this klass and slot.
(defrules if-class-slot-field ()
  ((_ klass slot if-final if-struct if-struct-field if-class-slot)
   (let (field (symbolic-table-ref (&class-type-slot-table klass) slot #f))
     (cond
      ((not field)
       (abort! (error "unknown slot" class: klass slot: slot)))
      ((class-type-final? klass)
       (if-final klass slot field))
      ((class-type-struct? klass)
       (if-struct klass slot field))
      ((let (strukt (base-struct/1 klass))
         (and (class-type? strukt)
              (##fx< field (##vector-length (&class-type-slot-vector strukt)))))
       (if-struct-field klass slot field))
      (else
       (if-class-slot klass slot field))))))

(def (make-class-slot-accessor (klass : :class) (slot : :symbol))
  => :procedure
  (if-class-slot-field klass slot
     make-final-slot-accessor
     make-struct-slot-accessor
     make-struct-subclass-slot-accessor
     make-class-cached-slot-accessor))

(def (make-class-slot-mutator (klass : :class) (slot : :symbol))
  => :procedure
  (if-class-slot-field klass slot
     make-final-slot-mutator
     make-struct-slot-mutator
     make-struct-subclass-slot-mutator
     make-class-cached-slot-mutator))

(def (make-class-slot-unchecked-accessor (klass : :class) (slot : :symbol))
  => :procedure
  (if-class-slot-field klass slot
     make-struct-slot-unchecked-accessor
     make-struct-slot-unchecked-accessor
     make-struct-slot-unchecked-accessor
     make-class-cached-slot-unchecked-accessor))

(def (make-class-slot-unchecked-mutator (klass : :class) (slot : :symbol))
  => :procedure
  (if-class-slot-field klass slot
     make-struct-slot-unchecked-mutator
     make-struct-slot-unchecked-mutator
     make-struct-slot-unchecked-mutator
     make-class-cached-slot-unchecked-mutator))

(def (not-an-instance object class (slot #f))
  (apply error "not an instance" object: object class: class
         (if slot [slot: slot] [])))

(def ((make-final-slot-accessor klass slot field) obj)
  (##direct-structure-ref obj field klass slot))
(def ((make-final-slot-mutator klass slot field) obj val)
  (##direct-structure-set! obj val field klass slot))

(def ((make-struct-slot-accessor klass slot field) obj)
  (##structure-ref obj field klass slot))
(def ((make-struct-slot-mutator klass slot field) obj val)
  (##structure-set! obj val field klass slot))

(def ((make-struct-slot-unchecked-accessor klass slot field) obj)
  (##unchecked-structure-ref obj field klass slot))
(def ((make-struct-slot-unchecked-mutator klass slot field) obj val)
  (##unchecked-structure-set! obj val field klass slot))

(def ((make-struct-subclass-slot-accessor klass slot field) obj)
  (if (class-instance? klass obj)
    (unchecked-field-ref obj field)
    (not-an-instance obj klass slot)))
(def ((make-struct-subclass-slot-mutator klass slot field) obj val)
  (if (class-instance? klass obj)
    (unchecked-field-set! obj field val)
    (not-an-instance obj klass slot)))

(def ((make-class-cached-slot-accessor klass slot field) obj)
  (cond
   ((direct-instance? klass obj)
    (unchecked-field-ref obj field))
   ((class-instance? klass obj)
    (unchecked-slot-ref obj slot))
   (else
    (not-an-instance obj klass slot))))
(def ((make-class-cached-slot-mutator klass slot field) obj val)
  (cond
   ((direct-instance? klass obj)
    (unchecked-field-set! obj field val))
   ((class-instance? klass obj)
    (unchecked-slot-set! obj slot val))
   (else
    (not-an-instance obj klass slot))))

(def ((make-class-cached-slot-unchecked-accessor klass slot field) obj)
  (if (direct-instance? klass obj)
    (unchecked-field-ref obj field)
    (unchecked-slot-ref obj slot)))
(def ((make-class-cached-slot-unchecked-mutator klass slot field) obj val)
  (if (direct-instance? klass obj)
    (unchecked-field-set! obj field val)
    (unchecked-slot-set! obj slot val)))

(def (class-slot-offset (klass : :class) (slot : :symbolic))
  (symbolic-table-ref (&class-type-slot-table klass) slot #f))

(defrule (__checked-class-slot-offset klass obj slot)
  (let (actual (and (##structure? obj) (##structure-type obj)))
    (if (and (class-type? actual) (subclass? actual klass))
      (or (class-slot-offset actual slot) (__slot-error obj slot))
      (not-an-instance obj klass))))

(def (class-slot-ref (klass : :class) obj (slot : :symbolic))
  (let (off (__checked-class-slot-offset klass obj slot))
    (##unchecked-structure-ref obj off klass slot)))

(def (class-slot-set! (klass : :class) obj (slot : :symbolic) val)
  (let (off (__checked-class-slot-offset klass obj slot))
    (##unchecked-structure-set! obj val off klass slot)))

(def (unchecked-field-ref obj off)
  (##unchecked-structure-ref obj off #f #f))
(def (unchecked-field-set! obj off val)
  (##unchecked-structure-set! obj val off #f #f))

(def (unchecked-slot-ref obj slot)
  (unchecked-field-ref obj (__class-slot-offset (##structure-type obj) slot)))
(def (unchecked-slot-set! obj slot val)
  (unchecked-field-set! obj (__class-slot-offset (##structure-type obj) slot) val))

(defrules __slot-e ()
  ((_ obj slot K E)
   (let (klass (class-of obj))
     (cond
      ((class-slot-offset klass slot) => K)
      (else (E obj slot))))))

(def (__slot-error obj slot)
  (error "Cannot find slot" object: obj slot: slot))

(def (slot-ref obj (slot : :symbol) (E : :procedure := __slot-error))
  (__slot-e obj slot (lambda (off) (unchecked-field-ref obj off)) E))
(def (slot-set! obj (slot : :symbol) val (E : :procedure := __slot-error))
  (__slot-e obj slot (lambda (off) (unchecked-field-set! obj off val)) E))


;; Is maybe-sub-class a subclass of maybe-super-class?
; : TypeDescriptor TypeDescriptor -> Bool
(def (subclass? (maybe-sub-class : :class) (maybe-super-class : :class))
  (let (maybe-super-class-id (##type-id maybe-super-class))
    (or (eq? maybe-super-class-id (##type-id maybe-sub-class))
        (ormap (lambda (super-class) (eq? (##type-id super-class) maybe-super-class-id))
               (&class-type-precedence-list maybe-sub-class)))))

;;; generic object utilities
(def (object? o)
  => :boolean
  (and (##structure? o)
       (class-type? (##structure-type o))))

(def (direct-instance? (klass : :class) obj)
  => (:- :boolean)
  (##structure-direct-instance-of? obj (##type-id klass)))

(declare-inline direct-instance?
  (ast-rules (%#call)
    ((%#call _ klass obj)
     (%#call (%#ref ##structure-direct-instance-of?)
             obj
             (%#call (%#ref ##type-id) klass)))))

(def (struct-instance? (klass : :class) obj)
  => (:- :boolean)
  (##structure-instance-of? obj (##type-id klass)))

(declare-inline struct-instance?
  (ast-rules (%#call)
    ((%#call _ klass obj)
     (%#call (%#ref ##structure-instance-of?)
             obj
             (%#call (%#ref ##type-id) klass)))))

(def (class-instance? (klass : :class) obj)
  => :boolean
  (let (type (class-of obj))
    (subclass? type klass)))

;; klass is instantiable; k is the fixnum layout size including the class word.
(def (__make-object klass k)
  => :object
  (__object-fill! (##make-structure klass k) #f))

(declare-inline __make-object
  (lambda (ast)
    (ast-case ast (%#call %#quote)
      ((%#call __make-object klass (%#quote len))
       (with-syntax (((init ...) (make-list (fx1- (stx-e #'len)) '(%#quote #f))))
         #'(%#call (%#ref ##structure) klass init ...)))
      ((%#call __make-object klass len)
       (with-syntax (($obj (make-symbol (gensym '__obj))))
         #'(%#let-values ((($obj) (%#call (%#ref ##make-structure) klass len)))
                         (%#begin
                          (%#call (%#ref __object-fill!) (%#ref $obj) (%#quote #f))
                          (%#ref $obj))))))))

(def (object-class (obj : :object))
  => (:- :class)
  (##structure-type obj))

(def (object-fill! (obj : :object) fill)
  => :object
  ;; courtesy of marc feeley
  (let loop ((i (##fx- (##structure-length obj) 1) :- :fixnum))
    => :object
    (if (> i 0)
      (begin
        (##unchecked-structure-set! obj fill i #f #f)
        (loop (- i 1)))
      obj)))

(defrule (check-concrete-class! klass)
  (let (type klass)
    (when (class-type-abstract? type)
      (error "cannot instantiate abstract class" class: type))))

;; Leave allocation calls visible to the compiler with their original descriptor.
;; The checked entry handles descriptors supplied dynamically.
(def (new-instance (klass : :class)) => :object
  macro: #f
  (check-concrete-class! klass)
  (__make-object klass (##vector-length (&class-type-slot-vector klass))))

(def (make-instance (klass : :class) . args)
  macro: #f
  (cond
   ((&class-type-constructor klass)
    => (lambda (kons-id)
         (let (obj (new-instance klass))
           (___constructor-init! klass kons-id obj args)
           obj)))
   ((class-type-metaclass? klass)
    (let (obj (new-instance klass))
      (__metaclass-instance-init! klass obj args)
      obj))
   ((not (class-type-struct? klass))
    (let (obj (new-instance klass))
      (___class-instance-init! klass obj args)
      obj))
   ((= (class-type-field-count klass) (length args))
    (check-concrete-class! klass)
    (:- (apply ##structure klass args) :object))
   (else
    (abort!
     (error "arguments don't match object size"
       class: klass slots: (class-type-slot-list klass)
       args: args)))))

(def make-class-instance make-instance)

(def (struct-instance-init! (obj : :object) . args) => :void
  (if (##fx< (length args) (##structure-length obj))
    (___struct-instance-init! obj args)
    (error "too many arguments for struct" object: obj args: args))
  (void))

(declare-inline struct-instance-init!
  (lambda (ast)
    (ast-case ast (%#call %#ref)
      ((%#call _ self)
       #'(%#quote #!void))
      ((%#call _ (%#ref self) arg ...)
       (with-syntax* (((values arg-count) (length #'(arg ...)))
                      ((off ...) (iota arg-count 1))
                      (count arg-count))
         #'(%#if (%#call (%#ref ##fx<)
                         (%#quote count)
                         (%#call (%#ref ##structure-length) (%#ref self)))
                 (%#begin
                  (%#call (%#ref ##unchecked-structure-set!) (%#ref self) arg (%#quote off) (%#quote #f) (%#quote #f))
                  ...
                  (%#quote #!void))
                 (%#call (%#ref error)
                         (%#quote "struct-instance-init!: too many arguments for struct")
                         (%#ref self)
                         (%#quote count)
                         (%#call (%#ref ##structure-length) (%#ref self))))))
      ((%#call recur self arg ...)
       (with-syntax (($self (make-symbol (gensym '__self))))
         #'(%#let-values ((($self) self))
                         (%#call recur (%#ref $self) arg ...)))))))

(def (___struct-instance-init! obj args)
  (let lp ((k 1 :- :fixnum) (rest args))
    (match rest
      ([hd . rest]
       (unchecked-field-set! obj k hd)
       (lp (+ k 1) rest))
      (else obj))))

(def (class-instance-init! (obj : :object) . args) => :void
  (___class-instance-init! (##structure-type obj) obj args)
  (void))

(def (___class-instance-init! klass obj args)
  (let lp ((rest args))
    (match rest
      ([key val . rest]
       (cond
        ((not (keyword? key))
         (error "non keyword slot initializer" slot: key))
        ((__class-slot-offset klass key)
         => (lambda (off)
              (unchecked-field-set! obj off val)
              (lp rest)))
        (else
         (error "unknown slot" class: klass slot: key))))
      (else
       (if (null? rest) obj
           (error "unexpected class initializer arguments" class: klass rest: rest))))))

(def (__metaclass-instance-init! klass obj args)
  (apply call-method klass 'instance-init! obj args))

(def (constructor-init! (klass : :class) (kons-id : :symbol) (obj : :object) . args)
  => :void
  (___constructor-init! klass kons-id obj args)
  (void))

(def (___constructor-init! klass kons-id obj args)
  (cond
   ((if (eq? kons-id (&class-type-constructor klass))
      (__class-initializer klass obj)
      (__find-method klass obj kons-id))
    => (lambda (kons)
         (apply kons obj args)
         obj))
   (else
    (error "missing constructor" class: klass method: kons-id))))

(def (struct-copy (struct : :object))
  => (:- :object)
  (##structure-copy struct))

(def (struct->list (obj : :object))
  => (:- List)
  (let (len (##structure-length obj) :- :fixnum)
    (let recur ((i 0))
      (if (< i len)
        (cons (##unchecked-structure-ref obj i #f #f)
              (recur (+ i 1)))
        []))))

(def (class->list (obj : :object))
  => (:- (Pair :class (PList :keyword :t)))
  (let (klass (##structure-type obj))
    (let (slot-vector (&class-type-slot-vector klass))
      (let loop ((index (- (##vector-length slot-vector) 1) :- :fixnum)
                 (plist []))
        (if (< index 1)
          (cons klass plist)
          (let ((slot (##vector-ref slot-vector index)))
            (loop (- index 1)
                  (cons* (symbol->keyword slot)
                         (unchecked-field-ref obj index)
                         plist))))))))

;;; Methods
(def (call-method obj (id : :symbol) . args)
  (cond
   ((method-ref obj id)
    => (lambda (method)
         (apply method obj args)))
   (else
    (error "cannot find method" object: obj method: id))))

(declare-inline call-method
  (lambda (ast)
    (ast-case ast (%#call %#ref)
      ((%#call _ (%#ref self) method arg ...)
       (with-syntax (($method (make-symbol (gensym '__method))))
         #'(%#let-values ((($method) (%#call (%#ref method-ref) (%#ref self) method)))
                         (%#if (%#ref $method)
                               (%#call-unchecked (%#ref $method) (%#ref self) arg ...)
                               (%#begin
                                (%#call (%#ref error) (%#quote "Missing method")
                                        (%#ref self) method)
                                ;; frame for the stack trace
                                (%#quote #!void))))))
      ((%#call recur self method arg ...)
       (with-syntax (($self (make-symbol (gensym '__self))))
         #'(%#let-values ((($self) self))
                         (%#call recur (%#ref $self) method arg ...)))))))

(def (method-ref obj (id : :symbol))
  (find-method (class-of obj) obj id))

(def (checked-method-ref obj id)
  (or (method-ref obj id)
      (abort! (error "missing method" object: obj method: id))))

(def (bound-method-ref obj (id : :symbol))
  (cond
   ((method-ref obj id)
    => (lambda (method)
         (lambda args
           (apply method obj args))))
   (else #f)))

(def (checked-bound-method-ref obj (id : :symbol))
  (let (method (checked-method-ref obj id))
    (lambda args
      (apply method obj args))))

(def (find-method (klass : :class)
                  obj
                  (id : :symbol))
  (cond
   ((class-type-sealed? klass)
    (let (tab (specialize-class klass))
      (:- (symbolic-table-ref tab id #f) (Maybe :procedure))))
   ((direct-method-ref klass obj id))
   (else
    (mixin-method-ref klass obj id))))

(definline (__class-initializer klass obj) => (:- (Maybe :procedure))
  (or (&class-type-initializer klass)
      (__resolve-class-initializer klass obj)))

(def (__resolve-class-initializer klass obj)
  (let (id (&class-type-constructor klass))
    ;; A metaclass may resolve the method differently for each receiver.
    (if (or (class-type-sealed? klass)
            (class-type-metaclass? klass)
            (ormap class-type-metaclass? (&class-type-precedence-list klass)))
      (__find-method klass obj id)
      (__do-inline-lock! __class-type-properties-lock
        (let (method (or (direct-method-ref klass obj id)
                         (mixin-method-ref klass obj id)))
          (unless (class-type-sealed? klass)
            (&class-type-initializer-set! klass method))
          method)))))

(def (mixin-find-method mixins obj (id : :symbol))
  (ormap (cut direct-method-ref <> obj id) mixins))

(def (direct-method-ref (klass : :class) obj (id : :symbol))
  => (:- (Maybe :procedure))
  (def (metaclass-resolve-method)
    (call-method klass 'direct-method-ref obj id))

  (def (metaclass-resolve-method!)
    (let (method (metaclass-resolve-method))
      (symbolic-table-set! (&class-type-methods klass) id
                           (if method 'resolved 'unknown))
      method))

  (cond
   ((&class-type-methods klass)
    => (lambda (ht)
         (let (method (symbolic-table-ref ht id #f))
           (cond
            ((procedure? method) method)
            ((class-type-metaclass? klass)
             (case method
               ((resolved)
                (metaclass-resolve-method))
               ((unknown) #f)
               (else
                (metaclass-resolve-method!))))
            (else #f)))))
   ((class-type-metaclass? klass)
    (let (tab (make-symbolic-table #f 0))
      (&class-type-methods-set! klass tab)
      (metaclass-resolve-method!)))
   (else #f)))

(def (mixin-method-ref (klass : :class) obj (id : :symbol))
  (mixin-find-method (&class-type-precedence-list klass) obj id))

(def (bind-method! klass (id : :symbol) (proc : :procedure) (rebind? #f))
  => :void
  (def (flush-caches! type)
    (when (&class-type-specializer type)
      (set! (&class-type-specializer type) #f)
      (when (class-type-sealed? type)
        (##unchecked-structure-set! type (##fxand (##fxnot class-type-flag-sealed) (##type-flags type))
                                   3 class::t bind-method!)))
    (when (eq? id (&class-type-constructor type))
      (__do-inline-lock! __class-type-properties-lock
        (&class-type-initializer-set! type (and (eq? type klass) proc))))
    ;; Preserve installed interface prototypes across ordinary method definitions.
    (when (and rebind? (&class-type-interface type))
      (set! (&class-type-interface type) #f))

    (alet (props (&class-type-properties type))
      (for-each flush-caches!
                (agetq subclasses: props []))))

  (def (bind! ht)
    (if (and (not rebind?) (symbolic-table-ref ht id #f))
      (error "method already bound" class: klass method: id)
      (begin
        (symbolic-table-set! ht id proc)
        (flush-caches! klass)
        (void))))

  (cond
   ((class-type? klass)
    (let (ht (&class-type-methods klass))
      (if ht
        (bind! ht)
        (let (ht (make-symbolic-table #f 0))
          (&class-type-methods-set! klass ht)
          (bind! ht)))))
   ((##type? klass)
    (bind-method! (__shadow-class klass) id proc rebind?))
   (else
    (error "bad class; expected class or builtin type" klass))))

;;; specializers
;;; ___method-specializers is a table mapping procedures implementing
;;; methods for some class, to a specializer procediure.
;;; The specializer procedure is applied with the concrete class being
;;; specialized and a method table that (will) contain all specialized
;;; class methods at runtime.
;;; It is expected to return a (new) procecure where all slot and method
;;; lookups in the concrete receiver class have been resolved, possibly with
;;; a delay. This allows us to remove most of the dynamic MOP overhead within
;;; methods at the interface boundary.
;;;;
;; procedure method => lambda (klass method-table) => procedure method
;; compiler populated
(deftable method-specializer-table
  procedure-hash eq?)

(def __method-specializers
  (make-method-specializer-table/lock #f 0))

;;; binds a specializer procedure for a method procedure
(def (bind-specializer! method-proc specializer)
  (method-specializer-table-set!/lock __method-specializers method-proc specializer))

(def (__lookup-method-specializer proc)
  (method-specializer-table-ref/lock __method-specializers proc #f))

;; Specializes all current class methods in the hierarchy
;; returns symbolic table mapping method => specialized procedure
;; the result is cached in the class-type specializer slot
(def (specialize-class (klass : :class))
  (cond
   ((&class-type-specializer klass))
   (else
    (let (method-table (___specialize-class klass))
      (let ()
        (declare (not interrupts-enabled))
        (__lock-inline! __class-type-properties-lock)
        (let (existing (&class-type-specializer klass))
          (if existing
            (begin
              (__unlock-inline! __class-type-properties-lock)
              existing)
            (begin
              (set! (&class-type-specializer klass) method-table)
              (__unlock-inline! __class-type-properties-lock)
              method-table))))))))

(def (__specialize-method klass method-table method proc)
  (cond
   ((symbolic-table-ref method-table method #f))
   ((__lookup-method-specializer proc)
    => (lambda (specialize)
         (let (specialized-proc (specialize klass method-table))
           ;; ideally we want to name the procedure and bind the global
           ;; table to be accessible in the debugger, but this is
           ;; not SMP safe (and it is also quite slow)
           (symbolic-table-set! method-table method specialized-proc))))
   (else
    ;; no specializer -- identity transform
    (symbolic-table-set! method-table method proc))))

;;; class => symbolic-table method => proccedure for all object methods
(def (___specialize-class klass)
  (cond
   ((not (class-type? klass))
    (if (##type? klass)
      (__specialize-class (__shadow-class klass))
      (error "bad class; cannot specialize" klass)))
   ((class-type-metaclass? klass)
    (call-method klass 'specialize-class))
   ((find class-type-metaclass? (&class-type-precedence-list klass))
    (error "cannot specialize class that extends metaclass without a metaclass" klass))
   (else
    (let (method-table (make-symbolic-table #f 0))
      (let loop ((rest (class-precedence-list klass)))
        (match rest
          ([xklass . rest]
           (alet (xmethod-table (&class-type-methods xklass))
             (raw-table-for-each
              xmethod-table
              (cut __specialize-method klass method-table <> <>)))
           (loop rest))
          (else method-table)))))))

;;; class sealing
(def (seal-class! (klass : :class))
  => :void
  (unless (class-type-sealed? klass)
    (cond
     ((class-type-metaclass? klass)
      (call-method klass 'seal-class!)
      (specialize-class klass))
     ((find class-type-metaclass? (&class-type-precedence-list klass))
      (error "cannot seal class that extends metaclass without a metaclass" klass))
     (else
      (specialize-class klass)))
    (class-type-seal! klass)))

;; NB: 1. This implementation has quadratic complexity in the general case, but
;; 2. is somewhat simpler and slightly faster in the common case that has no
;; next-method, while not being too slow if the method list remains short.
;;
;; The trade-off may or may not be acceptable to all users.
;; Changing the protocol to access an explicit super argument would be
;; semantically nicer and would enable linear complexity for next-method
;; (in the number of classes, or even just in the number of applicable method,
;; if resolved only once), but would be notably more complex and somewhat
;; incompatible (or involve some cleverness for backward compatibility).
(def (next-method (subklass : :class) obj (id : :symbol))
  (def (find-next-method klass)
    (let lp ((rest (class-precedence-list klass)))
        (match rest
          ([klass . rest]
           (if (eq? (##type-id subklass) (##type-id klass))
             (ormap (cut direct-method-ref <> obj id) rest)
             (lp rest)))
          (else #f))))
  (find-next-method (class-of obj)))

(def (call-next-method (subklass : :class) obj (id : :symbol) . args)
  (cond
   ((next-method subklass obj id)
    => (lambda (methodf) (apply methodf obj args)))
   (else
    (error "cannot find next method" object: obj method: id))))

;; shadow classes: these are system class automagically created for builtin types
;; to track their methods.
;; Published as immutable copy-on-write symbolic-table snapshots via lock-free
;; CAS on __shadow-classes-cell so lookups never lock and asynchronous
;; thread-terminate! during shadow-class construction cannot poison a global lock.
(def __shadow-classes
  (make-symbolic-table #f 0))
(def __shadow-classes-cell
  (##vector __shadow-classes))

(def (__shadow-class type (properties []))
  (def (shadow-type-id type)
    (make-symbol (##type-name type) "::t"))
  (def (shadow-type-name type)
    (##type-name type))
  (def (lookup-shadow-class type)
    (symbolic-table-ref (##vector-ref __shadow-classes-cell 0) (##type-id type) #f))
  (def (make-shadow-class type precedence-list)
    (let* ((super
            (if (pair? precedence-list)
              [(car precedence-list)]
              []))
           (klass
            (make-class-type
             (shadow-type-id type)      ; id
             (shadow-type-name type)    ; name
             super                      ; supers
             []                         ; slots
             [[struct: . #t]
              [system: . #t]
              [system-type: . type]
              (if (type-extensible? type)
                []
                [[final: . #t]])
              ...
              properties ...]           ; properties
             #f                         ; constructor
             )))
      klass))
  (def (intern-shadow-class! type klass)
    (let loop ()
      (let (cur (##vector-ref __shadow-classes-cell 0))
        (or (symbolic-table-ref cur (##type-id type) #f)
            (let (next (raw-table-copy cur))
              (symbolic-table-set! next (##type-id type) klass)
              (if (eq? (##vector-cas! __shadow-classes-cell 0 next cur) cur)
                (begin
                  (set! __shadow-classes next)
                  klass)
                (loop)))))))

  (or (lookup-shadow-class type)
      (let loop ((super (##type-super type)) (hierarchy []))
        (cond
         ((not super)
          (let loop ((rest hierarchy) (precedence-list []))
            (match rest
              ([type . rest]
               (let (klass
                     (or (lookup-shadow-class type)
                         (intern-shadow-class!
                          type (make-shadow-class type precedence-list))))
                 (loop rest (cons klass precedence-list))))
              (else
               (or (lookup-shadow-class type)
                   (intern-shadow-class!
                    type (make-shadow-class type precedence-list)))))))
         (else
          (loop (##type-super super) (cons super hierarchy)))))))

;; support for the type-of/class-of operators
(cond-expand
  (,(compilation-target? C)
   ;; Derive the primary tags from the Gambit header used for this module.
   (def __type
     (let (tb (##c-code "___RESULT = ___FIX(___TB);"))
       (case tb
         ((2)
          '#(fixnum subtyped special pair))
         ((3)
          (let ((flonum-self-tagging-tags
                 (##c-code "___RESULT = ___FIX(___FLONUM_SELF_TAGGING_TAGS);"))
                (fixnum-tag-bits
                 (##c-code #<<END-C
#ifdef ___USE_2_TAG_BITS_FOR_FIXNUMS
___RESULT = ___FIX(2) ;
#else
___RESULT = ___FIX(3) ;
#endif
END-C
)))
            (case flonum-self-tagging-tags
              ((0 1)
               (let ((aggregate (if (##c-code "___RESULT = ___BOOLEAN(___tSTRUCTURE != ___tSUBTYPED);")
                                  'structure 'vector))
                     (immediate (if (##fx= flonum-self-tagging-tags 1) 'stflonum 'undefined)))
                 (if (##fx= fixnum-tag-bits 2)
                   (vector 'fixnum 'subtyped 'special aggregate 'fixnum 'pair immediate 'haflonum)
                   (vector 'fixnum 'subtyped 'undefined aggregate 'special 'pair immediate 'haflonum))))
              ((2)
               '#(fixnum subtyped stflonum haflonum special pair stflonum undefined))
              ((3)
               '#(fixnum subtyped haflonum immedate-flonum special pair stflonum stflonum))
              ((4)
               '#(fixnum subtyped stflonum stflonum special pair stflonum stflonum))
              (else
               (error "unexpected flonum self tagging tags" flonum-self-tagging-tags)))))
         (else
          (error "unexpected tag width" tb)))))

   (def __primitive-class
     (make-vector (vector-length __type) #f))

   (def __boxvalues-class
     (make-vector 2 #f))

   (def __subtype-class
     (make-vector 32 #f))

   (def __char-class #f)

   (def __special-class
     (make-vector 16 #f))

   (defrule (@primclass i klass-expr)
     (cond
      ((##vector-ref __primitive-class i))
      (else
       (let (klass klass-expr)
         (##vector-set! __primitive-class i klass)
         klass))))

   (defrule (@boxvalues obj box-klass-espr values-klass-espr)
     (if (fx= (##values-length obj) 1)
       (cond
        ((##vector-ref __boxvalues-class 0))
        (else
         (let (klass box-klass-espr)
           (##vector-set! __boxvalues-class 0 klass)
           klass)))
       (cond
        ((##vector-ref __boxvalues-class 1))
        (else
         (let (klass values-klass-espr)
           (##vector-set! __boxvalues-class 1 klass)
           klass)))))

   (defrule (@subclass st klass-expr)
     (cond
      ((##vector-ref __subtype-class st))
      (else
       (let (klass klass-expr)
         (##vector-set! __subtype-class st klass)
         klass))))

   (defrule (@special obj char-klass-expr special-klass-expr)
     (let (x (##type-cast obj 0))
       (if (fx> x 0)
         ;; char
         (cond
          (__char-class)
          (else
           (let (klass char-klass-expr)
             (set! __char-class klass)
             klass)))
         ;; atom
         (let (t (fx- x))
           (cond
            ((##vector-ref __special-class t))
            (else
             (let (klass special-klass-expr)
               (##vector-set! __special-class t klass)
               klass)))))))

   (def __class-of
     (let* ((len (vector-length __type))
            (cv  (make-vector len #f)))
       (def (structure-class obj)
         (declare (not interrupts-enabled) (not safe))
         (let (klass (##structure-type obj))
           (if (class-type? klass)
             klass
             (__shadow-class klass))))
       (let loop ((i 0))
         (if (< i len)
           (let* ((t (##vector-ref __type i))
                  (f
                   (cond
                    ((eq? t 'undefined)
                     (lambda (obj) (error "object type is undefined" obj)))
                    ((memq t '(fixnum flonum stflonum haflonum pair vector))
                     (lambda (obj)
                       (declare (not interrupts-enabled) (not safe))
                       (@primclass i (__system-class t))))
                    ((eq? t 'structure) structure-class)
                    ((eq? t 'subtyped)
                     (lambda (obj)
                       (declare (not interrupts-enabled) (not safe))
                       (let (st (##subtype obj))
                         (cond
                          ((##fx= st (macro-subtype-structure))
                           (structure-class obj))
                          ((##fx= st (macro-subtype-boxvalues)) ; box or values?
                           (@boxvalues
                            obj
                            (__system-class 'box)
                            (__system-class 'values)))
                          (else
                           (@subclass
                            st
                            (cond
                             ((##vector-ref __subtype-id st)
                              => (lambda (subtype-t)
                                   (@subclass st (__system-class subtype-t))))
                             (else
                              (error "unknown class" object: obj subtype: st)))))))))
                    ((eq? t 'special)
                     (lambda (obj)
                       ;; TODO optimize this to void the cond
                       (declare (not interrupts-enabled) (not safe))
                       (@special
                        obj
                        (__system-class 'char)
                        (cond
                         ((eq? obj '())        (__system-class 'null))
                         ((eq? obj #f)         (__system-class 'false))
                         ((eq? obj #t)         (__system-class 'true))
                         ((eq? obj #!void)     (__system-class 'void))
                         ((eq? obj #!eof)      (__system-class 'eof))
                         ((eq? obj #!unbound)  (__system-class 'unbound))
                         ((eq? obj #!unbound2) (__system-class 'unbound2))
                         ((eq? obj #!optional) (__system-class 'optional))
                         ((eq? obj #!rest)     (__system-class 'rest))
                         ((eq? obj #!key)      (__system-class 'key))
                         ((eq? obj (macro-unused-obj))
                          (__system-class 'unused))
                         ((eq? obj (macro-deleted-obj))
                          (__system-class 'deleted))
                         ((eq? obj (macro-absent-obj))
                          (__system-class 'absent))
                         (else
                          (__system-class 'unknown))))))
                    (else
                     (error "unexpected object type" t)))))
             (##vector-set! cv i f)
             (loop (+ i 1)))
           cv))))

   ;; the type-of operator
   (def (type-of obj)
     => (:- :symbol)
     (declare
       (not safe)
       (not interrupts-enabled))
     (##vector-ref __type (##type obj)))

   ;; the class-of operator
   (def (class-of obj)
     => (:- :class)
     (declare
       (not safe)
       (not interrupts-enabled))
     (let* ((t (##type obj))
            (f (##vector-ref __class-of t)))
       (f obj)))

   (def __subtype-id (make-vector 32 #f))

   (defrules defsubtype ()
     ((_ (t name) ...)
      (begin (vector-set! __subtype-id t 'name) ...)))

   (defsubtype
     ((macro-subtype-vector)       vector)
     ((macro-subtype-pair)         pair)
     ((macro-subtype-ratnum)       ratnum)
     ((macro-subtype-cpxnum)       cpxnum)
     ((macro-subtype-symbol)       symbol)
     ((macro-subtype-keyword)      keyword)
     ((macro-subtype-frame)        frame)
     ((macro-subtype-continuation) continuation)
     ((macro-subtype-promise)      promise)
     ((macro-subtype-weak)         weak)
     ((macro-subtype-procedure)    procedure)
     ((macro-subtype-return)       return)
     ((macro-subtype-foreign)      foreign)
     ((macro-subtype-string)       string)
     ((macro-subtype-s8vector)     s8vector)
     ((macro-subtype-u8vector)     u8vector)
     ((macro-subtype-s16vector)    s16vector)
     ((macro-subtype-u16vector)    u16vector)
     ((macro-subtype-s32vector)    s32vector)
     ((macro-subtype-u32vector)    u32vector)
     ((macro-subtype-f32vector)    f32vector)
     ((macro-subtype-s64vector)    s64vector)
     ((macro-subtype-u64vector)    u64vector)
     ((macro-subtype-f64vector)    f64vector)
     ((macro-subtype-flonum)       haflonum)
     ((macro-subtype-bignum)       bignum)))
  (,(compilation-target? js)
   (include "js/mop.ss"))
  (else
   (syntax-error "unsupported compilation target")))

;; system classes for primitive types
(def __system-classes
  (make-symbolic-table #f 0))

(def (__system-class id)
  (cond
   ((symbolic-table-ref __system-classes id #f))
   (else
    (error "unknown system class" id))))

(defrules defsystem-class ()
  ((_ type id (super ...) properties)
   (def type
     (begin-annotation (@mop.system id (super ...))
       (__make-system-class 'id [super ...] 'properties))))
  ((_ type id (super ...))
   (defsystem-class type id (super ...) ())))

(def (__make-system-class id super properties)
  (let (klass (make-class-type id id super [] `((system: . #t) ,@properties) #f))
    (symbolic-table-set! __system-classes id klass)
    klass))

;; and shadow class predefinitions
(defrules defshadow-class ()
  ((_ type (super ...) type-expr properties)
   (def type
     (begin-annotation (@mop.system type (super ...))
       (__shadow-class type-expr 'properties))))
  ((_ type (super ...) type-expr)
   (defshadow-class type (super ...) type-expr ())))
