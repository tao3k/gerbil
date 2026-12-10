;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler basic env (lossless facade over compiler/base/* submodules)
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "base/host"
        "base/artifacts"
        "base/admission"
        "base/context"
        "base/executor")
(export (import: "base/host"
                 "base/artifacts"
                 "base/admission"
                 "base/context"
                 "base/executor"))
