(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define UnboundKeyError::t
    (let ((__tmp223234 (list Error::t)))
      (##fast-call
       make-class-type
       'UnboundKeyError::t
       'UnboundKeyError
       __tmp223234
       '()
       '()
       ':init!)))
  (define UnboundKeyError?
    (let () (##fast-call __make-class-predicate UnboundKeyError::t)))
  (define make-UnboundKeyError
    (lambda _%$args222229%_
      (##apply make-instance UnboundKeyError::t _%$args222229%_)))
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
    (lambda (_%where222103%_ _%message222104%_ . _%irritants222105%_)
      (let ((__tmp223235
             (let ((__obj223074
                    (##structure UnboundKeyError::t '#f '#f '#f '#f)))
               (let ()
                 (declare (not safe))
                 (UnboundKeyError:::init!
                  __obj223074
                  _%message222104%_
                  'where:
                  _%where222103%_
                  'irritants:
                  _%irritants222105%_))
               __obj223074)))
        (##fast-call raise __tmp223235))))
  (define unbound-key-error? UnboundKeyError?)
  (define Table::template::t
    (let ((__tmp223236 (cons interface-instance::t '())))
      (##fast-call
       make-class-type
       'Table::template::t
       'Table::template
       __tmp223236
       '(clear! copy delete! for-each length new ref set! update!)
       '((abstract: . #t) (struct: . #t))
       '#f)))
  (define Table::template::interface
    (let ((__obj223092 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj223092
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
      __obj223092))
  (let ()
    (##fast-call
     class-type-properties-put!
     Table::template::t
     'interface-descriptor:
     Table::template::interface))
  (define make-Table::template
    (lambda (_%obj222095%_)
      (let ((_g223093_ _%obj222095%_))
        (if (##structure-direct-instance-of? _g223093_ 'Table::template::t)
            _g223093_
            (let ()
              (##fast-call
               cast-adapt
               Table::template::interface
               _g223093_))))))
  (define try-Table::template
    (lambda (_%obj222087%_)
      (let ()
        (##fast-call try-cast Table::template::interface _%obj222087%_))))
  (define Table::template?
    (lambda (_%obj222085%_)
      (let ((__tmp223237 (##type-id Table::template::t)))
        (declare (not safe))
        (##structure-instance-of? _%obj222085%_ __tmp223237))))
  (define is-Table::template?
    (lambda (_%obj222082%_)
      (if (let ()
            (##fast-call satisfies? Table::template::interface _%obj222082%_))
          '#t
          '#f)))
  (define __Table::template-clear!
    (lambda (_%self206136222056%_)
      (let ((_%self206136222064%_ _%self206136222056%_))
        (declare (not safe))
        (let ((_%object222074222079%_
               (##unchecked-structure-ref _%self206136222064%_ '1 '#f 'clear!))
              (_%method222075222080%_
               (##unchecked-structure-ref
                _%self206136222064%_
                '2
                '#f
                'clear!)))
          (_%method222075222080%_ _%object222074222079%_)))))
  (define ::Table::template-clear!
    (lambda (_%self206137222030%_)
      (let ((_%self206137222038%_
             (let ((_g223095_ _%self206137222030%_))
               (if (##structure-direct-instance-of?
                    _g223095_
                    'Table::template::t)
                   _g223095_
                   (let ()
                     (##fast-call
                      cast-adapt
                      Table::template::interface
                      _g223095_))))))
        (declare (not safe))
        (let ((_%object222048222053%_
               (##unchecked-structure-ref _%self206137222038%_ '1 '#f 'clear!))
              (_%method222049222054%_
               (##unchecked-structure-ref
                _%self206137222038%_
                '2
                '#f
                'clear!)))
          (_%method222049222054%_ _%object222048222053%_)))))
  (define __Table::template-copy
    (lambda (_%self206141222004%_)
      (let ((_%self206141222012%_ _%self206141222004%_))
        (declare (not safe))
        (let ((_%object222022222027%_
               (##unchecked-structure-ref _%self206141222012%_ '1 '#f 'copy))
              (_%method222023222028%_
               (##unchecked-structure-ref _%self206141222012%_ '3 '#f 'copy)))
          (_%method222023222028%_ _%object222022222027%_)))))
  (define ::Table::template-copy
    (lambda (_%self206142221978%_)
      (let ((_%self206142221986%_
             (let ((_g223096_ _%self206142221978%_))
               (if (##structure-direct-instance-of?
                    _g223096_
                    'Table::template::t)
                   _g223096_
                   (let ()
                     (##fast-call
                      cast-adapt
                      Table::template::interface
                      _g223096_))))))
        (declare (not safe))
        (let ((_%object221996222001%_
               (##unchecked-structure-ref _%self206142221986%_ '1 '#f 'copy))
              (_%method221997222002%_
               (##unchecked-structure-ref _%self206142221986%_ '3 '#f 'copy)))
          (_%method221997222002%_ _%object221996222001%_)))))
  (define __Table::template-delete!
    (lambda (_%self206146221948%_ _%key221949%_)
      (let* ((_%self206146221957%_ _%self206146221948%_)
             (_%key221961%_ _%key221949%_))
        (declare (not safe))
        (let ((_%object221970221975%_
               (##unchecked-structure-ref
                _%self206146221957%_
                '1
                '#f
                'delete!))
              (_%method221971221976%_
               (##unchecked-structure-ref
                _%self206146221957%_
                '4
                '#f
                'delete!)))
          (_%method221971221976%_ _%object221970221975%_ _%key221961%_)))))
  (define ::Table::template-delete!
    (lambda (_%self206147221918%_ _%key221919%_)
      (let* ((_%self206147221927%_
              (let ((_g223097_ _%self206147221918%_))
                (if (##structure-direct-instance-of?
                     _g223097_
                     'Table::template::t)
                    _g223097_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g223097_)))))
             (_%key221931%_ _%key221919%_))
        (declare (not safe))
        (let ((_%object221940221945%_
               (##unchecked-structure-ref
                _%self206147221927%_
                '1
                '#f
                'delete!))
              (_%method221941221946%_
               (##unchecked-structure-ref
                _%self206147221927%_
                '4
                '#f
                'delete!)))
          (_%method221941221946%_ _%object221940221945%_ _%key221931%_)))))
  (define __Table::template-for-each
    (lambda (_%self206151221888%_ _%proc221889%_)
      (let* ((_%self206151221897%_ _%self206151221888%_)
             (_%proc221901%_ _%proc221889%_))
        (declare (not safe))
        (let ((_%object221910221915%_
               (##unchecked-structure-ref
                _%self206151221897%_
                '1
                '#f
                'for-each))
              (_%method221911221916%_
               (##unchecked-structure-ref
                _%self206151221897%_
                '5
                '#f
                'for-each)))
          (_%method221911221916%_ _%object221910221915%_ _%proc221901%_)))))
  (define ::Table::template-for-each
    (lambda (_%self206152221855%_ _%proc221856%_)
      (let* ((_%self206152221864%_
              (let ((_g223098_ _%self206152221855%_))
                (if (##structure-direct-instance-of?
                     _g223098_
                     'Table::template::t)
                    _g223098_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g223098_)))))
             (_%proc221871%_
              (let ((_%val221868%_ _%proc221856%_))
                (if (procedure? _%val221868%_)
                    _%val221868%_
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
                         _%val221868%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object221880221885%_
               (##unchecked-structure-ref
                _%self206152221864%_
                '1
                '#f
                'for-each))
              (_%method221881221886%_
               (##unchecked-structure-ref
                _%self206152221864%_
                '5
                '#f
                'for-each)))
          (_%method221881221886%_ _%object221880221885%_ _%proc221871%_)))))
  (define __Table::template-length
    (lambda (_%self206156221829%_)
      (let ((_%self206156221837%_ _%self206156221829%_))
        (declare (not safe))
        (let ((_%object221847221852%_
               (##unchecked-structure-ref _%self206156221837%_ '1 '#f 'length))
              (_%method221848221853%_
               (##unchecked-structure-ref
                _%self206156221837%_
                '6
                '#f
                'length)))
          (_%method221848221853%_ _%object221847221852%_)))))
  (define ::Table::template-length
    (lambda (_%self206157221803%_)
      (let ((_%self206157221811%_
             (let ((_g223099_ _%self206157221803%_))
               (if (##structure-direct-instance-of?
                    _g223099_
                    'Table::template::t)
                   _g223099_
                   (let ()
                     (##fast-call
                      cast-adapt
                      Table::template::interface
                      _g223099_))))))
        (declare (not safe))
        (let ((_%object221821221826%_
               (##unchecked-structure-ref _%self206157221811%_ '1 '#f 'length))
              (_%method221822221827%_
               (##unchecked-structure-ref
                _%self206157221811%_
                '6
                '#f
                'length)))
          (_%method221822221827%_ _%object221821221826%_)))))
  (define __Table::template-new__%
    (lambda (_%self206161221763%_ _%size-hint221764%_)
      (let* ((_%self206161221772%_ _%self206161221763%_)
             (_%size-hint221776%_ _%size-hint221764%_))
        (declare (not safe))
        (let ((_%object221785221790%_
               (##unchecked-structure-ref _%self206161221772%_ '1 '#f 'new))
              (_%method221786221791%_
               (##unchecked-structure-ref _%self206161221772%_ '7 '#f 'new)))
          (_%method221786221791%_
           _%object221785221790%_
           _%size-hint221776%_)))))
  (define __Table::template-new__0
    (lambda (_%self206161221796%_)
      (let ((_%size-hint221798%_ '#f))
        (__Table::template-new__% _%self206161221796%_ _%size-hint221798%_))))
  (define __Table::template-new
    (lambda (_g223238_ #!optional (_g223239_ '#!missing-argument))
      (cond ((##eq? _g223239_ '#!missing-argument)
             (__Table::template-new__0 _g223238_))
            (else (__Table::template-new__% _g223238_ _g223239_)))))
  (define ::Table::template-new__%
    (lambda (_%self206162221713%_ _%size-hint221714%_)
      (let* ((_%self206162221723%_
              (let ((_g223100_ _%self206162221713%_))
                (if (##structure-direct-instance-of?
                     _g223100_
                     'Table::template::t)
                    _g223100_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g223100_)))))
             (_%size-hint221735%_
              (let ((_%val221727%_ _%size-hint221714%_))
                (if (or (not _%val221727%_) (fixnum? _%val221727%_))
                    _%val221727%_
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
                         _%val221727%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object221744221749%_
               (##unchecked-structure-ref _%self206162221723%_ '1 '#f 'new))
              (_%method221745221750%_
               (##unchecked-structure-ref _%self206162221723%_ '7 '#f 'new)))
          (_%method221745221750%_
           _%object221744221749%_
           _%size-hint221735%_)))))
  (define ::Table::template-new__0
    (lambda (_%self206162221755%_)
      (let ((_%size-hint221757%_ '#f))
        (::Table::template-new__% _%self206162221755%_ _%size-hint221757%_))))
  (define ::Table::template-new
    (lambda (_g223240_ #!optional (_g223241_ '#!missing-argument))
      (cond ((##eq? _g223241_ '#!missing-argument)
             (::Table::template-new__0 _g223240_))
            (else (::Table::template-new__% _g223240_ _g223241_)))))
  (define __Table::template-ref
    (lambda (_%self206166221678%_ _%key221679%_ _%default221680%_)
      (let* ((_%self206166221688%_ _%self206166221678%_)
             (_%key221692%_ _%key221679%_)
             (_%default221695%_ _%default221680%_))
        (declare (not safe))
        (let ((_%object221704221709%_
               (##unchecked-structure-ref _%self206166221688%_ '1 '#f 'ref))
              (_%method221705221710%_
               (##unchecked-structure-ref _%self206166221688%_ '8 '#f 'ref)))
          (_%method221705221710%_
           _%object221704221709%_
           _%key221692%_
           _%default221695%_)))))
  (define ::Table::template-ref
    (lambda (_%self206167221644%_ _%key221645%_ _%default221646%_)
      (let* ((_%self206167221654%_
              (let ((_g223101_ _%self206167221644%_))
                (if (##structure-direct-instance-of?
                     _g223101_
                     'Table::template::t)
                    _g223101_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g223101_)))))
             (_%key221658%_ _%key221645%_)
             (_%default221661%_ _%default221646%_))
        (declare (not safe))
        (let ((_%object221670221675%_
               (##unchecked-structure-ref _%self206167221654%_ '1 '#f 'ref))
              (_%method221671221676%_
               (##unchecked-structure-ref _%self206167221654%_ '8 '#f 'ref)))
          (_%method221671221676%_
           _%object221670221675%_
           _%key221658%_
           _%default221661%_)))))
  (define __Table::template-set!
    (lambda (_%self206171221610%_ _%key221611%_ _%value221612%_)
      (let* ((_%self206171221620%_ _%self206171221610%_)
             (_%key221624%_ _%key221611%_)
             (_%value221627%_ _%value221612%_))
        (declare (not safe))
        (let ((_%object221636221641%_
               (##unchecked-structure-ref _%self206171221620%_ '1 '#f 'set!))
              (_%method221637221642%_
               (##unchecked-structure-ref _%self206171221620%_ '9 '#f 'set!)))
          (_%method221637221642%_
           _%object221636221641%_
           _%key221624%_
           _%value221627%_)))))
  (define ::Table::template-set!
    (lambda (_%self206172221575%_ _%key221576%_ _%value221577%_)
      (let* ((_%self206172221586%_
              (let ((_g223102_ _%self206172221575%_))
                (if (##structure-direct-instance-of?
                     _g223102_
                     'Table::template::t)
                    _g223102_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g223102_)))))
             (_%key221590%_ _%key221576%_)
             (_%value221593%_ _%value221577%_))
        (declare (not safe))
        (let ((_%object221602221607%_
               (##unchecked-structure-ref _%self206172221586%_ '1 '#f 'set!))
              (_%method221603221608%_
               (##unchecked-structure-ref _%self206172221586%_ '9 '#f 'set!)))
          (_%method221603221608%_
           _%object221602221607%_
           _%key221590%_
           _%value221593%_)))))
  (define __Table::template-update!
    (lambda (_%self206176221537%_
             _%key221538%_
             _%proc221539%_
             _%default221540%_)
      (let* ((_%self206176221548%_ _%self206176221537%_)
             (_%key221552%_ _%key221538%_)
             (_%proc221555%_ _%proc221539%_)
             (_%default221558%_ _%default221540%_))
        (declare (not safe))
        (let ((_%object221567221572%_
               (##unchecked-structure-ref
                _%self206176221548%_
                '1
                '#f
                'update!))
              (_%method221568221573%_
               (##unchecked-structure-ref
                _%self206176221548%_
                '10
                '#f
                'update!)))
          (_%method221568221573%_
           _%object221567221572%_
           _%key221552%_
           _%proc221555%_
           _%default221558%_)))))
  (define ::Table::template-update!
    (lambda (_%self206177221493%_
             _%key221494%_
             _%proc221496%_
             _%default221498%_)
      (let* ((_%self206177221507%_
              (let ((_g223103_ _%self206177221493%_))
                (if (##structure-direct-instance-of?
                     _g223103_
                     'Table::template::t)
                    _g223103_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g223103_)))))
             (_%key221511%_ _%key221494%_)
             (_%proc221517%_
              (let ((_%val221514%_ _%proc221496%_))
                (if (procedure? _%val221514%_)
                    _%val221514%_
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
                         _%val221514%_))
                      '#!void))))
             (_%default221520%_ _%default221498%_))
        (declare (not safe))
        (let ((_%object221529221534%_
               (##unchecked-structure-ref
                _%self206177221507%_
                '1
                '#f
                'update!))
              (_%method221530221535%_
               (##unchecked-structure-ref
                _%self206177221507%_
                '10
                '#f
                'update!)))
          (_%method221530221535%_
           _%object221529221534%_
           _%key221511%_
           _%proc221517%_
           _%default221520%_)))))
  (define Table::instance? Table::template?)
  (define HashTable::t
    (let ((__tmp223242 (cons Table::template::t '())))
      (##fast-call
       make-class-type
       'HashTable::t
       'HashTable
       __tmp223242
       '()
       '((final: . #t) (struct: . #t))
       '#f)))
  (define HashTable::interface
    (let ((__obj223110 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj223110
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
      __obj223110))
  (let ()
    (##fast-call
     class-type-properties-put!
     HashTable::t
     'interface-descriptor:
     HashTable::interface))
  (define make-HashTable
    (lambda (_%obj221485%_)
      (let ((_g223111_ _%obj221485%_))
        (if (##structure-direct-instance-of? _g223111_ 'HashTable::t)
            _g223111_
            (let ()
              (##fast-call cast-adapt HashTable::interface _g223111_))))))
  (define try-HashTable
    (lambda (_%obj221477%_)
      (let () (##fast-call try-cast HashTable::interface _%obj221477%_))))
  (define HashTable?
    (lambda (_%obj221475%_)
      (let ((__tmp223243 (##type-id HashTable::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj221475%_ __tmp223243))))
  (define is-HashTable?
    (lambda (_%obj221472%_)
      (if (let () (##fast-call satisfies? HashTable::interface _%obj221472%_))
          '#t
          '#f)))
  (define __HashTable-clear!
    (lambda (_%self206299221446%_)
      (let ((_%self206299221454%_ _%self206299221446%_))
        (declare (not safe))
        (let ((_%object221464221469%_
               (##unchecked-structure-ref _%self206299221454%_ '1 '#f 'clear!))
              (_%method221465221470%_
               (##unchecked-structure-ref
                _%self206299221454%_
                '2
                '#f
                'clear!)))
          (_%method221465221470%_ _%object221464221469%_)))))
  (define ::HashTable-clear!
    (lambda (_%self206300221420%_)
      (let ((_%self206300221428%_
             (let ((_g223113_ _%self206300221420%_))
               (if (##structure-direct-instance-of? _g223113_ 'HashTable::t)
                   _g223113_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223113_))))))
        (declare (not safe))
        (let ((_%object221438221443%_
               (##unchecked-structure-ref _%self206300221428%_ '1 '#f 'clear!))
              (_%method221439221444%_
               (##unchecked-structure-ref
                _%self206300221428%_
                '2
                '#f
                'clear!)))
          (_%method221439221444%_ _%object221438221443%_)))))
  (define __HashTable-copy
    (lambda (_%self206304221394%_)
      (let ((_%self206304221402%_ _%self206304221394%_))
        (declare (not safe))
        (let ((_%object221412221417%_
               (##unchecked-structure-ref _%self206304221402%_ '1 '#f 'copy))
              (_%method221413221418%_
               (##unchecked-structure-ref _%self206304221402%_ '3 '#f 'copy)))
          (_%method221413221418%_ _%object221412221417%_)))))
  (define ::HashTable-copy
    (lambda (_%self206305221368%_)
      (let ((_%self206305221376%_
             (let ((_g223114_ _%self206305221368%_))
               (if (##structure-direct-instance-of? _g223114_ 'HashTable::t)
                   _g223114_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223114_))))))
        (declare (not safe))
        (let ((_%object221386221391%_
               (##unchecked-structure-ref _%self206305221376%_ '1 '#f 'copy))
              (_%method221387221392%_
               (##unchecked-structure-ref _%self206305221376%_ '3 '#f 'copy)))
          (_%method221387221392%_ _%object221386221391%_)))))
  (define __HashTable-delete!
    (lambda (_%self206309221338%_ _%key221339%_)
      (let* ((_%self206309221347%_ _%self206309221338%_)
             (_%key221351%_ _%key221339%_))
        (declare (not safe))
        (let ((_%object221360221365%_
               (##unchecked-structure-ref
                _%self206309221347%_
                '1
                '#f
                'delete!))
              (_%method221361221366%_
               (##unchecked-structure-ref
                _%self206309221347%_
                '4
                '#f
                'delete!)))
          (_%method221361221366%_ _%object221360221365%_ _%key221351%_)))))
  (define ::HashTable-delete!
    (lambda (_%self206310221308%_ _%key221309%_)
      (let* ((_%self206310221317%_
              (let ((_g223115_ _%self206310221308%_))
                (if (##structure-direct-instance-of? _g223115_ 'HashTable::t)
                    _g223115_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g223115_)))))
             (_%key221321%_ _%key221309%_))
        (declare (not safe))
        (let ((_%object221330221335%_
               (##unchecked-structure-ref
                _%self206310221317%_
                '1
                '#f
                'delete!))
              (_%method221331221336%_
               (##unchecked-structure-ref
                _%self206310221317%_
                '4
                '#f
                'delete!)))
          (_%method221331221336%_ _%object221330221335%_ _%key221321%_)))))
  (define __HashTable-for-each
    (lambda (_%self206314221278%_ _%proc221279%_)
      (let* ((_%self206314221287%_ _%self206314221278%_)
             (_%proc221291%_ _%proc221279%_))
        (declare (not safe))
        (let ((_%object221300221305%_
               (##unchecked-structure-ref
                _%self206314221287%_
                '1
                '#f
                'for-each))
              (_%method221301221306%_
               (##unchecked-structure-ref
                _%self206314221287%_
                '5
                '#f
                'for-each)))
          (_%method221301221306%_ _%object221300221305%_ _%proc221291%_)))))
  (define ::HashTable-for-each
    (lambda (_%self206315221245%_ _%proc221246%_)
      (let* ((_%self206315221254%_
              (let ((_g223116_ _%self206315221245%_))
                (if (##structure-direct-instance-of? _g223116_ 'HashTable::t)
                    _g223116_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g223116_)))))
             (_%proc221261%_
              (let ((_%val221258%_ _%proc221246%_))
                (if (procedure? _%val221258%_)
                    _%val221258%_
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
                         _%val221258%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object221270221275%_
               (##unchecked-structure-ref
                _%self206315221254%_
                '1
                '#f
                'for-each))
              (_%method221271221276%_
               (##unchecked-structure-ref
                _%self206315221254%_
                '5
                '#f
                'for-each)))
          (_%method221271221276%_ _%object221270221275%_ _%proc221261%_)))))
  (define __HashTable-length
    (lambda (_%self206319221219%_)
      (let ((_%self206319221227%_ _%self206319221219%_))
        (declare (not safe))
        (let ((_%object221237221242%_
               (##unchecked-structure-ref _%self206319221227%_ '1 '#f 'length))
              (_%method221238221243%_
               (##unchecked-structure-ref
                _%self206319221227%_
                '6
                '#f
                'length)))
          (_%method221238221243%_ _%object221237221242%_)))))
  (define ::HashTable-length
    (lambda (_%self206320221193%_)
      (let ((_%self206320221201%_
             (let ((_g223117_ _%self206320221193%_))
               (if (##structure-direct-instance-of? _g223117_ 'HashTable::t)
                   _g223117_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223117_))))))
        (declare (not safe))
        (let ((_%object221211221216%_
               (##unchecked-structure-ref _%self206320221201%_ '1 '#f 'length))
              (_%method221212221217%_
               (##unchecked-structure-ref
                _%self206320221201%_
                '6
                '#f
                'length)))
          (_%method221212221217%_ _%object221211221216%_)))))
  (define __HashTable-new__%
    (lambda (_%self206324221153%_ _%size-hint221154%_)
      (let* ((_%self206324221162%_ _%self206324221153%_)
             (_%size-hint221166%_ _%size-hint221154%_))
        (declare (not safe))
        (let ((_%object221175221180%_
               (##unchecked-structure-ref _%self206324221162%_ '1 '#f 'new))
              (_%method221176221181%_
               (##unchecked-structure-ref _%self206324221162%_ '7 '#f 'new)))
          (_%method221176221181%_
           _%object221175221180%_
           _%size-hint221166%_)))))
  (define __HashTable-new__0
    (lambda (_%self206324221186%_)
      (let ((_%size-hint221188%_ '#f))
        (__HashTable-new__% _%self206324221186%_ _%size-hint221188%_))))
  (define __HashTable-new
    (lambda (_g223244_ #!optional (_g223245_ '#!missing-argument))
      (cond ((##eq? _g223245_ '#!missing-argument)
             (__HashTable-new__0 _g223244_))
            (else (__HashTable-new__% _g223244_ _g223245_)))))
  (define ::HashTable-new__%
    (lambda (_%self206325221103%_ _%size-hint221104%_)
      (let* ((_%self206325221113%_
              (let ((_g223118_ _%self206325221103%_))
                (if (##structure-direct-instance-of? _g223118_ 'HashTable::t)
                    _g223118_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g223118_)))))
             (_%size-hint221125%_
              (let ((_%val221117%_ _%size-hint221104%_))
                (if (or (not _%val221117%_) (fixnum? _%val221117%_))
                    _%val221117%_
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
                         _%val221117%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object221134221139%_
               (##unchecked-structure-ref _%self206325221113%_ '1 '#f 'new))
              (_%method221135221140%_
               (##unchecked-structure-ref _%self206325221113%_ '7 '#f 'new)))
          (_%method221135221140%_
           _%object221134221139%_
           _%size-hint221125%_)))))
  (define ::HashTable-new__0
    (lambda (_%self206325221145%_)
      (let ((_%size-hint221147%_ '#f))
        (::HashTable-new__% _%self206325221145%_ _%size-hint221147%_))))
  (define ::HashTable-new
    (lambda (_g223246_ #!optional (_g223247_ '#!missing-argument))
      (cond ((##eq? _g223247_ '#!missing-argument)
             (::HashTable-new__0 _g223246_))
            (else (::HashTable-new__% _g223246_ _g223247_)))))
  (define __HashTable-ref
    (lambda (_%self206329221068%_ _%key221069%_ _%default221070%_)
      (let* ((_%self206329221078%_ _%self206329221068%_)
             (_%key221082%_ _%key221069%_)
             (_%default221085%_ _%default221070%_))
        (declare (not safe))
        (let ((_%object221094221099%_
               (##unchecked-structure-ref _%self206329221078%_ '1 '#f 'ref))
              (_%method221095221100%_
               (##unchecked-structure-ref _%self206329221078%_ '8 '#f 'ref)))
          (_%method221095221100%_
           _%object221094221099%_
           _%key221082%_
           _%default221085%_)))))
  (define ::HashTable-ref
    (lambda (_%self206330221034%_ _%key221035%_ _%default221036%_)
      (let* ((_%self206330221044%_
              (let ((_g223119_ _%self206330221034%_))
                (if (##structure-direct-instance-of? _g223119_ 'HashTable::t)
                    _g223119_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g223119_)))))
             (_%key221048%_ _%key221035%_)
             (_%default221051%_ _%default221036%_))
        (declare (not safe))
        (let ((_%object221060221065%_
               (##unchecked-structure-ref _%self206330221044%_ '1 '#f 'ref))
              (_%method221061221066%_
               (##unchecked-structure-ref _%self206330221044%_ '8 '#f 'ref)))
          (_%method221061221066%_
           _%object221060221065%_
           _%key221048%_
           _%default221051%_)))))
  (define __HashTable-set!
    (lambda (_%self206334221000%_ _%key221001%_ _%value221002%_)
      (let* ((_%self206334221010%_ _%self206334221000%_)
             (_%key221014%_ _%key221001%_)
             (_%value221017%_ _%value221002%_))
        (declare (not safe))
        (let ((_%object221026221031%_
               (##unchecked-structure-ref _%self206334221010%_ '1 '#f 'set!))
              (_%method221027221032%_
               (##unchecked-structure-ref _%self206334221010%_ '9 '#f 'set!)))
          (_%method221027221032%_
           _%object221026221031%_
           _%key221014%_
           _%value221017%_)))))
  (define ::HashTable-set!
    (lambda (_%self206335220965%_ _%key220966%_ _%value220967%_)
      (let* ((_%self206335220976%_
              (let ((_g223120_ _%self206335220965%_))
                (if (##structure-direct-instance-of? _g223120_ 'HashTable::t)
                    _g223120_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g223120_)))))
             (_%key220980%_ _%key220966%_)
             (_%value220983%_ _%value220967%_))
        (declare (not safe))
        (let ((_%object220992220997%_
               (##unchecked-structure-ref _%self206335220976%_ '1 '#f 'set!))
              (_%method220993220998%_
               (##unchecked-structure-ref _%self206335220976%_ '9 '#f 'set!)))
          (_%method220993220998%_
           _%object220992220997%_
           _%key220980%_
           _%value220983%_)))))
  (define __HashTable-update!
    (lambda (_%self206339220927%_
             _%key220928%_
             _%proc220929%_
             _%default220930%_)
      (let* ((_%self206339220938%_ _%self206339220927%_)
             (_%key220942%_ _%key220928%_)
             (_%proc220945%_ _%proc220929%_)
             (_%default220948%_ _%default220930%_))
        (declare (not safe))
        (let ((_%object220957220962%_
               (##unchecked-structure-ref
                _%self206339220938%_
                '1
                '#f
                'update!))
              (_%method220958220963%_
               (##unchecked-structure-ref
                _%self206339220938%_
                '10
                '#f
                'update!)))
          (_%method220958220963%_
           _%object220957220962%_
           _%key220942%_
           _%proc220945%_
           _%default220948%_)))))
  (define ::HashTable-update!
    (lambda (_%self206340220883%_
             _%key220884%_
             _%proc220886%_
             _%default220888%_)
      (let* ((_%self206340220897%_
              (let ((_g223121_ _%self206340220883%_))
                (if (##structure-direct-instance-of? _g223121_ 'HashTable::t)
                    _g223121_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g223121_)))))
             (_%key220901%_ _%key220884%_)
             (_%proc220907%_
              (let ((_%val220904%_ _%proc220886%_))
                (if (procedure? _%val220904%_)
                    _%val220904%_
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
                         _%val220904%_))
                      '#!void))))
             (_%default220910%_ _%default220888%_))
        (declare (not safe))
        (let ((_%object220919220924%_
               (##unchecked-structure-ref
                _%self206340220897%_
                '1
                '#f
                'update!))
              (_%method220920220925%_
               (##unchecked-structure-ref
                _%self206340220897%_
                '10
                '#f
                'update!)))
          (_%method220920220925%_
           _%object220919220924%_
           _%key220901%_
           _%proc220907%_
           _%default220910%_)))))
  (let* ((_%check220879%_ identity)
         (__tmp223248 (lambda (_%_220881%_) _%check220879%_)))
    (##fast-call
     bind-method!__0
     HashTable::t
     '|[:0:]#Table::check-argument-0|
     __tmp223248))
  (let* ((_%check220873%_ identity)
         (__tmp223249 (lambda (_%_220876%_) _%check220873%_)))
    (##fast-call
     bind-method!__0
     HashTable::t
     '|[:0:]#Table::check-argument-1|
     __tmp223249))
  (define StringTable::t
    (let ((__tmp223250 (cons Table::template::t '())))
      (##fast-call
       make-class-type
       'StringTable::t
       'StringTable
       __tmp223250
       '()
       '((final: . #t) (struct: . #t))
       '#f)))
  (define StringTable::interface
    (let ((__obj223128 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj223128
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
      __obj223128))
  (let ()
    (##fast-call
     class-type-properties-put!
     StringTable::t
     'interface-descriptor:
     StringTable::interface))
  (define make-StringTable
    (lambda (_%obj220865%_)
      (let ((_g223129_ _%obj220865%_))
        (if (##structure-direct-instance-of? _g223129_ 'StringTable::t)
            _g223129_
            (let ()
              (##fast-call cast-adapt StringTable::interface _g223129_))))))
  (define try-StringTable
    (lambda (_%obj220857%_)
      (let () (##fast-call try-cast StringTable::interface _%obj220857%_))))
  (define StringTable?
    (lambda (_%obj220855%_)
      (let ((__tmp223251 (##type-id StringTable::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj220855%_ __tmp223251))))
  (define is-StringTable?
    (lambda (_%obj220852%_)
      (if (let ()
            (##fast-call satisfies? StringTable::interface _%obj220852%_))
          '#t
          '#f)))
  (define __StringTable-clear!
    (lambda (_%self206462220826%_)
      (let ((_%self206462220834%_ _%self206462220826%_))
        (declare (not safe))
        (let ((_%object220844220849%_
               (##unchecked-structure-ref _%self206462220834%_ '1 '#f 'clear!))
              (_%method220845220850%_
               (##unchecked-structure-ref
                _%self206462220834%_
                '2
                '#f
                'clear!)))
          (_%method220845220850%_ _%object220844220849%_)))))
  (define ::StringTable-clear!
    (lambda (_%self206463220800%_)
      (let ((_%self206463220808%_
             (let ((_g223131_ _%self206463220800%_))
               (if (##structure-direct-instance-of? _g223131_ 'StringTable::t)
                   _g223131_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g223131_))))))
        (declare (not safe))
        (let ((_%object220818220823%_
               (##unchecked-structure-ref _%self206463220808%_ '1 '#f 'clear!))
              (_%method220819220824%_
               (##unchecked-structure-ref
                _%self206463220808%_
                '2
                '#f
                'clear!)))
          (_%method220819220824%_ _%object220818220823%_)))))
  (define __StringTable-copy
    (lambda (_%self206467220774%_)
      (let ((_%self206467220782%_ _%self206467220774%_))
        (declare (not safe))
        (let ((_%object220792220797%_
               (##unchecked-structure-ref _%self206467220782%_ '1 '#f 'copy))
              (_%method220793220798%_
               (##unchecked-structure-ref _%self206467220782%_ '3 '#f 'copy)))
          (_%method220793220798%_ _%object220792220797%_)))))
  (define ::StringTable-copy
    (lambda (_%self206468220748%_)
      (let ((_%self206468220756%_
             (let ((_g223132_ _%self206468220748%_))
               (if (##structure-direct-instance-of? _g223132_ 'StringTable::t)
                   _g223132_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g223132_))))))
        (declare (not safe))
        (let ((_%object220766220771%_
               (##unchecked-structure-ref _%self206468220756%_ '1 '#f 'copy))
              (_%method220767220772%_
               (##unchecked-structure-ref _%self206468220756%_ '3 '#f 'copy)))
          (_%method220767220772%_ _%object220766220771%_)))))
  (define __StringTable-delete!
    (lambda (_%self206472220718%_ _%key220719%_)
      (let* ((_%self206472220727%_ _%self206472220718%_)
             (_%key220731%_ _%key220719%_))
        (declare (not safe))
        (let ((_%object220740220745%_
               (##unchecked-structure-ref
                _%self206472220727%_
                '1
                '#f
                'delete!))
              (_%method220741220746%_
               (##unchecked-structure-ref
                _%self206472220727%_
                '4
                '#f
                'delete!)))
          (_%method220741220746%_ _%object220740220745%_ _%key220731%_)))))
  (define ::StringTable-delete!
    (lambda (_%self206473220685%_ _%key220686%_)
      (let* ((_%self206473220694%_
              (let ((_g223133_ _%self206473220685%_))
                (if (##structure-direct-instance-of? _g223133_ 'StringTable::t)
                    _g223133_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g223133_)))))
             (_%key220701%_
              (let ((_%val220698%_ _%key220686%_))
                (if (string? _%val220698%_)
                    _%val220698%_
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
                         _%val220698%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object220710220715%_
               (##unchecked-structure-ref
                _%self206473220694%_
                '1
                '#f
                'delete!))
              (_%method220711220716%_
               (##unchecked-structure-ref
                _%self206473220694%_
                '4
                '#f
                'delete!)))
          (_%method220711220716%_ _%object220710220715%_ _%key220701%_)))))
  (define __StringTable-for-each
    (lambda (_%self206477220655%_ _%proc220656%_)
      (let* ((_%self206477220664%_ _%self206477220655%_)
             (_%proc220668%_ _%proc220656%_))
        (declare (not safe))
        (let ((_%object220677220682%_
               (##unchecked-structure-ref
                _%self206477220664%_
                '1
                '#f
                'for-each))
              (_%method220678220683%_
               (##unchecked-structure-ref
                _%self206477220664%_
                '5
                '#f
                'for-each)))
          (_%method220678220683%_ _%object220677220682%_ _%proc220668%_)))))
  (define ::StringTable-for-each
    (lambda (_%self206478220622%_ _%proc220623%_)
      (let* ((_%self206478220631%_
              (let ((_g223134_ _%self206478220622%_))
                (if (##structure-direct-instance-of? _g223134_ 'StringTable::t)
                    _g223134_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g223134_)))))
             (_%proc220638%_
              (let ((_%val220635%_ _%proc220623%_))
                (if (procedure? _%val220635%_)
                    _%val220635%_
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
                         _%val220635%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object220647220652%_
               (##unchecked-structure-ref
                _%self206478220631%_
                '1
                '#f
                'for-each))
              (_%method220648220653%_
               (##unchecked-structure-ref
                _%self206478220631%_
                '5
                '#f
                'for-each)))
          (_%method220648220653%_ _%object220647220652%_ _%proc220638%_)))))
  (define __StringTable-length
    (lambda (_%self206482220596%_)
      (let ((_%self206482220604%_ _%self206482220596%_))
        (declare (not safe))
        (let ((_%object220614220619%_
               (##unchecked-structure-ref _%self206482220604%_ '1 '#f 'length))
              (_%method220615220620%_
               (##unchecked-structure-ref
                _%self206482220604%_
                '6
                '#f
                'length)))
          (_%method220615220620%_ _%object220614220619%_)))))
  (define ::StringTable-length
    (lambda (_%self206483220570%_)
      (let ((_%self206483220578%_
             (let ((_g223135_ _%self206483220570%_))
               (if (##structure-direct-instance-of? _g223135_ 'StringTable::t)
                   _g223135_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g223135_))))))
        (declare (not safe))
        (let ((_%object220588220593%_
               (##unchecked-structure-ref _%self206483220578%_ '1 '#f 'length))
              (_%method220589220594%_
               (##unchecked-structure-ref
                _%self206483220578%_
                '6
                '#f
                'length)))
          (_%method220589220594%_ _%object220588220593%_)))))
  (define __StringTable-new__%
    (lambda (_%self206487220530%_ _%size-hint220531%_)
      (let* ((_%self206487220539%_ _%self206487220530%_)
             (_%size-hint220543%_ _%size-hint220531%_))
        (declare (not safe))
        (let ((_%object220552220557%_
               (##unchecked-structure-ref _%self206487220539%_ '1 '#f 'new))
              (_%method220553220558%_
               (##unchecked-structure-ref _%self206487220539%_ '7 '#f 'new)))
          (_%method220553220558%_
           _%object220552220557%_
           _%size-hint220543%_)))))
  (define __StringTable-new__0
    (lambda (_%self206487220563%_)
      (let ((_%size-hint220565%_ '#f))
        (__StringTable-new__% _%self206487220563%_ _%size-hint220565%_))))
  (define __StringTable-new
    (lambda (_g223252_ #!optional (_g223253_ '#!missing-argument))
      (cond ((##eq? _g223253_ '#!missing-argument)
             (__StringTable-new__0 _g223252_))
            (else (__StringTable-new__% _g223252_ _g223253_)))))
  (define ::StringTable-new__%
    (lambda (_%self206488220480%_ _%size-hint220481%_)
      (let* ((_%self206488220490%_
              (let ((_g223136_ _%self206488220480%_))
                (if (##structure-direct-instance-of? _g223136_ 'StringTable::t)
                    _g223136_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g223136_)))))
             (_%size-hint220502%_
              (let ((_%val220494%_ _%size-hint220481%_))
                (if (or (not _%val220494%_) (fixnum? _%val220494%_))
                    _%val220494%_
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
                         _%val220494%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object220511220516%_
               (##unchecked-structure-ref _%self206488220490%_ '1 '#f 'new))
              (_%method220512220517%_
               (##unchecked-structure-ref _%self206488220490%_ '7 '#f 'new)))
          (_%method220512220517%_
           _%object220511220516%_
           _%size-hint220502%_)))))
  (define ::StringTable-new__0
    (lambda (_%self206488220522%_)
      (let ((_%size-hint220524%_ '#f))
        (::StringTable-new__% _%self206488220522%_ _%size-hint220524%_))))
  (define ::StringTable-new
    (lambda (_g223254_ #!optional (_g223255_ '#!missing-argument))
      (cond ((##eq? _g223255_ '#!missing-argument)
             (::StringTable-new__0 _g223254_))
            (else (::StringTable-new__% _g223254_ _g223255_)))))
  (define __StringTable-ref
    (lambda (_%self206492220445%_ _%key220446%_ _%default220447%_)
      (let* ((_%self206492220455%_ _%self206492220445%_)
             (_%key220459%_ _%key220446%_)
             (_%default220462%_ _%default220447%_))
        (declare (not safe))
        (let ((_%object220471220476%_
               (##unchecked-structure-ref _%self206492220455%_ '1 '#f 'ref))
              (_%method220472220477%_
               (##unchecked-structure-ref _%self206492220455%_ '8 '#f 'ref)))
          (_%method220472220477%_
           _%object220471220476%_
           _%key220459%_
           _%default220462%_)))))
  (define ::StringTable-ref
    (lambda (_%self206493220408%_ _%key220409%_ _%default220410%_)
      (let* ((_%self206493220418%_
              (let ((_g223137_ _%self206493220408%_))
                (if (##structure-direct-instance-of? _g223137_ 'StringTable::t)
                    _g223137_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g223137_)))))
             (_%key220425%_
              (let ((_%val220422%_ _%key220409%_))
                (if (string? _%val220422%_)
                    _%val220422%_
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
                         _%val220422%_))
                      '#!void))))
             (_%default220428%_ _%default220410%_))
        (declare (not safe))
        (let ((_%object220437220442%_
               (##unchecked-structure-ref _%self206493220418%_ '1 '#f 'ref))
              (_%method220438220443%_
               (##unchecked-structure-ref _%self206493220418%_ '8 '#f 'ref)))
          (_%method220438220443%_
           _%object220437220442%_
           _%key220425%_
           _%default220428%_)))))
  (define __StringTable-set!
    (lambda (_%self206497220374%_ _%key220375%_ _%value220376%_)
      (let* ((_%self206497220384%_ _%self206497220374%_)
             (_%key220388%_ _%key220375%_)
             (_%value220391%_ _%value220376%_))
        (declare (not safe))
        (let ((_%object220400220405%_
               (##unchecked-structure-ref _%self206497220384%_ '1 '#f 'set!))
              (_%method220401220406%_
               (##unchecked-structure-ref _%self206497220384%_ '9 '#f 'set!)))
          (_%method220401220406%_
           _%object220400220405%_
           _%key220388%_
           _%value220391%_)))))
  (define ::StringTable-set!
    (lambda (_%self206498220336%_ _%key220337%_ _%value220338%_)
      (let* ((_%self206498220347%_
              (let ((_g223138_ _%self206498220336%_))
                (if (##structure-direct-instance-of? _g223138_ 'StringTable::t)
                    _g223138_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g223138_)))))
             (_%key220354%_
              (let ((_%val220351%_ _%key220337%_))
                (if (string? _%val220351%_)
                    _%val220351%_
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
                         _%val220351%_))
                      '#!void))))
             (_%value220357%_ _%value220338%_))
        (declare (not safe))
        (let ((_%object220366220371%_
               (##unchecked-structure-ref _%self206498220347%_ '1 '#f 'set!))
              (_%method220367220372%_
               (##unchecked-structure-ref _%self206498220347%_ '9 '#f 'set!)))
          (_%method220367220372%_
           _%object220366220371%_
           _%key220354%_
           _%value220357%_)))))
  (define __StringTable-update!
    (lambda (_%self206502220298%_
             _%key220299%_
             _%proc220300%_
             _%default220301%_)
      (let* ((_%self206502220309%_ _%self206502220298%_)
             (_%key220313%_ _%key220299%_)
             (_%proc220316%_ _%proc220300%_)
             (_%default220319%_ _%default220301%_))
        (declare (not safe))
        (let ((_%object220328220333%_
               (##unchecked-structure-ref
                _%self206502220309%_
                '1
                '#f
                'update!))
              (_%method220329220334%_
               (##unchecked-structure-ref
                _%self206502220309%_
                '10
                '#f
                'update!)))
          (_%method220329220334%_
           _%object220328220333%_
           _%key220313%_
           _%proc220316%_
           _%default220319%_)))))
  (define ::StringTable-update!
    (lambda (_%self206503220251%_
             _%key220252%_
             _%proc220254%_
             _%default220256%_)
      (let* ((_%self206503220265%_
              (let ((_g223139_ _%self206503220251%_))
                (if (##structure-direct-instance-of? _g223139_ 'StringTable::t)
                    _g223139_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g223139_)))))
             (_%key220272%_
              (let ((_%val220269%_ _%key220252%_))
                (if (string? _%val220269%_)
                    _%val220269%_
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
                         _%val220269%_))
                      '#!void))))
             (_%proc220278%_
              (let ((_%val220275%_ _%proc220254%_))
                (if (procedure? _%val220275%_)
                    _%val220275%_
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
                         _%val220275%_))
                      '#!void))))
             (_%default220281%_ _%default220256%_))
        (declare (not safe))
        (let ((_%object220290220295%_
               (##unchecked-structure-ref
                _%self206503220265%_
                '1
                '#f
                'update!))
              (_%method220291220296%_
               (##unchecked-structure-ref
                _%self206503220265%_
                '10
                '#f
                'update!)))
          (_%method220291220296%_
           _%object220290220295%_
           _%key220272%_
           _%proc220278%_
           _%default220281%_)))))
  (let* ((_%check220247%_
          (lambda (_%x220241%_)
            (let ((_%val220244%_ _%x220241%_))
              (if (string? _%val220244%_)
                  _%val220244%_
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
                       _%val220244%_))
                    '#!void)))))
         (__tmp223256 (lambda (_%_220249%_) _%check220247%_)))
    (##fast-call
     bind-method!__0
     StringTable::t
     '|[:0:]#Table::check-argument-0|
     __tmp223256))
  (let* ((_%check220235%_ identity)
         (__tmp223257 (lambda (_%_220238%_) _%check220235%_)))
    (##fast-call
     bind-method!__0
     StringTable::t
     '|[:0:]#Table::check-argument-1|
     __tmp223257))
  (define SymbolicTable::t
    (let ((__tmp223258 (cons Table::template::t '())))
      (##fast-call
       make-class-type
       'SymbolicTable::t
       'SymbolicTable
       __tmp223258
       '()
       '((final: . #t) (struct: . #t))
       '#f)))
  (define SymbolicTable::interface
    (let ((__obj223146 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj223146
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
      __obj223146))
  (let ()
    (##fast-call
     class-type-properties-put!
     SymbolicTable::t
     'interface-descriptor:
     SymbolicTable::interface))
  (define make-SymbolicTable
    (lambda (_%obj220227%_)
      (let ((_g223147_ _%obj220227%_))
        (if (##structure-direct-instance-of? _g223147_ 'SymbolicTable::t)
            _g223147_
            (let ()
              (##fast-call cast-adapt SymbolicTable::interface _g223147_))))))
  (define try-SymbolicTable
    (lambda (_%obj220219%_)
      (let () (##fast-call try-cast SymbolicTable::interface _%obj220219%_))))
  (define SymbolicTable?
    (lambda (_%obj220217%_)
      (let ((__tmp223259 (##type-id SymbolicTable::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj220217%_ __tmp223259))))
  (define is-SymbolicTable?
    (lambda (_%obj220214%_)
      (if (let ()
            (##fast-call satisfies? SymbolicTable::interface _%obj220214%_))
          '#t
          '#f)))
  (define __SymbolicTable-clear!
    (lambda (_%self206625220188%_)
      (let ((_%self206625220196%_ _%self206625220188%_))
        (declare (not safe))
        (let ((_%object220206220211%_
               (##unchecked-structure-ref _%self206625220196%_ '1 '#f 'clear!))
              (_%method220207220212%_
               (##unchecked-structure-ref
                _%self206625220196%_
                '2
                '#f
                'clear!)))
          (_%method220207220212%_ _%object220206220211%_)))))
  (define ::SymbolicTable-clear!
    (lambda (_%self206626220162%_)
      (let ((_%self206626220170%_
             (let ((_g223149_ _%self206626220162%_))
               (if (##structure-direct-instance-of?
                    _g223149_
                    'SymbolicTable::t)
                   _g223149_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g223149_))))))
        (declare (not safe))
        (let ((_%object220180220185%_
               (##unchecked-structure-ref _%self206626220170%_ '1 '#f 'clear!))
              (_%method220181220186%_
               (##unchecked-structure-ref
                _%self206626220170%_
                '2
                '#f
                'clear!)))
          (_%method220181220186%_ _%object220180220185%_)))))
  (define __SymbolicTable-copy
    (lambda (_%self206630220136%_)
      (let ((_%self206630220144%_ _%self206630220136%_))
        (declare (not safe))
        (let ((_%object220154220159%_
               (##unchecked-structure-ref _%self206630220144%_ '1 '#f 'copy))
              (_%method220155220160%_
               (##unchecked-structure-ref _%self206630220144%_ '3 '#f 'copy)))
          (_%method220155220160%_ _%object220154220159%_)))))
  (define ::SymbolicTable-copy
    (lambda (_%self206631220110%_)
      (let ((_%self206631220118%_
             (let ((_g223150_ _%self206631220110%_))
               (if (##structure-direct-instance-of?
                    _g223150_
                    'SymbolicTable::t)
                   _g223150_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g223150_))))))
        (declare (not safe))
        (let ((_%object220128220133%_
               (##unchecked-structure-ref _%self206631220118%_ '1 '#f 'copy))
              (_%method220129220134%_
               (##unchecked-structure-ref _%self206631220118%_ '3 '#f 'copy)))
          (_%method220129220134%_ _%object220128220133%_)))))
  (define __SymbolicTable-delete!
    (lambda (_%self206635220080%_ _%key220081%_)
      (let* ((_%self206635220089%_ _%self206635220080%_)
             (_%key220093%_ _%key220081%_))
        (declare (not safe))
        (let ((_%object220102220107%_
               (##unchecked-structure-ref
                _%self206635220089%_
                '1
                '#f
                'delete!))
              (_%method220103220108%_
               (##unchecked-structure-ref
                _%self206635220089%_
                '4
                '#f
                'delete!)))
          (_%method220103220108%_ _%object220102220107%_ _%key220093%_)))))
  (define ::SymbolicTable-delete!
    (lambda (_%self206636220047%_ _%key220048%_)
      (let* ((_%self206636220056%_
              (let ((_g223151_ _%self206636220047%_))
                (if (##structure-direct-instance-of?
                     _g223151_
                     'SymbolicTable::t)
                    _g223151_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g223151_)))))
             (_%key220063%_
              (let ((_%val220060%_ _%key220048%_))
                (if (let () (##fast-call symbolic? _%val220060%_))
                    _%val220060%_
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
                         _%val220060%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object220072220077%_
               (##unchecked-structure-ref
                _%self206636220056%_
                '1
                '#f
                'delete!))
              (_%method220073220078%_
               (##unchecked-structure-ref
                _%self206636220056%_
                '4
                '#f
                'delete!)))
          (_%method220073220078%_ _%object220072220077%_ _%key220063%_)))))
  (define __SymbolicTable-for-each
    (lambda (_%self206640220017%_ _%proc220018%_)
      (let* ((_%self206640220026%_ _%self206640220017%_)
             (_%proc220030%_ _%proc220018%_))
        (declare (not safe))
        (let ((_%object220039220044%_
               (##unchecked-structure-ref
                _%self206640220026%_
                '1
                '#f
                'for-each))
              (_%method220040220045%_
               (##unchecked-structure-ref
                _%self206640220026%_
                '5
                '#f
                'for-each)))
          (_%method220040220045%_ _%object220039220044%_ _%proc220030%_)))))
  (define ::SymbolicTable-for-each
    (lambda (_%self206641219984%_ _%proc219985%_)
      (let* ((_%self206641219993%_
              (let ((_g223152_ _%self206641219984%_))
                (if (##structure-direct-instance-of?
                     _g223152_
                     'SymbolicTable::t)
                    _g223152_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g223152_)))))
             (_%proc220000%_
              (let ((_%val219997%_ _%proc219985%_))
                (if (procedure? _%val219997%_)
                    _%val219997%_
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
                         _%val219997%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object220009220014%_
               (##unchecked-structure-ref
                _%self206641219993%_
                '1
                '#f
                'for-each))
              (_%method220010220015%_
               (##unchecked-structure-ref
                _%self206641219993%_
                '5
                '#f
                'for-each)))
          (_%method220010220015%_ _%object220009220014%_ _%proc220000%_)))))
  (define __SymbolicTable-length
    (lambda (_%self206645219958%_)
      (let ((_%self206645219966%_ _%self206645219958%_))
        (declare (not safe))
        (let ((_%object219976219981%_
               (##unchecked-structure-ref _%self206645219966%_ '1 '#f 'length))
              (_%method219977219982%_
               (##unchecked-structure-ref
                _%self206645219966%_
                '6
                '#f
                'length)))
          (_%method219977219982%_ _%object219976219981%_)))))
  (define ::SymbolicTable-length
    (lambda (_%self206646219932%_)
      (let ((_%self206646219940%_
             (let ((_g223153_ _%self206646219932%_))
               (if (##structure-direct-instance-of?
                    _g223153_
                    'SymbolicTable::t)
                   _g223153_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g223153_))))))
        (declare (not safe))
        (let ((_%object219950219955%_
               (##unchecked-structure-ref _%self206646219940%_ '1 '#f 'length))
              (_%method219951219956%_
               (##unchecked-structure-ref
                _%self206646219940%_
                '6
                '#f
                'length)))
          (_%method219951219956%_ _%object219950219955%_)))))
  (define __SymbolicTable-new__%
    (lambda (_%self206650219892%_ _%size-hint219893%_)
      (let* ((_%self206650219901%_ _%self206650219892%_)
             (_%size-hint219905%_ _%size-hint219893%_))
        (declare (not safe))
        (let ((_%object219914219919%_
               (##unchecked-structure-ref _%self206650219901%_ '1 '#f 'new))
              (_%method219915219920%_
               (##unchecked-structure-ref _%self206650219901%_ '7 '#f 'new)))
          (_%method219915219920%_
           _%object219914219919%_
           _%size-hint219905%_)))))
  (define __SymbolicTable-new__0
    (lambda (_%self206650219925%_)
      (let ((_%size-hint219927%_ '#f))
        (__SymbolicTable-new__% _%self206650219925%_ _%size-hint219927%_))))
  (define __SymbolicTable-new
    (lambda (_g223260_ #!optional (_g223261_ '#!missing-argument))
      (cond ((##eq? _g223261_ '#!missing-argument)
             (__SymbolicTable-new__0 _g223260_))
            (else (__SymbolicTable-new__% _g223260_ _g223261_)))))
  (define ::SymbolicTable-new__%
    (lambda (_%self206651219842%_ _%size-hint219843%_)
      (let* ((_%self206651219852%_
              (let ((_g223154_ _%self206651219842%_))
                (if (##structure-direct-instance-of?
                     _g223154_
                     'SymbolicTable::t)
                    _g223154_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g223154_)))))
             (_%size-hint219864%_
              (let ((_%val219856%_ _%size-hint219843%_))
                (if (or (not _%val219856%_) (fixnum? _%val219856%_))
                    _%val219856%_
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
                         _%val219856%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object219873219878%_
               (##unchecked-structure-ref _%self206651219852%_ '1 '#f 'new))
              (_%method219874219879%_
               (##unchecked-structure-ref _%self206651219852%_ '7 '#f 'new)))
          (_%method219874219879%_
           _%object219873219878%_
           _%size-hint219864%_)))))
  (define ::SymbolicTable-new__0
    (lambda (_%self206651219884%_)
      (let ((_%size-hint219886%_ '#f))
        (::SymbolicTable-new__% _%self206651219884%_ _%size-hint219886%_))))
  (define ::SymbolicTable-new
    (lambda (_g223262_ #!optional (_g223263_ '#!missing-argument))
      (cond ((##eq? _g223263_ '#!missing-argument)
             (::SymbolicTable-new__0 _g223262_))
            (else (::SymbolicTable-new__% _g223262_ _g223263_)))))
  (define __SymbolicTable-ref
    (lambda (_%self206655219807%_ _%key219808%_ _%default219809%_)
      (let* ((_%self206655219817%_ _%self206655219807%_)
             (_%key219821%_ _%key219808%_)
             (_%default219824%_ _%default219809%_))
        (declare (not safe))
        (let ((_%object219833219838%_
               (##unchecked-structure-ref _%self206655219817%_ '1 '#f 'ref))
              (_%method219834219839%_
               (##unchecked-structure-ref _%self206655219817%_ '8 '#f 'ref)))
          (_%method219834219839%_
           _%object219833219838%_
           _%key219821%_
           _%default219824%_)))))
  (define ::SymbolicTable-ref
    (lambda (_%self206656219770%_ _%key219771%_ _%default219772%_)
      (let* ((_%self206656219780%_
              (let ((_g223155_ _%self206656219770%_))
                (if (##structure-direct-instance-of?
                     _g223155_
                     'SymbolicTable::t)
                    _g223155_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g223155_)))))
             (_%key219787%_
              (let ((_%val219784%_ _%key219771%_))
                (if (let () (##fast-call symbolic? _%val219784%_))
                    _%val219784%_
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
                         _%val219784%_))
                      '#!void))))
             (_%default219790%_ _%default219772%_))
        (declare (not safe))
        (let ((_%object219799219804%_
               (##unchecked-structure-ref _%self206656219780%_ '1 '#f 'ref))
              (_%method219800219805%_
               (##unchecked-structure-ref _%self206656219780%_ '8 '#f 'ref)))
          (_%method219800219805%_
           _%object219799219804%_
           _%key219787%_
           _%default219790%_)))))
  (define __SymbolicTable-set!
    (lambda (_%self206660219736%_ _%key219737%_ _%value219738%_)
      (let* ((_%self206660219746%_ _%self206660219736%_)
             (_%key219750%_ _%key219737%_)
             (_%value219753%_ _%value219738%_))
        (declare (not safe))
        (let ((_%object219762219767%_
               (##unchecked-structure-ref _%self206660219746%_ '1 '#f 'set!))
              (_%method219763219768%_
               (##unchecked-structure-ref _%self206660219746%_ '9 '#f 'set!)))
          (_%method219763219768%_
           _%object219762219767%_
           _%key219750%_
           _%value219753%_)))))
  (define ::SymbolicTable-set!
    (lambda (_%self206661219698%_ _%key219699%_ _%value219700%_)
      (let* ((_%self206661219709%_
              (let ((_g223156_ _%self206661219698%_))
                (if (##structure-direct-instance-of?
                     _g223156_
                     'SymbolicTable::t)
                    _g223156_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g223156_)))))
             (_%key219716%_
              (let ((_%val219713%_ _%key219699%_))
                (if (let () (##fast-call symbolic? _%val219713%_))
                    _%val219713%_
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
                         _%val219713%_))
                      '#!void))))
             (_%value219719%_ _%value219700%_))
        (declare (not safe))
        (let ((_%object219728219733%_
               (##unchecked-structure-ref _%self206661219709%_ '1 '#f 'set!))
              (_%method219729219734%_
               (##unchecked-structure-ref _%self206661219709%_ '9 '#f 'set!)))
          (_%method219729219734%_
           _%object219728219733%_
           _%key219716%_
           _%value219719%_)))))
  (define __SymbolicTable-update!
    (lambda (_%self206665219660%_
             _%key219661%_
             _%proc219662%_
             _%default219663%_)
      (let* ((_%self206665219671%_ _%self206665219660%_)
             (_%key219675%_ _%key219661%_)
             (_%proc219678%_ _%proc219662%_)
             (_%default219681%_ _%default219663%_))
        (declare (not safe))
        (let ((_%object219690219695%_
               (##unchecked-structure-ref
                _%self206665219671%_
                '1
                '#f
                'update!))
              (_%method219691219696%_
               (##unchecked-structure-ref
                _%self206665219671%_
                '10
                '#f
                'update!)))
          (_%method219691219696%_
           _%object219690219695%_
           _%key219675%_
           _%proc219678%_
           _%default219681%_)))))
  (define ::SymbolicTable-update!
    (lambda (_%self206666219613%_
             _%key219614%_
             _%proc219616%_
             _%default219618%_)
      (let* ((_%self206666219627%_
              (let ((_g223157_ _%self206666219613%_))
                (if (##structure-direct-instance-of?
                     _g223157_
                     'SymbolicTable::t)
                    _g223157_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g223157_)))))
             (_%key219634%_
              (let ((_%val219631%_ _%key219614%_))
                (if (let () (##fast-call symbolic? _%val219631%_))
                    _%val219631%_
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
                         _%val219631%_))
                      '#!void))))
             (_%proc219640%_
              (let ((_%val219637%_ _%proc219616%_))
                (if (procedure? _%val219637%_)
                    _%val219637%_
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
                         _%val219637%_))
                      '#!void))))
             (_%default219643%_ _%default219618%_))
        (declare (not safe))
        (let ((_%object219652219657%_
               (##unchecked-structure-ref
                _%self206666219627%_
                '1
                '#f
                'update!))
              (_%method219653219658%_
               (##unchecked-structure-ref
                _%self206666219627%_
                '10
                '#f
                'update!)))
          (_%method219653219658%_
           _%object219652219657%_
           _%key219634%_
           _%proc219640%_
           _%default219643%_)))))
  (let* ((_%check219609%_
          (lambda (_%x219603%_)
            (let ((_%val219606%_ _%x219603%_))
              (if (let () (##fast-call symbolic? _%val219606%_))
                  _%val219606%_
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
                       _%val219606%_))
                    '#!void)))))
         (__tmp223264 (lambda (_%_219611%_) _%check219609%_)))
    (##fast-call
     bind-method!__0
     SymbolicTable::t
     '|[:0:]#Table::check-argument-0|
     __tmp223264))
  (let* ((_%check219597%_ identity)
         (__tmp223265 (lambda (_%_219600%_) _%check219597%_)))
    (##fast-call
     bind-method!__0
     SymbolicTable::t
     '|[:0:]#Table::check-argument-1|
     __tmp223265))
  (define Locker::t
    (let ((__tmp223266 (cons interface-instance::t '())))
      (##fast-call
       make-class-type
       'Locker::t
       'Locker
       __tmp223266
       '(read-lock! read-unlock! write-lock! write-unlock!)
       '((final: . #t) (struct: . #t))
       '#f)))
  (define Locker::interface
    (let ((__obj223158 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj223158
         Locker::t
         '((Locker::read-lock!)
           (Locker::read-unlock!)
           (Locker::write-lock!)
           (Locker::write-unlock!))))
      __obj223158))
  (let ()
    (##fast-call
     class-type-properties-put!
     Locker::t
     'interface-descriptor:
     Locker::interface))
  (define make-Locker
    (lambda (_%obj219589%_)
      (let ((_g223159_ _%obj219589%_))
        (if (##structure-direct-instance-of? _g223159_ 'Locker::t)
            _g223159_
            (let () (##fast-call cast-adapt Locker::interface _g223159_))))))
  (define try-Locker
    (lambda (_%obj219581%_)
      (let () (##fast-call try-cast Locker::interface _%obj219581%_))))
  (define Locker?
    (lambda (_%obj219579%_)
      (let ((__tmp223267 (##type-id Locker::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj219579%_ __tmp223267))))
  (define is-Locker?
    (lambda (_%obj219576%_)
      (if (let () (##fast-call satisfies? Locker::interface _%obj219576%_))
          '#t
          '#f)))
  (define __Locker-read-lock!
    (lambda (_%self206674219550%_)
      (let ((_%self206674219558%_ _%self206674219550%_))
        (declare (not safe))
        (let ((_%object219568219573%_
               (##unchecked-structure-ref
                _%self206674219558%_
                '1
                '#f
                'read-lock!))
              (_%method219569219574%_
               (##unchecked-structure-ref
                _%self206674219558%_
                '2
                '#f
                'read-lock!)))
          (_%method219569219574%_ _%object219568219573%_)))))
  (define ::Locker-read-lock!
    (lambda (_%self206675219524%_)
      (let ((_%self206675219532%_
             (let ((_g223161_ _%self206675219524%_))
               (if (##structure-direct-instance-of? _g223161_ 'Locker::t)
                   _g223161_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g223161_))))))
        (declare (not safe))
        (let ((_%object219542219547%_
               (##unchecked-structure-ref
                _%self206675219532%_
                '1
                '#f
                'read-lock!))
              (_%method219543219548%_
               (##unchecked-structure-ref
                _%self206675219532%_
                '2
                '#f
                'read-lock!)))
          (_%method219543219548%_ _%object219542219547%_)))))
  (define __Locker-read-unlock!
    (lambda (_%self206679219498%_)
      (let ((_%self206679219506%_ _%self206679219498%_))
        (declare (not safe))
        (let ((_%object219516219521%_
               (##unchecked-structure-ref
                _%self206679219506%_
                '1
                '#f
                'read-unlock!))
              (_%method219517219522%_
               (##unchecked-structure-ref
                _%self206679219506%_
                '3
                '#f
                'read-unlock!)))
          (_%method219517219522%_ _%object219516219521%_)))))
  (define ::Locker-read-unlock!
    (lambda (_%self206680219472%_)
      (let ((_%self206680219480%_
             (let ((_g223162_ _%self206680219472%_))
               (if (##structure-direct-instance-of? _g223162_ 'Locker::t)
                   _g223162_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g223162_))))))
        (declare (not safe))
        (let ((_%object219490219495%_
               (##unchecked-structure-ref
                _%self206680219480%_
                '1
                '#f
                'read-unlock!))
              (_%method219491219496%_
               (##unchecked-structure-ref
                _%self206680219480%_
                '3
                '#f
                'read-unlock!)))
          (_%method219491219496%_ _%object219490219495%_)))))
  (define __Locker-write-lock!
    (lambda (_%self206684219446%_)
      (let ((_%self206684219454%_ _%self206684219446%_))
        (declare (not safe))
        (let ((_%object219464219469%_
               (##unchecked-structure-ref
                _%self206684219454%_
                '1
                '#f
                'write-lock!))
              (_%method219465219470%_
               (##unchecked-structure-ref
                _%self206684219454%_
                '4
                '#f
                'write-lock!)))
          (_%method219465219470%_ _%object219464219469%_)))))
  (define ::Locker-write-lock!
    (lambda (_%self206685219420%_)
      (let ((_%self206685219428%_
             (let ((_g223163_ _%self206685219420%_))
               (if (##structure-direct-instance-of? _g223163_ 'Locker::t)
                   _g223163_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g223163_))))))
        (declare (not safe))
        (let ((_%object219438219443%_
               (##unchecked-structure-ref
                _%self206685219428%_
                '1
                '#f
                'write-lock!))
              (_%method219439219444%_
               (##unchecked-structure-ref
                _%self206685219428%_
                '4
                '#f
                'write-lock!)))
          (_%method219439219444%_ _%object219438219443%_)))))
  (define __Locker-write-unlock!
    (lambda (_%self206689219394%_)
      (let ((_%self206689219402%_ _%self206689219394%_))
        (declare (not safe))
        (let ((_%object219412219417%_
               (##unchecked-structure-ref
                _%self206689219402%_
                '1
                '#f
                'write-unlock!))
              (_%method219413219418%_
               (##unchecked-structure-ref
                _%self206689219402%_
                '5
                '#f
                'write-unlock!)))
          (_%method219413219418%_ _%object219412219417%_)))))
  (define ::Locker-write-unlock!
    (lambda (_%self206690219368%_)
      (let ((_%self206690219376%_
             (let ((_g223164_ _%self206690219368%_))
               (if (##structure-direct-instance-of? _g223164_ 'Locker::t)
                   _g223164_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g223164_))))))
        (declare (not safe))
        (let ((_%object219386219391%_
               (##unchecked-structure-ref
                _%self206690219376%_
                '1
                '#f
                'write-unlock!))
              (_%method219387219392%_
               (##unchecked-structure-ref
                _%self206690219376%_
                '5
                '#f
                'write-unlock!)))
          (_%method219387219392%_ _%object219386219391%_)))))
  (let* ((_%klass219337%_ __table::t)
         (_%id219340%_ 'Table::template::ref)
         (_%proc219343%_ raw-table-ref)
         (_%rebind?219346%_ '#f)
         (_%id219353%_ (let ((_%val219350%_ _%id219340%_)) _%val219350%_))
         (_%proc219364%_ (let ((_%val219361%_ _%proc219343%_)) _%val219361%_)))
    (##fast-call
     __bind-method!__%
     _%klass219337%_
     _%id219353%_
     _%proc219364%_
     _%rebind?219346%_))
  (let* ((_%klass219306%_ __table::t)
         (_%id219309%_ 'Table::template::set!)
         (_%proc219312%_ raw-table-set!)
         (_%rebind?219315%_ '#f)
         (_%id219322%_ (let ((_%val219319%_ _%id219309%_)) _%val219319%_))
         (_%proc219333%_ (let ((_%val219330%_ _%proc219312%_)) _%val219330%_)))
    (##fast-call
     __bind-method!__%
     _%klass219306%_
     _%id219322%_
     _%proc219333%_
     _%rebind?219315%_))
  (let* ((_%klass219275%_ __table::t)
         (_%id219278%_ 'Table::template::update!)
         (_%proc219281%_ raw-table-update!)
         (_%rebind?219284%_ '#f)
         (_%id219291%_ (let ((_%val219288%_ _%id219278%_)) _%val219288%_))
         (_%proc219302%_ (let ((_%val219299%_ _%proc219281%_)) _%val219299%_)))
    (##fast-call
     __bind-method!__%
     _%klass219275%_
     _%id219291%_
     _%proc219302%_
     _%rebind?219284%_))
  (let* ((_%klass219244%_ __table::t)
         (_%id219247%_ 'Table::template::delete!)
         (_%proc219250%_ raw-table-delete!)
         (_%rebind?219253%_ '#f)
         (_%id219260%_ (let ((_%val219257%_ _%id219247%_)) _%val219257%_))
         (_%proc219271%_ (let ((_%val219268%_ _%proc219250%_)) _%val219268%_)))
    (##fast-call
     __bind-method!__%
     _%klass219244%_
     _%id219260%_
     _%proc219271%_
     _%rebind?219253%_))
  (let* ((_%klass219213%_ __table::t)
         (_%id219216%_ 'Table::template::for-each)
         (_%proc219219%_ raw-table-for-each)
         (_%rebind?219222%_ '#f)
         (_%id219229%_ (let ((_%val219226%_ _%id219216%_)) _%val219226%_))
         (_%proc219240%_ (let ((_%val219237%_ _%proc219219%_)) _%val219237%_)))
    (##fast-call
     __bind-method!__%
     _%klass219213%_
     _%id219229%_
     _%proc219240%_
     _%rebind?219222%_))
  (let* ((_%klass219182%_ __table::t)
         (_%id219185%_ 'Table::template::length)
         (_%proc219188%_ &raw-table-count)
         (_%rebind?219191%_ '#f)
         (_%id219198%_ (let ((_%val219195%_ _%id219185%_)) _%val219195%_))
         (_%proc219209%_ (let ((_%val219206%_ _%proc219188%_)) _%val219206%_)))
    (##fast-call
     __bind-method!__%
     _%klass219182%_
     _%id219198%_
     _%proc219209%_
     _%rebind?219191%_))
  (let* ((_%klass219151%_ __table::t)
         (_%id219154%_ 'Table::template::copy)
         (_%proc219157%_ raw-table-copy)
         (_%rebind?219160%_ '#f)
         (_%id219167%_ (let ((_%val219164%_ _%id219154%_)) _%val219164%_))
         (_%proc219178%_ (let ((_%val219175%_ _%proc219157%_)) _%val219175%_)))
    (##fast-call
     __bind-method!__%
     _%klass219151%_
     _%id219167%_
     _%proc219178%_
     _%rebind?219160%_))
  (let* ((_%klass219120%_ __table::t)
         (_%id219123%_ 'Table::template::new)
         (_%proc219126%_ raw-table-new)
         (_%rebind?219129%_ '#f)
         (_%id219136%_ (let ((_%val219133%_ _%id219123%_)) _%val219133%_))
         (_%proc219147%_ (let ((_%val219144%_ _%proc219126%_)) _%val219144%_)))
    (##fast-call
     __bind-method!__%
     _%klass219120%_
     _%id219136%_
     _%proc219147%_
     _%rebind?219129%_))
  (let* ((_%klass219089%_ __table::t)
         (_%id219092%_ 'Table::template::clear!)
         (_%proc219095%_ raw-table-clear!)
         (_%rebind?219098%_ '#f)
         (_%id219105%_ (let ((_%val219102%_ _%id219092%_)) _%val219102%_))
         (_%proc219116%_ (let ((_%val219113%_ _%proc219095%_)) _%val219113%_)))
    (##fast-call
     __bind-method!__%
     _%klass219089%_
     _%id219105%_
     _%proc219116%_
     _%rebind?219098%_))
  (let* ((_%klass219058%_ __gc-table::t)
         (_%id219061%_ 'Table::template::ref)
         (_%proc219064%_ gc-table-ref)
         (_%rebind?219067%_ '#f)
         (_%id219074%_ (let ((_%val219071%_ _%id219061%_)) _%val219071%_))
         (_%proc219085%_ (let ((_%val219082%_ _%proc219064%_)) _%val219082%_)))
    (##fast-call
     __bind-method!__%
     _%klass219058%_
     _%id219074%_
     _%proc219085%_
     _%rebind?219067%_))
  (let* ((_%klass219027%_ __gc-table::t)
         (_%id219030%_ 'Table::template::set!)
         (_%proc219033%_ gc-table-set!)
         (_%rebind?219036%_ '#f)
         (_%id219043%_ (let ((_%val219040%_ _%id219030%_)) _%val219040%_))
         (_%proc219054%_ (let ((_%val219051%_ _%proc219033%_)) _%val219051%_)))
    (##fast-call
     __bind-method!__%
     _%klass219027%_
     _%id219043%_
     _%proc219054%_
     _%rebind?219036%_))
  (let* ((_%klass218996%_ __gc-table::t)
         (_%id218999%_ 'Table::template::update!)
         (_%proc219002%_ gc-table-update!)
         (_%rebind?219005%_ '#f)
         (_%id219012%_ (let ((_%val219009%_ _%id218999%_)) _%val219009%_))
         (_%proc219023%_ (let ((_%val219020%_ _%proc219002%_)) _%val219020%_)))
    (##fast-call
     __bind-method!__%
     _%klass218996%_
     _%id219012%_
     _%proc219023%_
     _%rebind?219005%_))
  (let* ((_%klass218965%_ __gc-table::t)
         (_%id218968%_ 'Table::template::delete!)
         (_%proc218971%_ gc-table-delete!)
         (_%rebind?218974%_ '#f)
         (_%id218981%_ (let ((_%val218978%_ _%id218968%_)) _%val218978%_))
         (_%proc218992%_ (let ((_%val218989%_ _%proc218971%_)) _%val218989%_)))
    (##fast-call
     __bind-method!__%
     _%klass218965%_
     _%id218981%_
     _%proc218992%_
     _%rebind?218974%_))
  (let* ((_%klass218934%_ __gc-table::t)
         (_%id218937%_ 'Table::template::for-each)
         (_%proc218940%_ gc-table-for-each)
         (_%rebind?218943%_ '#f)
         (_%id218950%_ (let ((_%val218947%_ _%id218937%_)) _%val218947%_))
         (_%proc218961%_ (let ((_%val218958%_ _%proc218940%_)) _%val218958%_)))
    (##fast-call
     __bind-method!__%
     _%klass218934%_
     _%id218950%_
     _%proc218961%_
     _%rebind?218943%_))
  (let* ((_%klass218903%_ __gc-table::t)
         (_%id218906%_ 'Table::template::length)
         (_%proc218909%_ gc-table-length)
         (_%rebind?218912%_ '#f)
         (_%id218919%_ (let ((_%val218916%_ _%id218906%_)) _%val218916%_))
         (_%proc218930%_ (let ((_%val218927%_ _%proc218909%_)) _%val218927%_)))
    (##fast-call
     __bind-method!__%
     _%klass218903%_
     _%id218919%_
     _%proc218930%_
     _%rebind?218912%_))
  (let* ((_%klass218872%_ __gc-table::t)
         (_%id218875%_ 'Table::template::copy)
         (_%proc218878%_ gc-table-copy)
         (_%rebind?218881%_ '#f)
         (_%id218888%_ (let ((_%val218885%_ _%id218875%_)) _%val218885%_))
         (_%proc218899%_ (let ((_%val218896%_ _%proc218878%_)) _%val218896%_)))
    (##fast-call
     __bind-method!__%
     _%klass218872%_
     _%id218888%_
     _%proc218899%_
     _%rebind?218881%_))
  (let* ((_%klass218841%_ __gc-table::t)
         (_%id218844%_ 'Table::template::new)
         (_%proc218847%_ gc-table-new)
         (_%rebind?218850%_ '#f)
         (_%id218857%_ (let ((_%val218854%_ _%id218844%_)) _%val218854%_))
         (_%proc218868%_ (let ((_%val218865%_ _%proc218847%_)) _%val218865%_)))
    (##fast-call
     __bind-method!__%
     _%klass218841%_
     _%id218857%_
     _%proc218868%_
     _%rebind?218850%_))
  (let* ((_%klass218810%_ __gc-table::t)
         (_%id218813%_ 'Table::template::clear!)
         (_%proc218816%_ gc-table-clear!)
         (_%rebind?218819%_ '#f)
         (_%id218826%_ (let ((_%val218823%_ _%id218813%_)) _%val218823%_))
         (_%proc218837%_ (let ((_%val218834%_ _%proc218816%_)) _%val218834%_)))
    (##fast-call
     __bind-method!__%
     _%klass218810%_
     _%id218826%_
     _%proc218837%_
     _%rebind?218819%_))
  (define gambit-table-update!
    (lambda (_%table218803%_ _%key218804%_ _%update218805%_ _%default218806%_)
      (let ((_%result218808%_
             (table-ref _%table218803%_ _%key218804%_ _%default218806%_)))
        (table-set!
         _%table218803%_
         _%key218804%_
         (_%update218805%_ _%result218808%_)))))
  (define gambit-table-for-each
    (lambda (_%table218800%_ _%proc218801%_)
      (table-for-each _%proc218801%_ _%table218800%_)))
  (define gambit-table-clear!
    (lambda (_%table218798%_)
      (##unchecked-structure-set! _%table218798%_ '0 '5 '#f '#f)))
  (let* ((_%klass218767%_ (macro-type-table))
         (_%id218770%_ 'Table::template::ref)
         (_%proc218773%_ table-ref)
         (_%rebind?218776%_ '#f)
         (_%id218783%_ (let ((_%val218780%_ _%id218770%_)) _%val218780%_))
         (_%proc218794%_ (let ((_%val218791%_ _%proc218773%_)) _%val218791%_)))
    (##fast-call
     __bind-method!__%
     _%klass218767%_
     _%id218783%_
     _%proc218794%_
     _%rebind?218776%_))
  (let* ((_%klass218736%_ (macro-type-table))
         (_%id218739%_ 'Table::template::set!)
         (_%proc218742%_ table-set!)
         (_%rebind?218745%_ '#f)
         (_%id218752%_ (let ((_%val218749%_ _%id218739%_)) _%val218749%_))
         (_%proc218763%_ (let ((_%val218760%_ _%proc218742%_)) _%val218760%_)))
    (##fast-call
     __bind-method!__%
     _%klass218736%_
     _%id218752%_
     _%proc218763%_
     _%rebind?218745%_))
  (let* ((_%klass218705%_ (macro-type-table))
         (_%id218708%_ 'Table::template::update!)
         (_%proc218711%_ gambit-table-update!)
         (_%rebind?218714%_ '#f)
         (_%id218721%_ (let ((_%val218718%_ _%id218708%_)) _%val218718%_))
         (_%proc218732%_ (let ((_%val218729%_ _%proc218711%_)) _%val218729%_)))
    (##fast-call
     __bind-method!__%
     _%klass218705%_
     _%id218721%_
     _%proc218732%_
     _%rebind?218714%_))
  (let* ((_%klass218674%_ (macro-type-table))
         (_%id218677%_ 'Table::template::delete!)
         (_%proc218680%_ table-set!)
         (_%rebind?218683%_ '#f)
         (_%id218690%_ (let ((_%val218687%_ _%id218677%_)) _%val218687%_))
         (_%proc218701%_ (let ((_%val218698%_ _%proc218680%_)) _%val218698%_)))
    (##fast-call
     __bind-method!__%
     _%klass218674%_
     _%id218690%_
     _%proc218701%_
     _%rebind?218683%_))
  (let* ((_%klass218643%_ (macro-type-table))
         (_%id218646%_ 'Table::template::for-each)
         (_%proc218649%_ gambit-table-for-each)
         (_%rebind?218652%_ '#f)
         (_%id218659%_ (let ((_%val218656%_ _%id218646%_)) _%val218656%_))
         (_%proc218670%_ (let ((_%val218667%_ _%proc218649%_)) _%val218667%_)))
    (##fast-call
     __bind-method!__%
     _%klass218643%_
     _%id218659%_
     _%proc218670%_
     _%rebind?218652%_))
  (let* ((_%klass218612%_ (macro-type-table))
         (_%id218615%_ 'Table::template::length)
         (_%proc218618%_ table-length)
         (_%rebind?218621%_ '#f)
         (_%id218628%_ (let ((_%val218625%_ _%id218615%_)) _%val218625%_))
         (_%proc218639%_ (let ((_%val218636%_ _%proc218618%_)) _%val218636%_)))
    (##fast-call
     __bind-method!__%
     _%klass218612%_
     _%id218628%_
     _%proc218639%_
     _%rebind?218621%_))
  (let* ((_%klass218581%_ (macro-type-table))
         (_%id218584%_ 'Table::template::copy)
         (_%proc218587%_ table-copy)
         (_%rebind?218590%_ '#f)
         (_%id218597%_ (let ((_%val218594%_ _%id218584%_)) _%val218594%_))
         (_%proc218608%_ (let ((_%val218605%_ _%proc218587%_)) _%val218605%_)))
    (##fast-call
     __bind-method!__%
     _%klass218581%_
     _%id218597%_
     _%proc218608%_
     _%rebind?218590%_))
  (let* ((_%klass218550%_ (macro-type-table))
         (_%id218553%_ 'Table::template::new)
         (_%proc218556%_ table-new)
         (_%rebind?218559%_ '#f)
         (_%id218566%_ (let ((_%val218563%_ _%id218553%_)) _%val218563%_))
         (_%proc218577%_ (let ((_%val218574%_ _%proc218556%_)) _%val218574%_)))
    (##fast-call
     __bind-method!__%
     _%klass218550%_
     _%id218566%_
     _%proc218577%_
     _%rebind?218559%_))
  (let* ((_%klass218519%_ (macro-type-table))
         (_%id218522%_ 'Table::template::clear!)
         (_%proc218525%_ gambit-table-clear!)
         (_%rebind?218528%_ '#f)
         (_%id218535%_ (let ((_%val218532%_ _%id218522%_)) _%val218532%_))
         (_%proc218546%_ (let ((_%val218543%_ _%proc218525%_)) _%val218543%_)))
    (##fast-call
     __bind-method!__%
     _%klass218519%_
     _%id218535%_
     _%proc218546%_
     _%rebind?218528%_))
  (define hash-table::t
    (let* ((_%slots218484%_ '(table count free hash test seed lock))
           (_%slot-vector218486%_ (list->vector (cons '#f _%slots218484%_)))
           (_%slot-table218510%_
            (let ((_%slot-table218488%_
                   (let () (##fast-call make-symbolic-table__% '#f '0))))
              (for-each
               (lambda (_%slot218490%_ _%field218491%_)
                 (let ()
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table218488%_
                    _%slot218490%_
                    _%field218491%_))
                 (let ((__tmp223268
                        (let* ((_%sym218493%_ _%slot218490%_)
                               (_%sym218500%_
                                (let ((_%val218497%_ _%sym218493%_))
                                  (if (symbol? _%val218497%_)
                                      _%val218497%_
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
                                           _%val218497%_))
                                        '#!void)))))
                          (##fast-call __symbol->keyword _%sym218500%_))))
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table218488%_
                    __tmp223268
                    _%field218491%_)))
               _%slots218484%_
               (##iota (length _%slots218484%_) '1))
              _%slot-table218488%_))
           (_%flags218512%_
            (##fxior type-flag-extensible
                     type-flag-concrete
                     type-flag-id
                     class-type-flag-struct))
           (_%fields218514%_ '#())
           (_%properties218516%_
            (cons (cons 'direct-slots: _%slots218484%_) '((struct: . #t)))))
      (##structure
       class::t
       'hash-table::t
       'hash-table
       _%flags218512%_
       __table::t
       _%fields218514%_
       (cons object::t (cons t::t '()))
       _%slot-vector218486%_
       _%slot-table218510%_
       _%properties218516%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define gc-hash-table::t
    (let* ((_%slots218449%_ '(gcht immediate))
           (_%slot-vector218451%_ (list->vector (cons '#f _%slots218449%_)))
           (_%slot-table218475%_
            (let ((_%slot-table218453%_
                   (let () (##fast-call make-symbolic-table__% '#f '0))))
              (for-each
               (lambda (_%slot218455%_ _%field218456%_)
                 (let ()
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table218453%_
                    _%slot218455%_
                    _%field218456%_))
                 (let ((__tmp223269
                        (let* ((_%sym218458%_ _%slot218455%_)
                               (_%sym218465%_
                                (let ((_%val218462%_ _%sym218458%_))
                                  (if (symbol? _%val218462%_)
                                      _%val218462%_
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
                                           _%val218462%_))
                                        '#!void)))))
                          (##fast-call __symbol->keyword _%sym218465%_))))
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table218453%_
                    __tmp223269
                    _%field218456%_)))
               _%slots218449%_
               (##iota (length _%slots218449%_) '1))
              _%slot-table218453%_))
           (_%flags218477%_
            (##fxior type-flag-extensible
                     type-flag-concrete
                     type-flag-id
                     class-type-flag-struct))
           (_%fields218479%_ '#())
           (_%properties218481%_
            (cons (cons 'direct-slots: _%slots218449%_) '((struct: . #t)))))
      (##structure
       class::t
       'gc-hash-table::t
       'gc-hash-table
       _%flags218477%_
       __gc-table::t
       _%fields218479%_
       (cons object::t (cons t::t '()))
       _%slot-vector218451%_
       _%slot-table218475%_
       _%properties218481%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define locked-hash-table::t
    (let ((__tmp223271 (list))
          (__tmp223270
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'locked-hash-table::t
       'locked-hash-table
       __tmp223271
       '(table lock)
       __tmp223270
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
    (lambda (_%table218447%_)
      (##structure-instance-of? _%table218447%_ 'Table::template::t)))
  (define __make-locked-hash-table
    (lambda (_%table218392%_ _%lock218393%_)
      (let* ((_%table218402%_ _%table218392%_) (_%lock218407%_ _%lock218393%_))
        (##structure locked-hash-table::t _%table218402%_ _%lock218407%_))))
  (define make-locked-hash-table
    (lambda (_%table218339%_ _%lock218340%_)
      (if (##structure-instance-of? _%table218339%_ 'Table::template::t)
          (let ((_%lock218350%_
                 (let ((_g223166_ _%lock218340%_))
                   (if (##structure-direct-instance-of? _g223166_ 'Locker::t)
                       _g223166_
                       (let ()
                         (##fast-call
                          cast-adapt
                          Locker::interface
                          _g223166_))))))
            (__make-locked-hash-table _%table218339%_ _%lock218350%_))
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
               _%table218339%_))
            '#!void))))
  (define @contract-locked-hash-table-table-set!-table-1
    (lambda (_%$obj218331%_ _%table218332%_)
      (let ((_%$obj218334%_ _%$obj218331%_))
        (##structure-instance-of? _%table218332%_ 'Table::template::t))))
  (define __locked-hash-table-table-set!
    (lambda (_%$obj218276%_ _%table218277%_)
      (let* ((_%$obj218286%_ _%$obj218276%_) (_%table218291%_ _%table218277%_))
        (##unchecked-structure-set!
         _%$obj218286%_
         _%table218291%_
         '1
         '#f
         '#f))))
  (define locked-hash-table-table-set!
    (lambda (_%$obj218219%_ _%table218220%_)
      (let ((_%$obj218233%_
             (let ((_%val218230%_ _%$obj218219%_))
               (if (##structure-direct-instance-of?
                    _%val218230%_
                    'locked-hash-table::t)
                   _%val218230%_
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
                        _%val218230%_))
                     '#!void)))))
        (if (##structure-instance-of? _%table218220%_ 'Table::template::t)
            (__locked-hash-table-table-set! _%$obj218233%_ _%table218220%_)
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
                 _%table218220%_))
              '#!void)))))
  (define __locked-hash-table-lock-set!
    (lambda (_%$obj218194%_ _%lock218195%_)
      (let* ((_%$obj218204%_ _%$obj218194%_) (_%lock218209%_ _%lock218195%_))
        (##unchecked-structure-set!
         _%$obj218204%_
         _%lock218209%_
         '2
         '#f
         '#f))))
  (define locked-hash-table-lock-set!
    (lambda (_%$obj218164%_ _%lock218166%_)
      (let* ((_%$obj218179%_
              (let ((_%val218176%_ _%$obj218164%_))
                (if (##structure-direct-instance-of?
                     _%val218176%_
                     'locked-hash-table::t)
                    _%val218176%_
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
                         _%val218176%_))
                      '#!void))))
             (_%lock218184%_
              (let ((_g223167_ _%lock218166%_))
                (if (##structure-direct-instance-of? _g223167_ 'Locker::t)
                    _g223167_
                    (let ()
                      (##fast-call cast-adapt Locker::interface _g223167_))))))
        (__locked-hash-table-lock-set! _%$obj218179%_ _%lock218184%_))))
  (define eq-hash-table::t
    (let ((__tmp223273 (list hash-table::t))
          (__tmp223272 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'eq-hash-table::t
       'eq-hash-table
       __tmp223273
       '()
       __tmp223272
       '#f)))
  (define eq-hash-table?
    (let () (##fast-call __make-class-predicate eq-hash-table::t)))
  (define make-eq-hash-table
    (lambda _%$args218161%_
      (##apply make-instance eq-hash-table::t _%$args218161%_)))
  (define eqv-hash-table::t
    (let ((__tmp223275 (list hash-table::t))
          (__tmp223274 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'eqv-hash-table::t
       'eqv-hash-table
       __tmp223275
       '()
       __tmp223274
       '#f)))
  (define eqv-hash-table?
    (let () (##fast-call __make-class-predicate eqv-hash-table::t)))
  (define make-eqv-hash-table
    (lambda _%$args218158%_
      (##apply make-instance eqv-hash-table::t _%$args218158%_)))
  (define symbol-hash-table::t
    (let ((__tmp223277 (list hash-table::t))
          (__tmp223276 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'symbol-hash-table::t
       'symbol-hash-table
       __tmp223277
       '()
       __tmp223276
       '#f)))
  (define symbol-hash-table?
    (let () (##fast-call __make-class-predicate symbol-hash-table::t)))
  (define make-symbol-hash-table
    (lambda _%$args218155%_
      (##apply make-instance symbol-hash-table::t _%$args218155%_)))
  (define string-hash-table::t
    (let ((__tmp223279 (list hash-table::t))
          (__tmp223278 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'string-hash-table::t
       'string-hash-table
       __tmp223279
       '()
       __tmp223278
       '#f)))
  (define string-hash-table?
    (let () (##fast-call __make-class-predicate string-hash-table::t)))
  (define make-string-hash-table
    (lambda _%$args218152%_
      (##apply make-instance string-hash-table::t _%$args218152%_)))
  (define immediate-hash-table::t
    (let ((__tmp223281 (list hash-table::t))
          (__tmp223280 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'immediate-hash-table::t
       'immediate-hash-table
       __tmp223281
       '()
       __tmp223280
       '#f)))
  (define immediate-hash-table?
    (let () (##fast-call __make-class-predicate immediate-hash-table::t)))
  (define make-immediate-hash-table
    (lambda _%$args218149%_
      (##apply make-instance immediate-hash-table::t _%$args218149%_)))
  (let* ((_%klass218118%_ hash-table::t)
         (_%id218121%_ 'Table::template::ref)
         (_%proc218124%_ raw-table-ref)
         (_%rebind?218127%_ '#f)
         (_%id218134%_ (let ((_%val218131%_ _%id218121%_)) _%val218131%_))
         (_%proc218145%_ (let ((_%val218142%_ _%proc218124%_)) _%val218142%_)))
    (##fast-call
     __bind-method!__%
     _%klass218118%_
     _%id218134%_
     _%proc218145%_
     _%rebind?218127%_))
  (let* ((_%klass218087%_ hash-table::t)
         (_%id218090%_ 'Table::template::set!)
         (_%proc218093%_ raw-table-set!)
         (_%rebind?218096%_ '#f)
         (_%id218103%_ (let ((_%val218100%_ _%id218090%_)) _%val218100%_))
         (_%proc218114%_ (let ((_%val218111%_ _%proc218093%_)) _%val218111%_)))
    (##fast-call
     __bind-method!__%
     _%klass218087%_
     _%id218103%_
     _%proc218114%_
     _%rebind?218096%_))
  (let* ((_%klass218056%_ hash-table::t)
         (_%id218059%_ 'Table::template::update!)
         (_%proc218062%_ raw-table-update!)
         (_%rebind?218065%_ '#f)
         (_%id218072%_ (let ((_%val218069%_ _%id218059%_)) _%val218069%_))
         (_%proc218083%_ (let ((_%val218080%_ _%proc218062%_)) _%val218080%_)))
    (##fast-call
     __bind-method!__%
     _%klass218056%_
     _%id218072%_
     _%proc218083%_
     _%rebind?218065%_))
  (let* ((_%klass218025%_ hash-table::t)
         (_%id218028%_ 'Table::template::delete!)
         (_%proc218031%_ raw-table-delete!)
         (_%rebind?218034%_ '#f)
         (_%id218041%_ (let ((_%val218038%_ _%id218028%_)) _%val218038%_))
         (_%proc218052%_ (let ((_%val218049%_ _%proc218031%_)) _%val218049%_)))
    (##fast-call
     __bind-method!__%
     _%klass218025%_
     _%id218041%_
     _%proc218052%_
     _%rebind?218034%_))
  (let* ((_%klass217994%_ hash-table::t)
         (_%id217997%_ 'Table::template::for-each)
         (_%proc218000%_ raw-table-for-each)
         (_%rebind?218003%_ '#f)
         (_%id218010%_ (let ((_%val218007%_ _%id217997%_)) _%val218007%_))
         (_%proc218021%_ (let ((_%val218018%_ _%proc218000%_)) _%val218018%_)))
    (##fast-call
     __bind-method!__%
     _%klass217994%_
     _%id218010%_
     _%proc218021%_
     _%rebind?218003%_))
  (let* ((_%klass217963%_ hash-table::t)
         (_%id217966%_ 'Table::template::length)
         (_%proc217969%_ &raw-table-count)
         (_%rebind?217972%_ '#f)
         (_%id217979%_ (let ((_%val217976%_ _%id217966%_)) _%val217976%_))
         (_%proc217990%_ (let ((_%val217987%_ _%proc217969%_)) _%val217987%_)))
    (##fast-call
     __bind-method!__%
     _%klass217963%_
     _%id217979%_
     _%proc217990%_
     _%rebind?217972%_))
  (let* ((_%klass217932%_ hash-table::t)
         (_%id217935%_ 'Table::template::copy)
         (_%proc217938%_ raw-table-copy)
         (_%rebind?217941%_ '#f)
         (_%id217948%_ (let ((_%val217945%_ _%id217935%_)) _%val217945%_))
         (_%proc217959%_ (let ((_%val217956%_ _%proc217938%_)) _%val217956%_)))
    (##fast-call
     __bind-method!__%
     _%klass217932%_
     _%id217948%_
     _%proc217959%_
     _%rebind?217941%_))
  (let* ((_%klass217901%_ hash-table::t)
         (_%id217904%_ 'Table::template::new)
         (_%proc217907%_ raw-table-new)
         (_%rebind?217910%_ '#f)
         (_%id217917%_ (let ((_%val217914%_ _%id217904%_)) _%val217914%_))
         (_%proc217928%_ (let ((_%val217925%_ _%proc217907%_)) _%val217925%_)))
    (##fast-call
     __bind-method!__%
     _%klass217901%_
     _%id217917%_
     _%proc217928%_
     _%rebind?217910%_))
  (let* ((_%klass217870%_ hash-table::t)
         (_%id217873%_ 'Table::template::clear!)
         (_%proc217876%_ raw-table-clear!)
         (_%rebind?217879%_ '#f)
         (_%id217886%_ (let ((_%val217883%_ _%id217873%_)) _%val217883%_))
         (_%proc217897%_ (let ((_%val217894%_ _%proc217876%_)) _%val217894%_)))
    (##fast-call
     __bind-method!__%
     _%klass217870%_
     _%id217886%_
     _%proc217897%_
     _%rebind?217879%_))
  (let* ((_%klass217839%_ eq-hash-table::t)
         (_%id217842%_ 'Table::template::ref)
         (_%proc217845%_ eq-table-ref)
         (_%rebind?217848%_ '#f)
         (_%id217855%_ (let ((_%val217852%_ _%id217842%_)) _%val217852%_))
         (_%proc217866%_ (let ((_%val217863%_ _%proc217845%_)) _%val217863%_)))
    (##fast-call
     __bind-method!__%
     _%klass217839%_
     _%id217855%_
     _%proc217866%_
     _%rebind?217848%_))
  (let* ((_%klass217808%_ eq-hash-table::t)
         (_%id217811%_ 'Table::template::set!)
         (_%proc217814%_ eq-table-set!)
         (_%rebind?217817%_ '#f)
         (_%id217824%_ (let ((_%val217821%_ _%id217811%_)) _%val217821%_))
         (_%proc217835%_ (let ((_%val217832%_ _%proc217814%_)) _%val217832%_)))
    (##fast-call
     __bind-method!__%
     _%klass217808%_
     _%id217824%_
     _%proc217835%_
     _%rebind?217817%_))
  (let* ((_%klass217777%_ eq-hash-table::t)
         (_%id217780%_ 'Table::template::update!)
         (_%proc217783%_ eq-table-update!)
         (_%rebind?217786%_ '#f)
         (_%id217793%_ (let ((_%val217790%_ _%id217780%_)) _%val217790%_))
         (_%proc217804%_ (let ((_%val217801%_ _%proc217783%_)) _%val217801%_)))
    (##fast-call
     __bind-method!__%
     _%klass217777%_
     _%id217793%_
     _%proc217804%_
     _%rebind?217786%_))
  (let* ((_%klass217746%_ eq-hash-table::t)
         (_%id217749%_ 'Table::template::delete!)
         (_%proc217752%_ eq-table-delete!)
         (_%rebind?217755%_ '#f)
         (_%id217762%_ (let ((_%val217759%_ _%id217749%_)) _%val217759%_))
         (_%proc217773%_ (let ((_%val217770%_ _%proc217752%_)) _%val217770%_)))
    (##fast-call
     __bind-method!__%
     _%klass217746%_
     _%id217762%_
     _%proc217773%_
     _%rebind?217755%_))
  (let* ((_%klass217715%_ eqv-hash-table::t)
         (_%id217718%_ 'Table::template::ref)
         (_%proc217721%_ eqv-table-ref)
         (_%rebind?217724%_ '#f)
         (_%id217731%_ (let ((_%val217728%_ _%id217718%_)) _%val217728%_))
         (_%proc217742%_ (let ((_%val217739%_ _%proc217721%_)) _%val217739%_)))
    (##fast-call
     __bind-method!__%
     _%klass217715%_
     _%id217731%_
     _%proc217742%_
     _%rebind?217724%_))
  (let* ((_%klass217684%_ eqv-hash-table::t)
         (_%id217687%_ 'Table::template::set!)
         (_%proc217690%_ eqv-table-set!)
         (_%rebind?217693%_ '#f)
         (_%id217700%_ (let ((_%val217697%_ _%id217687%_)) _%val217697%_))
         (_%proc217711%_ (let ((_%val217708%_ _%proc217690%_)) _%val217708%_)))
    (##fast-call
     __bind-method!__%
     _%klass217684%_
     _%id217700%_
     _%proc217711%_
     _%rebind?217693%_))
  (let* ((_%klass217653%_ eqv-hash-table::t)
         (_%id217656%_ 'Table::template::update!)
         (_%proc217659%_ eqv-table-update!)
         (_%rebind?217662%_ '#f)
         (_%id217669%_ (let ((_%val217666%_ _%id217656%_)) _%val217666%_))
         (_%proc217680%_ (let ((_%val217677%_ _%proc217659%_)) _%val217677%_)))
    (##fast-call
     __bind-method!__%
     _%klass217653%_
     _%id217669%_
     _%proc217680%_
     _%rebind?217662%_))
  (let* ((_%klass217622%_ eqv-hash-table::t)
         (_%id217625%_ 'Table::template::delete!)
         (_%proc217628%_ eqv-table-delete!)
         (_%rebind?217631%_ '#f)
         (_%id217638%_ (let ((_%val217635%_ _%id217625%_)) _%val217635%_))
         (_%proc217649%_ (let ((_%val217646%_ _%proc217628%_)) _%val217646%_)))
    (##fast-call
     __bind-method!__%
     _%klass217622%_
     _%id217638%_
     _%proc217649%_
     _%rebind?217631%_))
  (let* ((_%klass217591%_ symbol-hash-table::t)
         (_%id217594%_ 'Table::template::ref)
         (_%proc217597%_ symbolic-table-ref)
         (_%rebind?217600%_ '#f)
         (_%id217607%_ (let ((_%val217604%_ _%id217594%_)) _%val217604%_))
         (_%proc217618%_ (let ((_%val217615%_ _%proc217597%_)) _%val217615%_)))
    (##fast-call
     __bind-method!__%
     _%klass217591%_
     _%id217607%_
     _%proc217618%_
     _%rebind?217600%_))
  (let* ((_%klass217560%_ symbol-hash-table::t)
         (_%id217563%_ 'Table::template::set!)
         (_%proc217566%_ symbolic-table-set!)
         (_%rebind?217569%_ '#f)
         (_%id217576%_ (let ((_%val217573%_ _%id217563%_)) _%val217573%_))
         (_%proc217587%_ (let ((_%val217584%_ _%proc217566%_)) _%val217584%_)))
    (##fast-call
     __bind-method!__%
     _%klass217560%_
     _%id217576%_
     _%proc217587%_
     _%rebind?217569%_))
  (let* ((_%klass217529%_ symbol-hash-table::t)
         (_%id217532%_ 'Table::template::update!)
         (_%proc217535%_ symbolic-table-update!)
         (_%rebind?217538%_ '#f)
         (_%id217545%_ (let ((_%val217542%_ _%id217532%_)) _%val217542%_))
         (_%proc217556%_ (let ((_%val217553%_ _%proc217535%_)) _%val217553%_)))
    (##fast-call
     __bind-method!__%
     _%klass217529%_
     _%id217545%_
     _%proc217556%_
     _%rebind?217538%_))
  (let* ((_%klass217498%_ symbol-hash-table::t)
         (_%id217501%_ 'Table::template::delete!)
         (_%proc217504%_ symbolic-table-delete!)
         (_%rebind?217507%_ '#f)
         (_%id217514%_ (let ((_%val217511%_ _%id217501%_)) _%val217511%_))
         (_%proc217525%_ (let ((_%val217522%_ _%proc217504%_)) _%val217522%_)))
    (##fast-call
     __bind-method!__%
     _%klass217498%_
     _%id217514%_
     _%proc217525%_
     _%rebind?217507%_))
  (let* ((_%klass217467%_ string-hash-table::t)
         (_%id217470%_ 'Table::template::ref)
         (_%proc217473%_ string-table-ref)
         (_%rebind?217476%_ '#f)
         (_%id217483%_ (let ((_%val217480%_ _%id217470%_)) _%val217480%_))
         (_%proc217494%_ (let ((_%val217491%_ _%proc217473%_)) _%val217491%_)))
    (##fast-call
     __bind-method!__%
     _%klass217467%_
     _%id217483%_
     _%proc217494%_
     _%rebind?217476%_))
  (let* ((_%klass217436%_ string-hash-table::t)
         (_%id217439%_ 'Table::template::set!)
         (_%proc217442%_ string-table-set!)
         (_%rebind?217445%_ '#f)
         (_%id217452%_ (let ((_%val217449%_ _%id217439%_)) _%val217449%_))
         (_%proc217463%_ (let ((_%val217460%_ _%proc217442%_)) _%val217460%_)))
    (##fast-call
     __bind-method!__%
     _%klass217436%_
     _%id217452%_
     _%proc217463%_
     _%rebind?217445%_))
  (let* ((_%klass217405%_ string-hash-table::t)
         (_%id217408%_ 'Table::template::update!)
         (_%proc217411%_ string-table-update!)
         (_%rebind?217414%_ '#f)
         (_%id217421%_ (let ((_%val217418%_ _%id217408%_)) _%val217418%_))
         (_%proc217432%_ (let ((_%val217429%_ _%proc217411%_)) _%val217429%_)))
    (##fast-call
     __bind-method!__%
     _%klass217405%_
     _%id217421%_
     _%proc217432%_
     _%rebind?217414%_))
  (let* ((_%klass217374%_ string-hash-table::t)
         (_%id217377%_ 'Table::template::delete!)
         (_%proc217380%_ string-table-delete!)
         (_%rebind?217383%_ '#f)
         (_%id217390%_ (let ((_%val217387%_ _%id217377%_)) _%val217387%_))
         (_%proc217401%_ (let ((_%val217398%_ _%proc217380%_)) _%val217398%_)))
    (##fast-call
     __bind-method!__%
     _%klass217374%_
     _%id217390%_
     _%proc217401%_
     _%rebind?217383%_))
  (let* ((_%klass217343%_ immediate-hash-table::t)
         (_%id217346%_ 'Table::template::ref)
         (_%proc217349%_ immediate-table-ref)
         (_%rebind?217352%_ '#f)
         (_%id217359%_ (let ((_%val217356%_ _%id217346%_)) _%val217356%_))
         (_%proc217370%_ (let ((_%val217367%_ _%proc217349%_)) _%val217367%_)))
    (##fast-call
     __bind-method!__%
     _%klass217343%_
     _%id217359%_
     _%proc217370%_
     _%rebind?217352%_))
  (let* ((_%klass217312%_ immediate-hash-table::t)
         (_%id217315%_ 'Table::template::set!)
         (_%proc217318%_ immediate-table-set!)
         (_%rebind?217321%_ '#f)
         (_%id217328%_ (let ((_%val217325%_ _%id217315%_)) _%val217325%_))
         (_%proc217339%_ (let ((_%val217336%_ _%proc217318%_)) _%val217336%_)))
    (##fast-call
     __bind-method!__%
     _%klass217312%_
     _%id217328%_
     _%proc217339%_
     _%rebind?217321%_))
  (let* ((_%klass217281%_ immediate-hash-table::t)
         (_%id217284%_ 'Table::template::update!)
         (_%proc217287%_ immediate-table-update!)
         (_%rebind?217290%_ '#f)
         (_%id217297%_ (let ((_%val217294%_ _%id217284%_)) _%val217294%_))
         (_%proc217308%_ (let ((_%val217305%_ _%proc217287%_)) _%val217305%_)))
    (##fast-call
     __bind-method!__%
     _%klass217281%_
     _%id217297%_
     _%proc217308%_
     _%rebind?217290%_))
  (let* ((_%klass217250%_ immediate-hash-table::t)
         (_%id217253%_ 'Table::template::delete!)
         (_%proc217256%_ immediate-table-delete!)
         (_%rebind?217259%_ '#f)
         (_%id217266%_ (let ((_%val217263%_ _%id217253%_)) _%val217263%_))
         (_%proc217277%_ (let ((_%val217274%_ _%proc217256%_)) _%val217274%_)))
    (##fast-call
     __bind-method!__%
     _%klass217250%_
     _%id217266%_
     _%proc217277%_
     _%rebind?217259%_))
  (let* ((_%klass217219%_ gc-hash-table::t)
         (_%id217222%_ 'Table::template::ref)
         (_%proc217225%_ gc-table-ref)
         (_%rebind?217228%_ '#f)
         (_%id217235%_ (let ((_%val217232%_ _%id217222%_)) _%val217232%_))
         (_%proc217246%_ (let ((_%val217243%_ _%proc217225%_)) _%val217243%_)))
    (##fast-call
     __bind-method!__%
     _%klass217219%_
     _%id217235%_
     _%proc217246%_
     _%rebind?217228%_))
  (let* ((_%klass217188%_ gc-hash-table::t)
         (_%id217191%_ 'Table::template::set!)
         (_%proc217194%_ gc-table-set!)
         (_%rebind?217197%_ '#f)
         (_%id217204%_ (let ((_%val217201%_ _%id217191%_)) _%val217201%_))
         (_%proc217215%_ (let ((_%val217212%_ _%proc217194%_)) _%val217212%_)))
    (##fast-call
     __bind-method!__%
     _%klass217188%_
     _%id217204%_
     _%proc217215%_
     _%rebind?217197%_))
  (let* ((_%klass217157%_ gc-hash-table::t)
         (_%id217160%_ 'Table::template::update!)
         (_%proc217163%_ gc-table-update!)
         (_%rebind?217166%_ '#f)
         (_%id217173%_ (let ((_%val217170%_ _%id217160%_)) _%val217170%_))
         (_%proc217184%_ (let ((_%val217181%_ _%proc217163%_)) _%val217181%_)))
    (##fast-call
     __bind-method!__%
     _%klass217157%_
     _%id217173%_
     _%proc217184%_
     _%rebind?217166%_))
  (let* ((_%klass217126%_ gc-hash-table::t)
         (_%id217129%_ 'Table::template::delete!)
         (_%proc217132%_ gc-table-delete!)
         (_%rebind?217135%_ '#f)
         (_%id217142%_ (let ((_%val217139%_ _%id217129%_)) _%val217139%_))
         (_%proc217153%_ (let ((_%val217150%_ _%proc217132%_)) _%val217150%_)))
    (##fast-call
     __bind-method!__%
     _%klass217126%_
     _%id217142%_
     _%proc217153%_
     _%rebind?217135%_))
  (let* ((_%klass217095%_ gc-hash-table::t)
         (_%id217098%_ 'Table::template::for-each)
         (_%proc217101%_ gc-table-for-each)
         (_%rebind?217104%_ '#f)
         (_%id217111%_ (let ((_%val217108%_ _%id217098%_)) _%val217108%_))
         (_%proc217122%_ (let ((_%val217119%_ _%proc217101%_)) _%val217119%_)))
    (##fast-call
     __bind-method!__%
     _%klass217095%_
     _%id217111%_
     _%proc217122%_
     _%rebind?217104%_))
  (let* ((_%klass217064%_ gc-hash-table::t)
         (_%id217067%_ 'Table::template::length)
         (_%proc217070%_ gc-table-length)
         (_%rebind?217073%_ '#f)
         (_%id217080%_ (let ((_%val217077%_ _%id217067%_)) _%val217077%_))
         (_%proc217091%_ (let ((_%val217088%_ _%proc217070%_)) _%val217088%_)))
    (##fast-call
     __bind-method!__%
     _%klass217064%_
     _%id217080%_
     _%proc217091%_
     _%rebind?217073%_))
  (let* ((_%klass217033%_ gc-hash-table::t)
         (_%id217036%_ 'Table::template::copy)
         (_%proc217039%_ gc-table-copy)
         (_%rebind?217042%_ '#f)
         (_%id217049%_ (let ((_%val217046%_ _%id217036%_)) _%val217046%_))
         (_%proc217060%_ (let ((_%val217057%_ _%proc217039%_)) _%val217057%_)))
    (##fast-call
     __bind-method!__%
     _%klass217033%_
     _%id217049%_
     _%proc217060%_
     _%rebind?217042%_))
  (let* ((_%klass217002%_ gc-hash-table::t)
         (_%id217005%_ 'Table::template::new)
         (_%proc217008%_ gc-table-new)
         (_%rebind?217011%_ '#f)
         (_%id217018%_ (let ((_%val217015%_ _%id217005%_)) _%val217015%_))
         (_%proc217029%_ (let ((_%val217026%_ _%proc217008%_)) _%val217026%_)))
    (##fast-call
     __bind-method!__%
     _%klass217002%_
     _%id217018%_
     _%proc217029%_
     _%rebind?217011%_))
  (let* ((_%klass216971%_ gc-hash-table::t)
         (_%id216974%_ 'Table::template::clear!)
         (_%proc216977%_ gc-table-clear!)
         (_%rebind?216980%_ '#f)
         (_%id216987%_ (let ((_%val216984%_ _%id216974%_)) _%val216984%_))
         (_%proc216998%_ (let ((_%val216995%_ _%proc216977%_)) _%val216995%_)))
    (##fast-call
     __bind-method!__%
     _%klass216971%_
     _%id216987%_
     _%proc216998%_
     _%rebind?216980%_))
  (define hash-table? Table::instance?)
  (define is-hash-table?
    (lambda (_%obj216966%_)
      (let ((_%$e216968%_
             (##structure-instance-of? _%obj216966%_ 'Table::template::t)))
        (if _%$e216968%_
            _%$e216968%_
            (let ()
              (declare (not safe))
              (is-Table::template? _%obj216966%_))))))
  (define __locked-table-ref
    (lambda (_%self216888%_ _%key216889%_ _%default216890%_)
      (let* ((_%self216900%_ _%self216888%_)
             (_%key216905%_ _%key216889%_)
             (_%default216908%_ _%default216890%_)
             (_%lock216919%_
              (##unchecked-structure-ref _%self216900%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206676216925%_ _%lock216919%_))
             (declare (not safe))
             (let ((_%object216928216933%_
                    (##unchecked-structure-ref
                     _%$%self206676216925%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method216929216934%_
                    (##unchecked-structure-ref
                     _%$%self206676216925%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method216929216934%_ _%object216928216933%_))))
         (lambda ()
           (let* ((_%$%self206168216937%_
                   (##unchecked-structure-ref _%self216900%_ '1 '#f '#f))
                  (_%key216940%_ _%key216905%_)
                  (_%default216943%_ _%default216908%_))
             (declare (not safe))
             (let ((_%object216946216951%_
                    (##unchecked-structure-ref
                     _%$%self206168216937%_
                     '1
                     '#f
                     'ref))
                   (_%method216947216952%_
                    (##unchecked-structure-ref
                     _%$%self206168216937%_
                     '8
                     '#f
                     'ref)))
               (_%method216947216952%_
                _%object216946216951%_
                _%key216940%_
                _%default216943%_))))
         (lambda ()
           (let ((_%$%self206681216955%_ _%lock216919%_))
             (declare (not safe))
             (let ((_%object216958216963%_
                    (##unchecked-structure-ref
                     _%$%self206681216955%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method216959216964%_
                    (##unchecked-structure-ref
                     _%$%self206681216955%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method216959216964%_ _%object216958216963%_))))))))
  (define locked-table-ref
    (lambda (_%self216854%_ _%key216855%_ _%default216856%_)
      (let* ((_%self216866%_ _%self216854%_)
             (_%key216871%_ _%key216855%_)
             (_%default216874%_ _%default216856%_))
        (declare (not safe))
        (__locked-table-ref _%self216866%_ _%key216871%_ _%default216874%_))))
  (define locked-hash-table::Table::template::ref locked-table-ref)
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::ref
     locked-hash-table::Table::template::ref
     '#f))
  (define _%locked-hash-table::Table::template::set!206932%_
    (lambda (_%self216649%_ _%key216650%_ _%value216651%_)
      (let* ((_%self216661%_ _%self216649%_)
             (_%key216666%_ _%key216650%_)
             (_%value216669%_ _%value216651%_)
             (_%lock216680%_
              (##unchecked-structure-ref _%self216661%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206686216687%_ _%lock216680%_))
             (declare (not safe))
             (let ((_%object216690216695%_
                    (##unchecked-structure-ref
                     _%$%self206686216687%_
                     '1
                     '#f
                     'write-lock!))
                   (_%method216691216696%_
                    (##unchecked-structure-ref
                     _%$%self206686216687%_
                     '4
                     '#f
                     'write-lock!)))
               (_%method216691216696%_ _%object216690216695%_))))
         (lambda ()
           (let* ((_%$%self206173216699%_
                   (##unchecked-structure-ref _%self216661%_ '1 '#f '#f))
                  (_%key216702%_ _%key216666%_)
                  (_%value216705%_ _%value216669%_))
             (declare (not safe))
             (let ((_%object216708216713%_
                    (##unchecked-structure-ref
                     _%$%self206173216699%_
                     '1
                     '#f
                     'set!))
                   (_%method216709216714%_
                    (##unchecked-structure-ref
                     _%$%self206173216699%_
                     '9
                     '#f
                     'set!)))
               (_%method216709216714%_
                _%object216708216713%_
                _%key216702%_
                _%value216705%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self206691216717%_ _%lock216680%_))
             (declare (not safe))
             (let ((_%object216720216725%_
                    (##unchecked-structure-ref
                     _%$%self206691216717%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%method216721216726%_
                    (##unchecked-structure-ref
                     _%$%self206691216717%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%method216721216726%_ _%object216720216725%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::set!
     _%locked-hash-table::Table::template::set!206932%_
     '#f))
  (define _%locked-hash-table::Table::template::update!206934%_
    (lambda (_%self216440%_ _%key216441%_ _%update216442%_ _%default216443%_)
      (let* ((_%self216453%_ _%self216440%_)
             (_%key216458%_ _%key216441%_)
             (_%update216461%_ _%update216442%_)
             (_%default216464%_ _%default216443%_)
             (_%lock216475%_
              (##unchecked-structure-ref _%self216453%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206686216482%_ _%lock216475%_))
             (declare (not safe))
             (let ((_%object216485216490%_
                    (##unchecked-structure-ref
                     _%$%self206686216482%_
                     '1
                     '#f
                     'write-lock!))
                   (_%method216486216491%_
                    (##unchecked-structure-ref
                     _%$%self206686216482%_
                     '4
                     '#f
                     'write-lock!)))
               (_%method216486216491%_ _%object216485216490%_))))
         (lambda ()
           (let* ((_%$%self206178216494%_
                   (##unchecked-structure-ref _%self216453%_ '1 '#f '#f))
                  (_%key216497%_ _%key216458%_)
                  (_%proc216500%_ _%update216461%_)
                  (_%default216503%_ _%default216464%_))
             (declare (not safe))
             (let ((_%object216506216511%_
                    (##unchecked-structure-ref
                     _%$%self206178216494%_
                     '1
                     '#f
                     'update!))
                   (_%method216507216512%_
                    (##unchecked-structure-ref
                     _%$%self206178216494%_
                     '10
                     '#f
                     'update!)))
               (_%method216507216512%_
                _%object216506216511%_
                _%key216497%_
                _%proc216500%_
                _%default216503%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self206691216515%_ _%lock216475%_))
             (declare (not safe))
             (let ((_%object216518216523%_
                    (##unchecked-structure-ref
                     _%$%self206691216515%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%method216519216524%_
                    (##unchecked-structure-ref
                     _%$%self206691216515%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%method216519216524%_ _%object216518216523%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::update!
     _%locked-hash-table::Table::template::update!206934%_
     '#f))
  (define _%locked-hash-table::Table::template::delete!206936%_
    (lambda (_%self216245%_ _%key216246%_)
      (let* ((_%self216256%_ _%self216245%_)
             (_%key216261%_ _%key216246%_)
             (_%lock216272%_
              (##unchecked-structure-ref _%self216256%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206686216279%_ _%lock216272%_))
             (declare (not safe))
             (let ((_%object216282216287%_
                    (##unchecked-structure-ref
                     _%$%self206686216279%_
                     '1
                     '#f
                     'write-lock!))
                   (_%method216283216288%_
                    (##unchecked-structure-ref
                     _%$%self206686216279%_
                     '4
                     '#f
                     'write-lock!)))
               (_%method216283216288%_ _%object216282216287%_))))
         (lambda ()
           (let* ((_%$%self206148216291%_
                   (##unchecked-structure-ref _%self216256%_ '1 '#f '#f))
                  (_%key216294%_ _%key216261%_))
             (declare (not safe))
             (let ((_%object216297216302%_
                    (##unchecked-structure-ref
                     _%$%self206148216291%_
                     '1
                     '#f
                     'delete!))
                   (_%method216298216303%_
                    (##unchecked-structure-ref
                     _%$%self206148216291%_
                     '4
                     '#f
                     'delete!)))
               (_%method216298216303%_ _%object216297216302%_ _%key216294%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self206691216306%_ _%lock216272%_))
             (declare (not safe))
             (let ((_%object216309216314%_
                    (##unchecked-structure-ref
                     _%$%self206691216306%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%method216310216315%_
                    (##unchecked-structure-ref
                     _%$%self206691216306%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%method216310216315%_ _%object216309216314%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::delete!
     _%locked-hash-table::Table::template::delete!206936%_
     '#f))
  (define _%locked-hash-table::Table::template::for-each206938%_
    (lambda (_%self216050%_ _%proc216051%_)
      (let* ((_%self216061%_ _%self216050%_)
             (_%proc216066%_ _%proc216051%_)
             (_%lock216077%_
              (##unchecked-structure-ref _%self216061%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206676216084%_ _%lock216077%_))
             (declare (not safe))
             (let ((_%object216087216092%_
                    (##unchecked-structure-ref
                     _%$%self206676216084%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method216088216093%_
                    (##unchecked-structure-ref
                     _%$%self206676216084%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method216088216093%_ _%object216087216092%_))))
         (lambda ()
           (let* ((_%$%self206153216096%_
                   (##unchecked-structure-ref _%self216061%_ '1 '#f '#f))
                  (_%proc216099%_ _%proc216066%_))
             (declare (not safe))
             (let ((_%object216102216107%_
                    (##unchecked-structure-ref
                     _%$%self206153216096%_
                     '1
                     '#f
                     'for-each))
                   (_%method216103216108%_
                    (##unchecked-structure-ref
                     _%$%self206153216096%_
                     '5
                     '#f
                     'for-each)))
               (_%method216103216108%_ _%object216102216107%_ _%proc216099%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self206681216111%_ _%lock216077%_))
             (declare (not safe))
             (let ((_%object216114216119%_
                    (##unchecked-structure-ref
                     _%$%self206681216111%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method216115216120%_
                    (##unchecked-structure-ref
                     _%$%self206681216111%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method216115216120%_ _%object216114216119%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::for-each
     _%locked-hash-table::Table::template::for-each206938%_
     '#f))
  (define _%locked-hash-table::Table::template::length206940%_
    (lambda (_%self215862%_)
      (let* ((_%self215872%_ _%self215862%_)
             (_%lock215885%_
              (##unchecked-structure-ref _%self215872%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206676215892%_ _%lock215885%_))
             (declare (not safe))
             (let ((_%object215895215900%_
                    (##unchecked-structure-ref
                     _%$%self206676215892%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method215896215901%_
                    (##unchecked-structure-ref
                     _%$%self206676215892%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method215896215901%_ _%object215895215900%_))))
         (lambda ()
           (let ((_%$%self206158215904%_
                  (##unchecked-structure-ref _%self215872%_ '1 '#f '#f)))
             (declare (not safe))
             (let ((_%object215907215912%_
                    (##unchecked-structure-ref
                     _%$%self206158215904%_
                     '1
                     '#f
                     'length))
                   (_%method215908215913%_
                    (##unchecked-structure-ref
                     _%$%self206158215904%_
                     '6
                     '#f
                     'length)))
               (_%method215908215913%_ _%object215907215912%_))))
         (lambda ()
           (let ((_%$%self206681215916%_ _%lock215885%_))
             (declare (not safe))
             (let ((_%object215919215924%_
                    (##unchecked-structure-ref
                     _%$%self206681215916%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method215920215925%_
                    (##unchecked-structure-ref
                     _%$%self206681215916%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method215920215925%_ _%object215919215924%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::length
     _%locked-hash-table::Table::template::length206940%_
     '#f))
  (define _%locked-hash-table::Table::template::copy206942%_
    (lambda (_%self215668%_)
      (let* ((_%self215678%_ _%self215668%_)
             (_%lock215691%_
              (##unchecked-structure-ref _%self215678%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206676215698%_ _%lock215691%_))
             (declare (not safe))
             (let ((_%object215701215706%_
                    (##unchecked-structure-ref
                     _%$%self206676215698%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method215702215707%_
                    (##unchecked-structure-ref
                     _%$%self206676215698%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method215702215707%_ _%object215701215706%_))))
         (lambda ()
           (let* ((_%table215710%_
                   (let ((__tmp223282
                          (##unchecked-structure-ref
                           _%self215678%_
                           '1
                           '#f
                           '#f)))
                     (declare (not safe))
                     (__hash-copy __tmp223282)))
                  (_%lock215713%_
                   (##unchecked-structure-ref _%self215678%_ '2 '#f '#f)))
             (if (##structure-instance-of? _%table215710%_ 'Table::template::t)
                 (let ((_%lock215718%_ _%lock215713%_))
                   (__make-locked-hash-table _%table215710%_ _%lock215718%_))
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
                      _%table215710%_))
                   '#!void))))
         (lambda ()
           (let ((_%$%self206681215728%_ _%lock215691%_))
             (declare (not safe))
             (let ((_%object215731215736%_
                    (##unchecked-structure-ref
                     _%$%self206681215728%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method215732215737%_
                    (##unchecked-structure-ref
                     _%$%self206681215728%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method215732215737%_ _%object215731215736%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::copy
     _%locked-hash-table::Table::template::copy206942%_
     '#f))
  (define _%locked-hash-table::Table::template::new206944%_
    (lambda (_%self215439%_ _%size-hint215440%_)
      (let* ((_%self215450%_ _%self215439%_)
             (_%size-hint215455%_ _%size-hint215440%_)
             (_%lock215466%_
              (##unchecked-structure-ref _%self215450%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206676215473%_ _%lock215466%_))
             (declare (not safe))
             (let ((_%object215476215481%_
                    (##unchecked-structure-ref
                     _%$%self206676215473%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method215477215482%_
                    (##unchecked-structure-ref
                     _%$%self206676215473%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method215477215482%_ _%object215476215481%_))))
         (lambda ()
           (let* ((_%table215517%_
                   (let* ((_%exemplar215485%_
                           (##unchecked-structure-ref
                            _%self215450%_
                            '1
                            '#f
                            '#f))
                          (_%obj215502%_
                           (let* ((_%$%self206163215488%_
                                   (##unchecked-structure-ref
                                    _%self215450%_
                                    '1
                                    '#f
                                    '#f))
                                  (_%size-hint215491%_ _%size-hint215455%_))
                             (declare (not safe))
                             (let ((_%object215494215499%_
                                    (##unchecked-structure-ref
                                     _%$%self206163215488%_
                                     '1
                                     '#f
                                     'new))
                                   (_%method215495215500%_
                                    (##unchecked-structure-ref
                                     _%$%self206163215488%_
                                     '7
                                     '#f
                                     'new)))
                               (_%method215495215500%_
                                _%object215494215499%_
                                _%size-hint215491%_))))
                          (_%exemplar215509%_
                           (let ((_%val215506%_ _%exemplar215485%_))
                             (if (##structure-instance-of?
                                  _%val215506%_
                                  'interface-instance::t)
                                 _%val215506%_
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
                                      _%val215506%_))
                                   '#!void)))))
                     (##fast-call __cast-to _%exemplar215509%_ _%obj215502%_)))
                  (_%lock215520%_
                   (##unchecked-structure-ref _%self215450%_ '2 '#f '#f)))
             (if (##structure-instance-of? _%table215517%_ 'Table::template::t)
                 (let ((_%lock215525%_ _%lock215520%_))
                   (__make-locked-hash-table _%table215517%_ _%lock215525%_))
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
                      _%table215517%_))
                   '#!void))))
         (lambda ()
           (let ((_%$%self206681215534%_ _%lock215466%_))
             (declare (not safe))
             (let ((_%object215537215542%_
                    (##unchecked-structure-ref
                     _%$%self206681215534%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method215538215543%_
                    (##unchecked-structure-ref
                     _%$%self206681215534%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method215538215543%_ _%object215537215542%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::new
     _%locked-hash-table::Table::template::new206944%_
     '#f))
  (define _%locked-hash-table::Table::template::clear!206946%_
    (lambda (_%self215251%_)
      (let* ((_%self215261%_ _%self215251%_)
             (_%lock215274%_
              (##unchecked-structure-ref _%self215261%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self206686215281%_ _%lock215274%_))
             (declare (not safe))
             (let ((_%object215284215289%_
                    (##unchecked-structure-ref
                     _%$%self206686215281%_
                     '1
                     '#f
                     'write-lock!))
                   (_%method215285215290%_
                    (##unchecked-structure-ref
                     _%$%self206686215281%_
                     '4
                     '#f
                     'write-lock!)))
               (_%method215285215290%_ _%object215284215289%_))))
         (lambda ()
           (let ((_%$%self206138215293%_
                  (##unchecked-structure-ref _%self215261%_ '1 '#f '#f)))
             (declare (not safe))
             (let ((_%object215296215301%_
                    (##unchecked-structure-ref
                     _%$%self206138215293%_
                     '1
                     '#f
                     'clear!))
                   (_%method215297215302%_
                    (##unchecked-structure-ref
                     _%$%self206138215293%_
                     '2
                     '#f
                     'clear!)))
               (_%method215297215302%_ _%object215296215301%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self206691215305%_ _%lock215274%_))
             (declare (not safe))
             (let ((_%object215308215313%_
                    (##unchecked-structure-ref
                     _%$%self206691215305%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%method215309215314%_
                    (##unchecked-structure-ref
                     _%$%self206691215305%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%method215309215314%_ _%object215308215313%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::clear!
     _%locked-hash-table::Table::template::clear!206946%_
     '#f))
  (let* ((_%klass215097%_ (macro-type-mutex))
         (_%id215100%_ 'Locker::read-lock!)
         (_%proc215103%_ mutex-lock!)
         (_%rebind?215106%_ '#f)
         (_%id215113%_ (let ((_%val215110%_ _%id215100%_)) _%val215110%_))
         (_%proc215124%_ (let ((_%val215121%_ _%proc215103%_)) _%val215121%_)))
    (##fast-call
     __bind-method!__%
     _%klass215097%_
     _%id215113%_
     _%proc215124%_
     _%rebind?215106%_))
  (let* ((_%klass215066%_ (macro-type-mutex))
         (_%id215069%_ 'Locker::read-unlock!)
         (_%proc215072%_ mutex-unlock!)
         (_%rebind?215075%_ '#f)
         (_%id215082%_ (let ((_%val215079%_ _%id215069%_)) _%val215079%_))
         (_%proc215093%_ (let ((_%val215090%_ _%proc215072%_)) _%val215090%_)))
    (##fast-call
     __bind-method!__%
     _%klass215066%_
     _%id215082%_
     _%proc215093%_
     _%rebind?215075%_))
  (let* ((_%klass215035%_ (macro-type-mutex))
         (_%id215038%_ 'Locker::write-lock!)
         (_%proc215041%_ mutex-lock!)
         (_%rebind?215044%_ '#f)
         (_%id215051%_ (let ((_%val215048%_ _%id215038%_)) _%val215048%_))
         (_%proc215062%_ (let ((_%val215059%_ _%proc215041%_)) _%val215059%_)))
    (##fast-call
     __bind-method!__%
     _%klass215035%_
     _%id215051%_
     _%proc215062%_
     _%rebind?215044%_))
  (let* ((_%klass215004%_ (macro-type-mutex))
         (_%id215007%_ 'Locker::write-unlock!)
         (_%proc215010%_ mutex-unlock!)
         (_%rebind?215013%_ '#f)
         (_%id215020%_ (let ((_%val215017%_ _%id215007%_)) _%val215017%_))
         (_%proc215031%_ (let ((_%val215028%_ _%proc215010%_)) _%val215028%_)))
    (##fast-call
     __bind-method!__%
     _%klass215004%_
     _%id215020%_
     _%proc215031%_
     _%rebind?215013%_))
  (define make-generic-hash-table__%
    (lambda (_%table214976%_
             _%count214977%_
             _%free214978%_
             _%hash214979%_
             _%test214980%_
             _%seed214981%_
             _%lock214982%_)
      (##structure
       hash-table::t
       _%table214976%_
       _%count214977%_
       _%free214978%_
       _%hash214979%_
       _%test214980%_
       _%seed214981%_
       (let () (##fast-call ensure-lock _%lock214982%_)))))
  (define make-generic-hash-table__0
    (lambda (_%table214987%_
             _%count214988%_
             _%free214989%_
             _%hash214990%_
             _%test214991%_
             _%seed214992%_)
      (let ((_%lock214994%_ '#f))
        (make-generic-hash-table__%
         _%table214987%_
         _%count214988%_
         _%free214989%_
         _%hash214990%_
         _%test214991%_
         _%seed214992%_
         _%lock214994%_))))
  (define make-generic-hash-table
    (lambda (_g223283_
             _g223284_
             _g223285_
             _g223286_
             _g223287_
             _g223288_
             #!optional
             (_g223289_ '#!missing-argument))
      (cond ((##eq? _g223289_ '#!missing-argument)
             (make-generic-hash-table__0
              _g223283_
              _g223284_
              _g223285_
              _g223286_
              _g223287_
              _g223288_))
            (else
             (make-generic-hash-table__%
              _g223283_
              _g223284_
              _g223285_
              _g223286_
              _g223287_
              _g223288_
              _g223289_)))))
  (define make-hash-storage__%
    (lambda (_%@@keywords214810%_
             _%$%size-hint214801214811%_
             _%$%seed214802214812%_
             _%$%test214803214813%_
             _%$%hash214804214814%_
             _%$%lock214805214815%_
             _%$%weak-keys214806214816%_
             _%$%weak-values214807214817%_)
      (let* ((_%size-hint214819%_
              (if (eq? _%$%size-hint214801214811%_ absent-value)
                  '#f
                  _%$%size-hint214801214811%_))
             (_%seed214821%_
              (if (eq? _%$%seed214802214812%_ absent-value)
                  '#f
                  _%$%seed214802214812%_))
             (_%test214823%_
              (if (eq? _%$%test214803214813%_ absent-value)
                  equal?
                  _%$%test214803214813%_))
             (_%hash214825%_
              (if (eq? _%$%hash214804214814%_ absent-value)
                  '#f
                  _%$%hash214804214814%_))
             (_%lock214827%_
              (if (eq? _%$%lock214805214815%_ absent-value)
                  '#f
                  _%$%lock214805214815%_))
             (_%weak-keys214829%_
              (if (eq? _%$%weak-keys214806214816%_ absent-value)
                  '#f
                  _%$%weak-keys214806214816%_))
             (_%weak-values214831%_
              (if (eq? _%$%weak-values214807214817%_ absent-value)
                  '#f
                  _%$%weak-values214807214817%_)))
        (letrec ((_%table-seed214833%_
                  (lambda ()
                    (if (fixnum? _%seed214821%_)
                        _%seed214821%_
                        (random-integer (macro-max-fixnum32)))))
                 (_%finish214834%_
                  (lambda (_%raw214933%_)
                    (if _%lock214827%_
                        (let* ((_%table214935%_
                                (let ((_g223168_ _%raw214933%_))
                                  (if (##structure-direct-instance-of?
                                       _g223168_
                                       'HashTable::t)
                                      _g223168_
                                      (let ()
                                        (##fast-call
                                         cast-adapt
                                         HashTable::interface
                                         _g223168_)))))
                               (_%lock214938%_ _%lock214827%_)
                               (_%lock214943%_
                                (let ((_g223169_ _%lock214938%_))
                                  (if (##structure-direct-instance-of?
                                       _g223169_
                                       'Locker::t)
                                      _g223169_
                                      (let ()
                                        (##fast-call
                                         cast-adapt
                                         Locker::interface
                                         _g223169_))))))
                          (__make-locked-hash-table
                           _%table214935%_
                           _%lock214943%_))
                        _%raw214933%_)))
                 (_%make214835%_
                  (lambda (_%kons214924%_ _%hash214925%_ _%test214926%_)
                    (let* ((_%size214928%_
                            (let ()
                              (##fast-call
                               raw-table-size-hint->size
                               _%size-hint214819%_)))
                           (_%table214930%_
                            (##make-vector _%size214928%_ (macro-unused-obj)))
                           (__tmp223290
                            (_%kons214924%_
                             _%table214930%_
                             '0
                             (##fxquotient _%size214928%_ '2)
                             _%hash214925%_
                             _%test214926%_
                             (let ()
                               (declare (not safe))
                               (_%table-seed214833%_))
                             '#f)))
                      (declare (not safe))
                      (_%finish214834%_ __tmp223290))))
                 (_%make-gc-hash-table214836%_
                  (lambda ()
                    (let ((__tmp223291
                           (let ()
                             (##fast-call
                              make-gc-table__1
                              _%size-hint214819%_
                              gc-hash-table::t))))
                      (declare (not safe))
                      (_%finish214834%_ __tmp223291))))
                 (_%make-gambit-table214837%_
                  (lambda ()
                    (let* ((_%size214905%_
                            (let ((_%$e214902%_ _%size-hint214819%_))
                              (if _%$e214902%_
                                  _%$e214902%_
                                  (macro-absent-obj))))
                           (_%test214910%_
                            (let ((_%$e214907%_ _%test214823%_))
                              (if _%$e214907%_ _%$e214907%_ equal?)))
                           (_%hash214918%_
                            (let ((_%$e214912%_ _%hash214825%_))
                              (if _%$e214912%_
                                  _%$e214912%_
                                  (if (eq? _%test214910%_ eq?)
                                      eq?-hash
                                      (if (eq? _%test214910%_ eqv?)
                                          eqv?-hash
                                          equal?-hash)))))
                           (_%ht214920%_
                            (make-table
                             'size:
                             _%size214905%_
                             'test:
                             _%test214910%_
                             'hash:
                             _%hash214918%_
                             'weak-keys:
                             _%weak-keys214829%_
                             'weak-values:
                             _%weak-values214831%_)))
                      (declare (not safe))
                      (_%finish214834%_ _%ht214920%_)))))
          (if (or _%weak-keys214829%_ _%weak-values214831%_)
              (let () (declare (not safe)) (_%make-gambit-table214837%_))
              (if (and (or (eq? _%test214823%_ eq?) (eq? _%test214823%_ ##eq?))
                       (or (not _%hash214825%_)
                           (eq? _%hash214825%_ eq?-hash)
                           (eq? _%hash214825%_ eq-hash))
                       (not _%seed214821%_))
                  (let () (declare (not safe)) (_%make-gc-hash-table214836%_))
                  (if (and (or (eq? _%test214823%_ eq?)
                               (eq? _%test214823%_ ##eq?))
                           (or (not _%hash214825%_)
                               (eq? _%hash214825%_ eq?-hash)
                               (eq? _%hash214825%_ eq-hash)))
                      (let ()
                        (declare (not safe))
                        (_%make214835%_ make-eq-hash-table eq-hash eq?))
                      (if (and (or (eq? _%test214823%_ eqv?)
                                   (eq? _%test214823%_ ##eqv?))
                               (or (not _%hash214825%_)
                                   (eq? _%hash214825%_ eqv?-hash)
                                   (eq? _%hash214825%_ eqv-hash)))
                          (let ()
                            (declare (not safe))
                            (_%make214835%_ make-eqv-hash-table eqv-hash eqv?))
                          (if (and (or (eq? _%test214823%_ eq?)
                                       (eq? _%test214823%_ ##eq?))
                                   (or (eq? _%hash214825%_ symbolic-hash)
                                       (eq? _%hash214825%_ ##symbol-hash)))
                              (let ()
                                (declare (not safe))
                                (_%make214835%_
                                 make-symbol-hash-table
                                 symbolic-hash
                                 eq?))
                              (if (and (or (eq? _%test214823%_ eq?)
                                           (eq? _%test214823%_ ##eq?))
                                       (eq? _%hash214825%_ immediate-hash))
                                  (let ()
                                    (declare (not safe))
                                    (_%make214835%_
                                     make-immediate-hash-table
                                     immediate-hash
                                     eq?))
                                  (if (and (or (eq? _%test214823%_ equal?)
                                               (eq? _%test214823%_ ##equal?)
                                               (eq? _%test214823%_ string=?)
                                               (eq? _%test214823%_ ##string=?))
                                           (or (eq? _%hash214825%_ string-hash)
                                               (eq? _%hash214825%_
                                                    ##string=?-hash)))
                                      (let ()
                                        (declare (not safe))
                                        (_%make214835%_
                                         make-string-hash-table
                                         string-hash
                                         ##string=?))
                                      (if (and (eq? _%test214823%_ equal?)
                                               (not _%hash214825%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%make214835%_
                                             make-generic-hash-table
                                             equal?-hash
                                             equal?))
                                          (if (procedure? _%test214823%_)
                                              (if (procedure? _%hash214825%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make214835%_
                                                     make-generic-hash-table
                                                     _%hash214825%_
                                                     _%test214823%_))
                                                  (let ()
                                                    (let ()
                                                      (declare (not safe))
                                                      (error '"bad hash table hash function; expected procedure"
                                                             _%hash214825%_))
                                                    '#!void))
                                              (let ()
                                                (let ()
                                                  (declare (not safe))
                                                  (error '"bad hash table test function; expected procedure"
                                                         _%test214823%_))
                                                '#!void))))))))))))))
  (define make-hash-storage__@
    (letrec ((_g223299_
              (lambda (_g223300_
                       #!optional
                       (_g223302_ '#!missing-argument)
                       #!rest
                       _g223301_)
                (if (##vector? _g223300_)
                    (let _g223303_ ((_g223305_ _g223302_) (_g223306_ #f))
                      (cond ((##not (##pair? _g223305_))
                             (##apply make-hash-storage__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g223302_))
                            ((##keyword? (##car _g223305_))
                             (let _g223304_ ((_g223305_ _g223305_)
                                             (_g223292_ absent-value)
                                             (_g223293_ absent-value)
                                             (_g223294_ absent-value)
                                             (_g223295_ absent-value)
                                             (_g223296_ absent-value)
                                             (_g223297_ absent-value)
                                             (_g223298_ absent-value))
                               (if (##pair? _g223305_)
                                   (let ((_g223307_ (##car _g223305_))
                                         (_g223308_ (##cdr _g223305_)))
                                     (cond ((##not (##pair? _g223308_))
                                            (##apply keyword-dispatch
                                                     _g223300_
                                                     _g223299_
                                                     _g223302_))
                                           ((and (##eq? _g223307_ 'size:)
                                                 (##eq? _g223292_
                                                        absent-value))
                                            (_g223304_
                                             (##cdr _g223308_)
                                             (##car _g223308_)
                                             _g223293_
                                             _g223294_
                                             _g223295_
                                             _g223296_
                                             _g223297_
                                             _g223298_))
                                           ((and (##eq? _g223307_ 'seed:)
                                                 (##eq? _g223293_
                                                        absent-value))
                                            (_g223304_
                                             (##cdr _g223308_)
                                             _g223292_
                                             (##car _g223308_)
                                             _g223294_
                                             _g223295_
                                             _g223296_
                                             _g223297_
                                             _g223298_))
                                           ((and (##eq? _g223307_ 'test:)
                                                 (##eq? _g223294_
                                                        absent-value))
                                            (_g223304_
                                             (##cdr _g223308_)
                                             _g223292_
                                             _g223293_
                                             (##car _g223308_)
                                             _g223295_
                                             _g223296_
                                             _g223297_
                                             _g223298_))
                                           ((and (##eq? _g223307_ 'hash:)
                                                 (##eq? _g223295_
                                                        absent-value))
                                            (_g223304_
                                             (##cdr _g223308_)
                                             _g223292_
                                             _g223293_
                                             _g223294_
                                             (##car _g223308_)
                                             _g223296_
                                             _g223297_
                                             _g223298_))
                                           ((and (##eq? _g223307_ 'lock:)
                                                 (##eq? _g223296_
                                                        absent-value))
                                            (_g223304_
                                             (##cdr _g223308_)
                                             _g223292_
                                             _g223293_
                                             _g223294_
                                             _g223295_
                                             (##car _g223308_)
                                             _g223297_
                                             _g223298_))
                                           ((and (##eq? _g223307_ 'weak-keys:)
                                                 (##eq? _g223297_
                                                        absent-value))
                                            (_g223304_
                                             (##cdr _g223308_)
                                             _g223292_
                                             _g223293_
                                             _g223294_
                                             _g223295_
                                             _g223296_
                                             (##car _g223308_)
                                             _g223298_))
                                           ((and (##eq? _g223307_
                                                        'weak-values:)
                                                 (##eq? _g223298_
                                                        absent-value))
                                            (_g223304_
                                             (##cdr _g223308_)
                                             _g223292_
                                             _g223293_
                                             _g223294_
                                             _g223295_
                                             _g223296_
                                             _g223297_
                                             (##car _g223308_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g223300_
                                                     _g223299_
                                                     _g223302_))))
                                   (if _g223306_
                                       (begin
                                         (##set-cdr! _g223306_ '())
                                         (##apply make-hash-storage__%
                                                  #f
                                                  _g223292_
                                                  _g223293_
                                                  _g223294_
                                                  _g223295_
                                                  _g223296_
                                                  _g223297_
                                                  _g223298_
                                                  _g223302_))
                                       (make-hash-storage__%
                                        #f
                                        _g223292_
                                        _g223293_
                                        _g223294_
                                        _g223295_
                                        _g223296_
                                        _g223297_
                                        _g223298_)))))
                            ((or (##eq? (##car _g223305_) '#!key)
                                 (##eq? (##car _g223305_) '#!rest))
                             (##apply keyword-dispatch
                                      _g223300_
                                      _g223299_
                                      _g223302_))
                            (else (_g223303_ (##cdr _g223305_) _g223305_))))
                    (##apply make-hash-storage__%
                             _g223300_
                             (symbolic-table-ref _g223300_ 'size: absent-value)
                             (symbolic-table-ref _g223300_ 'seed: absent-value)
                             (symbolic-table-ref _g223300_ 'test: absent-value)
                             (symbolic-table-ref _g223300_ 'hash: absent-value)
                             (symbolic-table-ref _g223300_ 'lock: absent-value)
                             (symbolic-table-ref
                              _g223300_
                              'weak-keys:
                              absent-value)
                             (symbolic-table-ref
                              _g223300_
                              'weak-values:
                              absent-value)
                             (if (##eq? _g223302_ '#!missing-argument)
                                 _g223301_
                                 (##cons _g223302_ _g223301_)))))))
      _g223299_))
  (define make-hash-storage
    (lambda _%$%args214808214972%_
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
       _%$%args214808214972%_)))
  (define __make-hash-table::construct
    (lambda (_%make214777%_
             _%size214779%_
             _%seed214780%_
             _%test214781%_
             _%hash214782%_
             _%lock214783%_
             _%weak-keys214784%_
             _%weak-values214785%_)
      (_%make214777%_
       (make-hash-storage__%
        '#f
        _%size214779%_
        _%seed214780%_
        _%test214781%_
        _%hash214782%_
        _%lock214783%_
        _%weak-keys214784%_
        _%weak-values214785%_))))
  (define make-hash-table__%
    (lambda (_%@@keywords214722%_
             _%$%size214713214723%_
             _%$%seed214714214725%_
             _%$%test214715214727%_
             _%$%hash214716214729%_
             _%$%lock214717214731%_
             _%$%weak-keys214718214733%_
             _%$%weak-values214719214735%_)
      (let* ((_%size214738%_
              (if (eq? _%$%size214713214723%_ absent-value)
                  '#f
                  _%$%size214713214723%_))
             (_%seed214741%_
              (if (eq? _%$%seed214714214725%_ absent-value)
                  '#f
                  _%$%seed214714214725%_))
             (_%test214744%_
              (if (eq? _%$%test214715214727%_ absent-value)
                  equal?
                  _%$%test214715214727%_))
             (_%hash214747%_
              (if (eq? _%$%hash214716214729%_ absent-value)
                  '#f
                  _%$%hash214716214729%_))
             (_%lock214750%_
              (if (eq? _%$%lock214717214731%_ absent-value)
                  '#f
                  _%$%lock214717214731%_))
             (_%weak-keys214753%_
              (if (eq? _%$%weak-keys214718214733%_ absent-value)
                  '#f
                  _%$%weak-keys214718214733%_))
             (_%weak-values214756%_
              (if (eq? _%$%weak-values214719214735%_ absent-value)
                  '#f
                  _%$%weak-values214719214735%_)))
        (declare (not safe))
        (__make-hash-table::construct
         make-HashTable
         _%size214738%_
         _%seed214741%_
         _%test214744%_
         _%hash214747%_
         _%lock214750%_
         _%weak-keys214753%_
         _%weak-values214756%_))))
  (define make-hash-table__@
    (letrec ((_g223316_
              (lambda (_g223317_
                       #!optional
                       (_g223319_ '#!missing-argument)
                       #!rest
                       _g223318_)
                (if (##vector? _g223317_)
                    (let _g223320_ ((_g223322_ _g223319_) (_g223323_ #f))
                      (cond ((##not (##pair? _g223322_))
                             (##apply make-hash-table__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g223319_))
                            ((##keyword? (##car _g223322_))
                             (let _g223321_ ((_g223322_ _g223322_)
                                             (_g223309_ absent-value)
                                             (_g223310_ absent-value)
                                             (_g223311_ absent-value)
                                             (_g223312_ absent-value)
                                             (_g223313_ absent-value)
                                             (_g223314_ absent-value)
                                             (_g223315_ absent-value))
                               (if (##pair? _g223322_)
                                   (let ((_g223324_ (##car _g223322_))
                                         (_g223325_ (##cdr _g223322_)))
                                     (cond ((##not (##pair? _g223325_))
                                            (##apply keyword-dispatch
                                                     _g223317_
                                                     _g223316_
                                                     _g223319_))
                                           ((and (##eq? _g223324_ 'size:)
                                                 (##eq? _g223309_
                                                        absent-value))
                                            (_g223321_
                                             (##cdr _g223325_)
                                             (##car _g223325_)
                                             _g223310_
                                             _g223311_
                                             _g223312_
                                             _g223313_
                                             _g223314_
                                             _g223315_))
                                           ((and (##eq? _g223324_ 'seed:)
                                                 (##eq? _g223310_
                                                        absent-value))
                                            (_g223321_
                                             (##cdr _g223325_)
                                             _g223309_
                                             (##car _g223325_)
                                             _g223311_
                                             _g223312_
                                             _g223313_
                                             _g223314_
                                             _g223315_))
                                           ((and (##eq? _g223324_ 'test:)
                                                 (##eq? _g223311_
                                                        absent-value))
                                            (_g223321_
                                             (##cdr _g223325_)
                                             _g223309_
                                             _g223310_
                                             (##car _g223325_)
                                             _g223312_
                                             _g223313_
                                             _g223314_
                                             _g223315_))
                                           ((and (##eq? _g223324_ 'hash:)
                                                 (##eq? _g223312_
                                                        absent-value))
                                            (_g223321_
                                             (##cdr _g223325_)
                                             _g223309_
                                             _g223310_
                                             _g223311_
                                             (##car _g223325_)
                                             _g223313_
                                             _g223314_
                                             _g223315_))
                                           ((and (##eq? _g223324_ 'lock:)
                                                 (##eq? _g223313_
                                                        absent-value))
                                            (_g223321_
                                             (##cdr _g223325_)
                                             _g223309_
                                             _g223310_
                                             _g223311_
                                             _g223312_
                                             (##car _g223325_)
                                             _g223314_
                                             _g223315_))
                                           ((and (##eq? _g223324_ 'weak-keys:)
                                                 (##eq? _g223314_
                                                        absent-value))
                                            (_g223321_
                                             (##cdr _g223325_)
                                             _g223309_
                                             _g223310_
                                             _g223311_
                                             _g223312_
                                             _g223313_
                                             (##car _g223325_)
                                             _g223315_))
                                           ((and (##eq? _g223324_
                                                        'weak-values:)
                                                 (##eq? _g223315_
                                                        absent-value))
                                            (_g223321_
                                             (##cdr _g223325_)
                                             _g223309_
                                             _g223310_
                                             _g223311_
                                             _g223312_
                                             _g223313_
                                             _g223314_
                                             (##car _g223325_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g223317_
                                                     _g223316_
                                                     _g223319_))))
                                   (if _g223323_
                                       (begin
                                         (##set-cdr! _g223323_ '())
                                         (##apply make-hash-table__%
                                                  #f
                                                  _g223309_
                                                  _g223310_
                                                  _g223311_
                                                  _g223312_
                                                  _g223313_
                                                  _g223314_
                                                  _g223315_
                                                  _g223319_))
                                       (make-hash-table__%
                                        #f
                                        _g223309_
                                        _g223310_
                                        _g223311_
                                        _g223312_
                                        _g223313_
                                        _g223314_
                                        _g223315_)))))
                            ((or (##eq? (##car _g223322_) '#!key)
                                 (##eq? (##car _g223322_) '#!rest))
                             (##apply keyword-dispatch
                                      _g223317_
                                      _g223316_
                                      _g223319_))
                            (else (_g223320_ (##cdr _g223322_) _g223322_))))
                    (##apply make-hash-table__%
                             _g223317_
                             (symbolic-table-ref _g223317_ 'size: absent-value)
                             (symbolic-table-ref _g223317_ 'seed: absent-value)
                             (symbolic-table-ref _g223317_ 'test: absent-value)
                             (symbolic-table-ref _g223317_ 'hash: absent-value)
                             (symbolic-table-ref _g223317_ 'lock: absent-value)
                             (symbolic-table-ref
                              _g223317_
                              'weak-keys:
                              absent-value)
                             (symbolic-table-ref
                              _g223317_
                              'weak-values:
                              absent-value)
                             (if (##eq? _g223319_ '#!missing-argument)
                                 _g223318_
                                 (##cons _g223319_ _g223318_)))))))
      _g223316_))
  (define make-hash-table
    (lambda _%$%args214720214770%_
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
       _%$%args214720214770%_)))
  (define __make-hash-table-eq::construct
    (lambda (_%make214694%_ _%args214696%_)
      (_%make214694%_
       (let ((_g223170_ make-hash-storage)
             (_g223171_ 'test:)
             (_g223172_ eq?)
             (_g223173_ _%args214696%_))
         (if (list? _g223173_)
             (##apply _g223170_ _g223171_ _g223172_ _g223173_)
             (apply _g223170_ _g223171_ _g223172_ _g223173_))))))
  (define make-hash-table-eq
    (lambda _%args214685%_
      (let ()
        (declare (not safe))
        (__make-hash-table-eq::construct make-HashTable _%args214685%_))))
  (define __make-hash-table-eqv::construct
    (lambda (_%make214667%_ _%args214669%_)
      (_%make214667%_
       (let ((_g223174_ make-hash-storage)
             (_g223175_ 'test:)
             (_g223176_ eqv?)
             (_g223177_ _%args214669%_))
         (if (list? _g223177_)
             (##apply _g223174_ _g223175_ _g223176_ _g223177_)
             (apply _g223174_ _g223175_ _g223176_ _g223177_))))))
  (define make-hash-table-eqv
    (lambda _%args214658%_
      (let ()
        (declare (not safe))
        (__make-hash-table-eqv::construct make-HashTable _%args214658%_))))
  (define __make-hash-table-immediate::construct
    (lambda (_%make214640%_ _%args214642%_)
      (_%make214640%_
       (let ((_g223178_ make-hash-storage)
             (_g223179_ 'test:)
             (_g223180_ eq?)
             (_g223181_ 'hash:)
             (_g223182_ immediate-hash)
             (_g223183_ _%args214642%_))
         (if (list? _g223183_)
             (##apply _g223178_
                      _g223179_
                      _g223180_
                      _g223181_
                      _g223182_
                      _g223183_)
             (apply _g223178_
                    _g223179_
                    _g223180_
                    _g223181_
                    _g223182_
                    _g223183_))))))
  (define make-hash-table-immediate
    (lambda _%args214631%_
      (let ()
        (declare (not safe))
        (__make-hash-table-immediate::construct
         make-HashTable
         _%args214631%_))))
  (define __make-hash-table-symbolic::construct
    (lambda (_%make214613%_ _%args214615%_)
      (_%make214613%_
       (let ((_g223184_ make-hash-storage)
             (_g223185_ 'test:)
             (_g223186_ eq?)
             (_g223187_ 'hash:)
             (_g223188_ symbolic-hash)
             (_g223189_ _%args214615%_))
         (if (list? _g223189_)
             (##apply _g223184_
                      _g223185_
                      _g223186_
                      _g223187_
                      _g223188_
                      _g223189_)
             (apply _g223184_
                    _g223185_
                    _g223186_
                    _g223187_
                    _g223188_
                    _g223189_))))))
  (define make-hash-table-symbolic
    (lambda _%args214605%_
      (let ()
        (declare (not safe))
        (__make-hash-table-symbolic::construct
         make-SymbolicTable
         _%args214605%_))))
  (define __make-hash-table-string::construct
    (lambda (_%make214587%_ _%args214589%_)
      (_%make214587%_
       (let ((_g223190_ make-hash-storage)
             (_g223191_ 'test:)
             (_g223192_ string=?)
             (_g223193_ 'hash:)
             (_g223194_ string-hash)
             (_g223195_ _%args214589%_))
         (if (list? _g223195_)
             (##apply _g223190_
                      _g223191_
                      _g223192_
                      _g223193_
                      _g223194_
                      _g223195_)
             (apply _g223190_
                    _g223191_
                    _g223192_
                    _g223193_
                    _g223194_
                    _g223195_))))))
  (define make-hash-table-string
    (lambda _%args214579%_
      (let ()
        (declare (not safe))
        (__make-hash-table-string::construct
         make-StringTable
         _%args214579%_))))
  (define __list->hash-table!
    (lambda (_%lst214467%_ _%h214468%_)
      (let ((_%h214478%_ _%h214468%_))
        (for-each
         (lambda (_%el214491%_)
           (let* ((_%$%el214493214500%_ _%el214491%_)
                  (_%$%E214495214504%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (error '"No clause matching"
                              _%$%el214493214500%_
                              '([k . v])))
                     '#!void))
                  (_%$%K214496214567%_
                   (lambda (_%v214507%_ _%k214508%_)
                     (let* ((_%$%instance214509214511%_ _%h214478%_)
                            (_%key214514%_ _%k214508%_)
                            (_%value214517%_ _%v214507%_)
                            (_%key214529%_
                             (let ((_%owner214521%_ _%$%instance214509214511%_)
                                   (_%candidate214523%_ _%key214514%_))
                               ((let* ((_%obj214526%_ _%owner214521%_)
                                       (__method223196
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj214526%_
                                           '|[:0:]#Table::check-argument-0|))))
                                  (if __method223196
                                      (let ()
                                        (declare (not safe))
                                        (__method223196 _%obj214526%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj214526%_
                                                 '|[:0:]#Table::check-argument-0|))
                                        '#!void)))
                                _%candidate214523%_)))
                            (_%key214531%_ _%key214529%_)
                            (_%value214553%_
                             (let ((_%owner214545%_ _%$%instance214509214511%_)
                                   (_%candidate214547%_ _%value214517%_))
                               ((let* ((_%obj214550%_ _%owner214545%_)
                                       (__method223197
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj214550%_
                                           '|[:0:]#Table::check-argument-1|))))
                                  (if __method223197
                                      (let ()
                                        (declare (not safe))
                                        (__method223197 _%obj214550%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj214550%_
                                                 '|[:0:]#Table::check-argument-1|))
                                        '#!void)))
                                _%candidate214547%_)))
                            (_%value214555%_ _%value214553%_))
                       (declare (not safe))
                       (let ((_%object214559214564%_
                              (##unchecked-structure-ref
                               _%$%instance214509214511%_
                               '1
                               '#f
                               'set!))
                             (_%method214560214565%_
                              (##unchecked-structure-ref
                               _%$%instance214509214511%_
                               '9
                               '#f
                               'set!)))
                         (_%method214560214565%_
                          _%object214559214564%_
                          _%key214531%_
                          _%value214555%_))))))
             (if (pair? _%$%el214493214500%_)
                 (let ((_%$%hd214497214570%_ (##car _%$%el214493214500%_))
                       (_%$%tl214498214572%_ (##cdr _%$%el214493214500%_)))
                   (let* ((_%k214575%_ _%$%hd214497214570%_)
                          (_%v214577%_ _%$%tl214498214572%_))
                     (declare (not safe))
                     (_%$%K214496214567%_ _%v214577%_ _%k214575%_)))
                 (let () (declare (not safe)) (_%$%E214495214504%_)))))
         _%lst214467%_)
        _%h214478%_)))
  (define list->hash-table!
    (lambda (_%lst214440%_ _%h214441%_)
      (if (##structure-instance-of? _%h214441%_ 'Table::template::t)
          (let ()
            (declare (not safe))
            (__list->hash-table! _%lst214440%_ _%h214441%_))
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
               _%h214441%_))
            '#!void))))
  (define _%__$%fill-typed-alist!208022208039%_
    (lambda (_%lst214357%_ _%h214358%_)
      (let* ((_%lst214368%_ _%lst214357%_) (_%h214373%_ _%h214358%_))
        (for-each
         (lambda (_%el214384%_)
           (let* ((_%$%el214391214398%_ _%el214384%_)
                  (_%$%E214393214402%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (error '"No clause matching"
                              _%$%el214391214398%_
                              '([k . v])))
                     '#!void))
                  (_%$%K214394214425%_
                   (lambda (_%v214405%_ _%k214406%_)
                     (let* ((_%$%self206173214408%_ _%h214373%_)
                            (_%key214411%_ _%k214406%_)
                            (_%value214414%_ _%v214405%_))
                       (declare (not safe))
                       (let ((_%object214417214422%_
                              (##unchecked-structure-ref
                               _%$%self206173214408%_
                               '1
                               '#f
                               'set!))
                             (_%method214418214423%_
                              (##unchecked-structure-ref
                               _%$%self206173214408%_
                               '9
                               '#f
                               'set!)))
                         (_%method214418214423%_
                          _%object214417214422%_
                          _%key214411%_
                          _%value214414%_))))))
             (let ((_%$%hd214395214428%_ (##car _%$%el214391214398%_))
                   (_%$%tl214396214430%_ (##cdr _%$%el214391214398%_)))
               (let* ((_%k214433%_ _%$%hd214395214428%_)
                      (_%v214435%_ _%$%tl214396214430%_))
                 (declare (not safe))
                 (_%$%K214394214425%_ _%v214435%_ _%k214433%_)))))
         _%lst214368%_)
        _%h214373%_)))
  (define _%$%fill-typed-alist!208022208041%_
    (lambda (_%lst214328%_ _%h214329%_)
      (let* ((_%lst214339%_ _%lst214328%_) (_%h214344%_ _%h214329%_))
        (declare (not safe))
        (_%__$%fill-typed-alist!208022208039%_ _%lst214339%_ _%h214344%_))))
  (define __plist->hash-table!
    (lambda (_%lst214182%_ _%h214183%_)
      (let ((_%h214193%_ _%h214183%_))
        (let _%loop214206%_ ((_%rest214209%_ _%lst214182%_))
          (let* ((_%$%rest214211214223%_ _%rest214209%_)
                 (_%$%else214214214231%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"bad property list -- uneven list"
                             _%lst214182%_)))))
            (let ((_%$%K214217214306%_
                   (lambda (_%rest214242%_ _%v214243%_ _%k214244%_)
                     (let* ((_%$%instance214245214247%_ _%h214193%_)
                            (_%key214250%_ _%k214244%_)
                            (_%value214253%_ _%v214243%_)
                            (_%key214265%_
                             (let ((_%owner214257%_ _%$%instance214245214247%_)
                                   (_%candidate214259%_ _%key214250%_))
                               ((let* ((_%obj214262%_ _%owner214257%_)
                                       (__method223198
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj214262%_
                                           '|[:0:]#Table::check-argument-0|))))
                                  (if __method223198
                                      (let ()
                                        (declare (not safe))
                                        (__method223198 _%obj214262%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj214262%_
                                                 '|[:0:]#Table::check-argument-0|))
                                        '#!void)))
                                _%candidate214259%_)))
                            (_%key214267%_ _%key214265%_)
                            (_%value214292%_
                             (let ((_%owner214284%_ _%$%instance214245214247%_)
                                   (_%candidate214286%_ _%value214253%_))
                               ((let* ((_%obj214289%_ _%owner214284%_)
                                       (__method223199
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj214289%_
                                           '|[:0:]#Table::check-argument-1|))))
                                  (if __method223199
                                      (let ()
                                        (declare (not safe))
                                        (__method223199 _%obj214289%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj214289%_
                                                 '|[:0:]#Table::check-argument-1|))
                                        '#!void)))
                                _%candidate214286%_)))
                            (_%value214294%_ _%value214292%_))
                       (declare (not safe))
                       (let ((_%object214298214303%_
                              (##unchecked-structure-ref
                               _%$%instance214245214247%_
                               '1
                               '#f
                               'set!))
                             (_%method214299214304%_
                              (##unchecked-structure-ref
                               _%$%instance214245214247%_
                               '9
                               '#f
                               'set!)))
                         (_%method214299214304%_
                          _%object214298214303%_
                          _%key214267%_
                          _%value214294%_)))
                     (let ()
                       (declare (not safe))
                       (_%loop214206%_ _%rest214242%_))))
                  (_%$%K214216214236%_ (lambda () _%h214193%_)))
              (let ((_%$%try-match214213214239%_
                     (lambda ()
                       (if (null? _%$%rest214211214223%_)
                           (let () (declare (not safe)) (_%$%K214216214236%_))
                           (let ()
                             (declare (not safe))
                             (_%$%else214214214231%_))))))
                (if (pair? _%$%rest214211214223%_)
                    (let ((_%$%tl214219214311%_ (##cdr _%$%rest214211214223%_))
                          (_%$%hd214218214309%_
                           (##car _%$%rest214211214223%_)))
                      (if (pair? _%$%tl214219214311%_)
                          (let ((_%$%tl214221214318%_
                                 (##cdr _%$%tl214219214311%_))
                                (_%$%hd214220214316%_
                                 (##car _%$%tl214219214311%_)))
                            (let ((_%k214314%_ _%$%hd214218214309%_)
                                  (_%v214321%_ _%$%hd214220214316%_)
                                  (_%rest214323%_ _%$%tl214221214318%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K214217214306%_
                                 _%rest214323%_
                                 _%v214321%_
                                 _%k214314%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else214214214231%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match214213214239%_))))))))))
  (define plist->hash-table!
    (lambda (_%lst214155%_ _%h214156%_)
      (if (##structure-instance-of? _%h214156%_ 'Table::template::t)
          (let ()
            (declare (not safe))
            (__plist->hash-table! _%lst214155%_ _%h214156%_))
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
               _%h214156%_))
            '#!void))))
  (define _%__$%fill-typed-plist!208043208060%_
    (lambda (_%lst214049%_ _%h214050%_)
      (let* ((_%lst214060%_ _%lst214049%_) (_%h214065%_ _%h214050%_))
        (let _%loop214076%_ ((_%rest214079%_ _%lst214060%_))
          (let* ((_%$%rest214081214093%_ _%rest214079%_)
                 (_%$%else214084214101%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"bad property list -- uneven list"
                             _%lst214060%_)))))
            (let ((_%$%K214087214133%_
                   (lambda (_%rest214112%_ _%v214113%_ _%k214114%_)
                     (let* ((_%$%self206173214116%_ _%h214065%_)
                            (_%key214119%_ _%k214114%_)
                            (_%value214122%_ _%v214113%_))
                       (declare (not safe))
                       (let ((_%object214125214130%_
                              (##unchecked-structure-ref
                               _%$%self206173214116%_
                               '1
                               '#f
                               'set!))
                             (_%method214126214131%_
                              (##unchecked-structure-ref
                               _%$%self206173214116%_
                               '9
                               '#f
                               'set!)))
                         (_%method214126214131%_
                          _%object214125214130%_
                          _%key214119%_
                          _%value214122%_)))
                     (let ()
                       (declare (not safe))
                       (_%loop214076%_ _%rest214112%_))))
                  (_%$%K214086214106%_ (lambda () _%h214065%_)))
              (let ((_%$%try-match214083214109%_
                     (lambda ()
                       (if (null? _%$%rest214081214093%_)
                           (let () (declare (not safe)) (_%$%K214086214106%_))
                           (let ()
                             (declare (not safe))
                             (_%$%else214084214101%_))))))
                (if (pair? _%$%rest214081214093%_)
                    (let ((_%$%tl214089214138%_ (##cdr _%$%rest214081214093%_))
                          (_%$%hd214088214136%_
                           (##car _%$%rest214081214093%_)))
                      (if (pair? _%$%tl214089214138%_)
                          (let ((_%$%tl214091214145%_
                                 (##cdr _%$%tl214089214138%_))
                                (_%$%hd214090214143%_
                                 (##car _%$%tl214089214138%_)))
                            (let ((_%k214141%_ _%$%hd214088214136%_)
                                  (_%v214148%_ _%$%hd214090214143%_)
                                  (_%rest214150%_ _%$%tl214091214145%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K214087214133%_
                                 _%rest214150%_
                                 _%v214148%_
                                 _%k214141%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else214084214101%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match214083214109%_))))))))))
  (define _%$%fill-typed-plist!208043208062%_
    (lambda (_%lst214020%_ _%h214021%_)
      (let* ((_%lst214031%_ _%lst214020%_) (_%h214036%_ _%h214021%_))
        (declare (not safe))
        (_%__$%fill-typed-plist!208043208060%_ _%lst214031%_ _%h214036%_))))
  (define __list->hash-table
    (lambda (_%lst213970%_ . _%args213971%_)
      (let ((_%h213990%_
             (let ((_g223200_ (##apply make-hash-storage _%args213971%_)))
               (if (##structure-direct-instance-of? _g223200_ 'HashTable::t)
                   _g223200_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223200_))))))
        (let* ((_%lst214001%_ _%lst213970%_) (_%h214004%_ _%h213990%_))
          (declare (not safe))
          (__list->hash-table! _%lst214001%_ _%h214004%_))
        _%h213990%_)))
  (define list->hash-table
    (lambda (_%lst213949%_ . _%args213951%_)
      (##apply __list->hash-table _%lst213949%_ _%args213951%_)))
  (define __list->hash-table-eq
    (lambda (_%lst213902%_ . _%args213903%_)
      (let ((_%h213922%_
             (let ((_g223201_
                    (##apply make-hash-storage 'test: eq? _%args213903%_)))
               (if (##structure-direct-instance-of? _g223201_ 'HashTable::t)
                   _g223201_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223201_))))))
        (let* ((_%lst213933%_ _%lst213902%_) (_%h213936%_ _%h213922%_))
          (declare (not safe))
          (__list->hash-table! _%lst213933%_ _%h213936%_))
        _%h213922%_)))
  (define list->hash-table-eq
    (lambda (_%lst213881%_ . _%args213883%_)
      (##apply __list->hash-table-eq _%lst213881%_ _%args213883%_)))
  (define __list->hash-table-eqv
    (lambda (_%lst213834%_ . _%args213835%_)
      (let ((_%h213854%_
             (let ((_g223202_
                    (##apply make-hash-storage 'test: eqv? _%args213835%_)))
               (if (##structure-direct-instance-of? _g223202_ 'HashTable::t)
                   _g223202_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223202_))))))
        (let* ((_%lst213865%_ _%lst213834%_) (_%h213868%_ _%h213854%_))
          (declare (not safe))
          (__list->hash-table! _%lst213865%_ _%h213868%_))
        _%h213854%_)))
  (define list->hash-table-eqv
    (lambda (_%lst213813%_ . _%args213815%_)
      (##apply __list->hash-table-eqv _%lst213813%_ _%args213815%_)))
  (define __list->hash-table-symbolic
    (lambda (_%lst213766%_ . _%args213767%_)
      (let ((_%h213786%_
             (let ((_g223203_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             symbolic-hash
                             _%args213767%_)))
               (if (##structure-direct-instance-of?
                    _g223203_
                    'SymbolicTable::t)
                   _g223203_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g223203_))))))
        (let* ((_%lst213797%_ _%lst213766%_) (_%h213800%_ _%h213786%_))
          (declare (not safe))
          (__list->hash-table! _%lst213797%_ _%h213800%_))
        _%h213786%_)))
  (define list->hash-table-symbolic
    (lambda (_%lst213745%_ . _%args213747%_)
      (##apply __list->hash-table-symbolic _%lst213745%_ _%args213747%_)))
  (define __list->hash-table-string
    (lambda (_%lst213698%_ . _%args213699%_)
      (let ((_%h213718%_
             (let ((_g223204_
                    (##apply make-hash-storage
                             'test:
                             string=?
                             'hash:
                             string-hash
                             _%args213699%_)))
               (if (##structure-direct-instance-of? _g223204_ 'StringTable::t)
                   _g223204_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g223204_))))))
        (let* ((_%lst213729%_ _%lst213698%_) (_%h213732%_ _%h213718%_))
          (declare (not safe))
          (__list->hash-table! _%lst213729%_ _%h213732%_))
        _%h213718%_)))
  (define list->hash-table-string
    (lambda (_%lst213677%_ . _%args213679%_)
      (##apply __list->hash-table-string _%lst213677%_ _%args213679%_)))
  (define __list->hash-table-immediate
    (lambda (_%lst213630%_ . _%args213631%_)
      (let ((_%h213650%_
             (let ((_g223205_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             immediate-hash
                             _%args213631%_)))
               (if (##structure-direct-instance-of? _g223205_ 'HashTable::t)
                   _g223205_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223205_))))))
        (let* ((_%lst213661%_ _%lst213630%_) (_%h213664%_ _%h213650%_))
          (declare (not safe))
          (__list->hash-table! _%lst213661%_ _%h213664%_))
        _%h213650%_)))
  (define list->hash-table-immediate
    (lambda (_%lst213609%_ . _%args213611%_)
      (##apply __list->hash-table-immediate _%lst213609%_ _%args213611%_)))
  (define __plist->hash-table
    (lambda (_%lst213562%_ . _%args213563%_)
      (let ((_%h213582%_
             (let ((_g223206_ (##apply make-hash-storage _%args213563%_)))
               (if (##structure-direct-instance-of? _g223206_ 'HashTable::t)
                   _g223206_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223206_))))))
        (let* ((_%lst213593%_ _%lst213562%_) (_%h213596%_ _%h213582%_))
          (declare (not safe))
          (__plist->hash-table! _%lst213593%_ _%h213596%_))
        _%h213582%_)))
  (define plist->hash-table
    (lambda (_%lst213541%_ . _%args213543%_)
      (##apply __plist->hash-table _%lst213541%_ _%args213543%_)))
  (define __plist->hash-table-eq
    (lambda (_%lst213494%_ . _%args213495%_)
      (let ((_%h213514%_
             (let ((_g223207_
                    (##apply make-hash-storage 'test: eq? _%args213495%_)))
               (if (##structure-direct-instance-of? _g223207_ 'HashTable::t)
                   _g223207_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223207_))))))
        (let* ((_%lst213525%_ _%lst213494%_) (_%h213528%_ _%h213514%_))
          (declare (not safe))
          (__plist->hash-table! _%lst213525%_ _%h213528%_))
        _%h213514%_)))
  (define plist->hash-table-eq
    (lambda (_%lst213473%_ . _%args213475%_)
      (##apply __plist->hash-table-eq _%lst213473%_ _%args213475%_)))
  (define __plist->hash-table-eqv
    (lambda (_%lst213426%_ . _%args213427%_)
      (let ((_%h213446%_
             (let ((_g223208_
                    (##apply make-hash-storage 'test: eqv? _%args213427%_)))
               (if (##structure-direct-instance-of? _g223208_ 'HashTable::t)
                   _g223208_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223208_))))))
        (let* ((_%lst213457%_ _%lst213426%_) (_%h213460%_ _%h213446%_))
          (declare (not safe))
          (__plist->hash-table! _%lst213457%_ _%h213460%_))
        _%h213446%_)))
  (define plist->hash-table-eqv
    (lambda (_%lst213405%_ . _%args213407%_)
      (##apply __plist->hash-table-eqv _%lst213405%_ _%args213407%_)))
  (define __plist->hash-table-symbolic
    (lambda (_%lst213358%_ . _%args213359%_)
      (let ((_%h213378%_
             (let ((_g223209_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             symbolic-hash
                             _%args213359%_)))
               (if (##structure-direct-instance-of?
                    _g223209_
                    'SymbolicTable::t)
                   _g223209_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g223209_))))))
        (let* ((_%lst213389%_ _%lst213358%_) (_%h213392%_ _%h213378%_))
          (declare (not safe))
          (__plist->hash-table! _%lst213389%_ _%h213392%_))
        _%h213378%_)))
  (define plist->hash-table-symbolic
    (lambda (_%lst213337%_ . _%args213339%_)
      (##apply __plist->hash-table-symbolic _%lst213337%_ _%args213339%_)))
  (define __plist->hash-table-string
    (lambda (_%lst213290%_ . _%args213291%_)
      (let ((_%h213310%_
             (let ((_g223210_
                    (##apply make-hash-storage
                             'test:
                             string=?
                             'hash:
                             string-hash
                             _%args213291%_)))
               (if (##structure-direct-instance-of? _g223210_ 'StringTable::t)
                   _g223210_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g223210_))))))
        (let* ((_%lst213321%_ _%lst213290%_) (_%h213324%_ _%h213310%_))
          (declare (not safe))
          (__plist->hash-table! _%lst213321%_ _%h213324%_))
        _%h213310%_)))
  (define plist->hash-table-string
    (lambda (_%lst213269%_ . _%args213271%_)
      (##apply __plist->hash-table-string _%lst213269%_ _%args213271%_)))
  (define __plist->hash-table-immediate
    (lambda (_%lst213222%_ . _%args213223%_)
      (let ((_%h213242%_
             (let ((_g223211_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             immediate-hash
                             _%args213223%_)))
               (if (##structure-direct-instance-of? _g223211_ 'HashTable::t)
                   _g223211_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g223211_))))))
        (let* ((_%lst213253%_ _%lst213222%_) (_%h213256%_ _%h213242%_))
          (declare (not safe))
          (__plist->hash-table! _%lst213253%_ _%h213256%_))
        _%h213242%_)))
  (define plist->hash-table-immediate
    (lambda (_%lst213201%_ . _%args213203%_)
      (##apply __plist->hash-table-immediate _%lst213201%_ _%args213203%_)))
  (define __hash-length
    (lambda (_%h213165%_)
      (let* ((_%h213175%_ _%h213165%_)
             (_%$%instance213187213189%_ _%h213175%_))
        (declare (not safe))
        (let ((_%object213193213198%_
               (##unchecked-structure-ref
                _%$%instance213187213189%_
                '1
                '#f
                'length))
              (_%method213194213199%_
               (##unchecked-structure-ref
                _%$%instance213187213189%_
                '6
                '#f
                'length)))
          (_%method213194213199%_ _%object213193213198%_)))))
  (define hash-length
    (lambda (_%h213139%_)
      (if (##structure-instance-of? _%h213139%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-length _%h213139%_))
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
               _%h213139%_))
            '#!void))))
  (define __hash-ref__case0
    (lambda (_%h213064%_ _%key213065%_)
      (let* ((_%h213075%_ _%h213064%_)
             (_%key213080%_ _%key213065%_)
             (_%result213133%_
              (let* ((_%$%instance213090213092%_ _%h213075%_)
                     (_%key213095%_ _%key213080%_)
                     (_%default213098%_ absent-obj)
                     (_%key213110%_
                      (let ((_%owner213102%_ _%$%instance213090213092%_)
                            (_%candidate213104%_ _%key213095%_))
                        _%candidate213104%_))
                     (_%key213112%_ _%key213110%_)
                     (_%default213122%_ _%default213098%_))
                (declare (not safe))
                (let ((_%object213125213130%_
                       (##unchecked-structure-ref
                        _%$%instance213090213092%_
                        '1
                        '#f
                        'ref))
                      (_%method213126213131%_
                       (##unchecked-structure-ref
                        _%$%instance213090213092%_
                        '8
                        '#f
                        'ref)))
                  (_%method213126213131%_
                   _%object213125213130%_
                   _%key213112%_
                   _%default213122%_)))))
        (if (eq? _%result213133%_ (macro-absent-obj))
            (raise-unbound-key-error
             'hash-ref
             '"unknown hash key"
             'hash:
             _%h213075%_
             'key:
             _%key213080%_)
            _%result213133%_))))
  (define hash-ref__case0
    (lambda (_%h213022%_ _%key213023%_)
      (if (##structure-instance-of? _%h213022%_ 'Table::template::t)
          (let* ((_%key213039%_ _%key213023%_)
                 (_%key213051%_
                  (let ((_%owner213043%_ _%h213022%_)
                        (_%candidate213045%_ _%key213039%_))
                    ((let* ((_%obj213048%_ _%owner213043%_)
                            (__method223212
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj213048%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method223212
                           (let ()
                             (declare (not safe))
                             (__method223212 _%obj213048%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj213048%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate213045%_))))
            (declare (not safe))
            (__hash-ref__case0 _%h213022%_ _%key213051%_))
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
               _%h213022%_))
            '#!void))))
  (define __hash-ref__case1
    (lambda (_%h212942%_ _%key212943%_ _%default212944%_)
      (let* ((_%h212954%_ _%h212942%_)
             (_%key212959%_ _%key212943%_)
             (_%default212962%_ _%default212944%_)
             (_%value213015%_
              (let* ((_%$%instance212972212974%_ _%h212954%_)
                     (_%key212977%_ _%key212959%_)
                     (_%default212980%_ _%default212962%_)
                     (_%key212992%_
                      (let ((_%owner212984%_ _%$%instance212972212974%_)
                            (_%candidate212986%_ _%key212977%_))
                        _%candidate212986%_))
                     (_%key212994%_ _%key212992%_)
                     (_%default213004%_ _%default212980%_))
                (declare (not safe))
                (let ((_%object213007213012%_
                       (##unchecked-structure-ref
                        _%$%instance212972212974%_
                        '1
                        '#f
                        'ref))
                      (_%method213008213013%_
                       (##unchecked-structure-ref
                        _%$%instance212972212974%_
                        '8
                        '#f
                        'ref)))
                  (_%method213008213013%_
                   _%object213007213012%_
                   _%key212994%_
                   _%default213004%_)))))
        (if (eq? _%value213015%_ (macro-absent-obj))
            (raise-unbound-key-error
             'hash-ref
             '"unknown hash key"
             'hash:
             _%h212954%_
             'key:
             _%key212959%_)
            _%value213015%_))))
  (define hash-ref__case1
    (lambda (_%h212896%_ _%key212897%_ _%default212898%_)
      (if (##structure-instance-of? _%h212896%_ 'Table::template::t)
          (let* ((_%key212914%_ _%key212897%_)
                 (_%default212917%_ _%default212898%_)
                 (_%key212929%_
                  (let ((_%owner212921%_ _%h212896%_)
                        (_%candidate212923%_ _%key212914%_))
                    ((let* ((_%obj212926%_ _%owner212921%_)
                            (__method223213
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj212926%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method223213
                           (let ()
                             (declare (not safe))
                             (__method223213 _%obj212926%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj212926%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate212923%_))))
            (declare (not safe))
            (__hash-ref__case1 _%h212896%_ _%key212929%_ _%default212917%_))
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
               _%h212896%_))
            '#!void))))
  (define hash-ref__0
    (lambda (_%$%arg209446212812%_ _%$%arg209447212813%_)
      (let* ((_%h212824%_ _%$%arg209446212812%_)
             (_%key212827%_ _%$%arg209447212813%_))
        (if (##structure-instance-of? _%h212824%_ 'Table::template::t)
            (let ((_%key212848%_
                   (let ((_%owner212840%_ _%h212824%_)
                         (_%candidate212842%_ _%key212827%_))
                     ((let* ((_%obj212845%_ _%owner212840%_)
                             (__method223214
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj212845%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method223214
                            (let ()
                              (declare (not safe))
                              (__method223214 _%obj212845%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj212845%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate212842%_))))
              (declare (not safe))
              (__hash-ref__case0 _%h212824%_ _%key212848%_))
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
                 _%h212824%_))
              '#!void)))))
  (define hash-ref__1
    (lambda (_%$%arg209448212850%_ _%$%arg209449212851%_ _%$%arg209450212852%_)
      (let* ((_%h212862%_ _%$%arg209448212850%_)
             (_%key212865%_ _%$%arg209449212851%_)
             (_%default212868%_ _%$%arg209450212852%_))
        (if (##structure-instance-of? _%h212862%_ 'Table::template::t)
            (let ((_%key212890%_
                   (let ((_%owner212882%_ _%h212862%_)
                         (_%candidate212884%_ _%key212865%_))
                     ((let* ((_%obj212887%_ _%owner212882%_)
                             (__method223215
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj212887%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method223215
                            (let ()
                              (declare (not safe))
                              (__method223215 _%obj212887%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj212887%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate212884%_))))
              (declare (not safe))
              (__hash-ref__case1 _%h212862%_ _%key212890%_ _%default212868%_))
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
                 _%h212862%_))
              '#!void)))))
  (define hash-ref
    (lambda (_g223326_ _g223327_ #!optional (_g223328_ '#!missing-argument))
      (cond ((##eq? _g223328_ '#!missing-argument)
             (hash-ref__0 _g223326_ _g223327_))
            (else (hash-ref__1 _g223326_ _g223327_ _g223328_)))))
  (define __hash-get
    (lambda (_%h212739%_ _%key212740%_)
      (let* ((_%h212750%_ _%h212739%_)
             (_%key212755%_ _%key212740%_)
             (_%$%instance212765212767%_ _%h212750%_)
             (_%key212770%_ _%key212755%_)
             (_%default212773%_ '#f)
             (_%key212785%_
              (let ((_%owner212777%_ _%$%instance212765212767%_)
                    (_%candidate212779%_ _%key212770%_))
                _%candidate212779%_))
             (_%key212787%_ _%key212785%_)
             (_%default212797%_ _%default212773%_))
        (declare (not safe))
        (let ((_%object212800212805%_
               (##unchecked-structure-ref
                _%$%instance212765212767%_
                '1
                '#f
                'ref))
              (_%method212801212806%_
               (##unchecked-structure-ref
                _%$%instance212765212767%_
                '8
                '#f
                'ref)))
          (_%method212801212806%_
           _%object212800212805%_
           _%key212787%_
           _%default212797%_)))))
  (define hash-get
    (lambda (_%h212698%_ _%key212699%_)
      (if (##structure-instance-of? _%h212698%_ 'Table::template::t)
          (let* ((_%key212715%_ _%key212699%_)
                 (_%key212727%_
                  (let ((_%owner212719%_ _%h212698%_)
                        (_%candidate212721%_ _%key212715%_))
                    ((let* ((_%obj212724%_ _%owner212719%_)
                            (__method223216
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj212724%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method223216
                           (let ()
                             (declare (not safe))
                             (__method223216 _%obj212724%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj212724%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate212721%_))))
            (declare (not safe))
            (__hash-get _%h212698%_ _%key212727%_))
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
               _%h212698%_))
            '#!void))))
  (define __hash-put!
    (lambda (_%h212611%_ _%key212612%_ _%value212613%_)
      (let* ((_%h212623%_ _%h212611%_)
             (_%key212628%_ _%key212612%_)
             (_%value212631%_ _%value212613%_)
             (_%$%instance212641212643%_ _%h212623%_)
             (_%key212646%_ _%key212628%_)
             (_%value212649%_ _%value212631%_)
             (_%key212661%_
              (let ((_%owner212653%_ _%$%instance212641212643%_)
                    (_%candidate212655%_ _%key212646%_))
                _%candidate212655%_))
             (_%key212663%_ _%key212661%_)
             (_%value212681%_
              (let ((_%owner212673%_ _%$%instance212641212643%_)
                    (_%candidate212675%_ _%value212649%_))
                _%candidate212675%_))
             (_%value212683%_ _%value212681%_))
        (declare (not safe))
        (let ((_%object212687212692%_
               (##unchecked-structure-ref
                _%$%instance212641212643%_
                '1
                '#f
                'set!))
              (_%method212688212693%_
               (##unchecked-structure-ref
                _%$%instance212641212643%_
                '9
                '#f
                'set!)))
          (_%method212688212693%_
           _%object212687212692%_
           _%key212663%_
           _%value212683%_)))))
  (define hash-put!
    (lambda (_%h212555%_ _%key212556%_ _%value212557%_)
      (if (##structure-instance-of? _%h212555%_ 'Table::template::t)
          (let* ((_%key212573%_ _%key212556%_)
                 (_%value212576%_ _%value212557%_)
                 (_%key212588%_
                  (let ((_%owner212580%_ _%h212555%_)
                        (_%candidate212582%_ _%key212573%_))
                    ((let* ((_%obj212585%_ _%owner212580%_)
                            (__method223217
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj212585%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method223217
                           (let ()
                             (declare (not safe))
                             (__method223217 _%obj212585%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj212585%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate212582%_)))
                 (_%value212598%_
                  (let ((_%owner212590%_ _%h212555%_)
                        (_%candidate212592%_ _%value212576%_))
                    ((let* ((_%obj212595%_ _%owner212590%_)
                            (__method223218
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj212595%_
                                '|[:0:]#Table::check-argument-1|))))
                       (if __method223218
                           (let ()
                             (declare (not safe))
                             (__method223218 _%obj212595%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj212595%_
                                      '|[:0:]#Table::check-argument-1|))
                             '#!void)))
                     _%candidate212592%_))))
            (declare (not safe))
            (__hash-put! _%h212555%_ _%key212588%_ _%value212598%_))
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
               _%h212555%_))
            '#!void))))
  (define __hash-update!__case0
    (lambda (_%h212450%_ _%key212451%_ _%update212452%_)
      (let* ((_%h212463%_ _%h212450%_)
             (_%key212468%_ _%key212451%_)
             (_%update212471%_ _%update212452%_)
             (_%$%instance212481212484%_ _%h212463%_)
             (_%key212487%_ _%key212468%_)
             (_%proc212490%_ _%update212471%_)
             (_%default212493%_ '#!void)
             (_%key212505%_
              (let ((_%owner212497%_ _%$%instance212481212484%_)
                    (_%candidate212499%_ _%key212487%_))
                _%candidate212499%_))
             (_%key212507%_ _%key212505%_)
             (_%proc212535%_
              (begin
                (let ((_%val212518%_ _%proc212490%_)) _%val212518%_)
                (let ((_%owner212521%_ _%$%instance212481212484%_)
                      (_%candidate212523%_ _%proc212490%_))
                  _%candidate212523%_)))
             (_%proc212537%_ _%proc212535%_)
             (_%default212541%_ _%default212493%_))
        (declare (not safe))
        (let ((_%object212544212549%_
               (##unchecked-structure-ref
                _%$%instance212481212484%_
                '1
                '#f
                'update!))
              (_%method212545212550%_
               (##unchecked-structure-ref
                _%$%instance212481212484%_
                '10
                '#f
                'update!)))
          (_%method212545212550%_
           _%object212544212549%_
           _%key212507%_
           _%proc212537%_
           _%default212541%_)))))
  (define hash-update!__case0
    (lambda (_%h212384%_ _%key212385%_ _%update212386%_)
      (if (##structure-instance-of? _%h212384%_ 'Table::template::t)
          (let ((_%key212403%_ _%key212385%_))
            (if (procedure? _%update212386%_)
                (let* ((_%update212407%_ _%update212386%_)
                       (_%key212420%_
                        (let ((_%owner212412%_ _%h212384%_)
                              (_%candidate212414%_ _%key212403%_))
                          ((let* ((_%obj212417%_ _%owner212412%_)
                                  (__method223219
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj212417%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method223219
                                 (let ()
                                   (declare (not safe))
                                   (__method223219 _%obj212417%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj212417%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate212414%_)))
                       (_%update212436%_
                        (let ((_%owner212422%_ _%h212384%_)
                              (_%candidate212424%_ _%update212407%_))
                          (let ((_%check212430%_
                                 (let* ((_%obj212427%_ _%owner212422%_)
                                        (__method223220
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj212427%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method223220
                                       (let ()
                                         (declare (not safe))
                                         (__method223220 _%obj212427%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj212427%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check212430%_ identity)
                                _%candidate212424%_
                                (lambda (_%$%arg212395212433%_)
                                  (_%check212430%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate212424%_
                                      _%$%arg212395212433%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case0
                   _%h212384%_
                   _%key212420%_
                   _%update212436%_))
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
                     _%update212386%_))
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
               _%h212384%_))
            '#!void))))
  (define __hash-update!__case1
    (lambda (_%h212274%_ _%key212275%_ _%update212276%_ _%default212277%_)
      (let* ((_%h212288%_ _%h212274%_)
             (_%key212293%_ _%key212275%_)
             (_%update212296%_ _%update212276%_)
             (_%default212299%_ _%default212277%_)
             (_%$%instance212309212312%_ _%h212288%_)
             (_%key212315%_ _%key212293%_)
             (_%proc212318%_ _%update212296%_)
             (_%default212321%_ _%default212299%_)
             (_%key212333%_
              (let ((_%owner212325%_ _%$%instance212309212312%_)
                    (_%candidate212327%_ _%key212315%_))
                _%candidate212327%_))
             (_%key212335%_ _%key212333%_)
             (_%proc212363%_
              (begin
                (let ((_%val212346%_ _%proc212318%_)) _%val212346%_)
                (let ((_%owner212349%_ _%$%instance212309212312%_)
                      (_%candidate212351%_ _%proc212318%_))
                  _%candidate212351%_)))
             (_%proc212365%_ _%proc212363%_)
             (_%default212369%_ _%default212321%_))
        (declare (not safe))
        (let ((_%object212372212377%_
               (##unchecked-structure-ref
                _%$%instance212309212312%_
                '1
                '#f
                'update!))
              (_%method212373212378%_
               (##unchecked-structure-ref
                _%$%instance212309212312%_
                '10
                '#f
                'update!)))
          (_%method212373212378%_
           _%object212372212377%_
           _%key212335%_
           _%proc212365%_
           _%default212369%_)))))
  (define hash-update!__case1
    (lambda (_%h212204%_ _%key212205%_ _%update212206%_ _%default212207%_)
      (if (##structure-instance-of? _%h212204%_ 'Table::template::t)
          (let ((_%key212224%_ _%key212205%_))
            (if (procedure? _%update212206%_)
                (let* ((_%update212228%_ _%update212206%_)
                       (_%default212232%_ _%default212207%_)
                       (_%key212244%_
                        (let ((_%owner212236%_ _%h212204%_)
                              (_%candidate212238%_ _%key212224%_))
                          ((let* ((_%obj212241%_ _%owner212236%_)
                                  (__method223221
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj212241%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method223221
                                 (let ()
                                   (declare (not safe))
                                   (__method223221 _%obj212241%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj212241%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate212238%_)))
                       (_%update212260%_
                        (let ((_%owner212246%_ _%h212204%_)
                              (_%candidate212248%_ _%update212228%_))
                          (let ((_%check212254%_
                                 (let* ((_%obj212251%_ _%owner212246%_)
                                        (__method223222
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj212251%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method223222
                                       (let ()
                                         (declare (not safe))
                                         (__method223222 _%obj212251%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj212251%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check212254%_ identity)
                                _%candidate212248%_
                                (lambda (_%$%arg212216212257%_)
                                  (_%check212254%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate212248%_
                                      _%$%arg212216212257%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case1
                   _%h212204%_
                   _%key212244%_
                   _%update212260%_
                   _%default212232%_))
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
                     _%update212206%_))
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
               _%h212204%_))
            '#!void))))
  (define hash-update!__0
    (lambda (_%$%arg209674212074%_ _%$%arg209675212075%_ _%$%arg209676212076%_)
      (let* ((_%h212087%_ _%$%arg209674212074%_)
             (_%key212090%_ _%$%arg209675212075%_)
             (_%update212093%_ _%$%arg209676212076%_))
        (if (##structure-instance-of? _%h212087%_ 'Table::template::t)
            (if (procedure? _%update212093%_)
                (let* ((_%key212117%_
                        (let ((_%owner212109%_ _%h212087%_)
                              (_%candidate212111%_ _%key212090%_))
                          ((let* ((_%obj212114%_ _%owner212109%_)
                                  (__method223223
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj212114%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method223223
                                 (let ()
                                   (declare (not safe))
                                   (__method223223 _%obj212114%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj212114%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate212111%_)))
                       (_%update212133%_
                        (let ((_%owner212119%_ _%h212087%_)
                              (_%candidate212121%_ _%update212093%_))
                          (let ((_%check212127%_
                                 (let* ((_%obj212124%_ _%owner212119%_)
                                        (__method223224
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj212124%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method223224
                                       (let ()
                                         (declare (not safe))
                                         (__method223224 _%obj212124%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj212124%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check212127%_ identity)
                                _%candidate212121%_
                                (lambda (_%$%arg212096212130%_)
                                  (_%check212127%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate212121%_
                                      _%$%arg212096212130%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case0
                   _%h212087%_
                   _%key212117%_
                   _%update212133%_))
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
                     _%update212093%_))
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
                 _%h212087%_))
              '#!void)))))
  (define hash-update!__1
    (lambda (_%$%arg209677212135%_
             _%$%arg209678212136%_
             _%$%arg209679212137%_
             _%$%arg209680212138%_)
      (let* ((_%h212148%_ _%$%arg209677212135%_)
             (_%key212151%_ _%$%arg209678212136%_)
             (_%update212154%_ _%$%arg209679212137%_)
             (_%default212157%_ _%$%arg209680212138%_))
        (if (##structure-instance-of? _%h212148%_ 'Table::template::t)
            (if (procedure? _%update212154%_)
                (let* ((_%key212182%_
                        (let ((_%owner212174%_ _%h212148%_)
                              (_%candidate212176%_ _%key212151%_))
                          ((let* ((_%obj212179%_ _%owner212174%_)
                                  (__method223225
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj212179%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method223225
                                 (let ()
                                   (declare (not safe))
                                   (__method223225 _%obj212179%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj212179%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate212176%_)))
                       (_%update212198%_
                        (let ((_%owner212184%_ _%h212148%_)
                              (_%candidate212186%_ _%update212154%_))
                          (let ((_%check212192%_
                                 (let* ((_%obj212189%_ _%owner212184%_)
                                        (__method223226
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj212189%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method223226
                                       (let ()
                                         (declare (not safe))
                                         (__method223226 _%obj212189%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj212189%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check212192%_ identity)
                                _%candidate212186%_
                                (lambda (_%$%arg212160212195%_)
                                  (_%check212192%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate212186%_
                                      _%$%arg212160212195%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case1
                   _%h212148%_
                   _%key212182%_
                   _%update212198%_
                   _%default212157%_))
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
                     _%update212154%_))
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
                 _%h212148%_))
              '#!void)))))
  (define hash-update!
    (lambda (_g223329_
             _g223330_
             _g223331_
             #!optional
             (_g223332_ '#!missing-argument))
      (cond ((##eq? _g223332_ '#!missing-argument)
             (hash-update!__0 _g223329_ _g223330_ _g223331_))
            (else (hash-update!__1 _g223329_ _g223330_ _g223331_ _g223332_)))))
  (define __hash-remove!
    (lambda (_%h212008%_ _%key212009%_)
      (let* ((_%h212019%_ _%h212008%_)
             (_%key212024%_ _%key212009%_)
             (_%$%instance212034212036%_ _%h212019%_)
             (_%key212039%_ _%key212024%_)
             (_%key212051%_
              (let ((_%owner212043%_ _%$%instance212034212036%_)
                    (_%candidate212045%_ _%key212039%_))
                _%candidate212045%_))
             (_%key212053%_ _%key212051%_))
        (declare (not safe))
        (let ((_%object212062212067%_
               (##unchecked-structure-ref
                _%$%instance212034212036%_
                '1
                '#f
                'delete!))
              (_%method212063212068%_
               (##unchecked-structure-ref
                _%$%instance212034212036%_
                '4
                '#f
                'delete!)))
          (_%method212063212068%_ _%object212062212067%_ _%key212053%_)))))
  (define hash-remove!
    (lambda (_%h211967%_ _%key211968%_)
      (if (##structure-instance-of? _%h211967%_ 'Table::template::t)
          (let* ((_%key211984%_ _%key211968%_)
                 (_%key211996%_
                  (let ((_%owner211988%_ _%h211967%_)
                        (_%candidate211990%_ _%key211984%_))
                    ((let* ((_%obj211993%_ _%owner211988%_)
                            (__method223227
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj211993%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method223227
                           (let ()
                             (declare (not safe))
                             (__method223227 _%obj211993%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj211993%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate211990%_))))
            (declare (not safe))
            (__hash-remove! _%h211967%_ _%key211996%_))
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
               _%h211967%_))
            '#!void))))
  (define __hash-key?
    (lambda (_%h211895%_ _%key211896%_)
      (let* ((_%h211906%_ _%h211895%_) (_%key211911%_ _%key211896%_))
        (not (eq? (let* ((_%$%instance211921211923%_ _%h211906%_)
                         (_%key211926%_ _%key211911%_)
                         (_%default211929%_ absent-value)
                         (_%key211941%_
                          (let ((_%owner211933%_ _%$%instance211921211923%_)
                                (_%candidate211935%_ _%key211926%_))
                            _%candidate211935%_))
                         (_%key211943%_ _%key211941%_)
                         (_%default211953%_ _%default211929%_))
                    (declare (not safe))
                    (let ((_%object211956211961%_
                           (##unchecked-structure-ref
                            _%$%instance211921211923%_
                            '1
                            '#f
                            'ref))
                          (_%method211957211962%_
                           (##unchecked-structure-ref
                            _%$%instance211921211923%_
                            '8
                            '#f
                            'ref)))
                      (_%method211957211962%_
                       _%object211956211961%_
                       _%key211943%_
                       _%default211953%_)))
                  absent-value)))))
  (define hash-key?
    (lambda (_%h211854%_ _%key211855%_)
      (if (##structure-instance-of? _%h211854%_ 'Table::template::t)
          (let* ((_%key211871%_ _%key211855%_)
                 (_%key211883%_
                  (let ((_%owner211875%_ _%h211854%_)
                        (_%candidate211877%_ _%key211871%_))
                    ((let* ((_%obj211880%_ _%owner211875%_)
                            (__method223228
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj211880%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method223228
                           (let ()
                             (declare (not safe))
                             (__method223228 _%obj211880%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj211880%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate211877%_))))
            (declare (not safe))
            (__hash-key? _%h211854%_ _%key211883%_))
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
               _%h211854%_))
            '#!void))))
  (define __hash->list
    (lambda (_%h211792%_)
      (let* ((_%h211802%_ _%h211792%_) (_%lst211815%_ '()))
        (let* ((_%$%instance211816211818%_ _%h211802%_)
               (_%proc211824%_
                (lambda (_%k211821%_ _%v211822%_)
                  (set! _%lst211815%_
                        (cons (cons _%k211821%_ _%v211822%_) _%lst211815%_))))
               (_%proc211831%_
                (let ((_%val211828%_ _%proc211824%_)) _%val211828%_))
               (_%proc211833%_ _%proc211831%_))
          (declare (not safe))
          (let ((_%object211843211848%_
                 (##unchecked-structure-ref
                  _%$%instance211816211818%_
                  '1
                  '#f
                  'for-each))
                (_%method211844211849%_
                 (##unchecked-structure-ref
                  _%$%instance211816211818%_
                  '5
                  '#f
                  'for-each)))
            (_%method211844211849%_ _%object211843211848%_ _%proc211833%_)))
        _%lst211815%_)))
  (define hash->list
    (lambda (_%h211766%_)
      (if (##structure-instance-of? _%h211766%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash->list _%h211766%_))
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
               _%h211766%_))
            '#!void))))
  (define __hash->plist
    (lambda (_%h211704%_)
      (let* ((_%h211714%_ _%h211704%_) (_%lst211727%_ '()))
        (let* ((_%$%instance211728211730%_ _%h211714%_)
               (_%proc211736%_
                (lambda (_%k211733%_ _%v211734%_)
                  (set! _%lst211727%_
                        (cons _%k211733%_ (cons _%v211734%_ _%lst211727%_)))))
               (_%proc211743%_
                (let ((_%val211740%_ _%proc211736%_)) _%val211740%_))
               (_%proc211745%_ _%proc211743%_))
          (declare (not safe))
          (let ((_%object211755211760%_
                 (##unchecked-structure-ref
                  _%$%instance211728211730%_
                  '1
                  '#f
                  'for-each))
                (_%method211756211761%_
                 (##unchecked-structure-ref
                  _%$%instance211728211730%_
                  '5
                  '#f
                  'for-each)))
            (_%method211756211761%_ _%object211755211760%_ _%proc211745%_)))
        _%lst211727%_)))
  (define hash->plist
    (lambda (_%h211678%_)
      (if (##structure-instance-of? _%h211678%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash->plist _%h211678%_))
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
               _%h211678%_))
            '#!void))))
  (define __hash-for-each
    (lambda (_%proc211618%_ _%h211619%_)
      (let* ((_%proc211629%_ _%proc211618%_)
             (_%h211634%_ _%h211619%_)
             (_%$%instance211644211646%_ _%h211634%_)
             (_%proc211649%_ _%proc211629%_)
             (_%proc211656%_
              (let ((_%val211653%_ _%proc211649%_)) _%val211653%_))
             (_%proc211658%_ _%proc211656%_))
        (declare (not safe))
        (let ((_%object211667211672%_
               (##unchecked-structure-ref
                _%$%instance211644211646%_
                '1
                '#f
                'for-each))
              (_%method211668211673%_
               (##unchecked-structure-ref
                _%$%instance211644211646%_
                '5
                '#f
                'for-each)))
          (_%method211668211673%_ _%object211667211672%_ _%proc211658%_)))))
  (define hash-for-each
    (lambda (_%proc211586%_ _%h211587%_)
      (if (procedure? _%proc211586%_)
          (let ((_%proc211598%_ _%proc211586%_))
            (if (##structure-instance-of? _%h211587%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-for-each _%proc211598%_ _%h211587%_))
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
                     _%h211587%_))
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
               _%proc211586%_))
            '#!void))))
  (define __hash-map
    (lambda (_%proc211520%_ _%h211521%_)
      (let* ((_%proc211531%_ _%proc211520%_)
             (_%h211536%_ _%h211521%_)
             (_%result211547%_ '()))
        (let* ((_%$%instance211548211550%_ _%h211536%_)
               (_%proc211556%_
                (lambda (_%k211553%_ _%v211554%_)
                  (set! _%result211547%_
                        (cons (let ()
                                (declare (not safe))
                                (_%proc211531%_ _%k211553%_ _%v211554%_))
                              _%result211547%_))))
               (_%proc211563%_
                (let ((_%val211560%_ _%proc211556%_)) _%val211560%_))
               (_%proc211565%_ _%proc211563%_))
          (declare (not safe))
          (let ((_%object211575211580%_
                 (##unchecked-structure-ref
                  _%$%instance211548211550%_
                  '1
                  '#f
                  'for-each))
                (_%method211576211581%_
                 (##unchecked-structure-ref
                  _%$%instance211548211550%_
                  '5
                  '#f
                  'for-each)))
            (_%method211576211581%_ _%object211575211580%_ _%proc211565%_)))
        _%result211547%_)))
  (define hash-map
    (lambda (_%proc211487%_ _%h211488%_)
      (if (procedure? _%proc211487%_)
          (let ((_%proc211499%_ _%proc211487%_))
            (if (##structure-instance-of? _%h211488%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-map _%proc211499%_ _%h211488%_))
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
                     _%h211488%_))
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
               _%proc211487%_))
            '#!void))))
  (define __hash-fold
    (lambda (_%proc211416%_ _%iv211417%_ _%h211418%_)
      (let* ((_%proc211428%_ _%proc211416%_)
             (_%iv211433%_ _%iv211417%_)
             (_%h211436%_ _%h211418%_)
             (_%result211447%_ _%iv211433%_))
        (let* ((_%$%instance211451211453%_ _%h211436%_)
               (_%proc211459%_
                (lambda (_%k211456%_ _%v211457%_)
                  (set! _%result211447%_
                        (let ()
                          (declare (not safe))
                          (_%proc211428%_
                           _%k211456%_
                           _%v211457%_
                           _%result211447%_)))))
               (_%proc211466%_
                (let ((_%val211463%_ _%proc211459%_)) _%val211463%_))
               (_%proc211468%_ _%proc211466%_))
          (declare (not safe))
          (let ((_%object211475211480%_
                 (##unchecked-structure-ref
                  _%$%instance211451211453%_
                  '1
                  '#f
                  'for-each))
                (_%method211476211481%_
                 (##unchecked-structure-ref
                  _%$%instance211451211453%_
                  '5
                  '#f
                  'for-each)))
            (_%method211476211481%_ _%object211475211480%_ _%proc211468%_)))
        _%result211447%_)))
  (define hash-fold
    (lambda (_%proc211378%_ _%iv211379%_ _%h211380%_)
      (if (procedure? _%proc211378%_)
          (let* ((_%proc211391%_ _%proc211378%_) (_%iv211397%_ _%iv211379%_))
            (if (##structure-instance-of? _%h211380%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-fold _%proc211391%_ _%iv211397%_ _%h211380%_))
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
                     _%h211380%_))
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
               _%proc211378%_))
            '#!void))))
  (define __hash-find__case0
    (lambda (_%proc211313%_ _%h211314%_)
      (let* ((_%proc211324%_ _%proc211313%_)
             (_%h211329%_ _%h211314%_)
             (_%proc211351%_ _%proc211324%_)
             (_%h211354%_ _%h211329%_)
             (_%default-value211357%_ '#f))
        (declare (not safe))
        (__hash-find__case1
         _%proc211351%_
         _%h211354%_
         _%default-value211357%_))))
  (define hash-find__case0
    (lambda (_%proc211279%_ _%h211280%_)
      (if (procedure? _%proc211279%_)
          (let ((_%proc211291%_ _%proc211279%_))
            (if (##structure-instance-of? _%h211280%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-find__case0 _%proc211291%_ _%h211280%_))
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
                     _%h211280%_))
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
               _%proc211279%_))
            '#!void))))
  (define __hash-find__case1
    (lambda (_%proc211204%_ _%h211205%_ _%default-value211206%_)
      (let* ((_%proc211216%_ _%proc211204%_)
             (_%h211221%_ _%h211205%_)
             (_%default-value211224%_ _%default-value211206%_))
        (##call-with-current-continuation
         (lambda (_%return211235%_)
           (let* ((_%$%instance211236211238%_ _%h211221%_)
                  (_%proc211247%_
                   (lambda (_%k211241%_ _%v211242%_)
                     (let ((_%$e211244%_
                            (let ()
                              (declare (not safe))
                              (_%proc211216%_ _%k211241%_ _%v211242%_))))
                       (if _%$e211244%_
                           (_%return211235%_ _%$e211244%_)
                           '#!void))))
                  (_%proc211254%_
                   (let ((_%val211251%_ _%proc211247%_)) _%val211251%_))
                  (_%proc211256%_ _%proc211254%_))
             (declare (not safe))
             (let ((_%object211266211271%_
                    (##unchecked-structure-ref
                     _%$%instance211236211238%_
                     '1
                     '#f
                     'for-each))
                   (_%method211267211272%_
                    (##unchecked-structure-ref
                     _%$%instance211236211238%_
                     '5
                     '#f
                     'for-each)))
               (_%method211267211272%_ _%object211266211271%_ _%proc211256%_)))
           _%default-value211224%_)))))
  (define hash-find__case1
    (lambda (_%proc211166%_ _%h211167%_ _%default-value211168%_)
      (if (procedure? _%proc211166%_)
          (let ((_%proc211179%_ _%proc211166%_))
            (if (##structure-instance-of? _%h211167%_ 'Table::template::t)
                (let ((_%default-value211189%_ _%default-value211168%_))
                  (declare (not safe))
                  (__hash-find__case1
                   _%proc211179%_
                   _%h211167%_
                   _%default-value211189%_))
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
                     _%h211167%_))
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
               _%proc211166%_))
            '#!void))))
  (define hash-find__0
    (lambda (_%$%arg209942211093%_ _%$%arg209943211094%_)
      (let* ((_%proc211107%_ _%$%arg209942211093%_)
             (_%h211110%_ _%$%arg209943211094%_))
        (if (procedure? _%proc211107%_)
            (if (##structure-instance-of? _%h211110%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-find__case0 _%proc211107%_ _%h211110%_))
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
                     _%h211110%_))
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
                 _%proc211107%_))
              '#!void)))))
  (define hash-find__1
    (lambda (_%$%arg209944211125%_ _%$%arg209945211126%_ _%$%arg209946211127%_)
      (let* ((_%proc211139%_ _%$%arg209944211125%_)
             (_%h211142%_ _%$%arg209945211126%_)
             (_%default-value211145%_ _%$%arg209946211127%_))
        (if (procedure? _%proc211139%_)
            (if (##structure-instance-of? _%h211142%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-find__case1
                   _%proc211139%_
                   _%h211142%_
                   _%default-value211145%_))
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
                     _%h211142%_))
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
                 _%proc211139%_))
              '#!void)))))
  (define hash-find
    (lambda (_g223333_ _g223334_ #!optional (_g223335_ '#!missing-argument))
      (cond ((##eq? _g223335_ '#!missing-argument)
             (hash-find__0 _g223333_ _g223334_))
            (else (hash-find__1 _g223333_ _g223334_ _g223335_)))))
  (define __hash-keys
    (lambda (_%h211029%_)
      (let* ((_%h211039%_ _%h211029%_) (_%result211052%_ '()))
        (let* ((_%$%instance211053211055%_ _%h211039%_)
               (_%proc211061%_
                (lambda (_%k211058%_ _%v211059%_)
                  (set! _%result211052%_ (cons _%k211058%_ _%result211052%_))))
               (_%proc211068%_
                (let ((_%val211065%_ _%proc211061%_)) _%val211065%_))
               (_%proc211070%_ _%proc211068%_))
          (declare (not safe))
          (let ((_%object211080211085%_
                 (##unchecked-structure-ref
                  _%$%instance211053211055%_
                  '1
                  '#f
                  'for-each))
                (_%method211081211086%_
                 (##unchecked-structure-ref
                  _%$%instance211053211055%_
                  '5
                  '#f
                  'for-each)))
            (_%method211081211086%_ _%object211080211085%_ _%proc211070%_)))
        _%result211052%_)))
  (define hash-keys
    (lambda (_%h211003%_)
      (if (##structure-instance-of? _%h211003%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-keys _%h211003%_))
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
               _%h211003%_))
            '#!void))))
  (define __hash-values
    (lambda (_%h210941%_)
      (let* ((_%h210951%_ _%h210941%_) (_%result210964%_ '()))
        (let* ((_%$%instance210965210967%_ _%h210951%_)
               (_%proc210973%_
                (lambda (_%k210970%_ _%v210971%_)
                  (set! _%result210964%_ (cons _%v210971%_ _%result210964%_))))
               (_%proc210980%_
                (let ((_%val210977%_ _%proc210973%_)) _%val210977%_))
               (_%proc210982%_ _%proc210980%_))
          (declare (not safe))
          (let ((_%object210992210997%_
                 (##unchecked-structure-ref
                  _%$%instance210965210967%_
                  '1
                  '#f
                  'for-each))
                (_%method210993210998%_
                 (##unchecked-structure-ref
                  _%$%instance210965210967%_
                  '5
                  '#f
                  'for-each)))
            (_%method210993210998%_ _%object210992210997%_ _%proc210982%_)))
        _%result210964%_)))
  (define hash-values
    (lambda (_%h210915%_)
      (if (##structure-instance-of? _%h210915%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-values _%h210915%_))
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
               _%h210915%_))
            '#!void))))
  (define @contract-hash-copy-h-1
    (lambda (_%h210910%_)
      (##structure-instance-of? _%h210910%_ 'Table::template::t)))
  (define __hash-copy
    (lambda (_%h210844%_)
      (let* ((_%h210854%_ _%h210844%_)
             (__tmp223336
              (let ((_%$%self206143210897%_ _%h210854%_))
                (declare (not safe))
                (let ((_%object210900210905%_
                       (##unchecked-structure-ref
                        _%$%self206143210897%_
                        '1
                        '#f
                        'copy))
                      (_%method210901210906%_
                       (##unchecked-structure-ref
                        _%$%self206143210897%_
                        '3
                        '#f
                        'copy)))
                  (_%method210901210906%_ _%object210900210905%_)))))
        (##fast-call __cast-to _%h210854%_ __tmp223336))))
  (define hash-copy
    (lambda (_%h210789%_)
      (if (##structure-instance-of? _%h210789%_ 'Table::template::t)
          (let ((_%h210800%_ _%h210789%_))
            (declare (not safe))
            (__hash-copy _%h210800%_))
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
               _%h210789%_))
            '#!void))))
  (define @contract-hash-new-h-1
    (lambda (_%h210785%_)
      (##structure-instance-of? _%h210785%_ 'Table::template::t)))
  (define __hash-new
    (lambda (_%h210716%_)
      (let* ((_%h210726%_ _%h210716%_)
             (__tmp223337
              (let* ((_%$%self206163210769%_ _%h210726%_)
                     (_%size-hint210772%_ '#f))
                (declare (not safe))
                (let ((_%object210775210780%_
                       (##unchecked-structure-ref
                        _%$%self206163210769%_
                        '1
                        '#f
                        'new))
                      (_%method210776210781%_
                       (##unchecked-structure-ref
                        _%$%self206163210769%_
                        '7
                        '#f
                        'new)))
                  (_%method210776210781%_
                   _%object210775210780%_
                   _%size-hint210772%_)))))
        (##fast-call __cast-to _%h210726%_ __tmp223337))))
  (define hash-new
    (lambda (_%h210661%_)
      (if (##structure-instance-of? _%h210661%_ 'Table::template::t)
          (let ((_%h210672%_ _%h210661%_))
            (declare (not safe))
            (__hash-new _%h210672%_))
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
               _%h210661%_))
            '#!void))))
  (define __hash-clear!
    (lambda (_%h210623%_)
      (let* ((_%h210633%_ _%h210623%_)
             (_%$%instance210645210647%_ _%h210633%_))
        (declare (not safe))
        (let ((_%object210651210656%_
               (##unchecked-structure-ref
                _%$%instance210645210647%_
                '1
                '#f
                'clear!))
              (_%method210652210657%_
               (##unchecked-structure-ref
                _%$%instance210645210647%_
                '2
                '#f
                'clear!)))
          (_%method210652210657%_ _%object210651210656%_)))))
  (define hash-clear!
    (lambda (_%h210597%_)
      (if (##structure-instance-of? _%h210597%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-clear! _%h210597%_))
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
               _%h210597%_))
            '#!void))))
  (define __hash-merge
    (lambda (_%h210565%_ . _%rest210566%_)
      (let* ((_%h210576%_ _%h210565%_)
             (_%copy210589%_
              (let () (declare (not safe)) (__hash-copy _%h210576%_))))
        (##apply hash-merge! _%copy210589%_ _%rest210566%_)
        _%copy210589%_)))
  (define hash-merge
    (lambda (_%h210538%_ . _%rest210539%_)
      (if (##structure-instance-of? _%h210538%_ 'Table::template::t)
          (##apply __hash-merge _%h210538%_ _%rest210539%_)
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
               _%h210538%_))
            '#!void))))
  (define __hash-merge-right
    (lambda (_%h210506%_ . _%rest210507%_)
      (let* ((_%h210517%_ _%h210506%_)
             (_%copy210530%_
              (let () (declare (not safe)) (__hash-copy _%h210517%_))))
        (##apply hash-merge-right! _%copy210530%_ _%rest210507%_)
        _%copy210530%_)))
  (define hash-merge-right
    (lambda (_%h210479%_ . _%rest210480%_)
      (if (##structure-instance-of? _%h210479%_ 'Table::template::t)
          (##apply __hash-merge-right _%h210479%_ _%rest210480%_)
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
               _%h210479%_))
            '#!void))))
  (define __hash-merge!
    (lambda (_%h210338%_ . _%rest210339%_)
      (let ((_%h210349%_ _%h210338%_))
        (for-each
         (lambda (_%source210362%_)
           (let* ((_%proc210459%_
                   (lambda (_%k210372%_ _%v210373%_)
                     (if (let* ((_%h210382%_ _%h210349%_)
                                (_%key210385%_ _%k210372%_)
                                (_%key210406%_
                                 (let ((_%owner210398%_ _%h210382%_)
                                       (_%candidate210400%_ _%key210385%_))
                                   ((let* ((_%obj210403%_ _%owner210398%_)
                                           (__method223229
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%obj210403%_
                                               '|[:0:]#Table::check-argument-0|))))
                                      (if __method223229
                                          (let ()
                                            (declare (not safe))
                                            (__method223229 _%obj210403%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (error '"Missing method"
                                                     _%obj210403%_
                                                     '|[:0:]#Table::check-argument-0|))
                                            '#!void)))
                                    _%candidate210400%_))))
                           (declare (not safe))
                           (__hash-key? _%h210382%_ _%key210406%_))
                         '#!void
                         (let* ((_%$%instance210407210409%_ _%h210349%_)
                                (_%key210412%_ _%k210372%_)
                                (_%value210415%_ _%v210373%_)
                                (_%key210427%_
                                 (let ((_%owner210419%_
                                        _%$%instance210407210409%_)
                                       (_%candidate210421%_ _%key210412%_))
                                   ((let* ((_%obj210424%_ _%owner210419%_)
                                           (__method223230
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%obj210424%_
                                               '|[:0:]#Table::check-argument-0|))))
                                      (if __method223230
                                          (let ()
                                            (declare (not safe))
                                            (__method223230 _%obj210424%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (error '"Missing method"
                                                     _%obj210424%_
                                                     '|[:0:]#Table::check-argument-0|))
                                            '#!void)))
                                    _%candidate210421%_)))
                                (_%key210429%_ _%key210427%_)
                                (_%value210445%_
                                 (let ((_%owner210437%_
                                        _%$%instance210407210409%_)
                                       (_%candidate210439%_ _%value210415%_))
                                   ((let* ((_%obj210442%_ _%owner210437%_)
                                           (__method223231
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%obj210442%_
                                               '|[:0:]#Table::check-argument-1|))))
                                      (if __method223231
                                          (let ()
                                            (declare (not safe))
                                            (__method223231 _%obj210442%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (error '"Missing method"
                                                     _%obj210442%_
                                                     '|[:0:]#Table::check-argument-1|))
                                            '#!void)))
                                    _%candidate210439%_)))
                                (_%value210447%_ _%value210445%_))
                           (declare (not safe))
                           (let ((_%object210451210456%_
                                  (##unchecked-structure-ref
                                   _%$%instance210407210409%_
                                   '1
                                   '#f
                                   'set!))
                                 (_%method210452210457%_
                                  (##unchecked-structure-ref
                                   _%$%instance210407210409%_
                                   '9
                                   '#f
                                   'set!)))
                             (_%method210452210457%_
                              _%object210451210456%_
                              _%key210429%_
                              _%value210447%_))))))
                  (_%h210462%_ _%source210362%_))
             (if (##structure-instance-of? _%h210462%_ 'Table::template::t)
                 (let ()
                   (declare (not safe))
                   (__hash-for-each _%proc210459%_ _%h210462%_))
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
                      _%h210462%_))
                   '#!void))))
         _%rest210339%_)
        _%h210349%_)))
  (define hash-merge!
    (lambda (_%h210311%_ . _%rest210312%_)
      (if (##structure-instance-of? _%h210311%_ 'Table::template::t)
          (##apply __hash-merge! _%h210311%_ _%rest210312%_)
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
               _%h210311%_))
            '#!void))))
  (define __hash-merge-right!
    (lambda (_%h210201%_ . _%rest210202%_)
      (let ((_%h210212%_ _%h210201%_))
        (for-each
         (lambda (_%source210225%_)
           (let* ((_%proc210291%_
                   (lambda (_%k210235%_ _%v210236%_)
                     (let* ((_%$%instance210237210239%_ _%h210212%_)
                            (_%key210242%_ _%k210235%_)
                            (_%value210245%_ _%v210236%_)
                            (_%key210257%_
                             (let ((_%owner210249%_ _%$%instance210237210239%_)
                                   (_%candidate210251%_ _%key210242%_))
                               ((let* ((_%obj210254%_ _%owner210249%_)
                                       (__method223232
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj210254%_
                                           '|[:0:]#Table::check-argument-0|))))
                                  (if __method223232
                                      (let ()
                                        (declare (not safe))
                                        (__method223232 _%obj210254%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj210254%_
                                                 '|[:0:]#Table::check-argument-0|))
                                        '#!void)))
                                _%candidate210251%_)))
                            (_%key210259%_ _%key210257%_)
                            (_%value210277%_
                             (let ((_%owner210269%_ _%$%instance210237210239%_)
                                   (_%candidate210271%_ _%value210245%_))
                               ((let* ((_%obj210274%_ _%owner210269%_)
                                       (__method223233
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj210274%_
                                           '|[:0:]#Table::check-argument-1|))))
                                  (if __method223233
                                      (let ()
                                        (declare (not safe))
                                        (__method223233 _%obj210274%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj210274%_
                                                 '|[:0:]#Table::check-argument-1|))
                                        '#!void)))
                                _%candidate210271%_)))
                            (_%value210279%_ _%value210277%_))
                       (declare (not safe))
                       (let ((_%object210283210288%_
                              (##unchecked-structure-ref
                               _%$%instance210237210239%_
                               '1
                               '#f
                               'set!))
                             (_%method210284210289%_
                              (##unchecked-structure-ref
                               _%$%instance210237210239%_
                               '9
                               '#f
                               'set!)))
                         (_%method210284210289%_
                          _%object210283210288%_
                          _%key210259%_
                          _%value210279%_)))))
                  (_%h210294%_ _%source210225%_))
             (if (##structure-instance-of? _%h210294%_ 'Table::template::t)
                 (let ()
                   (declare (not safe))
                   (__hash-for-each _%proc210291%_ _%h210294%_))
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
                      _%h210294%_))
                   '#!void))))
         _%rest210202%_)
        _%h210212%_)))
  (define hash-merge-right!
    (lambda (_%h210174%_ . _%rest210175%_)
      (if (##structure-instance-of? _%h210174%_ 'Table::template::t)
          (##apply __hash-merge-right! _%h210174%_ _%rest210175%_)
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
               _%h210174%_))
            '#!void)))))
