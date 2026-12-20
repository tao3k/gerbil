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
    (lambda (_%self247732%_ _%bind?247733%_)
      (let ((_%self247743%_ _%self247732%_))
        (if (##fx< '2 (##structure-length _%self247743%_))
            (begin
              (##unchecked-structure-set! _%self247743%_ 'root '1 '#f '#f)
              (##unchecked-structure-set!
               _%self247743%_
               (##fast-call make-symbolic-table__% '#f '0)
               '2
               '#f
               '#f)
              '#!void)
            (error '"struct-instance-init!: too many arguments for struct"
                   _%self247743%_
                   '2
                   (##structure-length _%self247743%_)))
        (if _%bind?247733%_
            (begin
              (let ((__method247809
                     (##fast-call
                      method-ref
                      _%self247743%_
                      'bind-core-syntax-expanders!)))
                (if __method247809
                    (__method247809 _%self247743%_)
                    (begin
                      (error '"Missing method"
                             _%self247743%_
                             'bind-core-syntax-expanders!)
                      '#!void)))
              (let ((__method247810
                     (##fast-call
                      method-ref
                      _%self247743%_
                      'bind-core-macro-expanders!)))
                (if __method247810
                    (__method247810 _%self247743%_)
                    (begin
                      (error '"Missing method"
                             _%self247743%_
                             'bind-core-macro-expanders!)
                      '#!void)))
              (let ((__method247811
                     (##fast-call
                      method-ref
                      _%self247743%_
                      'bind-core-features!)))
                (if __method247811
                    (__method247811 _%self247743%_)
                    (begin
                      (error '"Missing method"
                             _%self247743%_
                             'bind-core-features!)
                      '#!void))))
            '#!void))))
  (define gx#root-context:::init!__0
    (lambda (_%self247759%_)
      (let ((_%bind?247761%_ '#t))
        (gx#root-context:::init!__% _%self247759%_ _%bind?247761%_))))
  (define gx#root-context:::init!
    (lambda (_g247815_ #!optional (_g247816_ '#!missing-argument))
      (cond ((##eq? _g247816_ '#!missing-argument)
             (gx#root-context:::init!__0 _g247815_))
            (else (gx#root-context:::init!__% _g247815_ _g247816_)))))
  (define gx#root-context:::init!::specialize
    (lambda (__klass247765 __method-table247766)
      (let ((__bind-core-macro-expanders!247767
             (##fast-call
              make-promise
              (lambda ()
                (let ((__method247770
                       (##fast-call
                        symbolic-table-ref
                        __method-table247766
                        'bind-core-macro-expanders!
                        '#f)))
                  (if __method247770
                      __method247770
                      (error '"Missing method"
                             'bind-core-macro-expanders!))))))
            (__bind-core-syntax-expanders!247768
             (##fast-call
              make-promise
              (lambda ()
                (let ((__method247771
                       (##fast-call
                        symbolic-table-ref
                        __method-table247766
                        'bind-core-syntax-expanders!
                        '#f)))
                  (if __method247771
                      __method247771
                      (error '"Missing method"
                             'bind-core-syntax-expanders!))))))
            (__bind-core-features!247769
             (##fast-call
              make-promise
              (lambda ()
                (let ((__method247772
                       (##fast-call
                        symbolic-table-ref
                        __method-table247766
                        'bind-core-features!
                        '#f)))
                  (if __method247772
                      __method247772
                      (error '"Missing method" 'bind-core-features!)))))))
        (let ((_%$%opt-lambda247730247756%_
               (lambda (_%self247732%_ _%bind?247733%_)
                 (let ((_%self247743%_ _%self247732%_))
                   (if (##fx< '2 (##structure-length _%self247743%_))
                       (begin
                         (##unchecked-structure-set!
                          _%self247743%_
                          'root
                          '1
                          '#f
                          '#f)
                         (##unchecked-structure-set!
                          _%self247743%_
                          (##fast-call make-symbolic-table__% '#f '0)
                          '2
                          '#f
                          '#f)
                         '#!void)
                       (error '"struct-instance-init!: too many arguments for struct"
                              _%self247743%_
                              '2
                              (##structure-length _%self247743%_)))
                   (if _%bind?247733%_
                       (begin
                         ((force __bind-core-syntax-expanders!247768)
                          _%self247743%_)
                         ((force __bind-core-macro-expanders!247767)
                          _%self247743%_)
                         ((force __bind-core-features!247769) _%self247743%_))
                       '#!void)))))
          (lambda (_g247817_ #!optional (_g247818_ '#!missing-argument))
            (cond ((##eq? _g247818_ '#!missing-argument)
                   ((lambda (_%self247759%_)
                      (let ((_%bind?247761%_ '#t))
                        (_%$%opt-lambda247730247756%_
                         _%self247759%_
                         _%bind?247761%_)))
                    _g247817_))
                  (else
                   ((lambda (_%self247763%_ _%bind?247764%_)
                      (_%$%opt-lambda247730247756%_
                       _%self247763%_
                       _%bind?247764%_))
                    _g247817_
                    _g247818_))))))))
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
    (lambda (_%self247568%_ _%super247569%_)
      (let* ((_%self247579%_ _%self247568%_)
             (_%super247597%_
              (let ((_%$e247591%_ _%super247569%_))
                (if _%$e247591%_
                    _%$e247591%_
                    (let ((_%$e247594%_ (##fast-call gx#core-context-root__0)))
                      (if _%$e247594%_
                          _%$e247594%_
                          (let ((__obj247812
                                 (##structure gx#root-context::t '#f '#f)))
                            (gx#root-context:::init!__0 __obj247812)
                            __obj247812)))))))
        (if (##fx< '5 (##structure-length _%self247579%_))
            (begin
              (##unchecked-structure-set! _%self247579%_ 'top '1 '#f '#f)
              (##unchecked-structure-set!
               _%self247579%_
               (##fast-call make-symbolic-table__% '#f '0)
               '2
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self247579%_
               _%super247597%_
               '3
               '#f
               '#f)
              (##unchecked-structure-set! _%self247579%_ '#f '4 '#f '#f)
              (##unchecked-structure-set! _%self247579%_ '#f '5 '#f '#f)
              '#!void)
            (error '"struct-instance-init!: too many arguments for struct"
                   _%self247579%_
                   '5
                   (##structure-length _%self247579%_))))))
  (define gx#top-context:::init!__0
    (lambda (_%self247602%_)
      (let ((_%super247604%_ '#f))
        (gx#top-context:::init!__% _%self247602%_ _%super247604%_))))
  (define gx#top-context:::init!
    (lambda (_g247819_ #!optional (_g247820_ '#!missing-argument))
      (cond ((##eq? _g247820_ '#!missing-argument)
             (gx#top-context:::init!__0 _g247819_))
            (else (gx#top-context:::init!__% _g247819_ _g247820_)))))
  (##fast-call
   bind-method!__%
   gx#top-context::t
   ':init!
   gx#top-context:::init!
   '#f)
  (define gx#expander-context::bind-core-syntax-expanders!__%
    (lambda (_%self247280%_ _%bindings247281%_)
      (let ((_%self247291%_ _%self247280%_))
        (for-each
         (lambda (_%bind247303%_)
           (let* ((_%$%bind247304247311%_ _%bind247303%_)
                  (_%$%E247306247314%_
                   (lambda ()
                     (error '"No clause matching"
                            _%$%bind247304247311%_
                            '([id . rest]))
                     '#!void))
                  (_%$%K247307247423%_
                   (lambda (_%rest247317%_ _%id247318%_)
                     (##fast-call
                      gx#core-context-put!
                      _%self247291%_
                      _%id247318%_
                      (let ((__obj247813
                             (##structure
                              gx#syntax-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (##fast-call
                         gx#syntax-binding:::init!
                         __obj247813
                         _%id247318%_
                         _%id247318%_
                         '#f
                         (let* ((_%$%rest247319247330%_ _%rest247317%_)
                                (_%$%E247321247334%_
                                 (lambda ()
                                   (error '"No clause matching"
                                          _%$%rest247319247330%_
                                          '([key expander compiler]))
                                   '#!void))
                                (_%$%K247322247399%_
                                 (lambda (_%compiler247337%_
                                          _%expander247338%_
                                          _%key247339%_)
                                   ((let* ((_%$%key247340247353%_
                                            _%key247339%_)
                                           (_%$%E247346247357%_
                                            (lambda ()
                                              (error '"No clause matching"
                                                     _%$%key247340247353%_
                                                     '(top:)
                                                     '(module:)
                                                     '(define:)
                                                     '(special:)
                                                     '(expr:))
                                              '#!void)))
                                      (let ((_%$%K247351247393%_
                                             (lambda ()
                                               gx#make-top-special-form))
                                            (_%$%K247350247386%_
                                             (lambda ()
                                               gx#make-module-special-form))
                                            (_%$%K247349247378%_
                                             (lambda ()
                                               gx#make-definition-form))
                                            (_%$%K247348247370%_
                                             (lambda () gx#make-special-form))
                                            (_%$%K247347247362%_
                                             (lambda ()
                                               gx#make-expression-form)))
                                        (let* ((_%$%try-match247345247365%_
                                                (lambda ()
                                                  (if (##eq? _%$%key247340247353%_
                                                             'expr:)
                                                      (_%$%K247347247362%_)
                                                      (_%$%E247346247357%_))))
                                               (_%$%try-match247344247373%_
                                                (lambda ()
                                                  (if (##eq? _%$%key247340247353%_
                                                             'special:)
                                                      (_%$%K247348247370%_)
                                                      (_%$%try-match247345247365%_))))
                                               (_%$%try-match247343247381%_
                                                (lambda ()
                                                  (if (##eq? _%$%key247340247353%_
                                                             'define:)
                                                      (_%$%K247349247378%_)
                                                      (_%$%try-match247344247373%_))))
                                               (_%$%try-match247342247389%_
                                                (lambda ()
                                                  (if (##eq? _%$%key247340247353%_
                                                             'module:)
                                                      (_%$%K247350247386%_)
                                                      (_%$%try-match247343247381%_)))))
                                          (if (##eq? _%$%key247340247353%_
                                                     'top:)
                                              (_%$%K247351247393%_)
                                              (_%$%try-match247342247389%_)))))
                                    _%expander247338%_
                                    _%id247318%_
                                    (let ((_%$e247396%_ _%compiler247337%_))
                                      (if _%$e247396%_
                                          _%$e247396%_
                                          gx#core-compile-top-error))))))
                           (if (pair? _%$%rest247319247330%_)
                               (let ((_%$%hd247323247402%_
                                      (##car _%$%rest247319247330%_))
                                     (_%$%tl247324247404%_
                                      (##cdr _%$%rest247319247330%_)))
                                 (let ((_%key247407%_ _%$%hd247323247402%_))
                                   (if (pair? _%$%tl247324247404%_)
                                       (let ((_%$%hd247325247409%_
                                              (##car _%$%tl247324247404%_))
                                             (_%$%tl247326247411%_
                                              (##cdr _%$%tl247324247404%_)))
                                         (let ((_%expander247414%_
                                                _%$%hd247325247409%_))
                                           (if (pair? _%$%tl247326247411%_)
                                               (let ((_%$%hd247327247416%_
                                                      (##car _%$%tl247326247411%_))
                                                     (_%$%tl247328247418%_
                                                      (##cdr _%$%tl247326247411%_)))
                                                 (let ((_%compiler247421%_
                                                        _%$%hd247327247416%_))
                                                   (if (null? _%$%tl247328247418%_)
                                                       (_%$%K247322247399%_
                                                        _%compiler247421%_
                                                        _%expander247414%_
                                                        _%key247407%_)
                                                       (_%$%E247321247334%_))))
                                               (_%$%E247321247334%_))))
                                       (_%$%E247321247334%_))))
                               (_%$%E247321247334%_))))
                        __obj247813)))))
             (if (pair? _%$%bind247304247311%_)
                 (let ((_%$%hd247308247426%_ (##car _%$%bind247304247311%_))
                       (_%$%tl247309247428%_ (##cdr _%$%bind247304247311%_)))
                   (let* ((_%id247431%_ _%$%hd247308247426%_)
                          (_%rest247433%_ _%$%tl247309247428%_))
                     (_%$%K247307247423%_ _%rest247433%_ _%id247431%_)))
                 (_%$%E247306247314%_))))
         _%bindings247281%_))))
  (define gx#expander-context::bind-core-syntax-expanders!__0
    (lambda (_%self247438%_)
      (let ((_%bindings247440%_ gx#*core-syntax-expanders*))
        (gx#expander-context::bind-core-syntax-expanders!__%
         _%self247438%_
         _%bindings247440%_))))
  (define gx#expander-context::bind-core-syntax-expanders!
    (lambda (_g247821_ #!optional (_g247822_ '#!missing-argument))
      (cond ((##eq? _g247822_ '#!missing-argument)
             (gx#expander-context::bind-core-syntax-expanders!__0 _g247821_))
            (else
             (gx#expander-context::bind-core-syntax-expanders!__%
              _g247821_
              _g247822_)))))
  (##fast-call
   bind-method!__%
   gx#expander-context::t
   'bind-core-syntax-expanders!
   gx#expander-context::bind-core-syntax-expanders!
   '#f)
  (define gx#expander-context::bind-core-macro-expanders!__%
    (lambda (_%self247033%_ _%bindings247034%_)
      (let ((_%self247044%_ _%self247033%_))
        (for-each
         (lambda (_%bind247056%_)
           (let* ((_%$%bind247057247064%_ _%bind247056%_)
                  (_%$%E247059247067%_
                   (lambda ()
                     (error '"No clause matching"
                            _%$%bind247057247064%_
                            '([id . rest]))
                     '#!void))
                  (_%$%K247060247135%_
                   (lambda (_%rest247070%_ _%id247071%_)
                     (##fast-call
                      gx#core-context-put!
                      _%self247044%_
                      _%id247071%_
                      (let ((__obj247814
                             (##structure
                              gx#syntax-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (##fast-call
                         gx#syntax-binding:::init!
                         __obj247814
                         _%id247071%_
                         _%id247071%_
                         '#f
                         (let* ((_%$%rest247072247087%_ _%rest247070%_)
                                (_%$%E247076247091%_
                                 (lambda ()
                                   (error '"No clause matching"
                                          _%$%rest247072247087%_
                                          '(['=> core-id])
                                          '([proc])
                                          '([]))
                                   '#!void)))
                           (let ((_%$%K247081247120%_
                                  (lambda (_%core-id247118%_)
                                    (##structure
                                     gx#rename-macro-expander::t
                                     _%core-id247118%_)))
                                 (_%$%K247078247105%_
                                  (lambda (_%proc247103%_)
                                    (##structure
                                     gx#macro-expander::t
                                     _%proc247103%_)))
                                 (_%$%K247077247096%_
                                  (lambda ()
                                    (##structure
                                     gx#reserved-expander::t
                                     _%id247071%_))))
                             (let ((_%$%try-match247075247099%_
                                    (lambda ()
                                      (if (null? _%$%rest247072247087%_)
                                          (_%$%K247077247096%_)
                                          (_%$%E247076247091%_)))))
                               (if (pair? _%$%rest247072247087%_)
                                   (let ((_%$%tl247083247125%_
                                          (##cdr _%$%rest247072247087%_))
                                         (_%$%hd247082247123%_
                                          (##car _%$%rest247072247087%_)))
                                     (if (##eq? _%$%hd247082247123%_ '=>)
                                         (if (pair? _%$%tl247083247125%_)
                                             (let ((_%$%tl247085247130%_
                                                    (##cdr _%$%tl247083247125%_))
                                                   (_%$%hd247084247128%_
                                                    (##car _%$%tl247083247125%_)))
                                               (if (null? _%$%tl247085247130%_)
                                                   (let ((_%core-id247133%_
                                                          _%$%hd247084247128%_))
                                                     (##structure
                                                      gx#rename-macro-expander::t
                                                      _%core-id247133%_))
                                                   (_%$%E247076247091%_)))
                                             (if (null? _%$%tl247083247125%_)
                                                 (let ((_%proc247113%_
                                                        _%$%hd247082247123%_))
                                                   (##structure
                                                    gx#macro-expander::t
                                                    _%proc247113%_))
                                                 (_%$%E247076247091%_)))
                                         (if (null? _%$%tl247083247125%_)
                                             (let ((_%proc247113%_
                                                    _%$%hd247082247123%_))
                                               (##structure
                                                gx#macro-expander::t
                                                _%proc247113%_))
                                             (_%$%E247076247091%_))))
                                   (_%$%try-match247075247099%_))))))
                        __obj247814)))))
             (if (pair? _%$%bind247057247064%_)
                 (let ((_%$%hd247061247138%_ (##car _%$%bind247057247064%_))
                       (_%$%tl247062247140%_ (##cdr _%$%bind247057247064%_)))
                   (let* ((_%id247143%_ _%$%hd247061247138%_)
                          (_%rest247145%_ _%$%tl247062247140%_))
                     (_%$%K247060247135%_ _%rest247145%_ _%id247143%_)))
                 (_%$%E247059247067%_))))
         _%bindings247034%_))))
  (define gx#expander-context::bind-core-macro-expanders!__0
    (lambda (_%self247150%_)
      (let ((_%bindings247152%_ gx#*core-macro-expanders*))
        (gx#expander-context::bind-core-macro-expanders!__%
         _%self247150%_
         _%bindings247152%_))))
  (define gx#expander-context::bind-core-macro-expanders!
    (lambda (_g247823_ #!optional (_g247824_ '#!missing-argument))
      (cond ((##eq? _g247824_ '#!missing-argument)
             (gx#expander-context::bind-core-macro-expanders!__0 _g247823_))
            (else
             (gx#expander-context::bind-core-macro-expanders!__%
              _g247823_
              _g247824_)))))
  (##fast-call
   bind-method!__%
   gx#expander-context::t
   'bind-core-macro-expanders!
   gx#expander-context::bind-core-macro-expanders!
   '#f)
  (define gx#expander-context::bind-core-features!
    (lambda (_%self246755%_)
      (let ((_%self246765%_ _%self246755%_))
        (letrec ((_%linux-variant?246778%_
                  (lambda (_%sys-type246878%_)
                    (let* ((_%$%g246879246887%_
                            (##fast-call
                             __string-split
                             (symbol->string _%sys-type246878%_)
                             '#\-))
                           (_%$%else246881246895%_ (lambda () '#f))
                           (_%$%K246883246900%_
                            (lambda (_%rest246898%_)
                              (not (null? _%rest246898%_)))))
                      (if (pair? _%$%g246879246887%_)
                          (let ((_%$%hd246884246903%_
                                 (##car _%$%g246879246887%_))
                                (_%$%tl246885246905%_
                                 (##cdr _%$%g246879246887%_)))
                            (if (equal? _%$%hd246884246903%_ '"linux")
                                (let ((_%rest246908%_ _%$%tl246885246905%_))
                                  (_%$%K246883246900%_ _%rest246908%_))
                                (_%$%else246881246895%_)))
                          (_%$%else246881246895%_)))))
                 (_%bsd-variant246779%_
                  (lambda (_%sys-type246837%_)
                    (let ((_%sys-type-str246839%_
                           (symbol->string _%sys-type246837%_)))
                      (let _%lp246841%_ ((_%rest246843%_
                                          '("openbsd"
                                            "netbsd"
                                            "freebsd"
                                            "darwin")))
                        (let* ((_%$%rest246844246852%_ _%rest246843%_)
                               (_%$%else246846246860%_ (lambda () '#f))
                               (_%$%K246848246866%_
                                (lambda (_%rest246863%_ _%sys246864%_)
                                  (if (string-prefix?
                                       _%sys246864%_
                                       _%sys-type-str246839%_)
                                      _%sys246864%_
                                      (_%lp246841%_ _%rest246863%_)))))
                          (if (pair? _%$%rest246844246852%_)
                              (let ((_%$%hd246849246869%_
                                     (##car _%$%rest246844246852%_))
                                    (_%$%tl246850246871%_
                                     (##cdr _%$%rest246844246852%_)))
                                (let* ((_%sys246874%_ _%$%hd246849246869%_)
                                       (_%rest246876%_ _%$%tl246850246871%_))
                                  (_%$%K246848246866%_
                                   _%rest246876%_
                                   _%sys246874%_)))
                              (_%$%else246846246860%_))))))))
          (##fast-call gx#core-bind-feature!__% 'gerbil '#f '0 _%self246765%_)
          (##fast-call
           gx#core-bind-feature!__%
           (##fast-call gerbil-system)
           '#f
           '0
           _%self246765%_)
          (let* ((_%$%g246780246792%_ (system-type))
                 (_%$%else246782246800%_ (lambda () '#!void))
                 (_%$%K246784246813%_
                  (lambda (_%sys-type246803%_
                           _%sys-vendor246804%_
                           _%sys-cpu246805%_)
                    (##fast-call
                     gx#core-bind-feature!__%
                     _%sys-cpu246805%_
                     '#f
                     '0
                     _%self246765%_)
                    (##fast-call
                     gx#core-bind-feature!__%
                     _%sys-type246803%_
                     '#f
                     '0
                     _%self246765%_)
                    (if (_%linux-variant?246778%_ _%sys-type246803%_)
                        (##fast-call
                         gx#core-bind-feature!__%
                         (##string->symbol '"linux")
                         '#f
                         '0
                         _%self246765%_)
                        (let ((_%$e246808%_
                               (_%bsd-variant246779%_ _%sys-type246803%_)))
                          (if _%$e246808%_
                              (let ((_%sys-prefix246811%_ _%$e246808%_))
                                (##fast-call
                                 gx#core-bind-feature!__%
                                 (##string->symbol '"bsd")
                                 '#f
                                 '0
                                 _%self246765%_)
                                (##fast-call
                                 gx#core-bind-feature!__%
                                 (string->symbol _%sys-prefix246811%_)
                                 '#f
                                 '0
                                 _%self246765%_))
                              '#!void))))))
            (if (pair? _%$%g246780246792%_)
                (let ((_%$%hd246785246816%_ (##car _%$%g246780246792%_))
                      (_%$%tl246786246818%_ (##cdr _%$%g246780246792%_)))
                  (let ((_%sys-cpu246821%_ _%$%hd246785246816%_))
                    (if (pair? _%$%tl246786246818%_)
                        (let ((_%$%hd246787246823%_
                               (##car _%$%tl246786246818%_))
                              (_%$%tl246788246825%_
                               (##cdr _%$%tl246786246818%_)))
                          (let ((_%sys-vendor246828%_ _%$%hd246787246823%_))
                            (if (pair? _%$%tl246788246825%_)
                                (let ((_%$%hd246789246830%_
                                       (##car _%$%tl246788246825%_))
                                      (_%$%tl246790246832%_
                                       (##cdr _%$%tl246788246825%_)))
                                  (let ((_%sys-type246835%_
                                         _%$%hd246789246830%_))
                                    (if (null? _%$%tl246790246832%_)
                                        (_%$%K246784246813%_
                                         _%sys-type246835%_
                                         _%sys-vendor246828%_
                                         _%sys-cpu246821%_)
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
               _%self246765%_)
              '#!void)))))
  (##fast-call
   bind-method!__%
   gx#expander-context::t
   'bind-core-features!
   gx#expander-context::bind-core-features!
   '#f))
