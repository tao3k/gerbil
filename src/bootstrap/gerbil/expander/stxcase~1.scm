(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gx[1]#_g249541_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249542_|
    (##structure
     gx#syntax-quote::t
     'expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249543_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249544_|
    (##structure
     gx#syntax-quote::t
     'make-syntax-pattern
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249545_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249546_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249547_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-depth
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249548_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-e
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249549_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249550_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-depth-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249551_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-e-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249552_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249553_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-depth
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249554_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-e
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249555_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249556_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-depth-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249557_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-e-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gx[:0:]#syntax-pattern|
      (let ((__obj249388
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
         __obj249388
         'gx#syntax-pattern::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj249388 'syntax-pattern '3 '#f '#f)
        (##unchecked-structure-set! __obj249388 |gx[1]#_g249541_| '5 '#f '#f)
        (##unchecked-structure-set! __obj249388 '(id depth) '7 '#f '#f)
        (##unchecked-structure-set! __obj249388 '(e id depth) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj249388
         (cons |gx[1]#_g249542_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj249388 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj249388 '#f '11 '#f '#f)
        (##unchecked-structure-set! __obj249388 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj249388 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj249388 |gx[1]#_g249543_| '4 '#f '#f)
        (##unchecked-structure-set! __obj249388 |gx[1]#_g249544_| '15 '#f '#f)
        (##unchecked-structure-set! __obj249388 |gx[1]#_g249545_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj249388
         (cons (cons 'id |gx[1]#_g249546_|)
               (cons (cons 'depth |gx[1]#_g249547_|)
                     (cons (cons 'e |gx[1]#_g249548_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj249388
         (cons (cons 'id |gx[1]#_g249549_|)
               (cons (cons 'depth |gx[1]#_g249550_|)
                     (cons (cons 'e |gx[1]#_g249551_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj249388
         (cons (cons 'id |gx[1]#_g249552_|)
               (cons (cons 'depth |gx[1]#_g249553_|)
                     (cons (cons 'e |gx[1]#_g249554_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj249388
         (cons (cons 'id |gx[1]#_g249555_|)
               (cons (cons 'depth |gx[1]#_g249556_|)
                     (cons (cons 'e |gx[1]#_g249557_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set! __obj249388 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj249388 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj249388 '() '22 '#f '#f)
        __obj249388))
    (define |gx[:0:]#syntax-split-splice*|
      (lambda (_%$stx247827%_)
        (let* ((_%$%g247831247853%_
                (lambda (_%$%g247832247849%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g247832247849%_))))
               (_%$%g247830247923%_
                (lambda (_%$%g247832247857%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g247832247857%_))
                      (let ((_%$%e247836247860%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g247832247857%_))))
                        (let ((_%$%hd247837247864%_
                               (##car _%$%e247836247860%_))
                              (_%$%tl247838247867%_
                               (##cdr _%$%e247836247860%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl247838247867%_))
                              (let ((_%$%e247839247870%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl247838247867%_))))
                                (let ((_%$%hd247840247874%_
                                       (##car _%$%e247839247870%_))
                                      (_%$%tl247841247877%_
                                       (##cdr _%$%e247839247870%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl247841247877%_))
                                      (let ((_%$%e247842247880%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl247841247877%_))))
                                        (let ((_%$%hd247843247884%_
                                               (##car _%$%e247842247880%_))
                                              (_%$%tl247844247887%_
                                               (##cdr _%$%e247842247880%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl247844247887%_))
                                              (let ((_%$%e247845247890%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl247844247887%_))))
                                                (let ((_%$%hd247846247894%_
                                                       (##car _%$%e247845247890%_))
                                                      (_%$%tl247847247897%_
                                                       (##cdr _%$%e247845247890%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl247847247897%_))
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
                                            (cons _%$%hd247840247874%_ '()))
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
                                  (cons (cons (cons _%$%hd247843247884%_
                                                    (cons _%$%hd247843247884%_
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
                        (cons (cons _%$%hd247846247894%_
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
                                    (cons _%$%hd247843247884%_ '()))
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'lp))
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'fx1-))
                                                      (cons _%$%hd247843247884%_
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
                                    (cons (cons _%$%hd247846247894%_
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
                (_%$%g247831247853%_ _%$%g247832247857%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g247831247853%_
                                                 _%$%g247832247857%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g247831247853%_
                                         _%$%g247832247857%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g247831247853%_ _%$%g247832247857%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g247831247853%_ _%$%g247832247857%_))))))
          (declare (not safe))
          (_%$%g247830247923%_ _%$stx247827%_))))))
