;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/dynamic)
(export main)

;; The multicall driver imports this entry point through the expander.
;; Load the compiled parser and dispatcher together to keep startup fast.
;; Command implementations are loaded individually after parsing.
(def (main . args)
  (call-dynamic "gerbil/tools/gxensemble/dispatch" 'run-ensemble args))
