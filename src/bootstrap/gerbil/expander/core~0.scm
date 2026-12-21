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
  (define gx#current-compilation-target (make-parameter 'C))
  (define gx#current-portable-fixnums? (make-parameter '#f))
  (define gx#portable-fixnum?
    (lambda (_%x237520%_)
      (if (fixnum? _%x237520%_)
          (let ((_%max237522%_ (macro-max-fixnum32)))
            (if (##fx>= _%x237520%_ (fxnot _%max237522%_))
                (fx<= _%x237520%_ _%max237522%_)
                '#f))
          '#f)))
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
    (lambda _%$args237517%_
      (##apply make-instance gx#expander-context::t _%$args237517%_)))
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
    (lambda _%$args237514%_
      (##apply make-instance gx#root-context::t _%$args237514%_)))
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
    (lambda _%$args237511%_
      (##apply make-instance gx#phi-context::t _%$args237511%_)))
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
    (lambda _%$args237508%_
      (##apply make-instance gx#top-context::t _%$args237508%_)))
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
    (lambda _%$args237505%_
      (##apply make-instance gx#module-context::t _%$args237505%_)))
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
    (lambda _%$args237502%_
      (##apply make-instance gx#prelude-context::t _%$args237502%_)))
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
    (lambda _%$args237499%_
      (##apply make-instance gx#local-context::t _%$args237499%_)))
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
    (lambda (_%self237450%_ _%id237451%_ _%super237452%_ _%view237453%_)
      (let ((_%self237463%_ _%self237450%_))
        (if (##fx< '3 (##structure-length _%self237463%_))
            (begin
              (##unchecked-structure-set!
               _%self237463%_
               _%id237451%_
               '1
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self237463%_
               (let ((_%$e237475%_ _%view237453%_))
                 (if _%$e237475%_
                     _%$e237475%_
                     (##fast-call make-symbolic-table__% '#f '0)))
               '2
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self237463%_
               _%super237452%_
               '3
               '#f
               '#f)
              '#!void)
            (error '"struct-instance-init!: too many arguments for struct"
                   _%self237463%_
                   '3
                   (##structure-length _%self237463%_))))))
  (define gx#phi-context:::init!__0
    (lambda (_%self237481%_ _%id237482%_)
      (let* ((_%super237484%_ (gx#current-expander-context))
             (_%view237486%_ '#f))
        (gx#phi-context:::init!__%
         _%self237481%_
         _%id237482%_
         _%super237484%_
         _%view237486%_))))
  (define gx#phi-context:::init!__1
    (lambda (_%self237488%_ _%id237489%_ _%super237490%_)
      (let ((_%view237492%_ '#f))
        (gx#phi-context:::init!__%
         _%self237488%_
         _%id237489%_
         _%super237490%_
         _%view237492%_))))
  (define gx#phi-context:::init!
    (lambda (_g237565_
             _g237566_
             #!optional
             (_g237567_ '#!missing-argument)
             (_g237568_ '#!missing-argument))
      (cond ((##eq? _g237567_ '#!missing-argument)
             (gx#phi-context:::init!__0 _g237565_ _g237566_))
            ((##eq? _g237568_ '#!missing-argument)
             (gx#phi-context:::init!__1 _g237565_ _g237566_ _g237567_))
            (else
             (gx#phi-context:::init!__%
              _g237565_
              _g237566_
              _g237567_
              _g237568_)))))
  (##fast-call
   bind-method!__%
   gx#phi-context::t
   ':init!
   gx#phi-context:::init!
   '#f)
  (define gx#local-context:::init!__%
    (lambda (_%self237289%_ _%super237290%_)
      (let* ((_%self237300%_ _%self237289%_)
             (_%id237312%_ (##gensym 'L))
             (_%table237314%_
              (if _%super237290%_
                  (##fast-call
                   gx#make-local-view__0
                   _%id237312%_
                   (##unchecked-structure-ref _%super237290%_ '2 '#f '#f)
                   _%super237290%_)
                  (##fast-call make-symbolic-table__% '#f '0))))
        (if (##fx< '3 (##structure-length _%self237300%_))
            (begin
              (##unchecked-structure-set!
               _%self237300%_
               _%id237312%_
               '1
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self237300%_
               _%table237314%_
               '2
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self237300%_
               _%super237290%_
               '3
               '#f
               '#f)
              '#!void)
            (error '"struct-instance-init!: too many arguments for struct"
                   _%self237300%_
                   '3
                   (##structure-length _%self237300%_))))))
  (define gx#local-context:::init!__0
    (lambda (_%self237320%_)
      (let ((_%super237322%_ (gx#current-expander-context)))
        (gx#local-context:::init!__% _%self237320%_ _%super237322%_))))
  (define gx#local-context:::init!
    (lambda (_g237569_ #!optional (_g237570_ '#!missing-argument))
      (cond ((##eq? _g237570_ '#!missing-argument)
             (gx#local-context:::init!__0 _g237569_))
            (else (gx#local-context:::init!__% _g237569_ _g237570_)))))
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
    (lambda _%$args237163%_
      (##apply make-instance gx#binding::t _%$args237163%_)))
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
    (lambda (_%self237137%_ _%id237138%_ _%key237139%_ _%phi237140%_)
      (let ((_%self237150%_ _%self237137%_))
        (##unchecked-structure-set! _%self237150%_ _%id237138%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self237150%_ _%key237139%_ '2 '#f '#f)
        (##unchecked-structure-set! _%self237150%_ _%phi237140%_ '3 '#f '#f))))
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
    (lambda _%$args237012%_
      (##apply make-instance gx#runtime-binding::t _%$args237012%_)))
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
    (lambda _%$args237009%_
      (##apply make-instance gx#local-binding::t _%$args237009%_)))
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
    (lambda _%$args237006%_
      (##apply make-instance gx#top-binding::t _%$args237006%_)))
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
    (lambda _%$args237003%_
      (##apply make-instance gx#module-binding::t _%$args237003%_)))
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
    (lambda _%$args237000%_
      (##apply make-instance gx#extern-binding::t _%$args237000%_)))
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
    (lambda (_%self236607%_
             _%id236608%_
             _%key236609%_
             _%phi236610%_
             _%ctx236611%_)
      (let ((_%self236621%_ _%self236607%_))
        (gx#binding:::init!
         _%self236621%_
         _%id236608%_
         _%key236609%_
         _%phi236610%_)
        (##unchecked-structure-set! _%self236621%_ _%ctx236611%_ '8 '#f '#f))))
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
    (lambda _%$args236360%_
      (##apply make-instance gx#syntax-binding::t _%$args236360%_)))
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
    (lambda _%$args236357%_
      (##apply make-instance gx#import-binding::t _%$args236357%_)))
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
    (lambda _%$args236354%_
      (##apply make-instance gx#alias-binding::t _%$args236354%_)))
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
    (lambda (_%self236327%_
             _%id236328%_
             _%key236329%_
             _%phi236330%_
             _%e236331%_)
      (let ((_%self236341%_ _%self236327%_))
        (gx#binding:::init!
         _%self236341%_
         _%id236328%_
         _%key236329%_
         _%phi236330%_)
        (##unchecked-structure-set! _%self236341%_ _%e236331%_ '5 '#f '#f))))
  (##fast-call
   bind-method!__%
   gx#syntax-binding::t
   ':init!
   gx#syntax-binding:::init!
   '#f)
  (define gx#import-binding:::init!
    (lambda (_%self236176%_
             _%id236177%_
             _%key236178%_
             _%phi236179%_
             _%e236180%_
             _%ctx236181%_
             _%weak?236182%_)
      (let ((_%self236192%_ _%self236176%_))
        (gx#binding:::init!
         _%self236192%_
         _%id236177%_
         _%key236178%_
         _%phi236179%_)
        (##unchecked-structure-set! _%self236192%_ _%e236180%_ '5 '#f '#f)
        (##unchecked-structure-set! _%self236192%_ _%ctx236181%_ '6 '#f '#f)
        (##unchecked-structure-set!
         _%self236192%_
         _%weak?236182%_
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
    (lambda (_%self236027%_
             _%id236028%_
             _%key236029%_
             _%phi236030%_
             _%e236031%_)
      (let ((_%self236041%_ _%self236027%_))
        (gx#binding:::init!
         _%self236041%_
         _%id236028%_
         _%key236029%_
         _%phi236030%_)
        (##unchecked-structure-set! _%self236041%_ _%e236031%_ '5 '#f '#f))))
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
    (lambda _%$args235902%_
      (##apply make-instance gx#expander::t _%$args235902%_)))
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
    (lambda _%$args235899%_
      (##apply make-instance gx#core-expander::t _%$args235899%_)))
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
    (lambda _%$args235896%_
      (##apply make-instance gx#expression-form::t _%$args235896%_)))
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
    (lambda _%$args235893%_
      (##apply make-instance gx#special-form::t _%$args235893%_)))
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
    (lambda _%$args235890%_
      (##apply make-instance gx#definition-form::t _%$args235890%_)))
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
    (lambda _%$args235887%_
      (##apply make-instance gx#top-special-form::t _%$args235887%_)))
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
    (lambda _%$args235884%_
      (##apply make-instance gx#module-special-form::t _%$args235884%_)))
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
    (lambda _%$args235881%_
      (##apply make-instance gx#feature-expander::t _%$args235881%_)))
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
    (lambda _%$args235878%_
      (##apply make-instance gx#private-feature-expander::t _%$args235878%_)))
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
    (lambda _%$args235875%_
      (##apply make-instance gx#reserved-expander::t _%$args235875%_)))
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
    (lambda _%$args235872%_
      (##apply make-instance gx#macro-expander::t _%$args235872%_)))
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
    (lambda _%$args235869%_
      (##apply make-instance gx#rename-macro-expander::t _%$args235869%_)))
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
    (lambda _%$args235866%_
      (##apply make-instance gx#user-expander::t _%$args235866%_)))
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
    (lambda _%$args235863%_
      (##apply make-instance gx#expander-mark::t _%$args235863%_)))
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
    (lambda (_%ctx235847%_ _%message235848%_ _%stx235849%_ . _%details235850%_)
      (let ((_%ctx235861%_
             (let ((_%$e235852%_ _%ctx235847%_))
               (if _%$e235852%_
                   _%$e235852%_
                   (let ((_%$e235855%_ (gx#core-context-top__0)))
                     (if _%$e235855%_
                         (let ((_%ctx235858%_ _%$e235855%_))
                           (list 'expand
                                 (##structure-ref
                                  _%ctx235858%_
                                  '1
                                  gx#expander-context::t
                                  '#f)))
                         '#f))))))
        (##fast-call
         raise
         (##fast-call
          make-syntax-error
          _%message235848%_
          (cons _%stx235849%_ _%details235850%_)
          _%ctx235861%_
          (gx#current-expander-context)
          (gx#current-expander-marks)
          (gx#current-expander-phi))))))
  (define gx#eval-syntax__%
    (lambda (_%stx235834%_ _%expression?235835%_)
      (gx#eval-syntax*
       (gx#core-expand__% _%stx235834%_ _%expression?235835%_))))
  (define gx#eval-syntax__0
    (lambda (_%stx235840%_)
      (let ((_%expression?235842%_ '#f))
        (gx#eval-syntax__% _%stx235840%_ _%expression?235842%_))))
  (define gx#eval-syntax
    (lambda (_g237571_ #!optional (_g237572_ '#!missing-argument))
      (cond ((##eq? _g237572_ '#!missing-argument)
             (gx#eval-syntax__0 _g237571_))
            (else (gx#eval-syntax__% _g237571_ _g237572_)))))
  (define gx#eval-syntax+1__%
    (lambda (_%stx235819%_ _%expression?235820%_)
      (##fast-call
       call-with-parameters__1
       (lambda () (gx#eval-syntax__% _%stx235819%_ _%expression?235820%_))
       gx#current-expander-phi
       (fx+ (gx#current-expander-phi) '1))))
  (define gx#eval-syntax+1__0
    (lambda (_%stx235826%_)
      (let ((_%expression?235828%_ '#f))
        (gx#eval-syntax+1__% _%stx235826%_ _%expression?235828%_))))
  (define gx#eval-syntax+1
    (lambda (_g237573_ #!optional (_g237574_ '#!missing-argument))
      (cond ((##eq? _g237574_ '#!missing-argument)
             (gx#eval-syntax+1__0 _g237573_))
            (else (gx#eval-syntax+1__% _g237573_ _g237574_)))))
  (define gx#eval-expression+1
    (lambda (_%stx235816%_) (gx#eval-syntax+1__% _%stx235816%_ '#t)))
  (define gx#eval-syntax*
    (lambda (_%stx235814%_)
      ((gx#current-expander-eval)
       ((gx#current-expander-compile) _%stx235814%_))))
  (define gx#core-expand__%
    (lambda (_%stx235797%_ _%expression?235798%_)
      (letrec ((_%expand235800%_
                (lambda ()
                  (if _%expression?235798%_
                      (gx#core-expand-expression _%stx235797%_)
                      (gx#core-expand-top _%stx235797%_)))))
        (if (gx#current-local-index)
            (_%expand235800%_)
            (##fast-call
             call-with-parameters__1
             (lambda () (_%expand235800%_))
             gx#current-local-index
             (##fast-call gx#make-local-index))))))
  (define gx#core-expand__0
    (lambda (_%stx235807%_)
      (let ((_%expression?235809%_ '#f))
        (gx#core-expand__% _%stx235807%_ _%expression?235809%_))))
  (define gx#core-expand
    (lambda (_g237575_ #!optional (_g237576_ '#!missing-argument))
      (cond ((##eq? _g237576_ '#!missing-argument)
             (gx#core-expand__0 _g237575_))
            (else (gx#core-expand__% _g237575_ _g237576_)))))
  (define gx#core-expand-top
    (lambda (_%stx235764%_)
      (let* ((_%stx235766%_ (gx#core-expand*__0 _%stx235764%_))
             (_%$%e235767235774%_ _%stx235766%_)
             (_%$%E235769235778%_
              (lambda () (gx#core-expand-expression _%stx235766%_)))
             (_%$%E235768235792%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e235767235774%_)
                    (let ((_%$%e235770235782%_
                           (##fast-call gx#syntax-e _%$%e235767235774%_)))
                      (let ((_%$%hd235771235785%_ (##car _%$%e235770235782%_))
                            (_%$%tl235772235787%_ (##cdr _%$%e235770235782%_)))
                        (let ((_%form235790%_ _%$%hd235771235785%_))
                          (if (gx#core-bound-identifier?__0 _%form235790%_)
                              _%stx235766%_
                              (_%$%E235769235778%_)))))
                    (_%$%E235769235778%_)))))
        (_%$%E235768235792%_))))
  (define gx#core-expand-expression
    (lambda (_%stx235694%_)
      (letrec ((_%sealed-expression?235696%_
                (lambda (_%hd235734%_)
                  (if (##fast-call gx#sealed-syntax? _%hd235734%_)
                      (let* ((_%$%e235735235742%_ _%hd235734%_)
                             (_%$%E235737235746%_ (lambda () '#f))
                             (_%$%E235736235760%_
                              (lambda ()
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%e235735235742%_)
                                    (let ((_%$%e235738235750%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%e235735235742%_)))
                                      (let ((_%$%hd235739235753%_
                                             (##car _%$%e235738235750%_))
                                            (_%$%tl235740235755%_
                                             (##cdr _%$%e235738235750%_)))
                                        (let ((_%form235758%_
                                               _%$%hd235739235753%_))
                                          (gx#core-bound-identifier?__%
                                           _%form235758%_
                                           gx#expression-form-binding?))))
                                    (_%$%E235737235746%_)))))
                        (_%$%E235736235760%_))
                      '#f)))
               (_%illegal-expression235697%_
                (lambda (_%hd235731%_ . _%_235732%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; illegal expression"
                   _%stx235694%_
                   _%hd235731%_)))
               (_%expand-e235700%_
                (lambda (_%form235723%_ _%hd235724%_)
                  (let ((_%bind235726%_
                         (if (##structure-instance-of?
                              _%form235723%_
                              'gx#binding::t)
                             _%form235723%_
                             (gx#resolve-identifier__0 _%form235723%_))))
                    (if (gx#core-expander-binding? _%bind235726%_)
                        (gx#core-apply-expander__0
                         (##unchecked-structure-ref _%bind235726%_ '5 '#f '#f)
                         (##fast-call
                          gx#stx-wrap-source
                          _%hd235724%_
                          (##fast-call gx#stx-source _%stx235694%_)))
                        (if (##structure-direct-instance-of?
                             _%bind235726%_
                             'gx#syntax-binding::t)
                            (gx#core-expand-expression
                             (gx#core-apply-expander__0
                              (##unchecked-structure-ref
                               _%bind235726%_
                               '5
                               '#f
                               '#f)
                              (##fast-call
                               gx#stx-wrap-source
                               _%hd235724%_
                               (##fast-call gx#stx-source _%stx235694%_))))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; missing expander"
                             _%stx235694%_
                             _%form235723%_)))))))
        (let ((_%hd235702%_ (gx#core-expand-head _%stx235694%_)))
          (if (_%sealed-expression?235696%_ _%hd235702%_)
              _%hd235702%_
              (if (##fast-call gx#stx-pair? _%hd235702%_)
                  (let* ((_%form235706%_ (##fast-call gx#stx-car _%hd235702%_))
                         (_%bind235708%_
                          (if (##fast-call gx#identifier? _%form235706%_)
                              (gx#resolve-identifier__0 _%form235706%_)
                              '#f)))
                    (if (or (not _%bind235708%_)
                            (not (gx#core-expander-binding? _%bind235708%_)))
                        (_%expand-e235700%_ '%%app (cons '%%app _%hd235702%_))
                        (if (eq? (##unchecked-structure-ref
                                  _%bind235708%_
                                  '1
                                  '#f
                                  '#f)
                                 '%#begin)
                            (gx#core-expand-block*
                             _%hd235702%_
                             _%illegal-expression235697%_)
                            (if (gx#expression-form-binding? _%bind235708%_)
                                (_%expand-e235700%_
                                 _%bind235708%_
                                 _%hd235702%_)
                                (if (gx#direct-special-form-binding?
                                     _%bind235708%_)
                                    (gx#core-expand-expression
                                     (_%expand-e235700%_
                                      _%bind235708%_
                                      _%hd235702%_))
                                    (_%illegal-expression235697%_
                                     _%hd235702%_))))))
                  (if (gx#core-bound-identifier?__0 _%hd235702%_)
                      (_%illegal-expression235697%_ _%hd235702%_)
                      (if (##fast-call gx#identifier? _%hd235702%_)
                          (_%expand-e235700%_
                           '%%ref
                           (cons '%%ref (cons _%hd235702%_ '())))
                          (if (##fast-call gx#stx-datum? _%hd235702%_)
                              (_%expand-e235700%_
                               '%#quote
                               (cons '%#quote (cons _%hd235702%_ '())))
                              (_%illegal-expression235697%_
                               _%hd235702%_))))))))))
  (define gx#core-expand-expression+1
    (lambda (_%stx235689%_)
      (##fast-call
       call-with-parameters__1
       (lambda ()
         (let ((_%stx235692%_ (gx#core-expand-expression _%stx235689%_)))
           (values _%stx235692%_ (gx#eval-syntax* _%stx235692%_))))
       gx#current-expander-phi
       (fx+ (gx#current-expander-phi) '1))))
  (define gx#core-expand*__%
    (lambda (_%stx235670%_ _%stop?235671%_)
      (let _%lp235673%_ ((_%stx235675%_ _%stx235670%_))
        (if (_%stop?235671%_ _%stx235675%_)
            _%stx235675%_
            (let ((_%rstx235677%_ (gx#core-expand1 _%stx235675%_)))
              (if (eq? _%stx235675%_ _%rstx235677%_)
                  _%stx235675%_
                  (_%lp235673%_ _%rstx235677%_)))))))
  (define gx#core-expand*__0
    (lambda (_%stx235682%_)
      (let ((_%stop?235684%_ false))
        (gx#core-expand*__% _%stx235682%_ _%stop?235684%_))))
  (define gx#core-expand*
    (lambda (_g237577_ #!optional (_g237578_ '#!missing-argument))
      (cond ((##eq? _g237578_ '#!missing-argument)
             (gx#core-expand*__0 _g237577_))
            (else (gx#core-expand*__% _g237577_ _g237578_)))))
  (define gx#core-expand1
    (lambda (_%stx235622%_)
      (letrec ((_%step235624%_
                (lambda (_%hd235661%_)
                  (let ((_%bind235663%_
                         (gx#resolve-identifier__0 _%hd235661%_)))
                    (if (##structure-instance-of?
                         _%bind235663%_
                         'gx#runtime-binding::t)
                        _%stx235622%_
                        (if (##structure-direct-instance-of?
                             _%bind235663%_
                             'gx#syntax-binding::t)
                            (gx#core-apply-expander__0
                             (##unchecked-structure-ref
                              _%bind235663%_
                              '5
                              '#f
                              '#f)
                             _%stx235622%_)
                            (if _%bind235663%_
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; no binding for head"
                                 _%stx235622%_)
                                _%stx235622%_)))))))
        (let* ((_%$%e235625235633%_ _%stx235622%_)
               (_%$%E235631235637%_ (lambda () _%stx235622%_))
               (_%$%E235627235643%_
                (lambda ()
                  (let ((_%hd235641%_ _%$%e235625235633%_))
                    (if (##fast-call gx#identifier? _%hd235641%_)
                        (_%step235624%_ _%hd235641%_)
                        (_%$%E235631235637%_)))))
               (_%$%E235626235657%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e235625235633%_)
                      (let ((_%$%e235628235647%_
                             (##fast-call gx#syntax-e _%$%e235625235633%_)))
                        (let ((_%$%hd235629235650%_
                               (##car _%$%e235628235647%_))
                              (_%$%tl235630235652%_
                               (##cdr _%$%e235628235647%_)))
                          (let ((_%hd235655%_ _%$%hd235629235650%_))
                            (if (##fast-call gx#identifier? _%hd235655%_)
                                (_%step235624%_ _%hd235655%_)
                                (_%$%E235627235643%_)))))
                      (_%$%E235627235643%_)))))
          (_%$%E235626235657%_)))))
  (define gx#core-expand-head
    (lambda (_%stx235588%_)
      (letrec ((_%stop?235590%_
                (lambda (_%stx235592%_)
                  (let* ((_%$%e235593235600%_ _%stx235592%_)
                         (_%$%E235595235604%_ (lambda () '#f))
                         (_%$%E235594235618%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e235593235600%_)
                                (let ((_%$%e235596235608%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e235593235600%_)))
                                  (let ((_%$%hd235597235611%_
                                         (##car _%$%e235596235608%_))
                                        (_%$%tl235598235613%_
                                         (##cdr _%$%e235596235608%_)))
                                    (let ((_%hd235616%_ _%$%hd235597235611%_))
                                      (gx#core-bound-identifier?__0
                                       _%hd235616%_))))
                                (_%$%E235595235604%_)))))
                    (_%$%E235594235618%_)))))
        (gx#core-expand*__% _%stx235588%_ _%stop?235590%_))))
  (define gx#core-expand-block__%
    (lambda (_%stx235394%_
             _%expand-special235395%_
             _%begin-form235396%_
             _%expand-e235397%_)
      (letrec ((_%expand-splice235399%_
                (lambda (_%hd235562%_
                         _%body235563%_
                         _%rest235564%_
                         _%r235565%_)
                  (if (##fast-call gx#stx-list? _%body235563%_)
                      (_%K235403%_
                       (##fast-call
                        gx#stx-foldr
                        cons
                        _%rest235564%_
                        _%body235563%_)
                       _%r235565%_)
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; splice body isn't a list"
                       _%stx235394%_
                       _%hd235562%_))))
               (_%expand-cond-expand235400%_
                (lambda (_%hd235558%_ _%rest235559%_ _%r235560%_)
                  (_%K235403%_
                   (cons (gx#core-expand-cond-expand% _%hd235558%_)
                         _%rest235559%_)
                   _%r235560%_)))
               (_%expand-include235401%_
                (lambda (_%hd235507%_ _%rest235508%_ _%r235509%_)
                  (let* ((_%$%e235510235520%_ _%hd235507%_)
                         (_%$%E235512235524%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e235510235520%_)))
                         (_%$%E235511235554%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e235510235520%_)
                                (let ((_%$%e235513235528%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e235510235520%_)))
                                  (let ((_%$%hd235514235531%_
                                         (##car _%$%e235513235528%_))
                                        (_%$%tl235515235533%_
                                         (##cdr _%$%e235513235528%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%tl235515235533%_)
                                        (let ((_%$%e235516235536%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%tl235515235533%_)))
                                          (let ((_%$%hd235517235539%_
                                                 (##car _%$%e235516235536%_))
                                                (_%$%tl235518235541%_
                                                 (##cdr _%$%e235516235536%_)))
                                            (let ((_%path235544%_
                                                   _%$%hd235517235539%_))
                                              (if (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl235518235541%_)
                                                  (if (##fast-call
                                                       gx#stx-string?
                                                       _%path235544%_)
                                                      (let* ((_%rpath235546%_
                                                              (gx#core-resolve-path__%
                                                               _%path235544%_
                                                               (##fast-call
                                                                gx#stx-source
                                                                _%hd235507%_)))
                                                             (_%block235548%_
                                                              (gx#core-expand-include%__%
                                                               _%hd235507%_
                                                               _%rpath235546%_))
                                                             (_%rbody235551%_
                                                              (##fast-call
                                                               call-with-parameters__1
                                                               (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#core-expand-block__%
                          _%block235548%_
                          _%expand-special235395%_
                          '#f
                          _%expand-e235397%_))
                       gx#current-expander-path
                       (cons _%rpath235546%_ (gx#current-expander-path)))))
                (_%K235403%_
                 _%rest235508%_
                 (append _%rbody235551%_ _%r235509%_)))
              (_%$%E235512235524%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E235512235524%_)))))
                                        (_%$%E235512235524%_))))
                                (_%$%E235512235524%_)))))
                    (_%$%E235511235554%_))))
               (_%expand-expression235402%_
                (lambda (_%hd235503%_ _%rest235504%_ _%r235505%_)
                  (_%K235403%_
                   _%rest235504%_
                   (cons (_%expand-e235397%_ _%hd235503%_) _%r235505%_))))
               (_%K235403%_
                (lambda (_%rest235433%_ _%r235434%_)
                  (let* ((_%$%e235435235442%_ _%rest235433%_)
                         (_%$%E235437235446%_
                          (lambda ()
                            (if _%begin-form235396%_
                                (gx#core-quote-syntax__1
                                 (gx#core-cons
                                  _%begin-form235396%_
                                  (reverse _%r235434%_))
                                 (##fast-call gx#stx-source _%stx235394%_))
                                _%r235434%_)))
                         (_%$%E235436235499%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e235435235442%_)
                                (let ((_%$%e235438235450%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e235435235442%_)))
                                  (let ((_%$%hd235439235453%_
                                         (##car _%$%e235438235450%_))
                                        (_%$%tl235440235455%_
                                         (##cdr _%$%e235438235450%_)))
                                    (let* ((_%hd235458%_ _%$%hd235439235453%_)
                                           (_%rest235460%_
                                            _%$%tl235440235455%_)
                                           (_%hd235462%_
                                            (gx#core-expand-head _%hd235458%_))
                                           (_%$%e235463235470%_ _%hd235462%_)
                                           (_%$%E235465235474%_
                                            (lambda ()
                                              (_%expand-expression235402%_
                                               _%hd235462%_
                                               _%rest235460%_
                                               _%r235434%_)))
                                           (_%$%E235464235495%_
                                            (lambda ()
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%e235463235470%_)
                                                  (let ((_%$%e235466235478%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%e235463235470%_)))
                                                    (let ((_%$%hd235467235481%_
                                                           (##car _%$%e235466235478%_))
                                                          (_%$%tl235468235483%_
                                                           (##cdr _%$%e235466235478%_)))
                                                      (let* ((_%form235486%_
                                                              _%$%hd235467235481%_)
                                                             (_%body235488%_
                                                              _%$%tl235468235483%_)
                                                             (_%bind235490%_
                                                              (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#identifier?
                           _%form235486%_)
                          (gx#resolve-identifier__0 _%form235486%_)
                          '#f)))
                (if (gx#special-form-binding? _%bind235490%_)
                    (let ((_%$e235492%_
                           (##unchecked-structure-ref
                            _%bind235490%_
                            '1
                            '#f
                            '#f)))
                      (if (eq? '%#begin _%$e235492%_)
                          (_%expand-splice235399%_
                           _%hd235462%_
                           _%body235488%_
                           _%rest235460%_
                           _%r235434%_)
                          (if (eq? '%#cond-expand _%$e235492%_)
                              (_%expand-cond-expand235400%_
                               _%hd235462%_
                               _%rest235460%_
                               _%r235434%_)
                              (if (eq? '%#include _%$e235492%_)
                                  (_%expand-include235401%_
                                   _%hd235462%_
                                   _%rest235460%_
                                   _%r235434%_)
                                  (_%expand-special235395%_
                                   _%hd235462%_
                                   _%K235403%_
                                   _%rest235460%_
                                   _%r235434%_)))))
                    (_%expand-expression235402%_
                     _%hd235462%_
                     _%rest235460%_
                     _%r235434%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E235465235474%_)))))
                                      (_%$%E235464235495%_))))
                                (_%$%E235437235446%_)))))
                    (_%$%E235436235499%_)))))
        (let* ((_%$%e235404235411%_ _%stx235394%_)
               (_%$%E235406235415%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e235404235411%_)))
               (_%$%E235405235429%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e235404235411%_)
                      (let ((_%$%e235407235419%_
                             (##fast-call gx#syntax-e _%$%e235404235411%_)))
                        (let ((_%$%hd235408235422%_
                               (##car _%$%e235407235419%_))
                              (_%$%tl235409235424%_
                               (##cdr _%$%e235407235419%_)))
                          (let ((_%body235427%_ _%$%tl235409235424%_))
                            (if (##fast-call gx#stx-list? _%body235427%_)
                                (_%K235403%_ _%body235427%_ '())
                                (_%$%E235406235415%_)))))
                      (_%$%E235406235415%_)))))
          (_%$%E235405235429%_)))))
  (define gx#core-expand-block__0
    (lambda (_%stx235570%_ _%expand-special235571%_)
      (let* ((_%begin-form235573%_ '%#begin)
             (_%expand-e235575%_ gx#core-expand-expression))
        (gx#core-expand-block__%
         _%stx235570%_
         _%expand-special235571%_
         _%begin-form235573%_
         _%expand-e235575%_))))
  (define gx#core-expand-block__1
    (lambda (_%stx235577%_ _%expand-special235578%_ _%begin-form235579%_)
      (let ((_%expand-e235581%_ gx#core-expand-expression))
        (gx#core-expand-block__%
         _%stx235577%_
         _%expand-special235578%_
         _%begin-form235579%_
         _%expand-e235581%_))))
  (define gx#core-expand-block
    (lambda (_g237579_
             _g237580_
             #!optional
             (_g237581_ '#!missing-argument)
             (_g237582_ '#!missing-argument))
      (cond ((##eq? _g237581_ '#!missing-argument)
             (gx#core-expand-block__0 _g237579_ _g237580_))
            ((##eq? _g237582_ '#!missing-argument)
             (gx#core-expand-block__1 _g237579_ _g237580_ _g237581_))
            (else
             (gx#core-expand-block__%
              _g237579_
              _g237580_
              _g237581_
              _g237582_)))))
  (define gx#core-expand-block*
    (lambda (_%stx235342%_ _%expand-special235343%_)
      (let* ((_%$%g235344235355%_
              (gx#core-expand-block__1
               _%stx235342%_
               _%expand-special235343%_
               '#f))
             (_%$%E235348235359%_
              (lambda ()
                (error '"No clause matching"
                       _%$%g235344235355%_
                       '([])
                       '([expr])
                       '(body))
                '#!void)))
        (let ((_%$%K235353235390%_
               (lambda ()
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; empty block"
                  _%stx235342%_)))
              (_%$%K235350235376%_ (lambda (_%expr235374%_) _%expr235374%_))
              (_%$%K235349235365%_
               (lambda (_%body235363%_)
                 (gx#core-quote-syntax__1
                  (gx#core-cons '%#begin (reverse _%body235363%_))
                  (##fast-call gx#stx-source _%stx235342%_)))))
          (let ((_%$%try-match235346235386%_
                 (lambda ()
                   (if (pair? _%$%g235344235355%_)
                       (let ((_%$%tl235352235381%_ (##cdr _%$%g235344235355%_))
                             (_%$%hd235351235379%_
                              (##car _%$%g235344235355%_)))
                         (if (null? _%$%tl235352235381%_)
                             (let ((_%expr235384%_ _%$%hd235351235379%_))
                               (_%$%K235350235376%_ _%expr235384%_))
                             (let ((_%body235368%_ _%$%g235344235355%_))
                               (_%$%K235349235365%_ _%body235368%_))))
                       (let ((_%body235368%_ _%$%g235344235355%_))
                         (_%$%K235349235365%_ _%body235368%_))))))
            (if (null? _%$%g235344235355%_)
                (_%$%K235353235390%_)
                (_%$%try-match235346235386%_)))))))
  (define gx#core-expand-cond-expand%
    (lambda (_%stx235168%_)
      (letrec ((_%satisfied?235170%_
                (lambda (_%condition235271%_)
                  (let* ((_%$%e235272235287%_ _%condition235271%_)
                         (_%$%E235282235291%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e235272235287%_)))
                         (_%$%E235275235310%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e235272235287%_)
                                (let ((_%$%e235283235295%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e235272235287%_)))
                                  (let ((_%$%hd235284235298%_
                                         (##car _%$%e235283235295%_))
                                        (_%$%tl235285235300%_
                                         (##cdr _%$%e235283235295%_)))
                                    (let* ((_%combinator235303%_
                                            _%$%hd235284235298%_)
                                           (_%body235305%_
                                            _%$%tl235285235300%_))
                                      (if (##fast-call
                                           gx#stx-list?
                                           _%body235305%_)
                                          (let ((_%$e235307%_
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%combinator235303%_)))
                                            (if (eq? 'not _%$e235307%_)
                                                (not (##fast-call
                                                      gx#stx-ormap
                                                      _%satisfied?235170%_
                                                      _%body235305%_))
                                                (if (eq? 'and _%$e235307%_)
                                                    (##fast-call
                                                     gx#stx-andmap
                                                     _%satisfied?235170%_
                                                     _%body235305%_)
                                                    (if (eq? 'or _%$e235307%_)
                                                        (##fast-call
                                                         gx#stx-ormap
                                                         _%satisfied?235170%_
                                                         _%body235305%_)
                                                        (if (eq? 'defined
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$e235307%_)
                    (##fast-call
                     gx#stx-andmap
                     gx#core-resolve-identifier
                     _%body235305%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; bad cond-expannd combinator"
                     _%stx235168%_
                     _%combinator235303%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (_%$%E235282235291%_)))))
                                (_%$%E235282235291%_))))
                         (_%$%E235274235332%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e235272235287%_)
                                (let ((_%$%e235276235314%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e235272235287%_)))
                                  (let ((_%$%hd235277235317%_
                                         (##car _%$%e235276235314%_))
                                        (_%$%tl235278235319%_
                                         (##cdr _%$%e235276235314%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd235277235317%_)
                                             (gx#core-identifier=?
                                              _%$%hd235277235317%_
                                              'unquote))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl235278235319%_)
                                            (let ((_%$%e235279235322%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl235278235319%_)))
                                              (let ((_%$%hd235280235325%_
                                                     (##car _%$%e235279235322%_))
                                                    (_%$%tl235281235327%_
                                                     (##cdr _%$%e235279235322%_)))
                                                (let ((_%expr235330%_
                                                       _%$%hd235280235325%_))
                                                  (if (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl235281235327%_)
                                                      (gx#eval-syntax+1__0
                                                       _%expr235330%_)
                                                      (_%$%E235275235310%_)))))
                                            (_%$%E235275235310%_))
                                        (_%$%E235275235310%_))))
                                (_%$%E235275235310%_))))
                         (_%$%E235273235338%_
                          (lambda ()
                            (let ((_%id235336%_ _%$%e235272235287%_))
                              (if (##fast-call gx#identifier? _%id235336%_)
                                  (gx#core-bound-identifier?__%
                                   _%id235336%_
                                   gx#feature-binding?)
                                  (_%$%E235274235332%_))))))
                    (_%$%E235273235338%_))))
               (_%loop235171%_
                (lambda (_%rest235201%_)
                  (let* ((_%$%e235202235210%_ _%rest235201%_)
                         (_%$%E235208235214%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e235202235210%_)))
                         (_%$%E235204235218%_
                          (lambda ()
                            (if (##fast-call gx#stx-null? _%$%e235202235210%_)
                                '()
                                (_%$%E235208235214%_))))
                         (_%$%E235203235267%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e235202235210%_)
                                (let ((_%$%e235205235222%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e235202235210%_)))
                                  (let ((_%$%hd235206235225%_
                                         (##car _%$%e235205235222%_))
                                        (_%$%tl235207235227%_
                                         (##cdr _%$%e235205235222%_)))
                                    (let* ((_%hd235230%_ _%$%hd235206235225%_)
                                           (_%rest235232%_
                                            _%$%tl235207235227%_)
                                           (_%$%e235233235240%_ _%hd235230%_)
                                           (_%$%E235235235244%_
                                            (lambda ()
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid syntax-case clause"
                                               _%$%e235233235240%_)))
                                           (_%$%E235234235263%_
                                            (lambda ()
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%e235233235240%_)
                                                  (let ((_%$%e235236235248%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%e235233235240%_)))
                                                    (let ((_%$%hd235237235251%_
                                                           (##car _%$%e235236235248%_))
                                                          (_%$%tl235238235253%_
                                                           (##cdr _%$%e235236235248%_)))
                                                      (let* ((_%condition235256%_
                                                              _%$%hd235237235251%_)
                                                             (_%body235258%_
                                                              _%$%tl235238235253%_))
                                                        (if (##fast-call
                                                             gx#stx-eq?
                                                             _%condition235256%_
                                                             'else)
                                                            (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%rest235232%_)
                        _%body235258%_
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; clauses after else"
                         _%stx235168%_
                         _%hd235230%_))
                    (if (_%satisfied?235170%_ _%condition235256%_)
                        _%body235258%_
                        (_%loop235171%_ _%rest235232%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E235235235244%_)))))
                                      (_%$%E235234235263%_))))
                                (_%$%E235204235218%_)))))
                    (_%$%E235203235267%_)))))
        (let* ((_%$%e235172235179%_ _%stx235168%_)
               (_%$%E235174235183%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e235172235179%_)))
               (_%$%E235173235197%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e235172235179%_)
                      (let ((_%$%e235175235187%_
                             (##fast-call gx#syntax-e _%$%e235172235179%_)))
                        (let ((_%$%hd235176235190%_
                               (##car _%$%e235175235187%_))
                              (_%$%tl235177235192%_
                               (##cdr _%$%e235175235187%_)))
                          (let ((_%clauses235195%_ _%$%tl235177235192%_))
                            (if (##fast-call gx#stx-list? _%clauses235195%_)
                                (gx#core-cons
                                 'begin
                                 (_%loop235171%_ _%clauses235195%_))
                                (_%$%E235174235183%_)))))
                      (_%$%E235174235183%_)))))
          (_%$%E235173235197%_)))))
  (define gx#core-expand-include%__%
    (lambda (_%stx235111%_ _%rpath235112%_)
      (let* ((_%$%e235113235123%_ _%stx235111%_)
             (_%$%E235115235127%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e235113235123%_)))
             (_%$%E235114235154%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e235113235123%_)
                    (let ((_%$%e235116235131%_
                           (##fast-call gx#syntax-e _%$%e235113235123%_)))
                      (let ((_%$%hd235117235134%_ (##car _%$%e235116235131%_))
                            (_%$%tl235118235136%_ (##cdr _%$%e235116235131%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl235118235136%_)
                            (let ((_%$%e235119235139%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl235118235136%_)))
                              (let ((_%$%hd235120235142%_
                                     (##car _%$%e235119235139%_))
                                    (_%$%tl235121235144%_
                                     (##cdr _%$%e235119235139%_)))
                                (let ((_%path235147%_ _%$%hd235120235142%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl235121235144%_)
                                      (if (##fast-call
                                           gx#stx-string?
                                           _%path235147%_)
                                          (let ((_%rpath235152%_
                                                 (let ((_%$e235149%_
                                                        _%rpath235112%_))
                                                   (if _%$e235149%_
                                                       _%$e235149%_
                                                       (gx#core-resolve-path__%
                                                        _%path235147%_
                                                        (##fast-call
                                                         gx#stx-source
                                                         _%stx235111%_))))))
                                            (if (member _%rpath235152%_
                                                        (gx#current-expander-path))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; cyclic expansion"
                                                 _%stx235111%_
                                                 (append (member _%rpath235152%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (reverse (gx#current-expander-path)))
                 (cons _%rpath235152%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (gx#syntax-local-rewrap
                                                 (##fast-call
                                                  gx#stx-wrap-source
                                                  (gx#core-cons
                                                   'begin
                                                   (##fast-call
                                                    read-syntax-from-file
                                                    _%rpath235152%_))
                                                  (##fast-call
                                                   gx#stx-source
                                                   _%stx235111%_)))))
                                          (_%$%E235115235127%_))
                                      (_%$%E235115235127%_)))))
                            (_%$%E235115235127%_))))
                    (_%$%E235115235127%_)))))
        (_%$%E235114235154%_))))
  (define gx#core-expand-include%__0
    (lambda (_%stx235161%_)
      (let ((_%rpath235163%_ '#f))
        (gx#core-expand-include%__% _%stx235161%_ _%rpath235163%_))))
  (define gx#core-expand-include%
    (lambda (_g237583_ #!optional (_g237584_ '#!missing-argument))
      (cond ((##eq? _g237584_ '#!missing-argument)
             (gx#core-expand-include%__0 _g237583_))
            (else (gx#core-expand-include%__% _g237583_ _g237584_)))))
  (define gx#core-apply-expander__%
    (lambda (_%K235077%_ _%stx235078%_ _%method235079%_)
      (if (procedure? _%K235077%_)
          (let ((_%$e235082%_ (##fast-call gx#stx-source _%stx235078%_)))
            (if _%$e235082%_
                (##fast-call
                 gx#stx-wrap-source
                 (_%K235077%_ _%stx235078%_)
                 _%$e235082%_)
                (_%K235077%_ _%stx235078%_)))
          (let ((_%$e235090%_
                 (##fast-call bound-method-ref _%K235077%_ _%method235079%_)))
            (if _%$e235090%_
                (gx#core-apply-expander__%
                 _%$e235090%_
                 _%stx235078%_
                 _%method235079%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; no expander method"
                 _%stx235078%_
                 _%method235079%_))))))
  (define gx#core-apply-expander__0
    (lambda (_%K235101%_ _%stx235102%_)
      (let ((_%method235104%_ 'apply-macro-expander))
        (gx#core-apply-expander__%
         _%K235101%_
         _%stx235102%_
         _%method235104%_))))
  (define gx#core-apply-expander
    (lambda (_g237585_ _g237586_ #!optional (_g237587_ '#!missing-argument))
      (cond ((##eq? _g237587_ '#!missing-argument)
             (gx#core-apply-expander__0 _g237585_ _g237586_))
            (else (gx#core-apply-expander__% _g237585_ _g237586_ _g237587_)))))
  (define gx#expander::apply-macro-expander
    (lambda (_%self235053%_ _%stx235054%_)
      (let ((_%self235064%_ _%self235053%_))
        (gx#raise-syntax-error
         '#f
         '"Bad syntax; no applicable expander"
         _%stx235054%_))))
  (##fast-call
   bind-method!__%
   gx#expander::t
   'apply-macro-expander
   gx#expander::apply-macro-expander
   '#f)
  (define gx#macro-expander::apply-macro-expander
    (lambda (_%self234887%_ _%stx234888%_)
      (let* ((_%self234898%_ _%self234887%_)
             (_%$%self234909234915%_ _%self234898%_)
             (_%$%E234911234918%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self234909234915%_
                       '((macro-expander K)))
                '#!void))
             (_%$%K234912234923%_
              (lambda (_%K234921%_)
                (gx#core-apply-expander__0 _%K234921%_ _%stx234888%_)))
             (_%$%e234913234926%_
              (##unchecked-structure-ref _%$%self234909234915%_ '1 '#f '#f))
             (_%K234929%_ _%$%e234913234926%_))
        (_%$%K234912234923%_ _%K234929%_))))
  (##fast-call
   bind-method!__%
   gx#macro-expander::t
   'apply-macro-expander
   gx#macro-expander::apply-macro-expander
   '#f)
  (define gx#core-expander::apply-macro-expander
    (lambda (_%self234721%_ _%stx234722%_)
      (let ((_%self234732%_ _%self234721%_))
        (if (##fast-call gx#sealed-syntax? _%stx234722%_)
            _%stx234722%_
            (let* ((_%$%self234743234749%_ _%self234732%_)
                   (_%$%E234745234752%_
                    (lambda ()
                      (error '"No clause matching"
                             _%$%self234743234749%_
                             '((core-expander K)))
                      '#!void))
                   (_%$%K234746234757%_
                    (lambda (_%K234755%_)
                      (gx#core-apply-expander__0 _%K234755%_ _%stx234722%_)))
                   (_%$%e234747234760%_
                    (##unchecked-structure-ref
                     _%$%self234743234749%_
                     '1
                     '#f
                     '#f))
                   (_%K234763%_ _%$%e234747234760%_))
              (_%$%K234746234757%_ _%K234763%_))))))
  (##fast-call
   bind-method!__%
   gx#core-expander::t
   'apply-macro-expander
   gx#core-expander::apply-macro-expander
   '#f)
  (define gx#top-special-form::apply-macro-expander__%
    (lambda (_%self234562%_ _%stx234563%_ _%top?234564%_)
      (let ((_%self234574%_ _%self234562%_))
        (if (and gx#__DEBUG-EXPANDER gx#__DEBUG-VERBOSE)
            (begin
              (displayln
               '"@expand "
               (##fast-call gx#syntax->datum _%stx234563%_))
              (force-output))
            '#!void)
        (if (_%top?234564%_ (gx#current-expander-context))
            (gx#core-expander::apply-macro-expander
             _%self234574%_
             _%stx234563%_)
            (gx#raise-syntax-error
             '#f
             '"Bad syntax; illegal context"
             _%stx234563%_)))))
  (define gx#top-special-form::apply-macro-expander__0
    (lambda (_%self234590%_ _%stx234591%_)
      (let ((_%top?234593%_ gx#top-context?))
        (gx#top-special-form::apply-macro-expander__%
         _%self234590%_
         _%stx234591%_
         _%top?234593%_))))
  (define gx#top-special-form::apply-macro-expander
    (lambda (_g237588_ _g237589_ #!optional (_g237590_ '#!missing-argument))
      (cond ((##eq? _g237590_ '#!missing-argument)
             (gx#top-special-form::apply-macro-expander__0
              _g237588_
              _g237589_))
            (else
             (gx#top-special-form::apply-macro-expander__%
              _g237588_
              _g237589_
              _g237590_)))))
  (##fast-call
   bind-method!__%
   gx#top-special-form::t
   'apply-macro-expander
   gx#top-special-form::apply-macro-expander
   '#f)
  (define gx#module-special-form::apply-macro-expander
    (lambda (_%self234416%_ _%stx234417%_)
      (let ((_%self234427%_ _%self234416%_))
        (gx#top-special-form::apply-macro-expander__%
         _%self234427%_
         _%stx234417%_
         gx#module-context?))))
  (##fast-call
   bind-method!__%
   gx#module-special-form::t
   'apply-macro-expander
   gx#module-special-form::apply-macro-expander
   '#f)
  (define gx#rename-macro-expander::apply-macro-expander
    (lambda (_%self234222%_ _%stx234223%_)
      (let* ((_%self234233%_ _%self234222%_)
             (_%$%self234244234250%_ _%self234233%_)
             (_%$%E234246234253%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self234244234250%_
                       '((rename-macro-expander id)))
                '#!void))
             (_%$%K234247234286%_
              (lambda (_%id234256%_)
                (let* ((_%$%e234257234264%_ _%stx234223%_)
                       (_%$%E234259234268%_
                        (lambda ()
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid syntax-case clause"
                           _%$%e234257234264%_)))
                       (_%$%E234258234282%_
                        (lambda ()
                          (if (##fast-call gx#stx-pair? _%$%e234257234264%_)
                              (let ((_%$%e234260234272%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%e234257234264%_)))
                                (let ((_%$%hd234261234275%_
                                       (##car _%$%e234260234272%_))
                                      (_%$%tl234262234277%_
                                       (##cdr _%$%e234260234272%_)))
                                  (let ((_%body234280%_ _%$%tl234262234277%_))
                                    (gx#core-cons
                                     _%id234256%_
                                     _%body234280%_))))
                              (_%$%E234259234268%_)))))
                  (_%$%E234258234282%_))))
             (_%$%e234248234289%_
              (##unchecked-structure-ref _%$%self234244234250%_ '1 '#f '#f))
             (_%id234292%_ _%$%e234248234289%_))
        (_%$%K234247234286%_ _%id234292%_))))
  (##fast-call
   bind-method!__%
   gx#rename-macro-expander::t
   'apply-macro-expander
   gx#rename-macro-expander::apply-macro-expander
   '#f)
  (define gx#core-apply-user-expander__%
    (lambda (_%self234049%_ _%stx234050%_ _%method234051%_)
      (if gx#__DEBUG-EXPANDER
          (begin
            (displayln
             '"@expand "
             (##fast-call gx#syntax->datum _%stx234050%_))
            (force-output))
          '#!void)
      (let* ((_%$%self234052234060%_ _%self234049%_)
             (_%$%E234054234063%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self234052234060%_
                       '((user-expander K ctx phi)))
                '#!void))
             (_%$%K234055234070%_
              (lambda (_%phi234066%_ _%ctx234067%_ _%K234068%_)
                (gx#core-apply-user-macro
                 _%K234068%_
                 _%stx234050%_
                 _%ctx234067%_
                 _%phi234066%_
                 _%method234051%_))))
        (if (##structure-instance-of?
             _%$%self234052234060%_
             'gx#user-expander::t)
            (let* ((_%$%e234056234073%_
                    (##unchecked-structure-ref
                     _%$%self234052234060%_
                     '1
                     '#f
                     '#f))
                   (_%K234076%_ _%$%e234056234073%_)
                   (_%$%e234057234078%_
                    (##unchecked-structure-ref
                     _%$%self234052234060%_
                     '2
                     '#f
                     '#f))
                   (_%ctx234081%_ _%$%e234057234078%_)
                   (_%$%e234058234083%_
                    (##unchecked-structure-ref
                     _%$%self234052234060%_
                     '3
                     '#f
                     '#f))
                   (_%phi234086%_ _%$%e234058234083%_))
              (_%$%K234055234070%_ _%phi234086%_ _%ctx234081%_ _%K234076%_))
            (_%$%E234054234063%_)))))
  (define gx#core-apply-user-expander__0
    (lambda (_%self234091%_ _%stx234092%_)
      (let ((_%method234094%_ 'apply-macro-expander))
        (gx#core-apply-user-expander__%
         _%self234091%_
         _%stx234092%_
         _%method234094%_))))
  (define gx#core-apply-user-expander
    (lambda (_g237591_ _g237592_ #!optional (_g237593_ '#!missing-argument))
      (cond ((##eq? _g237593_ '#!missing-argument)
             (gx#core-apply-user-expander__0 _g237591_ _g237592_))
            (else
             (gx#core-apply-user-expander__% _g237591_ _g237592_ _g237593_)))))
  (define gx#core-apply-user-macro
    (lambda (_%K234037%_
             _%stx234038%_
             _%ctx234039%_
             _%phi234040%_
             _%method234041%_)
      (let ((_%mark234043%_
             (##structure
              gx#expander-mark::t
              '#f
              _%ctx234039%_
              _%phi234040%_
              _%stx234038%_)))
        (##fast-call
         call-with-parameters__1
         (lambda ()
           (##fast-call
            gx#stx-apply-mark
            (gx#core-apply-expander__%
             _%K234037%_
             (##fast-call gx#stx-apply-mark _%stx234038%_ _%mark234043%_)
             _%method234041%_)
            _%mark234043%_))
         gx#current-expander-marks
         (cons _%mark234043%_ (gx#current-expander-marks))))))
  (define gx#user-expander::apply-macro-expander gx#core-apply-user-expander)
  (##fast-call
   bind-method!__%
   gx#user-expander::t
   'apply-macro-expander
   gx#user-expander::apply-macro-expander
   '#f)
  (define gx#user-expander::apply-type-expander
    (lambda (_%self233891%_ _%stx233892%_)
      (let ((_%self233902%_ _%self233891%_))
        (if (procedure? (##unchecked-structure-ref _%self233902%_ '1 '#f '#f))
            (gx#raise-syntax-error
             '#f
             '"Expected a type macro in type position"
             _%stx233892%_)
            '#!void)
        (gx#core-apply-user-expander__%
         _%self233902%_
         _%stx233892%_
         'apply-type-expander))))
  (##fast-call
   bind-method!__%
   gx#user-expander::t
   'apply-type-expander
   gx#user-expander::apply-type-expander
   '#f)
  (define gx#core-terminal-binding
    (lambda (_%qid233763%_ _%phi233764%_)
      (let ((_%slot233766%_
             (##unchecked-structure-ref _%qid233763%_ '5 '#f '#f)))
        (if (pair? _%slot233766%_)
            (if (fx= _%phi233764%_ (##car _%slot233766%_))
                (##cdr _%slot233766%_)
                '#f)
            (if (fxzero? _%phi233764%_) _%slot233766%_ '#f)))))
  (define gx#resolve-identifier__%
    (lambda (_%stx233726%_ _%phi233727%_ _%ctx233728%_)
      (let ((_%$e233735%_
             (let ((_%$%qid233729233731%_
                    (##fast-call gx#sealed-syntax-unwrap _%stx233726%_)))
               (if _%$%qid233729233731%_
                   (let ((_%qid233733%_ _%$%qid233729233731%_))
                     (gx#core-terminal-binding _%qid233733%_ _%phi233727%_))
                   '#f))))
        (if _%$e233735%_
            _%$e233735%_
            (let _%lp233738%_ ((_%bind233740%_
                                (gx#core-resolve-identifier__%
                                 _%stx233726%_
                                 _%phi233727%_
                                 _%ctx233728%_)))
              (if (##structure-direct-instance-of?
                   _%bind233740%_
                   'gx#import-binding::t)
                  (_%lp233738%_
                   (##unchecked-structure-ref _%bind233740%_ '5 '#f '#f))
                  (if (##structure-direct-instance-of?
                       _%bind233740%_
                       'gx#alias-binding::t)
                      (_%lp233738%_
                       (gx#core-resolve-identifier__%
                        (##unchecked-structure-ref _%bind233740%_ '5 '#f '#f)
                        _%phi233727%_
                        _%ctx233728%_))
                      _%bind233740%_)))))))
  (define gx#resolve-identifier__0
    (lambda (_%stx233748%_)
      (let* ((_%phi233750%_ (gx#current-expander-phi))
             (_%ctx233752%_ (gx#current-expander-context)))
        (gx#resolve-identifier__% _%stx233748%_ _%phi233750%_ _%ctx233752%_))))
  (define gx#resolve-identifier__1
    (lambda (_%stx233754%_ _%phi233755%_)
      (let ((_%ctx233757%_ (gx#current-expander-context)))
        (gx#resolve-identifier__% _%stx233754%_ _%phi233755%_ _%ctx233757%_))))
  (define gx#resolve-identifier
    (lambda (_g237594_
             #!optional
             (_g237595_ '#!missing-argument)
             (_g237596_ '#!missing-argument))
      (cond ((##eq? _g237595_ '#!missing-argument)
             (gx#resolve-identifier__0 _g237594_))
            ((##eq? _g237596_ '#!missing-argument)
             (gx#resolve-identifier__1 _g237594_ _g237595_))
            (else (gx#resolve-identifier__% _g237594_ _g237595_ _g237596_)))))
  (define gx#bind-identifier!__%
    (lambda (_%stx233681%_
             _%val233682%_
             _%rebind?233683%_
             _%phi233684%_
             _%ctx233685%_)
      (let ((_%rebind?233690%_
             (if _%rebind?233683%_
                 (if (procedure? _%rebind?233683%_) _%rebind?233683%_ true)
                 gx#core-context-rebind?)))
        (gx#core-bind!__%
         (gx#core-identifier-key _%stx233681%_)
         _%val233682%_
         _%rebind?233690%_
         _%phi233684%_
         _%ctx233685%_))))
  (define gx#bind-identifier!__0
    (lambda (_%stx233695%_ _%val233696%_)
      (let* ((_%rebind?233698%_ '#f)
             (_%phi233700%_ (gx#current-expander-phi))
             (_%ctx233702%_ (gx#current-expander-context)))
        (gx#bind-identifier!__%
         _%stx233695%_
         _%val233696%_
         _%rebind?233698%_
         _%phi233700%_
         _%ctx233702%_))))
  (define gx#bind-identifier!__1
    (lambda (_%stx233704%_ _%val233705%_ _%rebind?233706%_)
      (let* ((_%phi233708%_ (gx#current-expander-phi))
             (_%ctx233710%_ (gx#current-expander-context)))
        (gx#bind-identifier!__%
         _%stx233704%_
         _%val233705%_
         _%rebind?233706%_
         _%phi233708%_
         _%ctx233710%_))))
  (define gx#bind-identifier!__2
    (lambda (_%stx233712%_ _%val233713%_ _%rebind?233714%_ _%phi233715%_)
      (let ((_%ctx233717%_ (gx#current-expander-context)))
        (gx#bind-identifier!__%
         _%stx233712%_
         _%val233713%_
         _%rebind?233714%_
         _%phi233715%_
         _%ctx233717%_))))
  (define gx#bind-identifier!
    (lambda (_g237597_
             _g237598_
             #!optional
             (_g237599_ '#!missing-argument)
             (_g237600_ '#!missing-argument)
             (_g237601_ '#!missing-argument))
      (cond ((##eq? _g237599_ '#!missing-argument)
             (gx#bind-identifier!__0 _g237597_ _g237598_))
            ((##eq? _g237600_ '#!missing-argument)
             (gx#bind-identifier!__1 _g237597_ _g237598_ _g237599_))
            ((##eq? _g237601_ '#!missing-argument)
             (gx#bind-identifier!__2 _g237597_ _g237598_ _g237599_ _g237600_))
            (else
             (gx#bind-identifier!__%
              _g237597_
              _g237598_
              _g237599_
              _g237600_
              _g237601_)))))
  (define gx#core-resolve-identifier__%
    (lambda (_%stx233647%_ _%phi233648%_ _%ctx233649%_)
      (let _%lp233651%_ ((_%e233653%_ _%stx233647%_)
                         (_%marks233654%_ (gx#current-expander-marks)))
        (if (symbol? _%e233653%_)
            (gx#core-resolve-binding
             _%e233653%_
             _%phi233648%_
             _%phi233648%_
             _%ctx233649%_
             (reverse _%marks233654%_))
            (if (##fast-call gx#identifier-quote? _%e233653%_)
                (gx#core-resolve-binding
                 (##unchecked-structure-ref _%e233653%_ '1 '#f '#f)
                 _%phi233648%_
                 '0
                 (##unchecked-structure-ref _%e233653%_ '3 '#f '#f)
                 (##unchecked-structure-ref _%e233653%_ '4 '#f '#f))
                (if (##structure-direct-instance-of?
                     _%e233653%_
                     'gx#identifier-wrap::t)
                    (gx#core-resolve-binding
                     (##unchecked-structure-ref _%e233653%_ '1 '#f '#f)
                     _%phi233648%_
                     _%phi233648%_
                     _%ctx233649%_
                     (##fast-call
                      foldl__0
                      gx#apply-mark
                      (##unchecked-structure-ref _%e233653%_ '3 '#f '#f)
                      _%marks233654%_))
                    (if (##structure-direct-instance-of?
                         _%e233653%_
                         'gx#syntax-wrap::t)
                        (_%lp233651%_
                         (##unchecked-structure-ref _%e233653%_ '1 '#f '#f)
                         (##fast-call
                          gx#apply-mark
                          (##unchecked-structure-ref _%e233653%_ '3 '#f '#f)
                          _%marks233654%_))
                        (if (##structure-instance-of? _%e233653%_ 'AST::t)
                            (_%lp233651%_
                             (##unchecked-structure-ref _%e233653%_ '1 '#f '#f)
                             _%marks233654%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad identifier"
                             _%stx233647%_)))))))))
  (define gx#core-resolve-identifier__0
    (lambda (_%stx233665%_)
      (let* ((_%phi233667%_ (gx#current-expander-phi))
             (_%ctx233669%_ (gx#current-expander-context)))
        (gx#core-resolve-identifier__%
         _%stx233665%_
         _%phi233667%_
         _%ctx233669%_))))
  (define gx#core-resolve-identifier__1
    (lambda (_%stx233671%_ _%phi233672%_)
      (let ((_%ctx233674%_ (gx#current-expander-context)))
        (gx#core-resolve-identifier__%
         _%stx233671%_
         _%phi233672%_
         _%ctx233674%_))))
  (define gx#core-resolve-identifier
    (lambda (_g237602_
             #!optional
             (_g237603_ '#!missing-argument)
             (_g237604_ '#!missing-argument))
      (cond ((##eq? _g237603_ '#!missing-argument)
             (gx#core-resolve-identifier__0 _g237602_))
            ((##eq? _g237604_ '#!missing-argument)
             (gx#core-resolve-identifier__1 _g237602_ _g237603_))
            (else
             (gx#core-resolve-identifier__% _g237602_ _g237603_ _g237604_)))))
  (define gx#core-resolve-binding
    (lambda (_%id233558%_
             _%phi233559%_
             _%src-phi233560%_
             _%ctx233561%_
             _%marks233562%_)
      (letrec ((_%resolve233564%_
                (lambda (_%ctx233631%_ _%src-phi233632%_ _%key233633%_)
                  (let _%lp233635%_ ((_%ctx233637%_
                                      (gx#core-context-shift
                                       _%ctx233631%_
                                       _%phi233559%_))
                                     (_%dphi233638%_
                                      (fx- _%phi233559%_ _%src-phi233632%_)))
                    (let ((_%$e233640%_
                           (gx#core-context-resolve
                            _%ctx233637%_
                            _%key233633%_)))
                      (if _%$e233640%_
                          _%$e233640%_
                          (if (##fxzero? _%dphi233638%_)
                              '#f
                              (if (##fxpositive? _%dphi233638%_)
                                  (_%lp233635%_
                                   (gx#core-context-shift _%ctx233637%_ '-1)
                                   (fx- _%dphi233638%_ '1))
                                  (_%lp233635%_
                                   (gx#core-context-shift _%ctx233637%_ '1)
                                   (fx+ _%dphi233638%_ '1))))))))))
        (let _%lp233566%_ ((_%ctx233568%_ _%ctx233561%_)
                           (_%src-phi233569%_ _%src-phi233560%_)
                           (_%rest233570%_ _%marks233562%_))
          (let* ((_%$%rest233571233579%_ _%rest233570%_)
                 (_%$%else233573233587%_
                  (lambda ()
                    (_%resolve233564%_
                     _%ctx233568%_
                     _%src-phi233569%_
                     _%id233558%_)))
                 (_%$%K233575233619%_
                  (lambda (_%rest233590%_ _%hd233591%_)
                    (let* ((_%$%hd233592233598%_ _%hd233591%_)
                           (_%$%E233594233601%_
                            (lambda ()
                              (error '"No clause matching"
                                     _%$%hd233592233598%_
                                     '((expander-mark subst)))
                              '#!void))
                           (_%$%K233595233611%_
                            (lambda (_%subst233604%_)
                              (let ((_%$e233608%_
                                     (let ((_%key233606%_
                                            (if _%subst233604%_
                                                (##fast-call
                                                 hash-get
                                                 _%subst233604%_
                                                 _%id233558%_)
                                                '#f)))
                                       (if _%key233606%_
                                           (_%resolve233564%_
                                            _%ctx233568%_
                                            _%src-phi233569%_
                                            _%key233606%_)
                                           '#f))))
                                (if _%$e233608%_
                                    _%$e233608%_
                                    (_%lp233566%_
                                     (##unchecked-structure-ref
                                      _%hd233591%_
                                      '2
                                      '#f
                                      '#f)
                                     (##unchecked-structure-ref
                                      _%hd233591%_
                                      '3
                                      '#f
                                      '#f)
                                     _%rest233590%_))))))
                      (if (##structure-instance-of?
                           _%$%hd233592233598%_
                           'gx#expander-mark::t)
                          (let* ((_%$%e233596233614%_
                                  (##unchecked-structure-ref
                                   _%$%hd233592233598%_
                                   '1
                                   '#f
                                   '#f))
                                 (_%subst233617%_ _%$%e233596233614%_))
                            (_%$%K233595233611%_ _%subst233617%_))
                          (_%$%E233594233601%_))))))
            (if (pair? _%$%rest233571233579%_)
                (let ((_%$%hd233576233622%_ (##car _%$%rest233571233579%_))
                      (_%$%tl233577233624%_ (##cdr _%$%rest233571233579%_)))
                  (let* ((_%hd233627%_ _%$%hd233576233622%_)
                         (_%rest233629%_ _%$%tl233577233624%_))
                    (_%$%K233575233619%_ _%rest233629%_ _%hd233627%_)))
                (_%$%else233573233587%_)))))))
  (define gx#core-bind!__%
    (lambda (_%key233429%_
             _%val233430%_
             _%rebind?233431%_
             _%phi233432%_
             _%ctx233433%_)
      (letrec ((_%update-binding233435%_
                (lambda (_%xval233507%_)
                  (if (or (_%rebind?233431%_
                           _%ctx233433%_
                           _%xval233507%_
                           _%val233430%_)
                          (and (##structure-direct-instance-of?
                                _%xval233507%_
                                'gx#import-binding::t)
                               (or (##unchecked-structure-ref
                                    _%xval233507%_
                                    '7
                                    '#f
                                    '#f)
                                   (and (##structure-instance-of?
                                         _%val233430%_
                                         'gx#binding::t)
                                        (not (##structure-direct-instance-of?
                                              _%val233430%_
                                              'gx#import-binding::t)))))
                          (and (##structure-instance-of?
                                _%xval233507%_
                                'gx#extern-binding::t)
                               (##structure-instance-of?
                                _%val233430%_
                                'gx#runtime-binding::t)
                               (eq? (##unchecked-structure-ref
                                     _%val233430%_
                                     '1
                                     '#f
                                     '#f)
                                    (##unchecked-structure-ref
                                     _%xval233507%_
                                     '1
                                     '#f
                                     '#f))))
                      _%val233430%_
                      (if (and (##structure-direct-instance-of?
                                _%val233430%_
                                'gx#import-binding::t)
                               (or (##unchecked-structure-ref
                                    _%val233430%_
                                    '7
                                    '#f
                                    '#f)
                                   (and (##structure-instance-of?
                                         _%xval233507%_
                                         'gx#binding::t)
                                        (eq? (##unchecked-structure-ref
                                              _%val233430%_
                                              '1
                                              '#f
                                              '#f)
                                             (##unchecked-structure-ref
                                              _%xval233507%_
                                              '1
                                              '#f
                                              '#f)))))
                          _%xval233507%_
                          (if (and (##structure-direct-instance-of?
                                    _%val233430%_
                                    'gx#import-binding::t)
                                   (##structure-instance-of?
                                    _%xval233507%_
                                    'gx#binding::t))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad binding; import conflict"
                               _%key233429%_
                               (cons (##unchecked-structure-ref
                                      _%val233430%_
                                      '1
                                      '#f
                                      '#f)
                                     (cons (##structure-ref
                                            (##unchecked-structure-ref
                                             _%val233430%_
                                             '6
                                             '#f
                                             '#f)
                                            '1
                                            gx#expander-context::t
                                            '#f)
                                           '()))
                               (cons (##unchecked-structure-ref
                                      _%xval233507%_
                                      '1
                                      '#f
                                      '#f)
                                     (cons (if (##structure-direct-instance-of?
                                                _%xval233507%_
                                                'gx#import-binding::t)
                                               (##structure-ref
                                                (##unchecked-structure-ref
                                                 _%xval233507%_
                                                 '6
                                                 '#f
                                                 '#f)
                                                '1
                                                gx#expander-context::t
                                                '#f)
                                               _%xval233507%_)
                                           '())))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad binding; rebind conflict"
                               _%key233429%_
                               _%val233430%_
                               _%xval233507%_))))))
               (_%gensubst233436%_
                (lambda (_%subst233502%_ _%id233503%_)
                  (let ((_%eid233505%_
                         (gensym (if (uninterned-symbol? _%id233503%_)
                                     '%
                                     _%id233503%_))))
                    (##fast-call
                     hash-put!
                     _%subst233502%_
                     _%id233503%_
                     _%eid233505%_)
                    _%eid233505%_)))
               (_%subst!233437%_
                (lambda (_%key233439%_)
                  (let* ((_%$%key233440233448%_ _%key233439%_)
                         (_%$%else233442233456%_ (lambda () _%key233439%_))
                         (_%$%K233444233490%_
                          (lambda (_%mark233459%_ _%id233460%_)
                            (let* ((_%$%mark233461233467%_ _%mark233459%_)
                                   (_%$%E233463233470%_
                                    (lambda ()
                                      (error '"No clause matching"
                                             _%$%mark233461233467%_
                                             '((expander-mark subst)))
                                      '#!void))
                                   (_%$%K233464233482%_
                                    (lambda (_%subst233473%_)
                                      (if _%subst233473%_
                                          (let ((_%$e233478%_
                                                 (##fast-call
                                                  hash-get
                                                  _%subst233473%_
                                                  _%id233460%_)))
                                            (if _%$e233478%_
                                                _%$e233478%_
                                                (_%gensubst233436%_
                                                 _%subst233473%_
                                                 _%id233460%_)))
                                          (let ((_%subst233476%_
                                                 (make-hash-table-eq)))
                                            (##unchecked-structure-set!
                                             _%mark233459%_
                                             _%subst233476%_
                                             '1
                                             '#f
                                             '#f)
                                            (_%gensubst233436%_
                                             _%subst233476%_
                                             _%id233460%_))))))
                              (if (##structure-instance-of?
                                   _%$%mark233461233467%_
                                   'gx#expander-mark::t)
                                  (let* ((_%$%e233465233485%_
                                          (##unchecked-structure-ref
                                           _%$%mark233461233467%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%subst233488%_ _%$%e233465233485%_))
                                    (_%$%K233464233482%_ _%subst233488%_))
                                  (_%$%E233463233470%_))))))
                    (if (pair? _%$%key233440233448%_)
                        (let ((_%$%hd233445233493%_
                               (##car _%$%key233440233448%_))
                              (_%$%tl233446233495%_
                               (##cdr _%$%key233440233448%_)))
                          (let* ((_%id233498%_ _%$%hd233445233493%_)
                                 (_%mark233500%_ _%$%tl233446233495%_))
                            (_%$%K233444233490%_ _%mark233500%_ _%id233498%_)))
                        (_%$%else233442233456%_))))))
        (if (and gx#__DEBUG-EXPANDER gx#__DEBUG-VERBOSE)
            (begin (displayln '"@bind " _%key233429%_) (force-output))
            '#!void)
        (gx#core-context-bind!
         (gx#core-context-shift _%ctx233433%_ _%phi233432%_)
         (_%subst!233437%_ _%key233429%_)
         _%val233430%_
         _%update-binding233435%_))))
  (define gx#core-bind!__0
    (lambda (_%key233528%_ _%val233529%_)
      (let* ((_%rebind?233531%_ false)
             (_%phi233533%_ (gx#current-expander-phi))
             (_%ctx233535%_ (gx#current-expander-context)))
        (gx#core-bind!__%
         _%key233528%_
         _%val233529%_
         _%rebind?233531%_
         _%phi233533%_
         _%ctx233535%_))))
  (define gx#core-bind!__1
    (lambda (_%key233537%_ _%val233538%_ _%rebind?233539%_)
      (let* ((_%phi233541%_ (gx#current-expander-phi))
             (_%ctx233543%_ (gx#current-expander-context)))
        (gx#core-bind!__%
         _%key233537%_
         _%val233538%_
         _%rebind?233539%_
         _%phi233541%_
         _%ctx233543%_))))
  (define gx#core-bind!__2
    (lambda (_%key233545%_ _%val233546%_ _%rebind?233547%_ _%phi233548%_)
      (let ((_%ctx233550%_ (gx#current-expander-context)))
        (gx#core-bind!__%
         _%key233545%_
         _%val233546%_
         _%rebind?233547%_
         _%phi233548%_
         _%ctx233550%_))))
  (define gx#core-bind!
    (lambda (_g237605_
             _g237606_
             #!optional
             (_g237607_ '#!missing-argument)
             (_g237608_ '#!missing-argument)
             (_g237609_ '#!missing-argument))
      (cond ((##eq? _g237607_ '#!missing-argument)
             (gx#core-bind!__0 _g237605_ _g237606_))
            ((##eq? _g237608_ '#!missing-argument)
             (gx#core-bind!__1 _g237605_ _g237606_ _g237607_))
            ((##eq? _g237609_ '#!missing-argument)
             (gx#core-bind!__2 _g237605_ _g237606_ _g237607_ _g237608_))
            (else
             (gx#core-bind!__%
              _g237605_
              _g237606_
              _g237607_
              _g237608_
              _g237609_)))))
  (define gx#core-identifier-key
    (lambda (_%stx233360%_)
      (if (symbol? _%stx233360%_)
          (let* ((_%$%g233362233370%_ (gx#current-expander-marks))
                 (_%$%else233364233378%_ (lambda () _%stx233360%_))
                 (_%$%K233366233383%_
                  (lambda (_%hd233381%_) (cons _%stx233360%_ _%hd233381%_))))
            (if (pair? _%$%g233362233370%_)
                (let* ((_%$%hd233367233386%_ (##car _%$%g233362233370%_))
                       (_%hd233389%_ _%$%hd233367233386%_))
                  (_%$%K233366233383%_ _%hd233389%_))
                (_%$%else233364233378%_)))
          (if (##fast-call gx#identifier? _%stx233360%_)
              (let* ((_%id233392%_ (gx#syntax-local-unwrap _%stx233360%_))
                     (_%eid233394%_ (##fast-call gx#stx-e _%id233392%_))
                     (_%marks233396%_
                      (##fast-call gx#stx-identifier-marks* _%id233392%_))
                     (_%$%marks233398233406%_ _%marks233396%_)
                     (_%$%else233400233414%_ (lambda () _%eid233394%_))
                     (_%$%K233402233419%_
                      (lambda (_%hd233417%_)
                        (cons _%eid233394%_ _%hd233417%_))))
                (if (pair? _%$%marks233398233406%_)
                    (let* ((_%$%hd233403233422%_
                            (##car _%$%marks233398233406%_))
                           (_%hd233425%_ _%$%hd233403233422%_))
                      (_%$%K233402233419%_ _%hd233425%_))
                    (_%$%else233400233414%_)))
              (gx#raise-syntax-error '#f '"Bad identifier" _%stx233360%_)))))
  (define gx#&phi-context? gx#phi-context?)
  (define gx#core-context-shift
    (lambda (_%ctx233295%_ _%phi233296%_)
      (letrec ((_%make-phi233298%_
                (lambda (_%ctx233354%_ _%super233355%_)
                  (let ((_%id233357%_ (##gensym 'phi))
                        (_%table233358%_
                         (##unchecked-structure-ref _%ctx233354%_ '2 '#f '#f)))
                    (let ((__obj237564
                           (##structure
                            gx#phi-context::t
                            '#f
                            '#f
                            '#f
                            '#f
                            '#f)))
                      (gx#phi-context:::init!__%
                       __obj237564
                       _%id233357%_
                       _%super233355%_
                       (if (##structure-direct-instance-of?
                            _%table233358%_
                            'gx#local-table-view::t)
                           (##fast-call
                            gx#make-local-view__%
                            _%id233357%_
                            (##unchecked-structure-ref
                             _%super233355%_
                             '2
                             '#f
                             '#f)
                            _%super233355%_
                            _%table233358%_)
                           '#f))
                      __obj237564))))
               (_%make-phi/up233299%_
                (lambda (_%ctx233349%_ _%super233350%_)
                  (let ((_%ctx+1233352%_
                         (_%make-phi233298%_ _%ctx233349%_ _%super233350%_)))
                    (##unchecked-structure-set!
                     _%ctx233349%_
                     _%ctx+1233352%_
                     '4
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%ctx+1233352%_
                     _%ctx233349%_
                     '5
                     '#f
                     '#f)
                    _%ctx+1233352%_)))
               (_%make-phi/down233300%_
                (lambda (_%ctx233344%_ _%super233345%_)
                  (let ((_%ctx-1233347%_
                         (_%make-phi233298%_ _%ctx233344%_ _%super233345%_)))
                    (##unchecked-structure-set!
                     _%ctx-1233347%_
                     _%ctx233344%_
                     '4
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%ctx233344%_
                     _%ctx-1233347%_
                     '5
                     '#f
                     '#f)
                    _%ctx-1233347%_)))
               (_%shift233301%_
                (lambda (_%ctx233327%_
                         _%delta233328%_
                         _%make-delta-context233329%_
                         _%phi233330%_
                         _%K233331%_)
                  (let ((_%$e233333%_
                         (##unchecked-structure-ref _%ctx233327%_ '3 '#f '#f)))
                    (if _%$e233333%_
                        (let* ((_%super233336%_ _%$e233333%_)
                               (_%super233338%_
                                (_%K233331%_ _%super233336%_ _%delta233328%_))
                               (_%ctx+d233340%_
                                (_%make-delta-context233329%_
                                 _%ctx233327%_
                                 _%super233338%_)))
                          (_%K233331%_
                           _%ctx+d233340%_
                           (fx- _%phi233330%_ _%delta233328%_)))
                        (error '"Bad context" _%ctx233327%_))))))
        (let _%K233303%_ ((_%ctx233305%_ _%ctx233295%_)
                          (_%phi233306%_ _%phi233296%_))
          (if (fxzero? _%phi233306%_)
              _%ctx233305%_
              (if (##structure-instance-of? _%ctx233305%_ 'gx#phi-context::t)
                  (if (fxpositive? _%phi233306%_)
                      (let ((_%$e233310%_
                             (##unchecked-structure-ref
                              _%ctx233305%_
                              '4
                              '#f
                              '#f)))
                        (if _%$e233310%_
                            (_%K233303%_ _%$e233310%_ (fx- _%phi233306%_ '1))
                            (_%shift233301%_
                             _%ctx233305%_
                             '1
                             _%make-phi/up233299%_
                             _%phi233306%_
                             _%K233303%_)))
                      (let ((_%$e233318%_
                             (##unchecked-structure-ref
                              _%ctx233305%_
                              '5
                              '#f
                              '#f)))
                        (if _%$e233318%_
                            (_%K233303%_ _%$e233318%_ (fx+ _%phi233306%_ '1))
                            (_%shift233301%_
                             _%ctx233305%_
                             '-1
                             _%make-phi/down233300%_
                             _%phi233306%_
                             _%K233303%_))))
                  _%ctx233305%_))))))
  (define gx#core-context-get
    (lambda (_%ctx233290%_ _%key233291%_)
      (let ((_%table233293%_
             (##unchecked-structure-ref _%ctx233290%_ '2 '#f '#f)))
        (if (##structure-direct-instance-of?
             _%table233293%_
             'gx#local-table-view::t)
            (##fast-call gx#local-table-ref _%table233293%_ _%key233291%_ '#f)
            (##fast-call
             symbolic-table-ref
             _%table233293%_
             _%key233291%_
             '#f)))))
  (define gx#core-context-put!
    (lambda (_%ctx233284%_ _%key233285%_ _%val233286%_)
      (let ((_%table233288%_
             (##unchecked-structure-ref _%ctx233284%_ '2 '#f '#f)))
        (if (##structure-direct-instance-of?
             _%table233288%_
             'gx#local-table-view::t)
            (##fast-call
             gx#local-table-set!
             _%table233288%_
             _%key233285%_
             _%val233286%_)
            (##fast-call
             symbolic-table-set!
             _%table233288%_
             _%key233285%_
             _%val233286%_)))
      _%val233286%_))
  (define gx#core-context-resolve
    (lambda (_%ctx233257%_ _%key233258%_)
      (let _%walk233260%_ ((_%ctx233262%_ _%ctx233257%_))
        (let ((_%table233264%_
               (##unchecked-structure-ref _%ctx233262%_ '2 '#f '#f)))
          (if (##structure-direct-instance-of?
               _%table233264%_
               'gx#local-table-view::t)
              (let ((_%index233266%_
                     (##unchecked-structure-ref _%table233264%_ '1 '#f '#f))
                    (_%boundary233267%_
                     (##unchecked-structure-ref _%table233264%_ '3 '#f '#f)))
                (let ((_%$e233278%_
                       (if (##fast-call
                            gx#local-name-present?
                            _%index233266%_
                            _%key233258%_)
                           (let _%local233269%_ ((_%ctx233271%_ _%ctx233262%_))
                             (let ((_%$e233273%_
                                    (##fast-call
                                     gx#probe-local-binding
                                     _%index233266%_
                                     (##unchecked-structure-ref
                                      _%ctx233271%_
                                      '1
                                      '#f
                                      '#f)
                                     _%key233258%_
                                     '#f)))
                               (if _%$e233273%_
                                   _%$e233273%_
                                   (let ((_%parent233276%_
                                          (##unchecked-structure-ref
                                           _%ctx233271%_
                                           '3
                                           '#f
                                           '#f)))
                                     (if (eq? _%parent233276%_
                                              _%boundary233267%_)
                                         '#f
                                         (_%local233269%_
                                          _%parent233276%_))))))
                           '#f)))
                  (if _%$e233278%_
                      _%$e233278%_
                      (_%walk233260%_ _%boundary233267%_))))
              (let ((_%$e233281%_
                     (##fast-call
                      symbolic-table-ref
                      _%table233264%_
                      _%key233258%_
                      '#f)))
                (if _%$e233281%_
                    _%$e233281%_
                    (if (##structure-instance-of?
                         _%ctx233262%_
                         'gx#phi-context::t)
                        (if (##unchecked-structure-ref
                             _%ctx233262%_
                             '3
                             '#f
                             '#f)
                            (_%walk233260%_
                             (##unchecked-structure-ref
                              _%ctx233262%_
                              '3
                              '#f
                              '#f))
                            '#f)
                        '#f))))))))
  (define gx#core-context-bind!
    (lambda (_%ctx233246%_ _%key233247%_ _%val233248%_ _%rebind233249%_)
      (let ((_%$e233251%_ (gx#core-context-get _%ctx233246%_ _%key233247%_)))
        (if _%$e233251%_
            (let ((_%xval233254%_ _%$e233251%_))
              (gx#core-context-put!
               _%ctx233246%_
               _%key233247%_
               (_%rebind233249%_ _%xval233254%_)))
            (gx#core-context-put!
             _%ctx233246%_
             _%key233247%_
             _%val233248%_)))))
  (define gx#core-context-top__%
    (lambda (_%ctx233221%_ _%stop?233222%_)
      (let _%lp233224%_ ((_%ctx233226%_ _%ctx233221%_))
        (if (_%stop?233222%_ _%ctx233226%_)
            _%ctx233226%_
            (if (##structure-instance-of? _%ctx233226%_ 'gx#phi-context::t)
                (_%lp233224%_
                 (##unchecked-structure-ref _%ctx233226%_ '3 '#f '#f))
                '#f)))))
  (define gx#core-context-top__0
    (lambda ()
      (let* ((_%ctx233235%_ (gx#current-expander-context))
             (_%stop?233237%_ gx#top-context?))
        (gx#core-context-top__% _%ctx233235%_ _%stop?233237%_))))
  (define gx#core-context-top__1
    (lambda (_%ctx233239%_)
      (let ((_%stop?233241%_ gx#top-context?))
        (gx#core-context-top__% _%ctx233239%_ _%stop?233241%_))))
  (define gx#core-context-top
    (lambda (#!optional
             (_g237610_ '#!missing-argument)
             (_g237611_ '#!missing-argument))
      (cond ((##eq? _g237610_ '#!missing-argument) (gx#core-context-top__0))
            ((##eq? _g237611_ '#!missing-argument)
             (gx#core-context-top__1 _g237610_))
            (else (gx#core-context-top__% _g237610_ _g237611_)))))
  (define gx#core-context-root__%
    (lambda (_%ctx233206%_)
      (let _%lp233208%_ ((_%ctx233210%_ _%ctx233206%_))
        (if (##structure-instance-of? _%ctx233210%_ 'gx#phi-context::t)
            (_%lp233208%_ (##unchecked-structure-ref _%ctx233210%_ '3 '#f '#f))
            _%ctx233210%_))))
  (define gx#core-context-root__0
    (lambda ()
      (let ((_%ctx233216%_ (gx#current-expander-context)))
        (gx#core-context-root__% _%ctx233216%_))))
  (define gx#core-context-root
    (lambda (#!optional (_g237612_ '#!missing-argument))
      (cond ((##eq? _g237612_ '#!missing-argument) (gx#core-context-root__0))
            (else (gx#core-context-root__% _g237612_)))))
  (define gx#core-context-rebind?__%
    (lambda (_%ctx233188%_ . _%ignore233189%_)
      (let ((_%$e233191%_ (gx#current-expander-allow-rebind?)))
        (if _%$e233191%_
            _%$e233191%_
            (if (##structure-instance-of? _%ctx233188%_ 'gx#top-context::t)
                (if (##structure-instance-of?
                     _%ctx233188%_
                     'gx#module-context::t)
                    '#f
                    (not (##structure-instance-of?
                          _%ctx233188%_
                          'gx#prelude-context::t)))
                '#f)))))
  (define gx#core-context-rebind?__0
    (lambda ()
      (let ((_%ctx233198%_ (gx#current-expander-context)))
        (gx#core-context-rebind?__% _%ctx233198%_))))
  (define gx#core-context-rebind?
    (lambda (#!optional (_g237613_ '#!missing-argument) #!rest _g237614_)
      (cond ((##eq? _g237613_ '#!missing-argument)
             (gx#core-context-rebind?__0))
            ((##null? _g237614_) (gx#core-context-rebind?__% _g237613_))
            (else
             ((lambda (_%ctx233202%_ _%ignore233203%_)
                (##apply gx#core-context-rebind?__%
                         _%ctx233202%_
                         _%ignore233203%_))
              _g237613_
              _g237614_)))))
  (define gx#core-context-namespace__%
    (lambda (_%ctx233171%_)
      (let ((_%$e233173%_ (gx#core-context-top__1 _%ctx233171%_)))
        (if _%$e233173%_
            (let ((_%ctx233176%_ _%$e233173%_))
              (if (##structure-instance-of?
                   _%ctx233176%_
                   'gx#module-context::t)
                  (##unchecked-structure-ref _%ctx233176%_ '6 '#f '#f)
                  '#f))
            '#f))))
  (define gx#core-context-namespace__0
    (lambda ()
      (let ((_%ctx233183%_ (gx#current-expander-context)))
        (gx#core-context-namespace__% _%ctx233183%_))))
  (define gx#core-context-namespace
    (lambda (#!optional (_g237615_ '#!missing-argument))
      (cond ((##eq? _g237615_ '#!missing-argument)
             (gx#core-context-namespace__0))
            (else (gx#core-context-namespace__% _g237615_)))))
  (define gx#expander-binding?__%
    (lambda (_%bind233157%_ _%is?233158%_)
      (if (##structure-direct-instance-of?
           _%bind233157%_
           'gx#syntax-binding::t)
          (_%is?233158%_ (##unchecked-structure-ref _%bind233157%_ '5 '#f '#f))
          '#f)))
  (define gx#expander-binding?__0
    (lambda (_%bind233163%_)
      (let ((_%is?233165%_ gx#expander?))
        (gx#expander-binding?__% _%bind233163%_ _%is?233165%_))))
  (define gx#expander-binding?
    (lambda (_g237616_ #!optional (_g237617_ '#!missing-argument))
      (cond ((##eq? _g237617_ '#!missing-argument)
             (gx#expander-binding?__0 _g237616_))
            (else (gx#expander-binding?__% _g237616_ _g237617_)))))
  (define gx#core-expander-binding?
    (lambda (_%bind233154%_)
      (gx#expander-binding?__% _%bind233154%_ gx#core-expander?)))
  (define gx#expression-form-binding?
    (lambda (_%bind233152%_)
      (gx#expander-binding?__% _%bind233152%_ gx#expression-form?)))
  (define gx#direct-special-form-binding?
    (lambda (_%bind233146%_)
      (letrec ((_%direct-special-form?233148%_
                (lambda (_%obj233150%_)
                  (##structure-direct-instance-of?
                   _%obj233150%_
                   (##type-id gx#special-form::t)))))
        (gx#expander-binding?__%
         _%bind233146%_
         _%direct-special-form?233148%_))))
  (define gx#special-form-binding?
    (lambda (_%bind233144%_)
      (gx#expander-binding?__% _%bind233144%_ gx#special-form?)))
  (define gx#feature-binding?
    (lambda (_%bind233135%_)
      (letrec ((_%feature?233137%_
                (lambda (_%e233139%_)
                  (let ((_%$e233141%_
                         (##structure-instance-of?
                          _%e233139%_
                          'gx#feature-expander::t)))
                    (if _%$e233141%_
                        _%$e233141%_
                        (##structure-instance-of?
                         _%e233139%_
                         'gx#module-context::t))))))
        (gx#expander-binding?__% _%bind233135%_ _%feature?233137%_))))
  (define gx#private-feature-binding?
    (lambda (_%bind233133%_)
      (gx#expander-binding?__% _%bind233133%_ gx#private-feature-expander?)))
  (define gx#core-bound-identifier?__%
    (lambda (_%id233120%_ _%bound?233121%_)
      (if (##fast-call gx#identifier? _%id233120%_)
          (_%bound?233121%_ (gx#resolve-identifier__0 _%id233120%_))
          '#f)))
  (define gx#core-bound-identifier?__0
    (lambda (_%id233126%_)
      (let ((_%bound?233128%_ gx#core-expander-binding?))
        (gx#core-bound-identifier?__% _%id233126%_ _%bound?233128%_))))
  (define gx#core-bound-identifier?
    (lambda (_g237618_ #!optional (_g237619_ '#!missing-argument))
      (cond ((##eq? _g237619_ '#!missing-argument)
             (gx#core-bound-identifier?__0 _g237618_))
            (else (gx#core-bound-identifier?__% _g237618_ _g237619_)))))
  (define gx#core-identifier=?
    (lambda (_%x233110%_ _%y233111%_)
      (letrec ((_%y=?233113%_
                (lambda (_%xid233117%_)
                  ((if (list? _%y233111%_) memq eq?)
                   _%xid233117%_
                   _%y233111%_))))
        (let ((_%bind233115%_ (gx#resolve-identifier__0 _%x233110%_)))
          (if (##structure-instance-of? _%bind233115%_ 'gx#binding::t)
              (_%y=?233113%_
               (##unchecked-structure-ref _%bind233115%_ '1 '#f '#f))
              (_%y=?233113%_ (##fast-call gx#stx-e _%x233110%_)))))))
  (define gx#core-extern-symbol?
    (lambda (_%e233108%_)
      (if (##fast-call interned-symbol? _%e233108%_)
          (##fast-call string-index__0 (symbol->string _%e233108%_) '#\#)
          '#f)))
  (define gx#core-quote-syntax__%
    (lambda (_%stx233061%_ _%src233062%_ _%ctx233063%_ _%marks233064%_)
      (if (##structure? _%stx233061%_)
          (let ((_%$e233066%_
                 (##fast-call gx#sealed-syntax-unwrap _%stx233061%_)))
            (if _%$e233066%_
                _%$e233066%_
                (if (##fast-call gx#identifier? _%stx233061%_)
                    (let ((_%id233070%_
                           (##fast-call
                            gx#stx-unwrap__%
                            _%stx233061%_
                            _%marks233064%_)))
                      (##structure
                       gx#syntax-quote::t
                       (##unchecked-structure-ref _%id233070%_ '1 '#f '#f)
                       (let ((_%$e233072%_
                              (##unchecked-structure-ref
                               _%id233070%_
                               '2
                               '#f
                               '#f)))
                         (if _%$e233072%_ _%$e233072%_ _%src233062%_))
                       _%ctx233063%_
                       (##unchecked-structure-ref _%id233070%_ '3 '#f '#f)
                       '#f))
                    (##structure
                     gx#syntax-quote::t
                     (##fast-call gx#stx-e _%stx233061%_)
                     (let ((_%$e233076%_
                            (##fast-call gx#stx-source _%stx233061%_)))
                       (if _%$e233076%_ _%$e233076%_ _%src233062%_))
                     _%ctx233063%_
                     (reverse _%marks233064%_)
                     '#f))))
          (##structure
           gx#syntax-quote::t
           _%stx233061%_
           _%src233062%_
           _%ctx233063%_
           (reverse _%marks233064%_)
           '#f))))
  (define gx#core-quote-syntax__0
    (lambda (_%stx233082%_)
      (let* ((_%src233084%_ '#f)
             (_%ctx233086%_ (gx#current-expander-context))
             (_%marks233088%_ (gx#current-expander-marks)))
        (gx#core-quote-syntax__%
         _%stx233082%_
         _%src233084%_
         _%ctx233086%_
         _%marks233088%_))))
  (define gx#core-quote-syntax__1
    (lambda (_%stx233090%_ _%src233091%_)
      (let* ((_%ctx233093%_ (gx#current-expander-context))
             (_%marks233095%_ (gx#current-expander-marks)))
        (gx#core-quote-syntax__%
         _%stx233090%_
         _%src233091%_
         _%ctx233093%_
         _%marks233095%_))))
  (define gx#core-quote-syntax__2
    (lambda (_%stx233097%_ _%src233098%_ _%ctx233099%_)
      (let ((_%marks233101%_ (gx#current-expander-marks)))
        (gx#core-quote-syntax__%
         _%stx233097%_
         _%src233098%_
         _%ctx233099%_
         _%marks233101%_))))
  (define gx#core-quote-syntax
    (lambda (_g237620_
             #!optional
             (_g237621_ '#!missing-argument)
             (_g237622_ '#!missing-argument)
             (_g237623_ '#!missing-argument))
      (cond ((##eq? _g237621_ '#!missing-argument)
             (gx#core-quote-syntax__0 _g237620_))
            ((##eq? _g237622_ '#!missing-argument)
             (gx#core-quote-syntax__1 _g237620_ _g237621_))
            ((##eq? _g237623_ '#!missing-argument)
             (gx#core-quote-syntax__2 _g237620_ _g237621_ _g237622_))
            (else
             (gx#core-quote-syntax__%
              _g237620_
              _g237621_
              _g237622_
              _g237623_)))))
  (define gx#core-cons
    (lambda (_%hd233057%_ _%tl233058%_)
      (cons (gx#core-quote-syntax__0 _%hd233057%_) _%tl233058%_)))
  (define gx#core-list
    (lambda (_%hd233054%_ . _%rest233055%_)
      (cons (gx#core-quote-syntax__0 _%hd233054%_) _%rest233055%_)))
  (define gx#core-cons*
    (lambda (_%hd233051%_ . _%rest233052%_)
      (##apply cons* (gx#core-quote-syntax__0 _%hd233051%_) _%rest233052%_)))
  (define gx#core-resolve-path__%
    (lambda (_%stx-path233020%_ _%rel233021%_)
      (let ((_%path233038%_ (##fast-call gx#stx-e _%stx-path233020%_))
            (_%reldir233039%_
             (let _%lp233023%_ ((_%relsrc233025%_
                                 (let ((_%$e233035%_
                                        (##fast-call
                                         gx#stx-source
                                         _%stx-path233020%_)))
                                   (if _%$e233035%_
                                       _%$e233035%_
                                       _%rel233021%_))))
               (if (##structure-instance-of? _%relsrc233025%_ 'AST::t)
                   (_%lp233023%_
                    (let ((_%$e233028%_
                           (##fast-call gx#stx-source _%relsrc233025%_)))
                      (if _%$e233028%_
                          _%$e233028%_
                          (##fast-call gx#stx-e _%relsrc233025%_))))
                   (if (##fast-call source-location-path? _%relsrc233025%_)
                       (path-directory
                        (##fast-call source-location-path _%relsrc233025%_))
                       (if (string? _%relsrc233025%_)
                           (path-directory _%relsrc233025%_)
                           (if (null? (gx#current-expander-path))
                               (current-directory)
                               (path-directory
                                (car (gx#current-expander-path))))))))))
        (path-expand _%path233038%_ (path-normalize _%reldir233039%_)))))
  (define gx#core-resolve-path__0
    (lambda (_%stx-path233044%_)
      (let ((_%rel233046%_ '#f))
        (gx#core-resolve-path__% _%stx-path233044%_ _%rel233046%_))))
  (define gx#core-resolve-path
    (lambda (_g237624_ #!optional (_g237625_ '#!missing-argument))
      (cond ((##eq? _g237625_ '#!missing-argument)
             (gx#core-resolve-path__0 _g237624_))
            (else (gx#core-resolve-path__% _g237624_ _g237625_)))))
  (define gx#core-deserialize-mark__%
    (lambda (_%repr232976%_ _%ctx232977%_)
      (let* ((_%$%repr232978232985%_ _%repr232976%_)
             (_%$%E232980232989%_
              (lambda ()
                (error '"No clause matching"
                       _%$%repr232978232985%_
                       '([phi . subs]))
                '#!void))
             (_%$%K232981232997%_
              (lambda (_%subs232992%_ _%phi232993%_)
                (let ((_%subst232995%_
                       (if (null? _%subs232992%_)
                           '#f
                           (__list->hash-table-eq _%subs232992%_))))
                  (##structure
                   gx#expander-mark::t
                   _%subst232995%_
                   _%ctx232977%_
                   _%phi232993%_
                   '#f)))))
        (if (pair? _%$%repr232978232985%_)
            (let ((_%$%hd232982233000%_ (##car _%$%repr232978232985%_))
                  (_%$%tl232983233002%_ (##cdr _%$%repr232978232985%_)))
              (let* ((_%phi233005%_ _%$%hd232982233000%_)
                     (_%subs233007%_ _%$%tl232983233002%_))
                (_%$%K232981232997%_ _%subs233007%_ _%phi233005%_)))
            (_%$%E232980232989%_)))))
  (define gx#core-deserialize-mark__0
    (lambda (_%repr233012%_)
      (let ((_%ctx233014%_ (gx#current-expander-context)))
        (gx#core-deserialize-mark__% _%repr233012%_ _%ctx233014%_))))
  (define gx#core-deserialize-mark
    (lambda (_g237626_ #!optional (_g237627_ '#!missing-argument))
      (cond ((##eq? _g237627_ '#!missing-argument)
             (gx#core-deserialize-mark__0 _g237626_))
            (else (gx#core-deserialize-mark__% _g237626_ _g237627_)))))
  (define gx#syntax-local-rewrap
    (lambda (_%stx232973%_)
      (##fast-call gx#stx-rewrap _%stx232973%_ (gx#current-expander-marks))))
  (define gx#syntax-local-unwrap
    (lambda (_%stx232971%_)
      (##fast-call
       gx#stx-unwrap__%
       _%stx232971%_
       (gx#current-expander-marks))))
  (define gx#syntax-local-introduce
    (lambda (_%stx232941%_)
      (let* ((_%$%g232942232950%_ (gx#current-expander-marks))
             (_%$%else232944232958%_ (lambda () _%stx232941%_))
             (_%$%K232946232963%_
              (lambda (_%hd232961%_)
                (##fast-call gx#stx-apply-mark _%stx232941%_ _%hd232961%_))))
        (if (pair? _%$%g232942232950%_)
            (let* ((_%$%hd232947232966%_ (##car _%$%g232942232950%_))
                   (_%hd232969%_ _%$%hd232947232966%_))
              (_%$%K232946232963%_ _%hd232969%_))
            (_%$%else232944232958%_)))))
  (define gx#syntax-local-temp
    (lambda (_%sym232939%_)
      (gx#syntax-local-introduce
       (##fast-call make-symbol__0 (gensym _%sym232939%_)))))
  (define gx#syntax-local-e__%
    (lambda (_%stx232926%_ _%E232927%_)
      (gx#compile-resolved-syntax-e
       _%stx232926%_
       _%E232927%_
       (gx#resolve-identifier__0 _%stx232926%_))))
  (define gx#syntax-local-e__0
    (lambda (_%stx232932%_)
      (let ((_%E232934%_ gx#raise-syntax-ref-error))
        (gx#syntax-local-e__% _%stx232932%_ _%E232934%_))))
  (define gx#syntax-local-e
    (lambda (_g237628_ #!optional (_g237629_ '#!missing-argument))
      (cond ((##eq? _g237629_ '#!missing-argument)
             (gx#syntax-local-e__0 _g237628_))
            (else (gx#syntax-local-e__% _g237628_ _g237629_)))))
  (define gx#compile-resolved-syntax-e
    (lambda (_%stx232921%_ _%E232922%_ _%bind232923%_)
      (if (##structure-direct-instance-of?
           _%bind232923%_
           'gx#syntax-binding::t)
          (##unchecked-structure-ref _%bind232923%_ '5 '#f '#f)
          (_%E232922%_ _%stx232921%_))))
  (define gx#syntax-local-value__%
    (lambda (_%stx232908%_ _%E232909%_)
      (gx#compile-unwrap-expander-value
       (gx#syntax-local-e__% _%stx232908%_ _%E232909%_))))
  (define gx#syntax-local-value__0
    (lambda (_%stx232914%_)
      (let ((_%E232916%_ gx#raise-syntax-ref-error))
        (gx#syntax-local-value__% _%stx232914%_ _%E232916%_))))
  (define gx#syntax-local-value
    (lambda (_g237630_ #!optional (_g237631_ '#!missing-argument))
      (cond ((##eq? _g237631_ '#!missing-argument)
             (gx#syntax-local-value__0 _g237630_))
            (else (gx#syntax-local-value__% _g237630_ _g237631_)))))
  (define gx#compile-unwrap-expander-value
    (lambda (_%e232905%_)
      (if (##structure-instance-of? _%e232905%_ 'gx#expander::t)
          (##unchecked-structure-ref _%e232905%_ '1 '#f '#f)
          _%e232905%_)))
  (define gx#raise-syntax-ref-error
    (lambda (_%stx232903%_)
      (gx#raise-syntax-error
       '#f
       '"Bad syntax; not a syntax binding"
       _%stx232903%_))))
