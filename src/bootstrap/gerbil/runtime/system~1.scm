(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g187502_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value187415%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g187503_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (list |[1]#_g187502_|)
     #f))
  (define |[1]#_g187513_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value187126%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g187514_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (list |[1]#_g187513_|)
     #f))
  (begin
    (define |[:0:]#@build-manifest-set!|
      (let ((__tmp187505 (gx#datum->syntax '#f 'build-manifest-set!))
            (__tmp187504 (gx#datum->syntax '#f '__build-manifest-set!))
            (__tmp187501
             (cons (cons (gx#datum->syntax |[1]#_g187503_| 'new-value '#f '#f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'AList)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':string)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':string)
                                                       '())))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp187505
         __tmp187504
         __tmp187501)))
    (define |[:0:]#@display-build-manifest|
      (let ((__tmp187508 (gx#datum->syntax '#f 'display-build-manifest))
            (__tmp187507 (gx#datum->syntax '#f '__display-build-manifest))
            (__tmp187506
             (cons (cons (gx#datum->syntax '#f 'manifest)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'AList)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':string)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':string)
                                                       '())))
                                     (cons (gx#datum->syntax '#f ':=)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  '__build-manifest)
                                                 '())))))
                   (cons (cons (gx#datum->syntax '#f 'port)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':port)
                                           (cons (gx#datum->syntax '#f ':=)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'current-output-port)
                                                             '())
                                                       '())))))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp187508
         __tmp187507
         __tmp187506)))
    (define |[:0:]#@build-manifest-string|
      (let ((__tmp187511 (gx#datum->syntax '#f 'build-manifest-string))
            (__tmp187510 (gx#datum->syntax '#f '__build-manifest-string))
            (__tmp187509
             (cons (cons (gx#datum->syntax '#f 'manifest)
                         (cons (gx#datum->syntax '#f ':^)
                               (cons (cons (gx#datum->syntax '#f 'AList)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':string)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':string)
                                                       '())))
                                     (cons (gx#datum->syntax '#f ':=)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  '__build-manifest)
                                                 '())))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp187511
         __tmp187510
         __tmp187509)))
    (define |[:0:]#@gerbil-greeting-set!|
      (let ((__tmp187516 (gx#datum->syntax '#f 'gerbil-greeting-set!))
            (__tmp187515 (gx#datum->syntax '#f '__gerbil-greeting-set!))
            (__tmp187512
             (cons (cons (gx#datum->syntax |[1]#_g187514_| 'new-value '#f '#f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':string) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp187516
         __tmp187515
         __tmp187512)))))
