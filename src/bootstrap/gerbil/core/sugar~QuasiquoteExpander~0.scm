(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/sugar~QuasiquoteExpander#_g23780_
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
     'quasiquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23795_
    (##structure
     gx#syntax-quote::t
     'unquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23796_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23797_
    (##structure
     gx#syntax-quote::t
     'qq-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23798_
    (##structure
     gx#syntax-quote::t
     'qq-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23799_
    (##structure
     gx#syntax-quote::t
     'qq-append
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23800_
    (##structure
     gx#syntax-quote::t
     'qq-list*
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23801_
    (##structure
     gx#syntax-quote::t
     'qq-list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23802_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23804_
    (##structure
     gx#syntax-quote::t
     'qq-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23806_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
      (lambda (_%e19945%_)
        (let* ((_%__stx2344923450%_ _%e19945%_)
               (_%$%g1995620007%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2344923450%_))))
          (let ((_%__kont2345123452%_ (lambda () (values 'qq-null '())))
                (_%__kont2345323454%_
                 (lambda () (values 'qq-quote _%e19945%_)))
                (_%__kont2345523456%_
                 (lambda () (values 'qq-quote _%e19945%_)))
                (_%__kont2345723458%_
                 (lambda (_%$%g1996420608%_)
                   (values 'unquote-splicing _%$%g1996420608%_)))
                (_%__kont2345923460%_
                 (lambda (_%$%g1997120576%_)
                   (values 'unquote _%$%g1997120576%_)))
                (_%__kont2346123462%_
                 (lambda (_%$%g1997820544%_)
                   (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                    (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand
                     _%$%g1997820544%_))))
                (_%__kont2346323464%_
                 (lambda (_%$%g1998520264%_ _%$%g1998620265%_)
                   (let ((_g23776_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           _%$%g1998620265%_))
                         (_g23778_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           _%$%g1998520264%_)))
                     (begin
                       (let ((_g23777_
                              (if (##values? _g23776_)
                                  (##values-length _g23776_)
                                  1)))
                         (if (not (##fx= _g23777_ 2))
                             (error "Context expects 2 values" _g23777_)))
                       (let ((_g23779_
                              (if (##values? _g23778_)
                                  (##values-length _g23778_)
                                  1)))
                         (if (not (##fx= _g23779_ 2))
                             (error "Context expects 2 values" _g23779_)))
                       (let ((_%atop20275%_ (##values-ref _g23776_ 0))
                             (_%a20276%_ (##values-ref _g23776_ 1)))
                         (let ((_%dtop20277%_ (##values-ref _g23778_ 0))
                               (_%d20278%_ (##values-ref _g23778_ 1)))
                           (begin
                             (if (eq? _%dtop20277%_ 'unquote-splicing)
                                 (gx#raise-syntax-error
                                  '#f
                                  '",@ after dot"
                                  _%e19945%_)
                                 '#!void)
                             (let* ((_%$%g2028020287%_
                                     (lambda (_%$%g2028120284%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g2028120284%_)))
                                    (_%$%g2027920520%_
                                     (lambda (_%$%g2028120290%_)
                                       (let* ((_%$%g2030220309%_
                                               (lambda (_%$%g2030320306%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g2030320306%_)))
                                              (_%$%g2030120517%_
                                               (lambda (_%$%g2030320312%_)
                                                 (if (eq? _%atop20275%_
                                                          'unquote-splicing)
                                                     (if (eq? _%dtop20277%_
                                                              'qq-null)
                                                         (let* ((_%__stx2342323424%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%a20276%_)
                        (_%$%g2032620338%_
                         (lambda ()
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%__stx2342323424%_))))
                   (let ((_%__kont2342523426%_
                          (lambda ()
                            (values 'qq-append (cons _%$%g2028120290%_ '()))))
                         (_%__kont2342723428%_
                          (lambda ()
                            (gerbil/core/sugar~QuasiquoteExpander#unquote-expand
                             _%a20276%_))))
                     (if (gx#stx-pair? _%__stx2342323424%_)
                         (let ((_%$%e2032820350%_
                                (gx#syntax-e _%__stx2342323424%_)))
                           (let ((_%$%tl2033020355%_ (##cdr _%$%e2032820350%_))
                                 (_%$%hd2032920353%_
                                  (##car _%$%e2032820350%_)))
                             (if (gx#identifier? _%$%hd2032920353%_)
                                 (if (gx#free-identifier=?
                                      gerbil/core/sugar~QuasiquoteExpander#_g23780_
                                      _%$%hd2032920353%_)
                                     (if (gx#stx-pair? _%$%tl2033020355%_)
                                         (let ((_%$%e2033120358%_
                                                (gx#syntax-e
                                                 _%$%tl2033020355%_)))
                                           (let ((_%$%tl2033320363%_
                                                  (##cdr _%$%e2033120358%_))
                                                 (_%$%hd2033220361%_
                                                  (##car _%$%e2033120358%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl2033320363%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__kont2342523426%_))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__kont2342723428%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%__kont2342723428%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%__kont2342723428%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%__kont2342723428%_)))))
                         (let ()
                           (declare (not safe))
                           (_%__kont2342723428%_)))))
                 (values 'qq-append
                         (if (eq? _%dtop20277%_ 'qq-append)
                             (cons _%$%g2028120290%_ _%$%g2030320312%_)
                             (let* ((_%$%g2037120378%_
                                     (lambda (_%$%g2037220375%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g2037220375%_)))
                                    (_%$%g2037020394%_
                                     (lambda (_%$%g2037220381%_)
                                       (cons _%$%g2028120290%_
                                             (cons _%$%g2037220381%_ '()))))
                                    (__tmp23781
                                     (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                      _%dtop20277%_
                                      _%d20278%_)))
                               (declare (not safe))
                               (_%$%g2037020394%_ __tmp23781)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let* ((_%default20451%_
                                                             (lambda ()
                                                               (let* ((_%$%g2039820412%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (lambda (_%$%g2039920409%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g2039920409%_)))
                              (_%$%g2039720448%_
                               (lambda (_%$%g2039920415%_)
                                 (if (gx#stx-pair? _%$%g2039920415%_)
                                     (let ((_%$%e2040220417%_
                                            (gx#syntax-e _%$%g2039920415%_)))
                                       (let ((_%$%hd2040320420%_
                                              (##car _%$%e2040220417%_))
                                             (_%$%tl2040420422%_
                                              (##cdr _%$%e2040220417%_)))
                                         (if (gx#stx-pair? _%$%tl2040420422%_)
                                             (let ((_%$%e2040520425%_
                                                    (gx#syntax-e
                                                     _%$%tl2040420422%_)))
                                               (let ((_%$%hd2040620428%_
                                                      (##car _%$%e2040520425%_))
                                                     (_%$%tl2040720430%_
                                                      (##cdr _%$%e2040520425%_)))
                                                 (if (gx#stx-null?
                                                      _%$%tl2040720430%_)
                                                     (values 'qq-list*
                                                             (cons _%$%hd2040320420%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%hd2040620428%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g2039820412%_
                                                        _%$%g2039920415%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g2039820412%_
                                                _%$%g2039920415%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g2039820412%_
                                        _%$%g2039920415%_)))))
                              (__tmp23782
                               (list (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                      _%atop20275%_
                                      _%a20276%_)
                                     (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                      _%dtop20277%_
                                      _%d20278%_))))
                         (declare (not safe))
                         (_%$%g2039720448%_ __tmp23782))))
                    (_%$e20453%_ _%dtop20277%_))
               (if (or (eq? 'qq-quote _%$e20453%_)
                       (eq? 'qq-literal _%$e20453%_)
                       (eq? 'qq-null _%$e20453%_))
                   (if (member _%atop20275%_ '(qq-quote qq-literal qq-null))
                       (values 'qq-quote
                               (cons _%$%g2028120290%_ _%$%g2030320312%_))
                       (if (eq? _%dtop20277%_ 'qq-null)
                           (let* ((_%$%g2046420471%_
                                   (lambda (_%$%g2046520468%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g2046520468%_)))
                                  (_%$%g2046320487%_
                                   (lambda (_%$%g2046520474%_)
                                     (values 'qq-list
                                             (cons _%$%g2046520474%_ '()))))
                                  (__tmp23783
                                   (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                    _%atop20275%_
                                    _%a20276%_)))
                             (declare (not safe))
                             (_%$%g2046320487%_ __tmp23783))
                           (let () (declare (not safe)) (_%default20451%_))))
                   (if (or (eq? 'qq-list _%$e20453%_)
                           (eq? 'qq-list* _%$e20453%_))
                       (let* ((_%$%g2049420501%_
                               (lambda (_%$%g2049520498%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g2049520498%_)))
                              (_%$%g2049320514%_
                               (lambda (_%$%g2049520504%_)
                                 (values _%dtop20277%_
                                         (cons _%$%g2049520504%_
                                               _%$%g2030320312%_))))
                              (__tmp23784
                               (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                _%atop20275%_
                                _%a20276%_)))
                         (declare (not safe))
                         (_%$%g2049320514%_ __tmp23784))
                       (let () (declare (not safe)) (_%default20451%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%$%g2030120517%_ _%d20278%_)))))
                               (declare (not safe))
                               (_%$%g2027920520%_ _%a20276%_)))))))))
                (_%__kont2346523466%_
                 (lambda (_%$%g1999020132%_)
                   (let ((_g23785_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           (foldr (lambda (_%$%g2014320146%_ _%$%g2014420148%_)
                                    (cons _%$%g2014320146%_ _%$%g2014420148%_))
                                  '()
                                  _%$%g1999020132%_))))
                     (begin
                       (let ((_g23786_
                              (if (##values? _g23785_)
                                  (##values-length _g23785_)
                                  1)))
                         (if (not (##fx= _g23786_ 2))
                             (error "Context expects 2 values" _g23786_)))
                       (let ((_%top20151%_ (##values-ref _g23785_ 0))
                             (_%r120152%_ (##values-ref _g23785_ 1)))
                         (let* ((_%$%g2015420170%_
                                 (lambda (_%$%g2015520167%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g2015520167%_)))
                                (_%$%g2015320248%_
                                 (lambda (_%$%g2015520173%_)
                                   (if (gx#stx-pair/null? _%$%g2015520173%_)
                                       (let ((_g23787_
                                              (gx#syntax-split-splice
                                               _%$%g2015520173%_
                                               '0)))
                                         (begin
                                           (let ((_g23788_
                                                  (if (##values? _g23787_)
                                                      (##values-length
                                                       _g23787_)
                                                      1)))
                                             (if (not (##fx= _g23788_ 2))
                                                 (error "Context expects 2 values"
                                                        _g23788_)))
                                           (let ((_%$%target2015720175%_
                                                  (##values-ref _g23787_ 0))
                                                 (_%$%tl2015920177%_
                                                  (##values-ref _g23787_ 1)))
                                             (if (gx#stx-null?
                                                  _%$%tl2015920177%_)
                                                 (letrec ((_%$%loop2016020180%_
                                                           (lambda (_%$%hd2015820183%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%r12016420185%_)
                     (if (gx#stx-pair? _%$%hd2015820183%_)
                         (let ((_%$%e2016120187%_
                                (gx#syntax-e _%$%hd2015820183%_)))
                           (let ((_%$%lp-hd2016220190%_
                                  (##car _%$%e2016120187%_))
                                 (_%$%lp-tl2016320192%_
                                  (##cdr _%$%e2016120187%_)))
                             (let ((__tmp23789
                                    (cons _%$%lp-hd2016220190%_
                                          _%$%r12016420185%_)))
                               (declare (not safe))
                               (_%$%loop2016020180%_
                                _%$%lp-tl2016320192%_
                                __tmp23789))))
                         (let* ((_%$%r12016520195%_
                                 (reverse _%$%r12016420185%_))
                                (_%$e20211%_ _%top20151%_))
                           (if (or (eq? 'qq-quote _%$e20211%_)
                                   (eq? 'qq-literal _%$e20211%_)
                                   (eq? 'qq-null _%$e20211%_))
                               (values 'qq-quote
                                       (list->vector
                                        (foldr (lambda (_%$%g2021920222%_
                                                        _%$%g2022020224%_)
                                                 (cons _%$%g2021920222%_
                                                       _%$%g2022020224%_))
                                               '()
                                               _%$%r12016520195%_)))
                               (if (eq? 'qq-list _%$e20211%_)
                                   (values 'unquote
                                           (cons (gx#datum->syntax '#f 'vector)
                                                 (foldr (lambda (_%$%g2022620229%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g2022720231%_)
                  (cons _%$%g2022620229%_ _%$%g2022720231%_))
                '()
                _%$%r12016520195%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (if (eq? 'qq-list* _%$e20211%_)
                                       (values 'unquote
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'list->vector)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'qq-list*)
                         (foldr (lambda (_%$%g2023320236%_ _%$%g2023420238%_)
                                  (cons _%$%g2023320236%_ _%$%g2023420238%_))
                                '()
                                _%$%r12016520195%_))
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (if (eq? 'qq-append _%$e20211%_)
                                           (values 'unquote
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'list->vector)
                                                         (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'qq-append)
                             (foldr (lambda (_%$%g2024020243%_
                                             _%$%g2024120245%_)
                                      (cons _%$%g2024020243%_
                                            _%$%g2024120245%_))
                                    '()
                                    _%$%r12016520195%_))
                       '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '#!void)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%loop2016020180%_
                                                      _%$%target2015720175%_
                                                      '())))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g2015420170%_
                                                    _%$%g2015520173%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g2015420170%_
                                          _%$%g2015520173%_))))))
                           (declare (not safe))
                           (_%$%g2015320248%_ _%r120152%_)))))))
                (_%__kont2346923470%_
                 (lambda (_%$%g2000120022%_)
                   (let ((_g23790_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           _%$%g2000120022%_)))
                     (begin
                       (let ((_g23791_
                              (if (##values? _g23790_)
                                  (##values-length _g23790_)
                                  1)))
                         (if (not (##fx= _g23791_ 2))
                             (error "Context expects 2 values" _g23791_)))
                       (let ((_%top20032%_ (##values-ref _g23790_ 0))
                             (_%x120033%_ (##values-ref _g23790_ 1)))
                         (let ((_%$e20035%_ _%top20032%_))
                           (if (or (eq? 'qq-quote _%$e20035%_)
                                   (eq? 'qq-literal _%$e20035%_)
                                   (eq? 'qq-null _%$e20035%_))
                               (values 'qq-quote
                                       (let* ((_%$%g2004420051%_
                                               (lambda (_%$%g2004520048%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g2004520048%_)))
                                              (_%$%g2004320067%_
                                               (lambda (_%$%g2004520054%_)
                                                 (box _%$%g2004520054%_))))
                                         (declare (not safe))
                                         (_%$%g2004320067%_ _%x120033%_)))
                               (if (or (eq? 'qq-list _%$e20035%_)
                                       (eq? 'qq-list* _%$e20035%_)
                                       (eq? 'qq-append _%$e20035%_)
                                       (eq? 'unquote _%$e20035%_))
                                   (let* ((_%$%g2007920086%_
                                           (lambda (_%$%g2008020083%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g2008020083%_)))
                                          (_%$%g2007820099%_
                                           (lambda (_%$%g2008020089%_)
                                             (values 'unquote
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'box)
                                                           (cons _%$%g2008020089%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (__tmp23792
                                           (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                            _%top20032%_
                                            _%x120033%_)))
                                     (declare (not safe))
                                     (_%$%g2007820099%_ __tmp23792))
                                   (if (eq? 'unquote-splicing _%$e20035%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '",@ after #&"
                                        _%$%g2000120022%_)
                                       '#!void)))))))))
                (_%__kont2347123472%_
                 (lambda () (values 'qq-literal _%e19945%_))))
            (let* ((_%$%g1995420102%_
                    (lambda ()
                      (if (gx#stx-box? _%__stx2344923450%_)
                          (let ((_%$%e2000220019%_
                                 (unbox (gx#syntax-e _%__stx2344923450%_))))
                            (_%__kont2346923470%_ _%$%e2000220019%_))
                          (_%__kont2347123472%_))))
                   (_%__match2356623567%_
                    (lambda (_%$%e1999120107%_
                             _%__splice2346723468%_
                             _%$%target1999220110%_
                             _%$%tl1999420112%_)
                      (letrec ((_%$%loop1999520115%_
                                (lambda (_%$%hd1999320118%_ _%$%r1999920120%_)
                                  (if (gx#stx-pair? _%$%hd1999320118%_)
                                      (let ((_%$%e1999620122%_
                                             (gx#syntax-e _%$%hd1999320118%_)))
                                        (let ((_%$%lp-tl1999820127%_
                                               (##cdr _%$%e1999620122%_))
                                              (_%$%lp-hd1999720125%_
                                               (##car _%$%e1999620122%_)))
                                          (let ((__tmp23793
                                                 (cons _%$%lp-hd1999720125%_
                                                       _%$%r1999920120%_)))
                                            (declare (not safe))
                                            (_%$%loop1999520115%_
                                             _%$%lp-tl1999820127%_
                                             __tmp23793))))
                                      (let ((_%$%r2000020130%_
                                             (reverse _%$%r1999920120%_)))
                                        (_%__kont2346523466%_
                                         _%$%r2000020130%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1999520115%_ _%$%target1999220110%_ '())))))
                   (_%$%g1995320251%_
                    (lambda ()
                      (if (gx#stx-vector? _%__stx2344923450%_)
                          (let ((_%$%e1999120107%_
                                 (vector->list
                                  (gx#syntax-e _%__stx2344923450%_))))
                            (if (gx#stx-pair/null? _%$%e1999120107%_)
                                (let ((_%__splice2346723468%_
                                       (gx#syntax-split-splice->vector
                                        _%$%e1999120107%_
                                        '0)))
                                  (let ((_%$%tl1999420112%_
                                         (##vector-ref
                                          _%__splice2346723468%_
                                          '1))
                                        (_%$%target1999220110%_
                                         (##vector-ref
                                          _%__splice2346723468%_
                                          '0)))
                                    (if (gx#stx-null? _%$%tl1999420112%_)
                                        (_%__match2356623567%_
                                         _%$%e1999120107%_
                                         _%__splice2346723468%_
                                         _%$%target1999220110%_
                                         _%$%tl1999420112%_)
                                        (_%__kont2347123472%_))))
                                (_%__kont2347123472%_)))
                          (let () (declare (not safe)) (_%$%g1995420102%_)))))
                   (_%__match2353823539%_
                    (lambda (_%$%e1997920528%_
                             _%$%hd1998020531%_
                             _%$%tl1998120533%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23794_
                           _%$%hd1998020531%_)
                          (if (gx#stx-pair? _%$%tl1998120533%_)
                              (let ((_%$%e1998220536%_
                                     (gx#syntax-e _%$%tl1998120533%_)))
                                (let ((_%$%tl1998420541%_
                                       (##cdr _%$%e1998220536%_))
                                      (_%$%hd1998320539%_
                                       (##car _%$%e1998220536%_)))
                                  (if (gx#stx-null? _%$%tl1998420541%_)
                                      (_%__kont2346123462%_ _%$%hd1998320539%_)
                                      (_%__kont2346323464%_
                                       _%$%tl1998120533%_
                                       _%$%hd1998020531%_))))
                              (_%__kont2346323464%_
                               _%$%tl1998120533%_
                               _%$%hd1998020531%_))
                          (_%__kont2346323464%_
                           _%$%tl1998120533%_
                           _%$%hd1998020531%_))))
                   (_%__match2352023521%_
                    (lambda (_%$%e1997220560%_
                             _%$%hd1997320563%_
                             _%$%tl1997420565%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23795_
                           _%$%hd1997320563%_)
                          (if (gx#stx-pair? _%$%tl1997420565%_)
                              (let ((_%$%e1997520568%_
                                     (gx#syntax-e _%$%tl1997420565%_)))
                                (let ((_%$%tl1997720573%_
                                       (##cdr _%$%e1997520568%_))
                                      (_%$%hd1997620571%_
                                       (##car _%$%e1997520568%_)))
                                  (if (gx#stx-null? _%$%tl1997720573%_)
                                      (_%__kont2345923460%_ _%$%hd1997620571%_)
                                      (_%__kont2346323464%_
                                       _%$%tl1997420565%_
                                       _%$%hd1997320563%_))))
                              (_%__kont2346323464%_
                               _%$%tl1997420565%_
                               _%$%hd1997320563%_))
                          (_%__match2353823539%_
                           _%$%e1997220560%_
                           _%$%hd1997320563%_
                           _%$%tl1997420565%_))))
                   (_%$%g1994920619%_
                    (lambda ()
                      (if (gx#stx-pair? _%__stx2344923450%_)
                          (let ((_%$%e1996520592%_
                                 (gx#syntax-e _%__stx2344923450%_)))
                            (let ((_%$%tl1996720597%_
                                   (##cdr _%$%e1996520592%_))
                                  (_%$%hd1996620595%_
                                   (##car _%$%e1996520592%_)))
                              (if (gx#identifier? _%$%hd1996620595%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23796_
                                       _%$%hd1996620595%_)
                                      (if (gx#stx-pair? _%$%tl1996720597%_)
                                          (let ((_%$%e1996820600%_
                                                 (gx#syntax-e
                                                  _%$%tl1996720597%_)))
                                            (let ((_%$%tl1997020605%_
                                                   (##cdr _%$%e1996820600%_))
                                                  (_%$%hd1996920603%_
                                                   (##car _%$%e1996820600%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1997020605%_)
                                                  (_%__kont2345723458%_
                                                   _%$%hd1996920603%_)
                                                  (_%__kont2346323464%_
                                                   _%$%tl1996720597%_
                                                   _%$%hd1996620595%_))))
                                          (_%__kont2346323464%_
                                           _%$%tl1996720597%_
                                           _%$%hd1996620595%_))
                                      (_%__match2352023521%_
                                       _%$%e1996520592%_
                                       _%$%hd1996620595%_
                                       _%$%tl1996720597%_))
                                  (_%__kont2346323464%_
                                   _%$%tl1996720597%_
                                   _%$%hd1996620595%_))))
                          (let () (declare (not safe)) (_%$%g1995320251%_)))))
                   (_%$%g1994820626%_
                    (lambda ()
                      (if (gx#identifier? _%e19945%_)
                          (_%__kont2345523456%_)
                          (let () (declare (not safe)) (_%$%g1994920619%_)))))
                   (_%$%g1994720649%_
                    (lambda ()
                      (if (gx#stx-pair? _%__stx2344923450%_)
                          (let ((_%$%e1995820631%_
                                 (gx#syntax-e _%__stx2344923450%_)))
                            (let ((_%$%tl1996020636%_
                                   (##cdr _%$%e1995820631%_))
                                  (_%$%hd1995920634%_
                                   (##car _%$%e1995820631%_)))
                              (if (gx#identifier? _%$%hd1995920634%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23797_
                                       _%$%hd1995920634%_)
                                      (if (gx#stx-pair? _%$%tl1996020636%_)
                                          (let ((_%$%e1996120639%_
                                                 (gx#syntax-e
                                                  _%$%tl1996020636%_)))
                                            (let ((_%$%tl1996320644%_
                                                   (##cdr _%$%e1996120639%_))
                                                  (_%$%hd1996220642%_
                                                   (##car _%$%e1996120639%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1996320644%_)
                                                  (_%__kont2345323454%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1994820626%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1994820626%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1994820626%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1994820626%_)))))
                          (let () (declare (not safe)) (_%$%g1994820626%_))))))
              (if (gx#stx-null? _%__stx2344923450%_)
                  (_%__kont2345123452%_)
                  (let () (declare (not safe)) (_%$%g1994720649%_))))))))
    (define gerbil/core/sugar~QuasiquoteExpander#unquote-expand
      (lambda (_%e19697%_)
        (let* ((_%__stx2357323574%_ _%e19697%_)
               (_%$%g1970819749%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2357323574%_))))
          (let ((_%__kont2357523576%_ (lambda () (values 'qq-null '())))
                (_%__kont2357723578%_ (lambda () (values 'unquote _%e19697%_)))
                (_%__kont2357923580%_
                 (lambda (_%$%g1971019917%_)
                   (values 'unquote
                           (cons (gx#datum->syntax '#f 'apply)
                                 (cons (gx#datum->syntax '#f 'qq-append)
                                       (cons _%$%g1971019917%_ '()))))))
                (_%__kont2358123582%_
                 (lambda (_%$%g1971719887%_)
                   (values 'qq-list _%$%g1971719887%_)))
                (_%__kont2358323584%_
                 (lambda (_%$%g1972119865%_)
                   (values 'qq-list* _%$%g1972119865%_)))
                (_%__kont2358523586%_
                 (lambda (_%$%g1972519842%_)
                   (values 'qq-append _%$%g1972519842%_)))
                (_%__kont2358723588%_ (lambda () (values 'qq-null '())))
                (_%__kont2358923590%_
                 (lambda (_%$%g1973519792%_)
                   (values 'qq-quote _%$%g1973519792%_)))
                (_%__kont2359123592%_ (lambda () (values 'unquote _%e19697%_)))
                (_%__kont2359323594%_
                 (lambda () (values 'qq-literal _%e19697%_))))
            (let* ((_%__match2368223683%_
                    (lambda (_%$%e1973619776%_
                             _%$%hd1973719779%_
                             _%$%tl1973819781%_
                             _%$%e1973919784%_
                             _%$%hd1974019787%_
                             _%$%tl1974119789%_)
                      (if (gx#stx-null? _%$%tl1974119789%_)
                          (_%__kont2358923590%_ _%$%hd1974019787%_)
                          (_%__kont2359123592%_))))
                   (_%__match2365423655%_
                    (lambda (_%$%e1972919811%_
                             _%$%hd1973019814%_
                             _%$%tl1973119816%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23798_
                           _%$%hd1973019814%_)
                          (if (gx#stx-pair? _%$%tl1973119816%_)
                              (let ((_%$%e1973219819%_
                                     (gx#syntax-e _%$%tl1973119816%_)))
                                (let ((_%$%tl1973419824%_
                                       (##cdr _%$%e1973219819%_))
                                      (_%$%hd1973319822%_
                                       (##car _%$%e1973219819%_)))
                                  (if (gx#stx-null? _%$%hd1973319822%_)
                                      (if (gx#stx-null? _%$%tl1973419824%_)
                                          (_%__kont2358723588%_)
                                          (_%__kont2359123592%_))
                                      (_%__match2368223683%_
                                       _%$%e1972919811%_
                                       _%$%hd1973019814%_
                                       _%$%tl1973119816%_
                                       _%$%e1973219819%_
                                       _%$%hd1973319822%_
                                       _%$%tl1973419824%_))))
                              (_%__kont2359123592%_))
                          (_%__kont2359123592%_))))
                   (_%__match2364423645%_
                    (lambda (_%$%e1972619834%_
                             _%$%hd1972719837%_
                             _%$%tl1972819839%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23799_
                           _%$%hd1972719837%_)
                          (_%__kont2358523586%_ _%$%tl1972819839%_)
                          (_%__match2365423655%_
                           _%$%e1972619834%_
                           _%$%hd1972719837%_
                           _%$%tl1972819839%_))))
                   (_%__match2363423635%_
                    (lambda (_%$%e1972219857%_
                             _%$%hd1972319860%_
                             _%$%tl1972419862%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23800_
                           _%$%hd1972319860%_)
                          (_%__kont2358323584%_ _%$%tl1972419862%_)
                          (_%__match2364423645%_
                           _%$%e1972219857%_
                           _%$%hd1972319860%_
                           _%$%tl1972419862%_))))
                   (_%__match2362423625%_
                    (lambda (_%$%e1971819879%_
                             _%$%hd1971919882%_
                             _%$%tl1972019884%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23801_
                           _%$%hd1971919882%_)
                          (_%__kont2358123582%_ _%$%tl1972019884%_)
                          (_%__match2363423635%_
                           _%$%e1971819879%_
                           _%$%hd1971919882%_
                           _%$%tl1972019884%_))))
                   (_%$%g1970019928%_
                    (lambda ()
                      (if (gx#stx-pair? _%__stx2357323574%_)
                          (let ((_%$%e1971119901%_
                                 (gx#syntax-e _%__stx2357323574%_)))
                            (let ((_%$%tl1971319906%_
                                   (##cdr _%$%e1971119901%_))
                                  (_%$%hd1971219904%_
                                   (##car _%$%e1971119901%_)))
                              (if (gx#identifier? _%$%hd1971219904%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23802_
                                       _%$%hd1971219904%_)
                                      (if (gx#stx-pair? _%$%tl1971319906%_)
                                          (let ((_%$%e1971419909%_
                                                 (gx#syntax-e
                                                  _%$%tl1971319906%_)))
                                            (let ((_%$%tl1971619914%_
                                                   (##cdr _%$%e1971419909%_))
                                                  (_%$%hd1971519912%_
                                                   (##car _%$%e1971419909%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1971619914%_)
                                                  (_%__kont2357923580%_
                                                   _%$%hd1971519912%_)
                                                  (_%__kont2359123592%_))))
                                          (_%__kont2359123592%_))
                                      (_%__match2362423625%_
                                       _%$%e1971119901%_
                                       _%$%hd1971219904%_
                                       _%$%tl1971319906%_))
                                  (_%__kont2359123592%_))))
                          (_%__kont2359323594%_))))
                   (_%$%g1969919935%_
                    (lambda ()
                      (if (gx#identifier? _%e19697%_)
                          (_%__kont2357723578%_)
                          (let () (declare (not safe)) (_%$%g1970019928%_))))))
              (if (gx#stx-null? _%__stx2357323574%_)
                  (_%__kont2357523576%_)
                  (let () (declare (not safe)) (_%$%g1969919935%_))))))))
    (define gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
      (lambda (_%top19450%_ _%x19451%_)
        (let* ((_%$%g1945319460%_
                (lambda (_%$%g1945419457%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1945419457%_)))
               (_%$%g1945219694%_
                (lambda (_%$%g1945419463%_)
                  (let ((_%$e19475%_ _%top19450%_))
                    (if (or (eq? 'unquote _%$e19475%_)
                            (eq? 'qq-literal _%$e19475%_))
                        _%x19451%_
                        (if (eq? 'qq-null _%$e19475%_)
                            (cons (gx#datum->syntax '#f 'qq-quote)
                                  (cons '() '()))
                            (if (eq? 'qq-quote _%$e19475%_)
                                (cons (gx#datum->syntax '#f 'qq-quote)
                                      (cons _%$%g1945419463%_ '()))
                                (if (eq? 'qq-list* _%$e19475%_)
                                    (let* ((_%__stx2369323694%_ _%x19451%_)
                                           (_%$%g1948319528%_
                                            (lambda ()
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%__stx2369323694%_))))
                                      (let ((_%__kont2369523696%_
                                             (lambda (_%$%g1948519665%_
                                                      _%$%g1948619666%_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'qq-append)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'qq-list)
                         (foldr (lambda (_%$%g1968319686%_ _%$%g1968419688%_)
                                  (cons _%$%g1968319686%_ _%$%g1968419688%_))
                                '()
                                _%$%g1948619666%_))
                   (cons (cons (gx#datum->syntax '#f 'unquote-splicing)
                               (cons _%$%g1948519665%_ '()))
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%__kont2369923700%_
                                             (lambda (_%$%g1950519586%_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'qq-list)
                                                     (foldr (lambda (_%$%g1960619609%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g1960719611%_)
                      (cons _%$%g1960619609%_ _%$%g1960719611%_))
                    '()
                    _%$%g1950519586%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%__kont2370323704%_
                                             (lambda ()
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'qq-list*)
                                                     _%$%g1945419463%_))))
                                        (let* ((_%__match2377423775%_
                                                (lambda (_%__splice2370123702%_
                                                         _%$%target1950619540%_
                                                         _%$%tl1950819542%_
                                                         _%$%e1951519545%_
                                                         _%$%hd1951619548%_
                                                         _%$%tl1951719550%_
                                                         _%$%e1951819553%_
                                                         _%$%hd1951919556%_
                                                         _%$%tl1952019558%_
                                                         _%$%e1952119561%_
                                                         _%$%hd1952219564%_
                                                         _%$%tl1952319566%_)
                                                  (letrec ((_%$%loop1950919569%_
                                                            (lambda (_%$%hd1950719572%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%elems1951319574%_)
                      (if (gx#stx-pair? _%$%hd1950719572%_)
                          (let ((_%$%e1951019576%_
                                 (gx#syntax-e _%$%hd1950719572%_)))
                            (let ((_%$%lp-tl1951219581%_
                                   (##cdr _%$%e1951019576%_))
                                  (_%$%lp-hd1951119579%_
                                   (##car _%$%e1951019576%_)))
                              (let ((__tmp23803
                                     (cons _%$%lp-hd1951119579%_
                                           _%$%elems1951319574%_)))
                                (declare (not safe))
                                (_%$%loop1950919569%_
                                 _%$%lp-tl1951219581%_
                                 __tmp23803))))
                          (let ((_%$%elems1951419584%_
                                 (reverse _%$%elems1951319574%_)))
                            (declare (not safe))
                            (_%__kont2369923700%_ _%$%elems1951419584%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop1950919569%_
                                                       _%$%target1950619540%_
                                                       '())))))
                                               (_%__match2376023761%_
                                                (lambda (_%__splice2370123702%_
                                                         _%$%target1950619540%_
                                                         _%$%tl1950819542%_
                                                         _%$%e1951519545%_
                                                         _%$%hd1951619548%_
                                                         _%$%tl1951719550%_
                                                         _%$%e1951819553%_
                                                         _%$%hd1951919556%_
                                                         _%$%tl1952019558%_)
                                                  (if (gx#free-identifier=?
                                                       gerbil/core/sugar~QuasiquoteExpander#_g23804_
                                                       _%$%hd1951919556%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl1952019558%_)
                                                          (let ((_%$%e1952119561%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1952019558%_)))
                    (let ((_%$%tl1952319566%_ (##cdr _%$%e1952119561%_))
                          (_%$%hd1952219564%_ (##car _%$%e1952119561%_)))
                      (if (gx#stx-null? _%$%hd1952219564%_)
                          (if (gx#stx-null? _%$%tl1952319566%_)
                              (if (gx#stx-null? _%$%tl1951719550%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%__match2377423775%_
                                     _%__splice2370123702%_
                                     _%$%target1950619540%_
                                     _%$%tl1950819542%_
                                     _%$%e1951519545%_
                                     _%$%hd1951619548%_
                                     _%$%tl1951719550%_
                                     _%$%e1951819553%_
                                     _%$%hd1951919556%_
                                     _%$%tl1952019558%_
                                     _%$%e1952119561%_
                                     _%$%hd1952219564%_
                                     _%$%tl1952319566%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont2370323704%_)))
                              (let ()
                                (declare (not safe))
                                (_%__kont2370323704%_)))
                          (let ()
                            (declare (not safe))
                            (_%__kont2370323704%_)))))
                  (let () (declare (not safe)) (_%__kont2370323704%_)))
              (let () (declare (not safe)) (_%__kont2370323704%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__match2373823739%_
                                                (lambda (_%__splice2369723698%_
                                                         _%$%target1948719619%_
                                                         _%$%tl1948919621%_
                                                         _%$%e1949619624%_
                                                         _%$%hd1949719627%_
                                                         _%$%tl1949819629%_
                                                         _%$%e1949919632%_
                                                         _%$%hd1950019635%_
                                                         _%$%tl1950119637%_
                                                         _%$%e1950219640%_
                                                         _%$%hd1950319643%_
                                                         _%$%tl1950419645%_)
                                                  (letrec ((_%$%loop1949019648%_
                                                            (lambda (_%$%hd1948819651%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%elems1949419653%_)
                      (if (gx#stx-pair? _%$%hd1948819651%_)
                          (let ((_%$%e1949119655%_
                                 (gx#syntax-e _%$%hd1948819651%_)))
                            (let ((_%$%lp-tl1949319660%_
                                   (##cdr _%$%e1949119655%_))
                                  (_%$%lp-hd1949219658%_
                                   (##car _%$%e1949119655%_)))
                              (let ((__tmp23805
                                     (cons _%$%lp-hd1949219658%_
                                           _%$%elems1949419653%_)))
                                (declare (not safe))
                                (_%$%loop1949019648%_
                                 _%$%lp-tl1949319660%_
                                 __tmp23805))))
                          (let ((_%$%elems1949519663%_
                                 (reverse _%$%elems1949419653%_)))
                            (declare (not safe))
                            (_%__kont2369523696%_
                             _%$%hd1950319643%_
                             _%$%elems1949519663%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop1949019648%_
                                                       _%$%target1948719619%_
                                                       '()))))))
                                          (if (gx#stx-pair/null?
                                               _%__stx2369323694%_)
                                              (if (fx>= (gx#stx-length
                                                         _%__stx2369323694%_)
                                                        '1)
                                                  (let ((_%__splice2369723698%_
                                                         (gx#syntax-split-splice->vector
                                                          _%__stx2369323694%_
                                                          '1)))
                                                    (let ((_%$%tl1948919621%_
                                                           (##vector-ref
                                                            _%__splice2369723698%_
                                                            '1))
                                                          (_%$%target1948719619%_
                                                           (##vector-ref
                                                            _%__splice2369723698%_
                                                            '0)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1948919621%_)
                                                          (let ((_%$%e1949619624%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1948919621%_)))
                    (let ((_%$%tl1949819629%_ (##cdr _%$%e1949619624%_))
                          (_%$%hd1949719627%_ (##car _%$%e1949619624%_)))
                      (if (gx#stx-pair? _%$%hd1949719627%_)
                          (let ((_%$%e1949919632%_
                                 (gx#syntax-e _%$%hd1949719627%_)))
                            (let ((_%$%tl1950119637%_
                                   (##cdr _%$%e1949919632%_))
                                  (_%$%hd1950019635%_
                                   (##car _%$%e1949919632%_)))
                              (if (gx#identifier? _%$%hd1950019635%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23806_
                                       _%$%hd1950019635%_)
                                      (if (gx#stx-pair? _%$%tl1950119637%_)
                                          (let ((_%$%e1950219640%_
                                                 (gx#syntax-e
                                                  _%$%tl1950119637%_)))
                                            (let ((_%$%tl1950419645%_
                                                   (##cdr _%$%e1950219640%_))
                                                  (_%$%hd1950319643%_
                                                   (##car _%$%e1950219640%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1950419645%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl1949819629%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__match2373823739%_
                                                         _%__splice2369723698%_
                                                         _%$%target1948719619%_
                                                         _%$%tl1948919621%_
                                                         _%$%e1949619624%_
                                                         _%$%hd1949719627%_
                                                         _%$%tl1949819629%_
                                                         _%$%e1949919632%_
                                                         _%$%hd1950019635%_
                                                         _%$%tl1950119637%_
                                                         _%$%e1950219640%_
                                                         _%$%hd1950319643%_
                                                         _%$%tl1950419645%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__kont2370323704%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont2370323704%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont2370323704%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%__match2376023761%_
                                         _%__splice2369723698%_
                                         _%$%target1948719619%_
                                         _%$%tl1948919621%_
                                         _%$%e1949619624%_
                                         _%$%hd1949719627%_
                                         _%$%tl1949819629%_
                                         _%$%e1949919632%_
                                         _%$%hd1950019635%_
                                         _%$%tl1950119637%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont2370323704%_)))))
                          (let ()
                            (declare (not safe))
                            (_%__kont2370323704%_)))))
                  (let () (declare (not safe)) (_%__kont2370323704%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont2370323704%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%__kont2370323704%_))))))
                                    (if (eq? 'qq-list _%$e19475%_)
                                        (cons (gx#datum->syntax '#f 'qq-list)
                                              _%$%g1945419463%_)
                                        (if (eq? 'qq-append _%$e19475%_)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'qq-append)
                                                  _%$%g1945419463%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"quasiquote-expand-1 error"
                                             _%top19450%_
                                             _%x19451%_)))))))))))
          (declare (not safe))
          (_%$%g1945219694%_ _%x19451%_))))
    (define gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand
      (lambda (_%e19445%_)
        (let ((_g23807_
               (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                _%e19445%_)))
          (begin
            (let ((_g23808_
                   (if (##values? _g23807_) (##values-length _g23807_) 1)))
              (if (not (##fx= _g23808_ 2))
                  (error "Context expects 2 values" _g23808_)))
            (let ((_%top19447%_ (##values-ref _g23807_ 0))
                  (_%arg19448%_ (##values-ref _g23807_ 1)))
              (begin
                (if (eq? _%top19447%_ 'unquote-splicing)
                    (gx#raise-syntax-error '#f '",@ after `" _%e19445%_)
                    '#!void)
                (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                 _%top19447%_
                 _%arg19448%_)))))))))
