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
    (lambda _%$args229489%_ (##apply make-instance AST::t _%$args229489%_)))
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
    (lambda (_%stx229487%_)
      (if (##structure-instance-of? _%stx229487%_ 'AST::t)
          (##unchecked-structure-ref _%stx229487%_ '1 '#f '#f)
          _%stx229487%_)))
  (define AST-locat
    (lambda (_%stx229485%_)
      (if (##structure-instance-of? _%stx229485%_ 'AST::t)
          (__AST-source (##unchecked-structure-ref _%stx229485%_ '2 '#f '#f))
          '#f)))
  (define __AST-source
    (lambda (_%stx229476%_)
      (let _%lp229478%_ ((_%src229480%_ _%stx229476%_))
        (if (##structure-instance-of? _%src229480%_ 'AST::t)
            (_%lp229478%_ (##unchecked-structure-ref _%src229480%_ '2 '#f '#f))
            (if (##locat? _%src229480%_) _%src229480%_ '#f)))))
  (define __AST->datum
    (lambda (_%stx229469%_)
      (if (##structure-instance-of? _%stx229469%_ 'AST::t)
          (__AST->datum (__AST-e _%stx229469%_))
          (if (pair? _%stx229469%_)
              (cons (__AST->datum (##car _%stx229469%_))
                    (__AST->datum (##cdr _%stx229469%_)))
              (if (vector? _%stx229469%_)
                  (vector-map __AST->datum _%stx229469%_)
                  (if (box? _%stx229469%_)
                      (box (__AST->datum (unbox _%stx229469%_)))
                      _%stx229469%_))))))
  (define get-readenv
    (lambda (_%port229467%_)
      (##make-readenv
       _%port229467%_
       (current-readtable)
       __wrap-syntax
       __unwrap-syntax
       '#f
       '()
       '#f)))
  (define read-syntax__%
    (lambda (_%in229455%_)
      (let ((_%e229457%_ (##read-datum-or-eof (get-readenv _%in229455%_))))
        (if (eof-object? (__AST-e _%e229457%_))
            (__AST-e _%e229457%_)
            _%e229457%_))))
  (define read-syntax__0
    (lambda ()
      (let ((_%in229463%_ (current-input-port)))
        (read-syntax__% _%in229463%_))))
  (define read-syntax
    (lambda (#!optional (_g229494_ '#!missing-argument))
      (cond ((##eq? _g229494_ '#!missing-argument) (read-syntax__0))
            (else (read-syntax__% _g229494_)))))
  (define read-syntax-from-file
    (lambda (_%path229447%_)
      (let ((_%$e229449%_ '#f))
        (if _%$e229449%_
            _%$e229449%_
            (let ((_%r229452%_
                   (##read-all-as-a-begin-expr-from-path
                    (path-normalize _%path229447%_)
                    (current-readtable)
                    __wrap-syntax
                    __unwrap-syntax)))
              (if (vector? _%r229452%_)
                  (cdr (__AST-e (if (##fx< '1 (##vector-length _%r229452%_))
                                    (##vector-ref _%r229452%_ '1)
                                    (vector-ref _%r229452%_ '1))))
                  (error (err-code->string _%r229452%_) _%path229447%_)))))))
  (define __wrap-syntax
    (lambda (_%re229444%_ _%e229445%_)
      (if (eof-object? _%e229445%_)
          _%e229445%_
          (##structure AST::t _%e229445%_ (##readenv->locat _%re229444%_)))))
  (define __unwrap-syntax
    (lambda (_%re229441%_ _%e229442%_) (__AST-e _%e229442%_)))
  (define __pp-syntax
    (lambda (_%stx229439%_)
      (pp (__AST->datum _%stx229439%_) (current-output-port))))
  (define source-location? ##locat?)
  (define source-location-path?
    (lambda (_%obj229437%_)
      (if (source-location? _%obj229437%_)
          (string? (##locat-container _%obj229437%_))
          '#f)))
  (define source-location-path
    (lambda (_%obj229435%_)
      (if (##locat? _%obj229435%_)
          (##container->path (##locat-container _%obj229435%_))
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
    (lambda _%$args229432%_
      (##apply make-instance SyntaxError::t _%$args229432%_)))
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
    (lambda (_%self229142%_ _%port229143%_)
      (let ((_%self229153%_ _%self229142%_))
        (letrec ((_%location229166%_
                  (lambda ()
                    (letrec ((_%from-irritants229307%_
                              (lambda ()
                                (let _%lp229392%_ ((_%rest229394%_
                                                    (##unchecked-structure-ref
                                                     _%self229153%_
                                                     '3
                                                     '#f
                                                     '#f)))
                                  (let* ((_%$%rest229395229403%_
                                          _%rest229394%_)
                                         (_%$%else229397229411%_
                                          (lambda () '#f))
                                         (_%$%K229399229420%_
                                          (lambda (_%rest229414%_ _%hd229415%_)
                                            (let ((_%$e229417%_
                                                   (__AST-source
                                                    _%hd229415%_)))
                                              (if _%$e229417%_
                                                  _%$e229417%_
                                                  (_%lp229392%_
                                                   _%rest229414%_))))))
                                    (if (pair? _%$%rest229395229403%_)
                                        (let ((_%$%hd229400229423%_
                                               (##car _%$%rest229395229403%_))
                                              (_%$%tl229401229425%_
                                               (##cdr _%$%rest229395229403%_)))
                                          (let* ((_%hd229428%_
                                                  _%$%hd229400229423%_)
                                                 (_%rest229430%_
                                                  _%$%tl229401229425%_))
                                            (_%$%K229399229420%_
                                             _%rest229430%_
                                             _%hd229428%_)))
                                        (_%$%else229397229411%_))))))
                             (_%from-context229308%_
                              (lambda ()
                                (let _%lp229314%_ ((_%rest229316%_
                                                    (##unchecked-structure-ref
                                                     _%self229153%_
                                                     '4
                                                     '#f
                                                     '#f)))
                                  (let* ((_%$%rest229317229325%_
                                          _%rest229316%_)
                                         (_%$%else229319229333%_
                                          (lambda () '#f))
                                         (_%$%K229321229379%_
                                          (lambda (_%rest229336%_ _%hd229337%_)
                                            (let* ((_%$%hd229338229348%_
                                                    _%hd229337%_)
                                                   (_%$%else229340229356%_
                                                    (lambda ()
                                                      (_%lp229314%_
                                                       _%rest229336%_)))
                                                   (_%$%K229342229364%_
                                                    (lambda (_%loc229359%_)
                                                      (let ((_%$e229361%_
                                                             (__AST-source
                                                              _%loc229359%_)))
                                                        (if _%$e229361%_
                                                            _%$e229361%_
                                                            (_%lp229314%_
                                                             _%rest229336%_))))))
                                              (if (pair? _%$%hd229338229348%_)
                                                  (let ((_%$%hd229343229367%_
                                                         (##car _%$%hd229338229348%_))
                                                        (_%$%tl229344229369%_
                                                         (##cdr _%$%hd229338229348%_)))
                                                    (if (##eq? _%$%hd229343229367%_
                                                               '@)
                                                        (if (pair? _%$%tl229344229369%_)
                                                            (let ((_%$%hd229345229372%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl229344229369%_))
                          (_%$%tl229346229374%_ (##cdr _%$%tl229344229369%_)))
                      (let ((_%loc229377%_ _%$%hd229345229372%_))
                        (if (null? _%$%tl229346229374%_)
                            (_%$%K229342229364%_ _%loc229377%_)
                            (_%$%else229340229356%_))))
                    (_%$%else229340229356%_))
                (_%$%else229340229356%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%else229340229356%_))))))
                                    (if (pair? _%$%rest229317229325%_)
                                        (let ((_%$%hd229322229382%_
                                               (##car _%$%rest229317229325%_))
                                              (_%$%tl229323229384%_
                                               (##cdr _%$%rest229317229325%_)))
                                          (let* ((_%hd229387%_
                                                  _%$%hd229322229382%_)
                                                 (_%rest229389%_
                                                  _%$%tl229323229384%_))
                                            (_%$%K229321229379%_
                                             _%rest229389%_
                                             _%hd229387%_)))
                                        (_%$%else229319229333%_)))))))
                      (let ((_%$e229310%_ (_%from-irritants229307%_)))
                        (if _%$e229310%_
                            _%$e229310%_
                            (_%from-context229308%_)))))))
          (##fast-call
           call-with-parameters__1
           (lambda ()
             (newline)
             (display '"*** ERROR IN ")
             (let ((_%$e229169%_ (_%location229166%_)))
               (if _%$e229169%_
                   (let ((_%loc229172%_ _%$e229169%_))
                     (##display-locat _%loc229172%_ '#t _%port229143%_))
                   (display '"?")))
             (newline)
             (displayln
              '"--- Syntax Error: "
              (##unchecked-structure-ref _%self229153%_ '2 '#f '#f))
             (let ((_%$e229175%_
                    (##unchecked-structure-ref _%self229153%_ '4 '#f '#f)))
               (if _%$e229175%_
                   (let ((_%where229178%_ _%$e229175%_))
                     (displayln '"--- Context: ")
                     (let _%lp229180%_ ((_%rest229182%_ _%where229178%_))
                       (let* ((_%$%rest229183229191%_ _%rest229182%_)
                              (_%$%else229185229199%_ (lambda () '#!void))
                              (_%$%K229187229249%_
                               (lambda (_%rest229202%_ _%hd229203%_)
                                 (let* ((_%$%hd229204229214%_ _%hd229203%_)
                                        (_%$%else229206229222%_
                                         (lambda ()
                                           (displayln '" at " _%hd229203%_)
                                           (_%lp229180%_ _%rest229202%_)))
                                        (_%$%K229208229234%_
                                         (lambda (_%ctx229225%_)
                                           (let ((_%$e229227%_
                                                  (__AST-source
                                                   _%ctx229225%_)))
                                             (if _%$e229227%_
                                                 (let ((_%loc229230%_
                                                        _%$e229227%_))
                                                   (display '" at ")
                                                   (##display-locat
                                                    _%loc229230%_
                                                    '#t
                                                    _%port229143%_)
                                                   (newline)
                                                   (_%lp229180%_
                                                    _%rest229202%_))
                                                 (if (##structure-instance-of?
                                                      _%ctx229225%_
                                                      'AST::t)
                                                     (let ()
                                                       (display '" at ")
                                                       (__pp-syntax
                                                        _%ctx229225%_)
                                                       (_%lp229180%_
                                                        _%rest229202%_))
                                                     (_%lp229180%_
                                                      _%rest229202%_)))))))
                                   (if (pair? _%$%hd229204229214%_)
                                       (let ((_%$%hd229209229237%_
                                              (##car _%$%hd229204229214%_))
                                             (_%$%tl229210229239%_
                                              (##cdr _%$%hd229204229214%_)))
                                         (if (##eq? _%$%hd229209229237%_ '@)
                                             (if (pair? _%$%tl229210229239%_)
                                                 (let ((_%$%hd229211229242%_
                                                        (##car _%$%tl229210229239%_))
                                                       (_%$%tl229212229244%_
                                                        (##cdr _%$%tl229210229239%_)))
                                                   (let ((_%ctx229247%_
                                                          _%$%hd229211229242%_))
                                                     (if (null? _%$%tl229212229244%_)
                                                         (_%$%K229208229234%_
                                                          _%ctx229247%_)
                                                         (_%$%else229206229222%_))))
                                                 (_%$%else229206229222%_))
                                             (_%$%else229206229222%_)))
                                       (_%$%else229206229222%_))))))
                         (if (pair? _%$%rest229183229191%_)
                             (let ((_%$%hd229188229252%_
                                    (##car _%$%rest229183229191%_))
                                   (_%$%tl229189229254%_
                                    (##cdr _%$%rest229183229191%_)))
                               (let* ((_%hd229257%_ _%$%hd229188229252%_)
                                      (_%rest229259%_ _%$%tl229189229254%_))
                                 (_%$%K229187229249%_
                                  _%rest229259%_
                                  _%hd229257%_)))
                             '#!void))))
                   '#!void))
             (let* ((_%$%self.irritants229260229268%_
                     (##unchecked-structure-ref _%self229153%_ '3 '#f '#f))
                    (_%$%else229262229276%_ (lambda () '#!void))
                    (_%$%K229264229289%_
                     (lambda (_%rest229279%_ _%stx229280%_)
                       (display '"... form:   ")
                       (__pp-syntax _%stx229280%_)
                       (for-each
                        (lambda (_%detail229282%_)
                          (display '"... detail: ")
                          (##write (__AST->datum _%detail229282%_))
                          (let ((_%$e229284%_ (__AST-source _%detail229282%_)))
                            (if _%$e229284%_
                                (let ((_%loc229287%_ _%$e229284%_))
                                  (display '" at ")
                                  (##display-locat
                                   _%loc229287%_
                                   '#t
                                   _%port229143%_))
                                '#!void))
                          (newline))
                        _%rest229279%_))))
               (if (pair? _%$%self.irritants229260229268%_)
                   (let ((_%$%hd229265229292%_
                          (##car _%$%self.irritants229260229268%_))
                         (_%$%tl229266229294%_
                          (##cdr _%$%self.irritants229260229268%_)))
                     (let* ((_%stx229297%_ _%$%hd229265229292%_)
                            (_%rest229299%_ _%$%tl229266229294%_))
                       (_%$%K229264229289%_ _%rest229299%_ _%stx229297%_)))
                   '#!void))
             (if __DEBUG
                 (let ((_%$%cont229300229302%_
                        (##unchecked-structure-ref _%self229153%_ '1 '#f '#f)))
                   (if _%$%cont229300229302%_
                       (let ((_%cont229304%_ _%$%cont229300229302%_))
                         (display '"--- continuation backtrace:")
                         (newline)
                         (display-continuation-backtrace _%cont229304%_))
                       '#f))
                 '#!void))
           current-output-port
           _%port229143%_)))))
  (##fast-call
   bind-method!__%
   SyntaxError::t
   'display-exception
   SyntaxError::display-exception
   '#f)
  (let* ((_%klass229007%_ SyntaxError::t)
         (_%klass229014%_
          (let ((_%val229011%_ _%klass229007%_)) _%val229011%_)))
    (##fast-call __seal-class! _%klass229014%_))
  (define make-syntax-error
    (lambda (_%message229000%_
             _%irritants229001%_
             _%where229002%_
             _%context229003%_
             _%marks229004%_
             _%phi229005%_)
      (let ((__obj229493
             (##structure SyntaxError::t '#f '#f '#f '#f '#f '#f '#f)))
        (##unchecked-structure-set! __obj229493 _%message229000%_ '2 '#f '#f)
        (##unchecked-structure-set! __obj229493 _%irritants229001%_ '3 '#f '#f)
        (##unchecked-structure-set! __obj229493 _%where229002%_ '4 '#f '#f)
        (##unchecked-structure-set! __obj229493 _%context229003%_ '5 '#f '#f)
        (##unchecked-structure-set! __obj229493 _%marks229004%_ '7 '#f '#f)
        (##unchecked-structure-set! __obj229493 _%phi229005%_ '6 '#f '#f)
        __obj229493)))
  (define syntax-error? SyntaxError?))
