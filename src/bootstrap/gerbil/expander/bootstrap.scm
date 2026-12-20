(declare (block) (standard-bindings) (extended-bindings))
(begin
  (begin
    (load-module "gerbil/runtime")
    (load-module "gerbil/expander/ast")
    (load-module "gerbil/expander/compile"))
  (load-module "gerbil/expander/bootstrap~0"))
