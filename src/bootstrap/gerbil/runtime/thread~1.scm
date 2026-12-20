(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g226875_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value225764%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g226876_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (list |[1]#_g226875_|)
     #f))
  (begin
    (define |[:0:]#@make-system-thread|
      (let ((__tmp226855 (gx#datum->syntax '#f 'make-system-thread))
            (__tmp226854 (gx#datum->syntax '#f '__make-system-thread))
            (__tmp226853
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp226855
         __tmp226854
         __tmp226853)))
    (define |[:0:]#@system-thread!|
      (let ((__tmp226858 (gx#datum->syntax '#f 'system-thread!))
            (__tmp226857 (gx#datum->syntax '#f '__system-thread!))
            (__tmp226856
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp226858
         __tmp226857
         __tmp226856)))
    (define |[:0:]#@system-actor!|
      (let ((__tmp226861 (gx#datum->syntax '#f 'system-actor!))
            (__tmp226860 (gx#datum->syntax '#f '__system-actor!))
            (__tmp226859
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp226861
         __tmp226860
         __tmp226859)))
    (define |[:0:]#@spawn|
      (let ((__tmp226864 (gx#datum->syntax '#f 'spawn))
            (__tmp226863 (gx#datum->syntax '#f '__spawn))
            (__tmp226862
             (cons (cons (gx#datum->syntax '#f 'f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (gx#datum->syntax '#f 'args))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp226864
         __tmp226863
         __tmp226862)))
    (define |[:0:]#@spawn/name|
      (let ((__tmp226867 (gx#datum->syntax '#f 'spawn/name))
            (__tmp226866 (gx#datum->syntax '#f '__spawn/name))
            (__tmp226865
             (cons (gx#datum->syntax '#f 'name)
                   (cons (cons (gx#datum->syntax '#f 'f)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':procedure)
                                           '())))
                         (gx#datum->syntax '#f 'args)))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp226867
         __tmp226866
         __tmp226865)))
    (define |[:0:]#@spawn/group|
      (let ((__tmp226870 (gx#datum->syntax '#f 'spawn/group))
            (__tmp226869 (gx#datum->syntax '#f '__spawn/group))
            (__tmp226868
             (cons (gx#datum->syntax '#f 'name)
                   (cons (cons (gx#datum->syntax '#f 'f)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':procedure)
                                           '())))
                         (gx#datum->syntax '#f 'args)))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp226870
         __tmp226869
         __tmp226868)))
    (define |[:0:]#@spawn-actor|
      (let ((__tmp226873 (gx#datum->syntax '#f 'spawn-actor))
            (__tmp226872 (gx#datum->syntax '#f '__spawn-actor))
            (__tmp226871
             (cons (cons (gx#datum->syntax '#f 'f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'args)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f 'List) '())))
                         (cons (cons (gx#datum->syntax '#f 'name)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax '#f ':t)
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f 'tgroup)
                                           (cons (gx#datum->syntax '#f ':?)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':thread-group)
                                                       '())))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp226873
         __tmp226872
         __tmp226871)))
    (define |[:0:]#@unhandled-actor-exception-hook-set!|
      (let ((__tmp226878
             (gx#datum->syntax '#f 'unhandled-actor-exception-hook-set!))
            (__tmp226877
             (gx#datum->syntax '#f '__unhandled-actor-exception-hook-set!))
            (__tmp226874
             (cons (cons (gx#datum->syntax |[1]#_g226876_| 'new-value '#f '#f)
                         (cons (gx#datum->syntax '#f ':?)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp226878
         __tmp226877
         __tmp226874)))
    (define |[:0:]#@with-lock|
      (let ((__tmp226882 (gx#datum->syntax '#f 'with-lock))
            (__tmp226881 (gx#datum->syntax '#f '__with-lock))
            (__tmp226880
             (cons (cons (gx#datum->syntax '#f 'mx)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':mutex) '())))
                   (cons (cons (gx#datum->syntax '#f 'proc)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (cons (gx#datum->syntax '#f 'Fn)
                                                 (cons '()
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              'R)
                                                             '())))
                                           '())))
                         '())))
            (__tmp226879 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp226882
         __tmp226881
         __tmp226880
         __tmp226879)))
    (define |[:0:]#@with-dynamic-lock|
      (let ((__tmp226886 (gx#datum->syntax '#f 'with-dynamic-lock))
            (__tmp226885 (gx#datum->syntax '#f '__with-dynamic-lock))
            (__tmp226884
             (cons (cons (gx#datum->syntax '#f 'mx)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':mutex) '())))
                   (cons (cons (gx#datum->syntax '#f 'proc)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (cons (gx#datum->syntax '#f 'Fn)
                                                 (cons '()
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              'R)
                                                             '())))
                                           '())))
                         '())))
            (__tmp226883 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp226886
         __tmp226885
         __tmp226884
         __tmp226883)))
    (define |[:0:]#@with-exception-stack-trace|
      (let ((__tmp226889 (gx#datum->syntax '#f 'with-exception-stack-trace))
            (__tmp226888 (gx#datum->syntax '#f '__with-exception-stack-trace))
            (__tmp226887
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'error-port)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':port)
                                           (cons (gx#datum->syntax '#f ':=)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'current-error-port)
                                                             '())
                                                       '())))))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp226889
         __tmp226888
         __tmp226887)))
    (define |[:0:]#@thread-dead?|
      (let ((__tmp226892 (gx#datum->syntax '#f 'thread-dead?))
            (__tmp226891 (gx#datum->syntax '#f '__thread-dead?))
            (__tmp226890
             (cons (cons (gx#datum->syntax '#f 'thread)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':thread) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp226892
         __tmp226891
         __tmp226890)))))
