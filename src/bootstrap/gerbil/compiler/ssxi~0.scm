(declare (block) (standard-bindings) (extended-bindings))
(define gxc#builtin-predicate-type
  (lambda (_%pred473936%_)
    (let ((_%$e473938%_
           (let () (##fast-call gxc#unary-predicate-domain _%pred473936%_))))
      (if _%$e473938%_
          (let () (##fast-call gxc#optimizer-lookup-class-name _%$e473938%_))
          't::t))))
