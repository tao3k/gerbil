(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define AST::t
    (##fast-call
     make-class-type
     'AST::t
     'syntax
     (list)
     '(e source)
     (cons (cons 'struct: '#t) '((print: e)))
     '#f))
  (define AST? (##fast-call __make-class-predicate AST::t))
  (define make-AST
    (lambda _%$args228726%_ (##apply make-instance AST::t _%$args228726%_)))
  (define AST-e (##fast-call __make-class-slot-accessor AST::t 'e))
  (define AST-source (##fast-call __make-class-slot-accessor AST::t 'source))
  (define AST-e-set! (##fast-call __make-class-slot-mutator AST::t 'e))
  (define AST-source-set!
    (##fast-call __make-class-slot-mutator AST::t 'source))
  (define &AST-e (##fast-call __make-class-slot-unchecked-accessor AST::t 'e))
  (define &AST-source
    (##fast-call __make-class-slot-unchecked-accessor AST::t 'source))
  (define &AST-e-set!
    (##fast-call __make-class-slot-unchecked-mutator AST::t 'e))
  (define &AST-source-set!
    (##fast-call __make-class-slot-unchecked-mutator AST::t 'source))
  (define __AST-e
    (lambda (_%stx228724%_)
      (if (##structure-instance-of? _%stx228724%_ 'AST::t)
          (##unchecked-structure-ref _%stx228724%_ '1 '#f '#f)
          _%stx228724%_)))
  (define AST-locat
    (lambda (_%stx228722%_)
      (if (##structure-instance-of? _%stx228722%_ 'AST::t)
          (__AST-source (##unchecked-structure-ref _%stx228722%_ '2 '#f '#f))
          '#f)))
  (define __AST-source
    (lambda (_%stx228713%_)
      (let _%lp228715%_ ((_%src228717%_ _%stx228713%_))
        (if (##structure-instance-of? _%src228717%_ 'AST::t)
            (_%lp228715%_ (##unchecked-structure-ref _%src228717%_ '2 '#f '#f))
            (if (##locat? _%src228717%_) _%src228717%_ '#f)))))
  (define __AST->datum
    (lambda (_%stx228706%_)
      (if (##structure-instance-of? _%stx228706%_ 'AST::t)
          (__AST->datum (__AST-e _%stx228706%_))
          (if (pair? _%stx228706%_)
              (cons (__AST->datum (##car _%stx228706%_))
                    (__AST->datum (##cdr _%stx228706%_)))
              (if (vector? _%stx228706%_)
                  (vector-map __AST->datum _%stx228706%_)
                  (if (box? _%stx228706%_)
                      (box (__AST->datum (unbox _%stx228706%_)))
                      _%stx228706%_))))))
  (define get-readenv
    (lambda (_%port228704%_)
      (##make-readenv
       _%port228704%_
       (current-readtable)
       __wrap-syntax
       __unwrap-syntax
       '#f
       '()
       '#f)))
  (define read-syntax__%
    (lambda (_%in228692%_)
      (let ((_%e228694%_ (##read-datum-or-eof (get-readenv _%in228692%_))))
        (if (eof-object? (__AST-e _%e228694%_))
            (__AST-e _%e228694%_)
            _%e228694%_))))
  (define read-syntax__0
    (lambda ()
      (let ((_%in228700%_ (current-input-port)))
        (read-syntax__% _%in228700%_))))
  (define read-syntax
    (lambda (#!optional (_g228731_ '#!missing-argument))
      (cond ((##eq? _g228731_ '#!missing-argument) (read-syntax__0))
            (else (read-syntax__% _g228731_)))))
  (define read-syntax-from-file
    (lambda (_%path228687%_)
      (let ((_%r228689%_
             (##read-all-as-a-begin-expr-from-path
              (path-normalize _%path228687%_)
              (current-readtable)
              __wrap-syntax
              __unwrap-syntax)))
        (if (vector? _%r228689%_)
            (cdr (__AST-e (if (##fx< '1 (##vector-length _%r228689%_))
                              (##vector-ref _%r228689%_ '1)
                              (vector-ref _%r228689%_ '1))))
            (error (err-code->string _%r228689%_) _%path228687%_)))))
  (define __wrap-syntax
    (lambda (_%re228684%_ _%e228685%_)
      (if (eof-object? _%e228685%_)
          _%e228685%_
          (##structure AST::t _%e228685%_ (##readenv->locat _%re228684%_)))))
  (define __unwrap-syntax
    (lambda (_%re228681%_ _%e228682%_) (__AST-e _%e228682%_)))
  (define __pp-syntax
    (lambda (_%stx228679%_) (pp (__AST->datum _%stx228679%_))))
  (define source-location? ##locat?)
  (define source-location-path?
    (lambda (_%obj228677%_)
      (if (source-location? _%obj228677%_)
          (string? (##locat-container _%obj228677%_))
          '#f)))
  (define source-location-path
    (lambda (_%obj228675%_)
      (if (##locat? _%obj228675%_)
          (##container->path (##locat-container _%obj228675%_))
          '#f)))
  (define SyntaxError::t
    (##fast-call
     make-class-type
     'SyntaxError::t
     'SyntaxError
     (list Exception::t StackTrace::t)
     '(message irritants where context phi marks)
     (cons (cons 'final: '#t) '())
     '#f))
  (define SyntaxError? (##fast-call __make-class-predicate SyntaxError::t))
  (define make-SyntaxError
    (lambda _%$args228672%_
      (##apply make-instance SyntaxError::t _%$args228672%_)))
  (define SyntaxError-message
    (##fast-call __make-class-slot-accessor SyntaxError::t 'message))
  (define SyntaxError-irritants
    (##fast-call __make-class-slot-accessor SyntaxError::t 'irritants))
  (define SyntaxError-where
    (##fast-call __make-class-slot-accessor SyntaxError::t 'where))
  (define SyntaxError-context
    (##fast-call __make-class-slot-accessor SyntaxError::t 'context))
  (define SyntaxError-phi
    (##fast-call __make-class-slot-accessor SyntaxError::t 'phi))
  (define SyntaxError-marks
    (##fast-call __make-class-slot-accessor SyntaxError::t 'marks))
  (define SyntaxError-continuation
    (##fast-call __make-class-slot-accessor SyntaxError::t 'continuation))
  (define SyntaxError-message-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'message))
  (define SyntaxError-irritants-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'irritants))
  (define SyntaxError-where-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'where))
  (define SyntaxError-context-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'context))
  (define SyntaxError-phi-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'phi))
  (define SyntaxError-marks-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'marks))
  (define SyntaxError-continuation-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'continuation))
  (define &SyntaxError-message
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'message))
  (define &SyntaxError-irritants
    (##fast-call
     __make-class-slot-unchecked-accessor
     SyntaxError::t
     'irritants))
  (define &SyntaxError-where
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'where))
  (define &SyntaxError-context
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'context))
  (define &SyntaxError-phi
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'phi))
  (define &SyntaxError-marks
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'marks))
  (define &SyntaxError-continuation
    (##fast-call
     __make-class-slot-unchecked-accessor
     SyntaxError::t
     'continuation))
  (define &SyntaxError-message-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'message))
  (define &SyntaxError-irritants-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     SyntaxError::t
     'irritants))
  (define &SyntaxError-where-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'where))
  (define &SyntaxError-context-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'context))
  (define &SyntaxError-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'phi))
  (define &SyntaxError-marks-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'marks))
  (define &SyntaxError-continuation-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     SyntaxError::t
     'continuation))
  (define SyntaxError::display-exception
    (lambda (_%self228382%_ _%port228383%_)
      (let ((_%self228393%_ _%self228382%_))
        (letrec ((_%location228406%_
                  (lambda ()
                    (letrec ((_%from-irritants228547%_
                              (lambda ()
                                (let _%lp228632%_ ((_%rest228634%_
                                                    (##unchecked-structure-ref
                                                     _%self228393%_
                                                     '3
                                                     '#f
                                                     '#f)))
                                  (let* ((_%$%rest228635228643%_
                                          _%rest228634%_)
                                         (_%$%else228637228651%_
                                          (lambda () '#f))
                                         (_%$%K228639228660%_
                                          (lambda (_%rest228654%_ _%hd228655%_)
                                            (let ((_%$e228657%_
                                                   (__AST-source
                                                    _%hd228655%_)))
                                              (if _%$e228657%_
                                                  _%$e228657%_
                                                  (_%lp228632%_
                                                   _%rest228654%_))))))
                                    (if (pair? _%$%rest228635228643%_)
                                        (let ((_%$%hd228640228663%_
                                               (##car _%$%rest228635228643%_))
                                              (_%$%tl228641228665%_
                                               (##cdr _%$%rest228635228643%_)))
                                          (let* ((_%hd228668%_
                                                  _%$%hd228640228663%_)
                                                 (_%rest228670%_
                                                  _%$%tl228641228665%_))
                                            (_%$%K228639228660%_
                                             _%rest228670%_
                                             _%hd228668%_)))
                                        (_%$%else228637228651%_))))))
                             (_%from-context228548%_
                              (lambda ()
                                (let _%lp228554%_ ((_%rest228556%_
                                                    (##unchecked-structure-ref
                                                     _%self228393%_
                                                     '4
                                                     '#f
                                                     '#f)))
                                  (let* ((_%$%rest228557228565%_
                                          _%rest228556%_)
                                         (_%$%else228559228573%_
                                          (lambda () '#f))
                                         (_%$%K228561228619%_
                                          (lambda (_%rest228576%_ _%hd228577%_)
                                            (let* ((_%$%hd228578228588%_
                                                    _%hd228577%_)
                                                   (_%$%else228580228596%_
                                                    (lambda ()
                                                      (_%lp228554%_
                                                       _%rest228576%_)))
                                                   (_%$%K228582228604%_
                                                    (lambda (_%loc228599%_)
                                                      (let ((_%$e228601%_
                                                             (__AST-source
                                                              _%loc228599%_)))
                                                        (if _%$e228601%_
                                                            _%$e228601%_
                                                            (_%lp228554%_
                                                             _%rest228576%_))))))
                                              (if (pair? _%$%hd228578228588%_)
                                                  (let ((_%$%hd228583228607%_
                                                         (##car _%$%hd228578228588%_))
                                                        (_%$%tl228584228609%_
                                                         (##cdr _%$%hd228578228588%_)))
                                                    (if (##eq? _%$%hd228583228607%_
                                                               '@)
                                                        (if (pair? _%$%tl228584228609%_)
                                                            (let ((_%$%hd228585228612%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl228584228609%_))
                          (_%$%tl228586228614%_ (##cdr _%$%tl228584228609%_)))
                      (let ((_%loc228617%_ _%$%hd228585228612%_))
                        (if (null? _%$%tl228586228614%_)
                            (_%$%K228582228604%_ _%loc228617%_)
                            (_%$%else228580228596%_))))
                    (_%$%else228580228596%_))
                (_%$%else228580228596%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%else228580228596%_))))))
                                    (if (pair? _%$%rest228557228565%_)
                                        (let ((_%$%hd228562228622%_
                                               (##car _%$%rest228557228565%_))
                                              (_%$%tl228563228624%_
                                               (##cdr _%$%rest228557228565%_)))
                                          (let* ((_%hd228627%_
                                                  _%$%hd228562228622%_)
                                                 (_%rest228629%_
                                                  _%$%tl228563228624%_))
                                            (_%$%K228561228619%_
                                             _%rest228629%_
                                             _%hd228627%_)))
                                        (_%$%else228559228573%_)))))))
                      (let ((_%$e228550%_ (_%from-irritants228547%_)))
                        (if _%$e228550%_
                            _%$e228550%_
                            (_%from-context228548%_)))))))
          (##fast-call
           call-with-parameters__1
           (lambda ()
             (newline)
             (display '"*** ERROR IN ")
             (let ((_%$e228409%_ (_%location228406%_)))
               (if _%$e228409%_
                   (let ((_%loc228412%_ _%$e228409%_))
                     (##display-locat _%loc228412%_ '#t _%port228383%_))
                   (display '"?")))
             (newline)
             (displayln
              '"--- Syntax Error: "
              (##unchecked-structure-ref _%self228393%_ '2 '#f '#f))
             (let ((_%$e228415%_
                    (##unchecked-structure-ref _%self228393%_ '4 '#f '#f)))
               (if _%$e228415%_
                   (let ((_%where228418%_ _%$e228415%_))
                     (displayln '"--- Context: ")
                     (let _%lp228420%_ ((_%rest228422%_ _%where228418%_))
                       (let* ((_%$%rest228423228431%_ _%rest228422%_)
                              (_%$%else228425228439%_ (lambda () '#!void))
                              (_%$%K228427228489%_
                               (lambda (_%rest228442%_ _%hd228443%_)
                                 (let* ((_%$%hd228444228454%_ _%hd228443%_)
                                        (_%$%else228446228462%_
                                         (lambda ()
                                           (displayln '" at " _%hd228443%_)
                                           (_%lp228420%_ _%rest228442%_)))
                                        (_%$%K228448228474%_
                                         (lambda (_%ctx228465%_)
                                           (let ((_%$e228467%_
                                                  (__AST-source
                                                   _%ctx228465%_)))
                                             (if _%$e228467%_
                                                 (let ((_%loc228470%_
                                                        _%$e228467%_))
                                                   (display '" at ")
                                                   (##display-locat
                                                    _%loc228470%_
                                                    '#t
                                                    _%port228383%_)
                                                   (newline)
                                                   (_%lp228420%_
                                                    _%rest228442%_))
                                                 (if (##structure-instance-of?
                                                      _%ctx228465%_
                                                      'AST::t)
                                                     (let ()
                                                       (display '" at ")
                                                       (__pp-syntax
                                                        _%ctx228465%_)
                                                       (_%lp228420%_
                                                        _%rest228442%_))
                                                     (_%lp228420%_
                                                      _%rest228442%_)))))))
                                   (if (pair? _%$%hd228444228454%_)
                                       (let ((_%$%hd228449228477%_
                                              (##car _%$%hd228444228454%_))
                                             (_%$%tl228450228479%_
                                              (##cdr _%$%hd228444228454%_)))
                                         (if (##eq? _%$%hd228449228477%_ '@)
                                             (if (pair? _%$%tl228450228479%_)
                                                 (let ((_%$%hd228451228482%_
                                                        (##car _%$%tl228450228479%_))
                                                       (_%$%tl228452228484%_
                                                        (##cdr _%$%tl228450228479%_)))
                                                   (let ((_%ctx228487%_
                                                          _%$%hd228451228482%_))
                                                     (if (null? _%$%tl228452228484%_)
                                                         (_%$%K228448228474%_
                                                          _%ctx228487%_)
                                                         (_%$%else228446228462%_))))
                                                 (_%$%else228446228462%_))
                                             (_%$%else228446228462%_)))
                                       (_%$%else228446228462%_))))))
                         (if (pair? _%$%rest228423228431%_)
                             (let ((_%$%hd228428228492%_
                                    (##car _%$%rest228423228431%_))
                                   (_%$%tl228429228494%_
                                    (##cdr _%$%rest228423228431%_)))
                               (let* ((_%hd228497%_ _%$%hd228428228492%_)
                                      (_%rest228499%_ _%$%tl228429228494%_))
                                 (_%$%K228427228489%_
                                  _%rest228499%_
                                  _%hd228497%_)))
                             '#!void))))
                   '#!void))
             (let* ((_%$%self.irritants228500228508%_
                     (##unchecked-structure-ref _%self228393%_ '3 '#f '#f))
                    (_%$%else228502228516%_ (lambda () '#!void))
                    (_%$%K228504228529%_
                     (lambda (_%rest228519%_ _%stx228520%_)
                       (display '"... form:   ")
                       (__pp-syntax _%stx228520%_)
                       (for-each
                        (lambda (_%detail228522%_)
                          (display '"... detail: ")
                          (##write (__AST->datum _%detail228522%_))
                          (let ((_%$e228524%_ (__AST-source _%detail228522%_)))
                            (if _%$e228524%_
                                (let ((_%loc228527%_ _%$e228524%_))
                                  (display '" at ")
                                  (##display-locat
                                   _%loc228527%_
                                   '#t
                                   _%port228383%_))
                                '#!void))
                          (newline))
                        _%rest228519%_))))
               (if (pair? _%$%self.irritants228500228508%_)
                   (let ((_%$%hd228505228532%_
                          (##car _%$%self.irritants228500228508%_))
                         (_%$%tl228506228534%_
                          (##cdr _%$%self.irritants228500228508%_)))
                     (let* ((_%stx228537%_ _%$%hd228505228532%_)
                            (_%rest228539%_ _%$%tl228506228534%_))
                       (_%$%K228504228529%_ _%rest228539%_ _%stx228537%_)))
                   '#!void))
             (if __DEBUG
                 (let ((_%$%cont228540228542%_
                        (##unchecked-structure-ref _%self228393%_ '1 '#f '#f)))
                   (if _%$%cont228540228542%_
                       (let ((_%cont228544%_ _%$%cont228540228542%_))
                         (display '"--- continuation backtrace:")
                         (newline)
                         (display-continuation-backtrace _%cont228544%_))
                       '#f))
                 '#!void))
           current-output-port
           _%port228383%_)))))
  (##fast-call
   bind-method!__%
   SyntaxError::t
   'display-exception
   SyntaxError::display-exception
   '#f)
  (let* ((_%klass228246%_ SyntaxError::t)
         (_%klass228253%_
          (let ((_%val228250%_ _%klass228246%_)) _%val228250%_)))
    (##fast-call __seal-class! _%klass228253%_))
  (define make-syntax-error
    (lambda (_%message228239%_
             _%irritants228240%_
             _%where228241%_
             _%context228242%_
             _%marks228243%_
             _%phi228244%_)
      (let ((__obj228730
             (##structure SyntaxError::t '#f '#f '#f '#f '#f '#f '#f)))
        (##unchecked-structure-set! __obj228730 _%message228239%_ '2 '#f '#f)
        (##unchecked-structure-set! __obj228730 _%irritants228240%_ '3 '#f '#f)
        (##unchecked-structure-set! __obj228730 _%where228241%_ '4 '#f '#f)
        (##unchecked-structure-set! __obj228730 _%context228242%_ '5 '#f '#f)
        (##unchecked-structure-set! __obj228730 _%marks228243%_ '7 '#f '#f)
        (##unchecked-structure-set! __obj228730 _%phi228244%_ '6 '#f '#f)
        __obj228730)))
  (define syntax-error? SyntaxError?))
