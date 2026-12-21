(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define UnboundKeyError::t
    (let ((__tmp223485 (list Error::t)))
      (##fast-call
       make-class-type
       'UnboundKeyError::t
       'UnboundKeyError
       __tmp223485
       '()
       '()
       ':init!)))
  (define UnboundKeyError?
    (let () (##fast-call __make-class-predicate UnboundKeyError::t)))
  (define make-UnboundKeyError
    (lambda _%$args222480%_
      (##apply make-instance UnboundKeyError::t _%$args222480%_)))
  (define UnboundKeyError-continuation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       UnboundKeyError::t
       'continuation)))
  (define UnboundKeyError-message
    (let ()
      (##fast-call __make-class-slot-accessor UnboundKeyError::t 'message)))
  (define UnboundKeyError-irritants
    (let ()
      (##fast-call __make-class-slot-accessor UnboundKeyError::t 'irritants)))
  (define UnboundKeyError-where
    (let ()
      (##fast-call __make-class-slot-accessor UnboundKeyError::t 'where)))
  (define UnboundKeyError-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       UnboundKeyError::t
       'continuation)))
  (define UnboundKeyError-message-set!
    (let ()
      (##fast-call __make-class-slot-mutator UnboundKeyError::t 'message)))
  (define UnboundKeyError-irritants-set!
    (let ()
      (##fast-call __make-class-slot-mutator UnboundKeyError::t 'irritants)))
  (define UnboundKeyError-where-set!
    (let () (##fast-call __make-class-slot-mutator UnboundKeyError::t 'where)))
  (define &UnboundKeyError-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       UnboundKeyError::t
       'continuation)))
  (define &UnboundKeyError-message
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       UnboundKeyError::t
       'message)))
  (define &UnboundKeyError-irritants
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       UnboundKeyError::t
       'irritants)))
  (define &UnboundKeyError-where
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       UnboundKeyError::t
       'where)))
  (define &UnboundKeyError-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       UnboundKeyError::t
       'continuation)))
  (define &UnboundKeyError-message-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       UnboundKeyError::t
       'message)))
  (define &UnboundKeyError-irritants-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       UnboundKeyError::t
       'irritants)))
  (define &UnboundKeyError-where-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       UnboundKeyError::t
       'where)))
  (define UnboundKeyError:::init! Error:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     UnboundKeyError::t
     ':init!
     UnboundKeyError:::init!
     '#f))
  (define raise-unbound-key-error
    (lambda (_%where222354%_ _%message222355%_ . _%irritants222356%_)
      (let ((__tmp223486
             (let ((__obj223325
                    (##structure UnboundKeyError::t '#f '#f '#f '#f)))
               (let ()
                 (declare (not safe))
                 (UnboundKeyError:::init!
                  __obj223325
                  _%message222355%_
                  'where:
                  _%where222354%_
                  'irritants:
                  _%irritants222356%_))
               __obj223325)))
        (##fast-call raise __tmp223486))))
  (define unbound-key-error? UnboundKeyError?)
  (define Table::template::t
    (let ((__tmp223487 (cons interface-instance::t '())))
      (##fast-call
       make-class-type
       'Table::template::t
       'Table::template
       __tmp223487
       '(clear! copy delete! for-each length new ref set! update!)
       '((abstract: . #t) (struct: . #t))
       '#f)))
  (define Table::template::interface
    (let ((__obj223343 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj223343
         Table::template::t
         '((Table::template::clear!)
           (Table::template::copy)
           (Table::template::delete!)
           (Table::template::for-each)
           (Table::template::length)
           (Table::template::new)
           (Table::template::ref)
           (Table::template::set!)
           (Table::template::update!))))
      __obj223343))
  (let ()
    (##fast-call
     class-type-properties-put!
     Table::template::t
     'interface-descriptor:
     Table::template::interface))
  (define make-Table::template
    (lambda (_%obj222346%_)
      (let ((_g223344_ _%obj222346%_))
        (if (##structure-direct-instance-of? _g223344_ 'Table::template::t)
            _g223344_
            (let ()
              (##fast-call
               cast-adapt
               Table::template::interface
               _g223344_))))))
  (define try-Table::template
    (lambda (_%obj222338%_)
      (let ()
        (##fast-call try-cast Table::template::interface _%obj222338%_))))
  (define Table::template?
    (lambda (_%obj222336%_)
      (let ((__tmp223488 (##type-id Table::template::t)))
        (declare (not safe))
        (##structure-instance-of? _%obj222336%_ __tmp223488))))
  (define is-Table::template?
    (lambda (_%obj222333%_)
      (if (let ()
            (##fast-call satisfies? Table::template::interface _%obj222333%_))
          '#t
          '#f)))
  (define __Table::template-clear!
    (lambda (_%self206387222307%_)
      (let ((_%self206387222315%_ _%self206387222307%_))
        (declare (not safe))
        (let ((_%object222325222330%_
               (##unchecked-structure-ref _%self206387222315%_ '1 '#f 'clear!))
              (_%method222326222331%_
               (##unchecked-structure-ref
                _%self206387222315%_
                '2
                '#f
                'clear!)))
          (_%method222326222331%_ _%object222325222330%_)))))
  (define ::Table::template-clear!
    (lambda (_%self206388222281%_)
      (let ((_%self206388222289%_
             (let ((_g223346_ _%self206388222281%_))
               (if (##structure-direct-instance-of?
                    _g223346_
                    'Table::template::t)
                   _g223346_
                   (let ()
                     (##fast-call
                      cast-adapt
                      Table::template::interface
                      _g223346_))))))
        (declare (not safe))
        (let ((_%object222299222304%_
               (##unchecked-structure-ref _%self206388222289%_ '1 '#f 'clear!))
              (_%method222300222305%_
               (##unchecked-structure-ref
                _%self206388222289%_
                '2
                '#f
                'clear!)))
          (_%method222300222305%_ _%object222299222304%_)))))
  (define __Table::template-copy
    (lambda (_%self206392222255%_)
      (let ((_%self206392222263%_ _%self206392222255%_))
        (declare (not safe))
        (let ((_%object222273222278%_
               (##unchecked-structure-ref _%self206392222263%_ '1 '#f 'copy))
              (_%method222274222279%_
               (##unchecked-structure-ref _%self206392222263%_ '3 '#f 'copy)))
          (_%method222274222279%_ _%object222273222278%_)))))
  (define ::Table::template-copy
    (lambda (_%self206393222229%_)
      (let ((_%self206393222237%_
             (let ((_g223347_ _%self206393222229%_))
               (if (##structure-direct-instance-of?
                    _g223347_
                    'Table::template::t)
                   _g223347_
                   (let ()
                     (##fast-call
                      cast-adapt
                      Table::template::interface
                      _g223347_))))))
        (declare (not safe))
        (let ((_%object222247222252%_
               (##unchecked-structure-ref _%self206393222237%_ '1 '#f 'copy))
              (_%method222248222253%_
               (##unchecked-structure-ref _%self206393222237%_ '3 '#f 'copy)))
          (_%method222248222253%_ _%object222247222252%_)))))
  (define __Table::template-delete!
    (lambda (_%self206397222199%_ _%key222200%_)
      (let* ((_%self206397222208%_ _%self206397222199%_)
             (_%key222212%_ _%key222200%_))
        (declare (not safe))
        (let ((_%object222221222226%_
               (##unchecked-structure-ref
                _%self206397222208%_
                '1
                '#f
                'delete!))
              (_%method222222222227%_
               (##unchecked-structure-ref
                _%self206397222208%_
                '4
                '#f
                'delete!)))
          (_%method222222222227%_ _%object222221222226%_ _%key222212%_)))))
  (define ::Table::template-delete!
    (lambda (_%self206398222169%_ _%key222170%_)
      (let* ((_%self206398222178%_
              (let ((_g223348_ _%self206398222169%_))
                (if (##structure-direct-instance-of?
                     _g223348_
                     'Table::template::t)
                    _g223348_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g223348_)))))
             (_%key222182%_ _%key222170%_))
        (declare (not safe))
        (let ((_%object222191222196%_
               (##unchecked-structure-ref
                _%self206398222178%_
                '1
                '#f
                'delete!))
              (_%method222192222197%_
               (##unchecked-structure-ref
                _%self206398222178%_
                '4
                '#f
                'delete!)))
          (_%method222192222197%_ _%object222191222196%_ _%key222182%_)))))
  (define __Table::template-for-each
    (lambda (_%self206402222139%_ _%proc222140%_)
      (let* ((_%self206402222148%_ _%self206402222139%_)
             (_%proc222152%_ _%proc222140%_))
        (declare (not safe))
        (let ((_%object222161222166%_
               (##unchecked-structure-ref
                _%self206402222148%_
                '1
                '#f
                'for-each))
              (_%method222162222167%_
               (##unchecked-structure-ref
                _%self206402222148%_
                '5
                '#f
                'for-each)))
          (_%method222162222167%_ _%object222161222166%_ _%proc222152%_)))))
  (define ::Table::template-for-each
    (lambda (_%self206403222106%_ _%proc222107%_)
      (let* ((_%self206403222115%_
              (let ((_g223349_ _%self206403222106%_))
                (if (##structure-direct-instance-of?
                     _g223349_
                     'Table::template::t)
                    _g223349_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g223349_)))))
             (_%proc222122%_
              (let ((_%val222119%_ _%proc222107%_))
                (if (procedure? _%val222119%_)
                    _%val222119%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val222119%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object222131222136%_
               (##unchecked-structure-ref
                _%self206403222115%_
                '1
                '#f
                'for-each))
              (_%method222132222137%_
               (##unchecked-structure-ref
                _%self206403222115%_
                '5
                '#f
                'for-each)))
          (_%method222132222137%_ _%object222131222136%_ _%proc222122%_)))))
  (define __Table::template-length
    (lambda (_%self206407222080%_)
      (let ((_%self206407222088%_ _%self206407222080%_))
        (declare (not safe))
        (let ((_%object222098222103%_
               (##unchecked-structure-ref _%self206407222088%_ '1 '#f 'length))
              (_%method222099222104%_
               (##unchecked-structure-ref
                _%self206407222088%_
                '6
                '#f
                'length)))
          (_%method222099222104%_ _%object222098222103%_)))))
  (define ::Table::template-length
    (lambda (_%self206408222054%_)
      (let ((_%self206408222062%_
             (let ((_g223350_ _%self206408222054%_))
               (if (##structure-direct-instance-of?
                    _g223350_
                    'Table::template::t)
                   _g223350_
                   (let ()
                     (##fast-call
                      cast-adapt
                      Table::template::interface
                      _g223350_))))))
        (declare (not safe))
        (let ((_%object222072222077%_
               (##unchecked-structure-ref _%self206408222062%_ '1 '#f 'length))
              (_%method222073222078%_
               (##unchecked-structure-ref
                _%self206408222062%_
                '6
                '#f
                'length)))
          (_%method222073222078%_ _%object222072222077%_)))))
  (define __Table::template-new__%
    (lambda (_%self206412222014%_ _%size-hint222015%_)
      (let* ((_%self206412222023%_ _%self206412222014%_)
             (_%size-hint222027%_ _%size-hint222015%_))
        (declare (not safe))
        (let ((_%object222036222041%_
               (##unchecked-structure-ref _%self206412222023%_ '1 '#f 'new))
              (_%method222037222042%_
               (##unchecked-structure-ref _%self206412222023%_ '7 '#f 'new)))
          (_%method222037222042%_
           _%object222036222041%_
           _%size-hint222027%_)))))
  (define __Table::template-new__0
    (lambda (_%self206412222047%_)
      (let ((_%size-hint222049%_ '#f))
        (__Table::template-new__% _%self206412222047%_ _%size-hint222049%_))))
  (define __Table::template-new
    (lambda (_g223489_ #!optional (_g223490_ '#!missing-argument))
      (cond ((##eq? _g223490_ '#!missing-argument)
             (__Table::template-new__0 _g223489_))
            (else (__Table::template-new__% _g223489_ _g223490_)))))
  (define ::Table::template-new__%
    (lambda (_%self206413221964%_ _%size-hint221965%_)
      (let* ((_%self206413221974%_
              (let ((_g223351_ _%self206413221964%_))
                (if (##structure-direct-instance-of?
                     _g223351_
                     'Table::template::t)
                    _g223351_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g223351_)))))
             (_%size-hint221986%_
              (let ((_%val221978%_ _%size-hint221965%_))
                (if (or (not _%val221978%_) (fixnum? _%val221978%_))
                    _%val221978%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val221978%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object221995222000%_
               (##unchecked-structure-ref _%self206413221974%_ '1 '#f 'new))
              (_%method221996222001%_
               (##unchecked-structure-ref _%self206413221974%_ '7 '#f 'new)))
          (_%method221996222001%_
           _%object221995222000%_
           _%size-hint221986%_)))))
  (define ::Table::template-new__0
    (lambda (_%self206413222006%_)
      (let ((_%size-hint222008%_ '#f))
        (::Table::template-new__% _%self206413222006%_ _%size-hint222008%_))))
  (define ::Table::template-new
    (lambda (_g223491_ #!optional (_g223492_ '#!missing-argument))
      (cond ((##eq? _g223492_ '#!missing-argument)
             (::Table::template-new__0 _g223491_))
            (else (::Table::template-new__% _g223491_ _g223492_)))))
  (define __Table::template-ref
    (lambda (_%self206417221929%_ _%key221930%_ _%default221931%_)
      (let* ((_%self206417221939%_ _%self206417221929%_)
             (_%key221943%_ _%key221930%_)
             (_%default221946%_ _%default221931%_))
        (declare (not safe))
        (let ((_%object221955221960%_
               (##unchecked-structure-ref _%self206417221939%_ '1 '#f 'ref))
              (_%method221956221961%_
               (##unchecked-structure-ref _%self206417221939%_ '8 '#f 'ref)))
          (_%method221956221961%_
           _%object221955221960%_
           _%key221943%_
           _%default221946%_)))))
  (define ::Table::template-ref
    (lambda (_%self206418221895%_ _%key221896%_ _%default221897%_)
      (let* ((_%self206418221905%_
              (let ((_g223352_ _%self206418221895%_))
                (if (##structure-direct-instance-of?
                     _g223352_
                     'Table::template::t)
                    _g223352_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g223352_)))))
             (_%key221909%_ _%key221896%_)
             (_%default221912%_ _%default221897%_))
        (declare (not safe))
        (let ((_%object221921221926%_
               (##unchecked-structure-ref _%self206418221905%_ '1 '#f 'ref))
              (_%method221922221927%_
               (##unchecked-structure-ref _%self206418221905%_ '8 '#f 'ref)))
          (_%method221922221927%_
           _%object221921221926%_
           _%key221909%_
           _%default221912%_)))))
  (define __Table::template-set!
    (lambda (_%self206422221861%_ _%key221862%_ _%value221863%_)
      (let* ((_%self206422221871%_ _%self206422221861%_)
             (_%key221875%_ _%key221862%_)
             (_%value221878%_ _%value221863%_))
        (declare (not safe))
        (let ((_%object221887221892%_
               (##unchecked-structure-ref _%self206422221871%_ '1 '#f 'set!))
              (_%method221888221893%_
               (##unchecked-structure-ref _%self206422221871%_ '9 '#f 'set!)))
          (_%method221888221893%_
           _%object221887221892%_
           _%key221875%_
           _%value221878%_)))))
  (define ::Table::template-set!
    (lambda (_%self206423221826%_ _%key221827%_ _%value221828%_)
      (let* ((_%self206423221837%_
              (let ((_g223353_ _%self206423221826%_))
                (if (##structure-direct-instance-of?
                     _g223353_
                     'Table::template::t)
                    _g223353_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g223353_)))))
             (_%key221841%_ _%key221827%_)
             (_%value221844%_ _%value221828%_))
        (declare (not safe))
        (let ((_%object221853221858%_
               (##unchecked-structure-ref _%self206423221837%_ '1 '#f 'set!))
              (_%method221854221859%_
               (##unchecked-structure-ref _%self206423221837%_ '9 '#f 'set!)))
          (_%method221854221859%_
           _%object221853221858%_
           _%key221841%_
           _%value221844%_)))))
  (define __Table::template-update!
    (lambda (_%self206427221788%_
             _%key221789%_
             _%proc221790%_
             _%default221791%_)
      (let* ((_%self206427221799%_ _%self206427221788%_)
             (_%key221803%_ _%key221789%_)
             (_%proc221806%_ _%proc221790%_)
             (_%default221809%_ _%default221791%_))
        (declare (not safe))
        (let ((_%object221818221823%_
               (##unchecked-structure-ref
                _%self206427221799%_
                '1
                '#f
                'update!))
              (_%method221819221824%_
               (##unchecked-structure-ref
                _%self206427221799%_
                '10
                '#f
                'update!)))
          (_%method221819221824%_
           _%object221818221823%_
           _%key221803%_
           _%proc221806%_
           _%default221809%_)))))
  (define ::Table::template-update!
    (lambda (_%self206428221744%_
             _%key221745%_
             _%proc221747%_
             _%default221749%_)
      (let* ((_%self206428221758%_
              (let ((_g223354_ _%self206428221744%_))
                (if (##structure-direct-instance-of?
                     _g223354_
                     'Table::template::t)
                    _g223354_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g223354_)))))
             (_%key221762%_ _%key221745%_)
             (_%proc221768%_
              (let ((_%val221765%_ _%proc221747%_))
                (if (procedure? _%val221765%_)
                    _%val221765%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val221765%_))
                      '#!void))))
             (_%default221771%_ _%default221749%_))
        (declare (not safe))
        (let ((_%object221780221785%_
               (##unchecked-structure-ref
                _%self206428221758%_
                '1
                '#f
                'update!))
              (_%method221781221786%_
               (##unchecked-structure-ref
                _%self206428221758%_
                '10
                '#f
                'update!)))
          (_%method221781221786%_
           _%object221780221785%_
           _%key221762%_
           _%proc221768%_
           _%default221771%_)))))
  (define Table::instance? Table::template?)
  (define HashTable::t
    (let ((__tmp223493 (cons Table::template::t '())))
      (##fast-call
       make-class-type
       'HashTable::t
       'HashTable
       __tmp223493
       '()
       '((final: . #t) (struct: . #t))
       '#f)))
  (define HashTable::interface
    (let ((__obj223361 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj223361
         HashTable::t
         '((HashTable::clear! Table::template::clear!)
           (HashTable::copy Table::template::copy)
           (HashTable::delete! Table::template::delete!)
           (HashTable::for-each Table::template::for-each)
           (HashTable::length Table::template::length)
           (HashTable::new Table::template::new)
           (HashTable::ref Table::template::ref)
           (HashTable::set! Table::template::set!)
           (HashTable::update! Table::template::update!))))
      __obj223361))
  (let ()
    (##fast-call
     class-type-properties-put!
     HashTable::t
     'interface-descriptor:
     HashTable::interface))
  (define make-HashTable
    (lambda (_%obj221736%_)
      (let ((_g223362_ _%obj221736%_))
        (if (##structure-direct-instance-of? _g223362_ 'HashTable::t)
            _g223362_
            (let ()
              (##fast-call cast-adapt HashTable::interface _g223362_))))))
  (define try-HashTable
    (lambda (_%obj221728%_)
      (let () (##fast-call try-cast HashTable::interface _%obj221728%_))))
  (define HashTable?
    (lambda (_%obj221726%_)
      (let ((__tmp223494 (##type-id HashTable::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj221726%_ __tmp223494))))
  (define is-HashTable?
    (lambda (_%obj221723%_)
      (if (let () (##fast-call satisfies? HashTable::interface _%obj221723%_))
          '#t
          '#f)))
  (define __HashTable-clear!
    (lambda (_%self206550221697%_)
      (let ((_%self206550221705%_ _%self206550221697%_))
        (declare (not safe))
        (let ((_%object221715221720%_
               (##unchecked-structure-ref _%self206550221705%_ '1 '#f 'clear!))
              (_%method221716221721%_
               (##unchecked-structure-ref
                _%self206550221705%_
                '2
                '#f
                'clear!)))
          (_%method221716221721%_ _%object221715221720%_)))))
  (define ::HashTable-clear!
    (lambda (_%self206551221671%_)
      (let ((_%self206551221679%_
             (let ((_g223364_ _%self206551221671%_))
               (if (##structure-direct-instance-of? _g223364_ 'HashTable::t)
                   _g223364_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223364_))))))
        (declare (not safe))
        (let ((_%object221689221694%_
               (##unchecked-structure-ref _%self206551221679%_ '1 '#f 'clear!))
              (_%method221690221695%_
               (##unchecked-structure-ref
                _%self206551221679%_
                '2
                '#f
                'clear!)))
          (_%method221690221695%_ _%object221689221694%_)))))
  (define __HashTable-copy
    (lambda (_%self206555221645%_)
      (let ((_%self206555221653%_ _%self206555221645%_))
        (declare (not safe))
        (let ((_%object221663221668%_
               (##unchecked-structure-ref _%self206555221653%_ '1 '#f 'copy))
              (_%method221664221669%_
               (##unchecked-structure-ref _%self206555221653%_ '3 '#f 'copy)))
          (_%method221664221669%_ _%object221663221668%_)))))
  (define ::HashTable-copy
    (lambda (_%self206556221619%_)
      (let ((_%self206556221627%_
             (let ((_g223365_ _%self206556221619%_))
               (if (##structure-direct-instance-of? _g223365_ 'HashTable::t)
                   _g223365_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223365_))))))
        (declare (not safe))
        (let ((_%object221637221642%_
               (##unchecked-structure-ref _%self206556221627%_ '1 '#f 'copy))
              (_%method221638221643%_
               (##unchecked-structure-ref _%self206556221627%_ '3 '#f 'copy)))
          (_%method221638221643%_ _%object221637221642%_)))))
  (define __HashTable-delete!
    (lambda (_%self206560221589%_ _%key221590%_)
      (let* ((_%self206560221598%_ _%self206560221589%_)
             (_%key221602%_ _%key221590%_))
        (declare (not safe))
        (let ((_%object221611221616%_
               (##unchecked-structure-ref
                _%self206560221598%_
                '1
                '#f
                'delete!))
              (_%method221612221617%_
               (##unchecked-structure-ref
                _%self206560221598%_
                '4
                '#f
                'delete!)))
          (_%method221612221617%_ _%object221611221616%_ _%key221602%_)))))
  (define ::HashTable-delete!
    (lambda (_%self206561221559%_ _%key221560%_)
      (let* ((_%self206561221568%_
              (let ((_g223366_ _%self206561221559%_))
                (if (##structure-direct-instance-of? _g223366_ 'HashTable::t)
                    _g223366_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g223366_)))))
             (_%key221572%_ _%key221560%_))
        (declare (not safe))
        (let ((_%object221581221586%_
               (##unchecked-structure-ref
                _%self206561221568%_
                '1
                '#f
                'delete!))
              (_%method221582221587%_
               (##unchecked-structure-ref
                _%self206561221568%_
                '4
                '#f
                'delete!)))
          (_%method221582221587%_ _%object221581221586%_ _%key221572%_)))))
  (define __HashTable-for-each
    (lambda (_%self206565221529%_ _%proc221530%_)
      (let* ((_%self206565221538%_ _%self206565221529%_)
             (_%proc221542%_ _%proc221530%_))
        (declare (not safe))
        (let ((_%object221551221556%_
               (##unchecked-structure-ref
                _%self206565221538%_
                '1
                '#f
                'for-each))
              (_%method221552221557%_
               (##unchecked-structure-ref
                _%self206565221538%_
                '5
                '#f
                'for-each)))
          (_%method221552221557%_ _%object221551221556%_ _%proc221542%_)))))
  (define ::HashTable-for-each
    (lambda (_%self206566221496%_ _%proc221497%_)
      (let* ((_%self206566221505%_
              (let ((_g223367_ _%self206566221496%_))
                (if (##structure-direct-instance-of? _g223367_ 'HashTable::t)
                    _g223367_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g223367_)))))
             (_%proc221512%_
              (let ((_%val221509%_ _%proc221497%_))
                (if (procedure? _%val221509%_)
                    _%val221509%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val221509%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object221521221526%_
               (##unchecked-structure-ref
                _%self206566221505%_
                '1
                '#f
                'for-each))
              (_%method221522221527%_
               (##unchecked-structure-ref
                _%self206566221505%_
                '5
                '#f
                'for-each)))
          (_%method221522221527%_ _%object221521221526%_ _%proc221512%_)))))
  (define __HashTable-length
    (lambda (_%self206570221470%_)
      (let ((_%self206570221478%_ _%self206570221470%_))
        (declare (not safe))
        (let ((_%object221488221493%_
               (##unchecked-structure-ref _%self206570221478%_ '1 '#f 'length))
              (_%method221489221494%_
               (##unchecked-structure-ref
                _%self206570221478%_
                '6
                '#f
                'length)))
          (_%method221489221494%_ _%object221488221493%_)))))
  (define ::HashTable-length
    (lambda (_%self206571221444%_)
      (let ((_%self206571221452%_
             (let ((_g223368_ _%self206571221444%_))
               (if (##structure-direct-instance-of? _g223368_ 'HashTable::t)
                   _g223368_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223368_))))))
        (declare (not safe))
        (let ((_%object221462221467%_
               (##unchecked-structure-ref _%self206571221452%_ '1 '#f 'length))
              (_%method221463221468%_
               (##unchecked-structure-ref
                _%self206571221452%_
                '6
                '#f
                'length)))
          (_%method221463221468%_ _%object221462221467%_)))))
  (define __HashTable-new__%
    (lambda (_%self206575221404%_ _%size-hint221405%_)
      (let* ((_%self206575221413%_ _%self206575221404%_)
             (_%size-hint221417%_ _%size-hint221405%_))
        (declare (not safe))
        (let ((_%object221426221431%_
               (##unchecked-structure-ref _%self206575221413%_ '1 '#f 'new))
              (_%method221427221432%_
               (##unchecked-structure-ref _%self206575221413%_ '7 '#f 'new)))
          (_%method221427221432%_
           _%object221426221431%_
           _%size-hint221417%_)))))
  (define __HashTable-new__0
    (lambda (_%self206575221437%_)
      (let ((_%size-hint221439%_ '#f))
        (__HashTable-new__% _%self206575221437%_ _%size-hint221439%_))))
  (define __HashTable-new
    (lambda (_g223495_ #!optional (_g223496_ '#!missing-argument))
      (cond ((##eq? _g223496_ '#!missing-argument)
             (__HashTable-new__0 _g223495_))
            (else (__HashTable-new__% _g223495_ _g223496_)))))
  (define ::HashTable-new__%
    (lambda (_%self206576221354%_ _%size-hint221355%_)
      (let* ((_%self206576221364%_
              (let ((_g223369_ _%self206576221354%_))
                (if (##structure-direct-instance-of? _g223369_ 'HashTable::t)
                    _g223369_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g223369_)))))
             (_%size-hint221376%_
              (let ((_%val221368%_ _%size-hint221355%_))
                (if (or (not _%val221368%_) (fixnum? _%val221368%_))
                    _%val221368%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val221368%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object221385221390%_
               (##unchecked-structure-ref _%self206576221364%_ '1 '#f 'new))
              (_%method221386221391%_
               (##unchecked-structure-ref _%self206576221364%_ '7 '#f 'new)))
          (_%method221386221391%_
           _%object221385221390%_
           _%size-hint221376%_)))))
  (define ::HashTable-new__0
    (lambda (_%self206576221396%_)
      (let ((_%size-hint221398%_ '#f))
        (::HashTable-new__% _%self206576221396%_ _%size-hint221398%_))))
  (define ::HashTable-new
    (lambda (_g223497_ #!optional (_g223498_ '#!missing-argument))
      (cond ((##eq? _g223498_ '#!missing-argument)
             (::HashTable-new__0 _g223497_))
            (else (::HashTable-new__% _g223497_ _g223498_)))))
  (define __HashTable-ref
    (lambda (_%self206580221319%_ _%key221320%_ _%default221321%_)
      (let* ((_%self206580221329%_ _%self206580221319%_)
             (_%key221333%_ _%key221320%_)
             (_%default221336%_ _%default221321%_))
        (declare (not safe))
        (let ((_%object221345221350%_
               (##unchecked-structure-ref _%self206580221329%_ '1 '#f 'ref))
              (_%method221346221351%_
               (##unchecked-structure-ref _%self206580221329%_ '8 '#f 'ref)))
          (_%method221346221351%_
           _%object221345221350%_
           _%key221333%_
           _%default221336%_)))))
  (define ::HashTable-ref
    (lambda (_%self206581221285%_ _%key221286%_ _%default221287%_)
      (let* ((_%self206581221295%_
              (let ((_g223370_ _%self206581221285%_))
                (if (##structure-direct-instance-of? _g223370_ 'HashTable::t)
                    _g223370_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g223370_)))))
             (_%key221299%_ _%key221286%_)
             (_%default221302%_ _%default221287%_))
        (declare (not safe))
        (let ((_%object221311221316%_
               (##unchecked-structure-ref _%self206581221295%_ '1 '#f 'ref))
              (_%method221312221317%_
               (##unchecked-structure-ref _%self206581221295%_ '8 '#f 'ref)))
          (_%method221312221317%_
           _%object221311221316%_
           _%key221299%_
           _%default221302%_)))))
  (define __HashTable-set!
    (lambda (_%self206585221251%_ _%key221252%_ _%value221253%_)
      (let* ((_%self206585221261%_ _%self206585221251%_)
             (_%key221265%_ _%key221252%_)
             (_%value221268%_ _%value221253%_))
        (declare (not safe))
        (let ((_%object221277221282%_
               (##unchecked-structure-ref _%self206585221261%_ '1 '#f 'set!))
              (_%method221278221283%_
               (##unchecked-structure-ref _%self206585221261%_ '9 '#f 'set!)))
          (_%method221278221283%_
           _%object221277221282%_
           _%key221265%_
           _%value221268%_)))))
  (define ::HashTable-set!
    (lambda (_%self206586221216%_ _%key221217%_ _%value221218%_)
      (let* ((_%self206586221227%_
              (let ((_g223371_ _%self206586221216%_))
                (if (##structure-direct-instance-of? _g223371_ 'HashTable::t)
                    _g223371_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g223371_)))))
             (_%key221231%_ _%key221217%_)
             (_%value221234%_ _%value221218%_))
        (declare (not safe))
        (let ((_%object221243221248%_
               (##unchecked-structure-ref _%self206586221227%_ '1 '#f 'set!))
              (_%method221244221249%_
               (##unchecked-structure-ref _%self206586221227%_ '9 '#f 'set!)))
          (_%method221244221249%_
           _%object221243221248%_
           _%key221231%_
           _%value221234%_)))))
  (define __HashTable-update!
    (lambda (_%self206590221178%_
             _%key221179%_
             _%proc221180%_
             _%default221181%_)
      (let* ((_%self206590221189%_ _%self206590221178%_)
             (_%key221193%_ _%key221179%_)
             (_%proc221196%_ _%proc221180%_)
             (_%default221199%_ _%default221181%_))
        (declare (not safe))
        (let ((_%object221208221213%_
               (##unchecked-structure-ref
                _%self206590221189%_
                '1
                '#f
                'update!))
              (_%method221209221214%_
               (##unchecked-structure-ref
                _%self206590221189%_
                '10
                '#f
                'update!)))
          (_%method221209221214%_
           _%object221208221213%_
           _%key221193%_
           _%proc221196%_
           _%default221199%_)))))
  (define ::HashTable-update!
    (lambda (_%self206591221134%_
             _%key221135%_
             _%proc221137%_
             _%default221139%_)
      (let* ((_%self206591221148%_
              (let ((_g223372_ _%self206591221134%_))
                (if (##structure-direct-instance-of? _g223372_ 'HashTable::t)
                    _g223372_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g223372_)))))
             (_%key221152%_ _%key221135%_)
             (_%proc221158%_
              (let ((_%val221155%_ _%proc221137%_))
                (if (procedure? _%val221155%_)
                    _%val221155%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val221155%_))
                      '#!void))))
             (_%default221161%_ _%default221139%_))
        (declare (not safe))
        (let ((_%object221170221175%_
               (##unchecked-structure-ref
                _%self206591221148%_
                '1
                '#f
                'update!))
              (_%method221171221176%_
               (##unchecked-structure-ref
                _%self206591221148%_
                '10
                '#f
                'update!)))
          (_%method221171221176%_
           _%object221170221175%_
           _%key221152%_
           _%proc221158%_
           _%default221161%_)))))
  (let* ((_%check221130%_ identity)
         (__tmp223499 (lambda (_%_221132%_) _%check221130%_)))
    (##fast-call
     bind-method!__0
     HashTable::t
     '|[:0:]#Table::check-argument-0|
     __tmp223499))
  (let* ((_%check221124%_ identity)
         (__tmp223500 (lambda (_%_221127%_) _%check221124%_)))
    (##fast-call
     bind-method!__0
     HashTable::t
     '|[:0:]#Table::check-argument-1|
     __tmp223500))
  (define StringTable::t
    (let ((__tmp223501 (cons Table::template::t '())))
      (##fast-call
       make-class-type
       'StringTable::t
       'StringTable
       __tmp223501
       '()
       '((final: . #t) (struct: . #t))
       '#f)))
  (define StringTable::interface
    (let ((__obj223379 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj223379
         StringTable::t
         '((StringTable::clear! Table::template::clear!)
           (StringTable::copy Table::template::copy)
           (StringTable::delete! Table::template::delete!)
           (StringTable::for-each Table::template::for-each)
           (StringTable::length Table::template::length)
           (StringTable::new Table::template::new)
           (StringTable::ref Table::template::ref)
           (StringTable::set! Table::template::set!)
           (StringTable::update! Table::template::update!))))
      __obj223379))
  (let ()
    (##fast-call
     class-type-properties-put!
     StringTable::t
     'interface-descriptor:
     StringTable::interface))
  (define make-StringTable
    (lambda (_%obj221116%_)
      (let ((_g223380_ _%obj221116%_))
        (if (##structure-direct-instance-of? _g223380_ 'StringTable::t)
            _g223380_
            (let ()
              (##fast-call cast-adapt StringTable::interface _g223380_))))))
  (define try-StringTable
    (lambda (_%obj221108%_)
      (let () (##fast-call try-cast StringTable::interface _%obj221108%_))))
  (define StringTable?
    (lambda (_%obj221106%_)
      (let ((__tmp223502 (##type-id StringTable::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj221106%_ __tmp223502))))
  (define is-StringTable?
    (lambda (_%obj221103%_)
      (if (let ()
            (##fast-call satisfies? StringTable::interface _%obj221103%_))
          '#t
          '#f)))
  (define __StringTable-clear!
    (lambda (_%self206713221077%_)
      (let ((_%self206713221085%_ _%self206713221077%_))
        (declare (not safe))
        (let ((_%object221095221100%_
               (##unchecked-structure-ref _%self206713221085%_ '1 '#f 'clear!))
              (_%method221096221101%_
               (##unchecked-structure-ref
                _%self206713221085%_
                '2
                '#f
                'clear!)))
          (_%method221096221101%_ _%object221095221100%_)))))
  (define ::StringTable-clear!
    (lambda (_%self206714221051%_)
      (let ((_%self206714221059%_
             (let ((_g223382_ _%self206714221051%_))
               (if (##structure-direct-instance-of? _g223382_ 'StringTable::t)
                   _g223382_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g223382_))))))
        (declare (not safe))
        (let ((_%object221069221074%_
               (##unchecked-structure-ref _%self206714221059%_ '1 '#f 'clear!))
              (_%method221070221075%_
               (##unchecked-structure-ref
                _%self206714221059%_
                '2
                '#f
                'clear!)))
          (_%method221070221075%_ _%object221069221074%_)))))
  (define __StringTable-copy
    (lambda (_%self206718221025%_)
      (let ((_%self206718221033%_ _%self206718221025%_))
        (declare (not safe))
        (let ((_%object221043221048%_
               (##unchecked-structure-ref _%self206718221033%_ '1 '#f 'copy))
              (_%method221044221049%_
               (##unchecked-structure-ref _%self206718221033%_ '3 '#f 'copy)))
          (_%method221044221049%_ _%object221043221048%_)))))
  (define ::StringTable-copy
    (lambda (_%self206719220999%_)
      (let ((_%self206719221007%_
             (let ((_g223383_ _%self206719220999%_))
               (if (##structure-direct-instance-of? _g223383_ 'StringTable::t)
                   _g223383_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g223383_))))))
        (declare (not safe))
        (let ((_%object221017221022%_
               (##unchecked-structure-ref _%self206719221007%_ '1 '#f 'copy))
              (_%method221018221023%_
               (##unchecked-structure-ref _%self206719221007%_ '3 '#f 'copy)))
          (_%method221018221023%_ _%object221017221022%_)))))
  (define __StringTable-delete!
    (lambda (_%self206723220969%_ _%key220970%_)
      (let* ((_%self206723220978%_ _%self206723220969%_)
             (_%key220982%_ _%key220970%_))
        (declare (not safe))
        (let ((_%object220991220996%_
               (##unchecked-structure-ref
                _%self206723220978%_
                '1
                '#f
                'delete!))
              (_%method220992220997%_
               (##unchecked-structure-ref
                _%self206723220978%_
                '4
                '#f
                'delete!)))
          (_%method220992220997%_ _%object220991220996%_ _%key220982%_)))))
  (define ::StringTable-delete!
    (lambda (_%self206724220936%_ _%key220937%_)
      (let* ((_%self206724220945%_
              (let ((_g223384_ _%self206724220936%_))
                (if (##structure-direct-instance-of? _g223384_ 'StringTable::t)
                    _g223384_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g223384_)))))
             (_%key220952%_
              (let ((_%val220949%_ _%key220937%_))
                (if (string? _%val220949%_)
                    _%val220949%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(string? val)
                         'value:
                         _%val220949%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object220961220966%_
               (##unchecked-structure-ref
                _%self206724220945%_
                '1
                '#f
                'delete!))
              (_%method220962220967%_
               (##unchecked-structure-ref
                _%self206724220945%_
                '4
                '#f
                'delete!)))
          (_%method220962220967%_ _%object220961220966%_ _%key220952%_)))))
  (define __StringTable-for-each
    (lambda (_%self206728220906%_ _%proc220907%_)
      (let* ((_%self206728220915%_ _%self206728220906%_)
             (_%proc220919%_ _%proc220907%_))
        (declare (not safe))
        (let ((_%object220928220933%_
               (##unchecked-structure-ref
                _%self206728220915%_
                '1
                '#f
                'for-each))
              (_%method220929220934%_
               (##unchecked-structure-ref
                _%self206728220915%_
                '5
                '#f
                'for-each)))
          (_%method220929220934%_ _%object220928220933%_ _%proc220919%_)))))
  (define ::StringTable-for-each
    (lambda (_%self206729220873%_ _%proc220874%_)
      (let* ((_%self206729220882%_
              (let ((_g223385_ _%self206729220873%_))
                (if (##structure-direct-instance-of? _g223385_ 'StringTable::t)
                    _g223385_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g223385_)))))
             (_%proc220889%_
              (let ((_%val220886%_ _%proc220874%_))
                (if (procedure? _%val220886%_)
                    _%val220886%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val220886%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object220898220903%_
               (##unchecked-structure-ref
                _%self206729220882%_
                '1
                '#f
                'for-each))
              (_%method220899220904%_
               (##unchecked-structure-ref
                _%self206729220882%_
                '5
                '#f
                'for-each)))
          (_%method220899220904%_ _%object220898220903%_ _%proc220889%_)))))
  (define __StringTable-length
    (lambda (_%self206733220847%_)
      (let ((_%self206733220855%_ _%self206733220847%_))
        (declare (not safe))
        (let ((_%object220865220870%_
               (##unchecked-structure-ref _%self206733220855%_ '1 '#f 'length))
              (_%method220866220871%_
               (##unchecked-structure-ref
                _%self206733220855%_
                '6
                '#f
                'length)))
          (_%method220866220871%_ _%object220865220870%_)))))
  (define ::StringTable-length
    (lambda (_%self206734220821%_)
      (let ((_%self206734220829%_
             (let ((_g223386_ _%self206734220821%_))
               (if (##structure-direct-instance-of? _g223386_ 'StringTable::t)
                   _g223386_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g223386_))))))
        (declare (not safe))
        (let ((_%object220839220844%_
               (##unchecked-structure-ref _%self206734220829%_ '1 '#f 'length))
              (_%method220840220845%_
               (##unchecked-structure-ref
                _%self206734220829%_
                '6
                '#f
                'length)))
          (_%method220840220845%_ _%object220839220844%_)))))
  (define __StringTable-new__%
    (lambda (_%self206738220781%_ _%size-hint220782%_)
      (let* ((_%self206738220790%_ _%self206738220781%_)
             (_%size-hint220794%_ _%size-hint220782%_))
        (declare (not safe))
        (let ((_%object220803220808%_
               (##unchecked-structure-ref _%self206738220790%_ '1 '#f 'new))
              (_%method220804220809%_
               (##unchecked-structure-ref _%self206738220790%_ '7 '#f 'new)))
          (_%method220804220809%_
           _%object220803220808%_
           _%size-hint220794%_)))))
  (define __StringTable-new__0
    (lambda (_%self206738220814%_)
      (let ((_%size-hint220816%_ '#f))
        (__StringTable-new__% _%self206738220814%_ _%size-hint220816%_))))
  (define __StringTable-new
    (lambda (_g223503_ #!optional (_g223504_ '#!missing-argument))
      (cond ((##eq? _g223504_ '#!missing-argument)
             (__StringTable-new__0 _g223503_))
            (else (__StringTable-new__% _g223503_ _g223504_)))))
  (define ::StringTable-new__%
    (lambda (_%self206739220731%_ _%size-hint220732%_)
      (let* ((_%self206739220741%_
              (let ((_g223387_ _%self206739220731%_))
                (if (##structure-direct-instance-of? _g223387_ 'StringTable::t)
                    _g223387_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g223387_)))))
             (_%size-hint220753%_
              (let ((_%val220745%_ _%size-hint220732%_))
                (if (or (not _%val220745%_) (fixnum? _%val220745%_))
                    _%val220745%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val220745%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object220762220767%_
               (##unchecked-structure-ref _%self206739220741%_ '1 '#f 'new))
              (_%method220763220768%_
               (##unchecked-structure-ref _%self206739220741%_ '7 '#f 'new)))
          (_%method220763220768%_
           _%object220762220767%_
           _%size-hint220753%_)))))
  (define ::StringTable-new__0
    (lambda (_%self206739220773%_)
      (let ((_%size-hint220775%_ '#f))
        (::StringTable-new__% _%self206739220773%_ _%size-hint220775%_))))
  (define ::StringTable-new
    (lambda (_g223505_ #!optional (_g223506_ '#!missing-argument))
      (cond ((##eq? _g223506_ '#!missing-argument)
             (::StringTable-new__0 _g223505_))
            (else (::StringTable-new__% _g223505_ _g223506_)))))
  (define __StringTable-ref
    (lambda (_%self206743220696%_ _%key220697%_ _%default220698%_)
      (let* ((_%self206743220706%_ _%self206743220696%_)
             (_%key220710%_ _%key220697%_)
             (_%default220713%_ _%default220698%_))
        (declare (not safe))
        (let ((_%object220722220727%_
               (##unchecked-structure-ref _%self206743220706%_ '1 '#f 'ref))
              (_%method220723220728%_
               (##unchecked-structure-ref _%self206743220706%_ '8 '#f 'ref)))
          (_%method220723220728%_
           _%object220722220727%_
           _%key220710%_
           _%default220713%_)))))
  (define ::StringTable-ref
    (lambda (_%self206744220659%_ _%key220660%_ _%default220661%_)
      (let* ((_%self206744220669%_
              (let ((_g223388_ _%self206744220659%_))
                (if (##structure-direct-instance-of? _g223388_ 'StringTable::t)
                    _g223388_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g223388_)))))
             (_%key220676%_
              (let ((_%val220673%_ _%key220660%_))
                (if (string? _%val220673%_)
                    _%val220673%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(string? val)
                         'value:
                         _%val220673%_))
                      '#!void))))
             (_%default220679%_ _%default220661%_))
        (declare (not safe))
        (let ((_%object220688220693%_
               (##unchecked-structure-ref _%self206744220669%_ '1 '#f 'ref))
              (_%method220689220694%_
               (##unchecked-structure-ref _%self206744220669%_ '8 '#f 'ref)))
          (_%method220689220694%_
           _%object220688220693%_
           _%key220676%_
           _%default220679%_)))))
  (define __StringTable-set!
    (lambda (_%self206748220625%_ _%key220626%_ _%value220627%_)
      (let* ((_%self206748220635%_ _%self206748220625%_)
             (_%key220639%_ _%key220626%_)
             (_%value220642%_ _%value220627%_))
        (declare (not safe))
        (let ((_%object220651220656%_
               (##unchecked-structure-ref _%self206748220635%_ '1 '#f 'set!))
              (_%method220652220657%_
               (##unchecked-structure-ref _%self206748220635%_ '9 '#f 'set!)))
          (_%method220652220657%_
           _%object220651220656%_
           _%key220639%_
           _%value220642%_)))))
  (define ::StringTable-set!
    (lambda (_%self206749220587%_ _%key220588%_ _%value220589%_)
      (let* ((_%self206749220598%_
              (let ((_g223389_ _%self206749220587%_))
                (if (##structure-direct-instance-of? _g223389_ 'StringTable::t)
                    _g223389_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g223389_)))))
             (_%key220605%_
              (let ((_%val220602%_ _%key220588%_))
                (if (string? _%val220602%_)
                    _%val220602%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(string? val)
                         'value:
                         _%val220602%_))
                      '#!void))))
             (_%value220608%_ _%value220589%_))
        (declare (not safe))
        (let ((_%object220617220622%_
               (##unchecked-structure-ref _%self206749220598%_ '1 '#f 'set!))
              (_%method220618220623%_
               (##unchecked-structure-ref _%self206749220598%_ '9 '#f 'set!)))
          (_%method220618220623%_
           _%object220617220622%_
           _%key220605%_
           _%value220608%_)))))
  (define __StringTable-update!
    (lambda (_%self206753220549%_
             _%key220550%_
             _%proc220551%_
             _%default220552%_)
      (let* ((_%self206753220560%_ _%self206753220549%_)
             (_%key220564%_ _%key220550%_)
             (_%proc220567%_ _%proc220551%_)
             (_%default220570%_ _%default220552%_))
        (declare (not safe))
        (let ((_%object220579220584%_
               (##unchecked-structure-ref
                _%self206753220560%_
                '1
                '#f
                'update!))
              (_%method220580220585%_
               (##unchecked-structure-ref
                _%self206753220560%_
                '10
                '#f
                'update!)))
          (_%method220580220585%_
           _%object220579220584%_
           _%key220564%_
           _%proc220567%_
           _%default220570%_)))))
  (define ::StringTable-update!
    (lambda (_%self206754220502%_
             _%key220503%_
             _%proc220505%_
             _%default220507%_)
      (let* ((_%self206754220516%_
              (let ((_g223390_ _%self206754220502%_))
                (if (##structure-direct-instance-of? _g223390_ 'StringTable::t)
                    _g223390_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g223390_)))))
             (_%key220523%_
              (let ((_%val220520%_ _%key220503%_))
                (if (string? _%val220520%_)
                    _%val220520%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(string? val)
                         'value:
                         _%val220520%_))
                      '#!void))))
             (_%proc220529%_
              (let ((_%val220526%_ _%proc220505%_))
                (if (procedure? _%val220526%_)
                    _%val220526%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val220526%_))
                      '#!void))))
             (_%default220532%_ _%default220507%_))
        (declare (not safe))
        (let ((_%object220541220546%_
               (##unchecked-structure-ref
                _%self206754220516%_
                '1
                '#f
                'update!))
              (_%method220542220547%_
               (##unchecked-structure-ref
                _%self206754220516%_
                '10
                '#f
                'update!)))
          (_%method220542220547%_
           _%object220541220546%_
           _%key220523%_
           _%proc220529%_
           _%default220532%_)))))
  (let* ((_%check220498%_
          (lambda (_%x220492%_)
            (let ((_%val220495%_ _%x220492%_))
              (if (string? _%val220495%_)
                  _%val220495%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       'gerbil/runtime/hash
                       'contract:
                       '(string? val)
                       'value:
                       _%val220495%_))
                    '#!void)))))
         (__tmp223507 (lambda (_%_220500%_) _%check220498%_)))
    (##fast-call
     bind-method!__0
     StringTable::t
     '|[:0:]#Table::check-argument-0|
     __tmp223507))
  (let* ((_%check220486%_ identity)
         (__tmp223508 (lambda (_%_220489%_) _%check220486%_)))
    (##fast-call
     bind-method!__0
     StringTable::t
     '|[:0:]#Table::check-argument-1|
     __tmp223508))
  (define SymbolicTable::t
    (let ((__tmp223509 (cons Table::template::t '())))
      (##fast-call
       make-class-type
       'SymbolicTable::t
       'SymbolicTable
       __tmp223509
       '()
       '((final: . #t) (struct: . #t))
       '#f)))
  (define SymbolicTable::interface
    (let ((__obj223397 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj223397
         SymbolicTable::t
         '((SymbolicTable::clear! Table::template::clear!)
           (SymbolicTable::copy Table::template::copy)
           (SymbolicTable::delete! Table::template::delete!)
           (SymbolicTable::for-each Table::template::for-each)
           (SymbolicTable::length Table::template::length)
           (SymbolicTable::new Table::template::new)
           (SymbolicTable::ref Table::template::ref)
           (SymbolicTable::set! Table::template::set!)
           (SymbolicTable::update! Table::template::update!))))
      __obj223397))
  (let ()
    (##fast-call
     class-type-properties-put!
     SymbolicTable::t
     'interface-descriptor:
     SymbolicTable::interface))
  (define make-SymbolicTable
    (lambda (_%obj220478%_)
      (let ((_g223398_ _%obj220478%_))
        (if (##structure-direct-instance-of? _g223398_ 'SymbolicTable::t)
            _g223398_
            (let ()
              (##fast-call cast-adapt SymbolicTable::interface _g223398_))))))
  (define try-SymbolicTable
    (lambda (_%obj220470%_)
      (let () (##fast-call try-cast SymbolicTable::interface _%obj220470%_))))
  (define SymbolicTable?
    (lambda (_%obj220468%_)
      (let ((__tmp223510 (##type-id SymbolicTable::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj220468%_ __tmp223510))))
  (define is-SymbolicTable?
    (lambda (_%obj220465%_)
      (if (let ()
            (##fast-call satisfies? SymbolicTable::interface _%obj220465%_))
          '#t
          '#f)))
  (define __SymbolicTable-clear!
    (lambda (_%self206876220439%_)
      (let ((_%self206876220447%_ _%self206876220439%_))
        (declare (not safe))
        (let ((_%object220457220462%_
               (##unchecked-structure-ref _%self206876220447%_ '1 '#f 'clear!))
              (_%method220458220463%_
               (##unchecked-structure-ref
                _%self206876220447%_
                '2
                '#f
                'clear!)))
          (_%method220458220463%_ _%object220457220462%_)))))
  (define ::SymbolicTable-clear!
    (lambda (_%self206877220413%_)
      (let ((_%self206877220421%_
             (let ((_g223400_ _%self206877220413%_))
               (if (##structure-direct-instance-of?
                    _g223400_
                    'SymbolicTable::t)
                   _g223400_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g223400_))))))
        (declare (not safe))
        (let ((_%object220431220436%_
               (##unchecked-structure-ref _%self206877220421%_ '1 '#f 'clear!))
              (_%method220432220437%_
               (##unchecked-structure-ref
                _%self206877220421%_
                '2
                '#f
                'clear!)))
          (_%method220432220437%_ _%object220431220436%_)))))
  (define __SymbolicTable-copy
    (lambda (_%self206881220387%_)
      (let ((_%self206881220395%_ _%self206881220387%_))
        (declare (not safe))
        (let ((_%object220405220410%_
               (##unchecked-structure-ref _%self206881220395%_ '1 '#f 'copy))
              (_%method220406220411%_
               (##unchecked-structure-ref _%self206881220395%_ '3 '#f 'copy)))
          (_%method220406220411%_ _%object220405220410%_)))))
  (define ::SymbolicTable-copy
    (lambda (_%self206882220361%_)
      (let ((_%self206882220369%_
             (let ((_g223401_ _%self206882220361%_))
               (if (##structure-direct-instance-of?
                    _g223401_
                    'SymbolicTable::t)
                   _g223401_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g223401_))))))
        (declare (not safe))
        (let ((_%object220379220384%_
               (##unchecked-structure-ref _%self206882220369%_ '1 '#f 'copy))
              (_%method220380220385%_
               (##unchecked-structure-ref _%self206882220369%_ '3 '#f 'copy)))
          (_%method220380220385%_ _%object220379220384%_)))))
  (define __SymbolicTable-delete!
    (lambda (_%self206886220331%_ _%key220332%_)
      (let* ((_%self206886220340%_ _%self206886220331%_)
             (_%key220344%_ _%key220332%_))
        (declare (not safe))
        (let ((_%object220353220358%_
               (##unchecked-structure-ref
                _%self206886220340%_
                '1
                '#f
                'delete!))
              (_%method220354220359%_
               (##unchecked-structure-ref
                _%self206886220340%_
                '4
                '#f
                'delete!)))
          (_%method220354220359%_ _%object220353220358%_ _%key220344%_)))))
  (define ::SymbolicTable-delete!
    (lambda (_%self206887220298%_ _%key220299%_)
      (let* ((_%self206887220307%_
              (let ((_g223402_ _%self206887220298%_))
                (if (##structure-direct-instance-of?
                     _g223402_
                     'SymbolicTable::t)
                    _g223402_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g223402_)))))
             (_%key220314%_
              (let ((_%val220311%_ _%key220299%_))
                (if (let () (##fast-call symbolic? _%val220311%_))
                    _%val220311%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val220311%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object220323220328%_
               (##unchecked-structure-ref
                _%self206887220307%_
                '1
                '#f
                'delete!))
              (_%method220324220329%_
               (##unchecked-structure-ref
                _%self206887220307%_
                '4
                '#f
                'delete!)))
          (_%method220324220329%_ _%object220323220328%_ _%key220314%_)))))
  (define __SymbolicTable-for-each
    (lambda (_%self206891220268%_ _%proc220269%_)
      (let* ((_%self206891220277%_ _%self206891220268%_)
             (_%proc220281%_ _%proc220269%_))
        (declare (not safe))
        (let ((_%object220290220295%_
               (##unchecked-structure-ref
                _%self206891220277%_
                '1
                '#f
                'for-each))
              (_%method220291220296%_
               (##unchecked-structure-ref
                _%self206891220277%_
                '5
                '#f
                'for-each)))
          (_%method220291220296%_ _%object220290220295%_ _%proc220281%_)))))
  (define ::SymbolicTable-for-each
    (lambda (_%self206892220235%_ _%proc220236%_)
      (let* ((_%self206892220244%_
              (let ((_g223403_ _%self206892220235%_))
                (if (##structure-direct-instance-of?
                     _g223403_
                     'SymbolicTable::t)
                    _g223403_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g223403_)))))
             (_%proc220251%_
              (let ((_%val220248%_ _%proc220236%_))
                (if (procedure? _%val220248%_)
                    _%val220248%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val220248%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object220260220265%_
               (##unchecked-structure-ref
                _%self206892220244%_
                '1
                '#f
                'for-each))
              (_%method220261220266%_
               (##unchecked-structure-ref
                _%self206892220244%_
                '5
                '#f
                'for-each)))
          (_%method220261220266%_ _%object220260220265%_ _%proc220251%_)))))
  (define __SymbolicTable-length
    (lambda (_%self206896220209%_)
      (let ((_%self206896220217%_ _%self206896220209%_))
        (declare (not safe))
        (let ((_%object220227220232%_
               (##unchecked-structure-ref _%self206896220217%_ '1 '#f 'length))
              (_%method220228220233%_
               (##unchecked-structure-ref
                _%self206896220217%_
                '6
                '#f
                'length)))
          (_%method220228220233%_ _%object220227220232%_)))))
  (define ::SymbolicTable-length
    (lambda (_%self206897220183%_)
      (let ((_%self206897220191%_
             (let ((_g223404_ _%self206897220183%_))
               (if (##structure-direct-instance-of?
                    _g223404_
                    'SymbolicTable::t)
                   _g223404_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g223404_))))))
        (declare (not safe))
        (let ((_%object220201220206%_
               (##unchecked-structure-ref _%self206897220191%_ '1 '#f 'length))
              (_%method220202220207%_
               (##unchecked-structure-ref
                _%self206897220191%_
                '6
                '#f
                'length)))
          (_%method220202220207%_ _%object220201220206%_)))))
  (define __SymbolicTable-new__%
    (lambda (_%self206901220143%_ _%size-hint220144%_)
      (let* ((_%self206901220152%_ _%self206901220143%_)
             (_%size-hint220156%_ _%size-hint220144%_))
        (declare (not safe))
        (let ((_%object220165220170%_
               (##unchecked-structure-ref _%self206901220152%_ '1 '#f 'new))
              (_%method220166220171%_
               (##unchecked-structure-ref _%self206901220152%_ '7 '#f 'new)))
          (_%method220166220171%_
           _%object220165220170%_
           _%size-hint220156%_)))))
  (define __SymbolicTable-new__0
    (lambda (_%self206901220176%_)
      (let ((_%size-hint220178%_ '#f))
        (__SymbolicTable-new__% _%self206901220176%_ _%size-hint220178%_))))
  (define __SymbolicTable-new
    (lambda (_g223511_ #!optional (_g223512_ '#!missing-argument))
      (cond ((##eq? _g223512_ '#!missing-argument)
             (__SymbolicTable-new__0 _g223511_))
            (else (__SymbolicTable-new__% _g223511_ _g223512_)))))
  (define ::SymbolicTable-new__%
    (lambda (_%self206902220093%_ _%size-hint220094%_)
      (let* ((_%self206902220103%_
              (let ((_g223405_ _%self206902220093%_))
                (if (##structure-direct-instance-of?
                     _g223405_
                     'SymbolicTable::t)
                    _g223405_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g223405_)))))
             (_%size-hint220115%_
              (let ((_%val220107%_ _%size-hint220094%_))
                (if (or (not _%val220107%_) (fixnum? _%val220107%_))
                    _%val220107%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val220107%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object220124220129%_
               (##unchecked-structure-ref _%self206902220103%_ '1 '#f 'new))
              (_%method220125220130%_
               (##unchecked-structure-ref _%self206902220103%_ '7 '#f 'new)))
          (_%method220125220130%_
           _%object220124220129%_
           _%size-hint220115%_)))))
  (define ::SymbolicTable-new__0
    (lambda (_%self206902220135%_)
      (let ((_%size-hint220137%_ '#f))
        (::SymbolicTable-new__% _%self206902220135%_ _%size-hint220137%_))))
  (define ::SymbolicTable-new
    (lambda (_g223513_ #!optional (_g223514_ '#!missing-argument))
      (cond ((##eq? _g223514_ '#!missing-argument)
             (::SymbolicTable-new__0 _g223513_))
            (else (::SymbolicTable-new__% _g223513_ _g223514_)))))
  (define __SymbolicTable-ref
    (lambda (_%self206906220058%_ _%key220059%_ _%default220060%_)
      (let* ((_%self206906220068%_ _%self206906220058%_)
             (_%key220072%_ _%key220059%_)
             (_%default220075%_ _%default220060%_))
        (declare (not safe))
        (let ((_%object220084220089%_
               (##unchecked-structure-ref _%self206906220068%_ '1 '#f 'ref))
              (_%method220085220090%_
               (##unchecked-structure-ref _%self206906220068%_ '8 '#f 'ref)))
          (_%method220085220090%_
           _%object220084220089%_
           _%key220072%_
           _%default220075%_)))))
  (define ::SymbolicTable-ref
    (lambda (_%self206907220021%_ _%key220022%_ _%default220023%_)
      (let* ((_%self206907220031%_
              (let ((_g223406_ _%self206907220021%_))
                (if (##structure-direct-instance-of?
                     _g223406_
                     'SymbolicTable::t)
                    _g223406_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g223406_)))))
             (_%key220038%_
              (let ((_%val220035%_ _%key220022%_))
                (if (let () (##fast-call symbolic? _%val220035%_))
                    _%val220035%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val220035%_))
                      '#!void))))
             (_%default220041%_ _%default220023%_))
        (declare (not safe))
        (let ((_%object220050220055%_
               (##unchecked-structure-ref _%self206907220031%_ '1 '#f 'ref))
              (_%method220051220056%_
               (##unchecked-structure-ref _%self206907220031%_ '8 '#f 'ref)))
          (_%method220051220056%_
           _%object220050220055%_
           _%key220038%_
           _%default220041%_)))))
  (define __SymbolicTable-set!
    (lambda (_%self206911219987%_ _%key219988%_ _%value219989%_)
      (let* ((_%self206911219997%_ _%self206911219987%_)
             (_%key220001%_ _%key219988%_)
             (_%value220004%_ _%value219989%_))
        (declare (not safe))
        (let ((_%object220013220018%_
               (##unchecked-structure-ref _%self206911219997%_ '1 '#f 'set!))
              (_%method220014220019%_
               (##unchecked-structure-ref _%self206911219997%_ '9 '#f 'set!)))
          (_%method220014220019%_
           _%object220013220018%_
           _%key220001%_
           _%value220004%_)))))
  (define ::SymbolicTable-set!
    (lambda (_%self206912219949%_ _%key219950%_ _%value219951%_)
      (let* ((_%self206912219960%_
              (let ((_g223407_ _%self206912219949%_))
                (if (##structure-direct-instance-of?
                     _g223407_
                     'SymbolicTable::t)
                    _g223407_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g223407_)))))
             (_%key219967%_
              (let ((_%val219964%_ _%key219950%_))
                (if (let () (##fast-call symbolic? _%val219964%_))
                    _%val219964%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val219964%_))
                      '#!void))))
             (_%value219970%_ _%value219951%_))
        (declare (not safe))
        (let ((_%object219979219984%_
               (##unchecked-structure-ref _%self206912219960%_ '1 '#f 'set!))
              (_%method219980219985%_
               (##unchecked-structure-ref _%self206912219960%_ '9 '#f 'set!)))
          (_%method219980219985%_
           _%object219979219984%_
           _%key219967%_
           _%value219970%_)))))
  (define __SymbolicTable-update!
    (lambda (_%self206916219911%_
             _%key219912%_
             _%proc219913%_
             _%default219914%_)
      (let* ((_%self206916219922%_ _%self206916219911%_)
             (_%key219926%_ _%key219912%_)
             (_%proc219929%_ _%proc219913%_)
             (_%default219932%_ _%default219914%_))
        (declare (not safe))
        (let ((_%object219941219946%_
               (##unchecked-structure-ref
                _%self206916219922%_
                '1
                '#f
                'update!))
              (_%method219942219947%_
               (##unchecked-structure-ref
                _%self206916219922%_
                '10
                '#f
                'update!)))
          (_%method219942219947%_
           _%object219941219946%_
           _%key219926%_
           _%proc219929%_
           _%default219932%_)))))
  (define ::SymbolicTable-update!
    (lambda (_%self206917219864%_
             _%key219865%_
             _%proc219867%_
             _%default219869%_)
      (let* ((_%self206917219878%_
              (let ((_g223408_ _%self206917219864%_))
                (if (##structure-direct-instance-of?
                     _g223408_
                     'SymbolicTable::t)
                    _g223408_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g223408_)))))
             (_%key219885%_
              (let ((_%val219882%_ _%key219865%_))
                (if (let () (##fast-call symbolic? _%val219882%_))
                    _%val219882%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val219882%_))
                      '#!void))))
             (_%proc219891%_
              (let ((_%val219888%_ _%proc219867%_))
                (if (procedure? _%val219888%_)
                    _%val219888%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val219888%_))
                      '#!void))))
             (_%default219894%_ _%default219869%_))
        (declare (not safe))
        (let ((_%object219903219908%_
               (##unchecked-structure-ref
                _%self206917219878%_
                '1
                '#f
                'update!))
              (_%method219904219909%_
               (##unchecked-structure-ref
                _%self206917219878%_
                '10
                '#f
                'update!)))
          (_%method219904219909%_
           _%object219903219908%_
           _%key219885%_
           _%proc219891%_
           _%default219894%_)))))
  (let* ((_%check219860%_
          (lambda (_%x219854%_)
            (let ((_%val219857%_ _%x219854%_))
              (if (let () (##fast-call symbolic? _%val219857%_))
                  _%val219857%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       'gerbil/runtime/hash
                       'contract:
                       '(symbolic? val)
                       'value:
                       _%val219857%_))
                    '#!void)))))
         (__tmp223515 (lambda (_%_219862%_) _%check219860%_)))
    (##fast-call
     bind-method!__0
     SymbolicTable::t
     '|[:0:]#Table::check-argument-0|
     __tmp223515))
  (let* ((_%check219848%_ identity)
         (__tmp223516 (lambda (_%_219851%_) _%check219848%_)))
    (##fast-call
     bind-method!__0
     SymbolicTable::t
     '|[:0:]#Table::check-argument-1|
     __tmp223516))
  (define Locker::t
    (let ((__tmp223517 (cons interface-instance::t '())))
      (##fast-call
       make-class-type
       'Locker::t
       'Locker
       __tmp223517
       '(read-lock! read-unlock! write-lock! write-unlock!)
       '((final: . #t) (struct: . #t))
       '#f)))
  (define Locker::interface
    (let ((__obj223409 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj223409
         Locker::t
         '((Locker::read-lock!)
           (Locker::read-unlock!)
           (Locker::write-lock!)
           (Locker::write-unlock!))))
      __obj223409))
  (let ()
    (##fast-call
     class-type-properties-put!
     Locker::t
     'interface-descriptor:
     Locker::interface))
  (define make-Locker
    (lambda (_%obj219840%_)
      (let ((_g223410_ _%obj219840%_))
        (if (##structure-direct-instance-of? _g223410_ 'Locker::t)
            _g223410_
            (let () (##fast-call cast-adapt Locker::interface _g223410_))))))
  (define try-Locker
    (lambda (_%obj219832%_)
      (let () (##fast-call try-cast Locker::interface _%obj219832%_))))
  (define Locker?
    (lambda (_%obj219830%_)
      (let ((__tmp223518 (##type-id Locker::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj219830%_ __tmp223518))))
  (define is-Locker?
    (lambda (_%obj219827%_)
      (if (let () (##fast-call satisfies? Locker::interface _%obj219827%_))
          '#t
          '#f)))
  (define __Locker-read-lock!
    (lambda (_%self206925219801%_)
      (let ((_%self206925219809%_ _%self206925219801%_))
        (declare (not safe))
        (let ((_%object219819219824%_
               (##unchecked-structure-ref
                _%self206925219809%_
                '1
                '#f
                'read-lock!))
              (_%method219820219825%_
               (##unchecked-structure-ref
                _%self206925219809%_
                '2
                '#f
                'read-lock!)))
          (_%method219820219825%_ _%object219819219824%_)))))
  (define ::Locker-read-lock!
    (lambda (_%self206926219775%_)
      (let ((_%self206926219783%_
             (let ((_g223412_ _%self206926219775%_))
               (if (##structure-direct-instance-of? _g223412_ 'Locker::t)
                   _g223412_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g223412_))))))
        (declare (not safe))
        (let ((_%object219793219798%_
               (##unchecked-structure-ref
                _%self206926219783%_
                '1
                '#f
                'read-lock!))
              (_%method219794219799%_
               (##unchecked-structure-ref
                _%self206926219783%_
                '2
                '#f
                'read-lock!)))
          (_%method219794219799%_ _%object219793219798%_)))))
  (define __Locker-read-unlock!
    (lambda (_%self206930219749%_)
      (let ((_%self206930219757%_ _%self206930219749%_))
        (declare (not safe))
        (let ((_%object219767219772%_
               (##unchecked-structure-ref
                _%self206930219757%_
                '1
                '#f
                'read-unlock!))
              (_%method219768219773%_
               (##unchecked-structure-ref
                _%self206930219757%_
                '3
                '#f
                'read-unlock!)))
          (_%method219768219773%_ _%object219767219772%_)))))
  (define ::Locker-read-unlock!
    (lambda (_%self206931219723%_)
      (let ((_%self206931219731%_
             (let ((_g223413_ _%self206931219723%_))
               (if (##structure-direct-instance-of? _g223413_ 'Locker::t)
                   _g223413_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g223413_))))))
        (declare (not safe))
        (let ((_%object219741219746%_
               (##unchecked-structure-ref
                _%self206931219731%_
                '1
                '#f
                'read-unlock!))
              (_%method219742219747%_
               (##unchecked-structure-ref
                _%self206931219731%_
                '3
                '#f
                'read-unlock!)))
          (_%method219742219747%_ _%object219741219746%_)))))
  (define __Locker-write-lock!
    (lambda (_%self206935219697%_)
      (let ((_%self206935219705%_ _%self206935219697%_))
        (declare (not safe))
        (let ((_%object219715219720%_
               (##unchecked-structure-ref
                _%self206935219705%_
                '1
                '#f
                'write-lock!))
              (_%method219716219721%_
               (##unchecked-structure-ref
                _%self206935219705%_
                '4
                '#f
                'write-lock!)))
          (_%method219716219721%_ _%object219715219720%_)))))
  (define ::Locker-write-lock!
    (lambda (_%self206936219671%_)
      (let ((_%self206936219679%_
             (let ((_g223414_ _%self206936219671%_))
               (if (##structure-direct-instance-of? _g223414_ 'Locker::t)
                   _g223414_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g223414_))))))
        (declare (not safe))
        (let ((_%object219689219694%_
               (##unchecked-structure-ref
                _%self206936219679%_
                '1
                '#f
                'write-lock!))
              (_%method219690219695%_
               (##unchecked-structure-ref
                _%self206936219679%_
                '4
                '#f
                'write-lock!)))
          (_%method219690219695%_ _%object219689219694%_)))))
  (define __Locker-write-unlock!
    (lambda (_%self206940219645%_)
      (let ((_%self206940219653%_ _%self206940219645%_))
        (declare (not safe))
        (let ((_%object219663219668%_
               (##unchecked-structure-ref
                _%self206940219653%_
                '1
                '#f
                'write-unlock!))
              (_%method219664219669%_
               (##unchecked-structure-ref
                _%self206940219653%_
                '5
                '#f
                'write-unlock!)))
          (_%method219664219669%_ _%object219663219668%_)))))
  (define ::Locker-write-unlock!
    (lambda (_%self206941219619%_)
      (let ((_%self206941219627%_
             (let ((_g223415_ _%self206941219619%_))
               (if (##structure-direct-instance-of? _g223415_ 'Locker::t)
                   _g223415_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g223415_))))))
        (declare (not safe))
        (let ((_%object219637219642%_
               (##unchecked-structure-ref
                _%self206941219627%_
                '1
                '#f
                'write-unlock!))
              (_%method219638219643%_
               (##unchecked-structure-ref
                _%self206941219627%_
                '5
                '#f
                'write-unlock!)))
          (_%method219638219643%_ _%object219637219642%_)))))
  (let* ((_%klass219588%_ __table::t)
         (_%id219591%_ 'Table::template::ref)
         (_%proc219594%_ raw-table-ref)
         (_%rebind?219597%_ '#f)
         (_%id219604%_ (let ((_%val219601%_ _%id219591%_)) _%val219601%_))
         (_%proc219615%_ (let ((_%val219612%_ _%proc219594%_)) _%val219612%_)))
    (##fast-call
     __bind-method!__%
     _%klass219588%_
     _%id219604%_
     _%proc219615%_
     _%rebind?219597%_))
  (let* ((_%klass219557%_ __table::t)
         (_%id219560%_ 'Table::template::set!)
         (_%proc219563%_ raw-table-set!)
         (_%rebind?219566%_ '#f)
         (_%id219573%_ (let ((_%val219570%_ _%id219560%_)) _%val219570%_))
         (_%proc219584%_ (let ((_%val219581%_ _%proc219563%_)) _%val219581%_)))
    (##fast-call
     __bind-method!__%
     _%klass219557%_
     _%id219573%_
     _%proc219584%_
     _%rebind?219566%_))
  (let* ((_%klass219526%_ __table::t)
         (_%id219529%_ 'Table::template::update!)
         (_%proc219532%_ raw-table-update!)
         (_%rebind?219535%_ '#f)
         (_%id219542%_ (let ((_%val219539%_ _%id219529%_)) _%val219539%_))
         (_%proc219553%_ (let ((_%val219550%_ _%proc219532%_)) _%val219550%_)))
    (##fast-call
     __bind-method!__%
     _%klass219526%_
     _%id219542%_
     _%proc219553%_
     _%rebind?219535%_))
  (let* ((_%klass219495%_ __table::t)
         (_%id219498%_ 'Table::template::delete!)
         (_%proc219501%_ raw-table-delete!)
         (_%rebind?219504%_ '#f)
         (_%id219511%_ (let ((_%val219508%_ _%id219498%_)) _%val219508%_))
         (_%proc219522%_ (let ((_%val219519%_ _%proc219501%_)) _%val219519%_)))
    (##fast-call
     __bind-method!__%
     _%klass219495%_
     _%id219511%_
     _%proc219522%_
     _%rebind?219504%_))
  (let* ((_%klass219464%_ __table::t)
         (_%id219467%_ 'Table::template::for-each)
         (_%proc219470%_ raw-table-for-each)
         (_%rebind?219473%_ '#f)
         (_%id219480%_ (let ((_%val219477%_ _%id219467%_)) _%val219477%_))
         (_%proc219491%_ (let ((_%val219488%_ _%proc219470%_)) _%val219488%_)))
    (##fast-call
     __bind-method!__%
     _%klass219464%_
     _%id219480%_
     _%proc219491%_
     _%rebind?219473%_))
  (let* ((_%klass219433%_ __table::t)
         (_%id219436%_ 'Table::template::length)
         (_%proc219439%_ &raw-table-count)
         (_%rebind?219442%_ '#f)
         (_%id219449%_ (let ((_%val219446%_ _%id219436%_)) _%val219446%_))
         (_%proc219460%_ (let ((_%val219457%_ _%proc219439%_)) _%val219457%_)))
    (##fast-call
     __bind-method!__%
     _%klass219433%_
     _%id219449%_
     _%proc219460%_
     _%rebind?219442%_))
  (let* ((_%klass219402%_ __table::t)
         (_%id219405%_ 'Table::template::copy)
         (_%proc219408%_ raw-table-copy)
         (_%rebind?219411%_ '#f)
         (_%id219418%_ (let ((_%val219415%_ _%id219405%_)) _%val219415%_))
         (_%proc219429%_ (let ((_%val219426%_ _%proc219408%_)) _%val219426%_)))
    (##fast-call
     __bind-method!__%
     _%klass219402%_
     _%id219418%_
     _%proc219429%_
     _%rebind?219411%_))
  (let* ((_%klass219371%_ __table::t)
         (_%id219374%_ 'Table::template::new)
         (_%proc219377%_ raw-table-new)
         (_%rebind?219380%_ '#f)
         (_%id219387%_ (let ((_%val219384%_ _%id219374%_)) _%val219384%_))
         (_%proc219398%_ (let ((_%val219395%_ _%proc219377%_)) _%val219395%_)))
    (##fast-call
     __bind-method!__%
     _%klass219371%_
     _%id219387%_
     _%proc219398%_
     _%rebind?219380%_))
  (let* ((_%klass219340%_ __table::t)
         (_%id219343%_ 'Table::template::clear!)
         (_%proc219346%_ raw-table-clear!)
         (_%rebind?219349%_ '#f)
         (_%id219356%_ (let ((_%val219353%_ _%id219343%_)) _%val219353%_))
         (_%proc219367%_ (let ((_%val219364%_ _%proc219346%_)) _%val219364%_)))
    (##fast-call
     __bind-method!__%
     _%klass219340%_
     _%id219356%_
     _%proc219367%_
     _%rebind?219349%_))
  (let* ((_%klass219309%_ __gc-table::t)
         (_%id219312%_ 'Table::template::ref)
         (_%proc219315%_ gc-table-ref)
         (_%rebind?219318%_ '#f)
         (_%id219325%_ (let ((_%val219322%_ _%id219312%_)) _%val219322%_))
         (_%proc219336%_ (let ((_%val219333%_ _%proc219315%_)) _%val219333%_)))
    (##fast-call
     __bind-method!__%
     _%klass219309%_
     _%id219325%_
     _%proc219336%_
     _%rebind?219318%_))
  (let* ((_%klass219278%_ __gc-table::t)
         (_%id219281%_ 'Table::template::set!)
         (_%proc219284%_ gc-table-set!)
         (_%rebind?219287%_ '#f)
         (_%id219294%_ (let ((_%val219291%_ _%id219281%_)) _%val219291%_))
         (_%proc219305%_ (let ((_%val219302%_ _%proc219284%_)) _%val219302%_)))
    (##fast-call
     __bind-method!__%
     _%klass219278%_
     _%id219294%_
     _%proc219305%_
     _%rebind?219287%_))
  (let* ((_%klass219247%_ __gc-table::t)
         (_%id219250%_ 'Table::template::update!)
         (_%proc219253%_ gc-table-update!)
         (_%rebind?219256%_ '#f)
         (_%id219263%_ (let ((_%val219260%_ _%id219250%_)) _%val219260%_))
         (_%proc219274%_ (let ((_%val219271%_ _%proc219253%_)) _%val219271%_)))
    (##fast-call
     __bind-method!__%
     _%klass219247%_
     _%id219263%_
     _%proc219274%_
     _%rebind?219256%_))
  (let* ((_%klass219216%_ __gc-table::t)
         (_%id219219%_ 'Table::template::delete!)
         (_%proc219222%_ gc-table-delete!)
         (_%rebind?219225%_ '#f)
         (_%id219232%_ (let ((_%val219229%_ _%id219219%_)) _%val219229%_))
         (_%proc219243%_ (let ((_%val219240%_ _%proc219222%_)) _%val219240%_)))
    (##fast-call
     __bind-method!__%
     _%klass219216%_
     _%id219232%_
     _%proc219243%_
     _%rebind?219225%_))
  (let* ((_%klass219185%_ __gc-table::t)
         (_%id219188%_ 'Table::template::for-each)
         (_%proc219191%_ gc-table-for-each)
         (_%rebind?219194%_ '#f)
         (_%id219201%_ (let ((_%val219198%_ _%id219188%_)) _%val219198%_))
         (_%proc219212%_ (let ((_%val219209%_ _%proc219191%_)) _%val219209%_)))
    (##fast-call
     __bind-method!__%
     _%klass219185%_
     _%id219201%_
     _%proc219212%_
     _%rebind?219194%_))
  (let* ((_%klass219154%_ __gc-table::t)
         (_%id219157%_ 'Table::template::length)
         (_%proc219160%_ gc-table-length)
         (_%rebind?219163%_ '#f)
         (_%id219170%_ (let ((_%val219167%_ _%id219157%_)) _%val219167%_))
         (_%proc219181%_ (let ((_%val219178%_ _%proc219160%_)) _%val219178%_)))
    (##fast-call
     __bind-method!__%
     _%klass219154%_
     _%id219170%_
     _%proc219181%_
     _%rebind?219163%_))
  (let* ((_%klass219123%_ __gc-table::t)
         (_%id219126%_ 'Table::template::copy)
         (_%proc219129%_ gc-table-copy)
         (_%rebind?219132%_ '#f)
         (_%id219139%_ (let ((_%val219136%_ _%id219126%_)) _%val219136%_))
         (_%proc219150%_ (let ((_%val219147%_ _%proc219129%_)) _%val219147%_)))
    (##fast-call
     __bind-method!__%
     _%klass219123%_
     _%id219139%_
     _%proc219150%_
     _%rebind?219132%_))
  (let* ((_%klass219092%_ __gc-table::t)
         (_%id219095%_ 'Table::template::new)
         (_%proc219098%_ gc-table-new)
         (_%rebind?219101%_ '#f)
         (_%id219108%_ (let ((_%val219105%_ _%id219095%_)) _%val219105%_))
         (_%proc219119%_ (let ((_%val219116%_ _%proc219098%_)) _%val219116%_)))
    (##fast-call
     __bind-method!__%
     _%klass219092%_
     _%id219108%_
     _%proc219119%_
     _%rebind?219101%_))
  (let* ((_%klass219061%_ __gc-table::t)
         (_%id219064%_ 'Table::template::clear!)
         (_%proc219067%_ gc-table-clear!)
         (_%rebind?219070%_ '#f)
         (_%id219077%_ (let ((_%val219074%_ _%id219064%_)) _%val219074%_))
         (_%proc219088%_ (let ((_%val219085%_ _%proc219067%_)) _%val219085%_)))
    (##fast-call
     __bind-method!__%
     _%klass219061%_
     _%id219077%_
     _%proc219088%_
     _%rebind?219070%_))
  (define gambit-table-update!
    (lambda (_%table219054%_ _%key219055%_ _%update219056%_ _%default219057%_)
      (let ((_%result219059%_
             (table-ref _%table219054%_ _%key219055%_ _%default219057%_)))
        (table-set!
         _%table219054%_
         _%key219055%_
         (_%update219056%_ _%result219059%_)))))
  (define gambit-table-for-each
    (lambda (_%table219051%_ _%proc219052%_)
      (table-for-each _%proc219052%_ _%table219051%_)))
  (define gambit-table-clear!
    (lambda (_%table219049%_)
      (##unchecked-structure-set! _%table219049%_ '0 '5 '#f '#f)))
  (let* ((_%klass219018%_ (macro-type-table))
         (_%id219021%_ 'Table::template::ref)
         (_%proc219024%_ table-ref)
         (_%rebind?219027%_ '#f)
         (_%id219034%_ (let ((_%val219031%_ _%id219021%_)) _%val219031%_))
         (_%proc219045%_ (let ((_%val219042%_ _%proc219024%_)) _%val219042%_)))
    (##fast-call
     __bind-method!__%
     _%klass219018%_
     _%id219034%_
     _%proc219045%_
     _%rebind?219027%_))
  (let* ((_%klass218987%_ (macro-type-table))
         (_%id218990%_ 'Table::template::set!)
         (_%proc218993%_ table-set!)
         (_%rebind?218996%_ '#f)
         (_%id219003%_ (let ((_%val219000%_ _%id218990%_)) _%val219000%_))
         (_%proc219014%_ (let ((_%val219011%_ _%proc218993%_)) _%val219011%_)))
    (##fast-call
     __bind-method!__%
     _%klass218987%_
     _%id219003%_
     _%proc219014%_
     _%rebind?218996%_))
  (let* ((_%klass218956%_ (macro-type-table))
         (_%id218959%_ 'Table::template::update!)
         (_%proc218962%_ gambit-table-update!)
         (_%rebind?218965%_ '#f)
         (_%id218972%_ (let ((_%val218969%_ _%id218959%_)) _%val218969%_))
         (_%proc218983%_ (let ((_%val218980%_ _%proc218962%_)) _%val218980%_)))
    (##fast-call
     __bind-method!__%
     _%klass218956%_
     _%id218972%_
     _%proc218983%_
     _%rebind?218965%_))
  (let* ((_%klass218925%_ (macro-type-table))
         (_%id218928%_ 'Table::template::delete!)
         (_%proc218931%_ table-set!)
         (_%rebind?218934%_ '#f)
         (_%id218941%_ (let ((_%val218938%_ _%id218928%_)) _%val218938%_))
         (_%proc218952%_ (let ((_%val218949%_ _%proc218931%_)) _%val218949%_)))
    (##fast-call
     __bind-method!__%
     _%klass218925%_
     _%id218941%_
     _%proc218952%_
     _%rebind?218934%_))
  (let* ((_%klass218894%_ (macro-type-table))
         (_%id218897%_ 'Table::template::for-each)
         (_%proc218900%_ gambit-table-for-each)
         (_%rebind?218903%_ '#f)
         (_%id218910%_ (let ((_%val218907%_ _%id218897%_)) _%val218907%_))
         (_%proc218921%_ (let ((_%val218918%_ _%proc218900%_)) _%val218918%_)))
    (##fast-call
     __bind-method!__%
     _%klass218894%_
     _%id218910%_
     _%proc218921%_
     _%rebind?218903%_))
  (let* ((_%klass218863%_ (macro-type-table))
         (_%id218866%_ 'Table::template::length)
         (_%proc218869%_ table-length)
         (_%rebind?218872%_ '#f)
         (_%id218879%_ (let ((_%val218876%_ _%id218866%_)) _%val218876%_))
         (_%proc218890%_ (let ((_%val218887%_ _%proc218869%_)) _%val218887%_)))
    (##fast-call
     __bind-method!__%
     _%klass218863%_
     _%id218879%_
     _%proc218890%_
     _%rebind?218872%_))
  (let* ((_%klass218832%_ (macro-type-table))
         (_%id218835%_ 'Table::template::copy)
         (_%proc218838%_ table-copy)
         (_%rebind?218841%_ '#f)
         (_%id218848%_ (let ((_%val218845%_ _%id218835%_)) _%val218845%_))
         (_%proc218859%_ (let ((_%val218856%_ _%proc218838%_)) _%val218856%_)))
    (##fast-call
     __bind-method!__%
     _%klass218832%_
     _%id218848%_
     _%proc218859%_
     _%rebind?218841%_))
  (let* ((_%klass218801%_ (macro-type-table))
         (_%id218804%_ 'Table::template::new)
         (_%proc218807%_ table-new)
         (_%rebind?218810%_ '#f)
         (_%id218817%_ (let ((_%val218814%_ _%id218804%_)) _%val218814%_))
         (_%proc218828%_ (let ((_%val218825%_ _%proc218807%_)) _%val218825%_)))
    (##fast-call
     __bind-method!__%
     _%klass218801%_
     _%id218817%_
     _%proc218828%_
     _%rebind?218810%_))
  (let* ((_%klass218770%_ (macro-type-table))
         (_%id218773%_ 'Table::template::clear!)
         (_%proc218776%_ gambit-table-clear!)
         (_%rebind?218779%_ '#f)
         (_%id218786%_ (let ((_%val218783%_ _%id218773%_)) _%val218783%_))
         (_%proc218797%_ (let ((_%val218794%_ _%proc218776%_)) _%val218794%_)))
    (##fast-call
     __bind-method!__%
     _%klass218770%_
     _%id218786%_
     _%proc218797%_
     _%rebind?218779%_))
  (define hash-table::t
    (let* ((_%slots218735%_ '(table count free hash test seed lock))
           (_%slot-vector218737%_ (list->vector (cons '#f _%slots218735%_)))
           (_%slot-table218761%_
            (let ((_%slot-table218739%_
                   (let () (##fast-call make-symbolic-table__% '#f '0))))
              (for-each
               (lambda (_%slot218741%_ _%field218742%_)
                 (let ()
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table218739%_
                    _%slot218741%_
                    _%field218742%_))
                 (let ((__tmp223519
                        (let* ((_%sym218744%_ _%slot218741%_)
                               (_%sym218751%_
                                (let ((_%val218748%_ _%sym218744%_))
                                  (if (symbol? _%val218748%_)
                                      _%val218748%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/runtime/hash
                                           'contract:
                                           '(symbol? val)
                                           'value:
                                           _%val218748%_))
                                        '#!void)))))
                          (##fast-call __symbol->keyword _%sym218751%_))))
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table218739%_
                    __tmp223519
                    _%field218742%_)))
               _%slots218735%_
               (##iota (length _%slots218735%_) '1))
              _%slot-table218739%_))
           (_%flags218763%_
            (##fxior type-flag-extensible
                     type-flag-concrete
                     type-flag-id
                     class-type-flag-struct))
           (_%fields218765%_ '#())
           (_%properties218767%_
            (cons (cons 'direct-slots: _%slots218735%_) '((struct: . #t)))))
      (##structure
       class::t
       'hash-table::t
       'hash-table
       _%flags218763%_
       __table::t
       _%fields218765%_
       (cons object::t (cons t::t '()))
       _%slot-vector218737%_
       _%slot-table218761%_
       _%properties218767%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define gc-hash-table::t
    (let* ((_%slots218700%_ '(gcht immediate))
           (_%slot-vector218702%_ (list->vector (cons '#f _%slots218700%_)))
           (_%slot-table218726%_
            (let ((_%slot-table218704%_
                   (let () (##fast-call make-symbolic-table__% '#f '0))))
              (for-each
               (lambda (_%slot218706%_ _%field218707%_)
                 (let ()
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table218704%_
                    _%slot218706%_
                    _%field218707%_))
                 (let ((__tmp223520
                        (let* ((_%sym218709%_ _%slot218706%_)
                               (_%sym218716%_
                                (let ((_%val218713%_ _%sym218709%_))
                                  (if (symbol? _%val218713%_)
                                      _%val218713%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/runtime/hash
                                           'contract:
                                           '(symbol? val)
                                           'value:
                                           _%val218713%_))
                                        '#!void)))))
                          (##fast-call __symbol->keyword _%sym218716%_))))
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table218704%_
                    __tmp223520
                    _%field218707%_)))
               _%slots218700%_
               (##iota (length _%slots218700%_) '1))
              _%slot-table218704%_))
           (_%flags218728%_
            (##fxior type-flag-extensible
                     type-flag-concrete
                     type-flag-id
                     class-type-flag-struct))
           (_%fields218730%_ '#())
           (_%properties218732%_
            (cons (cons 'direct-slots: _%slots218700%_) '((struct: . #t)))))
      (##structure
       class::t
       'gc-hash-table::t
       'gc-hash-table
       _%flags218728%_
       __gc-table::t
       _%fields218730%_
       (cons object::t (cons t::t '()))
       _%slot-vector218702%_
       _%slot-table218726%_
       _%properties218732%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define locked-hash-table::t
    (let ((__tmp223522 (list))
          (__tmp223521
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'locked-hash-table::t
       'locked-hash-table
       __tmp223522
       '(table lock)
       __tmp223521
       '#f)))
  (define locked-hash-table?
    (let () (##fast-call __make-class-predicate locked-hash-table::t)))
  (define locked-hash-table-table
    (let ()
      (##fast-call __make-class-slot-accessor locked-hash-table::t 'table)))
  (define locked-hash-table-lock
    (let ()
      (##fast-call __make-class-slot-accessor locked-hash-table::t 'lock)))
  (define locked-hash-table-unchecked-table-set!
    (let ()
      (##fast-call __make-class-slot-mutator locked-hash-table::t 'table)))
  (define locked-hash-table-unchecked-lock-set!
    (let ()
      (##fast-call __make-class-slot-mutator locked-hash-table::t 'lock)))
  (define &locked-hash-table-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       locked-hash-table::t
       'table)))
  (define &locked-hash-table-lock
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       locked-hash-table::t
       'lock)))
  (define &locked-hash-table-unchecked-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       locked-hash-table::t
       'table)))
  (define &locked-hash-table-unchecked-lock-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       locked-hash-table::t
       'lock)))
  (define @contract-make-locked-hash-table-table-1
    (lambda (_%table218698%_)
      (##structure-instance-of? _%table218698%_ 'Table::template::t)))
  (define __make-locked-hash-table
    (lambda (_%table218643%_ _%lock218644%_)
      (let* ((_%table218653%_ _%table218643%_) (_%lock218658%_ _%lock218644%_))
        (##structure locked-hash-table::t _%table218653%_ _%lock218658%_))))
  (define make-locked-hash-table
    (lambda (_%table218590%_ _%lock218591%_)
      (if (##structure-instance-of? _%table218590%_ 'Table::template::t)
          (let ((_%lock218601%_
                 (let ((_g223417_ _%lock218591%_))
                   (if (##structure-direct-instance-of? _g223417_ 'Locker::t)
                       _g223417_
                       (let ()
                         (##fast-call
                          cast-adapt
                          Locker::interface
                          _g223417_))))))
            (__make-locked-hash-table _%table218590%_ _%lock218601%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/hash
               'contract:
               'Table::instance?
               'value:
               _%table218590%_))
            '#!void))))
  (define @contract-locked-hash-table-table-set!-table-1
    (lambda (_%$obj218582%_ _%table218583%_)
      (let ((_%$obj218585%_ _%$obj218582%_))
        (##structure-instance-of? _%table218583%_ 'Table::template::t))))
  (define __locked-hash-table-table-set!
    (lambda (_%$obj218527%_ _%table218528%_)
      (let* ((_%$obj218537%_ _%$obj218527%_) (_%table218542%_ _%table218528%_))
        (##unchecked-structure-set!
         _%$obj218537%_
         _%table218542%_
         '1
         '#f
         '#f))))
  (define locked-hash-table-table-set!
    (lambda (_%$obj218470%_ _%table218471%_)
      (let ((_%$obj218484%_
             (let ((_%val218481%_ _%$obj218470%_))
               (if (##structure-direct-instance-of?
                    _%val218481%_
                    'locked-hash-table::t)
                   _%val218481%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/runtime/hash
                        'contract:
                        '(locked-hash-table? val)
                        'value:
                        _%val218481%_))
                     '#!void)))))
        (if (##structure-instance-of? _%table218471%_ 'Table::template::t)
            (__locked-hash-table-table-set! _%$obj218484%_ _%table218471%_)
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 'Table::instance?
                 'value:
                 _%table218471%_))
              '#!void)))))
  (define __locked-hash-table-lock-set!
    (lambda (_%$obj218445%_ _%lock218446%_)
      (let* ((_%$obj218455%_ _%$obj218445%_) (_%lock218460%_ _%lock218446%_))
        (##unchecked-structure-set!
         _%$obj218455%_
         _%lock218460%_
         '2
         '#f
         '#f))))
  (define locked-hash-table-lock-set!
    (lambda (_%$obj218415%_ _%lock218417%_)
      (let* ((_%$obj218430%_
              (let ((_%val218427%_ _%$obj218415%_))
                (if (##structure-direct-instance-of?
                     _%val218427%_
                     'locked-hash-table::t)
                    _%val218427%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(locked-hash-table? val)
                         'value:
                         _%val218427%_))
                      '#!void))))
             (_%lock218435%_
              (let ((_g223418_ _%lock218417%_))
                (if (##structure-direct-instance-of? _g223418_ 'Locker::t)
                    _g223418_
                    (let ()
                      (##fast-call cast-adapt Locker::interface _g223418_))))))
        (__locked-hash-table-lock-set! _%$obj218430%_ _%lock218435%_))))
  (define eq-hash-table::t
    (let ((__tmp223524 (list hash-table::t))
          (__tmp223523 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'eq-hash-table::t
       'eq-hash-table
       __tmp223524
       '()
       __tmp223523
       '#f)))
  (define eq-hash-table?
    (let () (##fast-call __make-class-predicate eq-hash-table::t)))
  (define make-eq-hash-table
    (lambda _%$args218412%_
      (##apply make-instance eq-hash-table::t _%$args218412%_)))
  (define eqv-hash-table::t
    (let ((__tmp223526 (list hash-table::t))
          (__tmp223525 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'eqv-hash-table::t
       'eqv-hash-table
       __tmp223526
       '()
       __tmp223525
       '#f)))
  (define eqv-hash-table?
    (let () (##fast-call __make-class-predicate eqv-hash-table::t)))
  (define make-eqv-hash-table
    (lambda _%$args218409%_
      (##apply make-instance eqv-hash-table::t _%$args218409%_)))
  (define symbol-hash-table::t
    (let ((__tmp223528 (list hash-table::t))
          (__tmp223527 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'symbol-hash-table::t
       'symbol-hash-table
       __tmp223528
       '()
       __tmp223527
       '#f)))
  (define symbol-hash-table?
    (let () (##fast-call __make-class-predicate symbol-hash-table::t)))
  (define make-symbol-hash-table
    (lambda _%$args218406%_
      (##apply make-instance symbol-hash-table::t _%$args218406%_)))
  (define string-hash-table::t
    (let ((__tmp223530 (list hash-table::t))
          (__tmp223529 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'string-hash-table::t
       'string-hash-table
       __tmp223530
       '()
       __tmp223529
       '#f)))
  (define string-hash-table?
    (let () (##fast-call __make-class-predicate string-hash-table::t)))
  (define make-string-hash-table
    (lambda _%$args218403%_
      (##apply make-instance string-hash-table::t _%$args218403%_)))
  (define immediate-hash-table::t
    (let ((__tmp223532 (list hash-table::t))
          (__tmp223531 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'immediate-hash-table::t
       'immediate-hash-table
       __tmp223532
       '()
       __tmp223531
       '#f)))
  (define immediate-hash-table?
    (let () (##fast-call __make-class-predicate immediate-hash-table::t)))
  (define make-immediate-hash-table
    (lambda _%$args218400%_
      (##apply make-instance immediate-hash-table::t _%$args218400%_)))
  (let* ((_%klass218369%_ hash-table::t)
         (_%id218372%_ 'Table::template::ref)
         (_%proc218375%_ raw-table-ref)
         (_%rebind?218378%_ '#f)
         (_%id218385%_ (let ((_%val218382%_ _%id218372%_)) _%val218382%_))
         (_%proc218396%_ (let ((_%val218393%_ _%proc218375%_)) _%val218393%_)))
    (##fast-call
     __bind-method!__%
     _%klass218369%_
     _%id218385%_
     _%proc218396%_
     _%rebind?218378%_))
  (let* ((_%klass218338%_ hash-table::t)
         (_%id218341%_ 'Table::template::set!)
         (_%proc218344%_ raw-table-set!)
         (_%rebind?218347%_ '#f)
         (_%id218354%_ (let ((_%val218351%_ _%id218341%_)) _%val218351%_))
         (_%proc218365%_ (let ((_%val218362%_ _%proc218344%_)) _%val218362%_)))
    (##fast-call
     __bind-method!__%
     _%klass218338%_
     _%id218354%_
     _%proc218365%_
     _%rebind?218347%_))
  (let* ((_%klass218307%_ hash-table::t)
         (_%id218310%_ 'Table::template::update!)
         (_%proc218313%_ raw-table-update!)
         (_%rebind?218316%_ '#f)
         (_%id218323%_ (let ((_%val218320%_ _%id218310%_)) _%val218320%_))
         (_%proc218334%_ (let ((_%val218331%_ _%proc218313%_)) _%val218331%_)))
    (##fast-call
     __bind-method!__%
     _%klass218307%_
     _%id218323%_
     _%proc218334%_
     _%rebind?218316%_))
  (let* ((_%klass218276%_ hash-table::t)
         (_%id218279%_ 'Table::template::delete!)
         (_%proc218282%_ raw-table-delete!)
         (_%rebind?218285%_ '#f)
         (_%id218292%_ (let ((_%val218289%_ _%id218279%_)) _%val218289%_))
         (_%proc218303%_ (let ((_%val218300%_ _%proc218282%_)) _%val218300%_)))
    (##fast-call
     __bind-method!__%
     _%klass218276%_
     _%id218292%_
     _%proc218303%_
     _%rebind?218285%_))
  (let* ((_%klass218245%_ hash-table::t)
         (_%id218248%_ 'Table::template::for-each)
         (_%proc218251%_ raw-table-for-each)
         (_%rebind?218254%_ '#f)
         (_%id218261%_ (let ((_%val218258%_ _%id218248%_)) _%val218258%_))
         (_%proc218272%_ (let ((_%val218269%_ _%proc218251%_)) _%val218269%_)))
    (##fast-call
     __bind-method!__%
     _%klass218245%_
     _%id218261%_
     _%proc218272%_
     _%rebind?218254%_))
  (let* ((_%klass218214%_ hash-table::t)
         (_%id218217%_ 'Table::template::length)
         (_%proc218220%_ &raw-table-count)
         (_%rebind?218223%_ '#f)
         (_%id218230%_ (let ((_%val218227%_ _%id218217%_)) _%val218227%_))
         (_%proc218241%_ (let ((_%val218238%_ _%proc218220%_)) _%val218238%_)))
    (##fast-call
     __bind-method!__%
     _%klass218214%_
     _%id218230%_
     _%proc218241%_
     _%rebind?218223%_))
  (let* ((_%klass218183%_ hash-table::t)
         (_%id218186%_ 'Table::template::copy)
         (_%proc218189%_ raw-table-copy)
         (_%rebind?218192%_ '#f)
         (_%id218199%_ (let ((_%val218196%_ _%id218186%_)) _%val218196%_))
         (_%proc218210%_ (let ((_%val218207%_ _%proc218189%_)) _%val218207%_)))
    (##fast-call
     __bind-method!__%
     _%klass218183%_
     _%id218199%_
     _%proc218210%_
     _%rebind?218192%_))
  (let* ((_%klass218152%_ hash-table::t)
         (_%id218155%_ 'Table::template::new)
         (_%proc218158%_ raw-table-new)
         (_%rebind?218161%_ '#f)
         (_%id218168%_ (let ((_%val218165%_ _%id218155%_)) _%val218165%_))
         (_%proc218179%_ (let ((_%val218176%_ _%proc218158%_)) _%val218176%_)))
    (##fast-call
     __bind-method!__%
     _%klass218152%_
     _%id218168%_
     _%proc218179%_
     _%rebind?218161%_))
  (let* ((_%klass218121%_ hash-table::t)
         (_%id218124%_ 'Table::template::clear!)
         (_%proc218127%_ raw-table-clear!)
         (_%rebind?218130%_ '#f)
         (_%id218137%_ (let ((_%val218134%_ _%id218124%_)) _%val218134%_))
         (_%proc218148%_ (let ((_%val218145%_ _%proc218127%_)) _%val218145%_)))
    (##fast-call
     __bind-method!__%
     _%klass218121%_
     _%id218137%_
     _%proc218148%_
     _%rebind?218130%_))
  (let* ((_%klass218090%_ eq-hash-table::t)
         (_%id218093%_ 'Table::template::ref)
         (_%proc218096%_ eq-table-ref)
         (_%rebind?218099%_ '#f)
         (_%id218106%_ (let ((_%val218103%_ _%id218093%_)) _%val218103%_))
         (_%proc218117%_ (let ((_%val218114%_ _%proc218096%_)) _%val218114%_)))
    (##fast-call
     __bind-method!__%
     _%klass218090%_
     _%id218106%_
     _%proc218117%_
     _%rebind?218099%_))
  (let* ((_%klass218059%_ eq-hash-table::t)
         (_%id218062%_ 'Table::template::set!)
         (_%proc218065%_ eq-table-set!)
         (_%rebind?218068%_ '#f)
         (_%id218075%_ (let ((_%val218072%_ _%id218062%_)) _%val218072%_))
         (_%proc218086%_ (let ((_%val218083%_ _%proc218065%_)) _%val218083%_)))
    (##fast-call
     __bind-method!__%
     _%klass218059%_
     _%id218075%_
     _%proc218086%_
     _%rebind?218068%_))
  (let* ((_%klass218028%_ eq-hash-table::t)
         (_%id218031%_ 'Table::template::update!)
         (_%proc218034%_ eq-table-update!)
         (_%rebind?218037%_ '#f)
         (_%id218044%_ (let ((_%val218041%_ _%id218031%_)) _%val218041%_))
         (_%proc218055%_ (let ((_%val218052%_ _%proc218034%_)) _%val218052%_)))
    (##fast-call
     __bind-method!__%
     _%klass218028%_
     _%id218044%_
     _%proc218055%_
     _%rebind?218037%_))
  (let* ((_%klass217997%_ eq-hash-table::t)
         (_%id218000%_ 'Table::template::delete!)
         (_%proc218003%_ eq-table-delete!)
         (_%rebind?218006%_ '#f)
         (_%id218013%_ (let ((_%val218010%_ _%id218000%_)) _%val218010%_))
         (_%proc218024%_ (let ((_%val218021%_ _%proc218003%_)) _%val218021%_)))
    (##fast-call
     __bind-method!__%
     _%klass217997%_
     _%id218013%_
     _%proc218024%_
     _%rebind?218006%_))
  (let* ((_%klass217966%_ eqv-hash-table::t)
         (_%id217969%_ 'Table::template::ref)
         (_%proc217972%_ eqv-table-ref)
         (_%rebind?217975%_ '#f)
         (_%id217982%_ (let ((_%val217979%_ _%id217969%_)) _%val217979%_))
         (_%proc217993%_ (let ((_%val217990%_ _%proc217972%_)) _%val217990%_)))
    (##fast-call
     __bind-method!__%
     _%klass217966%_
     _%id217982%_
     _%proc217993%_
     _%rebind?217975%_))
  (let* ((_%klass217935%_ eqv-hash-table::t)
         (_%id217938%_ 'Table::template::set!)
         (_%proc217941%_ eqv-table-set!)
         (_%rebind?217944%_ '#f)
         (_%id217951%_ (let ((_%val217948%_ _%id217938%_)) _%val217948%_))
         (_%proc217962%_ (let ((_%val217959%_ _%proc217941%_)) _%val217959%_)))
    (##fast-call
     __bind-method!__%
     _%klass217935%_
     _%id217951%_
     _%proc217962%_
     _%rebind?217944%_))
  (let* ((_%klass217904%_ eqv-hash-table::t)
         (_%id217907%_ 'Table::template::update!)
         (_%proc217910%_ eqv-table-update!)
         (_%rebind?217913%_ '#f)
         (_%id217920%_ (let ((_%val217917%_ _%id217907%_)) _%val217917%_))
         (_%proc217931%_ (let ((_%val217928%_ _%proc217910%_)) _%val217928%_)))
    (##fast-call
     __bind-method!__%
     _%klass217904%_
     _%id217920%_
     _%proc217931%_
     _%rebind?217913%_))
  (let* ((_%klass217873%_ eqv-hash-table::t)
         (_%id217876%_ 'Table::template::delete!)
         (_%proc217879%_ eqv-table-delete!)
         (_%rebind?217882%_ '#f)
         (_%id217889%_ (let ((_%val217886%_ _%id217876%_)) _%val217886%_))
         (_%proc217900%_ (let ((_%val217897%_ _%proc217879%_)) _%val217897%_)))
    (##fast-call
     __bind-method!__%
     _%klass217873%_
     _%id217889%_
     _%proc217900%_
     _%rebind?217882%_))
  (let* ((_%klass217842%_ symbol-hash-table::t)
         (_%id217845%_ 'Table::template::ref)
         (_%proc217848%_ symbolic-table-ref)
         (_%rebind?217851%_ '#f)
         (_%id217858%_ (let ((_%val217855%_ _%id217845%_)) _%val217855%_))
         (_%proc217869%_ (let ((_%val217866%_ _%proc217848%_)) _%val217866%_)))
    (##fast-call
     __bind-method!__%
     _%klass217842%_
     _%id217858%_
     _%proc217869%_
     _%rebind?217851%_))
  (let* ((_%klass217811%_ symbol-hash-table::t)
         (_%id217814%_ 'Table::template::set!)
         (_%proc217817%_ symbolic-table-set!)
         (_%rebind?217820%_ '#f)
         (_%id217827%_ (let ((_%val217824%_ _%id217814%_)) _%val217824%_))
         (_%proc217838%_ (let ((_%val217835%_ _%proc217817%_)) _%val217835%_)))
    (##fast-call
     __bind-method!__%
     _%klass217811%_
     _%id217827%_
     _%proc217838%_
     _%rebind?217820%_))
  (let* ((_%klass217780%_ symbol-hash-table::t)
         (_%id217783%_ 'Table::template::update!)
         (_%proc217786%_ symbolic-table-update!)
         (_%rebind?217789%_ '#f)
         (_%id217796%_ (let ((_%val217793%_ _%id217783%_)) _%val217793%_))
         (_%proc217807%_ (let ((_%val217804%_ _%proc217786%_)) _%val217804%_)))
    (##fast-call
     __bind-method!__%
     _%klass217780%_
     _%id217796%_
     _%proc217807%_
     _%rebind?217789%_))
  (let* ((_%klass217749%_ symbol-hash-table::t)
         (_%id217752%_ 'Table::template::delete!)
         (_%proc217755%_ symbolic-table-delete!)
         (_%rebind?217758%_ '#f)
         (_%id217765%_ (let ((_%val217762%_ _%id217752%_)) _%val217762%_))
         (_%proc217776%_ (let ((_%val217773%_ _%proc217755%_)) _%val217773%_)))
    (##fast-call
     __bind-method!__%
     _%klass217749%_
     _%id217765%_
     _%proc217776%_
     _%rebind?217758%_))
  (let* ((_%klass217718%_ string-hash-table::t)
         (_%id217721%_ 'Table::template::ref)
         (_%proc217724%_ string-table-ref)
         (_%rebind?217727%_ '#f)
         (_%id217734%_ (let ((_%val217731%_ _%id217721%_)) _%val217731%_))
         (_%proc217745%_ (let ((_%val217742%_ _%proc217724%_)) _%val217742%_)))
    (##fast-call
     __bind-method!__%
     _%klass217718%_
     _%id217734%_
     _%proc217745%_
     _%rebind?217727%_))
  (let* ((_%klass217687%_ string-hash-table::t)
         (_%id217690%_ 'Table::template::set!)
         (_%proc217693%_ string-table-set!)
         (_%rebind?217696%_ '#f)
         (_%id217703%_ (let ((_%val217700%_ _%id217690%_)) _%val217700%_))
         (_%proc217714%_ (let ((_%val217711%_ _%proc217693%_)) _%val217711%_)))
    (##fast-call
     __bind-method!__%
     _%klass217687%_
     _%id217703%_
     _%proc217714%_
     _%rebind?217696%_))
  (let* ((_%klass217656%_ string-hash-table::t)
         (_%id217659%_ 'Table::template::update!)
         (_%proc217662%_ string-table-update!)
         (_%rebind?217665%_ '#f)
         (_%id217672%_ (let ((_%val217669%_ _%id217659%_)) _%val217669%_))
         (_%proc217683%_ (let ((_%val217680%_ _%proc217662%_)) _%val217680%_)))
    (##fast-call
     __bind-method!__%
     _%klass217656%_
     _%id217672%_
     _%proc217683%_
     _%rebind?217665%_))
  (let* ((_%klass217625%_ string-hash-table::t)
         (_%id217628%_ 'Table::template::delete!)
         (_%proc217631%_ string-table-delete!)
         (_%rebind?217634%_ '#f)
         (_%id217641%_ (let ((_%val217638%_ _%id217628%_)) _%val217638%_))
         (_%proc217652%_ (let ((_%val217649%_ _%proc217631%_)) _%val217649%_)))
    (##fast-call
     __bind-method!__%
     _%klass217625%_
     _%id217641%_
     _%proc217652%_
     _%rebind?217634%_))
  (let* ((_%klass217594%_ immediate-hash-table::t)
         (_%id217597%_ 'Table::template::ref)
         (_%proc217600%_ immediate-table-ref)
         (_%rebind?217603%_ '#f)
         (_%id217610%_ (let ((_%val217607%_ _%id217597%_)) _%val217607%_))
         (_%proc217621%_ (let ((_%val217618%_ _%proc217600%_)) _%val217618%_)))
    (##fast-call
     __bind-method!__%
     _%klass217594%_
     _%id217610%_
     _%proc217621%_
     _%rebind?217603%_))
  (let* ((_%klass217563%_ immediate-hash-table::t)
         (_%id217566%_ 'Table::template::set!)
         (_%proc217569%_ immediate-table-set!)
         (_%rebind?217572%_ '#f)
         (_%id217579%_ (let ((_%val217576%_ _%id217566%_)) _%val217576%_))
         (_%proc217590%_ (let ((_%val217587%_ _%proc217569%_)) _%val217587%_)))
    (##fast-call
     __bind-method!__%
     _%klass217563%_
     _%id217579%_
     _%proc217590%_
     _%rebind?217572%_))
  (let* ((_%klass217532%_ immediate-hash-table::t)
         (_%id217535%_ 'Table::template::update!)
         (_%proc217538%_ immediate-table-update!)
         (_%rebind?217541%_ '#f)
         (_%id217548%_ (let ((_%val217545%_ _%id217535%_)) _%val217545%_))
         (_%proc217559%_ (let ((_%val217556%_ _%proc217538%_)) _%val217556%_)))
    (##fast-call
     __bind-method!__%
     _%klass217532%_
     _%id217548%_
     _%proc217559%_
     _%rebind?217541%_))
  (let* ((_%klass217501%_ immediate-hash-table::t)
         (_%id217504%_ 'Table::template::delete!)
         (_%proc217507%_ immediate-table-delete!)
         (_%rebind?217510%_ '#f)
         (_%id217517%_ (let ((_%val217514%_ _%id217504%_)) _%val217514%_))
         (_%proc217528%_ (let ((_%val217525%_ _%proc217507%_)) _%val217525%_)))
    (##fast-call
     __bind-method!__%
     _%klass217501%_
     _%id217517%_
     _%proc217528%_
     _%rebind?217510%_))
  (let* ((_%klass217470%_ gc-hash-table::t)
         (_%id217473%_ 'Table::template::ref)
         (_%proc217476%_ gc-table-ref)
         (_%rebind?217479%_ '#f)
         (_%id217486%_ (let ((_%val217483%_ _%id217473%_)) _%val217483%_))
         (_%proc217497%_ (let ((_%val217494%_ _%proc217476%_)) _%val217494%_)))
    (##fast-call
     __bind-method!__%
     _%klass217470%_
     _%id217486%_
     _%proc217497%_
     _%rebind?217479%_))
  (let* ((_%klass217439%_ gc-hash-table::t)
         (_%id217442%_ 'Table::template::set!)
         (_%proc217445%_ gc-table-set!)
         (_%rebind?217448%_ '#f)
         (_%id217455%_ (let ((_%val217452%_ _%id217442%_)) _%val217452%_))
         (_%proc217466%_ (let ((_%val217463%_ _%proc217445%_)) _%val217463%_)))
    (##fast-call
     __bind-method!__%
     _%klass217439%_
     _%id217455%_
     _%proc217466%_
     _%rebind?217448%_))
  (let* ((_%klass217408%_ gc-hash-table::t)
         (_%id217411%_ 'Table::template::update!)
         (_%proc217414%_ gc-table-update!)
         (_%rebind?217417%_ '#f)
         (_%id217424%_ (let ((_%val217421%_ _%id217411%_)) _%val217421%_))
         (_%proc217435%_ (let ((_%val217432%_ _%proc217414%_)) _%val217432%_)))
    (##fast-call
     __bind-method!__%
     _%klass217408%_
     _%id217424%_
     _%proc217435%_
     _%rebind?217417%_))
  (let* ((_%klass217377%_ gc-hash-table::t)
         (_%id217380%_ 'Table::template::delete!)
         (_%proc217383%_ gc-table-delete!)
         (_%rebind?217386%_ '#f)
         (_%id217393%_ (let ((_%val217390%_ _%id217380%_)) _%val217390%_))
         (_%proc217404%_ (let ((_%val217401%_ _%proc217383%_)) _%val217401%_)))
    (##fast-call
     __bind-method!__%
     _%klass217377%_
     _%id217393%_
     _%proc217404%_
     _%rebind?217386%_))
  (let* ((_%klass217346%_ gc-hash-table::t)
         (_%id217349%_ 'Table::template::for-each)
         (_%proc217352%_ gc-table-for-each)
         (_%rebind?217355%_ '#f)
         (_%id217362%_ (let ((_%val217359%_ _%id217349%_)) _%val217359%_))
         (_%proc217373%_ (let ((_%val217370%_ _%proc217352%_)) _%val217370%_)))
    (##fast-call
     __bind-method!__%
     _%klass217346%_
     _%id217362%_
     _%proc217373%_
     _%rebind?217355%_))
  (let* ((_%klass217315%_ gc-hash-table::t)
         (_%id217318%_ 'Table::template::length)
         (_%proc217321%_ gc-table-length)
         (_%rebind?217324%_ '#f)
         (_%id217331%_ (let ((_%val217328%_ _%id217318%_)) _%val217328%_))
         (_%proc217342%_ (let ((_%val217339%_ _%proc217321%_)) _%val217339%_)))
    (##fast-call
     __bind-method!__%
     _%klass217315%_
     _%id217331%_
     _%proc217342%_
     _%rebind?217324%_))
  (let* ((_%klass217284%_ gc-hash-table::t)
         (_%id217287%_ 'Table::template::copy)
         (_%proc217290%_ gc-table-copy)
         (_%rebind?217293%_ '#f)
         (_%id217300%_ (let ((_%val217297%_ _%id217287%_)) _%val217297%_))
         (_%proc217311%_ (let ((_%val217308%_ _%proc217290%_)) _%val217308%_)))
    (##fast-call
     __bind-method!__%
     _%klass217284%_
     _%id217300%_
     _%proc217311%_
     _%rebind?217293%_))
  (let* ((_%klass217253%_ gc-hash-table::t)
         (_%id217256%_ 'Table::template::new)
         (_%proc217259%_ gc-table-new)
         (_%rebind?217262%_ '#f)
         (_%id217269%_ (let ((_%val217266%_ _%id217256%_)) _%val217266%_))
         (_%proc217280%_ (let ((_%val217277%_ _%proc217259%_)) _%val217277%_)))
    (##fast-call
     __bind-method!__%
     _%klass217253%_
     _%id217269%_
     _%proc217280%_
     _%rebind?217262%_))
  (let* ((_%klass217222%_ gc-hash-table::t)
         (_%id217225%_ 'Table::template::clear!)
         (_%proc217228%_ gc-table-clear!)
         (_%rebind?217231%_ '#f)
         (_%id217238%_ (let ((_%val217235%_ _%id217225%_)) _%val217235%_))
         (_%proc217249%_ (let ((_%val217246%_ _%proc217228%_)) _%val217246%_)))
    (##fast-call
     __bind-method!__%
     _%klass217222%_
     _%id217238%_
     _%proc217249%_
     _%rebind?217231%_))
  (define hash-table? Table::instance?)
  (define is-hash-table?
    (lambda (_%obj217217%_)
      (let ((_%$e217219%_
             (##structure-instance-of? _%obj217217%_ 'Table::template::t)))
        (if _%$e217219%_
            _%$e217219%_
            (let ()
              (declare (not safe))
              (is-Table::template? _%obj217217%_))))))
  (define __locked-table-ref
    (lambda (_%self217139%_ _%key217140%_ _%default217141%_)
      (let* ((_%self217151%_ _%self217139%_)
             (_%key217156%_ _%key217140%_)
             (_%default217159%_ _%default217141%_)
             (_%lock217170%_
              (##unchecked-structure-ref _%self217151%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206927217176%_ _%lock217170%_))
             (declare (not safe))
             (let ((_%object217179217184%_
                    (##unchecked-structure-ref
                     _%$%self206927217176%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method217180217185%_
                    (##unchecked-structure-ref
                     _%$%self206927217176%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method217180217185%_ _%object217179217184%_))))
         (lambda ()
           (let* ((_%$%self206419217188%_
                   (##unchecked-structure-ref _%self217151%_ '1 '#f '#f))
                  (_%key217191%_ _%key217156%_)
                  (_%default217194%_ _%default217159%_))
             (declare (not safe))
             (let ((_%object217197217202%_
                    (##unchecked-structure-ref
                     _%$%self206419217188%_
                     '1
                     '#f
                     'ref))
                   (_%method217198217203%_
                    (##unchecked-structure-ref
                     _%$%self206419217188%_
                     '8
                     '#f
                     'ref)))
               (_%method217198217203%_
                _%object217197217202%_
                _%key217191%_
                _%default217194%_))))
         (lambda ()
           (let ((_%$%self206932217206%_ _%lock217170%_))
             (declare (not safe))
             (let ((_%object217209217214%_
                    (##unchecked-structure-ref
                     _%$%self206932217206%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method217210217215%_
                    (##unchecked-structure-ref
                     _%$%self206932217206%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method217210217215%_ _%object217209217214%_))))))))
  (define locked-table-ref
    (lambda (_%self217105%_ _%key217106%_ _%default217107%_)
      (let* ((_%self217117%_ _%self217105%_)
             (_%key217122%_ _%key217106%_)
             (_%default217125%_ _%default217107%_))
        (declare (not safe))
        (__locked-table-ref _%self217117%_ _%key217122%_ _%default217125%_))))
  (define locked-hash-table::Table::template::ref locked-table-ref)
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::ref
     locked-hash-table::Table::template::ref
     '#f))
  (define _%locked-hash-table::Table::template::set!207183%_
    (lambda (_%self216900%_ _%key216901%_ _%value216902%_)
      (let* ((_%self216912%_ _%self216900%_)
             (_%key216917%_ _%key216901%_)
             (_%value216920%_ _%value216902%_)
             (_%lock216931%_
              (##unchecked-structure-ref _%self216912%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206937216938%_ _%lock216931%_))
             (declare (not safe))
             (let ((_%object216941216946%_
                    (##unchecked-structure-ref
                     _%$%self206937216938%_
                     '1
                     '#f
                     'write-lock!))
                   (_%method216942216947%_
                    (##unchecked-structure-ref
                     _%$%self206937216938%_
                     '4
                     '#f
                     'write-lock!)))
               (_%method216942216947%_ _%object216941216946%_))))
         (lambda ()
           (let* ((_%$%self206424216950%_
                   (##unchecked-structure-ref _%self216912%_ '1 '#f '#f))
                  (_%key216953%_ _%key216917%_)
                  (_%value216956%_ _%value216920%_))
             (declare (not safe))
             (let ((_%object216959216964%_
                    (##unchecked-structure-ref
                     _%$%self206424216950%_
                     '1
                     '#f
                     'set!))
                   (_%method216960216965%_
                    (##unchecked-structure-ref
                     _%$%self206424216950%_
                     '9
                     '#f
                     'set!)))
               (_%method216960216965%_
                _%object216959216964%_
                _%key216953%_
                _%value216956%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self206942216968%_ _%lock216931%_))
             (declare (not safe))
             (let ((_%object216971216976%_
                    (##unchecked-structure-ref
                     _%$%self206942216968%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%method216972216977%_
                    (##unchecked-structure-ref
                     _%$%self206942216968%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%method216972216977%_ _%object216971216976%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::set!
     _%locked-hash-table::Table::template::set!207183%_
     '#f))
  (define _%locked-hash-table::Table::template::update!207185%_
    (lambda (_%self216691%_ _%key216692%_ _%update216693%_ _%default216694%_)
      (let* ((_%self216704%_ _%self216691%_)
             (_%key216709%_ _%key216692%_)
             (_%update216712%_ _%update216693%_)
             (_%default216715%_ _%default216694%_)
             (_%lock216726%_
              (##unchecked-structure-ref _%self216704%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206937216733%_ _%lock216726%_))
             (declare (not safe))
             (let ((_%object216736216741%_
                    (##unchecked-structure-ref
                     _%$%self206937216733%_
                     '1
                     '#f
                     'write-lock!))
                   (_%method216737216742%_
                    (##unchecked-structure-ref
                     _%$%self206937216733%_
                     '4
                     '#f
                     'write-lock!)))
               (_%method216737216742%_ _%object216736216741%_))))
         (lambda ()
           (let* ((_%$%self206429216745%_
                   (##unchecked-structure-ref _%self216704%_ '1 '#f '#f))
                  (_%key216748%_ _%key216709%_)
                  (_%proc216751%_ _%update216712%_)
                  (_%default216754%_ _%default216715%_))
             (declare (not safe))
             (let ((_%object216757216762%_
                    (##unchecked-structure-ref
                     _%$%self206429216745%_
                     '1
                     '#f
                     'update!))
                   (_%method216758216763%_
                    (##unchecked-structure-ref
                     _%$%self206429216745%_
                     '10
                     '#f
                     'update!)))
               (_%method216758216763%_
                _%object216757216762%_
                _%key216748%_
                _%proc216751%_
                _%default216754%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self206942216766%_ _%lock216726%_))
             (declare (not safe))
             (let ((_%object216769216774%_
                    (##unchecked-structure-ref
                     _%$%self206942216766%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%method216770216775%_
                    (##unchecked-structure-ref
                     _%$%self206942216766%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%method216770216775%_ _%object216769216774%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::update!
     _%locked-hash-table::Table::template::update!207185%_
     '#f))
  (define _%locked-hash-table::Table::template::delete!207187%_
    (lambda (_%self216496%_ _%key216497%_)
      (let* ((_%self216507%_ _%self216496%_)
             (_%key216512%_ _%key216497%_)
             (_%lock216523%_
              (##unchecked-structure-ref _%self216507%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206937216530%_ _%lock216523%_))
             (declare (not safe))
             (let ((_%object216533216538%_
                    (##unchecked-structure-ref
                     _%$%self206937216530%_
                     '1
                     '#f
                     'write-lock!))
                   (_%method216534216539%_
                    (##unchecked-structure-ref
                     _%$%self206937216530%_
                     '4
                     '#f
                     'write-lock!)))
               (_%method216534216539%_ _%object216533216538%_))))
         (lambda ()
           (let* ((_%$%self206399216542%_
                   (##unchecked-structure-ref _%self216507%_ '1 '#f '#f))
                  (_%key216545%_ _%key216512%_))
             (declare (not safe))
             (let ((_%object216548216553%_
                    (##unchecked-structure-ref
                     _%$%self206399216542%_
                     '1
                     '#f
                     'delete!))
                   (_%method216549216554%_
                    (##unchecked-structure-ref
                     _%$%self206399216542%_
                     '4
                     '#f
                     'delete!)))
               (_%method216549216554%_ _%object216548216553%_ _%key216545%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self206942216557%_ _%lock216523%_))
             (declare (not safe))
             (let ((_%object216560216565%_
                    (##unchecked-structure-ref
                     _%$%self206942216557%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%method216561216566%_
                    (##unchecked-structure-ref
                     _%$%self206942216557%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%method216561216566%_ _%object216560216565%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::delete!
     _%locked-hash-table::Table::template::delete!207187%_
     '#f))
  (define _%locked-hash-table::Table::template::for-each207189%_
    (lambda (_%self216301%_ _%proc216302%_)
      (let* ((_%self216312%_ _%self216301%_)
             (_%proc216317%_ _%proc216302%_)
             (_%lock216328%_
              (##unchecked-structure-ref _%self216312%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206927216335%_ _%lock216328%_))
             (declare (not safe))
             (let ((_%object216338216343%_
                    (##unchecked-structure-ref
                     _%$%self206927216335%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method216339216344%_
                    (##unchecked-structure-ref
                     _%$%self206927216335%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method216339216344%_ _%object216338216343%_))))
         (lambda ()
           (let* ((_%$%self206404216347%_
                   (##unchecked-structure-ref _%self216312%_ '1 '#f '#f))
                  (_%proc216350%_ _%proc216317%_))
             (declare (not safe))
             (let ((_%object216353216358%_
                    (##unchecked-structure-ref
                     _%$%self206404216347%_
                     '1
                     '#f
                     'for-each))
                   (_%method216354216359%_
                    (##unchecked-structure-ref
                     _%$%self206404216347%_
                     '5
                     '#f
                     'for-each)))
               (_%method216354216359%_ _%object216353216358%_ _%proc216350%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self206932216362%_ _%lock216328%_))
             (declare (not safe))
             (let ((_%object216365216370%_
                    (##unchecked-structure-ref
                     _%$%self206932216362%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method216366216371%_
                    (##unchecked-structure-ref
                     _%$%self206932216362%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method216366216371%_ _%object216365216370%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::for-each
     _%locked-hash-table::Table::template::for-each207189%_
     '#f))
  (define _%locked-hash-table::Table::template::length207191%_
    (lambda (_%self216113%_)
      (let* ((_%self216123%_ _%self216113%_)
             (_%lock216136%_
              (##unchecked-structure-ref _%self216123%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206927216143%_ _%lock216136%_))
             (declare (not safe))
             (let ((_%object216146216151%_
                    (##unchecked-structure-ref
                     _%$%self206927216143%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method216147216152%_
                    (##unchecked-structure-ref
                     _%$%self206927216143%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method216147216152%_ _%object216146216151%_))))
         (lambda ()
           (let ((_%$%self206409216155%_
                  (##unchecked-structure-ref _%self216123%_ '1 '#f '#f)))
             (declare (not safe))
             (let ((_%object216158216163%_
                    (##unchecked-structure-ref
                     _%$%self206409216155%_
                     '1
                     '#f
                     'length))
                   (_%method216159216164%_
                    (##unchecked-structure-ref
                     _%$%self206409216155%_
                     '6
                     '#f
                     'length)))
               (_%method216159216164%_ _%object216158216163%_))))
         (lambda ()
           (let ((_%$%self206932216167%_ _%lock216136%_))
             (declare (not safe))
             (let ((_%object216170216175%_
                    (##unchecked-structure-ref
                     _%$%self206932216167%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method216171216176%_
                    (##unchecked-structure-ref
                     _%$%self206932216167%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method216171216176%_ _%object216170216175%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::length
     _%locked-hash-table::Table::template::length207191%_
     '#f))
  (define _%locked-hash-table::Table::template::copy207193%_
    (lambda (_%self215919%_)
      (let* ((_%self215929%_ _%self215919%_)
             (_%lock215942%_
              (##unchecked-structure-ref _%self215929%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206927215949%_ _%lock215942%_))
             (declare (not safe))
             (let ((_%object215952215957%_
                    (##unchecked-structure-ref
                     _%$%self206927215949%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method215953215958%_
                    (##unchecked-structure-ref
                     _%$%self206927215949%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method215953215958%_ _%object215952215957%_))))
         (lambda ()
           (let* ((_%table215961%_
                   (let ((__tmp223533
                          (##unchecked-structure-ref
                           _%self215929%_
                           '1
                           '#f
                           '#f)))
                     (declare (not safe))
                     (__hash-copy __tmp223533)))
                  (_%lock215964%_
                   (##unchecked-structure-ref _%self215929%_ '2 '#f '#f)))
             (if (##structure-instance-of? _%table215961%_ 'Table::template::t)
                 (let ((_%lock215969%_ _%lock215964%_))
                   (__make-locked-hash-table _%table215961%_ _%lock215969%_))
                 (begin
                   (let ()
                     (declare (not safe))
                     (raise-contract-violation-error
                      '"contract violation"
                      'context:
                      'gerbil/runtime/hash
                      'contract:
                      'Table::instance?
                      'value:
                      _%table215961%_))
                   '#!void))))
         (lambda ()
           (let ((_%$%self206932215979%_ _%lock215942%_))
             (declare (not safe))
             (let ((_%object215982215987%_
                    (##unchecked-structure-ref
                     _%$%self206932215979%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method215983215988%_
                    (##unchecked-structure-ref
                     _%$%self206932215979%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method215983215988%_ _%object215982215987%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::copy
     _%locked-hash-table::Table::template::copy207193%_
     '#f))
  (define _%locked-hash-table::Table::template::new207195%_
    (lambda (_%self215690%_ _%size-hint215691%_)
      (let* ((_%self215701%_ _%self215690%_)
             (_%size-hint215706%_ _%size-hint215691%_)
             (_%lock215717%_
              (##unchecked-structure-ref _%self215701%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206927215724%_ _%lock215717%_))
             (declare (not safe))
             (let ((_%object215727215732%_
                    (##unchecked-structure-ref
                     _%$%self206927215724%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method215728215733%_
                    (##unchecked-structure-ref
                     _%$%self206927215724%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method215728215733%_ _%object215727215732%_))))
         (lambda ()
           (let* ((_%table215768%_
                   (let* ((_%exemplar215736%_
                           (##unchecked-structure-ref
                            _%self215701%_
                            '1
                            '#f
                            '#f))
                          (_%obj215753%_
                           (let* ((_%$%self206414215739%_
                                   (##unchecked-structure-ref
                                    _%self215701%_
                                    '1
                                    '#f
                                    '#f))
                                  (_%size-hint215742%_ _%size-hint215706%_))
                             (declare (not safe))
                             (let ((_%object215745215750%_
                                    (##unchecked-structure-ref
                                     _%$%self206414215739%_
                                     '1
                                     '#f
                                     'new))
                                   (_%method215746215751%_
                                    (##unchecked-structure-ref
                                     _%$%self206414215739%_
                                     '7
                                     '#f
                                     'new)))
                               (_%method215746215751%_
                                _%object215745215750%_
                                _%size-hint215742%_))))
                          (_%exemplar215760%_
                           (let ((_%val215757%_ _%exemplar215736%_))
                             (if (##structure-instance-of?
                                  _%val215757%_
                                  'interface-instance::t)
                                 _%val215757%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/runtime/hash
                                      'contract:
                                      '(interface-instance? val)
                                      'value:
                                      _%val215757%_))
                                   '#!void)))))
                     (##fast-call __cast-to _%exemplar215760%_ _%obj215753%_)))
                  (_%lock215771%_
                   (##unchecked-structure-ref _%self215701%_ '2 '#f '#f)))
             (if (##structure-instance-of? _%table215768%_ 'Table::template::t)
                 (let ((_%lock215776%_ _%lock215771%_))
                   (__make-locked-hash-table _%table215768%_ _%lock215776%_))
                 (begin
                   (let ()
                     (declare (not safe))
                     (raise-contract-violation-error
                      '"contract violation"
                      'context:
                      'gerbil/runtime/hash
                      'contract:
                      'Table::instance?
                      'value:
                      _%table215768%_))
                   '#!void))))
         (lambda ()
           (let ((_%$%self206932215785%_ _%lock215717%_))
             (declare (not safe))
             (let ((_%object215788215793%_
                    (##unchecked-structure-ref
                     _%$%self206932215785%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method215789215794%_
                    (##unchecked-structure-ref
                     _%$%self206932215785%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method215789215794%_ _%object215788215793%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::new
     _%locked-hash-table::Table::template::new207195%_
     '#f))
  (define _%locked-hash-table::Table::template::clear!207197%_
    (lambda (_%self215502%_)
      (let* ((_%self215512%_ _%self215502%_)
             (_%lock215525%_
              (##unchecked-structure-ref _%self215512%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206937215532%_ _%lock215525%_))
             (declare (not safe))
             (let ((_%object215535215540%_
                    (##unchecked-structure-ref
                     _%$%self206937215532%_
                     '1
                     '#f
                     'write-lock!))
                   (_%method215536215541%_
                    (##unchecked-structure-ref
                     _%$%self206937215532%_
                     '4
                     '#f
                     'write-lock!)))
               (_%method215536215541%_ _%object215535215540%_))))
         (lambda ()
           (let ((_%$%self206389215544%_
                  (##unchecked-structure-ref _%self215512%_ '1 '#f '#f)))
             (declare (not safe))
             (let ((_%object215547215552%_
                    (##unchecked-structure-ref
                     _%$%self206389215544%_
                     '1
                     '#f
                     'clear!))
                   (_%method215548215553%_
                    (##unchecked-structure-ref
                     _%$%self206389215544%_
                     '2
                     '#f
                     'clear!)))
               (_%method215548215553%_ _%object215547215552%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self206942215556%_ _%lock215525%_))
             (declare (not safe))
             (let ((_%object215559215564%_
                    (##unchecked-structure-ref
                     _%$%self206942215556%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%method215560215565%_
                    (##unchecked-structure-ref
                     _%$%self206942215556%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%method215560215565%_ _%object215559215564%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::clear!
     _%locked-hash-table::Table::template::clear!207197%_
     '#f))
  (let* ((_%klass215348%_ (macro-type-mutex))
         (_%id215351%_ 'Locker::read-lock!)
         (_%proc215354%_ mutex-lock!)
         (_%rebind?215357%_ '#f)
         (_%id215364%_ (let ((_%val215361%_ _%id215351%_)) _%val215361%_))
         (_%proc215375%_ (let ((_%val215372%_ _%proc215354%_)) _%val215372%_)))
    (##fast-call
     __bind-method!__%
     _%klass215348%_
     _%id215364%_
     _%proc215375%_
     _%rebind?215357%_))
  (let* ((_%klass215317%_ (macro-type-mutex))
         (_%id215320%_ 'Locker::read-unlock!)
         (_%proc215323%_ mutex-unlock!)
         (_%rebind?215326%_ '#f)
         (_%id215333%_ (let ((_%val215330%_ _%id215320%_)) _%val215330%_))
         (_%proc215344%_ (let ((_%val215341%_ _%proc215323%_)) _%val215341%_)))
    (##fast-call
     __bind-method!__%
     _%klass215317%_
     _%id215333%_
     _%proc215344%_
     _%rebind?215326%_))
  (let* ((_%klass215286%_ (macro-type-mutex))
         (_%id215289%_ 'Locker::write-lock!)
         (_%proc215292%_ mutex-lock!)
         (_%rebind?215295%_ '#f)
         (_%id215302%_ (let ((_%val215299%_ _%id215289%_)) _%val215299%_))
         (_%proc215313%_ (let ((_%val215310%_ _%proc215292%_)) _%val215310%_)))
    (##fast-call
     __bind-method!__%
     _%klass215286%_
     _%id215302%_
     _%proc215313%_
     _%rebind?215295%_))
  (let* ((_%klass215255%_ (macro-type-mutex))
         (_%id215258%_ 'Locker::write-unlock!)
         (_%proc215261%_ mutex-unlock!)
         (_%rebind?215264%_ '#f)
         (_%id215271%_ (let ((_%val215268%_ _%id215258%_)) _%val215268%_))
         (_%proc215282%_ (let ((_%val215279%_ _%proc215261%_)) _%val215279%_)))
    (##fast-call
     __bind-method!__%
     _%klass215255%_
     _%id215271%_
     _%proc215282%_
     _%rebind?215264%_))
  (define make-generic-hash-table__%
    (lambda (_%table215227%_
             _%count215228%_
             _%free215229%_
             _%hash215230%_
             _%test215231%_
             _%seed215232%_
             _%lock215233%_)
      (##structure
       hash-table::t
       _%table215227%_
       _%count215228%_
       _%free215229%_
       _%hash215230%_
       _%test215231%_
       _%seed215232%_
       (let () (##fast-call ensure-lock _%lock215233%_)))))
  (define make-generic-hash-table__0
    (lambda (_%table215238%_
             _%count215239%_
             _%free215240%_
             _%hash215241%_
             _%test215242%_
             _%seed215243%_)
      (let ((_%lock215245%_ '#f))
        (make-generic-hash-table__%
         _%table215238%_
         _%count215239%_
         _%free215240%_
         _%hash215241%_
         _%test215242%_
         _%seed215243%_
         _%lock215245%_))))
  (define make-generic-hash-table
    (lambda (_g223534_
             _g223535_
             _g223536_
             _g223537_
             _g223538_
             _g223539_
             #!optional
             (_g223540_ '#!missing-argument))
      (cond ((##eq? _g223540_ '#!missing-argument)
             (make-generic-hash-table__0
              _g223534_
              _g223535_
              _g223536_
              _g223537_
              _g223538_
              _g223539_))
            (else
             (make-generic-hash-table__%
              _g223534_
              _g223535_
              _g223536_
              _g223537_
              _g223538_
              _g223539_
              _g223540_)))))
  (define make-hash-storage__%
    (lambda (_%@@keywords215061%_
             _%$%size-hint215052215062%_
             _%$%seed215053215063%_
             _%$%test215054215064%_
             _%$%hash215055215065%_
             _%$%lock215056215066%_
             _%$%weak-keys215057215067%_
             _%$%weak-values215058215068%_)
      (let* ((_%size-hint215070%_
              (if (eq? _%$%size-hint215052215062%_ absent-value)
                  '#f
                  _%$%size-hint215052215062%_))
             (_%seed215072%_
              (if (eq? _%$%seed215053215063%_ absent-value)
                  '#f
                  _%$%seed215053215063%_))
             (_%test215074%_
              (if (eq? _%$%test215054215064%_ absent-value)
                  equal?
                  _%$%test215054215064%_))
             (_%hash215076%_
              (if (eq? _%$%hash215055215065%_ absent-value)
                  '#f
                  _%$%hash215055215065%_))
             (_%lock215078%_
              (if (eq? _%$%lock215056215066%_ absent-value)
                  '#f
                  _%$%lock215056215066%_))
             (_%weak-keys215080%_
              (if (eq? _%$%weak-keys215057215067%_ absent-value)
                  '#f
                  _%$%weak-keys215057215067%_))
             (_%weak-values215082%_
              (if (eq? _%$%weak-values215058215068%_ absent-value)
                  '#f
                  _%$%weak-values215058215068%_)))
        (letrec ((_%table-seed215084%_
                  (lambda ()
                    (if (fixnum? _%seed215072%_)
                        _%seed215072%_
                        (random-integer (macro-max-fixnum32)))))
                 (_%finish215085%_
                  (lambda (_%raw215184%_)
                    (if _%lock215078%_
                        (let* ((_%table215186%_
                                (let ((_g223419_ _%raw215184%_))
                                  (if (##structure-direct-instance-of?
                                       _g223419_
                                       'HashTable::t)
                                      _g223419_
                                      (let ()
                                        (##fast-call
                                         cast-adapt
                                         HashTable::interface
                                         _g223419_)))))
                               (_%lock215189%_ _%lock215078%_)
                               (_%lock215194%_
                                (let ((_g223420_ _%lock215189%_))
                                  (if (##structure-direct-instance-of?
                                       _g223420_
                                       'Locker::t)
                                      _g223420_
                                      (let ()
                                        (##fast-call
                                         cast-adapt
                                         Locker::interface
                                         _g223420_))))))
                          (__make-locked-hash-table
                           _%table215186%_
                           _%lock215194%_))
                        _%raw215184%_)))
                 (_%make215086%_
                  (lambda (_%kons215175%_ _%hash215176%_ _%test215177%_)
                    (let* ((_%size215179%_
                            (let ()
                              (##fast-call
                               raw-table-size-hint->size
                               _%size-hint215070%_)))
                           (_%table215181%_
                            (##make-vector _%size215179%_ (macro-unused-obj)))
                           (__tmp223541
                            (_%kons215175%_
                             _%table215181%_
                             '0
                             (##fxquotient _%size215179%_ '2)
                             _%hash215176%_
                             _%test215177%_
                             (let ()
                               (declare (not safe))
                               (_%table-seed215084%_))
                             '#f)))
                      (declare (not safe))
                      (_%finish215085%_ __tmp223541))))
                 (_%make-gc-hash-table215087%_
                  (lambda ()
                    (let ((__tmp223542
                           (let ()
                             (##fast-call
                              make-gc-table__1
                              _%size-hint215070%_
                              gc-hash-table::t))))
                      (declare (not safe))
                      (_%finish215085%_ __tmp223542))))
                 (_%make-gambit-table215088%_
                  (lambda ()
                    (let* ((_%size215156%_
                            (let ((_%$e215153%_ _%size-hint215070%_))
                              (if _%$e215153%_
                                  _%$e215153%_
                                  (macro-absent-obj))))
                           (_%test215161%_
                            (let ((_%$e215158%_ _%test215074%_))
                              (if _%$e215158%_ _%$e215158%_ equal?)))
                           (_%hash215169%_
                            (let ((_%$e215163%_ _%hash215076%_))
                              (if _%$e215163%_
                                  _%$e215163%_
                                  (if (eq? _%test215161%_ eq?)
                                      eq?-hash
                                      (if (eq? _%test215161%_ eqv?)
                                          eqv?-hash
                                          equal?-hash)))))
                           (_%ht215171%_
                            (make-table
                             'size:
                             _%size215156%_
                             'test:
                             _%test215161%_
                             'hash:
                             _%hash215169%_
                             'weak-keys:
                             _%weak-keys215080%_
                             'weak-values:
                             _%weak-values215082%_)))
                      (declare (not safe))
                      (_%finish215085%_ _%ht215171%_)))))
          (if (or _%weak-keys215080%_ _%weak-values215082%_)
              (let () (declare (not safe)) (_%make-gambit-table215088%_))
              (if (and (or (eq? _%test215074%_ eq?) (eq? _%test215074%_ ##eq?))
                       (or (not _%hash215076%_)
                           (eq? _%hash215076%_ eq?-hash)
                           (eq? _%hash215076%_ eq-hash))
                       (not _%seed215072%_))
                  (let () (declare (not safe)) (_%make-gc-hash-table215087%_))
                  (if (and (or (eq? _%test215074%_ eq?)
                               (eq? _%test215074%_ ##eq?))
                           (or (not _%hash215076%_)
                               (eq? _%hash215076%_ eq?-hash)
                               (eq? _%hash215076%_ eq-hash)))
                      (let ()
                        (declare (not safe))
                        (_%make215086%_ make-eq-hash-table eq-hash eq?))
                      (if (and (or (eq? _%test215074%_ eqv?)
                                   (eq? _%test215074%_ ##eqv?))
                               (or (not _%hash215076%_)
                                   (eq? _%hash215076%_ eqv?-hash)
                                   (eq? _%hash215076%_ eqv-hash)))
                          (let ()
                            (declare (not safe))
                            (_%make215086%_ make-eqv-hash-table eqv-hash eqv?))
                          (if (and (or (eq? _%test215074%_ eq?)
                                       (eq? _%test215074%_ ##eq?))
                                   (or (eq? _%hash215076%_ symbolic-hash)
                                       (eq? _%hash215076%_ ##symbol-hash)))
                              (let ()
                                (declare (not safe))
                                (_%make215086%_
                                 make-symbol-hash-table
                                 symbolic-hash
                                 eq?))
                              (if (and (or (eq? _%test215074%_ eq?)
                                           (eq? _%test215074%_ ##eq?))
                                       (eq? _%hash215076%_ immediate-hash))
                                  (let ()
                                    (declare (not safe))
                                    (_%make215086%_
                                     make-immediate-hash-table
                                     immediate-hash
                                     eq?))
                                  (if (and (or (eq? _%test215074%_ equal?)
                                               (eq? _%test215074%_ ##equal?)
                                               (eq? _%test215074%_ string=?)
                                               (eq? _%test215074%_ ##string=?))
                                           (or (eq? _%hash215076%_ string-hash)
                                               (eq? _%hash215076%_
                                                    ##string=?-hash)))
                                      (let ()
                                        (declare (not safe))
                                        (_%make215086%_
                                         make-string-hash-table
                                         string-hash
                                         ##string=?))
                                      (if (and (eq? _%test215074%_ equal?)
                                               (not _%hash215076%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%make215086%_
                                             make-generic-hash-table
                                             equal?-hash
                                             equal?))
                                          (if (procedure? _%test215074%_)
                                              (if (procedure? _%hash215076%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make215086%_
                                                     make-generic-hash-table
                                                     _%hash215076%_
                                                     _%test215074%_))
                                                  (let ()
                                                    (let ()
                                                      (declare (not safe))
                                                      (error '"bad hash table hash function; expected procedure"
                                                             _%hash215076%_))
                                                    '#!void))
                                              (let ()
                                                (let ()
                                                  (declare (not safe))
                                                  (error '"bad hash table test function; expected procedure"
                                                         _%test215074%_))
                                                '#!void))))))))))))))
  (define make-hash-storage__@
    (letrec ((_g223550_
              (lambda (_g223551_
                       #!optional
                       (_g223553_ '#!missing-argument)
                       #!rest
                       _g223552_)
                (if (##vector? _g223551_)
                    (let _g223554_ ((_g223556_ _g223553_) (_g223557_ #f))
                      (cond ((##not (##pair? _g223556_))
                             (##apply make-hash-storage__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g223553_))
                            ((##keyword? (##car _g223556_))
                             (let _g223555_ ((_g223556_ _g223556_)
                                             (_g223543_ absent-value)
                                             (_g223544_ absent-value)
                                             (_g223545_ absent-value)
                                             (_g223546_ absent-value)
                                             (_g223547_ absent-value)
                                             (_g223548_ absent-value)
                                             (_g223549_ absent-value))
                               (if (##pair? _g223556_)
                                   (let ((_g223558_ (##car _g223556_))
                                         (_g223559_ (##cdr _g223556_)))
                                     (cond ((##not (##pair? _g223559_))
                                            (##apply keyword-dispatch
                                                     _g223551_
                                                     _g223550_
                                                     _g223553_))
                                           ((and (##eq? _g223558_ 'size:)
                                                 (##eq? _g223543_
                                                        absent-value))
                                            (_g223555_
                                             (##cdr _g223559_)
                                             (##car _g223559_)
                                             _g223544_
                                             _g223545_
                                             _g223546_
                                             _g223547_
                                             _g223548_
                                             _g223549_))
                                           ((and (##eq? _g223558_ 'seed:)
                                                 (##eq? _g223544_
                                                        absent-value))
                                            (_g223555_
                                             (##cdr _g223559_)
                                             _g223543_
                                             (##car _g223559_)
                                             _g223545_
                                             _g223546_
                                             _g223547_
                                             _g223548_
                                             _g223549_))
                                           ((and (##eq? _g223558_ 'test:)
                                                 (##eq? _g223545_
                                                        absent-value))
                                            (_g223555_
                                             (##cdr _g223559_)
                                             _g223543_
                                             _g223544_
                                             (##car _g223559_)
                                             _g223546_
                                             _g223547_
                                             _g223548_
                                             _g223549_))
                                           ((and (##eq? _g223558_ 'hash:)
                                                 (##eq? _g223546_
                                                        absent-value))
                                            (_g223555_
                                             (##cdr _g223559_)
                                             _g223543_
                                             _g223544_
                                             _g223545_
                                             (##car _g223559_)
                                             _g223547_
                                             _g223548_
                                             _g223549_))
                                           ((and (##eq? _g223558_ 'lock:)
                                                 (##eq? _g223547_
                                                        absent-value))
                                            (_g223555_
                                             (##cdr _g223559_)
                                             _g223543_
                                             _g223544_
                                             _g223545_
                                             _g223546_
                                             (##car _g223559_)
                                             _g223548_
                                             _g223549_))
                                           ((and (##eq? _g223558_ 'weak-keys:)
                                                 (##eq? _g223548_
                                                        absent-value))
                                            (_g223555_
                                             (##cdr _g223559_)
                                             _g223543_
                                             _g223544_
                                             _g223545_
                                             _g223546_
                                             _g223547_
                                             (##car _g223559_)
                                             _g223549_))
                                           ((and (##eq? _g223558_
                                                        'weak-values:)
                                                 (##eq? _g223549_
                                                        absent-value))
                                            (_g223555_
                                             (##cdr _g223559_)
                                             _g223543_
                                             _g223544_
                                             _g223545_
                                             _g223546_
                                             _g223547_
                                             _g223548_
                                             (##car _g223559_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g223551_
                                                     _g223550_
                                                     _g223553_))))
                                   (if _g223557_
                                       (begin
                                         (##set-cdr! _g223557_ '())
                                         (##apply make-hash-storage__%
                                                  #f
                                                  _g223543_
                                                  _g223544_
                                                  _g223545_
                                                  _g223546_
                                                  _g223547_
                                                  _g223548_
                                                  _g223549_
                                                  _g223553_))
                                       (make-hash-storage__%
                                        #f
                                        _g223543_
                                        _g223544_
                                        _g223545_
                                        _g223546_
                                        _g223547_
                                        _g223548_
                                        _g223549_)))))
                            ((or (##eq? (##car _g223556_) '#!key)
                                 (##eq? (##car _g223556_) '#!rest))
                             (##apply keyword-dispatch
                                      _g223551_
                                      _g223550_
                                      _g223553_))
                            (else (_g223554_ (##cdr _g223556_) _g223556_))))
                    (##apply make-hash-storage__%
                             _g223551_
                             (symbolic-table-ref _g223551_ 'size: absent-value)
                             (symbolic-table-ref _g223551_ 'seed: absent-value)
                             (symbolic-table-ref _g223551_ 'test: absent-value)
                             (symbolic-table-ref _g223551_ 'hash: absent-value)
                             (symbolic-table-ref _g223551_ 'lock: absent-value)
                             (symbolic-table-ref
                              _g223551_
                              'weak-keys:
                              absent-value)
                             (symbolic-table-ref
                              _g223551_
                              'weak-values:
                              absent-value)
                             (if (##eq? _g223553_ '#!missing-argument)
                                 _g223552_
                                 (##cons _g223553_ _g223552_)))))))
      _g223550_))
  (define make-hash-storage
    (lambda _%$%args215059215223%_
      (make-hash-storage__@
       '#(weak-values:
          #f
          lock:
          #f
          #f
          #f
          #f
          test:
          weak-keys:
          #f
          #f
          hash:
          #f
          #f
          #f
          #f
          #f
          #f
          seed:
          #f
          size:
          #f)
       _%$%args215059215223%_)))
  (define __make-hash-table::construct
    (lambda (_%make215028%_
             _%size215030%_
             _%seed215031%_
             _%test215032%_
             _%hash215033%_
             _%lock215034%_
             _%weak-keys215035%_
             _%weak-values215036%_)
      (_%make215028%_
       (make-hash-storage__%
        '#f
        _%size215030%_
        _%seed215031%_
        _%test215032%_
        _%hash215033%_
        _%lock215034%_
        _%weak-keys215035%_
        _%weak-values215036%_))))
  (define make-hash-table__%
    (lambda (_%@@keywords214973%_
             _%$%size214964214974%_
             _%$%seed214965214976%_
             _%$%test214966214978%_
             _%$%hash214967214980%_
             _%$%lock214968214982%_
             _%$%weak-keys214969214984%_
             _%$%weak-values214970214986%_)
      (let* ((_%size214989%_
              (if (eq? _%$%size214964214974%_ absent-value)
                  '#f
                  _%$%size214964214974%_))
             (_%seed214992%_
              (if (eq? _%$%seed214965214976%_ absent-value)
                  '#f
                  _%$%seed214965214976%_))
             (_%test214995%_
              (if (eq? _%$%test214966214978%_ absent-value)
                  equal?
                  _%$%test214966214978%_))
             (_%hash214998%_
              (if (eq? _%$%hash214967214980%_ absent-value)
                  '#f
                  _%$%hash214967214980%_))
             (_%lock215001%_
              (if (eq? _%$%lock214968214982%_ absent-value)
                  '#f
                  _%$%lock214968214982%_))
             (_%weak-keys215004%_
              (if (eq? _%$%weak-keys214969214984%_ absent-value)
                  '#f
                  _%$%weak-keys214969214984%_))
             (_%weak-values215007%_
              (if (eq? _%$%weak-values214970214986%_ absent-value)
                  '#f
                  _%$%weak-values214970214986%_)))
        (declare (not safe))
        (__make-hash-table::construct
         make-HashTable
         _%size214989%_
         _%seed214992%_
         _%test214995%_
         _%hash214998%_
         _%lock215001%_
         _%weak-keys215004%_
         _%weak-values215007%_))))
  (define make-hash-table__@
    (letrec ((_g223567_
              (lambda (_g223568_
                       #!optional
                       (_g223570_ '#!missing-argument)
                       #!rest
                       _g223569_)
                (if (##vector? _g223568_)
                    (let _g223571_ ((_g223573_ _g223570_) (_g223574_ #f))
                      (cond ((##not (##pair? _g223573_))
                             (##apply make-hash-table__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g223570_))
                            ((##keyword? (##car _g223573_))
                             (let _g223572_ ((_g223573_ _g223573_)
                                             (_g223560_ absent-value)
                                             (_g223561_ absent-value)
                                             (_g223562_ absent-value)
                                             (_g223563_ absent-value)
                                             (_g223564_ absent-value)
                                             (_g223565_ absent-value)
                                             (_g223566_ absent-value))
                               (if (##pair? _g223573_)
                                   (let ((_g223575_ (##car _g223573_))
                                         (_g223576_ (##cdr _g223573_)))
                                     (cond ((##not (##pair? _g223576_))
                                            (##apply keyword-dispatch
                                                     _g223568_
                                                     _g223567_
                                                     _g223570_))
                                           ((and (##eq? _g223575_ 'size:)
                                                 (##eq? _g223560_
                                                        absent-value))
                                            (_g223572_
                                             (##cdr _g223576_)
                                             (##car _g223576_)
                                             _g223561_
                                             _g223562_
                                             _g223563_
                                             _g223564_
                                             _g223565_
                                             _g223566_))
                                           ((and (##eq? _g223575_ 'seed:)
                                                 (##eq? _g223561_
                                                        absent-value))
                                            (_g223572_
                                             (##cdr _g223576_)
                                             _g223560_
                                             (##car _g223576_)
                                             _g223562_
                                             _g223563_
                                             _g223564_
                                             _g223565_
                                             _g223566_))
                                           ((and (##eq? _g223575_ 'test:)
                                                 (##eq? _g223562_
                                                        absent-value))
                                            (_g223572_
                                             (##cdr _g223576_)
                                             _g223560_
                                             _g223561_
                                             (##car _g223576_)
                                             _g223563_
                                             _g223564_
                                             _g223565_
                                             _g223566_))
                                           ((and (##eq? _g223575_ 'hash:)
                                                 (##eq? _g223563_
                                                        absent-value))
                                            (_g223572_
                                             (##cdr _g223576_)
                                             _g223560_
                                             _g223561_
                                             _g223562_
                                             (##car _g223576_)
                                             _g223564_
                                             _g223565_
                                             _g223566_))
                                           ((and (##eq? _g223575_ 'lock:)
                                                 (##eq? _g223564_
                                                        absent-value))
                                            (_g223572_
                                             (##cdr _g223576_)
                                             _g223560_
                                             _g223561_
                                             _g223562_
                                             _g223563_
                                             (##car _g223576_)
                                             _g223565_
                                             _g223566_))
                                           ((and (##eq? _g223575_ 'weak-keys:)
                                                 (##eq? _g223565_
                                                        absent-value))
                                            (_g223572_
                                             (##cdr _g223576_)
                                             _g223560_
                                             _g223561_
                                             _g223562_
                                             _g223563_
                                             _g223564_
                                             (##car _g223576_)
                                             _g223566_))
                                           ((and (##eq? _g223575_
                                                        'weak-values:)
                                                 (##eq? _g223566_
                                                        absent-value))
                                            (_g223572_
                                             (##cdr _g223576_)
                                             _g223560_
                                             _g223561_
                                             _g223562_
                                             _g223563_
                                             _g223564_
                                             _g223565_
                                             (##car _g223576_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g223568_
                                                     _g223567_
                                                     _g223570_))))
                                   (if _g223574_
                                       (begin
                                         (##set-cdr! _g223574_ '())
                                         (##apply make-hash-table__%
                                                  #f
                                                  _g223560_
                                                  _g223561_
                                                  _g223562_
                                                  _g223563_
                                                  _g223564_
                                                  _g223565_
                                                  _g223566_
                                                  _g223570_))
                                       (make-hash-table__%
                                        #f
                                        _g223560_
                                        _g223561_
                                        _g223562_
                                        _g223563_
                                        _g223564_
                                        _g223565_
                                        _g223566_)))))
                            ((or (##eq? (##car _g223573_) '#!key)
                                 (##eq? (##car _g223573_) '#!rest))
                             (##apply keyword-dispatch
                                      _g223568_
                                      _g223567_
                                      _g223570_))
                            (else (_g223571_ (##cdr _g223573_) _g223573_))))
                    (##apply make-hash-table__%
                             _g223568_
                             (symbolic-table-ref _g223568_ 'size: absent-value)
                             (symbolic-table-ref _g223568_ 'seed: absent-value)
                             (symbolic-table-ref _g223568_ 'test: absent-value)
                             (symbolic-table-ref _g223568_ 'hash: absent-value)
                             (symbolic-table-ref _g223568_ 'lock: absent-value)
                             (symbolic-table-ref
                              _g223568_
                              'weak-keys:
                              absent-value)
                             (symbolic-table-ref
                              _g223568_
                              'weak-values:
                              absent-value)
                             (if (##eq? _g223570_ '#!missing-argument)
                                 _g223569_
                                 (##cons _g223570_ _g223569_)))))))
      _g223567_))
  (define make-hash-table
    (lambda _%$%args214971215021%_
      (make-hash-table__@
       '#(weak-values:
          #f
          lock:
          #f
          #f
          #f
          #f
          test:
          weak-keys:
          #f
          #f
          hash:
          #f
          #f
          #f
          #f
          #f
          #f
          seed:
          #f
          size:
          #f)
       _%$%args214971215021%_)))
  (define __make-hash-table-eq::construct
    (lambda (_%make214945%_ _%args214947%_)
      (_%make214945%_
       (let ((_g223421_ make-hash-storage)
             (_g223422_ 'test:)
             (_g223423_ eq?)
             (_g223424_ _%args214947%_))
         (if (list? _g223424_)
             (##apply _g223421_ _g223422_ _g223423_ _g223424_)
             (apply _g223421_ _g223422_ _g223423_ _g223424_))))))
  (define make-hash-table-eq
    (lambda _%args214936%_
      (let ()
        (declare (not safe))
        (__make-hash-table-eq::construct make-HashTable _%args214936%_))))
  (define __make-hash-table-eqv::construct
    (lambda (_%make214918%_ _%args214920%_)
      (_%make214918%_
       (let ((_g223425_ make-hash-storage)
             (_g223426_ 'test:)
             (_g223427_ eqv?)
             (_g223428_ _%args214920%_))
         (if (list? _g223428_)
             (##apply _g223425_ _g223426_ _g223427_ _g223428_)
             (apply _g223425_ _g223426_ _g223427_ _g223428_))))))
  (define make-hash-table-eqv
    (lambda _%args214909%_
      (let ()
        (declare (not safe))
        (__make-hash-table-eqv::construct make-HashTable _%args214909%_))))
  (define __make-hash-table-immediate::construct
    (lambda (_%make214891%_ _%args214893%_)
      (_%make214891%_
       (let ((_g223429_ make-hash-storage)
             (_g223430_ 'test:)
             (_g223431_ eq?)
             (_g223432_ 'hash:)
             (_g223433_ immediate-hash)
             (_g223434_ _%args214893%_))
         (if (list? _g223434_)
             (##apply _g223429_
                      _g223430_
                      _g223431_
                      _g223432_
                      _g223433_
                      _g223434_)
             (apply _g223429_
                    _g223430_
                    _g223431_
                    _g223432_
                    _g223433_
                    _g223434_))))))
  (define make-hash-table-immediate
    (lambda _%args214882%_
      (let ()
        (declare (not safe))
        (__make-hash-table-immediate::construct
         make-HashTable
         _%args214882%_))))
  (define __make-hash-table-symbolic::construct
    (lambda (_%make214864%_ _%args214866%_)
      (_%make214864%_
       (let ((_g223435_ make-hash-storage)
             (_g223436_ 'test:)
             (_g223437_ eq?)
             (_g223438_ 'hash:)
             (_g223439_ symbolic-hash)
             (_g223440_ _%args214866%_))
         (if (list? _g223440_)
             (##apply _g223435_
                      _g223436_
                      _g223437_
                      _g223438_
                      _g223439_
                      _g223440_)
             (apply _g223435_
                    _g223436_
                    _g223437_
                    _g223438_
                    _g223439_
                    _g223440_))))))
  (define make-hash-table-symbolic
    (lambda _%args214856%_
      (let ()
        (declare (not safe))
        (__make-hash-table-symbolic::construct
         make-SymbolicTable
         _%args214856%_))))
  (define __make-hash-table-string::construct
    (lambda (_%make214838%_ _%args214840%_)
      (_%make214838%_
       (let ((_g223441_ make-hash-storage)
             (_g223442_ 'test:)
             (_g223443_ string=?)
             (_g223444_ 'hash:)
             (_g223445_ string-hash)
             (_g223446_ _%args214840%_))
         (if (list? _g223446_)
             (##apply _g223441_
                      _g223442_
                      _g223443_
                      _g223444_
                      _g223445_
                      _g223446_)
             (apply _g223441_
                    _g223442_
                    _g223443_
                    _g223444_
                    _g223445_
                    _g223446_))))))
  (define make-hash-table-string
    (lambda _%args214830%_
      (let ()
        (declare (not safe))
        (__make-hash-table-string::construct
         make-StringTable
         _%args214830%_))))
  (define __list->hash-table!
    (lambda (_%lst214718%_ _%h214719%_)
      (let ((_%h214729%_ _%h214719%_))
        (for-each
         (lambda (_%el214742%_)
           (let* ((_%$%el214744214751%_ _%el214742%_)
                  (_%$%E214746214755%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (error '"No clause matching"
                              _%$%el214744214751%_
                              '([k . v])))
                     '#!void))
                  (_%$%K214747214818%_
                   (lambda (_%v214758%_ _%k214759%_)
                     (let* ((_%$%instance214760214762%_ _%h214729%_)
                            (_%key214765%_ _%k214759%_)
                            (_%value214768%_ _%v214758%_)
                            (_%key214780%_
                             (let ((_%owner214772%_ _%$%instance214760214762%_)
                                   (_%candidate214774%_ _%key214765%_))
                               ((let* ((_%obj214777%_ _%owner214772%_)
                                       (__method223447
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj214777%_
                                           '|[:0:]#Table::check-argument-0|))))
                                  (if __method223447
                                      (let ()
                                        (declare (not safe))
                                        (__method223447 _%obj214777%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj214777%_
                                                 '|[:0:]#Table::check-argument-0|))
                                        '#!void)))
                                _%candidate214774%_)))
                            (_%key214782%_ _%key214780%_)
                            (_%value214804%_
                             (let ((_%owner214796%_ _%$%instance214760214762%_)
                                   (_%candidate214798%_ _%value214768%_))
                               ((let* ((_%obj214801%_ _%owner214796%_)
                                       (__method223448
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj214801%_
                                           '|[:0:]#Table::check-argument-1|))))
                                  (if __method223448
                                      (let ()
                                        (declare (not safe))
                                        (__method223448 _%obj214801%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj214801%_
                                                 '|[:0:]#Table::check-argument-1|))
                                        '#!void)))
                                _%candidate214798%_)))
                            (_%value214806%_ _%value214804%_))
                       (declare (not safe))
                       (let ((_%object214810214815%_
                              (##unchecked-structure-ref
                               _%$%instance214760214762%_
                               '1
                               '#f
                               'set!))
                             (_%method214811214816%_
                              (##unchecked-structure-ref
                               _%$%instance214760214762%_
                               '9
                               '#f
                               'set!)))
                         (_%method214811214816%_
                          _%object214810214815%_
                          _%key214782%_
                          _%value214806%_))))))
             (if (pair? _%$%el214744214751%_)
                 (let ((_%$%hd214748214821%_ (##car _%$%el214744214751%_))
                       (_%$%tl214749214823%_ (##cdr _%$%el214744214751%_)))
                   (let* ((_%k214826%_ _%$%hd214748214821%_)
                          (_%v214828%_ _%$%tl214749214823%_))
                     (declare (not safe))
                     (_%$%K214747214818%_ _%v214828%_ _%k214826%_)))
                 (let () (declare (not safe)) (_%$%E214746214755%_)))))
         _%lst214718%_)
        _%h214729%_)))
  (define list->hash-table!
    (lambda (_%lst214691%_ _%h214692%_)
      (if (##structure-instance-of? _%h214692%_ 'Table::template::t)
          (let ()
            (declare (not safe))
            (__list->hash-table! _%lst214691%_ _%h214692%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@421.53-421.54"
               'contract:
               '(Table::template? h)
               'value:
               _%h214692%_))
            '#!void))))
  (define _%__$%fill-typed-alist!208273208290%_
    (lambda (_%lst214608%_ _%h214609%_)
      (let* ((_%lst214619%_ _%lst214608%_) (_%h214624%_ _%h214609%_))
        (for-each
         (lambda (_%el214635%_)
           (let* ((_%$%el214642214649%_ _%el214635%_)
                  (_%$%E214644214653%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (error '"No clause matching"
                              _%$%el214642214649%_
                              '([k . v])))
                     '#!void))
                  (_%$%K214645214676%_
                   (lambda (_%v214656%_ _%k214657%_)
                     (let* ((_%$%self206424214659%_ _%h214624%_)
                            (_%key214662%_ _%k214657%_)
                            (_%value214665%_ _%v214656%_))
                       (declare (not safe))
                       (let ((_%object214668214673%_
                              (##unchecked-structure-ref
                               _%$%self206424214659%_
                               '1
                               '#f
                               'set!))
                             (_%method214669214674%_
                              (##unchecked-structure-ref
                               _%$%self206424214659%_
                               '9
                               '#f
                               'set!)))
                         (_%method214669214674%_
                          _%object214668214673%_
                          _%key214662%_
                          _%value214665%_))))))
             (let ((_%$%hd214646214679%_ (##car _%$%el214642214649%_))
                   (_%$%tl214647214681%_ (##cdr _%$%el214642214649%_)))
               (let* ((_%k214684%_ _%$%hd214646214679%_)
                      (_%v214686%_ _%$%tl214647214681%_))
                 (declare (not safe))
                 (_%$%K214645214676%_ _%v214686%_ _%k214684%_)))))
         _%lst214619%_)
        _%h214624%_)))
  (define _%$%fill-typed-alist!208273208292%_
    (lambda (_%lst214579%_ _%h214580%_)
      (let* ((_%lst214590%_ _%lst214579%_) (_%h214595%_ _%h214580%_))
        (declare (not safe))
        (_%__$%fill-typed-alist!208273208290%_ _%lst214590%_ _%h214595%_))))
  (define __plist->hash-table!
    (lambda (_%lst214433%_ _%h214434%_)
      (let ((_%h214444%_ _%h214434%_))
        (let _%loop214457%_ ((_%rest214460%_ _%lst214433%_))
          (let* ((_%$%rest214462214474%_ _%rest214460%_)
                 (_%$%else214465214482%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"bad property list -- uneven list"
                             _%lst214433%_)))))
            (let ((_%$%K214468214557%_
                   (lambda (_%rest214493%_ _%v214494%_ _%k214495%_)
                     (let* ((_%$%instance214496214498%_ _%h214444%_)
                            (_%key214501%_ _%k214495%_)
                            (_%value214504%_ _%v214494%_)
                            (_%key214516%_
                             (let ((_%owner214508%_ _%$%instance214496214498%_)
                                   (_%candidate214510%_ _%key214501%_))
                               ((let* ((_%obj214513%_ _%owner214508%_)
                                       (__method223449
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj214513%_
                                           '|[:0:]#Table::check-argument-0|))))
                                  (if __method223449
                                      (let ()
                                        (declare (not safe))
                                        (__method223449 _%obj214513%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj214513%_
                                                 '|[:0:]#Table::check-argument-0|))
                                        '#!void)))
                                _%candidate214510%_)))
                            (_%key214518%_ _%key214516%_)
                            (_%value214543%_
                             (let ((_%owner214535%_ _%$%instance214496214498%_)
                                   (_%candidate214537%_ _%value214504%_))
                               ((let* ((_%obj214540%_ _%owner214535%_)
                                       (__method223450
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj214540%_
                                           '|[:0:]#Table::check-argument-1|))))
                                  (if __method223450
                                      (let ()
                                        (declare (not safe))
                                        (__method223450 _%obj214540%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj214540%_
                                                 '|[:0:]#Table::check-argument-1|))
                                        '#!void)))
                                _%candidate214537%_)))
                            (_%value214545%_ _%value214543%_))
                       (declare (not safe))
                       (let ((_%object214549214554%_
                              (##unchecked-structure-ref
                               _%$%instance214496214498%_
                               '1
                               '#f
                               'set!))
                             (_%method214550214555%_
                              (##unchecked-structure-ref
                               _%$%instance214496214498%_
                               '9
                               '#f
                               'set!)))
                         (_%method214550214555%_
                          _%object214549214554%_
                          _%key214518%_
                          _%value214545%_)))
                     (let ()
                       (declare (not safe))
                       (_%loop214457%_ _%rest214493%_))))
                  (_%$%K214467214487%_ (lambda () _%h214444%_)))
              (let ((_%$%try-match214464214490%_
                     (lambda ()
                       (if (null? _%$%rest214462214474%_)
                           (let () (declare (not safe)) (_%$%K214467214487%_))
                           (let ()
                             (declare (not safe))
                             (_%$%else214465214482%_))))))
                (if (pair? _%$%rest214462214474%_)
                    (let ((_%$%tl214470214562%_ (##cdr _%$%rest214462214474%_))
                          (_%$%hd214469214560%_
                           (##car _%$%rest214462214474%_)))
                      (if (pair? _%$%tl214470214562%_)
                          (let ((_%$%tl214472214569%_
                                 (##cdr _%$%tl214470214562%_))
                                (_%$%hd214471214567%_
                                 (##car _%$%tl214470214562%_)))
                            (let ((_%k214565%_ _%$%hd214469214560%_)
                                  (_%v214572%_ _%$%hd214471214567%_)
                                  (_%rest214574%_ _%$%tl214472214569%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K214468214557%_
                                 _%rest214574%_
                                 _%v214572%_
                                 _%k214565%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else214465214482%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match214464214490%_))))))))))
  (define plist->hash-table!
    (lambda (_%lst214406%_ _%h214407%_)
      (if (##structure-instance-of? _%h214407%_ 'Table::template::t)
          (let ()
            (declare (not safe))
            (__plist->hash-table! _%lst214406%_ _%h214407%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@429.54-429.55"
               'contract:
               '(Table::template? h)
               'value:
               _%h214407%_))
            '#!void))))
  (define _%__$%fill-typed-plist!208294208311%_
    (lambda (_%lst214300%_ _%h214301%_)
      (let* ((_%lst214311%_ _%lst214300%_) (_%h214316%_ _%h214301%_))
        (let _%loop214327%_ ((_%rest214330%_ _%lst214311%_))
          (let* ((_%$%rest214332214344%_ _%rest214330%_)
                 (_%$%else214335214352%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"bad property list -- uneven list"
                             _%lst214311%_)))))
            (let ((_%$%K214338214384%_
                   (lambda (_%rest214363%_ _%v214364%_ _%k214365%_)
                     (let* ((_%$%self206424214367%_ _%h214316%_)
                            (_%key214370%_ _%k214365%_)
                            (_%value214373%_ _%v214364%_))
                       (declare (not safe))
                       (let ((_%object214376214381%_
                              (##unchecked-structure-ref
                               _%$%self206424214367%_
                               '1
                               '#f
                               'set!))
                             (_%method214377214382%_
                              (##unchecked-structure-ref
                               _%$%self206424214367%_
                               '9
                               '#f
                               'set!)))
                         (_%method214377214382%_
                          _%object214376214381%_
                          _%key214370%_
                          _%value214373%_)))
                     (let ()
                       (declare (not safe))
                       (_%loop214327%_ _%rest214363%_))))
                  (_%$%K214337214357%_ (lambda () _%h214316%_)))
              (let ((_%$%try-match214334214360%_
                     (lambda ()
                       (if (null? _%$%rest214332214344%_)
                           (let () (declare (not safe)) (_%$%K214337214357%_))
                           (let ()
                             (declare (not safe))
                             (_%$%else214335214352%_))))))
                (if (pair? _%$%rest214332214344%_)
                    (let ((_%$%tl214340214389%_ (##cdr _%$%rest214332214344%_))
                          (_%$%hd214339214387%_
                           (##car _%$%rest214332214344%_)))
                      (if (pair? _%$%tl214340214389%_)
                          (let ((_%$%tl214342214396%_
                                 (##cdr _%$%tl214340214389%_))
                                (_%$%hd214341214394%_
                                 (##car _%$%tl214340214389%_)))
                            (let ((_%k214392%_ _%$%hd214339214387%_)
                                  (_%v214399%_ _%$%hd214341214394%_)
                                  (_%rest214401%_ _%$%tl214342214396%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K214338214384%_
                                 _%rest214401%_
                                 _%v214399%_
                                 _%k214392%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else214335214352%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match214334214360%_))))))))))
  (define _%$%fill-typed-plist!208294208313%_
    (lambda (_%lst214271%_ _%h214272%_)
      (let* ((_%lst214282%_ _%lst214271%_) (_%h214287%_ _%h214272%_))
        (declare (not safe))
        (_%__$%fill-typed-plist!208294208311%_ _%lst214282%_ _%h214287%_))))
  (define __list->hash-table
    (lambda (_%lst214221%_ . _%args214222%_)
      (let ((_%h214241%_
             (let ((_g223451_ (##apply make-hash-storage _%args214222%_)))
               (if (##structure-direct-instance-of? _g223451_ 'HashTable::t)
                   _g223451_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223451_))))))
        (let* ((_%lst214252%_ _%lst214221%_) (_%h214255%_ _%h214241%_))
          (declare (not safe))
          (__list->hash-table! _%lst214252%_ _%h214255%_))
        _%h214241%_)))
  (define list->hash-table
    (lambda (_%lst214200%_ . _%args214202%_)
      (##apply __list->hash-table _%lst214200%_ _%args214202%_)))
  (define __list->hash-table-eq
    (lambda (_%lst214153%_ . _%args214154%_)
      (let ((_%h214173%_
             (let ((_g223452_
                    (##apply make-hash-storage 'test: eq? _%args214154%_)))
               (if (##structure-direct-instance-of? _g223452_ 'HashTable::t)
                   _g223452_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223452_))))))
        (let* ((_%lst214184%_ _%lst214153%_) (_%h214187%_ _%h214173%_))
          (declare (not safe))
          (__list->hash-table! _%lst214184%_ _%h214187%_))
        _%h214173%_)))
  (define list->hash-table-eq
    (lambda (_%lst214132%_ . _%args214134%_)
      (##apply __list->hash-table-eq _%lst214132%_ _%args214134%_)))
  (define __list->hash-table-eqv
    (lambda (_%lst214085%_ . _%args214086%_)
      (let ((_%h214105%_
             (let ((_g223453_
                    (##apply make-hash-storage 'test: eqv? _%args214086%_)))
               (if (##structure-direct-instance-of? _g223453_ 'HashTable::t)
                   _g223453_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223453_))))))
        (let* ((_%lst214116%_ _%lst214085%_) (_%h214119%_ _%h214105%_))
          (declare (not safe))
          (__list->hash-table! _%lst214116%_ _%h214119%_))
        _%h214105%_)))
  (define list->hash-table-eqv
    (lambda (_%lst214064%_ . _%args214066%_)
      (##apply __list->hash-table-eqv _%lst214064%_ _%args214066%_)))
  (define __list->hash-table-symbolic
    (lambda (_%lst214017%_ . _%args214018%_)
      (let ((_%h214037%_
             (let ((_g223454_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             symbolic-hash
                             _%args214018%_)))
               (if (##structure-direct-instance-of?
                    _g223454_
                    'SymbolicTable::t)
                   _g223454_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g223454_))))))
        (let* ((_%lst214048%_ _%lst214017%_) (_%h214051%_ _%h214037%_))
          (declare (not safe))
          (__list->hash-table! _%lst214048%_ _%h214051%_))
        _%h214037%_)))
  (define list->hash-table-symbolic
    (lambda (_%lst213996%_ . _%args213998%_)
      (##apply __list->hash-table-symbolic _%lst213996%_ _%args213998%_)))
  (define __list->hash-table-string
    (lambda (_%lst213949%_ . _%args213950%_)
      (let ((_%h213969%_
             (let ((_g223455_
                    (##apply make-hash-storage
                             'test:
                             string=?
                             'hash:
                             string-hash
                             _%args213950%_)))
               (if (##structure-direct-instance-of? _g223455_ 'StringTable::t)
                   _g223455_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g223455_))))))
        (let* ((_%lst213980%_ _%lst213949%_) (_%h213983%_ _%h213969%_))
          (declare (not safe))
          (__list->hash-table! _%lst213980%_ _%h213983%_))
        _%h213969%_)))
  (define list->hash-table-string
    (lambda (_%lst213928%_ . _%args213930%_)
      (##apply __list->hash-table-string _%lst213928%_ _%args213930%_)))
  (define __list->hash-table-immediate
    (lambda (_%lst213881%_ . _%args213882%_)
      (let ((_%h213901%_
             (let ((_g223456_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             immediate-hash
                             _%args213882%_)))
               (if (##structure-direct-instance-of? _g223456_ 'HashTable::t)
                   _g223456_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223456_))))))
        (let* ((_%lst213912%_ _%lst213881%_) (_%h213915%_ _%h213901%_))
          (declare (not safe))
          (__list->hash-table! _%lst213912%_ _%h213915%_))
        _%h213901%_)))
  (define list->hash-table-immediate
    (lambda (_%lst213860%_ . _%args213862%_)
      (##apply __list->hash-table-immediate _%lst213860%_ _%args213862%_)))
  (define __plist->hash-table
    (lambda (_%lst213813%_ . _%args213814%_)
      (let ((_%h213833%_
             (let ((_g223457_ (##apply make-hash-storage _%args213814%_)))
               (if (##structure-direct-instance-of? _g223457_ 'HashTable::t)
                   _g223457_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223457_))))))
        (let* ((_%lst213844%_ _%lst213813%_) (_%h213847%_ _%h213833%_))
          (declare (not safe))
          (__plist->hash-table! _%lst213844%_ _%h213847%_))
        _%h213833%_)))
  (define plist->hash-table
    (lambda (_%lst213792%_ . _%args213794%_)
      (##apply __plist->hash-table _%lst213792%_ _%args213794%_)))
  (define __plist->hash-table-eq
    (lambda (_%lst213745%_ . _%args213746%_)
      (let ((_%h213765%_
             (let ((_g223458_
                    (##apply make-hash-storage 'test: eq? _%args213746%_)))
               (if (##structure-direct-instance-of? _g223458_ 'HashTable::t)
                   _g223458_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223458_))))))
        (let* ((_%lst213776%_ _%lst213745%_) (_%h213779%_ _%h213765%_))
          (declare (not safe))
          (__plist->hash-table! _%lst213776%_ _%h213779%_))
        _%h213765%_)))
  (define plist->hash-table-eq
    (lambda (_%lst213724%_ . _%args213726%_)
      (##apply __plist->hash-table-eq _%lst213724%_ _%args213726%_)))
  (define __plist->hash-table-eqv
    (lambda (_%lst213677%_ . _%args213678%_)
      (let ((_%h213697%_
             (let ((_g223459_
                    (##apply make-hash-storage 'test: eqv? _%args213678%_)))
               (if (##structure-direct-instance-of? _g223459_ 'HashTable::t)
                   _g223459_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223459_))))))
        (let* ((_%lst213708%_ _%lst213677%_) (_%h213711%_ _%h213697%_))
          (declare (not safe))
          (__plist->hash-table! _%lst213708%_ _%h213711%_))
        _%h213697%_)))
  (define plist->hash-table-eqv
    (lambda (_%lst213656%_ . _%args213658%_)
      (##apply __plist->hash-table-eqv _%lst213656%_ _%args213658%_)))
  (define __plist->hash-table-symbolic
    (lambda (_%lst213609%_ . _%args213610%_)
      (let ((_%h213629%_
             (let ((_g223460_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             symbolic-hash
                             _%args213610%_)))
               (if (##structure-direct-instance-of?
                    _g223460_
                    'SymbolicTable::t)
                   _g223460_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g223460_))))))
        (let* ((_%lst213640%_ _%lst213609%_) (_%h213643%_ _%h213629%_))
          (declare (not safe))
          (__plist->hash-table! _%lst213640%_ _%h213643%_))
        _%h213629%_)))
  (define plist->hash-table-symbolic
    (lambda (_%lst213588%_ . _%args213590%_)
      (##apply __plist->hash-table-symbolic _%lst213588%_ _%args213590%_)))
  (define __plist->hash-table-string
    (lambda (_%lst213541%_ . _%args213542%_)
      (let ((_%h213561%_
             (let ((_g223461_
                    (##apply make-hash-storage
                             'test:
                             string=?
                             'hash:
                             string-hash
                             _%args213542%_)))
               (if (##structure-direct-instance-of? _g223461_ 'StringTable::t)
                   _g223461_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g223461_))))))
        (let* ((_%lst213572%_ _%lst213541%_) (_%h213575%_ _%h213561%_))
          (declare (not safe))
          (__plist->hash-table! _%lst213572%_ _%h213575%_))
        _%h213561%_)))
  (define plist->hash-table-string
    (lambda (_%lst213520%_ . _%args213522%_)
      (##apply __plist->hash-table-string _%lst213520%_ _%args213522%_)))
  (define __plist->hash-table-immediate
    (lambda (_%lst213473%_ . _%args213474%_)
      (let ((_%h213493%_
             (let ((_g223462_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             immediate-hash
                             _%args213474%_)))
               (if (##structure-direct-instance-of? _g223462_ 'HashTable::t)
                   _g223462_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223462_))))))
        (let* ((_%lst213504%_ _%lst213473%_) (_%h213507%_ _%h213493%_))
          (declare (not safe))
          (__plist->hash-table! _%lst213504%_ _%h213507%_))
        _%h213493%_)))
  (define plist->hash-table-immediate
    (lambda (_%lst213452%_ . _%args213454%_)
      (##apply __plist->hash-table-immediate _%lst213452%_ _%args213454%_)))
  (define __hash-length
    (lambda (_%h213416%_)
      (let* ((_%h213426%_ _%h213416%_)
             (_%$%instance213438213440%_ _%h213426%_))
        (declare (not safe))
        (let ((_%object213444213449%_
               (##unchecked-structure-ref
                _%$%instance213438213440%_
                '1
                '#f
                'length))
              (_%method213445213450%_
               (##unchecked-structure-ref
                _%$%instance213438213440%_
                '6
                '#f
                'length)))
          (_%method213445213450%_ _%object213444213449%_)))))
  (define hash-length
    (lambda (_%h213390%_)
      (if (##structure-instance-of? _%h213390%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-length _%h213390%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@470.26-470.27"
               'contract:
               '(Table::template? h)
               'value:
               _%h213390%_))
            '#!void))))
  (define __hash-ref__case0
    (lambda (_%h213315%_ _%key213316%_)
      (let* ((_%h213326%_ _%h213315%_)
             (_%key213331%_ _%key213316%_)
             (_%result213384%_
              (let* ((_%$%instance213341213343%_ _%h213326%_)
                     (_%key213346%_ _%key213331%_)
                     (_%default213349%_ absent-obj)
                     (_%key213361%_
                      (let ((_%owner213353%_ _%$%instance213341213343%_)
                            (_%candidate213355%_ _%key213346%_))
                        _%candidate213355%_))
                     (_%key213363%_ _%key213361%_)
                     (_%default213373%_ _%default213349%_))
                (declare (not safe))
                (let ((_%object213376213381%_
                       (##unchecked-structure-ref
                        _%$%instance213341213343%_
                        '1
                        '#f
                        'ref))
                      (_%method213377213382%_
                       (##unchecked-structure-ref
                        _%$%instance213341213343%_
                        '8
                        '#f
                        'ref)))
                  (_%method213377213382%_
                   _%object213376213381%_
                   _%key213363%_
                   _%default213373%_)))))
        (if (eq? _%result213384%_ (macro-absent-obj))
            (raise-unbound-key-error
             'hash-ref
             '"unknown hash key"
             'hash:
             _%h213326%_
             'key:
             _%key213331%_)
            _%result213384%_))))
  (define hash-ref__case0
    (lambda (_%h213273%_ _%key213274%_)
      (if (##structure-instance-of? _%h213273%_ 'Table::template::t)
          (let* ((_%key213290%_ _%key213274%_)
                 (_%key213302%_
                  (let ((_%owner213294%_ _%h213273%_)
                        (_%candidate213296%_ _%key213290%_))
                    ((let* ((_%obj213299%_ _%owner213294%_)
                            (__method223463
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj213299%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method223463
                           (let ()
                             (declare (not safe))
                             (__method223463 _%obj213299%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj213299%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate213296%_))))
            (declare (not safe))
            (__hash-ref__case0 _%h213273%_ _%key213302%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@475.6-475.7"
               'contract:
               '(Table::template? h)
               'value:
               _%h213273%_))
            '#!void))))
  (define __hash-ref__case1
    (lambda (_%h213193%_ _%key213194%_ _%default213195%_)
      (let* ((_%h213205%_ _%h213193%_)
             (_%key213210%_ _%key213194%_)
             (_%default213213%_ _%default213195%_)
             (_%value213266%_
              (let* ((_%$%instance213223213225%_ _%h213205%_)
                     (_%key213228%_ _%key213210%_)
                     (_%default213231%_ _%default213213%_)
                     (_%key213243%_
                      (let ((_%owner213235%_ _%$%instance213223213225%_)
                            (_%candidate213237%_ _%key213228%_))
                        _%candidate213237%_))
                     (_%key213245%_ _%key213243%_)
                     (_%default213255%_ _%default213231%_))
                (declare (not safe))
                (let ((_%object213258213263%_
                       (##unchecked-structure-ref
                        _%$%instance213223213225%_
                        '1
                        '#f
                        'ref))
                      (_%method213259213264%_
                       (##unchecked-structure-ref
                        _%$%instance213223213225%_
                        '8
                        '#f
                        'ref)))
                  (_%method213259213264%_
                   _%object213258213263%_
                   _%key213245%_
                   _%default213255%_)))))
        (if (eq? _%value213266%_ (macro-absent-obj))
            (raise-unbound-key-error
             'hash-ref
             '"unknown hash key"
             'hash:
             _%h213205%_
             'key:
             _%key213210%_)
            _%value213266%_))))
  (define hash-ref__case1
    (lambda (_%h213147%_ _%key213148%_ _%default213149%_)
      (if (##structure-instance-of? _%h213147%_ 'Table::template::t)
          (let* ((_%key213165%_ _%key213148%_)
                 (_%default213168%_ _%default213149%_)
                 (_%key213180%_
                  (let ((_%owner213172%_ _%h213147%_)
                        (_%candidate213174%_ _%key213165%_))
                    ((let* ((_%obj213177%_ _%owner213172%_)
                            (__method223464
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj213177%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method223464
                           (let ()
                             (declare (not safe))
                             (__method223464 _%obj213177%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj213177%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate213174%_))))
            (declare (not safe))
            (__hash-ref__case1 _%h213147%_ _%key213180%_ _%default213168%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@481.6-481.7"
               'contract:
               '(Table::template? h)
               'value:
               _%h213147%_))
            '#!void))))
  (define hash-ref__0
    (lambda (_%$%arg209697213063%_ _%$%arg209698213064%_)
      (let* ((_%h213075%_ _%$%arg209697213063%_)
             (_%key213078%_ _%$%arg209698213064%_))
        (if (##structure-instance-of? _%h213075%_ 'Table::template::t)
            (let ((_%key213099%_
                   (let ((_%owner213091%_ _%h213075%_)
                         (_%candidate213093%_ _%key213078%_))
                     ((let* ((_%obj213096%_ _%owner213091%_)
                             (__method223465
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj213096%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method223465
                            (let ()
                              (declare (not safe))
                              (__method223465 _%obj213096%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj213096%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate213093%_))))
              (declare (not safe))
              (__hash-ref__case0 _%h213075%_ _%key213099%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h213075%_))
              '#!void)))))
  (define hash-ref__1
    (lambda (_%$%arg209699213101%_ _%$%arg209700213102%_ _%$%arg209701213103%_)
      (let* ((_%h213113%_ _%$%arg209699213101%_)
             (_%key213116%_ _%$%arg209700213102%_)
             (_%default213119%_ _%$%arg209701213103%_))
        (if (##structure-instance-of? _%h213113%_ 'Table::template::t)
            (let ((_%key213141%_
                   (let ((_%owner213133%_ _%h213113%_)
                         (_%candidate213135%_ _%key213116%_))
                     ((let* ((_%obj213138%_ _%owner213133%_)
                             (__method223466
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj213138%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method223466
                            (let ()
                              (declare (not safe))
                              (__method223466 _%obj213138%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj213138%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate213135%_))))
              (declare (not safe))
              (__hash-ref__case1 _%h213113%_ _%key213141%_ _%default213119%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h213113%_))
              '#!void)))))
  (define hash-ref
    (lambda (_g223577_ _g223578_ #!optional (_g223579_ '#!missing-argument))
      (cond ((##eq? _g223579_ '#!missing-argument)
             (hash-ref__0 _g223577_ _g223578_))
            (else (hash-ref__1 _g223577_ _g223578_ _g223579_)))))
  (define __hash-get
    (lambda (_%h212990%_ _%key212991%_)
      (let* ((_%h213001%_ _%h212990%_)
             (_%key213006%_ _%key212991%_)
             (_%$%instance213016213018%_ _%h213001%_)
             (_%key213021%_ _%key213006%_)
             (_%default213024%_ '#f)
             (_%key213036%_
              (let ((_%owner213028%_ _%$%instance213016213018%_)
                    (_%candidate213030%_ _%key213021%_))
                _%candidate213030%_))
             (_%key213038%_ _%key213036%_)
             (_%default213048%_ _%default213024%_))
        (declare (not safe))
        (let ((_%object213051213056%_
               (##unchecked-structure-ref
                _%$%instance213016213018%_
                '1
                '#f
                'ref))
              (_%method213052213057%_
               (##unchecked-structure-ref
                _%$%instance213016213018%_
                '8
                '#f
                'ref)))
          (_%method213052213057%_
           _%object213051213056%_
           _%key213038%_
           _%default213048%_)))))
  (define hash-get
    (lambda (_%h212949%_ _%key212950%_)
      (if (##structure-instance-of? _%h212949%_ 'Table::template::t)
          (let* ((_%key212966%_ _%key212950%_)
                 (_%key212978%_
                  (let ((_%owner212970%_ _%h212949%_)
                        (_%candidate212972%_ _%key212966%_))
                    ((let* ((_%obj212975%_ _%owner212970%_)
                            (__method223467
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj212975%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method223467
                           (let ()
                             (declare (not safe))
                             (__method223467 _%obj212975%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj212975%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate212972%_))))
            (declare (not safe))
            (__hash-get _%h212949%_ _%key212978%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@488.23-488.24"
               'contract:
               '(Table::template? h)
               'value:
               _%h212949%_))
            '#!void))))
  (define __hash-put!
    (lambda (_%h212862%_ _%key212863%_ _%value212864%_)
      (let* ((_%h212874%_ _%h212862%_)
             (_%key212879%_ _%key212863%_)
             (_%value212882%_ _%value212864%_)
             (_%$%instance212892212894%_ _%h212874%_)
             (_%key212897%_ _%key212879%_)
             (_%value212900%_ _%value212882%_)
             (_%key212912%_
              (let ((_%owner212904%_ _%$%instance212892212894%_)
                    (_%candidate212906%_ _%key212897%_))
                _%candidate212906%_))
             (_%key212914%_ _%key212912%_)
             (_%value212932%_
              (let ((_%owner212924%_ _%$%instance212892212894%_)
                    (_%candidate212926%_ _%value212900%_))
                _%candidate212926%_))
             (_%value212934%_ _%value212932%_))
        (declare (not safe))
        (let ((_%object212938212943%_
               (##unchecked-structure-ref
                _%$%instance212892212894%_
                '1
                '#f
                'set!))
              (_%method212939212944%_
               (##unchecked-structure-ref
                _%$%instance212892212894%_
                '9
                '#f
                'set!)))
          (_%method212939212944%_
           _%object212938212943%_
           _%key212914%_
           _%value212934%_)))))
  (define hash-put!
    (lambda (_%h212806%_ _%key212807%_ _%value212808%_)
      (if (##structure-instance-of? _%h212806%_ 'Table::template::t)
          (let* ((_%key212824%_ _%key212807%_)
                 (_%value212827%_ _%value212808%_)
                 (_%key212839%_
                  (let ((_%owner212831%_ _%h212806%_)
                        (_%candidate212833%_ _%key212824%_))
                    ((let* ((_%obj212836%_ _%owner212831%_)
                            (__method223468
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj212836%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method223468
                           (let ()
                             (declare (not safe))
                             (__method223468 _%obj212836%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj212836%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate212833%_)))
                 (_%value212849%_
                  (let ((_%owner212841%_ _%h212806%_)
                        (_%candidate212843%_ _%value212827%_))
                    ((let* ((_%obj212846%_ _%owner212841%_)
                            (__method223469
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj212846%_
                                '|[:0:]#Table::check-argument-1|))))
                       (if __method223469
                           (let ()
                             (declare (not safe))
                             (__method223469 _%obj212846%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj212846%_
                                      '|[:0:]#Table::check-argument-1|))
                             '#!void)))
                     _%candidate212843%_))))
            (declare (not safe))
            (__hash-put! _%h212806%_ _%key212839%_ _%value212849%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@492.24-492.25"
               'contract:
               '(Table::template? h)
               'value:
               _%h212806%_))
            '#!void))))
  (define __hash-update!__case0
    (lambda (_%h212701%_ _%key212702%_ _%update212703%_)
      (let* ((_%h212714%_ _%h212701%_)
             (_%key212719%_ _%key212702%_)
             (_%update212722%_ _%update212703%_)
             (_%$%instance212732212735%_ _%h212714%_)
             (_%key212738%_ _%key212719%_)
             (_%proc212741%_ _%update212722%_)
             (_%default212744%_ '#!void)
             (_%key212756%_
              (let ((_%owner212748%_ _%$%instance212732212735%_)
                    (_%candidate212750%_ _%key212738%_))
                _%candidate212750%_))
             (_%key212758%_ _%key212756%_)
             (_%proc212786%_
              (begin
                (let ((_%val212769%_ _%proc212741%_)) _%val212769%_)
                (let ((_%owner212772%_ _%$%instance212732212735%_)
                      (_%candidate212774%_ _%proc212741%_))
                  _%candidate212774%_)))
             (_%proc212788%_ _%proc212786%_)
             (_%default212792%_ _%default212744%_))
        (declare (not safe))
        (let ((_%object212795212800%_
               (##unchecked-structure-ref
                _%$%instance212732212735%_
                '1
                '#f
                'update!))
              (_%method212796212801%_
               (##unchecked-structure-ref
                _%$%instance212732212735%_
                '10
                '#f
                'update!)))
          (_%method212796212801%_
           _%object212795212800%_
           _%key212758%_
           _%proc212788%_
           _%default212792%_)))))
  (define hash-update!__case0
    (lambda (_%h212635%_ _%key212636%_ _%update212637%_)
      (if (##structure-instance-of? _%h212635%_ 'Table::template::t)
          (let ((_%key212654%_ _%key212636%_))
            (if (procedure? _%update212637%_)
                (let* ((_%update212658%_ _%update212637%_)
                       (_%key212671%_
                        (let ((_%owner212663%_ _%h212635%_)
                              (_%candidate212665%_ _%key212654%_))
                          ((let* ((_%obj212668%_ _%owner212663%_)
                                  (__method223470
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj212668%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method223470
                                 (let ()
                                   (declare (not safe))
                                   (__method223470 _%obj212668%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj212668%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate212665%_)))
                       (_%update212687%_
                        (let ((_%owner212673%_ _%h212635%_)
                              (_%candidate212675%_ _%update212658%_))
                          (let ((_%check212681%_
                                 (let* ((_%obj212678%_ _%owner212673%_)
                                        (__method223471
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj212678%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method223471
                                       (let ()
                                         (declare (not safe))
                                         (__method223471 _%obj212678%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj212678%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check212681%_ identity)
                                _%candidate212675%_
                                (lambda (_%$%arg212646212684%_)
                                  (_%check212681%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate212675%_
                                      _%$%arg212646212684%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case0
                   _%h212635%_
                   _%key212671%_
                   _%update212687%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@497.34-497.40"
                     'contract:
                     'procedure?
                     'value:
                     _%update212637%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@497.6-497.7"
               'contract:
               '(Table::template? h)
               'value:
               _%h212635%_))
            '#!void))))
  (define __hash-update!__case1
    (lambda (_%h212525%_ _%key212526%_ _%update212527%_ _%default212528%_)
      (let* ((_%h212539%_ _%h212525%_)
             (_%key212544%_ _%key212526%_)
             (_%update212547%_ _%update212527%_)
             (_%default212550%_ _%default212528%_)
             (_%$%instance212560212563%_ _%h212539%_)
             (_%key212566%_ _%key212544%_)
             (_%proc212569%_ _%update212547%_)
             (_%default212572%_ _%default212550%_)
             (_%key212584%_
              (let ((_%owner212576%_ _%$%instance212560212563%_)
                    (_%candidate212578%_ _%key212566%_))
                _%candidate212578%_))
             (_%key212586%_ _%key212584%_)
             (_%proc212614%_
              (begin
                (let ((_%val212597%_ _%proc212569%_)) _%val212597%_)
                (let ((_%owner212600%_ _%$%instance212560212563%_)
                      (_%candidate212602%_ _%proc212569%_))
                  _%candidate212602%_)))
             (_%proc212616%_ _%proc212614%_)
             (_%default212620%_ _%default212572%_))
        (declare (not safe))
        (let ((_%object212623212628%_
               (##unchecked-structure-ref
                _%$%instance212560212563%_
                '1
                '#f
                'update!))
              (_%method212624212629%_
               (##unchecked-structure-ref
                _%$%instance212560212563%_
                '10
                '#f
                'update!)))
          (_%method212624212629%_
           _%object212623212628%_
           _%key212586%_
           _%proc212616%_
           _%default212620%_)))))
  (define hash-update!__case1
    (lambda (_%h212455%_ _%key212456%_ _%update212457%_ _%default212458%_)
      (if (##structure-instance-of? _%h212455%_ 'Table::template::t)
          (let ((_%key212475%_ _%key212456%_))
            (if (procedure? _%update212457%_)
                (let* ((_%update212479%_ _%update212457%_)
                       (_%default212483%_ _%default212458%_)
                       (_%key212495%_
                        (let ((_%owner212487%_ _%h212455%_)
                              (_%candidate212489%_ _%key212475%_))
                          ((let* ((_%obj212492%_ _%owner212487%_)
                                  (__method223472
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj212492%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method223472
                                 (let ()
                                   (declare (not safe))
                                   (__method223472 _%obj212492%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj212492%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate212489%_)))
                       (_%update212511%_
                        (let ((_%owner212497%_ _%h212455%_)
                              (_%candidate212499%_ _%update212479%_))
                          (let ((_%check212505%_
                                 (let* ((_%obj212502%_ _%owner212497%_)
                                        (__method223473
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj212502%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method223473
                                       (let ()
                                         (declare (not safe))
                                         (__method223473 _%obj212502%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj212502%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check212505%_ identity)
                                _%candidate212499%_
                                (lambda (_%$%arg212467212508%_)
                                  (_%check212505%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate212499%_
                                      _%$%arg212467212508%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case1
                   _%h212455%_
                   _%key212495%_
                   _%update212511%_
                   _%default212483%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@500.34-500.40"
                     'contract:
                     'procedure?
                     'value:
                     _%update212457%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@500.6-500.7"
               'contract:
               '(Table::template? h)
               'value:
               _%h212455%_))
            '#!void))))
  (define hash-update!__0
    (lambda (_%$%arg209925212325%_ _%$%arg209926212326%_ _%$%arg209927212327%_)
      (let* ((_%h212338%_ _%$%arg209925212325%_)
             (_%key212341%_ _%$%arg209926212326%_)
             (_%update212344%_ _%$%arg209927212327%_))
        (if (##structure-instance-of? _%h212338%_ 'Table::template::t)
            (if (procedure? _%update212344%_)
                (let* ((_%key212368%_
                        (let ((_%owner212360%_ _%h212338%_)
                              (_%candidate212362%_ _%key212341%_))
                          ((let* ((_%obj212365%_ _%owner212360%_)
                                  (__method223474
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj212365%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method223474
                                 (let ()
                                   (declare (not safe))
                                   (__method223474 _%obj212365%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj212365%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate212362%_)))
                       (_%update212384%_
                        (let ((_%owner212370%_ _%h212338%_)
                              (_%candidate212372%_ _%update212344%_))
                          (let ((_%check212378%_
                                 (let* ((_%obj212375%_ _%owner212370%_)
                                        (__method223475
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj212375%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method223475
                                       (let ()
                                         (declare (not safe))
                                         (__method223475 _%obj212375%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj212375%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check212378%_ identity)
                                _%candidate212372%_
                                (lambda (_%$%arg212347212381%_)
                                  (_%check212378%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate212372%_
                                      _%$%arg212347212381%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case0
                   _%h212338%_
                   _%key212368%_
                   _%update212384%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     'gerbil/runtime/hash
                     'contract:
                     'procedure?
                     'value:
                     _%update212344%_))
                  '#!void))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h212338%_))
              '#!void)))))
  (define hash-update!__1
    (lambda (_%$%arg209928212386%_
             _%$%arg209929212387%_
             _%$%arg209930212388%_
             _%$%arg209931212389%_)
      (let* ((_%h212399%_ _%$%arg209928212386%_)
             (_%key212402%_ _%$%arg209929212387%_)
             (_%update212405%_ _%$%arg209930212388%_)
             (_%default212408%_ _%$%arg209931212389%_))
        (if (##structure-instance-of? _%h212399%_ 'Table::template::t)
            (if (procedure? _%update212405%_)
                (let* ((_%key212433%_
                        (let ((_%owner212425%_ _%h212399%_)
                              (_%candidate212427%_ _%key212402%_))
                          ((let* ((_%obj212430%_ _%owner212425%_)
                                  (__method223476
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj212430%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method223476
                                 (let ()
                                   (declare (not safe))
                                   (__method223476 _%obj212430%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj212430%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate212427%_)))
                       (_%update212449%_
                        (let ((_%owner212435%_ _%h212399%_)
                              (_%candidate212437%_ _%update212405%_))
                          (let ((_%check212443%_
                                 (let* ((_%obj212440%_ _%owner212435%_)
                                        (__method223477
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj212440%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method223477
                                       (let ()
                                         (declare (not safe))
                                         (__method223477 _%obj212440%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj212440%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check212443%_ identity)
                                _%candidate212437%_
                                (lambda (_%$%arg212411212446%_)
                                  (_%check212443%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate212437%_
                                      _%$%arg212411212446%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case1
                   _%h212399%_
                   _%key212433%_
                   _%update212449%_
                   _%default212408%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     'gerbil/runtime/hash
                     'contract:
                     'procedure?
                     'value:
                     _%update212405%_))
                  '#!void))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h212399%_))
              '#!void)))))
  (define hash-update!
    (lambda (_g223580_
             _g223581_
             _g223582_
             #!optional
             (_g223583_ '#!missing-argument))
      (cond ((##eq? _g223583_ '#!missing-argument)
             (hash-update!__0 _g223580_ _g223581_ _g223582_))
            (else (hash-update!__1 _g223580_ _g223581_ _g223582_ _g223583_)))))
  (define __hash-remove!
    (lambda (_%h212259%_ _%key212260%_)
      (let* ((_%h212270%_ _%h212259%_)
             (_%key212275%_ _%key212260%_)
             (_%$%instance212285212287%_ _%h212270%_)
             (_%key212290%_ _%key212275%_)
             (_%key212302%_
              (let ((_%owner212294%_ _%$%instance212285212287%_)
                    (_%candidate212296%_ _%key212290%_))
                _%candidate212296%_))
             (_%key212304%_ _%key212302%_))
        (declare (not safe))
        (let ((_%object212313212318%_
               (##unchecked-structure-ref
                _%$%instance212285212287%_
                '1
                '#f
                'delete!))
              (_%method212314212319%_
               (##unchecked-structure-ref
                _%$%instance212285212287%_
                '4
                '#f
                'delete!)))
          (_%method212314212319%_ _%object212313212318%_ _%key212304%_)))))
  (define hash-remove!
    (lambda (_%h212218%_ _%key212219%_)
      (if (##structure-instance-of? _%h212218%_ 'Table::template::t)
          (let* ((_%key212235%_ _%key212219%_)
                 (_%key212247%_
                  (let ((_%owner212239%_ _%h212218%_)
                        (_%candidate212241%_ _%key212235%_))
                    ((let* ((_%obj212244%_ _%owner212239%_)
                            (__method223478
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj212244%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method223478
                           (let ()
                             (declare (not safe))
                             (__method223478 _%obj212244%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj212244%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate212241%_))))
            (declare (not safe))
            (__hash-remove! _%h212218%_ _%key212247%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@504.27-504.28"
               'contract:
               '(Table::template? h)
               'value:
               _%h212218%_))
            '#!void))))
  (define __hash-key?
    (lambda (_%h212146%_ _%key212147%_)
      (let* ((_%h212157%_ _%h212146%_) (_%key212162%_ _%key212147%_))
        (not (eq? (let* ((_%$%instance212172212174%_ _%h212157%_)
                         (_%key212177%_ _%key212162%_)
                         (_%default212180%_ absent-value)
                         (_%key212192%_
                          (let ((_%owner212184%_ _%$%instance212172212174%_)
                                (_%candidate212186%_ _%key212177%_))
                            _%candidate212186%_))
                         (_%key212194%_ _%key212192%_)
                         (_%default212204%_ _%default212180%_))
                    (declare (not safe))
                    (let ((_%object212207212212%_
                           (##unchecked-structure-ref
                            _%$%instance212172212174%_
                            '1
                            '#f
                            'ref))
                          (_%method212208212213%_
                           (##unchecked-structure-ref
                            _%$%instance212172212174%_
                            '8
                            '#f
                            'ref)))
                      (_%method212208212213%_
                       _%object212207212212%_
                       _%key212194%_
                       _%default212204%_)))
                  absent-value)))))
  (define hash-key?
    (lambda (_%h212105%_ _%key212106%_)
      (if (##structure-instance-of? _%h212105%_ 'Table::template::t)
          (let* ((_%key212122%_ _%key212106%_)
                 (_%key212134%_
                  (let ((_%owner212126%_ _%h212105%_)
                        (_%candidate212128%_ _%key212122%_))
                    ((let* ((_%obj212131%_ _%owner212126%_)
                            (__method223479
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj212131%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method223479
                           (let ()
                             (declare (not safe))
                             (__method223479 _%obj212131%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj212131%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate212128%_))))
            (declare (not safe))
            (__hash-key? _%h212105%_ _%key212134%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@508.24-508.25"
               'contract:
               '(Table::template? h)
               'value:
               _%h212105%_))
            '#!void))))
  (define __hash->list
    (lambda (_%h212043%_)
      (let* ((_%h212053%_ _%h212043%_) (_%lst212066%_ '()))
        (let* ((_%$%instance212067212069%_ _%h212053%_)
               (_%proc212075%_
                (lambda (_%k212072%_ _%v212073%_)
                  (set! _%lst212066%_
                        (cons (cons _%k212072%_ _%v212073%_) _%lst212066%_))))
               (_%proc212082%_
                (let ((_%val212079%_ _%proc212075%_)) _%val212079%_))
               (_%proc212084%_ _%proc212082%_))
          (declare (not safe))
          (let ((_%object212094212099%_
                 (##unchecked-structure-ref
                  _%$%instance212067212069%_
                  '1
                  '#f
                  'for-each))
                (_%method212095212100%_
                 (##unchecked-structure-ref
                  _%$%instance212067212069%_
                  '5
                  '#f
                  'for-each)))
            (_%method212095212100%_ _%object212094212099%_ _%proc212084%_)))
        _%lst212066%_)))
  (define hash->list
    (lambda (_%h212017%_)
      (if (##structure-instance-of? _%h212017%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash->list _%h212017%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@512.25-512.26"
               'contract:
               '(Table::template? h)
               'value:
               _%h212017%_))
            '#!void))))
  (define __hash->plist
    (lambda (_%h211955%_)
      (let* ((_%h211965%_ _%h211955%_) (_%lst211978%_ '()))
        (let* ((_%$%instance211979211981%_ _%h211965%_)
               (_%proc211987%_
                (lambda (_%k211984%_ _%v211985%_)
                  (set! _%lst211978%_
                        (cons _%k211984%_ (cons _%v211985%_ _%lst211978%_)))))
               (_%proc211994%_
                (let ((_%val211991%_ _%proc211987%_)) _%val211991%_))
               (_%proc211996%_ _%proc211994%_))
          (declare (not safe))
          (let ((_%object212006212011%_
                 (##unchecked-structure-ref
                  _%$%instance211979211981%_
                  '1
                  '#f
                  'for-each))
                (_%method212007212012%_
                 (##unchecked-structure-ref
                  _%$%instance211979211981%_
                  '5
                  '#f
                  'for-each)))
            (_%method212007212012%_ _%object212006212011%_ _%proc211996%_)))
        _%lst211978%_)))
  (define hash->plist
    (lambda (_%h211929%_)
      (if (##structure-instance-of? _%h211929%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash->plist _%h211929%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@518.26-518.27"
               'contract:
               '(Table::template? h)
               'value:
               _%h211929%_))
            '#!void))))
  (define __hash-for-each
    (lambda (_%proc211869%_ _%h211870%_)
      (let* ((_%proc211880%_ _%proc211869%_)
             (_%h211885%_ _%h211870%_)
             (_%$%instance211895211897%_ _%h211885%_)
             (_%proc211900%_ _%proc211880%_)
             (_%proc211907%_
              (let ((_%val211904%_ _%proc211900%_)) _%val211904%_))
             (_%proc211909%_ _%proc211907%_))
        (declare (not safe))
        (let ((_%object211918211923%_
               (##unchecked-structure-ref
                _%$%instance211895211897%_
                '1
                '#f
                'for-each))
              (_%method211919211924%_
               (##unchecked-structure-ref
                _%$%instance211895211897%_
                '5
                '#f
                'for-each)))
          (_%method211919211924%_ _%object211918211923%_ _%proc211909%_)))))
  (define hash-for-each
    (lambda (_%proc211837%_ _%h211838%_)
      (if (procedure? _%proc211837%_)
          (let ((_%proc211849%_ _%proc211837%_))
            (if (##structure-instance-of? _%h211838%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-for-each _%proc211849%_ _%h211838%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@524.51-524.52"
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h211838%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@524.28-524.32"
               'contract:
               'procedure?
               'value:
               _%proc211837%_))
            '#!void))))
  (define __hash-map
    (lambda (_%proc211771%_ _%h211772%_)
      (let* ((_%proc211782%_ _%proc211771%_)
             (_%h211787%_ _%h211772%_)
             (_%result211798%_ '()))
        (let* ((_%$%instance211799211801%_ _%h211787%_)
               (_%proc211807%_
                (lambda (_%k211804%_ _%v211805%_)
                  (set! _%result211798%_
                        (cons (let ()
                                (declare (not safe))
                                (_%proc211782%_ _%k211804%_ _%v211805%_))
                              _%result211798%_))))
               (_%proc211814%_
                (let ((_%val211811%_ _%proc211807%_)) _%val211811%_))
               (_%proc211816%_ _%proc211814%_))
          (declare (not safe))
          (let ((_%object211826211831%_
                 (##unchecked-structure-ref
                  _%$%instance211799211801%_
                  '1
                  '#f
                  'for-each))
                (_%method211827211832%_
                 (##unchecked-structure-ref
                  _%$%instance211799211801%_
                  '5
                  '#f
                  'for-each)))
            (_%method211827211832%_ _%object211826211831%_ _%proc211816%_)))
        _%result211798%_)))
  (define hash-map
    (lambda (_%proc211738%_ _%h211739%_)
      (if (procedure? _%proc211738%_)
          (let ((_%proc211750%_ _%proc211738%_))
            (if (##structure-instance-of? _%h211739%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-map _%proc211750%_ _%h211739%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@528.47-528.48"
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h211739%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@528.25-528.29"
               'contract:
               'procedure?
               'value:
               _%proc211738%_))
            '#!void))))
  (define __hash-fold
    (lambda (_%proc211667%_ _%iv211668%_ _%h211669%_)
      (let* ((_%proc211679%_ _%proc211667%_)
             (_%iv211684%_ _%iv211668%_)
             (_%h211687%_ _%h211669%_)
             (_%result211698%_ _%iv211684%_))
        (let* ((_%$%instance211702211704%_ _%h211687%_)
               (_%proc211710%_
                (lambda (_%k211707%_ _%v211708%_)
                  (set! _%result211698%_
                        (let ()
                          (declare (not safe))
                          (_%proc211679%_
                           _%k211707%_
                           _%v211708%_
                           _%result211698%_)))))
               (_%proc211717%_
                (let ((_%val211714%_ _%proc211710%_)) _%val211714%_))
               (_%proc211719%_ _%proc211717%_))
          (declare (not safe))
          (let ((_%object211726211731%_
                 (##unchecked-structure-ref
                  _%$%instance211702211704%_
                  '1
                  '#f
                  'for-each))
                (_%method211727211732%_
                 (##unchecked-structure-ref
                  _%$%instance211702211704%_
                  '5
                  '#f
                  'for-each)))
            (_%method211727211732%_ _%object211726211731%_ _%proc211719%_)))
        _%result211698%_)))
  (define hash-fold
    (lambda (_%proc211629%_ _%iv211630%_ _%h211631%_)
      (if (procedure? _%proc211629%_)
          (let* ((_%proc211642%_ _%proc211629%_) (_%iv211648%_ _%iv211630%_))
            (if (##structure-instance-of? _%h211631%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-fold _%proc211642%_ _%iv211648%_ _%h211631%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@534.67-534.68"
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h211631%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@534.28-534.32"
               'contract:
               'procedure?
               'value:
               _%proc211629%_))
            '#!void))))
  (define __hash-find__case0
    (lambda (_%proc211564%_ _%h211565%_)
      (let* ((_%proc211575%_ _%proc211564%_)
             (_%h211580%_ _%h211565%_)
             (_%proc211602%_ _%proc211575%_)
             (_%h211605%_ _%h211580%_)
             (_%default-value211608%_ '#f))
        (declare (not safe))
        (__hash-find__case1
         _%proc211602%_
         _%h211605%_
         _%default-value211608%_))))
  (define hash-find__case0
    (lambda (_%proc211530%_ _%h211531%_)
      (if (procedure? _%proc211530%_)
          (let ((_%proc211542%_ _%proc211530%_))
            (if (##structure-instance-of? _%h211531%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-find__case0 _%proc211542%_ _%h211531%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@541.28-541.29"
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h211531%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@541.6-541.10"
               'contract:
               'procedure?
               'value:
               _%proc211530%_))
            '#!void))))
  (define __hash-find__case1
    (lambda (_%proc211455%_ _%h211456%_ _%default-value211457%_)
      (let* ((_%proc211467%_ _%proc211455%_)
             (_%h211472%_ _%h211456%_)
             (_%default-value211475%_ _%default-value211457%_))
        (##call-with-current-continuation
         (lambda (_%return211486%_)
           (let* ((_%$%instance211487211489%_ _%h211472%_)
                  (_%proc211498%_
                   (lambda (_%k211492%_ _%v211493%_)
                     (let ((_%$e211495%_
                            (let ()
                              (declare (not safe))
                              (_%proc211467%_ _%k211492%_ _%v211493%_))))
                       (if _%$e211495%_
                           (_%return211486%_ _%$e211495%_)
                           '#!void))))
                  (_%proc211505%_
                   (let ((_%val211502%_ _%proc211498%_)) _%val211502%_))
                  (_%proc211507%_ _%proc211505%_))
             (declare (not safe))
             (let ((_%object211517211522%_
                    (##unchecked-structure-ref
                     _%$%instance211487211489%_
                     '1
                     '#f
                     'for-each))
                   (_%method211518211523%_
                    (##unchecked-structure-ref
                     _%$%instance211487211489%_
                     '5
                     '#f
                     'for-each)))
               (_%method211518211523%_ _%object211517211522%_ _%proc211507%_)))
           _%default-value211475%_)))))
  (define hash-find__case1
    (lambda (_%proc211417%_ _%h211418%_ _%default-value211419%_)
      (if (procedure? _%proc211417%_)
          (let ((_%proc211430%_ _%proc211417%_))
            (if (##structure-instance-of? _%h211418%_ 'Table::template::t)
                (let ((_%default-value211440%_ _%default-value211419%_))
                  (declare (not safe))
                  (__hash-find__case1
                   _%proc211430%_
                   _%h211418%_
                   _%default-value211440%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@544.28-544.29"
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h211418%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@544.6-544.10"
               'contract:
               'procedure?
               'value:
               _%proc211417%_))
            '#!void))))
  (define hash-find__0
    (lambda (_%$%arg210193211344%_ _%$%arg210194211345%_)
      (let* ((_%proc211358%_ _%$%arg210193211344%_)
             (_%h211361%_ _%$%arg210194211345%_))
        (if (procedure? _%proc211358%_)
            (if (##structure-instance-of? _%h211361%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-find__case0 _%proc211358%_ _%h211361%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     'gerbil/runtime/hash
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h211361%_))
                  '#!void))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 'procedure?
                 'value:
                 _%proc211358%_))
              '#!void)))))
  (define hash-find__1
    (lambda (_%$%arg210195211376%_ _%$%arg210196211377%_ _%$%arg210197211378%_)
      (let* ((_%proc211390%_ _%$%arg210195211376%_)
             (_%h211393%_ _%$%arg210196211377%_)
             (_%default-value211396%_ _%$%arg210197211378%_))
        (if (procedure? _%proc211390%_)
            (if (##structure-instance-of? _%h211393%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-find__case1
                   _%proc211390%_
                   _%h211393%_
                   _%default-value211396%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     'gerbil/runtime/hash
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h211393%_))
                  '#!void))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 'procedure?
                 'value:
                 _%proc211390%_))
              '#!void)))))
  (define hash-find
    (lambda (_g223584_ _g223585_ #!optional (_g223586_ '#!missing-argument))
      (cond ((##eq? _g223586_ '#!missing-argument)
             (hash-find__0 _g223584_ _g223585_))
            (else (hash-find__1 _g223584_ _g223585_ _g223586_)))))
  (define __hash-keys
    (lambda (_%h211280%_)
      (let* ((_%h211290%_ _%h211280%_) (_%result211303%_ '()))
        (let* ((_%$%instance211304211306%_ _%h211290%_)
               (_%proc211312%_
                (lambda (_%k211309%_ _%v211310%_)
                  (set! _%result211303%_ (cons _%k211309%_ _%result211303%_))))
               (_%proc211319%_
                (let ((_%val211316%_ _%proc211312%_)) _%val211316%_))
               (_%proc211321%_ _%proc211319%_))
          (declare (not safe))
          (let ((_%object211331211336%_
                 (##unchecked-structure-ref
                  _%$%instance211304211306%_
                  '1
                  '#f
                  'for-each))
                (_%method211332211337%_
                 (##unchecked-structure-ref
                  _%$%instance211304211306%_
                  '5
                  '#f
                  'for-each)))
            (_%method211332211337%_ _%object211331211336%_ _%proc211321%_)))
        _%result211303%_)))
  (define hash-keys
    (lambda (_%h211254%_)
      (if (##structure-instance-of? _%h211254%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-keys _%h211254%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@550.24-550.25"
               'contract:
               '(Table::template? h)
               'value:
               _%h211254%_))
            '#!void))))
  (define __hash-values
    (lambda (_%h211192%_)
      (let* ((_%h211202%_ _%h211192%_) (_%result211215%_ '()))
        (let* ((_%$%instance211216211218%_ _%h211202%_)
               (_%proc211224%_
                (lambda (_%k211221%_ _%v211222%_)
                  (set! _%result211215%_ (cons _%v211222%_ _%result211215%_))))
               (_%proc211231%_
                (let ((_%val211228%_ _%proc211224%_)) _%val211228%_))
               (_%proc211233%_ _%proc211231%_))
          (declare (not safe))
          (let ((_%object211243211248%_
                 (##unchecked-structure-ref
                  _%$%instance211216211218%_
                  '1
                  '#f
                  'for-each))
                (_%method211244211249%_
                 (##unchecked-structure-ref
                  _%$%instance211216211218%_
                  '5
                  '#f
                  'for-each)))
            (_%method211244211249%_ _%object211243211248%_ _%proc211233%_)))
        _%result211215%_)))
  (define hash-values
    (lambda (_%h211166%_)
      (if (##structure-instance-of? _%h211166%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-values _%h211166%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@556.26-556.27"
               'contract:
               '(Table::template? h)
               'value:
               _%h211166%_))
            '#!void))))
  (define @contract-hash-copy-h-1
    (lambda (_%h211161%_)
      (##structure-instance-of? _%h211161%_ 'Table::template::t)))
  (define __hash-copy
    (lambda (_%h211095%_)
      (let* ((_%h211105%_ _%h211095%_)
             (__tmp223587
              (let ((_%$%self206394211148%_ _%h211105%_))
                (declare (not safe))
                (let ((_%object211151211156%_
                       (##unchecked-structure-ref
                        _%$%self206394211148%_
                        '1
                        '#f
                        'copy))
                      (_%method211152211157%_
                       (##unchecked-structure-ref
                        _%$%self206394211148%_
                        '3
                        '#f
                        'copy)))
                  (_%method211152211157%_ _%object211151211156%_)))))
        (##fast-call __cast-to _%h211105%_ __tmp223587))))
  (define hash-copy
    (lambda (_%h211040%_)
      (if (##structure-instance-of? _%h211040%_ 'Table::template::t)
          (let ((_%h211051%_ _%h211040%_))
            (declare (not safe))
            (__hash-copy _%h211051%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@563.22-563.23"
               'contract:
               'Table::instance?
               'value:
               _%h211040%_))
            '#!void))))
  (define @contract-hash-new-h-1
    (lambda (_%h211036%_)
      (##structure-instance-of? _%h211036%_ 'Table::template::t)))
  (define __hash-new
    (lambda (_%h210967%_)
      (let* ((_%h210977%_ _%h210967%_)
             (__tmp223588
              (let* ((_%$%self206414211020%_ _%h210977%_)
                     (_%size-hint211023%_ '#f))
                (declare (not safe))
                (let ((_%object211026211031%_
                       (##unchecked-structure-ref
                        _%$%self206414211020%_
                        '1
                        '#f
                        'new))
                      (_%method211027211032%_
                       (##unchecked-structure-ref
                        _%$%self206414211020%_
                        '7
                        '#f
                        'new)))
                  (_%method211027211032%_
                   _%object211026211031%_
                   _%size-hint211023%_)))))
        (##fast-call __cast-to _%h210977%_ __tmp223588))))
  (define hash-new
    (lambda (_%h210912%_)
      (if (##structure-instance-of? _%h210912%_ 'Table::template::t)
          (let ((_%h210923%_ _%h210912%_))
            (declare (not safe))
            (__hash-new _%h210923%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@567.21-567.22"
               'contract:
               'Table::instance?
               'value:
               _%h210912%_))
            '#!void))))
  (define __hash-clear!
    (lambda (_%h210874%_)
      (let* ((_%h210884%_ _%h210874%_)
             (_%$%instance210896210898%_ _%h210884%_))
        (declare (not safe))
        (let ((_%object210902210907%_
               (##unchecked-structure-ref
                _%$%instance210896210898%_
                '1
                '#f
                'clear!))
              (_%method210903210908%_
               (##unchecked-structure-ref
                _%$%instance210896210898%_
                '2
                '#f
                'clear!)))
          (_%method210903210908%_ _%object210902210907%_)))))
  (define hash-clear!
    (lambda (_%h210848%_)
      (if (##structure-instance-of? _%h210848%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-clear! _%h210848%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@571.26-571.27"
               'contract:
               '(Table::template? h)
               'value:
               _%h210848%_))
            '#!void))))
  (define __hash-merge
    (lambda (_%h210816%_ . _%rest210817%_)
      (let* ((_%h210827%_ _%h210816%_)
             (_%copy210840%_
              (let () (declare (not safe)) (__hash-copy _%h210827%_))))
        (##apply hash-merge! _%copy210840%_ _%rest210817%_)
        _%copy210840%_)))
  (define hash-merge
    (lambda (_%h210789%_ . _%rest210790%_)
      (if (##structure-instance-of? _%h210789%_ 'Table::template::t)
          (##apply __hash-merge _%h210789%_ _%rest210790%_)
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@575.25-575.26"
               'contract:
               '(Table::template? h)
               'value:
               _%h210789%_))
            '#!void))))
  (define __hash-merge-right
    (lambda (_%h210757%_ . _%rest210758%_)
      (let* ((_%h210768%_ _%h210757%_)
             (_%copy210781%_
              (let () (declare (not safe)) (__hash-copy _%h210768%_))))
        (##apply hash-merge-right! _%copy210781%_ _%rest210758%_)
        _%copy210781%_)))
  (define hash-merge-right
    (lambda (_%h210730%_ . _%rest210731%_)
      (if (##structure-instance-of? _%h210730%_ 'Table::template::t)
          (##apply __hash-merge-right _%h210730%_ _%rest210731%_)
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@581.31-581.32"
               'contract:
               '(Table::template? h)
               'value:
               _%h210730%_))
            '#!void))))
  (define __hash-merge!
    (lambda (_%h210589%_ . _%rest210590%_)
      (let ((_%h210600%_ _%h210589%_))
        (for-each
         (lambda (_%source210613%_)
           (let* ((_%proc210710%_
                   (lambda (_%k210623%_ _%v210624%_)
                     (if (let* ((_%h210633%_ _%h210600%_)
                                (_%key210636%_ _%k210623%_)
                                (_%key210657%_
                                 (let ((_%owner210649%_ _%h210633%_)
                                       (_%candidate210651%_ _%key210636%_))
                                   ((let* ((_%obj210654%_ _%owner210649%_)
                                           (__method223480
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%obj210654%_
                                               '|[:0:]#Table::check-argument-0|))))
                                      (if __method223480
                                          (let ()
                                            (declare (not safe))
                                            (__method223480 _%obj210654%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (error '"Missing method"
                                                     _%obj210654%_
                                                     '|[:0:]#Table::check-argument-0|))
                                            '#!void)))
                                    _%candidate210651%_))))
                           (declare (not safe))
                           (__hash-key? _%h210633%_ _%key210657%_))
                         '#!void
                         (let* ((_%$%instance210658210660%_ _%h210600%_)
                                (_%key210663%_ _%k210623%_)
                                (_%value210666%_ _%v210624%_)
                                (_%key210678%_
                                 (let ((_%owner210670%_
                                        _%$%instance210658210660%_)
                                       (_%candidate210672%_ _%key210663%_))
                                   ((let* ((_%obj210675%_ _%owner210670%_)
                                           (__method223481
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%obj210675%_
                                               '|[:0:]#Table::check-argument-0|))))
                                      (if __method223481
                                          (let ()
                                            (declare (not safe))
                                            (__method223481 _%obj210675%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (error '"Missing method"
                                                     _%obj210675%_
                                                     '|[:0:]#Table::check-argument-0|))
                                            '#!void)))
                                    _%candidate210672%_)))
                                (_%key210680%_ _%key210678%_)
                                (_%value210696%_
                                 (let ((_%owner210688%_
                                        _%$%instance210658210660%_)
                                       (_%candidate210690%_ _%value210666%_))
                                   ((let* ((_%obj210693%_ _%owner210688%_)
                                           (__method223482
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%obj210693%_
                                               '|[:0:]#Table::check-argument-1|))))
                                      (if __method223482
                                          (let ()
                                            (declare (not safe))
                                            (__method223482 _%obj210693%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (error '"Missing method"
                                                     _%obj210693%_
                                                     '|[:0:]#Table::check-argument-1|))
                                            '#!void)))
                                    _%candidate210690%_)))
                                (_%value210698%_ _%value210696%_))
                           (declare (not safe))
                           (let ((_%object210702210707%_
                                  (##unchecked-structure-ref
                                   _%$%instance210658210660%_
                                   '1
                                   '#f
                                   'set!))
                                 (_%method210703210708%_
                                  (##unchecked-structure-ref
                                   _%$%instance210658210660%_
                                   '9
                                   '#f
                                   'set!)))
                             (_%method210703210708%_
                              _%object210702210707%_
                              _%key210680%_
                              _%value210698%_))))))
                  (_%h210713%_ _%source210613%_))
             (if (##structure-instance-of? _%h210713%_ 'Table::template::t)
                 (let ()
                   (declare (not safe))
                   (__hash-for-each _%proc210710%_ _%h210713%_))
                 (begin
                   (let ()
                     (declare (not safe))
                     (raise-contract-violation-error
                      '"contract violation"
                      'context:
                      'gerbil/runtime/hash
                      'contract:
                      '(Table::template? h)
                      'value:
                      _%h210713%_))
                   '#!void))))
         _%rest210590%_)
        _%h210600%_)))
  (define hash-merge!
    (lambda (_%h210562%_ . _%rest210563%_)
      (if (##structure-instance-of? _%h210562%_ 'Table::template::t)
          (##apply __hash-merge! _%h210562%_ _%rest210563%_)
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@587.26-587.27"
               'contract:
               '(Table::template? h)
               'value:
               _%h210562%_))
            '#!void))))
  (define __hash-merge-right!
    (lambda (_%h210452%_ . _%rest210453%_)
      (let ((_%h210463%_ _%h210452%_))
        (for-each
         (lambda (_%source210476%_)
           (let* ((_%proc210542%_
                   (lambda (_%k210486%_ _%v210487%_)
                     (let* ((_%$%instance210488210490%_ _%h210463%_)
                            (_%key210493%_ _%k210486%_)
                            (_%value210496%_ _%v210487%_)
                            (_%key210508%_
                             (let ((_%owner210500%_ _%$%instance210488210490%_)
                                   (_%candidate210502%_ _%key210493%_))
                               ((let* ((_%obj210505%_ _%owner210500%_)
                                       (__method223483
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj210505%_
                                           '|[:0:]#Table::check-argument-0|))))
                                  (if __method223483
                                      (let ()
                                        (declare (not safe))
                                        (__method223483 _%obj210505%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj210505%_
                                                 '|[:0:]#Table::check-argument-0|))
                                        '#!void)))
                                _%candidate210502%_)))
                            (_%key210510%_ _%key210508%_)
                            (_%value210528%_
                             (let ((_%owner210520%_ _%$%instance210488210490%_)
                                   (_%candidate210522%_ _%value210496%_))
                               ((let* ((_%obj210525%_ _%owner210520%_)
                                       (__method223484
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj210525%_
                                           '|[:0:]#Table::check-argument-1|))))
                                  (if __method223484
                                      (let ()
                                        (declare (not safe))
                                        (__method223484 _%obj210525%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj210525%_
                                                 '|[:0:]#Table::check-argument-1|))
                                        '#!void)))
                                _%candidate210522%_)))
                            (_%value210530%_ _%value210528%_))
                       (declare (not safe))
                       (let ((_%object210534210539%_
                              (##unchecked-structure-ref
                               _%$%instance210488210490%_
                               '1
                               '#f
                               'set!))
                             (_%method210535210540%_
                              (##unchecked-structure-ref
                               _%$%instance210488210490%_
                               '9
                               '#f
                               'set!)))
                         (_%method210535210540%_
                          _%object210534210539%_
                          _%key210510%_
                          _%value210530%_)))))
                  (_%h210545%_ _%source210476%_))
             (if (##structure-instance-of? _%h210545%_ 'Table::template::t)
                 (let ()
                   (declare (not safe))
                   (__hash-for-each _%proc210542%_ _%h210545%_))
                 (begin
                   (let ()
                     (declare (not safe))
                     (raise-contract-violation-error
                      '"contract violation"
                      'context:
                      'gerbil/runtime/hash
                      'contract:
                      '(Table::template? h)
                      'value:
                      _%h210545%_))
                   '#!void))))
         _%rest210453%_)
        _%h210463%_)))
  (define hash-merge-right!
    (lambda (_%h210425%_ . _%rest210426%_)
      (if (##structure-instance-of? _%h210425%_ 'Table::template::t)
          (##apply __hash-merge-right! _%h210425%_ _%rest210426%_)
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@598.32-598.33"
               'contract:
               '(Table::template? h)
               'value:
               _%h210425%_))
            '#!void)))))
