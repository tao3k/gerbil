(declare (block) (standard-bindings) (extended-bindings))
(begin
  (begin
    (load-module "gerbil/core")
    (load-module "gerbil/core/expander")
    (load-module "gerbil/expander")
    (load-module "gerbil/compiler/base")
    (load-module "gerbil/compiler/optimize-base")
    (load-module "gerbil/compiler/inference")
    (load-module "gerbil/compiler/optimize-top"))
  (load-module "gerbil/compiler/ssxi~0"))
