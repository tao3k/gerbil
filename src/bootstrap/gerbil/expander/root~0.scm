(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#*core-syntax-expanders*
    (list (list '%#begin
                'top:
                gx#core-expand-begin%
                gx#core-compile-top-begin%)
          (list '%#begin-syntax
                'top:
                gx#core-expand-begin-syntax%
                gx#core-compile-top-begin-syntax%)
          (list '%#begin-foreign
                'top:
                gx#core-expand-begin-foreign%
                gx#core-compile-top-begin-foreign%)
          (cons '%#begin-module
                (cons 'top: (cons gx#core-expand-begin-module% '(#f))))
          (list '%#extern
                'top:
                gx#core-expand-extern%
                gx#core-compile-top-extern%)
          (list '%#import
                'top:
                gx#core-expand-import%
                gx#core-compile-top-import%)
          (list '%#module
                'top:
                gx#core-expand-module%
                gx#core-compile-top-module%)
          (list '%#export
                'top:
                gx#core-expand-export%
                gx#core-compile-top-export%)
          (list '%#provide
                'module:
                gx#core-expand-provide%
                gx#core-compile-top-provide%)
          (list '%#declare
                'module:
                gx#core-expand-declare%
                gx#core-compile-top-declare%)
          (cons '%#cond-expand
                (cons 'special: (cons gx#core-expand-cond-expand% '(#f))))
          (cons '%#include
                (cons 'special: (cons gx#core-expand-include% '(#f))))
          (list '%#define-values
                'define:
                gx#core-expand-define-values%
                gx#core-compile-top-define-values%)
          (list '%#define-syntax
                'define:
                gx#core-expand-define-syntax%
                gx#core-compile-top-define-syntax%)
          (list '%#define-alias
                'define:
                gx#core-expand-define-alias%
                gx#core-compile-top-define-alias%)
          (list '%#define-runtime
                'define:
                gx#core-expand-define-runtime%
                gx#core-compile-top-define-runtime%)
          (list '%#begin-annotation
                'expr:
                gx#core-expand-begin-annotation%
                gx#core-compile-top-begin-annotation%)
          (list '%#lambda
                'expr:
                gx#core-expand-lambda%
                gx#core-compile-top-lambda%)
          (list '%#case-lambda
                'expr:
                gx#core-expand-case-lambda%
                gx#core-compile-top-case-lambda%)
          (list '%#let-values
                'expr:
                gx#core-expand-let-values%
                gx#core-compile-top-let-values%)
          (list '%#letrec-values
                'expr:
                gx#core-expand-letrec-values%
                gx#core-compile-top-letrec-values%)
          (list '%#letrec*-values
                'expr:
                gx#core-expand-letrec*-values%
                gx#core-compile-top-letrec*-values%)
          (cons '%#let-syntax
                (cons 'expr: (cons gx#core-expand-let-syntax% '(#f))))
          (cons '%#letrec-syntax
                (cons 'expr: (cons gx#core-expand-letrec-syntax% '(#f))))
          (list '%#quote
                'expr:
                gx#core-expand-quote%
                gx#core-compile-top-quote%)
          (list '%#quote-syntax
                'expr:
                gx#core-expand-quote-syntax%
                gx#core-compile-top-quote-syntax%)
          (list '%#call 'expr: gx#core-expand-call% gx#core-compile-top-call%)
          (list '%#if 'expr: gx#core-expand-if% gx#core-compile-top-if%)
          (list '%#ref 'expr: gx#core-expand-ref% gx#core-compile-top-ref%)
          (list '%#set! 'expr: gx#core-expand-setq% gx#core-compile-top-setq%)
          (cons '%#expression
                (cons 'expr: (cons gx#core-expand-expression% '(#f))))
          (cons '%#bind-runtime-properties!
                (cons 'special:
                      (cons gx#core-expand-bind-runtime-properties% '(#f))))))
  (define gx#*core-macro-expanders*
    (cons '(begin => %#begin)
          (cons '(begin-syntax => %#begin-syntax)
                (cons '(begin-foreign => %#begin-foreign)
                      (cons '(begin-annotation => %#begin-annotation)
                            (cons '(import => %#import)
                                  (cons '(module => %#module)
                                        (cons '(export => %#export)
                                              (cons '(provide => %#provide)
                                                    (cons '(declare
                                                             =>
                                                             %#declare)
                                                          (cons '(include =>
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  %#include)
                        (cons '(cond-expand => %#cond-expand)
                              (cons '(quote => %#quote)
                                    (cons '(quote-syntax => %#quote-syntax)
                                          (cons '(let-syntax => %#let-syntax)
                                                (cons '(letrec-syntax
                                                        =>
                                                        %#letrec-syntax)
                                                      (cons '(define-values =>
                                                               %#define-values)
                                                            (cons '(define-runtime
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            =>
                            %#define-runtime)
                          (cons '(define-syntax => %#define-syntax)
                                (cons '(define-alias => %#define-alias)
                                      (cons (list 'extern
                                                  gx#macro-expand-extern)
                                            (cons (list 'lambda%
                                                        gx#macro-expand-lambda%)
                                                  (cons (list 'case-lambda
                                                              gx#macro-expand-case-lambda)
                                                        (cons (list 'let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#macro-expand-let-values)
                      (cons (list 'letrec-values gx#macro-expand-letrec-values)
                            (cons (list 'letrec*-values
                                        gx#macro-expand-letrec*-values)
                                  (cons (list 'if gx#macro-expand-if)
                                        '((%%app => %#call)
                                          (%%ref => %#ref)
                                          (%%begin-module => %#begin-module)
                                          (_)
                                          (...)
                                          (else)
                                          (=>)
                                          (unquote)
                                          (unquote-splicing)
                                          (unsyntax)
                                          (unsyntax-splicing)))))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gx#root-context:::init!__%
    (lambda (_%self248515%_ _%bind?248516%_)
      (let ((_%self248526%_ _%self248515%_))
        (if (##fx< '2 (##structure-length _%self248526%_))
            (begin
              (##unchecked-structure-set! _%self248526%_ 'root '1 '#f '#f)
              (##unchecked-structure-set!
               _%self248526%_
               (##fast-call make-symbolic-table__% '#f '0)
               '2
               '#f
               '#f)
              '#!void)
            (error '"struct-instance-init!: too many arguments for struct"
                   _%self248526%_
                   '2
                   (##structure-length _%self248526%_)))
        (if _%bind?248516%_
            (begin
              (let ((__method248592
                     (##fast-call
                      method-ref
                      _%self248526%_
                      'bind-core-syntax-expanders!)))
                (if __method248592
                    (__method248592 _%self248526%_)
                    (begin
                      (error '"Missing method"
                             _%self248526%_
                             'bind-core-syntax-expanders!)
                      '#!void)))
              (let ((__method248593
                     (##fast-call
                      method-ref
                      _%self248526%_
                      'bind-core-macro-expanders!)))
                (if __method248593
                    (__method248593 _%self248526%_)
                    (begin
                      (error '"Missing method"
                             _%self248526%_
                             'bind-core-macro-expanders!)
                      '#!void)))
              (let ((__method248594
                     (##fast-call
                      method-ref
                      _%self248526%_
                      'bind-core-features!)))
                (if __method248594
                    (__method248594 _%self248526%_)
                    (begin
                      (error '"Missing method"
                             _%self248526%_
                             'bind-core-features!)
                      '#!void))))
            '#!void))))
  (define gx#root-context:::init!__0
    (lambda (_%self248542%_)
      (let ((_%bind?248544%_ '#t))
        (gx#root-context:::init!__% _%self248542%_ _%bind?248544%_))))
  (define gx#root-context:::init!
    (lambda (_g248598_ #!optional (_g248599_ '#!missing-argument))
      (cond ((##eq? _g248599_ '#!missing-argument)
             (gx#root-context:::init!__0 _g248598_))
            (else (gx#root-context:::init!__% _g248598_ _g248599_)))))
  (define gx#root-context:::init!::specialize
    (lambda (__klass248548 __method-table248549)
      (let ((__bind-core-macro-expanders!248550
             (##fast-call
              make-promise
              (lambda ()
                (let ((__method248553
                       (##fast-call
                        symbolic-table-ref
                        __method-table248549
                        'bind-core-macro-expanders!
                        '#f)))
                  (if __method248553
                      __method248553
                      (error '"Missing method"
                             'bind-core-macro-expanders!))))))
            (__bind-core-syntax-expanders!248551
             (##fast-call
              make-promise
              (lambda ()
                (let ((__method248554
                       (##fast-call
                        symbolic-table-ref
                        __method-table248549
                        'bind-core-syntax-expanders!
                        '#f)))
                  (if __method248554
                      __method248554
                      (error '"Missing method"
                             'bind-core-syntax-expanders!))))))
            (__bind-core-features!248552
             (##fast-call
              make-promise
              (lambda ()
                (let ((__method248555
                       (##fast-call
                        symbolic-table-ref
                        __method-table248549
                        'bind-core-features!
                        '#f)))
                  (if __method248555
                      __method248555
                      (error '"Missing method" 'bind-core-features!)))))))
        (let ((_%$%opt-lambda248513248539%_
               (lambda (_%self248515%_ _%bind?248516%_)
                 (let ((_%self248526%_ _%self248515%_))
                   (if (##fx< '2 (##structure-length _%self248526%_))
                       (begin
                         (##unchecked-structure-set!
                          _%self248526%_
                          'root
                          '1
                          '#f
                          '#f)
                         (##unchecked-structure-set!
                          _%self248526%_
                          (##fast-call make-symbolic-table__% '#f '0)
                          '2
                          '#f
                          '#f)
                         '#!void)
                       (error '"struct-instance-init!: too many arguments for struct"
                              _%self248526%_
                              '2
                              (##structure-length _%self248526%_)))
                   (if _%bind?248516%_
                       (begin
                         ((force __bind-core-syntax-expanders!248551)
                          _%self248526%_)
                         ((force __bind-core-macro-expanders!248550)
                          _%self248526%_)
                         ((force __bind-core-features!248552) _%self248526%_))
                       '#!void)))))
          (lambda (_g248600_ #!optional (_g248601_ '#!missing-argument))
            (cond ((##eq? _g248601_ '#!missing-argument)
                   ((lambda (_%self248542%_)
                      (let ((_%bind?248544%_ '#t))
                        (_%$%opt-lambda248513248539%_
                         _%self248542%_
                         _%bind?248544%_)))
                    _g248600_))
                  (else
                   ((lambda (_%self248546%_ _%bind?248547%_)
                      (_%$%opt-lambda248513248539%_
                       _%self248546%_
                       _%bind?248547%_))
                    _g248600_
                    _g248601_))))))))
  (##fast-call
   bind-specializer!
   gx#root-context:::init!
   gx#root-context:::init!::specialize)
  (##fast-call
   bind-method!__%
   gx#root-context::t
   ':init!
   gx#root-context:::init!
   '#f)
  (define gx#top-context:::init!__%
    (lambda (_%self248351%_ _%super248352%_)
      (let* ((_%self248362%_ _%self248351%_)
             (_%super248380%_
              (let ((_%$e248374%_ _%super248352%_))
                (if _%$e248374%_
                    _%$e248374%_
                    (let ((_%$e248377%_ (##fast-call gx#core-context-root__0)))
                      (if _%$e248377%_
                          _%$e248377%_
                          (let ((__obj248595
                                 (##structure gx#root-context::t '#f '#f)))
                            (gx#root-context:::init!__0 __obj248595)
                            __obj248595)))))))
        (if (##fx< '5 (##structure-length _%self248362%_))
            (begin
              (##unchecked-structure-set! _%self248362%_ 'top '1 '#f '#f)
              (##unchecked-structure-set!
               _%self248362%_
               (##fast-call make-symbolic-table__% '#f '0)
               '2
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self248362%_
               _%super248380%_
               '3
               '#f
               '#f)
              (##unchecked-structure-set! _%self248362%_ '#f '4 '#f '#f)
              (##unchecked-structure-set! _%self248362%_ '#f '5 '#f '#f)
              '#!void)
            (error '"struct-instance-init!: too many arguments for struct"
                   _%self248362%_
                   '5
                   (##structure-length _%self248362%_))))))
  (define gx#top-context:::init!__0
    (lambda (_%self248385%_)
      (let ((_%super248387%_ '#f))
        (gx#top-context:::init!__% _%self248385%_ _%super248387%_))))
  (define gx#top-context:::init!
    (lambda (_g248602_ #!optional (_g248603_ '#!missing-argument))
      (cond ((##eq? _g248603_ '#!missing-argument)
             (gx#top-context:::init!__0 _g248602_))
            (else (gx#top-context:::init!__% _g248602_ _g248603_)))))
  (##fast-call
   bind-method!__%
   gx#top-context::t
   ':init!
   gx#top-context:::init!
   '#f)
  (define gx#expander-context::bind-core-syntax-expanders!__%
    (lambda (_%self248063%_ _%bindings248064%_)
      (let ((_%self248074%_ _%self248063%_))
        (for-each
         (lambda (_%bind248086%_)
           (let* ((_%$%bind248087248094%_ _%bind248086%_)
                  (_%$%E248089248097%_
                   (lambda ()
                     (error '"No clause matching"
                            _%$%bind248087248094%_
                            '([id . rest]))
                     '#!void))
                  (_%$%K248090248206%_
                   (lambda (_%rest248100%_ _%id248101%_)
                     (##fast-call
                      gx#core-context-put!
                      _%self248074%_
                      _%id248101%_
                      (let ((__obj248596
                             (##structure
                              gx#syntax-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (##fast-call
                         gx#syntax-binding:::init!
                         __obj248596
                         _%id248101%_
                         _%id248101%_
                         '#f
                         (let* ((_%$%rest248102248113%_ _%rest248100%_)
                                (_%$%E248104248117%_
                                 (lambda ()
                                   (error '"No clause matching"
                                          _%$%rest248102248113%_
                                          '([key expander compiler]))
                                   '#!void))
                                (_%$%K248105248182%_
                                 (lambda (_%compiler248120%_
                                          _%expander248121%_
                                          _%key248122%_)
                                   ((let* ((_%$%key248123248136%_
                                            _%key248122%_)
                                           (_%$%E248129248140%_
                                            (lambda ()
                                              (error '"No clause matching"
                                                     _%$%key248123248136%_
                                                     '(top:)
                                                     '(module:)
                                                     '(define:)
                                                     '(special:)
                                                     '(expr:))
                                              '#!void)))
                                      (let ((_%$%K248134248176%_
                                             (lambda ()
                                               gx#make-top-special-form))
                                            (_%$%K248133248169%_
                                             (lambda ()
                                               gx#make-module-special-form))
                                            (_%$%K248132248161%_
                                             (lambda ()
                                               gx#make-definition-form))
                                            (_%$%K248131248153%_
                                             (lambda () gx#make-special-form))
                                            (_%$%K248130248145%_
                                             (lambda ()
                                               gx#make-expression-form)))
                                        (let* ((_%$%try-match248128248148%_
                                                (lambda ()
                                                  (if (##eq? _%$%key248123248136%_
                                                             'expr:)
                                                      (_%$%K248130248145%_)
                                                      (_%$%E248129248140%_))))
                                               (_%$%try-match248127248156%_
                                                (lambda ()
                                                  (if (##eq? _%$%key248123248136%_
                                                             'special:)
                                                      (_%$%K248131248153%_)
                                                      (_%$%try-match248128248148%_))))
                                               (_%$%try-match248126248164%_
                                                (lambda ()
                                                  (if (##eq? _%$%key248123248136%_
                                                             'define:)
                                                      (_%$%K248132248161%_)
                                                      (_%$%try-match248127248156%_))))
                                               (_%$%try-match248125248172%_
                                                (lambda ()
                                                  (if (##eq? _%$%key248123248136%_
                                                             'module:)
                                                      (_%$%K248133248169%_)
                                                      (_%$%try-match248126248164%_)))))
                                          (if (##eq? _%$%key248123248136%_
                                                     'top:)
                                              (_%$%K248134248176%_)
                                              (_%$%try-match248125248172%_)))))
                                    _%expander248121%_
                                    _%id248101%_
                                    (let ((_%$e248179%_ _%compiler248120%_))
                                      (if _%$e248179%_
                                          _%$e248179%_
                                          gx#core-compile-top-error))))))
                           (if (pair? _%$%rest248102248113%_)
                               (let ((_%$%hd248106248185%_
                                      (##car _%$%rest248102248113%_))
                                     (_%$%tl248107248187%_
                                      (##cdr _%$%rest248102248113%_)))
                                 (let ((_%key248190%_ _%$%hd248106248185%_))
                                   (if (pair? _%$%tl248107248187%_)
                                       (let ((_%$%hd248108248192%_
                                              (##car _%$%tl248107248187%_))
                                             (_%$%tl248109248194%_
                                              (##cdr _%$%tl248107248187%_)))
                                         (let ((_%expander248197%_
                                                _%$%hd248108248192%_))
                                           (if (pair? _%$%tl248109248194%_)
                                               (let ((_%$%hd248110248199%_
                                                      (##car _%$%tl248109248194%_))
                                                     (_%$%tl248111248201%_
                                                      (##cdr _%$%tl248109248194%_)))
                                                 (let ((_%compiler248204%_
                                                        _%$%hd248110248199%_))
                                                   (if (null? _%$%tl248111248201%_)
                                                       (_%$%K248105248182%_
                                                        _%compiler248204%_
                                                        _%expander248197%_
                                                        _%key248190%_)
                                                       (_%$%E248104248117%_))))
                                               (_%$%E248104248117%_))))
                                       (_%$%E248104248117%_))))
                               (_%$%E248104248117%_))))
                        __obj248596)))))
             (if (pair? _%$%bind248087248094%_)
                 (let ((_%$%hd248091248209%_ (##car _%$%bind248087248094%_))
                       (_%$%tl248092248211%_ (##cdr _%$%bind248087248094%_)))
                   (let* ((_%id248214%_ _%$%hd248091248209%_)
                          (_%rest248216%_ _%$%tl248092248211%_))
                     (_%$%K248090248206%_ _%rest248216%_ _%id248214%_)))
                 (_%$%E248089248097%_))))
         _%bindings248064%_))))
  (define gx#expander-context::bind-core-syntax-expanders!__0
    (lambda (_%self248221%_)
      (let ((_%bindings248223%_ gx#*core-syntax-expanders*))
        (gx#expander-context::bind-core-syntax-expanders!__%
         _%self248221%_
         _%bindings248223%_))))
  (define gx#expander-context::bind-core-syntax-expanders!
    (lambda (_g248604_ #!optional (_g248605_ '#!missing-argument))
      (cond ((##eq? _g248605_ '#!missing-argument)
             (gx#expander-context::bind-core-syntax-expanders!__0 _g248604_))
            (else
             (gx#expander-context::bind-core-syntax-expanders!__%
              _g248604_
              _g248605_)))))
  (##fast-call
   bind-method!__%
   gx#expander-context::t
   'bind-core-syntax-expanders!
   gx#expander-context::bind-core-syntax-expanders!
   '#f)
  (define gx#expander-context::bind-core-macro-expanders!__%
    (lambda (_%self247816%_ _%bindings247817%_)
      (let ((_%self247827%_ _%self247816%_))
        (for-each
         (lambda (_%bind247839%_)
           (let* ((_%$%bind247840247847%_ _%bind247839%_)
                  (_%$%E247842247850%_
                   (lambda ()
                     (error '"No clause matching"
                            _%$%bind247840247847%_
                            '([id . rest]))
                     '#!void))
                  (_%$%K247843247918%_
                   (lambda (_%rest247853%_ _%id247854%_)
                     (##fast-call
                      gx#core-context-put!
                      _%self247827%_
                      _%id247854%_
                      (let ((__obj248597
                             (##structure
                              gx#syntax-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (##fast-call
                         gx#syntax-binding:::init!
                         __obj248597
                         _%id247854%_
                         _%id247854%_
                         '#f
                         (let* ((_%$%rest247855247870%_ _%rest247853%_)
                                (_%$%E247859247874%_
                                 (lambda ()
                                   (error '"No clause matching"
                                          _%$%rest247855247870%_
                                          '(['=> core-id])
                                          '([proc])
                                          '([]))
                                   '#!void)))
                           (let ((_%$%K247864247903%_
                                  (lambda (_%core-id247901%_)
                                    (##structure
                                     gx#rename-macro-expander::t
                                     _%core-id247901%_)))
                                 (_%$%K247861247888%_
                                  (lambda (_%proc247886%_)
                                    (##structure
                                     gx#macro-expander::t
                                     _%proc247886%_)))
                                 (_%$%K247860247879%_
                                  (lambda ()
                                    (##structure
                                     gx#reserved-expander::t
                                     _%id247854%_))))
                             (let ((_%$%try-match247858247882%_
                                    (lambda ()
                                      (if (null? _%$%rest247855247870%_)
                                          (_%$%K247860247879%_)
                                          (_%$%E247859247874%_)))))
                               (if (pair? _%$%rest247855247870%_)
                                   (let ((_%$%tl247866247908%_
                                          (##cdr _%$%rest247855247870%_))
                                         (_%$%hd247865247906%_
                                          (##car _%$%rest247855247870%_)))
                                     (if (##eq? _%$%hd247865247906%_ '=>)
                                         (if (pair? _%$%tl247866247908%_)
                                             (let ((_%$%tl247868247913%_
                                                    (##cdr _%$%tl247866247908%_))
                                                   (_%$%hd247867247911%_
                                                    (##car _%$%tl247866247908%_)))
                                               (if (null? _%$%tl247868247913%_)
                                                   (let ((_%core-id247916%_
                                                          _%$%hd247867247911%_))
                                                     (##structure
                                                      gx#rename-macro-expander::t
                                                      _%core-id247916%_))
                                                   (_%$%E247859247874%_)))
                                             (if (null? _%$%tl247866247908%_)
                                                 (let ((_%proc247896%_
                                                        _%$%hd247865247906%_))
                                                   (##structure
                                                    gx#macro-expander::t
                                                    _%proc247896%_))
                                                 (_%$%E247859247874%_)))
                                         (if (null? _%$%tl247866247908%_)
                                             (let ((_%proc247896%_
                                                    _%$%hd247865247906%_))
                                               (##structure
                                                gx#macro-expander::t
                                                _%proc247896%_))
                                             (_%$%E247859247874%_))))
                                   (_%$%try-match247858247882%_))))))
                        __obj248597)))))
             (if (pair? _%$%bind247840247847%_)
                 (let ((_%$%hd247844247921%_ (##car _%$%bind247840247847%_))
                       (_%$%tl247845247923%_ (##cdr _%$%bind247840247847%_)))
                   (let* ((_%id247926%_ _%$%hd247844247921%_)
                          (_%rest247928%_ _%$%tl247845247923%_))
                     (_%$%K247843247918%_ _%rest247928%_ _%id247926%_)))
                 (_%$%E247842247850%_))))
         _%bindings247817%_))))
  (define gx#expander-context::bind-core-macro-expanders!__0
    (lambda (_%self247933%_)
      (let ((_%bindings247935%_ gx#*core-macro-expanders*))
        (gx#expander-context::bind-core-macro-expanders!__%
         _%self247933%_
         _%bindings247935%_))))
  (define gx#expander-context::bind-core-macro-expanders!
    (lambda (_g248606_ #!optional (_g248607_ '#!missing-argument))
      (cond ((##eq? _g248607_ '#!missing-argument)
             (gx#expander-context::bind-core-macro-expanders!__0 _g248606_))
            (else
             (gx#expander-context::bind-core-macro-expanders!__%
              _g248606_
              _g248607_)))))
  (##fast-call
   bind-method!__%
   gx#expander-context::t
   'bind-core-macro-expanders!
   gx#expander-context::bind-core-macro-expanders!
   '#f)
  (define gx#expander-context::bind-core-features!
    (lambda (_%self247538%_)
      (let ((_%self247548%_ _%self247538%_))
        (letrec ((_%linux-variant?247561%_
                  (lambda (_%sys-type247661%_)
                    (let* ((_%$%g247662247670%_
                            (##fast-call
                             __string-split
                             (symbol->string _%sys-type247661%_)
                             '#\-))
                           (_%$%else247664247678%_ (lambda () '#f))
                           (_%$%K247666247683%_
                            (lambda (_%rest247681%_)
                              (not (null? _%rest247681%_)))))
                      (if (pair? _%$%g247662247670%_)
                          (let ((_%$%hd247667247686%_
                                 (##car _%$%g247662247670%_))
                                (_%$%tl247668247688%_
                                 (##cdr _%$%g247662247670%_)))
                            (if (equal? _%$%hd247667247686%_ '"linux")
                                (let ((_%rest247691%_ _%$%tl247668247688%_))
                                  (_%$%K247666247683%_ _%rest247691%_))
                                (_%$%else247664247678%_)))
                          (_%$%else247664247678%_)))))
                 (_%bsd-variant247562%_
                  (lambda (_%sys-type247620%_)
                    (let ((_%sys-type-str247622%_
                           (symbol->string _%sys-type247620%_)))
                      (let _%lp247624%_ ((_%rest247626%_
                                          '("openbsd"
                                            "netbsd"
                                            "freebsd"
                                            "darwin")))
                        (let* ((_%$%rest247627247635%_ _%rest247626%_)
                               (_%$%else247629247643%_ (lambda () '#f))
                               (_%$%K247631247649%_
                                (lambda (_%rest247646%_ _%sys247647%_)
                                  (if (string-prefix?
                                       _%sys247647%_
                                       _%sys-type-str247622%_)
                                      _%sys247647%_
                                      (_%lp247624%_ _%rest247646%_)))))
                          (if (pair? _%$%rest247627247635%_)
                              (let ((_%$%hd247632247652%_
                                     (##car _%$%rest247627247635%_))
                                    (_%$%tl247633247654%_
                                     (##cdr _%$%rest247627247635%_)))
                                (let* ((_%sys247657%_ _%$%hd247632247652%_)
                                       (_%rest247659%_ _%$%tl247633247654%_))
                                  (_%$%K247631247649%_
                                   _%rest247659%_
                                   _%sys247657%_)))
                              (_%$%else247629247643%_))))))))
          (##fast-call gx#core-bind-feature!__% 'gerbil '#f '0 _%self247548%_)
          (##fast-call
           gx#core-bind-feature!__%
           (##fast-call gerbil-system)
           '#f
           '0
           _%self247548%_)
          (let* ((_%$%g247563247575%_ (system-type))
                 (_%$%else247565247583%_ (lambda () '#!void))
                 (_%$%K247567247596%_
                  (lambda (_%sys-type247586%_
                           _%sys-vendor247587%_
                           _%sys-cpu247588%_)
                    (##fast-call
                     gx#core-bind-feature!__%
                     _%sys-cpu247588%_
                     '#f
                     '0
                     _%self247548%_)
                    (##fast-call
                     gx#core-bind-feature!__%
                     _%sys-type247586%_
                     '#f
                     '0
                     _%self247548%_)
                    (if (_%linux-variant?247561%_ _%sys-type247586%_)
                        (##fast-call
                         gx#core-bind-feature!__%
                         (##string->symbol '"linux")
                         '#f
                         '0
                         _%self247548%_)
                        (let ((_%$e247591%_
                               (_%bsd-variant247562%_ _%sys-type247586%_)))
                          (if _%$e247591%_
                              (let ((_%sys-prefix247594%_ _%$e247591%_))
                                (##fast-call
                                 gx#core-bind-feature!__%
                                 (##string->symbol '"bsd")
                                 '#f
                                 '0
                                 _%self247548%_)
                                (##fast-call
                                 gx#core-bind-feature!__%
                                 (string->symbol _%sys-prefix247594%_)
                                 '#f
                                 '0
                                 _%self247548%_))
                              '#!void))))))
            (if (pair? _%$%g247563247575%_)
                (let ((_%$%hd247568247599%_ (##car _%$%g247563247575%_))
                      (_%$%tl247569247601%_ (##cdr _%$%g247563247575%_)))
                  (let ((_%sys-cpu247604%_ _%$%hd247568247599%_))
                    (if (pair? _%$%tl247569247601%_)
                        (let ((_%$%hd247570247606%_
                               (##car _%$%tl247569247601%_))
                              (_%$%tl247571247608%_
                               (##cdr _%$%tl247569247601%_)))
                          (let ((_%sys-vendor247611%_ _%$%hd247570247606%_))
                            (if (pair? _%$%tl247571247608%_)
                                (let ((_%$%hd247572247613%_
                                       (##car _%$%tl247571247608%_))
                                      (_%$%tl247573247615%_
                                       (##cdr _%$%tl247571247608%_)))
                                  (let ((_%sys-type247618%_
                                         _%$%hd247572247613%_))
                                    (if (null? _%$%tl247573247615%_)
                                        (_%$%K247567247596%_
                                         _%sys-type247618%_
                                         _%sys-vendor247611%_
                                         _%sys-cpu247604%_)
                                        '#!void)))
                                '#!void)))
                        '#!void)))
                '#!void))
          (if (##fast-call gerbil-runtime-smp?)
              (##fast-call
               gx#core-bind-feature!__%
               'gerbil-smp
               '#f
               '0
               _%self247548%_)
              '#!void)))))
  (##fast-call
   bind-method!__%
   gx#expander-context::t
   'bind-core-features!
   gx#expander-context::bind-core-features!
   '#f))
