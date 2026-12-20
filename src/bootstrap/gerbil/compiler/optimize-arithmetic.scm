(declare (block) (standard-bindings) (extended-bindings))
(begin
  (begin
    (load-module "gerbil/runtime/hash")
    (load-module "gerbil/expander")
    (load-module "gerbil/compiler/base")
    (load-module "gerbil/compiler/method")
    (load-module "gerbil/compiler/inference")
    (load-module "gerbil/compiler/optimize-base")
    (load-module "gerbil/compiler/optimize-top")
    (load-module "gerbil/compiler/optimize-xform")
    (load-module "gerbil/compiler/optimize-loop")
    (load-module "gerbil/compiler/optimize-inference"))
  (load-module "gerbil/compiler/optimize-arithmetic~0"))
