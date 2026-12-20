(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define make-scheme-readtable__%
    (lambda (_%brackets227052%_ _%braces227053%_)
      (let ((_%rt227055%_ (##make-standard-readtable)))
        (macro-readtable-bracket-handler-set! _%rt227055%_ _%brackets227052%_)
        (macro-readtable-brace-handler-set! _%rt227055%_ _%braces227053%_)
        _%rt227055%_)))
  (define make-scheme-readtable__0
    (lambda ()
      (let* ((_%brackets227061%_ '#f) (_%braces227063%_ '#f))
        (make-scheme-readtable__% _%brackets227061%_ _%braces227063%_))))
  (define make-scheme-readtable__1
    (lambda (_%brackets227065%_)
      (let ((_%braces227067%_ '#f))
        (make-scheme-readtable__% _%brackets227065%_ _%braces227067%_))))
  (define make-scheme-readtable
    (lambda (#!optional
             (_g227083_ '#!missing-argument)
             (_g227084_ '#!missing-argument))
      (cond ((##eq? _g227083_ '#!missing-argument) (make-scheme-readtable__0))
            ((##eq? _g227084_ '#!missing-argument)
             (make-scheme-readtable__1 _g227083_))
            (else (make-scheme-readtable__% _g227083_ _g227084_)))))
  (define __make-readtable
    (lambda ()
      (let ((_%rt227049%_ (make-scheme-readtable__% '@list '@method)))
        (macro-readtable-write-extended-read-macros?-set! _%rt227049%_ '#t)
        (##readtable-char-sharp-handler-set!
         _%rt227049%_
         '#\!
         __read-sharp-bang)
        (##readtable-char-sharp-handler-set!
         _%rt227049%_
         '#\"
         __read-sharp-template)
        (##readtable-char-sharp-handler-set!
         _%rt227049%_
         '#\$
         __read-sharp-template)
        _%rt227049%_)))
  (define __readtable-bracket-keyword-set!
    (lambda (_%rt227045%_ _%kw227046%_)
      (macro-readtable-bracket-handler-set! _%rt227045%_ _%kw227046%_)
      _%rt227045%_))
  (define __read-sharp-bang
    (lambda (_%re227036%_ _%next227037%_ _%start-pos227038%_)
      (if (eq? _%start-pos227038%_ '0)
          (let* ((_%line227040%_
                  (##read-line
                   (macro-readenv-port _%re227036%_)
                   '#\newline
                   '#f
                   (##greatest-fixnum)))
                 (_%script-line227042%_
                  (substring
                   _%line227040%_
                   '1
                   (string-length _%line227040%_))))
            (macro-readenv-script-line-set! _%re227036%_ _%script-line227042%_)
            (##script-marker))
          (##read-sharp-bang
           _%re227036%_
           _%next227037%_
           _%start-pos227038%_))))
  (define __read-sharp-template
    (lambda (_%re226895%_ _%next226896%_ _%start-pos226897%_)
      (letrec* ((_%port226899%_ (macro-readenv-port _%re226895%_))
                (_%rt226902%_ (macro-readenv-readtable _%re226895%_))
                (_%fail226903%_
                 (lambda (_%kind227033%_ . _%args227034%_)
                   (apply ##raise-datum-parsing-exception
                          _%kind227033%_
                          _%re226895%_
                          _%args227034%_)))
                (_%wrap-at226904%_
                 (lambda (_%pos227030%_ _%x227031%_)
                   (macro-readenv-filepos-set! _%re226895%_ _%pos227030%_)
                   (macro-readenv-wrap _%re226895%_ _%x227031%_)))
                (_%read-next226905%_
                 (lambda ()
                   (let ((_%c227028%_ (read-char _%port226899%_)))
                     (if (eof-object? _%c227028%_)
                         (begin
                           (_%fail226903%_ 'incomplete-form-eof-reached)
                           '#!eof)
                         _%c227028%_))))
                (_%code->char226906%_
                 (lambda (_%n227022%_)
                   (if (or (fx> _%n227022%_ '1114111)
                           (and (fx>= _%n227022%_ '55296)
                                (fx<= _%n227022%_ '57343)))
                       (begin (_%fail226903%_ 'character-out-of-range) '#\null)
                       (integer->char _%n227022%_))))
                (_%digit226907%_
                 (lambda (_%c227013%_ _%radix227014%_)
                   (if (char? _%c227013%_)
                       (let ((_%n227020%_
                              (if (and (##char>=? _%c227013%_ '#\0)
                                       (##char<=? _%c227013%_ '#\9))
                                  (let ((_g227072_
                                         (##char->integer _%c227013%_))
                                        (_g227073_ '48))
                                    (let ((_g227074_
                                           (##fx-? _g227072_ _g227073_)))
                                      (if _g227074_
                                          _g227074_
                                          (fx- _g227072_ _g227073_))))
                                  (if (and (##char>=? _%c227013%_ '#\a)
                                           (##char<=? _%c227013%_ '#\f))
                                      (let ((_g227076_
                                             (##char->integer _%c227013%_))
                                            (_g227077_ '87))
                                        (let ((_g227078_
                                               (##fx-? _g227076_ _g227077_)))
                                          (if _g227078_
                                              _g227078_
                                              (fx- _g227076_ _g227077_))))
                                      (if (and (##char>=? _%c227013%_ '#\A)
                                               (##char<=? _%c227013%_ '#\F))
                                          (let ((_g227080_
                                                 (##char->integer _%c227013%_))
                                                (_g227081_ '55))
                                            (let ((_g227082_
                                                   (##fx-? _g227080_
                                                           _g227081_)))
                                              (if _g227082_
                                                  _g227082_
                                                  (fx- _g227080_ _g227081_))))
                                          _%radix227014%_)))))
                         (if (fx< _%n227020%_ _%radix227014%_)
                             _%n227020%_
                             '#f))
                       '#f)))
                (_%read-number226908%_
                 (lambda (_%radix227002%_ _%count227003%_ _%n227004%_)
                   (let _%loop227006%_ ((_%i227008%_ '0)
                                        (_%n227009%_ _%n227004%_))
                     (let ((_%d227011%_
                            (if (fx< _%i227008%_ _%count227003%_)
                                (_%digit226907%_
                                 (peek-char _%port226899%_)
                                 _%radix227002%_)
                                '#f)))
                       (if _%d227011%_
                           (begin
                             (read-char _%port226899%_)
                             (_%loop227006%_
                              (fx+ _%i227008%_ '1)
                              (if (fx> _%n227009%_ '1114111)
                                  _%n227009%_
                                  (fx+ (fx* _%n227009%_ _%radix227002%_)
                                       _%d227011%_))))
                           (values _%i227008%_ _%n227009%_))))))
                (_%read-hex-semicolon226909%_
                 (lambda ()
                   (let ((_g227085_
                          (_%read-number226908%_ '16 (##greatest-fixnum) '0)))
                     (begin
                       #!void
                       (let ((_%count226995%_ (##values-ref _g227085_ 0))
                             (_%n226996%_ (##values-ref _g227085_ 1)))
                         (if (fx= _%count226995%_ '0)
                             (let ()
                               (_%fail226903%_ 'invalid-hex-escape)
                               '#\null)
                             (if (macro-readtable-r7rs-compatible-read?
                                  _%rt226902%_)
                                 (if (eqv? (peek-char _%port226899%_) '#\;)
                                     (let ()
                                       (read-char _%port226899%_)
                                       (_%code->char226906%_ _%n226996%_))
                                     (let ()
                                       (_%fail226903%_ 'invalid-hex-escape)
                                       '#\null))
                                 (_%code->char226906%_ _%n226996%_))))))))
                (_%read-hex226910%_
                 (lambda (_%count226989%_)
                   (let ((_g227086_
                          (_%read-number226908%_ '16 _%count226989%_ '0)))
                     (begin
                       #!void
                       (let ((_%i226991%_ (##values-ref _g227086_ 0))
                             (_%n226992%_ (##values-ref _g227086_ 1)))
                         (if (fx= _%i226991%_ _%count226989%_)
                             (_%code->char226906%_ _%n226992%_)
                             (begin
                               (_%fail226903%_ 'invalid-hex-escape)
                               '#\null)))))))
                (_%read-escape226911%_
                 (lambda ()
                   (let ((_%c226964%_ (_%read-next226905%_)))
                     (if (char? _%c226964%_)
                         (let ((_%$e226967%_ (_%digit226907%_ _%c226964%_ '8)))
                           (if _%$e226967%_
                               (let* ((_%d226970%_ _%$e226967%_)
                                      (_g227087_
                                       (_%read-number226908%_
                                        '8
                                        (if (fx< _%d226970%_ '4) '2 '1)
                                        _%d226970%_)))
                                 (begin
                                   #!void
                                   (let ((_%_226972%_
                                          (##values-ref _g227087_ 0))
                                         (_%n226973%_
                                          (##values-ref _g227087_ 1)))
                                     (_%code->char226906%_ _%n226973%_))))
                               (if (eqv? _%c226964%_ '#\x)
                                   (_%read-hex-semicolon226909%_)
                                   (if (eqv? _%c226964%_ '#\u)
                                       (_%read-hex226910%_ '4)
                                       (if (eqv? _%c226964%_ '#\U)
                                           (_%read-hex226910%_ '8)
                                           (if (eqv? _%c226964%_ '#\$)
                                               '#\$
                                               (if (eqv? _%c226964%_
                                                         '#\newline)
                                                   (let ()
                                                     (let _%skip226980%_ ()
                                                       (let ((_%c226983%_
                                                              (peek-char
                                                               _%port226899%_)))
                                                         (if (and (char? _%c226983%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (char-whitespace? _%c226983%_)
                          (not (eqv? _%c226983%_ '#\newline)))
                     (begin (read-char _%port226899%_) (_%skip226980%_))
                     '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f)
                                                   (let ((_%$e226985%_
                                                          (assq _%c226964%_
                                                                (macro-readtable-escaped-char-table
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%rt226902%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$e226985%_
                                                         (##cdr _%$e226985%_)
                                                         (let ()
                                                           (_%fail226903%_
                                                            'invalid-escaped-character
                                                            _%c226964%_)
                                                           '#\null))))))))))
                         '#\null))))
                (_%read-datum226912%_
                 (lambda ()
                   (let ((_%pos226959%_
                          (##readenv-current-filepos _%re226895%_)))
                     (macro-readenv-filepos-set! _%re226895%_ _%pos226959%_)
                     (let ((_%datum226961%_
                            (##read-datum-or-label _%re226895%_)))
                       (macro-readenv-filepos-set!
                        _%re226895%_
                        (##readenv-current-filepos _%re226895%_))
                       (if (and (eq? (##read-datum-or-label-or-none
                                      _%re226895%_)
                                     (##none-marker))
                                (eqv? (peek-char _%port226899%_) '#\}))
                           '#!void
                           (_%fail226903%_ 'invalid-token))
                       (read-char _%port226899%_)
                       _%datum226961%_))))
                (_%read-parts226913%_
                 (lambda ()
                   (let _%loop226932%_ ((_%pos226934%_
                                         (##readenv-current-filepos
                                          _%re226895%_))
                                        (_%chars226935%_ '())
                                        (_%texts226936%_ '())
                                        (_%data226937%_ '()))
                     (letrec ((_%text226939%_
                               (lambda ()
                                 (_%wrap-at226904%_
                                  _%pos226934%_
                                  (list->string (reverse _%chars226935%_))))))
                       (let ((_%c226941%_ (_%read-next226905%_)))
                         (if (or (eof-object? _%c226941%_)
                                 (eqv? _%c226941%_ '#\"))
                             (values (reverse (cons (_%text226939%_)
                                                    _%texts226936%_))
                                     (reverse _%data226937%_))
                             (if (eqv? _%c226941%_ '#\\)
                                 (let ((_%c226948%_ (_%read-escape226911%_)))
                                   (_%loop226932%_
                                    _%pos226934%_
                                    (if (char? _%c226948%_)
                                        (cons _%c226948%_ _%chars226935%_)
                                        _%chars226935%_)
                                    _%texts226936%_
                                    _%data226937%_))
                                 (if (and (eqv? _%c226941%_ '#\$)
                                          (eqv? (peek-char _%port226899%_)
                                                '#\{))
                                     (let ()
                                       (read-char _%port226899%_)
                                       (let* ((_%texts226951%_
                                               (cons (_%text226939%_)
                                                     _%texts226936%_))
                                              (_%datum226953%_
                                               (_%read-datum226912%_)))
                                         (_%loop226932%_
                                          (##readenv-current-filepos
                                           _%re226895%_)
                                          '()
                                          _%texts226951%_
                                          (cons _%datum226953%_
                                                _%data226937%_))))
                                     (_%loop226932%_
                                      _%pos226934%_
                                      (cons _%c226941%_ _%chars226935%_)
                                      _%texts226936%_
                                      _%data226937%_)))))))))
                (_%old-pos226914%_ (macro-readenv-filepos _%re226895%_)))
        (let* ((_%tagged?226916%_ (eqv? (read-char _%port226899%_) '#\$))
               (_%tag226918%_
                (if _%tagged?226916%_
                    (begin
                      (macro-readenv-filepos-set!
                       _%re226895%_
                       (##readenv-current-filepos _%re226895%_))
                      (##read-datum-or-label _%re226895%_))
                    (_%wrap-at226904%_ _%start-pos226897%_ '#f))))
          (macro-readenv-filepos-set! _%re226895%_ _%start-pos226897%_)
          (if (or (not _%tagged?226916%_)
                  (eqv? (read-char _%port226899%_) '#\"))
              (let ((_g227088_ (_%read-parts226913%_)))
                (begin
                  #!void
                  (let ((_%texts226924%_ (##values-ref _g227088_ 0))
                        (_%data226925%_ (##values-ref _g227088_ 1)))
                    (letrec ((_%wrap226927%_
                              (lambda (_%x226929%_)
                                (_%wrap-at226904%_
                                 _%start-pos226897%_
                                 _%x226929%_))))
                      (_%wrap226927%_
                       (cons (_%wrap226927%_ '@template)
                             (cons _%tag226918%_
                                   (cons (_%wrap226927%_ _%texts226924%_)
                                         _%data226925%_))))))))
              (begin
                (_%fail226903%_ 'invalid-token)
                (macro-readenv-filepos-set! _%re226895%_ _%old-pos226914%_)
                (##read-datum-or-label-or-none-or-dot _%re226895%_)))))))
  (##readtable-setup-for-language-set! void)
  (define __*readtable* (__make-readtable)))
