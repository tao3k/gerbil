(declare (block) (standard-bindings) (extended-bindings))
(begin
  (begin
    (load-module "gerbil/runtime/hash")
    (load-module "gerbil/runtime/table")
    (load-module "gerbil/compiler/base"))
  (load-module "gerbil/compiler/inference~0"))
