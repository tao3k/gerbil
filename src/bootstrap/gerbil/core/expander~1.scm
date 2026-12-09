(declare
  (block)
  (standard-bindings)
  (extended-bindings)
  (inlining-limit 0)
  (not inline-primitives))
(##meta-info cc-options "-D___SINGLE_HOST_LIMIT=8192")
(begin (define |gerbil/core/expander~SyntaxCase[:0:]#syntax| gx#macro-expand-syntax) (define |gerbil/core/expander~SyntaxCase[:0:]#syntax-case| gx#macro-expand-syntax-case))
