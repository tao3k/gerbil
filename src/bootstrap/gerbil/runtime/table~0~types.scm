(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g185726_|
    (gx#core-deserialize-mark
     '(0
       (seed . _%seed184065%_)
       (size-hint . _%size-hint184356%_)
       (value . _%value184200%_)
       (tab . _%tab184030%_)
       (key . _%key184032%_)
       (default . _%default184106%_)
       (table . _%table184063%_))
     (gx#current-expander-context)))
  (define |[1]#_g185727_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g185726_|)
     #f))
  (define |[1]#_g185728_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g185729_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g185726_|)
     #f))
  (define |[1]#_g185730_|
    (gx#core-deserialize-mark
     '(0
       (seed . _%seed183701%_)
       (size-hint . _%size-hint183992%_)
       (value . _%value183836%_)
       (tab . _%tab183666%_)
       (key . _%key183668%_)
       (default . _%default183742%_)
       (table . _%table183699%_))
     (gx#current-expander-context)))
  (define |[1]#_g185731_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g185730_|)
     #f))
  (define |[1]#_g185732_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g185730_|)
     #f))
  (define |[1]#_g185733_|
    (gx#core-deserialize-mark
     '(0
       (seed . _%seed183337%_)
       (size-hint . _%size-hint183628%_)
       (value . _%value183472%_)
       (tab . _%tab183302%_)
       (key . _%key183304%_)
       (default . _%default183378%_)
       (table . _%table183335%_))
     (gx#current-expander-context)))
  (define |[1]#_g185734_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g185733_|)
     #f))
  (define |[1]#_g185735_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g185733_|)
     #f))
  (define |[1]#_g185736_|
    (gx#core-deserialize-mark
     '(0
       (seed . _%seed182973%_)
       (size-hint . _%size-hint183264%_)
       (value . _%value183108%_)
       (tab . _%tab182938%_)
       (key . _%key182940%_)
       (default . _%default183014%_)
       (table . _%table182971%_))
     (gx#current-expander-context)))
  (define |[1]#_g185737_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g185736_|)
     #f))
  (define |[1]#_g185738_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g185736_|)
     #f))
  (define |[1]#_g185739_|
    (gx#core-deserialize-mark
     '(0
       (seed . _%seed182609%_)
       (size-hint . _%size-hint182900%_)
       (value . _%value182744%_)
       (tab . _%tab182574%_)
       (key . _%key182576%_)
       (default . _%default182650%_)
       (table . _%table182607%_))
     (gx#current-expander-context)))
  (define |[1]#_g185740_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g185739_|)
     #f))
  (define |[1]#_g185741_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g185739_|)
     #f))
  (begin
    (define gerbil/runtime/table~0~types#&raw-table-count
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ())) :fixnum))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#&raw-table-free
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ())) :fixnum))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#make-raw-table
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((size-hint required #f ())
           (hash required #f ())
           (test required #f ())
           (seed optional #f ())
           (lock optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#make-raw-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((size-hint required #f ())
           (hash required #f ())
           (test required #f ())
           (seed optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#raw-table-new
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ()) (size-hint optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#make-eq-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185727_| 'size-hint)
                               |[1]#_g185728_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185729_| 'seed)
                               |[1]#_g185728_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-eq-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185727_| 'size-hint)
                               |[1]#_g185728_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185729_| 'seed)
                               |[1]#_g185728_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-eqv-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185731_| 'size-hint)
                               |[1]#_g185728_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185732_| 'seed)
                               |[1]#_g185728_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-eqv-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185731_| 'size-hint)
                               |[1]#_g185728_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185732_| 'seed)
                               |[1]#_g185728_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-symbolic-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185734_| 'size-hint)
                               |[1]#_g185728_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185735_| 'seed)
                               |[1]#_g185728_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-symbolic-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185734_| 'size-hint)
                               |[1]#_g185728_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185735_| 'seed)
                               |[1]#_g185728_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-string-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185737_| 'size-hint)
                               |[1]#_g185728_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185738_| 'seed)
                               |[1]#_g185728_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-string-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185737_| 'size-hint)
                               |[1]#_g185728_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185738_| 'seed)
                               |[1]#_g185728_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-immediate-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185740_| 'size-hint)
                               |[1]#_g185728_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185741_| 'seed)
                               |[1]#_g185728_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-immediate-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185740_| 'size-hint)
                               |[1]#_g185728_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185741_| 'seed)
                               |[1]#_g185728_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-gc-table
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((size-hint required #f ())
           (klass optional #f ())
           (flags optional #f ())
           (lock optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#make-gc-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((size-hint required #f ())
           (klass optional #f ())
           (flags optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#table-new
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ()) (size-hint optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#gc-table-new
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ()) (size-hint optional #f ())) #f))
       '#t
       'lambda))))
