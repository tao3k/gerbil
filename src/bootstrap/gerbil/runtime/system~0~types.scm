(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g187491_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#import-module '(:gerbil/core/contract TypeReference))
     '()
     #f))
  (define |[1]#_g187492_|
    (##structure
     gx#syntax-quote::t
     ':t
     #f
     (gx#import-module '(:gerbil/core/mop MOP-system-classes))
     '()
     #f))
  (define |[1]#_g187493_|
    (##structure
     gx#syntax-quote::t
     'Pair
     #f
     (gx#import-module '(:gerbil/core/contract TypeReference))
     '()
     #f))
  (define |[1]#_g187494_|
    (##structure
     gx#syntax-quote::t
     ':pair
     #f
     (gx#import-module '(:gerbil/core/mop MOP-system-classes))
     '()
     #f))
  (define |[1]#_g187495_|
    (##structure
     gx#syntax-quote::t
     ':string
     #f
     (gx#import-module '(:gerbil/core/mop MOP-system-classes))
     '()
     #f))
  (define |[1]#_g187496_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value187415%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g187497_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (list |[1]#_g187496_|)
     #f))
  (define |[1]#_g187498_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g187499_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value187126%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g187500_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (list |[1]#_g187499_|)
     #f))
  (begin
    (define gerbil/runtime/system~0~types#__build-manifest
      (gerbil/core/contract~TypeInfo#make-type-application-info
       '|gerbil/core/contract~TypeReference[:0:]#List|
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g187491_|)
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g187492_|)
       (list (gerbil/core/contract~TypeInfo#make-type-application-info
              '|gerbil/core/contract~TypeReference[:0:]#Pair|
              (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g187493_|)
              (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g187494_|)
              (list (gerbil/core/mop~MOP-2#declaration-type-value
                     |[1]#_g187495_|)
                    (gerbil/core/mop~MOP-2#declaration-type-value
                     |[1]#_g187495_|))))))
    (define gerbil/runtime/system~0~types#build-manifest-set!
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g187497_| 'new-value)
                               |[1]#_g187498_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (AList :string :string)))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/system~0~types#display-build-manifest
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((manifest optional #f (: (AList :string :string)))
           (port optional #f (: :port)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/system~0~types#build-manifest/layer
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((layer required #f ())) (AList :string :string)))
       '#t
       'lambda))
    (define gerbil/runtime/system~0~types#build-manifest/head
      (gerbil/core/contract~TypeInfo#restore-signature
       '((() (AList :string :string)))
       '#t
       'lambda))
    (define gerbil/runtime/system~0~types#build-manifest-string
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((manifest optional #f (:^ (AList :string :string)))) :string))
       '#t
       'lambda))
    (define gerbil/runtime/system~0~types#gerbil-system-version-string
      (gerbil/core/contract~TypeInfo#restore-signature
       '((() :string))
       '#t
       'lambda))
    (define gerbil/runtime/system~0~types#gerbil-greeting-set!
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g187500_| 'new-value)
                               |[1]#_g187498_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :string))))
                   '#f))
       '#f
       'lambda))))
