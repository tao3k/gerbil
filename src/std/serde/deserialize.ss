;;; -*- Gerbil -*-
;;; © vyzo
;;; deserialization macro
(import :std/interface
        :std/error
        :std/hash/types
        :std/io/interface
        :std/io/bio/api
        ./interface
        ./util)
(export #t)

(defstruct BasicAnchor
  ((this        :- Anchor)
   (index       :- :fixnum)
   (object      :- :t)
   (has-object? :- :boolean)
   (resolved?   :- :boolean)
   (dict        :- (Maybe AnchorTable)))
  transparent: #f)

(defstruct (TopAnchor BasicAnchor) ()
  final: #t)

(defstruct (TempAnchor BasicAnchor) ()
  final: #t)

(implement Anchor
  (BasicAnchor
   (cons!
    (lambda (self klass hint)
      (when self.has-object?
        (runtime-contract-violation! Anchor::cons!
                                     (not self.has-object?)
                                     self.object))
      (object-builder-for-class klass self.this hint)))
   (set!
       (lambda (self obj)
         (when self.has-object?
           (runtime-contract-violation! Anchor::set!
                                        (not self.has-object?)
                                        self.object))
         (set! self.object obj)
         (set! self.has-object? #t)
         (alet (dict self.dict)
           (dict.set! self.index self.this))
         self.this))
   (temporary
    (lambda (self)
      (temp-anchor self)))
   (resolve!
    (lambda (self ctx)
      (unless self.has-object?
        (runtime-contract-violation! Anchor::resolve!
                                     self.has-object?
                                     #f))
      (cond
       (self.resolved?
        self.object)
       (else
        (set! self.resolved? #t)
        (if (Anchor? self.object)
          (set! self.object (Anchor-resolve! self.object ctx))
          (__object-resolve! self.object ctx))
        self.object)))))
  (TopAnchor
   (resolve!
    (lambda (self ctx)
      (unless self.has-object?
        (runtime-contract-violation! Anchor::resolve!
                                     self.has-object?
                                     #f))
      (cond
       (self.resolved?
        self.object)
       (else
	(set! self.object (resolve! self.object ctx))
	(untaint! self.object (hash-eq))
	(set! self.resolved? #t)
	self.object)))))
  (TempAnchor
   (set!
       (lambda (self obj)
         (when self.has-object?
           (runtime-contract-violation! Anchor::cons!
                                        (not self.has-object?)
                                        self.object))
         (set! self.has-object? #t)
         (set! self.object obj)
         obj))
   (resolve!
    (lambda (self ctx)
      (raise-unsupported-method TempAnchor::resolve! Anchor::resolve! "cannot resolve temporary anchor")))))

(defstruct Deserializer ()
  transparent: #f)

(defstruct (DAGDeserializer Deserializer) ()
  transparent: #f
  final: #t)

(implement ReadTraits
  (Deserializer
   (anchor!
    (lambda (self index ctx)
      (if (ctx.dict.ref index #f)
        (runtime-contract-violation! ReaderTraits::anchor!
                                     (not (ctx.dict.ref index #f))
                                     index)
        (let (anchor (new-anchor index #f))
          (ctx.dict.set! index anchor)
          anchor))))
   (reference
    (lambda (self index ctx)
      (or (ctx.dict.ref index #f)
          (runtime-contract-violation! ReaderTraits::reference
                                       (ctx.dict.ref index #f)
                                       index))))
   (resolve-class!
    (lambda (self name ctx)
      (let (name
            (cond
             ((string? name) name)
             ((symbol? name) (symbol->string name))
             (else
              (runtime-contract-violation! ReaderTraits::resolve-class!
                                           (? string? symbol?)
                                           name))))
        (cond
         ((ctx.classes.ref name #f))
         ((ctx.allow-class? name)
          (let (klass (load-class name))
            (ctx.classes.set! name klass)
            klass))
         (else
          (runtime-contract-violation! ReaderTraits::resolve-class!
                                       ctx.allow-class?
                                       name)))))))
  (DAGDeserializer
   (anchor!
    (lambda (self index ctx)
      (if (ctx.dict.ref index #f)
        (runtime-contract-violation! ReaderTraits::anchor!
                                     (not (ctx.dict.ref index #f))
                                     index)
        (new-anchor index ctx.dict))))))

(definstance SlotOffsets (Table :t :fixnum))

(defstruct BasicBuilder (object (anchor :- Anchor))
  constructor: :init!
  transparent: #f)

(defsyntax-case defmeta-constructors ()
  ((_ (klass builder (slot ...)) ...)
   (with-syntax (((new ...)
                  (map (lambda (klass) (stx-identifier klass 'new))
                       #'(klass ...))))
     #'(begin
         (defstruct (builder BasicBuilder) (slot ...) final: #t) ...
         (implement MetaConstructor
           (klass (new (lambda (nil iklass anchor hint)
                         (ObjectBuilder
                          (builder iklass anchor hint)))))
           ...)))))

;; this should be symmetric to what is serializable in ./serialize
(defmeta-constructors
  ;; the standard object hierarchy
  (:class             ClassBuilder ())
  (:object            BaseObjectBuilder ((slots :- SlotOffsets)))
  (interface-instance InterfaceInstanceBuilder ())
  (Table::template    HashTableBuilder ((descriptor :- interface-descriptor))))

;; Backend classes select the storage constructor. The enclosing interface
;; selects the concrete Table instance independently of that choice.
(defstruct TableEntries
  ((table  :- HashTable)
   (anchor :- Anchor)))

(defrules def-table-builder ()
  ;; Check the key before invoking a backend with a restricted domain.
  ((_ backend (builder key-type) constructor option ...)
   (begin
     (defstruct (builder TableEntries) () final: #t)
     (defmethod {push! builder}
       (lambda (self val hint ctx)
         (self.table.set! (: (resolve-hint! hint ctx) key-type) val))
       interface: ObjectBuilder)
     (def-table-builder backend builder constructor option ...)))
  ((_ backend builder constructor option ...)
   (implement MetaConstructor backend
     (new (lambda (self klass anchor hint)
            (let (size (and (fixnum? hint) hint))
              (ObjectBuilder (builder (constructor size: size option ...) anchor))))))))

(def-table-builder hash-table     TableEntries make-hash-table)
(def-table-builder gc-hash-table  TableEntries make-hash-table-eq)
(def-table-builder eq-hash-table  TableEntries make-hash-table-eq seed: 0)
(def-table-builder eqv-hash-table TableEntries make-hash-table-eqv)
(def-table-builder symbol-hash-table (SymbolicEntries :symbolic)
  make-hash-table test: eq? hash: symbolic-hash)
(def-table-builder string-hash-table (StringEntries :string)
  make-hash-table test: string=? hash: string-hash)
(def-table-builder immediate-hash-table (ImmediateEntries :immediate)
  make-hash-table-immediate)

(defmethod {:init! ClassBuilder}
  (lambda (self klass anchor hint)
    (set! self.anchor anchor)))

(defmethod {:init! BaseObjectBuilder}
  (lambda (self klass anchor hint)
    (set! self.object (new-instance klass))
    (set! self.anchor anchor)
    ;; we need to convert the symbol slot table to a general table
    ;; that can handle symbols, keywords, or strings (you don't want
    ;; to intern slot names coming from the network in general)
    ;; we store the table to the class type property table
    ;; so that we don't have to do it all the time
    (cond
     ((agetq serde-slots: (class-type-properties klass))
      => (lambda (tab)
           (set! self.slots tab)))
     (else
      (let* ((tab (:> SlotOffsets (make-hash-table)))
             (slot-vector (class-type-slot-vector klass))
             (slot-vector-len (##vector-length slot-vector)))
        (let loop ((i 1 :- :fixnum))
          (if (fx< i slot-vector-len)
            (let* ((slot (##vector-ref slot-vector i))
                   (slot-str (symbol->string slot))
                   (slot-key (string->keyword slot-str)))
              (tab.set! slot i)
              (tab.set! slot-str i)
              (tab.set! slot-key i)
              (loop (fx+ i 1)))
            (begin
              (class-type-properties-put! klass serde-slots: tab)
              (set! self.slots tab)))))))))

(defmethod {:init! InterfaceInstanceBuilder}
  (lambda (self klass anchor hint)
    (set! self.object (new-instance klass))
    (set! self.anchor anchor)))

(defmethod {:init! HashTableBuilder}
  (lambda (self klass anchor hint)
    (set! self.descriptor (agetq interface-descriptor: (class-type-properties klass)))
    (set! self.anchor anchor)))

(defmethod {finish! BasicBuilder}
  (lambda (self)
    (if self.object
      (self.anchor.set! self.object)
      (runtime-contract-violation! ObjectBuilder::finish! self.object #f)))
  interface: ObjectBuilder)

(def (resolve-hint! hint ctx)
  (if (Anchor? hint)
    (Anchor-resolve! hint ctx)
    hint))

(implement ObjectBuilder
  (ClassBuilder
   (push!
    (lambda (self val hint ctx)
      (let (hint (resolve-hint! hint ctx))
        (if (or (eq? hint 'id)
                (eq? hint 'id:)
                (equal? hint "id"))
          (set! self.object (ctx.methods.resolve-class! val ctx))
          (runtime-contract-violation! ClassBuilder::push! (hint: id) hint))))))
  (BaseObjectBuilder
   (push!
    (lambda (self val hint ctx)
      (let (hint (resolve-hint! hint ctx))
        (cond
         ((self.slots.ref hint #f)
          => (lambda (offset)
               (unchecked-field-set! self.object offset val)))
         (else
          (runtime-contract-violation! BaseObjectBuilder::push! (hint: slot) hint)))))))
  (InterfaceInstanceBuilder
   (push!
    (lambda (self val hint ctx)
      (let (hint (resolve-hint! hint ctx))
        (if (or (eq? hint 'object)
                (eq? hint 'object:)
                (equal? hint "object"))
          (set! (interface-instance-object self.object) val)
          (runtime-contract-violation! ClassBuilder::push! (hint: object) hint)))))
   (finish!
    (lambda (self)
      (let (instance-object (&interface-instance-object self.object))
        (if instance-object
          (let* ((props      (class-type-properties (object-class self.object)))
                 (descriptor (agetq interface-descriptor: props)))
            (unless descriptor
              (BUG "no interface descriptor" self.object props))
            (let* ((prototype (class-interface-prototype  (object-class instance-object) descriptor (object-class self.object)))
                   (prototype (##structure-copy prototype)))
              (set! (&interface-instance-object prototype) instance-object)
              (self.anchor.set! prototype)))
          (runtime-contract-violation! InterfaceInstanceBuilder::push! (hint: object) #f))))))
  (HashTableBuilder
   (push!
    (lambda (self val hint ctx)
      (let (hint (resolve-hint! hint ctx))
        (if (or (eq? hint 'object)
                (eq? hint 'object:)
                (equal? hint "object"))
          (set! self.object (cast self.descriptor (: val Table::template)))
          (runtime-contract-violation! HashTableBuilder::push! (hint: object) hint))))))
  (TableEntries
   (push!
    (lambda (self val hint ctx)
      (self.table.set! (resolve-hint! hint ctx) val)))
   (finish!
    (lambda (self)
      (self.anchor.set! self.table)))))

(defrule (do-vector-resolve vec ctx start
                            v-len v-ref v-set!)
  (let (len (v-len vec))
    (let loop ((i start :- :fixnum))
      (when (fx< i len)
        (v-set! vec i (resolve! (v-ref vec i) ctx))
        (loop (fx+ i 1))))))

(defrule (do-vector-validate vec seen start
                             v-len v-ref)
  (let (len (v-len vec))
    (let loop ((i start :- :fixnum))
      (when (fx< i len)
        (untaint! (v-ref vec i) seen)
        (loop (fx+ i 1))))))


;; A value can be an anchor during parsing. Check both components against
;; the concrete table's contracts once their references have been resolved.
(def {K V} (resolve-table! (ht  : (Table K V))
                           (ctx : ReadContext))
  => :void
  (ht.for-each
   (lambda (k v)
     (ht.set! (resolve! k ctx) (resolve! v ctx)))))

(implement ObjectDeserializer
  (:class
   (resolve!  void)
   (untaint! void))
  (interface-instance
   (resolve!
    (lambda (self ctx)
      (set! self.object (resolve! self.object ctx))
      self))
   (untaint!
    (lambda (self seen)
      (untaint! self.object seen))))
  (Table::template
   (resolve!
    (lambda (self ctx)
      (resolve-table! self ctx)))
   (untaint!
    (lambda (self seen)
      (self.for-each
       (lambda (k v)
	 (untaint! k seen)
	 (untaint! v seen))))))
  (HashTable
   (resolve!
    (lambda (self ctx)
      (self.for-each
       (lambda (k v)
         (self.set! (resolve! k ctx) (resolve! v ctx)))))))
  ;; builtins
  (:pair
   (resolve!
    (lambda (self ctx)
      (set! (car self) (resolve! (car self) ctx))
      (set! (cdr self) (resolve! (cdr self) ctx))))
   (untaint!
    (lambda (self seen)
      (untaint! (car self) seen)
      (untaint! (cdr self) seen))))
  (:vector
   (resolve!
    (lambda (self ctx)
      (do-vector-resolve self ctx 0
			 ##vector-length
			 ##vector-ref
			 ##vector-set!)))
   (untaint!
    (lambda (self seen)
      (do-vector-validate self seen 0
                          ##vector-length
                          ##vector-ref))))
  (:values
   (resolve!
    (lambda (self ctx)
      (do-vector-resolve self ctx 0
			 ##values-length
			 ##values-ref
			 ##values-set!)))
   (untaint!
    (lambda (self seen)
      (do-vector-validate self seen 0
                          ##values-length
                          ##values-ref))))
  (:box
   (resolve!
    (lambda (self ctx)
      (set! (box self) (resolve! (unbox self) ctx))))
   (untaint!
    (lambda (self seen)
      (untaint! (unbox self) seen))))
  (:structure
   (resolve!
    (lambda (self ctx)
      (do-vector-resolve self ctx 1
			 ##structure-length
			 unchecked-field-ref
			 unchecked-field-set!)))
   (untaint!
    (lambda (self seen)
      (do-vector-validate self seen 1
                          ##structure-length
                          unchecked-field-ref))))

  ;; effective hash table zoo
  )

;; atomic builtins
(defsyntax-case defatomic-deserializers ()
  ((_ klass ...)
   (with-syntax ((resolve!  (syntax-local-introduce 'resolve!))
		 (untaint! (syntax-local-introduce 'untaint!)))
     #'(implement ObjectDeserializer
	 (klass
	  (resolve!  void)
	  (untaint! void))
	 ...))))

(defatomic-deserializers
  :atom
  :number
  :symbolic
  :string
  :hvector
  :procedure)

;; anchor instances
(def (top-anchor)
  => Anchor
  (using (top (TopAnchor #f -1 #!void #f #f #f) : TopAnchor)
    (let (inst (Anchor top))
      (set! top.this inst)
      inst)))

(def (new-anchor (index : :fixnum)
                 (dict  : (Maybe AnchorTable)))
  => Anchor
  (using (ext (BasicAnchor #f index #!void #f #f dict) : BasicAnchor)
    (let (inst (Anchor ext))
      (set! ext.this inst)
      inst)))

(def (temp-anchor (from : BasicAnchor))
  => Anchor
  (using (temp (TempAnchor #f from.index #!void #f #f #f) : TempAnchor)
    (let (inst (Anchor temp))
      (set! temp.this inst)
      inst)))

;; object constructors
(def (object-builder-for-class (klass : :class)
                               (anchor : Anchor)
                               (hint : :t))
  => ObjectBuilder
  (using (metakons (class-interface-prototype klass
                                              ;; TODO fix the compiler fart requiring this cast
                                              (:- MetaConstructor::interface interface-descriptor)
                                              MetaConstructor::t)
                   : MetaConstructor)
    (metakons.new klass anchor hint)))

;; object deserializers
(defcall-interface-method ObjectDeserializer resolve!
  (__object-resolve! obj ctx)
  :- :void)

(defcall-interface-method ObjectDeserializer untaint!
  (__object-untaint! obj seen)
  :- :void)

;; deserializer implementation should call these
(def (resolve! obj (ctx : ReadContext))
  (if (Anchor? obj)
    (using (anchor obj : Anchor)
      (anchor.resolve! ctx))
    (begin
      (__object-resolve! obj ctx)
      obj)))

(def (untaint! obj (seen : HashTable))
  (unless (seen.ref obj #f)
    (seen.set! obj #t)
    (__object-untaint! obj seen)))

(def (resolve-object-slots! (obj : :object) (ctx : ReadContext))
  (let* ((klass (object-class obj))
         (slots (class-type-printable-slots klass)))
    (let loop ((rest slots))
      (match rest
        ([print-spec . rest]
         (using ((spec   print-spec :- :pair)
                 (slot   (car spec) :- :symbol)
                 (offset (cdr spec) :- :fixnum))
           (unchecked-field-set! obj offset (resolve! (unchecked-field-ref obj offset) ctx))
           (loop rest)))
        (else #!void)))))

(def (validate-object-slots! (obj : :object) (seen : HashTable))
  (do-vector-validate obj seen 1
                      ##structure-length
                      unchecked-field-ref))

(defmethod {resolve! :object}
  (lambda (self ctx)
    (resolve-object-slots! self ctx))
  interface: ObjectDeserializer)

(def __deserializer
  (ReadTraits (Deserializer)))

(def __dag-deserializer
  (ReadTraits (DAGDeserializer)))

(defmethod {:init! ReadContext}
  (lambda (self allow-class:     (allow-class     : :procedure)
           allow-procedure: (allow-procedure : :procedure)
           intern-symbol:   (intern-symbol   : :procedure)
           intern-keyword:  (intern-keyword  : :procedure)
           dag:             (dag?            : :boolean := #f))
    (set! self.dict (:> AnchorTable (make-hash-table-eqv)))
    (set! self.methods (if dag? __dag-deserializer __deserializer))
    (set! self.classes (:> ClassTable (make-hash-table-string)))
    (set! self.allow-class? allow-class)
    (set! self.allow-procedure? allow-procedure)
    (set! self.intern-symbol intern-symbol)
    (set! self.intern-keyword intern-keyword)))
