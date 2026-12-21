(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#__module-registry
    (##fast-call
     make-hash-table__%
     '#f
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value))
  (define gx#__module-pkg-cache
    (##fast-call
     make-hash-table__%
     '#f
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value))
  (define gx#module-import::t
    (##fast-call
     make-class-type
     'gx#module-import::t
     'module-import
     (list)
     '(source name phi weak?)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print: name))))
     '#f))
  (define gx#module-import?
    (##fast-call __make-class-predicate gx#module-import::t))
  (define gx#make-module-import
    (lambda _%$args245866%_
      (##apply make-instance gx#module-import::t _%$args245866%_)))
  (define gx#module-import-source
    (##fast-call __make-class-slot-accessor gx#module-import::t 'source))
  (define gx#module-import-name
    (##fast-call __make-class-slot-accessor gx#module-import::t 'name))
  (define gx#module-import-phi
    (##fast-call __make-class-slot-accessor gx#module-import::t 'phi))
  (define gx#module-import-weak?
    (##fast-call __make-class-slot-accessor gx#module-import::t 'weak?))
  (define gx#module-import-source-set!
    (##fast-call __make-class-slot-mutator gx#module-import::t 'source))
  (define gx#module-import-name-set!
    (##fast-call __make-class-slot-mutator gx#module-import::t 'name))
  (define gx#module-import-phi-set!
    (##fast-call __make-class-slot-mutator gx#module-import::t 'phi))
  (define gx#module-import-weak?-set!
    (##fast-call __make-class-slot-mutator gx#module-import::t 'weak?))
  (define gx#&module-import-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-import::t
     'source))
  (define gx#&module-import-name
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-import::t
     'name))
  (define gx#&module-import-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-import::t
     'phi))
  (define gx#&module-import-weak?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-import::t
     'weak?))
  (define gx#&module-import-source-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-import::t
     'source))
  (define gx#&module-import-name-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-import::t
     'name))
  (define gx#&module-import-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-import::t 'phi))
  (define gx#&module-import-weak?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-import::t
     'weak?))
  (define gx#module-export::t
    (##fast-call
     make-class-type
     'gx#module-export::t
     'module-export
     (list)
     '(context key phi name weak?)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print: name))))
     '#f))
  (define gx#module-export?
    (##fast-call __make-class-predicate gx#module-export::t))
  (define gx#make-module-export
    (lambda _%$args245863%_
      (##apply make-instance gx#module-export::t _%$args245863%_)))
  (define gx#module-export-context
    (##fast-call __make-class-slot-accessor gx#module-export::t 'context))
  (define gx#module-export-key
    (##fast-call __make-class-slot-accessor gx#module-export::t 'key))
  (define gx#module-export-phi
    (##fast-call __make-class-slot-accessor gx#module-export::t 'phi))
  (define gx#module-export-name
    (##fast-call __make-class-slot-accessor gx#module-export::t 'name))
  (define gx#module-export-weak?
    (##fast-call __make-class-slot-accessor gx#module-export::t 'weak?))
  (define gx#module-export-context-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'context))
  (define gx#module-export-key-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'key))
  (define gx#module-export-phi-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'phi))
  (define gx#module-export-name-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'name))
  (define gx#module-export-weak?-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'weak?))
  (define gx#&module-export-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'context))
  (define gx#&module-export-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'key))
  (define gx#&module-export-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'phi))
  (define gx#&module-export-name
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'name))
  (define gx#&module-export-weak?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'weak?))
  (define gx#&module-export-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-export::t
     'context))
  (define gx#&module-export-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-export::t 'key))
  (define gx#&module-export-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-export::t 'phi))
  (define gx#&module-export-name-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-export::t
     'name))
  (define gx#&module-export-weak?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-export::t
     'weak?))
  (define gx#import-set::t
    (##fast-call
     make-class-type
     'gx#import-set::t
     'import-set
     (list)
     '(source phi imports)
     (cons (cons 'struct: '#t)
           (cons (cons 'final: '#t) '((print: source phi))))
     '#f))
  (define gx#import-set? (##fast-call __make-class-predicate gx#import-set::t))
  (define gx#make-import-set
    (lambda _%$args245860%_
      (##apply make-instance gx#import-set::t _%$args245860%_)))
  (define gx#import-set-source
    (##fast-call __make-class-slot-accessor gx#import-set::t 'source))
  (define gx#import-set-phi
    (##fast-call __make-class-slot-accessor gx#import-set::t 'phi))
  (define gx#import-set-imports
    (##fast-call __make-class-slot-accessor gx#import-set::t 'imports))
  (define gx#import-set-source-set!
    (##fast-call __make-class-slot-mutator gx#import-set::t 'source))
  (define gx#import-set-phi-set!
    (##fast-call __make-class-slot-mutator gx#import-set::t 'phi))
  (define gx#import-set-imports-set!
    (##fast-call __make-class-slot-mutator gx#import-set::t 'imports))
  (define gx#&import-set-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-set::t
     'source))
  (define gx#&import-set-phi
    (##fast-call __make-class-slot-unchecked-accessor gx#import-set::t 'phi))
  (define gx#&import-set-imports
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-set::t
     'imports))
  (define gx#&import-set-source-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-set::t 'source))
  (define gx#&import-set-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-set::t 'phi))
  (define gx#&import-set-imports-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-set::t
     'imports))
  (define gx#export-set::t
    (##fast-call
     make-class-type
     'gx#export-set::t
     'export-set
     (list)
     '(source phi exports)
     (cons (cons 'struct: '#t)
           (cons (cons 'final: '#t) '((print: source phi))))
     '#f))
  (define gx#export-set? (##fast-call __make-class-predicate gx#export-set::t))
  (define gx#make-export-set
    (lambda _%$args245857%_
      (##apply make-instance gx#export-set::t _%$args245857%_)))
  (define gx#export-set-source
    (##fast-call __make-class-slot-accessor gx#export-set::t 'source))
  (define gx#export-set-phi
    (##fast-call __make-class-slot-accessor gx#export-set::t 'phi))
  (define gx#export-set-exports
    (##fast-call __make-class-slot-accessor gx#export-set::t 'exports))
  (define gx#export-set-source-set!
    (##fast-call __make-class-slot-mutator gx#export-set::t 'source))
  (define gx#export-set-phi-set!
    (##fast-call __make-class-slot-mutator gx#export-set::t 'phi))
  (define gx#export-set-exports-set!
    (##fast-call __make-class-slot-mutator gx#export-set::t 'exports))
  (define gx#&export-set-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-set::t
     'source))
  (define gx#&export-set-phi
    (##fast-call __make-class-slot-unchecked-accessor gx#export-set::t 'phi))
  (define gx#&export-set-exports
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-set::t
     'exports))
  (define gx#&export-set-source-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#export-set::t 'source))
  (define gx#&export-set-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#export-set::t 'phi))
  (define gx#&export-set-exports-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#export-set::t
     'exports))
  (define gx#import-expander::t
    (##fast-call
     make-class-type
     'gx#import-expander::t
     'import-expander
     (list gx#user-expander::t)
     '()
     '()
     ':init!))
  (define gx#import-expander?
    (##fast-call __make-class-predicate gx#import-expander::t))
  (define gx#make-import-expander
    (lambda _%$args245854%_
      (##apply make-instance gx#import-expander::t _%$args245854%_)))
  (define gx#import-expander-e
    (##fast-call __make-class-slot-accessor gx#import-expander::t 'e))
  (define gx#import-expander-context
    (##fast-call __make-class-slot-accessor gx#import-expander::t 'context))
  (define gx#import-expander-phi
    (##fast-call __make-class-slot-accessor gx#import-expander::t 'phi))
  (define gx#import-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#import-expander::t 'e))
  (define gx#import-expander-context-set!
    (##fast-call __make-class-slot-mutator gx#import-expander::t 'context))
  (define gx#import-expander-phi-set!
    (##fast-call __make-class-slot-mutator gx#import-expander::t 'phi))
  (define gx#&import-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-expander::t
     'e))
  (define gx#&import-expander-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-expander::t
     'context))
  (define gx#&import-expander-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-expander::t
     'phi))
  (define gx#&import-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-expander::t 'e))
  (define gx#&import-expander-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-expander::t
     'context))
  (define gx#&import-expander-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-expander::t
     'phi))
  (define gx#export-expander::t
    (##fast-call
     make-class-type
     'gx#export-expander::t
     'export-expander
     (list gx#user-expander::t)
     '()
     '()
     ':init!))
  (define gx#export-expander?
    (##fast-call __make-class-predicate gx#export-expander::t))
  (define gx#make-export-expander
    (lambda _%$args245851%_
      (##apply make-instance gx#export-expander::t _%$args245851%_)))
  (define gx#export-expander-e
    (##fast-call __make-class-slot-accessor gx#export-expander::t 'e))
  (define gx#export-expander-context
    (##fast-call __make-class-slot-accessor gx#export-expander::t 'context))
  (define gx#export-expander-phi
    (##fast-call __make-class-slot-accessor gx#export-expander::t 'phi))
  (define gx#export-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#export-expander::t 'e))
  (define gx#export-expander-context-set!
    (##fast-call __make-class-slot-mutator gx#export-expander::t 'context))
  (define gx#export-expander-phi-set!
    (##fast-call __make-class-slot-mutator gx#export-expander::t 'phi))
  (define gx#&export-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-expander::t
     'e))
  (define gx#&export-expander-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-expander::t
     'context))
  (define gx#&export-expander-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-expander::t
     'phi))
  (define gx#&export-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#export-expander::t 'e))
  (define gx#&export-expander-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#export-expander::t
     'context))
  (define gx#&export-expander-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#export-expander::t
     'phi))
  (define gx#import-export-expander::t
    (##fast-call
     make-class-type
     'gx#import-export-expander::t
     'import-export-expander
     (list gx#import-expander::t gx#export-expander::t)
     '()
     '()
     ':init!))
  (define gx#import-export-expander?
    (##fast-call __make-class-predicate gx#import-export-expander::t))
  (define gx#make-import-export-expander
    (lambda _%$args245848%_
      (##apply make-instance gx#import-export-expander::t _%$args245848%_)))
  (define gx#import-export-expander-e
    (##fast-call __make-class-slot-accessor gx#import-export-expander::t 'e))
  (define gx#import-export-expander-context
    (##fast-call
     __make-class-slot-accessor
     gx#import-export-expander::t
     'context))
  (define gx#import-export-expander-phi
    (##fast-call __make-class-slot-accessor gx#import-export-expander::t 'phi))
  (define gx#import-export-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#import-export-expander::t 'e))
  (define gx#import-export-expander-context-set!
    (##fast-call
     __make-class-slot-mutator
     gx#import-export-expander::t
     'context))
  (define gx#import-export-expander-phi-set!
    (##fast-call __make-class-slot-mutator gx#import-export-expander::t 'phi))
  (define gx#&import-export-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-export-expander::t
     'e))
  (define gx#&import-export-expander-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-export-expander::t
     'context))
  (define gx#&import-export-expander-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-export-expander::t
     'phi))
  (define gx#&import-export-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-export-expander::t
     'e))
  (define gx#&import-export-expander-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-export-expander::t
     'context))
  (define gx#&import-export-expander-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-export-expander::t
     'phi))
  (define gx#current-import-expander-phi (make-parameter '#f))
  (define gx#current-export-expander-phi (make-parameter '#f))
  (define gx#current-module-reader-path (make-parameter '#f))
  (define gx#current-module-reader-args (make-parameter '#f))
  (define gx#source-file-settings '(char-encoding: UTF-8 eol-encoding: lf))
  (define gx#call-with-input-source-file
    (lambda (_%path245845%_ _%fun245846%_)
      (call-with-input-file
       (cons 'path: (cons _%path245845%_ gx#source-file-settings))
       _%fun245846%_)))
  (define gx#module-context:::init!
    (lambda (_%self245819%_
             _%id245820%_
             _%super245821%_
             _%ns245822%_
             _%path245823%_)
      (let ((_%self245833%_ _%self245819%_))
        (if (##fx< '12 (##structure-length _%self245833%_))
            (begin
              (##unchecked-structure-set!
               _%self245833%_
               _%id245820%_
               '1
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self245833%_
               (##fast-call make-symbolic-table__% '#f '0)
               '2
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self245833%_
               _%super245821%_
               '3
               '#f
               '#f)
              (##unchecked-structure-set! _%self245833%_ '#f '4 '#f '#f)
              (##unchecked-structure-set! _%self245833%_ '#f '5 '#f '#f)
              (##unchecked-structure-set!
               _%self245833%_
               _%ns245822%_
               '6
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self245833%_
               _%path245823%_
               '7
               '#f
               '#f)
              (##unchecked-structure-set! _%self245833%_ '() '8 '#f '#f)
              (##unchecked-structure-set! _%self245833%_ '() '9 '#f '#f)
              (##unchecked-structure-set! _%self245833%_ '#f '10 '#f '#f)
              (##unchecked-structure-set! _%self245833%_ '#f '11 '#f '#f)
              (##unchecked-structure-set! _%self245833%_ '() '12 '#f '#f)
              '#!void)
            (error '"struct-instance-init!: too many arguments for struct"
                   _%self245833%_
                   '12
                   (##structure-length _%self245833%_))))))
  (##fast-call
   bind-method!__%
   gx#module-context::t
   ':init!
   gx#module-context:::init!
   '#f)
  (define gx#prelude-context:::init!__%
    (lambda (_%self245643%_ _%ctx245644%_ _%root245645%_)
      (let* ((_%self245655%_ _%self245643%_)
             (_%super245673%_
              (let ((_%$e245667%_ _%root245645%_))
                (if _%$e245667%_
                    _%$e245667%_
                    (let ((_%$e245670%_ (##fast-call gx#core-context-root__0)))
                      (if _%$e245670%_
                          _%$e245670%_
                          (let ((__obj245914
                                 (##structure gx#root-context::t '#f '#f)))
                            (let ((__constructor245915
                                   (let ((__initializer245916
                                          (##unchecked-structure-ref
                                           gx#root-context::t
                                           '14
                                           '#f
                                           '#f)))
                                     (if __initializer245916
                                         __initializer245916
                                         (##fast-call
                                          __resolve-class-initializer
                                          gx#root-context::t
                                          __obj245914)))))
                              (if __constructor245915
                                  (__constructor245915 __obj245914)
                                  (error '"missing constructor method implementation"
                                         'class:
                                         gx#root-context::t
                                         'method:
                                         ':init!)))
                            __obj245914)))))))
        (if _%ctx245644%_
            (let ((_%id245676%_
                   (##structure-ref
                    _%ctx245644%_
                    '1
                    gx#expander-context::t
                    '#f))
                  (_%path245677%_
                   (##structure-ref _%ctx245644%_ '7 gx#module-context::t '#f))
                  (_%in245678%_
                   (map gx#core-module-export->import
                        (##structure-ref
                         _%ctx245644%_
                         '9
                         gx#module-context::t
                         '#f)))
                  (_%e245679%_
                   (##fast-call
                    make-atomic-promise
                    (lambda () (gx#eval-module _%ctx245644%_)))))
              (if (##fx< '8 (##structure-length _%self245655%_))
                  (begin
                    (##unchecked-structure-set!
                     _%self245655%_
                     _%id245676%_
                     '1
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%self245655%_
                     (##fast-call
                      make-symbolic-table__%
                      (##length _%in245678%_)
                      '0)
                     '2
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%self245655%_
                     _%super245673%_
                     '3
                     '#f
                     '#f)
                    (##unchecked-structure-set! _%self245655%_ '#f '4 '#f '#f)
                    (##unchecked-structure-set! _%self245655%_ '#f '5 '#f '#f)
                    (##unchecked-structure-set!
                     _%self245655%_
                     _%path245677%_
                     '6
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%self245655%_
                     _%in245678%_
                     '7
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%self245655%_
                     _%e245679%_
                     '8
                     '#f
                     '#f)
                    '#!void)
                  (error '"struct-instance-init!: too many arguments for struct"
                         _%self245655%_
                         '8
                         (##structure-length _%self245655%_)))
              (for-each
               (lambda (_%$%g245680245682%_)
                 (gx#core-bind-weak-import!__%
                  _%$%g245680245682%_
                  _%self245655%_))
               _%in245678%_))
            (if (##fx< '8 (##structure-length _%self245655%_))
                (begin
                  (##unchecked-structure-set! _%self245655%_ '#f '1 '#f '#f)
                  (##unchecked-structure-set!
                   _%self245655%_
                   (##fast-call make-symbolic-table__% '#f '0)
                   '2
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   _%self245655%_
                   _%super245673%_
                   '3
                   '#f
                   '#f)
                  (##unchecked-structure-set! _%self245655%_ '#f '4 '#f '#f)
                  (##unchecked-structure-set! _%self245655%_ '#f '5 '#f '#f)
                  (##unchecked-structure-set! _%self245655%_ '#f '6 '#f '#f)
                  (##unchecked-structure-set! _%self245655%_ '() '7 '#f '#f)
                  (##unchecked-structure-set! _%self245655%_ '#f '8 '#f '#f)
                  '#!void)
                (error '"struct-instance-init!: too many arguments for struct"
                       _%self245655%_
                       '8
                       (##structure-length _%self245655%_)))))))
  (define gx#prelude-context:::init!__0
    (lambda (_%self245688%_ _%ctx245689%_)
      (let ((_%root245691%_ '#f))
        (gx#prelude-context:::init!__%
         _%self245688%_
         _%ctx245689%_
         _%root245691%_))))
  (define gx#prelude-context:::init!
    (lambda (_g245922_ _g245923_ #!optional (_g245924_ '#!missing-argument))
      (cond ((##eq? _g245924_ '#!missing-argument)
             (gx#prelude-context:::init!__0 _g245922_ _g245923_))
            (else
             (gx#prelude-context:::init!__% _g245922_ _g245923_ _g245924_)))))
  (##fast-call
   bind-method!__%
   gx#prelude-context::t
   ':init!
   gx#prelude-context:::init!
   '#f)
  (define gx#import-export-expander-init!
    (lambda (_%self245517%_ _%e245518%_)
      (if (##fx< '3 (##structure-length _%self245517%_))
          (begin
            (##unchecked-structure-set! _%self245517%_ _%e245518%_ '1 '#f '#f)
            (##unchecked-structure-set!
             _%self245517%_
             (gx#current-expander-context)
             '2
             '#f
             '#f)
            (##unchecked-structure-set!
             _%self245517%_
             (fx- (gx#current-expander-phi) '1)
             '3
             '#f
             '#f)
            '#!void)
          (error '"struct-instance-init!: too many arguments for struct"
                 _%self245517%_
                 '3
                 (##structure-length _%self245517%_)))))
  (define gx#import-expander:::init! gx#import-export-expander-init!)
  (##fast-call
   bind-method!__%
   gx#import-expander::t
   ':init!
   gx#import-expander:::init!
   '#f)
  (define gx#export-expander:::init! gx#import-export-expander-init!)
  (##fast-call
   bind-method!__%
   gx#export-expander::t
   ':init!
   gx#export-expander:::init!
   '#f)
  (define gx#import-export-expander:::init! gx#import-export-expander-init!)
  (##fast-call
   bind-method!__%
   gx#import-export-expander::t
   ':init!
   gx#import-export-expander:::init!
   '#f)
  (define gx#import-expander::apply-import-expander
    (lambda (_%$%g245143245146%_ _%$%g245144245148%_)
      (##fast-call
       gx#core-apply-user-expander__%
       _%$%g245143245146%_
       _%$%g245144245148%_
       'apply-import-expander)))
  (##fast-call
   bind-method!__%
   gx#import-expander::t
   'apply-import-expander
   gx#import-expander::apply-import-expander
   '#f)
  (define gx#export-expander::apply-export-expander
    (lambda (_%$%g245014245017%_ _%$%g245015245019%_)
      (##fast-call
       gx#core-apply-user-expander__%
       _%$%g245014245017%_
       _%$%g245015245019%_
       'apply-export-expander)))
  (##fast-call
   bind-method!__%
   gx#export-expander::t
   'apply-export-expander
   gx#export-expander::apply-export-expander
   '#f)
  (define gx#module-source-path
    (lambda (_%ctx244885%_)
      (let* ((_%path244887%_
              (##structure-ref _%ctx244885%_ '7 gx#module-context::t '#f))
             (_%path244889%_
              (if (pair? _%path244887%_)
                  (##last _%path244887%_)
                  _%path244887%_)))
        (if (string? _%path244889%_) _%path244889%_ '#f))))
  (define gx#import-module__%
    (lambda (_%path244861%_ _%reload?244862%_ _%eval?244863%_)
      (let ((_%ctx244865%_
             ((gx#current-expander-module-import)
              _%path244861%_
              _%reload?244862%_)))
        (if (and _%ctx244865%_ _%eval?244863%_)
            (gx#eval-module _%ctx244865%_)
            '#!void)
        _%ctx244865%_)))
  (define gx#import-module__0
    (lambda (_%path244870%_)
      (let* ((_%reload?244872%_ '#f) (_%eval?244874%_ '#f))
        (gx#import-module__%
         _%path244870%_
         _%reload?244872%_
         _%eval?244874%_))))
  (define gx#import-module__1
    (lambda (_%path244876%_ _%reload?244877%_)
      (let ((_%eval?244879%_ '#f))
        (gx#import-module__%
         _%path244876%_
         _%reload?244877%_
         _%eval?244879%_))))
  (define gx#import-module
    (lambda (_g245925_
             #!optional
             (_g245926_ '#!missing-argument)
             (_g245927_ '#!missing-argument))
      (cond ((##eq? _g245926_ '#!missing-argument)
             (gx#import-module__0 _g245925_))
            ((##eq? _g245927_ '#!missing-argument)
             (gx#import-module__1 _g245925_ _g245926_))
            (else (gx#import-module__% _g245925_ _g245926_ _g245927_)))))
  (define gx#eval-module
    (lambda (_%mod244858%_) ((gx#current-expander-module-eval) _%mod244858%_)))
  (define gx#core-eval-module
    (lambda (_%obj244837%_)
      (letrec ((_%force-e244839%_
                (lambda (_%getf244853%_ _%e244854%_)
                  (##fast-call
                   call-with-parameters__1
                   (lambda ()
                     (##fast-call
                      call-with-parameters__1
                      (lambda () (force (_%getf244853%_ _%e244854%_)))
                      gx#current-expander-phi
                      '0))
                   gx#current-expander-context
                   _%e244854%_))))
        (let _%recur244841%_ ((_%e244843%_ _%obj244837%_))
          (if (##structure-instance-of? _%e244843%_ 'gx#module-context::t)
              (let ()
                (let ((_%$e244846%_ (gx#core-context-prelude__% _%e244843%_)))
                  (if _%$e244846%_ (_%recur244841%_ _%$e244846%_) '#!void))
                (_%force-e244839%_ gx#module-context-e _%e244843%_))
              (if (##structure-instance-of? _%e244843%_ 'gx#prelude-context::t)
                  (_%force-e244839%_ gx#prelude-context-e _%e244843%_)
                  (if (##fast-call gx#stx-string? _%e244843%_)
                      (_%recur244841%_
                       (gx#import-module__0
                        (gx#core-resolve-module-path__0 _%e244843%_)))
                      (if (gx#core-library-module-path? _%e244843%_)
                          (_%recur244841%_
                           (gx#import-module__0
                            (gx#core-resolve-library-module-path__0
                             _%e244843%_)))
                          (error '"cannot eval module" _%obj244837%_)))))))))
  (define gx#core-context-prelude__%
    (lambda (_%ctx244817%_)
      (let _%lp244819%_ ((_%e244821%_ _%ctx244817%_))
        (if (or (##structure-instance-of? _%e244821%_ 'gx#module-context::t)
                (##structure-instance-of? _%e244821%_ 'gx#local-context::t))
            (_%lp244819%_ (##unchecked-structure-ref _%e244821%_ '3 '#f '#f))
            (if (##structure-instance-of? _%e244821%_ 'gx#prelude-context::t)
                _%e244821%_
                '#f)))))
  (define gx#core-context-prelude__0
    (lambda ()
      (let ((_%ctx244833%_ (gx#current-expander-context)))
        (gx#core-context-prelude__% _%ctx244833%_))))
  (define gx#core-context-prelude
    (lambda (#!optional (_g245928_ '#!missing-argument))
      (cond ((##eq? _g245928_ '#!missing-argument)
             (gx#core-context-prelude__0))
            (else (gx#core-context-prelude__% _g245928_)))))
  (define gx#core-module->prelude-context
    (lambda (_%ctx244804%_)
      (let ((_%$e244806%_
             (##fast-call hash-get gx#__module-registry _%ctx244804%_)))
        (if _%$e244806%_
            _%$e244806%_
            (let ((_%pre244810%_
                   (let ((__obj245917
                          (##structure
                           gx#prelude-context::t
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f)))
                     (gx#prelude-context:::init!__0 __obj245917 _%ctx244804%_)
                     __obj245917)))
              (##fast-call
               hash-put!
               gx#__module-registry
               _%ctx244804%_
               _%pre244810%_)
              _%pre244810%_)))))
  (define gx#core-import-module__%
    (lambda (_%rpath244645%_ _%reload?244646%_)
      (letrec ((_%import-source244648%_
                (lambda (_%path244736%_)
                  (if (member _%path244736%_ (gx#current-expander-path))
                      (gx#raise-syntax-error
                       '#f
                       '"Cyclic expansion"
                       (append (member _%path244736%_
                                       (reverse (gx#current-expander-path)))
                               (cons _%path244736%_ '())))
                      '#!void)
                  (##fast-call
                   call-with-parameters__1
                   (lambda ()
                     (##fast-call
                      call-with-parameters__1
                      (lambda ()
                        (##fast-call
                         call-with-parameters__1
                         (lambda ()
                           (##fast-call
                            call-with-parameters__1
                            (lambda ()
                              (##fast-call
                               call-with-parameters__1
                               (lambda ()
                                 (##fast-call
                                  call-with-parameters__1
                                  (lambda ()
                                    (let ((_g245929_
                                           (gx#core-read-module
                                            _%path244736%_)))
                                      (begin
                                        (let ((_g245930_
                                               (if (##values? _g245929_)
                                                   (##values-length _g245929_)
                                                   1)))
                                          (if (not (##fx= _g245930_ 4))
                                              (error "Context expects 4 values"
                                                     _g245930_)))
                                        (let ((_%pre244744%_
                                               (##values-ref _g245929_ 0))
                                              (_%id244745%_
                                               (##values-ref _g245929_ 1))
                                              (_%ns244746%_
                                               (##values-ref _g245929_ 2))
                                              (_%body244747%_
                                               (##values-ref _g245929_ 3)))
                                          (let* ((_%prelude244757%_
                                                  (if (##structure-instance-of?
                                                       _%pre244744%_
                                                       'gx#prelude-context::t)
                                                      _%pre244744%_
                                                      (if (##structure-instance-of?
                                                           _%pre244744%_
                                                           'gx#module-context::t)
                                                          (gx#core-module->prelude-context
                                                           _%pre244744%_)
                                                          (if (string? _%pre244744%_)
                                                              (gx#core-module->prelude-context
                                                               (gx#core-import-module__0
                                                                _%pre244744%_))
                                                              (if _%pre244744%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (error '"cannot import module; unknown prelude"
                                 _%rpath244645%_
                                 _%pre244744%_)
                          (let ((_%$e244753%_
                                 (gx#current-expander-module-prelude)))
                            (if _%$e244753%_
                                _%$e244753%_
                                (let ((__obj245918
                                       (##structure
                                        gx#prelude-context::t
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f)))
                                  (gx#prelude-context:::init!__0
                                   __obj245918
                                   '#f)
                                  __obj245918))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%body244771%_
                                                  (if (and (string? _%pre244744%_)
                                                           (not (equal? (path-extension
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%path244736%_)
                                '".ssi")))
              (let ((_%$e244759%_
                     (gx#core-prelude-readtable _%prelude244757%_)))
                (if _%$e244759%_
                    (let ((_%rt244762%_ _%$e244759%_))
                      (##fast-call
                       call-with-parameters__1
                       (lambda ()
                         (let ((_g245931_
                                (gx#core-read-module/sexp _%path244736%_)))
                           (begin
                             #!void
                             (let ((_%pre244765%_ (##values-ref _g245931_ 0))
                                   (_%id244766%_ (##values-ref _g245931_ 1))
                                   (_%ns244767%_ (##values-ref _g245931_ 2))
                                   (_%forms244768%_
                                    (##values-ref _g245931_ 3)))
                               _%forms244768%_))))
                       current-readtable
                       _%rt244762%_))
                    _%body244747%_))
              _%body244747%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%ctx244773%_
                                                  (let ((__obj245919
                                                         (##structure
                                                          gx#module-context::t
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f)))
                                                    (gx#module-context:::init!
                                                     __obj245919
                                                     _%id244745%_
                                                     _%prelude244757%_
                                                     _%ns244746%_
                                                     _%path244736%_)
                                                    __obj245919))
                                                 (_%body244788%_
                                                  (gx#core-expand-module-begin
                                                   _%body244771%_
                                                   _%ctx244773%_))
                                                 (_%body244790%_
                                                  (##fast-call
                                                   gx#core-quote-syntax__%
                                                   (##fast-call
                                                    gx#core-cons
                                                    '%#begin
                                                    _%body244788%_)
                                                   _%path244736%_
                                                   _%ctx244773%_
                                                   '())))
                                            (##unchecked-structure-set!
                                             _%ctx244773%_
                                             (##fast-call
                                              make-atomic-promise
                                              (lambda ()
                                                (##fast-call
                                                 gx#eval-syntax*
                                                 _%body244790%_)))
                                             '10
                                             '#f
                                             '#f)
                                            (##unchecked-structure-set!
                                             _%ctx244773%_
                                             _%body244790%_
                                             '11
                                             '#f
                                             '#f)
                                            (##fast-call
                                             hash-put!
                                             gx#__module-registry
                                             _%path244736%_
                                             _%ctx244773%_)
                                            (##fast-call
                                             hash-put!
                                             gx#__module-registry
                                             _%id244745%_
                                             _%ctx244773%_)
                                            _%ctx244773%_)))))
                                  gx#current-export-expander-phi
                                  '#f))
                               gx#current-import-expander-phi
                               '#f))
                            gx#current-expander-path
                            (cons _%path244736%_ (gx#current-expander-path))))
                         gx#current-expander-phi
                         '0))
                      gx#current-expander-marks
                      '()))
                   gx#current-expander-context
                   (##fast-call gx#core-context-root__0))))
               (_%import-submodule244649%_
                (lambda (_%rpath244665%_)
                  (let* ((_%$%rpath244666244673%_ _%rpath244665%_)
                         (_%$%E244668244676%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%rpath244666244673%_
                                   '([origin . refs]))
                            '#!void))
                         (_%$%K244669244724%_
                          (lambda (_%refs244679%_ _%origin244680%_)
                            (let ((_%ctx244682%_
                                   (if _%origin244680%_
                                       (gx#core-import-module__%
                                        _%origin244680%_
                                        _%reload?244646%_)
                                       (gx#current-expander-context))))
                              (let _%lp244684%_ ((_%rest244686%_
                                                  _%refs244679%_)
                                                 (_%ctx244687%_ _%ctx244682%_))
                                (let* ((_%$%rest244688244696%_ _%rest244686%_)
                                       (_%$%else244690244704%_
                                        (lambda () _%ctx244687%_))
                                       (_%$%K244692244712%_
                                        (lambda (_%rest244707%_ _%id244708%_)
                                          (let ((_%bind244710%_
                                                 (##fast-call
                                                  gx#resolve-identifier__%
                                                  _%id244708%_
                                                  '0
                                                  _%ctx244687%_)))
                                            (if (and (##structure-direct-instance-of?
                                                      _%bind244710%_
                                                      'gx#syntax-binding::t)
                                                     (##structure-instance-of?
                                                      (##unchecked-structure-ref
                                                       _%bind244710%_
                                                       '5
                                                       '#f
                                                       '#f)
                                                      'gx#module-context::t))
                                                (_%lp244684%_
                                                 _%rest244707%_
                                                 (##unchecked-structure-ref
                                                  _%bind244710%_
                                                  '5
                                                  '#f
                                                  '#f))
                                                (error '"cannot import submodule; not bound as a module"
                                                       _%rpath244665%_
                                                       _%id244708%_
                                                       _%bind244710%_))))))
                                  (if (pair? _%$%rest244688244696%_)
                                      (let ((_%$%hd244693244715%_
                                             (##car _%$%rest244688244696%_))
                                            (_%$%tl244694244717%_
                                             (##cdr _%$%rest244688244696%_)))
                                        (let* ((_%id244720%_
                                                _%$%hd244693244715%_)
                                               (_%rest244722%_
                                                _%$%tl244694244717%_))
                                          (_%$%K244692244712%_
                                           _%rest244722%_
                                           _%id244720%_)))
                                      (_%$%else244690244704%_))))))))
                    (if (pair? _%$%rpath244666244673%_)
                        (let ((_%$%hd244670244727%_
                               (##car _%$%rpath244666244673%_))
                              (_%$%tl244671244729%_
                               (##cdr _%$%rpath244666244673%_)))
                          (let* ((_%origin244732%_ _%$%hd244670244727%_)
                                 (_%refs244734%_ _%$%tl244671244729%_))
                            (_%$%K244669244724%_
                             _%refs244734%_
                             _%origin244732%_)))
                        (_%$%E244668244676%_))))))
        (let ((_%$e244651%_
               (if _%reload?244646%_
                   '#f
                   (##fast-call
                    hash-get
                    gx#__module-registry
                    _%rpath244645%_))))
          (if _%$e244651%_
              _%$e244651%_
              (if (list? _%rpath244645%_)
                  (_%import-submodule244649%_ _%rpath244645%_)
                  (if (gx#core-library-module-path? _%rpath244645%_)
                      (let ((_%ctx244656%_
                             (gx#core-import-module__%
                              (gx#core-resolve-library-module-path__0
                               _%rpath244645%_)
                              _%reload?244646%_)))
                        (##fast-call
                         hash-put!
                         gx#__module-registry
                         _%rpath244645%_
                         _%ctx244656%_)
                        _%ctx244656%_)
                      (let* ((_%npath244659%_ (path-normalize _%rpath244645%_))
                             (_%$e244661%_
                              (if _%reload?244646%_
                                  '#f
                                  (##fast-call
                                   hash-get
                                   gx#__module-registry
                                   _%npath244659%_))))
                        (if _%$e244661%_
                            _%$e244661%_
                            (_%import-source244648%_ _%npath244659%_))))))))))
  (define gx#core-import-module__0
    (lambda (_%rpath244797%_)
      (let ((_%reload?244799%_ '#f))
        (gx#core-import-module__% _%rpath244797%_ _%reload?244799%_))))
  (define gx#core-import-module
    (lambda (_g245932_ #!optional (_g245933_ '#!missing-argument))
      (cond ((##eq? _g245933_ '#!missing-argument)
             (gx#core-import-module__0 _g245932_))
            (else (gx#core-import-module__% _g245932_ _g245933_)))))
  (define gx#core-prelude-readtable
    (lambda (_%prelude244635%_)
      (let ((_%$%binding244636244638%_
             (##fast-call
              gx#resolve-identifier__%
              'lang-readtable
              '1
              _%prelude244635%_)))
        (if _%$%binding244636244638%_
            (let* ((_%binding244640%_ _%$%binding244636244638%_)
                   (_%make-rt244642%_
                    (##fast-call
                     gx#eval-syntax__0
                     (##structure-ref
                      _%binding244640%_
                      '1
                      gx#binding::t
                      '#f))))
              (if (procedure? _%make-rt244642%_)
                  '#!void
                  (error '"expected procedure" _%make-rt244642%_))
              (_%make-rt244642%_))
            '#f))))
  (define gx#core-read-module
    (lambda (_%path244618%_)
      (##fast-call
       with-catch
       (lambda (_%exn244620%_)
         (if (##fast-call datum-parsing-exception? _%exn244620%_)
             (let ((_%pos244622%_
                    (##fast-call
                     datum-parsing-exception-filepos
                     _%exn244620%_)))
               (if (= _%pos244622%_ '0)
                   (gx#core-read-module/lang _%path244618%_)
                   (gx#raise-syntax-error
                    'read-module
                    '"error reading module"
                    _%path244618%_
                    (##fast-call
                     call-with-parameters__1
                     (lambda ()
                       (call-with-output-string
                        '""
                        (lambda (_%$%g244624244626%_)
                          (##fast-call
                           display-exception__%
                           _%exn244620%_
                           _%$%g244624244626%_))))
                     dump-stack-trace?
                     '#f)
                    (cons 'line:
                          (cons (##filepos-line _%pos244622%_)
                                (cons 'col:
                                      (cons (##filepos-col _%pos244622%_)
                                            '())))))))
             (gx#raise-syntax-error
              'read-module
              '"error reading module"
              _%path244618%_
              (##fast-call
               call-with-parameters__1
               (lambda ()
                 (call-with-output-string
                  '""
                  (lambda (_%$%g244629244631%_)
                    (##fast-call
                     display-exception__%
                     _%exn244620%_
                     _%$%g244629244631%_))))
               dump-stack-trace?
               '#f))))
       (lambda () (gx#core-read-module/sexp _%path244618%_)))))
  (define gx#core-read-module/sexp
    (lambda (_%path244470%_)
      (let _%lp244472%_ ((_%body244474%_
                          (##fast-call read-syntax-from-file _%path244470%_))
                         (_%pre244475%_ '#f)
                         (_%ns244476%_ '#f)
                         (_%pkg244477%_ '#f))
        (let* ((_%$%e244478244502%_ _%body244474%_)
               (_%$%E244494244528%_
                (lambda ()
                  (let ((_g245934_
                         (if _%pkg244477%_
                             (values _%pre244475%_ _%ns244476%_ _%pkg244477%_)
                             (gx#core-read-module-package
                              _%path244470%_
                              _%pre244475%_
                              _%ns244476%_))))
                    (begin
                      #!void
                      (let ((_%pre244506%_ (##values-ref _g245934_ 0))
                            (_%ns244507%_ (##values-ref _g245934_ 1))
                            (_%pkg244508%_ (##values-ref _g245934_ 2)))
                        (let* ((_%prelude244514%_
                                (if (gx#core-bound-module-prelude?
                                     _%pre244506%_)
                                    (##fast-call
                                     gx#syntax-local-e__0
                                     _%pre244506%_)
                                    (if (gx#core-library-module-path?
                                         _%pre244506%_)
                                        (gx#core-resolve-library-module-path__0
                                         _%pre244506%_)
                                        (if (##fast-call
                                             gx#stx-string?
                                             _%pre244506%_)
                                            (gx#core-resolve-module-path__%
                                             _%pre244506%_
                                             _%path244470%_)
                                            (##fast-call
                                             gx#stx-e
                                             _%pre244506%_)))))
                               (_%path-id244516%_
                                (gx#core-module-path->namespace
                                 _%path244470%_))
                               (_%pkg-id244518%_
                                (if _%pkg244508%_
                                    (string-append
                                     _%pkg244508%_
                                     '"/"
                                     _%path-id244516%_)
                                    _%path-id244516%_))
                               (_%module-id244520%_
                                (##string->symbol _%pkg-id244518%_))
                               (_%module-ns244525%_
                                (if (eq? _%ns244507%_ '#!void)
                                    '#f
                                    (let ((_%$e244522%_ _%ns244507%_))
                                      (if _%$e244522%_
                                          _%$e244522%_
                                          _%pkg-id244518%_)))))
                          (values _%prelude244514%_
                                  _%module-id244520%_
                                  _%module-ns244525%_
                                  _%body244474%_)))))))
               (_%$%E244487244560%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e244478244502%_)
                      (let ((_%$%e244495244532%_
                             (##fast-call gx#syntax-e _%$%e244478244502%_)))
                        (let ((_%$%hd244496244535%_
                               (##car _%$%e244495244532%_))
                              (_%$%tl244497244537%_
                               (##cdr _%$%e244495244532%_)))
                          (if (eq? (##fast-call gx#stx-e _%$%hd244496244535%_)
                                   'package:)
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl244497244537%_)
                                  (let ((_%$%e244498244540%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl244497244537%_)))
                                    (let ((_%$%hd244499244543%_
                                           (##car _%$%e244498244540%_))
                                          (_%$%tl244500244545%_
                                           (##cdr _%$%e244498244540%_)))
                                      (let* ((_%pkg244548%_
                                              _%$%hd244499244543%_)
                                             (_%rest244550%_
                                              _%$%tl244500244545%_)
                                             (_%pkg244558%_
                                              (if (##fast-call
                                                   gx#identifier?
                                                   _%pkg244548%_)
                                                  (symbol->string
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%pkg244548%_))
                                                  (if (or (##fast-call
                                                           gx#stx-string?
                                                           _%pkg244548%_)
                                                          (##fast-call
                                                           gx#stx-false?
                                                           _%pkg244548%_))
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%pkg244548%_)
                                                      (gx#raise-syntax-error
                                                       'import
                                                       '"Bad syntax; Illegal package name"
                                                       _%pkg244548%_)))))
                                        (_%lp244472%_
                                         _%rest244550%_
                                         _%pre244475%_
                                         _%ns244476%_
                                         _%pkg244558%_))))
                                  (_%$%E244494244528%_))
                              (_%$%E244494244528%_))))
                      (_%$%E244494244528%_))))
               (_%$%E244480244590%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e244478244502%_)
                      (let ((_%$%e244488244564%_
                             (##fast-call gx#syntax-e _%$%e244478244502%_)))
                        (let ((_%$%hd244489244567%_
                               (##car _%$%e244488244564%_))
                              (_%$%tl244490244569%_
                               (##cdr _%$%e244488244564%_)))
                          (if (eq? (##fast-call gx#stx-e _%$%hd244489244567%_)
                                   'namespace:)
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl244490244569%_)
                                  (let ((_%$%e244491244572%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl244490244569%_)))
                                    (let ((_%$%hd244492244575%_
                                           (##car _%$%e244491244572%_))
                                          (_%$%tl244493244577%_
                                           (##cdr _%$%e244491244572%_)))
                                      (let* ((_%ns244580%_
                                              _%$%hd244492244575%_)
                                             (_%rest244582%_
                                              _%$%tl244493244577%_)
                                             (_%ns244588%_
                                              (if (##fast-call
                                                   gx#identifier?
                                                   _%ns244580%_)
                                                  (symbol->string
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%ns244580%_))
                                                  (if (##fast-call
                                                       gx#stx-string?
                                                       _%ns244580%_)
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%ns244580%_)
                                                      (if (##fast-call
                                                           gx#stx-false?
                                                           _%ns244580%_)
                                                          '#!void
                                                          (gx#raise-syntax-error
                                                           'import
                                                           '"Bad syntax; illegal namespace"
                                                           _%ns244580%_))))))
                                        (_%lp244472%_
                                         _%rest244582%_
                                         _%pre244475%_
                                         _%ns244588%_
                                         _%pkg244477%_))))
                                  (_%$%E244487244560%_))
                              (_%$%E244487244560%_))))
                      (_%$%E244487244560%_))))
               (_%$%E244479244614%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e244478244502%_)
                      (let ((_%$%e244481244594%_
                             (##fast-call gx#syntax-e _%$%e244478244502%_)))
                        (let ((_%$%hd244482244597%_
                               (##car _%$%e244481244594%_))
                              (_%$%tl244483244599%_
                               (##cdr _%$%e244481244594%_)))
                          (if (eq? (##fast-call gx#stx-e _%$%hd244482244597%_)
                                   'prelude:)
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl244483244599%_)
                                  (let ((_%$%e244484244602%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl244483244599%_)))
                                    (let ((_%$%hd244485244605%_
                                           (##car _%$%e244484244602%_))
                                          (_%$%tl244486244607%_
                                           (##cdr _%$%e244484244602%_)))
                                      (let* ((_%prelude244610%_
                                              _%$%hd244485244605%_)
                                             (_%rest244612%_
                                              _%$%tl244486244607%_))
                                        (_%lp244472%_
                                         _%rest244612%_
                                         _%prelude244610%_
                                         _%ns244476%_
                                         _%pkg244477%_))))
                                  (_%$%E244480244590%_))
                              (_%$%E244480244590%_))))
                      (_%$%E244480244590%_)))))
          (_%$%E244479244614%_)))))
  (define gx#core-read-module/lang
    (lambda (_%path244291%_)
      (letrec ((_%default-read-module-body244293%_
                (lambda (_%inp244462%_)
                  (let _%lp244464%_ ((_%body244466%_ '()))
                    (let ((_%next244468%_
                           (##fast-call read-syntax__% _%inp244462%_)))
                      (if (eof-object? _%next244468%_)
                          (reverse _%body244466%_)
                          (_%lp244464%_
                           (cons _%next244468%_ _%body244466%_)))))))
               (_%read-body244294%_
                (lambda (_%inp244379%_
                         _%pre244380%_
                         _%ns244381%_
                         _%pkg244382%_
                         _%args244383%_)
                  (let ((_g245935_
                         (if _%pkg244382%_
                             (values _%pre244380%_ _%ns244381%_ _%pkg244382%_)
                             (gx#core-read-module-package
                              _%path244291%_
                              _%pre244380%_
                              _%ns244381%_))))
                    (begin
                      #!void
                      (let ((_%pre244385%_ (##values-ref _g245935_ 0))
                            (_%ns244386%_ (##values-ref _g245935_ 1))
                            (_%pkg244387%_ (##values-ref _g245935_ 2)))
                        (let* ((_%prelude244389%_
                                (gx#import-module__0 _%pre244385%_))
                               (_%read-module-body244444%_
                                (let ((_%$e244435%_
                                       (##fast-call
                                        find
                                        (lambda (_%$%e244390244392%_)
                                          (let* ((_%$%$%e244390244394244404%_
                                                  _%$%e244390244392%_)
                                                 (_%$%else244396244412%_
                                                  (lambda () '#f))
                                                 (_%$%K244398244416%_
                                                  (lambda () '#t)))
                                            (if (##structure-direct-instance-of?
                                                 _%$%$%e244390244394244404%_
                                                 'gx#module-export::t)
                                                (let* ((_%$%e244399244419%_
                                                        (##unchecked-structure-ref
                                                         _%$%$%e244390244394244404%_
                                                         '1
                                                         '#f
                                                         '#f))
                                                       (_%$%e244400244422%_
                                                        (##unchecked-structure-ref
                                                         _%$%$%e244390244394244404%_
                                                         '2
                                                         '#f
                                                         '#f))
                                                       (_%$%e244401244425%_
                                                        (##unchecked-structure-ref
                                                         _%$%$%e244390244394244404%_
                                                         '3
                                                         '#f
                                                         '#f)))
                                                  (if (##eq? _%$%e244401244425%_
                                                             '1)
                                                      (let ((_%$%e244402244428%_
                                                             (##unchecked-structure-ref
                                                              _%$%$%e244390244394244404%_
                                                              '4
                                                              '#f
                                                              '#f)))
                                                        (if (eq? _%$%e244402244428%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         'read-module-body)
                    (_%$%K244398244416%_)
                    (_%$%else244396244412%_)))
              (_%$%else244396244412%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%else244396244412%_))))
                                        (##unchecked-structure-ref
                                         _%prelude244389%_
                                         '9
                                         '#f
                                         '#f))))
                                  (if _%$e244435%_
                                      (let* ((_%xport244438%_ _%$e244435%_)
                                             (_%proc244441%_
                                              (##fast-call
                                               with-catch
                                               void
                                               (lambda ()
                                                 (##fast-call
                                                  gx#eval-syntax__0
                                                  (##structure-ref
                                                   (gx#core-resolve-module-export
                                                    _%xport244438%_)
                                                   '1
                                                   gx#binding::t
                                                   '#f))))))
                                        (if (procedure? _%proc244441%_)
                                            _%proc244441%_
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Illegal #lang prelude; read-module-body is not a procedure"
                                             _%path244291%_
                                             _%pre244385%_
                                             _%proc244441%_)))
                                      _%default-read-module-body244293%_)))
                               (_%path-id244446%_
                                (gx#core-module-path->namespace
                                 _%path244291%_))
                               (_%pkg-id244448%_
                                (if _%pkg244387%_
                                    (string-append
                                     _%pkg244387%_
                                     '"/"
                                     _%path-id244446%_)
                                    _%path-id244446%_))
                               (_%module-id244450%_
                                (##string->symbol _%pkg-id244448%_))
                               (_%module-ns244455%_
                                (let ((_%$e244452%_ _%ns244386%_))
                                  (if _%$e244452%_
                                      _%$e244452%_
                                      _%pkg-id244448%_)))
                               (_%body244459%_
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda ()
                                   (##fast-call
                                    call-with-parameters__1
                                    (lambda ()
                                      (_%read-module-body244444%_
                                       _%inp244379%_))
                                    gx#current-module-reader-args
                                    _%args244383%_))
                                 gx#current-module-reader-path
                                 _%path244291%_)))
                          (values _%prelude244389%_
                                  _%module-id244450%_
                                  _%module-ns244455%_
                                  _%body244459%_)))))))
               (_%string-e244295%_
                (lambda (_%obj244373%_ _%what244374%_)
                  (if (string? _%obj244373%_)
                      _%obj244373%_
                      (if (symbol? _%obj244373%_)
                          (##symbol->string _%obj244373%_)
                          (gx#raise-syntax-error
                           '#f
                           (string-append '"Illegal module " _%what244374%_)
                           _%path244291%_
                           _%obj244373%_)))))
               (_%read-lang-args244296%_
                (lambda (_%inp244328%_ _%args244329%_)
                  (let* ((_%$%args244330244338%_ _%args244329%_)
                         (_%$%else244332244346%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Illegal #lang arguments; missing prelude"
                             _%path244291%_)))
                         (_%$%K244334244361%_
                          (lambda (_%args244349%_ _%prelude244350%_)
                            (let* ((_%pkg244352%_
                                    (##fast-call
                                     pgetq__0
                                     'package:
                                     _%args244349%_))
                                   (_%pkg244354%_
                                    (if _%pkg244352%_
                                        (_%string-e244295%_
                                         _%pkg244352%_
                                         '"package")
                                        '#f))
                                   (_%ns244356%_
                                    (##fast-call
                                     pgetq__0
                                     'namespace:
                                     _%args244349%_))
                                   (_%ns244358%_
                                    (if _%ns244356%_
                                        (_%string-e244295%_
                                         _%ns244356%_
                                         '"namespace")
                                        '#f)))
                              (_%read-body244294%_
                               _%inp244328%_
                               _%prelude244350%_
                               _%ns244358%_
                               _%pkg244354%_
                               _%args244349%_)))))
                    (if (pair? _%$%args244330244338%_)
                        (let ((_%$%hd244335244364%_
                               (##car _%$%args244330244338%_))
                              (_%$%tl244336244366%_
                               (##cdr _%$%args244330244338%_)))
                          (let* ((_%prelude244369%_ _%$%hd244335244364%_)
                                 (_%args244371%_ _%$%tl244336244366%_))
                            (_%$%K244334244361%_
                             _%args244371%_
                             _%prelude244369%_)))
                        (_%$%else244332244346%_)))))
               (_%read-lang244297%_
                (lambda (_%inp244302%_)
                  (let* ((_%head244304%_ (read-line _%inp244302%_))
                         (_%$e244306%_
                          (##fast-call
                           string-index__0
                           _%head244304%_
                           '#\space)))
                    (if _%$e244306%_
                        (let* ((_%ix244309%_ _%$e244306%_)
                               (_%lang244311%_
                                (substring _%head244304%_ '0 _%ix244309%_)))
                          (if (equal? _%lang244311%_ '"#lang")
                              (let* ((_%rest244313%_
                                      (substring
                                       _%head244304%_
                                       (fx+ _%ix244309%_ '1)
                                       (string-length _%head244304%_)))
                                     (_%args244324%_
                                      (##fast-call
                                       with-catch
                                       (lambda (_%$%g244314244316%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Illegal #lang arguments"
                                          _%path244291%_
                                          _%$%g244314244316%_))
                                       (lambda ()
                                         (call-with-input-string
                                          _%rest244313%_
                                          (lambda (_%$%g244319244321%_)
                                            (read-all
                                             _%$%g244319244321%_
                                             read)))))))
                                (_%read-lang-args244296%_
                                 _%inp244302%_
                                 _%args244324%_))
                              (gx#raise-syntax-error
                               '#f
                               '"Illegal module syntax"
                               _%path244291%_)))
                        (gx#raise-syntax-error
                         '#f
                         '"Illegal module syntax"
                         _%path244291%_)))))
               (_%read-e244298%_
                (lambda (_%inp244300%_)
                  (if (eq? (peek-char _%inp244300%_) '#\#)
                      (_%read-lang244297%_ _%inp244300%_)
                      (gx#raise-syntax-error
                       '#f
                       '"Illegal module syntax"
                       _%path244291%_)))))
        (gx#call-with-input-source-file _%path244291%_ _%read-e244298%_))))
  (define gx#core-read-module-package
    (lambda (_%path244239%_ _%pre244240%_ _%ns244241%_)
      (letrec ((_%string-e244243%_
                (lambda (_%e244286%_)
                  (if (symbol? _%e244286%_)
                      (##symbol->string _%e244286%_)
                      (if (string? _%e244286%_)
                          _%e244286%_
                          (gx#raise-syntax-error
                           '#f
                           '"Malformed package info; unexpected datum"
                           _%e244286%_))))))
        (let _%lp244245%_ ((_%dir244247%_ (path-directory _%path244239%_))
                           (_%pkg-path244248%_ '()))
          (let ((_%gerbil.pkg244250%_
                 (path-expand '"gerbil.pkg" _%dir244247%_)))
            (if (##file-exists? _%gerbil.pkg244250%_)
                (let ((_%plist244252%_
                       (gx#core-library-package-plist__% _%dir244247%_ '#t)))
                  (if (null? _%plist244252%_)
                      (let ((_%pkg244255%_
                             (if (null? _%pkg-path244248%_)
                                 '#f
                                 (##fast-call
                                  __string-join
                                  _%pkg-path244248%_
                                  '"/"))))
                        (values _%pre244240%_ _%ns244241%_ _%pkg244255%_))
                      (if (list? _%plist244252%_)
                          (let* ((_%root244258%_
                                  (##fast-call
                                   pgetq__0
                                   'package:
                                   _%plist244252%_))
                                 (_%pkg244262%_
                                  (let ((_%pkg-path244260%_
                                         (if _%root244258%_
                                             (cons (_%string-e244243%_
                                                    _%root244258%_)
                                                   _%pkg-path244248%_)
                                             _%pkg-path244248%_)))
                                    (if (null? _%pkg-path244260%_)
                                        '#f
                                        (##fast-call
                                         __string-join
                                         _%pkg-path244260%_
                                         '"/"))))
                                 (_%ns244269%_
                                  (let ((_%ns244267%_
                                         (let ((_%$e244264%_ _%ns244241%_))
                                           (if _%$e244264%_
                                               _%$e244264%_
                                               (##fast-call
                                                pgetq__0
                                                'namespace:
                                                _%plist244252%_)))))
                                    (if _%ns244267%_
                                        (_%string-e244243%_ _%ns244267%_)
                                        '#f)))
                                 (_%pre244274%_
                                  (let ((_%$e244271%_ _%pre244240%_))
                                    (if _%$e244271%_
                                        _%$e244271%_
                                        (##fast-call
                                         pgetq__0
                                         'prelude:
                                         _%plist244252%_)))))
                            (values _%pre244274%_ _%ns244269%_ _%pkg244262%_))
                          (gx#raise-syntax-error
                           '#f
                           '"Malformed package info; unexpected datum"
                           _%plist244252%_))))
                (let ((_%dir*244278%_
                       (path-strip-trailing-directory-separator
                        _%dir244247%_)))
                  (if (or (##fast-call __string-empty? _%dir*244278%_)
                          (equal? _%dir244247%_ _%dir*244278%_))
                      (values _%pre244240%_ _%ns244241%_ '#f)
                      (let ((_%xpath244283%_
                             (path-strip-directory _%dir*244278%_))
                            (_%xdir244284%_ (path-directory _%dir*244278%_)))
                        (_%lp244245%_
                         _%xdir244284%_
                         (cons _%xpath244283%_ _%pkg-path244248%_)))))))))))
  (define gx#core-module-path->namespace
    (lambda (_%path244237%_)
      (path-strip-extension (path-strip-directory _%path244237%_))))
  (define gx#core-module-path->id
    (lambda (_%path244235%_)
      (##string->symbol (gx#core-module-path->namespace _%path244235%_))))
  (define gx#core-resolve-module-path__%
    (lambda (_%stx-path244214%_ _%rel244215%_)
      (let* ((_%path244217%_ (##fast-call gx#stx-e _%stx-path244214%_))
             (_%path244219%_
              (if (##fast-call __string-empty? (path-extension _%path244217%_))
                  (string-append _%path244217%_ '".ss")
                  _%path244217%_)))
        (##fast-call
         gx#core-resolve-path__%
         _%path244219%_
         (let ((_%$e244222%_ (##fast-call gx#stx-source _%stx-path244214%_)))
           (if _%$e244222%_ _%$e244222%_ _%rel244215%_))))))
  (define gx#core-resolve-module-path__0
    (lambda (_%stx-path244228%_)
      (let ((_%rel244230%_ '#f))
        (gx#core-resolve-module-path__% _%stx-path244228%_ _%rel244230%_))))
  (define gx#core-resolve-module-path
    (lambda (_g245936_ #!optional (_g245937_ '#!missing-argument))
      (cond ((##eq? _g245937_ '#!missing-argument)
             (gx#core-resolve-module-path__0 _g245936_))
            (else (gx#core-resolve-module-path__% _g245936_ _g245937_)))))
  (define gx#core-resolve-library-module-path__%
    (lambda (_%libpath244088%_ _%fetch?244089%_)
      (let* ((_%spath244091%_
              (symbol->string (##fast-call gx#stx-e _%libpath244088%_)))
             (_%spath244093%_
              (substring _%spath244091%_ '1 (##string-length _%spath244091%_)))
             (_%ext244095%_ (path-extension _%spath244093%_))
             (_%ssi244097%_
              (if (##fast-call __string-empty? _%ext244095%_)
                  (##string-append _%spath244093%_ '".ssi")
                  (##string-append
                   (path-strip-extension _%spath244093%_)
                   '".ssi")))
             (_%srcs244101%_
              (if (##fast-call __string-empty? _%ext244095%_)
                  (map (lambda (_%ext244099%_)
                         (string-append _%spath244093%_ _%ext244099%_))
                       '(".ss" ".sld" ".scm"))
                  (cons _%spath244093%_ '()))))
        (let _%lp244104%_ ((_%rest244106%_ (##fast-call load-path)))
          (let* ((_%$%rest244107244116%_ _%rest244106%_)
                 (_%$%E244110244120%_
                  (lambda ()
                    (error '"No clause matching"
                           _%$%rest244107244116%_
                           '([dir . rest])
                           '([]))
                    '#!void)))
            (let ((_%$%K244112244191%_
                   (lambda (_%rest244131%_ _%dir244132%_)
                     (letrec ((_%resolve244134%_
                               (lambda (_%ssi244147%_ _%srcs244148%_)
                                 (let ((_%compiled-path244150%_
                                        (path-expand
                                         _%ssi244147%_
                                         _%dir244132%_)))
                                   (if (##file-exists? _%compiled-path244150%_)
                                       (path-normalize _%compiled-path244150%_)
                                       (let _%lpr244152%_ ((_%rest-src244154%_
                                                            _%srcs244148%_))
                                         (let* ((_%$%rest-src244155244163%_
                                                 _%rest-src244154%_)
                                                (_%$%else244157244171%_
                                                 (lambda ()
                                                   (_%lp244104%_
                                                    _%rest244131%_)))
                                                (_%$%K244159244179%_
                                                 (lambda (_%rest-src244174%_
                                                          _%src244175%_)
                                                   (let ((_%src-path244177%_
                                                          (path-expand
                                                           _%src244175%_
                                                           _%dir244132%_)))
                                                     (if (##file-exists?
                                                          _%src-path244177%_)
                                                         (path-normalize
                                                          _%src-path244177%_)
                                                         (_%lpr244152%_
                                                          _%rest-src244174%_))))))
                                           (if (pair? _%$%rest-src244155244163%_)
                                               (let ((_%$%hd244160244182%_
                                                      (##car _%$%rest-src244155244163%_))
                                                     (_%$%tl244161244184%_
                                                      (##cdr _%$%rest-src244155244163%_)))
                                                 (let* ((_%src244187%_
                                                         _%$%hd244160244182%_)
                                                        (_%rest-src244189%_
                                                         _%$%tl244161244184%_))
                                                   (_%$%K244159244179%_
                                                    _%rest-src244189%_
                                                    _%src244187%_)))
                                               (_%$%else244157244171%_)))))))))
                       (let ((_%$e244136%_
                              (gx#core-library-package-path-prefix
                               _%dir244132%_)))
                         (if _%$e244136%_
                             (let ((_%prefix244139%_ _%$e244136%_))
                               (if (##string-prefix?
                                    _%prefix244139%_
                                    _%spath244093%_)
                                   (let ((_%ssi244143%_
                                          (substring
                                           _%ssi244097%_
                                           (##string-length _%prefix244139%_)
                                           (##string-length _%ssi244097%_)))
                                         (_%srcs244144%_
                                          (map (lambda (_%src244141%_)
                                                 (substring
                                                  _%src244141%_
                                                  (##string-length
                                                   _%prefix244139%_)
                                                  (string-length
                                                   _%src244141%_)))
                                               _%srcs244101%_)))
                                     (_%resolve244134%_
                                      _%ssi244143%_
                                      _%srcs244144%_))
                                   (_%lp244104%_ _%rest244131%_)))
                             (_%resolve244134%_
                              _%ssi244097%_
                              _%srcs244101%_))))))
                  (_%$%K244111244125%_
                   (lambda ()
                     (if (and _%fetch?244089%_
                              (##fast-call
                               fetch-library-module
                               (path-strip-extension _%ssi244097%_)
                               '#t))
                         (gx#core-resolve-library-module-path__%
                          _%libpath244088%_
                          '#f)
                         (gx#raise-syntax-error
                          '#f
                          '"cannot find library module"
                          _%libpath244088%_)))))
              (let ((_%$%try-match244109244128%_
                     (lambda ()
                       (if (null? _%$%rest244107244116%_)
                           (_%$%K244111244125%_)
                           (_%$%E244110244120%_)))))
                (if (pair? _%$%rest244107244116%_)
                    (let ((_%$%tl244114244196%_ (##cdr _%$%rest244107244116%_))
                          (_%$%hd244113244194%_
                           (##car _%$%rest244107244116%_)))
                      (let ((_%dir244199%_ _%$%hd244113244194%_)
                            (_%rest244201%_ _%$%tl244114244196%_))
                        (_%$%K244112244191%_ _%rest244201%_ _%dir244199%_)))
                    (_%$%try-match244109244128%_)))))))))
  (define gx#core-resolve-library-module-path__0
    (lambda (_%libpath244206%_)
      (let ((_%fetch?244208%_ '#t))
        (gx#core-resolve-library-module-path__%
         _%libpath244206%_
         _%fetch?244208%_))))
  (define gx#core-resolve-library-module-path
    (lambda (_g245938_ #!optional (_g245939_ '#!missing-argument))
      (cond ((##eq? _g245939_ '#!missing-argument)
             (gx#core-resolve-library-module-path__0 _g245938_))
            (else
             (gx#core-resolve-library-module-path__% _g245938_ _g245939_)))))
  (define gx#core-resolve-library-relative-module-path
    (lambda (_%modpath244055%_)
      (letrec ((_%resolve244057%_
                (lambda (_%path244078%_ _%base244079%_)
                  (let ((_%$e244081%_
                         (##fast-call string-rindex__0 _%base244079%_ '#\/)))
                    (if _%$e244081%_
                        (let ((_%idx244084%_ _%$e244081%_))
                          (gx#core-resolve-library-module-path__0
                           (##string->symbol
                            (string-append
                             '":"
                             (substring _%base244079%_ '0 _%idx244084%_)
                             '"/"
                             _%path244078%_))))
                        (gx#core-resolve-library-module-path__0
                         (##string->symbol
                          (string-append '":" _%path244078%_))))))))
        (let ((_%spath244059%_
               (symbol->string (##fast-call gx#stx-e _%modpath244055%_)))
              (_%mod244060%_
               (##fast-call
                gx#core-context-top__%
                (gx#current-expander-context)
                gx#module-context?)))
          (if _%mod244060%_
              '#!void
              (gx#raise-syntax-error
               '#f
               '"cannot resolve relative module path; not in module context"
               _%modpath244055%_))
          (let ((_%mpath244062%_
                 (symbol->string
                  (##structure-ref
                   _%mod244060%_
                   '1
                   gx#expander-context::t
                   '#f))))
            (let _%lp244064%_ ((_%spath244066%_ _%spath244059%_)
                               (_%mpath244067%_ _%mpath244062%_))
              (if (string-prefix? '"../" _%spath244066%_)
                  (let ((_%$e244070%_
                         (##fast-call string-rindex__0 _%mpath244067%_ '#\/)))
                    (if _%$e244070%_
                        (let ((_%idx244073%_ _%$e244070%_))
                          (_%lp244064%_
                           (substring
                            _%spath244066%_
                            '3
                            (string-length _%spath244066%_))
                           (substring _%mpath244067%_ '0 _%idx244073%_)))
                        (gx#raise-syntax-error
                         '#f
                         '"cannot resolve relative module path; illegal traversal"
                         _%modpath244055%_)))
                  (if (string-prefix? '"./" _%spath244066%_)
                      (_%lp244064%_
                       (substring
                        _%spath244066%_
                        '2
                        (string-length _%spath244066%_))
                       _%mpath244067%_)
                      (_%resolve244057%_
                       _%spath244066%_
                       _%mpath244067%_)))))))))
  (define gx#core-library-package-path-prefix
    (lambda (_%dir244047%_)
      (let ((_%$e244049%_
             (##fast-call
              pgetq__0
              'package:
              (gx#core-library-package-plist__0 _%dir244047%_))))
        (if _%$e244049%_
            (let ((_%pkg244052%_ _%$e244049%_))
              (##string-append (symbol->string _%pkg244052%_) '"/"))
            '#f))))
  (define gx#core-library-package-plist__%
    (lambda (_%dir244017%_ _%exists?244018%_)
      (let ((_%$e244020%_
             (##fast-call hash-get gx#__module-pkg-cache _%dir244017%_)))
        (if _%$e244020%_
            _%$e244020%_
            (let* ((_%gerbil.pkg244024%_
                    (path-expand '"gerbil.pkg" _%dir244017%_))
                   (_%plist244034%_
                    (if (or _%exists?244018%_
                            (##file-exists? _%gerbil.pkg244024%_))
                        (let ((_%e244029%_
                               (gx#call-with-input-source-file
                                _%gerbil.pkg244024%_
                                read)))
                          (if (eof-object? _%e244029%_)
                              '()
                              (if (list? _%e244029%_)
                                  _%e244029%_
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Malformed package info; unexpected datum"
                                   _%gerbil.pkg244024%_
                                   _%e244029%_))))
                        '())))
              (##fast-call
               hash-put!
               gx#__module-pkg-cache
               _%dir244017%_
               _%plist244034%_)
              _%plist244034%_)))))
  (define gx#core-library-package-plist__0
    (lambda (_%dir244040%_)
      (let ((_%exists?244042%_ '#f))
        (gx#core-library-package-plist__% _%dir244040%_ _%exists?244042%_))))
  (define gx#core-library-package-plist
    (lambda (_g245940_ #!optional (_g245941_ '#!missing-argument))
      (cond ((##eq? _g245941_ '#!missing-argument)
             (gx#core-library-package-plist__0 _g245940_))
            (else (gx#core-library-package-plist__% _g245940_ _g245941_)))))
  (define gx#core-library-module-path?
    (lambda (_%stx244014%_) (gx#core-special-module-path? _%stx244014%_ '#\:)))
  (define gx#core-library-relative-module-path?
    (lambda (_%stx244012%_) (gx#core-special-module-path? _%stx244012%_ '#\.)))
  (define gx#core-special-module-path?
    (lambda (_%stx244007%_ _%char244008%_)
      (if (##fast-call gx#identifier? _%stx244007%_)
          (if (##fast-call
               interned-symbol?
               (##fast-call gx#stx-e _%stx244007%_))
              (let ((_%str244010%_
                     (symbol->string (##fast-call gx#stx-e _%stx244007%_))))
                (if (##fx> (##string-length _%str244010%_) '1)
                    (eq? (if (##fx< '0 (##string-length _%str244010%_))
                             (##string-ref _%str244010%_ '0)
                             (string-ref _%str244010%_ '0))
                         _%char244008%_)
                    '#f))
              '#f)
          '#f)))
  (define gx#core-bound-prelude?
    (lambda (_%stx244001%_)
      (##fast-call
       gx#core-bound-identifier?__%
       _%stx244001%_
       (lambda (_%$%g244002244004%_)
         (##fast-call
          gx#expander-binding?__%
          _%$%g244002244004%_
          gx#prelude-context?)))))
  (define gx#core-bound-module?
    (lambda (_%stx243995%_)
      (##fast-call
       gx#core-bound-identifier?__%
       _%stx243995%_
       (lambda (_%$%g243996243998%_)
         (##fast-call
          gx#expander-binding?__%
          _%$%g243996243998%_
          gx#module-context?)))))
  (define gx#core-bound-module-prelude?
    (lambda (_%stx243982%_)
      (letrec ((_%module-prelude?243984%_
                (lambda (_%e243990%_)
                  (let ((_%$e243992%_
                         (##structure-instance-of?
                          _%e243990%_
                          'gx#module-context::t)))
                    (if _%$e243992%_
                        _%$e243992%_
                        (##structure-instance-of?
                         _%e243990%_
                         'gx#prelude-context::t))))))
        (##fast-call
         gx#core-bound-identifier?__%
         _%stx243982%_
         (lambda (_%$%g243985243987%_)
           (##fast-call
            gx#expander-binding?__%
            _%$%g243985243987%_
            _%module-prelude?243984%_))))))
  (define gx#core-bind-import!__%
    (lambda (_%in243913%_ _%ctx243914%_ _%force-weak?243915%_)
      (let* ((_%$%in243916243925%_ _%in243913%_)
             (_%$%E243918243928%_
              (lambda ()
                (error '"No clause matching"
                       _%$%in243916243925%_
                       '((module-import source key phi weak?)))
                '#!void))
             (_%$%K243919243941%_
              (lambda (_%weak?243931%_
                       _%phi243932%_
                       _%key243933%_
                       _%source243934%_)
                (##fast-call
                 gx#core-bind!__%
                 _%key243933%_
                 (let* ((_%e243936%_
                         (gx#core-resolve-module-export _%source243934%_))
                        (__obj245920
                         (##structure
                          gx#import-binding::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                   (##fast-call
                    gx#import-binding:::init!
                    __obj245920
                    (##unchecked-structure-ref _%e243936%_ '1 '#f '#f)
                    _%key243933%_
                    _%phi243932%_
                    _%e243936%_
                    (##unchecked-structure-ref _%source243934%_ '1 '#f '#f)
                    (let ((_%$e243938%_ _%force-weak?243915%_))
                      (if _%$e243938%_ _%$e243938%_ _%weak?243931%_)))
                   __obj245920)
                 gx#core-context-rebind?
                 _%phi243932%_
                 _%ctx243914%_))))
        (if (##structure-direct-instance-of?
             _%$%in243916243925%_
             'gx#module-import::t)
            (let* ((_%$%e243920243944%_
                    (##unchecked-structure-ref
                     _%$%in243916243925%_
                     '1
                     '#f
                     '#f))
                   (_%source243947%_ _%$%e243920243944%_)
                   (_%$%e243921243949%_
                    (##unchecked-structure-ref
                     _%$%in243916243925%_
                     '2
                     '#f
                     '#f))
                   (_%key243952%_ _%$%e243921243949%_)
                   (_%$%e243922243954%_
                    (##unchecked-structure-ref
                     _%$%in243916243925%_
                     '3
                     '#f
                     '#f))
                   (_%phi243957%_ _%$%e243922243954%_)
                   (_%$%e243923243959%_
                    (##unchecked-structure-ref
                     _%$%in243916243925%_
                     '4
                     '#f
                     '#f))
                   (_%weak?243962%_ _%$%e243923243959%_))
              (_%$%K243919243941%_
               _%weak?243962%_
               _%phi243957%_
               _%key243952%_
               _%source243947%_))
            (_%$%E243918243928%_)))))
  (define gx#core-bind-import!__0
    (lambda (_%in243967%_)
      (let* ((_%ctx243969%_ (gx#current-expander-context))
             (_%force-weak?243971%_ '#f))
        (gx#core-bind-import!__%
         _%in243967%_
         _%ctx243969%_
         _%force-weak?243971%_))))
  (define gx#core-bind-import!__1
    (lambda (_%in243973%_ _%ctx243974%_)
      (let ((_%force-weak?243976%_ '#f))
        (gx#core-bind-import!__%
         _%in243973%_
         _%ctx243974%_
         _%force-weak?243976%_))))
  (define gx#core-bind-import!
    (lambda (_g245942_
             #!optional
             (_g245943_ '#!missing-argument)
             (_g245944_ '#!missing-argument))
      (cond ((##eq? _g245943_ '#!missing-argument)
             (gx#core-bind-import!__0 _g245942_))
            ((##eq? _g245944_ '#!missing-argument)
             (gx#core-bind-import!__1 _g245942_ _g245943_))
            (else (gx#core-bind-import!__% _g245942_ _g245943_ _g245944_)))))
  (define gx#core-bind-weak-import!__%
    (lambda (_%in243899%_ _%ctx243900%_)
      (gx#core-bind-import!__% _%in243899%_ _%ctx243900%_ '#t)))
  (define gx#core-bind-weak-import!__0
    (lambda (_%in243905%_)
      (let ((_%ctx243907%_ (gx#current-expander-context)))
        (gx#core-bind-weak-import!__% _%in243905%_ _%ctx243907%_))))
  (define gx#core-bind-weak-import!
    (lambda (_g245945_ #!optional (_g245946_ '#!missing-argument))
      (cond ((##eq? _g245946_ '#!missing-argument)
             (gx#core-bind-weak-import!__0 _g245945_))
            (else (gx#core-bind-weak-import!__% _g245945_ _g245946_)))))
  (define gx#core-resolve-module-export
    (lambda (_%out243792%_)
      (letrec ((_%subst243794%_
                (lambda (_%key243839%_)
                  (let* ((_%$%key243840243848%_ _%key243839%_)
                         (_%$%else243842243856%_ (lambda () _%key243839%_))
                         (_%$%K243844243886%_
                          (lambda (_%mark243859%_ _%id243860%_)
                            (let* ((_%$%mark243861243867%_ _%mark243859%_)
                                   (_%$%E243863243870%_
                                    (lambda ()
                                      (error '"No clause matching"
                                             _%$%mark243861243867%_
                                             '((expander-mark subst)))
                                      '#!void))
                                   (_%$%K243864243878%_
                                    (lambda (_%subst243873%_)
                                      (let ((_%$e243875%_
                                             (if _%subst243873%_
                                                 (##fast-call
                                                  hash-get
                                                  _%subst243873%_
                                                  _%id243860%_)
                                                 '#f)))
                                        (if _%$e243875%_
                                            _%$e243875%_
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Illegal key; missing substitution"
                                             _%key243839%_))))))
                              (if (##structure-instance-of?
                                   _%$%mark243861243867%_
                                   'gx#expander-mark::t)
                                  (let* ((_%$%e243865243881%_
                                          (##unchecked-structure-ref
                                           _%$%mark243861243867%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%subst243884%_ _%$%e243865243881%_))
                                    (_%$%K243864243878%_ _%subst243884%_))
                                  (_%$%E243863243870%_))))))
                    (if (pair? _%$%key243840243848%_)
                        (let ((_%$%hd243845243889%_
                               (##car _%$%key243840243848%_))
                              (_%$%tl243846243891%_
                               (##cdr _%$%key243840243848%_)))
                          (let* ((_%id243894%_ _%$%hd243845243889%_)
                                 (_%mark243896%_ _%$%tl243846243891%_))
                            (_%$%K243844243886%_ _%mark243896%_ _%id243894%_)))
                        (_%$%else243842243856%_))))))
        (let* ((_%$%out243795243805%_ _%out243792%_)
               (_%$%E243797243808%_
                (lambda ()
                  (error '"No clause matching"
                         _%$%out243795243805%_
                         '((module-export ctx key phi _ _)))
                  '#!void))
               (_%$%K243798243815%_
                (lambda (_%phi243811%_ _%key243812%_ _%ctx243813%_)
                  (##fast-call
                   gx#core-context-resolve
                   (##fast-call
                    gx#core-context-shift
                    _%ctx243813%_
                    _%phi243811%_)
                   (_%subst243794%_ _%key243812%_)))))
          (if (##structure-direct-instance-of?
               _%$%out243795243805%_
               'gx#module-export::t)
              (let* ((_%$%e243799243818%_
                      (##unchecked-structure-ref
                       _%$%out243795243805%_
                       '1
                       '#f
                       '#f))
                     (_%ctx243821%_ _%$%e243799243818%_)
                     (_%$%e243800243823%_
                      (##unchecked-structure-ref
                       _%$%out243795243805%_
                       '2
                       '#f
                       '#f))
                     (_%key243826%_ _%$%e243800243823%_)
                     (_%$%e243801243828%_
                      (##unchecked-structure-ref
                       _%$%out243795243805%_
                       '3
                       '#f
                       '#f))
                     (_%phi243831%_ _%$%e243801243828%_)
                     (_%$%e243802243833%_
                      (##unchecked-structure-ref
                       _%$%out243795243805%_
                       '4
                       '#f
                       '#f))
                     (_%$%e243803243836%_
                      (##unchecked-structure-ref
                       _%$%out243795243805%_
                       '5
                       '#f
                       '#f)))
                (_%$%K243798243815%_
                 _%phi243831%_
                 _%key243826%_
                 _%ctx243821%_))
              (_%$%E243797243808%_))))))
  (define gx#core-module-export->import__%
    (lambda (_%out243718%_ _%rename243719%_ _%dphi243720%_)
      (let* ((_%$%out243721243731%_ _%out243718%_)
             (_%$%E243723243734%_
              (lambda ()
                (error '"No clause matching"
                       _%$%out243721243731%_
                       '((module-export ctx key phi name weak?)))
                '#!void))
             (_%$%K243724243746%_
              (lambda (_%weak?243737%_
                       _%name243738%_
                       _%phi243739%_
                       _%key243740%_
                       _%ctx243741%_)
                (##structure
                 gx#module-import::t
                 _%out243718%_
                 (let ((_%$e243743%_ _%rename243719%_))
                   (if _%$e243743%_ _%$e243743%_ _%name243738%_))
                 (fx+ _%phi243739%_ _%dphi243720%_)
                 _%weak?243737%_))))
        (if (##structure-direct-instance-of?
             _%$%out243721243731%_
             'gx#module-export::t)
            (let* ((_%$%e243725243749%_
                    (##unchecked-structure-ref
                     _%$%out243721243731%_
                     '1
                     '#f
                     '#f))
                   (_%ctx243752%_ _%$%e243725243749%_)
                   (_%$%e243726243754%_
                    (##unchecked-structure-ref
                     _%$%out243721243731%_
                     '2
                     '#f
                     '#f))
                   (_%key243757%_ _%$%e243726243754%_)
                   (_%$%e243727243759%_
                    (##unchecked-structure-ref
                     _%$%out243721243731%_
                     '3
                     '#f
                     '#f))
                   (_%phi243762%_ _%$%e243727243759%_)
                   (_%$%e243728243764%_
                    (##unchecked-structure-ref
                     _%$%out243721243731%_
                     '4
                     '#f
                     '#f))
                   (_%name243767%_ _%$%e243728243764%_)
                   (_%$%e243729243769%_
                    (##unchecked-structure-ref
                     _%$%out243721243731%_
                     '5
                     '#f
                     '#f))
                   (_%weak?243772%_ _%$%e243729243769%_))
              (_%$%K243724243746%_
               _%weak?243772%_
               _%name243767%_
               _%phi243762%_
               _%key243757%_
               _%ctx243752%_))
            (_%$%E243723243734%_)))))
  (define gx#core-module-export->import__0
    (lambda (_%out243777%_)
      (let* ((_%rename243779%_ '#f) (_%dphi243781%_ '0))
        (gx#core-module-export->import__%
         _%out243777%_
         _%rename243779%_
         _%dphi243781%_))))
  (define gx#core-module-export->import__1
    (lambda (_%out243783%_ _%rename243784%_)
      (let ((_%dphi243786%_ '0))
        (gx#core-module-export->import__%
         _%out243783%_
         _%rename243784%_
         _%dphi243786%_))))
  (define gx#core-module-export->import
    (lambda (_g245947_
             #!optional
             (_g245948_ '#!missing-argument)
             (_g245949_ '#!missing-argument))
      (cond ((##eq? _g245948_ '#!missing-argument)
             (gx#core-module-export->import__0 _g245947_))
            ((##eq? _g245949_ '#!missing-argument)
             (gx#core-module-export->import__1 _g245947_ _g245948_))
            (else
             (gx#core-module-export->import__%
              _g245947_
              _g245948_
              _g245949_)))))
  (define gx#core-expand-module%
    (lambda (_%stx243615%_)
      (letrec ((_%make-context243617%_
                (lambda (_%id243696%_)
                  (let* ((_%super243698%_ (gx#current-expander-context))
                         (_%bind-id243700%_
                          (##fast-call gx#stx-e _%id243696%_))
                         (_%mod-id243702%_
                          (if (##structure-instance-of?
                               _%super243698%_
                               'gx#module-context::t)
                              (make-symbol__1
                               (##unchecked-structure-ref
                                _%super243698%_
                                '1
                                '#f
                                '#f)
                               '"~"
                               _%bind-id243700%_)
                              _%bind-id243700%_))
                         (_%ns243704%_ (symbol->string _%mod-id243702%_))
                         (_%path243714%_
                          (if (##structure-instance-of?
                               _%super243698%_
                               'gx#module-context::t)
                              (let ((_%path243706%_
                                     (##unchecked-structure-ref
                                      _%super243698%_
                                      '7
                                      '#f
                                      '#f)))
                                (if (or (pair? _%path243706%_)
                                        (null? _%path243706%_))
                                    (cons _%bind-id243700%_ _%path243706%_)
                                    (if _%path243706%_
                                        (cons _%bind-id243700%_
                                              (cons _%path243706%_ '()))
                                        _%bind-id243700%_)))
                              _%bind-id243700%_))
                         (__obj245921
                          (##structure
                           gx#module-context::t
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f)))
                    (gx#module-context:::init!
                     __obj245921
                     _%mod-id243702%_
                     _%super243698%_
                     _%ns243704%_
                     _%path243714%_)
                    __obj245921)))
               (_%valid-module-id?243618%_
                (lambda (_%id243671%_)
                  (let* ((_%str243673%_ (symbol->string _%id243671%_))
                         (_%len243675%_ (##string-length _%str243673%_)))
                    (if (##fx>= _%len243675%_ '1)
                        (let _%loop243678%_ ((_%index243680%_
                                              (let ((_g245878_
                                                     (##string-length
                                                      _%str243673%_))
                                                    (_g245879_ '1))
                                                (let ((_g245880_
                                                       (##fx-? _g245878_
                                                               _g245879_)))
                                                  (if _g245880_
                                                      _g245880_
                                                      (fx- _g245878_
                                                           _g245879_))))))
                          (if (fx>= _%index243680%_ '0)
                              (let ((_%c243682%_
                                     (string-ref
                                      _%str243673%_
                                      _%index243680%_)))
                                (if (or (and (##char>=? _%c243682%_ '#\a)
                                             (##char<=? _%c243682%_ '#\z))
                                        (and (##char>=? _%c243682%_ '#\A)
                                             (##char<=? _%c243682%_ '#\Z))
                                        (and (##char>=? _%c243682%_ '#\0)
                                             (##char<=? _%c243682%_ '#\9))
                                        (##char=? _%c243682%_ '#\_)
                                        (##char=? _%c243682%_ '#\-))
                                    (_%loop243678%_ (fx- _%index243680%_ '1))
                                    '#f))
                              '#t))
                        '#f)))))
        (let* ((_%$%e243619243629%_ _%stx243615%_)
               (_%$%E243621243633%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e243619243629%_)))
               (_%$%E243620243667%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e243619243629%_)
                      (let ((_%$%e243622243637%_
                             (##fast-call gx#syntax-e _%$%e243619243629%_)))
                        (let ((_%$%hd243623243640%_
                               (##car _%$%e243622243637%_))
                              (_%$%tl243624243642%_
                               (##cdr _%$%e243622243637%_)))
                          (if (##fast-call gx#stx-pair? _%$%tl243624243642%_)
                              (let ((_%$%e243625243645%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl243624243642%_)))
                                (let ((_%$%hd243626243648%_
                                       (##car _%$%e243625243645%_))
                                      (_%$%tl243627243650%_
                                       (##cdr _%$%e243625243645%_)))
                                  (let* ((_%id243653%_ _%$%hd243626243648%_)
                                         (_%body243655%_ _%$%tl243627243650%_))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%id243653%_)
                                             (##fast-call
                                              gx#stx-list?
                                              _%body243655%_))
                                        (if (_%valid-module-id?243618%_
                                             (##fast-call
                                              gx#stx-e
                                              (##fast-call
                                               gx#datum->syntax__0
                                               '#f
                                               'id)))
                                            (let* ((_%ctx243657%_
                                                    (_%make-context243617%_
                                                     _%id243653%_))
                                                   (_%body243659%_
                                                    (gx#core-expand-module-begin
                                                     _%body243655%_
                                                     _%ctx243657%_))
                                                   (_%body243661%_
                                                    (##fast-call
                                                     gx#core-quote-syntax__1
                                                     (##fast-call
                                                      gx#core-cons
                                                      '%#begin
                                                      _%body243659%_)
                                                     (##fast-call
                                                      gx#stx-source
                                                      _%stx243615%_))))
                                              (##unchecked-structure-set!
                                               _%ctx243657%_
                                               (##fast-call
                                                make-atomic-promise
                                                (lambda ()
                                                  (##fast-call
                                                   gx#eval-syntax*
                                                   _%body243661%_)))
                                               '10
                                               '#f
                                               '#f)
                                              (##unchecked-structure-set!
                                               _%ctx243657%_
                                               _%body243661%_
                                               '11
                                               '#f
                                               '#f)
                                              (##fast-call
                                               gx#core-bind-syntax!__0
                                               _%id243653%_
                                               _%ctx243657%_)
                                              (let ((_%super243665%_
                                                     (##unchecked-structure-ref
                                                      _%ctx243657%_
                                                      '3
                                                      '#f
                                                      '#f)))
                                                (if (##structure-instance-of?
                                                     _%super243665%_
                                                     'gx#module-context::t)
                                                    (##unchecked-structure-set!
                                                     _%super243665%_
                                                     (cons _%ctx243657%_
                                                           (##unchecked-structure-ref
                                                            _%super243665%_
                                                            '12
                                                            '#f
                                                            '#f))
                                                     '12
                                                     '#f
                                                     '#f)
                                                    '#!void))
                                              (##fast-call
                                               gx#core-quote-syntax__1
                                               (gx#core-list
                                                '%#module
                                                (##fast-call
                                                 gx#core-quote-syntax__0
                                                 _%id243653%_)
                                                _%body243661%_)
                                               (##fast-call
                                                gx#stx-source
                                                _%stx243615%_)))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"invalid module id; allowed characters are A-Z,a-z,0-9,_,-"
                                             _%stx243615%_
                                             (##fast-call
                                              gx#datum->syntax__0
                                              '#f
                                              'id)))
                                        (_%$%E243621243633%_)))))
                              (_%$%E243621243633%_))))
                      (_%$%E243621243633%_)))))
          (_%$%E243620243667%_)))))
  (define gx#core-expand-module-begin
    (lambda (_%body243579%_ _%ctx243580%_)
      (##fast-call
       call-with-parameters__1
       (lambda ()
         (##fast-call
          call-with-parameters__1
          (lambda ()
            (##fast-call
             call-with-parameters__1
             (lambda ()
               (gx#core-bind-feature!__1 'gerbil-module '#t)
               (let* ((_%stx243585%_
                       (##fast-call
                        gx#core-expand-head
                        (cons '%%begin-module _%body243579%_)))
                      (_%$%e243586243593%_ _%stx243585%_)
                      (_%$%E243588243597%_
                       (lambda ()
                         (gx#raise-syntax-error
                          '#f
                          '"Illegal module body expansion"
                          _%stx243585%_)))
                      (_%$%E243587243611%_
                       (lambda ()
                         (if (##fast-call gx#stx-pair? _%$%e243586243593%_)
                             (let ((_%$%e243589243601%_
                                    (##fast-call
                                     gx#syntax-e
                                     _%$%e243586243593%_)))
                               (let ((_%$%hd243590243604%_
                                      (##car _%$%e243589243601%_))
                                     (_%$%tl243591243606%_
                                      (##cdr _%$%e243589243601%_)))
                                 (if (and (##fast-call
                                           gx#identifier?
                                           _%$%hd243590243604%_)
                                          (##fast-call
                                           gx#core-identifier=?
                                           _%$%hd243590243604%_
                                           '%#begin-module))
                                     (let ((_%body243609%_
                                            _%$%tl243591243606%_))
                                       (if (##fast-call
                                            gx#sealed-syntax?
                                            _%stx243585%_)
                                           _%body243609%_
                                           (gx#core-expand-module-body
                                            _%body243609%_)))
                                     (_%$%E243588243597%_))))
                             (_%$%E243588243597%_)))))
                 (_%$%E243587243611%_)))
             gx#current-expander-phi
             '0))
          gx#current-expander-context
          _%ctx243580%_))
       gx#current-local-index
       (##fast-call gx#make-local-index))))
  (define gx#core-expand-module-body
    (lambda (_%body243225%_)
      (letrec* ((_%pending-types243227%_ '())
                (_%expand-special243230%_
                 (lambda (_%hd243361%_ _%K243362%_ _%rest243363%_ _%r243364%_)
                   (let* ((_%$%e243365243415%_ _%hd243361%_)
                          (_%$%E243410243419%_
                           (lambda ()
                             (_%K243362%_
                              _%rest243363%_
                              (cons (##fast-call
                                     gx#core-expand-top
                                     _%hd243361%_)
                                    _%r243364%_))))
                          (_%$%E243400243431%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e243365243415%_)
                                 (let ((_%$%e243411243423%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e243365243415%_)))
                                   (let ((_%$%hd243412243426%_
                                          (##car _%$%e243411243423%_))
                                         (_%$%tl243413243428%_
                                          (##cdr _%$%e243411243423%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd243412243426%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd243412243426%_
                                               '%#export))
                                         (_%K243362%_
                                          _%rest243363%_
                                          (cons _%hd243361%_ _%r243364%_))
                                         (_%$%E243410243419%_))))
                                 (_%$%E243410243419%_))))
                          (_%$%E243387243467%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e243365243415%_)
                                 (let ((_%$%e243401243435%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e243365243415%_)))
                                   (let ((_%$%hd243402243438%_
                                          (##car _%$%e243401243435%_))
                                         (_%$%tl243403243440%_
                                          (##cdr _%$%e243401243435%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd243402243438%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd243402243438%_
                                               '%#define-runtime))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl243403243440%_)
                                             (let ((_%$%e243404243443%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl243403243440%_)))
                                               (let ((_%$%hd243405243446%_
                                                      (##car _%$%e243404243443%_))
                                                     (_%$%tl243406243448%_
                                                      (##cdr _%$%e243404243443%_)))
                                                 (let ((_%id243451%_
                                                        _%$%hd243405243446%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl243406243448%_)
                                                       (let ((_%$%e243407243453%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl243406243448%_)))
                                                         (let ((_%$%hd243408243456%_
                                                                (##car _%$%e243407243453%_))
                                                               (_%$%tl243409243458%_
                                                                (##cdr _%$%e243407243453%_)))
                                                           (let* ((_%eid243461%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd243408243456%_)
                          (_%props243463%_ _%$%tl243409243458%_))
                     (if (and (##fast-call gx#identifier? _%id243451%_)
                              (##fast-call gx#identifier? _%eid243461%_)
                              (##fast-call gx#stx-list? _%props243463%_)
                              (not (##fast-call gx#stx-null? _%props243463%_)))
                         (let ((_%head243465%_
                                (##fast-call
                                 gx#core-expand-top
                                 (##fast-call
                                  gx#core-cons
                                  '%#define-runtime
                                  (cons _%id243451%_
                                        (cons _%eid243461%_ '()))))))
                           (set! _%pending-types243227%_
                                 (##fast-call
                                  gx#core-bind-head-properties!__%
                                  (##fast-call
                                   gx#resolve-identifier__0
                                   _%id243451%_)
                                  _%props243463%_
                                  _%pending-types243227%_
                                  '#t))
                           (_%K243362%_
                            _%rest243363%_
                            (cons _%head243465%_ _%r243364%_)))
                         (_%$%E243400243431%_)))))
               (_%$%E243400243431%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E243400243431%_))
                                         (_%$%E243400243431%_))))
                                 (_%$%E243400243431%_))))
                          (_%$%E243377243509%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e243365243415%_)
                                 (let ((_%$%e243388243471%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e243365243415%_)))
                                   (let ((_%$%hd243389243474%_
                                          (##car _%$%e243388243471%_))
                                         (_%$%tl243390243476%_
                                          (##cdr _%$%e243388243471%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd243389243474%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd243389243474%_
                                               '%#bind-runtime-properties!))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl243390243476%_)
                                             (let ((_%$%e243391243479%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl243390243476%_)))
                                               (let ((_%$%hd243392243482%_
                                                      (##car _%$%e243391243479%_))
                                                     (_%$%tl243393243484%_
                                                      (##cdr _%$%e243391243479%_)))
                                                 (if (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd243392243482%_)
                                                     (let ((_%$%e243397243487%_
                                                            (##fast-call
                                                             gx#syntax-e
                                                             _%$%hd243392243482%_)))
                                                       (let ((_%$%hd243398243490%_
                                                              (##car _%$%e243397243487%_))
                                                             (_%$%tl243399243492%_
                                                              (##cdr _%$%e243397243487%_)))
                                                         (let ((_%id243495%_
                                                                _%$%hd243398243490%_))
                                                           (if (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl243399243492%_)
                                                               (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#stx-pair?
                            _%$%tl243393243484%_)
                           (let ((_%$%e243394243497%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl243393243484%_)))
                             (let ((_%$%hd243395243500%_
                                    (##car _%$%e243394243497%_))
                                   (_%$%tl243396243502%_
                                    (##cdr _%$%e243394243497%_)))
                               (let ((_%props243505%_ _%$%hd243395243500%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl243396243502%_)
                                     (let ((_%bind243507%_
                                            (##fast-call
                                             gx#resolve-identifier__0
                                             _%id243495%_)))
                                       (set! _%pending-types243227%_
                                             (##fast-call
                                              gx#core-bind-head-properties!__0
                                              _%bind243507%_
                                              _%props243505%_
                                              _%pending-types243227%_))
                                       (_%K243362%_
                                        _%rest243363%_
                                        _%r243364%_))
                                     (_%$%E243387243467%_)))))
                           (_%$%E243387243467%_))
                       (_%$%E243387243467%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E243387243467%_))))
                                             (_%$%E243387243467%_))
                                         (_%$%E243387243467%_))))
                                 (_%$%E243387243467%_))))
                          (_%$%E243367243541%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e243365243415%_)
                                 (let ((_%$%e243378243513%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e243365243415%_)))
                                   (let ((_%$%hd243379243516%_
                                          (##car _%$%e243378243513%_))
                                         (_%$%tl243380243518%_
                                          (##cdr _%$%e243378243513%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd243379243516%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd243379243516%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl243380243518%_)
                                             (let ((_%$%e243381243521%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl243380243518%_)))
                                               (let ((_%$%hd243382243524%_
                                                      (##car _%$%e243381243521%_))
                                                     (_%$%tl243383243526%_
                                                      (##cdr _%$%e243381243521%_)))
                                                 (let ((_%hd-bind243529%_
                                                        _%$%hd243382243524%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl243383243526%_)
                                                       (let ((_%$%e243384243531%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl243383243526%_)))
                                                         (let ((_%$%hd243385243534%_
                                                                (##car _%$%e243384243531%_))
                                                               (_%$%tl243386243536%_
                                                                (##cdr _%$%e243384243531%_)))
                                                           (let ((_%expr243539%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd243385243534%_))
                     (if (##fast-call gx#stx-null? _%$%tl243386243536%_)
                         (if (##fast-call
                              gx#core-bind-values?
                              _%hd-bind243529%_)
                             (begin
                               (##fast-call
                                gx#core-bind-values!__0
                                _%hd-bind243529%_)
                               (_%K243362%_
                                _%rest243363%_
                                (cons _%hd243361%_ _%r243364%_)))
                             (_%$%E243377243509%_))
                         (_%$%E243377243509%_)))))
               (_%$%E243377243509%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E243377243509%_))
                                         (_%$%E243377243509%_))))
                                 (_%$%E243377243509%_))))
                          (_%$%E243366243575%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e243365243415%_)
                                 (let ((_%$%e243368243545%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e243365243415%_)))
                                   (let ((_%$%hd243369243548%_
                                          (##car _%$%e243368243545%_))
                                         (_%$%tl243370243550%_
                                          (##cdr _%$%e243368243545%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd243369243548%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd243369243548%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl243370243550%_)
                                             (let ((_%$%e243371243553%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl243370243550%_)))
                                               (let ((_%$%hd243372243556%_
                                                      (##car _%$%e243371243553%_))
                                                     (_%$%tl243373243558%_
                                                      (##cdr _%$%e243371243553%_)))
                                                 (let ((_%hd-bind243561%_
                                                        _%$%hd243372243556%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl243373243558%_)
                                                       (let ((_%$%e243374243563%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl243373243558%_)))
                                                         (let ((_%$%hd243375243566%_
                                                                (##car _%$%e243374243563%_))
                                                               (_%$%tl243376243568%_
                                                                (##cdr _%$%e243374243563%_)))
                                                           (let* ((_%expr243571%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd243375243566%_)
                          (_%props243573%_ _%$%tl243376243568%_))
                     (if (and (##fast-call
                               gx#core-bind-values?
                               _%hd-bind243561%_)
                              (##fast-call gx#stx-list? _%props243573%_)
                              (not (##fast-call gx#stx-null? _%props243573%_)))
                         (begin
                           (##fast-call
                            gx#core-bind-values!__0
                            _%hd-bind243561%_)
                           (_%K243362%_
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#bind-runtime-properties!
                                   (cons _%hd-bind243561%_
                                         (cons _%props243573%_ '())))
                                  _%rest243363%_)
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#define-values
                                   (cons _%hd-bind243561%_
                                         (cons _%expr243571%_ '())))
                                  _%r243364%_)))
                         (_%$%E243367243541%_)))))
               (_%$%E243367243541%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E243367243541%_))
                                         (_%$%E243367243541%_))))
                                 (_%$%E243367243541%_)))))
                     (_%$%E243366243575%_))))
                (_%expand-body243231%_
                 (lambda (_%rbody243235%_)
                   (let _%lp243237%_ ((_%rest243239%_ _%rbody243235%_)
                                      (_%body243240%_ '()))
                     (let* ((_%$%rest243241243249%_ _%rest243239%_)
                            (_%$%else243243243257%_ (lambda () _%body243240%_))
                            (_%$%K243245243349%_
                             (lambda (_%rest243260%_ _%hd243261%_)
                               (let* ((_%$%e243262243283%_ _%hd243261%_)
                                      (_%$%E243278243287%_
                                       (lambda ()
                                         (_%lp243237%_
                                          _%rest243260%_
                                          (cons (##fast-call
                                                 gx#core-expand-expression
                                                 _%hd243261%_)
                                                _%body243240%_))))
                                      (_%$%E243274243301%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e243262243283%_)
                                             (let ((_%$%e243279243291%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e243262243283%_)))
                                               (let ((_%$%hd243280243294%_
                                                      (##car _%$%e243279243291%_))
                                                     (_%$%tl243281243296%_
                                                      (##cdr _%$%e243279243291%_)))
                                                 (let ((_%form243299%_
                                                        _%$%hd243280243294%_))
                                                   (if (##fast-call
                                                        gx#core-bound-identifier?__%
                                                        _%form243299%_
                                                        gx#special-form-binding?)
                                                       (_%lp243237%_
                                                        _%rest243260%_
                                                        (cons _%hd243261%_
                                                              _%body243240%_))
                                                       (_%$%E243278243287%_)))))
                                             (_%$%E243278243287%_))))
                                      (_%$%E243264243313%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e243262243283%_)
                                             (let ((_%$%e243275243305%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e243262243283%_)))
                                               (let ((_%$%hd243276243308%_
                                                      (##car _%$%e243275243305%_))
                                                     (_%$%tl243277243310%_
                                                      (##cdr _%$%e243275243305%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd243276243308%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd243276243308%_
                                                           '%#export))
                                                     (_%lp243237%_
                                                      _%rest243260%_
                                                      (cons (gx#core-expand-export%__0
                                                             _%hd243261%_)
                                                            _%body243240%_))
                                                     (_%$%E243274243301%_))))
                                             (_%$%E243274243301%_))))
                                      (_%$%E243263243345%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e243262243283%_)
                                             (let ((_%$%e243265243317%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e243262243283%_)))
                                               (let ((_%$%hd243266243320%_
                                                      (##car _%$%e243265243317%_))
                                                     (_%$%tl243267243322%_
                                                      (##cdr _%$%e243265243317%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd243266243320%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd243266243320%_
                                                           '%#define-values))
                                                     (if (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl243267243322%_)
                                                         (let ((_%$%e243268243325%_
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#syntax-e
                         _%$%tl243267243322%_)))
                   (let ((_%$%hd243269243328%_ (##car _%$%e243268243325%_))
                         (_%$%tl243270243330%_ (##cdr _%$%e243268243325%_)))
                     (let ((_%hd-bind243333%_ _%$%hd243269243328%_))
                       (if (##fast-call gx#stx-pair? _%$%tl243270243330%_)
                           (let ((_%$%e243271243335%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl243270243330%_)))
                             (let ((_%$%hd243272243338%_
                                    (##car _%$%e243271243335%_))
                                   (_%$%tl243273243340%_
                                    (##cdr _%$%e243271243335%_)))
                               (let ((_%expr243343%_ _%$%hd243272243338%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl243273243340%_)
                                     (_%lp243237%_
                                      _%rest243260%_
                                      (cons (##fast-call
                                             gx#core-quote-syntax__1
                                             (gx#core-list
                                              '%#define-values
                                              (##fast-call
                                               gx#core-quote-bind-values
                                               _%hd-bind243333%_)
                                              (##fast-call
                                               gx#core-expand-expression
                                               _%expr243343%_))
                                             (##fast-call
                                              gx#stx-source
                                              _%hd243261%_))
                                            _%body243240%_))
                                     (_%$%E243264243313%_)))))
                           (_%$%E243264243313%_)))))
                 (_%$%E243264243313%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E243264243313%_))))
                                             (_%$%E243264243313%_)))))
                                 (_%$%E243263243345%_)))))
                       (if (pair? _%$%rest243241243249%_)
                           (let ((_%$%hd243246243352%_
                                  (##car _%$%rest243241243249%_))
                                 (_%$%tl243247243354%_
                                  (##cdr _%$%rest243241243249%_)))
                             (let* ((_%hd243357%_ _%$%hd243246243352%_)
                                    (_%rest243359%_ _%$%tl243247243354%_))
                               (_%$%K243245243349%_
                                _%rest243359%_
                                _%hd243357%_)))
                           (_%$%else243243243257%_)))))))
        (let ((_%heads243233%_
               (##fast-call
                gx#core-expand-block__%
                (cons '%#begin-module _%body243225%_)
                _%expand-special243230%_
                '#f
                values)))
          (##fast-call gx#core-bind-pending-types! _%pending-types243227%_)
          (_%expand-body243231%_ _%heads243233%_)))))
  (define gx#core-expand-import/export
    (lambda (_%stx243066%_
             _%expanded?243067%_
             _%method243068%_
             _%current-phi243069%_
             _%expand1243070%_)
      (letrec ((_%K243072%_
                (lambda (_%rest243192%_ _%r243193%_)
                  (let* ((_%$%e243194243201%_ _%rest243192%_)
                         (_%$%E243196243205%_ (lambda () _%r243193%_))
                         (_%$%E243195243221%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e243194243201%_)
                                (let ((_%$%e243197243209%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e243194243201%_)))
                                  (let ((_%$%hd243198243212%_
                                         (##car _%$%e243197243209%_))
                                        (_%$%tl243199243214%_
                                         (##cdr _%$%e243197243209%_)))
                                    (let* ((_%hd243217%_ _%$%hd243198243212%_)
                                           (_%rest243219%_
                                            _%$%tl243199243214%_))
                                      (_%step243073%_
                                       _%hd243217%_
                                       _%rest243219%_
                                       _%r243193%_))))
                                (_%$%E243196243205%_)))))
                    (_%$%E243195243221%_))))
               (_%step243073%_
                (lambda (_%hd243106%_ _%rest243107%_ _%r243108%_)
                  (let* ((_%$%e243109243127%_ _%hd243106%_)
                         (_%$%E243122243131%_
                          (lambda ()
                            (if (_%expanded?243067%_
                                 (##fast-call gx#stx-e _%hd243106%_))
                                (_%K243072%_
                                 _%rest243107%_
                                 (cons (##fast-call gx#stx-e _%hd243106%_)
                                       _%r243108%_))
                                (_%expand1243070%_
                                 _%hd243106%_
                                 _%K243072%_
                                 _%rest243107%_
                                 _%r243108%_))))
                         (_%$%E243118243147%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e243109243127%_)
                                (let ((_%$%e243123243135%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e243109243127%_)))
                                  (let ((_%$%hd243124243138%_
                                         (##car _%$%e243123243135%_))
                                        (_%$%tl243125243140%_
                                         (##cdr _%$%e243123243135%_)))
                                    (let* ((_%macro243143%_
                                            _%$%hd243124243138%_)
                                           (_%body243145%_
                                            _%$%tl243125243140%_))
                                      (if (##fast-call
                                           gx#core-bound-identifier?__%
                                           _%macro243143%_
                                           gx#syntax-binding?)
                                          (_%K243072%_
                                           (cons (##fast-call
                                                  gx#core-apply-expander__%
                                                  (##fast-call
                                                   gx#syntax-local-e__0
                                                   _%macro243143%_)
                                                  _%hd243106%_
                                                  _%method243068%_)
                                                 _%rest243107%_)
                                           _%r243108%_)
                                          (_%$%E243122243131%_)))))
                                (_%$%E243122243131%_))))
                         (_%$%E243111243161%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e243109243127%_)
                                (let ((_%$%e243119243151%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e243109243127%_)))
                                  (let ((_%$%hd243120243154%_
                                         (##car _%$%e243119243151%_))
                                        (_%$%tl243121243156%_
                                         (##cdr _%$%e243119243151%_)))
                                    (if (eq? (##fast-call
                                              gx#stx-e
                                              _%$%hd243120243154%_)
                                             'begin:)
                                        (let ((_%body243159%_
                                               _%$%tl243121243156%_))
                                          (_%K243072%_
                                           (##fast-call
                                            gx#stx-foldr
                                            cons
                                            _%rest243107%_
                                            _%body243159%_)
                                           _%r243108%_))
                                        (_%$%E243118243147%_))))
                                (_%$%E243118243147%_))))
                         (_%$%E243110243188%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e243109243127%_)
                                (let ((_%$%e243112243165%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e243109243127%_)))
                                  (let ((_%$%hd243113243168%_
                                         (##car _%$%e243112243165%_))
                                        (_%$%tl243114243170%_
                                         (##cdr _%$%e243112243165%_)))
                                    (if (eq? (##fast-call
                                              gx#stx-e
                                              _%$%hd243113243168%_)
                                             'phi:)
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl243114243170%_)
                                            (let ((_%$%e243115243173%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl243114243170%_)))
                                              (let ((_%$%hd243116243176%_
                                                     (##car _%$%e243115243173%_))
                                                    (_%$%tl243117243178%_
                                                     (##cdr _%$%e243115243173%_)))
                                                (let* ((_%dphi243181%_
                                                        _%$%hd243116243176%_)
                                                       (_%body243183%_
                                                        _%$%tl243117243178%_))
                                                  (if (##fast-call
                                                       gx#stx-fixnum?
                                                       _%dphi243181%_)
                                                      (let ((_%rbody243186%_
                                                             (##fast-call
                                                              call-with-parameters__1
                                                              (lambda ()
                                                                (_%K243072%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%body243183%_
                         '()))
                      _%current-phi243069%_
                      (fx+ (##fast-call gx#stx-e _%dphi243181%_)
                           (_%current-phi243069%_)))))
                (_%K243072%_
                 _%rest243107%_
                 (append _%rbody243186%_ _%r243108%_)))
              (_%$%E243111243161%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E243111243161%_))
                                        (_%$%E243111243161%_))))
                                (_%$%E243111243161%_)))))
                    (_%$%E243110243188%_)))))
        (let* ((_%$%e243074243081%_ _%stx243066%_)
               (_%$%E243076243085%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e243074243081%_)))
               (_%$%E243075243102%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e243074243081%_)
                      (let ((_%$%e243077243089%_
                             (##fast-call gx#syntax-e _%$%e243074243081%_)))
                        (let ((_%$%hd243078243092%_
                               (##car _%$%e243077243089%_))
                              (_%$%tl243079243094%_
                               (##cdr _%$%e243077243089%_)))
                          (let ((_%body243097%_ _%$%tl243079243094%_))
                            (if (_%current-phi243069%_)
                                (_%K243072%_ _%body243097%_ '())
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda () (_%K243072%_ _%body243097%_ '()))
                                 _%current-phi243069%_
                                 (gx#current-expander-phi))))))
                      (_%$%E243076243085%_)))))
          (_%$%E243075243102%_)))))
  (define gx#core-expand-import%__%
    (lambda (_%stx242716%_ _%internal-expand?242717%_)
      (letrec ((_%expand1242719%_
                (lambda (_%hd243038%_ _%K243039%_ _%rest243040%_ _%r243041%_)
                  (if (gx#core-bound-module? _%hd243038%_)
                      (_%import1242720%_
                       (##fast-call gx#syntax-local-e__0 _%hd243038%_)
                       _%K243039%_
                       _%rest243040%_
                       _%r243041%_)
                      (if (gx#core-library-module-path? _%hd243038%_)
                          (_%import1242720%_
                           (gx#import-module__0
                            (gx#core-resolve-library-module-path__0
                             _%hd243038%_))
                           _%K243039%_
                           _%rest243040%_
                           _%r243041%_)
                          (if (gx#core-library-relative-module-path?
                               _%hd243038%_)
                              (_%import1242720%_
                               (gx#import-module__0
                                (gx#core-resolve-library-relative-module-path
                                 _%hd243038%_))
                               _%K243039%_
                               _%rest243040%_
                               _%r243041%_)
                              (let ((_%e243047%_
                                     (##fast-call gx#stx-e _%hd243038%_)))
                                (if (pair? _%e243047%_)
                                    (let ((_%$e243050%_
                                           (##fast-call
                                            gx#stx-e
                                            (##car _%e243047%_))))
                                      (if (eq? 'spec: _%$e243050%_)
                                          (_%import-spec242723%_
                                           _%hd243038%_
                                           _%K243039%_
                                           _%rest243040%_
                                           _%r243041%_)
                                          (if (eq? 'in: _%$e243050%_)
                                              (_%import-submodule242721%_
                                               _%hd243038%_
                                               _%K243039%_
                                               _%rest243040%_
                                               _%r243041%_)
                                              (if (eq? 'runtime: _%$e243050%_)
                                                  (_%import-runtime242722%_
                                                   _%hd243038%_
                                                   _%K243039%_
                                                   _%rest243040%_
                                                   _%r243041%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; illegal import"
                                                   _%stx242716%_
                                                   _%hd243038%_)))))
                                    (if (string? _%e243047%_)
                                        (_%import1242720%_
                                         (gx#import-module__0
                                          (gx#core-resolve-module-path__%
                                           _%hd243038%_
                                           (##fast-call
                                            gx#stx-source
                                            _%stx242716%_)))
                                         _%K243039%_
                                         _%rest243040%_
                                         _%r243041%_)
                                        (if (##structure-instance-of?
                                             _%e243047%_
                                             'gx#module-context::t)
                                            (_%K243039%_
                                             _%rest243040%_
                                             (cons _%e243047%_ _%r243041%_))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; illegal import"
                                             _%stx242716%_
                                             _%hd243038%_))))))))))
               (_%import1242720%_
                (lambda (_%ctx243027%_ _%K243028%_ _%rest243029%_ _%r243030%_)
                  (let ((_%dphi243032%_
                         (fx- (gx#current-import-expander-phi)
                              (gx#current-expander-phi))))
                    (_%K243028%_
                     _%rest243029%_
                     (cons (##structure
                            gx#import-set::t
                            _%ctx243027%_
                            _%dphi243032%_
                            (map (lambda (_%$%g243033243035%_)
                                   (gx#core-module-export->import__%
                                    _%$%g243033243035%_
                                    '#f
                                    _%dphi243032%_))
                                 (##unchecked-structure-ref
                                  _%ctx243027%_
                                  '9
                                  '#f
                                  '#f)))
                           _%r243030%_)))))
               (_%import-submodule242721%_
                (lambda (_%hd242994%_ _%K242995%_ _%rest242996%_ _%r242997%_)
                  (let* ((_%$%e242998243005%_ _%hd242994%_)
                         (_%$%E243000243009%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e242998243005%_)))
                         (_%$%E242999243023%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242998243005%_)
                                (let ((_%$%e243001243013%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242998243005%_)))
                                  (let ((_%$%hd243002243016%_
                                         (##car _%$%e243001243013%_))
                                        (_%$%tl243003243018%_
                                         (##cdr _%$%e243001243013%_)))
                                    (let ((_%spath243021%_
                                           _%$%tl243003243018%_))
                                      (_%import1242720%_
                                       (_%import-spec-source242724%_
                                        _%spath243021%_)
                                       _%K242995%_
                                       _%rest242996%_
                                       _%r242997%_))))
                                (_%$%E243000243009%_)))))
                    (_%$%E242999243023%_))))
               (_%import-runtime242722%_
                (lambda (_%hd242961%_ _%K242962%_ _%rest242963%_ _%r242964%_)
                  (let* ((_%$%e242965242972%_ _%hd242961%_)
                         (_%$%E242967242976%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e242965242972%_)))
                         (_%$%E242966242990%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242965242972%_)
                                (let ((_%$%e242968242980%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242965242972%_)))
                                  (let ((_%$%hd242969242983%_
                                         (##car _%$%e242968242980%_))
                                        (_%$%tl242970242985%_
                                         (##cdr _%$%e242968242980%_)))
                                    (let ((_%spath242988%_
                                           _%$%tl242970242985%_))
                                      (_%K242962%_
                                       _%rest242963%_
                                       (cons (_%import-spec-source242724%_
                                              _%spath242988%_)
                                             _%r242964%_)))))
                                (_%$%E242967242976%_)))))
                    (_%$%E242966242990%_))))
               (_%import-spec242723%_
                (lambda (_%hd242799%_ _%K242800%_ _%rest242801%_ _%r242802%_)
                  (let* ((_%$%e242803242820%_ _%hd242799%_)
                         (_%$%E242812242824%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e242803242820%_)))
                         (_%$%E242805242935%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242803242820%_)
                                (let ((_%$%e242813242828%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242803242820%_)))
                                  (let ((_%$%hd242814242831%_
                                         (##car _%$%e242813242828%_))
                                        (_%$%tl242815242833%_
                                         (##cdr _%$%e242813242828%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%tl242815242833%_)
                                        (let ((_%$%e242816242836%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%tl242815242833%_)))
                                          (let ((_%$%hd242817242839%_
                                                 (##car _%$%e242816242836%_))
                                                (_%$%tl242818242841%_
                                                 (##cdr _%$%e242816242836%_)))
                                            (let* ((_%path242844%_
                                                    _%$%hd242817242839%_)
                                                   (_%specs242846%_
                                                    _%$%tl242818242841%_))
                                              (let ((_%src-ctx242848%_
                                                     (_%import-spec-source242724%_
                                                      _%path242844%_))
                                                    (_%exports242849%_
                                                     (##fast-call
                                                      make-hash-table__%
                                                      '#f
                                                      absent-value
                                                      absent-value
                                                      absent-value
                                                      absent-value
                                                      absent-value
                                                      absent-value
                                                      absent-value))
                                                    (_%specs242850%_
                                                     (##fast-call
                                                      gx#syntax->list
                                                      _%specs242846%_)))
                                                (for-each
                                                 (lambda (_%out242852%_)
                                                   (##fast-call
                                                    hash-put!
                                                    _%exports242849%_
                                                    (cons (##unchecked-structure-ref
                                                           _%out242852%_
                                                           '3
                                                           '#f
                                                           '#f)
                                                          (##unchecked-structure-ref
                                                           _%out242852%_
                                                           '4
                                                           '#f
                                                           '#f))
                                                    _%out242852%_))
                                                 (##unchecked-structure-ref
                                                  _%src-ctx242848%_
                                                  '9
                                                  '#f
                                                  '#f))
                                                (_%K242800%_
                                                 _%rest242801%_
                                                 (##fast-call
                                                  foldl__0
                                                  (lambda (_%spec242854%_
                                                           _%r242855%_)
                                                    (let* ((_%$%e242856242872%_
                                                            _%spec242854%_)
                                                           (_%$%E242858242876%_
                                                            (lambda ()
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid syntax-case clause"
                                                               _%$%e242856242872%_)))
                                                           (_%$%E242857242931%_
                                                            (lambda ()
                                                              (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#stx-pair?
                           _%$%e242856242872%_)
                          (let ((_%$%e242859242880%_
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%e242856242872%_)))
                            (let ((_%$%hd242860242883%_
                                   (##car _%$%e242859242880%_))
                                  (_%$%tl242861242885%_
                                   (##cdr _%$%e242859242880%_)))
                              (let ((_%phi242888%_ _%$%hd242860242883%_))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%tl242861242885%_)
                                    (let ((_%$%e242862242890%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%tl242861242885%_)))
                                      (let ((_%$%hd242863242893%_
                                             (##car _%$%e242862242890%_))
                                            (_%$%tl242864242895%_
                                             (##cdr _%$%e242862242890%_)))
                                        (let ((_%name242898%_
                                               _%$%hd242863242893%_))
                                          (if (##fast-call
                                               gx#stx-pair?
                                               _%$%tl242864242895%_)
                                              (let ((_%$%e242865242900%_
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl242864242895%_)))
                                                (let ((_%$%hd242866242903%_
                                                       (##car _%$%e242865242900%_))
                                                      (_%$%tl242867242905%_
                                                       (##cdr _%$%e242865242900%_)))
                                                  (let ((_%src-phi242908%_
                                                         _%$%hd242866242903%_))
                                                    (if (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl242867242905%_)
                                                        (let ((_%$%e242868242910%_
                                                               (##fast-call
                                                                gx#syntax-e
                                                                _%$%tl242867242905%_)))
                                                          (let ((_%$%hd242869242913%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e242868242910%_))
                        (_%$%tl242870242915%_ (##cdr _%$%e242868242910%_)))
                    (let ((_%src-name242918%_ _%$%hd242869242913%_))
                      (if (##fast-call gx#stx-null? _%$%tl242870242915%_)
                          (if (and (##fast-call
                                    gx#stx-fixnum?
                                    _%src-phi242908%_)
                                   (##fast-call
                                    gx#identifier?
                                    _%src-name242918%_)
                                   (##fast-call gx#stx-fixnum? _%phi242888%_)
                                   (##fast-call gx#identifier? _%name242898%_))
                              (let ((_%src-phi242920%_
                                     (##fast-call gx#stx-e _%src-phi242908%_))
                                    (_%src-name242921%_
                                     (##fast-call
                                      gx#core-identifier-key
                                      _%src-name242918%_))
                                    (_%phi242922%_
                                     (##fast-call gx#stx-e _%phi242888%_))
                                    (_%name242923%_
                                     (##fast-call
                                      gx#core-identifier-key
                                      _%name242898%_)))
                                (let ((_%$e242925%_
                                       (##fast-call
                                        hash-get
                                        _%exports242849%_
                                        (cons _%src-phi242920%_
                                              _%src-name242921%_))))
                                  (if _%$e242925%_
                                      (let ((_%out242928%_ _%$e242925%_))
                                        (cons (gx#core-module-export->import__%
                                               _%out242928%_
                                               _%name242923%_
                                               (fx- _%phi242922%_
                                                    _%src-phi242920%_))
                                              _%r242855%_))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; no matching export"
                                       _%stx242716%_
                                       _%hd242799%_))))
                              (_%$%E242858242876%_))
                          (_%$%E242858242876%_)))))
                (_%$%E242858242876%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%E242858242876%_)))))
                                    (_%$%E242858242876%_)))))
                          (_%$%E242858242876%_)))))
              (_%$%E242857242931%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%r242802%_
                                                  _%specs242850%_))))))
                                        (_%$%E242812242824%_))))
                                (_%$%E242812242824%_))))
                         (_%$%E242804242957%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242803242820%_)
                                (let ((_%$%e242806242939%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242803242820%_)))
                                  (let ((_%$%hd242807242942%_
                                         (##car _%$%e242806242939%_))
                                        (_%$%tl242808242944%_
                                         (##cdr _%$%e242806242939%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%tl242808242944%_)
                                        (let ((_%$%e242809242947%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%tl242808242944%_)))
                                          (let ((_%$%hd242810242950%_
                                                 (##car _%$%e242809242947%_))
                                                (_%$%tl242811242952%_
                                                 (##cdr _%$%e242809242947%_)))
                                            (let ((_%path242955%_
                                                   _%$%hd242810242950%_))
                                              (if (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl242811242952%_)
                                                  (_%K242800%_
                                                   _%rest242801%_
                                                   (cons (_%import-spec-source242724%_
                                                          _%path242955%_)
                                                         _%r242802%_))
                                                  (_%$%E242805242935%_)))))
                                        (_%$%E242805242935%_))))
                                (_%$%E242805242935%_)))))
                    (_%$%E242804242957%_))))
               (_%import-spec-source242724%_
                (lambda (_%spath242797%_)
                  (gx#core-import-nested-module
                   _%spath242797%_
                   _%stx242716%_)))
               (_%import!242725%_
                (lambda (_%rbody242738%_)
                  (letrec* ((_%current-ctx242740%_
                             (gx#current-expander-context))
                            (_%deps242745%_ (make-hash-table-eq))
                            (_%bind!242746%_
                             (lambda (_%hd242795%_)
                               (gx#core-bind-import!__1
                                _%hd242795%_
                                _%current-ctx242740%_))))
                    (let _%lp242748%_ ((_%rest242750%_ _%rbody242738%_)
                                       (_%body242751%_ '()))
                      (let* ((_%$%rest242752242760%_ _%rest242750%_)
                             (_%$%else242754242771%_
                              (lambda ()
                                (if (##structure-instance-of?
                                     _%current-ctx242740%_
                                     'gx#module-context::t)
                                    (##unchecked-structure-set!
                                     _%current-ctx242740%_
                                     (##fast-call
                                      foldl__0
                                      cons
                                      (##unchecked-structure-ref
                                       _%current-ctx242740%_
                                       '8
                                       '#f
                                       '#f)
                                      _%body242751%_)
                                     '8
                                     '#f
                                     '#f)
                                    '#!void)
                                (##fast-call
                                 hash-for-each
                                 (lambda (_%ctx242768%_ _%_242769%_)
                                   (gx#eval-module _%ctx242768%_))
                                 _%deps242745%_)
                                _%body242751%_))
                             (_%$%K242756242783%_
                              (lambda (_%rest242774%_ _%hd242775%_)
                                (if (##structure-direct-instance-of?
                                     _%hd242775%_
                                     'gx#module-import::t)
                                    (let ()
                                      (_%bind!242746%_ _%hd242775%_)
                                      (if (and (fxpositive?
                                                (##unchecked-structure-ref
                                                 _%hd242775%_
                                                 '3
                                                 '#f
                                                 '#f))
                                               (fxzero? (##unchecked-structure-ref
                                                         (##unchecked-structure-ref
                                                          _%hd242775%_
                                                          '1
                                                          '#f
                                                          '#f)
                                                         '3
                                                         '#f
                                                         '#f)))
                                          (##fast-call
                                           hash-put!
                                           _%deps242745%_
                                           (##unchecked-structure-ref
                                            (##unchecked-structure-ref
                                             _%hd242775%_
                                             '1
                                             '#f
                                             '#f)
                                            '1
                                            '#f
                                            '#f)
                                           '#t)
                                          '#!void))
                                    (if (##structure-direct-instance-of?
                                         _%hd242775%_
                                         'gx#import-set::t)
                                        (let ()
                                          (for-each
                                           _%bind!242746%_
                                           (##unchecked-structure-ref
                                            _%hd242775%_
                                            '3
                                            '#f
                                            '#f))
                                          (if (fxpositive?
                                               (##unchecked-structure-ref
                                                _%hd242775%_
                                                '2
                                                '#f
                                                '#f))
                                              (##fast-call
                                               hash-put!
                                               _%deps242745%_
                                               (##unchecked-structure-ref
                                                _%hd242775%_
                                                '1
                                                '#f
                                                '#f)
                                               '#t)
                                              '#!void))
                                        (let ((_%$e242779%_
                                               (##structure-instance-of?
                                                _%hd242775%_
                                                'gx#module-context::t)))
                                          (if _%$e242779%_
                                              _%$e242779%_
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Unexpected import"
                                               _%stx242716%_
                                               _%hd242775%_)))))
                                (_%lp242748%_
                                 _%rest242774%_
                                 (cons _%hd242775%_ _%body242751%_)))))
                        (if (pair? _%$%rest242752242760%_)
                            (let ((_%$%hd242757242786%_
                                   (##car _%$%rest242752242760%_))
                                  (_%$%tl242758242788%_
                                   (##cdr _%$%rest242752242760%_)))
                              (let* ((_%hd242791%_ _%$%hd242757242786%_)
                                     (_%rest242793%_ _%$%tl242758242788%_))
                                (_%$%K242756242783%_
                                 _%rest242793%_
                                 _%hd242791%_)))
                            (_%$%else242754242771%_)))))))
               (_%expanded-import?242726%_
                (lambda (_%e242730%_)
                  (let ((_%$e242732%_
                         (##structure-direct-instance-of?
                          _%e242730%_
                          'gx#import-set::t)))
                    (if _%$e242732%_
                        _%$e242732%_
                        (let ((_%$e242735%_
                               (##structure-direct-instance-of?
                                _%e242730%_
                                'gx#module-import::t)))
                          (if _%$e242735%_
                              _%$e242735%_
                              (##structure-instance-of?
                               _%e242730%_
                               'gx#module-context::t))))))))
        (let ((_%rbody242728%_
               (gx#core-expand-import/export
                _%stx242716%_
                _%expanded-import?242726%_
                'apply-import-expander
                gx#current-import-expander-phi
                _%expand1242719%_)))
          (if _%internal-expand?242717%_
              (reverse _%rbody242728%_)
              (##fast-call
               gx#core-quote-syntax__1
               (##fast-call
                gx#core-cons
                '%#import
                (_%import!242725%_ _%rbody242728%_))
               (##fast-call gx#stx-source _%stx242716%_)))))))
  (define gx#core-expand-import%__0
    (lambda (_%stx243059%_)
      (let ((_%internal-expand?243061%_ '#f))
        (gx#core-expand-import%__% _%stx243059%_ _%internal-expand?243061%_))))
  (define gx#core-expand-import%
    (lambda (_g245950_ #!optional (_g245951_ '#!missing-argument))
      (cond ((##eq? _g245951_ '#!missing-argument)
             (gx#core-expand-import%__0 _g245950_))
            (else (gx#core-expand-import%__% _g245950_ _g245951_)))))
  (define gx#core-import-nested-module
    (lambda (_%spath242643%_ _%where242644%_)
      (let* ((_%$%e242645242652%_ _%spath242643%_)
             (_%$%E242647242656%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242645242652%_)))
             (_%$%E242646242711%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242645242652%_)
                    (let ((_%$%e242648242660%_
                           (##fast-call gx#syntax-e _%$%e242645242652%_)))
                      (let ((_%$%hd242649242663%_ (##car _%$%e242648242660%_))
                            (_%$%tl242650242665%_ (##cdr _%$%e242648242660%_)))
                        (let* ((_%origin242668%_ _%$%hd242649242663%_)
                               (_%sub242670%_ _%$%tl242650242665%_)
                               (_%origin-ctx242672%_
                                (if (##fast-call
                                     gx#stx-false?
                                     _%origin242668%_)
                                    (gx#current-expander-context)
                                    (gx#import-module__0 _%origin242668%_))))
                          (let _%lp242674%_ ((_%rest242676%_ _%sub242670%_)
                                             (_%ctx242677%_
                                              _%origin-ctx242672%_))
                            (let* ((_%$%e242678242685%_ _%rest242676%_)
                                   (_%$%E242680242689%_
                                    (lambda () _%ctx242677%_))
                                   (_%$%E242679242707%_
                                    (lambda ()
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%e242678242685%_)
                                          (let ((_%$%e242681242693%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%e242678242685%_)))
                                            (let ((_%$%hd242682242696%_
                                                   (##car _%$%e242681242693%_))
                                                  (_%$%tl242683242698%_
                                                   (##cdr _%$%e242681242693%_)))
                                              (let* ((_%id242701%_
                                                      _%$%hd242682242696%_)
                                                     (_%rest242703%_
                                                      _%$%tl242683242698%_)
                                                     (_%bind242705%_
                                                      (##fast-call
                                                       gx#resolve-identifier__%
                                                       _%id242701%_
                                                       '0
                                                       _%ctx242677%_)))
                                                (if (and (##structure-direct-instance-of?
                                                          _%bind242705%_
                                                          'gx#syntax-binding::t)
                                                         (##structure-instance-of?
                                                          (##unchecked-structure-ref
                                                           _%bind242705%_
                                                           '5
                                                           '#f
                                                           '#f)
                                                          'gx#module-context::t))
                                                    '#!void
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; not bound as module"
                                                     _%where242644%_
                                                     _%spath242643%_
                                                     _%id242701%_))
                                                (_%lp242674%_
                                                 _%rest242703%_
                                                 (##unchecked-structure-ref
                                                  _%bind242705%_
                                                  '5
                                                  '#f
                                                  '#f)))))
                                          (_%$%E242680242689%_)))))
                              (_%$%E242679242707%_))))))
                    (_%$%E242647242656%_)))))
        (_%$%E242646242711%_))))
  (define gx#core-expand-import-source
    (lambda (_%hd242641%_)
      (gx#core-expand-import%__%
       (cons 'import-internal% (cons _%hd242641%_ '()))
       '#t)))
  (define gx#core-expand-export%__%
    (lambda (_%stx242130%_ _%internal-expand?242131%_)
      (letrec* ((_%make-export__245869245870%_
                 (lambda (_%bind242589%_
                          _%phi242590%_
                          _%ctx242591%_
                          _%name242592%_)
                   (let* ((_%key242594%_
                           (##unchecked-structure-ref
                            _%bind242589%_
                            '2
                            '#f
                            '#f))
                          (_%export-key242596%_
                           (if _%name242592%_
                               (##fast-call
                                gx#core-identifier-key
                                _%name242592%_)
                               _%key242594%_)))
                     (##structure
                      gx#module-export::t
                      _%ctx242591%_
                      _%key242594%_
                      _%phi242590%_
                      _%export-key242596%_
                      (let ((_%$e242599%_
                             (##structure-instance-of?
                              _%bind242589%_
                              'gx#extern-binding::t)))
                        (if _%$e242599%_
                            _%$e242599%_
                            (##structure-direct-instance-of?
                             _%bind242589%_
                             'gx#import-binding::t)))))))
                (_%make-export__0__245871245874%_
                 (lambda (_%bind242605%_)
                   (let* ((_%phi242607%_ (gx#current-export-expander-phi))
                          (_%ctx242609%_ (gx#current-expander-context))
                          (_%name242611%_ '#f))
                     (_%make-export__245869245870%_
                      _%bind242605%_
                      _%phi242607%_
                      _%ctx242609%_
                      _%name242611%_))))
                (_%make-export__1__245872245875%_
                 (lambda (_%bind242613%_ _%phi242614%_)
                   (let* ((_%ctx242616%_ (gx#current-expander-context))
                          (_%name242618%_ '#f))
                     (_%make-export__245869245870%_
                      _%bind242613%_
                      _%phi242614%_
                      _%ctx242616%_
                      _%name242618%_))))
                (_%make-export__2__245873245876%_
                 (lambda (_%bind242620%_ _%phi242621%_ _%ctx242622%_)
                   (let ((_%name242624%_ '#f))
                     (_%make-export__245869245870%_
                      _%bind242620%_
                      _%phi242621%_
                      _%ctx242622%_
                      _%name242624%_))))
                (_%make-export242133%_
                 (lambda (_g245952_
                          #!optional
                          (_g245953_ '#!missing-argument)
                          (_g245954_ '#!missing-argument)
                          (_g245955_ '#!missing-argument))
                   (cond ((##eq? _g245953_ '#!missing-argument)
                          ((lambda (_%bind242605%_)
                             (_%make-export__0__245871245874%_ _%bind242605%_))
                           _g245952_))
                         ((##eq? _g245954_ '#!missing-argument)
                          ((lambda (_%bind242613%_ _%phi242614%_)
                             (_%make-export__1__245872245875%_
                              _%bind242613%_
                              _%phi242614%_))
                           _g245952_
                           _g245953_))
                         ((##eq? _g245955_ '#!missing-argument)
                          ((lambda (_%bind242620%_ _%phi242621%_ _%ctx242622%_)
                             (_%make-export__2__245873245876%_
                              _%bind242620%_
                              _%phi242621%_
                              _%ctx242622%_))
                           _g245952_
                           _g245953_
                           _g245954_))
                         (else
                          ((lambda (_%bind242626%_
                                    _%phi242627%_
                                    _%ctx242628%_
                                    _%name242629%_)
                             (_%make-export__245869245870%_
                              _%bind242626%_
                              _%phi242627%_
                              _%ctx242628%_
                              _%name242629%_))
                           _g245952_
                           _g245953_
                           _g245954_
                           _g245955_)))))
                (_%expand1242136%_
                 (lambda (_%hd242294%_ _%K242295%_ _%rest242296%_ _%r242297%_)
                   (let* ((_%$%e242298242330%_ _%hd242294%_)
                          (_%$%E242325242334%_
                           (lambda ()
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; illegal export"
                              _%stx242130%_
                              _%hd242294%_)))
                          (_%$%E242315242418%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e242298242330%_)
                                 (let ((_%$%e242326242338%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e242298242330%_)))
                                   (let ((_%$%hd242327242341%_
                                          (##car _%$%e242326242338%_))
                                         (_%$%tl242328242343%_
                                          (##cdr _%$%e242326242338%_)))
                                     (if (eq? (##fast-call
                                               gx#stx-e
                                               _%$%hd242327242341%_)
                                              'import:)
                                         (let ((_%in242346%_
                                                _%$%tl242328242343%_))
                                           (if (##fast-call
                                                gx#stx-list?
                                                _%in242346%_)
                                               (let _%lp242348%_ ((_%in-rest242350%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%in242346%_)
                          (_%r242351%_ _%r242297%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let* ((_%$%e242352242359%_
                                                         _%in-rest242350%_)
                                                        (_%$%E242354242363%_
                                                         (lambda ()
                                                           (_%K242295%_
                                                            _%rest242296%_
                                                            _%r242351%_)))
                                                        (_%$%E242353242414%_
                                                         (lambda ()
                                                           (if (##fast-call
                                                                gx#stx-pair?
                                                                _%$%e242352242359%_)
                                                               (let ((_%$%e242355242367%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##fast-call gx#syntax-e _%$%e242352242359%_)))
                         (let ((_%$%hd242356242370%_
                                (##car _%$%e242355242367%_))
                               (_%$%tl242357242372%_
                                (##cdr _%$%e242355242367%_)))
                           (let* ((_%hd242375%_ _%$%hd242356242370%_)
                                  (_%in-rest242377%_ _%$%tl242357242372%_)
                                  (_%src242412%_
                                   (if (gx#core-bound-module? _%hd242375%_)
                                       (##fast-call
                                        gx#syntax-local-e__0
                                        _%hd242375%_)
                                       (if (gx#core-library-module-path?
                                            _%hd242375%_)
                                           (gx#import-module__0
                                            (gx#core-resolve-library-module-path__0
                                             _%hd242375%_))
                                           (if (gx#core-library-relative-module-path?
                                                _%hd242375%_)
                                               (gx#import-module__0
                                                (gx#core-resolve-library-relative-module-path
                                                 _%hd242375%_))
                                               (if (##fast-call
                                                    gx#stx-string?
                                                    _%hd242375%_)
                                                   (gx#import-module__0
                                                    (gx#core-resolve-module-path__%
                                                     _%hd242375%_
                                                     (##fast-call
                                                      gx#stx-source
                                                      _%stx242130%_)))
                                                   (let* ((_%$%e242383242390%_
                                                           _%hd242375%_)
                                                          (_%$%E242385242394%_
                                                           (lambda ()
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; illegal re-export"
                                                              _%stx242130%_
                                                              _%hd242375%_)))
                                                          (_%$%E242384242408%_
                                                           (lambda ()
                                                             (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#stx-pair?
                          _%$%e242383242390%_)
                         (let ((_%$%e242386242398%_
                                (##fast-call gx#syntax-e _%$%e242383242390%_)))
                           (let ((_%$%hd242387242401%_
                                  (##car _%$%e242386242398%_))
                                 (_%$%tl242388242403%_
                                  (##cdr _%$%e242386242398%_)))
                             (if (eq? (##fast-call
                                       gx#stx-e
                                       _%$%hd242387242401%_)
                                      'in:)
                                 (let ((_%spath242406%_ _%$%tl242388242403%_))
                                   (gx#core-import-nested-module
                                    _%spath242406%_
                                    _%stx242130%_))
                                 (_%$%E242385242394%_))))
                         (_%$%E242385242394%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E242384242408%_))))))))
                             (_%lp242348%_
                              _%in-rest242377%_
                              (_%export-imports242137%_
                               _%src242412%_
                               _%r242351%_)))))
                       (_%$%E242354242363%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$%E242353242414%_)))
                                               (_%$%E242325242334%_)))
                                         (_%$%E242325242334%_))))
                                 (_%$%E242325242334%_))))
                          (_%$%E242302242458%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e242298242330%_)
                                 (let ((_%$%e242316242422%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e242298242330%_)))
                                   (let ((_%$%hd242317242425%_
                                          (##car _%$%e242316242422%_))
                                         (_%$%tl242318242427%_
                                          (##cdr _%$%e242316242422%_)))
                                     (if (eq? (##fast-call
                                               gx#stx-e
                                               _%$%hd242317242425%_)
                                              'rename:)
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl242318242427%_)
                                             (let ((_%$%e242319242430%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl242318242427%_)))
                                               (let ((_%$%hd242320242433%_
                                                      (##car _%$%e242319242430%_))
                                                     (_%$%tl242321242435%_
                                                      (##cdr _%$%e242319242430%_)))
                                                 (let ((_%id242438%_
                                                        _%$%hd242320242433%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl242321242435%_)
                                                       (let ((_%$%e242322242440%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl242321242435%_)))
                                                         (let ((_%$%hd242323242443%_
                                                                (##car _%$%e242322242440%_))
                                                               (_%$%tl242324242445%_
                                                                (##cdr _%$%e242322242440%_)))
                                                           (let ((_%name242448%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd242323242443%_))
                     (if (##fast-call gx#stx-null? _%$%tl242324242445%_)
                         (let* ((_%phi242450%_
                                 (gx#current-export-expander-phi))
                                (_%$e242452%_
                                 (##fast-call
                                  gx#core-resolve-identifier__1
                                  _%id242438%_
                                  _%phi242450%_)))
                           (if _%$e242452%_
                               (let ((_%bind242455%_ _%$e242452%_))
                                 (_%K242295%_
                                  _%rest242296%_
                                  (cons (_%make-export__245869245870%_
                                         _%bind242455%_
                                         _%phi242450%_
                                         (gx#current-expander-context)
                                         _%name242448%_)
                                        _%r242297%_)))
                               (gx#raise-syntax-error
                                '#f
                                '"Reference to unbound identifier"
                                _%stx242130%_
                                _%hd242294%_
                                _%id242438%_)))
                         (_%$%E242315242418%_)))))
               (_%$%E242315242418%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E242315242418%_))
                                         (_%$%E242315242418%_))))
                                 (_%$%E242315242418%_))))
                          (_%$%E242301242508%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e242298242330%_)
                                 (let ((_%$%e242303242462%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e242298242330%_)))
                                   (let ((_%$%hd242304242465%_
                                          (##car _%$%e242303242462%_))
                                         (_%$%tl242305242467%_
                                          (##cdr _%$%e242303242462%_)))
                                     (if (eq? (##fast-call
                                               gx#stx-e
                                               _%$%hd242304242465%_)
                                              'spec:)
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl242305242467%_)
                                             (let ((_%$%e242306242470%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl242305242467%_)))
                                               (let ((_%$%hd242307242473%_
                                                      (##car _%$%e242306242470%_))
                                                     (_%$%tl242308242475%_
                                                      (##cdr _%$%e242306242470%_)))
                                                 (let ((_%phi242478%_
                                                        _%$%hd242307242473%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl242308242475%_)
                                                       (let ((_%$%e242309242480%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl242308242475%_)))
                                                         (let ((_%$%hd242310242483%_
                                                                (##car _%$%e242309242480%_))
                                                               (_%$%tl242311242485%_
                                                                (##cdr _%$%e242309242480%_)))
                                                           (let ((_%id242488%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd242310242483%_))
                     (if (##fast-call gx#stx-pair? _%$%tl242311242485%_)
                         (let ((_%$%e242312242490%_
                                (##fast-call
                                 gx#syntax-e
                                 _%$%tl242311242485%_)))
                           (let ((_%$%hd242313242493%_
                                  (##car _%$%e242312242490%_))
                                 (_%$%tl242314242495%_
                                  (##cdr _%$%e242312242490%_)))
                             (let ((_%name242498%_ _%$%hd242313242493%_))
                               (if (##fast-call
                                    gx#stx-null?
                                    _%$%tl242314242495%_)
                                   (if (and (##fast-call
                                             gx#stx-fixnum?
                                             _%phi242478%_)
                                            (##fast-call
                                             gx#identifier?
                                             _%id242488%_)
                                            (##fast-call
                                             gx#identifier?
                                             _%name242498%_))
                                       (let* ((_%phi242500%_
                                               (##fast-call
                                                gx#stx-e
                                                _%phi242478%_))
                                              (_%$e242502%_
                                               (##fast-call
                                                gx#core-resolve-identifier__1
                                                _%id242488%_
                                                _%phi242500%_)))
                                         (if _%$e242502%_
                                             (let ((_%bind242505%_
                                                    _%$e242502%_))
                                               (_%K242295%_
                                                _%rest242296%_
                                                (cons (_%make-export__245869245870%_
                                                       _%bind242505%_
                                                       _%phi242500%_
                                                       (gx#current-expander-context)
                                                       _%name242498%_)
                                                      _%r242297%_)))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Reference to unbound identifier"
                                              _%stx242130%_
                                              _%hd242294%_
                                              _%id242488%_)))
                                       (_%$%E242302242458%_))
                                   (_%$%E242302242458%_)))))
                         (_%$%E242302242458%_)))))
               (_%$%E242302242458%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E242302242458%_))
                                         (_%$%E242302242458%_))))
                                 (_%$%E242302242458%_))))
                          (_%$%E242300242520%_
                           (lambda ()
                             (let ((_%id242512%_ _%$%e242298242330%_))
                               (if (##fast-call gx#identifier? _%id242512%_)
                                   (let ((_%$e242514%_
                                          (##fast-call
                                           gx#core-resolve-identifier__1
                                           _%id242512%_
                                           (gx#current-export-expander-phi))))
                                     (if _%$e242514%_
                                         (let ((_%bind242517%_ _%$e242514%_))
                                           (_%K242295%_
                                            _%rest242296%_
                                            (cons (_%make-export__0__245871245874%_
                                                   _%bind242517%_)
                                                  _%r242297%_)))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Reference to unbound identifier"
                                          _%stx242130%_
                                          _%hd242294%_)))
                                   (_%$%E242301242508%_)))))
                          (_%$%E242299242584%_
                           (lambda ()
                             (if (eq? (##fast-call
                                       gx#stx-e
                                       _%$%e242298242330%_)
                                      '#t)
                                 (let* ((_%current-ctx242524%_
                                         (gx#current-expander-context))
                                        (_%current-phi242526%_
                                         (gx#current-export-expander-phi))
                                        (_%phi-ctx242528%_
                                         (##fast-call
                                          gx#core-context-shift
                                          _%current-ctx242524%_
                                          _%current-phi242526%_))
                                        (_%phi-bind242530%_
                                         (##fast-call
                                          gx#context-table->list
                                          (##unchecked-structure-ref
                                           _%phi-ctx242528%_
                                           '2
                                           '#f
                                           '#f))))
                                   (let _%lp242533%_ ((_%bind-rest242535%_
                                                       _%phi-bind242530%_)
                                                      (_%set242536%_ '()))
                                     (let* ((_%$%bind-rest242537242547%_
                                             _%bind-rest242535%_)
                                            (_%$%else242539242555%_
                                             (lambda ()
                                               (_%K242295%_
                                                _%rest242296%_
                                                (cons (##structure
                                                       gx#export-set::t
                                                       '#f
                                                       _%current-phi242526%_
                                                       _%set242536%_)
                                                      _%r242297%_))))
                                            (_%$%K242541242565%_
                                             (lambda (_%bind-rest242558%_
                                                      _%bind242559%_
                                                      _%key242560%_)
                                               (if (or (##structure-direct-instance-of?
                                                        _%bind242559%_
                                                        'gx#import-binding::t)
                                                       (##fast-call
                                                        gx#private-feature-binding?
                                                        _%bind242559%_))
                                                   (_%lp242533%_
                                                    _%bind-rest242558%_
                                                    _%set242536%_)
                                                   (_%lp242533%_
                                                    _%bind-rest242558%_
                                                    (cons (_%make-export__2__245873245876%_
                                                           _%bind242559%_
                                                           _%current-phi242526%_
                                                           _%current-ctx242524%_)
                                                          _%set242536%_))))))
                                       (if (pair? _%$%bind-rest242537242547%_)
                                           (let ((_%$%hd242542242568%_
                                                  (##car _%$%bind-rest242537242547%_))
                                                 (_%$%tl242543242570%_
                                                  (##cdr _%$%bind-rest242537242547%_)))
                                             (if (pair? _%$%hd242542242568%_)
                                                 (let ((_%$%hd242544242573%_
                                                        (##car _%$%hd242542242568%_))
                                                       (_%$%tl242545242575%_
                                                        (##cdr _%$%hd242542242568%_)))
                                                   (let* ((_%key242578%_
                                                           _%$%hd242544242573%_)
                                                          (_%bind242580%_
                                                           _%$%tl242545242575%_)
                                                          (_%bind-rest242582%_
                                                           _%$%tl242543242570%_))
                                                     (_%$%K242541242565%_
                                                      _%bind-rest242582%_
                                                      _%bind242580%_
                                                      _%key242578%_)))
                                                 (_%$%else242539242555%_)))
                                           (_%$%else242539242555%_)))))
                                 (_%$%E242300242520%_)))))
                     (_%$%E242299242584%_))))
                (_%export-imports242137%_
                 (lambda (_%src242169%_ _%r242170%_)
                   (letrec* ((_%current-ctx242172%_
                              (gx#current-expander-context))
                             (_%current-phi242175%_
                              (gx#current-export-expander-phi))
                             (_%import->export242176%_
                              (lambda (_%in242257%_)
                                (let* ((_%$%in242258242266%_ _%in242257%_)
                                       (_%$%E242260242269%_
                                        (lambda ()
                                          (error '"No clause matching"
                                                 _%$%in242258242266%_
                                                 '((module-import
                                                    out
                                                    key
                                                    phi)))
                                          '#!void))
                                       (_%$%K242261242276%_
                                        (lambda (_%phi242272%_
                                                 _%key242273%_
                                                 _%out242274%_)
                                          (##structure
                                           gx#module-export::t
                                           _%current-ctx242172%_
                                           _%key242273%_
                                           _%phi242272%_
                                           _%key242273%_
                                           '#t))))
                                  (if (##structure-direct-instance-of?
                                       _%$%in242258242266%_
                                       'gx#module-import::t)
                                      (let* ((_%$%e242262242279%_
                                              (##unchecked-structure-ref
                                               _%$%in242258242266%_
                                               '1
                                               '#f
                                               '#f))
                                             (_%out242282%_
                                              _%$%e242262242279%_)
                                             (_%$%e242263242284%_
                                              (##unchecked-structure-ref
                                               _%$%in242258242266%_
                                               '2
                                               '#f
                                               '#f))
                                             (_%key242287%_
                                              _%$%e242263242284%_)
                                             (_%$%e242264242289%_
                                              (##unchecked-structure-ref
                                               _%$%in242258242266%_
                                               '3
                                               '#f
                                               '#f))
                                             (_%phi242292%_
                                              _%$%e242264242289%_))
                                        (_%$%K242261242276%_
                                         _%phi242292%_
                                         _%key242287%_
                                         _%out242282%_))
                                      (_%$%E242260242269%_)))))
                             (_%fold-e242177%_
                              (lambda (_%in242179%_ _%r242180%_)
                                (let* ((_%$%in242181242195%_ _%in242179%_)
                                       (_%$%else242184242203%_
                                        (lambda () _%r242180%_)))
                                  (let ((_%$%K242190242239%_
                                         (lambda (_%phi242235%_
                                                  _%key242236%_
                                                  _%out242237%_)
                                           (if (and (fx= _%phi242235%_
                                                         _%current-phi242175%_)
                                                    (eq? _%src242169%_
                                                         (##unchecked-structure-ref
                                                          _%out242237%_
                                                          '1
                                                          '#f
                                                          '#f)))
                                               (cons (_%import->export242176%_
                                                      _%in242179%_)
                                                     _%r242180%_)
                                               _%r242180%_)))
                                        (_%$%K242186242214%_
                                         (lambda (_%imports242207%_
                                                  _%phi242208%_
                                                  _%ctx242209%_)
                                           (if (and (fx= _%phi242208%_
                                                         _%current-phi242175%_)
                                                    (eq? _%src242169%_
                                                         _%ctx242209%_))
                                               (##fast-call
                                                foldl__0
                                                (lambda (_%in242211%_
                                                         _%r242212%_)
                                                  (cons (_%import->export242176%_
                                                         _%in242211%_)
                                                        _%r242212%_))
                                                _%r242180%_
                                                _%imports242207%_)
                                               _%r242180%_))))
                                    (let ((_%$%try-match242183242232%_
                                           (lambda ()
                                             (if (##structure-direct-instance-of?
                                                  _%$%in242181242195%_
                                                  'gx#import-set::t)
                                                 (let* ((_%$%e242187242217%_
                                                         (##unchecked-structure-ref
                                                          _%$%in242181242195%_
                                                          '1
                                                          '#f
                                                          '#f))
                                                        (_%$%e242188242222%_
                                                         (##unchecked-structure-ref
                                                          _%$%in242181242195%_
                                                          '2
                                                          '#f
                                                          '#f))
                                                        (_%$%e242189242227%_
                                                         (##unchecked-structure-ref
                                                          _%$%in242181242195%_
                                                          '3
                                                          '#f
                                                          '#f)))
                                                   (let ((_%ctx242220%_
                                                          _%$%e242187242217%_)
                                                         (_%phi242225%_
                                                          _%$%e242188242222%_)
                                                         (_%imports242230%_
                                                          _%$%e242189242227%_))
                                                     (_%$%K242186242214%_
                                                      _%imports242230%_
                                                      _%phi242225%_
                                                      _%ctx242220%_)))
                                                 (_%$%else242184242203%_)))))
                                      (if (##structure-direct-instance-of?
                                           _%$%in242181242195%_
                                           'gx#module-import::t)
                                          (let* ((_%$%e242191242242%_
                                                  (##unchecked-structure-ref
                                                   _%$%in242181242195%_
                                                   '1
                                                   '#f
                                                   '#f))
                                                 (_%$%e242192242247%_
                                                  (##unchecked-structure-ref
                                                   _%$%in242181242195%_
                                                   '2
                                                   '#f
                                                   '#f))
                                                 (_%$%e242193242252%_
                                                  (##unchecked-structure-ref
                                                   _%$%in242181242195%_
                                                   '3
                                                   '#f
                                                   '#f)))
                                            (let ((_%out242245%_
                                                   _%$%e242191242242%_)
                                                  (_%key242250%_
                                                   _%$%e242192242247%_)
                                                  (_%phi242255%_
                                                   _%$%e242193242252%_))
                                              (_%$%K242190242239%_
                                               _%phi242255%_
                                               _%key242250%_
                                               _%out242245%_)))
                                          (_%$%try-match242183242232%_))))))))
                     (cons (##structure
                            gx#export-set::t
                            _%src242169%_
                            _%current-phi242175%_
                            (##fast-call
                             foldl__0
                             _%fold-e242177%_
                             '()
                             (##unchecked-structure-ref
                              _%current-ctx242172%_
                              '8
                              '#f
                              '#f)))
                           _%r242170%_))))
                (_%export!242138%_
                 (lambda (_%rbody242154%_)
                   (letrec* ((_%current-ctx242156%_
                              (gx#current-expander-context))
                             (_%fold-e242159%_
                              (lambda (_%out242163%_ _%r242164%_)
                                (if (##structure-direct-instance-of?
                                     _%out242163%_
                                     'gx#module-export::t)
                                    (cons _%out242163%_ _%r242164%_)
                                    (if (##structure-direct-instance-of?
                                         _%out242163%_
                                         'gx#export-set::t)
                                        (##fast-call
                                         foldl__0
                                         cons
                                         _%r242164%_
                                         (##unchecked-structure-ref
                                          _%out242163%_
                                          '3
                                          '#f
                                          '#f))
                                        _%r242164%_)))))
                     (let ((_%body242161%_ (reverse _%rbody242154%_)))
                       (##unchecked-structure-set!
                        _%current-ctx242156%_
                        (##fast-call
                         foldl__0
                         _%fold-e242159%_
                         (##unchecked-structure-ref
                          _%current-ctx242156%_
                          '9
                          '#f
                          '#f)
                         _%body242161%_)
                        '9
                        '#f
                        '#f)
                       _%body242161%_))))
                (_%expanded-export?242139%_
                 (lambda (_%e242149%_)
                   (let ((_%$e242151%_
                          (##structure-direct-instance-of?
                           _%e242149%_
                           'gx#module-export::t)))
                     (if _%$e242151%_
                         _%$e242151%_
                         (##structure-direct-instance-of?
                          _%e242149%_
                          'gx#export-set::t))))))
        (if (or (##structure-instance-of?
                 (gx#current-expander-context)
                 'gx#module-context::t)
                _%internal-expand?242131%_)
            (let ((_%rbody242145%_
                   (gx#core-expand-import/export
                    _%stx242130%_
                    _%expanded-export?242139%_
                    'apply-export-expander
                    gx#current-export-expander-phi
                    _%expand1242136%_)))
              (if _%internal-expand?242131%_
                  (reverse _%rbody242145%_)
                  (##fast-call
                   gx#core-quote-syntax__1
                   (##fast-call
                    gx#core-cons
                    '%#export
                    (_%export!242138%_ _%rbody242145%_))
                   (##fast-call gx#stx-source _%stx242130%_))))
            (if (##structure-instance-of?
                 (gx#current-expander-context)
                 'gx#top-context::t)
                (##fast-call
                 gx#core-quote-syntax__1
                 (##fast-call gx#core-cons '%#begin '())
                 (##fast-call gx#stx-source _%stx242130%_))
                (gx#raise-syntax-error
                 '#f
                 '"Illegal context"
                 _%stx242130%_))))))
  (define gx#core-expand-export%__0
    (lambda (_%stx242634%_)
      (let ((_%internal-expand?242636%_ '#f))
        (gx#core-expand-export%__% _%stx242634%_ _%internal-expand?242636%_))))
  (define gx#core-expand-export%
    (lambda (_g245956_ #!optional (_g245957_ '#!missing-argument))
      (cond ((##eq? _g245957_ '#!missing-argument)
             (gx#core-expand-export%__0 _g245956_))
            (else (gx#core-expand-export%__% _g245956_ _g245957_)))))
  (define gx#core-expand-export-source
    (lambda (_%hd242127%_)
      (gx#core-expand-export%__%
       (cons 'export-macro% (cons _%hd242127%_ '()))
       '#t)))
  (define gx#core-expand-provide%
    (lambda (_%stx242097%_)
      (let* ((_%$%e242098242105%_ _%stx242097%_)
             (_%$%E242100242109%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242098242105%_)))
             (_%$%E242099242123%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242098242105%_)
                    (let ((_%$%e242101242113%_
                           (##fast-call gx#syntax-e _%$%e242098242105%_)))
                      (let ((_%$%hd242102242116%_ (##car _%$%e242101242113%_))
                            (_%$%tl242103242118%_ (##cdr _%$%e242101242113%_)))
                        (let ((_%body242121%_ _%$%tl242103242118%_))
                          (if (##fast-call gx#identifier-list? _%body242121%_)
                              (begin
                                (##fast-call
                                 gx#stx-for-each1
                                 gx#core-bind-feature!
                                 _%body242121%_)
                                (##fast-call
                                 gx#core-quote-syntax__1
                                 (##fast-call
                                  gx#core-cons
                                  '%#provide
                                  (##fast-call
                                   gx#stx-map1
                                   gx#core-quote-syntax
                                   _%body242121%_))
                                 (##fast-call gx#stx-source _%stx242097%_)))
                              (_%$%E242100242109%_)))))
                    (_%$%E242100242109%_)))))
        (_%$%E242099242123%_))))
  (define gx#core-bind-feature!__%
    (lambda (_%id242063%_ _%private?242064%_ _%phi242065%_ _%ctx242066%_)
      (##fast-call
       gx#core-bind-syntax!__%
       _%id242063%_
       ((if _%private?242064%_
            gx#make-private-feature-expander
            gx#make-feature-expander)
        (##fast-call gx#stx-e _%id242063%_))
       _%private?242064%_
       _%phi242065%_
       _%ctx242066%_)))
  (define gx#core-bind-feature!__0
    (lambda (_%id242071%_)
      (let* ((_%private?242073%_ '#f)
             (_%phi242075%_ (gx#current-expander-phi))
             (_%ctx242077%_ (gx#current-expander-context)))
        (gx#core-bind-feature!__%
         _%id242071%_
         _%private?242073%_
         _%phi242075%_
         _%ctx242077%_))))
  (define gx#core-bind-feature!__1
    (lambda (_%id242079%_ _%private?242080%_)
      (let* ((_%phi242082%_ (gx#current-expander-phi))
             (_%ctx242084%_ (gx#current-expander-context)))
        (gx#core-bind-feature!__%
         _%id242079%_
         _%private?242080%_
         _%phi242082%_
         _%ctx242084%_))))
  (define gx#core-bind-feature!__2
    (lambda (_%id242086%_ _%private?242087%_ _%phi242088%_)
      (let ((_%ctx242090%_ (gx#current-expander-context)))
        (gx#core-bind-feature!__%
         _%id242086%_
         _%private?242087%_
         _%phi242088%_
         _%ctx242090%_))))
  (define gx#core-bind-feature!
    (lambda (_g245958_
             #!optional
             (_g245959_ '#!missing-argument)
             (_g245960_ '#!missing-argument)
             (_g245961_ '#!missing-argument))
      (cond ((##eq? _g245959_ '#!missing-argument)
             (gx#core-bind-feature!__0 _g245958_))
            ((##eq? _g245960_ '#!missing-argument)
             (gx#core-bind-feature!__1 _g245958_ _g245959_))
            ((##eq? _g245961_ '#!missing-argument)
             (gx#core-bind-feature!__2 _g245958_ _g245959_ _g245960_))
            (else
             (gx#core-bind-feature!__%
              _g245958_
              _g245959_
              _g245960_
              _g245961_))))))
