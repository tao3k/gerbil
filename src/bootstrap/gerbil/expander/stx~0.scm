(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#identifier-wrap::t
    (##fast-call
     make-class-type
     'gx#identifier-wrap::t
     'syntax
     (list AST::t)
     '(marks)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     '#f))
  (define gx#identifier-wrap?
    (##fast-call __make-class-predicate gx#identifier-wrap::t))
  (define gx#make-identifier-wrap
    (lambda _%$args231528%_
      (##apply make-instance gx#identifier-wrap::t _%$args231528%_)))
  (define gx#identifier-wrap-marks
    (##fast-call __make-class-slot-accessor gx#identifier-wrap::t 'marks))
  (define gx#identifier-wrap-e
    (##fast-call __make-class-slot-accessor gx#identifier-wrap::t 'e))
  (define gx#identifier-wrap-source
    (##fast-call __make-class-slot-accessor gx#identifier-wrap::t 'source))
  (define gx#identifier-wrap-marks-set!
    (##fast-call __make-class-slot-mutator gx#identifier-wrap::t 'marks))
  (define gx#identifier-wrap-e-set!
    (##fast-call __make-class-slot-mutator gx#identifier-wrap::t 'e))
  (define gx#identifier-wrap-source-set!
    (##fast-call __make-class-slot-mutator gx#identifier-wrap::t 'source))
  (define gx#&identifier-wrap-marks
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#identifier-wrap::t
     'marks))
  (define gx#&identifier-wrap-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#identifier-wrap::t
     'e))
  (define gx#&identifier-wrap-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#identifier-wrap::t
     'source))
  (define gx#&identifier-wrap-marks-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#identifier-wrap::t
     'marks))
  (define gx#&identifier-wrap-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#identifier-wrap::t 'e))
  (define gx#&identifier-wrap-source-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#identifier-wrap::t
     'source))
  (define gx#syntax-wrap::t
    (##fast-call
     make-class-type
     'gx#syntax-wrap::t
     'syntax
     (list AST::t)
     '(mark)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     '#f))
  (define gx#syntax-wrap?
    (##fast-call __make-class-predicate gx#syntax-wrap::t))
  (define gx#make-syntax-wrap
    (lambda _%$args231525%_
      (##apply make-instance gx#syntax-wrap::t _%$args231525%_)))
  (define gx#syntax-wrap-mark
    (##fast-call __make-class-slot-accessor gx#syntax-wrap::t 'mark))
  (define gx#syntax-wrap-e
    (##fast-call __make-class-slot-accessor gx#syntax-wrap::t 'e))
  (define gx#syntax-wrap-source
    (##fast-call __make-class-slot-accessor gx#syntax-wrap::t 'source))
  (define gx#syntax-wrap-mark-set!
    (##fast-call __make-class-slot-mutator gx#syntax-wrap::t 'mark))
  (define gx#syntax-wrap-e-set!
    (##fast-call __make-class-slot-mutator gx#syntax-wrap::t 'e))
  (define gx#syntax-wrap-source-set!
    (##fast-call __make-class-slot-mutator gx#syntax-wrap::t 'source))
  (define gx#&syntax-wrap-mark
    (##fast-call __make-class-slot-unchecked-accessor gx#syntax-wrap::t 'mark))
  (define gx#&syntax-wrap-e
    (##fast-call __make-class-slot-unchecked-accessor gx#syntax-wrap::t 'e))
  (define gx#&syntax-wrap-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-wrap::t
     'source))
  (define gx#&syntax-wrap-mark-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-wrap::t 'mark))
  (define gx#&syntax-wrap-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-wrap::t 'e))
  (define gx#&syntax-wrap-source-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-wrap::t
     'source))
  (define gx#syntax-quote::t
    (##fast-call
     make-class-type
     'gx#syntax-quote::t
     'syntax
     (list AST::t)
     '(context marks binding)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     '#f))
  (define gx#syntax-quote?
    (##fast-call __make-class-predicate gx#syntax-quote::t))
  (define gx#make-syntax-quote
    (lambda _%$args231522%_
      (##apply make-instance gx#syntax-quote::t _%$args231522%_)))
  (define gx#syntax-quote-context
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'context))
  (define gx#syntax-quote-marks
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'marks))
  (define gx#syntax-quote-binding
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'binding))
  (define gx#syntax-quote-e
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'e))
  (define gx#syntax-quote-source
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'source))
  (define gx#syntax-quote-context-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'context))
  (define gx#syntax-quote-marks-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'marks))
  (define gx#syntax-quote-binding-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'binding))
  (define gx#syntax-quote-e-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'e))
  (define gx#syntax-quote-source-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'source))
  (define gx#&syntax-quote-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-quote::t
     'context))
  (define gx#&syntax-quote-marks
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-quote::t
     'marks))
  (define gx#&syntax-quote-binding
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-quote::t
     'binding))
  (define gx#&syntax-quote-e
    (##fast-call __make-class-slot-unchecked-accessor gx#syntax-quote::t 'e))
  (define gx#&syntax-quote-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-quote::t
     'source))
  (define gx#&syntax-quote-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-quote::t
     'context))
  (define gx#&syntax-quote-marks-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-quote::t
     'marks))
  (define gx#&syntax-quote-binding-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-quote::t
     'binding))
  (define gx#&syntax-quote-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-quote::t 'e))
  (define gx#&syntax-quote-source-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-quote::t
     'source))
  (define gx#identifier?
    (lambda (_%stx231520%_) (symbol? (gx#stx-e _%stx231520%_))))
  (define gx#identifier-quote?
    (lambda (_%stx231518%_)
      (if (##structure-direct-instance-of? _%stx231518%_ 'gx#syntax-quote::t)
          (symbol? (##unchecked-structure-ref _%stx231518%_ '1 '#f '#f))
          '#f)))
  (define gx#sealed-syntax?
    (lambda (_%stx231513%_)
      (if (##structure-direct-instance-of? _%stx231513%_ 'gx#syntax-quote::t)
          '#t
          (if (##structure-direct-instance-of?
               _%stx231513%_
               'gx#syntax-wrap::t)
              (gx#sealed-syntax?
               (##unchecked-structure-ref _%stx231513%_ '1 '#f '#f))
              '#f))))
  (define gx#sealed-syntax-unwrap
    (lambda (_%stx231508%_)
      (if (##structure-direct-instance-of? _%stx231508%_ 'gx#syntax-quote::t)
          _%stx231508%_
          (if (##structure-direct-instance-of?
               _%stx231508%_
               'gx#syntax-wrap::t)
              (gx#sealed-syntax-unwrap
               (##unchecked-structure-ref _%stx231508%_ '1 '#f '#f))
              '#f))))
  (define gx#syntax-e
    (lambda (_%stx231482%_)
      (if (##structure-direct-instance-of? _%stx231482%_ 'gx#syntax-wrap::t)
          (let _%lp231485%_ ((_%e231487%_
                              (##unchecked-structure-ref
                               _%stx231482%_
                               '1
                               '#f
                               '#f))
                             (_%marks231488%_
                              (cons (##unchecked-structure-ref
                                     _%stx231482%_
                                     '3
                                     '#f
                                     '#f)
                                    '())))
            (if (##structure? _%e231487%_)
                (let ((_%$e231491%_
                       (##type-id (##structure-type _%e231487%_))))
                  (if (eq? 'gx#syntax-wrap::t _%$e231491%_)
                      (_%lp231485%_
                       (##unchecked-structure-ref _%e231487%_ '1 '#f '#f)
                       (gx#apply-mark
                        (##unchecked-structure-ref _%e231487%_ '3 '#f '#f)
                        _%marks231488%_))
                      (if (or (eq? 'gx#syntax-quote::t _%$e231491%_)
                              (eq? 'gx#identifier-wrap::t _%$e231491%_))
                          (##unchecked-structure-ref _%e231487%_ '1 '#f '#f)
                          (if (eq? 'AST::t _%$e231491%_)
                              (_%lp231485%_
                               (##unchecked-structure-ref
                                _%e231487%_
                                '1
                                '#f
                                '#f)
                               _%marks231488%_)
                              _%e231487%_))))
                (if (null? _%marks231488%_)
                    _%e231487%_
                    (if (pair? _%e231487%_)
                        (cons (gx#stx-wrap (##car _%e231487%_) _%marks231488%_)
                              (gx#stx-wrap
                               (##cdr _%e231487%_)
                               _%marks231488%_))
                        (if (vector? _%e231487%_)
                            (vector-map
                             (lambda (_%$%g231499231501%_)
                               (gx#stx-wrap
                                _%$%g231499231501%_
                                _%marks231488%_))
                             _%e231487%_)
                            (if (box? _%e231487%_)
                                (box (gx#stx-wrap
                                      (unbox _%e231487%_)
                                      _%marks231488%_))
                                _%e231487%_))))))
          (if (##structure-instance-of? _%stx231482%_ 'AST::t)
              (##unchecked-structure-ref _%stx231482%_ '1 '#f '#f)
              _%stx231482%_))))
  (define gx#syntax->datum
    (lambda (_%stx231475%_)
      (if (##structure-instance-of? _%stx231475%_ 'AST::t)
          (gx#syntax->datum
           (##unchecked-structure-ref _%stx231475%_ '1 '#f '#f))
          (if (pair? _%stx231475%_)
              (cons (gx#syntax->datum (##car _%stx231475%_))
                    (gx#syntax->datum (##cdr _%stx231475%_)))
              (if (vector? _%stx231475%_)
                  (vector-map gx#syntax->datum _%stx231475%_)
                  (if (box? _%stx231475%_)
                      (box (gx#syntax->datum (unbox _%stx231475%_)))
                      _%stx231475%_))))))
  (define gx#datum->syntax__%
    (lambda (_%stx231409%_ _%datum231410%_ _%src231411%_ _%quote?231412%_)
      (letrec ((_%wrap-datum231414%_
                (lambda (_%e231447%_ _%marks231448%_)
                  (_%wrap-inner231416%_
                   _%e231447%_
                   (lambda (_%$%g231449231451%_)
                     (##structure
                      gx#identifier-wrap::t
                      _%$%g231449231451%_
                      _%src231411%_
                      _%marks231448%_)))))
               (_%wrap-quote231415%_
                (lambda (_%e231439%_ _%ctx231440%_ _%marks231441%_)
                  (_%wrap-inner231416%_
                   _%e231439%_
                   (lambda (_%$%g231442231444%_)
                     (##structure
                      gx#syntax-quote::t
                      _%$%g231442231444%_
                      _%src231411%_
                      _%ctx231440%_
                      _%marks231441%_
                      '#f)))))
               (_%wrap-inner231416%_
                (lambda (_%e231427%_ _%wrap-e231428%_)
                  (let _%recur231430%_ ((_%e231432%_ _%e231427%_))
                    (if (symbol? _%e231432%_)
                        (_%wrap-e231428%_ _%e231432%_)
                        (if (pair? _%e231432%_)
                            (cons (_%recur231430%_ (##car _%e231432%_))
                                  (_%recur231430%_ (##cdr _%e231432%_)))
                            (if (vector? _%e231432%_)
                                (vector-map _%recur231430%_ _%e231432%_)
                                (if (box? _%e231432%_)
                                    (box (_%recur231430%_ (unbox _%e231432%_)))
                                    _%e231432%_)))))))
               (_%wrap-outer231417%_
                (lambda (_%e231425%_)
                  (if (##structure-instance-of? _%e231425%_ 'AST::t)
                      _%e231425%_
                      (##structure AST::t _%e231425%_ _%src231411%_)))))
        (if (##structure-instance-of? _%datum231410%_ 'AST::t)
            _%datum231410%_
            (if _%stx231409%_
                (if (gx#identifier? _%stx231409%_)
                    (let ((_%stx231422%_ (gx#stx-unwrap__0 _%stx231409%_)))
                      (_%wrap-outer231417%_
                       (if (##structure-direct-instance-of?
                            _%stx231422%_
                            'gx#syntax-quote::t)
                           (if _%quote?231412%_
                               (_%wrap-quote231415%_
                                _%datum231410%_
                                (##unchecked-structure-ref
                                 _%stx231422%_
                                 '3
                                 '#f
                                 '#f)
                                (##unchecked-structure-ref
                                 _%stx231422%_
                                 '4
                                 '#f
                                 '#f))
                               (_%wrap-datum231414%_
                                _%datum231410%_
                                (##unchecked-structure-ref
                                 _%stx231422%_
                                 '4
                                 '#f
                                 '#f)))
                           (_%wrap-datum231414%_
                            _%datum231410%_
                            (##unchecked-structure-ref
                             _%stx231422%_
                             '3
                             '#f
                             '#f)))))
                    (error '"Bad template syntax; expected identifier"
                           _%stx231409%_))
                (##structure AST::t _%datum231410%_ _%src231411%_))))))
  (define gx#datum->syntax__0
    (lambda (_%stx231457%_ _%datum231458%_)
      (let* ((_%src231460%_ '#f) (_%quote?231462%_ '#t))
        (gx#datum->syntax__%
         _%stx231457%_
         _%datum231458%_
         _%src231460%_
         _%quote?231462%_))))
  (define gx#datum->syntax__1
    (lambda (_%stx231464%_ _%datum231465%_ _%src231466%_)
      (let ((_%quote?231468%_ '#t))
        (gx#datum->syntax__%
         _%stx231464%_
         _%datum231465%_
         _%src231466%_
         _%quote?231468%_))))
  (define gx#datum->syntax
    (lambda (_g231610_
             _g231611_
             #!optional
             (_g231612_ '#!missing-argument)
             (_g231613_ '#!missing-argument))
      (cond ((##eq? _g231612_ '#!missing-argument)
             (gx#datum->syntax__0 _g231610_ _g231611_))
            ((##eq? _g231613_ '#!missing-argument)
             (gx#datum->syntax__1 _g231610_ _g231611_ _g231612_))
            (else
             (gx#datum->syntax__% _g231610_ _g231611_ _g231612_ _g231613_)))))
  (define gx#stx-unwrap__%
    (lambda (_%stx231375%_ _%marks231376%_)
      (let _%lp231378%_ ((_%e231380%_ _%stx231375%_)
                         (_%marks231381%_ _%marks231376%_)
                         (_%src231382%_ (gx#stx-source _%stx231375%_)))
        (if (##structure-direct-instance-of? _%e231380%_ 'gx#syntax-wrap::t)
            (_%lp231378%_
             (##unchecked-structure-ref _%e231380%_ '1 '#f '#f)
             (gx#apply-mark
              (##unchecked-structure-ref _%e231380%_ '3 '#f '#f)
              _%marks231381%_)
             (##unchecked-structure-ref _%e231380%_ '2 '#f '#f))
            (if (##structure-direct-instance-of?
                 _%e231380%_
                 'gx#identifier-wrap::t)
                (if (null? _%marks231381%_)
                    _%e231380%_
                    (##structure
                     gx#identifier-wrap::t
                     (##unchecked-structure-ref _%e231380%_ '1 '#f '#f)
                     (##unchecked-structure-ref _%e231380%_ '2 '#f '#f)
                     (##fast-call
                      foldl__0
                      gx#apply-mark
                      (##unchecked-structure-ref _%e231380%_ '3 '#f '#f)
                      _%marks231381%_)))
                (if (##structure-direct-instance-of?
                     _%e231380%_
                     'gx#syntax-quote::t)
                    _%e231380%_
                    (if (##structure-instance-of? _%e231380%_ 'AST::t)
                        (_%lp231378%_
                         (##unchecked-structure-ref _%e231380%_ '1 '#f '#f)
                         _%marks231381%_
                         (##unchecked-structure-ref _%e231380%_ '2 '#f '#f))
                        (if (symbol? _%e231380%_)
                            (##structure
                             gx#identifier-wrap::t
                             _%e231380%_
                             _%src231382%_
                             (reverse _%marks231381%_))
                            (if (null? _%marks231381%_)
                                _%e231380%_
                                (if (pair? _%e231380%_)
                                    (cons (gx#stx-wrap
                                           (##car _%e231380%_)
                                           _%marks231381%_)
                                          (gx#stx-wrap
                                           (##cdr _%e231380%_)
                                           _%marks231381%_))
                                    (if (vector? _%e231380%_)
                                        (vector-map
                                         (lambda (_%$%g231391231393%_)
                                           (gx#stx-wrap
                                            _%$%g231391231393%_
                                            _%marks231381%_))
                                         _%e231380%_)
                                        (if (box? _%e231380%_)
                                            (box (gx#stx-wrap
                                                  (unbox _%e231380%_)
                                                  _%marks231381%_))
                                            _%e231380%_))))))))))))
  (define gx#stx-unwrap__0
    (lambda (_%stx231401%_)
      (let ((_%marks231403%_ '()))
        (gx#stx-unwrap__% _%stx231401%_ _%marks231403%_))))
  (define gx#stx-unwrap
    (lambda (_g231614_ #!optional (_g231615_ '#!missing-argument))
      (cond ((##eq? _g231615_ '#!missing-argument)
             (gx#stx-unwrap__0 _g231614_))
            (else (gx#stx-unwrap__% _g231614_ _g231615_)))))
  (define gx#stx-wrap
    (lambda (_%stx231368%_ _%marks231369%_)
      (##fast-call
       foldl__0
       (lambda (_%mark231371%_ _%stx231372%_)
         (gx#stx-apply-mark _%stx231372%_ _%mark231371%_))
       _%stx231368%_
       _%marks231369%_)))
  (define gx#stx-rewrap
    (lambda (_%stx231362%_ _%marks231363%_)
      (##fast-call
       foldr__0
       (lambda (_%mark231365%_ _%stx231366%_)
         (gx#stx-apply-mark _%stx231366%_ _%mark231365%_))
       _%stx231362%_
       _%marks231363%_)))
  (define gx#stx-apply-mark
    (lambda (_%stx231356%_ _%mark231357%_)
      (if (##structure-direct-instance-of? _%stx231356%_ 'gx#syntax-quote::t)
          _%stx231356%_
          (if (and (##structure-direct-instance-of?
                    _%stx231356%_
                    'gx#syntax-wrap::t)
                   (eq? _%mark231357%_
                        (##unchecked-structure-ref _%stx231356%_ '3 '#f '#f)))
              (##unchecked-structure-ref _%stx231356%_ '1 '#f '#f)
              (##structure
               gx#syntax-wrap::t
               _%stx231356%_
               (gx#stx-source _%stx231356%_)
               _%mark231357%_)))))
  (define gx#apply-mark
    (lambda (_%mark231320%_ _%marks231321%_)
      (let* ((_%$%marks231322231330%_ _%marks231321%_)
             (_%$%else231324231338%_
              (lambda () (cons _%mark231320%_ _%marks231321%_)))
             (_%$%K231326231344%_
              (lambda (_%rest231341%_ _%hd231342%_)
                (if (eq? _%mark231320%_ _%hd231342%_)
                    _%rest231341%_
                    (cons _%mark231320%_ _%marks231321%_)))))
        (if (pair? _%$%marks231322231330%_)
            (let ((_%$%hd231327231347%_ (##car _%$%marks231322231330%_))
                  (_%$%tl231328231349%_ (##cdr _%$%marks231322231330%_)))
              (let* ((_%hd231352%_ _%$%hd231327231347%_)
                     (_%rest231354%_ _%$%tl231328231349%_))
                (_%$%K231326231344%_ _%rest231354%_ _%hd231352%_)))
            (_%$%else231324231338%_)))))
  (define gx#stx-e
    (lambda (_%stx231315%_)
      (if (##structure-direct-instance-of? _%stx231315%_ 'gx#syntax-wrap::t)
          (gx#stx-e (##unchecked-structure-ref _%stx231315%_ '1 '#f '#f))
          (if (##structure-instance-of? _%stx231315%_ 'AST::t)
              (##unchecked-structure-ref _%stx231315%_ '1 '#f '#f)
              _%stx231315%_))))
  (define gx#stx-source
    (lambda (_%stx231313%_)
      (if (##structure-instance-of? _%stx231313%_ 'AST::t)
          (##unchecked-structure-ref _%stx231313%_ '2 '#f '#f)
          '#f)))
  (define gx#stx-wrap-source
    (lambda (_%stx231307%_ _%src231308%_)
      (if (or (##structure-instance-of? _%stx231307%_ 'AST::t)
              (not _%src231308%_))
          _%stx231307%_
          (##structure AST::t _%stx231307%_ _%src231308%_))))
  (define gx#stx-datum?
    (lambda (_%stx231305%_) (gx#self-quoting? (gx#stx-e _%stx231305%_))))
  (define gx#self-quoting?
    (lambda (_%x231288%_)
      (let ((_%$e231290%_ (##fast-call immediate? _%x231288%_)))
        (if _%$e231290%_
            _%$e231290%_
            (let ((_%$e231293%_ (number? _%x231288%_)))
              (if _%$e231293%_
                  _%$e231293%_
                  (let ((_%$e231296%_ (keyword? _%x231288%_)))
                    (if _%$e231296%_
                        _%$e231296%_
                        (let ((_%$e231299%_ (string? _%x231288%_)))
                          (if _%$e231299%_
                              _%$e231299%_
                              (let ((_%$e231302%_ (vector? _%x231288%_)))
                                (if _%$e231302%_
                                    _%$e231302%_
                                    (u8vector? _%x231288%_)))))))))))))
  (define gx#stx-boolean?
    (lambda (_%e231286%_) (boolean? (gx#stx-e _%e231286%_))))
  (define gx#stx-keyword?
    (lambda (_%e231284%_) (keyword? (gx#stx-e _%e231284%_))))
  (define gx#stx-char? (lambda (_%e231282%_) (char? (gx#stx-e _%e231282%_))))
  (define gx#stx-number?
    (lambda (_%e231280%_) (number? (gx#stx-e _%e231280%_))))
  (define gx#stx-fixnum?
    (lambda (_%e231278%_) (fixnum? (gx#stx-e _%e231278%_))))
  (define gx#stx-string?
    (lambda (_%e231276%_) (string? (gx#stx-e _%e231276%_))))
  (define gx#stx-null? (lambda (_%e231274%_) (null? (gx#stx-e _%e231274%_))))
  (define gx#stx-pair? (lambda (_%e231272%_) (pair? (gx#stx-e _%e231272%_))))
  (define gx#stx-list?
    (lambda (_%e231234%_)
      (let* ((_%$%g231235231244%_ (gx#stx-e _%e231234%_))
             (_%$%E231238231248%_
              (lambda ()
                (error '"No clause matching"
                       _%$%g231235231244%_
                       '([_ . rest])
                       '(tail))
                '#!void)))
        (let ((_%$%K231240231264%_
               (lambda (_%rest231262%_) (gx#stx-list? _%rest231262%_)))
              (_%$%K231239231254%_
               (lambda (_%tail231252%_) (null? _%tail231252%_))))
          (if (pair? _%$%g231235231244%_)
              (let* ((_%$%tl231242231267%_ (##cdr _%$%g231235231244%_))
                     (_%rest231270%_ _%$%tl231242231267%_))
                (gx#stx-list? _%rest231270%_))
              (let ((_%tail231257%_ _%$%g231235231244%_))
                (null? _%tail231257%_)))))))
  (define gx#stx-pair/null?
    (lambda (_%e231227%_)
      (let* ((_%e231229%_ (gx#stx-e _%e231227%_))
             (_%$e231231%_ (pair? _%e231229%_)))
        (if _%$e231231%_ _%$e231231%_ (null? _%e231229%_)))))
  (define gx#stx-vector?
    (lambda (_%e231225%_) (vector? (gx#stx-e _%e231225%_))))
  (define gx#stx-box? (lambda (_%e231223%_) (box? (gx#stx-e _%e231223%_))))
  (define gx#stx-eq?
    (lambda (_%x231220%_ _%y231221%_)
      (eq? (gx#stx-e _%x231220%_) (gx#stx-e _%y231221%_))))
  (define gx#stx-eqv?
    (lambda (_%x231217%_ _%y231218%_)
      (eqv? (gx#stx-e _%x231217%_) (gx#stx-e _%y231218%_))))
  (define gx#stx-equal?
    (lambda (_%x231214%_ _%y231215%_)
      (equal? (gx#stx-e _%x231214%_) (gx#stx-e _%y231215%_))))
  (define gx#stx-false? (lambda (_%x231212%_) (not (gx#stx-e _%x231212%_))))
  (define gx#stx-identifier
    (lambda (_%template231209%_ . _%args231210%_)
      (gx#datum->syntax__1
       _%template231209%_
       (let ((_g231608_ make-symbol)
             (_g231609_ (gx#syntax->datum _%args231210%_)))
         (if (list? _g231609_)
             (##apply _g231608_ _g231609_)
             (apply _g231608_ _g231609_)))
       (gx#stx-source _%template231209%_))))
  (define gx#stx-identifier-marks
    (lambda (_%stx231207%_)
      (gx#stx-identifier-marks* (gx#stx-unwrap__0 _%stx231207%_))))
  (define gx#stx-identifier-marks*
    (lambda (_%stx231202%_)
      (if (##structure-direct-instance-of?
           _%stx231202%_
           'gx#identifier-wrap::t)
          (##unchecked-structure-ref _%stx231202%_ '3 '#f '#f)
          (if (##structure-direct-instance-of?
               _%stx231202%_
               'gx#syntax-quote::t)
              (##unchecked-structure-ref _%stx231202%_ '4 '#f '#f)
              (error '"Bad wrap; expected unwrapped identifier"
                     _%stx231202%_)))))
  (define gx#stx-identifier-context
    (lambda (_%stx231198%_)
      (let ((_%stx231200%_ (gx#stx-unwrap__0 _%stx231198%_)))
        (if (gx#identifier-quote? _%stx231200%_)
            (##unchecked-structure-ref _%stx231200%_ '3 '#f '#f)
            '#f))))
  (define gx#identifier-list?
    (lambda (_%stx231153%_)
      (let* ((_%$%g231154231164%_ (gx#stx-e _%stx231153%_))
             (_%$%else231157231172%_ (lambda () '#f)))
        (let ((_%$%K231160231186%_
               (lambda (_%rest231183%_ _%hd231184%_)
                 (if (gx#identifier? _%hd231184%_)
                     (gx#identifier-list? _%rest231183%_)
                     '#f)))
              (_%$%K231159231177%_ (lambda () '#t)))
          (let ((_%$%try-match231156231180%_
                 (lambda ()
                   (if (null? _%$%g231154231164%_)
                       (_%$%K231159231177%_)
                       (_%$%else231157231172%_)))))
            (if (pair? _%$%g231154231164%_)
                (let ((_%$%tl231162231191%_ (##cdr _%$%g231154231164%_))
                      (_%$%hd231161231189%_ (##car _%$%g231154231164%_)))
                  (let ((_%hd231194%_ _%$%hd231161231189%_)
                        (_%rest231196%_ _%$%tl231162231191%_))
                    (_%$%K231160231186%_ _%rest231196%_ _%hd231194%_)))
                (_%$%try-match231156231180%_)))))))
  (define gx#genident__%
    (lambda (_%e231133%_ _%src231134%_)
      (gx#datum->syntax__1
       (if (gx#identifier? _%src231134%_) _%src231134%_ '#f)
       (make-symbol__1
        '"$%"
        (##gensym
         (let ((_%e231136%_ (gx#stx-e _%e231133%_)))
           (if (symbol? _%e231136%_) _%e231136%_ 'g))))
       _%src231134%_)))
  (define gx#genident__0
    (lambda ()
      (let* ((_%e231142%_ 'g) (_%src231144%_ '#f))
        (gx#genident__% _%e231142%_ _%src231144%_))))
  (define gx#genident__1
    (lambda (_%e231146%_)
      (let ((_%src231148%_ '#f)) (gx#genident__% _%e231146%_ _%src231148%_))))
  (define gx#genident
    (lambda (#!optional
             (_g231616_ '#!missing-argument)
             (_g231617_ '#!missing-argument))
      (cond ((##eq? _g231616_ '#!missing-argument) (gx#genident__0))
            ((##eq? _g231617_ '#!missing-argument) (gx#genident__1 _g231616_))
            (else (gx#genident__% _g231616_ _g231617_)))))
  (define gx#gentemps
    (lambda (_%stx-lst231128%_)
      (gx#stx-map1
       (lambda (_%x231130%_) (gx#genident__% _%x231130%_ _%x231130%_))
       _%stx-lst231128%_)))
  (define gx#syntax->list
    (lambda (_%stx231126%_) (gx#stx-map1 values _%stx231126%_)))
  (define gx#stx-car
    (lambda (_%stx231123%_)
      (declare (safe))
      (car (gx#syntax-e _%stx231123%_))))
  (define gx#stx-cdr
    (lambda (_%stx231120%_)
      (declare (safe))
      (cdr (gx#syntax-e _%stx231120%_))))
  (define gx#stx-length
    (lambda (_%stx231085%_)
      (let _%lp231087%_ ((_%rest231089%_ _%stx231085%_) (_%n231090%_ '0))
        (let* ((_%$%g231091231099%_ (gx#stx-e _%rest231089%_))
               (_%$%else231093231107%_ (lambda () _%n231090%_))
               (_%$%K231095231112%_
                (lambda (_%rest231110%_)
                  (_%lp231087%_ _%rest231110%_ (fx+ _%n231090%_ '1)))))
          (if (pair? _%$%g231091231099%_)
              (let* ((_%$%tl231097231115%_ (##cdr _%$%g231091231099%_))
                     (_%rest231118%_ _%$%tl231097231115%_))
                (_%$%K231095231112%_ _%rest231118%_))
              (_%$%else231093231107%_))))))
  (define gx#stx-for-each
    (lambda (_g231618_ _g231619_ #!optional (_g231620_ '#!missing-argument))
      (cond ((##eq? _g231620_ '#!missing-argument)
             (gx#stx-for-each1 _g231618_ _g231619_))
            (else (gx#stx-for-each2 _g231618_ _g231619_ _g231620_)))))
  (define gx#stx-for-each1
    (lambda (_%f231028%_ _%stx231029%_)
      (if (procedure? _%f231028%_)
          '#!void
          (error '"expected procedure" _%f231028%_))
      (let _%lp231031%_ ((_%rest231033%_ _%stx231029%_))
        (let* ((_%$%g231034231044%_ (gx#syntax-e _%rest231033%_))
               (_%$%else231037231052%_
                (lambda () (_%f231028%_ _%rest231033%_))))
          (let ((_%$%K231040231066%_
                 (lambda (_%rest231063%_ _%hd231064%_)
                   (_%f231028%_ _%hd231064%_)
                   (_%lp231031%_ _%rest231063%_)))
                (_%$%K231039231057%_ (lambda () '#!void)))
            (let ((_%$%try-match231036231060%_
                   (lambda ()
                     (if (null? _%$%g231034231044%_)
                         (_%$%K231039231057%_)
                         (_%$%else231037231052%_)))))
              (if (pair? _%$%g231034231044%_)
                  (let ((_%$%tl231042231071%_ (##cdr _%$%g231034231044%_))
                        (_%$%hd231041231069%_ (##car _%$%g231034231044%_)))
                    (let ((_%hd231074%_ _%$%hd231041231069%_)
                          (_%rest231076%_ _%$%tl231042231071%_))
                      (_%$%K231040231066%_ _%rest231076%_ _%hd231074%_)))
                  (_%$%try-match231036231060%_))))))))
  (define gx#stx-for-each2
    (lambda (_%f230933%_ _%xstx230934%_ _%ystx230935%_)
      (if (procedure? _%f230933%_)
          '#!void
          (error '"expected procedure" _%f230933%_))
      (let _%lp230937%_ ((_%xrest230939%_ _%xstx230934%_)
                         (_%yrest230940%_ _%ystx230935%_))
        (let* ((_%$%g230941230951%_ (gx#syntax-e _%xrest230939%_))
               (_%$%else230944230959%_ (lambda () '#!void)))
          (let ((_%$%K230947231016%_
                 (lambda (_%xrest230985%_ _%xhd230986%_)
                   (let* ((_%$%g230987230994%_ (gx#syntax-e _%yrest230940%_))
                          (_%$%E230989230998%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%g230987230994%_
                                    '([yhd . yrest]))
                             '#!void))
                          (_%$%K230990231004%_
                           (lambda (_%yrest231001%_ _%yhd231002%_)
                             (_%f230933%_ _%xhd230986%_ _%yhd231002%_)
                             (_%lp230937%_ _%xrest230985%_ _%yrest231001%_))))
                     (if (pair? _%$%g230987230994%_)
                         (let ((_%$%hd230991231007%_
                                (##car _%$%g230987230994%_))
                               (_%$%tl230992231009%_
                                (##cdr _%$%g230987230994%_)))
                           (let* ((_%yhd231012%_ _%$%hd230991231007%_)
                                  (_%yrest231014%_ _%$%tl230992231009%_))
                             (_%$%K230990231004%_
                              _%yrest231014%_
                              _%yhd231012%_)))
                         (_%$%E230989230998%_)))))
                (_%$%K230946230979%_
                 (lambda ()
                   (let* ((_%$%yrest230963230968%_ _%yrest230940%_)
                          (_%$%E230965230972%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%yrest230963230968%_
                                    '((? (not stx-null?))))
                             '#!void))
                          (_%$%K230966230976%_
                           (lambda ()
                             (_%f230933%_ _%xrest230939%_ _%yrest230940%_))))
                     (if (gx#stx-null? _%$%yrest230963230968%_)
                         (_%$%E230965230972%_)
                         (_%$%K230966230976%_))))))
            (let ((_%$%try-match230943230982%_
                   (lambda ()
                     (if (null? _%$%g230941230951%_)
                         (_%$%else230944230959%_)
                         (_%$%K230946230979%_)))))
              (if (pair? _%$%g230941230951%_)
                  (let ((_%$%tl230949231021%_ (##cdr _%$%g230941230951%_))
                        (_%$%hd230948231019%_ (##car _%$%g230941230951%_)))
                    (let ((_%xhd231024%_ _%$%hd230948231019%_)
                          (_%xrest231026%_ _%$%tl230949231021%_))
                      (_%$%K230947231016%_ _%xrest231026%_ _%xhd231024%_)))
                  (_%$%try-match230943230982%_))))))))
  (define gx#stx-map
    (lambda (_g231621_ _g231622_ #!optional (_g231623_ '#!missing-argument))
      (cond ((##eq? _g231623_ '#!missing-argument)
             (gx#stx-map1 _g231621_ _g231622_))
            (else (gx#stx-map2 _g231621_ _g231622_ _g231623_)))))
  (define gx#stx-map1
    (lambda (_%f230876%_ _%stx230877%_)
      (if (procedure? _%f230876%_)
          '#!void
          (error '"expected procedure" _%f230876%_))
      (let _%recur230879%_ ((_%rest230881%_ _%stx230877%_))
        (let* ((_%$%g230882230892%_ (gx#syntax-e _%rest230881%_))
               (_%$%else230885230900%_
                (lambda () (_%f230876%_ _%rest230881%_))))
          (let ((_%$%K230888230914%_
                 (lambda (_%rest230911%_ _%hd230912%_)
                   (cons (_%f230876%_ _%hd230912%_)
                         (_%recur230879%_ _%rest230911%_))))
                (_%$%K230887230905%_ (lambda () '())))
            (let ((_%$%try-match230884230908%_
                   (lambda ()
                     (if (null? _%$%g230882230892%_)
                         (_%$%K230887230905%_)
                         (_%$%else230885230900%_)))))
              (if (pair? _%$%g230882230892%_)
                  (let ((_%$%tl230890230919%_ (##cdr _%$%g230882230892%_))
                        (_%$%hd230889230917%_ (##car _%$%g230882230892%_)))
                    (let ((_%hd230922%_ _%$%hd230889230917%_)
                          (_%rest230924%_ _%$%tl230890230919%_))
                      (_%$%K230888230914%_ _%rest230924%_ _%hd230922%_)))
                  (_%$%try-match230884230908%_))))))))
  (define gx#stx-map2
    (lambda (_%f230781%_ _%xstx230782%_ _%ystx230783%_)
      (if (procedure? _%f230781%_)
          '#!void
          (error '"expected procedure" _%f230781%_))
      (let _%recur230785%_ ((_%xrest230787%_ _%xstx230782%_)
                            (_%yrest230788%_ _%ystx230783%_))
        (let* ((_%$%g230789230799%_ (gx#syntax-e _%xrest230787%_))
               (_%$%else230792230807%_ (lambda () '())))
          (let ((_%$%K230795230864%_
                 (lambda (_%xrest230833%_ _%xhd230834%_)
                   (let* ((_%$%g230835230842%_ (gx#syntax-e _%yrest230788%_))
                          (_%$%E230837230846%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%g230835230842%_
                                    '([yhd . yrest]))
                             '#!void))
                          (_%$%K230838230852%_
                           (lambda (_%yrest230849%_ _%yhd230850%_)
                             (cons (_%f230781%_ _%xhd230834%_ _%yhd230850%_)
                                   (_%recur230785%_
                                    _%xrest230833%_
                                    _%yrest230849%_)))))
                     (if (pair? _%$%g230835230842%_)
                         (let ((_%$%hd230839230855%_
                                (##car _%$%g230835230842%_))
                               (_%$%tl230840230857%_
                                (##cdr _%$%g230835230842%_)))
                           (let* ((_%yhd230860%_ _%$%hd230839230855%_)
                                  (_%yrest230862%_ _%$%tl230840230857%_))
                             (_%$%K230838230852%_
                              _%yrest230862%_
                              _%yhd230860%_)))
                         (_%$%E230837230846%_)))))
                (_%$%K230794230827%_
                 (lambda ()
                   (let* ((_%$%yrest230811230816%_ _%yrest230788%_)
                          (_%$%E230813230820%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%yrest230811230816%_
                                    '((? (not stx-null?))))
                             '#!void))
                          (_%$%K230814230824%_
                           (lambda ()
                             (_%f230781%_ _%xrest230787%_ _%yrest230788%_))))
                     (if (gx#stx-null? _%$%yrest230811230816%_)
                         (_%$%E230813230820%_)
                         (_%$%K230814230824%_))))))
            (let ((_%$%try-match230791230830%_
                   (lambda ()
                     (if (null? _%$%g230789230799%_)
                         (_%$%else230792230807%_)
                         (_%$%K230794230827%_)))))
              (if (pair? _%$%g230789230799%_)
                  (let ((_%$%tl230797230869%_ (##cdr _%$%g230789230799%_))
                        (_%$%hd230796230867%_ (##car _%$%g230789230799%_)))
                    (let ((_%xhd230872%_ _%$%hd230796230867%_)
                          (_%xrest230874%_ _%$%tl230797230869%_))
                      (_%$%K230795230864%_ _%xrest230874%_ _%xhd230872%_)))
                  (_%$%try-match230791230830%_))))))))
  (define gx#stx-andmap
    (lambda (_%f230731%_ _%stx230732%_)
      (if (procedure? _%f230731%_)
          '#!void
          (error '"expected procedure" _%f230731%_))
      (let _%lp230734%_ ((_%rest230736%_ _%stx230732%_))
        (let* ((_%$%g230737230747%_ (gx#syntax-e _%rest230736%_))
               (_%$%else230740230755%_
                (lambda () (_%f230731%_ _%rest230736%_))))
          (let ((_%$%K230743230769%_
                 (lambda (_%rest230766%_ _%hd230767%_)
                   (if (_%f230731%_ _%hd230767%_)
                       (_%lp230734%_ _%rest230766%_)
                       '#f)))
                (_%$%K230742230760%_ (lambda () '#t)))
            (let ((_%$%try-match230739230763%_
                   (lambda ()
                     (if (null? _%$%g230737230747%_)
                         (_%$%K230742230760%_)
                         (_%$%else230740230755%_)))))
              (if (pair? _%$%g230737230747%_)
                  (let ((_%$%tl230745230774%_ (##cdr _%$%g230737230747%_))
                        (_%$%hd230744230772%_ (##car _%$%g230737230747%_)))
                    (let ((_%hd230777%_ _%$%hd230744230772%_)
                          (_%rest230779%_ _%$%tl230745230774%_))
                      (_%$%K230743230769%_ _%rest230779%_ _%hd230777%_)))
                  (_%$%try-match230739230763%_))))))))
  (define gx#stx-ormap
    (lambda (_%f230678%_ _%stx230679%_)
      (if (procedure? _%f230678%_)
          '#!void
          (error '"expected procedure" _%f230678%_))
      (let _%lp230681%_ ((_%rest230683%_ _%stx230679%_))
        (let* ((_%$%g230684230694%_ (gx#syntax-e _%rest230683%_))
               (_%$%else230687230702%_
                (lambda () (_%f230678%_ _%rest230683%_))))
          (let ((_%$%K230690230719%_
                 (lambda (_%rest230713%_ _%hd230714%_)
                   (let ((_%$e230716%_ (_%f230678%_ _%hd230714%_)))
                     (if _%$e230716%_
                         _%$e230716%_
                         (_%lp230681%_ _%rest230713%_)))))
                (_%$%K230689230707%_ (lambda () '#f)))
            (let ((_%$%try-match230686230710%_
                   (lambda ()
                     (if (null? _%$%g230684230694%_)
                         (_%$%K230689230707%_)
                         (_%$%else230687230702%_)))))
              (if (pair? _%$%g230684230694%_)
                  (let ((_%$%tl230692230724%_ (##cdr _%$%g230684230694%_))
                        (_%$%hd230691230722%_ (##car _%$%g230684230694%_)))
                    (let ((_%hd230727%_ _%$%hd230691230722%_)
                          (_%rest230729%_ _%$%tl230692230724%_))
                      (_%$%K230690230719%_ _%rest230729%_ _%hd230727%_)))
                  (_%$%try-match230686230710%_))))))))
  (define gx#stx-foldl
    (lambda (_%f230626%_ _%iv230627%_ _%stx230628%_)
      (if (procedure? _%f230626%_)
          '#!void
          (error '"expected procedure" _%f230626%_))
      (let _%lp230630%_ ((_%r230632%_ _%iv230627%_)
                         (_%rest230633%_ _%stx230628%_))
        (let* ((_%$%g230634230644%_ (gx#syntax-e _%rest230633%_))
               (_%$%else230637230652%_
                (lambda () (_%f230626%_ _%rest230633%_ _%r230632%_))))
          (let ((_%$%K230640230666%_
                 (lambda (_%rest230663%_ _%hd230664%_)
                   (_%lp230630%_
                    (_%f230626%_ _%hd230664%_ _%r230632%_)
                    _%rest230663%_)))
                (_%$%K230639230657%_ (lambda () _%r230632%_)))
            (let ((_%$%try-match230636230660%_
                   (lambda ()
                     (if (null? _%$%g230634230644%_)
                         (_%$%K230639230657%_)
                         (_%$%else230637230652%_)))))
              (if (pair? _%$%g230634230644%_)
                  (let ((_%$%tl230642230671%_ (##cdr _%$%g230634230644%_))
                        (_%$%hd230641230669%_ (##car _%$%g230634230644%_)))
                    (let ((_%hd230674%_ _%$%hd230641230669%_)
                          (_%rest230676%_ _%$%tl230642230671%_))
                      (_%$%K230640230666%_ _%rest230676%_ _%hd230674%_)))
                  (_%$%try-match230636230660%_))))))))
  (define gx#stx-foldr
    (lambda (_%f230575%_ _%iv230576%_ _%stx230577%_)
      (if (procedure? _%f230575%_)
          '#!void
          (error '"expected procedure" _%f230575%_))
      (let _%recur230579%_ ((_%rest230581%_ _%stx230577%_))
        (let* ((_%$%g230582230592%_ (gx#syntax-e _%rest230581%_))
               (_%$%else230585230600%_
                (lambda () (_%f230575%_ _%rest230581%_ _%iv230576%_))))
          (let ((_%$%K230588230614%_
                 (lambda (_%rest230611%_ _%hd230612%_)
                   (_%f230575%_
                    _%hd230612%_
                    (_%recur230579%_ _%rest230611%_))))
                (_%$%K230587230605%_ (lambda () _%iv230576%_)))
            (let ((_%$%try-match230584230608%_
                   (lambda ()
                     (if (null? _%$%g230582230592%_)
                         (_%$%K230587230605%_)
                         (_%$%else230585230600%_)))))
              (if (pair? _%$%g230582230592%_)
                  (let ((_%$%tl230590230619%_ (##cdr _%$%g230582230592%_))
                        (_%$%hd230589230617%_ (##car _%$%g230582230592%_)))
                    (let ((_%hd230622%_ _%$%hd230589230617%_)
                          (_%rest230624%_ _%$%tl230590230619%_))
                      (_%$%K230588230614%_ _%rest230624%_ _%hd230622%_)))
                  (_%$%try-match230584230608%_))))))))
  (define gx#stx-reverse
    (lambda (_%stx230573%_) (gx#stx-foldl cons '() _%stx230573%_)))
  (define gx#stx-last
    (lambda (_%stx230534%_)
      (let _%lp230536%_ ((_%rest230538%_ _%stx230534%_))
        (let* ((_%$%g230539230547%_ (gx#syntax-e _%rest230538%_))
               (_%$%else230541230555%_ (lambda () _%rest230538%_))
               (_%$%K230543230561%_
                (lambda (_%rest230558%_ _%hd230559%_)
                  (if (gx#stx-null? _%rest230558%_)
                      _%hd230559%_
                      (_%lp230536%_ _%rest230558%_)))))
          (if (pair? _%$%g230539230547%_)
              (let ((_%$%hd230544230564%_ (##car _%$%g230539230547%_))
                    (_%$%tl230545230566%_ (##cdr _%$%g230539230547%_)))
                (let* ((_%hd230569%_ _%$%hd230544230564%_)
                       (_%rest230571%_ _%$%tl230545230566%_))
                  (_%$%K230543230561%_ _%rest230571%_ _%hd230569%_)))
              (_%$%else230541230555%_))))))
  (define gx#stx-last-pair
    (lambda (_%stx230505%_)
      (let _%lp230507%_ ((_%hd230509%_ _%stx230505%_))
        (let* ((_%$%g230510230517%_ (gx#syntax-e _%hd230509%_))
               (_%$%E230512230521%_
                (lambda ()
                  (error '"No clause matching"
                         _%$%g230510230517%_
                         '([_ . rest]))
                  '#!void))
               (_%$%K230513230526%_
                (lambda (_%rest230524%_)
                  (if (gx#stx-pair? _%rest230524%_)
                      (_%lp230507%_ _%rest230524%_)
                      _%hd230509%_))))
          (if (pair? _%$%g230510230517%_)
              (let* ((_%$%tl230515230529%_ (##cdr _%$%g230510230517%_))
                     (_%rest230532%_ _%$%tl230515230529%_))
                (_%$%K230513230526%_ _%rest230532%_))
              (_%$%E230512230521%_))))))
  (define gx#stx-list-tail
    (lambda (_%stx230474%_ _%k230475%_)
      (let _%lp230477%_ ((_%rest230479%_ _%stx230474%_)
                         (_%k230480%_ _%k230475%_))
        (if (fxpositive? _%k230480%_)
            (let* ((_%$%g230481230488%_ (gx#syntax-e _%rest230479%_))
                   (_%$%E230483230492%_
                    (lambda ()
                      (error '"No clause matching"
                             _%$%g230481230488%_
                             '([_ . rest]))
                      '#!void))
                   (_%$%K230484230497%_
                    (lambda (_%rest230495%_)
                      (_%lp230477%_ _%rest230495%_ (fx- _%k230480%_ '1)))))
              (if (pair? _%$%g230481230488%_)
                  (let* ((_%$%tl230486230500%_ (##cdr _%$%g230481230488%_))
                         (_%rest230503%_ _%$%tl230486230500%_))
                    (_%$%K230484230497%_ _%rest230503%_))
                  (_%$%E230483230492%_)))
            _%rest230479%_))))
  (define gx#stx-list-ref
    (lambda (_%stx230471%_ _%k230472%_)
      (gx#stx-car (gx#stx-list-tail _%stx230471%_ _%k230472%_))))
  (define gx#stx-plist?__%
    (lambda (_%stx230383%_ _%key?230384%_)
      (if (procedure? _%key?230384%_)
          '#!void
          (error '"expected procedure" _%key?230384%_))
      (let _%lp230386%_ ((_%rest230388%_ _%stx230383%_))
        (let* ((_%$%g230389230399%_ (gx#stx-e _%rest230388%_))
               (_%$%else230392230407%_ (lambda () '#f)))
          (let ((_%$%K230395230449%_
                 (lambda (_%rest230418%_ _%hd230419%_)
                   (if (_%key?230384%_ _%hd230419%_)
                       (let* ((_%$%g230420230428%_ (gx#stx-e _%rest230418%_))
                              (_%$%else230422230436%_ (lambda () '#f))
                              (_%$%K230424230441%_
                               (lambda (_%rest230439%_)
                                 (_%lp230386%_ _%rest230439%_))))
                         (if (pair? _%$%g230420230428%_)
                             (let* ((_%$%tl230426230444%_
                                     (##cdr _%$%g230420230428%_))
                                    (_%rest230447%_ _%$%tl230426230444%_))
                               (_%lp230386%_ _%rest230447%_))
                             (_%$%else230422230436%_)))
                       '#f)))
                (_%$%K230394230412%_ (lambda () '#t)))
            (let ((_%$%try-match230391230415%_
                   (lambda ()
                     (if (null? _%$%g230389230399%_)
                         (_%$%K230394230412%_)
                         (_%$%else230392230407%_)))))
              (if (pair? _%$%g230389230399%_)
                  (let ((_%$%tl230397230454%_ (##cdr _%$%g230389230399%_))
                        (_%$%hd230396230452%_ (##car _%$%g230389230399%_)))
                    (let ((_%hd230457%_ _%$%hd230396230452%_)
                          (_%rest230459%_ _%$%tl230397230454%_))
                      (_%$%K230395230449%_ _%rest230459%_ _%hd230457%_)))
                  (_%$%try-match230391230415%_))))))))
  (define gx#stx-plist?__0
    (lambda (_%stx230464%_)
      (let ((_%key?230466%_ gx#stx-keyword?))
        (gx#stx-plist?__% _%stx230464%_ _%key?230466%_))))
  (define gx#stx-plist?
    (lambda (_g231624_ #!optional (_g231625_ '#!missing-argument))
      (cond ((##eq? _g231625_ '#!missing-argument)
             (gx#stx-plist?__0 _g231624_))
            (else (gx#stx-plist?__% _g231624_ _g231625_)))))
  (define gx#stx-getq__%
    (lambda (_%key230301%_ _%stx230302%_ _%key=?230303%_)
      (if (procedure? _%key=?230303%_)
          '#!void
          (error '"expected procedure" _%key=?230303%_))
      (let _%lp230305%_ ((_%rest230307%_ _%stx230302%_))
        (let* ((_%$%g230308230316%_ (gx#syntax-e _%rest230307%_))
               (_%$%else230310230324%_ (lambda () '#f))
               (_%$%K230312230358%_
                (lambda (_%rest230327%_ _%hd230328%_)
                  (let* ((_%$%g230329230336%_ (gx#syntax-e _%rest230327%_))
                         (_%$%E230331230340%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%g230329230336%_
                                   '([val . rest]))
                            '#!void))
                         (_%$%K230332230346%_
                          (lambda (_%rest230343%_ _%val230344%_)
                            (if (_%key=?230303%_ _%hd230328%_ _%key230301%_)
                                _%val230344%_
                                (_%lp230305%_ _%rest230343%_)))))
                    (if (pair? _%$%g230329230336%_)
                        (let ((_%$%hd230333230349%_
                               (##car _%$%g230329230336%_))
                              (_%$%tl230334230351%_
                               (##cdr _%$%g230329230336%_)))
                          (let* ((_%val230354%_ _%$%hd230333230349%_)
                                 (_%rest230356%_ _%$%tl230334230351%_))
                            (_%$%K230332230346%_
                             _%rest230356%_
                             _%val230354%_)))
                        (_%$%E230331230340%_))))))
          (if (pair? _%$%g230308230316%_)
              (let ((_%$%hd230313230361%_ (##car _%$%g230308230316%_))
                    (_%$%tl230314230363%_ (##cdr _%$%g230308230316%_)))
                (let* ((_%hd230366%_ _%$%hd230313230361%_)
                       (_%rest230368%_ _%$%tl230314230363%_))
                  (_%$%K230312230358%_ _%rest230368%_ _%hd230366%_)))
              (_%$%else230310230324%_))))))
  (define gx#stx-getq__0
    (lambda (_%key230373%_ _%stx230374%_)
      (let ((_%key=?230376%_ gx#stx-eq?))
        (gx#stx-getq__% _%key230373%_ _%stx230374%_ _%key=?230376%_))))
  (define gx#stx-getq
    (lambda (_g231626_ _g231627_ #!optional (_g231628_ '#!missing-argument))
      (cond ((##eq? _g231628_ '#!missing-argument)
             (gx#stx-getq__0 _g231626_ _g231627_))
            (else (gx#stx-getq__% _g231626_ _g231627_ _g231628_)))))
  (define gx#stx-plist-assq__%
    (lambda (_%key230219%_ _%stx230220%_ _%key=?230221%_)
      (if (procedure? _%key=?230221%_)
          '#!void
          (error '"expected procedure" _%key=?230221%_))
      (let _%lp230223%_ ((_%rest230225%_ _%stx230220%_))
        (let* ((_%$%g230226230234%_ (gx#syntax-e _%rest230225%_))
               (_%$%else230228230242%_ (lambda () '#f))
               (_%$%K230230230276%_
                (lambda (_%rest230245%_ _%hd230246%_)
                  (let* ((_%$%g230247230254%_ (gx#syntax-e _%rest230245%_))
                         (_%$%E230249230258%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%g230247230254%_
                                   '([val . rest]))
                            '#!void))
                         (_%$%K230250230264%_
                          (lambda (_%rest230261%_ _%val230262%_)
                            (if (_%key=?230221%_ _%hd230246%_ _%key230219%_)
                                (cons _%hd230246%_ _%val230262%_)
                                (_%lp230223%_ _%rest230261%_)))))
                    (if (pair? _%$%g230247230254%_)
                        (let ((_%$%hd230251230267%_
                               (##car _%$%g230247230254%_))
                              (_%$%tl230252230269%_
                               (##cdr _%$%g230247230254%_)))
                          (let* ((_%val230272%_ _%$%hd230251230267%_)
                                 (_%rest230274%_ _%$%tl230252230269%_))
                            (_%$%K230250230264%_
                             _%rest230274%_
                             _%val230272%_)))
                        (_%$%E230249230258%_))))))
          (if (pair? _%$%g230226230234%_)
              (let ((_%$%hd230231230279%_ (##car _%$%g230226230234%_))
                    (_%$%tl230232230281%_ (##cdr _%$%g230226230234%_)))
                (let* ((_%hd230284%_ _%$%hd230231230279%_)
                       (_%rest230286%_ _%$%tl230232230281%_))
                  (_%$%K230230230276%_ _%rest230286%_ _%hd230284%_)))
              (_%$%else230228230242%_))))))
  (define gx#stx-plist-assq__0
    (lambda (_%key230291%_ _%stx230292%_)
      (let ((_%key=?230294%_ gx#stx-eq?))
        (gx#stx-plist-assq__% _%key230291%_ _%stx230292%_ _%key=?230294%_))))
  (define gx#stx-plist-assq
    (lambda (_g231629_ _g231630_ #!optional (_g231631_ '#!missing-argument))
      (cond ((##eq? _g231631_ '#!missing-argument)
             (gx#stx-plist-assq__0 _g231629_ _g231630_))
            (else (gx#stx-plist-assq__% _g231629_ _g231630_ _g231631_))))))
