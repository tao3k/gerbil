(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g227126_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value226015%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g227127_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (list |[1]#_g227126_|)
     #f))
  (begin
    (define |[:0:]#@make-system-thread|
      (let ((__tmp227106 (gx#datum->syntax '#f 'make-system-thread))
            (__tmp227105 (gx#datum->syntax '#f '__make-system-thread))
            (__tmp227104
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
         __tmp227106
         __tmp227105
         __tmp227104)))
    (define |[:0:]#@system-thread!|
      (let ((__tmp227109 (gx#datum->syntax '#f 'system-thread!))
            (__tmp227108 (gx#datum->syntax '#f '__system-thread!))
            (__tmp227107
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
         __tmp227109
         __tmp227108
         __tmp227107)))
    (define |[:0:]#@system-actor!|
      (let ((__tmp227112 (gx#datum->syntax '#f 'system-actor!))
            (__tmp227111 (gx#datum->syntax '#f '__system-actor!))
            (__tmp227110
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
         __tmp227112
         __tmp227111
         __tmp227110)))
    (define |[:0:]#@spawn|
      (let ((__tmp227115 (gx#datum->syntax '#f 'spawn))
            (__tmp227114 (gx#datum->syntax '#f '__spawn))
            (__tmp227113
             (cons (cons (gx#datum->syntax '#f 'f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (gx#datum->syntax '#f 'args))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp227115
         __tmp227114
         __tmp227113)))
    (define |[:0:]#@spawn/name|
      (let ((__tmp227118 (gx#datum->syntax '#f 'spawn/name))
            (__tmp227117 (gx#datum->syntax '#f '__spawn/name))
            (__tmp227116
             (cons (gx#datum->syntax '#f 'name)
                   (cons (cons (gx#datum->syntax '#f 'f)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':procedure)
                                           '())))
                         (gx#datum->syntax '#f 'args)))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp227118
         __tmp227117
         __tmp227116)))
    (define |[:0:]#@spawn/group|
      (let ((__tmp227121 (gx#datum->syntax '#f 'spawn/group))
            (__tmp227120 (gx#datum->syntax '#f '__spawn/group))
            (__tmp227119
             (cons (gx#datum->syntax '#f 'name)
                   (cons (cons (gx#datum->syntax '#f 'f)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':procedure)
                                           '())))
                         (gx#datum->syntax '#f 'args)))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp227121
         __tmp227120
         __tmp227119)))
    (define |[:0:]#@spawn-actor|
      (let ((__tmp227124 (gx#datum->syntax '#f 'spawn-actor))
            (__tmp227123 (gx#datum->syntax '#f '__spawn-actor))
            (__tmp227122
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
         __tmp227124
         __tmp227123
         __tmp227122)))
    (define |[:0:]#@unhandled-actor-exception-hook-set!|
      (let ((__tmp227129
             (gx#datum->syntax '#f 'unhandled-actor-exception-hook-set!))
            (__tmp227128
             (gx#datum->syntax '#f '__unhandled-actor-exception-hook-set!))
            (__tmp227125
             (cons (cons (gx#datum->syntax |[1]#_g227127_| 'new-value '#f '#f)
                         (cons (gx#datum->syntax '#f ':?)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp227129
         __tmp227128
         __tmp227125)))
    (define |[:0:]#@with-lock|
      (let ((__tmp227133 (gx#datum->syntax '#f 'with-lock))
            (__tmp227132 (gx#datum->syntax '#f '__with-lock))
            (__tmp227131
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
            (__tmp227130 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp227133
         __tmp227132
         __tmp227131
         __tmp227130)))
    (define |[:0:]#@with-dynamic-lock|
      (let ((__tmp227137 (gx#datum->syntax '#f 'with-dynamic-lock))
            (__tmp227136 (gx#datum->syntax '#f '__with-dynamic-lock))
            (__tmp227135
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
            (__tmp227134 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp227137
         __tmp227136
         __tmp227135
         __tmp227134)))
    (define |[:0:]#@with-exception-stack-trace|
      (let ((__tmp227140 (gx#datum->syntax '#f 'with-exception-stack-trace))
            (__tmp227139 (gx#datum->syntax '#f '__with-exception-stack-trace))
            (__tmp227138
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
         __tmp227140
         __tmp227139
         __tmp227138)))
    (define |[:0:]#@thread-dead?|
      (let ((__tmp227143 (gx#datum->syntax '#f 'thread-dead?))
            (__tmp227142 (gx#datum->syntax '#f '__thread-dead?))
            (__tmp227141
             (cons (cons (gx#datum->syntax '#f 'thread)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':thread) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp227143
         __tmp227142
         __tmp227141)))))
