(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/sugar~QuasiquoteExpander#_g23777_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23791_
    (##structure
     gx#syntax-quote::t
     'quasiquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23792_
    (##structure
     gx#syntax-quote::t
     'unquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23793_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23794_
    (##structure
     gx#syntax-quote::t
     'qq-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23795_
    (##structure
     gx#syntax-quote::t
     'qq-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23796_
    (##structure
     gx#syntax-quote::t
     'qq-append
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23797_
    (##structure
     gx#syntax-quote::t
     'qq-list*
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23798_
    (##structure
     gx#syntax-quote::t
     'qq-list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23799_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23801_
    (##structure
     gx#syntax-quote::t
     'qq-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23803_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
      (lambda (_%e19942%_)
        (let* ((_%__stx2344623447%_ _%e19942%_)
               (_%$%g1995320004%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2344623447%_))))
          (let ((_%__kont2344823449%_ (lambda () (values 'qq-null '())))
                (_%__kont2345023451%_
                 (lambda () (values 'qq-quote _%e19942%_)))
                (_%__kont2345223453%_
                 (lambda () (values 'qq-quote _%e19942%_)))
                (_%__kont2345423455%_
                 (lambda (_%$%g1996120605%_)
                   (values 'unquote-splicing _%$%g1996120605%_)))
                (_%__kont2345623457%_
                 (lambda (_%$%g1996820573%_)
                   (values 'unquote _%$%g1996820573%_)))
                (_%__kont2345823459%_
                 (lambda (_%$%g1997520541%_)
                   (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                    (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand
                     _%$%g1997520541%_))))
                (_%__kont2346023461%_
                 (lambda (_%$%g1998220261%_ _%$%g1998320262%_)
                   (let ((_g23773_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           _%$%g1998320262%_))
                         (_g23775_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           _%$%g1998220261%_)))
                     (begin
                       (let ((_g23774_
                              (if (##values? _g23773_)
                                  (##values-length _g23773_)
                                  1)))
                         (if (not (##fx= _g23774_ 2))
                             (error "Context expects 2 values" _g23774_)))
                       (let ((_g23776_
                              (if (##values? _g23775_)
                                  (##values-length _g23775_)
                                  1)))
                         (if (not (##fx= _g23776_ 2))
                             (error "Context expects 2 values" _g23776_)))
                       (let ((_%atop20272%_ (##values-ref _g23773_ 0))
                             (_%a20273%_ (##values-ref _g23773_ 1)))
                         (let ((_%dtop20274%_ (##values-ref _g23775_ 0))
                               (_%d20275%_ (##values-ref _g23775_ 1)))
                           (begin
                             (if (eq? _%dtop20274%_ 'unquote-splicing)
                                 (gx#raise-syntax-error
                                  '#f
                                  '",@ after dot"
                                  _%e19942%_)
                                 '#!void)
                             (let* ((_%$%g2027720284%_
                                     (lambda (_%$%g2027820281%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g2027820281%_)))
                                    (_%$%g2027620517%_
                                     (lambda (_%$%g2027820287%_)
                                       (let* ((_%$%g2029920306%_
                                               (lambda (_%$%g2030020303%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g2030020303%_)))
                                              (_%$%g2029820514%_
                                               (lambda (_%$%g2030020309%_)
                                                 (if (eq? _%atop20272%_
                                                          'unquote-splicing)
                                                     (if (eq? _%dtop20274%_
                                                              'qq-null)
                                                         (let* ((_%__stx2342023421%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%a20273%_)
                        (_%$%g2032320335%_
                         (lambda ()
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%__stx2342023421%_))))
                   (let ((_%__kont2342223423%_
                          (lambda ()
                            (values 'qq-append (cons _%$%g2027820287%_ '()))))
                         (_%__kont2342423425%_
                          (lambda ()
                            (gerbil/core/sugar~QuasiquoteExpander#unquote-expand
                             _%a20273%_))))
                     (if (gx#stx-pair? _%__stx2342023421%_)
                         (let ((_%$%e2032520347%_
                                (gx#syntax-e _%__stx2342023421%_)))
                           (let ((_%$%tl2032720352%_ (##cdr _%$%e2032520347%_))
                                 (_%$%hd2032620350%_
                                  (##car _%$%e2032520347%_)))
                             (if (gx#identifier? _%$%hd2032620350%_)
                                 (if (gx#free-identifier=?
                                      gerbil/core/sugar~QuasiquoteExpander#_g23777_
                                      _%$%hd2032620350%_)
                                     (if (gx#stx-pair? _%$%tl2032720352%_)
                                         (let ((_%$%e2032820355%_
                                                (gx#syntax-e
                                                 _%$%tl2032720352%_)))
                                           (let ((_%$%tl2033020360%_
                                                  (##cdr _%$%e2032820355%_))
                                                 (_%$%hd2032920358%_
                                                  (##car _%$%e2032820355%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl2033020360%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__kont2342223423%_))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__kont2342423425%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%__kont2342423425%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%__kont2342423425%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%__kont2342423425%_)))))
                         (let ()
                           (declare (not safe))
                           (_%__kont2342423425%_)))))
                 (values 'qq-append
                         (if (eq? _%dtop20274%_ 'qq-append)
                             (cons _%$%g2027820287%_ _%$%g2030020309%_)
                             (let* ((_%$%g2036820375%_
                                     (lambda (_%$%g2036920372%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g2036920372%_)))
                                    (_%$%g2036720391%_
                                     (lambda (_%$%g2036920378%_)
                                       (cons _%$%g2027820287%_
                                             (cons _%$%g2036920378%_ '()))))
                                    (__tmp23778
                                     (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                      _%dtop20274%_
                                      _%d20275%_)))
                               (declare (not safe))
                               (_%$%g2036720391%_ __tmp23778)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let* ((_%default20448%_
                                                             (lambda ()
                                                               (let* ((_%$%g2039520409%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (lambda (_%$%g2039620406%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g2039620406%_)))
                              (_%$%g2039420445%_
                               (lambda (_%$%g2039620412%_)
                                 (if (gx#stx-pair? _%$%g2039620412%_)
                                     (let ((_%$%e2039920414%_
                                            (gx#syntax-e _%$%g2039620412%_)))
                                       (let ((_%$%hd2040020417%_
                                              (##car _%$%e2039920414%_))
                                             (_%$%tl2040120419%_
                                              (##cdr _%$%e2039920414%_)))
                                         (if (gx#stx-pair? _%$%tl2040120419%_)
                                             (let ((_%$%e2040220422%_
                                                    (gx#syntax-e
                                                     _%$%tl2040120419%_)))
                                               (let ((_%$%hd2040320425%_
                                                      (##car _%$%e2040220422%_))
                                                     (_%$%tl2040420427%_
                                                      (##cdr _%$%e2040220422%_)))
                                                 (if (gx#stx-null?
                                                      _%$%tl2040420427%_)
                                                     (values 'qq-list*
                                                             (cons _%$%hd2040020417%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%hd2040320425%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g2039520409%_
                                                        _%$%g2039620412%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g2039520409%_
                                                _%$%g2039620412%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g2039520409%_
                                        _%$%g2039620412%_)))))
                              (__tmp23779
                               (list (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                      _%atop20272%_
                                      _%a20273%_)
                                     (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                      _%dtop20274%_
                                      _%d20275%_))))
                         (declare (not safe))
                         (_%$%g2039420445%_ __tmp23779))))
                    (_%$e20450%_ _%dtop20274%_))
               (if (or (eq? 'qq-quote _%$e20450%_)
                       (eq? 'qq-literal _%$e20450%_)
                       (eq? 'qq-null _%$e20450%_))
                   (if (member _%atop20272%_ '(qq-quote qq-literal qq-null))
                       (values 'qq-quote
                               (cons _%$%g2027820287%_ _%$%g2030020309%_))
                       (if (eq? _%dtop20274%_ 'qq-null)
                           (let* ((_%$%g2046120468%_
                                   (lambda (_%$%g2046220465%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g2046220465%_)))
                                  (_%$%g2046020484%_
                                   (lambda (_%$%g2046220471%_)
                                     (values 'qq-list
                                             (cons _%$%g2046220471%_ '()))))
                                  (__tmp23780
                                   (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                    _%atop20272%_
                                    _%a20273%_)))
                             (declare (not safe))
                             (_%$%g2046020484%_ __tmp23780))
                           (let () (declare (not safe)) (_%default20448%_))))
                   (if (or (eq? 'qq-list _%$e20450%_)
                           (eq? 'qq-list* _%$e20450%_))
                       (let* ((_%$%g2049120498%_
                               (lambda (_%$%g2049220495%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g2049220495%_)))
                              (_%$%g2049020511%_
                               (lambda (_%$%g2049220501%_)
                                 (values _%dtop20274%_
                                         (cons _%$%g2049220501%_
                                               _%$%g2030020309%_))))
                              (__tmp23781
                               (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                _%atop20272%_
                                _%a20273%_)))
                         (declare (not safe))
                         (_%$%g2049020511%_ __tmp23781))
                       (let () (declare (not safe)) (_%default20448%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%$%g2029820514%_ _%d20275%_)))))
                               (declare (not safe))
                               (_%$%g2027620517%_ _%a20273%_)))))))))
                (_%__kont2346223463%_
                 (lambda (_%$%g1998720129%_)
                   (let ((_g23782_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           (foldr (lambda (_%$%g2014020143%_ _%$%g2014120145%_)
                                    (cons _%$%g2014020143%_ _%$%g2014120145%_))
                                  '()
                                  _%$%g1998720129%_))))
                     (begin
                       (let ((_g23783_
                              (if (##values? _g23782_)
                                  (##values-length _g23782_)
                                  1)))
                         (if (not (##fx= _g23783_ 2))
                             (error "Context expects 2 values" _g23783_)))
                       (let ((_%top20148%_ (##values-ref _g23782_ 0))
                             (_%r120149%_ (##values-ref _g23782_ 1)))
                         (let* ((_%$%g2015120167%_
                                 (lambda (_%$%g2015220164%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g2015220164%_)))
                                (_%$%g2015020245%_
                                 (lambda (_%$%g2015220170%_)
                                   (if (gx#stx-pair/null? _%$%g2015220170%_)
                                       (let ((_g23784_
                                              (gx#syntax-split-splice
                                               _%$%g2015220170%_
                                               '0)))
                                         (begin
                                           (let ((_g23785_
                                                  (if (##values? _g23784_)
                                                      (##values-length
                                                       _g23784_)
                                                      1)))
                                             (if (not (##fx= _g23785_ 2))
                                                 (error "Context expects 2 values"
                                                        _g23785_)))
                                           (let ((_%$%target2015420172%_
                                                  (##values-ref _g23784_ 0))
                                                 (_%$%tl2015620174%_
                                                  (##values-ref _g23784_ 1)))
                                             (if (gx#stx-null?
                                                  _%$%tl2015620174%_)
                                                 (letrec ((_%$%loop2015720177%_
                                                           (lambda (_%$%hd2015520180%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%r12016120182%_)
                     (if (gx#stx-pair? _%$%hd2015520180%_)
                         (let ((_%$%e2015820184%_
                                (gx#syntax-e _%$%hd2015520180%_)))
                           (let ((_%$%lp-hd2015920187%_
                                  (##car _%$%e2015820184%_))
                                 (_%$%lp-tl2016020189%_
                                  (##cdr _%$%e2015820184%_)))
                             (let ((__tmp23786
                                    (cons _%$%lp-hd2015920187%_
                                          _%$%r12016120182%_)))
                               (declare (not safe))
                               (_%$%loop2015720177%_
                                _%$%lp-tl2016020189%_
                                __tmp23786))))
                         (let* ((_%$%r12016220192%_
                                 (reverse _%$%r12016120182%_))
                                (_%$e20208%_ _%top20148%_))
                           (if (or (eq? 'qq-quote _%$e20208%_)
                                   (eq? 'qq-literal _%$e20208%_)
                                   (eq? 'qq-null _%$e20208%_))
                               (values 'qq-quote
                                       (list->vector
                                        (foldr (lambda (_%$%g2021620219%_
                                                        _%$%g2021720221%_)
                                                 (cons _%$%g2021620219%_
                                                       _%$%g2021720221%_))
                                               '()
                                               _%$%r12016220192%_)))
                               (if (eq? 'qq-list _%$e20208%_)
                                   (values 'unquote
                                           (cons (gx#datum->syntax '#f 'vector)
                                                 (foldr (lambda (_%$%g2022320226%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g2022420228%_)
                  (cons _%$%g2022320226%_ _%$%g2022420228%_))
                '()
                _%$%r12016220192%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (if (eq? 'qq-list* _%$e20208%_)
                                       (values 'unquote
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'list->vector)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'qq-list*)
                         (foldr (lambda (_%$%g2023020233%_ _%$%g2023120235%_)
                                  (cons _%$%g2023020233%_ _%$%g2023120235%_))
                                '()
                                _%$%r12016220192%_))
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (if (eq? 'qq-append _%$e20208%_)
                                           (values 'unquote
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'list->vector)
                                                         (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'qq-append)
                             (foldr (lambda (_%$%g2023720240%_
                                             _%$%g2023820242%_)
                                      (cons _%$%g2023720240%_
                                            _%$%g2023820242%_))
                                    '()
                                    _%$%r12016220192%_))
                       '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '#!void)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%loop2015720177%_
                                                      _%$%target2015420172%_
                                                      '())))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g2015120167%_
                                                    _%$%g2015220170%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g2015120167%_
                                          _%$%g2015220170%_))))))
                           (declare (not safe))
                           (_%$%g2015020245%_ _%r120149%_)))))))
                (_%__kont2346623467%_
                 (lambda (_%$%g1999820019%_)
                   (let ((_g23787_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           _%$%g1999820019%_)))
                     (begin
                       (let ((_g23788_
                              (if (##values? _g23787_)
                                  (##values-length _g23787_)
                                  1)))
                         (if (not (##fx= _g23788_ 2))
                             (error "Context expects 2 values" _g23788_)))
                       (let ((_%top20029%_ (##values-ref _g23787_ 0))
                             (_%x120030%_ (##values-ref _g23787_ 1)))
                         (let ((_%$e20032%_ _%top20029%_))
                           (if (or (eq? 'qq-quote _%$e20032%_)
                                   (eq? 'qq-literal _%$e20032%_)
                                   (eq? 'qq-null _%$e20032%_))
                               (values 'qq-quote
                                       (let* ((_%$%g2004120048%_
                                               (lambda (_%$%g2004220045%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g2004220045%_)))
                                              (_%$%g2004020064%_
                                               (lambda (_%$%g2004220051%_)
                                                 (box _%$%g2004220051%_))))
                                         (declare (not safe))
                                         (_%$%g2004020064%_ _%x120030%_)))
                               (if (or (eq? 'qq-list _%$e20032%_)
                                       (eq? 'qq-list* _%$e20032%_)
                                       (eq? 'qq-append _%$e20032%_)
                                       (eq? 'unquote _%$e20032%_))
                                   (let* ((_%$%g2007620083%_
                                           (lambda (_%$%g2007720080%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g2007720080%_)))
                                          (_%$%g2007520096%_
                                           (lambda (_%$%g2007720086%_)
                                             (values 'unquote
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'box)
                                                           (cons _%$%g2007720086%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (__tmp23789
                                           (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                            _%top20029%_
                                            _%x120030%_)))
                                     (declare (not safe))
                                     (_%$%g2007520096%_ __tmp23789))
                                   (if (eq? 'unquote-splicing _%$e20032%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '",@ after #&"
                                        _%$%g1999820019%_)
                                       '#!void)))))))))
                (_%__kont2346823469%_
                 (lambda () (values 'qq-literal _%e19942%_))))
            (let* ((_%$%g1995120099%_
                    (lambda ()
                      (if (gx#stx-box? _%__stx2344623447%_)
                          (let ((_%$%e1999920016%_
                                 (unbox (gx#syntax-e _%__stx2344623447%_))))
                            (_%__kont2346623467%_ _%$%e1999920016%_))
                          (_%__kont2346823469%_))))
                   (_%__match2356323564%_
                    (lambda (_%$%e1998820104%_
                             _%__splice2346423465%_
                             _%$%target1998920107%_
                             _%$%tl1999120109%_)
                      (letrec ((_%$%loop1999220112%_
                                (lambda (_%$%hd1999020115%_ _%$%r1999620117%_)
                                  (if (gx#stx-pair? _%$%hd1999020115%_)
                                      (let ((_%$%e1999320119%_
                                             (gx#syntax-e _%$%hd1999020115%_)))
                                        (let ((_%$%lp-tl1999520124%_
                                               (##cdr _%$%e1999320119%_))
                                              (_%$%lp-hd1999420122%_
                                               (##car _%$%e1999320119%_)))
                                          (let ((__tmp23790
                                                 (cons _%$%lp-hd1999420122%_
                                                       _%$%r1999620117%_)))
                                            (declare (not safe))
                                            (_%$%loop1999220112%_
                                             _%$%lp-tl1999520124%_
                                             __tmp23790))))
                                      (let ((_%$%r1999720127%_
                                             (reverse _%$%r1999620117%_)))
                                        (_%__kont2346223463%_
                                         _%$%r1999720127%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1999220112%_ _%$%target1998920107%_ '())))))
                   (_%$%g1995020248%_
                    (lambda ()
                      (if (gx#stx-vector? _%__stx2344623447%_)
                          (let ((_%$%e1998820104%_
                                 (vector->list
                                  (gx#syntax-e _%__stx2344623447%_))))
                            (if (gx#stx-pair/null? _%$%e1998820104%_)
                                (let ((_%__splice2346423465%_
                                       (gx#syntax-split-splice->vector
                                        _%$%e1998820104%_
                                        '0)))
                                  (let ((_%$%tl1999120109%_
                                         (##vector-ref
                                          _%__splice2346423465%_
                                          '1))
                                        (_%$%target1998920107%_
                                         (##vector-ref
                                          _%__splice2346423465%_
                                          '0)))
                                    (if (gx#stx-null? _%$%tl1999120109%_)
                                        (_%__match2356323564%_
                                         _%$%e1998820104%_
                                         _%__splice2346423465%_
                                         _%$%target1998920107%_
                                         _%$%tl1999120109%_)
                                        (_%__kont2346823469%_))))
                                (_%__kont2346823469%_)))
                          (let () (declare (not safe)) (_%$%g1995120099%_)))))
                   (_%__match2353523536%_
                    (lambda (_%$%e1997620525%_
                             _%$%hd1997720528%_
                             _%$%tl1997820530%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23791_
                           _%$%hd1997720528%_)
                          (if (gx#stx-pair? _%$%tl1997820530%_)
                              (let ((_%$%e1997920533%_
                                     (gx#syntax-e _%$%tl1997820530%_)))
                                (let ((_%$%tl1998120538%_
                                       (##cdr _%$%e1997920533%_))
                                      (_%$%hd1998020536%_
                                       (##car _%$%e1997920533%_)))
                                  (if (gx#stx-null? _%$%tl1998120538%_)
                                      (_%__kont2345823459%_ _%$%hd1998020536%_)
                                      (_%__kont2346023461%_
                                       _%$%tl1997820530%_
                                       _%$%hd1997720528%_))))
                              (_%__kont2346023461%_
                               _%$%tl1997820530%_
                               _%$%hd1997720528%_))
                          (_%__kont2346023461%_
                           _%$%tl1997820530%_
                           _%$%hd1997720528%_))))
                   (_%__match2351723518%_
                    (lambda (_%$%e1996920557%_
                             _%$%hd1997020560%_
                             _%$%tl1997120562%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23792_
                           _%$%hd1997020560%_)
                          (if (gx#stx-pair? _%$%tl1997120562%_)
                              (let ((_%$%e1997220565%_
                                     (gx#syntax-e _%$%tl1997120562%_)))
                                (let ((_%$%tl1997420570%_
                                       (##cdr _%$%e1997220565%_))
                                      (_%$%hd1997320568%_
                                       (##car _%$%e1997220565%_)))
                                  (if (gx#stx-null? _%$%tl1997420570%_)
                                      (_%__kont2345623457%_ _%$%hd1997320568%_)
                                      (_%__kont2346023461%_
                                       _%$%tl1997120562%_
                                       _%$%hd1997020560%_))))
                              (_%__kont2346023461%_
                               _%$%tl1997120562%_
                               _%$%hd1997020560%_))
                          (_%__match2353523536%_
                           _%$%e1996920557%_
                           _%$%hd1997020560%_
                           _%$%tl1997120562%_))))
                   (_%$%g1994620616%_
                    (lambda ()
                      (if (gx#stx-pair? _%__stx2344623447%_)
                          (let ((_%$%e1996220589%_
                                 (gx#syntax-e _%__stx2344623447%_)))
                            (let ((_%$%tl1996420594%_
                                   (##cdr _%$%e1996220589%_))
                                  (_%$%hd1996320592%_
                                   (##car _%$%e1996220589%_)))
                              (if (gx#identifier? _%$%hd1996320592%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23793_
                                       _%$%hd1996320592%_)
                                      (if (gx#stx-pair? _%$%tl1996420594%_)
                                          (let ((_%$%e1996520597%_
                                                 (gx#syntax-e
                                                  _%$%tl1996420594%_)))
                                            (let ((_%$%tl1996720602%_
                                                   (##cdr _%$%e1996520597%_))
                                                  (_%$%hd1996620600%_
                                                   (##car _%$%e1996520597%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1996720602%_)
                                                  (_%__kont2345423455%_
                                                   _%$%hd1996620600%_)
                                                  (_%__kont2346023461%_
                                                   _%$%tl1996420594%_
                                                   _%$%hd1996320592%_))))
                                          (_%__kont2346023461%_
                                           _%$%tl1996420594%_
                                           _%$%hd1996320592%_))
                                      (_%__match2351723518%_
                                       _%$%e1996220589%_
                                       _%$%hd1996320592%_
                                       _%$%tl1996420594%_))
                                  (_%__kont2346023461%_
                                   _%$%tl1996420594%_
                                   _%$%hd1996320592%_))))
                          (let () (declare (not safe)) (_%$%g1995020248%_)))))
                   (_%$%g1994520623%_
                    (lambda ()
                      (if (gx#identifier? _%e19942%_)
                          (_%__kont2345223453%_)
                          (let () (declare (not safe)) (_%$%g1994620616%_)))))
                   (_%$%g1994420646%_
                    (lambda ()
                      (if (gx#stx-pair? _%__stx2344623447%_)
                          (let ((_%$%e1995520628%_
                                 (gx#syntax-e _%__stx2344623447%_)))
                            (let ((_%$%tl1995720633%_
                                   (##cdr _%$%e1995520628%_))
                                  (_%$%hd1995620631%_
                                   (##car _%$%e1995520628%_)))
                              (if (gx#identifier? _%$%hd1995620631%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23794_
                                       _%$%hd1995620631%_)
                                      (if (gx#stx-pair? _%$%tl1995720633%_)
                                          (let ((_%$%e1995820636%_
                                                 (gx#syntax-e
                                                  _%$%tl1995720633%_)))
                                            (let ((_%$%tl1996020641%_
                                                   (##cdr _%$%e1995820636%_))
                                                  (_%$%hd1995920639%_
                                                   (##car _%$%e1995820636%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1996020641%_)
                                                  (_%__kont2345023451%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1994520623%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1994520623%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1994520623%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1994520623%_)))))
                          (let () (declare (not safe)) (_%$%g1994520623%_))))))
              (if (gx#stx-null? _%__stx2344623447%_)
                  (_%__kont2344823449%_)
                  (let () (declare (not safe)) (_%$%g1994420646%_))))))))
    (define gerbil/core/sugar~QuasiquoteExpander#unquote-expand
      (lambda (_%e19694%_)
        (let* ((_%__stx2357023571%_ _%e19694%_)
               (_%$%g1970519746%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2357023571%_))))
          (let ((_%__kont2357223573%_ (lambda () (values 'qq-null '())))
                (_%__kont2357423575%_ (lambda () (values 'unquote _%e19694%_)))
                (_%__kont2357623577%_
                 (lambda (_%$%g1970719914%_)
                   (values 'unquote
                           (cons (gx#datum->syntax '#f 'apply)
                                 (cons (gx#datum->syntax '#f 'qq-append)
                                       (cons _%$%g1970719914%_ '()))))))
                (_%__kont2357823579%_
                 (lambda (_%$%g1971419884%_)
                   (values 'qq-list _%$%g1971419884%_)))
                (_%__kont2358023581%_
                 (lambda (_%$%g1971819862%_)
                   (values 'qq-list* _%$%g1971819862%_)))
                (_%__kont2358223583%_
                 (lambda (_%$%g1972219839%_)
                   (values 'qq-append _%$%g1972219839%_)))
                (_%__kont2358423585%_ (lambda () (values 'qq-null '())))
                (_%__kont2358623587%_
                 (lambda (_%$%g1973219789%_)
                   (values 'qq-quote _%$%g1973219789%_)))
                (_%__kont2358823589%_ (lambda () (values 'unquote _%e19694%_)))
                (_%__kont2359023591%_
                 (lambda () (values 'qq-literal _%e19694%_))))
            (let* ((_%__match2367923680%_
                    (lambda (_%$%e1973319773%_
                             _%$%hd1973419776%_
                             _%$%tl1973519778%_
                             _%$%e1973619781%_
                             _%$%hd1973719784%_
                             _%$%tl1973819786%_)
                      (if (gx#stx-null? _%$%tl1973819786%_)
                          (_%__kont2358623587%_ _%$%hd1973719784%_)
                          (_%__kont2358823589%_))))
                   (_%__match2365123652%_
                    (lambda (_%$%e1972619808%_
                             _%$%hd1972719811%_
                             _%$%tl1972819813%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23795_
                           _%$%hd1972719811%_)
                          (if (gx#stx-pair? _%$%tl1972819813%_)
                              (let ((_%$%e1972919816%_
                                     (gx#syntax-e _%$%tl1972819813%_)))
                                (let ((_%$%tl1973119821%_
                                       (##cdr _%$%e1972919816%_))
                                      (_%$%hd1973019819%_
                                       (##car _%$%e1972919816%_)))
                                  (if (gx#stx-null? _%$%hd1973019819%_)
                                      (if (gx#stx-null? _%$%tl1973119821%_)
                                          (_%__kont2358423585%_)
                                          (_%__kont2358823589%_))
                                      (_%__match2367923680%_
                                       _%$%e1972619808%_
                                       _%$%hd1972719811%_
                                       _%$%tl1972819813%_
                                       _%$%e1972919816%_
                                       _%$%hd1973019819%_
                                       _%$%tl1973119821%_))))
                              (_%__kont2358823589%_))
                          (_%__kont2358823589%_))))
                   (_%__match2364123642%_
                    (lambda (_%$%e1972319831%_
                             _%$%hd1972419834%_
                             _%$%tl1972519836%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23796_
                           _%$%hd1972419834%_)
                          (_%__kont2358223583%_ _%$%tl1972519836%_)
                          (_%__match2365123652%_
                           _%$%e1972319831%_
                           _%$%hd1972419834%_
                           _%$%tl1972519836%_))))
                   (_%__match2363123632%_
                    (lambda (_%$%e1971919854%_
                             _%$%hd1972019857%_
                             _%$%tl1972119859%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23797_
                           _%$%hd1972019857%_)
                          (_%__kont2358023581%_ _%$%tl1972119859%_)
                          (_%__match2364123642%_
                           _%$%e1971919854%_
                           _%$%hd1972019857%_
                           _%$%tl1972119859%_))))
                   (_%__match2362123622%_
                    (lambda (_%$%e1971519876%_
                             _%$%hd1971619879%_
                             _%$%tl1971719881%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23798_
                           _%$%hd1971619879%_)
                          (_%__kont2357823579%_ _%$%tl1971719881%_)
                          (_%__match2363123632%_
                           _%$%e1971519876%_
                           _%$%hd1971619879%_
                           _%$%tl1971719881%_))))
                   (_%$%g1969719925%_
                    (lambda ()
                      (if (gx#stx-pair? _%__stx2357023571%_)
                          (let ((_%$%e1970819898%_
                                 (gx#syntax-e _%__stx2357023571%_)))
                            (let ((_%$%tl1971019903%_
                                   (##cdr _%$%e1970819898%_))
                                  (_%$%hd1970919901%_
                                   (##car _%$%e1970819898%_)))
                              (if (gx#identifier? _%$%hd1970919901%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23799_
                                       _%$%hd1970919901%_)
                                      (if (gx#stx-pair? _%$%tl1971019903%_)
                                          (let ((_%$%e1971119906%_
                                                 (gx#syntax-e
                                                  _%$%tl1971019903%_)))
                                            (let ((_%$%tl1971319911%_
                                                   (##cdr _%$%e1971119906%_))
                                                  (_%$%hd1971219909%_
                                                   (##car _%$%e1971119906%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1971319911%_)
                                                  (_%__kont2357623577%_
                                                   _%$%hd1971219909%_)
                                                  (_%__kont2358823589%_))))
                                          (_%__kont2358823589%_))
                                      (_%__match2362123622%_
                                       _%$%e1970819898%_
                                       _%$%hd1970919901%_
                                       _%$%tl1971019903%_))
                                  (_%__kont2358823589%_))))
                          (_%__kont2359023591%_))))
                   (_%$%g1969619932%_
                    (lambda ()
                      (if (gx#identifier? _%e19694%_)
                          (_%__kont2357423575%_)
                          (let () (declare (not safe)) (_%$%g1969719925%_))))))
              (if (gx#stx-null? _%__stx2357023571%_)
                  (_%__kont2357223573%_)
                  (let () (declare (not safe)) (_%$%g1969619932%_))))))))
    (define gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
      (lambda (_%top19447%_ _%x19448%_)
        (let* ((_%$%g1945019457%_
                (lambda (_%$%g1945119454%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1945119454%_)))
               (_%$%g1944919691%_
                (lambda (_%$%g1945119460%_)
                  (let ((_%$e19472%_ _%top19447%_))
                    (if (or (eq? 'unquote _%$e19472%_)
                            (eq? 'qq-literal _%$e19472%_))
                        _%x19448%_
                        (if (eq? 'qq-null _%$e19472%_)
                            (cons (gx#datum->syntax '#f 'qq-quote)
                                  (cons '() '()))
                            (if (eq? 'qq-quote _%$e19472%_)
                                (cons (gx#datum->syntax '#f 'qq-quote)
                                      (cons _%$%g1945119460%_ '()))
                                (if (eq? 'qq-list* _%$e19472%_)
                                    (let* ((_%__stx2369023691%_ _%x19448%_)
                                           (_%$%g1948019525%_
                                            (lambda ()
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%__stx2369023691%_))))
                                      (let ((_%__kont2369223693%_
                                             (lambda (_%$%g1948219662%_
                                                      _%$%g1948319663%_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'qq-append)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'qq-list)
                         (foldr (lambda (_%$%g1968019683%_ _%$%g1968119685%_)
                                  (cons _%$%g1968019683%_ _%$%g1968119685%_))
                                '()
                                _%$%g1948319663%_))
                   (cons (cons (gx#datum->syntax '#f 'unquote-splicing)
                               (cons _%$%g1948219662%_ '()))
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%__kont2369623697%_
                                             (lambda (_%$%g1950219583%_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'qq-list)
                                                     (foldr (lambda (_%$%g1960319606%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g1960419608%_)
                      (cons _%$%g1960319606%_ _%$%g1960419608%_))
                    '()
                    _%$%g1950219583%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%__kont2370023701%_
                                             (lambda ()
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'qq-list*)
                                                     _%$%g1945119460%_))))
                                        (let* ((_%__match2377123772%_
                                                (lambda (_%__splice2369823699%_
                                                         _%$%target1950319537%_
                                                         _%$%tl1950519539%_
                                                         _%$%e1951219542%_
                                                         _%$%hd1951319545%_
                                                         _%$%tl1951419547%_
                                                         _%$%e1951519550%_
                                                         _%$%hd1951619553%_
                                                         _%$%tl1951719555%_
                                                         _%$%e1951819558%_
                                                         _%$%hd1951919561%_
                                                         _%$%tl1952019563%_)
                                                  (letrec ((_%$%loop1950619566%_
                                                            (lambda (_%$%hd1950419569%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%elems1951019571%_)
                      (if (gx#stx-pair? _%$%hd1950419569%_)
                          (let ((_%$%e1950719573%_
                                 (gx#syntax-e _%$%hd1950419569%_)))
                            (let ((_%$%lp-tl1950919578%_
                                   (##cdr _%$%e1950719573%_))
                                  (_%$%lp-hd1950819576%_
                                   (##car _%$%e1950719573%_)))
                              (let ((__tmp23800
                                     (cons _%$%lp-hd1950819576%_
                                           _%$%elems1951019571%_)))
                                (declare (not safe))
                                (_%$%loop1950619566%_
                                 _%$%lp-tl1950919578%_
                                 __tmp23800))))
                          (let ((_%$%elems1951119581%_
                                 (reverse _%$%elems1951019571%_)))
                            (declare (not safe))
                            (_%__kont2369623697%_ _%$%elems1951119581%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop1950619566%_
                                                       _%$%target1950319537%_
                                                       '())))))
                                               (_%__match2375723758%_
                                                (lambda (_%__splice2369823699%_
                                                         _%$%target1950319537%_
                                                         _%$%tl1950519539%_
                                                         _%$%e1951219542%_
                                                         _%$%hd1951319545%_
                                                         _%$%tl1951419547%_
                                                         _%$%e1951519550%_
                                                         _%$%hd1951619553%_
                                                         _%$%tl1951719555%_)
                                                  (if (gx#free-identifier=?
                                                       gerbil/core/sugar~QuasiquoteExpander#_g23801_
                                                       _%$%hd1951619553%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl1951719555%_)
                                                          (let ((_%$%e1951819558%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1951719555%_)))
                    (let ((_%$%tl1952019563%_ (##cdr _%$%e1951819558%_))
                          (_%$%hd1951919561%_ (##car _%$%e1951819558%_)))
                      (if (gx#stx-null? _%$%hd1951919561%_)
                          (if (gx#stx-null? _%$%tl1952019563%_)
                              (if (gx#stx-null? _%$%tl1951419547%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%__match2377123772%_
                                     _%__splice2369823699%_
                                     _%$%target1950319537%_
                                     _%$%tl1950519539%_
                                     _%$%e1951219542%_
                                     _%$%hd1951319545%_
                                     _%$%tl1951419547%_
                                     _%$%e1951519550%_
                                     _%$%hd1951619553%_
                                     _%$%tl1951719555%_
                                     _%$%e1951819558%_
                                     _%$%hd1951919561%_
                                     _%$%tl1952019563%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont2370023701%_)))
                              (let ()
                                (declare (not safe))
                                (_%__kont2370023701%_)))
                          (let ()
                            (declare (not safe))
                            (_%__kont2370023701%_)))))
                  (let () (declare (not safe)) (_%__kont2370023701%_)))
              (let () (declare (not safe)) (_%__kont2370023701%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__match2373523736%_
                                                (lambda (_%__splice2369423695%_
                                                         _%$%target1948419616%_
                                                         _%$%tl1948619618%_
                                                         _%$%e1949319621%_
                                                         _%$%hd1949419624%_
                                                         _%$%tl1949519626%_
                                                         _%$%e1949619629%_
                                                         _%$%hd1949719632%_
                                                         _%$%tl1949819634%_
                                                         _%$%e1949919637%_
                                                         _%$%hd1950019640%_
                                                         _%$%tl1950119642%_)
                                                  (letrec ((_%$%loop1948719645%_
                                                            (lambda (_%$%hd1948519648%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%elems1949119650%_)
                      (if (gx#stx-pair? _%$%hd1948519648%_)
                          (let ((_%$%e1948819652%_
                                 (gx#syntax-e _%$%hd1948519648%_)))
                            (let ((_%$%lp-tl1949019657%_
                                   (##cdr _%$%e1948819652%_))
                                  (_%$%lp-hd1948919655%_
                                   (##car _%$%e1948819652%_)))
                              (let ((__tmp23802
                                     (cons _%$%lp-hd1948919655%_
                                           _%$%elems1949119650%_)))
                                (declare (not safe))
                                (_%$%loop1948719645%_
                                 _%$%lp-tl1949019657%_
                                 __tmp23802))))
                          (let ((_%$%elems1949219660%_
                                 (reverse _%$%elems1949119650%_)))
                            (declare (not safe))
                            (_%__kont2369223693%_
                             _%$%hd1950019640%_
                             _%$%elems1949219660%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop1948719645%_
                                                       _%$%target1948419616%_
                                                       '()))))))
                                          (if (gx#stx-pair/null?
                                               _%__stx2369023691%_)
                                              (if (fx>= (gx#stx-length
                                                         _%__stx2369023691%_)
                                                        '1)
                                                  (let ((_%__splice2369423695%_
                                                         (gx#syntax-split-splice->vector
                                                          _%__stx2369023691%_
                                                          '1)))
                                                    (let ((_%$%tl1948619618%_
                                                           (##vector-ref
                                                            _%__splice2369423695%_
                                                            '1))
                                                          (_%$%target1948419616%_
                                                           (##vector-ref
                                                            _%__splice2369423695%_
                                                            '0)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1948619618%_)
                                                          (let ((_%$%e1949319621%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1948619618%_)))
                    (let ((_%$%tl1949519626%_ (##cdr _%$%e1949319621%_))
                          (_%$%hd1949419624%_ (##car _%$%e1949319621%_)))
                      (if (gx#stx-pair? _%$%hd1949419624%_)
                          (let ((_%$%e1949619629%_
                                 (gx#syntax-e _%$%hd1949419624%_)))
                            (let ((_%$%tl1949819634%_
                                   (##cdr _%$%e1949619629%_))
                                  (_%$%hd1949719632%_
                                   (##car _%$%e1949619629%_)))
                              (if (gx#identifier? _%$%hd1949719632%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23803_
                                       _%$%hd1949719632%_)
                                      (if (gx#stx-pair? _%$%tl1949819634%_)
                                          (let ((_%$%e1949919637%_
                                                 (gx#syntax-e
                                                  _%$%tl1949819634%_)))
                                            (let ((_%$%tl1950119642%_
                                                   (##cdr _%$%e1949919637%_))
                                                  (_%$%hd1950019640%_
                                                   (##car _%$%e1949919637%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1950119642%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl1949519626%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__match2373523736%_
                                                         _%__splice2369423695%_
                                                         _%$%target1948419616%_
                                                         _%$%tl1948619618%_
                                                         _%$%e1949319621%_
                                                         _%$%hd1949419624%_
                                                         _%$%tl1949519626%_
                                                         _%$%e1949619629%_
                                                         _%$%hd1949719632%_
                                                         _%$%tl1949819634%_
                                                         _%$%e1949919637%_
                                                         _%$%hd1950019640%_
                                                         _%$%tl1950119642%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__kont2370023701%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont2370023701%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont2370023701%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%__match2375723758%_
                                         _%__splice2369423695%_
                                         _%$%target1948419616%_
                                         _%$%tl1948619618%_
                                         _%$%e1949319621%_
                                         _%$%hd1949419624%_
                                         _%$%tl1949519626%_
                                         _%$%e1949619629%_
                                         _%$%hd1949719632%_
                                         _%$%tl1949819634%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont2370023701%_)))))
                          (let ()
                            (declare (not safe))
                            (_%__kont2370023701%_)))))
                  (let () (declare (not safe)) (_%__kont2370023701%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont2370023701%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%__kont2370023701%_))))))
                                    (if (eq? 'qq-list _%$e19472%_)
                                        (cons (gx#datum->syntax '#f 'qq-list)
                                              _%$%g1945119460%_)
                                        (if (eq? 'qq-append _%$e19472%_)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'qq-append)
                                                  _%$%g1945119460%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"quasiquote-expand-1 error"
                                             _%top19447%_
                                             _%x19448%_)))))))))))
          (declare (not safe))
          (_%$%g1944919691%_ _%x19448%_))))
    (define gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand
      (lambda (_%e19442%_)
        (let ((_g23804_
               (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                _%e19442%_)))
          (begin
            (let ((_g23805_
                   (if (##values? _g23804_) (##values-length _g23804_) 1)))
              (if (not (##fx= _g23805_ 2))
                  (error "Context expects 2 values" _g23805_)))
            (let ((_%top19444%_ (##values-ref _g23804_ 0))
                  (_%arg19445%_ (##values-ref _g23804_ 1)))
              (begin
                (if (eq? _%top19444%_ 'unquote-splicing)
                    (gx#raise-syntax-error '#f '",@ after `" _%e19442%_)
                    '#!void)
                (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                 _%top19444%_
                 _%arg19445%_)))))))))
