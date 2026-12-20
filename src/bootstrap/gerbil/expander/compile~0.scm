(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#core-compile-top-syntax
    (lambda (_%stx246597%_)
      (let* ((_%$%e246598246605%_ _%stx246597%_)
             (_%$%E246600246609%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246598246605%_)))
             (_%$%E246599246623%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246598246605%_)
                    (let ((_%$%e246601246613%_
                           (##fast-call gx#syntax-e _%$%e246598246605%_)))
                      (let ((_%$%hd246602246616%_ (##car _%$%e246601246613%_))
                            (_%$%tl246603246618%_ (##cdr _%$%e246601246613%_)))
                        (let* ((_%form246621%_ _%$%hd246602246616%_)
                               (__self246626
                                (##fast-call
                                 gx#syntax-local-e__0
                                 _%form246621%_))
                               (__method246627
                                (##fast-call
                                 method-ref
                                 __self246626
                                 'compile-top-syntax)))
                          (if __method246627
                              (__method246627 __self246626 _%stx246597%_)
                              (begin
                                (error '"Missing method"
                                       __self246626
                                       'compile-top-syntax)
                                '#!void)))))
                    (_%$%E246600246609%_)))))
        (_%$%E246599246623%_))))
  (define gx#core-expander::compile-top-syntax
    (lambda (_%self246537%_ _%stx246538%_)
      (let* ((_%self246548%_ _%self246537%_)
             (_%$%self246559246567%_ _%self246548%_)
             (_%$%E246561246570%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self246559246567%_
                       '((core-expander _ _ K)))
                '#!void))
             (_%$%K246562246583%_
              (lambda (_%K246573%_)
                (let ((_%$e246575%_ (##fast-call gx#stx-source _%stx246538%_)))
                  (if _%$e246575%_
                      (##fast-call
                       gx#stx-wrap-source
                       (_%K246573%_ _%stx246538%_)
                       _%$e246575%_)
                      (_%K246573%_ _%stx246538%_)))))
             (_%$%e246563246586%_
              (##unchecked-structure-ref _%$%self246559246567%_ '1 '#f '#f))
             (_%$%e246564246589%_
              (##unchecked-structure-ref _%$%self246559246567%_ '2 '#f '#f))
             (_%$%e246565246592%_
              (##unchecked-structure-ref _%$%self246559246567%_ '3 '#f '#f))
             (_%K246595%_ _%$%e246565246592%_))
        (_%$%K246562246583%_ _%K246595%_))))
  (##fast-call
   bind-method!__%
   gx#core-expander::t
   'compile-top-syntax
   gx#core-expander::compile-top-syntax
   '#f)
  (define gx#core-compile-top-error
    (lambda (_%stx246412%_)
      (gx#raise-syntax-error 'compile '"Cannot compile form" _%stx246412%_)))
  (define gx#core-compile-top-begin%
    (lambda (_%stx246382%_)
      (let* ((_%$%e246383246390%_ _%stx246382%_)
             (_%$%E246385246394%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246383246390%_)))
             (_%$%E246384246408%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246383246390%_)
                    (let ((_%$%e246386246398%_
                           (##fast-call gx#syntax-e _%$%e246383246390%_)))
                      (let ((_%$%hd246387246401%_ (##car _%$%e246386246398%_))
                            (_%$%tl246388246403%_ (##cdr _%$%e246386246398%_)))
                        (let ((_%body246406%_ _%$%tl246388246403%_))
                          (cons '%#begin
                                (##fast-call
                                 gx#stx-map1
                                 gx#core-compile-top-syntax
                                 _%body246406%_)))))
                    (_%$%E246385246394%_)))))
        (_%$%E246384246408%_))))
  (define gx#core-compile-top-begin-syntax%
    (lambda (_%stx246351%_)
      (let* ((_%$%e246352246359%_ _%stx246351%_)
             (_%$%E246354246363%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246352246359%_)))
             (_%$%E246353246378%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246352246359%_)
                    (let ((_%$%e246355246367%_
                           (##fast-call gx#syntax-e _%$%e246352246359%_)))
                      (let ((_%$%hd246356246370%_ (##car _%$%e246355246367%_))
                            (_%$%tl246357246372%_ (##cdr _%$%e246355246367%_)))
                        (let ((_%body246375%_ _%$%tl246357246372%_))
                          (cons '%#begin-syntax
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda ()
                                   (##fast-call
                                    gx#stx-map1
                                    gx#core-compile-top-syntax
                                    _%body246375%_))
                                 gx#current-expander-phi
                                 (fx+ (gx#current-expander-phi) '1))))))
                    (_%$%E246354246363%_)))))
        (_%$%E246353246378%_))))
  (define gx#core-compile-top-begin-foreign%
    (lambda (_%stx246321%_)
      (let* ((_%$%e246322246329%_ _%stx246321%_)
             (_%$%E246324246333%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246322246329%_)))
             (_%$%E246323246347%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246322246329%_)
                    (let ((_%$%e246325246337%_
                           (##fast-call gx#syntax-e _%$%e246322246329%_)))
                      (let ((_%$%hd246326246340%_ (##car _%$%e246325246337%_))
                            (_%$%tl246327246342%_ (##cdr _%$%e246325246337%_)))
                        (let ((_%body246345%_ _%$%tl246327246342%_))
                          (cons '%#begin-foreign _%body246345%_))))
                    (_%$%E246324246333%_)))))
        (_%$%E246323246347%_))))
  (define gx#core-compile-top-begin-annotation%
    (lambda (_%stx246143%_)
      (let* ((_%$%e246144246189%_ _%stx246143%_)
             (_%$%E246178246193%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246144246189%_)))
             (_%$%E246162246225%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246144246189%_)
                    (let ((_%$%e246179246197%_
                           (##fast-call gx#syntax-e _%$%e246144246189%_)))
                      (let ((_%$%hd246180246200%_ (##car _%$%e246179246197%_))
                            (_%$%tl246181246202%_ (##cdr _%$%e246179246197%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246181246202%_)
                            (let ((_%$%e246182246205%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246181246202%_)))
                              (let ((_%$%hd246183246208%_
                                     (##car _%$%e246182246205%_))
                                    (_%$%tl246184246210%_
                                     (##cdr _%$%e246182246205%_)))
                                (let ((_%ann246213%_ _%$%hd246183246208%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl246184246210%_)
                                      (let ((_%$%e246185246215%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl246184246210%_)))
                                        (let ((_%$%hd246186246218%_
                                               (##car _%$%e246185246215%_))
                                              (_%$%tl246187246220%_
                                               (##cdr _%$%e246185246215%_)))
                                          (let ((_%expr246223%_
                                                 _%$%hd246186246218%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl246187246220%_)
                                                (gx#core-compile-top-syntax
                                                 _%expr246223%_)
                                                (_%$%E246178246193%_)))))
                                      (_%$%E246178246193%_)))))
                            (_%$%E246178246193%_))))
                    (_%$%E246178246193%_))))
             (_%$%E246146246271%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246144246189%_)
                    (let ((_%$%e246163246229%_
                           (##fast-call gx#syntax-e _%$%e246144246189%_)))
                      (let ((_%$%hd246164246232%_ (##car _%$%e246163246229%_))
                            (_%$%tl246165246234%_ (##cdr _%$%e246163246229%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246165246234%_)
                            (let ((_%$%e246166246237%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246165246234%_)))
                              (let ((_%$%hd246167246240%_
                                     (##car _%$%e246166246237%_))
                                    (_%$%tl246168246242%_
                                     (##cdr _%$%e246166246237%_)))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%hd246167246240%_)
                                    (let ((_%$%e246172246245%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%hd246167246240%_)))
                                      (let ((_%$%hd246173246248%_
                                             (##car _%$%e246172246245%_))
                                            (_%$%tl246174246250%_
                                             (##cdr _%$%e246172246245%_)))
                                        (if (and (##fast-call
                                                  gx#identifier?
                                                  _%$%hd246173246248%_)
                                                 (##fast-call
                                                  gx#core-identifier=?
                                                  _%$%hd246173246248%_
                                                  '@fn-union-proof))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl246174246250%_)
                                                (let ((_%$%e246175246253%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl246174246250%_)))
                                                  (let ((_%$%hd246176246256%_
                                                         (##car _%$%e246175246253%_))
                                                        (_%$%tl246177246258%_
                                                         (##cdr _%$%e246175246253%_)))
                                                    (if (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl246177246258%_)
                                                        (if (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl246168246242%_)
                                                            (let ((_%$%e246169246261%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#syntax-e _%$%tl246168246242%_)))
                      (let ((_%$%hd246170246264%_ (##car _%$%e246169246261%_))
                            (_%$%tl246171246266%_ (##cdr _%$%e246169246261%_)))
                        (let ((_%expr246269%_ _%$%hd246170246264%_))
                          (if (##fast-call gx#stx-null? _%$%tl246171246266%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Erased union member needs a statically verified procedure signature"
                               _%stx246143%_
                               _%expr246269%_)
                              (_%$%E246162246225%_)))))
                    (_%$%E246162246225%_))
                (_%$%E246162246225%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E246162246225%_))
                                            (_%$%E246162246225%_))))
                                    (_%$%E246162246225%_))))
                            (_%$%E246162246225%_))))
                    (_%$%E246162246225%_))))
             (_%$%E246145246317%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246144246189%_)
                    (let ((_%$%e246147246275%_
                           (##fast-call gx#syntax-e _%$%e246144246189%_)))
                      (let ((_%$%hd246148246278%_ (##car _%$%e246147246275%_))
                            (_%$%tl246149246280%_ (##cdr _%$%e246147246275%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246149246280%_)
                            (let ((_%$%e246150246283%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246149246280%_)))
                              (let ((_%$%hd246151246286%_
                                     (##car _%$%e246150246283%_))
                                    (_%$%tl246152246288%_
                                     (##cdr _%$%e246150246283%_)))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%hd246151246286%_)
                                    (let ((_%$%e246156246291%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%hd246151246286%_)))
                                      (let ((_%$%hd246157246294%_
                                             (##car _%$%e246156246291%_))
                                            (_%$%tl246158246296%_
                                             (##cdr _%$%e246156246291%_)))
                                        (if (and (##fast-call
                                                  gx#identifier?
                                                  _%$%hd246157246294%_)
                                                 (##fast-call
                                                  gx#core-identifier=?
                                                  _%$%hd246157246294%_
                                                  '@quantified-cast))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl246158246296%_)
                                                (let ((_%$%e246159246299%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl246158246296%_)))
                                                  (let ((_%$%hd246160246302%_
                                                         (##car _%$%e246159246299%_))
                                                        (_%$%tl246161246304%_
                                                         (##cdr _%$%e246159246299%_)))
                                                    (if (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl246161246304%_)
                                                        (if (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl246152246288%_)
                                                            (let ((_%$%e246153246307%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#syntax-e _%$%tl246152246288%_)))
                      (let ((_%$%hd246154246310%_ (##car _%$%e246153246307%_))
                            (_%$%tl246155246312%_ (##cdr _%$%e246153246307%_)))
                        (let ((_%expr246315%_ _%$%hd246154246310%_))
                          (if (##fast-call gx#stx-null? _%$%tl246155246312%_)
                              (gx#raise-syntax-error
                               '#f
                               '"This erased type requires compiler verification or an explicit :-"
                               _%stx246143%_
                               _%expr246315%_)
                              (_%$%E246146246271%_)))))
                    (_%$%E246146246271%_))
                (_%$%E246146246271%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E246146246271%_))
                                            (_%$%E246146246271%_))))
                                    (_%$%E246146246271%_))))
                            (_%$%E246146246271%_))))
                    (_%$%E246146246271%_)))))
        (_%$%E246145246317%_))))
  (define gx#core-compile-top-import%
    (lambda (_%stx246113%_)
      (let* ((_%$%e246114246121%_ _%stx246113%_)
             (_%$%E246116246125%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246114246121%_)))
             (_%$%E246115246139%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246114246121%_)
                    (let ((_%$%e246117246129%_
                           (##fast-call gx#syntax-e _%$%e246114246121%_)))
                      (let ((_%$%hd246118246132%_ (##car _%$%e246117246129%_))
                            (_%$%tl246119246134%_ (##cdr _%$%e246117246129%_)))
                        (let ((_%body246137%_ _%$%tl246119246134%_))
                          (cons '%#import _%body246137%_))))
                    (_%$%E246116246125%_)))))
        (_%$%E246115246139%_))))
  (define gx#core-compile-top-module%
    (lambda (_%stx246070%_)
      (let* ((_%$%e246071246081%_ _%stx246070%_)
             (_%$%E246073246085%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246071246081%_)))
             (_%$%E246072246109%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246071246081%_)
                    (let ((_%$%e246074246089%_
                           (##fast-call gx#syntax-e _%$%e246071246081%_)))
                      (let ((_%$%hd246075246092%_ (##car _%$%e246074246089%_))
                            (_%$%tl246076246094%_ (##cdr _%$%e246074246089%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246076246094%_)
                            (let ((_%$%e246077246097%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246076246094%_)))
                              (let ((_%$%hd246078246100%_
                                     (##car _%$%e246077246097%_))
                                    (_%$%tl246079246102%_
                                     (##cdr _%$%e246077246097%_)))
                                (let* ((_%hd246105%_ _%$%hd246078246100%_)
                                       (_%body246107%_ _%$%tl246079246102%_))
                                  (cons '%#module
                                        (cons (##structure-ref
                                               (##fast-call
                                                gx#syntax-local-e__0
                                                _%hd246105%_)
                                               '1
                                               gx#expander-context::t
                                               '#f)
                                              (##fast-call
                                               gx#stx-map1
                                               gx#core-compile-top-syntax
                                               _%body246107%_))))))
                            (_%$%E246073246085%_))))
                    (_%$%E246073246085%_)))))
        (_%$%E246072246109%_))))
  (define gx#core-compile-top-export%
    (lambda (_%stx246040%_)
      (let* ((_%$%e246041246048%_ _%stx246040%_)
             (_%$%E246043246052%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246041246048%_)))
             (_%$%E246042246066%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246041246048%_)
                    (let ((_%$%e246044246056%_
                           (##fast-call gx#syntax-e _%$%e246041246048%_)))
                      (let ((_%$%hd246045246059%_ (##car _%$%e246044246056%_))
                            (_%$%tl246046246061%_ (##cdr _%$%e246044246056%_)))
                        (let ((_%body246064%_ _%$%tl246046246061%_))
                          (cons '%#export _%body246064%_))))
                    (_%$%E246043246052%_)))))
        (_%$%E246042246066%_))))
  (define gx#core-compile-top-provide%
    (lambda (_%stx246010%_)
      (let* ((_%$%e246011246018%_ _%stx246010%_)
             (_%$%E246013246022%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246011246018%_)))
             (_%$%E246012246036%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246011246018%_)
                    (let ((_%$%e246014246026%_
                           (##fast-call gx#syntax-e _%$%e246011246018%_)))
                      (let ((_%$%hd246015246029%_ (##car _%$%e246014246026%_))
                            (_%$%tl246016246031%_ (##cdr _%$%e246014246026%_)))
                        (let ((_%body246034%_ _%$%tl246016246031%_))
                          (cons '%#provide _%body246034%_))))
                    (_%$%E246013246022%_)))))
        (_%$%E246012246036%_))))
  (define gx#core-compile-top-extern%
    (lambda (_%stx245980%_)
      (let* ((_%$%e245981245988%_ _%stx245980%_)
             (_%$%E245983245992%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245981245988%_)))
             (_%$%E245982246006%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245981245988%_)
                    (let ((_%$%e245984245996%_
                           (##fast-call gx#syntax-e _%$%e245981245988%_)))
                      (let ((_%$%hd245985245999%_ (##car _%$%e245984245996%_))
                            (_%$%tl245986246001%_ (##cdr _%$%e245984245996%_)))
                        (let ((_%body246004%_ _%$%tl245986246001%_))
                          (cons '%#extern _%body246004%_))))
                    (_%$%E245983245992%_)))))
        (_%$%E245982246006%_))))
  (define gx#core-compile-top-define-values%
    (lambda (_%stx245926%_)
      (let* ((_%$%e245927245940%_ _%stx245926%_)
             (_%$%E245929245944%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245927245940%_)))
             (_%$%E245928245976%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245927245940%_)
                    (let ((_%$%e245930245948%_
                           (##fast-call gx#syntax-e _%$%e245927245940%_)))
                      (let ((_%$%hd245931245951%_ (##car _%$%e245930245948%_))
                            (_%$%tl245932245953%_ (##cdr _%$%e245930245948%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl245932245953%_)
                            (let ((_%$%e245933245956%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl245932245953%_)))
                              (let ((_%$%hd245934245959%_
                                     (##car _%$%e245933245956%_))
                                    (_%$%tl245935245961%_
                                     (##cdr _%$%e245933245956%_)))
                                (let ((_%hd245964%_ _%$%hd245934245959%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl245935245961%_)
                                      (let ((_%$%e245936245966%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl245935245961%_)))
                                        (let ((_%$%hd245937245969%_
                                               (##car _%$%e245936245966%_))
                                              (_%$%tl245938245971%_
                                               (##cdr _%$%e245936245966%_)))
                                          (let ((_%expr245974%_
                                                 _%$%hd245937245969%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl245938245971%_)
                                                (cons '%#define-values
                                                      (cons (##fast-call
                                                             gx#stx-map1
                                                             gx#core-compile-top-runtime-bind
                                                             _%hd245964%_)
                                                            (cons (gx#core-compile-top-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%expr245974%_)
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E245929245944%_)))))
                                      (_%$%E245929245944%_)))))
                            (_%$%E245929245944%_))))
                    (_%$%E245929245944%_)))))
        (_%$%E245928245976%_))))
  (define gx#core-compile-top-define-syntax%
    (lambda (_%stx245871%_)
      (let* ((_%$%e245872245885%_ _%stx245871%_)
             (_%$%E245874245889%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245872245885%_)))
             (_%$%E245873245922%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245872245885%_)
                    (let ((_%$%e245875245893%_
                           (##fast-call gx#syntax-e _%$%e245872245885%_)))
                      (let ((_%$%hd245876245896%_ (##car _%$%e245875245893%_))
                            (_%$%tl245877245898%_ (##cdr _%$%e245875245893%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl245877245898%_)
                            (let ((_%$%e245878245901%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl245877245898%_)))
                              (let ((_%$%hd245879245904%_
                                     (##car _%$%e245878245901%_))
                                    (_%$%tl245880245906%_
                                     (##cdr _%$%e245878245901%_)))
                                (let ((_%hd245909%_ _%$%hd245879245904%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl245880245906%_)
                                      (let ((_%$%e245881245911%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl245880245906%_)))
                                        (let ((_%$%hd245882245914%_
                                               (##car _%$%e245881245911%_))
                                              (_%$%tl245883245916%_
                                               (##cdr _%$%e245881245911%_)))
                                          (let ((_%expr245919%_
                                                 _%$%hd245882245914%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl245883245916%_)
                                                (cons '%#define-syntax
                                                      (cons _%hd245909%_
                                                            (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           call-with-parameters__1
                           (lambda ()
                             (gx#core-compile-top-syntax _%expr245919%_))
                           gx#current-expander-phi
                           (fx+ (gx#current-expander-phi) '1))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E245874245889%_)))))
                                      (_%$%E245874245889%_)))))
                            (_%$%E245874245889%_))))
                    (_%$%E245874245889%_)))))
        (_%$%E245873245922%_))))
  (define gx#core-compile-top-define-alias%
    (lambda (_%stx245841%_)
      (let* ((_%$%e245842245849%_ _%stx245841%_)
             (_%$%E245844245853%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245842245849%_)))
             (_%$%E245843245867%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245842245849%_)
                    (let ((_%$%e245845245857%_
                           (##fast-call gx#syntax-e _%$%e245842245849%_)))
                      (let ((_%$%hd245846245860%_ (##car _%$%e245845245857%_))
                            (_%$%tl245847245862%_ (##cdr _%$%e245845245857%_)))
                        (let ((_%body245865%_ _%$%tl245847245862%_))
                          (cons '%#define-alias _%body245865%_))))
                    (_%$%E245844245853%_)))))
        (_%$%E245843245867%_))))
  (define gx#core-compile-top-define-runtime%
    (lambda (_%stx245811%_)
      (let* ((_%$%e245812245819%_ _%stx245811%_)
             (_%$%E245814245823%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245812245819%_)))
             (_%$%E245813245837%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245812245819%_)
                    (let ((_%$%e245815245827%_
                           (##fast-call gx#syntax-e _%$%e245812245819%_)))
                      (let ((_%$%hd245816245830%_ (##car _%$%e245815245827%_))
                            (_%$%tl245817245832%_ (##cdr _%$%e245815245827%_)))
                        (let ((_%body245835%_ _%$%tl245817245832%_))
                          (cons '%#define-runtime _%body245835%_))))
                    (_%$%E245814245823%_)))))
        (_%$%E245813245837%_))))
  (define gx#core-compile-top-declare%
    (lambda (_%stx245781%_)
      (let* ((_%$%e245782245789%_ _%stx245781%_)
             (_%$%E245784245793%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245782245789%_)))
             (_%$%E245783245807%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245782245789%_)
                    (let ((_%$%e245785245797%_
                           (##fast-call gx#syntax-e _%$%e245782245789%_)))
                      (let ((_%$%hd245786245800%_ (##car _%$%e245785245797%_))
                            (_%$%tl245787245802%_ (##cdr _%$%e245785245797%_)))
                        (let ((_%decls245805%_ _%$%tl245787245802%_))
                          (cons '%#declare _%decls245805%_))))
                    (_%$%E245784245793%_)))))
        (_%$%E245783245807%_))))
  (define gx#core-compile-top-lambda%
    (lambda (_%stx245751%_)
      (let* ((_%$%e245752245759%_ _%stx245751%_)
             (_%$%E245754245763%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245752245759%_)))
             (_%$%E245753245777%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245752245759%_)
                    (let ((_%$%e245755245767%_
                           (##fast-call gx#syntax-e _%$%e245752245759%_)))
                      (let ((_%$%hd245756245770%_ (##car _%$%e245755245767%_))
                            (_%$%tl245757245772%_ (##cdr _%$%e245755245767%_)))
                        (let ((_%clause245775%_ _%$%tl245757245772%_))
                          (cons '%#lambda
                                (gx#core-compile-top-lambda-clause
                                 _%clause245775%_)))))
                    (_%$%E245754245763%_)))))
        (_%$%E245753245777%_))))
  (define gx#core-compile-top-lambda-clause
    (lambda (_%stx245708%_)
      (let* ((_%$%e245709245719%_ _%stx245708%_)
             (_%$%E245711245723%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245709245719%_)))
             (_%$%E245710245747%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245709245719%_)
                    (let ((_%$%e245712245727%_
                           (##fast-call gx#syntax-e _%$%e245709245719%_)))
                      (let ((_%$%hd245713245730%_ (##car _%$%e245712245727%_))
                            (_%$%tl245714245732%_ (##cdr _%$%e245712245727%_)))
                        (let ((_%hd245735%_ _%$%hd245713245730%_))
                          (if (##fast-call gx#stx-pair? _%$%tl245714245732%_)
                              (let ((_%$%e245715245737%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl245714245732%_)))
                                (let ((_%$%hd245716245740%_
                                       (##car _%$%e245715245737%_))
                                      (_%$%tl245717245742%_
                                       (##cdr _%$%e245715245737%_)))
                                  (let ((_%body245745%_ _%$%hd245716245740%_))
                                    (if (##fast-call
                                         gx#stx-null?
                                         _%$%tl245717245742%_)
                                        (cons (##fast-call
                                               gx#stx-map1
                                               gx#core-compile-top-runtime-bind
                                               _%hd245735%_)
                                              (cons (gx#core-compile-top-syntax
                                                     _%body245745%_)
                                                    '()))
                                        (_%$%E245711245723%_)))))
                              (_%$%E245711245723%_)))))
                    (_%$%E245711245723%_)))))
        (_%$%E245710245747%_))))
  (define gx#core-compile-top-case-lambda%
    (lambda (_%stx245678%_)
      (let* ((_%$%e245679245686%_ _%stx245678%_)
             (_%$%E245681245690%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245679245686%_)))
             (_%$%E245680245704%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245679245686%_)
                    (let ((_%$%e245682245694%_
                           (##fast-call gx#syntax-e _%$%e245679245686%_)))
                      (let ((_%$%hd245683245697%_ (##car _%$%e245682245694%_))
                            (_%$%tl245684245699%_ (##cdr _%$%e245682245694%_)))
                        (let ((_%clauses245702%_ _%$%tl245684245699%_))
                          (cons '%#case-lambda
                                (##fast-call
                                 gx#stx-map1
                                 gx#core-compile-top-lambda-clause
                                 _%clauses245702%_)))))
                    (_%$%E245681245690%_)))))
        (_%$%E245680245704%_))))
  (define gx#core-compile-top-let-values%__%
    (lambda (_%stx245613%_ _%form245614%_)
      (let* ((_%$%e245615245628%_ _%stx245613%_)
             (_%$%E245617245632%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245615245628%_)))
             (_%$%E245616245664%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245615245628%_)
                    (let ((_%$%e245618245636%_
                           (##fast-call gx#syntax-e _%$%e245615245628%_)))
                      (let ((_%$%hd245619245639%_ (##car _%$%e245618245636%_))
                            (_%$%tl245620245641%_ (##cdr _%$%e245618245636%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl245620245641%_)
                            (let ((_%$%e245621245644%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl245620245641%_)))
                              (let ((_%$%hd245622245647%_
                                     (##car _%$%e245621245644%_))
                                    (_%$%tl245623245649%_
                                     (##cdr _%$%e245621245644%_)))
                                (let ((_%hd245652%_ _%$%hd245622245647%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl245623245649%_)
                                      (let ((_%$%e245624245654%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl245623245649%_)))
                                        (let ((_%$%hd245625245657%_
                                               (##car _%$%e245624245654%_))
                                              (_%$%tl245626245659%_
                                               (##cdr _%$%e245624245654%_)))
                                          (let ((_%body245662%_
                                                 _%$%hd245625245657%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl245626245659%_)
                                                (cons _%form245614%_
                                                      (cons (##fast-call
                                                             gx#stx-map1
                                                             gx#core-compile-top-lambda-clause
                                                             _%hd245652%_)
                                                            (cons (gx#core-compile-top-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%body245662%_)
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E245617245632%_)))))
                                      (_%$%E245617245632%_)))))
                            (_%$%E245617245632%_))))
                    (_%$%E245617245632%_)))))
        (_%$%E245616245664%_))))
  (define gx#core-compile-top-let-values%__0
    (lambda (_%stx245671%_)
      (let ((_%form245673%_ '%#let-values))
        (gx#core-compile-top-let-values%__% _%stx245671%_ _%form245673%_))))
  (define gx#core-compile-top-let-values%
    (lambda (_g246628_ #!optional (_g246629_ '#!missing-argument))
      (cond ((##eq? _g246629_ '#!missing-argument)
             (gx#core-compile-top-let-values%__0 _g246628_))
            (else (gx#core-compile-top-let-values%__% _g246628_ _g246629_)))))
  (define gx#core-compile-top-letrec-values%
    (lambda (_%stx245610%_)
      (gx#core-compile-top-let-values%__% _%stx245610%_ '%#letrec-values)))
  (define gx#core-compile-top-letrec*-values%
    (lambda (_%stx245608%_)
      (gx#core-compile-top-let-values%__% _%stx245608%_ '%#letrec*-values)))
  (define gx#core-compile-top-quote%
    (lambda (_%stx245567%_)
      (let* ((_%$%e245568245578%_ _%stx245567%_)
             (_%$%E245570245582%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245568245578%_)))
             (_%$%E245569245604%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245568245578%_)
                    (let ((_%$%e245571245586%_
                           (##fast-call gx#syntax-e _%$%e245568245578%_)))
                      (let ((_%$%hd245572245589%_ (##car _%$%e245571245586%_))
                            (_%$%tl245573245591%_ (##cdr _%$%e245571245586%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl245573245591%_)
                            (let ((_%$%e245574245594%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl245573245591%_)))
                              (let ((_%$%hd245575245597%_
                                     (##car _%$%e245574245594%_))
                                    (_%$%tl245576245599%_
                                     (##cdr _%$%e245574245594%_)))
                                (let ((_%e245602%_ _%$%hd245575245597%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl245576245599%_)
                                      (cons '%#quote
                                            (cons (##fast-call
                                                   gx#syntax->datum
                                                   _%e245602%_)
                                                  '()))
                                      (_%$%E245570245582%_)))))
                            (_%$%E245570245582%_))))
                    (_%$%E245570245582%_)))))
        (_%$%E245569245604%_))))
  (define gx#core-compile-top-quote-syntax%
    (lambda (_%stx245526%_)
      (let* ((_%$%e245527245537%_ _%stx245526%_)
             (_%$%E245529245541%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245527245537%_)))
             (_%$%E245528245563%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245527245537%_)
                    (let ((_%$%e245530245545%_
                           (##fast-call gx#syntax-e _%$%e245527245537%_)))
                      (let ((_%$%hd245531245548%_ (##car _%$%e245530245545%_))
                            (_%$%tl245532245550%_ (##cdr _%$%e245530245545%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl245532245550%_)
                            (let ((_%$%e245533245553%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl245532245550%_)))
                              (let ((_%$%hd245534245556%_
                                     (##car _%$%e245533245553%_))
                                    (_%$%tl245535245558%_
                                     (##cdr _%$%e245533245553%_)))
                                (let ((_%e245561%_ _%$%hd245534245556%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl245535245558%_)
                                      (cons '%#quote-syntax
                                            (cons (##fast-call
                                                   gx#core-quote-syntax__0
                                                   _%e245561%_)
                                                  '()))
                                      (_%$%E245529245541%_)))))
                            (_%$%E245529245541%_))))
                    (_%$%E245529245541%_)))))
        (_%$%E245528245563%_))))
  (define gx#core-compile-top-call%
    (lambda (_%stx245483%_)
      (let* ((_%$%e245484245494%_ _%stx245483%_)
             (_%$%E245486245498%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245484245494%_)))
             (_%$%E245485245522%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245484245494%_)
                    (let ((_%$%e245487245502%_
                           (##fast-call gx#syntax-e _%$%e245484245494%_)))
                      (let ((_%$%hd245488245505%_ (##car _%$%e245487245502%_))
                            (_%$%tl245489245507%_ (##cdr _%$%e245487245502%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl245489245507%_)
                            (let ((_%$%e245490245510%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl245489245507%_)))
                              (let ((_%$%hd245491245513%_
                                     (##car _%$%e245490245510%_))
                                    (_%$%tl245492245515%_
                                     (##cdr _%$%e245490245510%_)))
                                (let* ((_%rator245518%_ _%$%hd245491245513%_)
                                       (_%args245520%_ _%$%tl245492245515%_))
                                  (cons '%#call
                                        (cons (gx#core-compile-top-syntax
                                               _%rator245518%_)
                                              (##fast-call
                                               gx#stx-map1
                                               gx#core-compile-top-syntax
                                               _%args245520%_))))))
                            (_%$%E245486245498%_))))
                    (_%$%E245486245498%_)))))
        (_%$%E245485245522%_))))
  (define gx#core-compile-top-if%
    (lambda (_%stx245416%_)
      (let* ((_%$%e245417245433%_ _%stx245416%_)
             (_%$%E245419245437%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245417245433%_)))
             (_%$%E245418245479%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245417245433%_)
                    (let ((_%$%e245420245441%_
                           (##fast-call gx#syntax-e _%$%e245417245433%_)))
                      (let ((_%$%hd245421245444%_ (##car _%$%e245420245441%_))
                            (_%$%tl245422245446%_ (##cdr _%$%e245420245441%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl245422245446%_)
                            (let ((_%$%e245423245449%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl245422245446%_)))
                              (let ((_%$%hd245424245452%_
                                     (##car _%$%e245423245449%_))
                                    (_%$%tl245425245454%_
                                     (##cdr _%$%e245423245449%_)))
                                (let ((_%test245457%_ _%$%hd245424245452%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl245425245454%_)
                                      (let ((_%$%e245426245459%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl245425245454%_)))
                                        (let ((_%$%hd245427245462%_
                                               (##car _%$%e245426245459%_))
                                              (_%$%tl245428245464%_
                                               (##cdr _%$%e245426245459%_)))
                                          (let ((_%K245467%_
                                                 _%$%hd245427245462%_))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl245428245464%_)
                                                (let ((_%$%e245429245469%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl245428245464%_)))
                                                  (let ((_%$%hd245430245472%_
                                                         (##car _%$%e245429245469%_))
                                                        (_%$%tl245431245474%_
                                                         (##cdr _%$%e245429245469%_)))
                                                    (let ((_%E245477%_
                                                           _%$%hd245430245472%_))
                                                      (if (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl245431245474%_)
                                                          (cons '%#if
                                                                (cons (gx#core-compile-top-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%test245457%_)
                              (cons (gx#core-compile-top-syntax _%K245467%_)
                                    (cons (gx#core-compile-top-syntax
                                           _%E245477%_)
                                          '()))))
                  (_%$%E245419245437%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E245419245437%_)))))
                                      (_%$%E245419245437%_)))))
                            (_%$%E245419245437%_))))
                    (_%$%E245419245437%_)))))
        (_%$%E245418245479%_))))
  (define gx#core-compile-top-ref%
    (lambda (_%stx245375%_)
      (let* ((_%$%e245376245386%_ _%stx245375%_)
             (_%$%E245378245390%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245376245386%_)))
             (_%$%E245377245412%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245376245386%_)
                    (let ((_%$%e245379245394%_
                           (##fast-call gx#syntax-e _%$%e245376245386%_)))
                      (let ((_%$%hd245380245397%_ (##car _%$%e245379245394%_))
                            (_%$%tl245381245399%_ (##cdr _%$%e245379245394%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl245381245399%_)
                            (let ((_%$%e245382245402%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl245381245399%_)))
                              (let ((_%$%hd245383245405%_
                                     (##car _%$%e245382245402%_))
                                    (_%$%tl245384245407%_
                                     (##cdr _%$%e245382245402%_)))
                                (let ((_%id245410%_ _%$%hd245383245405%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl245384245407%_)
                                      (if (##fast-call
                                           gx#identifier?
                                           _%id245410%_)
                                          (cons '%#ref
                                                (cons (gx#core-compile-top-runtime-ref
                                                       _%id245410%_)
                                                      '()))
                                          (_%$%E245378245390%_))
                                      (_%$%E245378245390%_)))))
                            (_%$%E245378245390%_))))
                    (_%$%E245378245390%_)))))
        (_%$%E245377245412%_))))
  (define gx#core-compile-top-setq%
    (lambda (_%stx245321%_)
      (let* ((_%$%e245322245335%_ _%stx245321%_)
             (_%$%E245324245339%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245322245335%_)))
             (_%$%E245323245371%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245322245335%_)
                    (let ((_%$%e245325245343%_
                           (##fast-call gx#syntax-e _%$%e245322245335%_)))
                      (let ((_%$%hd245326245346%_ (##car _%$%e245325245343%_))
                            (_%$%tl245327245348%_ (##cdr _%$%e245325245343%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl245327245348%_)
                            (let ((_%$%e245328245351%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl245327245348%_)))
                              (let ((_%$%hd245329245354%_
                                     (##car _%$%e245328245351%_))
                                    (_%$%tl245330245356%_
                                     (##cdr _%$%e245328245351%_)))
                                (let ((_%id245359%_ _%$%hd245329245354%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl245330245356%_)
                                      (let ((_%$%e245331245361%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl245330245356%_)))
                                        (let ((_%$%hd245332245364%_
                                               (##car _%$%e245331245361%_))
                                              (_%$%tl245333245366%_
                                               (##cdr _%$%e245331245361%_)))
                                          (let ((_%expr245369%_
                                                 _%$%hd245332245364%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl245333245366%_)
                                                (if (##fast-call
                                                     gx#identifier?
                                                     _%id245359%_)
                                                    (cons '%#set!
                                                          (cons (gx#core-compile-top-runtime-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%id245359%_)
                        (cons (gx#core-compile-top-syntax _%expr245369%_)
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E245324245339%_))
                                                (_%$%E245324245339%_)))))
                                      (_%$%E245324245339%_)))))
                            (_%$%E245324245339%_))))
                    (_%$%E245324245339%_)))))
        (_%$%E245323245371%_))))
  (define gx#core-compile-top-runtime-ref
    (lambda (_%id245315%_)
      (let ((_%$e245317%_ (##fast-call gx#resolve-identifier__0 _%id245315%_)))
        (if _%$e245317%_
            (##unchecked-structure-ref _%$e245317%_ '1 '#f '#f)
            _%id245315%_))))
  (define gx#core-compile-top-runtime-bind
    (lambda (_%hd245313%_)
      (if (##fast-call gx#identifier? _%hd245313%_)
          (gx#core-compile-top-runtime-ref _%hd245313%_)
          '#f))))
