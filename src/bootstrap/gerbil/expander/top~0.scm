(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#core-expand-begin%
    (lambda (_%stx241971%_)
      (letrec ((_%expand-special241973%_
                (lambda (_%hd241975%_ _%K241976%_ _%rest241977%_ _%r241978%_)
                  (_%K241976%_
                   _%rest241977%_
                   (cons (##fast-call gx#core-expand-top _%hd241975%_)
                         _%r241978%_)))))
        (##fast-call
         gx#core-expand-block__0
         _%stx241971%_
         _%expand-special241973%_))))
  (define gx#core-expand-begin-syntax%
    (lambda (_%stx241554%_)
      (letrec* ((_%pending-types241556%_ '())
                (_%expand-special241559%_
                 (lambda (_%hd241701%_ _%K241702%_ _%rest241703%_ _%r241704%_)
                   (let* ((_%K*241708%_
                           (lambda (_%e241706%_)
                             (_%K241702%_
                              _%rest241703%_
                              (cons _%e241706%_ _%r241704%_))))
                          (_%$%e241709241771%_ _%hd241701%_)
                          (_%$%E241757241775%_
                           (lambda ()
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid syntax-case clause"
                              _%$%e241709241771%_)))
                          (_%$%E241753241817%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e241709241771%_)
                                 (let ((_%$%e241758241779%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e241709241771%_)))
                                   (let ((_%$%hd241759241782%_
                                          (##car _%$%e241758241779%_))
                                         (_%$%tl241760241784%_
                                          (##cdr _%$%e241758241779%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd241759241782%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd241759241782%_
                                               '%#bind-runtime-properties!))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl241760241784%_)
                                             (let ((_%$%e241761241787%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl241760241784%_)))
                                               (let ((_%$%hd241762241790%_
                                                      (##car _%$%e241761241787%_))
                                                     (_%$%tl241763241792%_
                                                      (##cdr _%$%e241761241787%_)))
                                                 (if (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd241762241790%_)
                                                     (let ((_%$%e241767241795%_
                                                            (##fast-call
                                                             gx#syntax-e
                                                             _%$%hd241762241790%_)))
                                                       (let ((_%$%hd241768241798%_
                                                              (##car _%$%e241767241795%_))
                                                             (_%$%tl241769241800%_
                                                              (##cdr _%$%e241767241795%_)))
                                                         (let ((_%id241803%_
                                                                _%$%hd241768241798%_))
                                                           (if (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl241769241800%_)
                                                               (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#stx-pair?
                            _%$%tl241763241792%_)
                           (let ((_%$%e241764241805%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl241763241792%_)))
                             (let ((_%$%hd241765241808%_
                                    (##car _%$%e241764241805%_))
                                   (_%$%tl241766241810%_
                                    (##cdr _%$%e241764241805%_)))
                               (let ((_%props241813%_ _%$%hd241765241808%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl241766241810%_)
                                     (let ((_%bind241815%_
                                            (##fast-call
                                             gx#resolve-identifier__0
                                             _%id241803%_)))
                                       (set! _%pending-types241556%_
                                             (gx#core-bind-head-properties!__0
                                              _%bind241815%_
                                              _%props241813%_
                                              _%pending-types241556%_))
                                       (_%K241702%_
                                        _%rest241703%_
                                        _%r241704%_))
                                     (_%$%E241757241775%_)))))
                           (_%$%E241757241775%_))
                       (_%$%E241757241775%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E241757241775%_))))
                                             (_%$%E241757241775%_))
                                         (_%$%E241757241775%_))))
                                 (_%$%E241757241775%_))))
                          (_%$%E241743241829%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e241709241771%_)
                                 (let ((_%$%e241754241821%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e241709241771%_)))
                                   (let ((_%$%hd241755241824%_
                                          (##car _%$%e241754241821%_))
                                         (_%$%tl241756241826%_
                                          (##cdr _%$%e241754241821%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd241755241824%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd241755241824%_
                                               '%#define-runtime))
                                         (_%K*241708%_
                                          (gx#core-expand-define-runtime%
                                           _%hd241701%_))
                                         (_%$%E241753241817%_))))
                                 (_%$%E241753241817%_))))
                          (_%$%E241739241865%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e241709241771%_)
                                 (let ((_%$%e241744241833%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e241709241771%_)))
                                   (let ((_%$%hd241745241836%_
                                          (##car _%$%e241744241833%_))
                                         (_%$%tl241746241838%_
                                          (##cdr _%$%e241744241833%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd241745241836%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd241745241836%_
                                               '%#define-runtime))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl241746241838%_)
                                             (let ((_%$%e241747241841%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl241746241838%_)))
                                               (let ((_%$%hd241748241844%_
                                                      (##car _%$%e241747241841%_))
                                                     (_%$%tl241749241846%_
                                                      (##cdr _%$%e241747241841%_)))
                                                 (let ((_%id241849%_
                                                        _%$%hd241748241844%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl241749241846%_)
                                                       (let ((_%$%e241750241851%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl241749241846%_)))
                                                         (let ((_%$%hd241751241854%_
                                                                (##car _%$%e241750241851%_))
                                                               (_%$%tl241752241856%_
                                                                (##cdr _%$%e241750241851%_)))
                                                           (let* ((_%eid241859%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd241751241854%_)
                          (_%props241861%_ _%$%tl241752241856%_))
                     (if (and (##fast-call gx#identifier? _%id241849%_)
                              (##fast-call gx#identifier? _%eid241859%_)
                              (##fast-call gx#stx-list? _%props241861%_)
                              (not (##fast-call gx#stx-null? _%props241861%_)))
                         (let ((_%head241863%_
                                (gx#core-expand-define-runtime%
                                 (##fast-call
                                  gx#core-cons
                                  '%#define-runtime
                                  (cons _%id241849%_
                                        (cons _%eid241859%_ '()))))))
                           (set! _%pending-types241556%_
                                 (gx#core-bind-head-properties!__%
                                  (##fast-call
                                   gx#resolve-identifier__0
                                   _%id241849%_)
                                  _%props241861%_
                                  _%pending-types241556%_
                                  '#t))
                           (_%K*241708%_ _%head241863%_))
                         (_%$%E241743241829%_)))))
               (_%$%E241743241829%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E241743241829%_))
                                         (_%$%E241743241829%_))))
                                 (_%$%E241743241829%_))))
                          (_%$%E241735241877%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e241709241771%_)
                                 (let ((_%$%e241740241869%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e241709241771%_)))
                                   (let ((_%$%hd241741241872%_
                                          (##car _%$%e241740241869%_))
                                         (_%$%tl241742241874%_
                                          (##cdr _%$%e241740241869%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd241741241872%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd241741241872%_
                                               '%#define-alias))
                                         (_%K*241708%_
                                          (gx#core-expand-define-alias%
                                           _%hd241701%_))
                                         (_%$%E241739241865%_))))
                                 (_%$%E241739241865%_))))
                          (_%$%E241725241889%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e241709241771%_)
                                 (let ((_%$%e241736241881%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e241709241771%_)))
                                   (let ((_%$%hd241737241884%_
                                          (##car _%$%e241736241881%_))
                                         (_%$%tl241738241886%_
                                          (##cdr _%$%e241736241881%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd241737241884%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd241737241884%_
                                               '%#define-syntax))
                                         (_%K*241708%_
                                          (gx#core-expand-define-syntax%
                                           _%hd241701%_))
                                         (_%$%E241735241877%_))))
                                 (_%$%E241735241877%_))))
                          (_%$%E241715241921%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e241709241771%_)
                                 (let ((_%$%e241726241893%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e241709241771%_)))
                                   (let ((_%$%hd241727241896%_
                                          (##car _%$%e241726241893%_))
                                         (_%$%tl241728241898%_
                                          (##cdr _%$%e241726241893%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd241727241896%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd241727241896%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl241728241898%_)
                                             (let ((_%$%e241729241901%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl241728241898%_)))
                                               (let ((_%$%hd241730241904%_
                                                      (##car _%$%e241729241901%_))
                                                     (_%$%tl241731241906%_
                                                      (##cdr _%$%e241729241901%_)))
                                                 (let ((_%hd-bind241909%_
                                                        _%$%hd241730241904%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl241731241906%_)
                                                       (let ((_%$%e241732241911%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl241731241906%_)))
                                                         (let ((_%$%hd241733241914%_
                                                                (##car _%$%e241732241911%_))
                                                               (_%$%tl241734241916%_
                                                                (##cdr _%$%e241732241911%_)))
                                                           (let ((_%expr241919%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd241733241914%_))
                     (if (##fast-call gx#stx-null? _%$%tl241734241916%_)
                         (if (gx#core-bind-values? _%hd-bind241909%_)
                             (begin
                               (gx#core-bind-values!__0 _%hd-bind241909%_)
                               (_%K*241708%_ _%hd241701%_))
                             (_%$%E241725241889%_))
                         (_%$%E241725241889%_)))))
               (_%$%E241725241889%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E241725241889%_))
                                         (_%$%E241725241889%_))))
                                 (_%$%E241725241889%_))))
                          (_%$%E241711241955%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e241709241771%_)
                                 (let ((_%$%e241716241925%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e241709241771%_)))
                                   (let ((_%$%hd241717241928%_
                                          (##car _%$%e241716241925%_))
                                         (_%$%tl241718241930%_
                                          (##cdr _%$%e241716241925%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd241717241928%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd241717241928%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl241718241930%_)
                                             (let ((_%$%e241719241933%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl241718241930%_)))
                                               (let ((_%$%hd241720241936%_
                                                      (##car _%$%e241719241933%_))
                                                     (_%$%tl241721241938%_
                                                      (##cdr _%$%e241719241933%_)))
                                                 (let ((_%hd-bind241941%_
                                                        _%$%hd241720241936%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl241721241938%_)
                                                       (let ((_%$%e241722241943%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl241721241938%_)))
                                                         (let ((_%$%hd241723241946%_
                                                                (##car _%$%e241722241943%_))
                                                               (_%$%tl241724241948%_
                                                                (##cdr _%$%e241722241943%_)))
                                                           (let* ((_%expr241951%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd241723241946%_)
                          (_%props241953%_ _%$%tl241724241948%_))
                     (if (and (gx#core-bind-values? _%hd-bind241941%_)
                              (##fast-call gx#stx-list? _%props241953%_)
                              (not (##fast-call gx#stx-null? _%props241953%_)))
                         (begin
                           (gx#core-bind-values!__0 _%hd-bind241941%_)
                           (_%K241702%_
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#bind-runtime-properties!
                                   (cons _%hd-bind241941%_
                                         (cons _%props241953%_ '())))
                                  _%rest241703%_)
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#define-values
                                   (cons _%hd-bind241941%_
                                         (cons _%expr241951%_ '())))
                                  _%r241704%_)))
                         (_%$%E241715241921%_)))))
               (_%$%E241715241921%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E241715241921%_))
                                         (_%$%E241715241921%_))))
                                 (_%$%E241715241921%_))))
                          (_%$%E241710241967%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e241709241771%_)
                                 (let ((_%$%e241712241959%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e241709241771%_)))
                                   (let ((_%$%hd241713241962%_
                                          (##car _%$%e241712241959%_))
                                         (_%$%tl241714241964%_
                                          (##cdr _%$%e241712241959%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd241713241962%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd241713241962%_
                                               '%#begin-syntax))
                                         (_%K*241708%_
                                          (gx#core-expand-begin-syntax%
                                           _%hd241701%_))
                                         (_%$%E241711241955%_))))
                                 (_%$%E241711241955%_)))))
                     (_%$%E241710241967%_))))
                (_%eval-body241560%_
                 (lambda (_%rbody241570%_)
                   (let _%lp241572%_ ((_%rest241574%_ _%rbody241570%_)
                                      (_%body241575%_ '())
                                      (_%ebody241576%_ '()))
                     (let* ((_%$%rest241577241585%_ _%rest241574%_)
                            (_%$%else241579241593%_
                             (lambda ()
                               (values _%body241575%_
                                       (##fast-call
                                        gx#eval-syntax*
                                        (##fast-call
                                         gx#core-quote-syntax__1
                                         (##fast-call
                                          gx#core-cons
                                          '%#begin
                                          _%ebody241576%_)
                                         (##fast-call
                                          gx#stx-source
                                          _%stx241554%_))))))
                            (_%$%K241581241689%_
                             (lambda (_%rest241596%_ _%hd241597%_)
                               (let* ((_%$%e241598241619%_ _%hd241597%_)
                                      (_%$%E241614241625%_
                                       (lambda ()
                                         (let ((_%expr241623%_
                                                (##fast-call
                                                 gx#core-expand-expression
                                                 _%hd241597%_)))
                                           (_%lp241572%_
                                            _%rest241596%_
                                            (cons _%expr241623%_
                                                  _%body241575%_)
                                            (cons _%expr241623%_
                                                  _%ebody241576%_)))))
                                      (_%$%E241610241639%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e241598241619%_)
                                             (let ((_%$%e241615241629%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e241598241619%_)))
                                               (let ((_%$%hd241616241632%_
                                                      (##car _%$%e241615241629%_))
                                                     (_%$%tl241617241634%_
                                                      (##cdr _%$%e241615241629%_)))
                                                 (let ((_%form241637%_
                                                        _%$%hd241616241632%_))
                                                   (if (##fast-call
                                                        gx#core-bound-identifier?__%
                                                        _%form241637%_
                                                        gx#special-form-binding?)
                                                       (_%lp241572%_
                                                        _%rest241596%_
                                                        (cons _%hd241597%_
                                                              _%body241575%_)
                                                        (cons _%hd241597%_
                                                              _%ebody241576%_))
                                                       (_%$%E241614241625%_)))))
                                             (_%$%E241614241625%_))))
                                      (_%$%E241600241651%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e241598241619%_)
                                             (let ((_%$%e241611241643%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e241598241619%_)))
                                               (let ((_%$%hd241612241646%_
                                                      (##car _%$%e241611241643%_))
                                                     (_%$%tl241613241648%_
                                                      (##cdr _%$%e241611241643%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd241612241646%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd241612241646%_
                                                           '%#begin-syntax))
                                                     (_%lp241572%_
                                                      _%rest241596%_
                                                      (cons _%hd241597%_
                                                            _%body241575%_)
                                                      _%ebody241576%_)
                                                     (_%$%E241610241639%_))))
                                             (_%$%E241610241639%_))))
                                      (_%$%E241599241685%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e241598241619%_)
                                             (let ((_%$%e241601241655%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e241598241619%_)))
                                               (let ((_%$%hd241602241658%_
                                                      (##car _%$%e241601241655%_))
                                                     (_%$%tl241603241660%_
                                                      (##cdr _%$%e241601241655%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd241602241658%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd241602241658%_
                                                           '%#define-values))
                                                     (if (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl241603241660%_)
                                                         (let ((_%$%e241604241663%_
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#syntax-e
                         _%$%tl241603241660%_)))
                   (let ((_%$%hd241605241666%_ (##car _%$%e241604241663%_))
                         (_%$%tl241606241668%_ (##cdr _%$%e241604241663%_)))
                     (let ((_%hd-bind241671%_ _%$%hd241605241666%_))
                       (if (##fast-call gx#stx-pair? _%$%tl241606241668%_)
                           (let ((_%$%e241607241673%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl241606241668%_)))
                             (let ((_%$%hd241608241676%_
                                    (##car _%$%e241607241673%_))
                                   (_%$%tl241609241678%_
                                    (##cdr _%$%e241607241673%_)))
                               (let ((_%expr241681%_ _%$%hd241608241676%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl241609241678%_)
                                     (let ((_%ehd241683%_
                                            (##fast-call
                                             gx#core-quote-syntax__1
                                             (cons (##fast-call
                                                    gx#core-quote-syntax__0
                                                    '%#define-values)
                                                   (cons (gx#core-quote-bind-values
                                                          _%hd-bind241671%_)
                                                         (cons (##fast-call
                                                                gx#core-expand-expression
                                                                _%expr241681%_)
                                                               '())))
                                             (##fast-call
                                              gx#stx-source
                                              _%hd241597%_))))
                                       (_%lp241572%_
                                        _%rest241596%_
                                        (cons _%ehd241683%_ _%body241575%_)
                                        (cons _%ehd241683%_ _%ebody241576%_)))
                                     (_%$%E241600241651%_)))))
                           (_%$%E241600241651%_)))))
                 (_%$%E241600241651%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E241600241651%_))))
                                             (_%$%E241600241651%_)))))
                                 (_%$%E241599241685%_)))))
                       (if (pair? _%$%rest241577241585%_)
                           (let ((_%$%hd241582241692%_
                                  (##car _%$%rest241577241585%_))
                                 (_%$%tl241583241694%_
                                  (##cdr _%$%rest241577241585%_)))
                             (let* ((_%hd241697%_ _%$%hd241582241692%_)
                                    (_%rest241699%_ _%$%tl241583241694%_))
                               (_%$%K241581241689%_
                                _%rest241699%_
                                _%hd241697%_)))
                           (_%$%else241579241593%_)))))))
        (##fast-call
         call-with-parameters__1
         (lambda ()
           (let ((_%rbody241565%_
                  (##fast-call
                   gx#core-expand-block__%
                   _%stx241554%_
                   _%expand-special241559%_
                   '#f
                   (lambda (_%expr241563%_)
                     (if (null? _%pending-types241556%_)
                         (##fast-call gx#core-expand-expression _%expr241563%_)
                         _%expr241563%_)))))
             (gx#core-bind-pending-types! _%pending-types241556%_)
             (let ((_g242004_ (_%eval-body241560%_ _%rbody241565%_)))
               (begin
                 #!void
                 (let ((_%expanded-body241567%_ (##values-ref _g242004_ 0))
                       (_%value241568%_ (##values-ref _g242004_ 1)))
                   (##fast-call
                    gx#core-quote-syntax__1
                    (if (##structure-instance-of?
                         (gx#current-expander-context)
                         'gx#module-context::t)
                        (##fast-call
                         gx#core-cons
                         '%#begin-syntax
                         _%expanded-body241567%_)
                        (cons (##fast-call gx#core-quote-syntax__0 '%#quote)
                              (cons _%value241568%_ '())))
                    (##fast-call gx#stx-source _%stx241554%_)))))))
         gx#current-expander-phi
         (fx+ (gx#current-expander-phi) '1)))))
  (define gx#core-expand-begin-foreign%
    (lambda (_%stx241524%_)
      (let* ((_%$%e241525241532%_ _%stx241524%_)
             (_%$%E241527241536%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e241525241532%_)))
             (_%$%E241526241550%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e241525241532%_)
                    (let ((_%$%e241528241540%_
                           (##fast-call gx#syntax-e _%$%e241525241532%_)))
                      (let ((_%$%hd241529241543%_ (##car _%$%e241528241540%_))
                            (_%$%tl241530241545%_ (##cdr _%$%e241528241540%_)))
                        (let ((_%body241548%_ _%$%tl241530241545%_))
                          (if (##fast-call gx#stx-list? _%body241548%_)
                              (##fast-call
                               gx#core-quote-syntax__1
                               (##fast-call
                                gx#core-cons
                                '%#begin-foreign
                                _%body241548%_)
                               (##fast-call gx#stx-source _%stx241524%_))
                              (_%$%E241527241536%_)))))
                    (_%$%E241527241536%_)))))
        (_%$%E241526241550%_))))
  (define gx#core-expand-begin-module%
    (lambda (_%stx241522%_)
      (gx#raise-syntax-error '#f '"Illegal expansion" _%stx241522%_)))
  (define gx#core-expand-begin-annotation%
    (lambda (_%stx241468%_)
      (let* ((_%$%e241469241482%_ _%stx241468%_)
             (_%$%E241471241486%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e241469241482%_)))
             (_%$%E241470241518%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e241469241482%_)
                    (let ((_%$%e241472241490%_
                           (##fast-call gx#syntax-e _%$%e241469241482%_)))
                      (let ((_%$%hd241473241493%_ (##car _%$%e241472241490%_))
                            (_%$%tl241474241495%_ (##cdr _%$%e241472241490%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl241474241495%_)
                            (let ((_%$%e241475241498%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl241474241495%_)))
                              (let ((_%$%hd241476241501%_
                                     (##car _%$%e241475241498%_))
                                    (_%$%tl241477241503%_
                                     (##cdr _%$%e241475241498%_)))
                                (let ((_%ann241506%_ _%$%hd241476241501%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl241477241503%_)
                                      (let ((_%$%e241478241508%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl241477241503%_)))
                                        (let ((_%$%hd241479241511%_
                                               (##car _%$%e241478241508%_))
                                              (_%$%tl241480241513%_
                                               (##cdr _%$%e241478241508%_)))
                                          (let ((_%expr241516%_
                                                 _%$%hd241479241511%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl241480241513%_)
                                                (##fast-call
                                                 gx#core-quote-syntax__1
                                                 (cons (##fast-call
                                                        gx#core-quote-syntax__0
                                                        '%#begin-annotation)
                                                       (cons _%ann241506%_
                                                             (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#core-expand-expression
                            _%expr241516%_)
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (##fast-call
                                                  gx#stx-source
                                                  _%stx241468%_))
                                                (_%$%E241471241486%_)))))
                                      (_%$%E241471241486%_)))))
                            (_%$%E241471241486%_))))
                    (_%$%E241471241486%_)))))
        (_%$%E241470241518%_))))
  (define gx#core-expand-local-block
    (lambda (_%stx241093%_ _%body241094%_)
      (letrec ((_%expand-special241096%_
                (lambda (_%hd241463%_ _%K241464%_ _%rest241465%_ _%r241466%_)
                  (_%K241464%_
                   '()
                   (cons (_%expand-internal241097%_
                          _%hd241463%_
                          _%rest241465%_)
                         _%r241466%_))))
               (_%expand-internal241097%_
                (lambda (_%hd241459%_ _%rest241460%_)
                  (##fast-call
                   call-with-parameters__1
                   (lambda ()
                     (_%wrap-internal241099%_
                      (##fast-call
                       gx#core-expand-block__1
                       (##fast-call
                        gx#stx-wrap-source
                        (cons '%#begin (cons _%hd241459%_ _%rest241460%_))
                        (##fast-call gx#stx-source _%stx241093%_))
                       _%expand-internal-special241098%_
                       '#f)))
                   gx#current-expander-context
                   (let ((__obj241988
                          (##structure
                           gx#local-context::t
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f)))
                     (##fast-call gx#local-context:::init!__0 __obj241988)
                     __obj241988))))
               (_%expand-internal-special241098%_
                (lambda (_%hd241255%_ _%K241256%_ _%rest241257%_ _%r241258%_)
                  (let* ((_%$%e241259241307%_ _%hd241255%_)
                         (_%$%E241302241311%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e241259241307%_)))
                         (_%$%E241289241323%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e241259241307%_)
                                (let ((_%$%e241303241315%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e241259241307%_)))
                                  (let ((_%$%hd241304241318%_
                                         (##car _%$%e241303241315%_))
                                        (_%$%tl241305241320%_
                                         (##cdr _%$%e241303241315%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd241304241318%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd241304241318%_
                                              '%#declare))
                                        (_%K241256%_
                                         _%rest241257%_
                                         (cons (gx#core-expand-declare%
                                                _%hd241255%_)
                                               _%r241258%_))
                                        (_%$%E241302241311%_))))
                                (_%$%E241302241311%_))))
                         (_%$%E241285241365%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e241259241307%_)
                                (let ((_%$%e241290241327%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e241259241307%_)))
                                  (let ((_%$%hd241291241330%_
                                         (##car _%$%e241290241327%_))
                                        (_%$%tl241292241332%_
                                         (##cdr _%$%e241290241327%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd241291241330%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd241291241330%_
                                              '%#bind-runtime-properties!))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl241292241332%_)
                                            (let ((_%$%e241293241335%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl241292241332%_)))
                                              (let ((_%$%hd241294241338%_
                                                     (##car _%$%e241293241335%_))
                                                    (_%$%tl241295241340%_
                                                     (##cdr _%$%e241293241335%_)))
                                                (if (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd241294241338%_)
                                                    (let ((_%$%e241299241343%_
                                                           (##fast-call
                                                            gx#syntax-e
                                                            _%$%hd241294241338%_)))
                                                      (let ((_%$%hd241300241346%_
                                                             (##car _%$%e241299241343%_))
                                                            (_%$%tl241301241348%_
                                                             (##cdr _%$%e241299241343%_)))
                                                        (let ((_%id241351%_
                                                               _%$%hd241300241346%_))
                                                          (if (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl241301241348%_)
                                                              (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#stx-pair?
                           _%$%tl241295241340%_)
                          (let ((_%$%e241296241353%_
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%tl241295241340%_)))
                            (let ((_%$%hd241297241356%_
                                   (##car _%$%e241296241353%_))
                                  (_%$%tl241298241358%_
                                   (##cdr _%$%e241296241353%_)))
                              (let ((_%props241361%_ _%$%hd241297241356%_))
                                (if (##fast-call
                                     gx#stx-null?
                                     _%$%tl241298241358%_)
                                    (let ((_%bind241363%_
                                           (##fast-call
                                            gx#resolve-identifier__0
                                            _%id241351%_)))
                                      (gx#core-bind-runtime-properties!__0
                                       _%bind241363%_
                                       _%props241361%_)
                                      (_%K241256%_ _%rest241257%_ _%r241258%_))
                                    (_%$%E241289241323%_)))))
                          (_%$%E241289241323%_))
                      (_%$%E241289241323%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E241289241323%_))))
                                            (_%$%E241289241323%_))
                                        (_%$%E241289241323%_))))
                                (_%$%E241289241323%_))))
                         (_%$%E241281241377%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e241259241307%_)
                                (let ((_%$%e241286241369%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e241259241307%_)))
                                  (let ((_%$%hd241287241372%_
                                         (##car _%$%e241286241369%_))
                                        (_%$%tl241288241374%_
                                         (##cdr _%$%e241286241369%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd241287241372%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd241287241372%_
                                              '%#define-alias))
                                        (begin
                                          (gx#core-expand-define-alias%
                                           _%hd241255%_)
                                          (_%K241256%_
                                           _%rest241257%_
                                           _%r241258%_))
                                        (_%$%E241285241365%_))))
                                (_%$%E241285241365%_))))
                         (_%$%E241271241389%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e241259241307%_)
                                (let ((_%$%e241282241381%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e241259241307%_)))
                                  (let ((_%$%hd241283241384%_
                                         (##car _%$%e241282241381%_))
                                        (_%$%tl241284241386%_
                                         (##cdr _%$%e241282241381%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd241283241384%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd241283241384%_
                                              '%#define-syntax))
                                        (begin
                                          (gx#core-expand-define-syntax%
                                           _%hd241255%_)
                                          (_%K241256%_
                                           _%rest241257%_
                                           _%r241258%_))
                                        (_%$%E241281241377%_))))
                                (_%$%E241281241377%_))))
                         (_%$%E241261241421%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e241259241307%_)
                                (let ((_%$%e241272241393%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e241259241307%_)))
                                  (let ((_%$%hd241273241396%_
                                         (##car _%$%e241272241393%_))
                                        (_%$%tl241274241398%_
                                         (##cdr _%$%e241272241393%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd241273241396%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd241273241396%_
                                              '%#define-values))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl241274241398%_)
                                            (let ((_%$%e241275241401%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl241274241398%_)))
                                              (let ((_%$%hd241276241404%_
                                                     (##car _%$%e241275241401%_))
                                                    (_%$%tl241277241406%_
                                                     (##cdr _%$%e241275241401%_)))
                                                (let ((_%hd-bind241409%_
                                                       _%$%hd241276241404%_))
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl241277241406%_)
                                                      (let ((_%$%e241278241411%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%tl241277241406%_)))
                                                        (let ((_%$%hd241279241414%_
                                                               (##car _%$%e241278241411%_))
                                                              (_%$%tl241280241416%_
                                                               (##cdr _%$%e241278241411%_)))
                                                          (let ((_%expr241419%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd241279241414%_))
                    (if (##fast-call gx#stx-null? _%$%tl241280241416%_)
                        (if (gx#core-bind-values? _%hd-bind241409%_)
                            (begin
                              (gx#core-bind-values!__0 _%hd-bind241409%_)
                              (_%K241256%_
                               _%rest241257%_
                               (cons _%hd241255%_ _%r241258%_)))
                            (_%$%E241271241389%_))
                        (_%$%E241271241389%_)))))
              (_%$%E241271241389%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E241271241389%_))
                                        (_%$%E241271241389%_))))
                                (_%$%E241271241389%_))))
                         (_%$%E241260241455%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e241259241307%_)
                                (let ((_%$%e241262241425%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e241259241307%_)))
                                  (let ((_%$%hd241263241428%_
                                         (##car _%$%e241262241425%_))
                                        (_%$%tl241264241430%_
                                         (##cdr _%$%e241262241425%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd241263241428%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd241263241428%_
                                              '%#define-values))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl241264241430%_)
                                            (let ((_%$%e241265241433%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl241264241430%_)))
                                              (let ((_%$%hd241266241436%_
                                                     (##car _%$%e241265241433%_))
                                                    (_%$%tl241267241438%_
                                                     (##cdr _%$%e241265241433%_)))
                                                (let ((_%hd-bind241441%_
                                                       _%$%hd241266241436%_))
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl241267241438%_)
                                                      (let ((_%$%e241268241443%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%tl241267241438%_)))
                                                        (let ((_%$%hd241269241446%_
                                                               (##car _%$%e241268241443%_))
                                                              (_%$%tl241270241448%_
                                                               (##cdr _%$%e241268241443%_)))
                                                          (let* ((_%expr241451%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd241269241446%_)
                         (_%props241453%_ _%$%tl241270241448%_))
                    (if (and (gx#core-bind-values? _%hd-bind241441%_)
                             (##fast-call gx#stx-list? _%props241453%_)
                             (not (##fast-call gx#stx-null? _%props241453%_)))
                        (begin
                          (gx#core-bind-values!__0 _%hd-bind241441%_)
                          (_%K241256%_
                           (cons (##fast-call
                                  gx#core-cons
                                  '%#bind-runtime-properties!
                                  (cons _%hd-bind241441%_
                                        (cons _%props241453%_ '())))
                                 _%rest241257%_)
                           (cons (##fast-call
                                  gx#core-cons
                                  '%#define-values
                                  (cons _%hd-bind241441%_
                                        (cons _%expr241451%_ '())))
                                 _%r241258%_)))
                        (_%$%E241261241421%_)))))
              (_%$%E241261241421%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E241261241421%_))
                                        (_%$%E241261241421%_))))
                                (_%$%E241261241421%_)))))
                    (_%$%E241260241455%_))))
               (_%wrap-internal241099%_
                (lambda (_%rbody241101%_)
                  (let _%lp241103%_ ((_%rest241105%_ _%rbody241101%_)
                                     (_%decls241106%_ '())
                                     (_%bind241107%_ '())
                                     (_%body241108%_ '()))
                    (let* ((_%$%e241109241116%_ _%rest241105%_)
                           (_%$%E241111241165%_
                            (lambda ()
                              (let* ((_%body241160%_
                                      (let* ((_%$%body241119241129%_
                                              _%body241108%_)
                                             (_%$%else241122241137%_
                                              (lambda ()
                                                (##fast-call
                                                 gx#core-quote-syntax__1
                                                 (##fast-call
                                                  gx#core-cons
                                                  '%#begin
                                                  _%body241108%_)
                                                 (##fast-call
                                                  gx#stx-source
                                                  _%stx241093%_)))))
                                        (let ((_%$%K241127241157%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; empty body"
                                                  _%stx241093%_)))
                                              (_%$%K241124241143%_
                                               (lambda (_%expr241141%_)
                                                 _%expr241141%_)))
                                          (let ((_%$%try-match241121241153%_
                                                 (lambda ()
                                                   (if (pair? _%$%body241119241129%_)
                                                       (let ((_%$%tl241126241148%_
                                                              (##cdr _%$%body241119241129%_))
                                                             (_%$%hd241125241146%_
                                                              (##car _%$%body241119241129%_)))
                                                         (if (null? _%$%tl241126241148%_)
                                                             (let ((_%expr241151%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd241125241146%_))
                       (_%$%K241124241143%_ _%expr241151%_))
                     (_%$%else241122241137%_)))
               (_%$%else241122241137%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (null? _%$%body241119241129%_)
                                                (_%$%K241127241157%_)
                                                (_%$%try-match241121241153%_))))))
                                     (_%body241162%_
                                      (if (null? _%bind241107%_)
                                          _%body241160%_
                                          (##fast-call
                                           gx#core-quote-syntax__1
                                           (cons (##fast-call
                                                  gx#core-quote-syntax__0
                                                  '%#letrec*-values)
                                                 (cons _%bind241107%_
                                                       (cons _%body241160%_
                                                             '())))
                                           (##fast-call
                                            gx#stx-source
                                            _%stx241093%_)))))
                                (if (null? _%decls241106%_)
                                    _%body241162%_
                                    (##fast-call
                                     gx#core-quote-syntax__1
                                     (cons (##fast-call
                                            gx#core-quote-syntax__0
                                            '%#begin-annotation)
                                           (cons _%decls241106%_
                                                 (cons _%body241162%_ '())))
                                     (##fast-call
                                      gx#stx-source
                                      _%stx241093%_))))))
                           (_%$%E241110241251%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%e241109241116%_)
                                  (let ((_%$%e241112241169%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%e241109241116%_)))
                                    (let ((_%$%hd241113241172%_
                                           (##car _%$%e241112241169%_))
                                          (_%$%tl241114241174%_
                                           (##cdr _%$%e241112241169%_)))
                                      (let* ((_%hd241177%_
                                              _%$%hd241113241172%_)
                                             (_%rest241179%_
                                              _%$%tl241114241174%_)
                                             (_%$%e241180241197%_ _%hd241177%_)
                                             (_%$%E241192241201%_
                                              (lambda ()
                                                (if (null? _%bind241107%_)
                                                    (_%lp241103%_
                                                     _%rest241179%_
                                                     _%decls241106%_
                                                     _%bind241107%_
                                                     (cons _%hd241177%_
                                                           _%body241108%_))
                                                    (_%lp241103%_
                                                     _%rest241179%_
                                                     _%decls241106%_
                                                     (cons (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%hd241177%_ '()))
                   _%bind241107%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%body241108%_))))
                                             (_%$%E241182241215%_
                                              (lambda ()
                                                (if (##fast-call
                                                     gx#stx-pair?
                                                     _%$%e241180241197%_)
                                                    (let ((_%$%e241193241205%_
                                                           (##fast-call
                                                            gx#syntax-e
                                                            _%$%e241180241197%_)))
                                                      (let ((_%$%hd241194241208%_
                                                             (##car _%$%e241193241205%_))
                                                            (_%$%tl241195241210%_
                                                             (##cdr _%$%e241193241205%_)))
                                                        (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#identifier?
                          _%$%hd241194241208%_)
                         (##fast-call
                          gx#core-identifier=?
                          _%$%hd241194241208%_
                          '%#declare))
                    (let ((_%xdecls241213%_ _%$%tl241195241210%_))
                      (_%lp241103%_
                       _%rest241179%_
                       (##fast-call
                        gx#stx-foldr
                        cons
                        _%decls241106%_
                        _%xdecls241213%_)
                       _%bind241107%_
                       _%body241108%_))
                    (_%$%E241192241201%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E241192241201%_))))
                                             (_%$%E241181241247%_
                                              (lambda ()
                                                (if (##fast-call
                                                     gx#stx-pair?
                                                     _%$%e241180241197%_)
                                                    (let ((_%$%e241183241219%_
                                                           (##fast-call
                                                            gx#syntax-e
                                                            _%$%e241180241197%_)))
                                                      (let ((_%$%hd241184241222%_
                                                             (##car _%$%e241183241219%_))
                                                            (_%$%tl241185241224%_
                                                             (##cdr _%$%e241183241219%_)))
                                                        (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#identifier?
                          _%$%hd241184241222%_)
                         (##fast-call
                          gx#core-identifier=?
                          _%$%hd241184241222%_
                          '%#define-values))
                    (if (##fast-call gx#stx-pair? _%$%tl241185241224%_)
                        (let ((_%$%e241186241227%_
                               (##fast-call gx#syntax-e _%$%tl241185241224%_)))
                          (let ((_%$%hd241187241230%_
                                 (##car _%$%e241186241227%_))
                                (_%$%tl241188241232%_
                                 (##cdr _%$%e241186241227%_)))
                            (let ((_%hd-bind241235%_ _%$%hd241187241230%_))
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl241188241232%_)
                                  (let ((_%$%e241189241237%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl241188241232%_)))
                                    (let ((_%$%hd241190241240%_
                                           (##car _%$%e241189241237%_))
                                          (_%$%tl241191241242%_
                                           (##cdr _%$%e241189241237%_)))
                                      (let ((_%expr241245%_
                                             _%$%hd241190241240%_))
                                        (if (##fast-call
                                             gx#stx-null?
                                             _%$%tl241191241242%_)
                                            (_%lp241103%_
                                             _%rest241179%_
                                             _%decls241106%_
                                             (cons (cons (gx#core-quote-bind-values
                                                          _%hd-bind241235%_)
                                                         (cons (##fast-call
                                                                gx#core-expand-expression
                                                                _%expr241245%_)
                                                               '()))
                                                   _%bind241107%_)
                                             _%body241108%_)
                                            (_%$%E241182241215%_)))))
                                  (_%$%E241182241215%_)))))
                        (_%$%E241182241215%_))
                    (_%$%E241182241215%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E241182241215%_)))))
                                        (_%$%E241181241247%_))))
                                  (_%$%E241111241165%_)))))
                      (_%$%E241110241251%_))))))
        (##fast-call
         gx#core-expand-block*
         (##fast-call
          gx#stx-wrap-source
          (cons '%#begin _%body241094%_)
          (##fast-call gx#stx-source _%stx241093%_))
         _%expand-special241096%_))))
  (define gx#core-expand-declare%
    (lambda (_%stx241031%_)
      (let* ((_%$%e241032241039%_ _%stx241031%_)
             (_%$%E241034241043%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e241032241039%_)))
             (_%$%E241033241089%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e241032241039%_)
                    (let ((_%$%e241035241047%_
                           (##fast-call gx#syntax-e _%$%e241032241039%_)))
                      (let ((_%$%hd241036241050%_ (##car _%$%e241035241047%_))
                            (_%$%tl241037241052%_ (##cdr _%$%e241035241047%_)))
                        (let ((_%body241055%_ _%$%tl241037241052%_))
                          (if (##fast-call gx#stx-list? _%body241055%_)
                              (##fast-call
                               gx#core-quote-syntax__1
                               (##fast-call
                                gx#core-cons
                                '%#declare
                                (##fast-call
                                 gx#stx-map1
                                 (lambda (_%decl241057%_)
                                   (let* ((_%$%e241058241065%_ _%decl241057%_)
                                          (_%$%E241060241069%_
                                           (lambda ()
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid syntax-case clause"
                                              _%$%e241058241065%_)))
                                          (_%$%E241059241085%_
                                           (lambda ()
                                             (if (##fast-call
                                                  gx#stx-pair?
                                                  _%$%e241058241065%_)
                                                 (let ((_%$%e241061241073%_
                                                        (##fast-call
                                                         gx#syntax-e
                                                         _%$%e241058241065%_)))
                                                   (let ((_%$%hd241062241076%_
                                                          (##car _%$%e241061241073%_))
                                                         (_%$%tl241063241078%_
                                                          (##cdr _%$%e241061241073%_)))
                                                     (let* ((_%head241081%_
                                                             _%$%hd241062241076%_)
                                                            (_%args241083%_
                                                             _%$%tl241063241078%_))
                                                       (if (##fast-call
                                                            gx#stx-list?
                                                            _%args241083%_)
                                                           (##fast-call
                                                            gx#stx-map1
                                                            gx#core-quote-syntax
                                                            _%decl241057%_)
                                                           (_%$%E241060241069%_)))))
                                                 (_%$%E241060241069%_)))))
                                     (_%$%E241059241085%_)))
                                 _%body241055%_))
                               (##fast-call gx#stx-source _%stx241031%_))
                              (_%$%E241034241043%_)))))
                    (_%$%E241034241043%_)))))
        (_%$%E241033241089%_))))
  (define gx#core-expand-extern%
    (lambda (_%stx240935%_)
      (let* ((_%$%e240936240943%_ _%stx240935%_)
             (_%$%E240938240947%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240936240943%_)))
             (_%$%E240937241027%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240936240943%_)
                    (let ((_%$%e240939240951%_
                           (##fast-call gx#syntax-e _%$%e240936240943%_)))
                      (let ((_%$%hd240940240954%_ (##car _%$%e240939240951%_))
                            (_%$%tl240941240956%_ (##cdr _%$%e240939240951%_)))
                        (let ((_%body240959%_ _%$%tl240941240956%_))
                          (let _%lp240961%_ ((_%rest240963%_ _%body240959%_)
                                             (_%r240964%_ '()))
                            (let* ((_%$%e240965240979%_ _%rest240963%_)
                                   (_%$%E240977240983%_
                                    (lambda ()
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; %#extern expects list of (internal external) identifier lists"
                                       _%stx240935%_)))
                                   (_%$%E240967240987%_
                                    (lambda ()
                                      (if (##fast-call
                                           gx#stx-null?
                                           _%$%e240965240979%_)
                                          (##fast-call
                                           gx#core-quote-syntax__1
                                           (##fast-call
                                            gx#core-cons
                                            '%#extern
                                            (reverse _%r240964%_))
                                           (##fast-call
                                            gx#stx-source
                                            _%stx240935%_))
                                          (_%$%E240977240983%_))))
                                   (_%$%E240966241023%_
                                    (lambda ()
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%e240965240979%_)
                                          (let ((_%$%e240968240991%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%e240965240979%_)))
                                            (let ((_%$%hd240969240994%_
                                                   (##car _%$%e240968240991%_))
                                                  (_%$%tl240970240996%_
                                                   (##cdr _%$%e240968240991%_)))
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd240969240994%_)
                                                  (let ((_%$%e240971240999%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%hd240969240994%_)))
                                                    (let ((_%$%hd240972241002%_
                                                           (##car _%$%e240971240999%_))
                                                          (_%$%tl240973241004%_
                                                           (##cdr _%$%e240971240999%_)))
                                                      (let ((_%id241007%_
                                                             _%$%hd240972241002%_))
                                                        (if (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl240973241004%_)
                                                            (let ((_%$%e240974241009%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#syntax-e _%$%tl240973241004%_)))
                      (let ((_%$%hd240975241012%_ (##car _%$%e240974241009%_))
                            (_%$%tl240976241014%_ (##cdr _%$%e240974241009%_)))
                        (let ((_%eid241017%_ _%$%hd240975241012%_))
                          (if (##fast-call gx#stx-null? _%$%tl240976241014%_)
                              (let ((_%rest241019%_ _%$%tl240970240996%_))
                                (if (and (##fast-call
                                          gx#identifier?
                                          _%id241007%_)
                                         (##fast-call
                                          gx#identifier?
                                          _%eid241017%_))
                                    (let ((_%eid241021%_
                                           (##fast-call
                                            gx#stx-e
                                            _%eid241017%_)))
                                      (gx#core-bind-extern!__0
                                       _%id241007%_
                                       _%eid241021%_)
                                      (_%lp240961%_
                                       _%rest241019%_
                                       (cons (cons (##fast-call
                                                    gx#core-quote-syntax__0
                                                    _%id241007%_)
                                                   (cons _%eid241021%_ '()))
                                             _%r240964%_)))
                                    (_%$%E240967240987%_)))
                              (_%$%E240967240987%_)))))
                    (_%$%E240967240987%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E240967240987%_))))
                                          (_%$%E240967240987%_)))))
                              (_%$%E240966241023%_))))))
                    (_%$%E240938240947%_)))))
        (_%$%E240937241027%_))))
  (define gx#core-expand-define-values%
    (lambda (_%stx240837%_)
      (let* ((_%$%e240838240861%_ _%stx240837%_)
             (_%$%E240850240865%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240838240861%_)))
             (_%$%E240840240897%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240838240861%_)
                    (let ((_%$%e240851240869%_
                           (##fast-call gx#syntax-e _%$%e240838240861%_)))
                      (let ((_%$%hd240852240872%_ (##car _%$%e240851240869%_))
                            (_%$%tl240853240874%_ (##cdr _%$%e240851240869%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240853240874%_)
                            (let ((_%$%e240854240877%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240853240874%_)))
                              (let ((_%$%hd240855240880%_
                                     (##car _%$%e240854240877%_))
                                    (_%$%tl240856240882%_
                                     (##cdr _%$%e240854240877%_)))
                                (let ((_%hd240885%_ _%$%hd240855240880%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl240856240882%_)
                                      (let ((_%$%e240857240887%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl240856240882%_)))
                                        (let ((_%$%hd240858240890%_
                                               (##car _%$%e240857240887%_))
                                              (_%$%tl240859240892%_
                                               (##cdr _%$%e240857240887%_)))
                                          (let ((_%expr240895%_
                                                 _%$%hd240858240890%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl240859240892%_)
                                                (if (gx#core-bind-values?
                                                     _%hd240885%_)
                                                    (begin
                                                      (gx#core-bind-values!__0
                                                       _%hd240885%_)
                                                      (##fast-call
                                                       gx#core-quote-syntax__1
                                                       (cons (##fast-call
                                                              gx#core-quote-syntax__0
                                                              '%#define-values)
                                                             (cons (gx#core-quote-bind-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%hd240885%_)
                           (cons (##fast-call
                                  gx#core-expand-expression
                                  _%expr240895%_)
                                 '())))
               (##fast-call gx#stx-source _%stx240837%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E240850240865%_))
                                                (_%$%E240850240865%_)))))
                                      (_%$%E240850240865%_)))))
                            (_%$%E240850240865%_))))
                    (_%$%E240850240865%_))))
             (_%$%E240839240931%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240838240861%_)
                    (let ((_%$%e240841240901%_
                           (##fast-call gx#syntax-e _%$%e240838240861%_)))
                      (let ((_%$%hd240842240904%_ (##car _%$%e240841240901%_))
                            (_%$%tl240843240906%_ (##cdr _%$%e240841240901%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240843240906%_)
                            (let ((_%$%e240844240909%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240843240906%_)))
                              (let ((_%$%hd240845240912%_
                                     (##car _%$%e240844240909%_))
                                    (_%$%tl240846240914%_
                                     (##cdr _%$%e240844240909%_)))
                                (let ((_%hd240917%_ _%$%hd240845240912%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl240846240914%_)
                                      (let ((_%$%e240847240919%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl240846240914%_)))
                                        (let ((_%$%hd240848240922%_
                                               (##car _%$%e240847240919%_))
                                              (_%$%tl240849240924%_
                                               (##cdr _%$%e240847240919%_)))
                                          (let* ((_%expr240927%_
                                                  _%$%hd240848240922%_)
                                                 (_%props240929%_
                                                  _%$%tl240849240924%_))
                                            (if (and (##fast-call
                                                      gx#stx-list?
                                                      _%props240929%_)
                                                     (not (##fast-call
                                                           gx#stx-null?
                                                           _%props240929%_)))
                                                (##fast-call
                                                 gx#core-cons
                                                 '%#begin
                                                 (cons (##fast-call
                                                        gx#core-cons
                                                        '%#define-values
                                                        (cons _%hd240917%_
                                                              (cons _%expr240927%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
               (cons (##fast-call
                      gx#core-cons
                      '%#bind-runtime-properties!
                      (cons _%hd240917%_ (cons _%props240929%_ '())))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E240840240897%_)))))
                                      (_%$%E240840240897%_)))))
                            (_%$%E240840240897%_))))
                    (_%$%E240840240897%_)))))
        (_%$%E240839240931%_))))
  (define gx#core-expand-define-runtime%
    (lambda (_%stx240776%_)
      (let* ((_%$%e240777240790%_ _%stx240776%_)
             (_%$%E240779240794%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240777240790%_)))
             (_%$%E240778240833%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240777240790%_)
                    (let ((_%$%e240780240798%_
                           (##fast-call gx#syntax-e _%$%e240777240790%_)))
                      (let ((_%$%hd240781240801%_ (##car _%$%e240780240798%_))
                            (_%$%tl240782240803%_ (##cdr _%$%e240780240798%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240782240803%_)
                            (let ((_%$%e240783240806%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240782240803%_)))
                              (let ((_%$%hd240784240809%_
                                     (##car _%$%e240783240806%_))
                                    (_%$%tl240785240811%_
                                     (##cdr _%$%e240783240806%_)))
                                (let ((_%id240814%_ _%$%hd240784240809%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl240785240811%_)
                                      (let ((_%$%e240786240816%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl240785240811%_)))
                                        (let ((_%$%hd240787240819%_
                                               (##car _%$%e240786240816%_))
                                              (_%$%tl240788240821%_
                                               (##cdr _%$%e240786240816%_)))
                                          (let* ((_%binding-id240824%_
                                                  _%$%hd240787240819%_)
                                                 (_%props240826%_
                                                  _%$%tl240788240821%_))
                                            (if (and (##fast-call
                                                      gx#identifier?
                                                      _%id240814%_)
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%binding-id240824%_)
                                                     (##fast-call
                                                      gx#stx-list?
                                                      _%props240826%_))
                                                (let* ((_%eid240828%_
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%binding-id240824%_))
                                                       (_%bind240830%_
                                                        (gx#core-bind-runtime-reference!__0
                                                         _%id240814%_
                                                         _%eid240828%_)))
                                                  (gx#core-bind-runtime-properties!__%
                                                   _%bind240830%_
                                                   _%props240826%_
                                                   '#t)
                                                  (##fast-call
                                                   gx#core-quote-syntax__0
                                                   (cons (##fast-call
                                                          gx#core-quote-syntax__0
                                                          '%#define-runtime)
                                                         (cons (##fast-call
                                                                gx#core-quote-syntax__0
                                                                _%id240814%_)
                                                               (cons _%eid240828%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E240779240794%_)))))
                                      (_%$%E240779240794%_)))))
                            (_%$%E240779240794%_))))
                    (_%$%E240779240794%_)))))
        (_%$%E240778240833%_))))
  (define gx#core-expand-bind-runtime-properties%
    (lambda (_%stx240709%_)
      (let* ((_%$%e240710240726%_ _%stx240709%_)
             (_%$%E240712240730%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240710240726%_)))
             (_%$%E240711240772%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240710240726%_)
                    (let ((_%$%e240713240734%_
                           (##fast-call gx#syntax-e _%$%e240710240726%_)))
                      (let ((_%$%hd240714240737%_ (##car _%$%e240713240734%_))
                            (_%$%tl240715240739%_ (##cdr _%$%e240713240734%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240715240739%_)
                            (let ((_%$%e240716240742%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240715240739%_)))
                              (let ((_%$%hd240717240745%_
                                     (##car _%$%e240716240742%_))
                                    (_%$%tl240718240747%_
                                     (##cdr _%$%e240716240742%_)))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%hd240717240745%_)
                                    (let ((_%$%e240722240750%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%hd240717240745%_)))
                                      (let ((_%$%hd240723240753%_
                                             (##car _%$%e240722240750%_))
                                            (_%$%tl240724240755%_
                                             (##cdr _%$%e240722240750%_)))
                                        (let ((_%id240758%_
                                               _%$%hd240723240753%_))
                                          (if (##fast-call
                                               gx#stx-null?
                                               _%$%tl240724240755%_)
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl240718240747%_)
                                                  (let ((_%$%e240719240760%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%tl240718240747%_)))
                                                    (let ((_%$%hd240720240763%_
                                                           (##car _%$%e240719240760%_))
                                                          (_%$%tl240721240765%_
                                                           (##cdr _%$%e240719240760%_)))
                                                      (let ((_%props240768%_
                                                             _%$%hd240720240763%_))
                                                        (if (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl240721240765%_)
                                                            (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              gx#identifier?
                              _%id240758%_)
                             (##fast-call gx#stx-list? _%props240768%_))
                        (let ((_%bind240770%_
                               (##fast-call
                                gx#resolve-identifier__0
                                _%id240758%_)))
                          (if (##structure-instance-of?
                               _%bind240770%_
                               'gx#runtime-binding::t)
                              '#!void
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; expected runtime binding"
                               _%stx240709%_
                               _%id240758%_
                               _%bind240770%_))
                          (gx#core-bind-runtime-properties!__0
                           _%bind240770%_
                           _%props240768%_)
                          (##fast-call gx#core-cons '%#begin '()))
                        (_%$%E240712240730%_))
                    (_%$%E240712240730%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E240712240730%_))
                                              (_%$%E240712240730%_)))))
                                    (_%$%E240712240730%_))))
                            (_%$%E240712240730%_))))
                    (_%$%E240712240730%_)))))
        (_%$%E240711240772%_))))
  (define gx#core-bind-head-properties!__%
    (lambda (_%bind240603%_
             _%props240604%_
             _%pending240605%_
             _%interface?240606%_)
      (let _%loop240608%_ ((_%rest240610%_ _%props240604%_)
                           (_%other240611%_ '())
                           (_%pending240612%_ _%pending240605%_))
        (let* ((_%$%e240613240631%_ _%rest240610%_)
               (_%$%E240629240635%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e240613240631%_)))
               (_%$%E240622240639%_
                (lambda ()
                  (if (##fast-call gx#stx-null? _%$%e240613240631%_)
                      (begin
                        (if (null? _%other240611%_)
                            '#!void
                            (gx#core-bind-runtime-properties!__%
                             _%bind240603%_
                             (reverse! _%other240611%_)
                             _%interface?240606%_))
                        _%pending240612%_)
                      (_%$%E240629240635%_))))
               (_%$%E240615240665%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e240613240631%_)
                      (let ((_%$%e240623240643%_
                             (##fast-call gx#syntax-e _%$%e240613240631%_)))
                        (let ((_%$%hd240624240646%_
                               (##car _%$%e240623240643%_))
                              (_%$%tl240625240648%_
                               (##cdr _%$%e240623240643%_)))
                          (let ((_%key240651%_ _%$%hd240624240646%_))
                            (if (##fast-call gx#stx-pair? _%$%tl240625240648%_)
                                (let ((_%$%e240626240653%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl240625240648%_)))
                                  (let ((_%$%hd240627240656%_
                                         (##car _%$%e240626240653%_))
                                        (_%$%tl240628240658%_
                                         (##cdr _%$%e240626240653%_)))
                                    (let* ((_%expr240661%_
                                            _%$%hd240627240656%_)
                                           (_%tail240663%_
                                            _%$%tl240628240658%_))
                                      (_%loop240608%_
                                       _%tail240663%_
                                       (cons _%expr240661%_
                                             (cons _%key240651%_
                                                   _%other240611%_))
                                       _%pending240612%_))))
                                (_%$%E240622240639%_)))))
                      (_%$%E240622240639%_))))
               (_%$%E240614240691%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e240613240631%_)
                      (let ((_%$%e240616240669%_
                             (##fast-call gx#syntax-e _%$%e240613240631%_)))
                        (let ((_%$%hd240617240672%_
                               (##car _%$%e240616240669%_))
                              (_%$%tl240618240674%_
                               (##cdr _%$%e240616240669%_)))
                          (let ((_%key240677%_ _%$%hd240617240672%_))
                            (if (##fast-call gx#stx-pair? _%$%tl240618240674%_)
                                (let ((_%$%e240619240679%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl240618240674%_)))
                                  (let ((_%$%hd240620240682%_
                                         (##car _%$%e240619240679%_))
                                        (_%$%tl240621240684%_
                                         (##cdr _%$%e240619240679%_)))
                                    (let* ((_%expr240687%_
                                            _%$%hd240620240682%_)
                                           (_%tail240689%_
                                            _%$%tl240621240684%_))
                                      (if (memq (##fast-call
                                                 gx#stx-e
                                                 _%key240677%_)
                                                '(type:
                                                  constructor-result:
                                                  inferred-type:))
                                          (_%loop240608%_
                                           _%tail240689%_
                                           _%other240611%_
                                           (cons (cons _%bind240603%_
                                                       (cons _%key240677%_
                                                             (cons _%expr240687%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%pending240612%_))
                                          (_%$%E240615240665%_)))))
                                (_%$%E240615240665%_)))))
                      (_%$%E240615240665%_)))))
          (_%$%E240614240691%_)))))
  (define gx#core-bind-head-properties!__0
    (lambda (_%bind240698%_ _%props240699%_ _%pending240700%_)
      (let ((_%interface?240702%_ '#f))
        (gx#core-bind-head-properties!__%
         _%bind240698%_
         _%props240699%_
         _%pending240700%_
         _%interface?240702%_))))
  (define gx#core-bind-head-properties!
    (lambda (_g242005_
             _g242006_
             _g242007_
             #!optional
             (_g242008_ '#!missing-argument))
      (cond ((##eq? _g242008_ '#!missing-argument)
             (gx#core-bind-head-properties!__0 _g242005_ _g242006_ _g242007_))
            (else
             (gx#core-bind-head-properties!__%
              _g242005_
              _g242006_
              _g242007_
              _g242008_)))))
  (define gx#core-bind-pending-types!
    (lambda (_%pending240594%_)
      (let ((_%entries240596%_ (reverse! _%pending240594%_)))
        (for-each
         (lambda (_%entry240598%_)
           (if (##fast-call gx#stx-eq? (cadr _%entry240598%_) 'inferred-type:)
               '#!void
               (gx#core-bind-runtime-properties!__0
                (car _%entry240598%_)
                (cdr _%entry240598%_))))
         _%entries240596%_)
        (for-each
         (lambda (_%entry240600%_)
           (if (##fast-call gx#stx-eq? (cadr _%entry240600%_) 'inferred-type:)
               (gx#core-bind-runtime-properties!__0
                (car _%entry240600%_)
                (cdr _%entry240600%_))
               '#!void))
         _%entries240596%_))))
  (define gx#core-bind-runtime-properties!__%
    (lambda (_%bind240511%_ _%props240512%_ _%interface?240513%_)
      (letrec ((_%eval-prop240515%_
                (lambda (_%prop240580%_)
                  (##fast-call gx#eval-expression+1 _%prop240580%_))))
        (let _%loop240517%_ ((_%rest240519%_ _%props240512%_)
                             (_%props240520%_ '()))
          (let* ((_%$%e240521240532%_ _%rest240519%_)
                 (_%$%E240530240536%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid syntax-case clause"
                     _%$%e240521240532%_)))
                 (_%$%E240523240543%_
                  (lambda ()
                    (if (##fast-call gx#stx-null? _%$%e240521240532%_)
                        (if (null? _%props240520%_)
                            '#!void
                            (##structure-set!
                             _%bind240511%_
                             (##fast-call
                              foldl__0
                              cons
                              (let ((_%$e240540%_
                                     (##structure-ref
                                      _%bind240511%_
                                      '4
                                      gx#binding::t
                                      '#f)))
                                (if _%$e240540%_ _%$e240540%_ '()))
                              _%props240520%_)
                             '4
                             gx#binding::t
                             '#f))
                        (_%$%E240530240536%_))))
                 (_%$%E240522240576%_
                  (lambda ()
                    (if (##fast-call gx#stx-pair? _%$%e240521240532%_)
                        (let ((_%$%e240524240547%_
                               (##fast-call gx#syntax-e _%$%e240521240532%_)))
                          (let ((_%$%hd240525240550%_
                                 (##car _%$%e240524240547%_))
                                (_%$%tl240526240552%_
                                 (##cdr _%$%e240524240547%_)))
                            (let ((_%key240555%_ _%$%hd240525240550%_))
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl240526240552%_)
                                  (let ((_%$%e240527240557%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl240526240552%_)))
                                    (let ((_%$%hd240528240560%_
                                           (##car _%$%e240527240557%_))
                                          (_%$%tl240529240562%_
                                           (##cdr _%$%e240527240557%_)))
                                      (let* ((_%prop240565%_
                                              _%$%hd240528240560%_)
                                             (_%rest240567%_
                                              _%$%tl240529240562%_))
                                        (if (##fast-call
                                             gx#stx-keyword?
                                             _%key240555%_)
                                            (let* ((_%key240569%_
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%key240555%_))
                                                   (_%$e240571%_
                                                    _%key240569%_))
                                              (if (eq? 'mutable: _%$e240571%_)
                                                  (begin
                                                    (if (and _%interface?240513%_
                                                             (##structure-instance-of?
                                                              _%bind240511%_
                                                              'gx#module-binding::t)
                                                             (eq? (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#stx-e
                           _%prop240565%_)
                          '#t))
                '#!void
                (gx#raise-syntax-error
                 '#f
                 '"Mutability is established by set! in the defining module"
                 _%rest240567%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##unchecked-structure-set!
                                                     _%bind240511%_
                                                     '#t
                                                     '7
                                                     '#f
                                                     '#f)
                                                    (_%loop240517%_
                                                     _%rest240567%_
                                                     _%props240520%_))
                                                  (if (eq? 'macro:
                                                           _%$e240571%_)
                                                      (begin
                                                        (##structure-set!
                                                         _%bind240511%_
                                                         (if (##fast-call
                                                              gx#identifier?
                                                              _%prop240565%_)
                                                             (##fast-call
                                                              gx#core-quote-syntax__0
                                                              _%prop240565%_)
                                                             (##fast-call
                                                              gx#eval-expression+1
                                                              _%prop240565%_))
                                                         '6
                                                         gx#runtime-binding::t
                                                         '#f)
                                                        (_%loop240517%_
                                                         _%rest240567%_
                                                         _%props240520%_))
                                                      (if (eq? 'inferred-type:
                                                               _%$e240571%_)
                                                          (let ((_%type240574%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#eval-expression+1 _%prop240565%_)))
                    (_%loop240517%_
                     _%rest240567%_
                     (if _%type240574%_
                         (cons _%type240574%_
                               (cons _%key240569%_ _%props240520%_))
                         _%props240520%_)))
                  (if (eq? 'type: _%$e240571%_)
                      (begin
                        (##structure-set!
                         _%bind240511%_
                         (##fast-call gx#eval-expression+1 _%prop240565%_)
                         '5
                         gx#runtime-binding::t
                         '#f)
                        (_%loop240517%_ _%rest240567%_ _%props240520%_))
                      (_%loop240517%_
                       _%rest240567%_
                       (cons (##fast-call gx#eval-expression+1 _%prop240565%_)
                             (cons _%key240569%_ _%props240520%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E240523240543%_)))))
                                  (_%$%E240523240543%_)))))
                        (_%$%E240523240543%_)))))
            (_%$%E240522240576%_))))))
  (define gx#core-bind-runtime-properties!__0
    (lambda (_%bind240585%_ _%props240586%_)
      (let ((_%interface?240588%_ '#f))
        (gx#core-bind-runtime-properties!__%
         _%bind240585%_
         _%props240586%_
         _%interface?240588%_))))
  (define gx#core-bind-runtime-properties!
    (lambda (_g242009_ _g242010_ #!optional (_g242011_ '#!missing-argument))
      (cond ((##eq? _g242011_ '#!missing-argument)
             (gx#core-bind-runtime-properties!__0 _g242009_ _g242010_))
            (else
             (gx#core-bind-runtime-properties!__%
              _g242009_
              _g242010_
              _g242011_)))))
  (define gx#core-expand-define-syntax%
    (lambda (_%stx240453%_)
      (let* ((_%$%e240454240467%_ _%stx240453%_)
             (_%$%E240456240471%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240454240467%_)))
             (_%$%E240455240506%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240454240467%_)
                    (let ((_%$%e240457240475%_
                           (##fast-call gx#syntax-e _%$%e240454240467%_)))
                      (let ((_%$%hd240458240478%_ (##car _%$%e240457240475%_))
                            (_%$%tl240459240480%_ (##cdr _%$%e240457240475%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240459240480%_)
                            (let ((_%$%e240460240483%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240459240480%_)))
                              (let ((_%$%hd240461240486%_
                                     (##car _%$%e240460240483%_))
                                    (_%$%tl240462240488%_
                                     (##cdr _%$%e240460240483%_)))
                                (let ((_%id240491%_ _%$%hd240461240486%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl240462240488%_)
                                      (let ((_%$%e240463240493%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl240462240488%_)))
                                        (let ((_%$%hd240464240496%_
                                               (##car _%$%e240463240493%_))
                                              (_%$%tl240465240498%_
                                               (##cdr _%$%e240463240493%_)))
                                          (let ((_%expr240501%_
                                                 _%$%hd240464240496%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl240465240498%_)
                                                (if (##fast-call
                                                     gx#identifier?
                                                     _%id240491%_)
                                                    (let ((_g242012_
                                                           (##fast-call
                                                            gx#core-expand-expression+1
                                                            _%expr240501%_)))
                                                      (begin
                                                        #!void
                                                        (let ((_%e-stx240503%_
                                                               (##values-ref
                                                                _g242012_
                                                                0))
                                                              (_%e240504%_
                                                               (##values-ref
                                                                _g242012_
                                                                1)))
                                                          (begin
                                                            (gx#core-bind-syntax!__0
                                                             _%id240491%_
                                                             _%e240504%_)
                                                            (##fast-call
                                                             gx#core-quote-syntax__1
                                                             (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#core-quote-syntax__0
                            '%#define-syntax)
                           (cons (##fast-call
                                  gx#core-quote-syntax__0
                                  _%id240491%_)
                                 (cons _%e-stx240503%_ '())))
                     (##fast-call gx#stx-source _%stx240453%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E240456240471%_))
                                                (_%$%E240456240471%_)))))
                                      (_%$%E240456240471%_)))))
                            (_%$%E240456240471%_))))
                    (_%$%E240456240471%_)))))
        (_%$%E240455240506%_))))
  (define gx#core-expand-define-alias%
    (lambda (_%stx240397%_)
      (let* ((_%$%e240398240411%_ _%stx240397%_)
             (_%$%E240400240415%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240398240411%_)))
             (_%$%E240399240449%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240398240411%_)
                    (let ((_%$%e240401240419%_
                           (##fast-call gx#syntax-e _%$%e240398240411%_)))
                      (let ((_%$%hd240402240422%_ (##car _%$%e240401240419%_))
                            (_%$%tl240403240424%_ (##cdr _%$%e240401240419%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240403240424%_)
                            (let ((_%$%e240404240427%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240403240424%_)))
                              (let ((_%$%hd240405240430%_
                                     (##car _%$%e240404240427%_))
                                    (_%$%tl240406240432%_
                                     (##cdr _%$%e240404240427%_)))
                                (let ((_%id240435%_ _%$%hd240405240430%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl240406240432%_)
                                      (let ((_%$%e240407240437%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl240406240432%_)))
                                        (let ((_%$%hd240408240440%_
                                               (##car _%$%e240407240437%_))
                                              (_%$%tl240409240442%_
                                               (##cdr _%$%e240407240437%_)))
                                          (let ((_%alias-id240445%_
                                                 _%$%hd240408240440%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl240409240442%_)
                                                (if (and (##fast-call
                                                          gx#identifier?
                                                          _%id240435%_)
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%alias-id240445%_))
                                                    (let ((_%alias-id240447%_
                                                           (##fast-call
                                                            gx#core-quote-syntax__0
                                                            _%alias-id240445%_)))
                                                      (gx#core-bind-alias!__0
                                                       _%id240435%_
                                                       _%alias-id240447%_)
                                                      (##fast-call
                                                       gx#core-quote-syntax__0
                                                       (cons (##fast-call
                                                              gx#core-quote-syntax__0
                                                              '%#define-alias)
                                                             (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#core-quote-syntax__0
                            _%id240435%_)
                           (cons _%alias-id240447%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E240400240415%_))
                                                (_%$%E240400240415%_)))))
                                      (_%$%E240400240415%_)))))
                            (_%$%E240400240415%_))))
                    (_%$%E240400240415%_)))))
        (_%$%E240399240449%_))))
  (define gx#core-expand-lambda%__%
    (lambda (_%stx240340%_ _%wrap?240341%_)
      (let* ((_%$%e240342240352%_ _%stx240340%_)
             (_%$%E240344240356%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240342240352%_)))
             (_%$%E240343240383%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240342240352%_)
                    (let ((_%$%e240345240360%_
                           (##fast-call gx#syntax-e _%$%e240342240352%_)))
                      (let ((_%$%hd240346240363%_ (##car _%$%e240345240360%_))
                            (_%$%tl240347240365%_ (##cdr _%$%e240345240360%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240347240365%_)
                            (let ((_%$%e240348240368%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240347240365%_)))
                              (let ((_%$%hd240349240371%_
                                     (##car _%$%e240348240368%_))
                                    (_%$%tl240350240373%_
                                     (##cdr _%$%e240348240368%_)))
                                (let* ((_%hd240376%_ _%$%hd240349240371%_)
                                       (_%body240378%_ _%$%tl240350240373%_))
                                  (if (gx#core-bind-values? _%hd240376%_)
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (gx#core-bind-values!__0 _%hd240376%_)
                                         (let ((_%body240381%_
                                                (cons (gx#core-quote-bind-values
                                                       _%hd240376%_)
                                                      (cons (gx#core-expand-local-block
                                                             _%stx240340%_
                                                             _%body240378%_)
                                                            '()))))
                                           (if _%wrap?240341%_
                                               (##fast-call
                                                gx#core-quote-syntax__1
                                                (##fast-call
                                                 gx#core-cons
                                                 '%#lambda
                                                 _%body240381%_)
                                                (##fast-call
                                                 gx#stx-source
                                                 _%stx240340%_))
                                               _%body240381%_)))
                                       gx#current-expander-context
                                       (let ((__obj241989
                                              (##structure
                                               gx#local-context::t
                                               '#f
                                               '#f
                                               '#f
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          gx#local-context:::init!__0
                                          __obj241989)
                                         __obj241989))
                                      (_%$%E240344240356%_)))))
                            (_%$%E240344240356%_))))
                    (_%$%E240344240356%_)))))
        (_%$%E240343240383%_))))
  (define gx#core-expand-lambda%__0
    (lambda (_%stx240390%_)
      (let ((_%wrap?240392%_ '#t))
        (gx#core-expand-lambda%__% _%stx240390%_ _%wrap?240392%_))))
  (define gx#core-expand-lambda%
    (lambda (_g242013_ #!optional (_g242014_ '#!missing-argument))
      (cond ((##eq? _g242014_ '#!missing-argument)
             (gx#core-expand-lambda%__0 _g242013_))
            (else (gx#core-expand-lambda%__% _g242013_ _g242014_)))))
  (define gx#core-expand-case-lambda%
    (lambda (_%stx240304%_)
      (let* ((_%$%e240305240312%_ _%stx240304%_)
             (_%$%E240307240316%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240305240312%_)))
             (_%$%E240306240335%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240305240312%_)
                    (let ((_%$%e240308240320%_
                           (##fast-call gx#syntax-e _%$%e240305240312%_)))
                      (let ((_%$%hd240309240323%_ (##car _%$%e240308240320%_))
                            (_%$%tl240310240325%_ (##cdr _%$%e240308240320%_)))
                        (let ((_%clauses240328%_ _%$%tl240310240325%_))
                          (if (##fast-call gx#stx-list? _%clauses240328%_)
                              (##fast-call
                               gx#core-quote-syntax__1
                               (##fast-call
                                gx#core-cons
                                '%#case-lambda
                                (##fast-call
                                 gx#stx-map1
                                 (lambda (_%clause240330%_)
                                   (gx#core-expand-lambda%__%
                                    (##fast-call
                                     gx#stx-wrap-source
                                     (cons '%#case-lambda-clause
                                           _%clause240330%_)
                                     (let ((_%$e240332%_
                                            (##fast-call
                                             gx#stx-source
                                             _%clause240330%_)))
                                       (if _%$e240332%_
                                           _%$e240332%_
                                           (##fast-call
                                            gx#stx-source
                                            _%stx240304%_))))
                                    '#f))
                                 _%clauses240328%_))
                               (##fast-call gx#stx-source _%stx240304%_))
                              (_%$%E240307240316%_)))))
                    (_%$%E240307240316%_)))))
        (_%$%E240306240335%_))))
  (define gx#core-expand-let-values%
    (lambda (_%stx240258%_)
      (let* ((_%$%e240259240269%_ _%stx240258%_)
             (_%$%E240261240273%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240259240269%_)))
             (_%$%E240260240300%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240259240269%_)
                    (let ((_%$%e240262240277%_
                           (##fast-call gx#syntax-e _%$%e240259240269%_)))
                      (let ((_%$%hd240263240280%_ (##car _%$%e240262240277%_))
                            (_%$%tl240264240282%_ (##cdr _%$%e240262240277%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240264240282%_)
                            (let ((_%$%e240265240285%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240264240282%_)))
                              (let ((_%$%hd240266240288%_
                                     (##car _%$%e240265240285%_))
                                    (_%$%tl240267240290%_
                                     (##cdr _%$%e240265240285%_)))
                                (let* ((_%hd240293%_ _%$%hd240266240288%_)
                                       (_%body240295%_ _%$%tl240267240290%_))
                                  (if (gx#core-expand-let-bind? _%hd240293%_)
                                      (let ((_%expressions240297%_
                                             (##fast-call
                                              gx#stx-map1
                                              gx#core-expand-let-bind-expression
                                              _%hd240293%_)))
                                        (##fast-call
                                         call-with-parameters__1
                                         (lambda ()
                                           (##fast-call
                                            gx#stx-for-each1
                                            gx#core-expand-let-bind-values!
                                            _%hd240293%_)
                                           (##fast-call
                                            gx#core-quote-syntax__1
                                            (cons (##fast-call
                                                   gx#core-quote-syntax__0
                                                   '%#let-values)
                                                  (cons (##fast-call
                                                         gx#stx-map2
                                                         gx#core-expand-let-bind-quote
                                                         _%hd240293%_
                                                         _%expressions240297%_)
                                                        (cons (gx#core-expand-local-block
                                                               _%stx240258%_
                                                               _%body240295%_)
                                                              '())))
                                            (##fast-call
                                             gx#stx-source
                                             _%stx240258%_)))
                                         gx#current-expander-context
                                         (let ((__obj241990
                                                (##structure
                                                 gx#local-context::t
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f)))
                                           (##fast-call
                                            gx#local-context:::init!__0
                                            __obj241990)
                                           __obj241990)))
                                      (_%$%E240261240273%_)))))
                            (_%$%E240261240273%_))))
                    (_%$%E240261240273%_)))))
        (_%$%E240260240300%_))))
  (define gx#core-expand-letrec-values%__%
    (lambda (_%stx240203%_ _%form240204%_)
      (let* ((_%$%e240205240215%_ _%stx240203%_)
             (_%$%E240207240219%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240205240215%_)))
             (_%$%E240206240244%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240205240215%_)
                    (let ((_%$%e240208240223%_
                           (##fast-call gx#syntax-e _%$%e240205240215%_)))
                      (let ((_%$%hd240209240226%_ (##car _%$%e240208240223%_))
                            (_%$%tl240210240228%_ (##cdr _%$%e240208240223%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240210240228%_)
                            (let ((_%$%e240211240231%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240210240228%_)))
                              (let ((_%$%hd240212240234%_
                                     (##car _%$%e240211240231%_))
                                    (_%$%tl240213240236%_
                                     (##cdr _%$%e240211240231%_)))
                                (let* ((_%hd240239%_ _%$%hd240212240234%_)
                                       (_%body240241%_ _%$%tl240213240236%_))
                                  (if (gx#core-expand-let-bind? _%hd240239%_)
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (##fast-call
                                          gx#stx-for-each1
                                          gx#core-expand-let-bind-values!
                                          _%hd240239%_)
                                         (##fast-call
                                          gx#core-quote-syntax__1
                                          (cons (##fast-call
                                                 gx#core-quote-syntax__0
                                                 _%form240204%_)
                                                (cons (##fast-call
                                                       gx#stx-map2
                                                       gx#core-expand-let-bind-quote
                                                       _%hd240239%_
                                                       (##fast-call
                                                        gx#stx-map1
                                                        gx#core-expand-let-bind-expression
                                                        _%hd240239%_))
                                                      (cons (gx#core-expand-local-block
                                                             _%stx240203%_
                                                             _%body240241%_)
                                                            '())))
                                          (##fast-call
                                           gx#stx-source
                                           _%stx240203%_)))
                                       gx#current-expander-context
                                       (let ((__obj241991
                                              (##structure
                                               gx#local-context::t
                                               '#f
                                               '#f
                                               '#f
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          gx#local-context:::init!__0
                                          __obj241991)
                                         __obj241991))
                                      (_%$%E240207240219%_)))))
                            (_%$%E240207240219%_))))
                    (_%$%E240207240219%_)))))
        (_%$%E240206240244%_))))
  (define gx#core-expand-letrec-values%__0
    (lambda (_%stx240251%_)
      (let ((_%form240253%_ '%#letrec-values))
        (gx#core-expand-letrec-values%__% _%stx240251%_ _%form240253%_))))
  (define gx#core-expand-letrec-values%
    (lambda (_g242015_ #!optional (_g242016_ '#!missing-argument))
      (cond ((##eq? _g242016_ '#!missing-argument)
             (gx#core-expand-letrec-values%__0 _g242015_))
            (else (gx#core-expand-letrec-values%__% _g242015_ _g242016_)))))
  (define gx#core-expand-letrec*-values%
    (lambda (_%stx240200%_)
      (gx#core-expand-letrec-values%__% _%stx240200%_ '%#letrec*-values)))
  (define gx#core-expand-let-bind?
    (lambda (_%stx240115%_)
      (if (##fast-call gx#stx-list? _%stx240115%_)
          (##fast-call
           gx#stx-andmap
           (lambda (_%bind240117%_)
             (let* ((_%$%e240118240138%_ _%bind240117%_)
                    (_%$%E240127240142%_ (lambda () '#f))
                    (_%$%E240120240174%_
                     (lambda ()
                       (if (##fast-call gx#stx-pair? _%$%e240118240138%_)
                           (let ((_%$%e240128240146%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%e240118240138%_)))
                             (let ((_%$%hd240129240149%_
                                    (##car _%$%e240128240146%_))
                                   (_%$%tl240130240151%_
                                    (##cdr _%$%e240128240146%_)))
                               (if (##fast-call
                                    gx#stx-pair?
                                    _%$%hd240129240149%_)
                                   (let ((_%$%e240134240154%_
                                          (##fast-call
                                           gx#syntax-e
                                           _%$%hd240129240149%_)))
                                     (let ((_%$%hd240135240157%_
                                            (##car _%$%e240134240154%_))
                                           (_%$%tl240136240159%_
                                            (##cdr _%$%e240134240154%_)))
                                       (let ((_%id240162%_
                                              _%$%hd240135240157%_))
                                         (if (##fast-call
                                              gx#stx-null?
                                              _%$%tl240136240159%_)
                                             (if (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl240130240151%_)
                                                 (let ((_%$%e240131240164%_
                                                        (##fast-call
                                                         gx#syntax-e
                                                         _%$%tl240130240151%_)))
                                                   (let ((_%$%hd240132240167%_
                                                          (##car _%$%e240131240164%_))
                                                         (_%$%tl240133240169%_
                                                          (##cdr _%$%e240131240164%_)))
                                                     (let ((_%props240172%_
                                                            _%$%tl240133240169%_))
                                                       (if (##fast-call
                                                            gx#identifier?
                                                            _%id240162%_)
                                                           (##fast-call
                                                            gx#stx-plist?__0
                                                            _%props240172%_)
                                                           '#f))))
                                                 (_%$%E240127240142%_))
                                             (_%$%E240127240142%_)))))
                                   (_%$%E240127240142%_))))
                           (_%$%E240127240142%_))))
                    (_%$%E240119240196%_
                     (lambda ()
                       (if (##fast-call gx#stx-pair? _%$%e240118240138%_)
                           (let ((_%$%e240121240178%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%e240118240138%_)))
                             (let ((_%$%hd240122240181%_
                                    (##car _%$%e240121240178%_))
                                   (_%$%tl240123240183%_
                                    (##cdr _%$%e240121240178%_)))
                               (let ((_%hd240186%_ _%$%hd240122240181%_))
                                 (if (##fast-call
                                      gx#stx-pair?
                                      _%$%tl240123240183%_)
                                     (let ((_%$%e240124240188%_
                                            (##fast-call
                                             gx#syntax-e
                                             _%$%tl240123240183%_)))
                                       (let ((_%$%hd240125240191%_
                                              (##car _%$%e240124240188%_))
                                             (_%$%tl240126240193%_
                                              (##cdr _%$%e240124240188%_)))
                                         (if (##fast-call
                                              gx#stx-null?
                                              _%$%tl240126240193%_)
                                             (gx#core-bind-values?
                                              _%hd240186%_)
                                             (_%$%E240120240174%_))))
                                     (_%$%E240120240174%_)))))
                           (_%$%E240120240174%_)))))
               (_%$%E240119240196%_)))
           _%stx240115%_)
          '#f)))
  (define gx#core-expand-let-bind-expression
    (lambda (_%bind240074%_)
      (let* ((_%$%e240075240085%_ _%bind240074%_)
             (_%$%E240077240089%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e240075240085%_)))
             (_%$%E240076240111%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e240075240085%_)
                    (let ((_%$%e240078240093%_
                           (##fast-call gx#syntax-e _%$%e240075240085%_)))
                      (let ((_%$%hd240079240096%_ (##car _%$%e240078240093%_))
                            (_%$%tl240080240098%_ (##cdr _%$%e240078240093%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl240080240098%_)
                            (let ((_%$%e240081240101%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl240080240098%_)))
                              (let ((_%$%hd240082240104%_
                                     (##car _%$%e240081240101%_))
                                    (_%$%tl240083240106%_
                                     (##cdr _%$%e240081240101%_)))
                                (let ((_%expr240109%_ _%$%hd240082240104%_))
                                  (##fast-call
                                   gx#core-expand-expression
                                   _%expr240109%_))))
                            (_%$%E240077240089%_))))
                    (_%$%E240077240089%_)))))
        (_%$%E240076240111%_))))
  (define gx#core-expand-let-bind-values!
    (lambda (_%bind239989%_)
      (let* ((_%$%e239990240010%_ _%bind239989%_)
             (_%$%E239999240014%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239990240010%_)))
             (_%$%E239992240048%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239990240010%_)
                    (let ((_%$%e240000240018%_
                           (##fast-call gx#syntax-e _%$%e239990240010%_)))
                      (let ((_%$%hd240001240021%_ (##car _%$%e240000240018%_))
                            (_%$%tl240002240023%_ (##cdr _%$%e240000240018%_)))
                        (if (##fast-call gx#stx-pair? _%$%hd240001240021%_)
                            (let ((_%$%e240006240026%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%hd240001240021%_)))
                              (let ((_%$%hd240007240029%_
                                     (##car _%$%e240006240026%_))
                                    (_%$%tl240008240031%_
                                     (##cdr _%$%e240006240026%_)))
                                (let ((_%id240034%_ _%$%hd240007240029%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl240008240031%_)
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%tl240002240023%_)
                                          (let ((_%$%e240003240036%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%tl240002240023%_)))
                                            (let ((_%$%hd240004240039%_
                                                   (##car _%$%e240003240036%_))
                                                  (_%$%tl240005240041%_
                                                   (##cdr _%$%e240003240036%_)))
                                              (let* ((_%props240044%_
                                                      _%$%tl240005240041%_)
                                                     (_%binding240046%_
                                                      (gx#core-bind-runtime!__0
                                                       _%id240034%_)))
                                                (gx#core-bind-runtime-properties!__0
                                                 _%binding240046%_
                                                 _%props240044%_))))
                                          (_%$%E239999240014%_))
                                      (_%$%E239999240014%_)))))
                            (_%$%E239999240014%_))))
                    (_%$%E239999240014%_))))
             (_%$%E239991240070%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239990240010%_)
                    (let ((_%$%e239993240052%_
                           (##fast-call gx#syntax-e _%$%e239990240010%_)))
                      (let ((_%$%hd239994240055%_ (##car _%$%e239993240052%_))
                            (_%$%tl239995240057%_ (##cdr _%$%e239993240052%_)))
                        (let ((_%hd240060%_ _%$%hd239994240055%_))
                          (if (##fast-call gx#stx-pair? _%$%tl239995240057%_)
                              (let ((_%$%e239996240062%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl239995240057%_)))
                                (let ((_%$%hd239997240065%_
                                       (##car _%$%e239996240062%_))
                                      (_%$%tl239998240067%_
                                       (##cdr _%$%e239996240062%_)))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl239998240067%_)
                                      (gx#core-bind-values!__0 _%hd240060%_)
                                      (_%$%E239992240048%_))))
                              (_%$%E239992240048%_)))))
                    (_%$%E239992240048%_)))))
        (_%$%E239991240070%_))))
  (define gx#core-expand-let-bind-quote
    (lambda (_%bind239947%_ _%expr239948%_)
      (let* ((_%$%e239949239959%_ _%bind239947%_)
             (_%$%E239951239963%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239949239959%_)))
             (_%$%E239950239985%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239949239959%_)
                    (let ((_%$%e239952239967%_
                           (##fast-call gx#syntax-e _%$%e239949239959%_)))
                      (let ((_%$%hd239953239970%_ (##car _%$%e239952239967%_))
                            (_%$%tl239954239972%_ (##cdr _%$%e239952239967%_)))
                        (let ((_%hd239975%_ _%$%hd239953239970%_))
                          (if (##fast-call gx#stx-pair? _%$%tl239954239972%_)
                              (let ((_%$%e239955239977%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl239954239972%_)))
                                (let ((_%$%hd239956239980%_
                                       (##car _%$%e239955239977%_))
                                      (_%$%tl239957239982%_
                                       (##cdr _%$%e239955239977%_)))
                                  (cons (gx#core-quote-bind-values
                                         _%hd239975%_)
                                        (cons _%expr239948%_ '()))))
                              (_%$%E239951239963%_)))))
                    (_%$%E239951239963%_)))))
        (_%$%E239950239985%_))))
  (define gx#core-expand-let-syntax%
    (lambda (_%stx239901%_)
      (let* ((_%$%e239902239912%_ _%stx239901%_)
             (_%$%E239904239916%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239902239912%_)))
             (_%$%E239903239943%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239902239912%_)
                    (let ((_%$%e239905239920%_
                           (##fast-call gx#syntax-e _%$%e239902239912%_)))
                      (let ((_%$%hd239906239923%_ (##car _%$%e239905239920%_))
                            (_%$%tl239907239925%_ (##cdr _%$%e239905239920%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239907239925%_)
                            (let ((_%$%e239908239928%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239907239925%_)))
                              (let ((_%$%hd239909239931%_
                                     (##car _%$%e239908239928%_))
                                    (_%$%tl239910239933%_
                                     (##cdr _%$%e239908239928%_)))
                                (let* ((_%hd239936%_ _%$%hd239909239931%_)
                                       (_%body239938%_ _%$%tl239910239933%_))
                                  (if (gx#core-expand-let-bind-syntax?
                                       _%hd239936%_)
                                      (let ((_%expanders239940%_
                                             (##fast-call
                                              gx#stx-map1
                                              gx#core-expand-let-bind-syntax-expression
                                              _%hd239936%_)))
                                        (##fast-call
                                         call-with-parameters__1
                                         (lambda ()
                                           (##fast-call
                                            gx#stx-for-each2
                                            gx#core-expand-let-bind-syntax!
                                            _%hd239936%_
                                            _%expanders239940%_)
                                           (gx#core-expand-local-block
                                            _%stx239901%_
                                            _%body239938%_))
                                         gx#current-expander-context
                                         (let ((__obj241992
                                                (##structure
                                                 gx#local-context::t
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f)))
                                           (##fast-call
                                            gx#local-context:::init!__0
                                            __obj241992)
                                           __obj241992)))
                                      (_%$%E239904239916%_)))))
                            (_%$%E239904239916%_))))
                    (_%$%E239904239916%_)))))
        (_%$%E239903239943%_))))
  (define gx#core-expand-letrec-syntax%
    (lambda (_%stx239850%_)
      (let* ((_%$%e239851239861%_ _%stx239850%_)
             (_%$%E239853239865%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239851239861%_)))
             (_%$%E239852239897%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239851239861%_)
                    (let ((_%$%e239854239869%_
                           (##fast-call gx#syntax-e _%$%e239851239861%_)))
                      (let ((_%$%hd239855239872%_ (##car _%$%e239854239869%_))
                            (_%$%tl239856239874%_ (##cdr _%$%e239854239869%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239856239874%_)
                            (let ((_%$%e239857239877%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239856239874%_)))
                              (let ((_%$%hd239858239880%_
                                     (##car _%$%e239857239877%_))
                                    (_%$%tl239859239882%_
                                     (##cdr _%$%e239857239877%_)))
                                (let* ((_%hd239885%_ _%$%hd239858239880%_)
                                       (_%body239887%_ _%$%tl239859239882%_))
                                  (if (gx#core-expand-let-bind-syntax?
                                       _%hd239885%_)
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (##fast-call
                                          gx#stx-for-each2
                                          gx#core-expand-let-bind-syntax!
                                          _%hd239885%_
                                          (make-list
                                           (##fast-call
                                            gx#stx-length
                                            _%hd239885%_)
                                           '#!void))
                                         (##fast-call
                                          gx#stx-for-each2
                                          (lambda (_%$%g239889239892%_
                                                   _%$%g239890239894%_)
                                            (gx#core-expand-let-bind-syntax!__%
                                             _%$%g239889239892%_
                                             _%$%g239890239894%_
                                             '#t))
                                          _%hd239885%_
                                          (##fast-call
                                           gx#stx-map1
                                           gx#core-expand-let-bind-syntax-expression
                                           _%hd239885%_))
                                         (gx#core-expand-local-block
                                          _%stx239850%_
                                          _%body239887%_))
                                       gx#current-expander-context
                                       (let ((__obj241993
                                              (##structure
                                               gx#local-context::t
                                               '#f
                                               '#f
                                               '#f
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          gx#local-context:::init!__0
                                          __obj241993)
                                         __obj241993))
                                      (_%$%E239853239865%_)))))
                            (_%$%E239853239865%_))))
                    (_%$%E239853239865%_)))))
        (_%$%E239852239897%_))))
  (define gx#core-expand-let-bind-syntax?
    (lambda (_%stx239807%_)
      (if (##fast-call gx#stx-list? _%stx239807%_)
          (##fast-call
           gx#stx-andmap
           (lambda (_%bind239809%_)
             (let* ((_%$%e239810239820%_ _%bind239809%_)
                    (_%$%E239812239824%_ (lambda () '#f))
                    (_%$%E239811239846%_
                     (lambda ()
                       (if (##fast-call gx#stx-pair? _%$%e239810239820%_)
                           (let ((_%$%e239813239828%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%e239810239820%_)))
                             (let ((_%$%hd239814239831%_
                                    (##car _%$%e239813239828%_))
                                   (_%$%tl239815239833%_
                                    (##cdr _%$%e239813239828%_)))
                               (let ((_%hd239836%_ _%$%hd239814239831%_))
                                 (if (##fast-call
                                      gx#stx-pair?
                                      _%$%tl239815239833%_)
                                     (let ((_%$%e239816239838%_
                                            (##fast-call
                                             gx#syntax-e
                                             _%$%tl239815239833%_)))
                                       (let ((_%$%hd239817239841%_
                                              (##car _%$%e239816239838%_))
                                             (_%$%tl239818239843%_
                                              (##cdr _%$%e239816239838%_)))
                                         (if (##fast-call
                                              gx#stx-null?
                                              _%$%tl239818239843%_)
                                             (##fast-call
                                              gx#identifier?
                                              _%hd239836%_)
                                             (_%$%E239812239824%_))))
                                     (_%$%E239812239824%_)))))
                           (_%$%E239812239824%_)))))
               (_%$%E239811239846%_)))
           _%stx239807%_)
          '#f)))
  (define gx#core-expand-let-bind-syntax-expression
    (lambda (_%bind239763%_)
      (let* ((_%$%e239764239774%_ _%bind239763%_)
             (_%$%E239766239778%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239764239774%_)))
             (_%$%E239765239803%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239764239774%_)
                    (let ((_%$%e239767239782%_
                           (##fast-call gx#syntax-e _%$%e239764239774%_)))
                      (let ((_%$%hd239768239785%_ (##car _%$%e239767239782%_))
                            (_%$%tl239769239787%_ (##cdr _%$%e239767239782%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239769239787%_)
                            (let ((_%$%e239770239790%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239769239787%_)))
                              (let ((_%$%hd239771239793%_
                                     (##car _%$%e239770239790%_))
                                    (_%$%tl239772239795%_
                                     (##cdr _%$%e239770239790%_)))
                                (let ((_%expr239798%_ _%$%hd239771239793%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl239772239795%_)
                                      (let ((_g242017_
                                             (##fast-call
                                              gx#core-expand-expression+1
                                              _%expr239798%_)))
                                        (begin
                                          #!void
                                          (let ((_%_239800%_
                                                 (##values-ref _g242017_ 0))
                                                (_%e239801%_
                                                 (##values-ref _g242017_ 1)))
                                            _%e239801%_)))
                                      (_%$%E239766239778%_)))))
                            (_%$%E239766239778%_))))
                    (_%$%E239766239778%_)))))
        (_%$%E239765239803%_))))
  (define gx#core-expand-let-bind-syntax!__%
    (lambda (_%bind239708%_ _%e239709%_ _%rebind?239710%_)
      (let* ((_%$%e239711239721%_ _%bind239708%_)
             (_%$%E239713239725%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239711239721%_)))
             (_%$%E239712239747%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239711239721%_)
                    (let ((_%$%e239714239729%_
                           (##fast-call gx#syntax-e _%$%e239711239721%_)))
                      (let ((_%$%hd239715239732%_ (##car _%$%e239714239729%_))
                            (_%$%tl239716239734%_ (##cdr _%$%e239714239729%_)))
                        (let ((_%id239737%_ _%$%hd239715239732%_))
                          (if (##fast-call gx#stx-pair? _%$%tl239716239734%_)
                              (let ((_%$%e239717239739%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl239716239734%_)))
                                (let ((_%$%hd239718239742%_
                                       (##car _%$%e239717239739%_))
                                      (_%$%tl239719239744%_
                                       (##cdr _%$%e239717239739%_)))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl239719239744%_)
                                      (gx#core-bind-syntax!__1
                                       _%id239737%_
                                       _%e239709%_
                                       _%rebind?239710%_)
                                      (_%$%E239713239725%_))))
                              (_%$%E239713239725%_)))))
                    (_%$%E239713239725%_)))))
        (_%$%E239712239747%_))))
  (define gx#core-expand-let-bind-syntax!__0
    (lambda (_%bind239754%_ _%e239755%_)
      (let ((_%rebind?239757%_ '#f))
        (gx#core-expand-let-bind-syntax!__%
         _%bind239754%_
         _%e239755%_
         _%rebind?239757%_))))
  (define gx#core-expand-let-bind-syntax!
    (lambda (_g242018_ _g242019_ #!optional (_g242020_ '#!missing-argument))
      (cond ((##eq? _g242020_ '#!missing-argument)
             (gx#core-expand-let-bind-syntax!__0 _g242018_ _g242019_))
            (else
             (gx#core-expand-let-bind-syntax!__%
              _g242018_
              _g242019_
              _g242020_)))))
  (define gx#core-expand-expression%
    (lambda (_%stx239666%_)
      (let* ((_%$%e239667239677%_ _%stx239666%_)
             (_%$%E239669239681%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239667239677%_)))
             (_%$%E239668239703%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239667239677%_)
                    (let ((_%$%e239670239685%_
                           (##fast-call gx#syntax-e _%$%e239667239677%_)))
                      (let ((_%$%hd239671239688%_ (##car _%$%e239670239685%_))
                            (_%$%tl239672239690%_ (##cdr _%$%e239670239685%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239672239690%_)
                            (let ((_%$%e239673239693%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239672239690%_)))
                              (let ((_%$%hd239674239696%_
                                     (##car _%$%e239673239693%_))
                                    (_%$%tl239675239698%_
                                     (##cdr _%$%e239673239693%_)))
                                (let ((_%expr239701%_ _%$%hd239674239696%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl239675239698%_)
                                      (##fast-call
                                       gx#core-expand-expression
                                       _%expr239701%_)
                                      (_%$%E239669239681%_)))))
                            (_%$%E239669239681%_))))
                    (_%$%E239669239681%_)))))
        (_%$%E239668239703%_))))
  (define gx#core-expand-quote%
    (lambda (_%stx239625%_)
      (let* ((_%$%e239626239636%_ _%stx239625%_)
             (_%$%E239628239640%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239626239636%_)))
             (_%$%E239627239662%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239626239636%_)
                    (let ((_%$%e239629239644%_
                           (##fast-call gx#syntax-e _%$%e239626239636%_)))
                      (let ((_%$%hd239630239647%_ (##car _%$%e239629239644%_))
                            (_%$%tl239631239649%_ (##cdr _%$%e239629239644%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239631239649%_)
                            (let ((_%$%e239632239652%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239631239649%_)))
                              (let ((_%$%hd239633239655%_
                                     (##car _%$%e239632239652%_))
                                    (_%$%tl239634239657%_
                                     (##cdr _%$%e239632239652%_)))
                                (let ((_%e239660%_ _%$%hd239633239655%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl239634239657%_)
                                      (##fast-call
                                       gx#core-quote-syntax__1
                                       (cons (##fast-call
                                              gx#core-quote-syntax__0
                                              '%#quote)
                                             (cons (##fast-call
                                                    gx#syntax->datum
                                                    _%e239660%_)
                                                   '()))
                                       (##fast-call
                                        gx#stx-source
                                        _%stx239625%_))
                                      (_%$%E239628239640%_)))))
                            (_%$%E239628239640%_))))
                    (_%$%E239628239640%_)))))
        (_%$%E239627239662%_))))
  (define gx#core-expand-quote-syntax%
    (lambda (_%stx239584%_)
      (let* ((_%$%e239585239595%_ _%stx239584%_)
             (_%$%E239587239599%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239585239595%_)))
             (_%$%E239586239621%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239585239595%_)
                    (let ((_%$%e239588239603%_
                           (##fast-call gx#syntax-e _%$%e239585239595%_)))
                      (let ((_%$%hd239589239606%_ (##car _%$%e239588239603%_))
                            (_%$%tl239590239608%_ (##cdr _%$%e239588239603%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239590239608%_)
                            (let ((_%$%e239591239611%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239590239608%_)))
                              (let ((_%$%hd239592239614%_
                                     (##car _%$%e239591239611%_))
                                    (_%$%tl239593239616%_
                                     (##cdr _%$%e239591239611%_)))
                                (let ((_%e239619%_ _%$%hd239592239614%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl239593239616%_)
                                      (##fast-call
                                       gx#core-quote-syntax__1
                                       (cons (##fast-call
                                              gx#core-quote-syntax__0
                                              '%#quote-syntax)
                                             (cons (##fast-call
                                                    gx#core-quote-syntax__0
                                                    _%e239619%_)
                                                   '()))
                                       (##fast-call
                                        gx#stx-source
                                        _%stx239584%_))
                                      (_%$%E239587239599%_)))))
                            (_%$%E239587239599%_))))
                    (_%$%E239587239599%_)))))
        (_%$%E239586239621%_))))
  (define gx#core-expand-call%
    (lambda (_%stx239478%_)
      (letrec ((_%expand-runtime-call239480%_
                (lambda (_%rator-expr239581%_ _%args239582%_)
                  (##fast-call
                   gx#core-quote-syntax__1
                   (gx#core-cons*
                    '%#call
                    _%rator-expr239581%_
                    (##fast-call
                     gx#stx-map1
                     gx#core-expand-expression
                     _%args239582%_))
                   (##fast-call gx#stx-source _%stx239478%_)))))
        (let* ((_%$%e239481239491%_ _%stx239478%_)
               (_%$%E239483239495%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e239481239491%_)))
               (_%$%E239482239577%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e239481239491%_)
                      (let ((_%$%e239484239499%_
                             (##fast-call gx#syntax-e _%$%e239481239491%_)))
                        (let ((_%$%hd239485239502%_
                               (##car _%$%e239484239499%_))
                              (_%$%tl239486239504%_
                               (##cdr _%$%e239484239499%_)))
                          (if (##fast-call gx#stx-pair? _%$%tl239486239504%_)
                              (let ((_%$%e239487239507%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl239486239504%_)))
                                (let ((_%$%hd239488239510%_
                                       (##car _%$%e239487239507%_))
                                      (_%$%tl239489239512%_
                                       (##cdr _%$%e239487239507%_)))
                                  (let* ((_%rator239515%_ _%$%hd239488239510%_)
                                         (_%args239517%_ _%$%tl239489239512%_))
                                    (if (##fast-call
                                         gx#stx-list?
                                         _%args239517%_)
                                        (let* ((_%rator-expr239519%_
                                                (##fast-call
                                                 gx#core-expand-expression
                                                 _%rator239515%_))
                                               (_%$%e239520239530%_
                                                _%rator-expr239519%_)
                                               (_%$%E239522239534%_
                                                (lambda ()
                                                  (_%expand-runtime-call239480%_
                                                   _%rator-expr239519%_
                                                   _%args239517%_)))
                                               (_%$%E239521239573%_
                                                (lambda ()
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%e239520239530%_)
                                                      (let ((_%$%e239523239538%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%e239520239530%_)))
                                                        (let ((_%$%hd239524239541%_
                                                               (##car _%$%e239523239538%_))
                                                              (_%$%tl239525239543%_
                                                               (##cdr _%$%e239523239538%_)))
                                                          (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#identifier?
                            _%$%hd239524239541%_)
                           (##fast-call
                            gx#core-identifier=?
                            _%$%hd239524239541%_
                            '%#ref))
                      (if (##fast-call gx#stx-pair? _%$%tl239525239543%_)
                          (let ((_%$%e239526239546%_
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%tl239525239543%_)))
                            (let ((_%$%hd239527239549%_
                                   (##car _%$%e239526239546%_))
                                  (_%$%tl239528239551%_
                                   (##cdr _%$%e239526239546%_)))
                              (let ((_%id239554%_ _%$%hd239527239549%_))
                                (if (##fast-call
                                     gx#stx-null?
                                     _%$%tl239528239551%_)
                                    (let ((_%$e239556%_
                                           (##fast-call
                                            gx#resolve-identifier__0
                                            _%id239554%_)))
                                      (if _%$e239556%_
                                          (let ((_%bind239559%_ _%$e239556%_))
                                            (let _%again239561%_ ((_%bind239563%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%bind239559%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ((_%$e239565%_
                                                     (if (##structure-instance-of?
                                                          _%bind239563%_
                                                          'gx#runtime-binding::t)
                                                         (##unchecked-structure-ref
                                                          _%bind239563%_
                                                          '6
                                                          '#f
                                                          '#f)
                                                         '#f)))
                                                (if _%$e239565%_
                                                    (let ((_%macro239568%_
                                                           _%$e239565%_))
                                                      (##fast-call
                                                       gx#core-expand-expression
                                                       (##fast-call
                                                        gx#stx-wrap-source
                                                        (cons _%macro239568%_
                                                              _%args239517%_)
                                                        (##fast-call
                                                         gx#stx-source
                                                         _%stx239478%_))))
                                                    (if (##structure-direct-instance-of?
                                                         _%bind239563%_
                                                         'gx#import-binding::t)
                                                        (_%again239561%_
                                                         (##unchecked-structure-ref
                                                          _%bind239563%_
                                                          '5
                                                          '#f
                                                          '#f))
                                                        (_%expand-runtime-call239480%_
                                                         _%rator-expr239519%_
                                                         _%args239517%_))))))
                                          (_%expand-runtime-call239480%_
                                           _%rator-expr239519%_
                                           _%args239517%_)))
                                    (_%$%E239522239534%_)))))
                          (_%$%E239522239534%_))
                      (_%$%E239522239534%_))))
              (_%$%E239522239534%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (_%$%E239521239573%_))
                                        (_%$%E239483239495%_)))))
                              (_%$%E239483239495%_))))
                      (_%$%E239483239495%_)))))
          (_%$%E239482239577%_)))))
  (define gx#core-expand-if%
    (lambda (_%stx239411%_)
      (let* ((_%$%e239412239428%_ _%stx239411%_)
             (_%$%E239414239432%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239412239428%_)))
             (_%$%E239413239474%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239412239428%_)
                    (let ((_%$%e239415239436%_
                           (##fast-call gx#syntax-e _%$%e239412239428%_)))
                      (let ((_%$%hd239416239439%_ (##car _%$%e239415239436%_))
                            (_%$%tl239417239441%_ (##cdr _%$%e239415239436%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239417239441%_)
                            (let ((_%$%e239418239444%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239417239441%_)))
                              (let ((_%$%hd239419239447%_
                                     (##car _%$%e239418239444%_))
                                    (_%$%tl239420239449%_
                                     (##cdr _%$%e239418239444%_)))
                                (let ((_%test239452%_ _%$%hd239419239447%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl239420239449%_)
                                      (let ((_%$%e239421239454%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl239420239449%_)))
                                        (let ((_%$%hd239422239457%_
                                               (##car _%$%e239421239454%_))
                                              (_%$%tl239423239459%_
                                               (##cdr _%$%e239421239454%_)))
                                          (let ((_%K239462%_
                                                 _%$%hd239422239457%_))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl239423239459%_)
                                                (let ((_%$%e239424239464%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl239423239459%_)))
                                                  (let ((_%$%hd239425239467%_
                                                         (##car _%$%e239424239464%_))
                                                        (_%$%tl239426239469%_
                                                         (##cdr _%$%e239424239464%_)))
                                                    (let ((_%E239472%_
                                                           _%$%hd239425239467%_))
                                                      (if (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl239426239469%_)
                                                          (##fast-call
                                                           gx#core-quote-syntax__1
                                                           (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#core-quote-syntax__0
                          '%#if)
                         (cons (##fast-call
                                gx#core-expand-expression
                                _%test239452%_)
                               (cons (##fast-call
                                      gx#core-expand-expression
                                      _%K239462%_)
                                     (cons (##fast-call
                                            gx#core-expand-expression
                                            _%E239472%_)
                                           '()))))
                   (##fast-call gx#stx-source _%stx239411%_))
                  (_%$%E239414239432%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E239414239432%_)))))
                                      (_%$%E239414239432%_)))))
                            (_%$%E239414239432%_))))
                    (_%$%E239414239432%_)))))
        (_%$%E239413239474%_))))
  (define gx#core-expand-ref%
    (lambda (_%stx239370%_)
      (let* ((_%$%e239371239381%_ _%stx239370%_)
             (_%$%E239373239385%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239371239381%_)))
             (_%$%E239372239407%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239371239381%_)
                    (let ((_%$%e239374239389%_
                           (##fast-call gx#syntax-e _%$%e239371239381%_)))
                      (let ((_%$%hd239375239392%_ (##car _%$%e239374239389%_))
                            (_%$%tl239376239394%_ (##cdr _%$%e239374239389%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239376239394%_)
                            (let ((_%$%e239377239397%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239376239394%_)))
                              (let ((_%$%hd239378239400%_
                                     (##car _%$%e239377239397%_))
                                    (_%$%tl239379239402%_
                                     (##cdr _%$%e239377239397%_)))
                                (let ((_%id239405%_ _%$%hd239378239400%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl239379239402%_)
                                      (if (##fast-call
                                           gx#identifier?
                                           _%id239405%_)
                                          (##fast-call
                                           gx#core-quote-syntax__1
                                           (cons (##fast-call
                                                  gx#core-quote-syntax__0
                                                  '%#ref)
                                                 (cons (gx#core-quote-runtime-ref
                                                        _%id239405%_
                                                        _%stx239370%_)
                                                       '()))
                                           (##fast-call
                                            gx#stx-source
                                            _%stx239370%_))
                                          (_%$%E239373239385%_))
                                      (_%$%E239373239385%_)))))
                            (_%$%E239373239385%_))))
                    (_%$%E239373239385%_)))))
        (_%$%E239372239407%_))))
  (define gx#core-expand-setq%
    (lambda (_%stx239274%_)
      (let* ((_%$%e239275239288%_ _%stx239274%_)
             (_%$%E239277239292%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239275239288%_)))
             (_%$%E239276239366%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239275239288%_)
                    (let ((_%$%e239278239296%_
                           (##fast-call gx#syntax-e _%$%e239275239288%_)))
                      (let ((_%$%hd239279239299%_ (##car _%$%e239278239296%_))
                            (_%$%tl239280239301%_ (##cdr _%$%e239278239296%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239280239301%_)
                            (let ((_%$%e239281239304%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239280239301%_)))
                              (let ((_%$%hd239282239307%_
                                     (##car _%$%e239281239304%_))
                                    (_%$%tl239283239309%_
                                     (##cdr _%$%e239281239304%_)))
                                (let ((_%id239312%_ _%$%hd239282239307%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl239283239309%_)
                                      (let ((_%$%e239284239314%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl239283239309%_)))
                                        (let ((_%$%hd239285239317%_
                                               (##car _%$%e239284239314%_))
                                              (_%$%tl239286239319%_
                                               (##cdr _%$%e239284239314%_)))
                                          (let ((_%expr239322%_
                                                 _%$%hd239285239317%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl239286239319%_)
                                                (if (##fast-call
                                                     gx#identifier?
                                                     _%id239312%_)
                                                    (let* ((_%bind239324%_
                                                            (##fast-call
                                                             gx#resolve-identifier__0
                                                             _%id239312%_))
                                                           (_%type239326%_
                                                            (if (##structure-instance-of?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%bind239324%_
                         'gx#runtime-binding::t)
                        (##unchecked-structure-ref _%bind239324%_ '5 '#f '#f)
                        '#f))
                   (_%check239328%_
                    (if _%type239326%_
                        (##fast-call
                         method-ref
                         _%type239326%_
                         ':check-assignment)
                        '#f))
                   (_%module?239330%_
                    (##structure-instance-of?
                     _%bind239324%_
                     'gx#module-binding::t))
                   (_%own?239348%_
                    (if _%module?239330%_
                        (eq? (##unchecked-structure-ref
                              _%bind239324%_
                              '8
                              '#f
                              '#f)
                             (##fast-call gx#core-context-top__0))
                        '#f)))
              (if (or (##structure-instance-of?
                       _%bind239324%_
                       'gx#extern-binding::t)
                      (if _%bind239324%_
                          '#f
                          (##fast-call
                           gx#core-extern-symbol?
                           (##fast-call gx#stx-e _%id239312%_))))
                  (gx#raise-syntax-error
                   '#f
                   '"Cannot assign an extern binding"
                   _%stx239274%_
                   _%id239312%_)
                  (if (and _%module?239330%_
                           (if _%own?239348%_
                               '#f
                               (not (##unchecked-structure-ref
                                     _%bind239324%_
                                     '7
                                     '#f
                                     '#f))))
                      (gx#raise-syntax-error
                       '#f
                       '"Cannot assign an imported binding without a set! in its defining module"
                       _%stx239274%_
                       _%id239312%_)
                      (if (and _%module?239330%_
                               (if _%own?239348%_ '#f (not _%check239328%_)))
                          (gx#raise-syntax-error
                           '#f
                           '"Imported assignment requires a declared binding type; use a setter from the defining module"
                           _%stx239274%_
                           _%id239312%_)
                          '#!void)))
              (let* ((_%target239357%_
                      (gx#core-quote-runtime-ref _%id239312%_ _%stx239274%_))
                     (_%guard239359%_
                      (if (##structure-instance-of?
                           _%bind239324%_
                           'gx#local-binding::t)
                          (if (##unchecked-structure-ref
                               _%bind239324%_
                               '4
                               '#f
                               '#f)
                              (##fast-call
                               pgetq__0
                               'check-assignment:
                               (##unchecked-structure-ref
                                _%bind239324%_
                                '4
                                '#f
                                '#f))
                              '#f)
                          '#f))
                     (_%value239361%_
                      (if _%guard239359%_
                          (gx#core-list '%#call _%guard239359%_ _%expr239322%_)
                          _%expr239322%_))
                     (_%rhs239363%_
                      (##fast-call
                       gx#core-expand-expression
                       (if _%check239328%_
                           (_%check239328%_
                            _%type239326%_
                            _%id239312%_
                            _%value239361%_)
                           _%value239361%_))))
                (if (##structure-instance-of?
                     _%bind239324%_
                     'gx#runtime-binding::t)
                    (##unchecked-structure-set! _%bind239324%_ '#t '7 '#f '#f)
                    '#!void)
                (##fast-call
                 gx#core-quote-syntax__1
                 (cons (##fast-call gx#core-quote-syntax__0 '%#set!)
                       (cons _%target239357%_ (cons _%rhs239363%_ '())))
                 (##fast-call gx#stx-source _%stx239274%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E239277239292%_))
                                                (_%$%E239277239292%_)))))
                                      (_%$%E239277239292%_)))))
                            (_%$%E239277239292%_))))
                    (_%$%E239277239292%_)))))
        (_%$%E239276239366%_))))
  (define gx#macro-expand-extern
    (lambda (_%stx239119%_)
      (letrec ((_%generate239121%_
                (lambda (_%body239151%_)
                  (let _%lp239153%_ ((_%rest239155%_ _%body239151%_)
                                     (_%ns239156%_
                                      (##fast-call
                                       gx#core-context-namespace__0))
                                     (_%r239157%_ '()))
                    (let* ((_%$%e239158239173%_ _%rest239155%_)
                           (_%$%E239171239177%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid syntax-case clause"
                               _%$%e239158239173%_)))
                           (_%$%E239167239181%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-null?
                                   _%$%e239158239173%_)
                                  (reverse _%r239157%_)
                                  (_%$%E239171239177%_))))
                           (_%$%E239160239238%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%e239158239173%_)
                                  (let ((_%$%e239168239185%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%e239158239173%_)))
                                    (let ((_%$%hd239169239188%_
                                           (##car _%$%e239168239185%_))
                                          (_%$%tl239170239190%_
                                           (##cdr _%$%e239168239185%_)))
                                      (let* ((_%hd239193%_
                                              _%$%hd239169239188%_)
                                             (_%rest239195%_
                                              _%$%tl239170239190%_))
                                        (if (##fast-call
                                             gx#identifier?
                                             _%hd239193%_)
                                            (_%lp239153%_
                                             _%rest239195%_
                                             _%ns239156%_
                                             (cons (cons _%hd239193%_
                                                         (cons (if _%ns239156%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#stx-identifier
                            _%hd239193%_
                            _%ns239156%_
                            '"#"
                            _%hd239193%_)
                           _%hd239193%_)
                       '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%r239157%_))
                                            (let* ((_%$%e239196239206%_
                                                    _%hd239193%_)
                                                   (_%$%E239198239210%_
                                                    (lambda ()
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid syntax-case clause"
                                                       _%$%e239196239206%_)))
                                                   (_%$%E239197239234%_
                                                    (lambda ()
                                                      (if (##fast-call
                                                           gx#stx-pair?
                                                           _%$%e239196239206%_)
                                                          (let ((_%$%e239199239214%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#syntax-e _%$%e239196239206%_)))
                    (let ((_%$%hd239200239217%_ (##car _%$%e239199239214%_))
                          (_%$%tl239201239219%_ (##cdr _%$%e239199239214%_)))
                      (let ((_%id239222%_ _%$%hd239200239217%_))
                        (if (##fast-call gx#stx-pair? _%$%tl239201239219%_)
                            (let ((_%$%e239202239224%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239201239219%_)))
                              (let ((_%$%hd239203239227%_
                                     (##car _%$%e239202239224%_))
                                    (_%$%tl239204239229%_
                                     (##cdr _%$%e239202239224%_)))
                                (let ((_%eid239232%_ _%$%hd239203239227%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl239204239229%_)
                                      (if (and (##fast-call
                                                gx#identifier?
                                                _%id239222%_)
                                               (##fast-call
                                                gx#identifier?
                                                _%eid239232%_))
                                          (_%lp239153%_
                                           _%rest239195%_
                                           _%ns239156%_
                                           (cons (cons _%id239222%_
                                                       (cons _%eid239232%_
                                                             '()))
                                                 _%r239157%_))
                                          (_%$%E239198239210%_))
                                      (_%$%E239198239210%_)))))
                            (_%$%E239198239210%_)))))
                  (_%$%E239198239210%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%E239197239234%_))))))
                                  (_%$%E239167239181%_))))
                           (_%$%E239159239270%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%e239158239173%_)
                                  (let ((_%$%e239161239242%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%e239158239173%_)))
                                    (let ((_%$%hd239162239245%_
                                           (##car _%$%e239161239242%_))
                                          (_%$%tl239163239247%_
                                           (##cdr _%$%e239161239242%_)))
                                      (if (eq? (##fast-call
                                                gx#stx-e
                                                _%$%hd239162239245%_)
                                               'namespace:)
                                          (if (##fast-call
                                               gx#stx-pair?
                                               _%$%tl239163239247%_)
                                              (let ((_%$%e239164239250%_
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl239163239247%_)))
                                                (let ((_%$%hd239165239253%_
                                                       (##car _%$%e239164239250%_))
                                                      (_%$%tl239166239255%_
                                                       (##cdr _%$%e239164239250%_)))
                                                  (let* ((_%ns239258%_
                                                          _%$%hd239165239253%_)
                                                         (_%rest239260%_
                                                          _%$%tl239166239255%_)
                                                         (_%ns239268%_
                                                          (if (##fast-call
                                                               gx#identifier?
                                                               _%ns239258%_)
                                                              (symbol->string
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%ns239258%_))
                                                              (if (or (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               gx#stx-string?
                               _%ns239258%_)
                              (##fast-call gx#stx-false? _%ns239258%_))
                          (##fast-call gx#stx-e _%ns239258%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; extern expects namespace identifier"
                           _%stx239119%_
                           _%ns239258%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%lp239153%_
                                                     _%rest239260%_
                                                     _%ns239268%_
                                                     _%r239157%_))))
                                              (_%$%E239160239238%_))
                                          (_%$%E239160239238%_))))
                                  (_%$%E239160239238%_)))))
                      (_%$%E239159239270%_))))))
        (let* ((_%$%e239122239129%_ _%stx239119%_)
               (_%$%E239124239133%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e239122239129%_)))
               (_%$%E239123239147%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e239122239129%_)
                      (let ((_%$%e239125239137%_
                             (##fast-call gx#syntax-e _%$%e239122239129%_)))
                        (let ((_%$%hd239126239140%_
                               (##car _%$%e239125239137%_))
                              (_%$%tl239127239142%_
                               (##cdr _%$%e239125239137%_)))
                          (let ((_%body239145%_ _%$%tl239127239142%_))
                            (if (##fast-call gx#stx-list? _%body239145%_)
                                (##fast-call
                                 gx#core-cons
                                 '%#extern
                                 (_%generate239121%_ _%body239145%_))
                                (_%$%E239124239133%_)))))
                      (_%$%E239124239133%_)))))
          (_%$%E239123239147%_)))))
  (define gx#macro-expand-lambda%
    (lambda (_%stx239076%_)
      (let* ((_%$%e239077239087%_ _%stx239076%_)
             (_%$%E239079239091%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e239077239087%_)))
             (_%$%E239078239115%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e239077239087%_)
                    (let ((_%$%e239080239095%_
                           (##fast-call gx#syntax-e _%$%e239077239087%_)))
                      (let ((_%$%hd239081239098%_ (##car _%$%e239080239095%_))
                            (_%$%tl239082239100%_ (##cdr _%$%e239080239095%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl239082239100%_)
                            (let ((_%$%e239083239103%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl239082239100%_)))
                              (let ((_%$%hd239084239106%_
                                     (##car _%$%e239083239103%_))
                                    (_%$%tl239085239108%_
                                     (##cdr _%$%e239083239103%_)))
                                (let* ((_%hd239111%_ _%$%hd239084239106%_)
                                       (_%body239113%_ _%$%tl239085239108%_))
                                  (if (and (##fast-call
                                            gx#stx-andmap
                                            gx#identifier?
                                            _%hd239111%_)
                                           (##fast-call
                                            gx#stx-list?
                                            _%body239113%_)
                                           (not (##fast-call
                                                 gx#stx-null?
                                                 _%body239113%_)))
                                      (gx#core-cons*
                                       '%#lambda
                                       (##fast-call
                                        gx#stx-map1
                                        identity
                                        _%hd239111%_)
                                       _%body239113%_)
                                      (_%$%E239079239091%_)))))
                            (_%$%E239079239091%_))))
                    (_%$%E239079239091%_)))))
        (_%$%E239078239115%_))))
  (define gx#macro-expand-case-lambda
    (lambda (_%stx239012%_)
      (letrec ((_%generate239014%_
                (lambda (_%clause239044%_)
                  (let* ((_%$%e239045239052%_ _%clause239044%_)
                         (_%$%E239047239056%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; malformed clause"
                             _%stx239012%_
                             _%clause239044%_)))
                         (_%$%E239046239072%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e239045239052%_)
                                (let ((_%$%e239048239060%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e239045239052%_)))
                                  (let ((_%$%hd239049239063%_
                                         (##car _%$%e239048239060%_))
                                        (_%$%tl239050239065%_
                                         (##cdr _%$%e239048239060%_)))
                                    (let* ((_%hd239068%_ _%$%hd239049239063%_)
                                           (_%body239070%_
                                            _%$%tl239050239065%_))
                                      (if (and (##fast-call
                                                gx#stx-andmap
                                                gx#identifier?
                                                _%hd239068%_)
                                               (##fast-call
                                                gx#stx-list?
                                                _%body239070%_)
                                               (not (##fast-call
                                                     gx#stx-null?
                                                     _%body239070%_)))
                                          (##fast-call
                                           gx#stx-wrap-source
                                           (cons (##fast-call
                                                  gx#stx-map1
                                                  identity
                                                  _%hd239068%_)
                                                 _%body239070%_)
                                           (##fast-call
                                            gx#stx-source
                                            _%clause239044%_))
                                          (_%$%E239047239056%_)))))
                                (_%$%E239047239056%_)))))
                    (_%$%E239046239072%_)))))
        (let* ((_%$%e239015239022%_ _%stx239012%_)
               (_%$%E239017239026%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e239015239022%_)))
               (_%$%E239016239040%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e239015239022%_)
                      (let ((_%$%e239018239030%_
                             (##fast-call gx#syntax-e _%$%e239015239022%_)))
                        (let ((_%$%hd239019239033%_
                               (##car _%$%e239018239030%_))
                              (_%$%tl239020239035%_
                               (##cdr _%$%e239018239030%_)))
                          (let ((_%clauses239038%_ _%$%tl239020239035%_))
                            (if (##fast-call gx#stx-list? _%clauses239038%_)
                                (##fast-call
                                 gx#core-cons
                                 '%#case-lambda
                                 (##fast-call
                                  gx#stx-map1
                                  _%generate239014%_
                                  _%clauses239038%_))
                                (_%$%E239017239026%_)))))
                      (_%$%E239017239026%_)))))
          (_%$%E239016239040%_)))))
  (define gx#macro-expand-let-values__%
    (lambda (_%stx238869%_ _%form238870%_)
      (letrec ((_%generate238872%_
                (lambda (_%bind238915%_)
                  (let* ((_%$%e238916238936%_ _%bind238915%_)
                         (_%$%E238925238940%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; malformed binding"
                             _%stx238869%_
                             _%bind238915%_)))
                         (_%$%E238918238974%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238916238936%_)
                                (let ((_%$%e238926238944%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238916238936%_)))
                                  (let ((_%$%hd238927238947%_
                                         (##car _%$%e238926238944%_))
                                        (_%$%tl238928238949%_
                                         (##cdr _%$%e238926238944%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%hd238927238947%_)
                                        (let ((_%$%e238932238952%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%hd238927238947%_)))
                                          (let ((_%$%hd238933238955%_
                                                 (##car _%$%e238932238952%_))
                                                (_%$%tl238934238957%_
                                                 (##cdr _%$%e238932238952%_)))
                                            (let ((_%id238960%_
                                                   _%$%hd238933238955%_))
                                              (if (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl238934238957%_)
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl238928238949%_)
                                                      (let ((_%$%e238929238962%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%tl238928238949%_)))
                                                        (let ((_%$%hd238930238965%_
                                                               (##car _%$%e238929238962%_))
                                                              (_%$%tl238931238967%_
                                                               (##cdr _%$%e238929238962%_)))
                                                          (let* ((_%expr238970%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd238930238965%_)
                         (_%props238972%_ _%$%tl238931238967%_))
                    (if (and (##fast-call gx#identifier? _%id238960%_)
                             (##fast-call gx#stx-plist?__0 _%props238972%_))
                        (cons (cons _%id238960%_ '())
                              (cons _%expr238970%_ _%props238972%_))
                        (_%$%E238925238940%_)))))
              (_%$%E238925238940%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E238925238940%_)))))
                                        (_%$%E238925238940%_))))
                                (_%$%E238925238940%_))))
                         (_%$%E238917238998%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238916238936%_)
                                (let ((_%$%e238919238978%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238916238936%_)))
                                  (let ((_%$%hd238920238981%_
                                         (##car _%$%e238919238978%_))
                                        (_%$%tl238921238983%_
                                         (##cdr _%$%e238919238978%_)))
                                    (let ((_%ids238986%_ _%$%hd238920238981%_))
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%tl238921238983%_)
                                          (let ((_%$%e238922238988%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%tl238921238983%_)))
                                            (let ((_%$%hd238923238991%_
                                                   (##car _%$%e238922238988%_))
                                                  (_%$%tl238924238993%_
                                                   (##cdr _%$%e238922238988%_)))
                                              (let ((_%expr238996%_
                                                     _%$%hd238923238991%_))
                                                (if (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl238924238993%_)
                                                    (if (##fast-call
                                                         gx#stx-andmap
                                                         gx#identifier?
                                                         _%ids238986%_)
                                                        (cons (##fast-call
                                                               gx#stx-map1
                                                               identity
                                                               _%ids238986%_)
                                                              (cons _%expr238996%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (_%$%E238918238974%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E238918238974%_)))))
                                          (_%$%E238918238974%_)))))
                                (_%$%E238918238974%_)))))
                    (_%$%E238917238998%_)))))
        (let* ((_%$%e238873238883%_ _%stx238869%_)
               (_%$%E238875238887%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e238873238883%_)))
               (_%$%E238874238911%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e238873238883%_)
                      (let ((_%$%e238876238891%_
                             (##fast-call gx#syntax-e _%$%e238873238883%_)))
                        (let ((_%$%hd238877238894%_
                               (##car _%$%e238876238891%_))
                              (_%$%tl238878238896%_
                               (##cdr _%$%e238876238891%_)))
                          (if (##fast-call gx#stx-pair? _%$%tl238878238896%_)
                              (let ((_%$%e238879238899%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl238878238896%_)))
                                (let ((_%$%hd238880238902%_
                                       (##car _%$%e238879238899%_))
                                      (_%$%tl238881238904%_
                                       (##cdr _%$%e238879238899%_)))
                                  (let* ((_%hd238907%_ _%$%hd238880238902%_)
                                         (_%body238909%_ _%$%tl238881238904%_))
                                    (if (and (##fast-call
                                              gx#stx-list?
                                              _%hd238907%_)
                                             (##fast-call
                                              gx#stx-list?
                                              _%body238909%_)
                                             (not (##fast-call
                                                   gx#stx-null?
                                                   _%body238909%_)))
                                        (gx#core-cons*
                                         _%form238870%_
                                         (##fast-call
                                          gx#stx-map1
                                          _%generate238872%_
                                          _%hd238907%_)
                                         _%body238909%_)
                                        (_%$%E238875238887%_)))))
                              (_%$%E238875238887%_))))
                      (_%$%E238875238887%_)))))
          (_%$%E238874238911%_)))))
  (define gx#macro-expand-let-values__0
    (lambda (_%stx239005%_)
      (let ((_%form239007%_ '%#let-values))
        (gx#macro-expand-let-values__% _%stx239005%_ _%form239007%_))))
  (define gx#macro-expand-let-values
    (lambda (_g242021_ #!optional (_g242022_ '#!missing-argument))
      (cond ((##eq? _g242022_ '#!missing-argument)
             (gx#macro-expand-let-values__0 _g242021_))
            (else (gx#macro-expand-let-values__% _g242021_ _g242022_)))))
  (define gx#macro-expand-letrec-values
    (lambda (_%stx238866%_)
      (gx#macro-expand-let-values__% _%stx238866%_ '%#letrec-values)))
  (define gx#macro-expand-letrec*-values
    (lambda (_%stx238864%_)
      (gx#macro-expand-let-values__% _%stx238864%_ '%#letrec*-values)))
  (define gx#macro-expand-if
    (lambda (_%stx238755%_)
      (let* ((_%$%e238756238782%_ _%stx238755%_)
             (_%$%E238768238786%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e238756238782%_)))
             (_%$%E238758238828%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238756238782%_)
                    (let ((_%$%e238769238790%_
                           (##fast-call gx#syntax-e _%$%e238756238782%_)))
                      (let ((_%$%hd238770238793%_ (##car _%$%e238769238790%_))
                            (_%$%tl238771238795%_ (##cdr _%$%e238769238790%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl238771238795%_)
                            (let ((_%$%e238772238798%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238771238795%_)))
                              (let ((_%$%hd238773238801%_
                                     (##car _%$%e238772238798%_))
                                    (_%$%tl238774238803%_
                                     (##cdr _%$%e238772238798%_)))
                                (let ((_%test238806%_ _%$%hd238773238801%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl238774238803%_)
                                      (let ((_%$%e238775238808%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl238774238803%_)))
                                        (let ((_%$%hd238776238811%_
                                               (##car _%$%e238775238808%_))
                                              (_%$%tl238777238813%_
                                               (##cdr _%$%e238775238808%_)))
                                          (let ((_%K238816%_
                                                 _%$%hd238776238811%_))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl238777238813%_)
                                                (let ((_%$%e238778238818%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl238777238813%_)))
                                                  (let ((_%$%hd238779238821%_
                                                         (##car _%$%e238778238818%_))
                                                        (_%$%tl238780238823%_
                                                         (##cdr _%$%e238778238818%_)))
                                                    (let ((_%E238826%_
                                                           _%$%hd238779238821%_))
                                                      (if (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl238780238823%_)
                                                          (gx#core-list
                                                           '%#if
                                                           _%test238806%_
                                                           _%K238816%_
                                                           _%E238826%_)
                                                          (_%$%E238768238786%_)))))
                                                (_%$%E238768238786%_)))))
                                      (_%$%E238768238786%_)))))
                            (_%$%E238768238786%_))))
                    (_%$%E238768238786%_))))
             (_%$%E238757238860%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238756238782%_)
                    (let ((_%$%e238759238832%_
                           (##fast-call gx#syntax-e _%$%e238756238782%_)))
                      (let ((_%$%hd238760238835%_ (##car _%$%e238759238832%_))
                            (_%$%tl238761238837%_ (##cdr _%$%e238759238832%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl238761238837%_)
                            (let ((_%$%e238762238840%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238761238837%_)))
                              (let ((_%$%hd238763238843%_
                                     (##car _%$%e238762238840%_))
                                    (_%$%tl238764238845%_
                                     (##cdr _%$%e238762238840%_)))
                                (let ((_%test238848%_ _%$%hd238763238843%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl238764238845%_)
                                      (let ((_%$%e238765238850%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl238764238845%_)))
                                        (let ((_%$%hd238766238853%_
                                               (##car _%$%e238765238850%_))
                                              (_%$%tl238767238855%_
                                               (##cdr _%$%e238765238850%_)))
                                          (let ((_%K238858%_
                                                 _%$%hd238766238853%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl238767238855%_)
                                                (gx#core-list
                                                 '%#if
                                                 _%test238848%_
                                                 _%K238858%_
                                                 '#!void)
                                                (_%$%E238758238828%_)))))
                                      (_%$%E238758238828%_)))))
                            (_%$%E238758238828%_))))
                    (_%$%E238758238828%_)))))
        (_%$%E238757238860%_))))
  (define gx#free-identifier=?
    (lambda (_%xid238752%_ _%yid238753%_)
      (gx#compile-resolved-identifier=?
       _%xid238752%_
       _%yid238753%_
       (##fast-call gx#resolve-identifier__0 _%xid238752%_)
       (##fast-call gx#resolve-identifier__0 _%yid238753%_))))
  (define gx#compile-resolved-identifier=?
    (lambda (_%xid238738%_ _%yid238739%_ _%xe238740%_ _%ye238741%_)
      (if (and _%xe238740%_ _%ye238741%_)
          (let ((_%$e238744%_ (eq? _%xe238740%_ _%ye238741%_)))
            (if _%$e238744%_
                _%$e238744%_
                (if (##structure-instance-of? _%xe238740%_ 'gx#binding::t)
                    (if (##structure-instance-of? _%ye238741%_ 'gx#binding::t)
                        (eq? (##unchecked-structure-ref
                              _%xe238740%_
                              '1
                              '#f
                              '#f)
                             (##unchecked-structure-ref
                              _%ye238741%_
                              '1
                              '#f
                              '#f))
                        '#f)
                    '#f)))
          (if (or _%xe238740%_ _%ye238741%_)
              '#f
              (##fast-call gx#stx-eq? _%xid238738%_ _%yid238739%_)))))
  (define gx#bound-identifier=?
    (lambda (_%xid238719%_ _%yid238720%_)
      (letrec ((_%context238722%_
                (lambda (_%e238736%_)
                  (if (##structure-direct-instance-of?
                       _%e238736%_
                       'gx#syntax-quote::t)
                      (##unchecked-structure-ref _%e238736%_ '3 '#f '#f)
                      (gx#current-expander-context))))
               (_%marks238723%_
                (lambda (_%e238731%_)
                  (if (symbol? _%e238731%_)
                      '()
                      (if (##structure-direct-instance-of?
                           _%e238731%_
                           'gx#identifier-wrap::t)
                          (##unchecked-structure-ref _%e238731%_ '3 '#f '#f)
                          (##unchecked-structure-ref
                           _%e238731%_
                           '4
                           '#f
                           '#f)))))
               (_%unwrap238724%_
                (lambda (_%e238729%_)
                  (if (symbol? _%e238729%_)
                      _%e238729%_
                      (##fast-call gx#syntax-local-unwrap _%e238729%_)))))
        (let ((_%x238726%_ (_%unwrap238724%_ _%xid238719%_))
              (_%y238727%_ (_%unwrap238724%_ _%yid238720%_)))
          (if (##fast-call gx#stx-eq? _%x238726%_ _%y238727%_)
              (if (eq? (_%context238722%_ _%x238726%_)
                       (_%context238722%_ _%y238727%_))
                  (equal? (_%marks238723%_ _%x238726%_)
                          (_%marks238723%_ _%y238727%_))
                  '#f)
              '#f)))))
  (define gx#underscore?
    (lambda (_%stx238717%_)
      (if (##fast-call gx#identifier? _%stx238717%_)
          (##fast-call gx#core-identifier=? _%stx238717%_ '_)
          '#f)))
  (define gx#ellipsis?
    (lambda (_%stx238715%_)
      (if (##fast-call gx#identifier? _%stx238715%_)
          (##fast-call gx#core-identifier=? _%stx238715%_ '...)
          '#f)))
  (define gx#check-duplicate-identifiers__%
    (lambda (_%stx238658%_ _%where238659%_)
      (let _%lp238661%_ ((_%rest238663%_
                          (##fast-call gx#syntax->list _%stx238658%_)))
        (let* ((_%$%rest238664238672%_ _%rest238663%_)
               (_%$%else238666238680%_ (lambda () '#t))
               (_%$%K238668238693%_
                (lambda (_%rest238683%_ _%hd238684%_)
                  (if (##fast-call gx#identifier? _%hd238684%_)
                      (if (##fast-call
                           find
                           (lambda (_%$%g238686238688%_)
                             (gx#bound-identifier=?
                              _%$%g238686238688%_
                              _%hd238684%_))
                           _%rest238683%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Duplicate identifier"
                           _%where238659%_
                           _%hd238684%_)
                          (_%lp238661%_ _%rest238683%_))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad identifier"
                       _%where238659%_
                       _%hd238684%_)))))
          (if (pair? _%$%rest238664238672%_)
              (let ((_%$%hd238669238696%_ (##car _%$%rest238664238672%_))
                    (_%$%tl238670238698%_ (##cdr _%$%rest238664238672%_)))
                (let* ((_%hd238701%_ _%$%hd238669238696%_)
                       (_%rest238703%_ _%$%tl238670238698%_))
                  (_%$%K238668238693%_ _%rest238703%_ _%hd238701%_)))
              (_%$%else238666238680%_))))))
  (define gx#check-duplicate-identifiers__0
    (lambda (_%stx238708%_)
      (let ((_%where238710%_ _%stx238708%_))
        (gx#check-duplicate-identifiers__% _%stx238708%_ _%where238710%_))))
  (define gx#check-duplicate-identifiers
    (lambda (_g242023_ #!optional (_g242024_ '#!missing-argument))
      (cond ((##eq? _g242024_ '#!missing-argument)
             (gx#check-duplicate-identifiers__0 _g242023_))
            (else (gx#check-duplicate-identifiers__% _g242023_ _g242024_)))))
  (define gx#core-bind-values?
    (lambda (_%stx238650%_)
      (##fast-call
       gx#stx-andmap
       (lambda (_%x238652%_)
         (let ((_%$e238654%_ (##fast-call gx#identifier? _%x238652%_)))
           (if _%$e238654%_
               _%$e238654%_
               (##fast-call gx#stx-false? _%x238652%_))))
       _%stx238650%_)))
  (define gx#core-bind-values!__%
    (lambda (_%stx238614%_ _%rebind?238615%_ _%phi238616%_ _%ctx238617%_)
      (##fast-call
       gx#stx-for-each1
       (lambda (_%id238619%_)
         (if (##fast-call gx#identifier? _%id238619%_)
             (gx#core-bind-runtime!__%
              _%id238619%_
              _%rebind?238615%_
              _%phi238616%_
              _%ctx238617%_)
             '#!void))
       _%stx238614%_)))
  (define gx#core-bind-values!__0
    (lambda (_%stx238624%_)
      (let* ((_%rebind?238626%_ '#f)
             (_%phi238628%_ (gx#current-expander-phi))
             (_%ctx238630%_ (gx#current-expander-context)))
        (gx#core-bind-values!__%
         _%stx238624%_
         _%rebind?238626%_
         _%phi238628%_
         _%ctx238630%_))))
  (define gx#core-bind-values!__1
    (lambda (_%stx238632%_ _%rebind?238633%_)
      (let* ((_%phi238635%_ (gx#current-expander-phi))
             (_%ctx238637%_ (gx#current-expander-context)))
        (gx#core-bind-values!__%
         _%stx238632%_
         _%rebind?238633%_
         _%phi238635%_
         _%ctx238637%_))))
  (define gx#core-bind-values!__2
    (lambda (_%stx238639%_ _%rebind?238640%_ _%phi238641%_)
      (let ((_%ctx238643%_ (gx#current-expander-context)))
        (gx#core-bind-values!__%
         _%stx238639%_
         _%rebind?238640%_
         _%phi238641%_
         _%ctx238643%_))))
  (define gx#core-bind-values!
    (lambda (_g242025_
             #!optional
             (_g242026_ '#!missing-argument)
             (_g242027_ '#!missing-argument)
             (_g242028_ '#!missing-argument))
      (cond ((##eq? _g242026_ '#!missing-argument)
             (gx#core-bind-values!__0 _g242025_))
            ((##eq? _g242027_ '#!missing-argument)
             (gx#core-bind-values!__1 _g242025_ _g242026_))
            ((##eq? _g242028_ '#!missing-argument)
             (gx#core-bind-values!__2 _g242025_ _g242026_ _g242027_))
            (else
             (gx#core-bind-values!__%
              _g242025_
              _g242026_
              _g242027_
              _g242028_)))))
  (define gx#core-quote-bind-values
    (lambda (_%stx238609%_)
      (##fast-call
       gx#stx-map1
       (lambda (_%x238611%_)
         (if (##fast-call gx#identifier? _%x238611%_)
             (##fast-call gx#core-quote-syntax__0 _%x238611%_)
             '#f))
       _%stx238609%_)))
  (define gx#core-runtime-ref?
    (lambda (_%stx238602%_)
      (if (##fast-call gx#identifier? _%stx238602%_)
          (let* ((_%bind238604%_
                  (##fast-call gx#resolve-identifier__0 _%stx238602%_))
                 (_%$e238606%_ (not _%bind238604%_)))
            (if _%$e238606%_
                _%$e238606%_
                (##structure-instance-of?
                 _%bind238604%_
                 'gx#runtime-binding::t)))
          '#f)))
  (define gx#core-quote-runtime-ref
    (lambda (_%id238581%_ _%form238582%_)
      (let* ((_%sealed238584%_
              (##fast-call gx#sealed-syntax-unwrap _%id238581%_))
             (_%ref238586%_
              (if _%sealed238584%_
                  (##structure
                   gx#syntax-quote::t
                   (##unchecked-structure-ref _%sealed238584%_ '1 '#f '#f)
                   (##unchecked-structure-ref _%sealed238584%_ '2 '#f '#f)
                   (##unchecked-structure-ref _%sealed238584%_ '3 '#f '#f)
                   (##unchecked-structure-ref _%sealed238584%_ '4 '#f '#f)
                   '#f)
                  (##fast-call gx#core-quote-syntax__0 _%id238581%_)))
             (_%phi238588%_ (gx#current-expander-phi))
             (_%bind238593%_
              (##fast-call
               gx#resolve-identifier__1
               (let ((_%$e238590%_ _%sealed238584%_))
                 (if _%$e238590%_ _%$e238590%_ _%ref238586%_))
               _%phi238588%_)))
        (if (##structure-instance-of? _%bind238593%_ 'gx#runtime-binding::t)
            (let ()
              (##unchecked-structure-set!
               _%ref238586%_
               (if (fxzero? _%phi238588%_)
                   _%bind238593%_
                   (cons _%phi238588%_ _%bind238593%_))
               '5
               '#f
               '#f)
              _%ref238586%_)
            (if _%bind238593%_
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; not a runtime binding"
                 _%form238582%_
                 _%id238581%_)
                (if (or (gx#core-context-rebind?__%
                         (##fast-call gx#core-context-top__0))
                        (##fast-call
                         gx#core-extern-symbol?
                         (##fast-call gx#stx-e _%id238581%_)))
                    _%ref238586%_
                    (gx#raise-syntax-error
                     '#f
                     '"Reference to unbound identifier"
                     _%form238582%_
                     _%id238581%_)))))))
  (define gx#core-bind-runtime!__%
    (lambda (_%id238536%_ _%rebind?238537%_ _%phi238538%_ _%ctx238539%_)
      (let* ((_%key238541%_ (##fast-call gx#core-identifier-key _%id238536%_))
             (_%eid238543%_
              (gx#make-binding-id__%
               _%key238541%_
               '#f
               _%phi238538%_
               _%ctx238539%_))
             (_%bind238549%_
              (if (##structure-instance-of?
                   _%ctx238539%_
                   'gx#module-context::t)
                  (let ((__obj241997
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
                     __obj241997
                     _%eid238543%_
                     _%key238541%_
                     _%phi238538%_
                     _%ctx238539%_)
                    __obj241997)
                  (if (##structure-instance-of?
                       _%ctx238539%_
                       'gx#top-context::t)
                      (let ((__obj241996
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
                         __obj241996
                         _%eid238543%_
                         _%key238541%_
                         _%phi238538%_)
                        __obj241996)
                      (if (##structure-instance-of?
                           _%ctx238539%_
                           'gx#local-context::t)
                          (let ((__obj241995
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
                             __obj241995
                             _%eid238543%_
                             _%key238541%_
                             _%phi238538%_)
                            __obj241995)
                          (let ((__obj241994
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
                             __obj241994
                             _%eid238543%_
                             _%key238541%_
                             _%phi238538%_)
                            __obj241994))))))
        (##fast-call
         gx#bind-identifier!__%
         _%id238536%_
         _%bind238549%_
         _%rebind?238537%_
         _%phi238538%_
         _%ctx238539%_))))
  (define gx#core-bind-runtime!__0
    (lambda (_%id238555%_)
      (let* ((_%rebind?238557%_ '#f)
             (_%phi238559%_ (gx#current-expander-phi))
             (_%ctx238561%_ (gx#current-expander-context)))
        (gx#core-bind-runtime!__%
         _%id238555%_
         _%rebind?238557%_
         _%phi238559%_
         _%ctx238561%_))))
  (define gx#core-bind-runtime!__1
    (lambda (_%id238563%_ _%rebind?238564%_)
      (let* ((_%phi238566%_ (gx#current-expander-phi))
             (_%ctx238568%_ (gx#current-expander-context)))
        (gx#core-bind-runtime!__%
         _%id238563%_
         _%rebind?238564%_
         _%phi238566%_
         _%ctx238568%_))))
  (define gx#core-bind-runtime!__2
    (lambda (_%id238570%_ _%rebind?238571%_ _%phi238572%_)
      (let ((_%ctx238574%_ (gx#current-expander-context)))
        (gx#core-bind-runtime!__%
         _%id238570%_
         _%rebind?238571%_
         _%phi238572%_
         _%ctx238574%_))))
  (define gx#core-bind-runtime!
    (lambda (_g242029_
             #!optional
             (_g242030_ '#!missing-argument)
             (_g242031_ '#!missing-argument)
             (_g242032_ '#!missing-argument))
      (cond ((##eq? _g242030_ '#!missing-argument)
             (gx#core-bind-runtime!__0 _g242029_))
            ((##eq? _g242031_ '#!missing-argument)
             (gx#core-bind-runtime!__1 _g242029_ _g242030_))
            ((##eq? _g242032_ '#!missing-argument)
             (gx#core-bind-runtime!__2 _g242029_ _g242030_ _g242031_))
            (else
             (gx#core-bind-runtime!__%
              _g242029_
              _g242030_
              _g242031_
              _g242032_)))))
  (define gx#core-bind-runtime-reference!__%
    (lambda (_%id238488%_
             _%eid238489%_
             _%rebind?238490%_
             _%phi238491%_
             _%ctx238492%_)
      (let* ((_%key238494%_ (##fast-call gx#core-identifier-key _%id238488%_))
             (_%bind238499%_
              (if (##structure-instance-of?
                   _%ctx238492%_
                   'gx#module-context::t)
                  (let ((__obj242000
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
                     __obj242000
                     _%eid238489%_
                     _%key238494%_
                     _%phi238491%_
                     _%ctx238492%_)
                    __obj242000)
                  (if (##structure-instance-of?
                       _%ctx238492%_
                       'gx#top-context::t)
                      (let ((__obj241999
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
                         __obj241999
                         _%eid238489%_
                         _%key238494%_
                         _%phi238491%_)
                        __obj241999)
                      (let ((__obj241998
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
                         __obj241998
                         _%eid238489%_
                         _%key238494%_
                         _%phi238491%_)
                        __obj241998)))))
        (##fast-call
         gx#bind-identifier!__%
         _%id238488%_
         _%bind238499%_
         _%rebind?238490%_
         _%phi238491%_
         _%ctx238492%_))))
  (define gx#core-bind-runtime-reference!__0
    (lambda (_%id238505%_ _%eid238506%_)
      (let* ((_%rebind?238508%_ '#f)
             (_%phi238510%_ (gx#current-expander-phi))
             (_%ctx238512%_ (gx#current-expander-context)))
        (gx#core-bind-runtime-reference!__%
         _%id238505%_
         _%eid238506%_
         _%rebind?238508%_
         _%phi238510%_
         _%ctx238512%_))))
  (define gx#core-bind-runtime-reference!__1
    (lambda (_%id238514%_ _%eid238515%_ _%rebind?238516%_)
      (let* ((_%phi238518%_ (gx#current-expander-phi))
             (_%ctx238520%_ (gx#current-expander-context)))
        (gx#core-bind-runtime-reference!__%
         _%id238514%_
         _%eid238515%_
         _%rebind?238516%_
         _%phi238518%_
         _%ctx238520%_))))
  (define gx#core-bind-runtime-reference!__2
    (lambda (_%id238522%_ _%eid238523%_ _%rebind?238524%_ _%phi238525%_)
      (let ((_%ctx238527%_ (gx#current-expander-context)))
        (gx#core-bind-runtime-reference!__%
         _%id238522%_
         _%eid238523%_
         _%rebind?238524%_
         _%phi238525%_
         _%ctx238527%_))))
  (define gx#core-bind-runtime-reference!
    (lambda (_g242033_
             _g242034_
             #!optional
             (_g242035_ '#!missing-argument)
             (_g242036_ '#!missing-argument)
             (_g242037_ '#!missing-argument))
      (cond ((##eq? _g242035_ '#!missing-argument)
             (gx#core-bind-runtime-reference!__0 _g242033_ _g242034_))
            ((##eq? _g242036_ '#!missing-argument)
             (gx#core-bind-runtime-reference!__1
              _g242033_
              _g242034_
              _g242035_))
            ((##eq? _g242037_ '#!missing-argument)
             (gx#core-bind-runtime-reference!__2
              _g242033_
              _g242034_
              _g242035_
              _g242036_))
            (else
             (gx#core-bind-runtime-reference!__%
              _g242033_
              _g242034_
              _g242035_
              _g242036_
              _g242037_)))))
  (define gx#core-bind-extern!__%
    (lambda (_%id238448%_
             _%eid238449%_
             _%rebind?238450%_
             _%phi238451%_
             _%ctx238452%_)
      (##fast-call
       gx#bind-identifier!__%
       _%id238448%_
       (let ((__obj242001
              (##structure gx#extern-binding::t '#f '#f '#f '#f '#f '#f '#f)))
         (gx#extern-binding:::init!
          __obj242001
          _%eid238449%_
          (##fast-call gx#core-identifier-key _%id238448%_)
          _%phi238451%_)
         __obj242001)
       _%rebind?238450%_
       _%phi238451%_
       _%ctx238452%_)))
  (define gx#core-bind-extern!__0
    (lambda (_%id238457%_ _%eid238458%_)
      (let* ((_%rebind?238460%_ '#f)
             (_%phi238462%_ (gx#current-expander-phi))
             (_%ctx238464%_ (gx#current-expander-context)))
        (gx#core-bind-extern!__%
         _%id238457%_
         _%eid238458%_
         _%rebind?238460%_
         _%phi238462%_
         _%ctx238464%_))))
  (define gx#core-bind-extern!__1
    (lambda (_%id238466%_ _%eid238467%_ _%rebind?238468%_)
      (let* ((_%phi238470%_ (gx#current-expander-phi))
             (_%ctx238472%_ (gx#current-expander-context)))
        (gx#core-bind-extern!__%
         _%id238466%_
         _%eid238467%_
         _%rebind?238468%_
         _%phi238470%_
         _%ctx238472%_))))
  (define gx#core-bind-extern!__2
    (lambda (_%id238474%_ _%eid238475%_ _%rebind?238476%_ _%phi238477%_)
      (let ((_%ctx238479%_ (gx#current-expander-context)))
        (gx#core-bind-extern!__%
         _%id238474%_
         _%eid238475%_
         _%rebind?238476%_
         _%phi238477%_
         _%ctx238479%_))))
  (define gx#core-bind-extern!
    (lambda (_g242038_
             _g242039_
             #!optional
             (_g242040_ '#!missing-argument)
             (_g242041_ '#!missing-argument)
             (_g242042_ '#!missing-argument))
      (cond ((##eq? _g242040_ '#!missing-argument)
             (gx#core-bind-extern!__0 _g242038_ _g242039_))
            ((##eq? _g242041_ '#!missing-argument)
             (gx#core-bind-extern!__1 _g242038_ _g242039_ _g242040_))
            ((##eq? _g242042_ '#!missing-argument)
             (gx#core-bind-extern!__2 _g242038_ _g242039_ _g242040_ _g242041_))
            (else
             (gx#core-bind-extern!__%
              _g242038_
              _g242039_
              _g242040_
              _g242041_
              _g242042_)))))
  (define gx#core-bind-syntax!__%
    (lambda (_%id238402%_
             _%e238403%_
             _%rebind?238404%_
             _%phi238405%_
             _%ctx238406%_)
      (##fast-call
       gx#bind-identifier!__%
       _%id238402%_
       (let ((_%key238411%_ (##fast-call gx#core-identifier-key _%id238402%_))
             (_%e238412%_
              (if (or (##structure-instance-of? _%e238403%_ 'gx#expander::t)
                      (##structure-instance-of?
                       _%e238403%_
                       'gx#expander-context::t))
                  _%e238403%_
                  (##structure
                   gx#user-expander::t
                   _%e238403%_
                   _%ctx238406%_
                   _%phi238405%_))))
         (let ((__obj242002
                (##structure gx#syntax-binding::t '#f '#f '#f '#f '#f)))
           (##fast-call
            gx#syntax-binding:::init!
            __obj242002
            (gx#make-binding-id__%
             _%key238411%_
             '#t
             _%phi238405%_
             _%ctx238406%_)
            _%key238411%_
            _%phi238405%_
            _%e238412%_)
           __obj242002))
       _%rebind?238404%_
       _%phi238405%_
       _%ctx238406%_)))
  (define gx#core-bind-syntax!__0
    (lambda (_%id238417%_ _%e238418%_)
      (let* ((_%rebind?238420%_ '#f)
             (_%phi238422%_ (gx#current-expander-phi))
             (_%ctx238424%_ (gx#current-expander-context)))
        (gx#core-bind-syntax!__%
         _%id238417%_
         _%e238418%_
         _%rebind?238420%_
         _%phi238422%_
         _%ctx238424%_))))
  (define gx#core-bind-syntax!__1
    (lambda (_%id238426%_ _%e238427%_ _%rebind?238428%_)
      (let* ((_%phi238430%_ (gx#current-expander-phi))
             (_%ctx238432%_ (gx#current-expander-context)))
        (gx#core-bind-syntax!__%
         _%id238426%_
         _%e238427%_
         _%rebind?238428%_
         _%phi238430%_
         _%ctx238432%_))))
  (define gx#core-bind-syntax!__2
    (lambda (_%id238434%_ _%e238435%_ _%rebind?238436%_ _%phi238437%_)
      (let ((_%ctx238439%_ (gx#current-expander-context)))
        (gx#core-bind-syntax!__%
         _%id238434%_
         _%e238435%_
         _%rebind?238436%_
         _%phi238437%_
         _%ctx238439%_))))
  (define gx#core-bind-syntax!
    (lambda (_g242043_
             _g242044_
             #!optional
             (_g242045_ '#!missing-argument)
             (_g242046_ '#!missing-argument)
             (_g242047_ '#!missing-argument))
      (cond ((##eq? _g242045_ '#!missing-argument)
             (gx#core-bind-syntax!__0 _g242043_ _g242044_))
            ((##eq? _g242046_ '#!missing-argument)
             (gx#core-bind-syntax!__1 _g242043_ _g242044_ _g242045_))
            ((##eq? _g242047_ '#!missing-argument)
             (gx#core-bind-syntax!__2 _g242043_ _g242044_ _g242045_ _g242046_))
            (else
             (gx#core-bind-syntax!__%
              _g242043_
              _g242044_
              _g242045_
              _g242046_
              _g242047_)))))
  (define gx#core-bind-root-syntax!__%
    (lambda (_%id238385%_ _%e238386%_ _%rebind?238387%_)
      (gx#core-bind-syntax!__%
       _%id238385%_
       _%e238386%_
       _%rebind?238387%_
       '0
       (##fast-call gx#core-context-root__0))))
  (define gx#core-bind-root-syntax!__0
    (lambda (_%id238392%_ _%e238393%_)
      (let ((_%rebind?238395%_ '#f))
        (gx#core-bind-root-syntax!__%
         _%id238392%_
         _%e238393%_
         _%rebind?238395%_))))
  (define gx#core-bind-root-syntax!
    (lambda (_g242048_ _g242049_ #!optional (_g242050_ '#!missing-argument))
      (cond ((##eq? _g242050_ '#!missing-argument)
             (gx#core-bind-root-syntax!__0 _g242048_ _g242049_))
            (else
             (gx#core-bind-root-syntax!__% _g242048_ _g242049_ _g242050_)))))
  (define gx#core-bind-alias!__%
    (lambda (_%id238343%_
             _%alias-id238344%_
             _%rebind?238345%_
             _%phi238346%_
             _%ctx238347%_)
      (##fast-call
       gx#bind-identifier!__%
       _%id238343%_
       (let* ((_%key238349%_ (##fast-call gx#core-identifier-key _%id238343%_))
              (__obj242003
               (##structure gx#alias-binding::t '#f '#f '#f '#f '#f)))
         (##fast-call
          gx#alias-binding:::init!
          __obj242003
          (gx#make-binding-id__% _%key238349%_ '#t _%phi238346%_ _%ctx238347%_)
          _%key238349%_
          _%phi238346%_
          _%alias-id238344%_)
         __obj242003)
       _%rebind?238345%_
       _%phi238346%_
       _%ctx238347%_)))
  (define gx#core-bind-alias!__0
    (lambda (_%id238354%_ _%alias-id238355%_)
      (let* ((_%rebind?238357%_ '#f)
             (_%phi238359%_ (gx#current-expander-phi))
             (_%ctx238361%_ (gx#current-expander-context)))
        (gx#core-bind-alias!__%
         _%id238354%_
         _%alias-id238355%_
         _%rebind?238357%_
         _%phi238359%_
         _%ctx238361%_))))
  (define gx#core-bind-alias!__1
    (lambda (_%id238363%_ _%alias-id238364%_ _%rebind?238365%_)
      (let* ((_%phi238367%_ (gx#current-expander-phi))
             (_%ctx238369%_ (gx#current-expander-context)))
        (gx#core-bind-alias!__%
         _%id238363%_
         _%alias-id238364%_
         _%rebind?238365%_
         _%phi238367%_
         _%ctx238369%_))))
  (define gx#core-bind-alias!__2
    (lambda (_%id238371%_ _%alias-id238372%_ _%rebind?238373%_ _%phi238374%_)
      (let ((_%ctx238376%_ (gx#current-expander-context)))
        (gx#core-bind-alias!__%
         _%id238371%_
         _%alias-id238372%_
         _%rebind?238373%_
         _%phi238374%_
         _%ctx238376%_))))
  (define gx#core-bind-alias!
    (lambda (_g242051_
             _g242052_
             #!optional
             (_g242053_ '#!missing-argument)
             (_g242054_ '#!missing-argument)
             (_g242055_ '#!missing-argument))
      (cond ((##eq? _g242053_ '#!missing-argument)
             (gx#core-bind-alias!__0 _g242051_ _g242052_))
            ((##eq? _g242054_ '#!missing-argument)
             (gx#core-bind-alias!__1 _g242051_ _g242052_ _g242053_))
            ((##eq? _g242055_ '#!missing-argument)
             (gx#core-bind-alias!__2 _g242051_ _g242052_ _g242053_ _g242054_))
            (else
             (gx#core-bind-alias!__%
              _g242051_
              _g242052_
              _g242053_
              _g242054_
              _g242055_)))))
  (define gx#make-binding-id__%
    (lambda (_%key238293%_ _%syntax?238294%_ _%phi238295%_ _%ctx238296%_)
      (if (uninterned-symbol? _%key238293%_)
          (##gensym 'L)
          (if (pair? _%key238293%_)
              (gensym (##car _%key238293%_))
              (if (##structure-instance-of? _%ctx238296%_ 'gx#top-context::t)
                  (let ((_%ns238301%_
                         (##fast-call
                          gx#core-context-namespace__%
                          _%ctx238296%_)))
                    (if (and (fxzero? _%phi238295%_) (not _%syntax?238294%_))
                        (if _%ns238301%_
                            (make-symbol__1 _%ns238301%_ '"#" _%key238293%_)
                            _%key238293%_)
                        (if _%syntax?238294%_
                            (make-symbol__1
                             (let ((_%$e238305%_ _%ns238301%_))
                               (if _%$e238305%_ _%$e238305%_ '""))
                             '"[:"
                             (number->string _%phi238295%_)
                             '":]#"
                             _%key238293%_)
                            (make-symbol__1
                             (let ((_%$e238309%_ _%ns238301%_))
                               (if _%$e238309%_ _%$e238309%_ '""))
                             '"["
                             (number->string _%phi238295%_)
                             '"]#"
                             _%key238293%_))))
                  (gensym _%key238293%_))))))
  (define gx#make-binding-id__0
    (lambda (_%key238316%_)
      (let* ((_%syntax?238318%_ '#f)
             (_%phi238320%_ (gx#current-expander-phi))
             (_%ctx238322%_ (gx#current-expander-context)))
        (gx#make-binding-id__%
         _%key238316%_
         _%syntax?238318%_
         _%phi238320%_
         _%ctx238322%_))))
  (define gx#make-binding-id__1
    (lambda (_%key238324%_ _%syntax?238325%_)
      (let* ((_%phi238327%_ (gx#current-expander-phi))
             (_%ctx238329%_ (gx#current-expander-context)))
        (gx#make-binding-id__%
         _%key238324%_
         _%syntax?238325%_
         _%phi238327%_
         _%ctx238329%_))))
  (define gx#make-binding-id__2
    (lambda (_%key238331%_ _%syntax?238332%_ _%phi238333%_)
      (let ((_%ctx238335%_ (gx#current-expander-context)))
        (gx#make-binding-id__%
         _%key238331%_
         _%syntax?238332%_
         _%phi238333%_
         _%ctx238335%_))))
  (define gx#make-binding-id
    (lambda (_g242056_
             #!optional
             (_g242057_ '#!missing-argument)
             (_g242058_ '#!missing-argument)
             (_g242059_ '#!missing-argument))
      (cond ((##eq? _g242057_ '#!missing-argument)
             (gx#make-binding-id__0 _g242056_))
            ((##eq? _g242058_ '#!missing-argument)
             (gx#make-binding-id__1 _g242056_ _g242057_))
            ((##eq? _g242059_ '#!missing-argument)
             (gx#make-binding-id__2 _g242056_ _g242057_ _g242058_))
            (else
             (gx#make-binding-id__%
              _g242056_
              _g242057_
              _g242058_
              _g242059_))))))
