(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gx[1]#_g250324_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250325_|
    (##structure
     gx#syntax-quote::t
     'expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250326_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250327_|
    (##structure
     gx#syntax-quote::t
     'make-syntax-pattern
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250328_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250329_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250330_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-depth
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250331_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-e
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250332_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250333_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-depth-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250334_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-e-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250335_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250336_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-depth
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250337_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-e
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250338_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250339_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-depth-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g250340_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-e-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gx[:0:]#syntax-pattern|
      (let ((__obj250171
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj250171
         'gx#syntax-pattern::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj250171 'syntax-pattern '3 '#f '#f)
        (##unchecked-structure-set! __obj250171 |gx[1]#_g250324_| '5 '#f '#f)
        (##unchecked-structure-set! __obj250171 '(id depth) '7 '#f '#f)
        (##unchecked-structure-set! __obj250171 '(e id depth) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj250171
         (cons |gx[1]#_g250325_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj250171 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj250171 '#f '11 '#f '#f)
        (##unchecked-structure-set! __obj250171 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj250171 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj250171 |gx[1]#_g250326_| '4 '#f '#f)
        (##unchecked-structure-set! __obj250171 |gx[1]#_g250327_| '15 '#f '#f)
        (##unchecked-structure-set! __obj250171 |gx[1]#_g250328_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj250171
         (cons (cons 'id |gx[1]#_g250329_|)
               (cons (cons 'depth |gx[1]#_g250330_|)
                     (cons (cons 'e |gx[1]#_g250331_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj250171
         (cons (cons 'id |gx[1]#_g250332_|)
               (cons (cons 'depth |gx[1]#_g250333_|)
                     (cons (cons 'e |gx[1]#_g250334_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj250171
         (cons (cons 'id |gx[1]#_g250335_|)
               (cons (cons 'depth |gx[1]#_g250336_|)
                     (cons (cons 'e |gx[1]#_g250337_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj250171
         (cons (cons 'id |gx[1]#_g250338_|)
               (cons (cons 'depth |gx[1]#_g250339_|)
                     (cons (cons 'e |gx[1]#_g250340_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set! __obj250171 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj250171 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj250171 '() '22 '#f '#f)
        __obj250171))
    (define |gx[:0:]#syntax-split-splice*|
      (lambda (_%$stx248610%_)
        (let* ((_%$%g248614248636%_
                (lambda (_%$%g248615248632%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g248615248632%_))))
               (_%$%g248613248706%_
                (lambda (_%$%g248615248640%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g248615248640%_))
                      (let ((_%$%e248619248643%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g248615248640%_))))
                        (let ((_%$%hd248620248647%_
                               (##car _%$%e248619248643%_))
                              (_%$%tl248621248650%_
                               (##cdr _%$%e248619248643%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl248621248650%_))
                              (let ((_%$%e248622248653%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl248621248650%_))))
                                (let ((_%$%hd248623248657%_
                                       (##car _%$%e248622248653%_))
                                      (_%$%tl248624248660%_
                                       (##cdr _%$%e248622248653%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl248624248660%_))
                                      (let ((_%$%e248625248663%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl248624248660%_))))
                                        (let ((_%$%hd248626248667%_
                                               (##car _%$%e248625248663%_))
                                              (_%$%tl248627248670%_
                                               (##cdr _%$%e248625248663%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl248627248670%_))
                                              (let ((_%$%e248628248673%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl248627248670%_))))
                                                (let ((_%$%hd248629248677%_
                                                       (##car _%$%e248628248673%_))
                                                      (_%$%tl248630248680%_
                                                       (##cdr _%$%e248628248673%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl248630248680%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'let))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'lp))
                          (cons (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'rest))
                                            (cons _%$%hd248623248657%_ '()))
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'r))
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f '@list))
                      '())
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'if))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'stx-pair?))
                                                        (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'rest))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'match))
                      (cons (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'syntax-e))
                                  (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0 '#f 'rest))
                                        '()))
                            (cons (cons (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 '@list))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'hd))
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'rest))))
                                        (cons (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'lp))
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'rest))
                                                          (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'cons))
                              (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'hd))
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'r))
                                          '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  '())))
                (cons (cons (let ()
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'let))
                            (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'lp))
                                  (cons (cons (cons _%$%hd248626248667%_
                                                    (cons _%$%hd248626248667%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'l))
                                                          (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'r))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'r))
                        (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'rest))
                              '()))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'cond))
                                                    (cons (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'null?))
                              (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'l))
                                    '()))
                        (cons (cons _%$%hd248629248677%_
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'l))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0 '#f 'r))
                                                '())))
                              '()))
                  (cons (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'fxpositive?))
                                    (cons _%$%hd248626248667%_ '()))
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'lp))
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'fx1-))
                                                      (cons _%$%hd248626248667%_
                                                            '()))
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'cdr))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'l))
                          '()))
              (cons (cons (let ()
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'cons))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'car))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'l))
                                            '()))
                                (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'r))
                                      '())))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'else))
                                    (cons (cons _%$%hd248629248677%_
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'reverse!))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'l))
                          '()))
              (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'r))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))))
                      '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              (let ()
                (declare (not safe))
                (_%$%g248614248636%_ _%$%g248615248640%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g248614248636%_
                                                 _%$%g248615248640%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g248614248636%_
                                         _%$%g248615248640%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g248614248636%_ _%$%g248615248640%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g248614248636%_ _%$%g248615248640%_))))))
          (declare (not safe))
          (_%$%g248613248706%_ _%$stx248610%_))))))
