;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: contract and interface macros
;;;
prelude: :<root>
package: gerbil/core

(import "module-sugar" (phi: +1 "module-sugar"))
(import "contract/types"
        "contract/using"
        "contract/class-meta"
        "contract/signature"
        "contract/interface"
        "contract/typed-proc"
        "contract/typed-class")

(module TypedDefinitions
  (import TypedProc TypedClass)
  (export (import: TypedProc TypedClass)))

(export #t
        (import: "contract/types"
                 "contract/using"
                 "contract/class-meta"
                 "contract/signature"
                 "contract/interface"
                 "contract/typed-proc"
                 "contract/typed-class"))
