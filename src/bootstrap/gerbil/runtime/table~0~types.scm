(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g185969_|
    (gx#core-deserialize-mark
     '(0
       (size-hint . _%size-hint184595%_)
       (table . _%table184302%_)
       (default . _%default184345%_)
       (seed . _%seed184304%_)
       (tab . _%tab184269%_)
       (value . _%value184439%_)
       (key . _%key184271%_))
     (gx#current-expander-context)))
  (define |[1]#_g185970_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g185969_|)
     #f))
  (define |[1]#_g185971_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g185972_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g185969_|)
     #f))
  (define |[1]#_g185973_|
    (gx#core-deserialize-mark
     '(0
       (size-hint . _%size-hint184231%_)
       (table . _%table183938%_)
       (default . _%default183981%_)
       (seed . _%seed183940%_)
       (tab . _%tab183905%_)
       (value . _%value184075%_)
       (key . _%key183907%_))
     (gx#current-expander-context)))
  (define |[1]#_g185974_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g185973_|)
     #f))
  (define |[1]#_g185975_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g185973_|)
     #f))
  (define |[1]#_g185976_|
    (gx#core-deserialize-mark
     '(0
       (size-hint . _%size-hint183867%_)
       (table . _%table183574%_)
       (default . _%default183617%_)
       (seed . _%seed183576%_)
       (tab . _%tab183541%_)
       (value . _%value183711%_)
       (key . _%key183543%_))
     (gx#current-expander-context)))
  (define |[1]#_g185977_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g185976_|)
     #f))
  (define |[1]#_g185978_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g185976_|)
     #f))
  (define |[1]#_g185979_|
    (gx#core-deserialize-mark
     '(0
       (size-hint . _%size-hint183503%_)
       (table . _%table183210%_)
       (default . _%default183253%_)
       (seed . _%seed183212%_)
       (tab . _%tab183177%_)
       (value . _%value183347%_)
       (key . _%key183179%_))
     (gx#current-expander-context)))
  (define |[1]#_g185980_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g185979_|)
     #f))
  (define |[1]#_g185981_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g185979_|)
     #f))
  (define |[1]#_g185982_|
    (gx#core-deserialize-mark
     '(0
       (size-hint . _%size-hint183139%_)
       (table . _%table182846%_)
       (default . _%default182889%_)
       (seed . _%seed182848%_)
       (tab . _%tab182813%_)
       (value . _%value182983%_)
       (key . _%key182815%_))
     (gx#current-expander-context)))
  (define |[1]#_g185983_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g185982_|)
     #f))
  (define |[1]#_g185984_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g185982_|)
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
       (list (list (list (list (gx#datum->syntax |[1]#_g185970_| 'size-hint)
                               |[1]#_g185971_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185972_| 'seed)
                               |[1]#_g185971_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-eq-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185970_| 'size-hint)
                               |[1]#_g185971_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185972_| 'seed)
                               |[1]#_g185971_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-eqv-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185974_| 'size-hint)
                               |[1]#_g185971_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185975_| 'seed)
                               |[1]#_g185971_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-eqv-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185974_| 'size-hint)
                               |[1]#_g185971_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185975_| 'seed)
                               |[1]#_g185971_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-symbolic-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185977_| 'size-hint)
                               |[1]#_g185971_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185978_| 'seed)
                               |[1]#_g185971_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-symbolic-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185977_| 'size-hint)
                               |[1]#_g185971_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185978_| 'seed)
                               |[1]#_g185971_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-string-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185980_| 'size-hint)
                               |[1]#_g185971_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185981_| 'seed)
                               |[1]#_g185971_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-string-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185980_| 'size-hint)
                               |[1]#_g185971_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185981_| 'seed)
                               |[1]#_g185971_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-immediate-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185983_| 'size-hint)
                               |[1]#_g185971_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185984_| 'seed)
                               |[1]#_g185971_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-immediate-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g185983_| 'size-hint)
                               |[1]#_g185971_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g185984_| 'seed)
                               |[1]#_g185971_|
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
    (define gerbil/runtime/table~0~types#gc-table-new
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ()) (size-hint optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#table-new
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ()) (size-hint optional #f ())) #f))
       '#t
       'lambda))))
