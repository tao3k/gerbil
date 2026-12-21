(declare (block) (standard-bindings) (extended-bindings))
(define gxc#builtin-predicate-type
  (lambda (_%pred474746%_)
    (let ((_%$e474748%_
           (let () (##fast-call gxc#unary-predicate-domain _%pred474746%_))))
      (if _%$e474748%_
          (let () (##fast-call gxc#optimizer-lookup-class-name _%$e474748%_))
          't::t))))
