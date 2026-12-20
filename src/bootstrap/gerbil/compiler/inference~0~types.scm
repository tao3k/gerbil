(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g282040_|
    (##structure
     gx#syntax-quote::t
     'inference-proof
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g282041_|
    (##structure
     gx#syntax-quote::t
     'inference-answer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g282042_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj281791%_)
       (proof . _%proof281793%_)
       (status . _%status281855%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g282043_|
    (##structure
     gx#syntax-quote::t
     'status
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g282042_|)
     #f))
  (define |gxc[1]#_g282044_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g282045_|
    (##structure
     gx#syntax-quote::t
     'proof
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g282042_|)
     #f))
  (define |gxc[1]#_g282046_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g282042_|)
     #f))
  (define |gxc[1]#_g282047_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g282042_|)
     #f))
  (define |gxc[1]#_g282048_|
    (##structure
     gx#syntax-quote::t
     'inference-guard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g282049_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj281620%_)
       (test . _%test281622%_)
       (arity . _%arity281679%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g282050_|
    (##structure
     gx#syntax-quote::t
     'arity
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g282049_|)
     #f))
  (define |gxc[1]#_g282051_|
    (##structure
     gx#syntax-quote::t
     'test
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g282049_|)
     #f))
  (begin
    (define gerbil/compiler/inference~0~types#inference-proof?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-goal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       'goal
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-premises
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       'premises
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-goal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       'goal
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-premises-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       'premises
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-goal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       'goal
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-premises
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       'premises
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-goal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       'goal
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-premises-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282040_|)
       'premises
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282041_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-status
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282041_|)
       'status
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-proof
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282041_|)
       'proof
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-unchecked-status-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282041_|)
       'status
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-unchecked-proof-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282041_|)
       'proof
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-status
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282041_|)
       'status
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-proof
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282041_|)
       'proof
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-unchecked-status-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282041_|)
       'status
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-unchecked-proof-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282041_|)
       'proof
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#make-inference-answer
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g282043_| 'status)
                               |gxc[1]#_g282044_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g282045_| 'proof)
                               |gxc[1]#_g282044_|
                               '#f
                               (list |gxc[1]#_g282046_|
                                     (list |gxc[1]#_g282047_|
                                           |gxc[1]#_g282040_|))))
                   |gxc[1]#_g282041_|))
       '#f
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-answer-status-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282041_|)
       'status
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-answer-proof-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282041_|)
       'proof
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-guard?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282048_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-arity
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282048_|)
       'arity
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282048_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-unchecked-arity-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282048_|)
       'arity
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-unchecked-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282048_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-arity
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282048_|)
       'arity
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282048_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-unchecked-arity-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282048_|)
       'arity
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-unchecked-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282048_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#make-inference-guard
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g282050_| 'arity)
                               |gxc[1]#_g282044_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g282051_| 'test)
                               |gxc[1]#_g282044_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (List) :t)))))
                   |gxc[1]#_g282048_|))
       '#f
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-guard-arity-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282048_|)
       'arity
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-guard-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g282048_|)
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
