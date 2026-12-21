(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define make-scheme-readtable__%
    (lambda (_%brackets227303%_ _%braces227304%_)
      (let ((_%rt227306%_ (##make-standard-readtable)))
        (macro-readtable-bracket-handler-set! _%rt227306%_ _%brackets227303%_)
        (macro-readtable-brace-handler-set! _%rt227306%_ _%braces227304%_)
        _%rt227306%_)))
  (define make-scheme-readtable__0
    (lambda ()
      (let* ((_%brackets227312%_ '#f) (_%braces227314%_ '#f))
        (make-scheme-readtable__% _%brackets227312%_ _%braces227314%_))))
  (define make-scheme-readtable__1
    (lambda (_%brackets227316%_)
      (let ((_%braces227318%_ '#f))
        (make-scheme-readtable__% _%brackets227316%_ _%braces227318%_))))
  (define make-scheme-readtable
    (lambda (#!optional
             (_g227334_ '#!missing-argument)
             (_g227335_ '#!missing-argument))
      (cond ((##eq? _g227334_ '#!missing-argument) (make-scheme-readtable__0))
            ((##eq? _g227335_ '#!missing-argument)
             (make-scheme-readtable__1 _g227334_))
            (else (make-scheme-readtable__% _g227334_ _g227335_)))))
  (define __make-readtable
    (lambda ()
      (let ((_%rt227300%_ (make-scheme-readtable__% '@list '@method)))
        (macro-readtable-write-extended-read-macros?-set! _%rt227300%_ '#t)
        (##readtable-char-sharp-handler-set!
         _%rt227300%_
         '#\!
         __read-sharp-bang)
        (##readtable-char-sharp-handler-set!
         _%rt227300%_
         '#\"
         __read-sharp-template)
        (##readtable-char-sharp-handler-set!
         _%rt227300%_
         '#\$
         __read-sharp-template)
        _%rt227300%_)))
  (define __readtable-bracket-keyword-set!
    (lambda (_%rt227296%_ _%kw227297%_)
      (macro-readtable-bracket-handler-set! _%rt227296%_ _%kw227297%_)
      _%rt227296%_))
  (define __read-sharp-bang
    (lambda (_%re227287%_ _%next227288%_ _%start-pos227289%_)
      (if (eq? _%start-pos227289%_ '0)
          (let* ((_%line227291%_
                  (##read-line
                   (macro-readenv-port _%re227287%_)
                   '#\newline
                   '#f
                   (##greatest-fixnum)))
                 (_%script-line227293%_
                  (substring
                   _%line227291%_
                   '1
                   (string-length _%line227291%_))))
            (macro-readenv-script-line-set! _%re227287%_ _%script-line227293%_)
            (##script-marker))
          (##read-sharp-bang
           _%re227287%_
           _%next227288%_
           _%start-pos227289%_))))
  (define __read-sharp-template
    (lambda (_%re227146%_ _%next227147%_ _%start-pos227148%_)
      (letrec* ((_%port227150%_ (macro-readenv-port _%re227146%_))
                (_%rt227153%_ (macro-readenv-readtable _%re227146%_))
                (_%fail227154%_
                 (lambda (_%kind227284%_ . _%args227285%_)
                   (apply ##raise-datum-parsing-exception
                          _%kind227284%_
                          _%re227146%_
                          _%args227285%_)))
                (_%wrap-at227155%_
                 (lambda (_%pos227281%_ _%x227282%_)
                   (macro-readenv-filepos-set! _%re227146%_ _%pos227281%_)
                   (macro-readenv-wrap _%re227146%_ _%x227282%_)))
                (_%read-next227156%_
                 (lambda ()
                   (let ((_%c227279%_ (read-char _%port227150%_)))
                     (if (eof-object? _%c227279%_)
                         (begin
                           (_%fail227154%_ 'incomplete-form-eof-reached)
                           '#!eof)
                         _%c227279%_))))
                (_%code->char227157%_
                 (lambda (_%n227273%_)
                   (if (or (fx> _%n227273%_ '1114111)
                           (and (fx>= _%n227273%_ '55296)
                                (fx<= _%n227273%_ '57343)))
                       (begin (_%fail227154%_ 'character-out-of-range) '#\null)
                       (integer->char _%n227273%_))))
                (_%digit227158%_
                 (lambda (_%c227264%_ _%radix227265%_)
                   (if (char? _%c227264%_)
                       (let ((_%n227271%_
                              (if (and (##char>=? _%c227264%_ '#\0)
                                       (##char<=? _%c227264%_ '#\9))
                                  (let ((_g227323_
                                         (##char->integer _%c227264%_))
                                        (_g227324_ '48))
                                    (let ((_g227325_
                                           (##fx-? _g227323_ _g227324_)))
                                      (if _g227325_
                                          _g227325_
                                          (fx- _g227323_ _g227324_))))
                                  (if (and (##char>=? _%c227264%_ '#\a)
                                           (##char<=? _%c227264%_ '#\f))
                                      (let ((_g227327_
                                             (##char->integer _%c227264%_))
                                            (_g227328_ '87))
                                        (let ((_g227329_
                                               (##fx-? _g227327_ _g227328_)))
                                          (if _g227329_
                                              _g227329_
                                              (fx- _g227327_ _g227328_))))
                                      (if (and (##char>=? _%c227264%_ '#\A)
                                               (##char<=? _%c227264%_ '#\F))
                                          (let ((_g227331_
                                                 (##char->integer _%c227264%_))
                                                (_g227332_ '55))
                                            (let ((_g227333_
                                                   (##fx-? _g227331_
                                                           _g227332_)))
                                              (if _g227333_
                                                  _g227333_
                                                  (fx- _g227331_ _g227332_))))
                                          _%radix227265%_)))))
                         (if (fx< _%n227271%_ _%radix227265%_)
                             _%n227271%_
                             '#f))
                       '#f)))
                (_%read-number227159%_
                 (lambda (_%radix227253%_ _%count227254%_ _%n227255%_)
                   (let _%loop227257%_ ((_%i227259%_ '0)
                                        (_%n227260%_ _%n227255%_))
                     (let ((_%d227262%_
                            (if (fx< _%i227259%_ _%count227254%_)
                                (_%digit227158%_
                                 (peek-char _%port227150%_)
                                 _%radix227253%_)
                                '#f)))
                       (if _%d227262%_
                           (begin
                             (read-char _%port227150%_)
                             (_%loop227257%_
                              (fx+ _%i227259%_ '1)
                              (if (fx> _%n227260%_ '1114111)
                                  _%n227260%_
                                  (fx+ (fx* _%n227260%_ _%radix227253%_)
                                       _%d227262%_))))
                           (values _%i227259%_ _%n227260%_))))))
                (_%read-hex-semicolon227160%_
                 (lambda ()
                   (let ((_g227336_
                          (_%read-number227159%_ '16 (##greatest-fixnum) '0)))
                     (begin
                       #!void
                       (let ((_%count227246%_ (##values-ref _g227336_ 0))
                             (_%n227247%_ (##values-ref _g227336_ 1)))
                         (if (fx= _%count227246%_ '0)
                             (let ()
                               (_%fail227154%_ 'invalid-hex-escape)
                               '#\null)
                             (if (macro-readtable-r7rs-compatible-read?
                                  _%rt227153%_)
                                 (if (eqv? (peek-char _%port227150%_) '#\;)
                                     (let ()
                                       (read-char _%port227150%_)
                                       (_%code->char227157%_ _%n227247%_))
                                     (let ()
                                       (_%fail227154%_ 'invalid-hex-escape)
                                       '#\null))
                                 (_%code->char227157%_ _%n227247%_))))))))
                (_%read-hex227161%_
                 (lambda (_%count227240%_)
                   (let ((_g227337_
                          (_%read-number227159%_ '16 _%count227240%_ '0)))
                     (begin
                       #!void
                       (let ((_%i227242%_ (##values-ref _g227337_ 0))
                             (_%n227243%_ (##values-ref _g227337_ 1)))
                         (if (fx= _%i227242%_ _%count227240%_)
                             (_%code->char227157%_ _%n227243%_)
                             (begin
                               (_%fail227154%_ 'invalid-hex-escape)
                               '#\null)))))))
                (_%read-escape227162%_
                 (lambda ()
                   (let ((_%c227215%_ (_%read-next227156%_)))
                     (if (char? _%c227215%_)
                         (let ((_%$e227218%_ (_%digit227158%_ _%c227215%_ '8)))
                           (if _%$e227218%_
                               (let* ((_%d227221%_ _%$e227218%_)
                                      (_g227338_
                                       (_%read-number227159%_
                                        '8
                                        (if (fx< _%d227221%_ '4) '2 '1)
                                        _%d227221%_)))
                                 (begin
                                   #!void
                                   (let ((_%_227223%_
                                          (##values-ref _g227338_ 0))
                                         (_%n227224%_
                                          (##values-ref _g227338_ 1)))
                                     (_%code->char227157%_ _%n227224%_))))
                               (if (eqv? _%c227215%_ '#\x)
                                   (_%read-hex-semicolon227160%_)
                                   (if (eqv? _%c227215%_ '#\u)
                                       (_%read-hex227161%_ '4)
                                       (if (eqv? _%c227215%_ '#\U)
                                           (_%read-hex227161%_ '8)
                                           (if (eqv? _%c227215%_ '#\$)
                                               '#\$
                                               (if (eqv? _%c227215%_
                                                         '#\newline)
                                                   (let ()
                                                     (let _%skip227231%_ ()
                                                       (let ((_%c227234%_
                                                              (peek-char
                                                               _%port227150%_)))
                                                         (if (and (char? _%c227234%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (char-whitespace? _%c227234%_)
                          (not (eqv? _%c227234%_ '#\newline)))
                     (begin (read-char _%port227150%_) (_%skip227231%_))
                     '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f)
                                                   (let ((_%$e227236%_
                                                          (assq _%c227215%_
                                                                (macro-readtable-escaped-char-table
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%rt227153%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$e227236%_
                                                         (##cdr _%$e227236%_)
                                                         (let ()
                                                           (_%fail227154%_
                                                            'invalid-escaped-character
                                                            _%c227215%_)
                                                           '#\null))))))))))
                         '#\null))))
                (_%read-datum227163%_
                 (lambda ()
                   (let ((_%pos227210%_
                          (##readenv-current-filepos _%re227146%_)))
                     (macro-readenv-filepos-set! _%re227146%_ _%pos227210%_)
                     (let ((_%datum227212%_
                            (##read-datum-or-label _%re227146%_)))
                       (macro-readenv-filepos-set!
                        _%re227146%_
                        (##readenv-current-filepos _%re227146%_))
                       (if (and (eq? (##read-datum-or-label-or-none
                                      _%re227146%_)
                                     (##none-marker))
                                (eqv? (peek-char _%port227150%_) '#\}))
                           '#!void
                           (_%fail227154%_ 'invalid-token))
                       (read-char _%port227150%_)
                       _%datum227212%_))))
                (_%read-parts227164%_
                 (lambda ()
                   (let _%loop227183%_ ((_%pos227185%_
                                         (##readenv-current-filepos
                                          _%re227146%_))
                                        (_%chars227186%_ '())
                                        (_%texts227187%_ '())
                                        (_%data227188%_ '()))
                     (letrec ((_%text227190%_
                               (lambda ()
                                 (_%wrap-at227155%_
                                  _%pos227185%_
                                  (list->string (reverse _%chars227186%_))))))
                       (let ((_%c227192%_ (_%read-next227156%_)))
                         (if (or (eof-object? _%c227192%_)
                                 (eqv? _%c227192%_ '#\"))
                             (values (reverse (cons (_%text227190%_)
                                                    _%texts227187%_))
                                     (reverse _%data227188%_))
                             (if (eqv? _%c227192%_ '#\\)
                                 (let ((_%c227199%_ (_%read-escape227162%_)))
                                   (_%loop227183%_
                                    _%pos227185%_
                                    (if (char? _%c227199%_)
                                        (cons _%c227199%_ _%chars227186%_)
                                        _%chars227186%_)
                                    _%texts227187%_
                                    _%data227188%_))
                                 (if (and (eqv? _%c227192%_ '#\$)
                                          (eqv? (peek-char _%port227150%_)
                                                '#\{))
                                     (let ()
                                       (read-char _%port227150%_)
                                       (let* ((_%texts227202%_
                                               (cons (_%text227190%_)
                                                     _%texts227187%_))
                                              (_%datum227204%_
                                               (_%read-datum227163%_)))
                                         (_%loop227183%_
                                          (##readenv-current-filepos
                                           _%re227146%_)
                                          '()
                                          _%texts227202%_
                                          (cons _%datum227204%_
                                                _%data227188%_))))
                                     (_%loop227183%_
                                      _%pos227185%_
                                      (cons _%c227192%_ _%chars227186%_)
                                      _%texts227187%_
                                      _%data227188%_)))))))))
                (_%old-pos227165%_ (macro-readenv-filepos _%re227146%_)))
        (let* ((_%tagged?227167%_ (eqv? (read-char _%port227150%_) '#\$))
               (_%tag227169%_
                (if _%tagged?227167%_
                    (begin
                      (macro-readenv-filepos-set!
                       _%re227146%_
                       (##readenv-current-filepos _%re227146%_))
                      (##read-datum-or-label _%re227146%_))
                    (_%wrap-at227155%_ _%start-pos227148%_ '#f))))
          (macro-readenv-filepos-set! _%re227146%_ _%start-pos227148%_)
          (if (or (not _%tagged?227167%_)
                  (eqv? (read-char _%port227150%_) '#\"))
              (let ((_g227339_ (_%read-parts227164%_)))
                (begin
                  #!void
                  (let ((_%texts227175%_ (##values-ref _g227339_ 0))
                        (_%data227176%_ (##values-ref _g227339_ 1)))
                    (letrec ((_%wrap227178%_
                              (lambda (_%x227180%_)
                                (_%wrap-at227155%_
                                 _%start-pos227148%_
                                 _%x227180%_))))
                      (_%wrap227178%_
                       (cons (_%wrap227178%_ '@template)
                             (cons _%tag227169%_
                                   (cons (_%wrap227178%_ _%texts227175%_)
                                         _%data227176%_))))))))
              (begin
                (_%fail227154%_ 'invalid-token)
                (macro-readenv-filepos-set! _%re227146%_ _%old-pos227165%_)
                (##read-datum-or-label-or-none-or-dot _%re227146%_)))))))
  (##readtable-setup-for-language-set! void)
  (define __*readtable* (__make-readtable)))
