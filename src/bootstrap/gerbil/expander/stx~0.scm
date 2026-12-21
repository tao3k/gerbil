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
    (lambda _%$args232291%_
      (##apply make-instance gx#identifier-wrap::t _%$args232291%_)))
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
    (lambda _%$args232288%_
      (##apply make-instance gx#syntax-wrap::t _%$args232288%_)))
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
    (lambda _%$args232285%_
      (##apply make-instance gx#syntax-quote::t _%$args232285%_)))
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
    (lambda (_%stx232283%_) (symbol? (gx#stx-e _%stx232283%_))))
  (define gx#identifier-quote?
    (lambda (_%stx232281%_)
      (if (##structure-direct-instance-of? _%stx232281%_ 'gx#syntax-quote::t)
          (symbol? (##unchecked-structure-ref _%stx232281%_ '1 '#f '#f))
          '#f)))
  (define gx#sealed-syntax?
    (lambda (_%stx232276%_)
      (if (##structure-direct-instance-of? _%stx232276%_ 'gx#syntax-quote::t)
          '#t
          (if (##structure-direct-instance-of?
               _%stx232276%_
               'gx#syntax-wrap::t)
              (gx#sealed-syntax?
               (##unchecked-structure-ref _%stx232276%_ '1 '#f '#f))
              '#f))))
  (define gx#sealed-syntax-unwrap
    (lambda (_%stx232271%_)
      (if (##structure-direct-instance-of? _%stx232271%_ 'gx#syntax-quote::t)
          _%stx232271%_
          (if (##structure-direct-instance-of?
               _%stx232271%_
               'gx#syntax-wrap::t)
              (gx#sealed-syntax-unwrap
               (##unchecked-structure-ref _%stx232271%_ '1 '#f '#f))
              '#f))))
  (define gx#syntax-e
    (lambda (_%stx232245%_)
      (if (##structure-direct-instance-of? _%stx232245%_ 'gx#syntax-wrap::t)
          (let _%lp232248%_ ((_%e232250%_
                              (##unchecked-structure-ref
                               _%stx232245%_
                               '1
                               '#f
                               '#f))
                             (_%marks232251%_
                              (cons (##unchecked-structure-ref
                                     _%stx232245%_
                                     '3
                                     '#f
                                     '#f)
                                    '())))
            (if (##structure? _%e232250%_)
                (let ((_%$e232254%_
                       (##type-id (##structure-type _%e232250%_))))
                  (if (eq? 'gx#syntax-wrap::t _%$e232254%_)
                      (_%lp232248%_
                       (##unchecked-structure-ref _%e232250%_ '1 '#f '#f)
                       (gx#apply-mark
                        (##unchecked-structure-ref _%e232250%_ '3 '#f '#f)
                        _%marks232251%_))
                      (if (or (eq? 'gx#syntax-quote::t _%$e232254%_)
                              (eq? 'gx#identifier-wrap::t _%$e232254%_))
                          (##unchecked-structure-ref _%e232250%_ '1 '#f '#f)
                          (if (eq? 'AST::t _%$e232254%_)
                              (_%lp232248%_
                               (##unchecked-structure-ref
                                _%e232250%_
                                '1
                                '#f
                                '#f)
                               _%marks232251%_)
                              _%e232250%_))))
                (if (null? _%marks232251%_)
                    _%e232250%_
                    (if (pair? _%e232250%_)
                        (cons (gx#stx-wrap (##car _%e232250%_) _%marks232251%_)
                              (gx#stx-wrap
                               (##cdr _%e232250%_)
                               _%marks232251%_))
                        (if (vector? _%e232250%_)
                            (vector-map
                             (lambda (_%$%g232262232264%_)
                               (gx#stx-wrap
                                _%$%g232262232264%_
                                _%marks232251%_))
                             _%e232250%_)
                            (if (box? _%e232250%_)
                                (box (gx#stx-wrap
                                      (unbox _%e232250%_)
                                      _%marks232251%_))
                                _%e232250%_))))))
          (if (##structure-instance-of? _%stx232245%_ 'AST::t)
              (##unchecked-structure-ref _%stx232245%_ '1 '#f '#f)
              _%stx232245%_))))
  (define gx#syntax->datum
    (lambda (_%stx232238%_)
      (if (##structure-instance-of? _%stx232238%_ 'AST::t)
          (gx#syntax->datum
           (##unchecked-structure-ref _%stx232238%_ '1 '#f '#f))
          (if (pair? _%stx232238%_)
              (cons (gx#syntax->datum (##car _%stx232238%_))
                    (gx#syntax->datum (##cdr _%stx232238%_)))
              (if (vector? _%stx232238%_)
                  (vector-map gx#syntax->datum _%stx232238%_)
                  (if (box? _%stx232238%_)
                      (box (gx#syntax->datum (unbox _%stx232238%_)))
                      _%stx232238%_))))))
  (define gx#datum->syntax__%
    (lambda (_%stx232172%_ _%datum232173%_ _%src232174%_ _%quote?232175%_)
      (letrec ((_%wrap-datum232177%_
                (lambda (_%e232210%_ _%marks232211%_)
                  (_%wrap-inner232179%_
                   _%e232210%_
                   (lambda (_%$%g232212232214%_)
                     (##structure
                      gx#identifier-wrap::t
                      _%$%g232212232214%_
                      _%src232174%_
                      _%marks232211%_)))))
               (_%wrap-quote232178%_
                (lambda (_%e232202%_ _%ctx232203%_ _%marks232204%_)
                  (_%wrap-inner232179%_
                   _%e232202%_
                   (lambda (_%$%g232205232207%_)
                     (##structure
                      gx#syntax-quote::t
                      _%$%g232205232207%_
                      _%src232174%_
                      _%ctx232203%_
                      _%marks232204%_
                      '#f)))))
               (_%wrap-inner232179%_
                (lambda (_%e232190%_ _%wrap-e232191%_)
                  (let _%recur232193%_ ((_%e232195%_ _%e232190%_))
                    (if (symbol? _%e232195%_)
                        (_%wrap-e232191%_ _%e232195%_)
                        (if (pair? _%e232195%_)
                            (cons (_%recur232193%_ (##car _%e232195%_))
                                  (_%recur232193%_ (##cdr _%e232195%_)))
                            (if (vector? _%e232195%_)
                                (vector-map _%recur232193%_ _%e232195%_)
                                (if (box? _%e232195%_)
                                    (box (_%recur232193%_ (unbox _%e232195%_)))
                                    _%e232195%_)))))))
               (_%wrap-outer232180%_
                (lambda (_%e232188%_)
                  (if (##structure-instance-of? _%e232188%_ 'AST::t)
                      _%e232188%_
                      (##structure AST::t _%e232188%_ _%src232174%_)))))
        (if (##structure-instance-of? _%datum232173%_ 'AST::t)
            _%datum232173%_
            (if _%stx232172%_
                (if (gx#identifier? _%stx232172%_)
                    (let ((_%stx232185%_ (gx#stx-unwrap__0 _%stx232172%_)))
                      (_%wrap-outer232180%_
                       (if (##structure-direct-instance-of?
                            _%stx232185%_
                            'gx#syntax-quote::t)
                           (if _%quote?232175%_
                               (_%wrap-quote232178%_
                                _%datum232173%_
                                (##unchecked-structure-ref
                                 _%stx232185%_
                                 '3
                                 '#f
                                 '#f)
                                (##unchecked-structure-ref
                                 _%stx232185%_
                                 '4
                                 '#f
                                 '#f))
                               (_%wrap-datum232177%_
                                _%datum232173%_
                                (##unchecked-structure-ref
                                 _%stx232185%_
                                 '4
                                 '#f
                                 '#f)))
                           (_%wrap-datum232177%_
                            _%datum232173%_
                            (##unchecked-structure-ref
                             _%stx232185%_
                             '3
                             '#f
                             '#f)))))
                    (error '"Bad template syntax; expected identifier"
                           _%stx232172%_))
                (##structure AST::t _%datum232173%_ _%src232174%_))))))
  (define gx#datum->syntax__0
    (lambda (_%stx232220%_ _%datum232221%_)
      (let* ((_%src232223%_ '#f) (_%quote?232225%_ '#t))
        (gx#datum->syntax__%
         _%stx232220%_
         _%datum232221%_
         _%src232223%_
         _%quote?232225%_))))
  (define gx#datum->syntax__1
    (lambda (_%stx232227%_ _%datum232228%_ _%src232229%_)
      (let ((_%quote?232231%_ '#t))
        (gx#datum->syntax__%
         _%stx232227%_
         _%datum232228%_
         _%src232229%_
         _%quote?232231%_))))
  (define gx#datum->syntax
    (lambda (_g232373_
             _g232374_
             #!optional
             (_g232375_ '#!missing-argument)
             (_g232376_ '#!missing-argument))
      (cond ((##eq? _g232375_ '#!missing-argument)
             (gx#datum->syntax__0 _g232373_ _g232374_))
            ((##eq? _g232376_ '#!missing-argument)
             (gx#datum->syntax__1 _g232373_ _g232374_ _g232375_))
            (else
             (gx#datum->syntax__% _g232373_ _g232374_ _g232375_ _g232376_)))))
  (define gx#stx-unwrap__%
    (lambda (_%stx232138%_ _%marks232139%_)
      (let _%lp232141%_ ((_%e232143%_ _%stx232138%_)
                         (_%marks232144%_ _%marks232139%_)
                         (_%src232145%_ (gx#stx-source _%stx232138%_)))
        (if (##structure-direct-instance-of? _%e232143%_ 'gx#syntax-wrap::t)
            (_%lp232141%_
             (##unchecked-structure-ref _%e232143%_ '1 '#f '#f)
             (gx#apply-mark
              (##unchecked-structure-ref _%e232143%_ '3 '#f '#f)
              _%marks232144%_)
             (##unchecked-structure-ref _%e232143%_ '2 '#f '#f))
            (if (##structure-direct-instance-of?
                 _%e232143%_
                 'gx#identifier-wrap::t)
                (if (null? _%marks232144%_)
                    _%e232143%_
                    (##structure
                     gx#identifier-wrap::t
                     (##unchecked-structure-ref _%e232143%_ '1 '#f '#f)
                     (##unchecked-structure-ref _%e232143%_ '2 '#f '#f)
                     (##fast-call
                      foldl__0
                      gx#apply-mark
                      (##unchecked-structure-ref _%e232143%_ '3 '#f '#f)
                      _%marks232144%_)))
                (if (##structure-direct-instance-of?
                     _%e232143%_
                     'gx#syntax-quote::t)
                    _%e232143%_
                    (if (##structure-instance-of? _%e232143%_ 'AST::t)
                        (_%lp232141%_
                         (##unchecked-structure-ref _%e232143%_ '1 '#f '#f)
                         _%marks232144%_
                         (##unchecked-structure-ref _%e232143%_ '2 '#f '#f))
                        (if (symbol? _%e232143%_)
                            (##structure
                             gx#identifier-wrap::t
                             _%e232143%_
                             _%src232145%_
                             (reverse _%marks232144%_))
                            (if (null? _%marks232144%_)
                                _%e232143%_
                                (if (pair? _%e232143%_)
                                    (cons (gx#stx-wrap
                                           (##car _%e232143%_)
                                           _%marks232144%_)
                                          (gx#stx-wrap
                                           (##cdr _%e232143%_)
                                           _%marks232144%_))
                                    (if (vector? _%e232143%_)
                                        (vector-map
                                         (lambda (_%$%g232154232156%_)
                                           (gx#stx-wrap
                                            _%$%g232154232156%_
                                            _%marks232144%_))
                                         _%e232143%_)
                                        (if (box? _%e232143%_)
                                            (box (gx#stx-wrap
                                                  (unbox _%e232143%_)
                                                  _%marks232144%_))
                                            _%e232143%_))))))))))))
  (define gx#stx-unwrap__0
    (lambda (_%stx232164%_)
      (let ((_%marks232166%_ '()))
        (gx#stx-unwrap__% _%stx232164%_ _%marks232166%_))))
  (define gx#stx-unwrap
    (lambda (_g232377_ #!optional (_g232378_ '#!missing-argument))
      (cond ((##eq? _g232378_ '#!missing-argument)
             (gx#stx-unwrap__0 _g232377_))
            (else (gx#stx-unwrap__% _g232377_ _g232378_)))))
  (define gx#stx-wrap
    (lambda (_%stx232131%_ _%marks232132%_)
      (##fast-call
       foldl__0
       (lambda (_%mark232134%_ _%stx232135%_)
         (gx#stx-apply-mark _%stx232135%_ _%mark232134%_))
       _%stx232131%_
       _%marks232132%_)))
  (define gx#stx-rewrap
    (lambda (_%stx232125%_ _%marks232126%_)
      (##fast-call
       foldr__0
       (lambda (_%mark232128%_ _%stx232129%_)
         (gx#stx-apply-mark _%stx232129%_ _%mark232128%_))
       _%stx232125%_
       _%marks232126%_)))
  (define gx#stx-apply-mark
    (lambda (_%stx232119%_ _%mark232120%_)
      (if (##structure-direct-instance-of? _%stx232119%_ 'gx#syntax-quote::t)
          _%stx232119%_
          (if (and (##structure-direct-instance-of?
                    _%stx232119%_
                    'gx#syntax-wrap::t)
                   (eq? _%mark232120%_
                        (##unchecked-structure-ref _%stx232119%_ '3 '#f '#f)))
              (##unchecked-structure-ref _%stx232119%_ '1 '#f '#f)
              (##structure
               gx#syntax-wrap::t
               _%stx232119%_
               (gx#stx-source _%stx232119%_)
               _%mark232120%_)))))
  (define gx#apply-mark
    (lambda (_%mark232083%_ _%marks232084%_)
      (let* ((_%$%marks232085232093%_ _%marks232084%_)
             (_%$%else232087232101%_
              (lambda () (cons _%mark232083%_ _%marks232084%_)))
             (_%$%K232089232107%_
              (lambda (_%rest232104%_ _%hd232105%_)
                (if (eq? _%mark232083%_ _%hd232105%_)
                    _%rest232104%_
                    (cons _%mark232083%_ _%marks232084%_)))))
        (if (pair? _%$%marks232085232093%_)
            (let ((_%$%hd232090232110%_ (##car _%$%marks232085232093%_))
                  (_%$%tl232091232112%_ (##cdr _%$%marks232085232093%_)))
              (let* ((_%hd232115%_ _%$%hd232090232110%_)
                     (_%rest232117%_ _%$%tl232091232112%_))
                (_%$%K232089232107%_ _%rest232117%_ _%hd232115%_)))
            (_%$%else232087232101%_)))))
  (define gx#stx-e
    (lambda (_%stx232078%_)
      (if (##structure-direct-instance-of? _%stx232078%_ 'gx#syntax-wrap::t)
          (gx#stx-e (##unchecked-structure-ref _%stx232078%_ '1 '#f '#f))
          (if (##structure-instance-of? _%stx232078%_ 'AST::t)
              (##unchecked-structure-ref _%stx232078%_ '1 '#f '#f)
              _%stx232078%_))))
  (define gx#stx-source
    (lambda (_%stx232076%_)
      (if (##structure-instance-of? _%stx232076%_ 'AST::t)
          (##unchecked-structure-ref _%stx232076%_ '2 '#f '#f)
          '#f)))
  (define gx#stx-wrap-source
    (lambda (_%stx232070%_ _%src232071%_)
      (if (or (##structure-instance-of? _%stx232070%_ 'AST::t)
              (not _%src232071%_))
          _%stx232070%_
          (##structure AST::t _%stx232070%_ _%src232071%_))))
  (define gx#stx-datum?
    (lambda (_%stx232068%_) (gx#self-quoting? (gx#stx-e _%stx232068%_))))
  (define gx#self-quoting?
    (lambda (_%x232051%_)
      (let ((_%$e232053%_ (##fast-call immediate? _%x232051%_)))
        (if _%$e232053%_
            _%$e232053%_
            (let ((_%$e232056%_ (number? _%x232051%_)))
              (if _%$e232056%_
                  _%$e232056%_
                  (let ((_%$e232059%_ (keyword? _%x232051%_)))
                    (if _%$e232059%_
                        _%$e232059%_
                        (let ((_%$e232062%_ (string? _%x232051%_)))
                          (if _%$e232062%_
                              _%$e232062%_
                              (let ((_%$e232065%_ (vector? _%x232051%_)))
                                (if _%$e232065%_
                                    _%$e232065%_
                                    (u8vector? _%x232051%_)))))))))))))
  (define gx#stx-boolean?
    (lambda (_%e232049%_) (boolean? (gx#stx-e _%e232049%_))))
  (define gx#stx-keyword?
    (lambda (_%e232047%_) (keyword? (gx#stx-e _%e232047%_))))
  (define gx#stx-char? (lambda (_%e232045%_) (char? (gx#stx-e _%e232045%_))))
  (define gx#stx-number?
    (lambda (_%e232043%_) (number? (gx#stx-e _%e232043%_))))
  (define gx#stx-fixnum?
    (lambda (_%e232041%_) (fixnum? (gx#stx-e _%e232041%_))))
  (define gx#stx-string?
    (lambda (_%e232039%_) (string? (gx#stx-e _%e232039%_))))
  (define gx#stx-null? (lambda (_%e232037%_) (null? (gx#stx-e _%e232037%_))))
  (define gx#stx-pair? (lambda (_%e232035%_) (pair? (gx#stx-e _%e232035%_))))
  (define gx#stx-list?
    (lambda (_%e231997%_)
      (let* ((_%$%g231998232007%_ (gx#stx-e _%e231997%_))
             (_%$%E232001232011%_
              (lambda ()
                (error '"No clause matching"
                       _%$%g231998232007%_
                       '([_ . rest])
                       '(tail))
                '#!void)))
        (let ((_%$%K232003232027%_
               (lambda (_%rest232025%_) (gx#stx-list? _%rest232025%_)))
              (_%$%K232002232017%_
               (lambda (_%tail232015%_) (null? _%tail232015%_))))
          (if (pair? _%$%g231998232007%_)
              (let* ((_%$%tl232005232030%_ (##cdr _%$%g231998232007%_))
                     (_%rest232033%_ _%$%tl232005232030%_))
                (gx#stx-list? _%rest232033%_))
              (let ((_%tail232020%_ _%$%g231998232007%_))
                (null? _%tail232020%_)))))))
  (define gx#stx-pair/null?
    (lambda (_%e231990%_)
      (let* ((_%e231992%_ (gx#stx-e _%e231990%_))
             (_%$e231994%_ (pair? _%e231992%_)))
        (if _%$e231994%_ _%$e231994%_ (null? _%e231992%_)))))
  (define gx#stx-vector?
    (lambda (_%e231988%_) (vector? (gx#stx-e _%e231988%_))))
  (define gx#stx-box? (lambda (_%e231986%_) (box? (gx#stx-e _%e231986%_))))
  (define gx#stx-eq?
    (lambda (_%x231983%_ _%y231984%_)
      (eq? (gx#stx-e _%x231983%_) (gx#stx-e _%y231984%_))))
  (define gx#stx-eqv?
    (lambda (_%x231980%_ _%y231981%_)
      (eqv? (gx#stx-e _%x231980%_) (gx#stx-e _%y231981%_))))
  (define gx#stx-equal?
    (lambda (_%x231977%_ _%y231978%_)
      (equal? (gx#stx-e _%x231977%_) (gx#stx-e _%y231978%_))))
  (define gx#stx-false? (lambda (_%x231975%_) (not (gx#stx-e _%x231975%_))))
  (define gx#stx-identifier
    (lambda (_%template231972%_ . _%args231973%_)
      (gx#datum->syntax__1
       _%template231972%_
       (let ((_g232371_ make-symbol)
             (_g232372_ (gx#syntax->datum _%args231973%_)))
         (if (list? _g232372_)
             (##apply _g232371_ _g232372_)
             (apply _g232371_ _g232372_)))
       (gx#stx-source _%template231972%_))))
  (define gx#stx-identifier-marks
    (lambda (_%stx231970%_)
      (gx#stx-identifier-marks* (gx#stx-unwrap__0 _%stx231970%_))))
  (define gx#stx-identifier-marks*
    (lambda (_%stx231965%_)
      (if (##structure-direct-instance-of?
           _%stx231965%_
           'gx#identifier-wrap::t)
          (##unchecked-structure-ref _%stx231965%_ '3 '#f '#f)
          (if (##structure-direct-instance-of?
               _%stx231965%_
               'gx#syntax-quote::t)
              (##unchecked-structure-ref _%stx231965%_ '4 '#f '#f)
              (error '"Bad wrap; expected unwrapped identifier"
                     _%stx231965%_)))))
  (define gx#stx-identifier-context
    (lambda (_%stx231961%_)
      (let ((_%stx231963%_ (gx#stx-unwrap__0 _%stx231961%_)))
        (if (gx#identifier-quote? _%stx231963%_)
            (##unchecked-structure-ref _%stx231963%_ '3 '#f '#f)
            '#f))))
  (define gx#identifier-list?
    (lambda (_%stx231916%_)
      (let* ((_%$%g231917231927%_ (gx#stx-e _%stx231916%_))
             (_%$%else231920231935%_ (lambda () '#f)))
        (let ((_%$%K231923231949%_
               (lambda (_%rest231946%_ _%hd231947%_)
                 (if (gx#identifier? _%hd231947%_)
                     (gx#identifier-list? _%rest231946%_)
                     '#f)))
              (_%$%K231922231940%_ (lambda () '#t)))
          (let ((_%$%try-match231919231943%_
                 (lambda ()
                   (if (null? _%$%g231917231927%_)
                       (_%$%K231922231940%_)
                       (_%$%else231920231935%_)))))
            (if (pair? _%$%g231917231927%_)
                (let ((_%$%tl231925231954%_ (##cdr _%$%g231917231927%_))
                      (_%$%hd231924231952%_ (##car _%$%g231917231927%_)))
                  (let ((_%hd231957%_ _%$%hd231924231952%_)
                        (_%rest231959%_ _%$%tl231925231954%_))
                    (_%$%K231923231949%_ _%rest231959%_ _%hd231957%_)))
                (_%$%try-match231919231943%_)))))))
  (define gx#genident__%
    (lambda (_%e231896%_ _%src231897%_)
      (gx#datum->syntax__1
       (if (gx#identifier? _%src231897%_) _%src231897%_ '#f)
       (make-symbol__1
        '"$%"
        (##gensym
         (let ((_%e231899%_ (gx#stx-e _%e231896%_)))
           (if (symbol? _%e231899%_) _%e231899%_ 'g))))
       _%src231897%_)))
  (define gx#genident__0
    (lambda ()
      (let* ((_%e231905%_ 'g) (_%src231907%_ '#f))
        (gx#genident__% _%e231905%_ _%src231907%_))))
  (define gx#genident__1
    (lambda (_%e231909%_)
      (let ((_%src231911%_ '#f)) (gx#genident__% _%e231909%_ _%src231911%_))))
  (define gx#genident
    (lambda (#!optional
             (_g232379_ '#!missing-argument)
             (_g232380_ '#!missing-argument))
      (cond ((##eq? _g232379_ '#!missing-argument) (gx#genident__0))
            ((##eq? _g232380_ '#!missing-argument) (gx#genident__1 _g232379_))
            (else (gx#genident__% _g232379_ _g232380_)))))
  (define gx#gentemps
    (lambda (_%stx-lst231891%_)
      (gx#stx-map1
       (lambda (_%x231893%_) (gx#genident__% _%x231893%_ _%x231893%_))
       _%stx-lst231891%_)))
  (define gx#syntax->list
    (lambda (_%stx231889%_) (gx#stx-map1 values _%stx231889%_)))
  (define gx#stx-car
    (lambda (_%stx231886%_)
      (declare (safe))
      (car (gx#syntax-e _%stx231886%_))))
  (define gx#stx-cdr
    (lambda (_%stx231883%_)
      (declare (safe))
      (cdr (gx#syntax-e _%stx231883%_))))
  (define gx#stx-length
    (lambda (_%stx231848%_)
      (let _%lp231850%_ ((_%rest231852%_ _%stx231848%_) (_%n231853%_ '0))
        (let* ((_%$%g231854231862%_ (gx#stx-e _%rest231852%_))
               (_%$%else231856231870%_ (lambda () _%n231853%_))
               (_%$%K231858231875%_
                (lambda (_%rest231873%_)
                  (_%lp231850%_ _%rest231873%_ (fx+ _%n231853%_ '1)))))
          (if (pair? _%$%g231854231862%_)
              (let* ((_%$%tl231860231878%_ (##cdr _%$%g231854231862%_))
                     (_%rest231881%_ _%$%tl231860231878%_))
                (_%$%K231858231875%_ _%rest231881%_))
              (_%$%else231856231870%_))))))
  (define gx#stx-for-each
    (lambda (_g232381_ _g232382_ #!optional (_g232383_ '#!missing-argument))
      (cond ((##eq? _g232383_ '#!missing-argument)
             (gx#stx-for-each1 _g232381_ _g232382_))
            (else (gx#stx-for-each2 _g232381_ _g232382_ _g232383_)))))
  (define gx#stx-for-each1
    (lambda (_%f231791%_ _%stx231792%_)
      (if (procedure? _%f231791%_)
          '#!void
          (error '"expected procedure" _%f231791%_))
      (let _%lp231794%_ ((_%rest231796%_ _%stx231792%_))
        (let* ((_%$%g231797231807%_ (gx#syntax-e _%rest231796%_))
               (_%$%else231800231815%_
                (lambda () (_%f231791%_ _%rest231796%_))))
          (let ((_%$%K231803231829%_
                 (lambda (_%rest231826%_ _%hd231827%_)
                   (_%f231791%_ _%hd231827%_)
                   (_%lp231794%_ _%rest231826%_)))
                (_%$%K231802231820%_ (lambda () '#!void)))
            (let ((_%$%try-match231799231823%_
                   (lambda ()
                     (if (null? _%$%g231797231807%_)
                         (_%$%K231802231820%_)
                         (_%$%else231800231815%_)))))
              (if (pair? _%$%g231797231807%_)
                  (let ((_%$%tl231805231834%_ (##cdr _%$%g231797231807%_))
                        (_%$%hd231804231832%_ (##car _%$%g231797231807%_)))
                    (let ((_%hd231837%_ _%$%hd231804231832%_)
                          (_%rest231839%_ _%$%tl231805231834%_))
                      (_%$%K231803231829%_ _%rest231839%_ _%hd231837%_)))
                  (_%$%try-match231799231823%_))))))))
  (define gx#stx-for-each2
    (lambda (_%f231696%_ _%xstx231697%_ _%ystx231698%_)
      (if (procedure? _%f231696%_)
          '#!void
          (error '"expected procedure" _%f231696%_))
      (let _%lp231700%_ ((_%xrest231702%_ _%xstx231697%_)
                         (_%yrest231703%_ _%ystx231698%_))
        (let* ((_%$%g231704231714%_ (gx#syntax-e _%xrest231702%_))
               (_%$%else231707231722%_ (lambda () '#!void)))
          (let ((_%$%K231710231779%_
                 (lambda (_%xrest231748%_ _%xhd231749%_)
                   (let* ((_%$%g231750231757%_ (gx#syntax-e _%yrest231703%_))
                          (_%$%E231752231761%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%g231750231757%_
                                    '([yhd . yrest]))
                             '#!void))
                          (_%$%K231753231767%_
                           (lambda (_%yrest231764%_ _%yhd231765%_)
                             (_%f231696%_ _%xhd231749%_ _%yhd231765%_)
                             (_%lp231700%_ _%xrest231748%_ _%yrest231764%_))))
                     (if (pair? _%$%g231750231757%_)
                         (let ((_%$%hd231754231770%_
                                (##car _%$%g231750231757%_))
                               (_%$%tl231755231772%_
                                (##cdr _%$%g231750231757%_)))
                           (let* ((_%yhd231775%_ _%$%hd231754231770%_)
                                  (_%yrest231777%_ _%$%tl231755231772%_))
                             (_%$%K231753231767%_
                              _%yrest231777%_
                              _%yhd231775%_)))
                         (_%$%E231752231761%_)))))
                (_%$%K231709231742%_
                 (lambda ()
                   (let* ((_%$%yrest231726231731%_ _%yrest231703%_)
                          (_%$%E231728231735%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%yrest231726231731%_
                                    '((? (not stx-null?))))
                             '#!void))
                          (_%$%K231729231739%_
                           (lambda ()
                             (_%f231696%_ _%xrest231702%_ _%yrest231703%_))))
                     (if (gx#stx-null? _%$%yrest231726231731%_)
                         (_%$%E231728231735%_)
                         (_%$%K231729231739%_))))))
            (let ((_%$%try-match231706231745%_
                   (lambda ()
                     (if (null? _%$%g231704231714%_)
                         (_%$%else231707231722%_)
                         (_%$%K231709231742%_)))))
              (if (pair? _%$%g231704231714%_)
                  (let ((_%$%tl231712231784%_ (##cdr _%$%g231704231714%_))
                        (_%$%hd231711231782%_ (##car _%$%g231704231714%_)))
                    (let ((_%xhd231787%_ _%$%hd231711231782%_)
                          (_%xrest231789%_ _%$%tl231712231784%_))
                      (_%$%K231710231779%_ _%xrest231789%_ _%xhd231787%_)))
                  (_%$%try-match231706231745%_))))))))
  (define gx#stx-map
    (lambda (_g232384_ _g232385_ #!optional (_g232386_ '#!missing-argument))
      (cond ((##eq? _g232386_ '#!missing-argument)
             (gx#stx-map1 _g232384_ _g232385_))
            (else (gx#stx-map2 _g232384_ _g232385_ _g232386_)))))
  (define gx#stx-map1
    (lambda (_%f231639%_ _%stx231640%_)
      (if (procedure? _%f231639%_)
          '#!void
          (error '"expected procedure" _%f231639%_))
      (let _%recur231642%_ ((_%rest231644%_ _%stx231640%_))
        (let* ((_%$%g231645231655%_ (gx#syntax-e _%rest231644%_))
               (_%$%else231648231663%_
                (lambda () (_%f231639%_ _%rest231644%_))))
          (let ((_%$%K231651231677%_
                 (lambda (_%rest231674%_ _%hd231675%_)
                   (cons (_%f231639%_ _%hd231675%_)
                         (_%recur231642%_ _%rest231674%_))))
                (_%$%K231650231668%_ (lambda () '())))
            (let ((_%$%try-match231647231671%_
                   (lambda ()
                     (if (null? _%$%g231645231655%_)
                         (_%$%K231650231668%_)
                         (_%$%else231648231663%_)))))
              (if (pair? _%$%g231645231655%_)
                  (let ((_%$%tl231653231682%_ (##cdr _%$%g231645231655%_))
                        (_%$%hd231652231680%_ (##car _%$%g231645231655%_)))
                    (let ((_%hd231685%_ _%$%hd231652231680%_)
                          (_%rest231687%_ _%$%tl231653231682%_))
                      (_%$%K231651231677%_ _%rest231687%_ _%hd231685%_)))
                  (_%$%try-match231647231671%_))))))))
  (define gx#stx-map2
    (lambda (_%f231544%_ _%xstx231545%_ _%ystx231546%_)
      (if (procedure? _%f231544%_)
          '#!void
          (error '"expected procedure" _%f231544%_))
      (let _%recur231548%_ ((_%xrest231550%_ _%xstx231545%_)
                            (_%yrest231551%_ _%ystx231546%_))
        (let* ((_%$%g231552231562%_ (gx#syntax-e _%xrest231550%_))
               (_%$%else231555231570%_ (lambda () '())))
          (let ((_%$%K231558231627%_
                 (lambda (_%xrest231596%_ _%xhd231597%_)
                   (let* ((_%$%g231598231605%_ (gx#syntax-e _%yrest231551%_))
                          (_%$%E231600231609%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%g231598231605%_
                                    '([yhd . yrest]))
                             '#!void))
                          (_%$%K231601231615%_
                           (lambda (_%yrest231612%_ _%yhd231613%_)
                             (cons (_%f231544%_ _%xhd231597%_ _%yhd231613%_)
                                   (_%recur231548%_
                                    _%xrest231596%_
                                    _%yrest231612%_)))))
                     (if (pair? _%$%g231598231605%_)
                         (let ((_%$%hd231602231618%_
                                (##car _%$%g231598231605%_))
                               (_%$%tl231603231620%_
                                (##cdr _%$%g231598231605%_)))
                           (let* ((_%yhd231623%_ _%$%hd231602231618%_)
                                  (_%yrest231625%_ _%$%tl231603231620%_))
                             (_%$%K231601231615%_
                              _%yrest231625%_
                              _%yhd231623%_)))
                         (_%$%E231600231609%_)))))
                (_%$%K231557231590%_
                 (lambda ()
                   (let* ((_%$%yrest231574231579%_ _%yrest231551%_)
                          (_%$%E231576231583%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%yrest231574231579%_
                                    '((? (not stx-null?))))
                             '#!void))
                          (_%$%K231577231587%_
                           (lambda ()
                             (_%f231544%_ _%xrest231550%_ _%yrest231551%_))))
                     (if (gx#stx-null? _%$%yrest231574231579%_)
                         (_%$%E231576231583%_)
                         (_%$%K231577231587%_))))))
            (let ((_%$%try-match231554231593%_
                   (lambda ()
                     (if (null? _%$%g231552231562%_)
                         (_%$%else231555231570%_)
                         (_%$%K231557231590%_)))))
              (if (pair? _%$%g231552231562%_)
                  (let ((_%$%tl231560231632%_ (##cdr _%$%g231552231562%_))
                        (_%$%hd231559231630%_ (##car _%$%g231552231562%_)))
                    (let ((_%xhd231635%_ _%$%hd231559231630%_)
                          (_%xrest231637%_ _%$%tl231560231632%_))
                      (_%$%K231558231627%_ _%xrest231637%_ _%xhd231635%_)))
                  (_%$%try-match231554231593%_))))))))
  (define gx#stx-andmap
    (lambda (_%f231494%_ _%stx231495%_)
      (if (procedure? _%f231494%_)
          '#!void
          (error '"expected procedure" _%f231494%_))
      (let _%lp231497%_ ((_%rest231499%_ _%stx231495%_))
        (let* ((_%$%g231500231510%_ (gx#syntax-e _%rest231499%_))
               (_%$%else231503231518%_
                (lambda () (_%f231494%_ _%rest231499%_))))
          (let ((_%$%K231506231532%_
                 (lambda (_%rest231529%_ _%hd231530%_)
                   (if (_%f231494%_ _%hd231530%_)
                       (_%lp231497%_ _%rest231529%_)
                       '#f)))
                (_%$%K231505231523%_ (lambda () '#t)))
            (let ((_%$%try-match231502231526%_
                   (lambda ()
                     (if (null? _%$%g231500231510%_)
                         (_%$%K231505231523%_)
                         (_%$%else231503231518%_)))))
              (if (pair? _%$%g231500231510%_)
                  (let ((_%$%tl231508231537%_ (##cdr _%$%g231500231510%_))
                        (_%$%hd231507231535%_ (##car _%$%g231500231510%_)))
                    (let ((_%hd231540%_ _%$%hd231507231535%_)
                          (_%rest231542%_ _%$%tl231508231537%_))
                      (_%$%K231506231532%_ _%rest231542%_ _%hd231540%_)))
                  (_%$%try-match231502231526%_))))))))
  (define gx#stx-ormap
    (lambda (_%f231441%_ _%stx231442%_)
      (if (procedure? _%f231441%_)
          '#!void
          (error '"expected procedure" _%f231441%_))
      (let _%lp231444%_ ((_%rest231446%_ _%stx231442%_))
        (let* ((_%$%g231447231457%_ (gx#syntax-e _%rest231446%_))
               (_%$%else231450231465%_
                (lambda () (_%f231441%_ _%rest231446%_))))
          (let ((_%$%K231453231482%_
                 (lambda (_%rest231476%_ _%hd231477%_)
                   (let ((_%$e231479%_ (_%f231441%_ _%hd231477%_)))
                     (if _%$e231479%_
                         _%$e231479%_
                         (_%lp231444%_ _%rest231476%_)))))
                (_%$%K231452231470%_ (lambda () '#f)))
            (let ((_%$%try-match231449231473%_
                   (lambda ()
                     (if (null? _%$%g231447231457%_)
                         (_%$%K231452231470%_)
                         (_%$%else231450231465%_)))))
              (if (pair? _%$%g231447231457%_)
                  (let ((_%$%tl231455231487%_ (##cdr _%$%g231447231457%_))
                        (_%$%hd231454231485%_ (##car _%$%g231447231457%_)))
                    (let ((_%hd231490%_ _%$%hd231454231485%_)
                          (_%rest231492%_ _%$%tl231455231487%_))
                      (_%$%K231453231482%_ _%rest231492%_ _%hd231490%_)))
                  (_%$%try-match231449231473%_))))))))
  (define gx#stx-foldl
    (lambda (_%f231389%_ _%iv231390%_ _%stx231391%_)
      (if (procedure? _%f231389%_)
          '#!void
          (error '"expected procedure" _%f231389%_))
      (let _%lp231393%_ ((_%r231395%_ _%iv231390%_)
                         (_%rest231396%_ _%stx231391%_))
        (let* ((_%$%g231397231407%_ (gx#syntax-e _%rest231396%_))
               (_%$%else231400231415%_
                (lambda () (_%f231389%_ _%rest231396%_ _%r231395%_))))
          (let ((_%$%K231403231429%_
                 (lambda (_%rest231426%_ _%hd231427%_)
                   (_%lp231393%_
                    (_%f231389%_ _%hd231427%_ _%r231395%_)
                    _%rest231426%_)))
                (_%$%K231402231420%_ (lambda () _%r231395%_)))
            (let ((_%$%try-match231399231423%_
                   (lambda ()
                     (if (null? _%$%g231397231407%_)
                         (_%$%K231402231420%_)
                         (_%$%else231400231415%_)))))
              (if (pair? _%$%g231397231407%_)
                  (let ((_%$%tl231405231434%_ (##cdr _%$%g231397231407%_))
                        (_%$%hd231404231432%_ (##car _%$%g231397231407%_)))
                    (let ((_%hd231437%_ _%$%hd231404231432%_)
                          (_%rest231439%_ _%$%tl231405231434%_))
                      (_%$%K231403231429%_ _%rest231439%_ _%hd231437%_)))
                  (_%$%try-match231399231423%_))))))))
  (define gx#stx-foldr
    (lambda (_%f231338%_ _%iv231339%_ _%stx231340%_)
      (if (procedure? _%f231338%_)
          '#!void
          (error '"expected procedure" _%f231338%_))
      (let _%recur231342%_ ((_%rest231344%_ _%stx231340%_))
        (let* ((_%$%g231345231355%_ (gx#syntax-e _%rest231344%_))
               (_%$%else231348231363%_
                (lambda () (_%f231338%_ _%rest231344%_ _%iv231339%_))))
          (let ((_%$%K231351231377%_
                 (lambda (_%rest231374%_ _%hd231375%_)
                   (_%f231338%_
                    _%hd231375%_
                    (_%recur231342%_ _%rest231374%_))))
                (_%$%K231350231368%_ (lambda () _%iv231339%_)))
            (let ((_%$%try-match231347231371%_
                   (lambda ()
                     (if (null? _%$%g231345231355%_)
                         (_%$%K231350231368%_)
                         (_%$%else231348231363%_)))))
              (if (pair? _%$%g231345231355%_)
                  (let ((_%$%tl231353231382%_ (##cdr _%$%g231345231355%_))
                        (_%$%hd231352231380%_ (##car _%$%g231345231355%_)))
                    (let ((_%hd231385%_ _%$%hd231352231380%_)
                          (_%rest231387%_ _%$%tl231353231382%_))
                      (_%$%K231351231377%_ _%rest231387%_ _%hd231385%_)))
                  (_%$%try-match231347231371%_))))))))
  (define gx#stx-reverse
    (lambda (_%stx231336%_) (gx#stx-foldl cons '() _%stx231336%_)))
  (define gx#stx-last
    (lambda (_%stx231297%_)
      (let _%lp231299%_ ((_%rest231301%_ _%stx231297%_))
        (let* ((_%$%g231302231310%_ (gx#syntax-e _%rest231301%_))
               (_%$%else231304231318%_ (lambda () _%rest231301%_))
               (_%$%K231306231324%_
                (lambda (_%rest231321%_ _%hd231322%_)
                  (if (gx#stx-null? _%rest231321%_)
                      _%hd231322%_
                      (_%lp231299%_ _%rest231321%_)))))
          (if (pair? _%$%g231302231310%_)
              (let ((_%$%hd231307231327%_ (##car _%$%g231302231310%_))
                    (_%$%tl231308231329%_ (##cdr _%$%g231302231310%_)))
                (let* ((_%hd231332%_ _%$%hd231307231327%_)
                       (_%rest231334%_ _%$%tl231308231329%_))
                  (_%$%K231306231324%_ _%rest231334%_ _%hd231332%_)))
              (_%$%else231304231318%_))))))
  (define gx#stx-last-pair
    (lambda (_%stx231268%_)
      (let _%lp231270%_ ((_%hd231272%_ _%stx231268%_))
        (let* ((_%$%g231273231280%_ (gx#syntax-e _%hd231272%_))
               (_%$%E231275231284%_
                (lambda ()
                  (error '"No clause matching"
                         _%$%g231273231280%_
                         '([_ . rest]))
                  '#!void))
               (_%$%K231276231289%_
                (lambda (_%rest231287%_)
                  (if (gx#stx-pair? _%rest231287%_)
                      (_%lp231270%_ _%rest231287%_)
                      _%hd231272%_))))
          (if (pair? _%$%g231273231280%_)
              (let* ((_%$%tl231278231292%_ (##cdr _%$%g231273231280%_))
                     (_%rest231295%_ _%$%tl231278231292%_))
                (_%$%K231276231289%_ _%rest231295%_))
              (_%$%E231275231284%_))))))
  (define gx#stx-list-tail
    (lambda (_%stx231237%_ _%k231238%_)
      (let _%lp231240%_ ((_%rest231242%_ _%stx231237%_)
                         (_%k231243%_ _%k231238%_))
        (if (fxpositive? _%k231243%_)
            (let* ((_%$%g231244231251%_ (gx#syntax-e _%rest231242%_))
                   (_%$%E231246231255%_
                    (lambda ()
                      (error '"No clause matching"
                             _%$%g231244231251%_
                             '([_ . rest]))
                      '#!void))
                   (_%$%K231247231260%_
                    (lambda (_%rest231258%_)
                      (_%lp231240%_ _%rest231258%_ (fx- _%k231243%_ '1)))))
              (if (pair? _%$%g231244231251%_)
                  (let* ((_%$%tl231249231263%_ (##cdr _%$%g231244231251%_))
                         (_%rest231266%_ _%$%tl231249231263%_))
                    (_%$%K231247231260%_ _%rest231266%_))
                  (_%$%E231246231255%_)))
            _%rest231242%_))))
  (define gx#stx-list-ref
    (lambda (_%stx231234%_ _%k231235%_)
      (gx#stx-car (gx#stx-list-tail _%stx231234%_ _%k231235%_))))
  (define gx#stx-plist?__%
    (lambda (_%stx231146%_ _%key?231147%_)
      (if (procedure? _%key?231147%_)
          '#!void
          (error '"expected procedure" _%key?231147%_))
      (let _%lp231149%_ ((_%rest231151%_ _%stx231146%_))
        (let* ((_%$%g231152231162%_ (gx#stx-e _%rest231151%_))
               (_%$%else231155231170%_ (lambda () '#f)))
          (let ((_%$%K231158231212%_
                 (lambda (_%rest231181%_ _%hd231182%_)
                   (if (_%key?231147%_ _%hd231182%_)
                       (let* ((_%$%g231183231191%_ (gx#stx-e _%rest231181%_))
                              (_%$%else231185231199%_ (lambda () '#f))
                              (_%$%K231187231204%_
                               (lambda (_%rest231202%_)
                                 (_%lp231149%_ _%rest231202%_))))
                         (if (pair? _%$%g231183231191%_)
                             (let* ((_%$%tl231189231207%_
                                     (##cdr _%$%g231183231191%_))
                                    (_%rest231210%_ _%$%tl231189231207%_))
                               (_%lp231149%_ _%rest231210%_))
                             (_%$%else231185231199%_)))
                       '#f)))
                (_%$%K231157231175%_ (lambda () '#t)))
            (let ((_%$%try-match231154231178%_
                   (lambda ()
                     (if (null? _%$%g231152231162%_)
                         (_%$%K231157231175%_)
                         (_%$%else231155231170%_)))))
              (if (pair? _%$%g231152231162%_)
                  (let ((_%$%tl231160231217%_ (##cdr _%$%g231152231162%_))
                        (_%$%hd231159231215%_ (##car _%$%g231152231162%_)))
                    (let ((_%hd231220%_ _%$%hd231159231215%_)
                          (_%rest231222%_ _%$%tl231160231217%_))
                      (_%$%K231158231212%_ _%rest231222%_ _%hd231220%_)))
                  (_%$%try-match231154231178%_))))))))
  (define gx#stx-plist?__0
    (lambda (_%stx231227%_)
      (let ((_%key?231229%_ gx#stx-keyword?))
        (gx#stx-plist?__% _%stx231227%_ _%key?231229%_))))
  (define gx#stx-plist?
    (lambda (_g232387_ #!optional (_g232388_ '#!missing-argument))
      (cond ((##eq? _g232388_ '#!missing-argument)
             (gx#stx-plist?__0 _g232387_))
            (else (gx#stx-plist?__% _g232387_ _g232388_)))))
  (define gx#stx-getq__%
    (lambda (_%key231064%_ _%stx231065%_ _%key=?231066%_)
      (if (procedure? _%key=?231066%_)
          '#!void
          (error '"expected procedure" _%key=?231066%_))
      (let _%lp231068%_ ((_%rest231070%_ _%stx231065%_))
        (let* ((_%$%g231071231079%_ (gx#syntax-e _%rest231070%_))
               (_%$%else231073231087%_ (lambda () '#f))
               (_%$%K231075231121%_
                (lambda (_%rest231090%_ _%hd231091%_)
                  (let* ((_%$%g231092231099%_ (gx#syntax-e _%rest231090%_))
                         (_%$%E231094231103%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%g231092231099%_
                                   '([val . rest]))
                            '#!void))
                         (_%$%K231095231109%_
                          (lambda (_%rest231106%_ _%val231107%_)
                            (if (_%key=?231066%_ _%hd231091%_ _%key231064%_)
                                _%val231107%_
                                (_%lp231068%_ _%rest231106%_)))))
                    (if (pair? _%$%g231092231099%_)
                        (let ((_%$%hd231096231112%_
                               (##car _%$%g231092231099%_))
                              (_%$%tl231097231114%_
                               (##cdr _%$%g231092231099%_)))
                          (let* ((_%val231117%_ _%$%hd231096231112%_)
                                 (_%rest231119%_ _%$%tl231097231114%_))
                            (_%$%K231095231109%_
                             _%rest231119%_
                             _%val231117%_)))
                        (_%$%E231094231103%_))))))
          (if (pair? _%$%g231071231079%_)
              (let ((_%$%hd231076231124%_ (##car _%$%g231071231079%_))
                    (_%$%tl231077231126%_ (##cdr _%$%g231071231079%_)))
                (let* ((_%hd231129%_ _%$%hd231076231124%_)
                       (_%rest231131%_ _%$%tl231077231126%_))
                  (_%$%K231075231121%_ _%rest231131%_ _%hd231129%_)))
              (_%$%else231073231087%_))))))
  (define gx#stx-getq__0
    (lambda (_%key231136%_ _%stx231137%_)
      (let ((_%key=?231139%_ gx#stx-eq?))
        (gx#stx-getq__% _%key231136%_ _%stx231137%_ _%key=?231139%_))))
  (define gx#stx-getq
    (lambda (_g232389_ _g232390_ #!optional (_g232391_ '#!missing-argument))
      (cond ((##eq? _g232391_ '#!missing-argument)
             (gx#stx-getq__0 _g232389_ _g232390_))
            (else (gx#stx-getq__% _g232389_ _g232390_ _g232391_)))))
  (define gx#stx-plist-assq__%
    (lambda (_%key230982%_ _%stx230983%_ _%key=?230984%_)
      (if (procedure? _%key=?230984%_)
          '#!void
          (error '"expected procedure" _%key=?230984%_))
      (let _%lp230986%_ ((_%rest230988%_ _%stx230983%_))
        (let* ((_%$%g230989230997%_ (gx#syntax-e _%rest230988%_))
               (_%$%else230991231005%_ (lambda () '#f))
               (_%$%K230993231039%_
                (lambda (_%rest231008%_ _%hd231009%_)
                  (let* ((_%$%g231010231017%_ (gx#syntax-e _%rest231008%_))
                         (_%$%E231012231021%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%g231010231017%_
                                   '([val . rest]))
                            '#!void))
                         (_%$%K231013231027%_
                          (lambda (_%rest231024%_ _%val231025%_)
                            (if (_%key=?230984%_ _%hd231009%_ _%key230982%_)
                                (cons _%hd231009%_ _%val231025%_)
                                (_%lp230986%_ _%rest231024%_)))))
                    (if (pair? _%$%g231010231017%_)
                        (let ((_%$%hd231014231030%_
                               (##car _%$%g231010231017%_))
                              (_%$%tl231015231032%_
                               (##cdr _%$%g231010231017%_)))
                          (let* ((_%val231035%_ _%$%hd231014231030%_)
                                 (_%rest231037%_ _%$%tl231015231032%_))
                            (_%$%K231013231027%_
                             _%rest231037%_
                             _%val231035%_)))
                        (_%$%E231012231021%_))))))
          (if (pair? _%$%g230989230997%_)
              (let ((_%$%hd230994231042%_ (##car _%$%g230989230997%_))
                    (_%$%tl230995231044%_ (##cdr _%$%g230989230997%_)))
                (let* ((_%hd231047%_ _%$%hd230994231042%_)
                       (_%rest231049%_ _%$%tl230995231044%_))
                  (_%$%K230993231039%_ _%rest231049%_ _%hd231047%_)))
              (_%$%else230991231005%_))))))
  (define gx#stx-plist-assq__0
    (lambda (_%key231054%_ _%stx231055%_)
      (let ((_%key=?231057%_ gx#stx-eq?))
        (gx#stx-plist-assq__% _%key231054%_ _%stx231055%_ _%key=?231057%_))))
  (define gx#stx-plist-assq
    (lambda (_g232392_ _g232393_ #!optional (_g232394_ '#!missing-argument))
      (cond ((##eq? _g232394_ '#!missing-argument)
             (gx#stx-plist-assq__0 _g232392_ _g232393_))
            (else (gx#stx-plist-assq__% _g232392_ _g232393_ _g232394_))))))
