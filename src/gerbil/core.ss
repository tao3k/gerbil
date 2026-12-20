;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude
;;;
prelude: :<root>
package: gerbil

;;; This module selects the public spelling of the prelude forms. To trace a
;;; macro such as def, start with the rename below, then look up def/c in
;;; core/contract.ss. Inside that module a plain def still refers to the earlier
;;; definition in core/sugar.ss. This lets a typed macro delegate to the
;;; underlying expander without expanding itself again.
(import "core/module-sugar")
(import "core/runtime"
        "core/sugar"
        (except-in "core/mop" @method)
        "core/match"
        "core/more-sugar"
        "core/contract"
        (phi: +1
              "core/runtime"
              "core/sugar"
              (except-in "core/mop" @method)
              "core/match"
              "core/more-sugar"
              "core/contract"
              "core/expander"
              "core/macro-object"
              "core/more-syntax-sugar")
        (phi: +2
              "core/runtime"
              "core/expander"))

;; Install the same surface forms for user code and for transformers one phase
;; higher. The extra imports at phase +2 support the transformers used to expand
;; that code.
(export (except-out
         (import: "core/runtime"
                  "core/sugar"
                  "core/mop"
                  "core/match"
                  "core/more-sugar"
                  "core/module-sugar"
                  "core/contract")
         lambda case-lambda let let* letrec letrec* def def* defmethod defclass defstruct set!
         cond alet alet* and-let* do do-while)
        (rename: %%app-dotted %%app)
        (rename: %%ref-dotted %%ref)
        (rename: %%set-dotted! set!)
        (rename: lambda/c lambda)
        (rename: case-lambda/c case-lambda)
        (rename: let/c let)
        (rename: let*/c let*)
        (rename: letrec/c letrec)
        (rename: letrec*/c letrec*)
        (rename: cond/c cond)
        (rename: alet/c alet)
        (rename: alet*/c alet*)
        (rename: and-let*/c and-let*)
        (rename: def/c def)
        (rename: def*/c def*)
        (rename: defmethod/c defmethod)
        (rename: defclass/c defclass)
        (rename: defstruct/c defstruct)
        (rename: do/c do)
        (rename: do-while/c do-while)
        (phi: +1
              (except-out
               (import: "core/runtime"
                        "core/sugar"
                        "core/mop"
                        "core/match"
                        "core/more-sugar"
                        "core/contract"
                        "core/expander"
                        "core/macro-object"
                        "core/more-syntax-sugar")
               lambda case-lambda let let* letrec letrec* def def* defmethod defclass defstruct set!
               cond alet alet* and-let* do do-while)
              (rename: %%app-dotted %%app)
              (rename: %%ref-dotted %%ref)
              (rename: %%set-dotted! set!)
              (rename: lambda/c lambda)
              (rename: case-lambda/c case-lambda)
              (rename: let/c let)
              (rename: let*/c let*)
              (rename: letrec/c letrec)
              (rename: letrec*/c letrec*)
              (rename: cond/c cond)
              (rename: alet/c alet)
              (rename: alet*/c alet*)
              (rename: and-let*/c and-let*)
              (rename: def/c def)
              (rename: def*/c def*)
              (rename: defmethod/c defmethod)
              (rename: defclass/c defclass)
              (rename: defstruct/c defstruct)
              (rename: do/c do)
              (rename: do-while/c do-while))
        (phi: +2 (import: "core/runtime"
                          "core/expander")))
