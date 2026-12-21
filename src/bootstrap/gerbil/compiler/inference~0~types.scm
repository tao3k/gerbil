(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g282827_|
    (##structure
     gx#syntax-quote::t
     'inference-proof
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g282828_|
    (##structure
     gx#syntax-quote::t
     'inference-answer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g282829_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj282578%_)
       (status . _%status282642%_)
       (proof . _%proof282580%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g282830_|
    (##structure
     gx#syntax-quote::t
     'status
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g282829_|)
     #f))
  (define |gxc[1]#_g282831_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g282832_|
    (##structure
     gx#syntax-quote::t
     'proof
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g282829_|)
     #f))
  (define |gxc[1]#_g282833_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g282829_|)
     #f))
  (define |gxc[1]#_g282834_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g282829_|)
     #f))
  (define |gxc[1]#_g282835_|
    (##structure
     gx#syntax-quote::t
     'inference-guard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g282836_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj282407%_)
       (arity . _%arity282466%_)
       (test . _%test282409%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g282837_|
    (##structure
     gx#syntax-quote::t
     'arity
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g282836_|)
     #f))
  (define |gxc[1]#_g282838_|
    (##structure
     gx#syntax-quote::t
     'test
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g282836_|)
     #f))
  (begin
    (define gerbil/compiler/inference~0~types#inference-proof?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-goal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       'goal
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-premises
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       'premises
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-goal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       'goal
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-premises-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       'premises
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-goal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       'goal
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-premises
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       'premises
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-goal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       'goal
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-premises-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282827_|)
       'premises
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282828_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-status
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282828_|)
       'status
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-proof
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282828_|)
       'proof
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-unchecked-status-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282828_|)
       'status
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-unchecked-proof-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282828_|)
       'proof
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-status
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282828_|)
       'status
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-proof
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282828_|)
       'proof
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-unchecked-status-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282828_|)
       'status
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-unchecked-proof-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282828_|)
       'proof
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#make-inference-answer
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g282830_| 'status)
                               |gxc[1]#_g282831_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g282832_| 'proof)
                               |gxc[1]#_g282831_|
                               '#f
                               (list |gxc[1]#_g282833_|
                                     (list |gxc[1]#_g282834_|
                                           |gxc[1]#_g282827_|))))
                   |gxc[1]#_g282828_|))
       '#f
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-answer-status-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282828_|)
       'status
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-answer-proof-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282828_|)
       'proof
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-guard?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282835_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-arity
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282835_|)
       'arity
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282835_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-unchecked-arity-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282835_|)
       'arity
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-unchecked-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282835_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-arity
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282835_|)
       'arity
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282835_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-unchecked-arity-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282835_|)
       'arity
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-unchecked-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282835_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#make-inference-guard
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g282837_| 'arity)
                               |gxc[1]#_g282831_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g282838_| 'test)
                               |gxc[1]#_g282831_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (List) :t)))))
                   |gxc[1]#_g282835_|))
       '#f
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-guard-arity-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282835_|)
       'arity
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-guard-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282835_|)
       'test
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-add-rule!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable))
           (name required #f ())
           (head required #f ())
           (premises required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-obligations
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable)) (goal required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-consequences
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f ())
           (facts required #f ())
           (relation required #f ())
           (limit optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-query
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f ())
           (facts required #f ())
           (goal required #f ())
           (limit optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-search
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable))
           (facts required #f ())
           (relation required #f ())
           (goal required #f ())
           (budget required #f ()))
          #f))
       '#t
       'lambda))))
