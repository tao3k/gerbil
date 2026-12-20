(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[:0:]#@set-load-path!|
    (let ((__tmp228039 (gx#datum->syntax '#f 'set-load-path!))
          (__tmp228038 (gx#datum->syntax '#f '__set-load-path!))
          (__tmp228037
           (cons (cons (gx#datum->syntax '#f 'paths)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (cons (gx#datum->syntax '#f 'List)
                                         (cons (gx#datum->syntax '#f ':string)
                                               '()))
                                   '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp228039
       __tmp228038
       __tmp228037)))
  (define |[:0:]#@load-module|
    (let ((__tmp228042 (gx#datum->syntax '#f 'load-module))
          (__tmp228041 (gx#datum->syntax '#f '__load-module))
          (__tmp228040
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp228042
       __tmp228041
       __tmp228040)))
  (define |[:0:]#@reload-module!|
    (let ((__tmp228045 (gx#datum->syntax '#f 'reload-module!))
          (__tmp228044 (gx#datum->syntax '#f '__reload-module!))
          (__tmp228043
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp228045
       __tmp228044
       __tmp228043)))
  (define |[:0:]#@module-load-order|
    (let ((__tmp228048 (gx#datum->syntax '#f 'module-load-order))
          (__tmp228047 (gx#datum->syntax '#f '__module-load-order))
          (__tmp228046
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp228048
       __tmp228047
       __tmp228046))))
