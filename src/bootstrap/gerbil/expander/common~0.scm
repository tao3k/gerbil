(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gx#__DEBUG-EXPANDER
    (if (string? __DEBUG) (##string-contains __DEBUG '"expansion") '#f))
  (define gx#__DEBUG-VERBOSE
    (if (string? __DEBUG) (##string-contains __DEBUG '"verbose") '#f)))
