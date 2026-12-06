;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; SXPath interface

(import :std/error)
(export sxpath)

(declare (inlining-limit 150))

(extern namespace: #f pretty-print)
(include "oleg/myenv-gerbil.scm")
(include "oleg/SXPath.scm")
