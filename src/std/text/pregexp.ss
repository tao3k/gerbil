;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; Dorai Sitaram's pregexp, slightly modified
(import :std/error
        (only-in :gerbil/runtime/util __cow-cell-load __cow-cell-store!))
(export pregexp
        pregexp-match-positions
        pregexp-match
        pregexp-split
        pregexp-replace
        pregexp-replace*
        pregexp-quote)

(declare (fixnum) (inlining-limit 150))
(include "pregexp/pregexp.scm")
