(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#core-compile-top-syntax
    (lambda (_%stx247380%_)
      (let* ((_%$%e247381247388%_ _%stx247380%_)
             (_%$%E247383247392%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e247381247388%_)))
             (_%$%E247382247406%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e247381247388%_)
                    (let ((_%$%e247384247396%_
                           (##fast-call gx#syntax-e _%$%e247381247388%_)))
                      (let ((_%$%hd247385247399%_ (##car _%$%e247384247396%_))
                            (_%$%tl247386247401%_ (##cdr _%$%e247384247396%_)))
                        (let* ((_%form247404%_ _%$%hd247385247399%_)
                               (__self247409
                                (##fast-call
                                 gx#syntax-local-e__0
                                 _%form247404%_))
                               (__method247410
                                (##fast-call
                                 method-ref
                                 __self247409
                                 'compile-top-syntax)))
                          (if __method247410
                              (__method247410 __self247409 _%stx247380%_)
                              (begin
                                (error '"Missing method"
                                       __self247409
                                       'compile-top-syntax)
                                '#!void)))))
                    (_%$%E247383247392%_)))))
        (_%$%E247382247406%_))))
  (define gx#core-expander::compile-top-syntax
    (lambda (_%self247320%_ _%stx247321%_)
      (let* ((_%self247331%_ _%self247320%_)
             (_%$%self247342247350%_ _%self247331%_)
             (_%$%E247344247353%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self247342247350%_
                       '((core-expander _ _ K)))
                '#!void))
             (_%$%K247345247366%_
              (lambda (_%K247356%_)
                (let ((_%$e247358%_ (##fast-call gx#stx-source _%stx247321%_)))
                  (if _%$e247358%_
                      (##fast-call
                       gx#stx-wrap-source
                       (_%K247356%_ _%stx247321%_)
                       _%$e247358%_)
                      (_%K247356%_ _%stx247321%_)))))
             (_%$%e247346247369%_
              (##unchecked-structure-ref _%$%self247342247350%_ '1 '#f '#f))
             (_%$%e247347247372%_
              (##unchecked-structure-ref _%$%self247342247350%_ '2 '#f '#f))
             (_%$%e247348247375%_
              (##unchecked-structure-ref _%$%self247342247350%_ '3 '#f '#f))
             (_%K247378%_ _%$%e247348247375%_))
        (_%$%K247345247366%_ _%K247378%_))))
  (##fast-call
   bind-method!__%
   gx#core-expander::t
   'compile-top-syntax
   gx#core-expander::compile-top-syntax
   '#f)
  (define gx#core-compile-top-error
    (lambda (_%stx247195%_)
      (gx#raise-syntax-error 'compile '"Cannot compile form" _%stx247195%_)))
  (define gx#core-compile-top-begin%
    (lambda (_%stx247165%_)
      (let* ((_%$%e247166247173%_ _%stx247165%_)
             (_%$%E247168247177%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e247166247173%_)))
             (_%$%E247167247191%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e247166247173%_)
                    (let ((_%$%e247169247181%_
                           (##fast-call gx#syntax-e _%$%e247166247173%_)))
                      (let ((_%$%hd247170247184%_ (##car _%$%e247169247181%_))
                            (_%$%tl247171247186%_ (##cdr _%$%e247169247181%_)))
                        (let ((_%body247189%_ _%$%tl247171247186%_))
                          (cons '%#begin
                                (##fast-call
                                 gx#stx-map1
                                 gx#core-compile-top-syntax
                                 _%body247189%_)))))
                    (_%$%E247168247177%_)))))
        (_%$%E247167247191%_))))
  (define gx#core-compile-top-begin-syntax%
    (lambda (_%stx247134%_)
      (let* ((_%$%e247135247142%_ _%stx247134%_)
             (_%$%E247137247146%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e247135247142%_)))
             (_%$%E247136247161%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e247135247142%_)
                    (let ((_%$%e247138247150%_
                           (##fast-call gx#syntax-e _%$%e247135247142%_)))
                      (let ((_%$%hd247139247153%_ (##car _%$%e247138247150%_))
                            (_%$%tl247140247155%_ (##cdr _%$%e247138247150%_)))
                        (let ((_%body247158%_ _%$%tl247140247155%_))
                          (cons '%#begin-syntax
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda ()
                                   (##fast-call
                                    gx#stx-map1
                                    gx#core-compile-top-syntax
                                    _%body247158%_))
                                 gx#current-expander-phi
                                 (fx+ (gx#current-expander-phi) '1))))))
                    (_%$%E247137247146%_)))))
        (_%$%E247136247161%_))))
  (define gx#core-compile-top-begin-foreign%
    (lambda (_%stx247104%_)
      (let* ((_%$%e247105247112%_ _%stx247104%_)
             (_%$%E247107247116%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e247105247112%_)))
             (_%$%E247106247130%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e247105247112%_)
                    (let ((_%$%e247108247120%_
                           (##fast-call gx#syntax-e _%$%e247105247112%_)))
                      (let ((_%$%hd247109247123%_ (##car _%$%e247108247120%_))
                            (_%$%tl247110247125%_ (##cdr _%$%e247108247120%_)))
                        (let ((_%body247128%_ _%$%tl247110247125%_))
                          (cons '%#begin-foreign _%body247128%_))))
                    (_%$%E247107247116%_)))))
        (_%$%E247106247130%_))))
  (define gx#core-compile-top-begin-annotation%
    (lambda (_%stx246926%_)
      (let* ((_%$%e246927246972%_ _%stx246926%_)
             (_%$%E246961246976%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246927246972%_)))
             (_%$%E246945247008%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246927246972%_)
                    (let ((_%$%e246962246980%_
                           (##fast-call gx#syntax-e _%$%e246927246972%_)))
                      (let ((_%$%hd246963246983%_ (##car _%$%e246962246980%_))
                            (_%$%tl246964246985%_ (##cdr _%$%e246962246980%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246964246985%_)
                            (let ((_%$%e246965246988%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246964246985%_)))
                              (let ((_%$%hd246966246991%_
                                     (##car _%$%e246965246988%_))
                                    (_%$%tl246967246993%_
                                     (##cdr _%$%e246965246988%_)))
                                (let ((_%ann246996%_ _%$%hd246966246991%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl246967246993%_)
                                      (let ((_%$%e246968246998%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl246967246993%_)))
                                        (let ((_%$%hd246969247001%_
                                               (##car _%$%e246968246998%_))
                                              (_%$%tl246970247003%_
                                               (##cdr _%$%e246968246998%_)))
                                          (let ((_%expr247006%_
                                                 _%$%hd246969247001%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl246970247003%_)
                                                (gx#core-compile-top-syntax
                                                 _%expr247006%_)
                                                (_%$%E246961246976%_)))))
                                      (_%$%E246961246976%_)))))
                            (_%$%E246961246976%_))))
                    (_%$%E246961246976%_))))
             (_%$%E246929247054%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246927246972%_)
                    (let ((_%$%e246946247012%_
                           (##fast-call gx#syntax-e _%$%e246927246972%_)))
                      (let ((_%$%hd246947247015%_ (##car _%$%e246946247012%_))
                            (_%$%tl246948247017%_ (##cdr _%$%e246946247012%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246948247017%_)
                            (let ((_%$%e246949247020%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246948247017%_)))
                              (let ((_%$%hd246950247023%_
                                     (##car _%$%e246949247020%_))
                                    (_%$%tl246951247025%_
                                     (##cdr _%$%e246949247020%_)))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%hd246950247023%_)
                                    (let ((_%$%e246955247028%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%hd246950247023%_)))
                                      (let ((_%$%hd246956247031%_
                                             (##car _%$%e246955247028%_))
                                            (_%$%tl246957247033%_
                                             (##cdr _%$%e246955247028%_)))
                                        (if (and (##fast-call
                                                  gx#identifier?
                                                  _%$%hd246956247031%_)
                                                 (##fast-call
                                                  gx#core-identifier=?
                                                  _%$%hd246956247031%_
                                                  '@fn-union-proof))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl246957247033%_)
                                                (let ((_%$%e246958247036%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl246957247033%_)))
                                                  (let ((_%$%hd246959247039%_
                                                         (##car _%$%e246958247036%_))
                                                        (_%$%tl246960247041%_
                                                         (##cdr _%$%e246958247036%_)))
                                                    (if (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl246960247041%_)
                                                        (if (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl246951247025%_)
                                                            (let ((_%$%e246952247044%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#syntax-e _%$%tl246951247025%_)))
                      (let ((_%$%hd246953247047%_ (##car _%$%e246952247044%_))
                            (_%$%tl246954247049%_ (##cdr _%$%e246952247044%_)))
                        (let ((_%expr247052%_ _%$%hd246953247047%_))
                          (if (##fast-call gx#stx-null? _%$%tl246954247049%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Erased union member needs a statically verified procedure signature"
                               _%stx246926%_
                               _%expr247052%_)
                              (_%$%E246945247008%_)))))
                    (_%$%E246945247008%_))
                (_%$%E246945247008%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E246945247008%_))
                                            (_%$%E246945247008%_))))
                                    (_%$%E246945247008%_))))
                            (_%$%E246945247008%_))))
                    (_%$%E246945247008%_))))
             (_%$%E246928247100%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246927246972%_)
                    (let ((_%$%e246930247058%_
                           (##fast-call gx#syntax-e _%$%e246927246972%_)))
                      (let ((_%$%hd246931247061%_ (##car _%$%e246930247058%_))
                            (_%$%tl246932247063%_ (##cdr _%$%e246930247058%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246932247063%_)
                            (let ((_%$%e246933247066%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246932247063%_)))
                              (let ((_%$%hd246934247069%_
                                     (##car _%$%e246933247066%_))
                                    (_%$%tl246935247071%_
                                     (##cdr _%$%e246933247066%_)))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%hd246934247069%_)
                                    (let ((_%$%e246939247074%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%hd246934247069%_)))
                                      (let ((_%$%hd246940247077%_
                                             (##car _%$%e246939247074%_))
                                            (_%$%tl246941247079%_
                                             (##cdr _%$%e246939247074%_)))
                                        (if (and (##fast-call
                                                  gx#identifier?
                                                  _%$%hd246940247077%_)
                                                 (##fast-call
                                                  gx#core-identifier=?
                                                  _%$%hd246940247077%_
                                                  '@quantified-cast))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl246941247079%_)
                                                (let ((_%$%e246942247082%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl246941247079%_)))
                                                  (let ((_%$%hd246943247085%_
                                                         (##car _%$%e246942247082%_))
                                                        (_%$%tl246944247087%_
                                                         (##cdr _%$%e246942247082%_)))
                                                    (if (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl246944247087%_)
                                                        (if (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl246935247071%_)
                                                            (let ((_%$%e246936247090%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#syntax-e _%$%tl246935247071%_)))
                      (let ((_%$%hd246937247093%_ (##car _%$%e246936247090%_))
                            (_%$%tl246938247095%_ (##cdr _%$%e246936247090%_)))
                        (let ((_%expr247098%_ _%$%hd246937247093%_))
                          (if (##fast-call gx#stx-null? _%$%tl246938247095%_)
                              (gx#raise-syntax-error
                               '#f
                               '"This erased type requires compiler verification or an explicit :-"
                               _%stx246926%_
                               _%expr247098%_)
                              (_%$%E246929247054%_)))))
                    (_%$%E246929247054%_))
                (_%$%E246929247054%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E246929247054%_))
                                            (_%$%E246929247054%_))))
                                    (_%$%E246929247054%_))))
                            (_%$%E246929247054%_))))
                    (_%$%E246929247054%_)))))
        (_%$%E246928247100%_))))
  (define gx#core-compile-top-import%
    (lambda (_%stx246896%_)
      (let* ((_%$%e246897246904%_ _%stx246896%_)
             (_%$%E246899246908%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246897246904%_)))
             (_%$%E246898246922%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246897246904%_)
                    (let ((_%$%e246900246912%_
                           (##fast-call gx#syntax-e _%$%e246897246904%_)))
                      (let ((_%$%hd246901246915%_ (##car _%$%e246900246912%_))
                            (_%$%tl246902246917%_ (##cdr _%$%e246900246912%_)))
                        (let ((_%body246920%_ _%$%tl246902246917%_))
                          (cons '%#import _%body246920%_))))
                    (_%$%E246899246908%_)))))
        (_%$%E246898246922%_))))
  (define gx#core-compile-top-module%
    (lambda (_%stx246853%_)
      (let* ((_%$%e246854246864%_ _%stx246853%_)
             (_%$%E246856246868%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246854246864%_)))
             (_%$%E246855246892%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246854246864%_)
                    (let ((_%$%e246857246872%_
                           (##fast-call gx#syntax-e _%$%e246854246864%_)))
                      (let ((_%$%hd246858246875%_ (##car _%$%e246857246872%_))
                            (_%$%tl246859246877%_ (##cdr _%$%e246857246872%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246859246877%_)
                            (let ((_%$%e246860246880%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246859246877%_)))
                              (let ((_%$%hd246861246883%_
                                     (##car _%$%e246860246880%_))
                                    (_%$%tl246862246885%_
                                     (##cdr _%$%e246860246880%_)))
                                (let* ((_%hd246888%_ _%$%hd246861246883%_)
                                       (_%body246890%_ _%$%tl246862246885%_))
                                  (cons '%#module
                                        (cons (##structure-ref
                                               (##fast-call
                                                gx#syntax-local-e__0
                                                _%hd246888%_)
                                               '1
                                               gx#expander-context::t
                                               '#f)
                                              (##fast-call
                                               gx#stx-map1
                                               gx#core-compile-top-syntax
                                               _%body246890%_))))))
                            (_%$%E246856246868%_))))
                    (_%$%E246856246868%_)))))
        (_%$%E246855246892%_))))
  (define gx#core-compile-top-export%
    (lambda (_%stx246823%_)
      (let* ((_%$%e246824246831%_ _%stx246823%_)
             (_%$%E246826246835%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246824246831%_)))
             (_%$%E246825246849%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246824246831%_)
                    (let ((_%$%e246827246839%_
                           (##fast-call gx#syntax-e _%$%e246824246831%_)))
                      (let ((_%$%hd246828246842%_ (##car _%$%e246827246839%_))
                            (_%$%tl246829246844%_ (##cdr _%$%e246827246839%_)))
                        (let ((_%body246847%_ _%$%tl246829246844%_))
                          (cons '%#export _%body246847%_))))
                    (_%$%E246826246835%_)))))
        (_%$%E246825246849%_))))
  (define gx#core-compile-top-provide%
    (lambda (_%stx246793%_)
      (let* ((_%$%e246794246801%_ _%stx246793%_)
             (_%$%E246796246805%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246794246801%_)))
             (_%$%E246795246819%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246794246801%_)
                    (let ((_%$%e246797246809%_
                           (##fast-call gx#syntax-e _%$%e246794246801%_)))
                      (let ((_%$%hd246798246812%_ (##car _%$%e246797246809%_))
                            (_%$%tl246799246814%_ (##cdr _%$%e246797246809%_)))
                        (let ((_%body246817%_ _%$%tl246799246814%_))
                          (cons '%#provide _%body246817%_))))
                    (_%$%E246796246805%_)))))
        (_%$%E246795246819%_))))
  (define gx#core-compile-top-extern%
    (lambda (_%stx246763%_)
      (let* ((_%$%e246764246771%_ _%stx246763%_)
             (_%$%E246766246775%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246764246771%_)))
             (_%$%E246765246789%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246764246771%_)
                    (let ((_%$%e246767246779%_
                           (##fast-call gx#syntax-e _%$%e246764246771%_)))
                      (let ((_%$%hd246768246782%_ (##car _%$%e246767246779%_))
                            (_%$%tl246769246784%_ (##cdr _%$%e246767246779%_)))
                        (let ((_%body246787%_ _%$%tl246769246784%_))
                          (cons '%#extern _%body246787%_))))
                    (_%$%E246766246775%_)))))
        (_%$%E246765246789%_))))
  (define gx#core-compile-top-define-values%
    (lambda (_%stx246709%_)
      (let* ((_%$%e246710246723%_ _%stx246709%_)
             (_%$%E246712246727%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246710246723%_)))
             (_%$%E246711246759%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246710246723%_)
                    (let ((_%$%e246713246731%_
                           (##fast-call gx#syntax-e _%$%e246710246723%_)))
                      (let ((_%$%hd246714246734%_ (##car _%$%e246713246731%_))
                            (_%$%tl246715246736%_ (##cdr _%$%e246713246731%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246715246736%_)
                            (let ((_%$%e246716246739%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246715246736%_)))
                              (let ((_%$%hd246717246742%_
                                     (##car _%$%e246716246739%_))
                                    (_%$%tl246718246744%_
                                     (##cdr _%$%e246716246739%_)))
                                (let ((_%hd246747%_ _%$%hd246717246742%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl246718246744%_)
                                      (let ((_%$%e246719246749%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl246718246744%_)))
                                        (let ((_%$%hd246720246752%_
                                               (##car _%$%e246719246749%_))
                                              (_%$%tl246721246754%_
                                               (##cdr _%$%e246719246749%_)))
                                          (let ((_%expr246757%_
                                                 _%$%hd246720246752%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl246721246754%_)
                                                (cons '%#define-values
                                                      (cons (##fast-call
                                                             gx#stx-map1
                                                             gx#core-compile-top-runtime-bind
                                                             _%hd246747%_)
                                                            (cons (gx#core-compile-top-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%expr246757%_)
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E246712246727%_)))))
                                      (_%$%E246712246727%_)))))
                            (_%$%E246712246727%_))))
                    (_%$%E246712246727%_)))))
        (_%$%E246711246759%_))))
  (define gx#core-compile-top-define-syntax%
    (lambda (_%stx246654%_)
      (let* ((_%$%e246655246668%_ _%stx246654%_)
             (_%$%E246657246672%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246655246668%_)))
             (_%$%E246656246705%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246655246668%_)
                    (let ((_%$%e246658246676%_
                           (##fast-call gx#syntax-e _%$%e246655246668%_)))
                      (let ((_%$%hd246659246679%_ (##car _%$%e246658246676%_))
                            (_%$%tl246660246681%_ (##cdr _%$%e246658246676%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246660246681%_)
                            (let ((_%$%e246661246684%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246660246681%_)))
                              (let ((_%$%hd246662246687%_
                                     (##car _%$%e246661246684%_))
                                    (_%$%tl246663246689%_
                                     (##cdr _%$%e246661246684%_)))
                                (let ((_%hd246692%_ _%$%hd246662246687%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl246663246689%_)
                                      (let ((_%$%e246664246694%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl246663246689%_)))
                                        (let ((_%$%hd246665246697%_
                                               (##car _%$%e246664246694%_))
                                              (_%$%tl246666246699%_
                                               (##cdr _%$%e246664246694%_)))
                                          (let ((_%expr246702%_
                                                 _%$%hd246665246697%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl246666246699%_)
                                                (cons '%#define-syntax
                                                      (cons _%hd246692%_
                                                            (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           call-with-parameters__1
                           (lambda ()
                             (gx#core-compile-top-syntax _%expr246702%_))
                           gx#current-expander-phi
                           (fx+ (gx#current-expander-phi) '1))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E246657246672%_)))))
                                      (_%$%E246657246672%_)))))
                            (_%$%E246657246672%_))))
                    (_%$%E246657246672%_)))))
        (_%$%E246656246705%_))))
  (define gx#core-compile-top-define-alias%
    (lambda (_%stx246624%_)
      (let* ((_%$%e246625246632%_ _%stx246624%_)
             (_%$%E246627246636%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246625246632%_)))
             (_%$%E246626246650%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246625246632%_)
                    (let ((_%$%e246628246640%_
                           (##fast-call gx#syntax-e _%$%e246625246632%_)))
                      (let ((_%$%hd246629246643%_ (##car _%$%e246628246640%_))
                            (_%$%tl246630246645%_ (##cdr _%$%e246628246640%_)))
                        (let ((_%body246648%_ _%$%tl246630246645%_))
                          (cons '%#define-alias _%body246648%_))))
                    (_%$%E246627246636%_)))))
        (_%$%E246626246650%_))))
  (define gx#core-compile-top-define-runtime%
    (lambda (_%stx246594%_)
      (let* ((_%$%e246595246602%_ _%stx246594%_)
             (_%$%E246597246606%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246595246602%_)))
             (_%$%E246596246620%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246595246602%_)
                    (let ((_%$%e246598246610%_
                           (##fast-call gx#syntax-e _%$%e246595246602%_)))
                      (let ((_%$%hd246599246613%_ (##car _%$%e246598246610%_))
                            (_%$%tl246600246615%_ (##cdr _%$%e246598246610%_)))
                        (let ((_%body246618%_ _%$%tl246600246615%_))
                          (cons '%#define-runtime _%body246618%_))))
                    (_%$%E246597246606%_)))))
        (_%$%E246596246620%_))))
  (define gx#core-compile-top-declare%
    (lambda (_%stx246564%_)
      (let* ((_%$%e246565246572%_ _%stx246564%_)
             (_%$%E246567246576%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246565246572%_)))
             (_%$%E246566246590%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246565246572%_)
                    (let ((_%$%e246568246580%_
                           (##fast-call gx#syntax-e _%$%e246565246572%_)))
                      (let ((_%$%hd246569246583%_ (##car _%$%e246568246580%_))
                            (_%$%tl246570246585%_ (##cdr _%$%e246568246580%_)))
                        (let ((_%decls246588%_ _%$%tl246570246585%_))
                          (cons '%#declare _%decls246588%_))))
                    (_%$%E246567246576%_)))))
        (_%$%E246566246590%_))))
  (define gx#core-compile-top-lambda%
    (lambda (_%stx246534%_)
      (let* ((_%$%e246535246542%_ _%stx246534%_)
             (_%$%E246537246546%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246535246542%_)))
             (_%$%E246536246560%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246535246542%_)
                    (let ((_%$%e246538246550%_
                           (##fast-call gx#syntax-e _%$%e246535246542%_)))
                      (let ((_%$%hd246539246553%_ (##car _%$%e246538246550%_))
                            (_%$%tl246540246555%_ (##cdr _%$%e246538246550%_)))
                        (let ((_%clause246558%_ _%$%tl246540246555%_))
                          (cons '%#lambda
                                (gx#core-compile-top-lambda-clause
                                 _%clause246558%_)))))
                    (_%$%E246537246546%_)))))
        (_%$%E246536246560%_))))
  (define gx#core-compile-top-lambda-clause
    (lambda (_%stx246491%_)
      (let* ((_%$%e246492246502%_ _%stx246491%_)
             (_%$%E246494246506%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246492246502%_)))
             (_%$%E246493246530%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246492246502%_)
                    (let ((_%$%e246495246510%_
                           (##fast-call gx#syntax-e _%$%e246492246502%_)))
                      (let ((_%$%hd246496246513%_ (##car _%$%e246495246510%_))
                            (_%$%tl246497246515%_ (##cdr _%$%e246495246510%_)))
                        (let ((_%hd246518%_ _%$%hd246496246513%_))
                          (if (##fast-call gx#stx-pair? _%$%tl246497246515%_)
                              (let ((_%$%e246498246520%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl246497246515%_)))
                                (let ((_%$%hd246499246523%_
                                       (##car _%$%e246498246520%_))
                                      (_%$%tl246500246525%_
                                       (##cdr _%$%e246498246520%_)))
                                  (let ((_%body246528%_ _%$%hd246499246523%_))
                                    (if (##fast-call
                                         gx#stx-null?
                                         _%$%tl246500246525%_)
                                        (cons (##fast-call
                                               gx#stx-map1
                                               gx#core-compile-top-runtime-bind
                                               _%hd246518%_)
                                              (cons (gx#core-compile-top-syntax
                                                     _%body246528%_)
                                                    '()))
                                        (_%$%E246494246506%_)))))
                              (_%$%E246494246506%_)))))
                    (_%$%E246494246506%_)))))
        (_%$%E246493246530%_))))
  (define gx#core-compile-top-case-lambda%
    (lambda (_%stx246461%_)
      (let* ((_%$%e246462246469%_ _%stx246461%_)
             (_%$%E246464246473%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246462246469%_)))
             (_%$%E246463246487%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246462246469%_)
                    (let ((_%$%e246465246477%_
                           (##fast-call gx#syntax-e _%$%e246462246469%_)))
                      (let ((_%$%hd246466246480%_ (##car _%$%e246465246477%_))
                            (_%$%tl246467246482%_ (##cdr _%$%e246465246477%_)))
                        (let ((_%clauses246485%_ _%$%tl246467246482%_))
                          (cons '%#case-lambda
                                (##fast-call
                                 gx#stx-map1
                                 gx#core-compile-top-lambda-clause
                                 _%clauses246485%_)))))
                    (_%$%E246464246473%_)))))
        (_%$%E246463246487%_))))
  (define gx#core-compile-top-let-values%__%
    (lambda (_%stx246396%_ _%form246397%_)
      (let* ((_%$%e246398246411%_ _%stx246396%_)
             (_%$%E246400246415%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246398246411%_)))
             (_%$%E246399246447%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246398246411%_)
                    (let ((_%$%e246401246419%_
                           (##fast-call gx#syntax-e _%$%e246398246411%_)))
                      (let ((_%$%hd246402246422%_ (##car _%$%e246401246419%_))
                            (_%$%tl246403246424%_ (##cdr _%$%e246401246419%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246403246424%_)
                            (let ((_%$%e246404246427%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246403246424%_)))
                              (let ((_%$%hd246405246430%_
                                     (##car _%$%e246404246427%_))
                                    (_%$%tl246406246432%_
                                     (##cdr _%$%e246404246427%_)))
                                (let ((_%hd246435%_ _%$%hd246405246430%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl246406246432%_)
                                      (let ((_%$%e246407246437%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl246406246432%_)))
                                        (let ((_%$%hd246408246440%_
                                               (##car _%$%e246407246437%_))
                                              (_%$%tl246409246442%_
                                               (##cdr _%$%e246407246437%_)))
                                          (let ((_%body246445%_
                                                 _%$%hd246408246440%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl246409246442%_)
                                                (cons _%form246397%_
                                                      (cons (##fast-call
                                                             gx#stx-map1
                                                             gx#core-compile-top-lambda-clause
                                                             _%hd246435%_)
                                                            (cons (gx#core-compile-top-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%body246445%_)
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E246400246415%_)))))
                                      (_%$%E246400246415%_)))))
                            (_%$%E246400246415%_))))
                    (_%$%E246400246415%_)))))
        (_%$%E246399246447%_))))
  (define gx#core-compile-top-let-values%__0
    (lambda (_%stx246454%_)
      (let ((_%form246456%_ '%#let-values))
        (gx#core-compile-top-let-values%__% _%stx246454%_ _%form246456%_))))
  (define gx#core-compile-top-let-values%
    (lambda (_g247411_ #!optional (_g247412_ '#!missing-argument))
      (cond ((##eq? _g247412_ '#!missing-argument)
             (gx#core-compile-top-let-values%__0 _g247411_))
            (else (gx#core-compile-top-let-values%__% _g247411_ _g247412_)))))
  (define gx#core-compile-top-letrec-values%
    (lambda (_%stx246393%_)
      (gx#core-compile-top-let-values%__% _%stx246393%_ '%#letrec-values)))
  (define gx#core-compile-top-letrec*-values%
    (lambda (_%stx246391%_)
      (gx#core-compile-top-let-values%__% _%stx246391%_ '%#letrec*-values)))
  (define gx#core-compile-top-quote%
    (lambda (_%stx246350%_)
      (let* ((_%$%e246351246361%_ _%stx246350%_)
             (_%$%E246353246365%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246351246361%_)))
             (_%$%E246352246387%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246351246361%_)
                    (let ((_%$%e246354246369%_
                           (##fast-call gx#syntax-e _%$%e246351246361%_)))
                      (let ((_%$%hd246355246372%_ (##car _%$%e246354246369%_))
                            (_%$%tl246356246374%_ (##cdr _%$%e246354246369%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246356246374%_)
                            (let ((_%$%e246357246377%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246356246374%_)))
                              (let ((_%$%hd246358246380%_
                                     (##car _%$%e246357246377%_))
                                    (_%$%tl246359246382%_
                                     (##cdr _%$%e246357246377%_)))
                                (let ((_%e246385%_ _%$%hd246358246380%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl246359246382%_)
                                      (cons '%#quote
                                            (cons (##fast-call
                                                   gx#syntax->datum
                                                   _%e246385%_)
                                                  '()))
                                      (_%$%E246353246365%_)))))
                            (_%$%E246353246365%_))))
                    (_%$%E246353246365%_)))))
        (_%$%E246352246387%_))))
  (define gx#core-compile-top-quote-syntax%
    (lambda (_%stx246309%_)
      (let* ((_%$%e246310246320%_ _%stx246309%_)
             (_%$%E246312246324%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246310246320%_)))
             (_%$%E246311246346%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246310246320%_)
                    (let ((_%$%e246313246328%_
                           (##fast-call gx#syntax-e _%$%e246310246320%_)))
                      (let ((_%$%hd246314246331%_ (##car _%$%e246313246328%_))
                            (_%$%tl246315246333%_ (##cdr _%$%e246313246328%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246315246333%_)
                            (let ((_%$%e246316246336%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246315246333%_)))
                              (let ((_%$%hd246317246339%_
                                     (##car _%$%e246316246336%_))
                                    (_%$%tl246318246341%_
                                     (##cdr _%$%e246316246336%_)))
                                (let ((_%e246344%_ _%$%hd246317246339%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl246318246341%_)
                                      (cons '%#quote-syntax
                                            (cons (##fast-call
                                                   gx#core-quote-syntax__0
                                                   _%e246344%_)
                                                  '()))
                                      (_%$%E246312246324%_)))))
                            (_%$%E246312246324%_))))
                    (_%$%E246312246324%_)))))
        (_%$%E246311246346%_))))
  (define gx#core-compile-top-call%
    (lambda (_%stx246266%_)
      (let* ((_%$%e246267246277%_ _%stx246266%_)
             (_%$%E246269246281%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246267246277%_)))
             (_%$%E246268246305%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246267246277%_)
                    (let ((_%$%e246270246285%_
                           (##fast-call gx#syntax-e _%$%e246267246277%_)))
                      (let ((_%$%hd246271246288%_ (##car _%$%e246270246285%_))
                            (_%$%tl246272246290%_ (##cdr _%$%e246270246285%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246272246290%_)
                            (let ((_%$%e246273246293%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246272246290%_)))
                              (let ((_%$%hd246274246296%_
                                     (##car _%$%e246273246293%_))
                                    (_%$%tl246275246298%_
                                     (##cdr _%$%e246273246293%_)))
                                (let* ((_%rator246301%_ _%$%hd246274246296%_)
                                       (_%args246303%_ _%$%tl246275246298%_))
                                  (cons '%#call
                                        (cons (gx#core-compile-top-syntax
                                               _%rator246301%_)
                                              (##fast-call
                                               gx#stx-map1
                                               gx#core-compile-top-syntax
                                               _%args246303%_))))))
                            (_%$%E246269246281%_))))
                    (_%$%E246269246281%_)))))
        (_%$%E246268246305%_))))
  (define gx#core-compile-top-if%
    (lambda (_%stx246199%_)
      (let* ((_%$%e246200246216%_ _%stx246199%_)
             (_%$%E246202246220%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246200246216%_)))
             (_%$%E246201246262%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246200246216%_)
                    (let ((_%$%e246203246224%_
                           (##fast-call gx#syntax-e _%$%e246200246216%_)))
                      (let ((_%$%hd246204246227%_ (##car _%$%e246203246224%_))
                            (_%$%tl246205246229%_ (##cdr _%$%e246203246224%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246205246229%_)
                            (let ((_%$%e246206246232%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246205246229%_)))
                              (let ((_%$%hd246207246235%_
                                     (##car _%$%e246206246232%_))
                                    (_%$%tl246208246237%_
                                     (##cdr _%$%e246206246232%_)))
                                (let ((_%test246240%_ _%$%hd246207246235%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl246208246237%_)
                                      (let ((_%$%e246209246242%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl246208246237%_)))
                                        (let ((_%$%hd246210246245%_
                                               (##car _%$%e246209246242%_))
                                              (_%$%tl246211246247%_
                                               (##cdr _%$%e246209246242%_)))
                                          (let ((_%K246250%_
                                                 _%$%hd246210246245%_))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl246211246247%_)
                                                (let ((_%$%e246212246252%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl246211246247%_)))
                                                  (let ((_%$%hd246213246255%_
                                                         (##car _%$%e246212246252%_))
                                                        (_%$%tl246214246257%_
                                                         (##cdr _%$%e246212246252%_)))
                                                    (let ((_%E246260%_
                                                           _%$%hd246213246255%_))
                                                      (if (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl246214246257%_)
                                                          (cons '%#if
                                                                (cons (gx#core-compile-top-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%test246240%_)
                              (cons (gx#core-compile-top-syntax _%K246250%_)
                                    (cons (gx#core-compile-top-syntax
                                           _%E246260%_)
                                          '()))))
                  (_%$%E246202246220%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E246202246220%_)))))
                                      (_%$%E246202246220%_)))))
                            (_%$%E246202246220%_))))
                    (_%$%E246202246220%_)))))
        (_%$%E246201246262%_))))
  (define gx#core-compile-top-ref%
    (lambda (_%stx246158%_)
      (let* ((_%$%e246159246169%_ _%stx246158%_)
             (_%$%E246161246173%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246159246169%_)))
             (_%$%E246160246195%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246159246169%_)
                    (let ((_%$%e246162246177%_
                           (##fast-call gx#syntax-e _%$%e246159246169%_)))
                      (let ((_%$%hd246163246180%_ (##car _%$%e246162246177%_))
                            (_%$%tl246164246182%_ (##cdr _%$%e246162246177%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246164246182%_)
                            (let ((_%$%e246165246185%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246164246182%_)))
                              (let ((_%$%hd246166246188%_
                                     (##car _%$%e246165246185%_))
                                    (_%$%tl246167246190%_
                                     (##cdr _%$%e246165246185%_)))
                                (let ((_%id246193%_ _%$%hd246166246188%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl246167246190%_)
                                      (if (##fast-call
                                           gx#identifier?
                                           _%id246193%_)
                                          (cons '%#ref
                                                (cons (gx#core-compile-top-runtime-ref
                                                       _%id246193%_)
                                                      '()))
                                          (_%$%E246161246173%_))
                                      (_%$%E246161246173%_)))))
                            (_%$%E246161246173%_))))
                    (_%$%E246161246173%_)))))
        (_%$%E246160246195%_))))
  (define gx#core-compile-top-setq%
    (lambda (_%stx246104%_)
      (let* ((_%$%e246105246118%_ _%stx246104%_)
             (_%$%E246107246122%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e246105246118%_)))
             (_%$%E246106246154%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e246105246118%_)
                    (let ((_%$%e246108246126%_
                           (##fast-call gx#syntax-e _%$%e246105246118%_)))
                      (let ((_%$%hd246109246129%_ (##car _%$%e246108246126%_))
                            (_%$%tl246110246131%_ (##cdr _%$%e246108246126%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl246110246131%_)
                            (let ((_%$%e246111246134%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246110246131%_)))
                              (let ((_%$%hd246112246137%_
                                     (##car _%$%e246111246134%_))
                                    (_%$%tl246113246139%_
                                     (##cdr _%$%e246111246134%_)))
                                (let ((_%id246142%_ _%$%hd246112246137%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl246113246139%_)
                                      (let ((_%$%e246114246144%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl246113246139%_)))
                                        (let ((_%$%hd246115246147%_
                                               (##car _%$%e246114246144%_))
                                              (_%$%tl246116246149%_
                                               (##cdr _%$%e246114246144%_)))
                                          (let ((_%expr246152%_
                                                 _%$%hd246115246147%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl246116246149%_)
                                                (if (##fast-call
                                                     gx#identifier?
                                                     _%id246142%_)
                                                    (cons '%#set!
                                                          (cons (gx#core-compile-top-runtime-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%id246142%_)
                        (cons (gx#core-compile-top-syntax _%expr246152%_)
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E246107246122%_))
                                                (_%$%E246107246122%_)))))
                                      (_%$%E246107246122%_)))))
                            (_%$%E246107246122%_))))
                    (_%$%E246107246122%_)))))
        (_%$%E246106246154%_))))
  (define gx#core-compile-top-runtime-ref
    (lambda (_%id246098%_)
      (let ((_%$e246100%_ (##fast-call gx#resolve-identifier__0 _%id246098%_)))
        (if _%$e246100%_
            (##unchecked-structure-ref _%$e246100%_ '1 '#f '#f)
            _%id246098%_))))
  (define gx#core-compile-top-runtime-bind
    (lambda (_%hd246096%_)
      (if (##fast-call gx#identifier? _%hd246096%_)
          (gx#core-compile-top-runtime-ref _%hd246096%_)
          '#f))))
