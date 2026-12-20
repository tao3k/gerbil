(declare (block) (standard-bindings) (extended-bindings))
(begin
  (begin
    (load-module "gerbil/runtime/hash")
    (load-module "gerbil/core/expander")
    (load-module "gerbil/expander")
    (load-module "gerbil/runtime/table")
    (load-module "gerbil/runtime/error"))
  (load-module "gerbil/compiler/base~0"))
