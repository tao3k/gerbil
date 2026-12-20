(declare (block) (standard-bindings) (extended-bindings))
(begin
  (begin
    (load-module "gerbil/expander")
    (load-module "gerbil/expander/bootstrap")
    (load-module "gerbil/compiler/base")
    (load-module "gerbil/compiler/method")
    (load-module "gerbil/compiler/contract"))
  (load-module "gerbil/interpreter~0"))
