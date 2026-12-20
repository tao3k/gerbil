(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#current-expander-context (make-parameter '#f))
  (define gx#current-expander-marks (make-parameter '()))
  (define gx#current-expander-phi (make-parameter '0))
  (define gx#current-expander-path (make-parameter '()))
  (define gx#current-expander-eval (make-parameter '#f))
  (define gx#current-expander-compile (make-parameter '#f))
  (define gx#current-expander-module-eval (make-parameter '#f))
  (define gx#current-expander-module-import (make-parameter '#f))
  (define gx#current-expander-module-prelude (make-parameter '#f))
  (define gx#current-expander-allow-rebind? (make-parameter '#f))
  (define gx#current-expander-compiling? (make-parameter '#f))
  (define gx#current-compilation-target (make-parameter '#f))
  (define gx#expander-context::t
    (##fast-call
     make-class-type
     'gx#expander-context::t
     'expander-context
     (list)
     '(id table)
     (cons (cons 'struct: '#t) '((print: id)))
     ':init!))
  (define gx#expander-context?
    (##fast-call __make-class-predicate gx#expander-context::t))
  (define gx#make-expander-context
    (lambda _%$args236754%_
      (##apply make-instance gx#expander-context::t _%$args236754%_)))
  (define gx#expander-context-id
    (##fast-call __make-class-slot-accessor gx#expander-context::t 'id))
  (define gx#expander-context-table
    (##fast-call __make-class-slot-accessor gx#expander-context::t 'table))
  (define gx#expander-context-id-set!
    (##fast-call __make-class-slot-mutator gx#expander-context::t 'id))
  (define gx#expander-context-table-set!
    (##fast-call __make-class-slot-mutator gx#expander-context::t 'table))
  (define gx#&expander-context-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-context::t
     'id))
  (define gx#&expander-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-context::t
     'table))
  (define gx#&expander-context-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-context::t
     'id))
  (define gx#&expander-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-context::t
     'table))
  (define gx#root-context::t
    (##fast-call
     make-class-type
     'gx#root-context::t
     'root-context
     (list gx#expander-context::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#root-context?
    (##fast-call __make-class-predicate gx#root-context::t))
  (define gx#make-root-context
    (lambda _%$args236751%_
      (##apply make-instance gx#root-context::t _%$args236751%_)))
  (define gx#root-context-id
    (##fast-call __make-class-slot-accessor gx#root-context::t 'id))
  (define gx#root-context-table
    (##fast-call __make-class-slot-accessor gx#root-context::t 'table))
  (define gx#root-context-id-set!
    (##fast-call __make-class-slot-mutator gx#root-context::t 'id))
  (define gx#root-context-table-set!
    (##fast-call __make-class-slot-mutator gx#root-context::t 'table))
  (define gx#&root-context-id
    (##fast-call __make-class-slot-unchecked-accessor gx#root-context::t 'id))
  (define gx#&root-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#root-context::t
     'table))
  (define gx#&root-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#root-context::t 'id))
  (define gx#&root-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#root-context::t
     'table))
  (define gx#phi-context::t
    (##fast-call
     make-class-type
     'gx#phi-context::t
     'phi-context
     (list gx#expander-context::t)
     '(super up down)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#phi-context?
    (##fast-call __make-class-predicate gx#phi-context::t))
  (define gx#make-phi-context
    (lambda _%$args236748%_
      (##apply make-instance gx#phi-context::t _%$args236748%_)))
  (define gx#phi-context-super
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'super))
  (define gx#phi-context-up
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'up))
  (define gx#phi-context-down
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'down))
  (define gx#phi-context-id
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'id))
  (define gx#phi-context-table
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'table))
  (define gx#phi-context-super-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'super))
  (define gx#phi-context-up-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'up))
  (define gx#phi-context-down-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'down))
  (define gx#phi-context-id-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'id))
  (define gx#phi-context-table-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'table))
  (define gx#&phi-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#phi-context::t
     'super))
  (define gx#&phi-context-up
    (##fast-call __make-class-slot-unchecked-accessor gx#phi-context::t 'up))
  (define gx#&phi-context-down
    (##fast-call __make-class-slot-unchecked-accessor gx#phi-context::t 'down))
  (define gx#&phi-context-id
    (##fast-call __make-class-slot-unchecked-accessor gx#phi-context::t 'id))
  (define gx#&phi-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#phi-context::t
     'table))
  (define gx#&phi-context-super-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'super))
  (define gx#&phi-context-up-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'up))
  (define gx#&phi-context-down-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'down))
  (define gx#&phi-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'id))
  (define gx#&phi-context-table-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'table))
  (define gx#top-context::t
    (##fast-call
     make-class-type
     'gx#top-context::t
     'top-context
     (list gx#phi-context::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#top-context?
    (##fast-call __make-class-predicate gx#top-context::t))
  (define gx#make-top-context
    (lambda _%$args236745%_
      (##apply make-instance gx#top-context::t _%$args236745%_)))
  (define gx#top-context-id
    (##fast-call __make-class-slot-accessor gx#top-context::t 'id))
  (define gx#top-context-table
    (##fast-call __make-class-slot-accessor gx#top-context::t 'table))
  (define gx#top-context-super
    (##fast-call __make-class-slot-accessor gx#top-context::t 'super))
  (define gx#top-context-up
    (##fast-call __make-class-slot-accessor gx#top-context::t 'up))
  (define gx#top-context-down
    (##fast-call __make-class-slot-accessor gx#top-context::t 'down))
  (define gx#top-context-id-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'id))
  (define gx#top-context-table-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'table))
  (define gx#top-context-super-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'super))
  (define gx#top-context-up-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'up))
  (define gx#top-context-down-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'down))
  (define gx#&top-context-id
    (##fast-call __make-class-slot-unchecked-accessor gx#top-context::t 'id))
  (define gx#&top-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-context::t
     'table))
  (define gx#&top-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-context::t
     'super))
  (define gx#&top-context-up
    (##fast-call __make-class-slot-unchecked-accessor gx#top-context::t 'up))
  (define gx#&top-context-down
    (##fast-call __make-class-slot-unchecked-accessor gx#top-context::t 'down))
  (define gx#&top-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'id))
  (define gx#&top-context-table-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'table))
  (define gx#&top-context-super-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'super))
  (define gx#&top-context-up-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'up))
  (define gx#&top-context-down-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'down))
  (define gx#module-context::t
    (##fast-call
     make-class-type
     'gx#module-context::t
     'module-context
     (list gx#top-context::t)
     '(ns path import export e code submodules)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#module-context?
    (##fast-call __make-class-predicate gx#module-context::t))
  (define gx#make-module-context
    (lambda _%$args236742%_
      (##apply make-instance gx#module-context::t _%$args236742%_)))
  (define gx#module-context-ns
    (##fast-call __make-class-slot-accessor gx#module-context::t 'ns))
  (define gx#module-context-path
    (##fast-call __make-class-slot-accessor gx#module-context::t 'path))
  (define gx#module-context-import
    (##fast-call __make-class-slot-accessor gx#module-context::t 'import))
  (define gx#module-context-export
    (##fast-call __make-class-slot-accessor gx#module-context::t 'export))
  (define gx#module-context-e
    (##fast-call __make-class-slot-accessor gx#module-context::t 'e))
  (define gx#module-context-code
    (##fast-call __make-class-slot-accessor gx#module-context::t 'code))
  (define gx#module-context-submodules
    (##fast-call __make-class-slot-accessor gx#module-context::t 'submodules))
  (define gx#module-context-id
    (##fast-call __make-class-slot-accessor gx#module-context::t 'id))
  (define gx#module-context-table
    (##fast-call __make-class-slot-accessor gx#module-context::t 'table))
  (define gx#module-context-super
    (##fast-call __make-class-slot-accessor gx#module-context::t 'super))
  (define gx#module-context-up
    (##fast-call __make-class-slot-accessor gx#module-context::t 'up))
  (define gx#module-context-down
    (##fast-call __make-class-slot-accessor gx#module-context::t 'down))
  (define gx#module-context-ns-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'ns))
  (define gx#module-context-path-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'path))
  (define gx#module-context-import-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'import))
  (define gx#module-context-export-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'export))
  (define gx#module-context-e-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'e))
  (define gx#module-context-code-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'code))
  (define gx#module-context-submodules-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'submodules))
  (define gx#module-context-id-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'id))
  (define gx#module-context-table-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'table))
  (define gx#module-context-super-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'super))
  (define gx#module-context-up-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'up))
  (define gx#module-context-down-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'down))
  (define gx#&module-context-ns
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'ns))
  (define gx#&module-context-path
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'path))
  (define gx#&module-context-import
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'import))
  (define gx#&module-context-export
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'export))
  (define gx#&module-context-e
    (##fast-call __make-class-slot-unchecked-accessor gx#module-context::t 'e))
  (define gx#&module-context-code
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'code))
  (define gx#&module-context-submodules
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'submodules))
  (define gx#&module-context-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'id))
  (define gx#&module-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'table))
  (define gx#&module-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'super))
  (define gx#&module-context-up
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'up))
  (define gx#&module-context-down
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'down))
  (define gx#&module-context-ns-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-context::t 'ns))
  (define gx#&module-context-path-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'path))
  (define gx#&module-context-import-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'import))
  (define gx#&module-context-export-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'export))
  (define gx#&module-context-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-context::t 'e))
  (define gx#&module-context-code-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'code))
  (define gx#&module-context-submodules-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'submodules))
  (define gx#&module-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-context::t 'id))
  (define gx#&module-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'table))
  (define gx#&module-context-super-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'super))
  (define gx#&module-context-up-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-context::t 'up))
  (define gx#&module-context-down-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'down))
  (define gx#prelude-context::t
    (##fast-call
     make-class-type
     'gx#prelude-context::t
     'prelude-context
     (list gx#top-context::t)
     '(path import e)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#prelude-context?
    (##fast-call __make-class-predicate gx#prelude-context::t))
  (define gx#make-prelude-context
    (lambda _%$args236739%_
      (##apply make-instance gx#prelude-context::t _%$args236739%_)))
  (define gx#prelude-context-path
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'path))
  (define gx#prelude-context-import
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'import))
  (define gx#prelude-context-e
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'e))
  (define gx#prelude-context-id
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'id))
  (define gx#prelude-context-table
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'table))
  (define gx#prelude-context-super
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'super))
  (define gx#prelude-context-up
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'up))
  (define gx#prelude-context-down
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'down))
  (define gx#prelude-context-path-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'path))
  (define gx#prelude-context-import-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'import))
  (define gx#prelude-context-e-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'e))
  (define gx#prelude-context-id-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'id))
  (define gx#prelude-context-table-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'table))
  (define gx#prelude-context-super-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'super))
  (define gx#prelude-context-up-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'up))
  (define gx#prelude-context-down-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'down))
  (define gx#&prelude-context-path
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'path))
  (define gx#&prelude-context-import
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'import))
  (define gx#&prelude-context-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'e))
  (define gx#&prelude-context-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'id))
  (define gx#&prelude-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'table))
  (define gx#&prelude-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'super))
  (define gx#&prelude-context-up
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'up))
  (define gx#&prelude-context-down
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'down))
  (define gx#&prelude-context-path-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'path))
  (define gx#&prelude-context-import-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'import))
  (define gx#&prelude-context-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#prelude-context::t 'e))
  (define gx#&prelude-context-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'id))
  (define gx#&prelude-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'table))
  (define gx#&prelude-context-super-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'super))
  (define gx#&prelude-context-up-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'up))
  (define gx#&prelude-context-down-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'down))
  (define gx#local-context::t
    (##fast-call
     make-class-type
     'gx#local-context::t
     'local-context
     (list gx#phi-context::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#local-context?
    (##fast-call __make-class-predicate gx#local-context::t))
  (define gx#make-local-context
    (lambda _%$args236736%_
      (##apply make-instance gx#local-context::t _%$args236736%_)))
  (define gx#local-context-id
    (##fast-call __make-class-slot-accessor gx#local-context::t 'id))
  (define gx#local-context-table
    (##fast-call __make-class-slot-accessor gx#local-context::t 'table))
  (define gx#local-context-super
    (##fast-call __make-class-slot-accessor gx#local-context::t 'super))
  (define gx#local-context-up
    (##fast-call __make-class-slot-accessor gx#local-context::t 'up))
  (define gx#local-context-down
    (##fast-call __make-class-slot-accessor gx#local-context::t 'down))
  (define gx#local-context-id-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'id))
  (define gx#local-context-table-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'table))
  (define gx#local-context-super-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'super))
  (define gx#local-context-up-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'up))
  (define gx#local-context-down-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'down))
  (define gx#&local-context-id
    (##fast-call __make-class-slot-unchecked-accessor gx#local-context::t 'id))
  (define gx#&local-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-context::t
     'table))
  (define gx#&local-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-context::t
     'super))
  (define gx#&local-context-up
    (##fast-call __make-class-slot-unchecked-accessor gx#local-context::t 'up))
  (define gx#&local-context-down
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-context::t
     'down))
  (define gx#&local-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-context::t 'id))
  (define gx#&local-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-context::t
     'table))
  (define gx#&local-context-super-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-context::t
     'super))
  (define gx#&local-context-up-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-context::t 'up))
  (define gx#&local-context-down-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-context::t
     'down))
  (define gx#phi-context:::init!__%
    (lambda (_%self236687%_ _%id236688%_ _%super236689%_ _%view236690%_)
      (let ((_%self236700%_ _%self236687%_))
        (if (##fx< '3 (##structure-length _%self236700%_))
            (begin
              (##unchecked-structure-set!
               _%self236700%_
               _%id236688%_
               '1
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self236700%_
               (let ((_%$e236712%_ _%view236690%_))
                 (if _%$e236712%_
                     _%$e236712%_
                     (##fast-call make-symbolic-table__% '#f '0)))
               '2
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self236700%_
               _%super236689%_
               '3
               '#f
               '#f)
              '#!void)
            (error '"struct-instance-init!: too many arguments for struct"
                   _%self236700%_
                   '3
                   (##structure-length _%self236700%_))))))
  (define gx#phi-context:::init!__0
    (lambda (_%self236718%_ _%id236719%_)
      (let* ((_%super236721%_ (gx#current-expander-context))
             (_%view236723%_ '#f))
        (gx#phi-context:::init!__%
         _%self236718%_
         _%id236719%_
         _%super236721%_
         _%view236723%_))))
  (define gx#phi-context:::init!__1
    (lambda (_%self236725%_ _%id236726%_ _%super236727%_)
      (let ((_%view236729%_ '#f))
        (gx#phi-context:::init!__%
         _%self236725%_
         _%id236726%_
         _%super236727%_
         _%view236729%_))))
  (define gx#phi-context:::init!
    (lambda (_g236796_
             _g236797_
             #!optional
             (_g236798_ '#!missing-argument)
             (_g236799_ '#!missing-argument))
      (cond ((##eq? _g236798_ '#!missing-argument)
             (gx#phi-context:::init!__0 _g236796_ _g236797_))
            ((##eq? _g236799_ '#!missing-argument)
             (gx#phi-context:::init!__1 _g236796_ _g236797_ _g236798_))
            (else
             (gx#phi-context:::init!__%
              _g236796_
              _g236797_
              _g236798_
              _g236799_)))))
  (##fast-call
   bind-method!__%
   gx#phi-context::t
   ':init!
   gx#phi-context:::init!
   '#f)
  (define gx#local-context:::init!__%
    (lambda (_%self236526%_ _%super236527%_)
      (let* ((_%self236537%_ _%self236526%_)
             (_%id236549%_ (##gensym 'L))
             (_%table236551%_
              (if _%super236527%_
                  (##fast-call
                   gx#make-local-view__0
                   _%id236549%_
                   (##unchecked-structure-ref _%super236527%_ '2 '#f '#f)
                   _%super236527%_)
                  (##fast-call make-symbolic-table__% '#f '0))))
        (if (##fx< '3 (##structure-length _%self236537%_))
            (begin
              (##unchecked-structure-set!
               _%self236537%_
               _%id236549%_
               '1
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self236537%_
               _%table236551%_
               '2
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self236537%_
               _%super236527%_
               '3
               '#f
               '#f)
              '#!void)
            (error '"struct-instance-init!: too many arguments for struct"
                   _%self236537%_
                   '3
                   (##structure-length _%self236537%_))))))
  (define gx#local-context:::init!__0
    (lambda (_%self236557%_)
      (let ((_%super236559%_ (gx#current-expander-context)))
        (gx#local-context:::init!__% _%self236557%_ _%super236559%_))))
  (define gx#local-context:::init!
    (lambda (_g236800_ #!optional (_g236801_ '#!missing-argument))
      (cond ((##eq? _g236801_ '#!missing-argument)
             (gx#local-context:::init!__0 _g236800_))
            (else (gx#local-context:::init!__% _g236800_ _g236801_)))))
  (##fast-call
   bind-method!__%
   gx#local-context::t
   ':init!
   gx#local-context:::init!
   '#f)
  (define gx#binding::t
    (##fast-call
     make-class-type
     'gx#binding::t
     'binding
     (list)
     '(id key phi properties)
     (cons (cons 'struct: '#t) '((print: id)))
     ':init!))
  (define gx#binding? (##fast-call __make-class-predicate gx#binding::t))
  (define gx#make-binding
    (lambda _%$args236400%_
      (##apply make-instance gx#binding::t _%$args236400%_)))
  (define gx#binding-id
    (##fast-call __make-class-slot-accessor gx#binding::t 'id))
  (define gx#binding-key
    (##fast-call __make-class-slot-accessor gx#binding::t 'key))
  (define gx#binding-phi
    (##fast-call __make-class-slot-accessor gx#binding::t 'phi))
  (define gx#binding-properties
    (##fast-call __make-class-slot-accessor gx#binding::t 'properties))
  (define gx#binding-id-set!
    (##fast-call __make-class-slot-mutator gx#binding::t 'id))
  (define gx#binding-key-set!
    (##fast-call __make-class-slot-mutator gx#binding::t 'key))
  (define gx#binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#binding::t 'phi))
  (define gx#binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#binding::t 'properties))
  (define gx#&binding-id
    (##fast-call __make-class-slot-unchecked-accessor gx#binding::t 'id))
  (define gx#&binding-key
    (##fast-call __make-class-slot-unchecked-accessor gx#binding::t 'key))
  (define gx#&binding-phi
    (##fast-call __make-class-slot-unchecked-accessor gx#binding::t 'phi))
  (define gx#&binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#binding::t
     'properties))
  (define gx#&binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#binding::t 'id))
  (define gx#&binding-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#binding::t 'key))
  (define gx#&binding-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#binding::t 'phi))
  (define gx#&binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#binding::t
     'properties))
  (define gx#binding:::init!
    (lambda (_%self236374%_ _%id236375%_ _%key236376%_ _%phi236377%_)
      (let ((_%self236387%_ _%self236374%_))
        (##unchecked-structure-set! _%self236387%_ _%id236375%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self236387%_ _%key236376%_ '2 '#f '#f)
        (##unchecked-structure-set! _%self236387%_ _%phi236377%_ '3 '#f '#f))))
  (##fast-call bind-method!__% gx#binding::t ':init! gx#binding:::init! '#f)
  (define gx#runtime-binding::t
    (##fast-call
     make-class-type
     'gx#runtime-binding::t
     'runtime-binding
     (list gx#binding::t)
     '(type macro mutable?)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#runtime-binding?
    (##fast-call __make-class-predicate gx#runtime-binding::t))
  (define gx#make-runtime-binding
    (lambda _%$args236249%_
      (##apply make-instance gx#runtime-binding::t _%$args236249%_)))
  (define gx#runtime-binding-type
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'type))
  (define gx#runtime-binding-macro
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'macro))
  (define gx#runtime-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'mutable?))
  (define gx#runtime-binding-id
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'id))
  (define gx#runtime-binding-key
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'key))
  (define gx#runtime-binding-phi
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'phi))
  (define gx#runtime-binding-properties
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'properties))
  (define gx#runtime-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'type))
  (define gx#runtime-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'macro))
  (define gx#runtime-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'mutable?))
  (define gx#runtime-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'id))
  (define gx#runtime-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'key))
  (define gx#runtime-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'phi))
  (define gx#runtime-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'properties))
  (define gx#&runtime-binding-type
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'type))
  (define gx#&runtime-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'macro))
  (define gx#&runtime-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'mutable?))
  (define gx#&runtime-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'id))
  (define gx#&runtime-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'key))
  (define gx#&runtime-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'phi))
  (define gx#&runtime-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'properties))
  (define gx#&runtime-binding-type-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'type))
  (define gx#&runtime-binding-macro-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'macro))
  (define gx#&runtime-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'mutable?))
  (define gx#&runtime-binding-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'id))
  (define gx#&runtime-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'key))
  (define gx#&runtime-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'phi))
  (define gx#&runtime-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'properties))
  (define gx#local-binding::t
    (##fast-call
     make-class-type
     'gx#local-binding::t
     'local-binding
     (list gx#runtime-binding::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#local-binding?
    (##fast-call __make-class-predicate gx#local-binding::t))
  (define gx#make-local-binding
    (lambda _%$args236246%_
      (##apply make-instance gx#local-binding::t _%$args236246%_)))
  (define gx#local-binding-id
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'id))
  (define gx#local-binding-key
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'key))
  (define gx#local-binding-phi
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'phi))
  (define gx#local-binding-properties
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'properties))
  (define gx#local-binding-type
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'type))
  (define gx#local-binding-macro
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'macro))
  (define gx#local-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'mutable?))
  (define gx#local-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'id))
  (define gx#local-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'key))
  (define gx#local-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'phi))
  (define gx#local-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'properties))
  (define gx#local-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'type))
  (define gx#local-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'macro))
  (define gx#local-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'mutable?))
  (define gx#&local-binding-id
    (##fast-call __make-class-slot-unchecked-accessor gx#local-binding::t 'id))
  (define gx#&local-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'key))
  (define gx#&local-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'phi))
  (define gx#&local-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'properties))
  (define gx#&local-binding-type
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'type))
  (define gx#&local-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'macro))
  (define gx#&local-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'mutable?))
  (define gx#&local-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-binding::t 'id))
  (define gx#&local-binding-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-binding::t 'key))
  (define gx#&local-binding-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-binding::t 'phi))
  (define gx#&local-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-binding::t
     'properties))
  (define gx#&local-binding-type-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-binding::t
     'type))
  (define gx#&local-binding-macro-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-binding::t
     'macro))
  (define gx#&local-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-binding::t
     'mutable?))
  (define gx#top-binding::t
    (##fast-call
     make-class-type
     'gx#top-binding::t
     'top-binding
     (list gx#runtime-binding::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#top-binding?
    (##fast-call __make-class-predicate gx#top-binding::t))
  (define gx#make-top-binding
    (lambda _%$args236243%_
      (##apply make-instance gx#top-binding::t _%$args236243%_)))
  (define gx#top-binding-id
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'id))
  (define gx#top-binding-key
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'key))
  (define gx#top-binding-phi
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'phi))
  (define gx#top-binding-properties
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'properties))
  (define gx#top-binding-type
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'type))
  (define gx#top-binding-macro
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'macro))
  (define gx#top-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'mutable?))
  (define gx#top-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'id))
  (define gx#top-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'key))
  (define gx#top-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'phi))
  (define gx#top-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'properties))
  (define gx#top-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'type))
  (define gx#top-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'macro))
  (define gx#top-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'mutable?))
  (define gx#&top-binding-id
    (##fast-call __make-class-slot-unchecked-accessor gx#top-binding::t 'id))
  (define gx#&top-binding-key
    (##fast-call __make-class-slot-unchecked-accessor gx#top-binding::t 'key))
  (define gx#&top-binding-phi
    (##fast-call __make-class-slot-unchecked-accessor gx#top-binding::t 'phi))
  (define gx#&top-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-binding::t
     'properties))
  (define gx#&top-binding-type
    (##fast-call __make-class-slot-unchecked-accessor gx#top-binding::t 'type))
  (define gx#&top-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-binding::t
     'macro))
  (define gx#&top-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-binding::t
     'mutable?))
  (define gx#&top-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'id))
  (define gx#&top-binding-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'key))
  (define gx#&top-binding-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'phi))
  (define gx#&top-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-binding::t
     'properties))
  (define gx#&top-binding-type-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'type))
  (define gx#&top-binding-macro-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'macro))
  (define gx#&top-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-binding::t
     'mutable?))
  (define gx#module-binding::t
    (##fast-call
     make-class-type
     'gx#module-binding::t
     'module-binding
     (list gx#top-binding::t)
     '(context)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#module-binding?
    (##fast-call __make-class-predicate gx#module-binding::t))
  (define gx#make-module-binding
    (lambda _%$args236240%_
      (##apply make-instance gx#module-binding::t _%$args236240%_)))
  (define gx#module-binding-context
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'context))
  (define gx#module-binding-id
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'id))
  (define gx#module-binding-key
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'key))
  (define gx#module-binding-phi
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'phi))
  (define gx#module-binding-properties
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'properties))
  (define gx#module-binding-type
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'type))
  (define gx#module-binding-macro
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'macro))
  (define gx#module-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'mutable?))
  (define gx#module-binding-context-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'context))
  (define gx#module-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'id))
  (define gx#module-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'key))
  (define gx#module-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'phi))
  (define gx#module-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'properties))
  (define gx#module-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'type))
  (define gx#module-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'macro))
  (define gx#module-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'mutable?))
  (define gx#&module-binding-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'context))
  (define gx#&module-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'id))
  (define gx#&module-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'key))
  (define gx#&module-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'phi))
  (define gx#&module-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'properties))
  (define gx#&module-binding-type
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'type))
  (define gx#&module-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'macro))
  (define gx#&module-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'mutable?))
  (define gx#&module-binding-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'context))
  (define gx#&module-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-binding::t 'id))
  (define gx#&module-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'key))
  (define gx#&module-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'phi))
  (define gx#&module-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'properties))
  (define gx#&module-binding-type-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'type))
  (define gx#&module-binding-macro-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'macro))
  (define gx#&module-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'mutable?))
  (define gx#extern-binding::t
    (##fast-call
     make-class-type
     'gx#extern-binding::t
     'extern-binding
     (list gx#top-binding::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#extern-binding?
    (##fast-call __make-class-predicate gx#extern-binding::t))
  (define gx#make-extern-binding
    (lambda _%$args236237%_
      (##apply make-instance gx#extern-binding::t _%$args236237%_)))
  (define gx#extern-binding-id
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'id))
  (define gx#extern-binding-key
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'key))
  (define gx#extern-binding-phi
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'phi))
  (define gx#extern-binding-properties
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'properties))
  (define gx#extern-binding-type
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'type))
  (define gx#extern-binding-macro
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'macro))
  (define gx#extern-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'mutable?))
  (define gx#extern-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'id))
  (define gx#extern-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'key))
  (define gx#extern-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'phi))
  (define gx#extern-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'properties))
  (define gx#extern-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'type))
  (define gx#extern-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'macro))
  (define gx#extern-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'mutable?))
  (define gx#&extern-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'id))
  (define gx#&extern-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'key))
  (define gx#&extern-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'phi))
  (define gx#&extern-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'properties))
  (define gx#&extern-binding-type
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'type))
  (define gx#&extern-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'macro))
  (define gx#&extern-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'mutable?))
  (define gx#&extern-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#extern-binding::t 'id))
  (define gx#&extern-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'key))
  (define gx#&extern-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'phi))
  (define gx#&extern-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'properties))
  (define gx#&extern-binding-type-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'type))
  (define gx#&extern-binding-macro-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'macro))
  (define gx#&extern-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'mutable?))
  (define gx#runtime-binding:::init! gx#binding:::init!)
  (##fast-call
   bind-method!__%
   gx#runtime-binding::t
   ':init!
   gx#runtime-binding:::init!
   '#f)
  (define gx#local-binding:::init! gx#binding:::init!)
  (##fast-call
   bind-method!__%
   gx#local-binding::t
   ':init!
   gx#local-binding:::init!
   '#f)
  (define gx#top-binding:::init! gx#binding:::init!)
  (##fast-call
   bind-method!__%
   gx#top-binding::t
   ':init!
   gx#top-binding:::init!
   '#f)
  (define gx#module-binding:::init!
    (lambda (_%self235844%_
             _%id235845%_
             _%key235846%_
             _%phi235847%_
             _%ctx235848%_)
      (let ((_%self235858%_ _%self235844%_))
        (gx#binding:::init!
         _%self235858%_
         _%id235845%_
         _%key235846%_
         _%phi235847%_)
        (##unchecked-structure-set! _%self235858%_ _%ctx235848%_ '8 '#f '#f))))
  (##fast-call
   bind-method!__%
   gx#module-binding::t
   ':init!
   gx#module-binding:::init!
   '#f)
  (define gx#extern-binding:::init! gx#binding:::init!)
  (##fast-call
   bind-method!__%
   gx#extern-binding::t
   ':init!
   gx#extern-binding:::init!
   '#f)
  (define gx#syntax-binding::t
    (##fast-call
     make-class-type
     'gx#syntax-binding::t
     'syntax-binding
     (list gx#binding::t)
     '(e)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     ':init!))
  (define gx#syntax-binding?
    (##fast-call __make-class-predicate gx#syntax-binding::t))
  (define gx#make-syntax-binding
    (lambda _%$args235597%_
      (##apply make-instance gx#syntax-binding::t _%$args235597%_)))
  (define gx#syntax-binding-e
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'e))
  (define gx#syntax-binding-id
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'id))
  (define gx#syntax-binding-key
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'key))
  (define gx#syntax-binding-phi
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'phi))
  (define gx#syntax-binding-properties
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'properties))
  (define gx#syntax-binding-e-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'e))
  (define gx#syntax-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'id))
  (define gx#syntax-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'key))
  (define gx#syntax-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'phi))
  (define gx#syntax-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'properties))
  (define gx#&syntax-binding-e
    (##fast-call __make-class-slot-unchecked-accessor gx#syntax-binding::t 'e))
  (define gx#&syntax-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-binding::t
     'id))
  (define gx#&syntax-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-binding::t
     'key))
  (define gx#&syntax-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-binding::t
     'phi))
  (define gx#&syntax-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-binding::t
     'properties))
  (define gx#&syntax-binding-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-binding::t 'e))
  (define gx#&syntax-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-binding::t 'id))
  (define gx#&syntax-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-binding::t
     'key))
  (define gx#&syntax-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-binding::t
     'phi))
  (define gx#&syntax-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-binding::t
     'properties))
  (define gx#import-binding::t
    (##fast-call
     make-class-type
     'gx#import-binding::t
     'import-binding
     (list gx#binding::t)
     '(e context weak?)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     ':init!))
  (define gx#import-binding?
    (##fast-call __make-class-predicate gx#import-binding::t))
  (define gx#make-import-binding
    (lambda _%$args235594%_
      (##apply make-instance gx#import-binding::t _%$args235594%_)))
  (define gx#import-binding-e
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'e))
  (define gx#import-binding-context
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'context))
  (define gx#import-binding-weak?
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'weak?))
  (define gx#import-binding-id
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'id))
  (define gx#import-binding-key
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'key))
  (define gx#import-binding-phi
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'phi))
  (define gx#import-binding-properties
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'properties))
  (define gx#import-binding-e-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'e))
  (define gx#import-binding-context-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'context))
  (define gx#import-binding-weak?-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'weak?))
  (define gx#import-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'id))
  (define gx#import-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'key))
  (define gx#import-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'phi))
  (define gx#import-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'properties))
  (define gx#&import-binding-e
    (##fast-call __make-class-slot-unchecked-accessor gx#import-binding::t 'e))
  (define gx#&import-binding-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'context))
  (define gx#&import-binding-weak?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'weak?))
  (define gx#&import-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'id))
  (define gx#&import-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'key))
  (define gx#&import-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'phi))
  (define gx#&import-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'properties))
  (define gx#&import-binding-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-binding::t 'e))
  (define gx#&import-binding-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'context))
  (define gx#&import-binding-weak?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'weak?))
  (define gx#&import-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-binding::t 'id))
  (define gx#&import-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'key))
  (define gx#&import-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'phi))
  (define gx#&import-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'properties))
  (define gx#alias-binding::t
    (##fast-call
     make-class-type
     'gx#alias-binding::t
     'alias-binding
     (list gx#binding::t)
     '(e)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print: e))))
     ':init!))
  (define gx#alias-binding?
    (##fast-call __make-class-predicate gx#alias-binding::t))
  (define gx#make-alias-binding
    (lambda _%$args235591%_
      (##apply make-instance gx#alias-binding::t _%$args235591%_)))
  (define gx#alias-binding-e
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'e))
  (define gx#alias-binding-id
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'id))
  (define gx#alias-binding-key
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'key))
  (define gx#alias-binding-phi
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'phi))
  (define gx#alias-binding-properties
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'properties))
  (define gx#alias-binding-e-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'e))
  (define gx#alias-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'id))
  (define gx#alias-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'key))
  (define gx#alias-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'phi))
  (define gx#alias-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'properties))
  (define gx#&alias-binding-e
    (##fast-call __make-class-slot-unchecked-accessor gx#alias-binding::t 'e))
  (define gx#&alias-binding-id
    (##fast-call __make-class-slot-unchecked-accessor gx#alias-binding::t 'id))
  (define gx#&alias-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#alias-binding::t
     'key))
  (define gx#&alias-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#alias-binding::t
     'phi))
  (define gx#&alias-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#alias-binding::t
     'properties))
  (define gx#&alias-binding-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#alias-binding::t 'e))
  (define gx#&alias-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#alias-binding::t 'id))
  (define gx#&alias-binding-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#alias-binding::t 'key))
  (define gx#&alias-binding-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#alias-binding::t 'phi))
  (define gx#&alias-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#alias-binding::t
     'properties))
  (define gx#syntax-binding:::init!
    (lambda (_%self235564%_
             _%id235565%_
             _%key235566%_
             _%phi235567%_
             _%e235568%_)
      (let ((_%self235578%_ _%self235564%_))
        (gx#binding:::init!
         _%self235578%_
         _%id235565%_
         _%key235566%_
         _%phi235567%_)
        (##unchecked-structure-set! _%self235578%_ _%e235568%_ '5 '#f '#f))))
  (##fast-call
   bind-method!__%
   gx#syntax-binding::t
   ':init!
   gx#syntax-binding:::init!
   '#f)
  (define gx#import-binding:::init!
    (lambda (_%self235413%_
             _%id235414%_
             _%key235415%_
             _%phi235416%_
             _%e235417%_
             _%ctx235418%_
             _%weak?235419%_)
      (let ((_%self235429%_ _%self235413%_))
        (gx#binding:::init!
         _%self235429%_
         _%id235414%_
         _%key235415%_
         _%phi235416%_)
        (##unchecked-structure-set! _%self235429%_ _%e235417%_ '5 '#f '#f)
        (##unchecked-structure-set! _%self235429%_ _%ctx235418%_ '6 '#f '#f)
        (##unchecked-structure-set!
         _%self235429%_
         _%weak?235419%_
         '7
         '#f
         '#f))))
  (##fast-call
   bind-method!__%
   gx#import-binding::t
   ':init!
   gx#import-binding:::init!
   '#f)
  (define gx#alias-binding:::init!
    (lambda (_%self235264%_
             _%id235265%_
             _%key235266%_
             _%phi235267%_
             _%e235268%_)
      (let ((_%self235278%_ _%self235264%_))
        (gx#binding:::init!
         _%self235278%_
         _%id235265%_
         _%key235266%_
         _%phi235267%_)
        (##unchecked-structure-set! _%self235278%_ _%e235268%_ '5 '#f '#f))))
  (##fast-call
   bind-method!__%
   gx#alias-binding::t
   ':init!
   gx#alias-binding:::init!
   '#f)
  (define gx#expander::t
    (##fast-call
     make-class-type
     'gx#expander::t
     'expander
     (list)
     '(e)
     (cons (cons 'struct: '#t) '((print:)))
     '#f))
  (define gx#expander? (##fast-call __make-class-predicate gx#expander::t))
  (define gx#make-expander
    (lambda _%$args235139%_
      (##apply make-instance gx#expander::t _%$args235139%_)))
  (define gx#expander-e
    (##fast-call __make-class-slot-accessor gx#expander::t 'e))
  (define gx#expander-e-set!
    (##fast-call __make-class-slot-mutator gx#expander::t 'e))
  (define gx#&expander-e
    (##fast-call __make-class-slot-unchecked-accessor gx#expander::t 'e))
  (define gx#&expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#expander::t 'e))
  (define gx#core-expander::t
    (##fast-call
     make-class-type
     'gx#core-expander::t
     'core-expander
     (list gx#expander::t)
     '(id compile-top)
     (cons (cons 'struct: '#t) '((print: id)))
     '#f))
  (define gx#core-expander?
    (##fast-call __make-class-predicate gx#core-expander::t))
  (define gx#make-core-expander
    (lambda _%$args235136%_
      (##apply make-instance gx#core-expander::t _%$args235136%_)))
  (define gx#core-expander-id
    (##fast-call __make-class-slot-accessor gx#core-expander::t 'id))
  (define gx#core-expander-compile-top
    (##fast-call __make-class-slot-accessor gx#core-expander::t 'compile-top))
  (define gx#core-expander-e
    (##fast-call __make-class-slot-accessor gx#core-expander::t 'e))
  (define gx#core-expander-id-set!
    (##fast-call __make-class-slot-mutator gx#core-expander::t 'id))
  (define gx#core-expander-compile-top-set!
    (##fast-call __make-class-slot-mutator gx#core-expander::t 'compile-top))
  (define gx#core-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#core-expander::t 'e))
  (define gx#&core-expander-id
    (##fast-call __make-class-slot-unchecked-accessor gx#core-expander::t 'id))
  (define gx#&core-expander-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#core-expander::t
     'compile-top))
  (define gx#&core-expander-e
    (##fast-call __make-class-slot-unchecked-accessor gx#core-expander::t 'e))
  (define gx#&core-expander-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#core-expander::t 'id))
  (define gx#&core-expander-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#core-expander::t
     'compile-top))
  (define gx#&core-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#core-expander::t 'e))
  (define gx#expression-form::t
    (##fast-call
     make-class-type
     'gx#expression-form::t
     'expression-form
     (list gx#core-expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#expression-form?
    (##fast-call __make-class-predicate gx#expression-form::t))
  (define gx#make-expression-form
    (lambda _%$args235133%_
      (##apply make-instance gx#expression-form::t _%$args235133%_)))
  (define gx#expression-form-e
    (##fast-call __make-class-slot-accessor gx#expression-form::t 'e))
  (define gx#expression-form-id
    (##fast-call __make-class-slot-accessor gx#expression-form::t 'id))
  (define gx#expression-form-compile-top
    (##fast-call
     __make-class-slot-accessor
     gx#expression-form::t
     'compile-top))
  (define gx#expression-form-e-set!
    (##fast-call __make-class-slot-mutator gx#expression-form::t 'e))
  (define gx#expression-form-id-set!
    (##fast-call __make-class-slot-mutator gx#expression-form::t 'id))
  (define gx#expression-form-compile-top-set!
    (##fast-call __make-class-slot-mutator gx#expression-form::t 'compile-top))
  (define gx#&expression-form-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expression-form::t
     'e))
  (define gx#&expression-form-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expression-form::t
     'id))
  (define gx#&expression-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expression-form::t
     'compile-top))
  (define gx#&expression-form-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#expression-form::t 'e))
  (define gx#&expression-form-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expression-form::t
     'id))
  (define gx#&expression-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expression-form::t
     'compile-top))
  (define gx#special-form::t
    (##fast-call
     make-class-type
     'gx#special-form::t
     'special-form
     (list gx#core-expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#special-form?
    (##fast-call __make-class-predicate gx#special-form::t))
  (define gx#make-special-form
    (lambda _%$args235130%_
      (##apply make-instance gx#special-form::t _%$args235130%_)))
  (define gx#special-form-e
    (##fast-call __make-class-slot-accessor gx#special-form::t 'e))
  (define gx#special-form-id
    (##fast-call __make-class-slot-accessor gx#special-form::t 'id))
  (define gx#special-form-compile-top
    (##fast-call __make-class-slot-accessor gx#special-form::t 'compile-top))
  (define gx#special-form-e-set!
    (##fast-call __make-class-slot-mutator gx#special-form::t 'e))
  (define gx#special-form-id-set!
    (##fast-call __make-class-slot-mutator gx#special-form::t 'id))
  (define gx#special-form-compile-top-set!
    (##fast-call __make-class-slot-mutator gx#special-form::t 'compile-top))
  (define gx#&special-form-e
    (##fast-call __make-class-slot-unchecked-accessor gx#special-form::t 'e))
  (define gx#&special-form-id
    (##fast-call __make-class-slot-unchecked-accessor gx#special-form::t 'id))
  (define gx#&special-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#special-form::t
     'compile-top))
  (define gx#&special-form-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#special-form::t 'e))
  (define gx#&special-form-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#special-form::t 'id))
  (define gx#&special-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#special-form::t
     'compile-top))
  (define gx#definition-form::t
    (##fast-call
     make-class-type
     'gx#definition-form::t
     'definition-form
     (list gx#special-form::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#definition-form?
    (##fast-call __make-class-predicate gx#definition-form::t))
  (define gx#make-definition-form
    (lambda _%$args235127%_
      (##apply make-instance gx#definition-form::t _%$args235127%_)))
  (define gx#definition-form-e
    (##fast-call __make-class-slot-accessor gx#definition-form::t 'e))
  (define gx#definition-form-id
    (##fast-call __make-class-slot-accessor gx#definition-form::t 'id))
  (define gx#definition-form-compile-top
    (##fast-call
     __make-class-slot-accessor
     gx#definition-form::t
     'compile-top))
  (define gx#definition-form-e-set!
    (##fast-call __make-class-slot-mutator gx#definition-form::t 'e))
  (define gx#definition-form-id-set!
    (##fast-call __make-class-slot-mutator gx#definition-form::t 'id))
  (define gx#definition-form-compile-top-set!
    (##fast-call __make-class-slot-mutator gx#definition-form::t 'compile-top))
  (define gx#&definition-form-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#definition-form::t
     'e))
  (define gx#&definition-form-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#definition-form::t
     'id))
  (define gx#&definition-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#definition-form::t
     'compile-top))
  (define gx#&definition-form-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#definition-form::t 'e))
  (define gx#&definition-form-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#definition-form::t
     'id))
  (define gx#&definition-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#definition-form::t
     'compile-top))
  (define gx#top-special-form::t
    (##fast-call
     make-class-type
     'gx#top-special-form::t
     'top-special-form
     (list gx#special-form::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#top-special-form?
    (##fast-call __make-class-predicate gx#top-special-form::t))
  (define gx#make-top-special-form
    (lambda _%$args235124%_
      (##apply make-instance gx#top-special-form::t _%$args235124%_)))
  (define gx#top-special-form-e
    (##fast-call __make-class-slot-accessor gx#top-special-form::t 'e))
  (define gx#top-special-form-id
    (##fast-call __make-class-slot-accessor gx#top-special-form::t 'id))
  (define gx#top-special-form-compile-top
    (##fast-call
     __make-class-slot-accessor
     gx#top-special-form::t
     'compile-top))
  (define gx#top-special-form-e-set!
    (##fast-call __make-class-slot-mutator gx#top-special-form::t 'e))
  (define gx#top-special-form-id-set!
    (##fast-call __make-class-slot-mutator gx#top-special-form::t 'id))
  (define gx#top-special-form-compile-top-set!
    (##fast-call
     __make-class-slot-mutator
     gx#top-special-form::t
     'compile-top))
  (define gx#&top-special-form-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-special-form::t
     'e))
  (define gx#&top-special-form-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-special-form::t
     'id))
  (define gx#&top-special-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-special-form::t
     'compile-top))
  (define gx#&top-special-form-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-special-form::t
     'e))
  (define gx#&top-special-form-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-special-form::t
     'id))
  (define gx#&top-special-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-special-form::t
     'compile-top))
  (define gx#module-special-form::t
    (##fast-call
     make-class-type
     'gx#module-special-form::t
     'module-special-form
     (list gx#top-special-form::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#module-special-form?
    (##fast-call __make-class-predicate gx#module-special-form::t))
  (define gx#make-module-special-form
    (lambda _%$args235121%_
      (##apply make-instance gx#module-special-form::t _%$args235121%_)))
  (define gx#module-special-form-e
    (##fast-call __make-class-slot-accessor gx#module-special-form::t 'e))
  (define gx#module-special-form-id
    (##fast-call __make-class-slot-accessor gx#module-special-form::t 'id))
  (define gx#module-special-form-compile-top
    (##fast-call
     __make-class-slot-accessor
     gx#module-special-form::t
     'compile-top))
  (define gx#module-special-form-e-set!
    (##fast-call __make-class-slot-mutator gx#module-special-form::t 'e))
  (define gx#module-special-form-id-set!
    (##fast-call __make-class-slot-mutator gx#module-special-form::t 'id))
  (define gx#module-special-form-compile-top-set!
    (##fast-call
     __make-class-slot-mutator
     gx#module-special-form::t
     'compile-top))
  (define gx#&module-special-form-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-special-form::t
     'e))
  (define gx#&module-special-form-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-special-form::t
     'id))
  (define gx#&module-special-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-special-form::t
     'compile-top))
  (define gx#&module-special-form-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-special-form::t
     'e))
  (define gx#&module-special-form-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-special-form::t
     'id))
  (define gx#&module-special-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-special-form::t
     'compile-top))
  (define gx#feature-expander::t
    (##fast-call
     make-class-type
     'gx#feature-expander::t
     'feature-expander
     (list gx#expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#feature-expander?
    (##fast-call __make-class-predicate gx#feature-expander::t))
  (define gx#make-feature-expander
    (lambda _%$args235118%_
      (##apply make-instance gx#feature-expander::t _%$args235118%_)))
  (define gx#feature-expander-e
    (##fast-call __make-class-slot-accessor gx#feature-expander::t 'e))
  (define gx#feature-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#feature-expander::t 'e))
  (define gx#&feature-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#feature-expander::t
     'e))
  (define gx#&feature-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#feature-expander::t
     'e))
  (define gx#private-feature-expander::t
    (##fast-call
     make-class-type
     'gx#private-feature-expander::t
     'private-feature-expander
     (list gx#feature-expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#private-feature-expander?
    (##fast-call __make-class-predicate gx#private-feature-expander::t))
  (define gx#make-private-feature-expander
    (lambda _%$args235115%_
      (##apply make-instance gx#private-feature-expander::t _%$args235115%_)))
  (define gx#private-feature-expander-e
    (##fast-call __make-class-slot-accessor gx#private-feature-expander::t 'e))
  (define gx#private-feature-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#private-feature-expander::t 'e))
  (define gx#&private-feature-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#private-feature-expander::t
     'e))
  (define gx#&private-feature-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#private-feature-expander::t
     'e))
  (define gx#reserved-expander::t
    (##fast-call
     make-class-type
     'gx#reserved-expander::t
     'reserved-expander
     (list gx#expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#reserved-expander?
    (##fast-call __make-class-predicate gx#reserved-expander::t))
  (define gx#make-reserved-expander
    (lambda _%$args235112%_
      (##apply make-instance gx#reserved-expander::t _%$args235112%_)))
  (define gx#reserved-expander-e
    (##fast-call __make-class-slot-accessor gx#reserved-expander::t 'e))
  (define gx#reserved-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#reserved-expander::t 'e))
  (define gx#&reserved-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#reserved-expander::t
     'e))
  (define gx#&reserved-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#reserved-expander::t
     'e))
  (define gx#macro-expander::t
    (##fast-call
     make-class-type
     'gx#macro-expander::t
     'macro-expander
     (list gx#expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#macro-expander?
    (##fast-call __make-class-predicate gx#macro-expander::t))
  (define gx#make-macro-expander
    (lambda _%$args235109%_
      (##apply make-instance gx#macro-expander::t _%$args235109%_)))
  (define gx#macro-expander-e
    (##fast-call __make-class-slot-accessor gx#macro-expander::t 'e))
  (define gx#macro-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#macro-expander::t 'e))
  (define gx#&macro-expander-e
    (##fast-call __make-class-slot-unchecked-accessor gx#macro-expander::t 'e))
  (define gx#&macro-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#macro-expander::t 'e))
  (define gx#rename-macro-expander::t
    (##fast-call
     make-class-type
     'gx#rename-macro-expander::t
     'rename-macro-expander
     (list gx#macro-expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#rename-macro-expander?
    (##fast-call __make-class-predicate gx#rename-macro-expander::t))
  (define gx#make-rename-macro-expander
    (lambda _%$args235106%_
      (##apply make-instance gx#rename-macro-expander::t _%$args235106%_)))
  (define gx#rename-macro-expander-e
    (##fast-call __make-class-slot-accessor gx#rename-macro-expander::t 'e))
  (define gx#rename-macro-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#rename-macro-expander::t 'e))
  (define gx#&rename-macro-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#rename-macro-expander::t
     'e))
  (define gx#&rename-macro-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#rename-macro-expander::t
     'e))
  (define gx#user-expander::t
    (##fast-call
     make-class-type
     'gx#user-expander::t
     'user-expander
     (list gx#macro-expander::t)
     '(context phi)
     (cons (cons 'struct: '#t) '((print:)))
     '#f))
  (define gx#user-expander?
    (##fast-call __make-class-predicate gx#user-expander::t))
  (define gx#make-user-expander
    (lambda _%$args235103%_
      (##apply make-instance gx#user-expander::t _%$args235103%_)))
  (define gx#user-expander-context
    (##fast-call __make-class-slot-accessor gx#user-expander::t 'context))
  (define gx#user-expander-phi
    (##fast-call __make-class-slot-accessor gx#user-expander::t 'phi))
  (define gx#user-expander-e
    (##fast-call __make-class-slot-accessor gx#user-expander::t 'e))
  (define gx#user-expander-context-set!
    (##fast-call __make-class-slot-mutator gx#user-expander::t 'context))
  (define gx#user-expander-phi-set!
    (##fast-call __make-class-slot-mutator gx#user-expander::t 'phi))
  (define gx#user-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#user-expander::t 'e))
  (define gx#&user-expander-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#user-expander::t
     'context))
  (define gx#&user-expander-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#user-expander::t
     'phi))
  (define gx#&user-expander-e
    (##fast-call __make-class-slot-unchecked-accessor gx#user-expander::t 'e))
  (define gx#&user-expander-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#user-expander::t
     'context))
  (define gx#&user-expander-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#user-expander::t 'phi))
  (define gx#&user-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#user-expander::t 'e))
  (define gx#expander-mark::t
    (##fast-call
     make-class-type
     'gx#expander-mark::t
     'expander-mark
     (list)
     '(subst context phi trace)
     (cons (cons 'struct: '#t) '((print:)))
     '#f))
  (define gx#expander-mark?
    (##fast-call __make-class-predicate gx#expander-mark::t))
  (define gx#make-expander-mark
    (lambda _%$args235100%_
      (##apply make-instance gx#expander-mark::t _%$args235100%_)))
  (define gx#expander-mark-subst
    (##fast-call __make-class-slot-accessor gx#expander-mark::t 'subst))
  (define gx#expander-mark-context
    (##fast-call __make-class-slot-accessor gx#expander-mark::t 'context))
  (define gx#expander-mark-phi
    (##fast-call __make-class-slot-accessor gx#expander-mark::t 'phi))
  (define gx#expander-mark-trace
    (##fast-call __make-class-slot-accessor gx#expander-mark::t 'trace))
  (define gx#expander-mark-subst-set!
    (##fast-call __make-class-slot-mutator gx#expander-mark::t 'subst))
  (define gx#expander-mark-context-set!
    (##fast-call __make-class-slot-mutator gx#expander-mark::t 'context))
  (define gx#expander-mark-phi-set!
    (##fast-call __make-class-slot-mutator gx#expander-mark::t 'phi))
  (define gx#expander-mark-trace-set!
    (##fast-call __make-class-slot-mutator gx#expander-mark::t 'trace))
  (define gx#&expander-mark-subst
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-mark::t
     'subst))
  (define gx#&expander-mark-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-mark::t
     'context))
  (define gx#&expander-mark-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-mark::t
     'phi))
  (define gx#&expander-mark-trace
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-mark::t
     'trace))
  (define gx#&expander-mark-subst-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-mark::t
     'subst))
  (define gx#&expander-mark-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-mark::t
     'context))
  (define gx#&expander-mark-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#expander-mark::t 'phi))
  (define gx#&expander-mark-trace-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-mark::t
     'trace))
  (define gx#raise-syntax-error
    (lambda (_%ctx235084%_ _%message235085%_ _%stx235086%_ . _%details235087%_)
      (let ((_%ctx235098%_
             (let ((_%$e235089%_ _%ctx235084%_))
               (if _%$e235089%_
                   _%$e235089%_
                   (let ((_%$e235092%_ (gx#core-context-top__0)))
                     (if _%$e235092%_
                         (let ((_%ctx235095%_ _%$e235092%_))
                           (list 'expand
                                 (##structure-ref
                                  _%ctx235095%_
                                  '1
                                  gx#expander-context::t
                                  '#f)))
                         '#f))))))
        (##fast-call
         raise
         (##fast-call
          make-syntax-error
          _%message235085%_
          (cons _%stx235086%_ _%details235087%_)
          _%ctx235098%_
          (gx#current-expander-context)
          (gx#current-expander-marks)
          (gx#current-expander-phi))))))
  (define gx#eval-syntax__%
    (lambda (_%stx235071%_ _%expression?235072%_)
      (gx#eval-syntax*
       (gx#core-expand__% _%stx235071%_ _%expression?235072%_))))
  (define gx#eval-syntax__0
    (lambda (_%stx235077%_)
      (let ((_%expression?235079%_ '#f))
        (gx#eval-syntax__% _%stx235077%_ _%expression?235079%_))))
  (define gx#eval-syntax
    (lambda (_g236802_ #!optional (_g236803_ '#!missing-argument))
      (cond ((##eq? _g236803_ '#!missing-argument)
             (gx#eval-syntax__0 _g236802_))
            (else (gx#eval-syntax__% _g236802_ _g236803_)))))
  (define gx#eval-syntax+1__%
    (lambda (_%stx235056%_ _%expression?235057%_)
      (##fast-call
       call-with-parameters__1
       (lambda () (gx#eval-syntax__% _%stx235056%_ _%expression?235057%_))
       gx#current-expander-phi
       (fx+ (gx#current-expander-phi) '1))))
  (define gx#eval-syntax+1__0
    (lambda (_%stx235063%_)
      (let ((_%expression?235065%_ '#f))
        (gx#eval-syntax+1__% _%stx235063%_ _%expression?235065%_))))
  (define gx#eval-syntax+1
    (lambda (_g236804_ #!optional (_g236805_ '#!missing-argument))
      (cond ((##eq? _g236805_ '#!missing-argument)
             (gx#eval-syntax+1__0 _g236804_))
            (else (gx#eval-syntax+1__% _g236804_ _g236805_)))))
  (define gx#eval-expression+1
    (lambda (_%stx235053%_) (gx#eval-syntax+1__% _%stx235053%_ '#t)))
  (define gx#eval-syntax*
    (lambda (_%stx235051%_)
      ((gx#current-expander-eval)
       ((gx#current-expander-compile) _%stx235051%_))))
  (define gx#core-expand__%
    (lambda (_%stx235034%_ _%expression?235035%_)
      (letrec ((_%expand235037%_
                (lambda ()
                  (if _%expression?235035%_
                      (gx#core-expand-expression _%stx235034%_)
                      (gx#core-expand-top _%stx235034%_)))))
        (if (gx#current-local-index)
            (_%expand235037%_)
            (##fast-call
             call-with-parameters__1
             (lambda () (_%expand235037%_))
             gx#current-local-index
             (##fast-call gx#make-local-index))))))
  (define gx#core-expand__0
    (lambda (_%stx235044%_)
      (let ((_%expression?235046%_ '#f))
        (gx#core-expand__% _%stx235044%_ _%expression?235046%_))))
  (define gx#core-expand
    (lambda (_g236806_ #!optional (_g236807_ '#!missing-argument))
      (cond ((##eq? _g236807_ '#!missing-argument)
             (gx#core-expand__0 _g236806_))
            (else (gx#core-expand__% _g236806_ _g236807_)))))
  (define gx#core-expand-top
    (lambda (_%stx235001%_)
      (let* ((_%stx235003%_ (gx#core-expand*__0 _%stx235001%_))
             (_%$%e235004235011%_ _%stx235003%_)
             (_%$%E235006235015%_
              (lambda () (gx#core-expand-expression _%stx235003%_)))
             (_%$%E235005235029%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e235004235011%_)
                    (let ((_%$%e235007235019%_
                           (##fast-call gx#syntax-e _%$%e235004235011%_)))
                      (let ((_%$%hd235008235022%_ (##car _%$%e235007235019%_))
                            (_%$%tl235009235024%_ (##cdr _%$%e235007235019%_)))
                        (let ((_%form235027%_ _%$%hd235008235022%_))
                          (if (gx#core-bound-identifier?__0 _%form235027%_)
                              _%stx235003%_
                              (_%$%E235006235015%_)))))
                    (_%$%E235006235015%_)))))
        (_%$%E235005235029%_))))
  (define gx#core-expand-expression
    (lambda (_%stx234931%_)
      (letrec ((_%sealed-expression?234933%_
                (lambda (_%hd234971%_)
                  (if (##fast-call gx#sealed-syntax? _%hd234971%_)
                      (let* ((_%$%e234972234979%_ _%hd234971%_)
                             (_%$%E234974234983%_ (lambda () '#f))
                             (_%$%E234973234997%_
                              (lambda ()
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%e234972234979%_)
                                    (let ((_%$%e234975234987%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%e234972234979%_)))
                                      (let ((_%$%hd234976234990%_
                                             (##car _%$%e234975234987%_))
                                            (_%$%tl234977234992%_
                                             (##cdr _%$%e234975234987%_)))
                                        (let ((_%form234995%_
                                               _%$%hd234976234990%_))
                                          (gx#core-bound-identifier?__%
                                           _%form234995%_
                                           gx#expression-form-binding?))))
                                    (_%$%E234974234983%_)))))
                        (_%$%E234973234997%_))
                      '#f)))
               (_%illegal-expression234934%_
                (lambda (_%hd234968%_ . _%_234969%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; illegal expression"
                   _%stx234931%_
                   _%hd234968%_)))
               (_%expand-e234937%_
                (lambda (_%form234960%_ _%hd234961%_)
                  (let ((_%bind234963%_
                         (if (##structure-instance-of?
                              _%form234960%_
                              'gx#binding::t)
                             _%form234960%_
                             (gx#resolve-identifier__0 _%form234960%_))))
                    (if (gx#core-expander-binding? _%bind234963%_)
                        (gx#core-apply-expander__0
                         (##unchecked-structure-ref _%bind234963%_ '5 '#f '#f)
                         (##fast-call
                          gx#stx-wrap-source
                          _%hd234961%_
                          (##fast-call gx#stx-source _%stx234931%_)))
                        (if (##structure-direct-instance-of?
                             _%bind234963%_
                             'gx#syntax-binding::t)
                            (gx#core-expand-expression
                             (gx#core-apply-expander__0
                              (##unchecked-structure-ref
                               _%bind234963%_
                               '5
                               '#f
                               '#f)
                              (##fast-call
                               gx#stx-wrap-source
                               _%hd234961%_
                               (##fast-call gx#stx-source _%stx234931%_))))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; missing expander"
                             _%stx234931%_
                             _%form234960%_)))))))
        (let ((_%hd234939%_ (gx#core-expand-head _%stx234931%_)))
          (if (_%sealed-expression?234933%_ _%hd234939%_)
              _%hd234939%_
              (if (##fast-call gx#stx-pair? _%hd234939%_)
                  (let* ((_%form234943%_ (##fast-call gx#stx-car _%hd234939%_))
                         (_%bind234945%_
                          (if (##fast-call gx#identifier? _%form234943%_)
                              (gx#resolve-identifier__0 _%form234943%_)
                              '#f)))
                    (if (or (not _%bind234945%_)
                            (not (gx#core-expander-binding? _%bind234945%_)))
                        (_%expand-e234937%_ '%%app (cons '%%app _%hd234939%_))
                        (if (eq? (##unchecked-structure-ref
                                  _%bind234945%_
                                  '1
                                  '#f
                                  '#f)
                                 '%#begin)
                            (gx#core-expand-block*
                             _%hd234939%_
                             _%illegal-expression234934%_)
                            (if (gx#expression-form-binding? _%bind234945%_)
                                (_%expand-e234937%_
                                 _%bind234945%_
                                 _%hd234939%_)
                                (if (gx#direct-special-form-binding?
                                     _%bind234945%_)
                                    (gx#core-expand-expression
                                     (_%expand-e234937%_
                                      _%bind234945%_
                                      _%hd234939%_))
                                    (_%illegal-expression234934%_
                                     _%hd234939%_))))))
                  (if (gx#core-bound-identifier?__0 _%hd234939%_)
                      (_%illegal-expression234934%_ _%hd234939%_)
                      (if (##fast-call gx#identifier? _%hd234939%_)
                          (_%expand-e234937%_
                           '%%ref
                           (cons '%%ref (cons _%hd234939%_ '())))
                          (if (##fast-call gx#stx-datum? _%hd234939%_)
                              (_%expand-e234937%_
                               '%#quote
                               (cons '%#quote (cons _%hd234939%_ '())))
                              (_%illegal-expression234934%_
                               _%hd234939%_))))))))))
  (define gx#core-expand-expression+1
    (lambda (_%stx234926%_)
      (##fast-call
       call-with-parameters__1
       (lambda ()
         (let ((_%stx234929%_ (gx#core-expand-expression _%stx234926%_)))
           (values _%stx234929%_ (gx#eval-syntax* _%stx234929%_))))
       gx#current-expander-phi
       (fx+ (gx#current-expander-phi) '1))))
  (define gx#core-expand*__%
    (lambda (_%stx234907%_ _%stop?234908%_)
      (let _%lp234910%_ ((_%stx234912%_ _%stx234907%_))
        (if (_%stop?234908%_ _%stx234912%_)
            _%stx234912%_
            (let ((_%rstx234914%_ (gx#core-expand1 _%stx234912%_)))
              (if (eq? _%stx234912%_ _%rstx234914%_)
                  _%stx234912%_
                  (_%lp234910%_ _%rstx234914%_)))))))
  (define gx#core-expand*__0
    (lambda (_%stx234919%_)
      (let ((_%stop?234921%_ false))
        (gx#core-expand*__% _%stx234919%_ _%stop?234921%_))))
  (define gx#core-expand*
    (lambda (_g236808_ #!optional (_g236809_ '#!missing-argument))
      (cond ((##eq? _g236809_ '#!missing-argument)
             (gx#core-expand*__0 _g236808_))
            (else (gx#core-expand*__% _g236808_ _g236809_)))))
  (define gx#core-expand1
    (lambda (_%stx234859%_)
      (letrec ((_%step234861%_
                (lambda (_%hd234898%_)
                  (let ((_%bind234900%_
                         (gx#resolve-identifier__0 _%hd234898%_)))
                    (if (##structure-instance-of?
                         _%bind234900%_
                         'gx#runtime-binding::t)
                        _%stx234859%_
                        (if (##structure-direct-instance-of?
                             _%bind234900%_
                             'gx#syntax-binding::t)
                            (gx#core-apply-expander__0
                             (##unchecked-structure-ref
                              _%bind234900%_
                              '5
                              '#f
                              '#f)
                             _%stx234859%_)
                            (if _%bind234900%_
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; no binding for head"
                                 _%stx234859%_)
                                _%stx234859%_)))))))
        (let* ((_%$%e234862234870%_ _%stx234859%_)
               (_%$%E234868234874%_ (lambda () _%stx234859%_))
               (_%$%E234864234880%_
                (lambda ()
                  (let ((_%hd234878%_ _%$%e234862234870%_))
                    (if (##fast-call gx#identifier? _%hd234878%_)
                        (_%step234861%_ _%hd234878%_)
                        (_%$%E234868234874%_)))))
               (_%$%E234863234894%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e234862234870%_)
                      (let ((_%$%e234865234884%_
                             (##fast-call gx#syntax-e _%$%e234862234870%_)))
                        (let ((_%$%hd234866234887%_
                               (##car _%$%e234865234884%_))
                              (_%$%tl234867234889%_
                               (##cdr _%$%e234865234884%_)))
                          (let ((_%hd234892%_ _%$%hd234866234887%_))
                            (if (##fast-call gx#identifier? _%hd234892%_)
                                (_%step234861%_ _%hd234892%_)
                                (_%$%E234864234880%_)))))
                      (_%$%E234864234880%_)))))
          (_%$%E234863234894%_)))))
  (define gx#core-expand-head
    (lambda (_%stx234825%_)
      (letrec ((_%stop?234827%_
                (lambda (_%stx234829%_)
                  (let* ((_%$%e234830234837%_ _%stx234829%_)
                         (_%$%E234832234841%_ (lambda () '#f))
                         (_%$%E234831234855%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e234830234837%_)
                                (let ((_%$%e234833234845%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e234830234837%_)))
                                  (let ((_%$%hd234834234848%_
                                         (##car _%$%e234833234845%_))
                                        (_%$%tl234835234850%_
                                         (##cdr _%$%e234833234845%_)))
                                    (let ((_%hd234853%_ _%$%hd234834234848%_))
                                      (gx#core-bound-identifier?__0
                                       _%hd234853%_))))
                                (_%$%E234832234841%_)))))
                    (_%$%E234831234855%_)))))
        (gx#core-expand*__% _%stx234825%_ _%stop?234827%_))))
  (define gx#core-expand-block__%
    (lambda (_%stx234631%_
             _%expand-special234632%_
             _%begin-form234633%_
             _%expand-e234634%_)
      (letrec ((_%expand-splice234636%_
                (lambda (_%hd234799%_
                         _%body234800%_
                         _%rest234801%_
                         _%r234802%_)
                  (if (##fast-call gx#stx-list? _%body234800%_)
                      (_%K234640%_
                       (##fast-call
                        gx#stx-foldr
                        cons
                        _%rest234801%_
                        _%body234800%_)
                       _%r234802%_)
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; splice body isn't a list"
                       _%stx234631%_
                       _%hd234799%_))))
               (_%expand-cond-expand234637%_
                (lambda (_%hd234795%_ _%rest234796%_ _%r234797%_)
                  (_%K234640%_
                   (cons (gx#core-expand-cond-expand% _%hd234795%_)
                         _%rest234796%_)
                   _%r234797%_)))
               (_%expand-include234638%_
                (lambda (_%hd234744%_ _%rest234745%_ _%r234746%_)
                  (let* ((_%$%e234747234757%_ _%hd234744%_)
                         (_%$%E234749234761%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e234747234757%_)))
                         (_%$%E234748234791%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e234747234757%_)
                                (let ((_%$%e234750234765%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e234747234757%_)))
                                  (let ((_%$%hd234751234768%_
                                         (##car _%$%e234750234765%_))
                                        (_%$%tl234752234770%_
                                         (##cdr _%$%e234750234765%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%tl234752234770%_)
                                        (let ((_%$%e234753234773%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%tl234752234770%_)))
                                          (let ((_%$%hd234754234776%_
                                                 (##car _%$%e234753234773%_))
                                                (_%$%tl234755234778%_
                                                 (##cdr _%$%e234753234773%_)))
                                            (let ((_%path234781%_
                                                   _%$%hd234754234776%_))
                                              (if (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl234755234778%_)
                                                  (if (##fast-call
                                                       gx#stx-string?
                                                       _%path234781%_)
                                                      (let* ((_%rpath234783%_
                                                              (gx#core-resolve-path__%
                                                               _%path234781%_
                                                               (##fast-call
                                                                gx#stx-source
                                                                _%hd234744%_)))
                                                             (_%block234785%_
                                                              (gx#core-expand-include%__%
                                                               _%hd234744%_
                                                               _%rpath234783%_))
                                                             (_%rbody234788%_
                                                              (##fast-call
                                                               call-with-parameters__1
                                                               (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#core-expand-block__%
                          _%block234785%_
                          _%expand-special234632%_
                          '#f
                          _%expand-e234634%_))
                       gx#current-expander-path
                       (cons _%rpath234783%_ (gx#current-expander-path)))))
                (_%K234640%_
                 _%rest234745%_
                 (append _%rbody234788%_ _%r234746%_)))
              (_%$%E234749234761%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E234749234761%_)))))
                                        (_%$%E234749234761%_))))
                                (_%$%E234749234761%_)))))
                    (_%$%E234748234791%_))))
               (_%expand-expression234639%_
                (lambda (_%hd234740%_ _%rest234741%_ _%r234742%_)
                  (_%K234640%_
                   _%rest234741%_
                   (cons (_%expand-e234634%_ _%hd234740%_) _%r234742%_))))
               (_%K234640%_
                (lambda (_%rest234670%_ _%r234671%_)
                  (let* ((_%$%e234672234679%_ _%rest234670%_)
                         (_%$%E234674234683%_
                          (lambda ()
                            (if _%begin-form234633%_
                                (gx#core-quote-syntax__1
                                 (gx#core-cons
                                  _%begin-form234633%_
                                  (reverse _%r234671%_))
                                 (##fast-call gx#stx-source _%stx234631%_))
                                _%r234671%_)))
                         (_%$%E234673234736%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e234672234679%_)
                                (let ((_%$%e234675234687%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e234672234679%_)))
                                  (let ((_%$%hd234676234690%_
                                         (##car _%$%e234675234687%_))
                                        (_%$%tl234677234692%_
                                         (##cdr _%$%e234675234687%_)))
                                    (let* ((_%hd234695%_ _%$%hd234676234690%_)
                                           (_%rest234697%_
                                            _%$%tl234677234692%_)
                                           (_%hd234699%_
                                            (gx#core-expand-head _%hd234695%_))
                                           (_%$%e234700234707%_ _%hd234699%_)
                                           (_%$%E234702234711%_
                                            (lambda ()
                                              (_%expand-expression234639%_
                                               _%hd234699%_
                                               _%rest234697%_
                                               _%r234671%_)))
                                           (_%$%E234701234732%_
                                            (lambda ()
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%e234700234707%_)
                                                  (let ((_%$%e234703234715%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%e234700234707%_)))
                                                    (let ((_%$%hd234704234718%_
                                                           (##car _%$%e234703234715%_))
                                                          (_%$%tl234705234720%_
                                                           (##cdr _%$%e234703234715%_)))
                                                      (let* ((_%form234723%_
                                                              _%$%hd234704234718%_)
                                                             (_%body234725%_
                                                              _%$%tl234705234720%_)
                                                             (_%bind234727%_
                                                              (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#identifier?
                           _%form234723%_)
                          (gx#resolve-identifier__0 _%form234723%_)
                          '#f)))
                (if (gx#special-form-binding? _%bind234727%_)
                    (let ((_%$e234729%_
                           (##unchecked-structure-ref
                            _%bind234727%_
                            '1
                            '#f
                            '#f)))
                      (if (eq? '%#begin _%$e234729%_)
                          (_%expand-splice234636%_
                           _%hd234699%_
                           _%body234725%_
                           _%rest234697%_
                           _%r234671%_)
                          (if (eq? '%#cond-expand _%$e234729%_)
                              (_%expand-cond-expand234637%_
                               _%hd234699%_
                               _%rest234697%_
                               _%r234671%_)
                              (if (eq? '%#include _%$e234729%_)
                                  (_%expand-include234638%_
                                   _%hd234699%_
                                   _%rest234697%_
                                   _%r234671%_)
                                  (_%expand-special234632%_
                                   _%hd234699%_
                                   _%K234640%_
                                   _%rest234697%_
                                   _%r234671%_)))))
                    (_%expand-expression234639%_
                     _%hd234699%_
                     _%rest234697%_
                     _%r234671%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E234702234711%_)))))
                                      (_%$%E234701234732%_))))
                                (_%$%E234674234683%_)))))
                    (_%$%E234673234736%_)))))
        (let* ((_%$%e234641234648%_ _%stx234631%_)
               (_%$%E234643234652%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e234641234648%_)))
               (_%$%E234642234666%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e234641234648%_)
                      (let ((_%$%e234644234656%_
                             (##fast-call gx#syntax-e _%$%e234641234648%_)))
                        (let ((_%$%hd234645234659%_
                               (##car _%$%e234644234656%_))
                              (_%$%tl234646234661%_
                               (##cdr _%$%e234644234656%_)))
                          (let ((_%body234664%_ _%$%tl234646234661%_))
                            (if (##fast-call gx#stx-list? _%body234664%_)
                                (_%K234640%_ _%body234664%_ '())
                                (_%$%E234643234652%_)))))
                      (_%$%E234643234652%_)))))
          (_%$%E234642234666%_)))))
  (define gx#core-expand-block__0
    (lambda (_%stx234807%_ _%expand-special234808%_)
      (let* ((_%begin-form234810%_ '%#begin)
             (_%expand-e234812%_ gx#core-expand-expression))
        (gx#core-expand-block__%
         _%stx234807%_
         _%expand-special234808%_
         _%begin-form234810%_
         _%expand-e234812%_))))
  (define gx#core-expand-block__1
    (lambda (_%stx234814%_ _%expand-special234815%_ _%begin-form234816%_)
      (let ((_%expand-e234818%_ gx#core-expand-expression))
        (gx#core-expand-block__%
         _%stx234814%_
         _%expand-special234815%_
         _%begin-form234816%_
         _%expand-e234818%_))))
  (define gx#core-expand-block
    (lambda (_g236810_
             _g236811_
             #!optional
             (_g236812_ '#!missing-argument)
             (_g236813_ '#!missing-argument))
      (cond ((##eq? _g236812_ '#!missing-argument)
             (gx#core-expand-block__0 _g236810_ _g236811_))
            ((##eq? _g236813_ '#!missing-argument)
             (gx#core-expand-block__1 _g236810_ _g236811_ _g236812_))
            (else
             (gx#core-expand-block__%
              _g236810_
              _g236811_
              _g236812_
              _g236813_)))))
  (define gx#core-expand-block*
    (lambda (_%stx234579%_ _%expand-special234580%_)
      (let* ((_%$%g234581234592%_
              (gx#core-expand-block__1
               _%stx234579%_
               _%expand-special234580%_
               '#f))
             (_%$%E234585234596%_
              (lambda ()
                (error '"No clause matching"
                       _%$%g234581234592%_
                       '([])
                       '([expr])
                       '(body))
                '#!void)))
        (let ((_%$%K234590234627%_
               (lambda ()
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; empty block"
                  _%stx234579%_)))
              (_%$%K234587234613%_ (lambda (_%expr234611%_) _%expr234611%_))
              (_%$%K234586234602%_
               (lambda (_%body234600%_)
                 (gx#core-quote-syntax__1
                  (gx#core-cons '%#begin (reverse _%body234600%_))
                  (##fast-call gx#stx-source _%stx234579%_)))))
          (let ((_%$%try-match234583234623%_
                 (lambda ()
                   (if (pair? _%$%g234581234592%_)
                       (let ((_%$%tl234589234618%_ (##cdr _%$%g234581234592%_))
                             (_%$%hd234588234616%_
                              (##car _%$%g234581234592%_)))
                         (if (null? _%$%tl234589234618%_)
                             (let ((_%expr234621%_ _%$%hd234588234616%_))
                               (_%$%K234587234613%_ _%expr234621%_))
                             (let ((_%body234605%_ _%$%g234581234592%_))
                               (_%$%K234586234602%_ _%body234605%_))))
                       (let ((_%body234605%_ _%$%g234581234592%_))
                         (_%$%K234586234602%_ _%body234605%_))))))
            (if (null? _%$%g234581234592%_)
                (_%$%K234590234627%_)
                (_%$%try-match234583234623%_)))))))
  (define gx#core-expand-cond-expand%
    (lambda (_%stx234405%_)
      (letrec ((_%satisfied?234407%_
                (lambda (_%condition234508%_)
                  (let* ((_%$%e234509234524%_ _%condition234508%_)
                         (_%$%E234519234528%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e234509234524%_)))
                         (_%$%E234512234547%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e234509234524%_)
                                (let ((_%$%e234520234532%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e234509234524%_)))
                                  (let ((_%$%hd234521234535%_
                                         (##car _%$%e234520234532%_))
                                        (_%$%tl234522234537%_
                                         (##cdr _%$%e234520234532%_)))
                                    (let* ((_%combinator234540%_
                                            _%$%hd234521234535%_)
                                           (_%body234542%_
                                            _%$%tl234522234537%_))
                                      (if (##fast-call
                                           gx#stx-list?
                                           _%body234542%_)
                                          (let ((_%$e234544%_
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%combinator234540%_)))
                                            (if (eq? 'not _%$e234544%_)
                                                (not (##fast-call
                                                      gx#stx-ormap
                                                      _%satisfied?234407%_
                                                      _%body234542%_))
                                                (if (eq? 'and _%$e234544%_)
                                                    (##fast-call
                                                     gx#stx-andmap
                                                     _%satisfied?234407%_
                                                     _%body234542%_)
                                                    (if (eq? 'or _%$e234544%_)
                                                        (##fast-call
                                                         gx#stx-ormap
                                                         _%satisfied?234407%_
                                                         _%body234542%_)
                                                        (if (eq? 'defined
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$e234544%_)
                    (##fast-call
                     gx#stx-andmap
                     gx#core-resolve-identifier
                     _%body234542%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; bad cond-expannd combinator"
                     _%stx234405%_
                     _%combinator234540%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (_%$%E234519234528%_)))))
                                (_%$%E234519234528%_))))
                         (_%$%E234511234569%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e234509234524%_)
                                (let ((_%$%e234513234551%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e234509234524%_)))
                                  (let ((_%$%hd234514234554%_
                                         (##car _%$%e234513234551%_))
                                        (_%$%tl234515234556%_
                                         (##cdr _%$%e234513234551%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd234514234554%_)
                                             (gx#core-identifier=?
                                              _%$%hd234514234554%_
                                              'unquote))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl234515234556%_)
                                            (let ((_%$%e234516234559%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl234515234556%_)))
                                              (let ((_%$%hd234517234562%_
                                                     (##car _%$%e234516234559%_))
                                                    (_%$%tl234518234564%_
                                                     (##cdr _%$%e234516234559%_)))
                                                (let ((_%expr234567%_
                                                       _%$%hd234517234562%_))
                                                  (if (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl234518234564%_)
                                                      (gx#eval-syntax+1__0
                                                       _%expr234567%_)
                                                      (_%$%E234512234547%_)))))
                                            (_%$%E234512234547%_))
                                        (_%$%E234512234547%_))))
                                (_%$%E234512234547%_))))
                         (_%$%E234510234575%_
                          (lambda ()
                            (let ((_%id234573%_ _%$%e234509234524%_))
                              (if (##fast-call gx#identifier? _%id234573%_)
                                  (gx#core-bound-identifier?__%
                                   _%id234573%_
                                   gx#feature-binding?)
                                  (_%$%E234511234569%_))))))
                    (_%$%E234510234575%_))))
               (_%loop234408%_
                (lambda (_%rest234438%_)
                  (let* ((_%$%e234439234447%_ _%rest234438%_)
                         (_%$%E234445234451%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e234439234447%_)))
                         (_%$%E234441234455%_
                          (lambda ()
                            (if (##fast-call gx#stx-null? _%$%e234439234447%_)
                                '()
                                (_%$%E234445234451%_))))
                         (_%$%E234440234504%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e234439234447%_)
                                (let ((_%$%e234442234459%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e234439234447%_)))
                                  (let ((_%$%hd234443234462%_
                                         (##car _%$%e234442234459%_))
                                        (_%$%tl234444234464%_
                                         (##cdr _%$%e234442234459%_)))
                                    (let* ((_%hd234467%_ _%$%hd234443234462%_)
                                           (_%rest234469%_
                                            _%$%tl234444234464%_)
                                           (_%$%e234470234477%_ _%hd234467%_)
                                           (_%$%E234472234481%_
                                            (lambda ()
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid syntax-case clause"
                                               _%$%e234470234477%_)))
                                           (_%$%E234471234500%_
                                            (lambda ()
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%e234470234477%_)
                                                  (let ((_%$%e234473234485%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%e234470234477%_)))
                                                    (let ((_%$%hd234474234488%_
                                                           (##car _%$%e234473234485%_))
                                                          (_%$%tl234475234490%_
                                                           (##cdr _%$%e234473234485%_)))
                                                      (let* ((_%condition234493%_
                                                              _%$%hd234474234488%_)
                                                             (_%body234495%_
                                                              _%$%tl234475234490%_))
                                                        (if (##fast-call
                                                             gx#stx-eq?
                                                             _%condition234493%_
                                                             'else)
                                                            (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%rest234469%_)
                        _%body234495%_
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; clauses after else"
                         _%stx234405%_
                         _%hd234467%_))
                    (if (_%satisfied?234407%_ _%condition234493%_)
                        _%body234495%_
                        (_%loop234408%_ _%rest234469%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E234472234481%_)))))
                                      (_%$%E234471234500%_))))
                                (_%$%E234441234455%_)))))
                    (_%$%E234440234504%_)))))
        (let* ((_%$%e234409234416%_ _%stx234405%_)
               (_%$%E234411234420%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e234409234416%_)))
               (_%$%E234410234434%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e234409234416%_)
                      (let ((_%$%e234412234424%_
                             (##fast-call gx#syntax-e _%$%e234409234416%_)))
                        (let ((_%$%hd234413234427%_
                               (##car _%$%e234412234424%_))
                              (_%$%tl234414234429%_
                               (##cdr _%$%e234412234424%_)))
                          (let ((_%clauses234432%_ _%$%tl234414234429%_))
                            (if (##fast-call gx#stx-list? _%clauses234432%_)
                                (gx#core-cons
                                 'begin
                                 (_%loop234408%_ _%clauses234432%_))
                                (_%$%E234411234420%_)))))
                      (_%$%E234411234420%_)))))
          (_%$%E234410234434%_)))))
  (define gx#core-expand-include%__%
    (lambda (_%stx234348%_ _%rpath234349%_)
      (let* ((_%$%e234350234360%_ _%stx234348%_)
             (_%$%E234352234364%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e234350234360%_)))
             (_%$%E234351234391%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e234350234360%_)
                    (let ((_%$%e234353234368%_
                           (##fast-call gx#syntax-e _%$%e234350234360%_)))
                      (let ((_%$%hd234354234371%_ (##car _%$%e234353234368%_))
                            (_%$%tl234355234373%_ (##cdr _%$%e234353234368%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl234355234373%_)
                            (let ((_%$%e234356234376%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl234355234373%_)))
                              (let ((_%$%hd234357234379%_
                                     (##car _%$%e234356234376%_))
                                    (_%$%tl234358234381%_
                                     (##cdr _%$%e234356234376%_)))
                                (let ((_%path234384%_ _%$%hd234357234379%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl234358234381%_)
                                      (if (##fast-call
                                           gx#stx-string?
                                           _%path234384%_)
                                          (let ((_%rpath234389%_
                                                 (let ((_%$e234386%_
                                                        _%rpath234349%_))
                                                   (if _%$e234386%_
                                                       _%$e234386%_
                                                       (gx#core-resolve-path__%
                                                        _%path234384%_
                                                        (##fast-call
                                                         gx#stx-source
                                                         _%stx234348%_))))))
                                            (if (member _%rpath234389%_
                                                        (gx#current-expander-path))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; cyclic expansion"
                                                 _%stx234348%_
                                                 (append (member _%rpath234389%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (reverse (gx#current-expander-path)))
                 (cons _%rpath234389%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (gx#syntax-local-rewrap
                                                 (##fast-call
                                                  gx#stx-wrap-source
                                                  (gx#core-cons
                                                   'begin
                                                   (##fast-call
                                                    read-syntax-from-file
                                                    _%rpath234389%_))
                                                  (##fast-call
                                                   gx#stx-source
                                                   _%stx234348%_)))))
                                          (_%$%E234352234364%_))
                                      (_%$%E234352234364%_)))))
                            (_%$%E234352234364%_))))
                    (_%$%E234352234364%_)))))
        (_%$%E234351234391%_))))
  (define gx#core-expand-include%__0
    (lambda (_%stx234398%_)
      (let ((_%rpath234400%_ '#f))
        (gx#core-expand-include%__% _%stx234398%_ _%rpath234400%_))))
  (define gx#core-expand-include%
    (lambda (_g236814_ #!optional (_g236815_ '#!missing-argument))
      (cond ((##eq? _g236815_ '#!missing-argument)
             (gx#core-expand-include%__0 _g236814_))
            (else (gx#core-expand-include%__% _g236814_ _g236815_)))))
  (define gx#core-apply-expander__%
    (lambda (_%K234314%_ _%stx234315%_ _%method234316%_)
      (if (procedure? _%K234314%_)
          (let ((_%$e234319%_ (##fast-call gx#stx-source _%stx234315%_)))
            (if _%$e234319%_
                (##fast-call
                 gx#stx-wrap-source
                 (_%K234314%_ _%stx234315%_)
                 _%$e234319%_)
                (_%K234314%_ _%stx234315%_)))
          (let ((_%$e234327%_
                 (##fast-call bound-method-ref _%K234314%_ _%method234316%_)))
            (if _%$e234327%_
                (gx#core-apply-expander__%
                 _%$e234327%_
                 _%stx234315%_
                 _%method234316%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; no expander method"
                 _%stx234315%_
                 _%method234316%_))))))
  (define gx#core-apply-expander__0
    (lambda (_%K234338%_ _%stx234339%_)
      (let ((_%method234341%_ 'apply-macro-expander))
        (gx#core-apply-expander__%
         _%K234338%_
         _%stx234339%_
         _%method234341%_))))
  (define gx#core-apply-expander
    (lambda (_g236816_ _g236817_ #!optional (_g236818_ '#!missing-argument))
      (cond ((##eq? _g236818_ '#!missing-argument)
             (gx#core-apply-expander__0 _g236816_ _g236817_))
            (else (gx#core-apply-expander__% _g236816_ _g236817_ _g236818_)))))
  (define gx#expander::apply-macro-expander
    (lambda (_%self234290%_ _%stx234291%_)
      (let ((_%self234301%_ _%self234290%_))
        (gx#raise-syntax-error
         '#f
         '"Bad syntax; no applicable expander"
         _%stx234291%_))))
  (##fast-call
   bind-method!__%
   gx#expander::t
   'apply-macro-expander
   gx#expander::apply-macro-expander
   '#f)
  (define gx#macro-expander::apply-macro-expander
    (lambda (_%self234124%_ _%stx234125%_)
      (let* ((_%self234135%_ _%self234124%_)
             (_%$%self234146234152%_ _%self234135%_)
             (_%$%E234148234155%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self234146234152%_
                       '((macro-expander K)))
                '#!void))
             (_%$%K234149234160%_
              (lambda (_%K234158%_)
                (gx#core-apply-expander__0 _%K234158%_ _%stx234125%_)))
             (_%$%e234150234163%_
              (##unchecked-structure-ref _%$%self234146234152%_ '1 '#f '#f))
             (_%K234166%_ _%$%e234150234163%_))
        (_%$%K234149234160%_ _%K234166%_))))
  (##fast-call
   bind-method!__%
   gx#macro-expander::t
   'apply-macro-expander
   gx#macro-expander::apply-macro-expander
   '#f)
  (define gx#core-expander::apply-macro-expander
    (lambda (_%self233958%_ _%stx233959%_)
      (let ((_%self233969%_ _%self233958%_))
        (if (##fast-call gx#sealed-syntax? _%stx233959%_)
            _%stx233959%_
            (let* ((_%$%self233980233986%_ _%self233969%_)
                   (_%$%E233982233989%_
                    (lambda ()
                      (error '"No clause matching"
                             _%$%self233980233986%_
                             '((core-expander K)))
                      '#!void))
                   (_%$%K233983233994%_
                    (lambda (_%K233992%_)
                      (gx#core-apply-expander__0 _%K233992%_ _%stx233959%_)))
                   (_%$%e233984233997%_
                    (##unchecked-structure-ref
                     _%$%self233980233986%_
                     '1
                     '#f
                     '#f))
                   (_%K234000%_ _%$%e233984233997%_))
              (_%$%K233983233994%_ _%K234000%_))))))
  (##fast-call
   bind-method!__%
   gx#core-expander::t
   'apply-macro-expander
   gx#core-expander::apply-macro-expander
   '#f)
  (define gx#top-special-form::apply-macro-expander__%
    (lambda (_%self233799%_ _%stx233800%_ _%top?233801%_)
      (let ((_%self233811%_ _%self233799%_))
        (if (and gx#__DEBUG-EXPANDER gx#__DEBUG-VERBOSE)
            (begin
              (displayln
               '"@expand "
               (##fast-call gx#syntax->datum _%stx233800%_))
              (force-output))
            '#!void)
        (if (_%top?233801%_ (gx#current-expander-context))
            (gx#core-expander::apply-macro-expander
             _%self233811%_
             _%stx233800%_)
            (gx#raise-syntax-error
             '#f
             '"Bad syntax; illegal context"
             _%stx233800%_)))))
  (define gx#top-special-form::apply-macro-expander__0
    (lambda (_%self233827%_ _%stx233828%_)
      (let ((_%top?233830%_ gx#top-context?))
        (gx#top-special-form::apply-macro-expander__%
         _%self233827%_
         _%stx233828%_
         _%top?233830%_))))
  (define gx#top-special-form::apply-macro-expander
    (lambda (_g236819_ _g236820_ #!optional (_g236821_ '#!missing-argument))
      (cond ((##eq? _g236821_ '#!missing-argument)
             (gx#top-special-form::apply-macro-expander__0
              _g236819_
              _g236820_))
            (else
             (gx#top-special-form::apply-macro-expander__%
              _g236819_
              _g236820_
              _g236821_)))))
  (##fast-call
   bind-method!__%
   gx#top-special-form::t
   'apply-macro-expander
   gx#top-special-form::apply-macro-expander
   '#f)
  (define gx#module-special-form::apply-macro-expander
    (lambda (_%self233653%_ _%stx233654%_)
      (let ((_%self233664%_ _%self233653%_))
        (gx#top-special-form::apply-macro-expander__%
         _%self233664%_
         _%stx233654%_
         gx#module-context?))))
  (##fast-call
   bind-method!__%
   gx#module-special-form::t
   'apply-macro-expander
   gx#module-special-form::apply-macro-expander
   '#f)
  (define gx#rename-macro-expander::apply-macro-expander
    (lambda (_%self233459%_ _%stx233460%_)
      (let* ((_%self233470%_ _%self233459%_)
             (_%$%self233481233487%_ _%self233470%_)
             (_%$%E233483233490%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self233481233487%_
                       '((rename-macro-expander id)))
                '#!void))
             (_%$%K233484233523%_
              (lambda (_%id233493%_)
                (let* ((_%$%e233494233501%_ _%stx233460%_)
                       (_%$%E233496233505%_
                        (lambda ()
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid syntax-case clause"
                           _%$%e233494233501%_)))
                       (_%$%E233495233519%_
                        (lambda ()
                          (if (##fast-call gx#stx-pair? _%$%e233494233501%_)
                              (let ((_%$%e233497233509%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%e233494233501%_)))
                                (let ((_%$%hd233498233512%_
                                       (##car _%$%e233497233509%_))
                                      (_%$%tl233499233514%_
                                       (##cdr _%$%e233497233509%_)))
                                  (let ((_%body233517%_ _%$%tl233499233514%_))
                                    (gx#core-cons
                                     _%id233493%_
                                     _%body233517%_))))
                              (_%$%E233496233505%_)))))
                  (_%$%E233495233519%_))))
             (_%$%e233485233526%_
              (##unchecked-structure-ref _%$%self233481233487%_ '1 '#f '#f))
             (_%id233529%_ _%$%e233485233526%_))
        (_%$%K233484233523%_ _%id233529%_))))
  (##fast-call
   bind-method!__%
   gx#rename-macro-expander::t
   'apply-macro-expander
   gx#rename-macro-expander::apply-macro-expander
   '#f)
  (define gx#core-apply-user-expander__%
    (lambda (_%self233286%_ _%stx233287%_ _%method233288%_)
      (if gx#__DEBUG-EXPANDER
          (begin
            (displayln
             '"@expand "
             (##fast-call gx#syntax->datum _%stx233287%_))
            (force-output))
          '#!void)
      (let* ((_%$%self233289233297%_ _%self233286%_)
             (_%$%E233291233300%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self233289233297%_
                       '((user-expander K ctx phi)))
                '#!void))
             (_%$%K233292233307%_
              (lambda (_%phi233303%_ _%ctx233304%_ _%K233305%_)
                (gx#core-apply-user-macro
                 _%K233305%_
                 _%stx233287%_
                 _%ctx233304%_
                 _%phi233303%_
                 _%method233288%_))))
        (if (##structure-instance-of?
             _%$%self233289233297%_
             'gx#user-expander::t)
            (let* ((_%$%e233293233310%_
                    (##unchecked-structure-ref
                     _%$%self233289233297%_
                     '1
                     '#f
                     '#f))
                   (_%K233313%_ _%$%e233293233310%_)
                   (_%$%e233294233315%_
                    (##unchecked-structure-ref
                     _%$%self233289233297%_
                     '2
                     '#f
                     '#f))
                   (_%ctx233318%_ _%$%e233294233315%_)
                   (_%$%e233295233320%_
                    (##unchecked-structure-ref
                     _%$%self233289233297%_
                     '3
                     '#f
                     '#f))
                   (_%phi233323%_ _%$%e233295233320%_))
              (_%$%K233292233307%_ _%phi233323%_ _%ctx233318%_ _%K233313%_))
            (_%$%E233291233300%_)))))
  (define gx#core-apply-user-expander__0
    (lambda (_%self233328%_ _%stx233329%_)
      (let ((_%method233331%_ 'apply-macro-expander))
        (gx#core-apply-user-expander__%
         _%self233328%_
         _%stx233329%_
         _%method233331%_))))
  (define gx#core-apply-user-expander
    (lambda (_g236822_ _g236823_ #!optional (_g236824_ '#!missing-argument))
      (cond ((##eq? _g236824_ '#!missing-argument)
             (gx#core-apply-user-expander__0 _g236822_ _g236823_))
            (else
             (gx#core-apply-user-expander__% _g236822_ _g236823_ _g236824_)))))
  (define gx#core-apply-user-macro
    (lambda (_%K233274%_
             _%stx233275%_
             _%ctx233276%_
             _%phi233277%_
             _%method233278%_)
      (let ((_%mark233280%_
             (##structure
              gx#expander-mark::t
              '#f
              _%ctx233276%_
              _%phi233277%_
              _%stx233275%_)))
        (##fast-call
         call-with-parameters__1
         (lambda ()
           (##fast-call
            gx#stx-apply-mark
            (gx#core-apply-expander__%
             _%K233274%_
             (##fast-call gx#stx-apply-mark _%stx233275%_ _%mark233280%_)
             _%method233278%_)
            _%mark233280%_))
         gx#current-expander-marks
         (cons _%mark233280%_ (gx#current-expander-marks))))))
  (define gx#user-expander::apply-macro-expander gx#core-apply-user-expander)
  (##fast-call
   bind-method!__%
   gx#user-expander::t
   'apply-macro-expander
   gx#user-expander::apply-macro-expander
   '#f)
  (define gx#user-expander::apply-type-expander
    (lambda (_%self233128%_ _%stx233129%_)
      (let ((_%self233139%_ _%self233128%_))
        (if (procedure? (##unchecked-structure-ref _%self233139%_ '1 '#f '#f))
            (gx#raise-syntax-error
             '#f
             '"Expected a type macro in type position"
             _%stx233129%_)
            '#!void)
        (gx#core-apply-user-expander__%
         _%self233139%_
         _%stx233129%_
         'apply-type-expander))))
  (##fast-call
   bind-method!__%
   gx#user-expander::t
   'apply-type-expander
   gx#user-expander::apply-type-expander
   '#f)
  (define gx#core-terminal-binding
    (lambda (_%qid233000%_ _%phi233001%_)
      (let ((_%slot233003%_
             (##unchecked-structure-ref _%qid233000%_ '5 '#f '#f)))
        (if (pair? _%slot233003%_)
            (if (fx= _%phi233001%_ (##car _%slot233003%_))
                (##cdr _%slot233003%_)
                '#f)
            (if (fxzero? _%phi233001%_) _%slot233003%_ '#f)))))
  (define gx#resolve-identifier__%
    (lambda (_%stx232963%_ _%phi232964%_ _%ctx232965%_)
      (let ((_%$e232972%_
             (let ((_%$%qid232966232968%_
                    (##fast-call gx#sealed-syntax-unwrap _%stx232963%_)))
               (if _%$%qid232966232968%_
                   (let ((_%qid232970%_ _%$%qid232966232968%_))
                     (gx#core-terminal-binding _%qid232970%_ _%phi232964%_))
                   '#f))))
        (if _%$e232972%_
            _%$e232972%_
            (let _%lp232975%_ ((_%bind232977%_
                                (gx#core-resolve-identifier__%
                                 _%stx232963%_
                                 _%phi232964%_
                                 _%ctx232965%_)))
              (if (##structure-direct-instance-of?
                   _%bind232977%_
                   'gx#import-binding::t)
                  (_%lp232975%_
                   (##unchecked-structure-ref _%bind232977%_ '5 '#f '#f))
                  (if (##structure-direct-instance-of?
                       _%bind232977%_
                       'gx#alias-binding::t)
                      (_%lp232975%_
                       (gx#core-resolve-identifier__%
                        (##unchecked-structure-ref _%bind232977%_ '5 '#f '#f)
                        _%phi232964%_
                        _%ctx232965%_))
                      _%bind232977%_)))))))
  (define gx#resolve-identifier__0
    (lambda (_%stx232985%_)
      (let* ((_%phi232987%_ (gx#current-expander-phi))
             (_%ctx232989%_ (gx#current-expander-context)))
        (gx#resolve-identifier__% _%stx232985%_ _%phi232987%_ _%ctx232989%_))))
  (define gx#resolve-identifier__1
    (lambda (_%stx232991%_ _%phi232992%_)
      (let ((_%ctx232994%_ (gx#current-expander-context)))
        (gx#resolve-identifier__% _%stx232991%_ _%phi232992%_ _%ctx232994%_))))
  (define gx#resolve-identifier
    (lambda (_g236825_
             #!optional
             (_g236826_ '#!missing-argument)
             (_g236827_ '#!missing-argument))
      (cond ((##eq? _g236826_ '#!missing-argument)
             (gx#resolve-identifier__0 _g236825_))
            ((##eq? _g236827_ '#!missing-argument)
             (gx#resolve-identifier__1 _g236825_ _g236826_))
            (else (gx#resolve-identifier__% _g236825_ _g236826_ _g236827_)))))
  (define gx#bind-identifier!__%
    (lambda (_%stx232918%_
             _%val232919%_
             _%rebind?232920%_
             _%phi232921%_
             _%ctx232922%_)
      (let ((_%rebind?232927%_
             (if _%rebind?232920%_
                 (if (procedure? _%rebind?232920%_) _%rebind?232920%_ true)
                 gx#core-context-rebind?)))
        (gx#core-bind!__%
         (gx#core-identifier-key _%stx232918%_)
         _%val232919%_
         _%rebind?232927%_
         _%phi232921%_
         _%ctx232922%_))))
  (define gx#bind-identifier!__0
    (lambda (_%stx232932%_ _%val232933%_)
      (let* ((_%rebind?232935%_ '#f)
             (_%phi232937%_ (gx#current-expander-phi))
             (_%ctx232939%_ (gx#current-expander-context)))
        (gx#bind-identifier!__%
         _%stx232932%_
         _%val232933%_
         _%rebind?232935%_
         _%phi232937%_
         _%ctx232939%_))))
  (define gx#bind-identifier!__1
    (lambda (_%stx232941%_ _%val232942%_ _%rebind?232943%_)
      (let* ((_%phi232945%_ (gx#current-expander-phi))
             (_%ctx232947%_ (gx#current-expander-context)))
        (gx#bind-identifier!__%
         _%stx232941%_
         _%val232942%_
         _%rebind?232943%_
         _%phi232945%_
         _%ctx232947%_))))
  (define gx#bind-identifier!__2
    (lambda (_%stx232949%_ _%val232950%_ _%rebind?232951%_ _%phi232952%_)
      (let ((_%ctx232954%_ (gx#current-expander-context)))
        (gx#bind-identifier!__%
         _%stx232949%_
         _%val232950%_
         _%rebind?232951%_
         _%phi232952%_
         _%ctx232954%_))))
  (define gx#bind-identifier!
    (lambda (_g236828_
             _g236829_
             #!optional
             (_g236830_ '#!missing-argument)
             (_g236831_ '#!missing-argument)
             (_g236832_ '#!missing-argument))
      (cond ((##eq? _g236830_ '#!missing-argument)
             (gx#bind-identifier!__0 _g236828_ _g236829_))
            ((##eq? _g236831_ '#!missing-argument)
             (gx#bind-identifier!__1 _g236828_ _g236829_ _g236830_))
            ((##eq? _g236832_ '#!missing-argument)
             (gx#bind-identifier!__2 _g236828_ _g236829_ _g236830_ _g236831_))
            (else
             (gx#bind-identifier!__%
              _g236828_
              _g236829_
              _g236830_
              _g236831_
              _g236832_)))))
  (define gx#core-resolve-identifier__%
    (lambda (_%stx232884%_ _%phi232885%_ _%ctx232886%_)
      (let _%lp232888%_ ((_%e232890%_ _%stx232884%_)
                         (_%marks232891%_ (gx#current-expander-marks)))
        (if (symbol? _%e232890%_)
            (gx#core-resolve-binding
             _%e232890%_
             _%phi232885%_
             _%phi232885%_
             _%ctx232886%_
             (reverse _%marks232891%_))
            (if (##fast-call gx#identifier-quote? _%e232890%_)
                (gx#core-resolve-binding
                 (##unchecked-structure-ref _%e232890%_ '1 '#f '#f)
                 _%phi232885%_
                 '0
                 (##unchecked-structure-ref _%e232890%_ '3 '#f '#f)
                 (##unchecked-structure-ref _%e232890%_ '4 '#f '#f))
                (if (##structure-direct-instance-of?
                     _%e232890%_
                     'gx#identifier-wrap::t)
                    (gx#core-resolve-binding
                     (##unchecked-structure-ref _%e232890%_ '1 '#f '#f)
                     _%phi232885%_
                     _%phi232885%_
                     _%ctx232886%_
                     (##fast-call
                      foldl__0
                      gx#apply-mark
                      (##unchecked-structure-ref _%e232890%_ '3 '#f '#f)
                      _%marks232891%_))
                    (if (##structure-direct-instance-of?
                         _%e232890%_
                         'gx#syntax-wrap::t)
                        (_%lp232888%_
                         (##unchecked-structure-ref _%e232890%_ '1 '#f '#f)
                         (##fast-call
                          gx#apply-mark
                          (##unchecked-structure-ref _%e232890%_ '3 '#f '#f)
                          _%marks232891%_))
                        (if (##structure-instance-of? _%e232890%_ 'AST::t)
                            (_%lp232888%_
                             (##unchecked-structure-ref _%e232890%_ '1 '#f '#f)
                             _%marks232891%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad identifier"
                             _%stx232884%_)))))))))
  (define gx#core-resolve-identifier__0
    (lambda (_%stx232902%_)
      (let* ((_%phi232904%_ (gx#current-expander-phi))
             (_%ctx232906%_ (gx#current-expander-context)))
        (gx#core-resolve-identifier__%
         _%stx232902%_
         _%phi232904%_
         _%ctx232906%_))))
  (define gx#core-resolve-identifier__1
    (lambda (_%stx232908%_ _%phi232909%_)
      (let ((_%ctx232911%_ (gx#current-expander-context)))
        (gx#core-resolve-identifier__%
         _%stx232908%_
         _%phi232909%_
         _%ctx232911%_))))
  (define gx#core-resolve-identifier
    (lambda (_g236833_
             #!optional
             (_g236834_ '#!missing-argument)
             (_g236835_ '#!missing-argument))
      (cond ((##eq? _g236834_ '#!missing-argument)
             (gx#core-resolve-identifier__0 _g236833_))
            ((##eq? _g236835_ '#!missing-argument)
             (gx#core-resolve-identifier__1 _g236833_ _g236834_))
            (else
             (gx#core-resolve-identifier__% _g236833_ _g236834_ _g236835_)))))
  (define gx#core-resolve-binding
    (lambda (_%id232795%_
             _%phi232796%_
             _%src-phi232797%_
             _%ctx232798%_
             _%marks232799%_)
      (letrec ((_%resolve232801%_
                (lambda (_%ctx232868%_ _%src-phi232869%_ _%key232870%_)
                  (let _%lp232872%_ ((_%ctx232874%_
                                      (gx#core-context-shift
                                       _%ctx232868%_
                                       _%phi232796%_))
                                     (_%dphi232875%_
                                      (fx- _%phi232796%_ _%src-phi232869%_)))
                    (let ((_%$e232877%_
                           (gx#core-context-resolve
                            _%ctx232874%_
                            _%key232870%_)))
                      (if _%$e232877%_
                          _%$e232877%_
                          (if (##fxzero? _%dphi232875%_)
                              '#f
                              (if (##fxpositive? _%dphi232875%_)
                                  (_%lp232872%_
                                   (gx#core-context-shift _%ctx232874%_ '-1)
                                   (fx- _%dphi232875%_ '1))
                                  (_%lp232872%_
                                   (gx#core-context-shift _%ctx232874%_ '1)
                                   (fx+ _%dphi232875%_ '1))))))))))
        (let _%lp232803%_ ((_%ctx232805%_ _%ctx232798%_)
                           (_%src-phi232806%_ _%src-phi232797%_)
                           (_%rest232807%_ _%marks232799%_))
          (let* ((_%$%rest232808232816%_ _%rest232807%_)
                 (_%$%else232810232824%_
                  (lambda ()
                    (_%resolve232801%_
                     _%ctx232805%_
                     _%src-phi232806%_
                     _%id232795%_)))
                 (_%$%K232812232856%_
                  (lambda (_%rest232827%_ _%hd232828%_)
                    (let* ((_%$%hd232829232835%_ _%hd232828%_)
                           (_%$%E232831232838%_
                            (lambda ()
                              (error '"No clause matching"
                                     _%$%hd232829232835%_
                                     '((expander-mark subst)))
                              '#!void))
                           (_%$%K232832232848%_
                            (lambda (_%subst232841%_)
                              (let ((_%$e232845%_
                                     (let ((_%key232843%_
                                            (if _%subst232841%_
                                                (##fast-call
                                                 hash-get
                                                 _%subst232841%_
                                                 _%id232795%_)
                                                '#f)))
                                       (if _%key232843%_
                                           (_%resolve232801%_
                                            _%ctx232805%_
                                            _%src-phi232806%_
                                            _%key232843%_)
                                           '#f))))
                                (if _%$e232845%_
                                    _%$e232845%_
                                    (_%lp232803%_
                                     (##unchecked-structure-ref
                                      _%hd232828%_
                                      '2
                                      '#f
                                      '#f)
                                     (##unchecked-structure-ref
                                      _%hd232828%_
                                      '3
                                      '#f
                                      '#f)
                                     _%rest232827%_))))))
                      (if (##structure-instance-of?
                           _%$%hd232829232835%_
                           'gx#expander-mark::t)
                          (let* ((_%$%e232833232851%_
                                  (##unchecked-structure-ref
                                   _%$%hd232829232835%_
                                   '1
                                   '#f
                                   '#f))
                                 (_%subst232854%_ _%$%e232833232851%_))
                            (_%$%K232832232848%_ _%subst232854%_))
                          (_%$%E232831232838%_))))))
            (if (pair? _%$%rest232808232816%_)
                (let ((_%$%hd232813232859%_ (##car _%$%rest232808232816%_))
                      (_%$%tl232814232861%_ (##cdr _%$%rest232808232816%_)))
                  (let* ((_%hd232864%_ _%$%hd232813232859%_)
                         (_%rest232866%_ _%$%tl232814232861%_))
                    (_%$%K232812232856%_ _%rest232866%_ _%hd232864%_)))
                (_%$%else232810232824%_)))))))
  (define gx#core-bind!__%
    (lambda (_%key232666%_
             _%val232667%_
             _%rebind?232668%_
             _%phi232669%_
             _%ctx232670%_)
      (letrec ((_%update-binding232672%_
                (lambda (_%xval232744%_)
                  (if (or (_%rebind?232668%_
                           _%ctx232670%_
                           _%xval232744%_
                           _%val232667%_)
                          (and (##structure-direct-instance-of?
                                _%xval232744%_
                                'gx#import-binding::t)
                               (or (##unchecked-structure-ref
                                    _%xval232744%_
                                    '7
                                    '#f
                                    '#f)
                                   (and (##structure-instance-of?
                                         _%val232667%_
                                         'gx#binding::t)
                                        (not (##structure-direct-instance-of?
                                              _%val232667%_
                                              'gx#import-binding::t)))))
                          (and (##structure-instance-of?
                                _%xval232744%_
                                'gx#extern-binding::t)
                               (##structure-instance-of?
                                _%val232667%_
                                'gx#runtime-binding::t)
                               (eq? (##unchecked-structure-ref
                                     _%val232667%_
                                     '1
                                     '#f
                                     '#f)
                                    (##unchecked-structure-ref
                                     _%xval232744%_
                                     '1
                                     '#f
                                     '#f))))
                      _%val232667%_
                      (if (and (##structure-direct-instance-of?
                                _%val232667%_
                                'gx#import-binding::t)
                               (or (##unchecked-structure-ref
                                    _%val232667%_
                                    '7
                                    '#f
                                    '#f)
                                   (and (##structure-instance-of?
                                         _%xval232744%_
                                         'gx#binding::t)
                                        (eq? (##unchecked-structure-ref
                                              _%val232667%_
                                              '1
                                              '#f
                                              '#f)
                                             (##unchecked-structure-ref
                                              _%xval232744%_
                                              '1
                                              '#f
                                              '#f)))))
                          _%xval232744%_
                          (if (and (##structure-direct-instance-of?
                                    _%val232667%_
                                    'gx#import-binding::t)
                                   (##structure-instance-of?
                                    _%xval232744%_
                                    'gx#binding::t))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad binding; import conflict"
                               _%key232666%_
                               (cons (##unchecked-structure-ref
                                      _%val232667%_
                                      '1
                                      '#f
                                      '#f)
                                     (cons (##structure-ref
                                            (##unchecked-structure-ref
                                             _%val232667%_
                                             '6
                                             '#f
                                             '#f)
                                            '1
                                            gx#expander-context::t
                                            '#f)
                                           '()))
                               (cons (##unchecked-structure-ref
                                      _%xval232744%_
                                      '1
                                      '#f
                                      '#f)
                                     (cons (if (##structure-direct-instance-of?
                                                _%xval232744%_
                                                'gx#import-binding::t)
                                               (##structure-ref
                                                (##unchecked-structure-ref
                                                 _%xval232744%_
                                                 '6
                                                 '#f
                                                 '#f)
                                                '1
                                                gx#expander-context::t
                                                '#f)
                                               _%xval232744%_)
                                           '())))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad binding; rebind conflict"
                               _%key232666%_
                               _%val232667%_
                               _%xval232744%_))))))
               (_%gensubst232673%_
                (lambda (_%subst232739%_ _%id232740%_)
                  (let ((_%eid232742%_
                         (gensym (if (uninterned-symbol? _%id232740%_)
                                     '%
                                     _%id232740%_))))
                    (##fast-call
                     hash-put!
                     _%subst232739%_
                     _%id232740%_
                     _%eid232742%_)
                    _%eid232742%_)))
               (_%subst!232674%_
                (lambda (_%key232676%_)
                  (let* ((_%$%key232677232685%_ _%key232676%_)
                         (_%$%else232679232693%_ (lambda () _%key232676%_))
                         (_%$%K232681232727%_
                          (lambda (_%mark232696%_ _%id232697%_)
                            (let* ((_%$%mark232698232704%_ _%mark232696%_)
                                   (_%$%E232700232707%_
                                    (lambda ()
                                      (error '"No clause matching"
                                             _%$%mark232698232704%_
                                             '((expander-mark subst)))
                                      '#!void))
                                   (_%$%K232701232719%_
                                    (lambda (_%subst232710%_)
                                      (if _%subst232710%_
                                          (let ((_%$e232715%_
                                                 (##fast-call
                                                  hash-get
                                                  _%subst232710%_
                                                  _%id232697%_)))
                                            (if _%$e232715%_
                                                _%$e232715%_
                                                (_%gensubst232673%_
                                                 _%subst232710%_
                                                 _%id232697%_)))
                                          (let ((_%subst232713%_
                                                 (make-hash-table-eq)))
                                            (##unchecked-structure-set!
                                             _%mark232696%_
                                             _%subst232713%_
                                             '1
                                             '#f
                                             '#f)
                                            (_%gensubst232673%_
                                             _%subst232713%_
                                             _%id232697%_))))))
                              (if (##structure-instance-of?
                                   _%$%mark232698232704%_
                                   'gx#expander-mark::t)
                                  (let* ((_%$%e232702232722%_
                                          (##unchecked-structure-ref
                                           _%$%mark232698232704%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%subst232725%_ _%$%e232702232722%_))
                                    (_%$%K232701232719%_ _%subst232725%_))
                                  (_%$%E232700232707%_))))))
                    (if (pair? _%$%key232677232685%_)
                        (let ((_%$%hd232682232730%_
                               (##car _%$%key232677232685%_))
                              (_%$%tl232683232732%_
                               (##cdr _%$%key232677232685%_)))
                          (let* ((_%id232735%_ _%$%hd232682232730%_)
                                 (_%mark232737%_ _%$%tl232683232732%_))
                            (_%$%K232681232727%_ _%mark232737%_ _%id232735%_)))
                        (_%$%else232679232693%_))))))
        (if (and gx#__DEBUG-EXPANDER gx#__DEBUG-VERBOSE)
            (begin (displayln '"@bind " _%key232666%_) (force-output))
            '#!void)
        (gx#core-context-bind!
         (gx#core-context-shift _%ctx232670%_ _%phi232669%_)
         (_%subst!232674%_ _%key232666%_)
         _%val232667%_
         _%update-binding232672%_))))
  (define gx#core-bind!__0
    (lambda (_%key232765%_ _%val232766%_)
      (let* ((_%rebind?232768%_ false)
             (_%phi232770%_ (gx#current-expander-phi))
             (_%ctx232772%_ (gx#current-expander-context)))
        (gx#core-bind!__%
         _%key232765%_
         _%val232766%_
         _%rebind?232768%_
         _%phi232770%_
         _%ctx232772%_))))
  (define gx#core-bind!__1
    (lambda (_%key232774%_ _%val232775%_ _%rebind?232776%_)
      (let* ((_%phi232778%_ (gx#current-expander-phi))
             (_%ctx232780%_ (gx#current-expander-context)))
        (gx#core-bind!__%
         _%key232774%_
         _%val232775%_
         _%rebind?232776%_
         _%phi232778%_
         _%ctx232780%_))))
  (define gx#core-bind!__2
    (lambda (_%key232782%_ _%val232783%_ _%rebind?232784%_ _%phi232785%_)
      (let ((_%ctx232787%_ (gx#current-expander-context)))
        (gx#core-bind!__%
         _%key232782%_
         _%val232783%_
         _%rebind?232784%_
         _%phi232785%_
         _%ctx232787%_))))
  (define gx#core-bind!
    (lambda (_g236836_
             _g236837_
             #!optional
             (_g236838_ '#!missing-argument)
             (_g236839_ '#!missing-argument)
             (_g236840_ '#!missing-argument))
      (cond ((##eq? _g236838_ '#!missing-argument)
             (gx#core-bind!__0 _g236836_ _g236837_))
            ((##eq? _g236839_ '#!missing-argument)
             (gx#core-bind!__1 _g236836_ _g236837_ _g236838_))
            ((##eq? _g236840_ '#!missing-argument)
             (gx#core-bind!__2 _g236836_ _g236837_ _g236838_ _g236839_))
            (else
             (gx#core-bind!__%
              _g236836_
              _g236837_
              _g236838_
              _g236839_
              _g236840_)))))
  (define gx#core-identifier-key
    (lambda (_%stx232597%_)
      (if (symbol? _%stx232597%_)
          (let* ((_%$%g232599232607%_ (gx#current-expander-marks))
                 (_%$%else232601232615%_ (lambda () _%stx232597%_))
                 (_%$%K232603232620%_
                  (lambda (_%hd232618%_) (cons _%stx232597%_ _%hd232618%_))))
            (if (pair? _%$%g232599232607%_)
                (let* ((_%$%hd232604232623%_ (##car _%$%g232599232607%_))
                       (_%hd232626%_ _%$%hd232604232623%_))
                  (_%$%K232603232620%_ _%hd232626%_))
                (_%$%else232601232615%_)))
          (if (##fast-call gx#identifier? _%stx232597%_)
              (let* ((_%id232629%_ (gx#syntax-local-unwrap _%stx232597%_))
                     (_%eid232631%_ (##fast-call gx#stx-e _%id232629%_))
                     (_%marks232633%_
                      (##fast-call gx#stx-identifier-marks* _%id232629%_))
                     (_%$%marks232635232643%_ _%marks232633%_)
                     (_%$%else232637232651%_ (lambda () _%eid232631%_))
                     (_%$%K232639232656%_
                      (lambda (_%hd232654%_)
                        (cons _%eid232631%_ _%hd232654%_))))
                (if (pair? _%$%marks232635232643%_)
                    (let* ((_%$%hd232640232659%_
                            (##car _%$%marks232635232643%_))
                           (_%hd232662%_ _%$%hd232640232659%_))
                      (_%$%K232639232656%_ _%hd232662%_))
                    (_%$%else232637232651%_)))
              (gx#raise-syntax-error '#f '"Bad identifier" _%stx232597%_)))))
  (define gx#&phi-context? gx#phi-context?)
  (define gx#core-context-shift
    (lambda (_%ctx232532%_ _%phi232533%_)
      (letrec ((_%make-phi232535%_
                (lambda (_%ctx232591%_ _%super232592%_)
                  (let ((_%id232594%_ (##gensym 'phi))
                        (_%table232595%_
                         (##unchecked-structure-ref _%ctx232591%_ '2 '#f '#f)))
                    (let ((__obj236795
                           (##structure
                            gx#phi-context::t
                            '#f
                            '#f
                            '#f
                            '#f
                            '#f)))
                      (gx#phi-context:::init!__%
                       __obj236795
                       _%id232594%_
                       _%super232592%_
                       (if (##structure-direct-instance-of?
                            _%table232595%_
                            'gx#local-table-view::t)
                           (##fast-call
                            gx#make-local-view__%
                            _%id232594%_
                            (##unchecked-structure-ref
                             _%super232592%_
                             '2
                             '#f
                             '#f)
                            _%super232592%_
                            _%table232595%_)
                           '#f))
                      __obj236795))))
               (_%make-phi/up232536%_
                (lambda (_%ctx232586%_ _%super232587%_)
                  (let ((_%ctx+1232589%_
                         (_%make-phi232535%_ _%ctx232586%_ _%super232587%_)))
                    (##unchecked-structure-set!
                     _%ctx232586%_
                     _%ctx+1232589%_
                     '4
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%ctx+1232589%_
                     _%ctx232586%_
                     '5
                     '#f
                     '#f)
                    _%ctx+1232589%_)))
               (_%make-phi/down232537%_
                (lambda (_%ctx232581%_ _%super232582%_)
                  (let ((_%ctx-1232584%_
                         (_%make-phi232535%_ _%ctx232581%_ _%super232582%_)))
                    (##unchecked-structure-set!
                     _%ctx-1232584%_
                     _%ctx232581%_
                     '4
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%ctx232581%_
                     _%ctx-1232584%_
                     '5
                     '#f
                     '#f)
                    _%ctx-1232584%_)))
               (_%shift232538%_
                (lambda (_%ctx232564%_
                         _%delta232565%_
                         _%make-delta-context232566%_
                         _%phi232567%_
                         _%K232568%_)
                  (let ((_%$e232570%_
                         (##unchecked-structure-ref _%ctx232564%_ '3 '#f '#f)))
                    (if _%$e232570%_
                        (let* ((_%super232573%_ _%$e232570%_)
                               (_%super232575%_
                                (_%K232568%_ _%super232573%_ _%delta232565%_))
                               (_%ctx+d232577%_
                                (_%make-delta-context232566%_
                                 _%ctx232564%_
                                 _%super232575%_)))
                          (_%K232568%_
                           _%ctx+d232577%_
                           (fx- _%phi232567%_ _%delta232565%_)))
                        (error '"Bad context" _%ctx232564%_))))))
        (let _%K232540%_ ((_%ctx232542%_ _%ctx232532%_)
                          (_%phi232543%_ _%phi232533%_))
          (if (fxzero? _%phi232543%_)
              _%ctx232542%_
              (if (##structure-instance-of? _%ctx232542%_ 'gx#phi-context::t)
                  (if (fxpositive? _%phi232543%_)
                      (let ((_%$e232547%_
                             (##unchecked-structure-ref
                              _%ctx232542%_
                              '4
                              '#f
                              '#f)))
                        (if _%$e232547%_
                            (_%K232540%_ _%$e232547%_ (fx- _%phi232543%_ '1))
                            (_%shift232538%_
                             _%ctx232542%_
                             '1
                             _%make-phi/up232536%_
                             _%phi232543%_
                             _%K232540%_)))
                      (let ((_%$e232555%_
                             (##unchecked-structure-ref
                              _%ctx232542%_
                              '5
                              '#f
                              '#f)))
                        (if _%$e232555%_
                            (_%K232540%_ _%$e232555%_ (fx+ _%phi232543%_ '1))
                            (_%shift232538%_
                             _%ctx232542%_
                             '-1
                             _%make-phi/down232537%_
                             _%phi232543%_
                             _%K232540%_))))
                  _%ctx232542%_))))))
  (define gx#core-context-get
    (lambda (_%ctx232527%_ _%key232528%_)
      (let ((_%table232530%_
             (##unchecked-structure-ref _%ctx232527%_ '2 '#f '#f)))
        (if (##structure-direct-instance-of?
             _%table232530%_
             'gx#local-table-view::t)
            (##fast-call gx#local-table-ref _%table232530%_ _%key232528%_ '#f)
            (##fast-call
             symbolic-table-ref
             _%table232530%_
             _%key232528%_
             '#f)))))
  (define gx#core-context-put!
    (lambda (_%ctx232521%_ _%key232522%_ _%val232523%_)
      (let ((_%table232525%_
             (##unchecked-structure-ref _%ctx232521%_ '2 '#f '#f)))
        (if (##structure-direct-instance-of?
             _%table232525%_
             'gx#local-table-view::t)
            (##fast-call
             gx#local-table-set!
             _%table232525%_
             _%key232522%_
             _%val232523%_)
            (##fast-call
             symbolic-table-set!
             _%table232525%_
             _%key232522%_
             _%val232523%_)))
      _%val232523%_))
  (define gx#core-context-resolve
    (lambda (_%ctx232494%_ _%key232495%_)
      (let _%walk232497%_ ((_%ctx232499%_ _%ctx232494%_))
        (let ((_%table232501%_
               (##unchecked-structure-ref _%ctx232499%_ '2 '#f '#f)))
          (if (##structure-direct-instance-of?
               _%table232501%_
               'gx#local-table-view::t)
              (let ((_%index232503%_
                     (##unchecked-structure-ref _%table232501%_ '1 '#f '#f))
                    (_%boundary232504%_
                     (##unchecked-structure-ref _%table232501%_ '3 '#f '#f)))
                (let ((_%$e232515%_
                       (if (##fast-call
                            gx#local-name-present?
                            _%index232503%_
                            _%key232495%_)
                           (let _%local232506%_ ((_%ctx232508%_ _%ctx232499%_))
                             (let ((_%$e232510%_
                                    (##fast-call
                                     gx#probe-local-binding
                                     _%index232503%_
                                     (##unchecked-structure-ref
                                      _%ctx232508%_
                                      '1
                                      '#f
                                      '#f)
                                     _%key232495%_
                                     '#f)))
                               (if _%$e232510%_
                                   _%$e232510%_
                                   (let ((_%parent232513%_
                                          (##unchecked-structure-ref
                                           _%ctx232508%_
                                           '3
                                           '#f
                                           '#f)))
                                     (if (eq? _%parent232513%_
                                              _%boundary232504%_)
                                         '#f
                                         (_%local232506%_
                                          _%parent232513%_))))))
                           '#f)))
                  (if _%$e232515%_
                      _%$e232515%_
                      (_%walk232497%_ _%boundary232504%_))))
              (let ((_%$e232518%_
                     (##fast-call
                      symbolic-table-ref
                      _%table232501%_
                      _%key232495%_
                      '#f)))
                (if _%$e232518%_
                    _%$e232518%_
                    (if (##structure-instance-of?
                         _%ctx232499%_
                         'gx#phi-context::t)
                        (if (##unchecked-structure-ref
                             _%ctx232499%_
                             '3
                             '#f
                             '#f)
                            (_%walk232497%_
                             (##unchecked-structure-ref
                              _%ctx232499%_
                              '3
                              '#f
                              '#f))
                            '#f)
                        '#f))))))))
  (define gx#core-context-bind!
    (lambda (_%ctx232483%_ _%key232484%_ _%val232485%_ _%rebind232486%_)
      (let ((_%$e232488%_ (gx#core-context-get _%ctx232483%_ _%key232484%_)))
        (if _%$e232488%_
            (let ((_%xval232491%_ _%$e232488%_))
              (gx#core-context-put!
               _%ctx232483%_
               _%key232484%_
               (_%rebind232486%_ _%xval232491%_)))
            (gx#core-context-put!
             _%ctx232483%_
             _%key232484%_
             _%val232485%_)))))
  (define gx#core-context-top__%
    (lambda (_%ctx232458%_ _%stop?232459%_)
      (let _%lp232461%_ ((_%ctx232463%_ _%ctx232458%_))
        (if (_%stop?232459%_ _%ctx232463%_)
            _%ctx232463%_
            (if (##structure-instance-of? _%ctx232463%_ 'gx#phi-context::t)
                (_%lp232461%_
                 (##unchecked-structure-ref _%ctx232463%_ '3 '#f '#f))
                '#f)))))
  (define gx#core-context-top__0
    (lambda ()
      (let* ((_%ctx232472%_ (gx#current-expander-context))
             (_%stop?232474%_ gx#top-context?))
        (gx#core-context-top__% _%ctx232472%_ _%stop?232474%_))))
  (define gx#core-context-top__1
    (lambda (_%ctx232476%_)
      (let ((_%stop?232478%_ gx#top-context?))
        (gx#core-context-top__% _%ctx232476%_ _%stop?232478%_))))
  (define gx#core-context-top
    (lambda (#!optional
             (_g236841_ '#!missing-argument)
             (_g236842_ '#!missing-argument))
      (cond ((##eq? _g236841_ '#!missing-argument) (gx#core-context-top__0))
            ((##eq? _g236842_ '#!missing-argument)
             (gx#core-context-top__1 _g236841_))
            (else (gx#core-context-top__% _g236841_ _g236842_)))))
  (define gx#core-context-root__%
    (lambda (_%ctx232443%_)
      (let _%lp232445%_ ((_%ctx232447%_ _%ctx232443%_))
        (if (##structure-instance-of? _%ctx232447%_ 'gx#phi-context::t)
            (_%lp232445%_ (##unchecked-structure-ref _%ctx232447%_ '3 '#f '#f))
            _%ctx232447%_))))
  (define gx#core-context-root__0
    (lambda ()
      (let ((_%ctx232453%_ (gx#current-expander-context)))
        (gx#core-context-root__% _%ctx232453%_))))
  (define gx#core-context-root
    (lambda (#!optional (_g236843_ '#!missing-argument))
      (cond ((##eq? _g236843_ '#!missing-argument) (gx#core-context-root__0))
            (else (gx#core-context-root__% _g236843_)))))
  (define gx#core-context-rebind?__%
    (lambda (_%ctx232425%_ . _%ignore232426%_)
      (let ((_%$e232428%_ (gx#current-expander-allow-rebind?)))
        (if _%$e232428%_
            _%$e232428%_
            (if (##structure-instance-of? _%ctx232425%_ 'gx#top-context::t)
                (if (##structure-instance-of?
                     _%ctx232425%_
                     'gx#module-context::t)
                    '#f
                    (not (##structure-instance-of?
                          _%ctx232425%_
                          'gx#prelude-context::t)))
                '#f)))))
  (define gx#core-context-rebind?__0
    (lambda ()
      (let ((_%ctx232435%_ (gx#current-expander-context)))
        (gx#core-context-rebind?__% _%ctx232435%_))))
  (define gx#core-context-rebind?
    (lambda (#!optional (_g236844_ '#!missing-argument) #!rest _g236845_)
      (cond ((##eq? _g236844_ '#!missing-argument)
             (gx#core-context-rebind?__0))
            ((##null? _g236845_) (gx#core-context-rebind?__% _g236844_))
            (else
             ((lambda (_%ctx232439%_ _%ignore232440%_)
                (##apply gx#core-context-rebind?__%
                         _%ctx232439%_
                         _%ignore232440%_))
              _g236844_
              _g236845_)))))
  (define gx#core-context-namespace__%
    (lambda (_%ctx232408%_)
      (let ((_%$e232410%_ (gx#core-context-top__1 _%ctx232408%_)))
        (if _%$e232410%_
            (let ((_%ctx232413%_ _%$e232410%_))
              (if (##structure-instance-of?
                   _%ctx232413%_
                   'gx#module-context::t)
                  (##unchecked-structure-ref _%ctx232413%_ '6 '#f '#f)
                  '#f))
            '#f))))
  (define gx#core-context-namespace__0
    (lambda ()
      (let ((_%ctx232420%_ (gx#current-expander-context)))
        (gx#core-context-namespace__% _%ctx232420%_))))
  (define gx#core-context-namespace
    (lambda (#!optional (_g236846_ '#!missing-argument))
      (cond ((##eq? _g236846_ '#!missing-argument)
             (gx#core-context-namespace__0))
            (else (gx#core-context-namespace__% _g236846_)))))
  (define gx#expander-binding?__%
    (lambda (_%bind232394%_ _%is?232395%_)
      (if (##structure-direct-instance-of?
           _%bind232394%_
           'gx#syntax-binding::t)
          (_%is?232395%_ (##unchecked-structure-ref _%bind232394%_ '5 '#f '#f))
          '#f)))
  (define gx#expander-binding?__0
    (lambda (_%bind232400%_)
      (let ((_%is?232402%_ gx#expander?))
        (gx#expander-binding?__% _%bind232400%_ _%is?232402%_))))
  (define gx#expander-binding?
    (lambda (_g236847_ #!optional (_g236848_ '#!missing-argument))
      (cond ((##eq? _g236848_ '#!missing-argument)
             (gx#expander-binding?__0 _g236847_))
            (else (gx#expander-binding?__% _g236847_ _g236848_)))))
  (define gx#core-expander-binding?
    (lambda (_%bind232391%_)
      (gx#expander-binding?__% _%bind232391%_ gx#core-expander?)))
  (define gx#expression-form-binding?
    (lambda (_%bind232389%_)
      (gx#expander-binding?__% _%bind232389%_ gx#expression-form?)))
  (define gx#direct-special-form-binding?
    (lambda (_%bind232383%_)
      (letrec ((_%direct-special-form?232385%_
                (lambda (_%obj232387%_)
                  (##structure-direct-instance-of?
                   _%obj232387%_
                   (##type-id gx#special-form::t)))))
        (gx#expander-binding?__%
         _%bind232383%_
         _%direct-special-form?232385%_))))
  (define gx#special-form-binding?
    (lambda (_%bind232381%_)
      (gx#expander-binding?__% _%bind232381%_ gx#special-form?)))
  (define gx#feature-binding?
    (lambda (_%bind232372%_)
      (letrec ((_%feature?232374%_
                (lambda (_%e232376%_)
                  (let ((_%$e232378%_
                         (##structure-instance-of?
                          _%e232376%_
                          'gx#feature-expander::t)))
                    (if _%$e232378%_
                        _%$e232378%_
                        (##structure-instance-of?
                         _%e232376%_
                         'gx#module-context::t))))))
        (gx#expander-binding?__% _%bind232372%_ _%feature?232374%_))))
  (define gx#private-feature-binding?
    (lambda (_%bind232370%_)
      (gx#expander-binding?__% _%bind232370%_ gx#private-feature-expander?)))
  (define gx#core-bound-identifier?__%
    (lambda (_%id232357%_ _%bound?232358%_)
      (if (##fast-call gx#identifier? _%id232357%_)
          (_%bound?232358%_ (gx#resolve-identifier__0 _%id232357%_))
          '#f)))
  (define gx#core-bound-identifier?__0
    (lambda (_%id232363%_)
      (let ((_%bound?232365%_ gx#core-expander-binding?))
        (gx#core-bound-identifier?__% _%id232363%_ _%bound?232365%_))))
  (define gx#core-bound-identifier?
    (lambda (_g236849_ #!optional (_g236850_ '#!missing-argument))
      (cond ((##eq? _g236850_ '#!missing-argument)
             (gx#core-bound-identifier?__0 _g236849_))
            (else (gx#core-bound-identifier?__% _g236849_ _g236850_)))))
  (define gx#core-identifier=?
    (lambda (_%x232347%_ _%y232348%_)
      (letrec ((_%y=?232350%_
                (lambda (_%xid232354%_)
                  ((if (list? _%y232348%_) memq eq?)
                   _%xid232354%_
                   _%y232348%_))))
        (let ((_%bind232352%_ (gx#resolve-identifier__0 _%x232347%_)))
          (if (##structure-instance-of? _%bind232352%_ 'gx#binding::t)
              (_%y=?232350%_
               (##unchecked-structure-ref _%bind232352%_ '1 '#f '#f))
              (_%y=?232350%_ (##fast-call gx#stx-e _%x232347%_)))))))
  (define gx#core-extern-symbol?
    (lambda (_%e232345%_)
      (if (##fast-call interned-symbol? _%e232345%_)
          (##fast-call string-index__0 (symbol->string _%e232345%_) '#\#)
          '#f)))
  (define gx#core-quote-syntax__%
    (lambda (_%stx232298%_ _%src232299%_ _%ctx232300%_ _%marks232301%_)
      (if (##structure? _%stx232298%_)
          (let ((_%$e232303%_
                 (##fast-call gx#sealed-syntax-unwrap _%stx232298%_)))
            (if _%$e232303%_
                _%$e232303%_
                (if (##fast-call gx#identifier? _%stx232298%_)
                    (let ((_%id232307%_
                           (##fast-call
                            gx#stx-unwrap__%
                            _%stx232298%_
                            _%marks232301%_)))
                      (##structure
                       gx#syntax-quote::t
                       (##unchecked-structure-ref _%id232307%_ '1 '#f '#f)
                       (let ((_%$e232309%_
                              (##unchecked-structure-ref
                               _%id232307%_
                               '2
                               '#f
                               '#f)))
                         (if _%$e232309%_ _%$e232309%_ _%src232299%_))
                       _%ctx232300%_
                       (##unchecked-structure-ref _%id232307%_ '3 '#f '#f)
                       '#f))
                    (##structure
                     gx#syntax-quote::t
                     (##fast-call gx#stx-e _%stx232298%_)
                     (let ((_%$e232313%_
                            (##fast-call gx#stx-source _%stx232298%_)))
                       (if _%$e232313%_ _%$e232313%_ _%src232299%_))
                     _%ctx232300%_
                     (reverse _%marks232301%_)
                     '#f))))
          (##structure
           gx#syntax-quote::t
           _%stx232298%_
           _%src232299%_
           _%ctx232300%_
           (reverse _%marks232301%_)
           '#f))))
  (define gx#core-quote-syntax__0
    (lambda (_%stx232319%_)
      (let* ((_%src232321%_ '#f)
             (_%ctx232323%_ (gx#current-expander-context))
             (_%marks232325%_ (gx#current-expander-marks)))
        (gx#core-quote-syntax__%
         _%stx232319%_
         _%src232321%_
         _%ctx232323%_
         _%marks232325%_))))
  (define gx#core-quote-syntax__1
    (lambda (_%stx232327%_ _%src232328%_)
      (let* ((_%ctx232330%_ (gx#current-expander-context))
             (_%marks232332%_ (gx#current-expander-marks)))
        (gx#core-quote-syntax__%
         _%stx232327%_
         _%src232328%_
         _%ctx232330%_
         _%marks232332%_))))
  (define gx#core-quote-syntax__2
    (lambda (_%stx232334%_ _%src232335%_ _%ctx232336%_)
      (let ((_%marks232338%_ (gx#current-expander-marks)))
        (gx#core-quote-syntax__%
         _%stx232334%_
         _%src232335%_
         _%ctx232336%_
         _%marks232338%_))))
  (define gx#core-quote-syntax
    (lambda (_g236851_
             #!optional
             (_g236852_ '#!missing-argument)
             (_g236853_ '#!missing-argument)
             (_g236854_ '#!missing-argument))
      (cond ((##eq? _g236852_ '#!missing-argument)
             (gx#core-quote-syntax__0 _g236851_))
            ((##eq? _g236853_ '#!missing-argument)
             (gx#core-quote-syntax__1 _g236851_ _g236852_))
            ((##eq? _g236854_ '#!missing-argument)
             (gx#core-quote-syntax__2 _g236851_ _g236852_ _g236853_))
            (else
             (gx#core-quote-syntax__%
              _g236851_
              _g236852_
              _g236853_
              _g236854_)))))
  (define gx#core-cons
    (lambda (_%hd232294%_ _%tl232295%_)
      (cons (gx#core-quote-syntax__0 _%hd232294%_) _%tl232295%_)))
  (define gx#core-list
    (lambda (_%hd232291%_ . _%rest232292%_)
      (cons (gx#core-quote-syntax__0 _%hd232291%_) _%rest232292%_)))
  (define gx#core-cons*
    (lambda (_%hd232288%_ . _%rest232289%_)
      (##apply cons* (gx#core-quote-syntax__0 _%hd232288%_) _%rest232289%_)))
  (define gx#core-resolve-path__%
    (lambda (_%stx-path232257%_ _%rel232258%_)
      (let ((_%path232275%_ (##fast-call gx#stx-e _%stx-path232257%_))
            (_%reldir232276%_
             (let _%lp232260%_ ((_%relsrc232262%_
                                 (let ((_%$e232272%_
                                        (##fast-call
                                         gx#stx-source
                                         _%stx-path232257%_)))
                                   (if _%$e232272%_
                                       _%$e232272%_
                                       _%rel232258%_))))
               (if (##structure-instance-of? _%relsrc232262%_ 'AST::t)
                   (_%lp232260%_
                    (let ((_%$e232265%_
                           (##fast-call gx#stx-source _%relsrc232262%_)))
                      (if _%$e232265%_
                          _%$e232265%_
                          (##fast-call gx#stx-e _%relsrc232262%_))))
                   (if (##fast-call source-location-path? _%relsrc232262%_)
                       (path-directory
                        (##fast-call source-location-path _%relsrc232262%_))
                       (if (string? _%relsrc232262%_)
                           (path-directory _%relsrc232262%_)
                           (if (null? (gx#current-expander-path))
                               (current-directory)
                               (path-directory
                                (car (gx#current-expander-path))))))))))
        (path-expand _%path232275%_ (path-normalize _%reldir232276%_)))))
  (define gx#core-resolve-path__0
    (lambda (_%stx-path232281%_)
      (let ((_%rel232283%_ '#f))
        (gx#core-resolve-path__% _%stx-path232281%_ _%rel232283%_))))
  (define gx#core-resolve-path
    (lambda (_g236855_ #!optional (_g236856_ '#!missing-argument))
      (cond ((##eq? _g236856_ '#!missing-argument)
             (gx#core-resolve-path__0 _g236855_))
            (else (gx#core-resolve-path__% _g236855_ _g236856_)))))
  (define gx#core-deserialize-mark__%
    (lambda (_%repr232213%_ _%ctx232214%_)
      (let* ((_%$%repr232215232222%_ _%repr232213%_)
             (_%$%E232217232226%_
              (lambda ()
                (error '"No clause matching"
                       _%$%repr232215232222%_
                       '([phi . subs]))
                '#!void))
             (_%$%K232218232234%_
              (lambda (_%subs232229%_ _%phi232230%_)
                (let ((_%subst232232%_
                       (if (null? _%subs232229%_)
                           '#f
                           (__list->hash-table-eq _%subs232229%_))))
                  (##structure
                   gx#expander-mark::t
                   _%subst232232%_
                   _%ctx232214%_
                   _%phi232230%_
                   '#f)))))
        (if (pair? _%$%repr232215232222%_)
            (let ((_%$%hd232219232237%_ (##car _%$%repr232215232222%_))
                  (_%$%tl232220232239%_ (##cdr _%$%repr232215232222%_)))
              (let* ((_%phi232242%_ _%$%hd232219232237%_)
                     (_%subs232244%_ _%$%tl232220232239%_))
                (_%$%K232218232234%_ _%subs232244%_ _%phi232242%_)))
            (_%$%E232217232226%_)))))
  (define gx#core-deserialize-mark__0
    (lambda (_%repr232249%_)
      (let ((_%ctx232251%_ (gx#current-expander-context)))
        (gx#core-deserialize-mark__% _%repr232249%_ _%ctx232251%_))))
  (define gx#core-deserialize-mark
    (lambda (_g236857_ #!optional (_g236858_ '#!missing-argument))
      (cond ((##eq? _g236858_ '#!missing-argument)
             (gx#core-deserialize-mark__0 _g236857_))
            (else (gx#core-deserialize-mark__% _g236857_ _g236858_)))))
  (define gx#syntax-local-rewrap
    (lambda (_%stx232210%_)
      (##fast-call gx#stx-rewrap _%stx232210%_ (gx#current-expander-marks))))
  (define gx#syntax-local-unwrap
    (lambda (_%stx232208%_)
      (##fast-call
       gx#stx-unwrap__%
       _%stx232208%_
       (gx#current-expander-marks))))
  (define gx#syntax-local-introduce
    (lambda (_%stx232178%_)
      (let* ((_%$%g232179232187%_ (gx#current-expander-marks))
             (_%$%else232181232195%_ (lambda () _%stx232178%_))
             (_%$%K232183232200%_
              (lambda (_%hd232198%_)
                (##fast-call gx#stx-apply-mark _%stx232178%_ _%hd232198%_))))
        (if (pair? _%$%g232179232187%_)
            (let* ((_%$%hd232184232203%_ (##car _%$%g232179232187%_))
                   (_%hd232206%_ _%$%hd232184232203%_))
              (_%$%K232183232200%_ _%hd232206%_))
            (_%$%else232181232195%_)))))
  (define gx#syntax-local-temp
    (lambda (_%sym232176%_)
      (gx#syntax-local-introduce
       (##fast-call make-symbol__0 (gensym _%sym232176%_)))))
  (define gx#syntax-local-e__%
    (lambda (_%stx232163%_ _%E232164%_)
      (gx#compile-resolved-syntax-e
       _%stx232163%_
       _%E232164%_
       (gx#resolve-identifier__0 _%stx232163%_))))
  (define gx#syntax-local-e__0
    (lambda (_%stx232169%_)
      (let ((_%E232171%_ gx#raise-syntax-ref-error))
        (gx#syntax-local-e__% _%stx232169%_ _%E232171%_))))
  (define gx#syntax-local-e
    (lambda (_g236859_ #!optional (_g236860_ '#!missing-argument))
      (cond ((##eq? _g236860_ '#!missing-argument)
             (gx#syntax-local-e__0 _g236859_))
            (else (gx#syntax-local-e__% _g236859_ _g236860_)))))
  (define gx#compile-resolved-syntax-e
    (lambda (_%stx232158%_ _%E232159%_ _%bind232160%_)
      (if (##structure-direct-instance-of?
           _%bind232160%_
           'gx#syntax-binding::t)
          (##unchecked-structure-ref _%bind232160%_ '5 '#f '#f)
          (_%E232159%_ _%stx232158%_))))
  (define gx#syntax-local-value__%
    (lambda (_%stx232145%_ _%E232146%_)
      (gx#compile-unwrap-expander-value
       (gx#syntax-local-e__% _%stx232145%_ _%E232146%_))))
  (define gx#syntax-local-value__0
    (lambda (_%stx232151%_)
      (let ((_%E232153%_ gx#raise-syntax-ref-error))
        (gx#syntax-local-value__% _%stx232151%_ _%E232153%_))))
  (define gx#syntax-local-value
    (lambda (_g236861_ #!optional (_g236862_ '#!missing-argument))
      (cond ((##eq? _g236862_ '#!missing-argument)
             (gx#syntax-local-value__0 _g236861_))
            (else (gx#syntax-local-value__% _g236861_ _g236862_)))))
  (define gx#compile-unwrap-expander-value
    (lambda (_%e232142%_)
      (if (##structure-instance-of? _%e232142%_ 'gx#expander::t)
          (##unchecked-structure-ref _%e232142%_ '1 '#f '#f)
          _%e232142%_)))
  (define gx#raise-syntax-ref-error
    (lambda (_%stx232140%_)
      (gx#raise-syntax-error
       '#f
       '"Bad syntax; not a syntax binding"
       _%stx232140%_))))
