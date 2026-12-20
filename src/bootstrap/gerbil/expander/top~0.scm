(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#core-expand-begin%
    (lambda (_%stx241202%_)
      (letrec ((_%expand-special241204%_
                (lambda (_%hd241206%_ _%K241207%_ _%rest241208%_ _%r241209%_)
                  (_%K241207%_
                   _%rest241208%_
                   (cons (##fast-call gx#core-expand-top _%hd241206%_)
                         _%r241209%_)))))
        (##fast-call
         gx#core-expand-block__0
         _%stx241202%_
         _%expand-special241204%_))))
  (define gx#core-expand-begin-syntax%
    (lambda (_%stx240785%_)
      (letrec* ((_%pending-types240787%_ '())
                (_%expand-special240790%_
                 (lambda (_%hd240932%_ _%K240933%_ _%rest240934%_ _%r240935%_)
                   (let* ((_%K*240939%_
                           (lambda (_%e240937%_)
                             (_%K240933%_
                              _%rest240934%_
                              (cons _%e240937%_ _%r240935%_))))
                          (_%$%e240940241002%_ _%hd240932%_)
                          (_%$%E240988241006%_
                           (lambda ()
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid syntax-case clause"
                              _%$%e240940241002%_)))
                          (_%$%E240984241048%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e240940241002%_)
                                 (let ((_%$%e240989241010%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e240940241002%_)))
                                   (let ((_%$%hd240990241013%_
                                          (##car _%$%e240989241010%_))
                                         (_%$%tl240991241015%_
                                          (##cdr _%$%e240989241010%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd240990241013%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd240990241013%_
                                               '%#bind-runtime-properties!))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl240991241015%_)
                                             (let ((_%$%e240992241018%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl240991241015%_)))
                                               (let ((_%$%hd240993241021%_
                                                      (##car _%$%e240992241018%_))
                                                     (_%$%tl240994241023%_
                                                      (##cdr _%$%e240992241018%_)))
                                                 (if (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd240993241021%_)
                                                     (let ((_%$%e240998241026%_
                                                            (##fast-call
                                                             gx#syntax-e
                                                             _%$%hd240993241021%_)))
                                                       (let ((_%$%hd240999241029%_
                                                              (##car _%$%e240998241026%_))
                                                             (_%$%tl241000241031%_
                                                              (##cdr _%$%e240998241026%_)))
                                                         (let ((_%id241034%_
                                                                _%$%hd240999241029%_))
                                                           (if (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl241000241031%_)
                                                               (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#stx-pair?
                            _%$%tl240994241023%_)
                           (let ((_%$%e240995241036%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl240994241023%_)))
                             (let ((_%$%hd240996241039%_
                                    (##car _%$%e240995241036%_))
                                   (_%$%tl240997241041%_
                                    (##cdr _%$%e240995241036%_)))
                               (let ((_%props241044%_ _%$%hd240996241039%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl240997241041%_)
                                     (let ((_%bind241046%_
                                            (##fast-call
                                             gx#resolve-identifier__0
                                             _%id241034%_)))
                                       (set! _%pending-types240787%_
                                             (gx#core-bind-head-properties!__0
                                              _%bind241046%_
                                              _%props241044%_
                                              _%pending-types240787%_))
                                       (_%K240933%_
                                        _%rest240934%_
                                        _%r240935%_))
                                     (_%$%E240988241006%_)))))
                           (_%$%E240988241006%_))
                       (_%$%E240988241006%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E240988241006%_))))
                                             (_%$%E240988241006%_))
                                         (_%$%E240988241006%_))))
                                 (_%$%E240988241006%_))))
                          (_%$%E240974241060%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e240940241002%_)
                                 (let ((_%$%e240985241052%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e240940241002%_)))
                                   (let ((_%$%hd240986241055%_
                                          (##car _%$%e240985241052%_))
                                         (_%$%tl240987241057%_
                                          (##cdr _%$%e240985241052%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd240986241055%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd240986241055%_
                                               '%#define-runtime))
                                         (_%K*240939%_
                                          (gx#core-expand-define-runtime%
                                           _%hd240932%_))
                                         (_%$%E240984241048%_))))
                                 (_%$%E240984241048%_))))
                          (_%$%E240970241096%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e240940241002%_)
                                 (let ((_%$%e240975241064%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e240940241002%_)))
                                   (let ((_%$%hd240976241067%_
                                          (##car _%$%e240975241064%_))
                                         (_%$%tl240977241069%_
                                          (##cdr _%$%e240975241064%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd240976241067%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd240976241067%_
                                               '%#define-runtime))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl240977241069%_)
                                             (let ((_%$%e240978241072%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl240977241069%_)))
                                               (let ((_%$%hd240979241075%_
                                                      (##car _%$%e240978241072%_))
                                                     (_%$%tl240980241077%_
                                                      (##cdr _%$%e240978241072%_)))
                                                 (let ((_%id241080%_
                                                        _%$%hd240979241075%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl240980241077%_)
                                                       (let ((_%$%e240981241082%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl240980241077%_)))
                                                         (let ((_%$%hd240982241085%_
                                                                (##car _%$%e240981241082%_))
                                                               (_%$%tl240983241087%_
                                                                (##cdr _%$%e240981241082%_)))
                                                           (let* ((_%eid241090%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd240982241085%_)
                          (_%props241092%_ _%$%tl240983241087%_))
                     (if (and (##fast-call gx#identifier? _%id241080%_)
                              (##fast-call gx#identifier? _%eid241090%_)
                              (##fast-call gx#stx-list? _%props241092%_)
                              (not (##fast-call gx#stx-null? _%props241092%_)))
                         (let ((_%head241094%_
                                (gx#core-expand-define-runtime%
                                 (##fast-call
                                  gx#core-cons
                                  '%#define-runtime
                                  (cons _%id241080%_
                                        (cons _%eid241090%_ '()))))))
                           (set! _%pending-types240787%_
                                 (gx#core-bind-head-properties!__%
                                  (##fast-call
                                   gx#resolve-identifier__0
                                   _%id241080%_)
                                  _%props241092%_
                                  _%pending-types240787%_
                                  '#t))
                           (_%K*240939%_ _%head241094%_))
                         (_%$%E240974241060%_)))))
               (_%$%E240974241060%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E240974241060%_))
                                         (_%$%E240974241060%_))))
                                 (_%$%E240974241060%_))))
                          (_%$%E240966241108%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e240940241002%_)
                                 (let ((_%$%e240971241100%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e240940241002%_)))
                                   (let ((_%$%hd240972241103%_
                                          (##car _%$%e240971241100%_))
                                         (_%$%tl240973241105%_
                                          (##cdr _%$%e240971241100%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd240972241103%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd240972241103%_
                                               '%#define-alias))
                                         (_%K*240939%_
                                          (gx#core-expand-define-alias%
                                           _%hd240932%_))
                                         (_%$%E240970241096%_))))
                                 (_%$%E240970241096%_))))
                          (_%$%E240956241120%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e240940241002%_)
                                 (let ((_%$%e240967241112%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e240940241002%_)))
                                   (let ((_%$%hd240968241115%_
                                          (##car _%$%e240967241112%_))
                                         (_%$%tl240969241117%_
                                          (##cdr _%$%e240967241112%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd240968241115%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd240968241115%_
                                               '%#define-syntax))
                                         (_%K*240939%_
                                          (gx#core-expand-define-syntax%
                                           _%hd240932%_))
                                         (_%$%E240966241108%_))))
                                 (_%$%E240966241108%_))))
                          (_%$%E240946241152%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e240940241002%_)
                                 (let ((_%$%e240957241124%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e240940241002%_)))
                                   (let ((_%$%hd240958241127%_
                                          (##car _%$%e240957241124%_))
                                         (_%$%tl240959241129%_
                                          (##cdr _%$%e240957241124%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd240958241127%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd240958241127%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl240959241129%_)
                                             (let ((_%$%e240960241132%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl240959241129%_)))
                                               (let ((_%$%hd240961241135%_
                                                      (##car _%$%e240960241132%_))
                                                     (_%$%tl240962241137%_
                                                      (##cdr _%$%e240960241132%_)))
                                                 (let ((_%hd-bind241140%_
                                                        _%$%hd240961241135%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl240962241137%_)
                                                       (let ((_%$%e240963241142%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl240962241137%_)))
                                                         (let ((_%$%hd240964241145%_
                                                                (##car _%$%e240963241142%_))
                                                               (_%$%tl240965241147%_
                                                                (##cdr _%$%e240963241142%_)))
                                                           (let ((_%expr241150%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd240964241145%_))
                     (if (##fast-call gx#stx-null? _%$%tl240965241147%_)
                         (if (gx#core-bind-values? _%hd-bind241140%_)
                             (begin
                               (gx#core-bind-values!__0 _%hd-bind241140%_)
                               (_%K*240939%_ _%hd240932%_))
                             (_%$%E240956241120%_))
                         (_%$%E240956241120%_)))))
               (_%$%E240956241120%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E240956241120%_))
                                         (_%$%E240956241120%_))))
                                 (_%$%E240956241120%_))))
                          (_%$%E240942241186%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e240940241002%_)
                                 (let ((_%$%e240947241156%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e240940241002%_)))
                                   (let ((_%$%hd240948241159%_
                                          (##car _%$%e240947241156%_))
                                         (_%$%tl240949241161%_
                                          (##cdr _%$%e240947241156%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd240948241159%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd240948241159%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl240949241161%_)
                                             (let ((_%$%e240950241164%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl240949241161%_)))
                                               (let ((_%$%hd240951241167%_
                                                      (##car _%$%e240950241164%_))
                                                     (_%$%tl240952241169%_
                                                      (##cdr _%$%e240950241164%_)))
                                                 (let ((_%hd-bind241172%_
                                                        _%$%hd240951241167%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl240952241169%_)
                                                       (let ((_%$%e240953241174%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl240952241169%_)))
                                                         (let ((_%$%hd240954241177%_
                                                                (##car _%$%e240953241174%_))
                                                               (_%$%tl240955241179%_
                                                                (##cdr _%$%e240953241174%_)))
                                                           (let* ((_%expr241182%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd240954241177%_)
                          (_%props241184%_ _%$%tl240955241179%_))
                     (if (and (gx#core-bind-values? _%hd-bind241172%_)
                              (##fast-call gx#stx-list? _%props241184%_)
                              (not (##fast-call gx#stx-null? _%props241184%_)))
                         (begin
                           (gx#core-bind-values!__0 _%hd-bind241172%_)
                           (_%K240933%_
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#bind-runtime-properties!
                                   (cons _%hd-bind241172%_
                                         (cons _%props241184%_ '())))
                                  _%rest240934%_)
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#define-values
                                   (cons _%hd-bind241172%_
                                         (cons _%expr241182%_ '())))
                                  _%r240935%_)))
                         (_%$%E240946241152%_)))))
               (_%$%E240946241152%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E240946241152%_))
                                         (_%$%E240946241152%_))))
                                 (_%$%E240946241152%_))))
                          (_%$%E240941241198%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e240940241002%_)
                                 (let ((_%$%e240943241190%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e240940241002%_)))
                                   (let ((_%$%hd240944241193%_
                                          (##car _%$%e240943241190%_))
                                         (_%$%tl240945241195%_
                                          (##cdr _%$%e240943241190%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd240944241193%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd240944241193%_
                                               '%#begin-syntax))
                                         (_%K*240939%_
                                          (gx#core-expand-begin-syntax%
                                           _%hd240932%_))
                                         (_%$%E240942241186%_))))
                                 (_%$%E240942241186%_)))))
                     (_%$%E240941241198%_))))
                (_%eval-body240791%_
                 (lambda (_%rbody240801%_)
                   (let _%lp240803%_ ((_%rest240805%_ _%rbody240801%_)
                                      (_%body240806%_ '())
                                      (_%ebody240807%_ '()))
                     (let* ((_%$%rest240808240816%_ _%rest240805%_)
                            (_%$%else240810240824%_
                             (lambda ()
                               (values _%body240806%_
                                       (##fast-call
                                        gx#eval-syntax*
                                        (##fast-call
                                         gx#core-quote-syntax__1
                                         (##fast-call
                                          gx#core-cons
                                          '%#begin
                                          _%ebody240807%_)
                                         (##fast-call
                                          gx#stx-source
                                          _%stx240785%_))))))
                            (_%$%K240812240920%_
                             (lambda (_%rest240827%_ _%hd240828%_)
                               (let* ((_%$%e240829240850%_ _%hd240828%_)
                                      (_%$%E240845240856%_
                                       (lambda ()
                                         (let ((_%expr240854%_
                                                (##fast-call
                                                 gx#core-expand-expression
                                                 _%hd240828%_)))
                                           (_%lp240803%_
                                            _%rest240827%_
                                            (cons _%expr240854%_
                                                  _%body240806%_)
                                            (cons _%expr240854%_
                                                  _%ebody240807%_)))))
                                      (_%$%E240841240870%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e240829240850%_)
                                             (let ((_%$%e240846240860%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e240829240850%_)))
                                               (let ((_%$%hd240847240863%_
                                                      (##car _%$%e240846240860%_))
                                                     (_%$%tl240848240865%_
                                                      (##cdr _%$%e240846240860%_)))
                                                 (let ((_%form240868%_
                                                        _%$%hd240847240863%_))
                                                   (if (##fast-call
                                                        gx#core-bound-identifier?__%
                                                        _%form240868%_
                                                        gx#special-form-binding?)
                                                       (_%lp240803%_
                                                        _%rest240827%_
                                                        (cons _%hd240828%_
                                                              _%body240806%_)
                                                        (cons _%hd240828%_
                                                              _%ebody240807%_))
                                                       (_%$%E240845240856%_)))))
                                             (_%$%E240845240856%_))))
                                      (_%$%E240831240882%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e240829240850%_)
                                             (let ((_%$%e240842240874%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e240829240850%_)))
                                               (let ((_%$%hd240843240877%_
                                                      (##car _%$%e240842240874%_))
                                                     (_%$%tl240844240879%_
                                                      (##cdr _%$%e240842240874%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd240843240877%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd240843240877%_
                                                           '%#begin-syntax))
                                                     (_%lp240803%_
                                                      _%rest240827%_
                                                      (cons _%hd240828%_
                                                            _%body240806%_)
                                                      _%ebody240807%_)
                                                     (_%$%E240841240870%_))))
                                             (_%$%E240841240870%_))))
                                      (_%$%E240830240916%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e240829240850%_)
                                             (let ((_%$%e240832240886%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e240829240850%_)))
                                               (let ((_%$%hd240833240889%_
                                                      (##car _%$%e240832240886%_))
                                                     (_%$%tl240834240891%_
                                                      (##cdr _%$%e240832240886%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd240833240889%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd240833240889%_
                                                           '%#define-values))
                                                     (if (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl240834240891%_)
                                                         (let ((_%$%e240835240894%_
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#syntax-e
                         _%$%tl240834240891%_)))
                   (let ((_%$%hd240836240897%_ (##car _%$%e240835240894%_))
                         (_%$%tl240837240899%_ (##cdr _%$%e240835240894%_)))
                     (let ((_%hd-bind240902%_ _%$%hd240836240897%_))
                       (if (##fast-call gx#stx-pair? _%$%tl240837240899%_)
                           (let ((_%$%e240838240904%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl240837240899%_)))
                             (let ((_%$%hd240839240907%_
                                    (##car _%$%e240838240904%_))
                                   (_%$%tl240840240909%_
                                    (##cdr _%$%e240838240904%_)))
                               (let ((_%expr240912%_ _%$%hd240839240907%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl240840240909%_)
                                     (let ((_%ehd240914%_
                                            (##fast-call
                                             gx#core-quote-syntax__1
                                             (cons (##fast-call
                                                    gx#core-quote-syntax__0
                                                    '%#define-values)
                                                   (cons (gx#core-quote-bind-values
                                                          _%hd-bind240902%_)
                                                         (cons (##fast-call
                                                                gx#core-expand-expression
                                                                _%expr240912%_)
                                                               '())))
                                             (##fast-call
                                              gx#stx-source
                                              _%hd240828%_))))
                                       (_%lp240803%_
                                        _%rest240827%_
                                        (cons _%ehd240914%_ _%body240806%_)
                                        (cons _%ehd240914%_ _%ebody240807%_)))
                                     (_%$%E240831240882%_)))))
                           (_%$%E240831240882%_)))))
                 (_%$%E240831240882%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E240831240882%_))))
                                             (_%$%E240831240882%_)))))
                                 (_%$%E240830240916%_)))))
                       (if (pair? _%$%rest240808240816%_)
                           (let ((_%$%hd240813240923%_
                                  (##car _%$%rest240808240816%_))
                                 (_%$%tl240814240925%_
                                  (##cdr _%$%rest240808240816%_)))
                             (let* ((_%hd240928%_ _%$%hd240813240923%_)
                                    (_%rest240930%_ _%$%tl240814240925%_))
                               (_%$%K240812240920%_
                                _%rest240930%_
                                _%hd240928%_)))
                           (_%$%else240810240824%_)))))))
        (##fast-call
         call-with-parameters__1
         (lambda ()
           (let ((_%rbody240796%_
                  (##fast-call
                   gx#core-expand-block__%
                   _%stx240785%_
                   _%expand-special240790%_
                   '#f
                   (lambda (_%expr240794%_)
                     (if (null? _%pending-types240787%_)
                         (##fast-call gx#core-expand-expression _%expr240794%_)
                         _%expr240794%_)))))
             (gx#core-bind-pending-types! _%pending-types240787%_)
             (let ((_g241235_ (_%eval-body240791%_ _%rbody240796%_)))
               (begin
                 #!void
                 (let ((_%expanded-body240798%_ (##values-ref _g241235_ 0))
                       (_%value240799%_ (##values-ref _g241235_ 1)))
                   (##fast-call
                    gx#core-quote-syntax__1
                    (if (##structure-instance-of?
                         (gx#current-expander-context)
                         'gx#module-context::t)
                        (##fast-call
                         gx#core-cons
                         '%#begin-syntax
                         _%expanded-body240798%_)
                        (cons (##fast-call gx#core-quote-syntax__0 '%#quote)
                              (cons _%value240799%_ '())))
                    (##fast-call gx#stx-source _%stx240785%_)))))))
         gx#current-expander-phi
         (fx+ (gx#current-expander-phi) '1)))))
  (define gx#core-expand-begin-foreign%
    (lambda (_%stx240755%_)
      (let* ((_%$%e240756240763%_ _%stx240755%_)
             (_%$%E240758240767%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240756240763%_)))
             (_%$%E240757240781%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240756240763%_)
                    (let ((_%$%e240759240771%_
                           (##fast-call gx#syntax-e _%$%e240756240763%_)))
                      (let ((_%$%hd240760240774%_ (##car _%$%e240759240771%_))
                            (_%$%tl240761240776%_ (##cdr _%$%e240759240771%_)))
                        (let ((_%body240779%_ _%$%tl240761240776%_))
                          (if (##fast-call gx#stx-list? _%body240779%_)
                              (##fast-call
                               gx#core-quote-syntax__1
                               (##fast-call
                                gx#core-cons
                                '%#begin-foreign
                                _%body240779%_)
                               (##fast-call gx#stx-source _%stx240755%_))
                              (_%$%E240758240767%_)))))
                    (_%$%E240758240767%_)))))
        (_%$%E240757240781%_))))
  (define gx#core-expand-begin-module%
    (lambda (_%stx240753%_)
      (gx#raise-syntax-error '#f '"Illegal expansion" _%stx240753%_)))
  (define gx#core-expand-begin-annotation%
    (lambda (_%stx240699%_)
      (let* ((_%$%e240700240713%_ _%stx240699%_)
             (_%$%E240702240717%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240700240713%_)))
             (_%$%E240701240749%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240700240713%_)
                    (let ((_%$%e240703240721%_
                           (##fast-call gx#syntax-e _%$%e240700240713%_)))
                      (let ((_%$%hd240704240724%_ (##car _%$%e240703240721%_))
                            (_%$%tl240705240726%_ (##cdr _%$%e240703240721%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240705240726%_)
                            (let ((_%$%e240706240729%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240705240726%_)))
                              (let ((_%$%hd240707240732%_
                                     (##car _%$%e240706240729%_))
                                    (_%$%tl240708240734%_
                                     (##cdr _%$%e240706240729%_)))
                                (let ((_%ann240737%_ _%$%hd240707240732%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl240708240734%_)
                                      (let ((_%$%e240709240739%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl240708240734%_)))
                                        (let ((_%$%hd240710240742%_
                                               (##car _%$%e240709240739%_))
                                              (_%$%tl240711240744%_
                                               (##cdr _%$%e240709240739%_)))
                                          (let ((_%expr240747%_
                                                 _%$%hd240710240742%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl240711240744%_)
                                                (##fast-call
                                                 gx#core-quote-syntax__1
                                                 (cons (##fast-call
                                                        gx#core-quote-syntax__0
                                                        '%#begin-annotation)
                                                       (cons _%ann240737%_
                                                             (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#core-expand-expression
                            _%expr240747%_)
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (##fast-call
                                                  gx#stx-source
                                                  _%stx240699%_))
                                                (_%$%E240702240717%_)))))
                                      (_%$%E240702240717%_)))))
                            (_%$%E240702240717%_))))
                    (_%$%E240702240717%_)))))
        (_%$%E240701240749%_))))
  (define gx#core-expand-local-block
    (lambda (_%stx240324%_ _%body240325%_)
      (letrec ((_%expand-special240327%_
                (lambda (_%hd240694%_ _%K240695%_ _%rest240696%_ _%r240697%_)
                  (_%K240695%_
                   '()
                   (cons (_%expand-internal240328%_
                          _%hd240694%_
                          _%rest240696%_)
                         _%r240697%_))))
               (_%expand-internal240328%_
                (lambda (_%hd240690%_ _%rest240691%_)
                  (##fast-call
                   call-with-parameters__1
                   (lambda ()
                     (_%wrap-internal240330%_
                      (##fast-call
                       gx#core-expand-block__1
                       (##fast-call
                        gx#stx-wrap-source
                        (cons '%#begin (cons _%hd240690%_ _%rest240691%_))
                        (##fast-call gx#stx-source _%stx240324%_))
                       _%expand-internal-special240329%_
                       '#f)))
                   gx#current-expander-context
                   (let ((__obj241219
                          (##structure
                           gx#local-context::t
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f)))
                     (##fast-call gx#local-context:::init!__0 __obj241219)
                     __obj241219))))
               (_%expand-internal-special240329%_
                (lambda (_%hd240486%_ _%K240487%_ _%rest240488%_ _%r240489%_)
                  (let* ((_%$%e240490240538%_ _%hd240486%_)
                         (_%$%E240533240542%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e240490240538%_)))
                         (_%$%E240520240554%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e240490240538%_)
                                (let ((_%$%e240534240546%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e240490240538%_)))
                                  (let ((_%$%hd240535240549%_
                                         (##car _%$%e240534240546%_))
                                        (_%$%tl240536240551%_
                                         (##cdr _%$%e240534240546%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd240535240549%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd240535240549%_
                                              '%#declare))
                                        (_%K240487%_
                                         _%rest240488%_
                                         (cons (gx#core-expand-declare%
                                                _%hd240486%_)
                                               _%r240489%_))
                                        (_%$%E240533240542%_))))
                                (_%$%E240533240542%_))))
                         (_%$%E240516240596%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e240490240538%_)
                                (let ((_%$%e240521240558%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e240490240538%_)))
                                  (let ((_%$%hd240522240561%_
                                         (##car _%$%e240521240558%_))
                                        (_%$%tl240523240563%_
                                         (##cdr _%$%e240521240558%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd240522240561%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd240522240561%_
                                              '%#bind-runtime-properties!))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl240523240563%_)
                                            (let ((_%$%e240524240566%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl240523240563%_)))
                                              (let ((_%$%hd240525240569%_
                                                     (##car _%$%e240524240566%_))
                                                    (_%$%tl240526240571%_
                                                     (##cdr _%$%e240524240566%_)))
                                                (if (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd240525240569%_)
                                                    (let ((_%$%e240530240574%_
                                                           (##fast-call
                                                            gx#syntax-e
                                                            _%$%hd240525240569%_)))
                                                      (let ((_%$%hd240531240577%_
                                                             (##car _%$%e240530240574%_))
                                                            (_%$%tl240532240579%_
                                                             (##cdr _%$%e240530240574%_)))
                                                        (let ((_%id240582%_
                                                               _%$%hd240531240577%_))
                                                          (if (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl240532240579%_)
                                                              (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#stx-pair?
                           _%$%tl240526240571%_)
                          (let ((_%$%e240527240584%_
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%tl240526240571%_)))
                            (let ((_%$%hd240528240587%_
                                   (##car _%$%e240527240584%_))
                                  (_%$%tl240529240589%_
                                   (##cdr _%$%e240527240584%_)))
                              (let ((_%props240592%_ _%$%hd240528240587%_))
                                (if (##fast-call
                                     gx#stx-null?
                                     _%$%tl240529240589%_)
                                    (let ((_%bind240594%_
                                           (##fast-call
                                            gx#resolve-identifier__0
                                            _%id240582%_)))
                                      (gx#core-bind-runtime-properties!__0
                                       _%bind240594%_
                                       _%props240592%_)
                                      (_%K240487%_ _%rest240488%_ _%r240489%_))
                                    (_%$%E240520240554%_)))))
                          (_%$%E240520240554%_))
                      (_%$%E240520240554%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E240520240554%_))))
                                            (_%$%E240520240554%_))
                                        (_%$%E240520240554%_))))
                                (_%$%E240520240554%_))))
                         (_%$%E240512240608%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e240490240538%_)
                                (let ((_%$%e240517240600%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e240490240538%_)))
                                  (let ((_%$%hd240518240603%_
                                         (##car _%$%e240517240600%_))
                                        (_%$%tl240519240605%_
                                         (##cdr _%$%e240517240600%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd240518240603%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd240518240603%_
                                              '%#define-alias))
                                        (begin
                                          (gx#core-expand-define-alias%
                                           _%hd240486%_)
                                          (_%K240487%_
                                           _%rest240488%_
                                           _%r240489%_))
                                        (_%$%E240516240596%_))))
                                (_%$%E240516240596%_))))
                         (_%$%E240502240620%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e240490240538%_)
                                (let ((_%$%e240513240612%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e240490240538%_)))
                                  (let ((_%$%hd240514240615%_
                                         (##car _%$%e240513240612%_))
                                        (_%$%tl240515240617%_
                                         (##cdr _%$%e240513240612%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd240514240615%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd240514240615%_
                                              '%#define-syntax))
                                        (begin
                                          (gx#core-expand-define-syntax%
                                           _%hd240486%_)
                                          (_%K240487%_
                                           _%rest240488%_
                                           _%r240489%_))
                                        (_%$%E240512240608%_))))
                                (_%$%E240512240608%_))))
                         (_%$%E240492240652%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e240490240538%_)
                                (let ((_%$%e240503240624%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e240490240538%_)))
                                  (let ((_%$%hd240504240627%_
                                         (##car _%$%e240503240624%_))
                                        (_%$%tl240505240629%_
                                         (##cdr _%$%e240503240624%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd240504240627%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd240504240627%_
                                              '%#define-values))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl240505240629%_)
                                            (let ((_%$%e240506240632%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl240505240629%_)))
                                              (let ((_%$%hd240507240635%_
                                                     (##car _%$%e240506240632%_))
                                                    (_%$%tl240508240637%_
                                                     (##cdr _%$%e240506240632%_)))
                                                (let ((_%hd-bind240640%_
                                                       _%$%hd240507240635%_))
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl240508240637%_)
                                                      (let ((_%$%e240509240642%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%tl240508240637%_)))
                                                        (let ((_%$%hd240510240645%_
                                                               (##car _%$%e240509240642%_))
                                                              (_%$%tl240511240647%_
                                                               (##cdr _%$%e240509240642%_)))
                                                          (let ((_%expr240650%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd240510240645%_))
                    (if (##fast-call gx#stx-null? _%$%tl240511240647%_)
                        (if (gx#core-bind-values? _%hd-bind240640%_)
                            (begin
                              (gx#core-bind-values!__0 _%hd-bind240640%_)
                              (_%K240487%_
                               _%rest240488%_
                               (cons _%hd240486%_ _%r240489%_)))
                            (_%$%E240502240620%_))
                        (_%$%E240502240620%_)))))
              (_%$%E240502240620%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E240502240620%_))
                                        (_%$%E240502240620%_))))
                                (_%$%E240502240620%_))))
                         (_%$%E240491240686%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e240490240538%_)
                                (let ((_%$%e240493240656%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e240490240538%_)))
                                  (let ((_%$%hd240494240659%_
                                         (##car _%$%e240493240656%_))
                                        (_%$%tl240495240661%_
                                         (##cdr _%$%e240493240656%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd240494240659%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd240494240659%_
                                              '%#define-values))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl240495240661%_)
                                            (let ((_%$%e240496240664%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl240495240661%_)))
                                              (let ((_%$%hd240497240667%_
                                                     (##car _%$%e240496240664%_))
                                                    (_%$%tl240498240669%_
                                                     (##cdr _%$%e240496240664%_)))
                                                (let ((_%hd-bind240672%_
                                                       _%$%hd240497240667%_))
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl240498240669%_)
                                                      (let ((_%$%e240499240674%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%tl240498240669%_)))
                                                        (let ((_%$%hd240500240677%_
                                                               (##car _%$%e240499240674%_))
                                                              (_%$%tl240501240679%_
                                                               (##cdr _%$%e240499240674%_)))
                                                          (let* ((_%expr240682%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd240500240677%_)
                         (_%props240684%_ _%$%tl240501240679%_))
                    (if (and (gx#core-bind-values? _%hd-bind240672%_)
                             (##fast-call gx#stx-list? _%props240684%_)
                             (not (##fast-call gx#stx-null? _%props240684%_)))
                        (begin
                          (gx#core-bind-values!__0 _%hd-bind240672%_)
                          (_%K240487%_
                           (cons (##fast-call
                                  gx#core-cons
                                  '%#bind-runtime-properties!
                                  (cons _%hd-bind240672%_
                                        (cons _%props240684%_ '())))
                                 _%rest240488%_)
                           (cons (##fast-call
                                  gx#core-cons
                                  '%#define-values
                                  (cons _%hd-bind240672%_
                                        (cons _%expr240682%_ '())))
                                 _%r240489%_)))
                        (_%$%E240492240652%_)))))
              (_%$%E240492240652%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E240492240652%_))
                                        (_%$%E240492240652%_))))
                                (_%$%E240492240652%_)))))
                    (_%$%E240491240686%_))))
               (_%wrap-internal240330%_
                (lambda (_%rbody240332%_)
                  (let _%lp240334%_ ((_%rest240336%_ _%rbody240332%_)
                                     (_%decls240337%_ '())
                                     (_%bind240338%_ '())
                                     (_%body240339%_ '()))
                    (let* ((_%$%e240340240347%_ _%rest240336%_)
                           (_%$%E240342240396%_
                            (lambda ()
                              (let* ((_%body240391%_
                                      (let* ((_%$%body240350240360%_
                                              _%body240339%_)
                                             (_%$%else240353240368%_
                                              (lambda ()
                                                (##fast-call
                                                 gx#core-quote-syntax__1
                                                 (##fast-call
                                                  gx#core-cons
                                                  '%#begin
                                                  _%body240339%_)
                                                 (##fast-call
                                                  gx#stx-source
                                                  _%stx240324%_)))))
                                        (let ((_%$%K240358240388%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; empty body"
                                                  _%stx240324%_)))
                                              (_%$%K240355240374%_
                                               (lambda (_%expr240372%_)
                                                 _%expr240372%_)))
                                          (let ((_%$%try-match240352240384%_
                                                 (lambda ()
                                                   (if (pair? _%$%body240350240360%_)
                                                       (let ((_%$%tl240357240379%_
                                                              (##cdr _%$%body240350240360%_))
                                                             (_%$%hd240356240377%_
                                                              (##car _%$%body240350240360%_)))
                                                         (if (null? _%$%tl240357240379%_)
                                                             (let ((_%expr240382%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd240356240377%_))
                       (_%$%K240355240374%_ _%expr240382%_))
                     (_%$%else240353240368%_)))
               (_%$%else240353240368%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (null? _%$%body240350240360%_)
                                                (_%$%K240358240388%_)
                                                (_%$%try-match240352240384%_))))))
                                     (_%body240393%_
                                      (if (null? _%bind240338%_)
                                          _%body240391%_
                                          (##fast-call
                                           gx#core-quote-syntax__1
                                           (cons (##fast-call
                                                  gx#core-quote-syntax__0
                                                  '%#letrec*-values)
                                                 (cons _%bind240338%_
                                                       (cons _%body240391%_
                                                             '())))
                                           (##fast-call
                                            gx#stx-source
                                            _%stx240324%_)))))
                                (if (null? _%decls240337%_)
                                    _%body240393%_
                                    (##fast-call
                                     gx#core-quote-syntax__1
                                     (cons (##fast-call
                                            gx#core-quote-syntax__0
                                            '%#begin-annotation)
                                           (cons _%decls240337%_
                                                 (cons _%body240393%_ '())))
                                     (##fast-call
                                      gx#stx-source
                                      _%stx240324%_))))))
                           (_%$%E240341240482%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%e240340240347%_)
                                  (let ((_%$%e240343240400%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%e240340240347%_)))
                                    (let ((_%$%hd240344240403%_
                                           (##car _%$%e240343240400%_))
                                          (_%$%tl240345240405%_
                                           (##cdr _%$%e240343240400%_)))
                                      (let* ((_%hd240408%_
                                              _%$%hd240344240403%_)
                                             (_%rest240410%_
                                              _%$%tl240345240405%_)
                                             (_%$%e240411240428%_ _%hd240408%_)
                                             (_%$%E240423240432%_
                                              (lambda ()
                                                (if (null? _%bind240338%_)
                                                    (_%lp240334%_
                                                     _%rest240410%_
                                                     _%decls240337%_
                                                     _%bind240338%_
                                                     (cons _%hd240408%_
                                                           _%body240339%_))
                                                    (_%lp240334%_
                                                     _%rest240410%_
                                                     _%decls240337%_
                                                     (cons (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%hd240408%_ '()))
                   _%bind240338%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%body240339%_))))
                                             (_%$%E240413240446%_
                                              (lambda ()
                                                (if (##fast-call
                                                     gx#stx-pair?
                                                     _%$%e240411240428%_)
                                                    (let ((_%$%e240424240436%_
                                                           (##fast-call
                                                            gx#syntax-e
                                                            _%$%e240411240428%_)))
                                                      (let ((_%$%hd240425240439%_
                                                             (##car _%$%e240424240436%_))
                                                            (_%$%tl240426240441%_
                                                             (##cdr _%$%e240424240436%_)))
                                                        (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#identifier?
                          _%$%hd240425240439%_)
                         (##fast-call
                          gx#core-identifier=?
                          _%$%hd240425240439%_
                          '%#declare))
                    (let ((_%xdecls240444%_ _%$%tl240426240441%_))
                      (_%lp240334%_
                       _%rest240410%_
                       (##fast-call
                        gx#stx-foldr
                        cons
                        _%decls240337%_
                        _%xdecls240444%_)
                       _%bind240338%_
                       _%body240339%_))
                    (_%$%E240423240432%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E240423240432%_))))
                                             (_%$%E240412240478%_
                                              (lambda ()
                                                (if (##fast-call
                                                     gx#stx-pair?
                                                     _%$%e240411240428%_)
                                                    (let ((_%$%e240414240450%_
                                                           (##fast-call
                                                            gx#syntax-e
                                                            _%$%e240411240428%_)))
                                                      (let ((_%$%hd240415240453%_
                                                             (##car _%$%e240414240450%_))
                                                            (_%$%tl240416240455%_
                                                             (##cdr _%$%e240414240450%_)))
                                                        (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#identifier?
                          _%$%hd240415240453%_)
                         (##fast-call
                          gx#core-identifier=?
                          _%$%hd240415240453%_
                          '%#define-values))
                    (if (##fast-call gx#stx-pair? _%$%tl240416240455%_)
                        (let ((_%$%e240417240458%_
                               (##fast-call gx#syntax-e _%$%tl240416240455%_)))
                          (let ((_%$%hd240418240461%_
                                 (##car _%$%e240417240458%_))
                                (_%$%tl240419240463%_
                                 (##cdr _%$%e240417240458%_)))
                            (let ((_%hd-bind240466%_ _%$%hd240418240461%_))
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl240419240463%_)
                                  (let ((_%$%e240420240468%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl240419240463%_)))
                                    (let ((_%$%hd240421240471%_
                                           (##car _%$%e240420240468%_))
                                          (_%$%tl240422240473%_
                                           (##cdr _%$%e240420240468%_)))
                                      (let ((_%expr240476%_
                                             _%$%hd240421240471%_))
                                        (if (##fast-call
                                             gx#stx-null?
                                             _%$%tl240422240473%_)
                                            (_%lp240334%_
                                             _%rest240410%_
                                             _%decls240337%_
                                             (cons (cons (gx#core-quote-bind-values
                                                          _%hd-bind240466%_)
                                                         (cons (##fast-call
                                                                gx#core-expand-expression
                                                                _%expr240476%_)
                                                               '()))
                                                   _%bind240338%_)
                                             _%body240339%_)
                                            (_%$%E240413240446%_)))))
                                  (_%$%E240413240446%_)))))
                        (_%$%E240413240446%_))
                    (_%$%E240413240446%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E240413240446%_)))))
                                        (_%$%E240412240478%_))))
                                  (_%$%E240342240396%_)))))
                      (_%$%E240341240482%_))))))
        (##fast-call
         gx#core-expand-block*
         (##fast-call
          gx#stx-wrap-source
          (cons '%#begin _%body240325%_)
          (##fast-call gx#stx-source _%stx240324%_))
         _%expand-special240327%_))))
  (define gx#core-expand-declare%
    (lambda (_%stx240262%_)
      (let* ((_%$%e240263240270%_ _%stx240262%_)
             (_%$%E240265240274%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240263240270%_)))
             (_%$%E240264240320%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240263240270%_)
                    (let ((_%$%e240266240278%_
                           (##fast-call gx#syntax-e _%$%e240263240270%_)))
                      (let ((_%$%hd240267240281%_ (##car _%$%e240266240278%_))
                            (_%$%tl240268240283%_ (##cdr _%$%e240266240278%_)))
                        (let ((_%body240286%_ _%$%tl240268240283%_))
                          (if (##fast-call gx#stx-list? _%body240286%_)
                              (##fast-call
                               gx#core-quote-syntax__1
                               (##fast-call
                                gx#core-cons
                                '%#declare
                                (##fast-call
                                 gx#stx-map1
                                 (lambda (_%decl240288%_)
                                   (let* ((_%$%e240289240296%_ _%decl240288%_)
                                          (_%$%E240291240300%_
                                           (lambda ()
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid syntax-case clause"
                                              _%$%e240289240296%_)))
                                          (_%$%E240290240316%_
                                           (lambda ()
                                             (if (##fast-call
                                                  gx#stx-pair?
                                                  _%$%e240289240296%_)
                                                 (let ((_%$%e240292240304%_
                                                        (##fast-call
                                                         gx#syntax-e
                                                         _%$%e240289240296%_)))
                                                   (let ((_%$%hd240293240307%_
                                                          (##car _%$%e240292240304%_))
                                                         (_%$%tl240294240309%_
                                                          (##cdr _%$%e240292240304%_)))
                                                     (let* ((_%head240312%_
                                                             _%$%hd240293240307%_)
                                                            (_%args240314%_
                                                             _%$%tl240294240309%_))
                                                       (if (##fast-call
                                                            gx#stx-list?
                                                            _%args240314%_)
                                                           (##fast-call
                                                            gx#stx-map1
                                                            gx#core-quote-syntax
                                                            _%decl240288%_)
                                                           (_%$%E240291240300%_)))))
                                                 (_%$%E240291240300%_)))))
                                     (_%$%E240290240316%_)))
                                 _%body240286%_))
                               (##fast-call gx#stx-source _%stx240262%_))
                              (_%$%E240265240274%_)))))
                    (_%$%E240265240274%_)))))
        (_%$%E240264240320%_))))
  (define gx#core-expand-extern%
    (lambda (_%stx240166%_)
      (let* ((_%$%e240167240174%_ _%stx240166%_)
             (_%$%E240169240178%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240167240174%_)))
             (_%$%E240168240258%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240167240174%_)
                    (let ((_%$%e240170240182%_
                           (##fast-call gx#syntax-e _%$%e240167240174%_)))
                      (let ((_%$%hd240171240185%_ (##car _%$%e240170240182%_))
                            (_%$%tl240172240187%_ (##cdr _%$%e240170240182%_)))
                        (let ((_%body240190%_ _%$%tl240172240187%_))
                          (let _%lp240192%_ ((_%rest240194%_ _%body240190%_)
                                             (_%r240195%_ '()))
                            (let* ((_%$%e240196240210%_ _%rest240194%_)
                                   (_%$%E240208240214%_
                                    (lambda ()
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; %#extern expects list of (internal external) identifier lists"
                                       _%stx240166%_)))
                                   (_%$%E240198240218%_
                                    (lambda ()
                                      (if (##fast-call
                                           gx#stx-null?
                                           _%$%e240196240210%_)
                                          (##fast-call
                                           gx#core-quote-syntax__1
                                           (##fast-call
                                            gx#core-cons
                                            '%#extern
                                            (reverse _%r240195%_))
                                           (##fast-call
                                            gx#stx-source
                                            _%stx240166%_))
                                          (_%$%E240208240214%_))))
                                   (_%$%E240197240254%_
                                    (lambda ()
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%e240196240210%_)
                                          (let ((_%$%e240199240222%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%e240196240210%_)))
                                            (let ((_%$%hd240200240225%_
                                                   (##car _%$%e240199240222%_))
                                                  (_%$%tl240201240227%_
                                                   (##cdr _%$%e240199240222%_)))
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd240200240225%_)
                                                  (let ((_%$%e240202240230%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%hd240200240225%_)))
                                                    (let ((_%$%hd240203240233%_
                                                           (##car _%$%e240202240230%_))
                                                          (_%$%tl240204240235%_
                                                           (##cdr _%$%e240202240230%_)))
                                                      (let ((_%id240238%_
                                                             _%$%hd240203240233%_))
                                                        (if (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl240204240235%_)
                                                            (let ((_%$%e240205240240%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#syntax-e _%$%tl240204240235%_)))
                      (let ((_%$%hd240206240243%_ (##car _%$%e240205240240%_))
                            (_%$%tl240207240245%_ (##cdr _%$%e240205240240%_)))
                        (let ((_%eid240248%_ _%$%hd240206240243%_))
                          (if (##fast-call gx#stx-null? _%$%tl240207240245%_)
                              (let ((_%rest240250%_ _%$%tl240201240227%_))
                                (if (and (##fast-call
                                          gx#identifier?
                                          _%id240238%_)
                                         (##fast-call
                                          gx#identifier?
                                          _%eid240248%_))
                                    (let ((_%eid240252%_
                                           (##fast-call
                                            gx#stx-e
                                            _%eid240248%_)))
                                      (gx#core-bind-extern!__0
                                       _%id240238%_
                                       _%eid240252%_)
                                      (_%lp240192%_
                                       _%rest240250%_
                                       (cons (cons (##fast-call
                                                    gx#core-quote-syntax__0
                                                    _%id240238%_)
                                                   (cons _%eid240252%_ '()))
                                             _%r240195%_)))
                                    (_%$%E240198240218%_)))
                              (_%$%E240198240218%_)))))
                    (_%$%E240198240218%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E240198240218%_))))
                                          (_%$%E240198240218%_)))))
                              (_%$%E240197240254%_))))))
                    (_%$%E240169240178%_)))))
        (_%$%E240168240258%_))))
  (define gx#core-expand-define-values%
    (lambda (_%stx240068%_)
      (let* ((_%$%e240069240092%_ _%stx240068%_)
             (_%$%E240081240096%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240069240092%_)))
             (_%$%E240071240128%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240069240092%_)
                    (let ((_%$%e240082240100%_
                           (##fast-call gx#syntax-e _%$%e240069240092%_)))
                      (let ((_%$%hd240083240103%_ (##car _%$%e240082240100%_))
                            (_%$%tl240084240105%_ (##cdr _%$%e240082240100%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240084240105%_)
                            (let ((_%$%e240085240108%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240084240105%_)))
                              (let ((_%$%hd240086240111%_
                                     (##car _%$%e240085240108%_))
                                    (_%$%tl240087240113%_
                                     (##cdr _%$%e240085240108%_)))
                                (let ((_%hd240116%_ _%$%hd240086240111%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl240087240113%_)
                                      (let ((_%$%e240088240118%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl240087240113%_)))
                                        (let ((_%$%hd240089240121%_
                                               (##car _%$%e240088240118%_))
                                              (_%$%tl240090240123%_
                                               (##cdr _%$%e240088240118%_)))
                                          (let ((_%expr240126%_
                                                 _%$%hd240089240121%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl240090240123%_)
                                                (if (gx#core-bind-values?
                                                     _%hd240116%_)
                                                    (begin
                                                      (gx#core-bind-values!__0
                                                       _%hd240116%_)
                                                      (##fast-call
                                                       gx#core-quote-syntax__1
                                                       (cons (##fast-call
                                                              gx#core-quote-syntax__0
                                                              '%#define-values)
                                                             (cons (gx#core-quote-bind-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%hd240116%_)
                           (cons (##fast-call
                                  gx#core-expand-expression
                                  _%expr240126%_)
                                 '())))
               (##fast-call gx#stx-source _%stx240068%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E240081240096%_))
                                                (_%$%E240081240096%_)))))
                                      (_%$%E240081240096%_)))))
                            (_%$%E240081240096%_))))
                    (_%$%E240081240096%_))))
             (_%$%E240070240162%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240069240092%_)
                    (let ((_%$%e240072240132%_
                           (##fast-call gx#syntax-e _%$%e240069240092%_)))
                      (let ((_%$%hd240073240135%_ (##car _%$%e240072240132%_))
                            (_%$%tl240074240137%_ (##cdr _%$%e240072240132%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240074240137%_)
                            (let ((_%$%e240075240140%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240074240137%_)))
                              (let ((_%$%hd240076240143%_
                                     (##car _%$%e240075240140%_))
                                    (_%$%tl240077240145%_
                                     (##cdr _%$%e240075240140%_)))
                                (let ((_%hd240148%_ _%$%hd240076240143%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl240077240145%_)
                                      (let ((_%$%e240078240150%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl240077240145%_)))
                                        (let ((_%$%hd240079240153%_
                                               (##car _%$%e240078240150%_))
                                              (_%$%tl240080240155%_
                                               (##cdr _%$%e240078240150%_)))
                                          (let* ((_%expr240158%_
                                                  _%$%hd240079240153%_)
                                                 (_%props240160%_
                                                  _%$%tl240080240155%_))
                                            (if (and (##fast-call
                                                      gx#stx-list?
                                                      _%props240160%_)
                                                     (not (##fast-call
                                                           gx#stx-null?
                                                           _%props240160%_)))
                                                (##fast-call
                                                 gx#core-cons
                                                 '%#begin
                                                 (cons (##fast-call
                                                        gx#core-cons
                                                        '%#define-values
                                                        (cons _%hd240148%_
                                                              (cons _%expr240158%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
               (cons (##fast-call
                      gx#core-cons
                      '%#bind-runtime-properties!
                      (cons _%hd240148%_ (cons _%props240160%_ '())))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E240071240128%_)))))
                                      (_%$%E240071240128%_)))))
                            (_%$%E240071240128%_))))
                    (_%$%E240071240128%_)))))
        (_%$%E240070240162%_))))
  (define gx#core-expand-define-runtime%
    (lambda (_%stx240007%_)
      (let* ((_%$%e240008240021%_ _%stx240007%_)
             (_%$%E240010240025%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240008240021%_)))
             (_%$%E240009240064%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240008240021%_)
                    (let ((_%$%e240011240029%_
                           (##fast-call gx#syntax-e _%$%e240008240021%_)))
                      (let ((_%$%hd240012240032%_ (##car _%$%e240011240029%_))
                            (_%$%tl240013240034%_ (##cdr _%$%e240011240029%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240013240034%_)
                            (let ((_%$%e240014240037%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240013240034%_)))
                              (let ((_%$%hd240015240040%_
                                     (##car _%$%e240014240037%_))
                                    (_%$%tl240016240042%_
                                     (##cdr _%$%e240014240037%_)))
                                (let ((_%id240045%_ _%$%hd240015240040%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl240016240042%_)
                                      (let ((_%$%e240017240047%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl240016240042%_)))
                                        (let ((_%$%hd240018240050%_
                                               (##car _%$%e240017240047%_))
                                              (_%$%tl240019240052%_
                                               (##cdr _%$%e240017240047%_)))
                                          (let* ((_%binding-id240055%_
                                                  _%$%hd240018240050%_)
                                                 (_%props240057%_
                                                  _%$%tl240019240052%_))
                                            (if (and (##fast-call
                                                      gx#identifier?
                                                      _%id240045%_)
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%binding-id240055%_)
                                                     (##fast-call
                                                      gx#stx-list?
                                                      _%props240057%_))
                                                (let* ((_%eid240059%_
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%binding-id240055%_))
                                                       (_%bind240061%_
                                                        (gx#core-bind-runtime-reference!__0
                                                         _%id240045%_
                                                         _%eid240059%_)))
                                                  (gx#core-bind-runtime-properties!__%
                                                   _%bind240061%_
                                                   _%props240057%_
                                                   '#t)
                                                  (##fast-call
                                                   gx#core-quote-syntax__0
                                                   (cons (##fast-call
                                                          gx#core-quote-syntax__0
                                                          '%#define-runtime)
                                                         (cons (##fast-call
                                                                gx#core-quote-syntax__0
                                                                _%id240045%_)
                                                               (cons _%eid240059%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E240010240025%_)))))
                                      (_%$%E240010240025%_)))))
                            (_%$%E240010240025%_))))
                    (_%$%E240010240025%_)))))
        (_%$%E240009240064%_))))
  (define gx#core-expand-bind-runtime-properties%
    (lambda (_%stx239940%_)
      (let* ((_%$%e239941239957%_ _%stx239940%_)
             (_%$%E239943239961%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239941239957%_)))
             (_%$%E239942240003%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239941239957%_)
                    (let ((_%$%e239944239965%_
                           (##fast-call gx#syntax-e _%$%e239941239957%_)))
                      (let ((_%$%hd239945239968%_ (##car _%$%e239944239965%_))
                            (_%$%tl239946239970%_ (##cdr _%$%e239944239965%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239946239970%_)
                            (let ((_%$%e239947239973%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239946239970%_)))
                              (let ((_%$%hd239948239976%_
                                     (##car _%$%e239947239973%_))
                                    (_%$%tl239949239978%_
                                     (##cdr _%$%e239947239973%_)))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%hd239948239976%_)
                                    (let ((_%$%e239953239981%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%hd239948239976%_)))
                                      (let ((_%$%hd239954239984%_
                                             (##car _%$%e239953239981%_))
                                            (_%$%tl239955239986%_
                                             (##cdr _%$%e239953239981%_)))
                                        (let ((_%id239989%_
                                               _%$%hd239954239984%_))
                                          (if (##fast-call
                                               gx#stx-null?
                                               _%$%tl239955239986%_)
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl239949239978%_)
                                                  (let ((_%$%e239950239991%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%tl239949239978%_)))
                                                    (let ((_%$%hd239951239994%_
                                                           (##car _%$%e239950239991%_))
                                                          (_%$%tl239952239996%_
                                                           (##cdr _%$%e239950239991%_)))
                                                      (let ((_%props239999%_
                                                             _%$%hd239951239994%_))
                                                        (if (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl239952239996%_)
                                                            (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              gx#identifier?
                              _%id239989%_)
                             (##fast-call gx#stx-list? _%props239999%_))
                        (let ((_%bind240001%_
                               (##fast-call
                                gx#resolve-identifier__0
                                _%id239989%_)))
                          (if (##structure-instance-of?
                               _%bind240001%_
                               'gx#runtime-binding::t)
                              '#!void
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; expected runtime binding"
                               _%stx239940%_
                               _%id239989%_
                               _%bind240001%_))
                          (gx#core-bind-runtime-properties!__0
                           _%bind240001%_
                           _%props239999%_)
                          (##fast-call gx#core-cons '%#begin '()))
                        (_%$%E239943239961%_))
                    (_%$%E239943239961%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E239943239961%_))
                                              (_%$%E239943239961%_)))))
                                    (_%$%E239943239961%_))))
                            (_%$%E239943239961%_))))
                    (_%$%E239943239961%_)))))
        (_%$%E239942240003%_))))
  (define gx#core-bind-head-properties!__%
    (lambda (_%bind239834%_
             _%props239835%_
             _%pending239836%_
             _%interface?239837%_)
      (let _%loop239839%_ ((_%rest239841%_ _%props239835%_)
                           (_%other239842%_ '())
                           (_%pending239843%_ _%pending239836%_))
        (let* ((_%$%e239844239862%_ _%rest239841%_)
               (_%$%E239860239866%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e239844239862%_)))
               (_%$%E239853239870%_
                (lambda ()
                  (if (##fast-call gx#stx-null? _%$%e239844239862%_)
                      (begin
                        (if (null? _%other239842%_)
                            '#!void
                            (gx#core-bind-runtime-properties!__%
                             _%bind239834%_
                             (reverse! _%other239842%_)
                             _%interface?239837%_))
                        _%pending239843%_)
                      (_%$%E239860239866%_))))
               (_%$%E239846239896%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e239844239862%_)
                      (let ((_%$%e239854239874%_
                             (##fast-call gx#syntax-e _%$%e239844239862%_)))
                        (let ((_%$%hd239855239877%_
                               (##car _%$%e239854239874%_))
                              (_%$%tl239856239879%_
                               (##cdr _%$%e239854239874%_)))
                          (let ((_%key239882%_ _%$%hd239855239877%_))
                            (if (##fast-call gx#stx-pair? _%$%tl239856239879%_)
                                (let ((_%$%e239857239884%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl239856239879%_)))
                                  (let ((_%$%hd239858239887%_
                                         (##car _%$%e239857239884%_))
                                        (_%$%tl239859239889%_
                                         (##cdr _%$%e239857239884%_)))
                                    (let* ((_%expr239892%_
                                            _%$%hd239858239887%_)
                                           (_%tail239894%_
                                            _%$%tl239859239889%_))
                                      (_%loop239839%_
                                       _%tail239894%_
                                       (cons _%expr239892%_
                                             (cons _%key239882%_
                                                   _%other239842%_))
                                       _%pending239843%_))))
                                (_%$%E239853239870%_)))))
                      (_%$%E239853239870%_))))
               (_%$%E239845239922%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e239844239862%_)
                      (let ((_%$%e239847239900%_
                             (##fast-call gx#syntax-e _%$%e239844239862%_)))
                        (let ((_%$%hd239848239903%_
                               (##car _%$%e239847239900%_))
                              (_%$%tl239849239905%_
                               (##cdr _%$%e239847239900%_)))
                          (let ((_%key239908%_ _%$%hd239848239903%_))
                            (if (##fast-call gx#stx-pair? _%$%tl239849239905%_)
                                (let ((_%$%e239850239910%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl239849239905%_)))
                                  (let ((_%$%hd239851239913%_
                                         (##car _%$%e239850239910%_))
                                        (_%$%tl239852239915%_
                                         (##cdr _%$%e239850239910%_)))
                                    (let* ((_%expr239918%_
                                            _%$%hd239851239913%_)
                                           (_%tail239920%_
                                            _%$%tl239852239915%_))
                                      (if (memq (##fast-call
                                                 gx#stx-e
                                                 _%key239908%_)
                                                '(type:
                                                  constructor-result:
                                                  inferred-type:))
                                          (_%loop239839%_
                                           _%tail239920%_
                                           _%other239842%_
                                           (cons (cons _%bind239834%_
                                                       (cons _%key239908%_
                                                             (cons _%expr239918%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%pending239843%_))
                                          (_%$%E239846239896%_)))))
                                (_%$%E239846239896%_)))))
                      (_%$%E239846239896%_)))))
          (_%$%E239845239922%_)))))
  (define gx#core-bind-head-properties!__0
    (lambda (_%bind239929%_ _%props239930%_ _%pending239931%_)
      (let ((_%interface?239933%_ '#f))
        (gx#core-bind-head-properties!__%
         _%bind239929%_
         _%props239930%_
         _%pending239931%_
         _%interface?239933%_))))
  (define gx#core-bind-head-properties!
    (lambda (_g241236_
             _g241237_
             _g241238_
             #!optional
             (_g241239_ '#!missing-argument))
      (cond ((##eq? _g241239_ '#!missing-argument)
             (gx#core-bind-head-properties!__0 _g241236_ _g241237_ _g241238_))
            (else
             (gx#core-bind-head-properties!__%
              _g241236_
              _g241237_
              _g241238_
              _g241239_)))))
  (define gx#core-bind-pending-types!
    (lambda (_%pending239825%_)
      (let ((_%entries239827%_ (reverse! _%pending239825%_)))
        (for-each
         (lambda (_%entry239829%_)
           (if (##fast-call gx#stx-eq? (cadr _%entry239829%_) 'inferred-type:)
               '#!void
               (gx#core-bind-runtime-properties!__0
                (car _%entry239829%_)
                (cdr _%entry239829%_))))
         _%entries239827%_)
        (for-each
         (lambda (_%entry239831%_)
           (if (##fast-call gx#stx-eq? (cadr _%entry239831%_) 'inferred-type:)
               (gx#core-bind-runtime-properties!__0
                (car _%entry239831%_)
                (cdr _%entry239831%_))
               '#!void))
         _%entries239827%_))))
  (define gx#core-bind-runtime-properties!__%
    (lambda (_%bind239742%_ _%props239743%_ _%interface?239744%_)
      (letrec ((_%eval-prop239746%_
                (lambda (_%prop239811%_)
                  (##fast-call gx#eval-expression+1 _%prop239811%_))))
        (let _%loop239748%_ ((_%rest239750%_ _%props239743%_)
                             (_%props239751%_ '()))
          (let* ((_%$%e239752239763%_ _%rest239750%_)
                 (_%$%E239761239767%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid syntax-case clause"
                     _%$%e239752239763%_)))
                 (_%$%E239754239774%_
                  (lambda ()
                    (if (##fast-call gx#stx-null? _%$%e239752239763%_)
                        (if (null? _%props239751%_)
                            '#!void
                            (##structure-set!
                             _%bind239742%_
                             (##fast-call
                              foldl__0
                              cons
                              (let ((_%$e239771%_
                                     (##structure-ref
                                      _%bind239742%_
                                      '4
                                      gx#binding::t
                                      '#f)))
                                (if _%$e239771%_ _%$e239771%_ '()))
                              _%props239751%_)
                             '4
                             gx#binding::t
                             '#f))
                        (_%$%E239761239767%_))))
                 (_%$%E239753239807%_
                  (lambda ()
                    (if (##fast-call gx#stx-pair? _%$%e239752239763%_)
                        (let ((_%$%e239755239778%_
                               (##fast-call gx#syntax-e _%$%e239752239763%_)))
                          (let ((_%$%hd239756239781%_
                                 (##car _%$%e239755239778%_))
                                (_%$%tl239757239783%_
                                 (##cdr _%$%e239755239778%_)))
                            (let ((_%key239786%_ _%$%hd239756239781%_))
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl239757239783%_)
                                  (let ((_%$%e239758239788%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl239757239783%_)))
                                    (let ((_%$%hd239759239791%_
                                           (##car _%$%e239758239788%_))
                                          (_%$%tl239760239793%_
                                           (##cdr _%$%e239758239788%_)))
                                      (let* ((_%prop239796%_
                                              _%$%hd239759239791%_)
                                             (_%rest239798%_
                                              _%$%tl239760239793%_))
                                        (if (##fast-call
                                             gx#stx-keyword?
                                             _%key239786%_)
                                            (let* ((_%key239800%_
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%key239786%_))
                                                   (_%$e239802%_
                                                    _%key239800%_))
                                              (if (eq? 'mutable: _%$e239802%_)
                                                  (begin
                                                    (if (and _%interface?239744%_
                                                             (##structure-instance-of?
                                                              _%bind239742%_
                                                              'gx#module-binding::t)
                                                             (eq? (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#stx-e
                           _%prop239796%_)
                          '#t))
                '#!void
                (gx#raise-syntax-error
                 '#f
                 '"Mutability is established by set! in the defining module"
                 _%rest239798%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##unchecked-structure-set!
                                                     _%bind239742%_
                                                     '#t
                                                     '7
                                                     '#f
                                                     '#f)
                                                    (_%loop239748%_
                                                     _%rest239798%_
                                                     _%props239751%_))
                                                  (if (eq? 'macro:
                                                           _%$e239802%_)
                                                      (begin
                                                        (##structure-set!
                                                         _%bind239742%_
                                                         (if (##fast-call
                                                              gx#identifier?
                                                              _%prop239796%_)
                                                             (##fast-call
                                                              gx#core-quote-syntax__0
                                                              _%prop239796%_)
                                                             (##fast-call
                                                              gx#eval-expression+1
                                                              _%prop239796%_))
                                                         '6
                                                         gx#runtime-binding::t
                                                         '#f)
                                                        (_%loop239748%_
                                                         _%rest239798%_
                                                         _%props239751%_))
                                                      (if (eq? 'inferred-type:
                                                               _%$e239802%_)
                                                          (let ((_%type239805%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#eval-expression+1 _%prop239796%_)))
                    (_%loop239748%_
                     _%rest239798%_
                     (if _%type239805%_
                         (cons _%type239805%_
                               (cons _%key239800%_ _%props239751%_))
                         _%props239751%_)))
                  (if (eq? 'type: _%$e239802%_)
                      (begin
                        (##structure-set!
                         _%bind239742%_
                         (##fast-call gx#eval-expression+1 _%prop239796%_)
                         '5
                         gx#runtime-binding::t
                         '#f)
                        (_%loop239748%_ _%rest239798%_ _%props239751%_))
                      (_%loop239748%_
                       _%rest239798%_
                       (cons (##fast-call gx#eval-expression+1 _%prop239796%_)
                             (cons _%key239800%_ _%props239751%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E239754239774%_)))))
                                  (_%$%E239754239774%_)))))
                        (_%$%E239754239774%_)))))
            (_%$%E239753239807%_))))))
  (define gx#core-bind-runtime-properties!__0
    (lambda (_%bind239816%_ _%props239817%_)
      (let ((_%interface?239819%_ '#f))
        (gx#core-bind-runtime-properties!__%
         _%bind239816%_
         _%props239817%_
         _%interface?239819%_))))
  (define gx#core-bind-runtime-properties!
    (lambda (_g241240_ _g241241_ #!optional (_g241242_ '#!missing-argument))
      (cond ((##eq? _g241242_ '#!missing-argument)
             (gx#core-bind-runtime-properties!__0 _g241240_ _g241241_))
            (else
             (gx#core-bind-runtime-properties!__%
              _g241240_
              _g241241_
              _g241242_)))))
  (define gx#core-expand-define-syntax%
    (lambda (_%stx239684%_)
      (let* ((_%$%e239685239698%_ _%stx239684%_)
             (_%$%E239687239702%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239685239698%_)))
             (_%$%E239686239737%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239685239698%_)
                    (let ((_%$%e239688239706%_
                           (##fast-call gx#syntax-e _%$%e239685239698%_)))
                      (let ((_%$%hd239689239709%_ (##car _%$%e239688239706%_))
                            (_%$%tl239690239711%_ (##cdr _%$%e239688239706%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239690239711%_)
                            (let ((_%$%e239691239714%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239690239711%_)))
                              (let ((_%$%hd239692239717%_
                                     (##car _%$%e239691239714%_))
                                    (_%$%tl239693239719%_
                                     (##cdr _%$%e239691239714%_)))
                                (let ((_%id239722%_ _%$%hd239692239717%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl239693239719%_)
                                      (let ((_%$%e239694239724%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl239693239719%_)))
                                        (let ((_%$%hd239695239727%_
                                               (##car _%$%e239694239724%_))
                                              (_%$%tl239696239729%_
                                               (##cdr _%$%e239694239724%_)))
                                          (let ((_%expr239732%_
                                                 _%$%hd239695239727%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl239696239729%_)
                                                (if (##fast-call
                                                     gx#identifier?
                                                     _%id239722%_)
                                                    (let ((_g241243_
                                                           (##fast-call
                                                            gx#core-expand-expression+1
                                                            _%expr239732%_)))
                                                      (begin
                                                        #!void
                                                        (let ((_%e-stx239734%_
                                                               (##values-ref
                                                                _g241243_
                                                                0))
                                                              (_%e239735%_
                                                               (##values-ref
                                                                _g241243_
                                                                1)))
                                                          (begin
                                                            (gx#core-bind-syntax!__0
                                                             _%id239722%_
                                                             _%e239735%_)
                                                            (##fast-call
                                                             gx#core-quote-syntax__1
                                                             (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#core-quote-syntax__0
                            '%#define-syntax)
                           (cons (##fast-call
                                  gx#core-quote-syntax__0
                                  _%id239722%_)
                                 (cons _%e-stx239734%_ '())))
                     (##fast-call gx#stx-source _%stx239684%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E239687239702%_))
                                                (_%$%E239687239702%_)))))
                                      (_%$%E239687239702%_)))))
                            (_%$%E239687239702%_))))
                    (_%$%E239687239702%_)))))
        (_%$%E239686239737%_))))
  (define gx#core-expand-define-alias%
    (lambda (_%stx239628%_)
      (let* ((_%$%e239629239642%_ _%stx239628%_)
             (_%$%E239631239646%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239629239642%_)))
             (_%$%E239630239680%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239629239642%_)
                    (let ((_%$%e239632239650%_
                           (##fast-call gx#syntax-e _%$%e239629239642%_)))
                      (let ((_%$%hd239633239653%_ (##car _%$%e239632239650%_))
                            (_%$%tl239634239655%_ (##cdr _%$%e239632239650%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239634239655%_)
                            (let ((_%$%e239635239658%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239634239655%_)))
                              (let ((_%$%hd239636239661%_
                                     (##car _%$%e239635239658%_))
                                    (_%$%tl239637239663%_
                                     (##cdr _%$%e239635239658%_)))
                                (let ((_%id239666%_ _%$%hd239636239661%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl239637239663%_)
                                      (let ((_%$%e239638239668%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl239637239663%_)))
                                        (let ((_%$%hd239639239671%_
                                               (##car _%$%e239638239668%_))
                                              (_%$%tl239640239673%_
                                               (##cdr _%$%e239638239668%_)))
                                          (let ((_%alias-id239676%_
                                                 _%$%hd239639239671%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl239640239673%_)
                                                (if (and (##fast-call
                                                          gx#identifier?
                                                          _%id239666%_)
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%alias-id239676%_))
                                                    (let ((_%alias-id239678%_
                                                           (##fast-call
                                                            gx#core-quote-syntax__0
                                                            _%alias-id239676%_)))
                                                      (gx#core-bind-alias!__0
                                                       _%id239666%_
                                                       _%alias-id239678%_)
                                                      (##fast-call
                                                       gx#core-quote-syntax__0
                                                       (cons (##fast-call
                                                              gx#core-quote-syntax__0
                                                              '%#define-alias)
                                                             (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#core-quote-syntax__0
                            _%id239666%_)
                           (cons _%alias-id239678%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E239631239646%_))
                                                (_%$%E239631239646%_)))))
                                      (_%$%E239631239646%_)))))
                            (_%$%E239631239646%_))))
                    (_%$%E239631239646%_)))))
        (_%$%E239630239680%_))))
  (define gx#core-expand-lambda%__%
    (lambda (_%stx239571%_ _%wrap?239572%_)
      (let* ((_%$%e239573239583%_ _%stx239571%_)
             (_%$%E239575239587%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239573239583%_)))
             (_%$%E239574239614%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239573239583%_)
                    (let ((_%$%e239576239591%_
                           (##fast-call gx#syntax-e _%$%e239573239583%_)))
                      (let ((_%$%hd239577239594%_ (##car _%$%e239576239591%_))
                            (_%$%tl239578239596%_ (##cdr _%$%e239576239591%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239578239596%_)
                            (let ((_%$%e239579239599%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239578239596%_)))
                              (let ((_%$%hd239580239602%_
                                     (##car _%$%e239579239599%_))
                                    (_%$%tl239581239604%_
                                     (##cdr _%$%e239579239599%_)))
                                (let* ((_%hd239607%_ _%$%hd239580239602%_)
                                       (_%body239609%_ _%$%tl239581239604%_))
                                  (if (gx#core-bind-values? _%hd239607%_)
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (gx#core-bind-values!__0 _%hd239607%_)
                                         (let ((_%body239612%_
                                                (cons (gx#core-quote-bind-values
                                                       _%hd239607%_)
                                                      (cons (gx#core-expand-local-block
                                                             _%stx239571%_
                                                             _%body239609%_)
                                                            '()))))
                                           (if _%wrap?239572%_
                                               (##fast-call
                                                gx#core-quote-syntax__1
                                                (##fast-call
                                                 gx#core-cons
                                                 '%#lambda
                                                 _%body239612%_)
                                                (##fast-call
                                                 gx#stx-source
                                                 _%stx239571%_))
                                               _%body239612%_)))
                                       gx#current-expander-context
                                       (let ((__obj241220
                                              (##structure
                                               gx#local-context::t
                                               '#f
                                               '#f
                                               '#f
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          gx#local-context:::init!__0
                                          __obj241220)
                                         __obj241220))
                                      (_%$%E239575239587%_)))))
                            (_%$%E239575239587%_))))
                    (_%$%E239575239587%_)))))
        (_%$%E239574239614%_))))
  (define gx#core-expand-lambda%__0
    (lambda (_%stx239621%_)
      (let ((_%wrap?239623%_ '#t))
        (gx#core-expand-lambda%__% _%stx239621%_ _%wrap?239623%_))))
  (define gx#core-expand-lambda%
    (lambda (_g241244_ #!optional (_g241245_ '#!missing-argument))
      (cond ((##eq? _g241245_ '#!missing-argument)
             (gx#core-expand-lambda%__0 _g241244_))
            (else (gx#core-expand-lambda%__% _g241244_ _g241245_)))))
  (define gx#core-expand-case-lambda%
    (lambda (_%stx239535%_)
      (let* ((_%$%e239536239543%_ _%stx239535%_)
             (_%$%E239538239547%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239536239543%_)))
             (_%$%E239537239566%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239536239543%_)
                    (let ((_%$%e239539239551%_
                           (##fast-call gx#syntax-e _%$%e239536239543%_)))
                      (let ((_%$%hd239540239554%_ (##car _%$%e239539239551%_))
                            (_%$%tl239541239556%_ (##cdr _%$%e239539239551%_)))
                        (let ((_%clauses239559%_ _%$%tl239541239556%_))
                          (if (##fast-call gx#stx-list? _%clauses239559%_)
                              (##fast-call
                               gx#core-quote-syntax__1
                               (##fast-call
                                gx#core-cons
                                '%#case-lambda
                                (##fast-call
                                 gx#stx-map1
                                 (lambda (_%clause239561%_)
                                   (gx#core-expand-lambda%__%
                                    (##fast-call
                                     gx#stx-wrap-source
                                     (cons '%#case-lambda-clause
                                           _%clause239561%_)
                                     (let ((_%$e239563%_
                                            (##fast-call
                                             gx#stx-source
                                             _%clause239561%_)))
                                       (if _%$e239563%_
                                           _%$e239563%_
                                           (##fast-call
                                            gx#stx-source
                                            _%stx239535%_))))
                                    '#f))
                                 _%clauses239559%_))
                               (##fast-call gx#stx-source _%stx239535%_))
                              (_%$%E239538239547%_)))))
                    (_%$%E239538239547%_)))))
        (_%$%E239537239566%_))))
  (define gx#core-expand-let-values%
    (lambda (_%stx239489%_)
      (let* ((_%$%e239490239500%_ _%stx239489%_)
             (_%$%E239492239504%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239490239500%_)))
             (_%$%E239491239531%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239490239500%_)
                    (let ((_%$%e239493239508%_
                           (##fast-call gx#syntax-e _%$%e239490239500%_)))
                      (let ((_%$%hd239494239511%_ (##car _%$%e239493239508%_))
                            (_%$%tl239495239513%_ (##cdr _%$%e239493239508%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239495239513%_)
                            (let ((_%$%e239496239516%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239495239513%_)))
                              (let ((_%$%hd239497239519%_
                                     (##car _%$%e239496239516%_))
                                    (_%$%tl239498239521%_
                                     (##cdr _%$%e239496239516%_)))
                                (let* ((_%hd239524%_ _%$%hd239497239519%_)
                                       (_%body239526%_ _%$%tl239498239521%_))
                                  (if (gx#core-expand-let-bind? _%hd239524%_)
                                      (let ((_%expressions239528%_
                                             (##fast-call
                                              gx#stx-map1
                                              gx#core-expand-let-bind-expression
                                              _%hd239524%_)))
                                        (##fast-call
                                         call-with-parameters__1
                                         (lambda ()
                                           (##fast-call
                                            gx#stx-for-each1
                                            gx#core-expand-let-bind-values!
                                            _%hd239524%_)
                                           (##fast-call
                                            gx#core-quote-syntax__1
                                            (cons (##fast-call
                                                   gx#core-quote-syntax__0
                                                   '%#let-values)
                                                  (cons (##fast-call
                                                         gx#stx-map2
                                                         gx#core-expand-let-bind-quote
                                                         _%hd239524%_
                                                         _%expressions239528%_)
                                                        (cons (gx#core-expand-local-block
                                                               _%stx239489%_
                                                               _%body239526%_)
                                                              '())))
                                            (##fast-call
                                             gx#stx-source
                                             _%stx239489%_)))
                                         gx#current-expander-context
                                         (let ((__obj241221
                                                (##structure
                                                 gx#local-context::t
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f)))
                                           (##fast-call
                                            gx#local-context:::init!__0
                                            __obj241221)
                                           __obj241221)))
                                      (_%$%E239492239504%_)))))
                            (_%$%E239492239504%_))))
                    (_%$%E239492239504%_)))))
        (_%$%E239491239531%_))))
  (define gx#core-expand-letrec-values%__%
    (lambda (_%stx239434%_ _%form239435%_)
      (let* ((_%$%e239436239446%_ _%stx239434%_)
             (_%$%E239438239450%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239436239446%_)))
             (_%$%E239437239475%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239436239446%_)
                    (let ((_%$%e239439239454%_
                           (##fast-call gx#syntax-e _%$%e239436239446%_)))
                      (let ((_%$%hd239440239457%_ (##car _%$%e239439239454%_))
                            (_%$%tl239441239459%_ (##cdr _%$%e239439239454%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239441239459%_)
                            (let ((_%$%e239442239462%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239441239459%_)))
                              (let ((_%$%hd239443239465%_
                                     (##car _%$%e239442239462%_))
                                    (_%$%tl239444239467%_
                                     (##cdr _%$%e239442239462%_)))
                                (let* ((_%hd239470%_ _%$%hd239443239465%_)
                                       (_%body239472%_ _%$%tl239444239467%_))
                                  (if (gx#core-expand-let-bind? _%hd239470%_)
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (##fast-call
                                          gx#stx-for-each1
                                          gx#core-expand-let-bind-values!
                                          _%hd239470%_)
                                         (##fast-call
                                          gx#core-quote-syntax__1
                                          (cons (##fast-call
                                                 gx#core-quote-syntax__0
                                                 _%form239435%_)
                                                (cons (##fast-call
                                                       gx#stx-map2
                                                       gx#core-expand-let-bind-quote
                                                       _%hd239470%_
                                                       (##fast-call
                                                        gx#stx-map1
                                                        gx#core-expand-let-bind-expression
                                                        _%hd239470%_))
                                                      (cons (gx#core-expand-local-block
                                                             _%stx239434%_
                                                             _%body239472%_)
                                                            '())))
                                          (##fast-call
                                           gx#stx-source
                                           _%stx239434%_)))
                                       gx#current-expander-context
                                       (let ((__obj241222
                                              (##structure
                                               gx#local-context::t
                                               '#f
                                               '#f
                                               '#f
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          gx#local-context:::init!__0
                                          __obj241222)
                                         __obj241222))
                                      (_%$%E239438239450%_)))))
                            (_%$%E239438239450%_))))
                    (_%$%E239438239450%_)))))
        (_%$%E239437239475%_))))
  (define gx#core-expand-letrec-values%__0
    (lambda (_%stx239482%_)
      (let ((_%form239484%_ '%#letrec-values))
        (gx#core-expand-letrec-values%__% _%stx239482%_ _%form239484%_))))
  (define gx#core-expand-letrec-values%
    (lambda (_g241246_ #!optional (_g241247_ '#!missing-argument))
      (cond ((##eq? _g241247_ '#!missing-argument)
             (gx#core-expand-letrec-values%__0 _g241246_))
            (else (gx#core-expand-letrec-values%__% _g241246_ _g241247_)))))
  (define gx#core-expand-letrec*-values%
    (lambda (_%stx239431%_)
      (gx#core-expand-letrec-values%__% _%stx239431%_ '%#letrec*-values)))
  (define gx#core-expand-let-bind?
    (lambda (_%stx239346%_)
      (if (##fast-call gx#stx-list? _%stx239346%_)
          (##fast-call
           gx#stx-andmap
           (lambda (_%bind239348%_)
             (let* ((_%$%e239349239369%_ _%bind239348%_)
                    (_%$%E239358239373%_ (lambda () '#f))
                    (_%$%E239351239405%_
                     (lambda ()
                       (if (##fast-call gx#stx-pair? _%$%e239349239369%_)
                           (let ((_%$%e239359239377%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%e239349239369%_)))
                             (let ((_%$%hd239360239380%_
                                    (##car _%$%e239359239377%_))
                                   (_%$%tl239361239382%_
                                    (##cdr _%$%e239359239377%_)))
                               (if (##fast-call
                                    gx#stx-pair?
                                    _%$%hd239360239380%_)
                                   (let ((_%$%e239365239385%_
                                          (##fast-call
                                           gx#syntax-e
                                           _%$%hd239360239380%_)))
                                     (let ((_%$%hd239366239388%_
                                            (##car _%$%e239365239385%_))
                                           (_%$%tl239367239390%_
                                            (##cdr _%$%e239365239385%_)))
                                       (let ((_%id239393%_
                                              _%$%hd239366239388%_))
                                         (if (##fast-call
                                              gx#stx-null?
                                              _%$%tl239367239390%_)
                                             (if (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl239361239382%_)
                                                 (let ((_%$%e239362239395%_
                                                        (##fast-call
                                                         gx#syntax-e
                                                         _%$%tl239361239382%_)))
                                                   (let ((_%$%hd239363239398%_
                                                          (##car _%$%e239362239395%_))
                                                         (_%$%tl239364239400%_
                                                          (##cdr _%$%e239362239395%_)))
                                                     (let ((_%props239403%_
                                                            _%$%tl239364239400%_))
                                                       (if (##fast-call
                                                            gx#identifier?
                                                            _%id239393%_)
                                                           (##fast-call
                                                            gx#stx-plist?__0
                                                            _%props239403%_)
                                                           '#f))))
                                                 (_%$%E239358239373%_))
                                             (_%$%E239358239373%_)))))
                                   (_%$%E239358239373%_))))
                           (_%$%E239358239373%_))))
                    (_%$%E239350239427%_
                     (lambda ()
                       (if (##fast-call gx#stx-pair? _%$%e239349239369%_)
                           (let ((_%$%e239352239409%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%e239349239369%_)))
                             (let ((_%$%hd239353239412%_
                                    (##car _%$%e239352239409%_))
                                   (_%$%tl239354239414%_
                                    (##cdr _%$%e239352239409%_)))
                               (let ((_%hd239417%_ _%$%hd239353239412%_))
                                 (if (##fast-call
                                      gx#stx-pair?
                                      _%$%tl239354239414%_)
                                     (let ((_%$%e239355239419%_
                                            (##fast-call
                                             gx#syntax-e
                                             _%$%tl239354239414%_)))
                                       (let ((_%$%hd239356239422%_
                                              (##car _%$%e239355239419%_))
                                             (_%$%tl239357239424%_
                                              (##cdr _%$%e239355239419%_)))
                                         (if (##fast-call
                                              gx#stx-null?
                                              _%$%tl239357239424%_)
                                             (gx#core-bind-values?
                                              _%hd239417%_)
                                             (_%$%E239351239405%_))))
                                     (_%$%E239351239405%_)))))
                           (_%$%E239351239405%_)))))
               (_%$%E239350239427%_)))
           _%stx239346%_)
          '#f)))
  (define gx#core-expand-let-bind-expression
    (lambda (_%bind239305%_)
      (let* ((_%$%e239306239316%_ _%bind239305%_)
             (_%$%E239308239320%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239306239316%_)))
             (_%$%E239307239342%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239306239316%_)
                    (let ((_%$%e239309239324%_
                           (##fast-call gx#syntax-e _%$%e239306239316%_)))
                      (let ((_%$%hd239310239327%_ (##car _%$%e239309239324%_))
                            (_%$%tl239311239329%_ (##cdr _%$%e239309239324%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239311239329%_)
                            (let ((_%$%e239312239332%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239311239329%_)))
                              (let ((_%$%hd239313239335%_
                                     (##car _%$%e239312239332%_))
                                    (_%$%tl239314239337%_
                                     (##cdr _%$%e239312239332%_)))
                                (let ((_%expr239340%_ _%$%hd239313239335%_))
                                  (##fast-call
                                   gx#core-expand-expression
                                   _%expr239340%_))))
                            (_%$%E239308239320%_))))
                    (_%$%E239308239320%_)))))
        (_%$%E239307239342%_))))
  (define gx#core-expand-let-bind-values!
    (lambda (_%bind239220%_)
      (let* ((_%$%e239221239241%_ _%bind239220%_)
             (_%$%E239230239245%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239221239241%_)))
             (_%$%E239223239279%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239221239241%_)
                    (let ((_%$%e239231239249%_
                           (##fast-call gx#syntax-e _%$%e239221239241%_)))
                      (let ((_%$%hd239232239252%_ (##car _%$%e239231239249%_))
                            (_%$%tl239233239254%_ (##cdr _%$%e239231239249%_)))
                        (if (##fast-call gx#stx-pair? _%$%hd239232239252%_)
                            (let ((_%$%e239237239257%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%hd239232239252%_)))
                              (let ((_%$%hd239238239260%_
                                     (##car _%$%e239237239257%_))
                                    (_%$%tl239239239262%_
                                     (##cdr _%$%e239237239257%_)))
                                (let ((_%id239265%_ _%$%hd239238239260%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl239239239262%_)
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%tl239233239254%_)
                                          (let ((_%$%e239234239267%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%tl239233239254%_)))
                                            (let ((_%$%hd239235239270%_
                                                   (##car _%$%e239234239267%_))
                                                  (_%$%tl239236239272%_
                                                   (##cdr _%$%e239234239267%_)))
                                              (let* ((_%props239275%_
                                                      _%$%tl239236239272%_)
                                                     (_%binding239277%_
                                                      (gx#core-bind-runtime!__0
                                                       _%id239265%_)))
                                                (gx#core-bind-runtime-properties!__0
                                                 _%binding239277%_
                                                 _%props239275%_))))
                                          (_%$%E239230239245%_))
                                      (_%$%E239230239245%_)))))
                            (_%$%E239230239245%_))))
                    (_%$%E239230239245%_))))
             (_%$%E239222239301%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239221239241%_)
                    (let ((_%$%e239224239283%_
                           (##fast-call gx#syntax-e _%$%e239221239241%_)))
                      (let ((_%$%hd239225239286%_ (##car _%$%e239224239283%_))
                            (_%$%tl239226239288%_ (##cdr _%$%e239224239283%_)))
                        (let ((_%hd239291%_ _%$%hd239225239286%_))
                          (if (##fast-call gx#stx-pair? _%$%tl239226239288%_)
                              (let ((_%$%e239227239293%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl239226239288%_)))
                                (let ((_%$%hd239228239296%_
                                       (##car _%$%e239227239293%_))
                                      (_%$%tl239229239298%_
                                       (##cdr _%$%e239227239293%_)))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl239229239298%_)
                                      (gx#core-bind-values!__0 _%hd239291%_)
                                      (_%$%E239223239279%_))))
                              (_%$%E239223239279%_)))))
                    (_%$%E239223239279%_)))))
        (_%$%E239222239301%_))))
  (define gx#core-expand-let-bind-quote
    (lambda (_%bind239178%_ _%expr239179%_)
      (let* ((_%$%e239180239190%_ _%bind239178%_)
             (_%$%E239182239194%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239180239190%_)))
             (_%$%E239181239216%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239180239190%_)
                    (let ((_%$%e239183239198%_
                           (##fast-call gx#syntax-e _%$%e239180239190%_)))
                      (let ((_%$%hd239184239201%_ (##car _%$%e239183239198%_))
                            (_%$%tl239185239203%_ (##cdr _%$%e239183239198%_)))
                        (let ((_%hd239206%_ _%$%hd239184239201%_))
                          (if (##fast-call gx#stx-pair? _%$%tl239185239203%_)
                              (let ((_%$%e239186239208%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl239185239203%_)))
                                (let ((_%$%hd239187239211%_
                                       (##car _%$%e239186239208%_))
                                      (_%$%tl239188239213%_
                                       (##cdr _%$%e239186239208%_)))
                                  (cons (gx#core-quote-bind-values
                                         _%hd239206%_)
                                        (cons _%expr239179%_ '()))))
                              (_%$%E239182239194%_)))))
                    (_%$%E239182239194%_)))))
        (_%$%E239181239216%_))))
  (define gx#core-expand-let-syntax%
    (lambda (_%stx239132%_)
      (let* ((_%$%e239133239143%_ _%stx239132%_)
             (_%$%E239135239147%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239133239143%_)))
             (_%$%E239134239174%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239133239143%_)
                    (let ((_%$%e239136239151%_
                           (##fast-call gx#syntax-e _%$%e239133239143%_)))
                      (let ((_%$%hd239137239154%_ (##car _%$%e239136239151%_))
                            (_%$%tl239138239156%_ (##cdr _%$%e239136239151%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239138239156%_)
                            (let ((_%$%e239139239159%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239138239156%_)))
                              (let ((_%$%hd239140239162%_
                                     (##car _%$%e239139239159%_))
                                    (_%$%tl239141239164%_
                                     (##cdr _%$%e239139239159%_)))
                                (let* ((_%hd239167%_ _%$%hd239140239162%_)
                                       (_%body239169%_ _%$%tl239141239164%_))
                                  (if (gx#core-expand-let-bind-syntax?
                                       _%hd239167%_)
                                      (let ((_%expanders239171%_
                                             (##fast-call
                                              gx#stx-map1
                                              gx#core-expand-let-bind-syntax-expression
                                              _%hd239167%_)))
                                        (##fast-call
                                         call-with-parameters__1
                                         (lambda ()
                                           (##fast-call
                                            gx#stx-for-each2
                                            gx#core-expand-let-bind-syntax!
                                            _%hd239167%_
                                            _%expanders239171%_)
                                           (gx#core-expand-local-block
                                            _%stx239132%_
                                            _%body239169%_))
                                         gx#current-expander-context
                                         (let ((__obj241223
                                                (##structure
                                                 gx#local-context::t
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f)))
                                           (##fast-call
                                            gx#local-context:::init!__0
                                            __obj241223)
                                           __obj241223)))
                                      (_%$%E239135239147%_)))))
                            (_%$%E239135239147%_))))
                    (_%$%E239135239147%_)))))
        (_%$%E239134239174%_))))
  (define gx#core-expand-letrec-syntax%
    (lambda (_%stx239081%_)
      (let* ((_%$%e239082239092%_ _%stx239081%_)
             (_%$%E239084239096%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239082239092%_)))
             (_%$%E239083239128%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239082239092%_)
                    (let ((_%$%e239085239100%_
                           (##fast-call gx#syntax-e _%$%e239082239092%_)))
                      (let ((_%$%hd239086239103%_ (##car _%$%e239085239100%_))
                            (_%$%tl239087239105%_ (##cdr _%$%e239085239100%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239087239105%_)
                            (let ((_%$%e239088239108%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239087239105%_)))
                              (let ((_%$%hd239089239111%_
                                     (##car _%$%e239088239108%_))
                                    (_%$%tl239090239113%_
                                     (##cdr _%$%e239088239108%_)))
                                (let* ((_%hd239116%_ _%$%hd239089239111%_)
                                       (_%body239118%_ _%$%tl239090239113%_))
                                  (if (gx#core-expand-let-bind-syntax?
                                       _%hd239116%_)
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (##fast-call
                                          gx#stx-for-each2
                                          gx#core-expand-let-bind-syntax!
                                          _%hd239116%_
                                          (make-list
                                           (##fast-call
                                            gx#stx-length
                                            _%hd239116%_)
                                           '#!void))
                                         (##fast-call
                                          gx#stx-for-each2
                                          (lambda (_%$%g239120239123%_
                                                   _%$%g239121239125%_)
                                            (gx#core-expand-let-bind-syntax!__%
                                             _%$%g239120239123%_
                                             _%$%g239121239125%_
                                             '#t))
                                          _%hd239116%_
                                          (##fast-call
                                           gx#stx-map1
                                           gx#core-expand-let-bind-syntax-expression
                                           _%hd239116%_))
                                         (gx#core-expand-local-block
                                          _%stx239081%_
                                          _%body239118%_))
                                       gx#current-expander-context
                                       (let ((__obj241224
                                              (##structure
                                               gx#local-context::t
                                               '#f
                                               '#f
                                               '#f
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          gx#local-context:::init!__0
                                          __obj241224)
                                         __obj241224))
                                      (_%$%E239084239096%_)))))
                            (_%$%E239084239096%_))))
                    (_%$%E239084239096%_)))))
        (_%$%E239083239128%_))))
  (define gx#core-expand-let-bind-syntax?
    (lambda (_%stx239038%_)
      (if (##fast-call gx#stx-list? _%stx239038%_)
          (##fast-call
           gx#stx-andmap
           (lambda (_%bind239040%_)
             (let* ((_%$%e239041239051%_ _%bind239040%_)
                    (_%$%E239043239055%_ (lambda () '#f))
                    (_%$%E239042239077%_
                     (lambda ()
                       (if (##fast-call gx#stx-pair? _%$%e239041239051%_)
                           (let ((_%$%e239044239059%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%e239041239051%_)))
                             (let ((_%$%hd239045239062%_
                                    (##car _%$%e239044239059%_))
                                   (_%$%tl239046239064%_
                                    (##cdr _%$%e239044239059%_)))
                               (let ((_%hd239067%_ _%$%hd239045239062%_))
                                 (if (##fast-call
                                      gx#stx-pair?
                                      _%$%tl239046239064%_)
                                     (let ((_%$%e239047239069%_
                                            (##fast-call
                                             gx#syntax-e
                                             _%$%tl239046239064%_)))
                                       (let ((_%$%hd239048239072%_
                                              (##car _%$%e239047239069%_))
                                             (_%$%tl239049239074%_
                                              (##cdr _%$%e239047239069%_)))
                                         (if (##fast-call
                                              gx#stx-null?
                                              _%$%tl239049239074%_)
                                             (##fast-call
                                              gx#identifier?
                                              _%hd239067%_)
                                             (_%$%E239043239055%_))))
                                     (_%$%E239043239055%_)))))
                           (_%$%E239043239055%_)))))
               (_%$%E239042239077%_)))
           _%stx239038%_)
          '#f)))
  (define gx#core-expand-let-bind-syntax-expression
    (lambda (_%bind238994%_)
      (let* ((_%$%e238995239005%_ _%bind238994%_)
             (_%$%E238997239009%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e238995239005%_)))
             (_%$%E238996239034%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238995239005%_)
                    (let ((_%$%e238998239013%_
                           (##fast-call gx#syntax-e _%$%e238995239005%_)))
                      (let ((_%$%hd238999239016%_ (##car _%$%e238998239013%_))
                            (_%$%tl239000239018%_ (##cdr _%$%e238998239013%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239000239018%_)
                            (let ((_%$%e239001239021%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239000239018%_)))
                              (let ((_%$%hd239002239024%_
                                     (##car _%$%e239001239021%_))
                                    (_%$%tl239003239026%_
                                     (##cdr _%$%e239001239021%_)))
                                (let ((_%expr239029%_ _%$%hd239002239024%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl239003239026%_)
                                      (let ((_g241248_
                                             (##fast-call
                                              gx#core-expand-expression+1
                                              _%expr239029%_)))
                                        (begin
                                          #!void
                                          (let ((_%_239031%_
                                                 (##values-ref _g241248_ 0))
                                                (_%e239032%_
                                                 (##values-ref _g241248_ 1)))
                                            _%e239032%_)))
                                      (_%$%E238997239009%_)))))
                            (_%$%E238997239009%_))))
                    (_%$%E238997239009%_)))))
        (_%$%E238996239034%_))))
  (define gx#core-expand-let-bind-syntax!__%
    (lambda (_%bind238939%_ _%e238940%_ _%rebind?238941%_)
      (let* ((_%$%e238942238952%_ _%bind238939%_)
             (_%$%E238944238956%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e238942238952%_)))
             (_%$%E238943238978%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238942238952%_)
                    (let ((_%$%e238945238960%_
                           (##fast-call gx#syntax-e _%$%e238942238952%_)))
                      (let ((_%$%hd238946238963%_ (##car _%$%e238945238960%_))
                            (_%$%tl238947238965%_ (##cdr _%$%e238945238960%_)))
                        (let ((_%id238968%_ _%$%hd238946238963%_))
                          (if (##fast-call gx#stx-pair? _%$%tl238947238965%_)
                              (let ((_%$%e238948238970%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl238947238965%_)))
                                (let ((_%$%hd238949238973%_
                                       (##car _%$%e238948238970%_))
                                      (_%$%tl238950238975%_
                                       (##cdr _%$%e238948238970%_)))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl238950238975%_)
                                      (gx#core-bind-syntax!__1
                                       _%id238968%_
                                       _%e238940%_
                                       _%rebind?238941%_)
                                      (_%$%E238944238956%_))))
                              (_%$%E238944238956%_)))))
                    (_%$%E238944238956%_)))))
        (_%$%E238943238978%_))))
  (define gx#core-expand-let-bind-syntax!__0
    (lambda (_%bind238985%_ _%e238986%_)
      (let ((_%rebind?238988%_ '#f))
        (gx#core-expand-let-bind-syntax!__%
         _%bind238985%_
         _%e238986%_
         _%rebind?238988%_))))
  (define gx#core-expand-let-bind-syntax!
    (lambda (_g241249_ _g241250_ #!optional (_g241251_ '#!missing-argument))
      (cond ((##eq? _g241251_ '#!missing-argument)
             (gx#core-expand-let-bind-syntax!__0 _g241249_ _g241250_))
            (else
             (gx#core-expand-let-bind-syntax!__%
              _g241249_
              _g241250_
              _g241251_)))))
  (define gx#core-expand-expression%
    (lambda (_%stx238897%_)
      (let* ((_%$%e238898238908%_ _%stx238897%_)
             (_%$%E238900238912%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e238898238908%_)))
             (_%$%E238899238934%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238898238908%_)
                    (let ((_%$%e238901238916%_
                           (##fast-call gx#syntax-e _%$%e238898238908%_)))
                      (let ((_%$%hd238902238919%_ (##car _%$%e238901238916%_))
                            (_%$%tl238903238921%_ (##cdr _%$%e238901238916%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl238903238921%_)
                            (let ((_%$%e238904238924%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238903238921%_)))
                              (let ((_%$%hd238905238927%_
                                     (##car _%$%e238904238924%_))
                                    (_%$%tl238906238929%_
                                     (##cdr _%$%e238904238924%_)))
                                (let ((_%expr238932%_ _%$%hd238905238927%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl238906238929%_)
                                      (##fast-call
                                       gx#core-expand-expression
                                       _%expr238932%_)
                                      (_%$%E238900238912%_)))))
                            (_%$%E238900238912%_))))
                    (_%$%E238900238912%_)))))
        (_%$%E238899238934%_))))
  (define gx#core-expand-quote%
    (lambda (_%stx238856%_)
      (let* ((_%$%e238857238867%_ _%stx238856%_)
             (_%$%E238859238871%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e238857238867%_)))
             (_%$%E238858238893%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238857238867%_)
                    (let ((_%$%e238860238875%_
                           (##fast-call gx#syntax-e _%$%e238857238867%_)))
                      (let ((_%$%hd238861238878%_ (##car _%$%e238860238875%_))
                            (_%$%tl238862238880%_ (##cdr _%$%e238860238875%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl238862238880%_)
                            (let ((_%$%e238863238883%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238862238880%_)))
                              (let ((_%$%hd238864238886%_
                                     (##car _%$%e238863238883%_))
                                    (_%$%tl238865238888%_
                                     (##cdr _%$%e238863238883%_)))
                                (let ((_%e238891%_ _%$%hd238864238886%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl238865238888%_)
                                      (##fast-call
                                       gx#core-quote-syntax__1
                                       (cons (##fast-call
                                              gx#core-quote-syntax__0
                                              '%#quote)
                                             (cons (##fast-call
                                                    gx#syntax->datum
                                                    _%e238891%_)
                                                   '()))
                                       (##fast-call
                                        gx#stx-source
                                        _%stx238856%_))
                                      (_%$%E238859238871%_)))))
                            (_%$%E238859238871%_))))
                    (_%$%E238859238871%_)))))
        (_%$%E238858238893%_))))
  (define gx#core-expand-quote-syntax%
    (lambda (_%stx238815%_)
      (let* ((_%$%e238816238826%_ _%stx238815%_)
             (_%$%E238818238830%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e238816238826%_)))
             (_%$%E238817238852%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238816238826%_)
                    (let ((_%$%e238819238834%_
                           (##fast-call gx#syntax-e _%$%e238816238826%_)))
                      (let ((_%$%hd238820238837%_ (##car _%$%e238819238834%_))
                            (_%$%tl238821238839%_ (##cdr _%$%e238819238834%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl238821238839%_)
                            (let ((_%$%e238822238842%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238821238839%_)))
                              (let ((_%$%hd238823238845%_
                                     (##car _%$%e238822238842%_))
                                    (_%$%tl238824238847%_
                                     (##cdr _%$%e238822238842%_)))
                                (let ((_%e238850%_ _%$%hd238823238845%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl238824238847%_)
                                      (##fast-call
                                       gx#core-quote-syntax__1
                                       (cons (##fast-call
                                              gx#core-quote-syntax__0
                                              '%#quote-syntax)
                                             (cons (##fast-call
                                                    gx#core-quote-syntax__0
                                                    _%e238850%_)
                                                   '()))
                                       (##fast-call
                                        gx#stx-source
                                        _%stx238815%_))
                                      (_%$%E238818238830%_)))))
                            (_%$%E238818238830%_))))
                    (_%$%E238818238830%_)))))
        (_%$%E238817238852%_))))
  (define gx#core-expand-call%
    (lambda (_%stx238709%_)
      (letrec ((_%expand-runtime-call238711%_
                (lambda (_%rator-expr238812%_ _%args238813%_)
                  (##fast-call
                   gx#core-quote-syntax__1
                   (gx#core-cons*
                    '%#call
                    _%rator-expr238812%_
                    (##fast-call
                     gx#stx-map1
                     gx#core-expand-expression
                     _%args238813%_))
                   (##fast-call gx#stx-source _%stx238709%_)))))
        (let* ((_%$%e238712238722%_ _%stx238709%_)
               (_%$%E238714238726%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e238712238722%_)))
               (_%$%E238713238808%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e238712238722%_)
                      (let ((_%$%e238715238730%_
                             (##fast-call gx#syntax-e _%$%e238712238722%_)))
                        (let ((_%$%hd238716238733%_
                               (##car _%$%e238715238730%_))
                              (_%$%tl238717238735%_
                               (##cdr _%$%e238715238730%_)))
                          (if (##fast-call gx#stx-pair? _%$%tl238717238735%_)
                              (let ((_%$%e238718238738%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl238717238735%_)))
                                (let ((_%$%hd238719238741%_
                                       (##car _%$%e238718238738%_))
                                      (_%$%tl238720238743%_
                                       (##cdr _%$%e238718238738%_)))
                                  (let* ((_%rator238746%_ _%$%hd238719238741%_)
                                         (_%args238748%_ _%$%tl238720238743%_))
                                    (if (##fast-call
                                         gx#stx-list?
                                         _%args238748%_)
                                        (let* ((_%rator-expr238750%_
                                                (##fast-call
                                                 gx#core-expand-expression
                                                 _%rator238746%_))
                                               (_%$%e238751238761%_
                                                _%rator-expr238750%_)
                                               (_%$%E238753238765%_
                                                (lambda ()
                                                  (_%expand-runtime-call238711%_
                                                   _%rator-expr238750%_
                                                   _%args238748%_)))
                                               (_%$%E238752238804%_
                                                (lambda ()
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%e238751238761%_)
                                                      (let ((_%$%e238754238769%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%e238751238761%_)))
                                                        (let ((_%$%hd238755238772%_
                                                               (##car _%$%e238754238769%_))
                                                              (_%$%tl238756238774%_
                                                               (##cdr _%$%e238754238769%_)))
                                                          (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#identifier?
                            _%$%hd238755238772%_)
                           (##fast-call
                            gx#core-identifier=?
                            _%$%hd238755238772%_
                            '%#ref))
                      (if (##fast-call gx#stx-pair? _%$%tl238756238774%_)
                          (let ((_%$%e238757238777%_
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%tl238756238774%_)))
                            (let ((_%$%hd238758238780%_
                                   (##car _%$%e238757238777%_))
                                  (_%$%tl238759238782%_
                                   (##cdr _%$%e238757238777%_)))
                              (let ((_%id238785%_ _%$%hd238758238780%_))
                                (if (##fast-call
                                     gx#stx-null?
                                     _%$%tl238759238782%_)
                                    (let ((_%$e238787%_
                                           (##fast-call
                                            gx#resolve-identifier__0
                                            _%id238785%_)))
                                      (if _%$e238787%_
                                          (let ((_%bind238790%_ _%$e238787%_))
                                            (let _%again238792%_ ((_%bind238794%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%bind238790%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ((_%$e238796%_
                                                     (if (##structure-instance-of?
                                                          _%bind238794%_
                                                          'gx#runtime-binding::t)
                                                         (##unchecked-structure-ref
                                                          _%bind238794%_
                                                          '6
                                                          '#f
                                                          '#f)
                                                         '#f)))
                                                (if _%$e238796%_
                                                    (let ((_%macro238799%_
                                                           _%$e238796%_))
                                                      (##fast-call
                                                       gx#core-expand-expression
                                                       (##fast-call
                                                        gx#stx-wrap-source
                                                        (cons _%macro238799%_
                                                              _%args238748%_)
                                                        (##fast-call
                                                         gx#stx-source
                                                         _%stx238709%_))))
                                                    (if (##structure-direct-instance-of?
                                                         _%bind238794%_
                                                         'gx#import-binding::t)
                                                        (_%again238792%_
                                                         (##unchecked-structure-ref
                                                          _%bind238794%_
                                                          '5
                                                          '#f
                                                          '#f))
                                                        (_%expand-runtime-call238711%_
                                                         _%rator-expr238750%_
                                                         _%args238748%_))))))
                                          (_%expand-runtime-call238711%_
                                           _%rator-expr238750%_
                                           _%args238748%_)))
                                    (_%$%E238753238765%_)))))
                          (_%$%E238753238765%_))
                      (_%$%E238753238765%_))))
              (_%$%E238753238765%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (_%$%E238752238804%_))
                                        (_%$%E238714238726%_)))))
                              (_%$%E238714238726%_))))
                      (_%$%E238714238726%_)))))
          (_%$%E238713238808%_)))))
  (define gx#core-expand-if%
    (lambda (_%stx238642%_)
      (let* ((_%$%e238643238659%_ _%stx238642%_)
             (_%$%E238645238663%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e238643238659%_)))
             (_%$%E238644238705%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238643238659%_)
                    (let ((_%$%e238646238667%_
                           (##fast-call gx#syntax-e _%$%e238643238659%_)))
                      (let ((_%$%hd238647238670%_ (##car _%$%e238646238667%_))
                            (_%$%tl238648238672%_ (##cdr _%$%e238646238667%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl238648238672%_)
                            (let ((_%$%e238649238675%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238648238672%_)))
                              (let ((_%$%hd238650238678%_
                                     (##car _%$%e238649238675%_))
                                    (_%$%tl238651238680%_
                                     (##cdr _%$%e238649238675%_)))
                                (let ((_%test238683%_ _%$%hd238650238678%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl238651238680%_)
                                      (let ((_%$%e238652238685%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl238651238680%_)))
                                        (let ((_%$%hd238653238688%_
                                               (##car _%$%e238652238685%_))
                                              (_%$%tl238654238690%_
                                               (##cdr _%$%e238652238685%_)))
                                          (let ((_%K238693%_
                                                 _%$%hd238653238688%_))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl238654238690%_)
                                                (let ((_%$%e238655238695%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl238654238690%_)))
                                                  (let ((_%$%hd238656238698%_
                                                         (##car _%$%e238655238695%_))
                                                        (_%$%tl238657238700%_
                                                         (##cdr _%$%e238655238695%_)))
                                                    (let ((_%E238703%_
                                                           _%$%hd238656238698%_))
                                                      (if (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl238657238700%_)
                                                          (##fast-call
                                                           gx#core-quote-syntax__1
                                                           (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#core-quote-syntax__0
                          '%#if)
                         (cons (##fast-call
                                gx#core-expand-expression
                                _%test238683%_)
                               (cons (##fast-call
                                      gx#core-expand-expression
                                      _%K238693%_)
                                     (cons (##fast-call
                                            gx#core-expand-expression
                                            _%E238703%_)
                                           '()))))
                   (##fast-call gx#stx-source _%stx238642%_))
                  (_%$%E238645238663%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E238645238663%_)))))
                                      (_%$%E238645238663%_)))))
                            (_%$%E238645238663%_))))
                    (_%$%E238645238663%_)))))
        (_%$%E238644238705%_))))
  (define gx#core-expand-ref%
    (lambda (_%stx238601%_)
      (let* ((_%$%e238602238612%_ _%stx238601%_)
             (_%$%E238604238616%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e238602238612%_)))
             (_%$%E238603238638%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238602238612%_)
                    (let ((_%$%e238605238620%_
                           (##fast-call gx#syntax-e _%$%e238602238612%_)))
                      (let ((_%$%hd238606238623%_ (##car _%$%e238605238620%_))
                            (_%$%tl238607238625%_ (##cdr _%$%e238605238620%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl238607238625%_)
                            (let ((_%$%e238608238628%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238607238625%_)))
                              (let ((_%$%hd238609238631%_
                                     (##car _%$%e238608238628%_))
                                    (_%$%tl238610238633%_
                                     (##cdr _%$%e238608238628%_)))
                                (let ((_%id238636%_ _%$%hd238609238631%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl238610238633%_)
                                      (if (##fast-call
                                           gx#identifier?
                                           _%id238636%_)
                                          (##fast-call
                                           gx#core-quote-syntax__1
                                           (cons (##fast-call
                                                  gx#core-quote-syntax__0
                                                  '%#ref)
                                                 (cons (gx#core-quote-runtime-ref
                                                        _%id238636%_
                                                        _%stx238601%_)
                                                       '()))
                                           (##fast-call
                                            gx#stx-source
                                            _%stx238601%_))
                                          (_%$%E238604238616%_))
                                      (_%$%E238604238616%_)))))
                            (_%$%E238604238616%_))))
                    (_%$%E238604238616%_)))))
        (_%$%E238603238638%_))))
  (define gx#core-expand-setq%
    (lambda (_%stx238505%_)
      (let* ((_%$%e238506238519%_ _%stx238505%_)
             (_%$%E238508238523%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e238506238519%_)))
             (_%$%E238507238597%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238506238519%_)
                    (let ((_%$%e238509238527%_
                           (##fast-call gx#syntax-e _%$%e238506238519%_)))
                      (let ((_%$%hd238510238530%_ (##car _%$%e238509238527%_))
                            (_%$%tl238511238532%_ (##cdr _%$%e238509238527%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl238511238532%_)
                            (let ((_%$%e238512238535%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238511238532%_)))
                              (let ((_%$%hd238513238538%_
                                     (##car _%$%e238512238535%_))
                                    (_%$%tl238514238540%_
                                     (##cdr _%$%e238512238535%_)))
                                (let ((_%id238543%_ _%$%hd238513238538%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl238514238540%_)
                                      (let ((_%$%e238515238545%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl238514238540%_)))
                                        (let ((_%$%hd238516238548%_
                                               (##car _%$%e238515238545%_))
                                              (_%$%tl238517238550%_
                                               (##cdr _%$%e238515238545%_)))
                                          (let ((_%expr238553%_
                                                 _%$%hd238516238548%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl238517238550%_)
                                                (if (##fast-call
                                                     gx#identifier?
                                                     _%id238543%_)
                                                    (let* ((_%bind238555%_
                                                            (##fast-call
                                                             gx#resolve-identifier__0
                                                             _%id238543%_))
                                                           (_%type238557%_
                                                            (if (##structure-instance-of?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%bind238555%_
                         'gx#runtime-binding::t)
                        (##unchecked-structure-ref _%bind238555%_ '5 '#f '#f)
                        '#f))
                   (_%check238559%_
                    (if _%type238557%_
                        (##fast-call
                         method-ref
                         _%type238557%_
                         ':check-assignment)
                        '#f))
                   (_%module?238561%_
                    (##structure-instance-of?
                     _%bind238555%_
                     'gx#module-binding::t))
                   (_%own?238579%_
                    (if _%module?238561%_
                        (eq? (##unchecked-structure-ref
                              _%bind238555%_
                              '8
                              '#f
                              '#f)
                             (##fast-call gx#core-context-top__0))
                        '#f)))
              (if (or (##structure-instance-of?
                       _%bind238555%_
                       'gx#extern-binding::t)
                      (if _%bind238555%_
                          '#f
                          (##fast-call
                           gx#core-extern-symbol?
                           (##fast-call gx#stx-e _%id238543%_))))
                  (gx#raise-syntax-error
                   '#f
                   '"Cannot assign an extern binding"
                   _%stx238505%_
                   _%id238543%_)
                  (if (and _%module?238561%_
                           (if _%own?238579%_
                               '#f
                               (not (##unchecked-structure-ref
                                     _%bind238555%_
                                     '7
                                     '#f
                                     '#f))))
                      (gx#raise-syntax-error
                       '#f
                       '"Cannot assign an imported binding without a set! in its defining module"
                       _%stx238505%_
                       _%id238543%_)
                      (if (and _%module?238561%_
                               (if _%own?238579%_ '#f (not _%check238559%_)))
                          (gx#raise-syntax-error
                           '#f
                           '"Imported assignment requires a declared binding type; use a setter from the defining module"
                           _%stx238505%_
                           _%id238543%_)
                          '#!void)))
              (let* ((_%target238588%_
                      (gx#core-quote-runtime-ref _%id238543%_ _%stx238505%_))
                     (_%guard238590%_
                      (if (##structure-instance-of?
                           _%bind238555%_
                           'gx#local-binding::t)
                          (if (##unchecked-structure-ref
                               _%bind238555%_
                               '4
                               '#f
                               '#f)
                              (##fast-call
                               pgetq__0
                               'check-assignment:
                               (##unchecked-structure-ref
                                _%bind238555%_
                                '4
                                '#f
                                '#f))
                              '#f)
                          '#f))
                     (_%value238592%_
                      (if _%guard238590%_
                          (gx#core-list '%#call _%guard238590%_ _%expr238553%_)
                          _%expr238553%_))
                     (_%rhs238594%_
                      (##fast-call
                       gx#core-expand-expression
                       (if _%check238559%_
                           (_%check238559%_
                            _%type238557%_
                            _%id238543%_
                            _%value238592%_)
                           _%value238592%_))))
                (if (##structure-instance-of?
                     _%bind238555%_
                     'gx#runtime-binding::t)
                    (##unchecked-structure-set! _%bind238555%_ '#t '7 '#f '#f)
                    '#!void)
                (##fast-call
                 gx#core-quote-syntax__1
                 (cons (##fast-call gx#core-quote-syntax__0 '%#set!)
                       (cons _%target238588%_ (cons _%rhs238594%_ '())))
                 (##fast-call gx#stx-source _%stx238505%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E238508238523%_))
                                                (_%$%E238508238523%_)))))
                                      (_%$%E238508238523%_)))))
                            (_%$%E238508238523%_))))
                    (_%$%E238508238523%_)))))
        (_%$%E238507238597%_))))
  (define gx#macro-expand-extern
    (lambda (_%stx238350%_)
      (letrec ((_%generate238352%_
                (lambda (_%body238382%_)
                  (let _%lp238384%_ ((_%rest238386%_ _%body238382%_)
                                     (_%ns238387%_
                                      (##fast-call
                                       gx#core-context-namespace__0))
                                     (_%r238388%_ '()))
                    (let* ((_%$%e238389238404%_ _%rest238386%_)
                           (_%$%E238402238408%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid syntax-case clause"
                               _%$%e238389238404%_)))
                           (_%$%E238398238412%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-null?
                                   _%$%e238389238404%_)
                                  (reverse _%r238388%_)
                                  (_%$%E238402238408%_))))
                           (_%$%E238391238469%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%e238389238404%_)
                                  (let ((_%$%e238399238416%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%e238389238404%_)))
                                    (let ((_%$%hd238400238419%_
                                           (##car _%$%e238399238416%_))
                                          (_%$%tl238401238421%_
                                           (##cdr _%$%e238399238416%_)))
                                      (let* ((_%hd238424%_
                                              _%$%hd238400238419%_)
                                             (_%rest238426%_
                                              _%$%tl238401238421%_))
                                        (if (##fast-call
                                             gx#identifier?
                                             _%hd238424%_)
                                            (_%lp238384%_
                                             _%rest238426%_
                                             _%ns238387%_
                                             (cons (cons _%hd238424%_
                                                         (cons (if _%ns238387%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#stx-identifier
                            _%hd238424%_
                            _%ns238387%_
                            '"#"
                            _%hd238424%_)
                           _%hd238424%_)
                       '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%r238388%_))
                                            (let* ((_%$%e238427238437%_
                                                    _%hd238424%_)
                                                   (_%$%E238429238441%_
                                                    (lambda ()
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid syntax-case clause"
                                                       _%$%e238427238437%_)))
                                                   (_%$%E238428238465%_
                                                    (lambda ()
                                                      (if (##fast-call
                                                           gx#stx-pair?
                                                           _%$%e238427238437%_)
                                                          (let ((_%$%e238430238445%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#syntax-e _%$%e238427238437%_)))
                    (let ((_%$%hd238431238448%_ (##car _%$%e238430238445%_))
                          (_%$%tl238432238450%_ (##cdr _%$%e238430238445%_)))
                      (let ((_%id238453%_ _%$%hd238431238448%_))
                        (if (##fast-call gx#stx-pair? _%$%tl238432238450%_)
                            (let ((_%$%e238433238455%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238432238450%_)))
                              (let ((_%$%hd238434238458%_
                                     (##car _%$%e238433238455%_))
                                    (_%$%tl238435238460%_
                                     (##cdr _%$%e238433238455%_)))
                                (let ((_%eid238463%_ _%$%hd238434238458%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl238435238460%_)
                                      (if (and (##fast-call
                                                gx#identifier?
                                                _%id238453%_)
                                               (##fast-call
                                                gx#identifier?
                                                _%eid238463%_))
                                          (_%lp238384%_
                                           _%rest238426%_
                                           _%ns238387%_
                                           (cons (cons _%id238453%_
                                                       (cons _%eid238463%_
                                                             '()))
                                                 _%r238388%_))
                                          (_%$%E238429238441%_))
                                      (_%$%E238429238441%_)))))
                            (_%$%E238429238441%_)))))
                  (_%$%E238429238441%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%E238428238465%_))))))
                                  (_%$%E238398238412%_))))
                           (_%$%E238390238501%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%e238389238404%_)
                                  (let ((_%$%e238392238473%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%e238389238404%_)))
                                    (let ((_%$%hd238393238476%_
                                           (##car _%$%e238392238473%_))
                                          (_%$%tl238394238478%_
                                           (##cdr _%$%e238392238473%_)))
                                      (if (eq? (##fast-call
                                                gx#stx-e
                                                _%$%hd238393238476%_)
                                               'namespace:)
                                          (if (##fast-call
                                               gx#stx-pair?
                                               _%$%tl238394238478%_)
                                              (let ((_%$%e238395238481%_
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl238394238478%_)))
                                                (let ((_%$%hd238396238484%_
                                                       (##car _%$%e238395238481%_))
                                                      (_%$%tl238397238486%_
                                                       (##cdr _%$%e238395238481%_)))
                                                  (let* ((_%ns238489%_
                                                          _%$%hd238396238484%_)
                                                         (_%rest238491%_
                                                          _%$%tl238397238486%_)
                                                         (_%ns238499%_
                                                          (if (##fast-call
                                                               gx#identifier?
                                                               _%ns238489%_)
                                                              (symbol->string
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%ns238489%_))
                                                              (if (or (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               gx#stx-string?
                               _%ns238489%_)
                              (##fast-call gx#stx-false? _%ns238489%_))
                          (##fast-call gx#stx-e _%ns238489%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; extern expects namespace identifier"
                           _%stx238350%_
                           _%ns238489%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%lp238384%_
                                                     _%rest238491%_
                                                     _%ns238499%_
                                                     _%r238388%_))))
                                              (_%$%E238391238469%_))
                                          (_%$%E238391238469%_))))
                                  (_%$%E238391238469%_)))))
                      (_%$%E238390238501%_))))))
        (let* ((_%$%e238353238360%_ _%stx238350%_)
               (_%$%E238355238364%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e238353238360%_)))
               (_%$%E238354238378%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e238353238360%_)
                      (let ((_%$%e238356238368%_
                             (##fast-call gx#syntax-e _%$%e238353238360%_)))
                        (let ((_%$%hd238357238371%_
                               (##car _%$%e238356238368%_))
                              (_%$%tl238358238373%_
                               (##cdr _%$%e238356238368%_)))
                          (let ((_%body238376%_ _%$%tl238358238373%_))
                            (if (##fast-call gx#stx-list? _%body238376%_)
                                (##fast-call
                                 gx#core-cons
                                 '%#extern
                                 (_%generate238352%_ _%body238376%_))
                                (_%$%E238355238364%_)))))
                      (_%$%E238355238364%_)))))
          (_%$%E238354238378%_)))))
  (define gx#macro-expand-lambda%
    (lambda (_%stx238307%_)
      (let* ((_%$%e238308238318%_ _%stx238307%_)
             (_%$%E238310238322%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e238308238318%_)))
             (_%$%E238309238346%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238308238318%_)
                    (let ((_%$%e238311238326%_
                           (##fast-call gx#syntax-e _%$%e238308238318%_)))
                      (let ((_%$%hd238312238329%_ (##car _%$%e238311238326%_))
                            (_%$%tl238313238331%_ (##cdr _%$%e238311238326%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl238313238331%_)
                            (let ((_%$%e238314238334%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238313238331%_)))
                              (let ((_%$%hd238315238337%_
                                     (##car _%$%e238314238334%_))
                                    (_%$%tl238316238339%_
                                     (##cdr _%$%e238314238334%_)))
                                (let* ((_%hd238342%_ _%$%hd238315238337%_)
                                       (_%body238344%_ _%$%tl238316238339%_))
                                  (if (and (##fast-call
                                            gx#stx-andmap
                                            gx#identifier?
                                            _%hd238342%_)
                                           (##fast-call
                                            gx#stx-list?
                                            _%body238344%_)
                                           (not (##fast-call
                                                 gx#stx-null?
                                                 _%body238344%_)))
                                      (gx#core-cons*
                                       '%#lambda
                                       (##fast-call
                                        gx#stx-map1
                                        identity
                                        _%hd238342%_)
                                       _%body238344%_)
                                      (_%$%E238310238322%_)))))
                            (_%$%E238310238322%_))))
                    (_%$%E238310238322%_)))))
        (_%$%E238309238346%_))))
  (define gx#macro-expand-case-lambda
    (lambda (_%stx238243%_)
      (letrec ((_%generate238245%_
                (lambda (_%clause238275%_)
                  (let* ((_%$%e238276238283%_ _%clause238275%_)
                         (_%$%E238278238287%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; malformed clause"
                             _%stx238243%_
                             _%clause238275%_)))
                         (_%$%E238277238303%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238276238283%_)
                                (let ((_%$%e238279238291%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238276238283%_)))
                                  (let ((_%$%hd238280238294%_
                                         (##car _%$%e238279238291%_))
                                        (_%$%tl238281238296%_
                                         (##cdr _%$%e238279238291%_)))
                                    (let* ((_%hd238299%_ _%$%hd238280238294%_)
                                           (_%body238301%_
                                            _%$%tl238281238296%_))
                                      (if (and (##fast-call
                                                gx#stx-andmap
                                                gx#identifier?
                                                _%hd238299%_)
                                               (##fast-call
                                                gx#stx-list?
                                                _%body238301%_)
                                               (not (##fast-call
                                                     gx#stx-null?
                                                     _%body238301%_)))
                                          (##fast-call
                                           gx#stx-wrap-source
                                           (cons (##fast-call
                                                  gx#stx-map1
                                                  identity
                                                  _%hd238299%_)
                                                 _%body238301%_)
                                           (##fast-call
                                            gx#stx-source
                                            _%clause238275%_))
                                          (_%$%E238278238287%_)))))
                                (_%$%E238278238287%_)))))
                    (_%$%E238277238303%_)))))
        (let* ((_%$%e238246238253%_ _%stx238243%_)
               (_%$%E238248238257%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e238246238253%_)))
               (_%$%E238247238271%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e238246238253%_)
                      (let ((_%$%e238249238261%_
                             (##fast-call gx#syntax-e _%$%e238246238253%_)))
                        (let ((_%$%hd238250238264%_
                               (##car _%$%e238249238261%_))
                              (_%$%tl238251238266%_
                               (##cdr _%$%e238249238261%_)))
                          (let ((_%clauses238269%_ _%$%tl238251238266%_))
                            (if (##fast-call gx#stx-list? _%clauses238269%_)
                                (##fast-call
                                 gx#core-cons
                                 '%#case-lambda
                                 (##fast-call
                                  gx#stx-map1
                                  _%generate238245%_
                                  _%clauses238269%_))
                                (_%$%E238248238257%_)))))
                      (_%$%E238248238257%_)))))
          (_%$%E238247238271%_)))))
  (define gx#macro-expand-let-values__%
    (lambda (_%stx238100%_ _%form238101%_)
      (letrec ((_%generate238103%_
                (lambda (_%bind238146%_)
                  (let* ((_%$%e238147238167%_ _%bind238146%_)
                         (_%$%E238156238171%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; malformed binding"
                             _%stx238100%_
                             _%bind238146%_)))
                         (_%$%E238149238205%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238147238167%_)
                                (let ((_%$%e238157238175%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238147238167%_)))
                                  (let ((_%$%hd238158238178%_
                                         (##car _%$%e238157238175%_))
                                        (_%$%tl238159238180%_
                                         (##cdr _%$%e238157238175%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%hd238158238178%_)
                                        (let ((_%$%e238163238183%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%hd238158238178%_)))
                                          (let ((_%$%hd238164238186%_
                                                 (##car _%$%e238163238183%_))
                                                (_%$%tl238165238188%_
                                                 (##cdr _%$%e238163238183%_)))
                                            (let ((_%id238191%_
                                                   _%$%hd238164238186%_))
                                              (if (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl238165238188%_)
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl238159238180%_)
                                                      (let ((_%$%e238160238193%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%tl238159238180%_)))
                                                        (let ((_%$%hd238161238196%_
                                                               (##car _%$%e238160238193%_))
                                                              (_%$%tl238162238198%_
                                                               (##cdr _%$%e238160238193%_)))
                                                          (let* ((_%expr238201%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd238161238196%_)
                         (_%props238203%_ _%$%tl238162238198%_))
                    (if (and (##fast-call gx#identifier? _%id238191%_)
                             (##fast-call gx#stx-plist?__0 _%props238203%_))
                        (cons (cons _%id238191%_ '())
                              (cons _%expr238201%_ _%props238203%_))
                        (_%$%E238156238171%_)))))
              (_%$%E238156238171%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E238156238171%_)))))
                                        (_%$%E238156238171%_))))
                                (_%$%E238156238171%_))))
                         (_%$%E238148238229%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238147238167%_)
                                (let ((_%$%e238150238209%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238147238167%_)))
                                  (let ((_%$%hd238151238212%_
                                         (##car _%$%e238150238209%_))
                                        (_%$%tl238152238214%_
                                         (##cdr _%$%e238150238209%_)))
                                    (let ((_%ids238217%_ _%$%hd238151238212%_))
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%tl238152238214%_)
                                          (let ((_%$%e238153238219%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%tl238152238214%_)))
                                            (let ((_%$%hd238154238222%_
                                                   (##car _%$%e238153238219%_))
                                                  (_%$%tl238155238224%_
                                                   (##cdr _%$%e238153238219%_)))
                                              (let ((_%expr238227%_
                                                     _%$%hd238154238222%_))
                                                (if (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl238155238224%_)
                                                    (if (##fast-call
                                                         gx#stx-andmap
                                                         gx#identifier?
                                                         _%ids238217%_)
                                                        (cons (##fast-call
                                                               gx#stx-map1
                                                               identity
                                                               _%ids238217%_)
                                                              (cons _%expr238227%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (_%$%E238149238205%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E238149238205%_)))))
                                          (_%$%E238149238205%_)))))
                                (_%$%E238149238205%_)))))
                    (_%$%E238148238229%_)))))
        (let* ((_%$%e238104238114%_ _%stx238100%_)
               (_%$%E238106238118%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e238104238114%_)))
               (_%$%E238105238142%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e238104238114%_)
                      (let ((_%$%e238107238122%_
                             (##fast-call gx#syntax-e _%$%e238104238114%_)))
                        (let ((_%$%hd238108238125%_
                               (##car _%$%e238107238122%_))
                              (_%$%tl238109238127%_
                               (##cdr _%$%e238107238122%_)))
                          (if (##fast-call gx#stx-pair? _%$%tl238109238127%_)
                              (let ((_%$%e238110238130%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl238109238127%_)))
                                (let ((_%$%hd238111238133%_
                                       (##car _%$%e238110238130%_))
                                      (_%$%tl238112238135%_
                                       (##cdr _%$%e238110238130%_)))
                                  (let* ((_%hd238138%_ _%$%hd238111238133%_)
                                         (_%body238140%_ _%$%tl238112238135%_))
                                    (if (and (##fast-call
                                              gx#stx-list?
                                              _%hd238138%_)
                                             (##fast-call
                                              gx#stx-list?
                                              _%body238140%_)
                                             (not (##fast-call
                                                   gx#stx-null?
                                                   _%body238140%_)))
                                        (gx#core-cons*
                                         _%form238101%_
                                         (##fast-call
                                          gx#stx-map1
                                          _%generate238103%_
                                          _%hd238138%_)
                                         _%body238140%_)
                                        (_%$%E238106238118%_)))))
                              (_%$%E238106238118%_))))
                      (_%$%E238106238118%_)))))
          (_%$%E238105238142%_)))))
  (define gx#macro-expand-let-values__0
    (lambda (_%stx238236%_)
      (let ((_%form238238%_ '%#let-values))
        (gx#macro-expand-let-values__% _%stx238236%_ _%form238238%_))))
  (define gx#macro-expand-let-values
    (lambda (_g241252_ #!optional (_g241253_ '#!missing-argument))
      (cond ((##eq? _g241253_ '#!missing-argument)
             (gx#macro-expand-let-values__0 _g241252_))
            (else (gx#macro-expand-let-values__% _g241252_ _g241253_)))))
  (define gx#macro-expand-letrec-values
    (lambda (_%stx238097%_)
      (gx#macro-expand-let-values__% _%stx238097%_ '%#letrec-values)))
  (define gx#macro-expand-letrec*-values
    (lambda (_%stx238095%_)
      (gx#macro-expand-let-values__% _%stx238095%_ '%#letrec*-values)))
  (define gx#macro-expand-if
    (lambda (_%stx237986%_)
      (let* ((_%$%e237987238013%_ _%stx237986%_)
             (_%$%E237999238017%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e237987238013%_)))
             (_%$%E237989238059%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e237987238013%_)
                    (let ((_%$%e238000238021%_
                           (##fast-call gx#syntax-e _%$%e237987238013%_)))
                      (let ((_%$%hd238001238024%_ (##car _%$%e238000238021%_))
                            (_%$%tl238002238026%_ (##cdr _%$%e238000238021%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl238002238026%_)
                            (let ((_%$%e238003238029%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238002238026%_)))
                              (let ((_%$%hd238004238032%_
                                     (##car _%$%e238003238029%_))
                                    (_%$%tl238005238034%_
                                     (##cdr _%$%e238003238029%_)))
                                (let ((_%test238037%_ _%$%hd238004238032%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl238005238034%_)
                                      (let ((_%$%e238006238039%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl238005238034%_)))
                                        (let ((_%$%hd238007238042%_
                                               (##car _%$%e238006238039%_))
                                              (_%$%tl238008238044%_
                                               (##cdr _%$%e238006238039%_)))
                                          (let ((_%K238047%_
                                                 _%$%hd238007238042%_))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl238008238044%_)
                                                (let ((_%$%e238009238049%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl238008238044%_)))
                                                  (let ((_%$%hd238010238052%_
                                                         (##car _%$%e238009238049%_))
                                                        (_%$%tl238011238054%_
                                                         (##cdr _%$%e238009238049%_)))
                                                    (let ((_%E238057%_
                                                           _%$%hd238010238052%_))
                                                      (if (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl238011238054%_)
                                                          (gx#core-list
                                                           '%#if
                                                           _%test238037%_
                                                           _%K238047%_
                                                           _%E238057%_)
                                                          (_%$%E237999238017%_)))))
                                                (_%$%E237999238017%_)))))
                                      (_%$%E237999238017%_)))))
                            (_%$%E237999238017%_))))
                    (_%$%E237999238017%_))))
             (_%$%E237988238091%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e237987238013%_)
                    (let ((_%$%e237990238063%_
                           (##fast-call gx#syntax-e _%$%e237987238013%_)))
                      (let ((_%$%hd237991238066%_ (##car _%$%e237990238063%_))
                            (_%$%tl237992238068%_ (##cdr _%$%e237990238063%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl237992238068%_)
                            (let ((_%$%e237993238071%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl237992238068%_)))
                              (let ((_%$%hd237994238074%_
                                     (##car _%$%e237993238071%_))
                                    (_%$%tl237995238076%_
                                     (##cdr _%$%e237993238071%_)))
                                (let ((_%test238079%_ _%$%hd237994238074%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl237995238076%_)
                                      (let ((_%$%e237996238081%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl237995238076%_)))
                                        (let ((_%$%hd237997238084%_
                                               (##car _%$%e237996238081%_))
                                              (_%$%tl237998238086%_
                                               (##cdr _%$%e237996238081%_)))
                                          (let ((_%K238089%_
                                                 _%$%hd237997238084%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl237998238086%_)
                                                (gx#core-list
                                                 '%#if
                                                 _%test238079%_
                                                 _%K238089%_
                                                 '#!void)
                                                (_%$%E237989238059%_)))))
                                      (_%$%E237989238059%_)))))
                            (_%$%E237989238059%_))))
                    (_%$%E237989238059%_)))))
        (_%$%E237988238091%_))))
  (define gx#free-identifier=?
    (lambda (_%xid237983%_ _%yid237984%_)
      (gx#compile-resolved-identifier=?
       _%xid237983%_
       _%yid237984%_
       (##fast-call gx#resolve-identifier__0 _%xid237983%_)
       (##fast-call gx#resolve-identifier__0 _%yid237984%_))))
  (define gx#compile-resolved-identifier=?
    (lambda (_%xid237969%_ _%yid237970%_ _%xe237971%_ _%ye237972%_)
      (if (and _%xe237971%_ _%ye237972%_)
          (let ((_%$e237975%_ (eq? _%xe237971%_ _%ye237972%_)))
            (if _%$e237975%_
                _%$e237975%_
                (if (##structure-instance-of? _%xe237971%_ 'gx#binding::t)
                    (if (##structure-instance-of? _%ye237972%_ 'gx#binding::t)
                        (eq? (##unchecked-structure-ref
                              _%xe237971%_
                              '1
                              '#f
                              '#f)
                             (##unchecked-structure-ref
                              _%ye237972%_
                              '1
                              '#f
                              '#f))
                        '#f)
                    '#f)))
          (if (or _%xe237971%_ _%ye237972%_)
              '#f
              (##fast-call gx#stx-eq? _%xid237969%_ _%yid237970%_)))))
  (define gx#bound-identifier=?
    (lambda (_%xid237950%_ _%yid237951%_)
      (letrec ((_%context237953%_
                (lambda (_%e237967%_)
                  (if (##structure-direct-instance-of?
                       _%e237967%_
                       'gx#syntax-quote::t)
                      (##unchecked-structure-ref _%e237967%_ '3 '#f '#f)
                      (gx#current-expander-context))))
               (_%marks237954%_
                (lambda (_%e237962%_)
                  (if (symbol? _%e237962%_)
                      '()
                      (if (##structure-direct-instance-of?
                           _%e237962%_
                           'gx#identifier-wrap::t)
                          (##unchecked-structure-ref _%e237962%_ '3 '#f '#f)
                          (##unchecked-structure-ref
                           _%e237962%_
                           '4
                           '#f
                           '#f)))))
               (_%unwrap237955%_
                (lambda (_%e237960%_)
                  (if (symbol? _%e237960%_)
                      _%e237960%_
                      (##fast-call gx#syntax-local-unwrap _%e237960%_)))))
        (let ((_%x237957%_ (_%unwrap237955%_ _%xid237950%_))
              (_%y237958%_ (_%unwrap237955%_ _%yid237951%_)))
          (if (##fast-call gx#stx-eq? _%x237957%_ _%y237958%_)
              (if (eq? (_%context237953%_ _%x237957%_)
                       (_%context237953%_ _%y237958%_))
                  (equal? (_%marks237954%_ _%x237957%_)
                          (_%marks237954%_ _%y237958%_))
                  '#f)
              '#f)))))
  (define gx#underscore?
    (lambda (_%stx237948%_)
      (if (##fast-call gx#identifier? _%stx237948%_)
          (##fast-call gx#core-identifier=? _%stx237948%_ '_)
          '#f)))
  (define gx#ellipsis?
    (lambda (_%stx237946%_)
      (if (##fast-call gx#identifier? _%stx237946%_)
          (##fast-call gx#core-identifier=? _%stx237946%_ '...)
          '#f)))
  (define gx#check-duplicate-identifiers__%
    (lambda (_%stx237889%_ _%where237890%_)
      (let _%lp237892%_ ((_%rest237894%_
                          (##fast-call gx#syntax->list _%stx237889%_)))
        (let* ((_%$%rest237895237903%_ _%rest237894%_)
               (_%$%else237897237911%_ (lambda () '#t))
               (_%$%K237899237924%_
                (lambda (_%rest237914%_ _%hd237915%_)
                  (if (##fast-call gx#identifier? _%hd237915%_)
                      (if (##fast-call
                           find
                           (lambda (_%$%g237917237919%_)
                             (gx#bound-identifier=?
                              _%$%g237917237919%_
                              _%hd237915%_))
                           _%rest237914%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Duplicate identifier"
                           _%where237890%_
                           _%hd237915%_)
                          (_%lp237892%_ _%rest237914%_))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad identifier"
                       _%where237890%_
                       _%hd237915%_)))))
          (if (pair? _%$%rest237895237903%_)
              (let ((_%$%hd237900237927%_ (##car _%$%rest237895237903%_))
                    (_%$%tl237901237929%_ (##cdr _%$%rest237895237903%_)))
                (let* ((_%hd237932%_ _%$%hd237900237927%_)
                       (_%rest237934%_ _%$%tl237901237929%_))
                  (_%$%K237899237924%_ _%rest237934%_ _%hd237932%_)))
              (_%$%else237897237911%_))))))
  (define gx#check-duplicate-identifiers__0
    (lambda (_%stx237939%_)
      (let ((_%where237941%_ _%stx237939%_))
        (gx#check-duplicate-identifiers__% _%stx237939%_ _%where237941%_))))
  (define gx#check-duplicate-identifiers
    (lambda (_g241254_ #!optional (_g241255_ '#!missing-argument))
      (cond ((##eq? _g241255_ '#!missing-argument)
             (gx#check-duplicate-identifiers__0 _g241254_))
            (else (gx#check-duplicate-identifiers__% _g241254_ _g241255_)))))
  (define gx#core-bind-values?
    (lambda (_%stx237881%_)
      (##fast-call
       gx#stx-andmap
       (lambda (_%x237883%_)
         (let ((_%$e237885%_ (##fast-call gx#identifier? _%x237883%_)))
           (if _%$e237885%_
               _%$e237885%_
               (##fast-call gx#stx-false? _%x237883%_))))
       _%stx237881%_)))
  (define gx#core-bind-values!__%
    (lambda (_%stx237845%_ _%rebind?237846%_ _%phi237847%_ _%ctx237848%_)
      (##fast-call
       gx#stx-for-each1
       (lambda (_%id237850%_)
         (if (##fast-call gx#identifier? _%id237850%_)
             (gx#core-bind-runtime!__%
              _%id237850%_
              _%rebind?237846%_
              _%phi237847%_
              _%ctx237848%_)
             '#!void))
       _%stx237845%_)))
  (define gx#core-bind-values!__0
    (lambda (_%stx237855%_)
      (let* ((_%rebind?237857%_ '#f)
             (_%phi237859%_ (gx#current-expander-phi))
             (_%ctx237861%_ (gx#current-expander-context)))
        (gx#core-bind-values!__%
         _%stx237855%_
         _%rebind?237857%_
         _%phi237859%_
         _%ctx237861%_))))
  (define gx#core-bind-values!__1
    (lambda (_%stx237863%_ _%rebind?237864%_)
      (let* ((_%phi237866%_ (gx#current-expander-phi))
             (_%ctx237868%_ (gx#current-expander-context)))
        (gx#core-bind-values!__%
         _%stx237863%_
         _%rebind?237864%_
         _%phi237866%_
         _%ctx237868%_))))
  (define gx#core-bind-values!__2
    (lambda (_%stx237870%_ _%rebind?237871%_ _%phi237872%_)
      (let ((_%ctx237874%_ (gx#current-expander-context)))
        (gx#core-bind-values!__%
         _%stx237870%_
         _%rebind?237871%_
         _%phi237872%_
         _%ctx237874%_))))
  (define gx#core-bind-values!
    (lambda (_g241256_
             #!optional
             (_g241257_ '#!missing-argument)
             (_g241258_ '#!missing-argument)
             (_g241259_ '#!missing-argument))
      (cond ((##eq? _g241257_ '#!missing-argument)
             (gx#core-bind-values!__0 _g241256_))
            ((##eq? _g241258_ '#!missing-argument)
             (gx#core-bind-values!__1 _g241256_ _g241257_))
            ((##eq? _g241259_ '#!missing-argument)
             (gx#core-bind-values!__2 _g241256_ _g241257_ _g241258_))
            (else
             (gx#core-bind-values!__%
              _g241256_
              _g241257_
              _g241258_
              _g241259_)))))
  (define gx#core-quote-bind-values
    (lambda (_%stx237840%_)
      (##fast-call
       gx#stx-map1
       (lambda (_%x237842%_)
         (if (##fast-call gx#identifier? _%x237842%_)
             (##fast-call gx#core-quote-syntax__0 _%x237842%_)
             '#f))
       _%stx237840%_)))
  (define gx#core-runtime-ref?
    (lambda (_%stx237833%_)
      (if (##fast-call gx#identifier? _%stx237833%_)
          (let* ((_%bind237835%_
                  (##fast-call gx#resolve-identifier__0 _%stx237833%_))
                 (_%$e237837%_ (not _%bind237835%_)))
            (if _%$e237837%_
                _%$e237837%_
                (##structure-instance-of?
                 _%bind237835%_
                 'gx#runtime-binding::t)))
          '#f)))
  (define gx#core-quote-runtime-ref
    (lambda (_%id237812%_ _%form237813%_)
      (let* ((_%sealed237815%_
              (##fast-call gx#sealed-syntax-unwrap _%id237812%_))
             (_%ref237817%_
              (if _%sealed237815%_
                  (##structure
                   gx#syntax-quote::t
                   (##unchecked-structure-ref _%sealed237815%_ '1 '#f '#f)
                   (##unchecked-structure-ref _%sealed237815%_ '2 '#f '#f)
                   (##unchecked-structure-ref _%sealed237815%_ '3 '#f '#f)
                   (##unchecked-structure-ref _%sealed237815%_ '4 '#f '#f)
                   '#f)
                  (##fast-call gx#core-quote-syntax__0 _%id237812%_)))
             (_%phi237819%_ (gx#current-expander-phi))
             (_%bind237824%_
              (##fast-call
               gx#resolve-identifier__1
               (let ((_%$e237821%_ _%sealed237815%_))
                 (if _%$e237821%_ _%$e237821%_ _%ref237817%_))
               _%phi237819%_)))
        (if (##structure-instance-of? _%bind237824%_ 'gx#runtime-binding::t)
            (let ()
              (##unchecked-structure-set!
               _%ref237817%_
               (if (fxzero? _%phi237819%_)
                   _%bind237824%_
                   (cons _%phi237819%_ _%bind237824%_))
               '5
               '#f
               '#f)
              _%ref237817%_)
            (if _%bind237824%_
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; not a runtime binding"
                 _%form237813%_
                 _%id237812%_)
                (if (or (gx#core-context-rebind?__%
                         (##fast-call gx#core-context-top__0))
                        (##fast-call
                         gx#core-extern-symbol?
                         (##fast-call gx#stx-e _%id237812%_)))
                    _%ref237817%_
                    (gx#raise-syntax-error
                     '#f
                     '"Reference to unbound identifier"
                     _%form237813%_
                     _%id237812%_)))))))
  (define gx#core-bind-runtime!__%
    (lambda (_%id237767%_ _%rebind?237768%_ _%phi237769%_ _%ctx237770%_)
      (let* ((_%key237772%_ (##fast-call gx#core-identifier-key _%id237767%_))
             (_%eid237774%_
              (gx#make-binding-id__%
               _%key237772%_
               '#f
               _%phi237769%_
               _%ctx237770%_))
             (_%bind237780%_
              (if (##structure-instance-of?
                   _%ctx237770%_
                   'gx#module-context::t)
                  (let ((__obj241228
                         (##structure
                          gx#module-binding::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                    (##fast-call
                     gx#module-binding:::init!
                     __obj241228
                     _%eid237774%_
                     _%key237772%_
                     _%phi237769%_
                     _%ctx237770%_)
                    __obj241228)
                  (if (##structure-instance-of?
                       _%ctx237770%_
                       'gx#top-context::t)
                      (let ((__obj241227
                             (##structure
                              gx#top-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (gx#top-binding:::init!
                         __obj241227
                         _%eid237774%_
                         _%key237772%_
                         _%phi237769%_)
                        __obj241227)
                      (if (##structure-instance-of?
                           _%ctx237770%_
                           'gx#local-context::t)
                          (let ((__obj241226
                                 (##structure
                                  gx#local-binding::t
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f)))
                            (gx#local-binding:::init!
                             __obj241226
                             _%eid237774%_
                             _%key237772%_
                             _%phi237769%_)
                            __obj241226)
                          (let ((__obj241225
                                 (##structure
                                  gx#runtime-binding::t
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f)))
                            (gx#runtime-binding:::init!
                             __obj241225
                             _%eid237774%_
                             _%key237772%_
                             _%phi237769%_)
                            __obj241225))))))
        (##fast-call
         gx#bind-identifier!__%
         _%id237767%_
         _%bind237780%_
         _%rebind?237768%_
         _%phi237769%_
         _%ctx237770%_))))
  (define gx#core-bind-runtime!__0
    (lambda (_%id237786%_)
      (let* ((_%rebind?237788%_ '#f)
             (_%phi237790%_ (gx#current-expander-phi))
             (_%ctx237792%_ (gx#current-expander-context)))
        (gx#core-bind-runtime!__%
         _%id237786%_
         _%rebind?237788%_
         _%phi237790%_
         _%ctx237792%_))))
  (define gx#core-bind-runtime!__1
    (lambda (_%id237794%_ _%rebind?237795%_)
      (let* ((_%phi237797%_ (gx#current-expander-phi))
             (_%ctx237799%_ (gx#current-expander-context)))
        (gx#core-bind-runtime!__%
         _%id237794%_
         _%rebind?237795%_
         _%phi237797%_
         _%ctx237799%_))))
  (define gx#core-bind-runtime!__2
    (lambda (_%id237801%_ _%rebind?237802%_ _%phi237803%_)
      (let ((_%ctx237805%_ (gx#current-expander-context)))
        (gx#core-bind-runtime!__%
         _%id237801%_
         _%rebind?237802%_
         _%phi237803%_
         _%ctx237805%_))))
  (define gx#core-bind-runtime!
    (lambda (_g241260_
             #!optional
             (_g241261_ '#!missing-argument)
             (_g241262_ '#!missing-argument)
             (_g241263_ '#!missing-argument))
      (cond ((##eq? _g241261_ '#!missing-argument)
             (gx#core-bind-runtime!__0 _g241260_))
            ((##eq? _g241262_ '#!missing-argument)
             (gx#core-bind-runtime!__1 _g241260_ _g241261_))
            ((##eq? _g241263_ '#!missing-argument)
             (gx#core-bind-runtime!__2 _g241260_ _g241261_ _g241262_))
            (else
             (gx#core-bind-runtime!__%
              _g241260_
              _g241261_
              _g241262_
              _g241263_)))))
  (define gx#core-bind-runtime-reference!__%
    (lambda (_%id237719%_
             _%eid237720%_
             _%rebind?237721%_
             _%phi237722%_
             _%ctx237723%_)
      (let* ((_%key237725%_ (##fast-call gx#core-identifier-key _%id237719%_))
             (_%bind237730%_
              (if (##structure-instance-of?
                   _%ctx237723%_
                   'gx#module-context::t)
                  (let ((__obj241231
                         (##structure
                          gx#module-binding::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                    (##fast-call
                     gx#module-binding:::init!
                     __obj241231
                     _%eid237720%_
                     _%key237725%_
                     _%phi237722%_
                     _%ctx237723%_)
                    __obj241231)
                  (if (##structure-instance-of?
                       _%ctx237723%_
                       'gx#top-context::t)
                      (let ((__obj241230
                             (##structure
                              gx#top-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (gx#top-binding:::init!
                         __obj241230
                         _%eid237720%_
                         _%key237725%_
                         _%phi237722%_)
                        __obj241230)
                      (let ((__obj241229
                             (##structure
                              gx#runtime-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (gx#runtime-binding:::init!
                         __obj241229
                         _%eid237720%_
                         _%key237725%_
                         _%phi237722%_)
                        __obj241229)))))
        (##fast-call
         gx#bind-identifier!__%
         _%id237719%_
         _%bind237730%_
         _%rebind?237721%_
         _%phi237722%_
         _%ctx237723%_))))
  (define gx#core-bind-runtime-reference!__0
    (lambda (_%id237736%_ _%eid237737%_)
      (let* ((_%rebind?237739%_ '#f)
             (_%phi237741%_ (gx#current-expander-phi))
             (_%ctx237743%_ (gx#current-expander-context)))
        (gx#core-bind-runtime-reference!__%
         _%id237736%_
         _%eid237737%_
         _%rebind?237739%_
         _%phi237741%_
         _%ctx237743%_))))
  (define gx#core-bind-runtime-reference!__1
    (lambda (_%id237745%_ _%eid237746%_ _%rebind?237747%_)
      (let* ((_%phi237749%_ (gx#current-expander-phi))
             (_%ctx237751%_ (gx#current-expander-context)))
        (gx#core-bind-runtime-reference!__%
         _%id237745%_
         _%eid237746%_
         _%rebind?237747%_
         _%phi237749%_
         _%ctx237751%_))))
  (define gx#core-bind-runtime-reference!__2
    (lambda (_%id237753%_ _%eid237754%_ _%rebind?237755%_ _%phi237756%_)
      (let ((_%ctx237758%_ (gx#current-expander-context)))
        (gx#core-bind-runtime-reference!__%
         _%id237753%_
         _%eid237754%_
         _%rebind?237755%_
         _%phi237756%_
         _%ctx237758%_))))
  (define gx#core-bind-runtime-reference!
    (lambda (_g241264_
             _g241265_
             #!optional
             (_g241266_ '#!missing-argument)
             (_g241267_ '#!missing-argument)
             (_g241268_ '#!missing-argument))
      (cond ((##eq? _g241266_ '#!missing-argument)
             (gx#core-bind-runtime-reference!__0 _g241264_ _g241265_))
            ((##eq? _g241267_ '#!missing-argument)
             (gx#core-bind-runtime-reference!__1
              _g241264_
              _g241265_
              _g241266_))
            ((##eq? _g241268_ '#!missing-argument)
             (gx#core-bind-runtime-reference!__2
              _g241264_
              _g241265_
              _g241266_
              _g241267_))
            (else
             (gx#core-bind-runtime-reference!__%
              _g241264_
              _g241265_
              _g241266_
              _g241267_
              _g241268_)))))
  (define gx#core-bind-extern!__%
    (lambda (_%id237679%_
             _%eid237680%_
             _%rebind?237681%_
             _%phi237682%_
             _%ctx237683%_)
      (##fast-call
       gx#bind-identifier!__%
       _%id237679%_
       (let ((__obj241232
              (##structure gx#extern-binding::t '#f '#f '#f '#f '#f '#f '#f)))
         (gx#extern-binding:::init!
          __obj241232
          _%eid237680%_
          (##fast-call gx#core-identifier-key _%id237679%_)
          _%phi237682%_)
         __obj241232)
       _%rebind?237681%_
       _%phi237682%_
       _%ctx237683%_)))
  (define gx#core-bind-extern!__0
    (lambda (_%id237688%_ _%eid237689%_)
      (let* ((_%rebind?237691%_ '#f)
             (_%phi237693%_ (gx#current-expander-phi))
             (_%ctx237695%_ (gx#current-expander-context)))
        (gx#core-bind-extern!__%
         _%id237688%_
         _%eid237689%_
         _%rebind?237691%_
         _%phi237693%_
         _%ctx237695%_))))
  (define gx#core-bind-extern!__1
    (lambda (_%id237697%_ _%eid237698%_ _%rebind?237699%_)
      (let* ((_%phi237701%_ (gx#current-expander-phi))
             (_%ctx237703%_ (gx#current-expander-context)))
        (gx#core-bind-extern!__%
         _%id237697%_
         _%eid237698%_
         _%rebind?237699%_
         _%phi237701%_
         _%ctx237703%_))))
  (define gx#core-bind-extern!__2
    (lambda (_%id237705%_ _%eid237706%_ _%rebind?237707%_ _%phi237708%_)
      (let ((_%ctx237710%_ (gx#current-expander-context)))
        (gx#core-bind-extern!__%
         _%id237705%_
         _%eid237706%_
         _%rebind?237707%_
         _%phi237708%_
         _%ctx237710%_))))
  (define gx#core-bind-extern!
    (lambda (_g241269_
             _g241270_
             #!optional
             (_g241271_ '#!missing-argument)
             (_g241272_ '#!missing-argument)
             (_g241273_ '#!missing-argument))
      (cond ((##eq? _g241271_ '#!missing-argument)
             (gx#core-bind-extern!__0 _g241269_ _g241270_))
            ((##eq? _g241272_ '#!missing-argument)
             (gx#core-bind-extern!__1 _g241269_ _g241270_ _g241271_))
            ((##eq? _g241273_ '#!missing-argument)
             (gx#core-bind-extern!__2 _g241269_ _g241270_ _g241271_ _g241272_))
            (else
             (gx#core-bind-extern!__%
              _g241269_
              _g241270_
              _g241271_
              _g241272_
              _g241273_)))))
  (define gx#core-bind-syntax!__%
    (lambda (_%id237633%_
             _%e237634%_
             _%rebind?237635%_
             _%phi237636%_
             _%ctx237637%_)
      (##fast-call
       gx#bind-identifier!__%
       _%id237633%_
       (let ((_%key237642%_ (##fast-call gx#core-identifier-key _%id237633%_))
             (_%e237643%_
              (if (or (##structure-instance-of? _%e237634%_ 'gx#expander::t)
                      (##structure-instance-of?
                       _%e237634%_
                       'gx#expander-context::t))
                  _%e237634%_
                  (##structure
                   gx#user-expander::t
                   _%e237634%_
                   _%ctx237637%_
                   _%phi237636%_))))
         (let ((__obj241233
                (##structure gx#syntax-binding::t '#f '#f '#f '#f '#f)))
           (##fast-call
            gx#syntax-binding:::init!
            __obj241233
            (gx#make-binding-id__%
             _%key237642%_
             '#t
             _%phi237636%_
             _%ctx237637%_)
            _%key237642%_
            _%phi237636%_
            _%e237643%_)
           __obj241233))
       _%rebind?237635%_
       _%phi237636%_
       _%ctx237637%_)))
  (define gx#core-bind-syntax!__0
    (lambda (_%id237648%_ _%e237649%_)
      (let* ((_%rebind?237651%_ '#f)
             (_%phi237653%_ (gx#current-expander-phi))
             (_%ctx237655%_ (gx#current-expander-context)))
        (gx#core-bind-syntax!__%
         _%id237648%_
         _%e237649%_
         _%rebind?237651%_
         _%phi237653%_
         _%ctx237655%_))))
  (define gx#core-bind-syntax!__1
    (lambda (_%id237657%_ _%e237658%_ _%rebind?237659%_)
      (let* ((_%phi237661%_ (gx#current-expander-phi))
             (_%ctx237663%_ (gx#current-expander-context)))
        (gx#core-bind-syntax!__%
         _%id237657%_
         _%e237658%_
         _%rebind?237659%_
         _%phi237661%_
         _%ctx237663%_))))
  (define gx#core-bind-syntax!__2
    (lambda (_%id237665%_ _%e237666%_ _%rebind?237667%_ _%phi237668%_)
      (let ((_%ctx237670%_ (gx#current-expander-context)))
        (gx#core-bind-syntax!__%
         _%id237665%_
         _%e237666%_
         _%rebind?237667%_
         _%phi237668%_
         _%ctx237670%_))))
  (define gx#core-bind-syntax!
    (lambda (_g241274_
             _g241275_
             #!optional
             (_g241276_ '#!missing-argument)
             (_g241277_ '#!missing-argument)
             (_g241278_ '#!missing-argument))
      (cond ((##eq? _g241276_ '#!missing-argument)
             (gx#core-bind-syntax!__0 _g241274_ _g241275_))
            ((##eq? _g241277_ '#!missing-argument)
             (gx#core-bind-syntax!__1 _g241274_ _g241275_ _g241276_))
            ((##eq? _g241278_ '#!missing-argument)
             (gx#core-bind-syntax!__2 _g241274_ _g241275_ _g241276_ _g241277_))
            (else
             (gx#core-bind-syntax!__%
              _g241274_
              _g241275_
              _g241276_
              _g241277_
              _g241278_)))))
  (define gx#core-bind-root-syntax!__%
    (lambda (_%id237616%_ _%e237617%_ _%rebind?237618%_)
      (gx#core-bind-syntax!__%
       _%id237616%_
       _%e237617%_
       _%rebind?237618%_
       '0
       (##fast-call gx#core-context-root__0))))
  (define gx#core-bind-root-syntax!__0
    (lambda (_%id237623%_ _%e237624%_)
      (let ((_%rebind?237626%_ '#f))
        (gx#core-bind-root-syntax!__%
         _%id237623%_
         _%e237624%_
         _%rebind?237626%_))))
  (define gx#core-bind-root-syntax!
    (lambda (_g241279_ _g241280_ #!optional (_g241281_ '#!missing-argument))
      (cond ((##eq? _g241281_ '#!missing-argument)
             (gx#core-bind-root-syntax!__0 _g241279_ _g241280_))
            (else
             (gx#core-bind-root-syntax!__% _g241279_ _g241280_ _g241281_)))))
  (define gx#core-bind-alias!__%
    (lambda (_%id237574%_
             _%alias-id237575%_
             _%rebind?237576%_
             _%phi237577%_
             _%ctx237578%_)
      (##fast-call
       gx#bind-identifier!__%
       _%id237574%_
       (let* ((_%key237580%_ (##fast-call gx#core-identifier-key _%id237574%_))
              (__obj241234
               (##structure gx#alias-binding::t '#f '#f '#f '#f '#f)))
         (##fast-call
          gx#alias-binding:::init!
          __obj241234
          (gx#make-binding-id__% _%key237580%_ '#t _%phi237577%_ _%ctx237578%_)
          _%key237580%_
          _%phi237577%_
          _%alias-id237575%_)
         __obj241234)
       _%rebind?237576%_
       _%phi237577%_
       _%ctx237578%_)))
  (define gx#core-bind-alias!__0
    (lambda (_%id237585%_ _%alias-id237586%_)
      (let* ((_%rebind?237588%_ '#f)
             (_%phi237590%_ (gx#current-expander-phi))
             (_%ctx237592%_ (gx#current-expander-context)))
        (gx#core-bind-alias!__%
         _%id237585%_
         _%alias-id237586%_
         _%rebind?237588%_
         _%phi237590%_
         _%ctx237592%_))))
  (define gx#core-bind-alias!__1
    (lambda (_%id237594%_ _%alias-id237595%_ _%rebind?237596%_)
      (let* ((_%phi237598%_ (gx#current-expander-phi))
             (_%ctx237600%_ (gx#current-expander-context)))
        (gx#core-bind-alias!__%
         _%id237594%_
         _%alias-id237595%_
         _%rebind?237596%_
         _%phi237598%_
         _%ctx237600%_))))
  (define gx#core-bind-alias!__2
    (lambda (_%id237602%_ _%alias-id237603%_ _%rebind?237604%_ _%phi237605%_)
      (let ((_%ctx237607%_ (gx#current-expander-context)))
        (gx#core-bind-alias!__%
         _%id237602%_
         _%alias-id237603%_
         _%rebind?237604%_
         _%phi237605%_
         _%ctx237607%_))))
  (define gx#core-bind-alias!
    (lambda (_g241282_
             _g241283_
             #!optional
             (_g241284_ '#!missing-argument)
             (_g241285_ '#!missing-argument)
             (_g241286_ '#!missing-argument))
      (cond ((##eq? _g241284_ '#!missing-argument)
             (gx#core-bind-alias!__0 _g241282_ _g241283_))
            ((##eq? _g241285_ '#!missing-argument)
             (gx#core-bind-alias!__1 _g241282_ _g241283_ _g241284_))
            ((##eq? _g241286_ '#!missing-argument)
             (gx#core-bind-alias!__2 _g241282_ _g241283_ _g241284_ _g241285_))
            (else
             (gx#core-bind-alias!__%
              _g241282_
              _g241283_
              _g241284_
              _g241285_
              _g241286_)))))
  (define gx#make-binding-id__%
    (lambda (_%key237524%_ _%syntax?237525%_ _%phi237526%_ _%ctx237527%_)
      (if (uninterned-symbol? _%key237524%_)
          (##gensym 'L)
          (if (pair? _%key237524%_)
              (gensym (##car _%key237524%_))
              (if (##structure-instance-of? _%ctx237527%_ 'gx#top-context::t)
                  (let ((_%ns237532%_
                         (##fast-call
                          gx#core-context-namespace__%
                          _%ctx237527%_)))
                    (if (and (fxzero? _%phi237526%_) (not _%syntax?237525%_))
                        (if _%ns237532%_
                            (make-symbol__1 _%ns237532%_ '"#" _%key237524%_)
                            _%key237524%_)
                        (if _%syntax?237525%_
                            (make-symbol__1
                             (let ((_%$e237536%_ _%ns237532%_))
                               (if _%$e237536%_ _%$e237536%_ '""))
                             '"[:"
                             (number->string _%phi237526%_)
                             '":]#"
                             _%key237524%_)
                            (make-symbol__1
                             (let ((_%$e237540%_ _%ns237532%_))
                               (if _%$e237540%_ _%$e237540%_ '""))
                             '"["
                             (number->string _%phi237526%_)
                             '"]#"
                             _%key237524%_))))
                  (gensym _%key237524%_))))))
  (define gx#make-binding-id__0
    (lambda (_%key237547%_)
      (let* ((_%syntax?237549%_ '#f)
             (_%phi237551%_ (gx#current-expander-phi))
             (_%ctx237553%_ (gx#current-expander-context)))
        (gx#make-binding-id__%
         _%key237547%_
         _%syntax?237549%_
         _%phi237551%_
         _%ctx237553%_))))
  (define gx#make-binding-id__1
    (lambda (_%key237555%_ _%syntax?237556%_)
      (let* ((_%phi237558%_ (gx#current-expander-phi))
             (_%ctx237560%_ (gx#current-expander-context)))
        (gx#make-binding-id__%
         _%key237555%_
         _%syntax?237556%_
         _%phi237558%_
         _%ctx237560%_))))
  (define gx#make-binding-id__2
    (lambda (_%key237562%_ _%syntax?237563%_ _%phi237564%_)
      (let ((_%ctx237566%_ (gx#current-expander-context)))
        (gx#make-binding-id__%
         _%key237562%_
         _%syntax?237563%_
         _%phi237564%_
         _%ctx237566%_))))
  (define gx#make-binding-id
    (lambda (_g241287_
             #!optional
             (_g241288_ '#!missing-argument)
             (_g241289_ '#!missing-argument)
             (_g241290_ '#!missing-argument))
      (cond ((##eq? _g241288_ '#!missing-argument)
             (gx#make-binding-id__0 _g241287_))
            ((##eq? _g241289_ '#!missing-argument)
             (gx#make-binding-id__1 _g241287_ _g241288_))
            ((##eq? _g241290_ '#!missing-argument)
             (gx#make-binding-id__2 _g241287_ _g241288_ _g241289_))
            (else
             (gx#make-binding-id__%
              _g241287_
              _g241288_
              _g241289_
              _g241290_))))))
