(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g187259_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value187172%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g187260_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (list |[1]#_g187259_|)
     #f))
  (define |[1]#_g187270_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value186883%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g187271_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (list |[1]#_g187270_|)
     #f))
  (begin
    (define |[:0:]#@build-manifest-set!|
      (let ((__tmp187262 (gx#datum->syntax '#f 'build-manifest-set!))
            (__tmp187261 (gx#datum->syntax '#f '__build-manifest-set!))
            (__tmp187258
             (cons (cons (gx#datum->syntax |[1]#_g187260_| 'new-value '#f '#f)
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
         __tmp187262
         __tmp187261
         __tmp187258)))
    (define |[:0:]#@display-build-manifest|
      (let ((__tmp187265 (gx#datum->syntax '#f 'display-build-manifest))
            (__tmp187264 (gx#datum->syntax '#f '__display-build-manifest))
            (__tmp187263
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
         __tmp187265
         __tmp187264
         __tmp187263)))
    (define |[:0:]#@build-manifest-string|
      (let ((__tmp187268 (gx#datum->syntax '#f 'build-manifest-string))
            (__tmp187267 (gx#datum->syntax '#f '__build-manifest-string))
            (__tmp187266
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
         __tmp187268
         __tmp187267
         __tmp187266)))
    (define |[:0:]#@gerbil-greeting-set!|
      (let ((__tmp187273 (gx#datum->syntax '#f 'gerbil-greeting-set!))
            (__tmp187272 (gx#datum->syntax '#f '__gerbil-greeting-set!))
            (__tmp187269
             (cons (cons (gx#datum->syntax |[1]#_g187271_| 'new-value '#f '#f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':string) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp187273
         __tmp187272
         __tmp187269)))))
