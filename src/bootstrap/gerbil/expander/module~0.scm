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
    (lambda _%$args245085%_
      (##apply make-instance gx#module-import::t _%$args245085%_)))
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
    (lambda _%$args245082%_
      (##apply make-instance gx#module-export::t _%$args245082%_)))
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
    (lambda _%$args245079%_
      (##apply make-instance gx#import-set::t _%$args245079%_)))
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
    (lambda _%$args245076%_
      (##apply make-instance gx#export-set::t _%$args245076%_)))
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
    (lambda _%$args245073%_
      (##apply make-instance gx#import-expander::t _%$args245073%_)))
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
    (lambda _%$args245070%_
      (##apply make-instance gx#export-expander::t _%$args245070%_)))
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
    (lambda _%$args245067%_
      (##apply make-instance gx#import-export-expander::t _%$args245067%_)))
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
    (lambda (_%path245064%_ _%fun245065%_)
      (call-with-input-file
       (cons 'path: (cons _%path245064%_ gx#source-file-settings))
       _%fun245065%_)))
  (define gx#module-context:::init!
    (lambda (_%self245038%_
             _%id245039%_
             _%super245040%_
             _%ns245041%_
             _%path245042%_)
      (let ((_%self245052%_ _%self245038%_))
        (if (##fx< '12 (##structure-length _%self245052%_))
            (begin
              (##unchecked-structure-set!
               _%self245052%_
               _%id245039%_
               '1
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self245052%_
               (##fast-call make-symbolic-table__% '#f '0)
               '2
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self245052%_
               _%super245040%_
               '3
               '#f
               '#f)
              (##unchecked-structure-set! _%self245052%_ '#f '4 '#f '#f)
              (##unchecked-structure-set! _%self245052%_ '#f '5 '#f '#f)
              (##unchecked-structure-set!
               _%self245052%_
               _%ns245041%_
               '6
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self245052%_
               _%path245042%_
               '7
               '#f
               '#f)
              (##unchecked-structure-set! _%self245052%_ '() '8 '#f '#f)
              (##unchecked-structure-set! _%self245052%_ '() '9 '#f '#f)
              (##unchecked-structure-set! _%self245052%_ '#f '10 '#f '#f)
              (##unchecked-structure-set! _%self245052%_ '#f '11 '#f '#f)
              (##unchecked-structure-set! _%self245052%_ '() '12 '#f '#f)
              '#!void)
            (error '"struct-instance-init!: too many arguments for struct"
                   _%self245052%_
                   '12
                   (##structure-length _%self245052%_))))))
  (##fast-call
   bind-method!__%
   gx#module-context::t
   ':init!
   gx#module-context:::init!
   '#f)
  (define gx#prelude-context:::init!__%
    (lambda (_%self244862%_ _%ctx244863%_ _%root244864%_)
      (let* ((_%self244874%_ _%self244862%_)
             (_%super244892%_
              (let ((_%$e244886%_ _%root244864%_))
                (if _%$e244886%_
                    _%$e244886%_
                    (let ((_%$e244889%_ (##fast-call gx#core-context-root__0)))
                      (if _%$e244889%_
                          _%$e244889%_
                          (let ((__obj245133
                                 (##structure gx#root-context::t '#f '#f)))
                            (let ((__constructor245134
                                   (let ((__initializer245135
                                          (##unchecked-structure-ref
                                           gx#root-context::t
                                           '14
                                           '#f
                                           '#f)))
                                     (if __initializer245135
                                         __initializer245135
                                         (##fast-call
                                          __resolve-class-initializer
                                          gx#root-context::t
                                          __obj245133)))))
                              (if __constructor245134
                                  (__constructor245134 __obj245133)
                                  (error '"missing constructor method implementation"
                                         'class:
                                         gx#root-context::t
                                         'method:
                                         ':init!)))
                            __obj245133)))))))
        (if _%ctx244863%_
            (let ((_%id244895%_
                   (##structure-ref
                    _%ctx244863%_
                    '1
                    gx#expander-context::t
                    '#f))
                  (_%path244896%_
                   (##structure-ref _%ctx244863%_ '7 gx#module-context::t '#f))
                  (_%in244897%_
                   (map gx#core-module-export->import
                        (##structure-ref
                         _%ctx244863%_
                         '9
                         gx#module-context::t
                         '#f)))
                  (_%e244898%_
                   (##fast-call
                    make-atomic-promise
                    (lambda () (gx#eval-module _%ctx244863%_)))))
              (if (##fx< '8 (##structure-length _%self244874%_))
                  (begin
                    (##unchecked-structure-set!
                     _%self244874%_
                     _%id244895%_
                     '1
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%self244874%_
                     (##fast-call
                      make-symbolic-table__%
                      (##length _%in244897%_)
                      '0)
                     '2
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%self244874%_
                     _%super244892%_
                     '3
                     '#f
                     '#f)
                    (##unchecked-structure-set! _%self244874%_ '#f '4 '#f '#f)
                    (##unchecked-structure-set! _%self244874%_ '#f '5 '#f '#f)
                    (##unchecked-structure-set!
                     _%self244874%_
                     _%path244896%_
                     '6
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%self244874%_
                     _%in244897%_
                     '7
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%self244874%_
                     _%e244898%_
                     '8
                     '#f
                     '#f)
                    '#!void)
                  (error '"struct-instance-init!: too many arguments for struct"
                         _%self244874%_
                         '8
                         (##structure-length _%self244874%_)))
              (for-each
               (lambda (_%$%g244899244901%_)
                 (gx#core-bind-weak-import!__%
                  _%$%g244899244901%_
                  _%self244874%_))
               _%in244897%_))
            (if (##fx< '8 (##structure-length _%self244874%_))
                (begin
                  (##unchecked-structure-set! _%self244874%_ '#f '1 '#f '#f)
                  (##unchecked-structure-set!
                   _%self244874%_
                   (##fast-call make-symbolic-table__% '#f '0)
                   '2
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   _%self244874%_
                   _%super244892%_
                   '3
                   '#f
                   '#f)
                  (##unchecked-structure-set! _%self244874%_ '#f '4 '#f '#f)
                  (##unchecked-structure-set! _%self244874%_ '#f '5 '#f '#f)
                  (##unchecked-structure-set! _%self244874%_ '#f '6 '#f '#f)
                  (##unchecked-structure-set! _%self244874%_ '() '7 '#f '#f)
                  (##unchecked-structure-set! _%self244874%_ '#f '8 '#f '#f)
                  '#!void)
                (error '"struct-instance-init!: too many arguments for struct"
                       _%self244874%_
                       '8
                       (##structure-length _%self244874%_)))))))
  (define gx#prelude-context:::init!__0
    (lambda (_%self244907%_ _%ctx244908%_)
      (let ((_%root244910%_ '#f))
        (gx#prelude-context:::init!__%
         _%self244907%_
         _%ctx244908%_
         _%root244910%_))))
  (define gx#prelude-context:::init!
    (lambda (_g245141_ _g245142_ #!optional (_g245143_ '#!missing-argument))
      (cond ((##eq? _g245143_ '#!missing-argument)
             (gx#prelude-context:::init!__0 _g245141_ _g245142_))
            (else
             (gx#prelude-context:::init!__% _g245141_ _g245142_ _g245143_)))))
  (##fast-call
   bind-method!__%
   gx#prelude-context::t
   ':init!
   gx#prelude-context:::init!
   '#f)
  (define gx#import-export-expander-init!
    (lambda (_%self244736%_ _%e244737%_)
      (if (##fx< '3 (##structure-length _%self244736%_))
          (begin
            (##unchecked-structure-set! _%self244736%_ _%e244737%_ '1 '#f '#f)
            (##unchecked-structure-set!
             _%self244736%_
             (gx#current-expander-context)
             '2
             '#f
             '#f)
            (##unchecked-structure-set!
             _%self244736%_
             (fx- (gx#current-expander-phi) '1)
             '3
             '#f
             '#f)
            '#!void)
          (error '"struct-instance-init!: too many arguments for struct"
                 _%self244736%_
                 '3
                 (##structure-length _%self244736%_)))))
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
    (lambda (_%$%g244362244365%_ _%$%g244363244367%_)
      (##fast-call
       gx#core-apply-user-expander__%
       _%$%g244362244365%_
       _%$%g244363244367%_
       'apply-import-expander)))
  (##fast-call
   bind-method!__%
   gx#import-expander::t
   'apply-import-expander
   gx#import-expander::apply-import-expander
   '#f)
  (define gx#export-expander::apply-export-expander
    (lambda (_%$%g244233244236%_ _%$%g244234244238%_)
      (##fast-call
       gx#core-apply-user-expander__%
       _%$%g244233244236%_
       _%$%g244234244238%_
       'apply-export-expander)))
  (##fast-call
   bind-method!__%
   gx#export-expander::t
   'apply-export-expander
   gx#export-expander::apply-export-expander
   '#f)
  (define gx#module-source-path
    (lambda (_%ctx244104%_)
      (let* ((_%path244106%_
              (##structure-ref _%ctx244104%_ '7 gx#module-context::t '#f))
             (_%path244108%_
              (if (pair? _%path244106%_)
                  (##last _%path244106%_)
                  _%path244106%_)))
        (if (string? _%path244108%_) _%path244108%_ '#f))))
  (define gx#import-module__%
    (lambda (_%path244080%_ _%reload?244081%_ _%eval?244082%_)
      (let ((_%ctx244084%_
             ((gx#current-expander-module-import)
              _%path244080%_
              _%reload?244081%_)))
        (if (and _%ctx244084%_ _%eval?244082%_)
            (gx#eval-module _%ctx244084%_)
            '#!void)
        _%ctx244084%_)))
  (define gx#import-module__0
    (lambda (_%path244089%_)
      (let* ((_%reload?244091%_ '#f) (_%eval?244093%_ '#f))
        (gx#import-module__%
         _%path244089%_
         _%reload?244091%_
         _%eval?244093%_))))
  (define gx#import-module__1
    (lambda (_%path244095%_ _%reload?244096%_)
      (let ((_%eval?244098%_ '#f))
        (gx#import-module__%
         _%path244095%_
         _%reload?244096%_
         _%eval?244098%_))))
  (define gx#import-module
    (lambda (_g245144_
             #!optional
             (_g245145_ '#!missing-argument)
             (_g245146_ '#!missing-argument))
      (cond ((##eq? _g245145_ '#!missing-argument)
             (gx#import-module__0 _g245144_))
            ((##eq? _g245146_ '#!missing-argument)
             (gx#import-module__1 _g245144_ _g245145_))
            (else (gx#import-module__% _g245144_ _g245145_ _g245146_)))))
  (define gx#eval-module
    (lambda (_%mod244077%_) ((gx#current-expander-module-eval) _%mod244077%_)))
  (define gx#core-eval-module
    (lambda (_%obj244056%_)
      (letrec ((_%force-e244058%_
                (lambda (_%getf244072%_ _%e244073%_)
                  (##fast-call
                   call-with-parameters__1
                   (lambda ()
                     (##fast-call
                      call-with-parameters__1
                      (lambda () (force (_%getf244072%_ _%e244073%_)))
                      gx#current-expander-phi
                      '0))
                   gx#current-expander-context
                   _%e244073%_))))
        (let _%recur244060%_ ((_%e244062%_ _%obj244056%_))
          (if (##structure-instance-of? _%e244062%_ 'gx#module-context::t)
              (let ()
                (let ((_%$e244065%_ (gx#core-context-prelude__% _%e244062%_)))
                  (if _%$e244065%_ (_%recur244060%_ _%$e244065%_) '#!void))
                (_%force-e244058%_ gx#module-context-e _%e244062%_))
              (if (##structure-instance-of? _%e244062%_ 'gx#prelude-context::t)
                  (_%force-e244058%_ gx#prelude-context-e _%e244062%_)
                  (if (##fast-call gx#stx-string? _%e244062%_)
                      (_%recur244060%_
                       (gx#import-module__0
                        (gx#core-resolve-module-path__0 _%e244062%_)))
                      (if (gx#core-library-module-path? _%e244062%_)
                          (_%recur244060%_
                           (gx#import-module__0
                            (gx#core-resolve-library-module-path _%e244062%_)))
                          (error '"cannot eval module" _%obj244056%_)))))))))
  (define gx#core-context-prelude__%
    (lambda (_%ctx244036%_)
      (let _%lp244038%_ ((_%e244040%_ _%ctx244036%_))
        (if (or (##structure-instance-of? _%e244040%_ 'gx#module-context::t)
                (##structure-instance-of? _%e244040%_ 'gx#local-context::t))
            (_%lp244038%_ (##unchecked-structure-ref _%e244040%_ '3 '#f '#f))
            (if (##structure-instance-of? _%e244040%_ 'gx#prelude-context::t)
                _%e244040%_
                '#f)))))
  (define gx#core-context-prelude__0
    (lambda ()
      (let ((_%ctx244052%_ (gx#current-expander-context)))
        (gx#core-context-prelude__% _%ctx244052%_))))
  (define gx#core-context-prelude
    (lambda (#!optional (_g245147_ '#!missing-argument))
      (cond ((##eq? _g245147_ '#!missing-argument)
             (gx#core-context-prelude__0))
            (else (gx#core-context-prelude__% _g245147_)))))
  (define gx#core-module->prelude-context
    (lambda (_%ctx244023%_)
      (let ((_%$e244025%_
             (##fast-call hash-get gx#__module-registry _%ctx244023%_)))
        (if _%$e244025%_
            _%$e244025%_
            (let ((_%pre244029%_
                   (let ((__obj245136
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
                     (gx#prelude-context:::init!__0 __obj245136 _%ctx244023%_)
                     __obj245136)))
              (##fast-call
               hash-put!
               gx#__module-registry
               _%ctx244023%_
               _%pre244029%_)
              _%pre244029%_)))))
  (define gx#core-import-module__%
    (lambda (_%rpath243864%_ _%reload?243865%_)
      (letrec ((_%import-source243867%_
                (lambda (_%path243955%_)
                  (if (member _%path243955%_ (gx#current-expander-path))
                      (gx#raise-syntax-error
                       '#f
                       '"Cyclic expansion"
                       (append (member _%path243955%_
                                       (reverse (gx#current-expander-path)))
                               (cons _%path243955%_ '())))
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
                                    (let ((_g245148_
                                           (gx#core-read-module
                                            _%path243955%_)))
                                      (begin
                                        (let ((_g245149_
                                               (if (##values? _g245148_)
                                                   (##values-length _g245148_)
                                                   1)))
                                          (if (not (##fx= _g245149_ 4))
                                              (error "Context expects 4 values"
                                                     _g245149_)))
                                        (let ((_%pre243963%_
                                               (##values-ref _g245148_ 0))
                                              (_%id243964%_
                                               (##values-ref _g245148_ 1))
                                              (_%ns243965%_
                                               (##values-ref _g245148_ 2))
                                              (_%body243966%_
                                               (##values-ref _g245148_ 3)))
                                          (let* ((_%prelude243976%_
                                                  (if (##structure-instance-of?
                                                       _%pre243963%_
                                                       'gx#prelude-context::t)
                                                      _%pre243963%_
                                                      (if (##structure-instance-of?
                                                           _%pre243963%_
                                                           'gx#module-context::t)
                                                          (gx#core-module->prelude-context
                                                           _%pre243963%_)
                                                          (if (string? _%pre243963%_)
                                                              (gx#core-module->prelude-context
                                                               (gx#core-import-module__0
                                                                _%pre243963%_))
                                                              (if _%pre243963%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (error '"cannot import module; unknown prelude"
                                 _%rpath243864%_
                                 _%pre243963%_)
                          (let ((_%$e243972%_
                                 (gx#current-expander-module-prelude)))
                            (if _%$e243972%_
                                _%$e243972%_
                                (let ((__obj245137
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
                                   __obj245137
                                   '#f)
                                  __obj245137))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%body243990%_
                                                  (if (and (string? _%pre243963%_)
                                                           (not (equal? (path-extension
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%path243955%_)
                                '".ssi")))
              (let ((_%$e243978%_
                     (gx#core-prelude-readtable _%prelude243976%_)))
                (if _%$e243978%_
                    (let ((_%rt243981%_ _%$e243978%_))
                      (##fast-call
                       call-with-parameters__1
                       (lambda ()
                         (let ((_g245150_
                                (gx#core-read-module/sexp _%path243955%_)))
                           (begin
                             #!void
                             (let ((_%pre243984%_ (##values-ref _g245150_ 0))
                                   (_%id243985%_ (##values-ref _g245150_ 1))
                                   (_%ns243986%_ (##values-ref _g245150_ 2))
                                   (_%forms243987%_
                                    (##values-ref _g245150_ 3)))
                               _%forms243987%_))))
                       current-readtable
                       _%rt243981%_))
                    _%body243966%_))
              _%body243966%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%ctx243992%_
                                                  (let ((__obj245138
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
                                                     __obj245138
                                                     _%id243964%_
                                                     _%prelude243976%_
                                                     _%ns243965%_
                                                     _%path243955%_)
                                                    __obj245138))
                                                 (_%body244007%_
                                                  (gx#core-expand-module-begin
                                                   _%body243990%_
                                                   _%ctx243992%_))
                                                 (_%body244009%_
                                                  (##fast-call
                                                   gx#core-quote-syntax__%
                                                   (##fast-call
                                                    gx#core-cons
                                                    '%#begin
                                                    _%body244007%_)
                                                   _%path243955%_
                                                   _%ctx243992%_
                                                   '())))
                                            (##unchecked-structure-set!
                                             _%ctx243992%_
                                             (##fast-call
                                              make-atomic-promise
                                              (lambda ()
                                                (##fast-call
                                                 gx#eval-syntax*
                                                 _%body244009%_)))
                                             '10
                                             '#f
                                             '#f)
                                            (##unchecked-structure-set!
                                             _%ctx243992%_
                                             _%body244009%_
                                             '11
                                             '#f
                                             '#f)
                                            (##fast-call
                                             hash-put!
                                             gx#__module-registry
                                             _%path243955%_
                                             _%ctx243992%_)
                                            (##fast-call
                                             hash-put!
                                             gx#__module-registry
                                             _%id243964%_
                                             _%ctx243992%_)
                                            _%ctx243992%_)))))
                                  gx#current-export-expander-phi
                                  '#f))
                               gx#current-import-expander-phi
                               '#f))
                            gx#current-expander-path
                            (cons _%path243955%_ (gx#current-expander-path))))
                         gx#current-expander-phi
                         '0))
                      gx#current-expander-marks
                      '()))
                   gx#current-expander-context
                   (##fast-call gx#core-context-root__0))))
               (_%import-submodule243868%_
                (lambda (_%rpath243884%_)
                  (let* ((_%$%rpath243885243892%_ _%rpath243884%_)
                         (_%$%E243887243895%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%rpath243885243892%_
                                   '([origin . refs]))
                            '#!void))
                         (_%$%K243888243943%_
                          (lambda (_%refs243898%_ _%origin243899%_)
                            (let ((_%ctx243901%_
                                   (if _%origin243899%_
                                       (gx#core-import-module__%
                                        _%origin243899%_
                                        _%reload?243865%_)
                                       (gx#current-expander-context))))
                              (let _%lp243903%_ ((_%rest243905%_
                                                  _%refs243898%_)
                                                 (_%ctx243906%_ _%ctx243901%_))
                                (let* ((_%$%rest243907243915%_ _%rest243905%_)
                                       (_%$%else243909243923%_
                                        (lambda () _%ctx243906%_))
                                       (_%$%K243911243931%_
                                        (lambda (_%rest243926%_ _%id243927%_)
                                          (let ((_%bind243929%_
                                                 (##fast-call
                                                  gx#resolve-identifier__%
                                                  _%id243927%_
                                                  '0
                                                  _%ctx243906%_)))
                                            (if (and (##structure-direct-instance-of?
                                                      _%bind243929%_
                                                      'gx#syntax-binding::t)
                                                     (##structure-instance-of?
                                                      (##unchecked-structure-ref
                                                       _%bind243929%_
                                                       '5
                                                       '#f
                                                       '#f)
                                                      'gx#module-context::t))
                                                (_%lp243903%_
                                                 _%rest243926%_
                                                 (##unchecked-structure-ref
                                                  _%bind243929%_
                                                  '5
                                                  '#f
                                                  '#f))
                                                (error '"cannot import submodule; not bound as a module"
                                                       _%rpath243884%_
                                                       _%id243927%_
                                                       _%bind243929%_))))))
                                  (if (pair? _%$%rest243907243915%_)
                                      (let ((_%$%hd243912243934%_
                                             (##car _%$%rest243907243915%_))
                                            (_%$%tl243913243936%_
                                             (##cdr _%$%rest243907243915%_)))
                                        (let* ((_%id243939%_
                                                _%$%hd243912243934%_)
                                               (_%rest243941%_
                                                _%$%tl243913243936%_))
                                          (_%$%K243911243931%_
                                           _%rest243941%_
                                           _%id243939%_)))
                                      (_%$%else243909243923%_))))))))
                    (if (pair? _%$%rpath243885243892%_)
                        (let ((_%$%hd243889243946%_
                               (##car _%$%rpath243885243892%_))
                              (_%$%tl243890243948%_
                               (##cdr _%$%rpath243885243892%_)))
                          (let* ((_%origin243951%_ _%$%hd243889243946%_)
                                 (_%refs243953%_ _%$%tl243890243948%_))
                            (_%$%K243888243943%_
                             _%refs243953%_
                             _%origin243951%_)))
                        (_%$%E243887243895%_))))))
        (let ((_%$e243870%_
               (if _%reload?243865%_
                   '#f
                   (##fast-call
                    hash-get
                    gx#__module-registry
                    _%rpath243864%_))))
          (if _%$e243870%_
              _%$e243870%_
              (if (list? _%rpath243864%_)
                  (_%import-submodule243868%_ _%rpath243864%_)
                  (if (gx#core-library-module-path? _%rpath243864%_)
                      (let ((_%ctx243875%_
                             (gx#core-import-module__%
                              (gx#core-resolve-library-module-path
                               _%rpath243864%_)
                              _%reload?243865%_)))
                        (##fast-call
                         hash-put!
                         gx#__module-registry
                         _%rpath243864%_
                         _%ctx243875%_)
                        _%ctx243875%_)
                      (let* ((_%npath243878%_ (path-normalize _%rpath243864%_))
                             (_%$e243880%_
                              (if _%reload?243865%_
                                  '#f
                                  (##fast-call
                                   hash-get
                                   gx#__module-registry
                                   _%npath243878%_))))
                        (if _%$e243880%_
                            _%$e243880%_
                            (_%import-source243867%_ _%npath243878%_))))))))))
  (define gx#core-import-module__0
    (lambda (_%rpath244016%_)
      (let ((_%reload?244018%_ '#f))
        (gx#core-import-module__% _%rpath244016%_ _%reload?244018%_))))
  (define gx#core-import-module
    (lambda (_g245151_ #!optional (_g245152_ '#!missing-argument))
      (cond ((##eq? _g245152_ '#!missing-argument)
             (gx#core-import-module__0 _g245151_))
            (else (gx#core-import-module__% _g245151_ _g245152_)))))
  (define gx#core-prelude-readtable
    (lambda (_%prelude243854%_)
      (let ((_%$%binding243855243857%_
             (##fast-call
              gx#resolve-identifier__%
              'lang-readtable
              '1
              _%prelude243854%_)))
        (if _%$%binding243855243857%_
            (let* ((_%binding243859%_ _%$%binding243855243857%_)
                   (_%make-rt243861%_
                    (##fast-call
                     gx#eval-syntax__0
                     (##structure-ref
                      _%binding243859%_
                      '1
                      gx#binding::t
                      '#f))))
              (if (procedure? _%make-rt243861%_)
                  '#!void
                  (error '"expected procedure" _%make-rt243861%_))
              (_%make-rt243861%_))
            '#f))))
  (define gx#core-read-module
    (lambda (_%path243837%_)
      (##fast-call
       with-catch
       (lambda (_%exn243839%_)
         (if (##fast-call datum-parsing-exception? _%exn243839%_)
             (let ((_%pos243841%_
                    (##fast-call
                     datum-parsing-exception-filepos
                     _%exn243839%_)))
               (if (= _%pos243841%_ '0)
                   (gx#core-read-module/lang _%path243837%_)
                   (gx#raise-syntax-error
                    'read-module
                    '"error reading module"
                    _%path243837%_
                    (##fast-call
                     call-with-parameters__1
                     (lambda ()
                       (call-with-output-string
                        '""
                        (lambda (_%$%g243843243845%_)
                          (##fast-call
                           display-exception__%
                           _%exn243839%_
                           _%$%g243843243845%_))))
                     dump-stack-trace?
                     '#f)
                    (cons 'line:
                          (cons (##filepos-line _%pos243841%_)
                                (cons 'col:
                                      (cons (##filepos-col _%pos243841%_)
                                            '())))))))
             (gx#raise-syntax-error
              'read-module
              '"error reading module"
              _%path243837%_
              (##fast-call
               call-with-parameters__1
               (lambda ()
                 (call-with-output-string
                  '""
                  (lambda (_%$%g243848243850%_)
                    (##fast-call
                     display-exception__%
                     _%exn243839%_
                     _%$%g243848243850%_))))
               dump-stack-trace?
               '#f))))
       (lambda () (gx#core-read-module/sexp _%path243837%_)))))
  (define gx#core-read-module/sexp
    (lambda (_%path243689%_)
      (let _%lp243691%_ ((_%body243693%_
                          (##fast-call read-syntax-from-file _%path243689%_))
                         (_%pre243694%_ '#f)
                         (_%ns243695%_ '#f)
                         (_%pkg243696%_ '#f))
        (let* ((_%$%e243697243721%_ _%body243693%_)
               (_%$%E243713243747%_
                (lambda ()
                  (let ((_g245153_
                         (if _%pkg243696%_
                             (values _%pre243694%_ _%ns243695%_ _%pkg243696%_)
                             (gx#core-read-module-package
                              _%path243689%_
                              _%pre243694%_
                              _%ns243695%_))))
                    (begin
                      #!void
                      (let ((_%pre243725%_ (##values-ref _g245153_ 0))
                            (_%ns243726%_ (##values-ref _g245153_ 1))
                            (_%pkg243727%_ (##values-ref _g245153_ 2)))
                        (let* ((_%prelude243733%_
                                (if (gx#core-bound-module-prelude?
                                     _%pre243725%_)
                                    (##fast-call
                                     gx#syntax-local-e__0
                                     _%pre243725%_)
                                    (if (gx#core-library-module-path?
                                         _%pre243725%_)
                                        (gx#core-resolve-library-module-path
                                         _%pre243725%_)
                                        (if (##fast-call
                                             gx#stx-string?
                                             _%pre243725%_)
                                            (gx#core-resolve-module-path__%
                                             _%pre243725%_
                                             _%path243689%_)
                                            (##fast-call
                                             gx#stx-e
                                             _%pre243725%_)))))
                               (_%path-id243735%_
                                (gx#core-module-path->namespace
                                 _%path243689%_))
                               (_%pkg-id243737%_
                                (if _%pkg243727%_
                                    (string-append
                                     _%pkg243727%_
                                     '"/"
                                     _%path-id243735%_)
                                    _%path-id243735%_))
                               (_%module-id243739%_
                                (##string->symbol _%pkg-id243737%_))
                               (_%module-ns243744%_
                                (if (eq? _%ns243726%_ '#!void)
                                    '#f
                                    (let ((_%$e243741%_ _%ns243726%_))
                                      (if _%$e243741%_
                                          _%$e243741%_
                                          _%pkg-id243737%_)))))
                          (values _%prelude243733%_
                                  _%module-id243739%_
                                  _%module-ns243744%_
                                  _%body243693%_)))))))
               (_%$%E243706243779%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e243697243721%_)
                      (let ((_%$%e243714243751%_
                             (##fast-call gx#syntax-e _%$%e243697243721%_)))
                        (let ((_%$%hd243715243754%_
                               (##car _%$%e243714243751%_))
                              (_%$%tl243716243756%_
                               (##cdr _%$%e243714243751%_)))
                          (if (eq? (##fast-call gx#stx-e _%$%hd243715243754%_)
                                   'package:)
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl243716243756%_)
                                  (let ((_%$%e243717243759%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl243716243756%_)))
                                    (let ((_%$%hd243718243762%_
                                           (##car _%$%e243717243759%_))
                                          (_%$%tl243719243764%_
                                           (##cdr _%$%e243717243759%_)))
                                      (let* ((_%pkg243767%_
                                              _%$%hd243718243762%_)
                                             (_%rest243769%_
                                              _%$%tl243719243764%_)
                                             (_%pkg243777%_
                                              (if (##fast-call
                                                   gx#identifier?
                                                   _%pkg243767%_)
                                                  (symbol->string
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%pkg243767%_))
                                                  (if (or (##fast-call
                                                           gx#stx-string?
                                                           _%pkg243767%_)
                                                          (##fast-call
                                                           gx#stx-false?
                                                           _%pkg243767%_))
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%pkg243767%_)
                                                      (gx#raise-syntax-error
                                                       'import
                                                       '"Bad syntax; Illegal package name"
                                                       _%pkg243767%_)))))
                                        (_%lp243691%_
                                         _%rest243769%_
                                         _%pre243694%_
                                         _%ns243695%_
                                         _%pkg243777%_))))
                                  (_%$%E243713243747%_))
                              (_%$%E243713243747%_))))
                      (_%$%E243713243747%_))))
               (_%$%E243699243809%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e243697243721%_)
                      (let ((_%$%e243707243783%_
                             (##fast-call gx#syntax-e _%$%e243697243721%_)))
                        (let ((_%$%hd243708243786%_
                               (##car _%$%e243707243783%_))
                              (_%$%tl243709243788%_
                               (##cdr _%$%e243707243783%_)))
                          (if (eq? (##fast-call gx#stx-e _%$%hd243708243786%_)
                                   'namespace:)
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl243709243788%_)
                                  (let ((_%$%e243710243791%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl243709243788%_)))
                                    (let ((_%$%hd243711243794%_
                                           (##car _%$%e243710243791%_))
                                          (_%$%tl243712243796%_
                                           (##cdr _%$%e243710243791%_)))
                                      (let* ((_%ns243799%_
                                              _%$%hd243711243794%_)
                                             (_%rest243801%_
                                              _%$%tl243712243796%_)
                                             (_%ns243807%_
                                              (if (##fast-call
                                                   gx#identifier?
                                                   _%ns243799%_)
                                                  (symbol->string
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%ns243799%_))
                                                  (if (##fast-call
                                                       gx#stx-string?
                                                       _%ns243799%_)
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%ns243799%_)
                                                      (if (##fast-call
                                                           gx#stx-false?
                                                           _%ns243799%_)
                                                          '#!void
                                                          (gx#raise-syntax-error
                                                           'import
                                                           '"Bad syntax; illegal namespace"
                                                           _%ns243799%_))))))
                                        (_%lp243691%_
                                         _%rest243801%_
                                         _%pre243694%_
                                         _%ns243807%_
                                         _%pkg243696%_))))
                                  (_%$%E243706243779%_))
                              (_%$%E243706243779%_))))
                      (_%$%E243706243779%_))))
               (_%$%E243698243833%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e243697243721%_)
                      (let ((_%$%e243700243813%_
                             (##fast-call gx#syntax-e _%$%e243697243721%_)))
                        (let ((_%$%hd243701243816%_
                               (##car _%$%e243700243813%_))
                              (_%$%tl243702243818%_
                               (##cdr _%$%e243700243813%_)))
                          (if (eq? (##fast-call gx#stx-e _%$%hd243701243816%_)
                                   'prelude:)
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl243702243818%_)
                                  (let ((_%$%e243703243821%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl243702243818%_)))
                                    (let ((_%$%hd243704243824%_
                                           (##car _%$%e243703243821%_))
                                          (_%$%tl243705243826%_
                                           (##cdr _%$%e243703243821%_)))
                                      (let* ((_%prelude243829%_
                                              _%$%hd243704243824%_)
                                             (_%rest243831%_
                                              _%$%tl243705243826%_))
                                        (_%lp243691%_
                                         _%rest243831%_
                                         _%prelude243829%_
                                         _%ns243695%_
                                         _%pkg243696%_))))
                                  (_%$%E243699243809%_))
                              (_%$%E243699243809%_))))
                      (_%$%E243699243809%_)))))
          (_%$%E243698243833%_)))))
  (define gx#core-read-module/lang
    (lambda (_%path243510%_)
      (letrec ((_%default-read-module-body243512%_
                (lambda (_%inp243681%_)
                  (let _%lp243683%_ ((_%body243685%_ '()))
                    (let ((_%next243687%_
                           (##fast-call read-syntax__% _%inp243681%_)))
                      (if (eof-object? _%next243687%_)
                          (reverse _%body243685%_)
                          (_%lp243683%_
                           (cons _%next243687%_ _%body243685%_)))))))
               (_%read-body243513%_
                (lambda (_%inp243598%_
                         _%pre243599%_
                         _%ns243600%_
                         _%pkg243601%_
                         _%args243602%_)
                  (let ((_g245154_
                         (if _%pkg243601%_
                             (values _%pre243599%_ _%ns243600%_ _%pkg243601%_)
                             (gx#core-read-module-package
                              _%path243510%_
                              _%pre243599%_
                              _%ns243600%_))))
                    (begin
                      #!void
                      (let ((_%pre243604%_ (##values-ref _g245154_ 0))
                            (_%ns243605%_ (##values-ref _g245154_ 1))
                            (_%pkg243606%_ (##values-ref _g245154_ 2)))
                        (let* ((_%prelude243608%_
                                (gx#import-module__0 _%pre243604%_))
                               (_%read-module-body243663%_
                                (let ((_%$e243654%_
                                       (##fast-call
                                        find
                                        (lambda (_%$%e243609243611%_)
                                          (let* ((_%$%$%e243609243613243623%_
                                                  _%$%e243609243611%_)
                                                 (_%$%else243615243631%_
                                                  (lambda () '#f))
                                                 (_%$%K243617243635%_
                                                  (lambda () '#t)))
                                            (if (##structure-direct-instance-of?
                                                 _%$%$%e243609243613243623%_
                                                 'gx#module-export::t)
                                                (let* ((_%$%e243618243638%_
                                                        (##unchecked-structure-ref
                                                         _%$%$%e243609243613243623%_
                                                         '1
                                                         '#f
                                                         '#f))
                                                       (_%$%e243619243641%_
                                                        (##unchecked-structure-ref
                                                         _%$%$%e243609243613243623%_
                                                         '2
                                                         '#f
                                                         '#f))
                                                       (_%$%e243620243644%_
                                                        (##unchecked-structure-ref
                                                         _%$%$%e243609243613243623%_
                                                         '3
                                                         '#f
                                                         '#f)))
                                                  (if (##eq? _%$%e243620243644%_
                                                             '1)
                                                      (let ((_%$%e243621243647%_
                                                             (##unchecked-structure-ref
                                                              _%$%$%e243609243613243623%_
                                                              '4
                                                              '#f
                                                              '#f)))
                                                        (if (eq? _%$%e243621243647%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         'read-module-body)
                    (_%$%K243617243635%_)
                    (_%$%else243615243631%_)))
              (_%$%else243615243631%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%else243615243631%_))))
                                        (##unchecked-structure-ref
                                         _%prelude243608%_
                                         '9
                                         '#f
                                         '#f))))
                                  (if _%$e243654%_
                                      (let* ((_%xport243657%_ _%$e243654%_)
                                             (_%proc243660%_
                                              (##fast-call
                                               with-catch
                                               void
                                               (lambda ()
                                                 (##fast-call
                                                  gx#eval-syntax__0
                                                  (##structure-ref
                                                   (gx#core-resolve-module-export
                                                    _%xport243657%_)
                                                   '1
                                                   gx#binding::t
                                                   '#f))))))
                                        (if (procedure? _%proc243660%_)
                                            _%proc243660%_
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Illegal #lang prelude; read-module-body is not a procedure"
                                             _%path243510%_
                                             _%pre243604%_
                                             _%proc243660%_)))
                                      _%default-read-module-body243512%_)))
                               (_%path-id243665%_
                                (gx#core-module-path->namespace
                                 _%path243510%_))
                               (_%pkg-id243667%_
                                (if _%pkg243606%_
                                    (string-append
                                     _%pkg243606%_
                                     '"/"
                                     _%path-id243665%_)
                                    _%path-id243665%_))
                               (_%module-id243669%_
                                (##string->symbol _%pkg-id243667%_))
                               (_%module-ns243674%_
                                (let ((_%$e243671%_ _%ns243605%_))
                                  (if _%$e243671%_
                                      _%$e243671%_
                                      _%pkg-id243667%_)))
                               (_%body243678%_
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda ()
                                   (##fast-call
                                    call-with-parameters__1
                                    (lambda ()
                                      (_%read-module-body243663%_
                                       _%inp243598%_))
                                    gx#current-module-reader-args
                                    _%args243602%_))
                                 gx#current-module-reader-path
                                 _%path243510%_)))
                          (values _%prelude243608%_
                                  _%module-id243669%_
                                  _%module-ns243674%_
                                  _%body243678%_)))))))
               (_%string-e243514%_
                (lambda (_%obj243592%_ _%what243593%_)
                  (if (string? _%obj243592%_)
                      _%obj243592%_
                      (if (symbol? _%obj243592%_)
                          (##symbol->string _%obj243592%_)
                          (gx#raise-syntax-error
                           '#f
                           (string-append '"Illegal module " _%what243593%_)
                           _%path243510%_
                           _%obj243592%_)))))
               (_%read-lang-args243515%_
                (lambda (_%inp243547%_ _%args243548%_)
                  (let* ((_%$%args243549243557%_ _%args243548%_)
                         (_%$%else243551243565%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Illegal #lang arguments; missing prelude"
                             _%path243510%_)))
                         (_%$%K243553243580%_
                          (lambda (_%args243568%_ _%prelude243569%_)
                            (let* ((_%pkg243571%_
                                    (##fast-call
                                     pgetq__0
                                     'package:
                                     _%args243568%_))
                                   (_%pkg243573%_
                                    (if _%pkg243571%_
                                        (_%string-e243514%_
                                         _%pkg243571%_
                                         '"package")
                                        '#f))
                                   (_%ns243575%_
                                    (##fast-call
                                     pgetq__0
                                     'namespace:
                                     _%args243568%_))
                                   (_%ns243577%_
                                    (if _%ns243575%_
                                        (_%string-e243514%_
                                         _%ns243575%_
                                         '"namespace")
                                        '#f)))
                              (_%read-body243513%_
                               _%inp243547%_
                               _%prelude243569%_
                               _%ns243577%_
                               _%pkg243573%_
                               _%args243568%_)))))
                    (if (pair? _%$%args243549243557%_)
                        (let ((_%$%hd243554243583%_
                               (##car _%$%args243549243557%_))
                              (_%$%tl243555243585%_
                               (##cdr _%$%args243549243557%_)))
                          (let* ((_%prelude243588%_ _%$%hd243554243583%_)
                                 (_%args243590%_ _%$%tl243555243585%_))
                            (_%$%K243553243580%_
                             _%args243590%_
                             _%prelude243588%_)))
                        (_%$%else243551243565%_)))))
               (_%read-lang243516%_
                (lambda (_%inp243521%_)
                  (let* ((_%head243523%_ (read-line _%inp243521%_))
                         (_%$e243525%_
                          (##fast-call
                           string-index__0
                           _%head243523%_
                           '#\space)))
                    (if _%$e243525%_
                        (let* ((_%ix243528%_ _%$e243525%_)
                               (_%lang243530%_
                                (substring _%head243523%_ '0 _%ix243528%_)))
                          (if (equal? _%lang243530%_ '"#lang")
                              (let* ((_%rest243532%_
                                      (substring
                                       _%head243523%_
                                       (fx+ _%ix243528%_ '1)
                                       (string-length _%head243523%_)))
                                     (_%args243543%_
                                      (##fast-call
                                       with-catch
                                       (lambda (_%$%g243533243535%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Illegal #lang arguments"
                                          _%path243510%_
                                          _%$%g243533243535%_))
                                       (lambda ()
                                         (call-with-input-string
                                          _%rest243532%_
                                          (lambda (_%$%g243538243540%_)
                                            (read-all
                                             _%$%g243538243540%_
                                             read)))))))
                                (_%read-lang-args243515%_
                                 _%inp243521%_
                                 _%args243543%_))
                              (gx#raise-syntax-error
                               '#f
                               '"Illegal module syntax"
                               _%path243510%_)))
                        (gx#raise-syntax-error
                         '#f
                         '"Illegal module syntax"
                         _%path243510%_)))))
               (_%read-e243517%_
                (lambda (_%inp243519%_)
                  (if (eq? (peek-char _%inp243519%_) '#\#)
                      (_%read-lang243516%_ _%inp243519%_)
                      (gx#raise-syntax-error
                       '#f
                       '"Illegal module syntax"
                       _%path243510%_)))))
        (gx#call-with-input-source-file _%path243510%_ _%read-e243517%_))))
  (define gx#core-read-module-package
    (lambda (_%path243458%_ _%pre243459%_ _%ns243460%_)
      (letrec ((_%string-e243462%_
                (lambda (_%e243505%_)
                  (if (symbol? _%e243505%_)
                      (##symbol->string _%e243505%_)
                      (if (string? _%e243505%_)
                          _%e243505%_
                          (gx#raise-syntax-error
                           '#f
                           '"Malformed package info; unexpected datum"
                           _%e243505%_))))))
        (let _%lp243464%_ ((_%dir243466%_ (path-directory _%path243458%_))
                           (_%pkg-path243467%_ '()))
          (let ((_%gerbil.pkg243469%_
                 (path-expand '"gerbil.pkg" _%dir243466%_)))
            (if (##file-exists? _%gerbil.pkg243469%_)
                (let ((_%plist243471%_
                       (gx#core-library-package-plist__% _%dir243466%_ '#t)))
                  (if (null? _%plist243471%_)
                      (let ((_%pkg243474%_
                             (if (null? _%pkg-path243467%_)
                                 '#f
                                 (##fast-call
                                  __string-join
                                  _%pkg-path243467%_
                                  '"/"))))
                        (values _%pre243459%_ _%ns243460%_ _%pkg243474%_))
                      (if (list? _%plist243471%_)
                          (let* ((_%root243477%_
                                  (##fast-call
                                   pgetq__0
                                   'package:
                                   _%plist243471%_))
                                 (_%pkg243481%_
                                  (let ((_%pkg-path243479%_
                                         (if _%root243477%_
                                             (cons (_%string-e243462%_
                                                    _%root243477%_)
                                                   _%pkg-path243467%_)
                                             _%pkg-path243467%_)))
                                    (if (null? _%pkg-path243479%_)
                                        '#f
                                        (##fast-call
                                         __string-join
                                         _%pkg-path243479%_
                                         '"/"))))
                                 (_%ns243488%_
                                  (let ((_%ns243486%_
                                         (let ((_%$e243483%_ _%ns243460%_))
                                           (if _%$e243483%_
                                               _%$e243483%_
                                               (##fast-call
                                                pgetq__0
                                                'namespace:
                                                _%plist243471%_)))))
                                    (if _%ns243486%_
                                        (_%string-e243462%_ _%ns243486%_)
                                        '#f)))
                                 (_%pre243493%_
                                  (let ((_%$e243490%_ _%pre243459%_))
                                    (if _%$e243490%_
                                        _%$e243490%_
                                        (##fast-call
                                         pgetq__0
                                         'prelude:
                                         _%plist243471%_)))))
                            (values _%pre243493%_ _%ns243488%_ _%pkg243481%_))
                          (gx#raise-syntax-error
                           '#f
                           '"Malformed package info; unexpected datum"
                           _%plist243471%_))))
                (let ((_%dir*243497%_
                       (path-strip-trailing-directory-separator
                        _%dir243466%_)))
                  (if (or (##fast-call __string-empty? _%dir*243497%_)
                          (equal? _%dir243466%_ _%dir*243497%_))
                      (values _%pre243459%_ _%ns243460%_ '#f)
                      (let ((_%xpath243502%_
                             (path-strip-directory _%dir*243497%_))
                            (_%xdir243503%_ (path-directory _%dir*243497%_)))
                        (_%lp243464%_
                         _%xdir243503%_
                         (cons _%xpath243502%_ _%pkg-path243467%_)))))))))))
  (define gx#core-module-path->namespace
    (lambda (_%path243456%_)
      (path-strip-extension (path-strip-directory _%path243456%_))))
  (define gx#core-module-path->id
    (lambda (_%path243454%_)
      (##string->symbol (gx#core-module-path->namespace _%path243454%_))))
  (define gx#core-resolve-module-path__%
    (lambda (_%stx-path243433%_ _%rel243434%_)
      (let* ((_%path243436%_ (##fast-call gx#stx-e _%stx-path243433%_))
             (_%path243438%_
              (if (##fast-call __string-empty? (path-extension _%path243436%_))
                  (string-append _%path243436%_ '".ss")
                  _%path243436%_)))
        (##fast-call
         gx#core-resolve-path__%
         _%path243438%_
         (let ((_%$e243441%_ (##fast-call gx#stx-source _%stx-path243433%_)))
           (if _%$e243441%_ _%$e243441%_ _%rel243434%_))))))
  (define gx#core-resolve-module-path__0
    (lambda (_%stx-path243447%_)
      (let ((_%rel243449%_ '#f))
        (gx#core-resolve-module-path__% _%stx-path243447%_ _%rel243449%_))))
  (define gx#core-resolve-module-path
    (lambda (_g245155_ #!optional (_g245156_ '#!missing-argument))
      (cond ((##eq? _g245156_ '#!missing-argument)
             (gx#core-resolve-module-path__0 _g245155_))
            (else (gx#core-resolve-module-path__% _g245155_ _g245156_)))))
  (define gx#core-resolve-library-module-path
    (lambda (_%libpath243318%_)
      (let* ((_%spath243320%_
              (symbol->string (##fast-call gx#stx-e _%libpath243318%_)))
             (_%spath243322%_
              (substring _%spath243320%_ '1 (##string-length _%spath243320%_)))
             (_%ext243324%_ (path-extension _%spath243322%_))
             (_%ssi243326%_
              (if (##fast-call __string-empty? _%ext243324%_)
                  (##string-append _%spath243322%_ '".ssi")
                  (##string-append
                   (path-strip-extension _%spath243322%_)
                   '".ssi")))
             (_%srcs243330%_
              (if (##fast-call __string-empty? _%ext243324%_)
                  (map (lambda (_%ext243328%_)
                         (string-append _%spath243322%_ _%ext243328%_))
                       '(".ss" ".sld" ".scm"))
                  (cons _%spath243322%_ '()))))
        (let _%lp243333%_ ((_%rest243335%_ (##fast-call load-path)))
          (let* ((_%$%rest243336243345%_ _%rest243335%_)
                 (_%$%E243339243349%_
                  (lambda ()
                    (error '"No clause matching"
                           _%$%rest243336243345%_
                           '([dir . rest])
                           '([]))
                    '#!void)))
            (let ((_%$%K243341243420%_
                   (lambda (_%rest243360%_ _%dir243361%_)
                     (letrec ((_%resolve243363%_
                               (lambda (_%ssi243376%_ _%srcs243377%_)
                                 (let ((_%compiled-path243379%_
                                        (path-expand
                                         _%ssi243376%_
                                         _%dir243361%_)))
                                   (if (##file-exists? _%compiled-path243379%_)
                                       (path-normalize _%compiled-path243379%_)
                                       (let _%lpr243381%_ ((_%rest-src243383%_
                                                            _%srcs243377%_))
                                         (let* ((_%$%rest-src243384243392%_
                                                 _%rest-src243383%_)
                                                (_%$%else243386243400%_
                                                 (lambda ()
                                                   (_%lp243333%_
                                                    _%rest243360%_)))
                                                (_%$%K243388243408%_
                                                 (lambda (_%rest-src243403%_
                                                          _%src243404%_)
                                                   (let ((_%src-path243406%_
                                                          (path-expand
                                                           _%src243404%_
                                                           _%dir243361%_)))
                                                     (if (##file-exists?
                                                          _%src-path243406%_)
                                                         (path-normalize
                                                          _%src-path243406%_)
                                                         (_%lpr243381%_
                                                          _%rest-src243403%_))))))
                                           (if (pair? _%$%rest-src243384243392%_)
                                               (let ((_%$%hd243389243411%_
                                                      (##car _%$%rest-src243384243392%_))
                                                     (_%$%tl243390243413%_
                                                      (##cdr _%$%rest-src243384243392%_)))
                                                 (let* ((_%src243416%_
                                                         _%$%hd243389243411%_)
                                                        (_%rest-src243418%_
                                                         _%$%tl243390243413%_))
                                                   (_%$%K243388243408%_
                                                    _%rest-src243418%_
                                                    _%src243416%_)))
                                               (_%$%else243386243400%_)))))))))
                       (let ((_%$e243365%_
                              (gx#core-library-package-path-prefix
                               _%dir243361%_)))
                         (if _%$e243365%_
                             (let ((_%prefix243368%_ _%$e243365%_))
                               (if (##string-prefix?
                                    _%prefix243368%_
                                    _%spath243322%_)
                                   (let ((_%ssi243372%_
                                          (substring
                                           _%ssi243326%_
                                           (##string-length _%prefix243368%_)
                                           (##string-length _%ssi243326%_)))
                                         (_%srcs243373%_
                                          (map (lambda (_%src243370%_)
                                                 (substring
                                                  _%src243370%_
                                                  (##string-length
                                                   _%prefix243368%_)
                                                  (string-length
                                                   _%src243370%_)))
                                               _%srcs243330%_)))
                                     (_%resolve243363%_
                                      _%ssi243372%_
                                      _%srcs243373%_))
                                   (_%lp243333%_ _%rest243360%_)))
                             (_%resolve243363%_
                              _%ssi243326%_
                              _%srcs243330%_))))))
                  (_%$%K243340243354%_
                   (lambda ()
                     (gx#raise-syntax-error
                      '#f
                      '"cannot find library module"
                      _%libpath243318%_))))
              (let ((_%$%try-match243338243357%_
                     (lambda ()
                       (if (null? _%$%rest243336243345%_)
                           (_%$%K243340243354%_)
                           (_%$%E243339243349%_)))))
                (if (pair? _%$%rest243336243345%_)
                    (let ((_%$%tl243343243425%_ (##cdr _%$%rest243336243345%_))
                          (_%$%hd243342243423%_
                           (##car _%$%rest243336243345%_)))
                      (let ((_%dir243428%_ _%$%hd243342243423%_)
                            (_%rest243430%_ _%$%tl243343243425%_))
                        (_%$%K243341243420%_ _%rest243430%_ _%dir243428%_)))
                    (_%$%try-match243338243357%_)))))))))
  (define gx#core-resolve-library-relative-module-path
    (lambda (_%modpath243286%_)
      (letrec ((_%resolve243288%_
                (lambda (_%path243309%_ _%base243310%_)
                  (let ((_%$e243312%_
                         (##fast-call string-rindex__0 _%base243310%_ '#\/)))
                    (if _%$e243312%_
                        (let ((_%idx243315%_ _%$e243312%_))
                          (gx#core-resolve-library-module-path
                           (##string->symbol
                            (string-append
                             '":"
                             (substring _%base243310%_ '0 _%idx243315%_)
                             '"/"
                             _%path243309%_))))
                        (gx#core-resolve-library-module-path
                         (##string->symbol
                          (string-append '":" _%path243309%_))))))))
        (let ((_%spath243290%_
               (symbol->string (##fast-call gx#stx-e _%modpath243286%_)))
              (_%mod243291%_
               (##fast-call
                gx#core-context-top__%
                (gx#current-expander-context)
                gx#module-context?)))
          (if _%mod243291%_
              '#!void
              (gx#raise-syntax-error
               '#f
               '"cannot resolve relative module path; not in module context"
               _%modpath243286%_))
          (let ((_%mpath243293%_
                 (symbol->string
                  (##structure-ref
                   _%mod243291%_
                   '1
                   gx#expander-context::t
                   '#f))))
            (let _%lp243295%_ ((_%spath243297%_ _%spath243290%_)
                               (_%mpath243298%_ _%mpath243293%_))
              (if (string-prefix? '"../" _%spath243297%_)
                  (let ((_%$e243301%_
                         (##fast-call string-rindex__0 _%mpath243298%_ '#\/)))
                    (if _%$e243301%_
                        (let ((_%idx243304%_ _%$e243301%_))
                          (_%lp243295%_
                           (substring
                            _%spath243297%_
                            '3
                            (string-length _%spath243297%_))
                           (substring _%mpath243298%_ '0 _%idx243304%_)))
                        (gx#raise-syntax-error
                         '#f
                         '"cannot resolve relative module path; illegal traversal"
                         _%modpath243286%_)))
                  (if (string-prefix? '"./" _%spath243297%_)
                      (_%lp243295%_
                       (substring
                        _%spath243297%_
                        '2
                        (string-length _%spath243297%_))
                       _%mpath243298%_)
                      (_%resolve243288%_
                       _%spath243297%_
                       _%mpath243298%_)))))))))
  (define gx#core-library-package-path-prefix
    (lambda (_%dir243278%_)
      (let ((_%$e243280%_
             (##fast-call
              pgetq__0
              'package:
              (gx#core-library-package-plist__0 _%dir243278%_))))
        (if _%$e243280%_
            (let ((_%pkg243283%_ _%$e243280%_))
              (##string-append (symbol->string _%pkg243283%_) '"/"))
            '#f))))
  (define gx#core-library-package-plist__%
    (lambda (_%dir243248%_ _%exists?243249%_)
      (let ((_%$e243251%_
             (##fast-call hash-get gx#__module-pkg-cache _%dir243248%_)))
        (if _%$e243251%_
            _%$e243251%_
            (let* ((_%gerbil.pkg243255%_
                    (path-expand '"gerbil.pkg" _%dir243248%_))
                   (_%plist243265%_
                    (if (or _%exists?243249%_
                            (##file-exists? _%gerbil.pkg243255%_))
                        (let ((_%e243260%_
                               (gx#call-with-input-source-file
                                _%gerbil.pkg243255%_
                                read)))
                          (if (eof-object? _%e243260%_)
                              '()
                              (if (list? _%e243260%_)
                                  _%e243260%_
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Malformed package info; unexpected datum"
                                   _%gerbil.pkg243255%_
                                   _%e243260%_))))
                        '())))
              (##fast-call
               hash-put!
               gx#__module-pkg-cache
               _%dir243248%_
               _%plist243265%_)
              _%plist243265%_)))))
  (define gx#core-library-package-plist__0
    (lambda (_%dir243271%_)
      (let ((_%exists?243273%_ '#f))
        (gx#core-library-package-plist__% _%dir243271%_ _%exists?243273%_))))
  (define gx#core-library-package-plist
    (lambda (_g245157_ #!optional (_g245158_ '#!missing-argument))
      (cond ((##eq? _g245158_ '#!missing-argument)
             (gx#core-library-package-plist__0 _g245157_))
            (else (gx#core-library-package-plist__% _g245157_ _g245158_)))))
  (define gx#core-library-module-path?
    (lambda (_%stx243245%_) (gx#core-special-module-path? _%stx243245%_ '#\:)))
  (define gx#core-library-relative-module-path?
    (lambda (_%stx243243%_) (gx#core-special-module-path? _%stx243243%_ '#\.)))
  (define gx#core-special-module-path?
    (lambda (_%stx243238%_ _%char243239%_)
      (if (##fast-call gx#identifier? _%stx243238%_)
          (if (##fast-call
               interned-symbol?
               (##fast-call gx#stx-e _%stx243238%_))
              (let ((_%str243241%_
                     (symbol->string (##fast-call gx#stx-e _%stx243238%_))))
                (if (##fx> (##string-length _%str243241%_) '1)
                    (eq? (if (##fx< '0 (##string-length _%str243241%_))
                             (##string-ref _%str243241%_ '0)
                             (string-ref _%str243241%_ '0))
                         _%char243239%_)
                    '#f))
              '#f)
          '#f)))
  (define gx#core-bound-prelude?
    (lambda (_%stx243232%_)
      (##fast-call
       gx#core-bound-identifier?__%
       _%stx243232%_
       (lambda (_%$%g243233243235%_)
         (##fast-call
          gx#expander-binding?__%
          _%$%g243233243235%_
          gx#prelude-context?)))))
  (define gx#core-bound-module?
    (lambda (_%stx243226%_)
      (##fast-call
       gx#core-bound-identifier?__%
       _%stx243226%_
       (lambda (_%$%g243227243229%_)
         (##fast-call
          gx#expander-binding?__%
          _%$%g243227243229%_
          gx#module-context?)))))
  (define gx#core-bound-module-prelude?
    (lambda (_%stx243213%_)
      (letrec ((_%module-prelude?243215%_
                (lambda (_%e243221%_)
                  (let ((_%$e243223%_
                         (##structure-instance-of?
                          _%e243221%_
                          'gx#module-context::t)))
                    (if _%$e243223%_
                        _%$e243223%_
                        (##structure-instance-of?
                         _%e243221%_
                         'gx#prelude-context::t))))))
        (##fast-call
         gx#core-bound-identifier?__%
         _%stx243213%_
         (lambda (_%$%g243216243218%_)
           (##fast-call
            gx#expander-binding?__%
            _%$%g243216243218%_
            _%module-prelude?243215%_))))))
  (define gx#core-bind-import!__%
    (lambda (_%in243144%_ _%ctx243145%_ _%force-weak?243146%_)
      (let* ((_%$%in243147243156%_ _%in243144%_)
             (_%$%E243149243159%_
              (lambda ()
                (error '"No clause matching"
                       _%$%in243147243156%_
                       '((module-import source key phi weak?)))
                '#!void))
             (_%$%K243150243172%_
              (lambda (_%weak?243162%_
                       _%phi243163%_
                       _%key243164%_
                       _%source243165%_)
                (##fast-call
                 gx#core-bind!__%
                 _%key243164%_
                 (let* ((_%e243167%_
                         (gx#core-resolve-module-export _%source243165%_))
                        (__obj245139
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
                    __obj245139
                    (##unchecked-structure-ref _%e243167%_ '1 '#f '#f)
                    _%key243164%_
                    _%phi243163%_
                    _%e243167%_
                    (##unchecked-structure-ref _%source243165%_ '1 '#f '#f)
                    (let ((_%$e243169%_ _%force-weak?243146%_))
                      (if _%$e243169%_ _%$e243169%_ _%weak?243162%_)))
                   __obj245139)
                 gx#core-context-rebind?
                 _%phi243163%_
                 _%ctx243145%_))))
        (if (##structure-direct-instance-of?
             _%$%in243147243156%_
             'gx#module-import::t)
            (let* ((_%$%e243151243175%_
                    (##unchecked-structure-ref
                     _%$%in243147243156%_
                     '1
                     '#f
                     '#f))
                   (_%source243178%_ _%$%e243151243175%_)
                   (_%$%e243152243180%_
                    (##unchecked-structure-ref
                     _%$%in243147243156%_
                     '2
                     '#f
                     '#f))
                   (_%key243183%_ _%$%e243152243180%_)
                   (_%$%e243153243185%_
                    (##unchecked-structure-ref
                     _%$%in243147243156%_
                     '3
                     '#f
                     '#f))
                   (_%phi243188%_ _%$%e243153243185%_)
                   (_%$%e243154243190%_
                    (##unchecked-structure-ref
                     _%$%in243147243156%_
                     '4
                     '#f
                     '#f))
                   (_%weak?243193%_ _%$%e243154243190%_))
              (_%$%K243150243172%_
               _%weak?243193%_
               _%phi243188%_
               _%key243183%_
               _%source243178%_))
            (_%$%E243149243159%_)))))
  (define gx#core-bind-import!__0
    (lambda (_%in243198%_)
      (let* ((_%ctx243200%_ (gx#current-expander-context))
             (_%force-weak?243202%_ '#f))
        (gx#core-bind-import!__%
         _%in243198%_
         _%ctx243200%_
         _%force-weak?243202%_))))
  (define gx#core-bind-import!__1
    (lambda (_%in243204%_ _%ctx243205%_)
      (let ((_%force-weak?243207%_ '#f))
        (gx#core-bind-import!__%
         _%in243204%_
         _%ctx243205%_
         _%force-weak?243207%_))))
  (define gx#core-bind-import!
    (lambda (_g245159_
             #!optional
             (_g245160_ '#!missing-argument)
             (_g245161_ '#!missing-argument))
      (cond ((##eq? _g245160_ '#!missing-argument)
             (gx#core-bind-import!__0 _g245159_))
            ((##eq? _g245161_ '#!missing-argument)
             (gx#core-bind-import!__1 _g245159_ _g245160_))
            (else (gx#core-bind-import!__% _g245159_ _g245160_ _g245161_)))))
  (define gx#core-bind-weak-import!__%
    (lambda (_%in243130%_ _%ctx243131%_)
      (gx#core-bind-import!__% _%in243130%_ _%ctx243131%_ '#t)))
  (define gx#core-bind-weak-import!__0
    (lambda (_%in243136%_)
      (let ((_%ctx243138%_ (gx#current-expander-context)))
        (gx#core-bind-weak-import!__% _%in243136%_ _%ctx243138%_))))
  (define gx#core-bind-weak-import!
    (lambda (_g245162_ #!optional (_g245163_ '#!missing-argument))
      (cond ((##eq? _g245163_ '#!missing-argument)
             (gx#core-bind-weak-import!__0 _g245162_))
            (else (gx#core-bind-weak-import!__% _g245162_ _g245163_)))))
  (define gx#core-resolve-module-export
    (lambda (_%out243023%_)
      (letrec ((_%subst243025%_
                (lambda (_%key243070%_)
                  (let* ((_%$%key243071243079%_ _%key243070%_)
                         (_%$%else243073243087%_ (lambda () _%key243070%_))
                         (_%$%K243075243117%_
                          (lambda (_%mark243090%_ _%id243091%_)
                            (let* ((_%$%mark243092243098%_ _%mark243090%_)
                                   (_%$%E243094243101%_
                                    (lambda ()
                                      (error '"No clause matching"
                                             _%$%mark243092243098%_
                                             '((expander-mark subst)))
                                      '#!void))
                                   (_%$%K243095243109%_
                                    (lambda (_%subst243104%_)
                                      (let ((_%$e243106%_
                                             (if _%subst243104%_
                                                 (##fast-call
                                                  hash-get
                                                  _%subst243104%_
                                                  _%id243091%_)
                                                 '#f)))
                                        (if _%$e243106%_
                                            _%$e243106%_
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Illegal key; missing substitution"
                                             _%key243070%_))))))
                              (if (##structure-instance-of?
                                   _%$%mark243092243098%_
                                   'gx#expander-mark::t)
                                  (let* ((_%$%e243096243112%_
                                          (##unchecked-structure-ref
                                           _%$%mark243092243098%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%subst243115%_ _%$%e243096243112%_))
                                    (_%$%K243095243109%_ _%subst243115%_))
                                  (_%$%E243094243101%_))))))
                    (if (pair? _%$%key243071243079%_)
                        (let ((_%$%hd243076243120%_
                               (##car _%$%key243071243079%_))
                              (_%$%tl243077243122%_
                               (##cdr _%$%key243071243079%_)))
                          (let* ((_%id243125%_ _%$%hd243076243120%_)
                                 (_%mark243127%_ _%$%tl243077243122%_))
                            (_%$%K243075243117%_ _%mark243127%_ _%id243125%_)))
                        (_%$%else243073243087%_))))))
        (let* ((_%$%out243026243036%_ _%out243023%_)
               (_%$%E243028243039%_
                (lambda ()
                  (error '"No clause matching"
                         _%$%out243026243036%_
                         '((module-export ctx key phi _ _)))
                  '#!void))
               (_%$%K243029243046%_
                (lambda (_%phi243042%_ _%key243043%_ _%ctx243044%_)
                  (##fast-call
                   gx#core-context-resolve
                   (##fast-call
                    gx#core-context-shift
                    _%ctx243044%_
                    _%phi243042%_)
                   (_%subst243025%_ _%key243043%_)))))
          (if (##structure-direct-instance-of?
               _%$%out243026243036%_
               'gx#module-export::t)
              (let* ((_%$%e243030243049%_
                      (##unchecked-structure-ref
                       _%$%out243026243036%_
                       '1
                       '#f
                       '#f))
                     (_%ctx243052%_ _%$%e243030243049%_)
                     (_%$%e243031243054%_
                      (##unchecked-structure-ref
                       _%$%out243026243036%_
                       '2
                       '#f
                       '#f))
                     (_%key243057%_ _%$%e243031243054%_)
                     (_%$%e243032243059%_
                      (##unchecked-structure-ref
                       _%$%out243026243036%_
                       '3
                       '#f
                       '#f))
                     (_%phi243062%_ _%$%e243032243059%_)
                     (_%$%e243033243064%_
                      (##unchecked-structure-ref
                       _%$%out243026243036%_
                       '4
                       '#f
                       '#f))
                     (_%$%e243034243067%_
                      (##unchecked-structure-ref
                       _%$%out243026243036%_
                       '5
                       '#f
                       '#f)))
                (_%$%K243029243046%_
                 _%phi243062%_
                 _%key243057%_
                 _%ctx243052%_))
              (_%$%E243028243039%_))))))
  (define gx#core-module-export->import__%
    (lambda (_%out242949%_ _%rename242950%_ _%dphi242951%_)
      (let* ((_%$%out242952242962%_ _%out242949%_)
             (_%$%E242954242965%_
              (lambda ()
                (error '"No clause matching"
                       _%$%out242952242962%_
                       '((module-export ctx key phi name weak?)))
                '#!void))
             (_%$%K242955242977%_
              (lambda (_%weak?242968%_
                       _%name242969%_
                       _%phi242970%_
                       _%key242971%_
                       _%ctx242972%_)
                (##structure
                 gx#module-import::t
                 _%out242949%_
                 (let ((_%$e242974%_ _%rename242950%_))
                   (if _%$e242974%_ _%$e242974%_ _%name242969%_))
                 (fx+ _%phi242970%_ _%dphi242951%_)
                 _%weak?242968%_))))
        (if (##structure-direct-instance-of?
             _%$%out242952242962%_
             'gx#module-export::t)
            (let* ((_%$%e242956242980%_
                    (##unchecked-structure-ref
                     _%$%out242952242962%_
                     '1
                     '#f
                     '#f))
                   (_%ctx242983%_ _%$%e242956242980%_)
                   (_%$%e242957242985%_
                    (##unchecked-structure-ref
                     _%$%out242952242962%_
                     '2
                     '#f
                     '#f))
                   (_%key242988%_ _%$%e242957242985%_)
                   (_%$%e242958242990%_
                    (##unchecked-structure-ref
                     _%$%out242952242962%_
                     '3
                     '#f
                     '#f))
                   (_%phi242993%_ _%$%e242958242990%_)
                   (_%$%e242959242995%_
                    (##unchecked-structure-ref
                     _%$%out242952242962%_
                     '4
                     '#f
                     '#f))
                   (_%name242998%_ _%$%e242959242995%_)
                   (_%$%e242960243000%_
                    (##unchecked-structure-ref
                     _%$%out242952242962%_
                     '5
                     '#f
                     '#f))
                   (_%weak?243003%_ _%$%e242960243000%_))
              (_%$%K242955242977%_
               _%weak?243003%_
               _%name242998%_
               _%phi242993%_
               _%key242988%_
               _%ctx242983%_))
            (_%$%E242954242965%_)))))
  (define gx#core-module-export->import__0
    (lambda (_%out243008%_)
      (let* ((_%rename243010%_ '#f) (_%dphi243012%_ '0))
        (gx#core-module-export->import__%
         _%out243008%_
         _%rename243010%_
         _%dphi243012%_))))
  (define gx#core-module-export->import__1
    (lambda (_%out243014%_ _%rename243015%_)
      (let ((_%dphi243017%_ '0))
        (gx#core-module-export->import__%
         _%out243014%_
         _%rename243015%_
         _%dphi243017%_))))
  (define gx#core-module-export->import
    (lambda (_g245164_
             #!optional
             (_g245165_ '#!missing-argument)
             (_g245166_ '#!missing-argument))
      (cond ((##eq? _g245165_ '#!missing-argument)
             (gx#core-module-export->import__0 _g245164_))
            ((##eq? _g245166_ '#!missing-argument)
             (gx#core-module-export->import__1 _g245164_ _g245165_))
            (else
             (gx#core-module-export->import__%
              _g245164_
              _g245165_
              _g245166_)))))
  (define gx#core-expand-module%
    (lambda (_%stx242846%_)
      (letrec ((_%make-context242848%_
                (lambda (_%id242927%_)
                  (let* ((_%super242929%_ (gx#current-expander-context))
                         (_%bind-id242931%_
                          (##fast-call gx#stx-e _%id242927%_))
                         (_%mod-id242933%_
                          (if (##structure-instance-of?
                               _%super242929%_
                               'gx#module-context::t)
                              (make-symbol__1
                               (##unchecked-structure-ref
                                _%super242929%_
                                '1
                                '#f
                                '#f)
                               '"~"
                               _%bind-id242931%_)
                              _%bind-id242931%_))
                         (_%ns242935%_ (symbol->string _%mod-id242933%_))
                         (_%path242945%_
                          (if (##structure-instance-of?
                               _%super242929%_
                               'gx#module-context::t)
                              (let ((_%path242937%_
                                     (##unchecked-structure-ref
                                      _%super242929%_
                                      '7
                                      '#f
                                      '#f)))
                                (if (or (pair? _%path242937%_)
                                        (null? _%path242937%_))
                                    (cons _%bind-id242931%_ _%path242937%_)
                                    (if _%path242937%_
                                        (cons _%bind-id242931%_
                                              (cons _%path242937%_ '()))
                                        _%bind-id242931%_)))
                              _%bind-id242931%_))
                         (__obj245140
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
                     __obj245140
                     _%mod-id242933%_
                     _%super242929%_
                     _%ns242935%_
                     _%path242945%_)
                    __obj245140)))
               (_%valid-module-id?242849%_
                (lambda (_%id242902%_)
                  (let* ((_%str242904%_ (symbol->string _%id242902%_))
                         (_%len242906%_ (##string-length _%str242904%_)))
                    (if (##fx>= _%len242906%_ '1)
                        (let _%loop242909%_ ((_%index242911%_
                                              (let ((_g245097_
                                                     (##string-length
                                                      _%str242904%_))
                                                    (_g245098_ '1))
                                                (let ((_g245099_
                                                       (##fx-? _g245097_
                                                               _g245098_)))
                                                  (if _g245099_
                                                      _g245099_
                                                      (fx- _g245097_
                                                           _g245098_))))))
                          (if (fx>= _%index242911%_ '0)
                              (let ((_%c242913%_
                                     (string-ref
                                      _%str242904%_
                                      _%index242911%_)))
                                (if (or (and (##char>=? _%c242913%_ '#\a)
                                             (##char<=? _%c242913%_ '#\z))
                                        (and (##char>=? _%c242913%_ '#\A)
                                             (##char<=? _%c242913%_ '#\Z))
                                        (and (##char>=? _%c242913%_ '#\0)
                                             (##char<=? _%c242913%_ '#\9))
                                        (##char=? _%c242913%_ '#\_)
                                        (##char=? _%c242913%_ '#\-))
                                    (_%loop242909%_ (fx- _%index242911%_ '1))
                                    '#f))
                              '#t))
                        '#f)))))
        (let* ((_%$%e242850242860%_ _%stx242846%_)
               (_%$%E242852242864%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e242850242860%_)))
               (_%$%E242851242898%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e242850242860%_)
                      (let ((_%$%e242853242868%_
                             (##fast-call gx#syntax-e _%$%e242850242860%_)))
                        (let ((_%$%hd242854242871%_
                               (##car _%$%e242853242868%_))
                              (_%$%tl242855242873%_
                               (##cdr _%$%e242853242868%_)))
                          (if (##fast-call gx#stx-pair? _%$%tl242855242873%_)
                              (let ((_%$%e242856242876%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl242855242873%_)))
                                (let ((_%$%hd242857242879%_
                                       (##car _%$%e242856242876%_))
                                      (_%$%tl242858242881%_
                                       (##cdr _%$%e242856242876%_)))
                                  (let* ((_%id242884%_ _%$%hd242857242879%_)
                                         (_%body242886%_ _%$%tl242858242881%_))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%id242884%_)
                                             (##fast-call
                                              gx#stx-list?
                                              _%body242886%_))
                                        (if (_%valid-module-id?242849%_
                                             (##fast-call
                                              gx#stx-e
                                              (##fast-call
                                               gx#datum->syntax__0
                                               '#f
                                               'id)))
                                            (let* ((_%ctx242888%_
                                                    (_%make-context242848%_
                                                     _%id242884%_))
                                                   (_%body242890%_
                                                    (gx#core-expand-module-begin
                                                     _%body242886%_
                                                     _%ctx242888%_))
                                                   (_%body242892%_
                                                    (##fast-call
                                                     gx#core-quote-syntax__1
                                                     (##fast-call
                                                      gx#core-cons
                                                      '%#begin
                                                      _%body242890%_)
                                                     (##fast-call
                                                      gx#stx-source
                                                      _%stx242846%_))))
                                              (##unchecked-structure-set!
                                               _%ctx242888%_
                                               (##fast-call
                                                make-atomic-promise
                                                (lambda ()
                                                  (##fast-call
                                                   gx#eval-syntax*
                                                   _%body242892%_)))
                                               '10
                                               '#f
                                               '#f)
                                              (##unchecked-structure-set!
                                               _%ctx242888%_
                                               _%body242892%_
                                               '11
                                               '#f
                                               '#f)
                                              (##fast-call
                                               gx#core-bind-syntax!__0
                                               _%id242884%_
                                               _%ctx242888%_)
                                              (let ((_%super242896%_
                                                     (##unchecked-structure-ref
                                                      _%ctx242888%_
                                                      '3
                                                      '#f
                                                      '#f)))
                                                (if (##structure-instance-of?
                                                     _%super242896%_
                                                     'gx#module-context::t)
                                                    (##unchecked-structure-set!
                                                     _%super242896%_
                                                     (cons _%ctx242888%_
                                                           (##unchecked-structure-ref
                                                            _%super242896%_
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
                                                 _%id242884%_)
                                                _%body242892%_)
                                               (##fast-call
                                                gx#stx-source
                                                _%stx242846%_)))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"invalid module id; allowed characters are A-Z,a-z,0-9,_,-"
                                             _%stx242846%_
                                             (##fast-call
                                              gx#datum->syntax__0
                                              '#f
                                              'id)))
                                        (_%$%E242852242864%_)))))
                              (_%$%E242852242864%_))))
                      (_%$%E242852242864%_)))))
          (_%$%E242851242898%_)))))
  (define gx#core-expand-module-begin
    (lambda (_%body242810%_ _%ctx242811%_)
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
               (let* ((_%stx242816%_
                       (##fast-call
                        gx#core-expand-head
                        (cons '%%begin-module _%body242810%_)))
                      (_%$%e242817242824%_ _%stx242816%_)
                      (_%$%E242819242828%_
                       (lambda ()
                         (gx#raise-syntax-error
                          '#f
                          '"Illegal module body expansion"
                          _%stx242816%_)))
                      (_%$%E242818242842%_
                       (lambda ()
                         (if (##fast-call gx#stx-pair? _%$%e242817242824%_)
                             (let ((_%$%e242820242832%_
                                    (##fast-call
                                     gx#syntax-e
                                     _%$%e242817242824%_)))
                               (let ((_%$%hd242821242835%_
                                      (##car _%$%e242820242832%_))
                                     (_%$%tl242822242837%_
                                      (##cdr _%$%e242820242832%_)))
                                 (if (and (##fast-call
                                           gx#identifier?
                                           _%$%hd242821242835%_)
                                          (##fast-call
                                           gx#core-identifier=?
                                           _%$%hd242821242835%_
                                           '%#begin-module))
                                     (let ((_%body242840%_
                                            _%$%tl242822242837%_))
                                       (if (##fast-call
                                            gx#sealed-syntax?
                                            _%stx242816%_)
                                           _%body242840%_
                                           (gx#core-expand-module-body
                                            _%body242840%_)))
                                     (_%$%E242819242828%_))))
                             (_%$%E242819242828%_)))))
                 (_%$%E242818242842%_)))
             gx#current-expander-phi
             '0))
          gx#current-expander-context
          _%ctx242811%_))
       gx#current-local-index
       (##fast-call gx#make-local-index))))
  (define gx#core-expand-module-body
    (lambda (_%body242456%_)
      (letrec* ((_%pending-types242458%_ '())
                (_%expand-special242461%_
                 (lambda (_%hd242592%_ _%K242593%_ _%rest242594%_ _%r242595%_)
                   (let* ((_%$%e242596242646%_ _%hd242592%_)
                          (_%$%E242641242650%_
                           (lambda ()
                             (_%K242593%_
                              _%rest242594%_
                              (cons (##fast-call
                                     gx#core-expand-top
                                     _%hd242592%_)
                                    _%r242595%_))))
                          (_%$%E242631242662%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e242596242646%_)
                                 (let ((_%$%e242642242654%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e242596242646%_)))
                                   (let ((_%$%hd242643242657%_
                                          (##car _%$%e242642242654%_))
                                         (_%$%tl242644242659%_
                                          (##cdr _%$%e242642242654%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd242643242657%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd242643242657%_
                                               '%#export))
                                         (_%K242593%_
                                          _%rest242594%_
                                          (cons _%hd242592%_ _%r242595%_))
                                         (_%$%E242641242650%_))))
                                 (_%$%E242641242650%_))))
                          (_%$%E242618242698%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e242596242646%_)
                                 (let ((_%$%e242632242666%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e242596242646%_)))
                                   (let ((_%$%hd242633242669%_
                                          (##car _%$%e242632242666%_))
                                         (_%$%tl242634242671%_
                                          (##cdr _%$%e242632242666%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd242633242669%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd242633242669%_
                                               '%#define-runtime))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl242634242671%_)
                                             (let ((_%$%e242635242674%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl242634242671%_)))
                                               (let ((_%$%hd242636242677%_
                                                      (##car _%$%e242635242674%_))
                                                     (_%$%tl242637242679%_
                                                      (##cdr _%$%e242635242674%_)))
                                                 (let ((_%id242682%_
                                                        _%$%hd242636242677%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl242637242679%_)
                                                       (let ((_%$%e242638242684%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl242637242679%_)))
                                                         (let ((_%$%hd242639242687%_
                                                                (##car _%$%e242638242684%_))
                                                               (_%$%tl242640242689%_
                                                                (##cdr _%$%e242638242684%_)))
                                                           (let* ((_%eid242692%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd242639242687%_)
                          (_%props242694%_ _%$%tl242640242689%_))
                     (if (and (##fast-call gx#identifier? _%id242682%_)
                              (##fast-call gx#identifier? _%eid242692%_)
                              (##fast-call gx#stx-list? _%props242694%_)
                              (not (##fast-call gx#stx-null? _%props242694%_)))
                         (let ((_%head242696%_
                                (##fast-call
                                 gx#core-expand-top
                                 (##fast-call
                                  gx#core-cons
                                  '%#define-runtime
                                  (cons _%id242682%_
                                        (cons _%eid242692%_ '()))))))
                           (set! _%pending-types242458%_
                                 (##fast-call
                                  gx#core-bind-head-properties!__%
                                  (##fast-call
                                   gx#resolve-identifier__0
                                   _%id242682%_)
                                  _%props242694%_
                                  _%pending-types242458%_
                                  '#t))
                           (_%K242593%_
                            _%rest242594%_
                            (cons _%head242696%_ _%r242595%_)))
                         (_%$%E242631242662%_)))))
               (_%$%E242631242662%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E242631242662%_))
                                         (_%$%E242631242662%_))))
                                 (_%$%E242631242662%_))))
                          (_%$%E242608242740%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e242596242646%_)
                                 (let ((_%$%e242619242702%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e242596242646%_)))
                                   (let ((_%$%hd242620242705%_
                                          (##car _%$%e242619242702%_))
                                         (_%$%tl242621242707%_
                                          (##cdr _%$%e242619242702%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd242620242705%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd242620242705%_
                                               '%#bind-runtime-properties!))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl242621242707%_)
                                             (let ((_%$%e242622242710%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl242621242707%_)))
                                               (let ((_%$%hd242623242713%_
                                                      (##car _%$%e242622242710%_))
                                                     (_%$%tl242624242715%_
                                                      (##cdr _%$%e242622242710%_)))
                                                 (if (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd242623242713%_)
                                                     (let ((_%$%e242628242718%_
                                                            (##fast-call
                                                             gx#syntax-e
                                                             _%$%hd242623242713%_)))
                                                       (let ((_%$%hd242629242721%_
                                                              (##car _%$%e242628242718%_))
                                                             (_%$%tl242630242723%_
                                                              (##cdr _%$%e242628242718%_)))
                                                         (let ((_%id242726%_
                                                                _%$%hd242629242721%_))
                                                           (if (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl242630242723%_)
                                                               (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#stx-pair?
                            _%$%tl242624242715%_)
                           (let ((_%$%e242625242728%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl242624242715%_)))
                             (let ((_%$%hd242626242731%_
                                    (##car _%$%e242625242728%_))
                                   (_%$%tl242627242733%_
                                    (##cdr _%$%e242625242728%_)))
                               (let ((_%props242736%_ _%$%hd242626242731%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl242627242733%_)
                                     (let ((_%bind242738%_
                                            (##fast-call
                                             gx#resolve-identifier__0
                                             _%id242726%_)))
                                       (set! _%pending-types242458%_
                                             (##fast-call
                                              gx#core-bind-head-properties!__0
                                              _%bind242738%_
                                              _%props242736%_
                                              _%pending-types242458%_))
                                       (_%K242593%_
                                        _%rest242594%_
                                        _%r242595%_))
                                     (_%$%E242618242698%_)))))
                           (_%$%E242618242698%_))
                       (_%$%E242618242698%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E242618242698%_))))
                                             (_%$%E242618242698%_))
                                         (_%$%E242618242698%_))))
                                 (_%$%E242618242698%_))))
                          (_%$%E242598242772%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e242596242646%_)
                                 (let ((_%$%e242609242744%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e242596242646%_)))
                                   (let ((_%$%hd242610242747%_
                                          (##car _%$%e242609242744%_))
                                         (_%$%tl242611242749%_
                                          (##cdr _%$%e242609242744%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd242610242747%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd242610242747%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl242611242749%_)
                                             (let ((_%$%e242612242752%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl242611242749%_)))
                                               (let ((_%$%hd242613242755%_
                                                      (##car _%$%e242612242752%_))
                                                     (_%$%tl242614242757%_
                                                      (##cdr _%$%e242612242752%_)))
                                                 (let ((_%hd-bind242760%_
                                                        _%$%hd242613242755%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl242614242757%_)
                                                       (let ((_%$%e242615242762%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl242614242757%_)))
                                                         (let ((_%$%hd242616242765%_
                                                                (##car _%$%e242615242762%_))
                                                               (_%$%tl242617242767%_
                                                                (##cdr _%$%e242615242762%_)))
                                                           (let ((_%expr242770%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd242616242765%_))
                     (if (##fast-call gx#stx-null? _%$%tl242617242767%_)
                         (if (##fast-call
                              gx#core-bind-values?
                              _%hd-bind242760%_)
                             (begin
                               (##fast-call
                                gx#core-bind-values!__0
                                _%hd-bind242760%_)
                               (_%K242593%_
                                _%rest242594%_
                                (cons _%hd242592%_ _%r242595%_)))
                             (_%$%E242608242740%_))
                         (_%$%E242608242740%_)))))
               (_%$%E242608242740%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E242608242740%_))
                                         (_%$%E242608242740%_))))
                                 (_%$%E242608242740%_))))
                          (_%$%E242597242806%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e242596242646%_)
                                 (let ((_%$%e242599242776%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e242596242646%_)))
                                   (let ((_%$%hd242600242779%_
                                          (##car _%$%e242599242776%_))
                                         (_%$%tl242601242781%_
                                          (##cdr _%$%e242599242776%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd242600242779%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd242600242779%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl242601242781%_)
                                             (let ((_%$%e242602242784%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl242601242781%_)))
                                               (let ((_%$%hd242603242787%_
                                                      (##car _%$%e242602242784%_))
                                                     (_%$%tl242604242789%_
                                                      (##cdr _%$%e242602242784%_)))
                                                 (let ((_%hd-bind242792%_
                                                        _%$%hd242603242787%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl242604242789%_)
                                                       (let ((_%$%e242605242794%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl242604242789%_)))
                                                         (let ((_%$%hd242606242797%_
                                                                (##car _%$%e242605242794%_))
                                                               (_%$%tl242607242799%_
                                                                (##cdr _%$%e242605242794%_)))
                                                           (let* ((_%expr242802%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd242606242797%_)
                          (_%props242804%_ _%$%tl242607242799%_))
                     (if (and (##fast-call
                               gx#core-bind-values?
                               _%hd-bind242792%_)
                              (##fast-call gx#stx-list? _%props242804%_)
                              (not (##fast-call gx#stx-null? _%props242804%_)))
                         (begin
                           (##fast-call
                            gx#core-bind-values!__0
                            _%hd-bind242792%_)
                           (_%K242593%_
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#bind-runtime-properties!
                                   (cons _%hd-bind242792%_
                                         (cons _%props242804%_ '())))
                                  _%rest242594%_)
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#define-values
                                   (cons _%hd-bind242792%_
                                         (cons _%expr242802%_ '())))
                                  _%r242595%_)))
                         (_%$%E242598242772%_)))))
               (_%$%E242598242772%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E242598242772%_))
                                         (_%$%E242598242772%_))))
                                 (_%$%E242598242772%_)))))
                     (_%$%E242597242806%_))))
                (_%expand-body242462%_
                 (lambda (_%rbody242466%_)
                   (let _%lp242468%_ ((_%rest242470%_ _%rbody242466%_)
                                      (_%body242471%_ '()))
                     (let* ((_%$%rest242472242480%_ _%rest242470%_)
                            (_%$%else242474242488%_ (lambda () _%body242471%_))
                            (_%$%K242476242580%_
                             (lambda (_%rest242491%_ _%hd242492%_)
                               (let* ((_%$%e242493242514%_ _%hd242492%_)
                                      (_%$%E242509242518%_
                                       (lambda ()
                                         (_%lp242468%_
                                          _%rest242491%_
                                          (cons (##fast-call
                                                 gx#core-expand-expression
                                                 _%hd242492%_)
                                                _%body242471%_))))
                                      (_%$%E242505242532%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e242493242514%_)
                                             (let ((_%$%e242510242522%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e242493242514%_)))
                                               (let ((_%$%hd242511242525%_
                                                      (##car _%$%e242510242522%_))
                                                     (_%$%tl242512242527%_
                                                      (##cdr _%$%e242510242522%_)))
                                                 (let ((_%form242530%_
                                                        _%$%hd242511242525%_))
                                                   (if (##fast-call
                                                        gx#core-bound-identifier?__%
                                                        _%form242530%_
                                                        gx#special-form-binding?)
                                                       (_%lp242468%_
                                                        _%rest242491%_
                                                        (cons _%hd242492%_
                                                              _%body242471%_))
                                                       (_%$%E242509242518%_)))))
                                             (_%$%E242509242518%_))))
                                      (_%$%E242495242544%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e242493242514%_)
                                             (let ((_%$%e242506242536%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e242493242514%_)))
                                               (let ((_%$%hd242507242539%_
                                                      (##car _%$%e242506242536%_))
                                                     (_%$%tl242508242541%_
                                                      (##cdr _%$%e242506242536%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd242507242539%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd242507242539%_
                                                           '%#export))
                                                     (_%lp242468%_
                                                      _%rest242491%_
                                                      (cons (gx#core-expand-export%__0
                                                             _%hd242492%_)
                                                            _%body242471%_))
                                                     (_%$%E242505242532%_))))
                                             (_%$%E242505242532%_))))
                                      (_%$%E242494242576%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e242493242514%_)
                                             (let ((_%$%e242496242548%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e242493242514%_)))
                                               (let ((_%$%hd242497242551%_
                                                      (##car _%$%e242496242548%_))
                                                     (_%$%tl242498242553%_
                                                      (##cdr _%$%e242496242548%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd242497242551%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd242497242551%_
                                                           '%#define-values))
                                                     (if (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl242498242553%_)
                                                         (let ((_%$%e242499242556%_
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#syntax-e
                         _%$%tl242498242553%_)))
                   (let ((_%$%hd242500242559%_ (##car _%$%e242499242556%_))
                         (_%$%tl242501242561%_ (##cdr _%$%e242499242556%_)))
                     (let ((_%hd-bind242564%_ _%$%hd242500242559%_))
                       (if (##fast-call gx#stx-pair? _%$%tl242501242561%_)
                           (let ((_%$%e242502242566%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl242501242561%_)))
                             (let ((_%$%hd242503242569%_
                                    (##car _%$%e242502242566%_))
                                   (_%$%tl242504242571%_
                                    (##cdr _%$%e242502242566%_)))
                               (let ((_%expr242574%_ _%$%hd242503242569%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl242504242571%_)
                                     (_%lp242468%_
                                      _%rest242491%_
                                      (cons (##fast-call
                                             gx#core-quote-syntax__1
                                             (gx#core-list
                                              '%#define-values
                                              (##fast-call
                                               gx#core-quote-bind-values
                                               _%hd-bind242564%_)
                                              (##fast-call
                                               gx#core-expand-expression
                                               _%expr242574%_))
                                             (##fast-call
                                              gx#stx-source
                                              _%hd242492%_))
                                            _%body242471%_))
                                     (_%$%E242495242544%_)))))
                           (_%$%E242495242544%_)))))
                 (_%$%E242495242544%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E242495242544%_))))
                                             (_%$%E242495242544%_)))))
                                 (_%$%E242494242576%_)))))
                       (if (pair? _%$%rest242472242480%_)
                           (let ((_%$%hd242477242583%_
                                  (##car _%$%rest242472242480%_))
                                 (_%$%tl242478242585%_
                                  (##cdr _%$%rest242472242480%_)))
                             (let* ((_%hd242588%_ _%$%hd242477242583%_)
                                    (_%rest242590%_ _%$%tl242478242585%_))
                               (_%$%K242476242580%_
                                _%rest242590%_
                                _%hd242588%_)))
                           (_%$%else242474242488%_)))))))
        (let ((_%heads242464%_
               (##fast-call
                gx#core-expand-block__%
                (cons '%#begin-module _%body242456%_)
                _%expand-special242461%_
                '#f
                values)))
          (##fast-call gx#core-bind-pending-types! _%pending-types242458%_)
          (_%expand-body242462%_ _%heads242464%_)))))
  (define gx#core-expand-import/export
    (lambda (_%stx242297%_
             _%expanded?242298%_
             _%method242299%_
             _%current-phi242300%_
             _%expand1242301%_)
      (letrec ((_%K242303%_
                (lambda (_%rest242423%_ _%r242424%_)
                  (let* ((_%$%e242425242432%_ _%rest242423%_)
                         (_%$%E242427242436%_ (lambda () _%r242424%_))
                         (_%$%E242426242452%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242425242432%_)
                                (let ((_%$%e242428242440%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242425242432%_)))
                                  (let ((_%$%hd242429242443%_
                                         (##car _%$%e242428242440%_))
                                        (_%$%tl242430242445%_
                                         (##cdr _%$%e242428242440%_)))
                                    (let* ((_%hd242448%_ _%$%hd242429242443%_)
                                           (_%rest242450%_
                                            _%$%tl242430242445%_))
                                      (_%step242304%_
                                       _%hd242448%_
                                       _%rest242450%_
                                       _%r242424%_))))
                                (_%$%E242427242436%_)))))
                    (_%$%E242426242452%_))))
               (_%step242304%_
                (lambda (_%hd242337%_ _%rest242338%_ _%r242339%_)
                  (let* ((_%$%e242340242358%_ _%hd242337%_)
                         (_%$%E242353242362%_
                          (lambda ()
                            (if (_%expanded?242298%_
                                 (##fast-call gx#stx-e _%hd242337%_))
                                (_%K242303%_
                                 _%rest242338%_
                                 (cons (##fast-call gx#stx-e _%hd242337%_)
                                       _%r242339%_))
                                (_%expand1242301%_
                                 _%hd242337%_
                                 _%K242303%_
                                 _%rest242338%_
                                 _%r242339%_))))
                         (_%$%E242349242378%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242340242358%_)
                                (let ((_%$%e242354242366%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242340242358%_)))
                                  (let ((_%$%hd242355242369%_
                                         (##car _%$%e242354242366%_))
                                        (_%$%tl242356242371%_
                                         (##cdr _%$%e242354242366%_)))
                                    (let* ((_%macro242374%_
                                            _%$%hd242355242369%_)
                                           (_%body242376%_
                                            _%$%tl242356242371%_))
                                      (if (##fast-call
                                           gx#core-bound-identifier?__%
                                           _%macro242374%_
                                           gx#syntax-binding?)
                                          (_%K242303%_
                                           (cons (##fast-call
                                                  gx#core-apply-expander__%
                                                  (##fast-call
                                                   gx#syntax-local-e__0
                                                   _%macro242374%_)
                                                  _%hd242337%_
                                                  _%method242299%_)
                                                 _%rest242338%_)
                                           _%r242339%_)
                                          (_%$%E242353242362%_)))))
                                (_%$%E242353242362%_))))
                         (_%$%E242342242392%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242340242358%_)
                                (let ((_%$%e242350242382%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242340242358%_)))
                                  (let ((_%$%hd242351242385%_
                                         (##car _%$%e242350242382%_))
                                        (_%$%tl242352242387%_
                                         (##cdr _%$%e242350242382%_)))
                                    (if (eq? (##fast-call
                                              gx#stx-e
                                              _%$%hd242351242385%_)
                                             'begin:)
                                        (let ((_%body242390%_
                                               _%$%tl242352242387%_))
                                          (_%K242303%_
                                           (##fast-call
                                            gx#stx-foldr
                                            cons
                                            _%rest242338%_
                                            _%body242390%_)
                                           _%r242339%_))
                                        (_%$%E242349242378%_))))
                                (_%$%E242349242378%_))))
                         (_%$%E242341242419%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242340242358%_)
                                (let ((_%$%e242343242396%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242340242358%_)))
                                  (let ((_%$%hd242344242399%_
                                         (##car _%$%e242343242396%_))
                                        (_%$%tl242345242401%_
                                         (##cdr _%$%e242343242396%_)))
                                    (if (eq? (##fast-call
                                              gx#stx-e
                                              _%$%hd242344242399%_)
                                             'phi:)
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl242345242401%_)
                                            (let ((_%$%e242346242404%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl242345242401%_)))
                                              (let ((_%$%hd242347242407%_
                                                     (##car _%$%e242346242404%_))
                                                    (_%$%tl242348242409%_
                                                     (##cdr _%$%e242346242404%_)))
                                                (let* ((_%dphi242412%_
                                                        _%$%hd242347242407%_)
                                                       (_%body242414%_
                                                        _%$%tl242348242409%_))
                                                  (if (##fast-call
                                                       gx#stx-fixnum?
                                                       _%dphi242412%_)
                                                      (let ((_%rbody242417%_
                                                             (##fast-call
                                                              call-with-parameters__1
                                                              (lambda ()
                                                                (_%K242303%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%body242414%_
                         '()))
                      _%current-phi242300%_
                      (fx+ (##fast-call gx#stx-e _%dphi242412%_)
                           (_%current-phi242300%_)))))
                (_%K242303%_
                 _%rest242338%_
                 (append _%rbody242417%_ _%r242339%_)))
              (_%$%E242342242392%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E242342242392%_))
                                        (_%$%E242342242392%_))))
                                (_%$%E242342242392%_)))))
                    (_%$%E242341242419%_)))))
        (let* ((_%$%e242305242312%_ _%stx242297%_)
               (_%$%E242307242316%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e242305242312%_)))
               (_%$%E242306242333%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e242305242312%_)
                      (let ((_%$%e242308242320%_
                             (##fast-call gx#syntax-e _%$%e242305242312%_)))
                        (let ((_%$%hd242309242323%_
                               (##car _%$%e242308242320%_))
                              (_%$%tl242310242325%_
                               (##cdr _%$%e242308242320%_)))
                          (let ((_%body242328%_ _%$%tl242310242325%_))
                            (if (_%current-phi242300%_)
                                (_%K242303%_ _%body242328%_ '())
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda () (_%K242303%_ _%body242328%_ '()))
                                 _%current-phi242300%_
                                 (gx#current-expander-phi))))))
                      (_%$%E242307242316%_)))))
          (_%$%E242306242333%_)))))
  (define gx#core-expand-import%__%
    (lambda (_%stx241947%_ _%internal-expand?241948%_)
      (letrec ((_%expand1241950%_
                (lambda (_%hd242269%_ _%K242270%_ _%rest242271%_ _%r242272%_)
                  (if (gx#core-bound-module? _%hd242269%_)
                      (_%import1241951%_
                       (##fast-call gx#syntax-local-e__0 _%hd242269%_)
                       _%K242270%_
                       _%rest242271%_
                       _%r242272%_)
                      (if (gx#core-library-module-path? _%hd242269%_)
                          (_%import1241951%_
                           (gx#import-module__0
                            (gx#core-resolve-library-module-path _%hd242269%_))
                           _%K242270%_
                           _%rest242271%_
                           _%r242272%_)
                          (if (gx#core-library-relative-module-path?
                               _%hd242269%_)
                              (_%import1241951%_
                               (gx#import-module__0
                                (gx#core-resolve-library-relative-module-path
                                 _%hd242269%_))
                               _%K242270%_
                               _%rest242271%_
                               _%r242272%_)
                              (let ((_%e242278%_
                                     (##fast-call gx#stx-e _%hd242269%_)))
                                (if (pair? _%e242278%_)
                                    (let ((_%$e242281%_
                                           (##fast-call
                                            gx#stx-e
                                            (##car _%e242278%_))))
                                      (if (eq? 'spec: _%$e242281%_)
                                          (_%import-spec241954%_
                                           _%hd242269%_
                                           _%K242270%_
                                           _%rest242271%_
                                           _%r242272%_)
                                          (if (eq? 'in: _%$e242281%_)
                                              (_%import-submodule241952%_
                                               _%hd242269%_
                                               _%K242270%_
                                               _%rest242271%_
                                               _%r242272%_)
                                              (if (eq? 'runtime: _%$e242281%_)
                                                  (_%import-runtime241953%_
                                                   _%hd242269%_
                                                   _%K242270%_
                                                   _%rest242271%_
                                                   _%r242272%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; illegal import"
                                                   _%stx241947%_
                                                   _%hd242269%_)))))
                                    (if (string? _%e242278%_)
                                        (_%import1241951%_
                                         (gx#import-module__0
                                          (gx#core-resolve-module-path__%
                                           _%hd242269%_
                                           (##fast-call
                                            gx#stx-source
                                            _%stx241947%_)))
                                         _%K242270%_
                                         _%rest242271%_
                                         _%r242272%_)
                                        (if (##structure-instance-of?
                                             _%e242278%_
                                             'gx#module-context::t)
                                            (_%K242270%_
                                             _%rest242271%_
                                             (cons _%e242278%_ _%r242272%_))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; illegal import"
                                             _%stx241947%_
                                             _%hd242269%_))))))))))
               (_%import1241951%_
                (lambda (_%ctx242258%_ _%K242259%_ _%rest242260%_ _%r242261%_)
                  (let ((_%dphi242263%_
                         (fx- (gx#current-import-expander-phi)
                              (gx#current-expander-phi))))
                    (_%K242259%_
                     _%rest242260%_
                     (cons (##structure
                            gx#import-set::t
                            _%ctx242258%_
                            _%dphi242263%_
                            (map (lambda (_%$%g242264242266%_)
                                   (gx#core-module-export->import__%
                                    _%$%g242264242266%_
                                    '#f
                                    _%dphi242263%_))
                                 (##unchecked-structure-ref
                                  _%ctx242258%_
                                  '9
                                  '#f
                                  '#f)))
                           _%r242261%_)))))
               (_%import-submodule241952%_
                (lambda (_%hd242225%_ _%K242226%_ _%rest242227%_ _%r242228%_)
                  (let* ((_%$%e242229242236%_ _%hd242225%_)
                         (_%$%E242231242240%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e242229242236%_)))
                         (_%$%E242230242254%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242229242236%_)
                                (let ((_%$%e242232242244%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242229242236%_)))
                                  (let ((_%$%hd242233242247%_
                                         (##car _%$%e242232242244%_))
                                        (_%$%tl242234242249%_
                                         (##cdr _%$%e242232242244%_)))
                                    (let ((_%spath242252%_
                                           _%$%tl242234242249%_))
                                      (_%import1241951%_
                                       (_%import-spec-source241955%_
                                        _%spath242252%_)
                                       _%K242226%_
                                       _%rest242227%_
                                       _%r242228%_))))
                                (_%$%E242231242240%_)))))
                    (_%$%E242230242254%_))))
               (_%import-runtime241953%_
                (lambda (_%hd242192%_ _%K242193%_ _%rest242194%_ _%r242195%_)
                  (let* ((_%$%e242196242203%_ _%hd242192%_)
                         (_%$%E242198242207%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e242196242203%_)))
                         (_%$%E242197242221%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242196242203%_)
                                (let ((_%$%e242199242211%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242196242203%_)))
                                  (let ((_%$%hd242200242214%_
                                         (##car _%$%e242199242211%_))
                                        (_%$%tl242201242216%_
                                         (##cdr _%$%e242199242211%_)))
                                    (let ((_%spath242219%_
                                           _%$%tl242201242216%_))
                                      (_%K242193%_
                                       _%rest242194%_
                                       (cons (_%import-spec-source241955%_
                                              _%spath242219%_)
                                             _%r242195%_)))))
                                (_%$%E242198242207%_)))))
                    (_%$%E242197242221%_))))
               (_%import-spec241954%_
                (lambda (_%hd242030%_ _%K242031%_ _%rest242032%_ _%r242033%_)
                  (let* ((_%$%e242034242051%_ _%hd242030%_)
                         (_%$%E242043242055%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e242034242051%_)))
                         (_%$%E242036242166%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242034242051%_)
                                (let ((_%$%e242044242059%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242034242051%_)))
                                  (let ((_%$%hd242045242062%_
                                         (##car _%$%e242044242059%_))
                                        (_%$%tl242046242064%_
                                         (##cdr _%$%e242044242059%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%tl242046242064%_)
                                        (let ((_%$%e242047242067%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%tl242046242064%_)))
                                          (let ((_%$%hd242048242070%_
                                                 (##car _%$%e242047242067%_))
                                                (_%$%tl242049242072%_
                                                 (##cdr _%$%e242047242067%_)))
                                            (let* ((_%path242075%_
                                                    _%$%hd242048242070%_)
                                                   (_%specs242077%_
                                                    _%$%tl242049242072%_))
                                              (let ((_%src-ctx242079%_
                                                     (_%import-spec-source241955%_
                                                      _%path242075%_))
                                                    (_%exports242080%_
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
                                                    (_%specs242081%_
                                                     (##fast-call
                                                      gx#syntax->list
                                                      _%specs242077%_)))
                                                (for-each
                                                 (lambda (_%out242083%_)
                                                   (##fast-call
                                                    hash-put!
                                                    _%exports242080%_
                                                    (cons (##unchecked-structure-ref
                                                           _%out242083%_
                                                           '3
                                                           '#f
                                                           '#f)
                                                          (##unchecked-structure-ref
                                                           _%out242083%_
                                                           '4
                                                           '#f
                                                           '#f))
                                                    _%out242083%_))
                                                 (##unchecked-structure-ref
                                                  _%src-ctx242079%_
                                                  '9
                                                  '#f
                                                  '#f))
                                                (_%K242031%_
                                                 _%rest242032%_
                                                 (##fast-call
                                                  foldl__0
                                                  (lambda (_%spec242085%_
                                                           _%r242086%_)
                                                    (let* ((_%$%e242087242103%_
                                                            _%spec242085%_)
                                                           (_%$%E242089242107%_
                                                            (lambda ()
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid syntax-case clause"
                                                               _%$%e242087242103%_)))
                                                           (_%$%E242088242162%_
                                                            (lambda ()
                                                              (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#stx-pair?
                           _%$%e242087242103%_)
                          (let ((_%$%e242090242111%_
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%e242087242103%_)))
                            (let ((_%$%hd242091242114%_
                                   (##car _%$%e242090242111%_))
                                  (_%$%tl242092242116%_
                                   (##cdr _%$%e242090242111%_)))
                              (let ((_%phi242119%_ _%$%hd242091242114%_))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%tl242092242116%_)
                                    (let ((_%$%e242093242121%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%tl242092242116%_)))
                                      (let ((_%$%hd242094242124%_
                                             (##car _%$%e242093242121%_))
                                            (_%$%tl242095242126%_
                                             (##cdr _%$%e242093242121%_)))
                                        (let ((_%name242129%_
                                               _%$%hd242094242124%_))
                                          (if (##fast-call
                                               gx#stx-pair?
                                               _%$%tl242095242126%_)
                                              (let ((_%$%e242096242131%_
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl242095242126%_)))
                                                (let ((_%$%hd242097242134%_
                                                       (##car _%$%e242096242131%_))
                                                      (_%$%tl242098242136%_
                                                       (##cdr _%$%e242096242131%_)))
                                                  (let ((_%src-phi242139%_
                                                         _%$%hd242097242134%_))
                                                    (if (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl242098242136%_)
                                                        (let ((_%$%e242099242141%_
                                                               (##fast-call
                                                                gx#syntax-e
                                                                _%$%tl242098242136%_)))
                                                          (let ((_%$%hd242100242144%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e242099242141%_))
                        (_%$%tl242101242146%_ (##cdr _%$%e242099242141%_)))
                    (let ((_%src-name242149%_ _%$%hd242100242144%_))
                      (if (##fast-call gx#stx-null? _%$%tl242101242146%_)
                          (if (and (##fast-call
                                    gx#stx-fixnum?
                                    _%src-phi242139%_)
                                   (##fast-call
                                    gx#identifier?
                                    _%src-name242149%_)
                                   (##fast-call gx#stx-fixnum? _%phi242119%_)
                                   (##fast-call gx#identifier? _%name242129%_))
                              (let ((_%src-phi242151%_
                                     (##fast-call gx#stx-e _%src-phi242139%_))
                                    (_%src-name242152%_
                                     (##fast-call
                                      gx#core-identifier-key
                                      _%src-name242149%_))
                                    (_%phi242153%_
                                     (##fast-call gx#stx-e _%phi242119%_))
                                    (_%name242154%_
                                     (##fast-call
                                      gx#core-identifier-key
                                      _%name242129%_)))
                                (let ((_%$e242156%_
                                       (##fast-call
                                        hash-get
                                        _%exports242080%_
                                        (cons _%src-phi242151%_
                                              _%src-name242152%_))))
                                  (if _%$e242156%_
                                      (let ((_%out242159%_ _%$e242156%_))
                                        (cons (gx#core-module-export->import__%
                                               _%out242159%_
                                               _%name242154%_
                                               (fx- _%phi242153%_
                                                    _%src-phi242151%_))
                                              _%r242086%_))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; no matching export"
                                       _%stx241947%_
                                       _%hd242030%_))))
                              (_%$%E242089242107%_))
                          (_%$%E242089242107%_)))))
                (_%$%E242089242107%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%E242089242107%_)))))
                                    (_%$%E242089242107%_)))))
                          (_%$%E242089242107%_)))))
              (_%$%E242088242162%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%r242033%_
                                                  _%specs242081%_))))))
                                        (_%$%E242043242055%_))))
                                (_%$%E242043242055%_))))
                         (_%$%E242035242188%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242034242051%_)
                                (let ((_%$%e242037242170%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242034242051%_)))
                                  (let ((_%$%hd242038242173%_
                                         (##car _%$%e242037242170%_))
                                        (_%$%tl242039242175%_
                                         (##cdr _%$%e242037242170%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%tl242039242175%_)
                                        (let ((_%$%e242040242178%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%tl242039242175%_)))
                                          (let ((_%$%hd242041242181%_
                                                 (##car _%$%e242040242178%_))
                                                (_%$%tl242042242183%_
                                                 (##cdr _%$%e242040242178%_)))
                                            (let ((_%path242186%_
                                                   _%$%hd242041242181%_))
                                              (if (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl242042242183%_)
                                                  (_%K242031%_
                                                   _%rest242032%_
                                                   (cons (_%import-spec-source241955%_
                                                          _%path242186%_)
                                                         _%r242033%_))
                                                  (_%$%E242036242166%_)))))
                                        (_%$%E242036242166%_))))
                                (_%$%E242036242166%_)))))
                    (_%$%E242035242188%_))))
               (_%import-spec-source241955%_
                (lambda (_%spath242028%_)
                  (gx#core-import-nested-module
                   _%spath242028%_
                   _%stx241947%_)))
               (_%import!241956%_
                (lambda (_%rbody241969%_)
                  (letrec* ((_%current-ctx241971%_
                             (gx#current-expander-context))
                            (_%deps241976%_ (make-hash-table-eq))
                            (_%bind!241977%_
                             (lambda (_%hd242026%_)
                               (gx#core-bind-import!__1
                                _%hd242026%_
                                _%current-ctx241971%_))))
                    (let _%lp241979%_ ((_%rest241981%_ _%rbody241969%_)
                                       (_%body241982%_ '()))
                      (let* ((_%$%rest241983241991%_ _%rest241981%_)
                             (_%$%else241985242002%_
                              (lambda ()
                                (if (##structure-instance-of?
                                     _%current-ctx241971%_
                                     'gx#module-context::t)
                                    (##unchecked-structure-set!
                                     _%current-ctx241971%_
                                     (##fast-call
                                      foldl__0
                                      cons
                                      (##unchecked-structure-ref
                                       _%current-ctx241971%_
                                       '8
                                       '#f
                                       '#f)
                                      _%body241982%_)
                                     '8
                                     '#f
                                     '#f)
                                    '#!void)
                                (##fast-call
                                 hash-for-each
                                 (lambda (_%ctx241999%_ _%_242000%_)
                                   (gx#eval-module _%ctx241999%_))
                                 _%deps241976%_)
                                _%body241982%_))
                             (_%$%K241987242014%_
                              (lambda (_%rest242005%_ _%hd242006%_)
                                (if (##structure-direct-instance-of?
                                     _%hd242006%_
                                     'gx#module-import::t)
                                    (let ()
                                      (_%bind!241977%_ _%hd242006%_)
                                      (if (and (fxpositive?
                                                (##unchecked-structure-ref
                                                 _%hd242006%_
                                                 '3
                                                 '#f
                                                 '#f))
                                               (fxzero? (##unchecked-structure-ref
                                                         (##unchecked-structure-ref
                                                          _%hd242006%_
                                                          '1
                                                          '#f
                                                          '#f)
                                                         '3
                                                         '#f
                                                         '#f)))
                                          (##fast-call
                                           hash-put!
                                           _%deps241976%_
                                           (##unchecked-structure-ref
                                            (##unchecked-structure-ref
                                             _%hd242006%_
                                             '1
                                             '#f
                                             '#f)
                                            '1
                                            '#f
                                            '#f)
                                           '#t)
                                          '#!void))
                                    (if (##structure-direct-instance-of?
                                         _%hd242006%_
                                         'gx#import-set::t)
                                        (let ()
                                          (for-each
                                           _%bind!241977%_
                                           (##unchecked-structure-ref
                                            _%hd242006%_
                                            '3
                                            '#f
                                            '#f))
                                          (if (fxpositive?
                                               (##unchecked-structure-ref
                                                _%hd242006%_
                                                '2
                                                '#f
                                                '#f))
                                              (##fast-call
                                               hash-put!
                                               _%deps241976%_
                                               (##unchecked-structure-ref
                                                _%hd242006%_
                                                '1
                                                '#f
                                                '#f)
                                               '#t)
                                              '#!void))
                                        (let ((_%$e242010%_
                                               (##structure-instance-of?
                                                _%hd242006%_
                                                'gx#module-context::t)))
                                          (if _%$e242010%_
                                              _%$e242010%_
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Unexpected import"
                                               _%stx241947%_
                                               _%hd242006%_)))))
                                (_%lp241979%_
                                 _%rest242005%_
                                 (cons _%hd242006%_ _%body241982%_)))))
                        (if (pair? _%$%rest241983241991%_)
                            (let ((_%$%hd241988242017%_
                                   (##car _%$%rest241983241991%_))
                                  (_%$%tl241989242019%_
                                   (##cdr _%$%rest241983241991%_)))
                              (let* ((_%hd242022%_ _%$%hd241988242017%_)
                                     (_%rest242024%_ _%$%tl241989242019%_))
                                (_%$%K241987242014%_
                                 _%rest242024%_
                                 _%hd242022%_)))
                            (_%$%else241985242002%_)))))))
               (_%expanded-import?241957%_
                (lambda (_%e241961%_)
                  (let ((_%$e241963%_
                         (##structure-direct-instance-of?
                          _%e241961%_
                          'gx#import-set::t)))
                    (if _%$e241963%_
                        _%$e241963%_
                        (let ((_%$e241966%_
                               (##structure-direct-instance-of?
                                _%e241961%_
                                'gx#module-import::t)))
                          (if _%$e241966%_
                              _%$e241966%_
                              (##structure-instance-of?
                               _%e241961%_
                               'gx#module-context::t))))))))
        (let ((_%rbody241959%_
               (gx#core-expand-import/export
                _%stx241947%_
                _%expanded-import?241957%_
                'apply-import-expander
                gx#current-import-expander-phi
                _%expand1241950%_)))
          (if _%internal-expand?241948%_
              (reverse _%rbody241959%_)
              (##fast-call
               gx#core-quote-syntax__1
               (##fast-call
                gx#core-cons
                '%#import
                (_%import!241956%_ _%rbody241959%_))
               (##fast-call gx#stx-source _%stx241947%_)))))))
  (define gx#core-expand-import%__0
    (lambda (_%stx242290%_)
      (let ((_%internal-expand?242292%_ '#f))
        (gx#core-expand-import%__% _%stx242290%_ _%internal-expand?242292%_))))
  (define gx#core-expand-import%
    (lambda (_g245167_ #!optional (_g245168_ '#!missing-argument))
      (cond ((##eq? _g245168_ '#!missing-argument)
             (gx#core-expand-import%__0 _g245167_))
            (else (gx#core-expand-import%__% _g245167_ _g245168_)))))
  (define gx#core-import-nested-module
    (lambda (_%spath241874%_ _%where241875%_)
      (let* ((_%$%e241876241883%_ _%spath241874%_)
             (_%$%E241878241887%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e241876241883%_)))
             (_%$%E241877241942%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e241876241883%_)
                    (let ((_%$%e241879241891%_
                           (##fast-call gx#syntax-e _%$%e241876241883%_)))
                      (let ((_%$%hd241880241894%_ (##car _%$%e241879241891%_))
                            (_%$%tl241881241896%_ (##cdr _%$%e241879241891%_)))
                        (let* ((_%origin241899%_ _%$%hd241880241894%_)
                               (_%sub241901%_ _%$%tl241881241896%_)
                               (_%origin-ctx241903%_
                                (if (##fast-call
                                     gx#stx-false?
                                     _%origin241899%_)
                                    (gx#current-expander-context)
                                    (gx#import-module__0 _%origin241899%_))))
                          (let _%lp241905%_ ((_%rest241907%_ _%sub241901%_)
                                             (_%ctx241908%_
                                              _%origin-ctx241903%_))
                            (let* ((_%$%e241909241916%_ _%rest241907%_)
                                   (_%$%E241911241920%_
                                    (lambda () _%ctx241908%_))
                                   (_%$%E241910241938%_
                                    (lambda ()
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%e241909241916%_)
                                          (let ((_%$%e241912241924%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%e241909241916%_)))
                                            (let ((_%$%hd241913241927%_
                                                   (##car _%$%e241912241924%_))
                                                  (_%$%tl241914241929%_
                                                   (##cdr _%$%e241912241924%_)))
                                              (let* ((_%id241932%_
                                                      _%$%hd241913241927%_)
                                                     (_%rest241934%_
                                                      _%$%tl241914241929%_)
                                                     (_%bind241936%_
                                                      (##fast-call
                                                       gx#resolve-identifier__%
                                                       _%id241932%_
                                                       '0
                                                       _%ctx241908%_)))
                                                (if (and (##structure-direct-instance-of?
                                                          _%bind241936%_
                                                          'gx#syntax-binding::t)
                                                         (##structure-instance-of?
                                                          (##unchecked-structure-ref
                                                           _%bind241936%_
                                                           '5
                                                           '#f
                                                           '#f)
                                                          'gx#module-context::t))
                                                    '#!void
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; not bound as module"
                                                     _%where241875%_
                                                     _%spath241874%_
                                                     _%id241932%_))
                                                (_%lp241905%_
                                                 _%rest241934%_
                                                 (##unchecked-structure-ref
                                                  _%bind241936%_
                                                  '5
                                                  '#f
                                                  '#f)))))
                                          (_%$%E241911241920%_)))))
                              (_%$%E241910241938%_))))))
                    (_%$%E241878241887%_)))))
        (_%$%E241877241942%_))))
  (define gx#core-expand-import-source
    (lambda (_%hd241872%_)
      (gx#core-expand-import%__%
       (cons 'import-internal% (cons _%hd241872%_ '()))
       '#t)))
  (define gx#core-expand-export%__%
    (lambda (_%stx241361%_ _%internal-expand?241362%_)
      (letrec* ((_%make-export__245088245089%_
                 (lambda (_%bind241820%_
                          _%phi241821%_
                          _%ctx241822%_
                          _%name241823%_)
                   (let* ((_%key241825%_
                           (##unchecked-structure-ref
                            _%bind241820%_
                            '2
                            '#f
                            '#f))
                          (_%export-key241827%_
                           (if _%name241823%_
                               (##fast-call
                                gx#core-identifier-key
                                _%name241823%_)
                               _%key241825%_)))
                     (##structure
                      gx#module-export::t
                      _%ctx241822%_
                      _%key241825%_
                      _%phi241821%_
                      _%export-key241827%_
                      (let ((_%$e241830%_
                             (##structure-instance-of?
                              _%bind241820%_
                              'gx#extern-binding::t)))
                        (if _%$e241830%_
                            _%$e241830%_
                            (##structure-direct-instance-of?
                             _%bind241820%_
                             'gx#import-binding::t)))))))
                (_%make-export__0__245090245093%_
                 (lambda (_%bind241836%_)
                   (let* ((_%phi241838%_ (gx#current-export-expander-phi))
                          (_%ctx241840%_ (gx#current-expander-context))
                          (_%name241842%_ '#f))
                     (_%make-export__245088245089%_
                      _%bind241836%_
                      _%phi241838%_
                      _%ctx241840%_
                      _%name241842%_))))
                (_%make-export__1__245091245094%_
                 (lambda (_%bind241844%_ _%phi241845%_)
                   (let* ((_%ctx241847%_ (gx#current-expander-context))
                          (_%name241849%_ '#f))
                     (_%make-export__245088245089%_
                      _%bind241844%_
                      _%phi241845%_
                      _%ctx241847%_
                      _%name241849%_))))
                (_%make-export__2__245092245095%_
                 (lambda (_%bind241851%_ _%phi241852%_ _%ctx241853%_)
                   (let ((_%name241855%_ '#f))
                     (_%make-export__245088245089%_
                      _%bind241851%_
                      _%phi241852%_
                      _%ctx241853%_
                      _%name241855%_))))
                (_%make-export241364%_
                 (lambda (_g245169_
                          #!optional
                          (_g245170_ '#!missing-argument)
                          (_g245171_ '#!missing-argument)
                          (_g245172_ '#!missing-argument))
                   (cond ((##eq? _g245170_ '#!missing-argument)
                          ((lambda (_%bind241836%_)
                             (_%make-export__0__245090245093%_ _%bind241836%_))
                           _g245169_))
                         ((##eq? _g245171_ '#!missing-argument)
                          ((lambda (_%bind241844%_ _%phi241845%_)
                             (_%make-export__1__245091245094%_
                              _%bind241844%_
                              _%phi241845%_))
                           _g245169_
                           _g245170_))
                         ((##eq? _g245172_ '#!missing-argument)
                          ((lambda (_%bind241851%_ _%phi241852%_ _%ctx241853%_)
                             (_%make-export__2__245092245095%_
                              _%bind241851%_
                              _%phi241852%_
                              _%ctx241853%_))
                           _g245169_
                           _g245170_
                           _g245171_))
                         (else
                          ((lambda (_%bind241857%_
                                    _%phi241858%_
                                    _%ctx241859%_
                                    _%name241860%_)
                             (_%make-export__245088245089%_
                              _%bind241857%_
                              _%phi241858%_
                              _%ctx241859%_
                              _%name241860%_))
                           _g245169_
                           _g245170_
                           _g245171_
                           _g245172_)))))
                (_%expand1241367%_
                 (lambda (_%hd241525%_ _%K241526%_ _%rest241527%_ _%r241528%_)
                   (let* ((_%$%e241529241561%_ _%hd241525%_)
                          (_%$%E241556241565%_
                           (lambda ()
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; illegal export"
                              _%stx241361%_
                              _%hd241525%_)))
                          (_%$%E241546241649%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e241529241561%_)
                                 (let ((_%$%e241557241569%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e241529241561%_)))
                                   (let ((_%$%hd241558241572%_
                                          (##car _%$%e241557241569%_))
                                         (_%$%tl241559241574%_
                                          (##cdr _%$%e241557241569%_)))
                                     (if (eq? (##fast-call
                                               gx#stx-e
                                               _%$%hd241558241572%_)
                                              'import:)
                                         (let ((_%in241577%_
                                                _%$%tl241559241574%_))
                                           (if (##fast-call
                                                gx#stx-list?
                                                _%in241577%_)
                                               (let _%lp241579%_ ((_%in-rest241581%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%in241577%_)
                          (_%r241582%_ _%r241528%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let* ((_%$%e241583241590%_
                                                         _%in-rest241581%_)
                                                        (_%$%E241585241594%_
                                                         (lambda ()
                                                           (_%K241526%_
                                                            _%rest241527%_
                                                            _%r241582%_)))
                                                        (_%$%E241584241645%_
                                                         (lambda ()
                                                           (if (##fast-call
                                                                gx#stx-pair?
                                                                _%$%e241583241590%_)
                                                               (let ((_%$%e241586241598%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##fast-call gx#syntax-e _%$%e241583241590%_)))
                         (let ((_%$%hd241587241601%_
                                (##car _%$%e241586241598%_))
                               (_%$%tl241588241603%_
                                (##cdr _%$%e241586241598%_)))
                           (let* ((_%hd241606%_ _%$%hd241587241601%_)
                                  (_%in-rest241608%_ _%$%tl241588241603%_)
                                  (_%src241643%_
                                   (if (gx#core-bound-module? _%hd241606%_)
                                       (##fast-call
                                        gx#syntax-local-e__0
                                        _%hd241606%_)
                                       (if (gx#core-library-module-path?
                                            _%hd241606%_)
                                           (gx#import-module__0
                                            (gx#core-resolve-library-module-path
                                             _%hd241606%_))
                                           (if (gx#core-library-relative-module-path?
                                                _%hd241606%_)
                                               (gx#import-module__0
                                                (gx#core-resolve-library-relative-module-path
                                                 _%hd241606%_))
                                               (if (##fast-call
                                                    gx#stx-string?
                                                    _%hd241606%_)
                                                   (gx#import-module__0
                                                    (gx#core-resolve-module-path__%
                                                     _%hd241606%_
                                                     (##fast-call
                                                      gx#stx-source
                                                      _%stx241361%_)))
                                                   (let* ((_%$%e241614241621%_
                                                           _%hd241606%_)
                                                          (_%$%E241616241625%_
                                                           (lambda ()
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; illegal re-export"
                                                              _%stx241361%_
                                                              _%hd241606%_)))
                                                          (_%$%E241615241639%_
                                                           (lambda ()
                                                             (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#stx-pair?
                          _%$%e241614241621%_)
                         (let ((_%$%e241617241629%_
                                (##fast-call gx#syntax-e _%$%e241614241621%_)))
                           (let ((_%$%hd241618241632%_
                                  (##car _%$%e241617241629%_))
                                 (_%$%tl241619241634%_
                                  (##cdr _%$%e241617241629%_)))
                             (if (eq? (##fast-call
                                       gx#stx-e
                                       _%$%hd241618241632%_)
                                      'in:)
                                 (let ((_%spath241637%_ _%$%tl241619241634%_))
                                   (gx#core-import-nested-module
                                    _%spath241637%_
                                    _%stx241361%_))
                                 (_%$%E241616241625%_))))
                         (_%$%E241616241625%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E241615241639%_))))))))
                             (_%lp241579%_
                              _%in-rest241608%_
                              (_%export-imports241368%_
                               _%src241643%_
                               _%r241582%_)))))
                       (_%$%E241585241594%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$%E241584241645%_)))
                                               (_%$%E241556241565%_)))
                                         (_%$%E241556241565%_))))
                                 (_%$%E241556241565%_))))
                          (_%$%E241533241689%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e241529241561%_)
                                 (let ((_%$%e241547241653%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e241529241561%_)))
                                   (let ((_%$%hd241548241656%_
                                          (##car _%$%e241547241653%_))
                                         (_%$%tl241549241658%_
                                          (##cdr _%$%e241547241653%_)))
                                     (if (eq? (##fast-call
                                               gx#stx-e
                                               _%$%hd241548241656%_)
                                              'rename:)
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl241549241658%_)
                                             (let ((_%$%e241550241661%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl241549241658%_)))
                                               (let ((_%$%hd241551241664%_
                                                      (##car _%$%e241550241661%_))
                                                     (_%$%tl241552241666%_
                                                      (##cdr _%$%e241550241661%_)))
                                                 (let ((_%id241669%_
                                                        _%$%hd241551241664%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl241552241666%_)
                                                       (let ((_%$%e241553241671%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl241552241666%_)))
                                                         (let ((_%$%hd241554241674%_
                                                                (##car _%$%e241553241671%_))
                                                               (_%$%tl241555241676%_
                                                                (##cdr _%$%e241553241671%_)))
                                                           (let ((_%name241679%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd241554241674%_))
                     (if (##fast-call gx#stx-null? _%$%tl241555241676%_)
                         (let* ((_%phi241681%_
                                 (gx#current-export-expander-phi))
                                (_%$e241683%_
                                 (##fast-call
                                  gx#core-resolve-identifier__1
                                  _%id241669%_
                                  _%phi241681%_)))
                           (if _%$e241683%_
                               (let ((_%bind241686%_ _%$e241683%_))
                                 (_%K241526%_
                                  _%rest241527%_
                                  (cons (_%make-export__245088245089%_
                                         _%bind241686%_
                                         _%phi241681%_
                                         (gx#current-expander-context)
                                         _%name241679%_)
                                        _%r241528%_)))
                               (gx#raise-syntax-error
                                '#f
                                '"Reference to unbound identifier"
                                _%stx241361%_
                                _%hd241525%_
                                _%id241669%_)))
                         (_%$%E241546241649%_)))))
               (_%$%E241546241649%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E241546241649%_))
                                         (_%$%E241546241649%_))))
                                 (_%$%E241546241649%_))))
                          (_%$%E241532241739%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e241529241561%_)
                                 (let ((_%$%e241534241693%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e241529241561%_)))
                                   (let ((_%$%hd241535241696%_
                                          (##car _%$%e241534241693%_))
                                         (_%$%tl241536241698%_
                                          (##cdr _%$%e241534241693%_)))
                                     (if (eq? (##fast-call
                                               gx#stx-e
                                               _%$%hd241535241696%_)
                                              'spec:)
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl241536241698%_)
                                             (let ((_%$%e241537241701%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl241536241698%_)))
                                               (let ((_%$%hd241538241704%_
                                                      (##car _%$%e241537241701%_))
                                                     (_%$%tl241539241706%_
                                                      (##cdr _%$%e241537241701%_)))
                                                 (let ((_%phi241709%_
                                                        _%$%hd241538241704%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl241539241706%_)
                                                       (let ((_%$%e241540241711%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl241539241706%_)))
                                                         (let ((_%$%hd241541241714%_
                                                                (##car _%$%e241540241711%_))
                                                               (_%$%tl241542241716%_
                                                                (##cdr _%$%e241540241711%_)))
                                                           (let ((_%id241719%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd241541241714%_))
                     (if (##fast-call gx#stx-pair? _%$%tl241542241716%_)
                         (let ((_%$%e241543241721%_
                                (##fast-call
                                 gx#syntax-e
                                 _%$%tl241542241716%_)))
                           (let ((_%$%hd241544241724%_
                                  (##car _%$%e241543241721%_))
                                 (_%$%tl241545241726%_
                                  (##cdr _%$%e241543241721%_)))
                             (let ((_%name241729%_ _%$%hd241544241724%_))
                               (if (##fast-call
                                    gx#stx-null?
                                    _%$%tl241545241726%_)
                                   (if (and (##fast-call
                                             gx#stx-fixnum?
                                             _%phi241709%_)
                                            (##fast-call
                                             gx#identifier?
                                             _%id241719%_)
                                            (##fast-call
                                             gx#identifier?
                                             _%name241729%_))
                                       (let* ((_%phi241731%_
                                               (##fast-call
                                                gx#stx-e
                                                _%phi241709%_))
                                              (_%$e241733%_
                                               (##fast-call
                                                gx#core-resolve-identifier__1
                                                _%id241719%_
                                                _%phi241731%_)))
                                         (if _%$e241733%_
                                             (let ((_%bind241736%_
                                                    _%$e241733%_))
                                               (_%K241526%_
                                                _%rest241527%_
                                                (cons (_%make-export__245088245089%_
                                                       _%bind241736%_
                                                       _%phi241731%_
                                                       (gx#current-expander-context)
                                                       _%name241729%_)
                                                      _%r241528%_)))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Reference to unbound identifier"
                                              _%stx241361%_
                                              _%hd241525%_
                                              _%id241719%_)))
                                       (_%$%E241533241689%_))
                                   (_%$%E241533241689%_)))))
                         (_%$%E241533241689%_)))))
               (_%$%E241533241689%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E241533241689%_))
                                         (_%$%E241533241689%_))))
                                 (_%$%E241533241689%_))))
                          (_%$%E241531241751%_
                           (lambda ()
                             (let ((_%id241743%_ _%$%e241529241561%_))
                               (if (##fast-call gx#identifier? _%id241743%_)
                                   (let ((_%$e241745%_
                                          (##fast-call
                                           gx#core-resolve-identifier__1
                                           _%id241743%_
                                           (gx#current-export-expander-phi))))
                                     (if _%$e241745%_
                                         (let ((_%bind241748%_ _%$e241745%_))
                                           (_%K241526%_
                                            _%rest241527%_
                                            (cons (_%make-export__0__245090245093%_
                                                   _%bind241748%_)
                                                  _%r241528%_)))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Reference to unbound identifier"
                                          _%stx241361%_
                                          _%hd241525%_)))
                                   (_%$%E241532241739%_)))))
                          (_%$%E241530241815%_
                           (lambda ()
                             (if (eq? (##fast-call
                                       gx#stx-e
                                       _%$%e241529241561%_)
                                      '#t)
                                 (let* ((_%current-ctx241755%_
                                         (gx#current-expander-context))
                                        (_%current-phi241757%_
                                         (gx#current-export-expander-phi))
                                        (_%phi-ctx241759%_
                                         (##fast-call
                                          gx#core-context-shift
                                          _%current-ctx241755%_
                                          _%current-phi241757%_))
                                        (_%phi-bind241761%_
                                         (##fast-call
                                          gx#context-table->list
                                          (##unchecked-structure-ref
                                           _%phi-ctx241759%_
                                           '2
                                           '#f
                                           '#f))))
                                   (let _%lp241764%_ ((_%bind-rest241766%_
                                                       _%phi-bind241761%_)
                                                      (_%set241767%_ '()))
                                     (let* ((_%$%bind-rest241768241778%_
                                             _%bind-rest241766%_)
                                            (_%$%else241770241786%_
                                             (lambda ()
                                               (_%K241526%_
                                                _%rest241527%_
                                                (cons (##structure
                                                       gx#export-set::t
                                                       '#f
                                                       _%current-phi241757%_
                                                       _%set241767%_)
                                                      _%r241528%_))))
                                            (_%$%K241772241796%_
                                             (lambda (_%bind-rest241789%_
                                                      _%bind241790%_
                                                      _%key241791%_)
                                               (if (or (##structure-direct-instance-of?
                                                        _%bind241790%_
                                                        'gx#import-binding::t)
                                                       (##fast-call
                                                        gx#private-feature-binding?
                                                        _%bind241790%_))
                                                   (_%lp241764%_
                                                    _%bind-rest241789%_
                                                    _%set241767%_)
                                                   (_%lp241764%_
                                                    _%bind-rest241789%_
                                                    (cons (_%make-export__2__245092245095%_
                                                           _%bind241790%_
                                                           _%current-phi241757%_
                                                           _%current-ctx241755%_)
                                                          _%set241767%_))))))
                                       (if (pair? _%$%bind-rest241768241778%_)
                                           (let ((_%$%hd241773241799%_
                                                  (##car _%$%bind-rest241768241778%_))
                                                 (_%$%tl241774241801%_
                                                  (##cdr _%$%bind-rest241768241778%_)))
                                             (if (pair? _%$%hd241773241799%_)
                                                 (let ((_%$%hd241775241804%_
                                                        (##car _%$%hd241773241799%_))
                                                       (_%$%tl241776241806%_
                                                        (##cdr _%$%hd241773241799%_)))
                                                   (let* ((_%key241809%_
                                                           _%$%hd241775241804%_)
                                                          (_%bind241811%_
                                                           _%$%tl241776241806%_)
                                                          (_%bind-rest241813%_
                                                           _%$%tl241774241801%_))
                                                     (_%$%K241772241796%_
                                                      _%bind-rest241813%_
                                                      _%bind241811%_
                                                      _%key241809%_)))
                                                 (_%$%else241770241786%_)))
                                           (_%$%else241770241786%_)))))
                                 (_%$%E241531241751%_)))))
                     (_%$%E241530241815%_))))
                (_%export-imports241368%_
                 (lambda (_%src241400%_ _%r241401%_)
                   (letrec* ((_%current-ctx241403%_
                              (gx#current-expander-context))
                             (_%current-phi241406%_
                              (gx#current-export-expander-phi))
                             (_%import->export241407%_
                              (lambda (_%in241488%_)
                                (let* ((_%$%in241489241497%_ _%in241488%_)
                                       (_%$%E241491241500%_
                                        (lambda ()
                                          (error '"No clause matching"
                                                 _%$%in241489241497%_
                                                 '((module-import
                                                    out
                                                    key
                                                    phi)))
                                          '#!void))
                                       (_%$%K241492241507%_
                                        (lambda (_%phi241503%_
                                                 _%key241504%_
                                                 _%out241505%_)
                                          (##structure
                                           gx#module-export::t
                                           _%current-ctx241403%_
                                           _%key241504%_
                                           _%phi241503%_
                                           _%key241504%_
                                           '#t))))
                                  (if (##structure-direct-instance-of?
                                       _%$%in241489241497%_
                                       'gx#module-import::t)
                                      (let* ((_%$%e241493241510%_
                                              (##unchecked-structure-ref
                                               _%$%in241489241497%_
                                               '1
                                               '#f
                                               '#f))
                                             (_%out241513%_
                                              _%$%e241493241510%_)
                                             (_%$%e241494241515%_
                                              (##unchecked-structure-ref
                                               _%$%in241489241497%_
                                               '2
                                               '#f
                                               '#f))
                                             (_%key241518%_
                                              _%$%e241494241515%_)
                                             (_%$%e241495241520%_
                                              (##unchecked-structure-ref
                                               _%$%in241489241497%_
                                               '3
                                               '#f
                                               '#f))
                                             (_%phi241523%_
                                              _%$%e241495241520%_))
                                        (_%$%K241492241507%_
                                         _%phi241523%_
                                         _%key241518%_
                                         _%out241513%_))
                                      (_%$%E241491241500%_)))))
                             (_%fold-e241408%_
                              (lambda (_%in241410%_ _%r241411%_)
                                (let* ((_%$%in241412241426%_ _%in241410%_)
                                       (_%$%else241415241434%_
                                        (lambda () _%r241411%_)))
                                  (let ((_%$%K241421241470%_
                                         (lambda (_%phi241466%_
                                                  _%key241467%_
                                                  _%out241468%_)
                                           (if (and (fx= _%phi241466%_
                                                         _%current-phi241406%_)
                                                    (eq? _%src241400%_
                                                         (##unchecked-structure-ref
                                                          _%out241468%_
                                                          '1
                                                          '#f
                                                          '#f)))
                                               (cons (_%import->export241407%_
                                                      _%in241410%_)
                                                     _%r241411%_)
                                               _%r241411%_)))
                                        (_%$%K241417241445%_
                                         (lambda (_%imports241438%_
                                                  _%phi241439%_
                                                  _%ctx241440%_)
                                           (if (and (fx= _%phi241439%_
                                                         _%current-phi241406%_)
                                                    (eq? _%src241400%_
                                                         _%ctx241440%_))
                                               (##fast-call
                                                foldl__0
                                                (lambda (_%in241442%_
                                                         _%r241443%_)
                                                  (cons (_%import->export241407%_
                                                         _%in241442%_)
                                                        _%r241443%_))
                                                _%r241411%_
                                                _%imports241438%_)
                                               _%r241411%_))))
                                    (let ((_%$%try-match241414241463%_
                                           (lambda ()
                                             (if (##structure-direct-instance-of?
                                                  _%$%in241412241426%_
                                                  'gx#import-set::t)
                                                 (let* ((_%$%e241418241448%_
                                                         (##unchecked-structure-ref
                                                          _%$%in241412241426%_
                                                          '1
                                                          '#f
                                                          '#f))
                                                        (_%$%e241419241453%_
                                                         (##unchecked-structure-ref
                                                          _%$%in241412241426%_
                                                          '2
                                                          '#f
                                                          '#f))
                                                        (_%$%e241420241458%_
                                                         (##unchecked-structure-ref
                                                          _%$%in241412241426%_
                                                          '3
                                                          '#f
                                                          '#f)))
                                                   (let ((_%ctx241451%_
                                                          _%$%e241418241448%_)
                                                         (_%phi241456%_
                                                          _%$%e241419241453%_)
                                                         (_%imports241461%_
                                                          _%$%e241420241458%_))
                                                     (_%$%K241417241445%_
                                                      _%imports241461%_
                                                      _%phi241456%_
                                                      _%ctx241451%_)))
                                                 (_%$%else241415241434%_)))))
                                      (if (##structure-direct-instance-of?
                                           _%$%in241412241426%_
                                           'gx#module-import::t)
                                          (let* ((_%$%e241422241473%_
                                                  (##unchecked-structure-ref
                                                   _%$%in241412241426%_
                                                   '1
                                                   '#f
                                                   '#f))
                                                 (_%$%e241423241478%_
                                                  (##unchecked-structure-ref
                                                   _%$%in241412241426%_
                                                   '2
                                                   '#f
                                                   '#f))
                                                 (_%$%e241424241483%_
                                                  (##unchecked-structure-ref
                                                   _%$%in241412241426%_
                                                   '3
                                                   '#f
                                                   '#f)))
                                            (let ((_%out241476%_
                                                   _%$%e241422241473%_)
                                                  (_%key241481%_
                                                   _%$%e241423241478%_)
                                                  (_%phi241486%_
                                                   _%$%e241424241483%_))
                                              (_%$%K241421241470%_
                                               _%phi241486%_
                                               _%key241481%_
                                               _%out241476%_)))
                                          (_%$%try-match241414241463%_))))))))
                     (cons (##structure
                            gx#export-set::t
                            _%src241400%_
                            _%current-phi241406%_
                            (##fast-call
                             foldl__0
                             _%fold-e241408%_
                             '()
                             (##unchecked-structure-ref
                              _%current-ctx241403%_
                              '8
                              '#f
                              '#f)))
                           _%r241401%_))))
                (_%export!241369%_
                 (lambda (_%rbody241385%_)
                   (letrec* ((_%current-ctx241387%_
                              (gx#current-expander-context))
                             (_%fold-e241390%_
                              (lambda (_%out241394%_ _%r241395%_)
                                (if (##structure-direct-instance-of?
                                     _%out241394%_
                                     'gx#module-export::t)
                                    (cons _%out241394%_ _%r241395%_)
                                    (if (##structure-direct-instance-of?
                                         _%out241394%_
                                         'gx#export-set::t)
                                        (##fast-call
                                         foldl__0
                                         cons
                                         _%r241395%_
                                         (##unchecked-structure-ref
                                          _%out241394%_
                                          '3
                                          '#f
                                          '#f))
                                        _%r241395%_)))))
                     (let ((_%body241392%_ (reverse _%rbody241385%_)))
                       (##unchecked-structure-set!
                        _%current-ctx241387%_
                        (##fast-call
                         foldl__0
                         _%fold-e241390%_
                         (##unchecked-structure-ref
                          _%current-ctx241387%_
                          '9
                          '#f
                          '#f)
                         _%body241392%_)
                        '9
                        '#f
                        '#f)
                       _%body241392%_))))
                (_%expanded-export?241370%_
                 (lambda (_%e241380%_)
                   (let ((_%$e241382%_
                          (##structure-direct-instance-of?
                           _%e241380%_
                           'gx#module-export::t)))
                     (if _%$e241382%_
                         _%$e241382%_
                         (##structure-direct-instance-of?
                          _%e241380%_
                          'gx#export-set::t))))))
        (if (or (##structure-instance-of?
                 (gx#current-expander-context)
                 'gx#module-context::t)
                _%internal-expand?241362%_)
            (let ((_%rbody241376%_
                   (gx#core-expand-import/export
                    _%stx241361%_
                    _%expanded-export?241370%_
                    'apply-export-expander
                    gx#current-export-expander-phi
                    _%expand1241367%_)))
              (if _%internal-expand?241362%_
                  (reverse _%rbody241376%_)
                  (##fast-call
                   gx#core-quote-syntax__1
                   (##fast-call
                    gx#core-cons
                    '%#export
                    (_%export!241369%_ _%rbody241376%_))
                   (##fast-call gx#stx-source _%stx241361%_))))
            (if (##structure-instance-of?
                 (gx#current-expander-context)
                 'gx#top-context::t)
                (##fast-call
                 gx#core-quote-syntax__1
                 (##fast-call gx#core-cons '%#begin '())
                 (##fast-call gx#stx-source _%stx241361%_))
                (gx#raise-syntax-error
                 '#f
                 '"Illegal context"
                 _%stx241361%_))))))
  (define gx#core-expand-export%__0
    (lambda (_%stx241865%_)
      (let ((_%internal-expand?241867%_ '#f))
        (gx#core-expand-export%__% _%stx241865%_ _%internal-expand?241867%_))))
  (define gx#core-expand-export%
    (lambda (_g245173_ #!optional (_g245174_ '#!missing-argument))
      (cond ((##eq? _g245174_ '#!missing-argument)
             (gx#core-expand-export%__0 _g245173_))
            (else (gx#core-expand-export%__% _g245173_ _g245174_)))))
  (define gx#core-expand-export-source
    (lambda (_%hd241358%_)
      (gx#core-expand-export%__%
       (cons 'export-macro% (cons _%hd241358%_ '()))
       '#t)))
  (define gx#core-expand-provide%
    (lambda (_%stx241328%_)
      (let* ((_%$%e241329241336%_ _%stx241328%_)
             (_%$%E241331241340%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e241329241336%_)))
             (_%$%E241330241354%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e241329241336%_)
                    (let ((_%$%e241332241344%_
                           (##fast-call gx#syntax-e _%$%e241329241336%_)))
                      (let ((_%$%hd241333241347%_ (##car _%$%e241332241344%_))
                            (_%$%tl241334241349%_ (##cdr _%$%e241332241344%_)))
                        (let ((_%body241352%_ _%$%tl241334241349%_))
                          (if (##fast-call gx#identifier-list? _%body241352%_)
                              (begin
                                (##fast-call
                                 gx#stx-for-each1
                                 gx#core-bind-feature!
                                 _%body241352%_)
                                (##fast-call
                                 gx#core-quote-syntax__1
                                 (##fast-call
                                  gx#core-cons
                                  '%#provide
                                  (##fast-call
                                   gx#stx-map1
                                   gx#core-quote-syntax
                                   _%body241352%_))
                                 (##fast-call gx#stx-source _%stx241328%_)))
                              (_%$%E241331241340%_)))))
                    (_%$%E241331241340%_)))))
        (_%$%E241330241354%_))))
  (define gx#core-bind-feature!__%
    (lambda (_%id241294%_ _%private?241295%_ _%phi241296%_ _%ctx241297%_)
      (##fast-call
       gx#core-bind-syntax!__%
       _%id241294%_
       ((if _%private?241295%_
            gx#make-private-feature-expander
            gx#make-feature-expander)
        (##fast-call gx#stx-e _%id241294%_))
       _%private?241295%_
       _%phi241296%_
       _%ctx241297%_)))
  (define gx#core-bind-feature!__0
    (lambda (_%id241302%_)
      (let* ((_%private?241304%_ '#f)
             (_%phi241306%_ (gx#current-expander-phi))
             (_%ctx241308%_ (gx#current-expander-context)))
        (gx#core-bind-feature!__%
         _%id241302%_
         _%private?241304%_
         _%phi241306%_
         _%ctx241308%_))))
  (define gx#core-bind-feature!__1
    (lambda (_%id241310%_ _%private?241311%_)
      (let* ((_%phi241313%_ (gx#current-expander-phi))
             (_%ctx241315%_ (gx#current-expander-context)))
        (gx#core-bind-feature!__%
         _%id241310%_
         _%private?241311%_
         _%phi241313%_
         _%ctx241315%_))))
  (define gx#core-bind-feature!__2
    (lambda (_%id241317%_ _%private?241318%_ _%phi241319%_)
      (let ((_%ctx241321%_ (gx#current-expander-context)))
        (gx#core-bind-feature!__%
         _%id241317%_
         _%private?241318%_
         _%phi241319%_
         _%ctx241321%_))))
  (define gx#core-bind-feature!
    (lambda (_g245175_
             #!optional
             (_g245176_ '#!missing-argument)
             (_g245177_ '#!missing-argument)
             (_g245178_ '#!missing-argument))
      (cond ((##eq? _g245176_ '#!missing-argument)
             (gx#core-bind-feature!__0 _g245175_))
            ((##eq? _g245177_ '#!missing-argument)
             (gx#core-bind-feature!__1 _g245175_ _g245176_))
            ((##eq? _g245178_ '#!missing-argument)
             (gx#core-bind-feature!__2 _g245175_ _g245176_ _g245177_))
            (else
             (gx#core-bind-feature!__%
              _g245175_
              _g245176_
              _g245177_
              _g245178_))))))
