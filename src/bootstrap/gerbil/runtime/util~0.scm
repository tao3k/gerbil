(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define raise-contract-violation-error
    (let ((_%val176650%_ error))
      (if (procedure? _%val176650%_)
          _%val176650%_
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@13.37-13.42"
               'contract:
               '(procedure? val)
               'value:
               _%val176650%_))
            '#!void))))
  (set! raise-contract-violation-error
        (let ((_%val176647%_ raise-contract-violation-error)) _%val176647%_))
  (define displayln
    (lambda _%args176644%_
      (let () (for-each display _%args176644%_) (newline))))
  (define display* (lambda _%args176641%_ (for-each display _%args176641%_)))
  (define __file-newer?
    (lambda (_%file1176548%_ _%file2176549%_)
      (let* ((_%file1176558%_ _%file1176548%_)
             (_%file2176563%_ _%file2176549%_))
        (letrec ((_%__modification-time176576%_
                  (lambda (_%file176620%_)
                    (let ((_%file176629%_ _%file176620%_))
                      (##time->seconds
                       (##file-info-last-modification-time
                        (##file-info _%file176629%_ '#t))))))
                 (_%modification-time176577%_
                  (lambda (_%file176599%_)
                    (let ((_%file176608%_ _%file176599%_))
                      (declare (not safe))
                      (_%__modification-time176576%_ _%file176608%_)))))
          (##fl> (let* ((_%file176579%_ _%file1176558%_)
                        (_%file176583%_ _%file176579%_))
                   (declare (not safe))
                   (_%__modification-time176576%_ _%file176583%_))
                 (let* ((_%file176589%_ _%file2176563%_)
                        (_%file176593%_ _%file176589%_))
                   (declare (not safe))
                   (_%__modification-time176576%_ _%file176593%_)))))))
  (define file-newer?
    (lambda (_%file1176517%_ _%file2176518%_)
      (let* ((_%file1176530%_
              (let ((_%val176527%_ _%file1176517%_))
                (if (string? _%val176527%_)
                    _%val176527%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@75.20-75.25"
                         'contract:
                         '(string? val)
                         'value:
                         _%val176527%_))
                      '#!void))))
             (_%file2176538%_
              (let ((_%val176535%_ _%file2176518%_))
                (if (string? _%val176535%_)
                    _%val176535%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@76.20-76.25"
                         'contract:
                         '(string? val)
                         'value:
                         _%val176535%_))
                      '#!void)))))
        (__file-newer? _%file1176530%_ _%file2176538%_))))
  (define __create-directory*__%
    (lambda (_%dir176303%_ _%perms176304%_)
      (let* ((_%dir176313%_ _%dir176303%_) (_%perms176318%_ _%perms176304%_))
        (letrec ((_%__create1176331%_
                  (lambda (_%path176483%_)
                    (let ((_%path176492%_ _%path176483%_))
                      (if (##file-exists? _%path176492%_)
                          (if (eq? (file-type _%path176492%_) 'directory)
                              '#!void
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"Path component is not a directory"
                                   'value:
                                   _%path176492%_))
                                '#!void))
                          (if _%perms176318%_
                              (create-directory
                               (cons 'path:
                                     (cons _%path176492%_
                                           (cons 'permissions:
                                                 (cons _%perms176318%_ '())))))
                              (create-directory _%path176492%_))))))
                 (_%create1176332%_
                  (lambda (_%path176462%_)
                    (let ((_%path176471%_ _%path176462%_))
                      (declare (not safe))
                      (_%__create1176331%_ _%path176471%_)))))
          (if (##file-exists? _%dir176313%_)
              '#!void
              (let _%lp176334%_ ((_%start176336%_ '0))
                (let* ((_%start176346%_ _%start176336%_)
                       (_%$e176414%_
                        (let* ((_%str176358%_ _%dir176313%_)
                               (_%criterion176361%_ '#\/)
                               (_%start176364%_ _%start176346%_)
                               (_%end176367%_ '#f)
                               (_%str176374%_
                                (let ((_%val176371%_ _%str176358%_))
                                  _%val176371%_)))
                          (if (let ((_%$e176386%_ '#t))
                                (and _%$e176386%_ _%$e176386%_))
                              (let ((_%criterion176390%_ _%criterion176361%_))
                                (if (fx>=0? _%start176364%_)
                                    (let ((_%start176395%_ _%start176364%_))
                                      (if (let ((_%$e176402%_ '#t))
                                            (and _%$e176402%_ _%$e176402%_))
                                          (let ((_%end176409%_ _%end176367%_))
                                            (__string-index__%
                                             _%str176374%_
                                             _%criterion176390%_
                                             _%start176395%_
                                             _%end176409%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (raise-contract-violation-error
                                               '"contract violation"
                                               'context:
                                               'gerbil/runtime/util
                                               'contract:
                                               '(maybe (in-range-inclusive?
                                                        #f
                                                        (string-length str)))
                                               'value:
                                               _%end176367%_))
                                            '#!void)))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         'gerbil/runtime/util
                                         'contract:
                                         'fx>=0?
                                         'value:
                                         _%start176364%_))
                                      '#!void)))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/util
                                   'contract:
                                   '(? (or char? procedure?))
                                   'value:
                                   _%criterion176361%_))
                                '#!void)))))
                  (if _%$e176414%_
                      (let ((_%x176427%_ _%$e176414%_))
                        (if (##fx> _%x176427%_ '0)
                            (let* ((_%path176439%_
                                    (substring _%dir176313%_ '0 _%x176427%_))
                                   (_%path176443%_ _%path176439%_))
                              (declare (not safe))
                              (_%__create1176331%_ _%path176443%_))
                            '#!void)
                        (let ((__tmp180335 (##fx+ _%x176427%_ '1)))
                          (declare (not safe))
                          (_%lp176334%_ __tmp180335)))
                      (let* ((_%path176451%_ _%dir176313%_)
                             (_%path176455%_ _%path176451%_))
                        (declare (not safe))
                        (_%__create1176331%_ _%path176455%_))))))
          '#!void))))
  (define __create-directory*__0
    (lambda (_%dir176510%_)
      (let ((_%perms176512%_ '493))
        (__create-directory*__% _%dir176510%_ _%perms176512%_))))
  (define __create-directory*
    (lambda (_g180336_ #!optional (_g180337_ '#!missing-argument))
      (cond ((##eq? _g180337_ '#!missing-argument)
             (__create-directory*__0 _g180336_))
            (else (__create-directory*__% _g180336_ _g180337_)))))
  (define create-directory*__%
    (lambda (_%dir176261%_ _%perms176262%_)
      (let* ((_%dir176274%_
              (let ((_%val176271%_ _%dir176261%_))
                (if (string? _%val176271%_)
                    _%val176271%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@86.26-86.29"
                         'contract:
                         '(string? val)
                         'value:
                         _%val176271%_))
                      '#!void))))
             (_%perms176282%_
              (let ((_%val176279%_ _%perms176262%_))
                (if (fixnum? _%val176279%_)
                    _%val176279%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@87.26-87.31"
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val176279%_))
                      '#!void)))))
        (__create-directory*__% _%dir176274%_ _%perms176282%_))))
  (define create-directory*__0
    (lambda (_%dir176295%_)
      (let ((_%perms176297%_ '493))
        (create-directory*__% _%dir176295%_ _%perms176297%_))))
  (define create-directory*
    (lambda (_g180338_ #!optional (_g180339_ '#!missing-argument))
      (cond ((##eq? _g180339_ '#!missing-argument)
             (create-directory*__0 _g180338_))
            (else (create-directory*__% _g180338_ _g180339_)))))
  (define __move-file__%
    (lambda (_%src176205%_ _%dest176206%_ _%replace?176207%_)
      (let* ((_%src176216%_ _%src176205%_)
             (_%dest176221%_ _%dest176206%_)
             (_%replace?176224%_ _%replace?176207%_))
        (letrec ((_%force-move-it176234%_
                  (lambda ()
                    (let ((_%tmp176240%_
                           (if _%replace?176224%_
                               (if (##file-exists? _%dest176221%_)
                                   (##string-append
                                    _%dest176221%_
                                    '"."
                                    (number->string (##current-time-point)))
                                   '#f)
                               '#f)))
                      (if _%tmp176240%_
                          (##rename-file _%dest176221%_ _%tmp176240%_)
                          '#!void)
                      (with-exception-catcher
                       (lambda (_%e176242%_)
                         (if _%tmp176240%_
                             (##rename-file _%tmp176240%_ _%dest176221%_ '#t)
                             '#!void)
                         (raise _%e176242%_))
                       (lambda ()
                         (let ((_%fi176245%_ (##file-info _%src176216%_ '#f)))
                           (if (eq? (##file-info-type _%fi176245%_)
                                    'symbolic-link)
                               (##create-symbolic-link
                                (path-normalize _%src176216%_)
                                _%dest176221%_)
                               (##copy-file _%src176216%_ _%dest176221%_)))
                         (##delete-file _%src176216%_)
                         (if _%tmp176240%_
                             (with-exception-catcher
                              void
                              (lambda () (##delete-file _%tmp176240%_)))
                             '#!void)))))))
          (with-exception-catcher
           (lambda (_%e176236%_)
             (if (##file-exists? _%src176216%_)
                 (let () (declare (not safe)) (_%force-move-it176234%_))
                 (raise _%e176236%_)))
           (lambda ()
             (##rename-file _%src176216%_ _%dest176221%_ _%replace?176224%_)))
          '#!void))))
  (define __move-file__0
    (lambda (_%src176251%_ _%dest176252%_)
      (let ((_%replace?176254%_ '#t))
        (__move-file__% _%src176251%_ _%dest176252%_ _%replace?176254%_))))
  (define __move-file
    (lambda (_g180340_ _g180341_ #!optional (_g180342_ '#!missing-argument))
      (cond ((##eq? _g180342_ '#!missing-argument)
             (__move-file__0 _g180340_ _g180341_))
            (else (__move-file__% _g180340_ _g180341_ _g180342_)))))
  (define move-file__%
    (lambda (_%src176154%_ _%dest176155%_ _%replace?176156%_)
      (let* ((_%src176168%_
              (let ((_%val176165%_ _%src176154%_))
                (if (string? _%val176165%_)
                    _%val176165%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@112.18-112.21"
                         'contract:
                         '(string? val)
                         'value:
                         _%val176165%_))
                      '#!void))))
             (_%dest176176%_
              (let ((_%val176173%_ _%dest176155%_))
                (if (string? _%val176173%_)
                    _%val176173%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@112.34-112.38"
                         'contract:
                         '(string? val)
                         'value:
                         _%val176173%_))
                      '#!void))))
             (_%replace?176182%_
              (let ((_%val176179%_ _%replace?176156%_))
                (if (boolean? _%val176179%_)
                    _%val176179%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@112.51-112.59"
                         'contract:
                         '(boolean? val)
                         'value:
                         _%val176179%_))
                      '#!void)))))
        (__move-file__% _%src176168%_ _%dest176176%_ _%replace?176182%_))))
  (define move-file__0
    (lambda (_%src176195%_ _%dest176196%_)
      (let ((_%replace?176198%_ '#t))
        (move-file__% _%src176195%_ _%dest176196%_ _%replace?176198%_))))
  (define move-file
    (lambda (_g180343_ _g180344_ #!optional (_g180345_ '#!missing-argument))
      (cond ((##eq? _g180345_ '#!missing-argument)
             (move-file__0 _g180343_ _g180344_))
            (else (move-file__% _g180343_ _g180344_ _g180345_)))))
  (define absent-obj (##absent-object))
  (define absent-value '#(#!void))
  (define true (lambda _%ignore176150%_ '#t))
  (define true? (lambda (_%obj176147%_) (eq? _%obj176147%_ '#t)))
  (define false (lambda _%ignore176144%_ '#f))
  (define void (lambda _%ignore176141%_ '#!void))
  (define void? (lambda (_%obj176138%_) (eq? _%obj176138%_ '#!void)))
  (define dssl-object?
    (lambda (_%obj176135%_)
      (if (memq _%obj176135%_ '(#!key #!rest #!optional)) '#t '#f)))
  (define dssl-key-object? (lambda (_%obj176132%_) (eq? _%obj176132%_ '#!key)))
  (define dssl-rest-object?
    (lambda (_%obj176129%_) (eq? _%obj176129%_ '#!rest)))
  (define dssl-optional-object?
    (lambda (_%obj176126%_) (eq? _%obj176126%_ '#!optional)))
  (define immediate?
    (lambda (_%obj176123%_) (not (##mem-allocated? _%obj176123%_))))
  (define u8?
    (lambda (_%x176120%_)
      (if (fixnum? _%x176120%_) (##fx<= '0 _%x176120%_ '255) '#f)))
  (define s8?
    (lambda (_%x176117%_)
      (if (fixnum? _%x176117%_) (##fx<= '-128 _%x176117%_ '127) '#f)))
  (define u16?
    (lambda (_%x176114%_)
      (if (fixnum? _%x176114%_) (##fx<= '0 _%x176114%_ '65535) '#f)))
  (define s16?
    (lambda (_%x176110%_)
      (if (fixnum? _%x176110%_) (##fx<= '-32768 _%x176110%_ '32767) '#f)))
  (define u32?
    (lambda (_%x176107%_)
      (if (exact-integer? _%x176107%_) (<= '0 _%x176107%_ '4294967295) '#f)))
  (define s32?
    (lambda (_%x176104%_)
      (if (exact-integer? _%x176104%_)
          (<= '-2147483648 _%x176104%_ '2147483647)
          '#f)))
  (define u64?
    (lambda (_%x176101%_)
      (if (exact-integer? _%x176101%_)
          (<= '0 _%x176101%_ '18446744073709551615)
          '#f)))
  (define s64?
    (lambda (_%x176097%_)
      (if (exact-integer? _%x176097%_)
          (<= '-9223372036854775808 _%x176097%_ '9223372036854775807)
          '#f)))
  (define pair-or-null?
    (lambda (_%obj176091%_)
      (let ((_%$e176094%_ (pair? _%obj176091%_)))
        (if _%$e176094%_ _%$e176094%_ (null? _%obj176091%_)))))
  (define values-count
    (lambda (_%obj176088%_)
      (if (##values? _%obj176088%_) (##values-length _%obj176088%_) '1)))
  (define __values-ref
    (lambda (_%obj176066%_ _%k176067%_)
      (let ((_%k176076%_ _%k176067%_))
        (if (##values? _%obj176066%_)
            (##values-ref _%obj176066%_ _%k176076%_)
            _%obj176066%_))))
  (define values-ref
    (lambda (_%obj176041%_ _%k176042%_)
      (let ((_%k176054%_
             (let ((_%val176051%_ _%k176042%_))
               (if (fixnum? _%val176051%_)
                   _%val176051%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@269.23-269.24"
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val176051%_))
                     '#!void)))))
        (__values-ref _%obj176041%_ _%k176054%_))))
  (define values->list
    (lambda (_%obj176038%_)
      (if (##values? _%obj176038%_)
          (##values->list _%obj176038%_)
          (list _%obj176038%_))))
  (define __foldl1
    (lambda (_%f175972%_ _%iv175973%_ _%lst175974%_)
      (let* ((_%f175984%_ _%f175972%_) (_%iv175989%_ _%iv175973%_))
        (let _%lp176000%_ ((_%rest176002%_ _%lst175974%_)
                           (_%r176003%_ _%iv175989%_))
          (let* ((_%$%rest176004176012%_ _%rest176002%_)
                 (_%$%else176006176020%_ (lambda () _%r176003%_))
                 (_%$%K176008176026%_
                  (lambda (_%rest176023%_ _%x176024%_)
                    (let ((__tmp180346
                           (let ()
                             (declare (not safe))
                             (_%f175984%_ _%x176024%_ _%r176003%_))))
                      (declare (not safe))
                      (_%lp176000%_ _%rest176023%_ __tmp180346)))))
            (if (pair? _%$%rest176004176012%_)
                (let ((_%$%hd176009176029%_ (##car _%$%rest176004176012%_))
                      (_%$%tl176010176031%_ (##cdr _%$%rest176004176012%_)))
                  (let* ((_%x176034%_ _%$%hd176009176029%_)
                         (_%rest176036%_ _%$%tl176010176031%_))
                    (declare (not safe))
                    (_%$%K176008176026%_ _%rest176036%_ _%x176034%_)))
                (let () (declare (not safe)) (_%$%else176006176020%_))))))))
  (define foldl1
    (lambda (_%f175939%_ _%iv175940%_ _%lst175941%_)
      (if (procedure? _%f175939%_)
          (let* ((_%f175952%_ _%f175939%_) (_%iv175958%_ _%iv175940%_))
            (declare (not safe))
            (__foldl1 _%f175952%_ _%iv175958%_ _%lst175941%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@292.23-292.24"
               'contract:
               'procedure?
               'value:
               _%f175939%_))
            '#!void))))
  (define __foldl2
    (lambda (_%f175834%_ _%iv175835%_ _%lst1175836%_ _%lst2175837%_)
      (let* ((_%f175847%_ _%f175834%_) (_%iv175852%_ _%iv175835%_))
        (let _%lp175863%_ ((_%rest1175865%_ _%lst1175836%_)
                           (_%rest2175866%_ _%lst2175837%_)
                           (_%r175867%_ _%iv175852%_))
          (let* ((_%$%rest1175868175876%_ _%rest1175865%_)
                 (_%$%else175870175884%_ (lambda () _%r175867%_))
                 (_%$%K175872175923%_
                  (lambda (_%rest1175887%_ _%x1175888%_)
                    (let* ((_%$%rest2175889175897%_ _%rest2175866%_)
                           (_%$%else175891175905%_ (lambda () _%r175867%_))
                           (_%$%K175893175911%_
                            (lambda (_%rest2175908%_ _%x2175909%_)
                              (let ((__tmp180347
                                     (let ()
                                       (declare (not safe))
                                       (_%f175847%_
                                        _%x1175888%_
                                        _%x2175909%_
                                        _%r175867%_))))
                                (declare (not safe))
                                (_%lp175863%_
                                 _%rest1175887%_
                                 _%rest2175908%_
                                 __tmp180347)))))
                      (if (pair? _%$%rest2175889175897%_)
                          (let ((_%$%hd175894175914%_
                                 (##car _%$%rest2175889175897%_))
                                (_%$%tl175895175916%_
                                 (##cdr _%$%rest2175889175897%_)))
                            (let* ((_%x2175919%_ _%$%hd175894175914%_)
                                   (_%rest2175921%_ _%$%tl175895175916%_))
                              (declare (not safe))
                              (_%$%K175893175911%_
                               _%rest2175921%_
                               _%x2175919%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else175891175905%_)))))))
            (if (pair? _%$%rest1175868175876%_)
                (let ((_%$%hd175873175926%_ (##car _%$%rest1175868175876%_))
                      (_%$%tl175874175928%_ (##cdr _%$%rest1175868175876%_)))
                  (let* ((_%x1175931%_ _%$%hd175873175926%_)
                         (_%rest1175933%_ _%$%tl175874175928%_))
                    (declare (not safe))
                    (_%$%K175872175923%_ _%rest1175933%_ _%x1175931%_)))
                (let () (declare (not safe)) (_%$%else175870175884%_))))))))
  (define foldl2
    (lambda (_%f175799%_ _%iv175800%_ _%lst1175801%_ _%lst2175802%_)
      (if (procedure? _%f175799%_)
          (let* ((_%f175813%_ _%f175799%_) (_%iv175819%_ _%iv175800%_))
            (declare (not safe))
            (__foldl2 _%f175813%_ _%iv175819%_ _%lst1175801%_ _%lst2175802%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@302.27-302.28"
               'contract:
               'procedure?
               'value:
               _%f175799%_))
            '#!void))))
  (define __foldl__case0
    (lambda (_%f175766%_ _%iv175767%_ _%lst175768%_)
      (let* ((_%f175778%_ _%f175766%_) (_%iv175783%_ _%iv175767%_))
        (declare (not safe))
        (__foldl1 _%f175778%_ _%iv175783%_ _%lst175768%_))))
  (define foldl__case0
    (lambda (_%f175730%_ _%iv175731%_ _%lst175732%_)
      (if (procedure? _%f175730%_)
          (let* ((_%f175743%_ _%f175730%_) (_%iv175749%_ _%iv175731%_))
            (declare (not safe))
            (__foldl__case0 _%f175743%_ _%iv175749%_ _%lst175732%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@317.6-317.7"
               'contract:
               'procedure?
               'value:
               _%f175730%_))
            '#!void))))
  (define __foldl__case1
    (lambda (_%f175694%_ _%iv175695%_ _%lst1175696%_ _%lst2175697%_)
      (let* ((_%f175707%_ _%f175694%_) (_%iv175712%_ _%iv175695%_))
        (declare (not safe))
        (__foldl2 _%f175707%_ _%iv175712%_ _%lst1175696%_ _%lst2175697%_))))
  (define foldl__case1
    (lambda (_%f175657%_ _%iv175658%_ _%lst1175659%_ _%lst2175660%_)
      (if (procedure? _%f175657%_)
          (let* ((_%f175671%_ _%f175657%_) (_%iv175677%_ _%iv175658%_))
            (declare (not safe))
            (__foldl__case1
             _%f175671%_
             _%iv175677%_
             _%lst1175659%_
             _%lst2175660%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@322.6-322.7"
               'contract:
               'procedure?
               'value:
               _%f175657%_))
            '#!void))))
  (define foldl__0
    (lambda (_%$%arg161075175525%_ _%$%arg161076175526%_ _%$%arg161077175527%_)
      (let* ((_%f175544%_ _%$%arg161075175525%_)
             (_%iv175547%_ _%$%arg161076175526%_)
             (_%lst175550%_ _%$%arg161077175527%_))
        (if (procedure? _%f175544%_)
            (let ()
              (declare (not safe))
              (__foldl__case0 _%f175544%_ _%iv175547%_ _%lst175550%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f175544%_))
              '#!void)))))
  (define foldl__1
    (lambda (_%$%arg161078175556%_
             _%$%arg161079175557%_
             _%$%arg161080175558%_
             _%$%arg161081175559%_)
      (let* ((_%f175575%_ _%$%arg161078175556%_)
             (_%iv175578%_ _%$%arg161079175557%_)
             (_%lst1175581%_ _%$%arg161080175558%_)
             (_%lst2175584%_ _%$%arg161081175559%_))
        (if (procedure? _%f175575%_)
            (let ()
              (declare (not safe))
              (__foldl__case1
               _%f175575%_
               _%iv175578%_
               _%lst1175581%_
               _%lst2175584%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f175575%_))
              '#!void)))))
  (define foldl__2
    (lambda (_%f175590%_
             _%iv175591%_
             _%lst1175592%_
             _%lst2175593%_
             _%lst3175594%_
             .
             _%rest175595%_)
      (if (procedure? _%f175590%_)
          (let* ((_%f175605%_ _%f175590%_) (_%iv175611%_ _%iv175591%_))
            (##apply __foldl*
                     _%f175605%_
                     _%iv175611%_
                     _%lst1175592%_
                     _%lst2175593%_
                     _%lst3175594%_
                     _%rest175595%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@328.6-328.7"
               'contract:
               'procedure?
               'value:
               _%f175590%_))
            '#!void))))
  (define foldl
    (lambda (_g180348_
             _g180349_
             _g180350_
             #!optional
             (_g180351_ '#!missing-argument)
             (_g180352_ '#!missing-argument)
             #!rest
             _g180353_)
      (cond ((##eq? _g180351_ '#!missing-argument)
             (foldl__0 _g180348_ _g180349_ _g180350_))
            ((##eq? _g180352_ '#!missing-argument)
             (foldl__1 _g180348_ _g180349_ _g180350_ _g180351_))
            (else
             ((lambda (_%f175590%_
                       _%iv175591%_
                       _%lst1175592%_
                       _%lst2175593%_
                       _%lst3175594%_
                       _%rest175595%_)
                (##apply foldl__2
                         _%f175590%_
                         _%iv175591%_
                         _%lst1175592%_
                         _%lst2175593%_
                         _%lst3175594%_
                         _%rest175595%_))
              _g180348_
              _g180349_
              _g180350_
              _g180351_
              _g180352_
              _g180353_)))))
  (define __foldl*
    (lambda (_%f175453%_ _%iv175454%_ . _%rest175455%_)
      (let ((_%f175464%_ _%f175453%_))
        (let _%recur175476%_ ((_%iv175478%_ _%iv175454%_)
                              (_%rest175479%_ _%rest175455%_))
          (if (let* ((_%f175487%_ pair?) (_%lst175490%_ _%rest175479%_))
                (declare (not safe))
                (__andmap1 _%f175487%_ _%lst175490%_))
              (let ((__tmp180355
                     (let ((_g180329_ _%f175464%_)
                           (_g180330_
                            (let* ((_%f175506%_
                                    (lambda (_%xs175503%_ _%r175504%_)
                                      (cons (car _%xs175503%_) _%r175504%_)))
                                   (_%iv175509%_ (list _%iv175478%_))
                                   (_%lst175512%_ _%rest175479%_))
                              (declare (not safe))
                              (__foldr1
                               _%f175506%_
                               _%iv175509%_
                               _%lst175512%_))))
                       (if (list? _g180330_)
                           (##apply _g180329_ _g180330_)
                           (apply _g180329_ _g180330_))))
                    (__tmp180354 (map cdr _%rest175479%_)))
                (declare (not safe))
                (_%recur175476%_ __tmp180355 __tmp180354))
              _%iv175478%_)))))
  (define foldl*
    (lambda (_%f175427%_ _%iv175428%_ . _%rest175429%_)
      (let ((_%f175441%_
             (let ((_%val175438%_ _%f175427%_))
               (if (procedure? _%val175438%_)
                   _%val175438%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@337.15-337.16"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val175438%_))
                     '#!void)))))
        (##apply __foldl* _%f175441%_ _%iv175428%_ _%rest175429%_))))
  (define __foldr1
    (lambda (_%f175362%_ _%iv175363%_ _%lst175364%_)
      (let* ((_%f175374%_ _%f175362%_) (_%iv175379%_ _%iv175363%_))
        (let _%recur175390%_ ((_%rest175392%_ _%lst175364%_))
          (let* ((_%$%rest175393175401%_ _%rest175392%_)
                 (_%$%else175395175409%_ (lambda () _%iv175379%_))
                 (_%$%K175397175415%_
                  (lambda (_%rest175412%_ _%x175413%_)
                    (let ((__tmp180356
                           (let ()
                             (declare (not safe))
                             (_%recur175390%_ _%rest175412%_))))
                      (declare (not safe))
                      (_%f175374%_ _%x175413%_ __tmp180356)))))
            (if (pair? _%$%rest175393175401%_)
                (let ((_%$%hd175398175418%_ (##car _%$%rest175393175401%_))
                      (_%$%tl175399175420%_ (##cdr _%$%rest175393175401%_)))
                  (let* ((_%x175423%_ _%$%hd175398175418%_)
                         (_%rest175425%_ _%$%tl175399175420%_))
                    (declare (not safe))
                    (_%$%K175397175415%_ _%rest175425%_ _%x175423%_)))
                (let () (declare (not safe)) (_%$%else175395175409%_))))))))
  (define foldr1
    (lambda (_%f175329%_ _%iv175330%_ _%lst175331%_)
      (if (procedure? _%f175329%_)
          (let* ((_%f175342%_ _%f175329%_) (_%iv175348%_ _%iv175330%_))
            (declare (not safe))
            (__foldr1 _%f175342%_ _%iv175348%_ _%lst175331%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@347.23-347.24"
               'contract:
               'procedure?
               'value:
               _%f175329%_))
            '#!void))))
  (define __foldr2
    (lambda (_%f175225%_ _%iv175226%_ _%lst1175227%_ _%lst2175228%_)
      (let* ((_%f175238%_ _%f175225%_) (_%iv175243%_ _%iv175226%_))
        (let _%recur175254%_ ((_%rest1175256%_ _%lst1175227%_)
                              (_%rest2175257%_ _%lst2175228%_))
          (let* ((_%$%rest1175258175266%_ _%rest1175256%_)
                 (_%$%else175260175274%_ (lambda () _%iv175243%_))
                 (_%$%K175262175313%_
                  (lambda (_%rest1175277%_ _%x1175278%_)
                    (let* ((_%$%rest2175279175287%_ _%rest2175257%_)
                           (_%$%else175281175295%_ (lambda () _%iv175243%_))
                           (_%$%K175283175301%_
                            (lambda (_%rest2175298%_ _%x2175299%_)
                              (let ((__tmp180357
                                     (let ()
                                       (declare (not safe))
                                       (_%recur175254%_
                                        _%rest1175277%_
                                        _%rest2175298%_))))
                                (declare (not safe))
                                (_%f175238%_
                                 _%x1175278%_
                                 _%x2175299%_
                                 __tmp180357)))))
                      (if (pair? _%$%rest2175279175287%_)
                          (let ((_%$%hd175284175304%_
                                 (##car _%$%rest2175279175287%_))
                                (_%$%tl175285175306%_
                                 (##cdr _%$%rest2175279175287%_)))
                            (let* ((_%x2175309%_ _%$%hd175284175304%_)
                                   (_%rest2175311%_ _%$%tl175285175306%_))
                              (declare (not safe))
                              (_%$%K175283175301%_
                               _%rest2175311%_
                               _%x2175309%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else175281175295%_)))))))
            (if (pair? _%$%rest1175258175266%_)
                (let ((_%$%hd175263175316%_ (##car _%$%rest1175258175266%_))
                      (_%$%tl175264175318%_ (##cdr _%$%rest1175258175266%_)))
                  (let* ((_%x1175321%_ _%$%hd175263175316%_)
                         (_%rest1175323%_ _%$%tl175264175318%_))
                    (declare (not safe))
                    (_%$%K175262175313%_ _%rest1175323%_ _%x1175321%_)))
                (let () (declare (not safe)) (_%$%else175260175274%_))))))))
  (define foldr2
    (lambda (_%f175190%_ _%iv175191%_ _%lst1175192%_ _%lst2175193%_)
      (if (procedure? _%f175190%_)
          (let* ((_%f175204%_ _%f175190%_) (_%iv175210%_ _%iv175191%_))
            (declare (not safe))
            (__foldr2 _%f175204%_ _%iv175210%_ _%lst1175192%_ _%lst2175193%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@357.27-357.28"
               'contract:
               'procedure?
               'value:
               _%f175190%_))
            '#!void))))
  (define __foldr__case0
    (lambda (_%f175157%_ _%iv175158%_ _%lst175159%_)
      (let* ((_%f175169%_ _%f175157%_) (_%iv175174%_ _%iv175158%_))
        (declare (not safe))
        (__foldr1 _%f175169%_ _%iv175174%_ _%lst175159%_))))
  (define foldr__case0
    (lambda (_%f175121%_ _%iv175122%_ _%lst175123%_)
      (if (procedure? _%f175121%_)
          (let* ((_%f175134%_ _%f175121%_) (_%iv175140%_ _%iv175122%_))
            (declare (not safe))
            (__foldr__case0 _%f175134%_ _%iv175140%_ _%lst175123%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@372.6-372.7"
               'contract:
               'procedure?
               'value:
               _%f175121%_))
            '#!void))))
  (define __foldr__case1
    (lambda (_%f175085%_ _%iv175086%_ _%lst1175087%_ _%lst2175088%_)
      (let* ((_%f175098%_ _%f175085%_) (_%iv175103%_ _%iv175086%_))
        (declare (not safe))
        (__foldr2 _%f175098%_ _%iv175103%_ _%lst1175087%_ _%lst2175088%_))))
  (define foldr__case1
    (lambda (_%f175048%_ _%iv175049%_ _%lst1175050%_ _%lst2175051%_)
      (if (procedure? _%f175048%_)
          (let* ((_%f175062%_ _%f175048%_) (_%iv175068%_ _%iv175049%_))
            (declare (not safe))
            (__foldr__case1
             _%f175062%_
             _%iv175068%_
             _%lst1175050%_
             _%lst2175051%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@377.6-377.7"
               'contract:
               'procedure?
               'value:
               _%f175048%_))
            '#!void))))
  (define foldr__0
    (lambda (_%$%arg161529174916%_ _%$%arg161530174917%_ _%$%arg161531174918%_)
      (let* ((_%f174935%_ _%$%arg161529174916%_)
             (_%iv174938%_ _%$%arg161530174917%_)
             (_%lst174941%_ _%$%arg161531174918%_))
        (if (procedure? _%f174935%_)
            (let ()
              (declare (not safe))
              (__foldr__case0 _%f174935%_ _%iv174938%_ _%lst174941%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f174935%_))
              '#!void)))))
  (define foldr__1
    (lambda (_%$%arg161532174947%_
             _%$%arg161533174948%_
             _%$%arg161534174949%_
             _%$%arg161535174950%_)
      (let* ((_%f174966%_ _%$%arg161532174947%_)
             (_%iv174969%_ _%$%arg161533174948%_)
             (_%lst1174972%_ _%$%arg161534174949%_)
             (_%lst2174975%_ _%$%arg161535174950%_))
        (if (procedure? _%f174966%_)
            (let ()
              (declare (not safe))
              (__foldr__case1
               _%f174966%_
               _%iv174969%_
               _%lst1174972%_
               _%lst2174975%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f174966%_))
              '#!void)))))
  (define foldr__2
    (lambda (_%f174981%_
             _%iv174982%_
             _%lst1174983%_
             _%lst2174984%_
             _%lst3174985%_
             .
             _%rest174986%_)
      (if (procedure? _%f174981%_)
          (let* ((_%f174996%_ _%f174981%_) (_%iv175002%_ _%iv174982%_))
            (##apply __foldr*
                     _%f174996%_
                     _%iv175002%_
                     _%lst1174983%_
                     _%lst2174984%_
                     _%lst3174985%_
                     _%rest174986%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@383.6-383.7"
               'contract:
               'procedure?
               'value:
               _%f174981%_))
            '#!void))))
  (define foldr
    (lambda (_g180358_
             _g180359_
             _g180360_
             #!optional
             (_g180361_ '#!missing-argument)
             (_g180362_ '#!missing-argument)
             #!rest
             _g180363_)
      (cond ((##eq? _g180361_ '#!missing-argument)
             (foldr__0 _g180358_ _g180359_ _g180360_))
            ((##eq? _g180362_ '#!missing-argument)
             (foldr__1 _g180358_ _g180359_ _g180360_ _g180361_))
            (else
             ((lambda (_%f174981%_
                       _%iv174982%_
                       _%lst1174983%_
                       _%lst2174984%_
                       _%lst3174985%_
                       _%rest174986%_)
                (##apply foldr__2
                         _%f174981%_
                         _%iv174982%_
                         _%lst1174983%_
                         _%lst2174984%_
                         _%lst3174985%_
                         _%rest174986%_))
              _g180358_
              _g180359_
              _g180360_
              _g180361_
              _g180362_
              _g180363_)))))
  (define __foldr*
    (lambda (_%f174845%_ _%iv174846%_ . _%rest174847%_)
      (let ((_%f174856%_ _%f174845%_))
        (let _%recur174868%_ ((_%rest174870%_ _%rest174847%_))
          (if (let* ((_%f174878%_ pair?) (_%lst174881%_ _%rest174870%_))
                (declare (not safe))
                (__andmap1 _%f174878%_ _%lst174881%_))
              (let ((_g180331_ _%f174856%_)
                    (_g180332_
                     (let* ((_%f174897%_
                             (lambda (_%xs174894%_ _%r174895%_)
                               (cons (car _%xs174894%_) _%r174895%_)))
                            (_%iv174900%_
                             (list (let ((__tmp180364
                                          (map cdr _%rest174870%_)))
                                     (declare (not safe))
                                     (_%recur174868%_ __tmp180364))))
                            (_%lst174903%_ _%rest174870%_))
                       (declare (not safe))
                       (__foldr1 _%f174897%_ _%iv174900%_ _%lst174903%_))))
                (if (list? _g180332_)
                    (##apply _g180331_ _g180332_)
                    (apply _g180331_ _g180332_)))
              _%iv174846%_)))))
  (define foldr*
    (lambda (_%f174819%_ _%iv174820%_ . _%rest174821%_)
      (let ((_%f174833%_
             (let ((_%val174830%_ _%f174819%_))
               (if (procedure? _%val174830%_)
                   _%val174830%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@392.15-392.16"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val174830%_))
                     '#!void)))))
        (##apply __foldr* _%f174833%_ _%iv174820%_ _%rest174821%_))))
  (define remove-nulls!
    (lambda (_%lists174706%_)
      (letrec ((_%process-tails!174708%_
                (lambda (_%previous-cell174763%_ _%rest174764%_)
                  (let* ((_%$%rest174765174778%_ _%rest174764%_)
                         (_%$%E174769174782%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%rest174765174778%_
                                   '([[] . r])
                                   '([_ . r])
                                   '(_))
                            '#!void)))
                    (let ((_%$%K174774174809%_
                           (lambda (_%r174807%_)
                             (##set-cdr!
                              _%previous-cell174763%_
                              (remove-nulls! _%r174807%_))))
                          (_%$%K174771174796%_
                           (lambda (_%r174794%_)
                             (let ()
                               (declare (not safe))
                               (_%process-tails!174708%_
                                _%rest174764%_
                                _%r174794%_))))
                          (_%$%K174770174787%_ (lambda () '#!void)))
                      (if (pair? _%$%rest174765174778%_)
                          (let ((_%$%tl174776174814%_
                                 (##cdr _%$%rest174765174778%_))
                                (_%$%hd174775174812%_
                                 (##car _%$%rest174765174778%_)))
                            (if (null? _%$%hd174775174812%_)
                                (let ((_%r174817%_ _%$%tl174776174814%_))
                                  (declare (not safe))
                                  (_%$%K174774174809%_ _%r174817%_))
                                (let ((_%r174802%_ _%$%tl174776174814%_))
                                  (declare (not safe))
                                  (_%$%K174771174796%_ _%r174802%_))))
                          '#!void))))))
        (let* ((_%$%lists174709174722%_ _%lists174706%_)
               (_%$%E174713174726%_
                (lambda ()
                  (error '"No clause matching"
                         _%$%lists174709174722%_
                         '([[] . r])
                         '([_ . r])
                         '(_))
                  '#!void)))
          (let ((_%$%K174718174753%_
                 (lambda (_%r174751%_) (remove-nulls! _%r174751%_)))
                (_%$%K174715174740%_
                 (lambda (_%r174738%_)
                   (let ()
                     (declare (not safe))
                     (_%process-tails!174708%_ _%lists174706%_ _%r174738%_))
                   _%lists174706%_))
                (_%$%K174714174731%_ (lambda () _%lists174706%_)))
            (if (pair? _%$%lists174709174722%_)
                (let ((_%$%tl174720174758%_ (##cdr _%$%lists174709174722%_))
                      (_%$%hd174719174756%_ (##car _%$%lists174709174722%_)))
                  (if (null? _%$%hd174719174756%_)
                      (let ((_%r174761%_ _%$%tl174720174758%_))
                        (remove-nulls! _%r174761%_))
                      (let ((_%r174746%_ _%$%tl174720174758%_))
                        (declare (not safe))
                        (_%$%K174715174740%_ _%r174746%_))))
                (let () (declare (not safe)) (_%$%K174714174731%_))))))))
  (define append1!
    (lambda (_%l174700%_ _%x174701%_)
      (let ((_%l2174704%_ (cons _%x174701%_ '())))
        (if (pair? _%l174700%_)
            (begin
              (##set-cdr! (##last-pair _%l174700%_) _%l2174704%_)
              _%l174700%_)
            _%l2174704%_))))
  (define __append-reverse-until
    (lambda (_%pred174633%_ _%rhead174634%_ _%tail174635%_)
      (let ((_%pred174644%_ _%pred174633%_))
        (let _%loop174656%_ ((_%rhead174658%_ _%rhead174634%_)
                             (_%tail174659%_ _%tail174635%_))
          (let* ((_%$%rhead174661174670%_ _%rhead174658%_)
                 (_%$%E174664174674%_
                  (lambda ()
                    (error '"No clause matching"
                           _%$%rhead174661174670%_
                           '([])
                           '([a :: r]))
                    '#!void)))
            (let ((_%$%K174668174697%_ (lambda () (values '() _%tail174659%_)))
                  (_%$%K174665174681%_
                   (lambda (_%r174678%_ _%a174679%_)
                     (if (let ()
                           (declare (not safe))
                           (_%pred174644%_ _%a174679%_))
                         (values _%rhead174658%_ _%tail174659%_)
                         (let ((__tmp180365 (cons _%a174679%_ _%tail174659%_)))
                           (declare (not safe))
                           (_%loop174656%_ _%r174678%_ __tmp180365))))))
              (let ((_%$%try-match174663174693%_
                     (lambda ()
                       (if (pair? _%$%rhead174661174670%_)
                           (let ((_%$%tl174667174686%_
                                  (##cdr _%$%rhead174661174670%_))
                                 (_%$%hd174666174684%_
                                  (##car _%$%rhead174661174670%_)))
                             (let ((_%a174689%_ _%$%hd174666174684%_)
                                   (_%r174691%_ _%$%tl174667174686%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K174665174681%_
                                  _%r174691%_
                                  _%a174689%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%E174664174674%_))))))
                (if (null? _%$%rhead174661174670%_)
                    (let () (declare (not safe)) (_%$%K174668174697%_))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match174663174693%_))))))))))
  (define append-reverse-until
    (lambda (_%pred174607%_ _%rhead174608%_ _%tail174609%_)
      (let ((_%pred174621%_
             (let ((_%val174618%_ _%pred174607%_))
               (if (procedure? _%val174618%_)
                   _%val174618%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@431.29-431.33"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val174618%_))
                     '#!void)))))
        (__append-reverse-until
         _%pred174621%_
         _%rhead174608%_
         _%tail174609%_))))
  (define __box-of?__case0
    (lambda (_%pred174565%_)
      (let ((_%pred174574%_ _%pred174565%_))
        (lambda (_%value174586%_)
          (let* ((_%pred174588%_ _%pred174574%_)
                 (_%value174591%_ _%value174586%_)
                 (_%pred174598%_
                  (let ((_%val174595%_ _%pred174588%_)) _%val174595%_)))
            (__box-of?__case1 _%pred174598%_ _%value174591%_))))))
  (define box-of?__case0
    (lambda (_%pred174541%_)
      (let ((_%pred174553%_
             (let ((_%val174550%_ _%pred174541%_))
               (if (procedure? _%val174550%_)
                   _%val174550%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@443.6-443.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val174550%_))
                     '#!void)))))
        (__box-of?__case0 _%pred174553%_))))
  (define __box-of?__case1
    (lambda (_%pred174519%_ _%value174520%_)
      (let ((_%pred174529%_ _%pred174519%_))
        (if (box? _%value174520%_)
            (if (let ((__tmp180366 (unbox _%value174520%_)))
                  (declare (not safe))
                  (_%pred174529%_ __tmp180366))
                '#t
                '#f)
            '#f))))
  (define box-of?__case1
    (lambda (_%pred174494%_ _%value174495%_)
      (let ((_%pred174507%_
             (let ((_%val174504%_ _%pred174494%_))
               (if (procedure? _%val174504%_)
                   _%val174504%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@445.6-445.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val174504%_))
                     '#!void)))))
        (__box-of?__case1 _%pred174507%_ _%value174495%_))))
  (define box-of?__0
    (lambda (_%$%arg161983174457%_)
      (let* ((_%pred174459%_ _%$%arg161983174457%_)
             (_%pred174466%_
              (let ((_%val174463%_ _%pred174459%_))
                (if (procedure? _%val174463%_)
                    _%val174463%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174463%_))
                      '#!void)))))
        (__box-of?__case0 _%pred174466%_))))
  (define box-of?__1
    (lambda (_%$%arg161984174473%_ _%$%arg161985174474%_)
      (let* ((_%pred174476%_ _%$%arg161984174473%_)
             (_%value174479%_ _%$%arg161985174474%_)
             (_%pred174486%_
              (let ((_%val174483%_ _%pred174476%_))
                (if (procedure? _%val174483%_)
                    _%val174483%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174483%_))
                      '#!void)))))
        (__box-of?__case1 _%pred174486%_ _%value174479%_))))
  (define box-of?
    (lambda (_g180367_ #!optional (_g180368_ '#!missing-argument))
      (cond ((##eq? _g180368_ '#!missing-argument) (box-of?__0 _g180367_))
            (else (box-of?__1 _g180367_ _g180368_)))))
  (define __pair-of?__case0
    (lambda (_%head?174401%_ _%tail?174402%_)
      (let* ((_%head?174411%_ _%head?174401%_)
             (_%tail?174416%_ _%tail?174402%_))
        (lambda (_%val174426%_)
          (let* ((_%head?174428%_ _%head?174411%_)
                 (_%tail?174431%_ _%tail?174416%_)
                 (_%val174434%_ _%val174426%_)
                 (_%head?174441%_
                  (let ((_%val174438%_ _%head?174428%_)) _%val174438%_))
                 (_%tail?174453%_
                  (let ((_%val174450%_ _%tail?174431%_)) _%val174450%_)))
            (__pair-of?__case1
             _%head?174441%_
             _%tail?174453%_
             _%val174434%_))))))
  (define pair-of?__case0
    (lambda (_%head?174370%_ _%tail?174371%_)
      (let* ((_%head?174383%_
              (let ((_%val174380%_ _%head?174370%_))
                (if (procedure? _%val174380%_)
                    _%val174380%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@450.6-450.11"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174380%_))
                      '#!void))))
             (_%tail?174391%_
              (let ((_%val174388%_ _%tail?174371%_))
                (if (procedure? _%val174388%_)
                    _%val174388%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@450.27-450.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174388%_))
                      '#!void)))))
        (__pair-of?__case0 _%head?174383%_ _%tail?174391%_))))
  (define __pair-of?__case1
    (lambda (_%head?174344%_ _%tail?174345%_ _%val174346%_)
      (let* ((_%head?174355%_ _%head?174344%_)
             (_%tail?174360%_ _%tail?174345%_))
        (if (pair? _%val174346%_)
            (if (let ((__tmp180369 (##car _%val174346%_)))
                  (declare (not safe))
                  (_%head?174355%_ __tmp180369))
                (if (let ((__tmp180370 (##cdr _%val174346%_)))
                      (declare (not safe))
                      (_%tail?174360%_ __tmp180370))
                    '#t
                    '#f)
                '#f)
            '#f))))
  (define pair-of?__case1
    (lambda (_%head?174312%_ _%tail?174313%_ _%val174314%_)
      (let* ((_%head?174326%_
              (let ((_%val174323%_ _%head?174312%_))
                (if (procedure? _%val174323%_)
                    _%val174323%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@452.6-452.11"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174323%_))
                      '#!void))))
             (_%tail?174334%_
              (let ((_%val174331%_ _%tail?174313%_))
                (if (procedure? _%val174331%_)
                    _%val174331%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@452.27-452.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174331%_))
                      '#!void)))))
        (__pair-of?__case1 _%head?174326%_ _%tail?174334%_ _%val174314%_))))
  (define pair-of?__0
    (lambda (_%$%arg162171174253%_ _%$%arg162172174254%_)
      (let* ((_%head?174256%_ _%$%arg162171174253%_)
             (_%tail?174259%_ _%$%arg162172174254%_)
             (_%head?174266%_
              (let ((_%val174263%_ _%head?174256%_))
                (if (procedure? _%val174263%_)
                    _%val174263%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174263%_))
                      '#!void))))
             (_%tail?174276%_
              (let ((_%val174273%_ _%tail?174259%_))
                (if (procedure? _%val174273%_)
                    _%val174273%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174273%_))
                      '#!void)))))
        (__pair-of?__case0 _%head?174266%_ _%tail?174276%_))))
  (define pair-of?__1
    (lambda (_%$%arg162173174280%_ _%$%arg162174174281%_ _%$%arg162175174282%_)
      (let* ((_%head?174284%_ _%$%arg162173174280%_)
             (_%tail?174287%_ _%$%arg162174174281%_)
             (_%val174290%_ _%$%arg162175174282%_)
             (_%head?174297%_
              (let ((_%val174294%_ _%head?174284%_))
                (if (procedure? _%val174294%_)
                    _%val174294%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174294%_))
                      '#!void))))
             (_%tail?174308%_
              (let ((_%val174305%_ _%tail?174287%_))
                (if (procedure? _%val174305%_)
                    _%val174305%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174305%_))
                      '#!void)))))
        (__pair-of?__case1 _%head?174297%_ _%tail?174308%_ _%val174290%_))))
  (define pair-of?
    (lambda (_g180371_ _g180372_ #!optional (_g180373_ '#!missing-argument))
      (cond ((##eq? _g180373_ '#!missing-argument)
             (pair-of?__0 _g180371_ _g180372_))
            (else (pair-of?__1 _g180371_ _g180372_ _g180373_)))))
  (define __list-of?__case0
    (lambda (_%pred174211%_)
      (let ((_%pred174220%_ _%pred174211%_))
        (lambda (_%xs174232%_)
          (let* ((_%pred174234%_ _%pred174220%_)
                 (_%xs174237%_ _%xs174232%_)
                 (_%pred174244%_
                  (let ((_%val174241%_ _%pred174234%_)) _%val174241%_)))
            (__list-of?__case1 _%pred174244%_ _%xs174237%_))))))
  (define list-of?__case0
    (lambda (_%pred174187%_)
      (let ((_%pred174199%_
             (let ((_%val174196%_ _%pred174187%_))
               (if (procedure? _%val174196%_)
                   _%val174196%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@459.6-459.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val174196%_))
                     '#!void)))))
        (__list-of?__case0 _%pred174199%_))))
  (define __list-of?__case1
    (lambda (_%pred174153%_ _%xs174154%_)
      (let ((_%pred174163%_ _%pred174153%_))
        (let _%loop174175%_ ((_%rest174177%_ _%xs174154%_)
                             (_%slow174178%_ _%xs174154%_)
                             (_%advance?174179%_ '#f))
          (if (pair? _%rest174177%_)
              (if (let ((__tmp180374 (##car _%rest174177%_)))
                    (declare (not safe))
                    (_%pred174163%_ __tmp180374))
                  (let ((_%next174183%_ (##cdr _%rest174177%_))
                        (_%slow174184%_
                         (if _%advance?174179%_
                             (cdr _%slow174178%_)
                             _%slow174178%_)))
                    (if (eq? _%next174183%_ _%slow174184%_)
                        '#f
                        (let ((__tmp180375 (not _%advance?174179%_)))
                          (declare (not safe))
                          (_%loop174175%_
                           _%next174183%_
                           _%slow174184%_
                           __tmp180375))))
                  '#f)
              (null? _%rest174177%_))))))
  (define list-of?__case1
    (lambda (_%pred174128%_ _%xs174129%_)
      (let ((_%pred174141%_
             (let ((_%val174138%_ _%pred174128%_))
               (if (procedure? _%val174138%_)
                   _%val174138%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@461.6-461.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val174138%_))
                     '#!void)))))
        (__list-of?__case1 _%pred174141%_ _%xs174129%_))))
  (define list-of?__0
    (lambda (_%$%arg162399174091%_)
      (let* ((_%pred174093%_ _%$%arg162399174091%_)
             (_%pred174100%_
              (let ((_%val174097%_ _%pred174093%_))
                (if (procedure? _%val174097%_)
                    _%val174097%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174097%_))
                      '#!void)))))
        (__list-of?__case0 _%pred174100%_))))
  (define list-of?__1
    (lambda (_%$%arg162400174107%_ _%$%arg162401174108%_)
      (let* ((_%pred174110%_ _%$%arg162400174107%_)
             (_%xs174113%_ _%$%arg162401174108%_)
             (_%pred174120%_
              (let ((_%val174117%_ _%pred174110%_))
                (if (procedure? _%val174117%_)
                    _%val174117%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174117%_))
                      '#!void)))))
        (__list-of?__case1 _%pred174120%_ _%xs174113%_))))
  (define list-of?
    (lambda (_g180376_ #!optional (_g180377_ '#!missing-argument))
      (cond ((##eq? _g180377_ '#!missing-argument) (list-of?__0 _g180376_))
            (else (list-of?__1 _g180376_ _g180377_)))))
  (define __vector-of?__case0
    (lambda (_%pred174049%_)
      (let ((_%pred174058%_ _%pred174049%_))
        (lambda (_%v174070%_)
          (let* ((_%pred174072%_ _%pred174058%_)
                 (_%v174075%_ _%v174070%_)
                 (_%pred174082%_
                  (let ((_%val174079%_ _%pred174072%_)) _%val174079%_)))
            (__vector-of?__case1 _%pred174082%_ _%v174075%_))))))
  (define vector-of?__case0
    (lambda (_%pred174025%_)
      (let ((_%pred174037%_
             (let ((_%val174034%_ _%pred174025%_))
               (if (procedure? _%val174034%_)
                   _%val174034%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@475.6-475.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val174034%_))
                     '#!void)))))
        (__vector-of?__case0 _%pred174037%_))))
  (define __vector-of?__case1
    (lambda (_%pred173994%_ _%v173995%_)
      (let ((_%pred174004%_ _%pred173994%_))
        (if (vector? _%v173995%_)
            (let ((_%n174016%_ (##vector-length _%v173995%_)))
              (let _%loop174018%_ ((_%i174020%_ '0))
                (let ((_%$e174022%_ (= _%i174020%_ _%n174016%_)))
                  (if _%$e174022%_
                      _%$e174022%_
                      (if (let ((__tmp180378
                                 (vector-ref _%v173995%_ _%i174020%_)))
                            (declare (not safe))
                            (_%pred174004%_ __tmp180378))
                          (let ((__tmp180379 (+ _%i174020%_ '1)))
                            (declare (not safe))
                            (_%loop174018%_ __tmp180379))
                          '#f)))))
            '#f))))
  (define vector-of?__case1
    (lambda (_%pred173969%_ _%v173970%_)
      (let ((_%pred173982%_
             (let ((_%val173979%_ _%pred173969%_))
               (if (procedure? _%val173979%_)
                   _%val173979%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@477.6-477.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val173979%_))
                     '#!void)))))
        (__vector-of?__case1 _%pred173982%_ _%v173970%_))))
  (define vector-of?__0
    (lambda (_%$%arg162587173932%_)
      (let* ((_%pred173934%_ _%$%arg162587173932%_)
             (_%pred173941%_
              (let ((_%val173938%_ _%pred173934%_))
                (if (procedure? _%val173938%_)
                    _%val173938%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173938%_))
                      '#!void)))))
        (__vector-of?__case0 _%pred173941%_))))
  (define vector-of?__1
    (lambda (_%$%arg162588173948%_ _%$%arg162589173949%_)
      (let* ((_%pred173951%_ _%$%arg162588173948%_)
             (_%v173954%_ _%$%arg162589173949%_)
             (_%pred173961%_
              (let ((_%val173958%_ _%pred173951%_))
                (if (procedure? _%val173958%_)
                    _%val173958%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173958%_))
                      '#!void)))))
        (__vector-of?__case1 _%pred173961%_ _%v173954%_))))
  (define vector-of?
    (lambda (_g180380_ #!optional (_g180381_ '#!missing-argument))
      (cond ((##eq? _g180381_ '#!missing-argument) (vector-of?__0 _g180380_))
            (else (vector-of?__1 _g180380_ _g180381_)))))
  (define __plist-of?__case0
    (lambda (_%key?173876%_ _%value?173877%_)
      (let* ((_%key?173886%_ _%key?173876%_)
             (_%value?173891%_ _%value?173877%_))
        (lambda (_%xs173901%_)
          (let* ((_%key?173903%_ _%key?173886%_)
                 (_%value?173906%_ _%value?173891%_)
                 (_%xs173909%_ _%xs173901%_)
                 (_%key?173916%_
                  (let ((_%val173913%_ _%key?173903%_)) _%val173913%_))
                 (_%value?173928%_
                  (let ((_%val173925%_ _%value?173906%_)) _%val173925%_)))
            (__plist-of?__case1
             _%key?173916%_
             _%value?173928%_
             _%xs173909%_))))))
  (define plist-of?__case0
    (lambda (_%key?173845%_ _%value?173846%_)
      (let* ((_%key?173858%_
              (let ((_%val173855%_ _%key?173845%_))
                (if (procedure? _%val173855%_)
                    _%val173855%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@487.6-487.10"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173855%_))
                      '#!void))))
             (_%value?173866%_
              (let ((_%val173863%_ _%value?173846%_))
                (if (procedure? _%val173863%_)
                    _%val173863%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@487.26-487.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173863%_))
                      '#!void)))))
        (__plist-of?__case0 _%key?173858%_ _%value?173866%_))))
  (define __plist-of?__case1
    (lambda (_%key?173806%_ _%value?173807%_ _%xs173808%_)
      (let* ((_%key?173817%_ _%key?173806%_)
             (_%value?173822%_ _%value?173807%_))
        (let _%loop173832%_ ((_%rest173834%_ _%xs173808%_)
                             (_%slow173835%_ _%xs173808%_))
          (if (pair? _%rest173834%_)
              (if (let ((__tmp180382 (##car _%rest173834%_)))
                    (declare (not safe))
                    (_%key?173817%_ __tmp180382))
                  (let ((_%entry173839%_ (##cdr _%rest173834%_)))
                    (if (pair? _%entry173839%_)
                        (if (let ((__tmp180383 (##car _%entry173839%_)))
                              (declare (not safe))
                              (_%value?173822%_ __tmp180383))
                            (let ((_%next173841%_ (##cdr _%entry173839%_))
                                  (_%slow173842%_ (cdr _%slow173835%_)))
                              (if (eq? _%next173841%_ _%slow173842%_)
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%loop173832%_
                                     _%next173841%_
                                     _%slow173842%_))))
                            '#f)
                        '#f))
                  '#f)
              (null? _%rest173834%_))))))
  (define plist-of?__case1
    (lambda (_%key?173774%_ _%value?173775%_ _%xs173776%_)
      (let* ((_%key?173788%_
              (let ((_%val173785%_ _%key?173774%_))
                (if (procedure? _%val173785%_)
                    _%val173785%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@489.6-489.10"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173785%_))
                      '#!void))))
             (_%value?173796%_
              (let ((_%val173793%_ _%value?173775%_))
                (if (procedure? _%val173793%_)
                    _%val173793%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@489.26-489.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173793%_))
                      '#!void)))))
        (__plist-of?__case1 _%key?173788%_ _%value?173796%_ _%xs173776%_))))
  (define plist-of?__0
    (lambda (_%$%arg162775173715%_ _%$%arg162776173716%_)
      (let* ((_%key?173718%_ _%$%arg162775173715%_)
             (_%value?173721%_ _%$%arg162776173716%_)
             (_%key?173728%_
              (let ((_%val173725%_ _%key?173718%_))
                (if (procedure? _%val173725%_)
                    _%val173725%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173725%_))
                      '#!void))))
             (_%value?173738%_
              (let ((_%val173735%_ _%value?173721%_))
                (if (procedure? _%val173735%_)
                    _%val173735%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173735%_))
                      '#!void)))))
        (__plist-of?__case0 _%key?173728%_ _%value?173738%_))))
  (define plist-of?__1
    (lambda (_%$%arg162777173742%_ _%$%arg162778173743%_ _%$%arg162779173744%_)
      (let* ((_%key?173746%_ _%$%arg162777173742%_)
             (_%value?173749%_ _%$%arg162778173743%_)
             (_%xs173752%_ _%$%arg162779173744%_)
             (_%key?173759%_
              (let ((_%val173756%_ _%key?173746%_))
                (if (procedure? _%val173756%_)
                    _%val173756%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173756%_))
                      '#!void))))
             (_%value?173770%_
              (let ((_%val173767%_ _%value?173749%_))
                (if (procedure? _%val173767%_)
                    _%val173767%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173767%_))
                      '#!void)))))
        (__plist-of?__case1 _%key?173759%_ _%value?173770%_ _%xs173752%_))))
  (define plist-of?
    (lambda (_g180384_ _g180385_ #!optional (_g180386_ '#!missing-argument))
      (cond ((##eq? _g180386_ '#!missing-argument)
             (plist-of?__0 _g180384_ _g180385_))
            (else (plist-of?__1 _g180384_ _g180385_ _g180386_)))))
  (define __andmap1
    (lambda (_%f173653%_ _%lst173654%_)
      (let ((_%f173664%_ _%f173653%_))
        (let _%lp173677%_ ((_%rest173679%_ _%lst173654%_))
          (let* ((_%$%rest173681173689%_ _%rest173679%_)
                 (_%$%else173683173697%_ (lambda () '#t))
                 (_%$%K173685173703%_
                  (lambda (_%rest173700%_ _%x173701%_)
                    (if (let () (declare (not safe)) (_%f173664%_ _%x173701%_))
                        (let ()
                          (declare (not safe))
                          (_%lp173677%_ _%rest173700%_))
                        '#f))))
            (if (pair? _%$%rest173681173689%_)
                (let ((_%$%hd173686173706%_ (##car _%$%rest173681173689%_))
                      (_%$%tl173687173708%_ (##cdr _%$%rest173681173689%_)))
                  (let* ((_%x173711%_ _%$%hd173686173706%_)
                         (_%rest173713%_ _%$%tl173687173708%_))
                    (declare (not safe))
                    (_%$%K173685173703%_ _%rest173713%_ _%x173711%_)))
                (let () (declare (not safe)) (_%$%else173683173697%_))))))))
  (define andmap1
    (lambda (_%f173626%_ _%lst173627%_)
      (if (procedure? _%f173626%_)
          (let ((_%f173638%_ _%f173626%_))
            (declare (not safe))
            (__andmap1 _%f173638%_ _%lst173627%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@502.20-502.21"
               'contract:
               'procedure?
               'value:
               _%f173626%_))
            '#!void))))
  (define __andmap2
    (lambda (_%f173527%_ _%lst1173528%_ _%lst2173529%_)
      (let ((_%f173539%_ _%f173527%_))
        (let _%lp173552%_ ((_%rest1173554%_ _%lst1173528%_)
                           (_%rest2173555%_ _%lst2173529%_))
          (let* ((_%$%rest1173557173565%_ _%rest1173554%_)
                 (_%$%else173559173573%_ (lambda () '#t))
                 (_%$%K173561173612%_
                  (lambda (_%rest1173576%_ _%x1173577%_)
                    (let* ((_%$%rest2173578173586%_ _%rest2173555%_)
                           (_%$%else173580173594%_ (lambda () '#t))
                           (_%$%K173582173600%_
                            (lambda (_%rest2173597%_ _%x2173598%_)
                              (if (let ()
                                    (declare (not safe))
                                    (_%f173539%_ _%x1173577%_ _%x2173598%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%lp173552%_
                                     _%rest1173576%_
                                     _%rest2173597%_))
                                  '#f))))
                      (if (pair? _%$%rest2173578173586%_)
                          (let ((_%$%hd173583173603%_
                                 (##car _%$%rest2173578173586%_))
                                (_%$%tl173584173605%_
                                 (##cdr _%$%rest2173578173586%_)))
                            (let* ((_%x2173608%_ _%$%hd173583173603%_)
                                   (_%rest2173610%_ _%$%tl173584173605%_))
                              (declare (not safe))
                              (_%$%K173582173600%_
                               _%rest2173610%_
                               _%x2173608%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else173580173594%_)))))))
            (if (pair? _%$%rest1173557173565%_)
                (let ((_%$%hd173562173615%_ (##car _%$%rest1173557173565%_))
                      (_%$%tl173563173617%_ (##cdr _%$%rest1173557173565%_)))
                  (let* ((_%x1173620%_ _%$%hd173562173615%_)
                         (_%rest1173622%_ _%$%tl173563173617%_))
                    (declare (not safe))
                    (_%$%K173561173612%_ _%rest1173622%_ _%x1173620%_)))
                (let () (declare (not safe)) (_%$%else173559173573%_))))))))
  (define andmap2
    (lambda (_%f173498%_ _%lst1173499%_ _%lst2173500%_)
      (if (procedure? _%f173498%_)
          (let ((_%f173511%_ _%f173498%_))
            (declare (not safe))
            (__andmap2 _%f173511%_ _%lst1173499%_ _%lst2173500%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@512.24-512.25"
               'contract:
               'procedure?
               'value:
               _%f173498%_))
            '#!void))))
  (define __andmap__case0
    (lambda (_%f173471%_ _%lst173472%_)
      (let ((_%f173482%_ _%f173471%_))
        (declare (not safe))
        (__andmap1 _%f173482%_ _%lst173472%_))))
  (define andmap__case0
    (lambda (_%f173441%_ _%lst173442%_)
      (if (procedure? _%f173441%_)
          (let ((_%f173453%_ _%f173441%_))
            (declare (not safe))
            (__andmap__case0 _%f173453%_ _%lst173442%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@527.6-527.7"
               'contract:
               'procedure?
               'value:
               _%f173441%_))
            '#!void))))
  (define __andmap__case1
    (lambda (_%f173411%_ _%lst1173412%_ _%lst2173413%_)
      (let ((_%f173423%_ _%f173411%_))
        (declare (not safe))
        (__andmap2 _%f173423%_ _%lst1173412%_ _%lst2173413%_))))
  (define andmap__case1
    (lambda (_%f173380%_ _%lst1173381%_ _%lst2173382%_)
      (if (procedure? _%f173380%_)
          (let ((_%f173393%_ _%f173380%_))
            (declare (not safe))
            (__andmap__case1 _%f173393%_ _%lst1173381%_ _%lst2173382%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@531.6-531.7"
               'contract:
               'procedure?
               'value:
               _%f173380%_))
            '#!void))))
  (define andmap__0
    (lambda (_%$%arg163003173270%_ _%$%arg163004173271%_)
      (let* ((_%f173284%_ _%$%arg163003173270%_)
             (_%lst173287%_ _%$%arg163004173271%_))
        (if (procedure? _%f173284%_)
            (let ()
              (declare (not safe))
              (__andmap__case0 _%f173284%_ _%lst173287%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f173284%_))
              '#!void)))))
  (define andmap__1
    (lambda (_%$%arg163005173293%_ _%$%arg163006173294%_ _%$%arg163007173295%_)
      (let* ((_%f173307%_ _%$%arg163005173293%_)
             (_%lst1173310%_ _%$%arg163006173294%_)
             (_%lst2173313%_ _%$%arg163007173295%_))
        (if (procedure? _%f173307%_)
            (let ()
              (declare (not safe))
              (__andmap__case1 _%f173307%_ _%lst1173310%_ _%lst2173313%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f173307%_))
              '#!void)))))
  (define andmap__2
    (lambda (_%f173319%_
             _%lst1173320%_
             _%lst2173321%_
             _%lst3173322%_
             .
             _%rest173323%_)
      (if (procedure? _%f173319%_)
          (let ((_%f173333%_ _%f173319%_))
            (##apply __andmap*
                     _%f173333%_
                     _%lst1173320%_
                     _%lst2173321%_
                     _%lst3173322%_
                     _%rest173323%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@536.6-536.7"
               'contract:
               'procedure?
               'value:
               _%f173319%_))
            '#!void))))
  (define andmap
    (lambda (_g180387_
             _g180388_
             #!optional
             (_g180389_ '#!missing-argument)
             (_g180390_ '#!missing-argument)
             #!rest
             _g180391_)
      (cond ((##eq? _g180389_ '#!missing-argument)
             (andmap__0 _g180387_ _g180388_))
            ((##eq? _g180390_ '#!missing-argument)
             (andmap__1 _g180387_ _g180388_ _g180389_))
            (else
             ((lambda (_%f173319%_
                       _%lst1173320%_
                       _%lst2173321%_
                       _%lst3173322%_
                       _%rest173323%_)
                (##apply andmap__2
                         _%f173319%_
                         _%lst1173320%_
                         _%lst2173321%_
                         _%lst3173322%_
                         _%rest173323%_))
              _g180387_
              _g180388_
              _g180389_
              _g180390_
              _g180391_)))))
  (define __andmap*
    (lambda (_%f173222%_ . _%rest173223%_)
      (let ((_%f173232%_ _%f173222%_))
        (let _%recur173244%_ ((_%rest173246%_ _%rest173223%_))
          (if (let* ((_%f173256%_ pair?) (_%lst173259%_ _%rest173246%_))
                (declare (not safe))
                (__andmap1 _%f173256%_ _%lst173259%_))
              (if (##apply _%f173232%_ (map car _%rest173246%_))
                  (let ((__tmp180392 (map cdr _%rest173246%_)))
                    (declare (not safe))
                    (_%recur173244%_ __tmp180392))
                  '#f)
              '#t)))))
  (define andmap*
    (lambda (_%f173197%_ . _%rest173198%_)
      (let ((_%f173210%_
             (let ((_%val173207%_ _%f173197%_))
               (if (procedure? _%val173207%_)
                   _%val173207%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@544.16-544.17"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val173207%_))
                     '#!void)))))
        (##apply __andmap* _%f173210%_ _%rest173198%_))))
  (define __ormap1
    (lambda (_%f173133%_ _%lst173134%_)
      (let ((_%f173144%_ _%f173133%_))
        (let _%lp173157%_ ((_%rest173159%_ _%lst173134%_))
          (let* ((_%$%rest173160173168%_ _%rest173159%_)
                 (_%$%else173162173176%_ (lambda () '#f))
                 (_%$%K173164173185%_
                  (lambda (_%rest173179%_ _%x173180%_)
                    (let ((_%$e173182%_
                           (let ()
                             (declare (not safe))
                             (_%f173144%_ _%x173180%_))))
                      (if _%$e173182%_
                          _%$e173182%_
                          (let ()
                            (declare (not safe))
                            (_%lp173157%_ _%rest173179%_)))))))
            (if (pair? _%$%rest173160173168%_)
                (let ((_%$%hd173165173188%_ (##car _%$%rest173160173168%_))
                      (_%$%tl173166173190%_ (##cdr _%$%rest173160173168%_)))
                  (let* ((_%x173193%_ _%$%hd173165173188%_)
                         (_%rest173195%_ _%$%tl173166173190%_))
                    (declare (not safe))
                    (_%$%K173164173185%_ _%rest173195%_ _%x173193%_)))
                (let () (declare (not safe)) (_%$%else173162173176%_))))))))
  (define ormap1
    (lambda (_%f173105%_ _%lst173106%_)
      (if (procedure? _%f173105%_)
          (let ((_%f173117%_ _%f173105%_))
            (declare (not safe))
            (__ormap1 _%f173117%_ _%lst173106%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@553.21-553.22"
               'contract:
               'procedure?
               'value:
               _%f173105%_))
            '#!void))))
  (define __ormap2
    (lambda (_%f173003%_ _%lst1173004%_ _%lst2173005%_)
      (let ((_%f173015%_ _%f173003%_))
        (let _%lp173028%_ ((_%rest1173030%_ _%lst1173004%_)
                           (_%rest2173031%_ _%lst2173005%_))
          (let* ((_%$%rest1173032173040%_ _%rest1173030%_)
                 (_%$%else173034173048%_ (lambda () '#f))
                 (_%$%K173036173090%_
                  (lambda (_%rest1173051%_ _%x1173052%_)
                    (let* ((_%$%rest2173053173061%_ _%rest2173031%_)
                           (_%$%else173055173069%_ (lambda () '#f))
                           (_%$%K173057173078%_
                            (lambda (_%rest2173072%_ _%x2173073%_)
                              (let ((_%$e173075%_
                                     (let ()
                                       (declare (not safe))
                                       (_%f173015%_
                                        _%x1173052%_
                                        _%x2173073%_))))
                                (if _%$e173075%_
                                    _%$e173075%_
                                    (let ()
                                      (declare (not safe))
                                      (_%lp173028%_
                                       _%rest1173051%_
                                       _%rest2173072%_)))))))
                      (if (pair? _%$%rest2173053173061%_)
                          (let ((_%$%hd173058173081%_
                                 (##car _%$%rest2173053173061%_))
                                (_%$%tl173059173083%_
                                 (##cdr _%$%rest2173053173061%_)))
                            (let* ((_%x2173086%_ _%$%hd173058173081%_)
                                   (_%rest2173088%_ _%$%tl173059173083%_))
                              (declare (not safe))
                              (_%$%K173057173078%_
                               _%rest2173088%_
                               _%x2173086%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else173055173069%_)))))))
            (if (pair? _%$%rest1173032173040%_)
                (let ((_%$%hd173037173093%_ (##car _%$%rest1173032173040%_))
                      (_%$%tl173038173095%_ (##cdr _%$%rest1173032173040%_)))
                  (let* ((_%x1173098%_ _%$%hd173037173093%_)
                         (_%rest1173100%_ _%$%tl173038173095%_))
                    (declare (not safe))
                    (_%$%K173036173090%_ _%rest1173100%_ _%x1173098%_)))
                (let () (declare (not safe)) (_%$%else173034173048%_))))))))
  (define ormap2
    (lambda (_%f172973%_ _%lst1172974%_ _%lst2172975%_)
      (if (procedure? _%f172973%_)
          (let ((_%f172986%_ _%f172973%_))
            (declare (not safe))
            (__ormap2 _%f172986%_ _%lst1172974%_ _%lst2172975%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@562.25-562.26"
               'contract:
               'procedure?
               'value:
               _%f172973%_))
            '#!void))))
  (define __ormap__case0
    (lambda (_%f172945%_ _%lst172946%_)
      (let ((_%f172956%_ _%f172945%_))
        (declare (not safe))
        (__ormap1 _%f172956%_ _%lst172946%_))))
  (define ormap__case0
    (lambda (_%f172914%_ _%lst172915%_)
      (if (procedure? _%f172914%_)
          (let ((_%f172926%_ _%f172914%_))
            (declare (not safe))
            (__ormap__case0 _%f172926%_ _%lst172915%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@576.6-576.7"
               'contract:
               'procedure?
               'value:
               _%f172914%_))
            '#!void))))
  (define __ormap__case1
    (lambda (_%f172883%_ _%lst1172884%_ _%lst2172885%_)
      (let ((_%f172895%_ _%f172883%_))
        (declare (not safe))
        (__ormap2 _%f172895%_ _%lst1172884%_ _%lst2172885%_))))
  (define ormap__case1
    (lambda (_%f172851%_ _%lst1172852%_ _%lst2172853%_)
      (if (procedure? _%f172851%_)
          (let ((_%f172864%_ _%f172851%_))
            (declare (not safe))
            (__ormap__case1 _%f172864%_ _%lst1172852%_ _%lst2172853%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@580.6-580.7"
               'contract:
               'procedure?
               'value:
               _%f172851%_))
            '#!void))))
  (define ormap__0
    (lambda (_%$%arg163397172736%_ _%$%arg163398172737%_)
      (let* ((_%f172752%_ _%$%arg163397172736%_)
             (_%lst172755%_ _%$%arg163398172737%_))
        (if (procedure? _%f172752%_)
            (let ()
              (declare (not safe))
              (__ormap__case0 _%f172752%_ _%lst172755%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f172752%_))
              '#!void)))))
  (define ormap__1
    (lambda (_%$%arg163399172761%_ _%$%arg163400172762%_ _%$%arg163401172763%_)
      (let* ((_%f172777%_ _%$%arg163399172761%_)
             (_%lst1172780%_ _%$%arg163400172762%_)
             (_%lst2172783%_ _%$%arg163401172763%_))
        (if (procedure? _%f172777%_)
            (let ()
              (declare (not safe))
              (__ormap__case1 _%f172777%_ _%lst1172780%_ _%lst2172783%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f172777%_))
              '#!void)))))
  (define ormap__2
    (lambda (_%f172789%_
             _%lst1172790%_
             _%lst2172791%_
             _%lst3172792%_
             .
             _%rest172793%_)
      (if (procedure? _%f172789%_)
          (let ((_%f172803%_ _%f172789%_))
            (##apply __ormap*
                     _%f172803%_
                     _%lst1172790%_
                     _%lst2172791%_
                     _%lst3172792%_
                     _%rest172793%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@585.6-585.7"
               'contract:
               'procedure?
               'value:
               _%f172789%_))
            '#!void))))
  (define ormap
    (lambda (_g180393_
             _g180394_
             #!optional
             (_g180395_ '#!missing-argument)
             (_g180396_ '#!missing-argument)
             #!rest
             _g180397_)
      (cond ((##eq? _g180395_ '#!missing-argument)
             (ormap__0 _g180393_ _g180394_))
            ((##eq? _g180396_ '#!missing-argument)
             (ormap__1 _g180393_ _g180394_ _g180395_))
            (else
             ((lambda (_%f172789%_
                       _%lst1172790%_
                       _%lst2172791%_
                       _%lst3172792%_
                       _%rest172793%_)
                (##apply ormap__2
                         _%f172789%_
                         _%lst1172790%_
                         _%lst2172791%_
                         _%lst3172792%_
                         _%rest172793%_))
              _g180393_
              _g180394_
              _g180395_
              _g180396_
              _g180397_)))))
  (define __ormap*
    (lambda (_%f172686%_ . _%rest172687%_)
      (let ((_%f172696%_ _%f172686%_))
        (let _%recur172708%_ ((_%rest172710%_ _%rest172687%_))
          (if (let* ((_%f172718%_ pair?) (_%lst172721%_ _%rest172710%_))
                (declare (not safe))
                (__andmap1 _%f172718%_ _%lst172721%_))
              (let ((_%$e172727%_
                     (##apply _%f172696%_ (map car _%rest172710%_))))
                (if _%$e172727%_
                    _%$e172727%_
                    (let ((__tmp180398 (map cdr _%rest172710%_)))
                      (declare (not safe))
                      (_%recur172708%_ __tmp180398))))
              '#f)))))
  (define ormap*
    (lambda (_%f172661%_ . _%rest172662%_)
      (let ((_%f172674%_
             (let ((_%val172671%_ _%f172661%_))
               (if (procedure? _%val172671%_)
                   _%val172671%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@593.15-593.16"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val172671%_))
                     '#!void)))))
        (##apply __ormap* _%f172674%_ _%rest172662%_))))
  (define __filter-map1
    (lambda (_%f172584%_ _%lst172585%_)
      (let ((_%f172595%_ _%f172584%_))
        (let _%recur172608%_ ((_%rest172610%_ _%lst172585%_))
          (let* ((_%$%rest172611172619%_ _%rest172610%_)
                 (_%$%else172613172627%_ (lambda () '()))
                 (_%$%K172615172649%_
                  (lambda (_%rest172630%_ _%x172631%_)
                    (let ((_%$e172633%_
                           (let ()
                             (declare (not safe))
                             (_%f172595%_ _%x172631%_))))
                      (if _%$e172633%_
                          (let ((_%r172645%_ _%$e172633%_))
                            (cons _%r172645%_
                                  (let ()
                                    (declare (not safe))
                                    (_%recur172608%_ _%rest172630%_))))
                          (let ()
                            (declare (not safe))
                            (_%recur172608%_ _%rest172630%_)))))))
            (if (pair? _%$%rest172611172619%_)
                (let ((_%$%hd172616172652%_ (##car _%$%rest172611172619%_))
                      (_%$%tl172617172654%_ (##cdr _%$%rest172611172619%_)))
                  (let* ((_%x172657%_ _%$%hd172616172652%_)
                         (_%rest172659%_ _%$%tl172617172654%_))
                    (declare (not safe))
                    (_%$%K172615172649%_ _%rest172659%_ _%x172657%_)))
                (let () (declare (not safe)) (_%$%else172613172627%_))))))))
  (define filter-map1
    (lambda (_%f172556%_ _%lst172557%_)
      (if (procedure? _%f172556%_)
          (let ((_%f172568%_ _%f172556%_))
            (declare (not safe))
            (__filter-map1 _%f172568%_ _%lst172557%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@600.26-600.27"
               'contract:
               'procedure?
               'value:
               _%f172556%_))
            '#!void))))
  (define __filter-map2
    (lambda (_%f172437%_ _%lst1172438%_ _%lst2172439%_)
      (let ((_%f172449%_ _%f172437%_))
        (let _%recur172462%_ ((_%rest1172464%_ _%lst1172438%_)
                              (_%rest2172465%_ _%lst2172439%_))
          (let* ((_%$%rest1172466172474%_ _%rest1172464%_)
                 (_%$%else172468172482%_ (lambda () '()))
                 (_%$%K172470172541%_
                  (lambda (_%rest1172485%_ _%x1172486%_)
                    (let* ((_%$%rest2172487172495%_ _%rest2172465%_)
                           (_%$%else172489172503%_ (lambda () '()))
                           (_%$%K172491172529%_
                            (lambda (_%rest2172506%_ _%x2172507%_)
                              (let ((_%$e172509%_
                                     (let ()
                                       (declare (not safe))
                                       (_%f172449%_
                                        _%x1172486%_
                                        _%x2172507%_))))
                                (if _%$e172509%_
                                    (let ((_%r172525%_ _%$e172509%_))
                                      (cons _%r172525%_
                                            (let ()
                                              (declare (not safe))
                                              (_%recur172462%_
                                               _%rest1172485%_
                                               _%rest2172506%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%recur172462%_
                                       _%rest1172485%_
                                       _%rest2172506%_)))))))
                      (if (pair? _%$%rest2172487172495%_)
                          (let ((_%$%hd172492172532%_
                                 (##car _%$%rest2172487172495%_))
                                (_%$%tl172493172534%_
                                 (##cdr _%$%rest2172487172495%_)))
                            (let* ((_%x2172537%_ _%$%hd172492172532%_)
                                   (_%rest2172539%_ _%$%tl172493172534%_))
                              (declare (not safe))
                              (_%$%K172491172529%_
                               _%rest2172539%_
                               _%x2172537%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else172489172503%_)))))))
            (if (pair? _%$%rest1172466172474%_)
                (let ((_%$%hd172471172544%_ (##car _%$%rest1172466172474%_))
                      (_%$%tl172472172546%_ (##cdr _%$%rest1172466172474%_)))
                  (let* ((_%x1172549%_ _%$%hd172471172544%_)
                         (_%rest1172551%_ _%$%tl172472172546%_))
                    (declare (not safe))
                    (_%$%K172470172541%_ _%rest1172551%_ _%x1172549%_)))
                (let () (declare (not safe)) (_%$%else172468172482%_))))))))
  (define filter-map2
    (lambda (_%f172407%_ _%lst1172408%_ _%lst2172409%_)
      (if (procedure? _%f172407%_)
          (let ((_%f172420%_ _%f172407%_))
            (declare (not safe))
            (__filter-map2 _%f172420%_ _%lst1172408%_ _%lst2172409%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@611.30-611.31"
               'contract:
               'procedure?
               'value:
               _%f172407%_))
            '#!void))))
  (define __filter-map__case0
    (lambda (_%f172379%_ _%lst172380%_)
      (let ((_%f172390%_ _%f172379%_))
        (declare (not safe))
        (__filter-map1 _%f172390%_ _%lst172380%_))))
  (define filter-map__case0
    (lambda (_%f172348%_ _%lst172349%_)
      (if (procedure? _%f172348%_)
          (let ((_%f172360%_ _%f172348%_))
            (declare (not safe))
            (__filter-map__case0 _%f172360%_ _%lst172349%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@627.6-627.7"
               'contract:
               'procedure?
               'value:
               _%f172348%_))
            '#!void))))
  (define __filter-map__case1
    (lambda (_%f172317%_ _%lst1172318%_ _%lst2172319%_)
      (let ((_%f172329%_ _%f172317%_))
        (declare (not safe))
        (__filter-map2 _%f172329%_ _%lst1172318%_ _%lst2172319%_))))
  (define filter-map__case1
    (lambda (_%f172285%_ _%lst1172286%_ _%lst2172287%_)
      (if (procedure? _%f172285%_)
          (let ((_%f172298%_ _%f172285%_))
            (declare (not safe))
            (__filter-map__case1 _%f172298%_ _%lst1172286%_ _%lst2172287%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@631.6-631.7"
               'contract:
               'procedure?
               'value:
               _%f172285%_))
            '#!void))))
  (define filter-map__0
    (lambda (_%$%arg163791172170%_ _%$%arg163792172171%_)
      (let* ((_%f172186%_ _%$%arg163791172170%_)
             (_%lst172189%_ _%$%arg163792172171%_))
        (if (procedure? _%f172186%_)
            (let ()
              (declare (not safe))
              (__filter-map__case0 _%f172186%_ _%lst172189%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f172186%_))
              '#!void)))))
  (define filter-map__1
    (lambda (_%$%arg163793172195%_ _%$%arg163794172196%_ _%$%arg163795172197%_)
      (let* ((_%f172211%_ _%$%arg163793172195%_)
             (_%lst1172214%_ _%$%arg163794172196%_)
             (_%lst2172217%_ _%$%arg163795172197%_))
        (if (procedure? _%f172211%_)
            (let ()
              (declare (not safe))
              (__filter-map__case1 _%f172211%_ _%lst1172214%_ _%lst2172217%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f172211%_))
              '#!void)))))
  (define filter-map__2
    (lambda (_%f172223%_
             _%lst1172224%_
             _%lst2172225%_
             _%lst3172226%_
             .
             _%rest172227%_)
      (if (procedure? _%f172223%_)
          (let ((_%f172237%_ _%f172223%_))
            (##apply __filter-map*
                     _%f172237%_
                     _%lst1172224%_
                     _%lst2172225%_
                     _%lst3172226%_
                     _%rest172227%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@636.6-636.7"
               'contract:
               'procedure?
               'value:
               _%f172223%_))
            '#!void))))
  (define filter-map
    (lambda (_g180399_
             _g180400_
             #!optional
             (_g180401_ '#!missing-argument)
             (_g180402_ '#!missing-argument)
             #!rest
             _g180403_)
      (cond ((##eq? _g180401_ '#!missing-argument)
             (filter-map__0 _g180399_ _g180400_))
            ((##eq? _g180402_ '#!missing-argument)
             (filter-map__1 _g180399_ _g180400_ _g180401_))
            (else
             ((lambda (_%f172223%_
                       _%lst1172224%_
                       _%lst2172225%_
                       _%lst3172226%_
                       _%rest172227%_)
                (##apply filter-map__2
                         _%f172223%_
                         _%lst1172224%_
                         _%lst2172225%_
                         _%lst3172226%_
                         _%rest172227%_))
              _g180399_
              _g180400_
              _g180401_
              _g180402_
              _g180403_)))))
  (define __filter-map*
    (lambda (_%f172117%_ . _%rest172118%_)
      (let ((_%f172127%_ _%f172117%_))
        (let _%recur172139%_ ((_%rest172141%_ _%rest172118%_))
          (if (let* ((_%f172149%_ pair?) (_%lst172152%_ _%rest172141%_))
                (declare (not safe))
                (__andmap1 _%f172149%_ _%lst172152%_))
              (let ((_%$e172158%_
                     (##apply _%f172127%_ (map car _%rest172141%_))))
                (if _%$e172158%_
                    (let ((_%r172161%_ _%$e172158%_))
                      (cons _%r172161%_
                            (let ((__tmp180404 (map cdr _%rest172141%_)))
                              (declare (not safe))
                              (_%recur172139%_ __tmp180404))))
                    (let ((__tmp180405 (map cdr _%rest172141%_)))
                      (declare (not safe))
                      (_%recur172139%_ __tmp180405))))
              '())))))
  (define filter-map*
    (lambda (_%f172092%_ . _%rest172093%_)
      (let ((_%f172105%_
             (let ((_%val172102%_ _%f172092%_))
               (if (procedure? _%val172102%_)
                   _%val172102%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@644.20-644.21"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val172102%_))
                     '#!void)))))
        (##apply __filter-map* _%f172105%_ _%rest172093%_))))
  (define agetq__case1
    (lambda (_%key172063%_ _%lst172064%_ _%default172065%_)
      (let* ((_%default172076%_ _%default172065%_)
             (_%$e172088%_
              (if (pair? _%lst172064%_)
                  (assq _%key172063%_ _%lst172064%_)
                  '#f)))
        (if _%$e172088%_ (##cdr _%$e172088%_) _%default172076%_))))
  (define agetq__0
    (lambda (_%key172031%_ _%lst172032%_)
      (let ((_%$e172051%_
             (if (pair? _%lst172032%_)
                 (assq _%key172031%_ _%lst172032%_)
                 '#f)))
        (if _%$e172051%_ (##cdr _%$e172051%_) '#f))))
  (define agetq
    (lambda (_g180406_ _g180407_ #!optional (_g180408_ '#!missing-argument))
      (cond ((##eq? _g180408_ '#!missing-argument)
             (agetq__0 _g180406_ _g180407_))
            (else
             ((lambda (_%$%arg164409172055%_
                       _%$%arg164410172056%_
                       _%$%arg164411172057%_)
                (let ()
                  (declare (not safe))
                  (agetq__case1
                   _%$%arg164409172055%_
                   _%$%arg164410172056%_
                   _%$%arg164411172057%_)))
              _g180406_
              _g180407_
              _g180408_)))))
  (define agetq/else
    (lambda (_%key171994%_ _%lst171996%_ _%on-miss171998%_)
      (if (procedure? _%on-miss171998%_)
          (let* ((_%on-miss172010%_ _%on-miss171998%_)
                 (_%$e172023%_
                  (if (pair? _%lst171996%_)
                      (assq _%key171994%_ _%lst171996%_)
                      '#f)))
            (if _%$e172023%_
                (##cdr _%$e172023%_)
                (let () (declare (not safe)) (_%on-miss172010%_))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/util
               'contract:
               'procedure?
               'value:
               _%on-miss171998%_))
            '#!void))))
  (define agetv__case1
    (lambda (_%key171958%_ _%lst171959%_ _%default171960%_)
      (let* ((_%default171971%_ _%default171960%_)
             (_%$e171983%_
              (if (pair? _%lst171959%_)
                  (assv _%key171958%_ _%lst171959%_)
                  '#f)))
        (if _%$e171983%_ (##cdr _%$e171983%_) _%default171971%_))))
  (define agetv__0
    (lambda (_%key171926%_ _%lst171927%_)
      (let ((_%$e171946%_
             (if (pair? _%lst171927%_)
                 (assv _%key171926%_ _%lst171927%_)
                 '#f)))
        (if _%$e171946%_ (##cdr _%$e171946%_) '#f))))
  (define agetv
    (lambda (_g180409_ _g180410_ #!optional (_g180411_ '#!missing-argument))
      (cond ((##eq? _g180411_ '#!missing-argument)
             (agetv__0 _g180409_ _g180410_))
            (else
             ((lambda (_%$%arg164637171950%_
                       _%$%arg164638171951%_
                       _%$%arg164639171952%_)
                (let ()
                  (declare (not safe))
                  (agetv__case1
                   _%$%arg164637171950%_
                   _%$%arg164638171951%_
                   _%$%arg164639171952%_)))
              _g180409_
              _g180410_
              _g180411_)))))
  (define agetv/else
    (lambda (_%key171889%_ _%lst171891%_ _%on-miss171893%_)
      (if (procedure? _%on-miss171893%_)
          (let* ((_%on-miss171905%_ _%on-miss171893%_)
                 (_%$e171918%_
                  (if (pair? _%lst171891%_)
                      (assv _%key171889%_ _%lst171891%_)
                      '#f)))
            (if _%$e171918%_
                (##cdr _%$e171918%_)
                (let () (declare (not safe)) (_%on-miss171905%_))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/util
               'contract:
               'procedure?
               'value:
               _%on-miss171893%_))
            '#!void))))
  (define aget__case1
    (lambda (_%key171853%_ _%lst171854%_ _%default171855%_)
      (let* ((_%default171866%_ _%default171855%_)
             (_%$e171878%_
              (if (pair? _%lst171854%_)
                  (assoc _%key171853%_ _%lst171854%_)
                  '#f)))
        (if _%$e171878%_ (##cdr _%$e171878%_) _%default171866%_))))
  (define aget__0
    (lambda (_%key171821%_ _%lst171822%_)
      (let ((_%$e171841%_
             (if (pair? _%lst171822%_)
                 (assoc _%key171821%_ _%lst171822%_)
                 '#f)))
        (if _%$e171841%_ (##cdr _%$e171841%_) '#f))))
  (define aget
    (lambda (_g180412_ _g180413_ #!optional (_g180414_ '#!missing-argument))
      (cond ((##eq? _g180414_ '#!missing-argument)
             (aget__0 _g180412_ _g180413_))
            (else
             ((lambda (_%$%arg164865171845%_
                       _%$%arg164866171846%_
                       _%$%arg164867171847%_)
                (let ()
                  (declare (not safe))
                  (aget__case1
                   _%$%arg164865171845%_
                   _%$%arg164866171846%_
                   _%$%arg164867171847%_)))
              _g180412_
              _g180413_
              _g180414_)))))
  (define aget/else
    (lambda (_%key171784%_ _%lst171786%_ _%on-miss171788%_)
      (if (procedure? _%on-miss171788%_)
          (let* ((_%on-miss171800%_ _%on-miss171788%_)
                 (_%$e171813%_
                  (if (pair? _%lst171786%_)
                      (assoc _%key171784%_ _%lst171786%_)
                      '#f)))
            (if _%$e171813%_
                (##cdr _%$e171813%_)
                (let () (declare (not safe)) (_%on-miss171800%_))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/util
               'contract:
               'procedure?
               'value:
               _%on-miss171788%_))
            '#!void))))
  (define assgetq agetq)
  (define assgetv agetv)
  (define assget aget)
  (define pgetq__case1
    (lambda (_%key171701%_ _%lst171702%_ _%default171703%_)
      (let ((_%default171714%_ _%default171703%_))
        (let _%lp171726%_ ((_%rest171729%_ _%lst171702%_))
          (let* ((_%$%rest171731171741%_ _%rest171729%_)
                 (_%$%else171733171749%_ (lambda () _%default171714%_))
                 (_%$%K171735171758%_
                  (lambda (_%rest171752%_ _%v171753%_ _%k171755%_)
                    (if (eq? _%k171755%_ _%key171701%_)
                        _%v171753%_
                        (let ()
                          (declare (not safe))
                          (_%lp171726%_ _%rest171752%_))))))
            (if (pair? _%$%rest171731171741%_)
                (let ((_%$%hd171736171761%_ (##car _%$%rest171731171741%_))
                      (_%$%tl171737171763%_ (##cdr _%$%rest171731171741%_)))
                  (let ((_%k171766%_ _%$%hd171736171761%_))
                    (if (pair? _%$%tl171737171763%_)
                        (let ((_%$%hd171738171768%_
                               (##car _%$%tl171737171763%_))
                              (_%$%tl171739171770%_
                               (##cdr _%$%tl171737171763%_)))
                          (let* ((_%v171773%_ _%$%hd171738171768%_)
                                 (_%rest171775%_ _%$%tl171739171770%_))
                            (declare (not safe))
                            (_%$%K171735171758%_
                             _%rest171775%_
                             _%v171773%_
                             _%k171766%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else171733171749%_)))))
                (let () (declare (not safe)) (_%$%else171733171749%_))))))))
  (define pgetq__0
    (lambda (_%key171622%_ _%lst171623%_)
      (let _%lp171642%_ ((_%rest171645%_ _%lst171623%_))
        (let* ((_%$%rest171647171657%_ _%rest171645%_)
               (_%$%else171649171665%_ (lambda () '#f))
               (_%$%K171651171674%_
                (lambda (_%rest171668%_ _%v171669%_ _%k171671%_)
                  (if (eq? _%k171671%_ _%key171622%_)
                      _%v171669%_
                      (let ()
                        (declare (not safe))
                        (_%lp171642%_ _%rest171668%_))))))
          (if (pair? _%$%rest171647171657%_)
              (let ((_%$%hd171652171677%_ (##car _%$%rest171647171657%_))
                    (_%$%tl171653171679%_ (##cdr _%$%rest171647171657%_)))
                (let ((_%k171682%_ _%$%hd171652171677%_))
                  (if (pair? _%$%tl171653171679%_)
                      (let ((_%$%hd171654171684%_ (##car _%$%tl171653171679%_))
                            (_%$%tl171655171686%_
                             (##cdr _%$%tl171653171679%_)))
                        (let* ((_%v171689%_ _%$%hd171654171684%_)
                               (_%rest171691%_ _%$%tl171655171686%_))
                          (declare (not safe))
                          (_%$%K171651171674%_
                           _%rest171691%_
                           _%v171689%_
                           _%k171682%_)))
                      (let () (declare (not safe)) (_%$%else171649171665%_)))))
              (let () (declare (not safe)) (_%$%else171649171665%_)))))))
  (define pgetq
    (lambda (_g180415_ _g180416_ #!optional (_g180417_ '#!missing-argument))
      (cond ((##eq? _g180417_ '#!missing-argument)
             (pgetq__0 _g180415_ _g180416_))
            (else
             ((lambda (_%$%arg165315171693%_
                       _%$%arg165316171694%_
                       _%$%arg165317171695%_)
                (let ()
                  (declare (not safe))
                  (pgetq__case1
                   _%$%arg165315171693%_
                   _%$%arg165316171694%_
                   _%$%arg165317171695%_)))
              _g180415_
              _g180416_
              _g180417_)))))
  (define pgetq/else
    (lambda (_%key171538%_ _%lst171540%_ _%on-miss171542%_)
      (if (procedure? _%on-miss171542%_)
          (let ((_%on-miss171554%_ _%on-miss171542%_))
            (let _%lp171567%_ ((_%rest171570%_ _%lst171540%_))
              (let* ((_%$%rest171572171582%_ _%rest171570%_)
                     (_%$%else171574171590%_
                      (lambda ()
                        (let () (declare (not safe)) (_%on-miss171554%_))))
                     (_%$%K171576171599%_
                      (lambda (_%rest171593%_ _%v171594%_ _%k171596%_)
                        (if (eq? _%k171596%_ _%key171538%_)
                            _%v171594%_
                            (let ()
                              (declare (not safe))
                              (_%lp171567%_ _%rest171593%_))))))
                (if (pair? _%$%rest171572171582%_)
                    (let ((_%$%hd171577171602%_ (##car _%$%rest171572171582%_))
                          (_%$%tl171578171604%_
                           (##cdr _%$%rest171572171582%_)))
                      (let ((_%k171607%_ _%$%hd171577171602%_))
                        (if (pair? _%$%tl171578171604%_)
                            (let ((_%$%hd171579171609%_
                                   (##car _%$%tl171578171604%_))
                                  (_%$%tl171580171611%_
                                   (##cdr _%$%tl171578171604%_)))
                              (let* ((_%v171614%_ _%$%hd171579171609%_)
                                     (_%rest171616%_ _%$%tl171580171611%_))
                                (declare (not safe))
                                (_%$%K171576171599%_
                                 _%rest171616%_
                                 _%v171614%_
                                 _%k171607%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else171574171590%_)))))
                    (let () (declare (not safe)) (_%$%else171574171590%_))))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/util
               'contract:
               'procedure?
               'value:
               _%on-miss171542%_))
            '#!void))))
  (define pgetv__case1
    (lambda (_%key171455%_ _%lst171456%_ _%default171457%_)
      (let ((_%default171468%_ _%default171457%_))
        (let _%lp171480%_ ((_%rest171483%_ _%lst171456%_))
          (let* ((_%$%rest171485171495%_ _%rest171483%_)
                 (_%$%else171487171503%_ (lambda () _%default171468%_))
                 (_%$%K171489171512%_
                  (lambda (_%rest171506%_ _%v171507%_ _%k171509%_)
                    (if (eqv? _%k171509%_ _%key171455%_)
                        _%v171507%_
                        (let ()
                          (declare (not safe))
                          (_%lp171480%_ _%rest171506%_))))))
            (if (pair? _%$%rest171485171495%_)
                (let ((_%$%hd171490171515%_ (##car _%$%rest171485171495%_))
                      (_%$%tl171491171517%_ (##cdr _%$%rest171485171495%_)))
                  (let ((_%k171520%_ _%$%hd171490171515%_))
                    (if (pair? _%$%tl171491171517%_)
                        (let ((_%$%hd171492171522%_
                               (##car _%$%tl171491171517%_))
                              (_%$%tl171493171524%_
                               (##cdr _%$%tl171491171517%_)))
                          (let* ((_%v171527%_ _%$%hd171492171522%_)
                                 (_%rest171529%_ _%$%tl171493171524%_))
                            (declare (not safe))
                            (_%$%K171489171512%_
                             _%rest171529%_
                             _%v171527%_
                             _%k171520%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else171487171503%_)))))
                (let () (declare (not safe)) (_%$%else171487171503%_))))))))
  (define pgetv__0
    (lambda (_%key171376%_ _%lst171377%_)
      (let _%lp171396%_ ((_%rest171399%_ _%lst171377%_))
        (let* ((_%$%rest171401171411%_ _%rest171399%_)
               (_%$%else171403171419%_ (lambda () '#f))
               (_%$%K171405171428%_
                (lambda (_%rest171422%_ _%v171423%_ _%k171425%_)
                  (if (eqv? _%k171425%_ _%key171376%_)
                      _%v171423%_
                      (let ()
                        (declare (not safe))
                        (_%lp171396%_ _%rest171422%_))))))
          (if (pair? _%$%rest171401171411%_)
              (let ((_%$%hd171406171431%_ (##car _%$%rest171401171411%_))
                    (_%$%tl171407171433%_ (##cdr _%$%rest171401171411%_)))
                (let ((_%k171436%_ _%$%hd171406171431%_))
                  (if (pair? _%$%tl171407171433%_)
                      (let ((_%$%hd171408171438%_ (##car _%$%tl171407171433%_))
                            (_%$%tl171409171440%_
                             (##cdr _%$%tl171407171433%_)))
                        (let* ((_%v171443%_ _%$%hd171408171438%_)
                               (_%rest171445%_ _%$%tl171409171440%_))
                          (declare (not safe))
                          (_%$%K171405171428%_
                           _%rest171445%_
                           _%v171443%_
                           _%k171436%_)))
                      (let () (declare (not safe)) (_%$%else171403171419%_)))))
              (let () (declare (not safe)) (_%$%else171403171419%_)))))))
  (define pgetv
    (lambda (_g180418_ _g180419_ #!optional (_g180420_ '#!missing-argument))
      (cond ((##eq? _g180420_ '#!missing-argument)
             (pgetv__0 _g180418_ _g180419_))
            (else
             ((lambda (_%$%arg165543171447%_
                       _%$%arg165544171448%_
                       _%$%arg165545171449%_)
                (let ()
                  (declare (not safe))
                  (pgetv__case1
                   _%$%arg165543171447%_
                   _%$%arg165544171448%_
                   _%$%arg165545171449%_)))
              _g180418_
              _g180419_
              _g180420_)))))
  (define pgetv/else
    (lambda (_%key171292%_ _%lst171294%_ _%on-miss171296%_)
      (if (procedure? _%on-miss171296%_)
          (let ((_%on-miss171308%_ _%on-miss171296%_))
            (let _%lp171321%_ ((_%rest171324%_ _%lst171294%_))
              (let* ((_%$%rest171326171336%_ _%rest171324%_)
                     (_%$%else171328171344%_
                      (lambda ()
                        (let () (declare (not safe)) (_%on-miss171308%_))))
                     (_%$%K171330171353%_
                      (lambda (_%rest171347%_ _%v171348%_ _%k171350%_)
                        (if (eqv? _%k171350%_ _%key171292%_)
                            _%v171348%_
                            (let ()
                              (declare (not safe))
                              (_%lp171321%_ _%rest171347%_))))))
                (if (pair? _%$%rest171326171336%_)
                    (let ((_%$%hd171331171356%_ (##car _%$%rest171326171336%_))
                          (_%$%tl171332171358%_
                           (##cdr _%$%rest171326171336%_)))
                      (let ((_%k171361%_ _%$%hd171331171356%_))
                        (if (pair? _%$%tl171332171358%_)
                            (let ((_%$%hd171333171363%_
                                   (##car _%$%tl171332171358%_))
                                  (_%$%tl171334171365%_
                                   (##cdr _%$%tl171332171358%_)))
                              (let* ((_%v171368%_ _%$%hd171333171363%_)
                                     (_%rest171370%_ _%$%tl171334171365%_))
                                (declare (not safe))
                                (_%$%K171330171353%_
                                 _%rest171370%_
                                 _%v171368%_
                                 _%k171361%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else171328171344%_)))))
                    (let () (declare (not safe)) (_%$%else171328171344%_))))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/util
               'contract:
               'procedure?
               'value:
               _%on-miss171296%_))
            '#!void))))
  (define pget__case1
    (lambda (_%key171209%_ _%lst171210%_ _%default171211%_)
      (let ((_%default171222%_ _%default171211%_))
        (let _%lp171234%_ ((_%rest171237%_ _%lst171210%_))
          (let* ((_%$%rest171239171249%_ _%rest171237%_)
                 (_%$%else171241171257%_ (lambda () _%default171222%_))
                 (_%$%K171243171266%_
                  (lambda (_%rest171260%_ _%v171261%_ _%k171263%_)
                    (if (equal? _%k171263%_ _%key171209%_)
                        _%v171261%_
                        (let ()
                          (declare (not safe))
                          (_%lp171234%_ _%rest171260%_))))))
            (if (pair? _%$%rest171239171249%_)
                (let ((_%$%hd171244171269%_ (##car _%$%rest171239171249%_))
                      (_%$%tl171245171271%_ (##cdr _%$%rest171239171249%_)))
                  (let ((_%k171274%_ _%$%hd171244171269%_))
                    (if (pair? _%$%tl171245171271%_)
                        (let ((_%$%hd171246171276%_
                               (##car _%$%tl171245171271%_))
                              (_%$%tl171247171278%_
                               (##cdr _%$%tl171245171271%_)))
                          (let* ((_%v171281%_ _%$%hd171246171276%_)
                                 (_%rest171283%_ _%$%tl171247171278%_))
                            (declare (not safe))
                            (_%$%K171243171266%_
                             _%rest171283%_
                             _%v171281%_
                             _%k171274%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else171241171257%_)))))
                (let () (declare (not safe)) (_%$%else171241171257%_))))))))
  (define pget__0
    (lambda (_%key171130%_ _%lst171131%_)
      (let _%lp171150%_ ((_%rest171153%_ _%lst171131%_))
        (let* ((_%$%rest171155171165%_ _%rest171153%_)
               (_%$%else171157171173%_ (lambda () '#f))
               (_%$%K171159171182%_
                (lambda (_%rest171176%_ _%v171177%_ _%k171179%_)
                  (if (equal? _%k171179%_ _%key171130%_)
                      _%v171177%_
                      (let ()
                        (declare (not safe))
                        (_%lp171150%_ _%rest171176%_))))))
          (if (pair? _%$%rest171155171165%_)
              (let ((_%$%hd171160171185%_ (##car _%$%rest171155171165%_))
                    (_%$%tl171161171187%_ (##cdr _%$%rest171155171165%_)))
                (let ((_%k171190%_ _%$%hd171160171185%_))
                  (if (pair? _%$%tl171161171187%_)
                      (let ((_%$%hd171162171192%_ (##car _%$%tl171161171187%_))
                            (_%$%tl171163171194%_
                             (##cdr _%$%tl171161171187%_)))
                        (let* ((_%v171197%_ _%$%hd171162171192%_)
                               (_%rest171199%_ _%$%tl171163171194%_))
                          (declare (not safe))
                          (_%$%K171159171182%_
                           _%rest171199%_
                           _%v171197%_
                           _%k171190%_)))
                      (let () (declare (not safe)) (_%$%else171157171173%_)))))
              (let () (declare (not safe)) (_%$%else171157171173%_)))))))
  (define pget
    (lambda (_g180421_ _g180422_ #!optional (_g180423_ '#!missing-argument))
      (cond ((##eq? _g180423_ '#!missing-argument)
             (pget__0 _g180421_ _g180422_))
            (else
             ((lambda (_%$%arg165771171201%_
                       _%$%arg165772171202%_
                       _%$%arg165773171203%_)
                (let ()
                  (declare (not safe))
                  (pget__case1
                   _%$%arg165771171201%_
                   _%$%arg165772171202%_
                   _%$%arg165773171203%_)))
              _g180421_
              _g180422_
              _g180423_)))))
  (define pget/else
    (lambda (_%key171046%_ _%lst171048%_ _%on-miss171050%_)
      (if (procedure? _%on-miss171050%_)
          (let ((_%on-miss171062%_ _%on-miss171050%_))
            (let _%lp171075%_ ((_%rest171078%_ _%lst171048%_))
              (let* ((_%$%rest171080171090%_ _%rest171078%_)
                     (_%$%else171082171098%_
                      (lambda ()
                        (let () (declare (not safe)) (_%on-miss171062%_))))
                     (_%$%K171084171107%_
                      (lambda (_%rest171101%_ _%v171102%_ _%k171104%_)
                        (if (equal? _%k171104%_ _%key171046%_)
                            _%v171102%_
                            (let ()
                              (declare (not safe))
                              (_%lp171075%_ _%rest171101%_))))))
                (if (pair? _%$%rest171080171090%_)
                    (let ((_%$%hd171085171110%_ (##car _%$%rest171080171090%_))
                          (_%$%tl171086171112%_
                           (##cdr _%$%rest171080171090%_)))
                      (let ((_%k171115%_ _%$%hd171085171110%_))
                        (if (pair? _%$%tl171086171112%_)
                            (let ((_%$%hd171087171117%_
                                   (##car _%$%tl171086171112%_))
                                  (_%$%tl171088171119%_
                                   (##cdr _%$%tl171086171112%_)))
                              (let* ((_%v171122%_ _%$%hd171087171117%_)
                                     (_%rest171124%_ _%$%tl171088171119%_))
                                (declare (not safe))
                                (_%$%K171084171107%_
                                 _%rest171124%_
                                 _%v171122%_
                                 _%k171115%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else171082171098%_)))))
                    (let () (declare (not safe)) (_%$%else171082171098%_))))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/util
               'contract:
               'procedure?
               'value:
               _%on-miss171050%_))
            '#!void))))
  (define __find
    (lambda (_%pred170997%_ _%lst170998%_)
      (let* ((_%pred171008%_ _%pred170997%_)
             (_%$e171035%_
              (let* ((_%proc171026%_ _%pred171008%_)
                     (_%lst171029%_ _%lst170998%_))
                (declare (not safe))
                (__memf _%proc171026%_ _%lst171029%_))))
        (if _%$e171035%_ (##car _%$e171035%_) '#f))))
  (define find
    (lambda (_%pred170970%_ _%lst170971%_)
      (if (procedure? _%pred170970%_)
          (let ((_%pred170982%_ _%pred170970%_))
            (declare (not safe))
            (__find _%pred170982%_ _%lst170971%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@716.17-716.21"
               'contract:
               'procedure?
               'value:
               _%pred170970%_))
            '#!void))))
  (define __memf
    (lambda (_%proc170907%_ _%lst170908%_)
      (let ((_%proc170918%_ _%proc170907%_))
        (let _%lp170931%_ ((_%rest170933%_ _%lst170908%_))
          (let* ((_%$%rest170934170942%_ _%rest170933%_)
                 (_%$%else170936170950%_ (lambda () '#f))
                 (_%$%K170938170956%_
                  (lambda (_%tl170953%_ _%hd170954%_)
                    (if (let ()
                          (declare (not safe))
                          (_%proc170918%_ _%hd170954%_))
                        _%rest170933%_
                        (let ()
                          (declare (not safe))
                          (_%lp170931%_ _%tl170953%_))))))
            (if (pair? _%$%rest170934170942%_)
                (let ((_%$%hd170939170959%_ (##car _%$%rest170934170942%_))
                      (_%$%tl170940170961%_ (##cdr _%$%rest170934170942%_)))
                  (let* ((_%hd170964%_ _%$%hd170939170959%_)
                         (_%tl170966%_ _%$%tl170940170961%_))
                    (declare (not safe))
                    (_%$%K170938170956%_ _%tl170966%_ _%hd170964%_)))
                (let () (declare (not safe)) (_%$%else170936170950%_))))))))
  (define memf
    (lambda (_%proc170880%_ _%lst170881%_)
      (if (procedure? _%proc170880%_)
          (let ((_%proc170892%_ _%proc170880%_))
            (declare (not safe))
            (__memf _%proc170892%_ _%lst170881%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@722.17-722.21"
               'contract:
               'procedure?
               'value:
               _%proc170880%_))
            '#!void))))
  (define remove1
    (lambda (_%el170788%_ _%lst170790%_)
      (let _%lp170810%_ ((_%rest170813%_ _%lst170790%_) (_%r170815%_ '()))
        (let* ((_%$%rest170817170825%_ _%rest170813%_)
               (_%$%else170819170833%_ (lambda () _%lst170790%_))
               (_%$%K170821170866%_
                (lambda (_%rest170836%_ _%hd170837%_)
                  (if (equal? _%el170788%_ _%hd170837%_)
                      (let* ((_%f170854%_ cons)
                             (_%iv170857%_ _%rest170836%_)
                             (_%lst170860%_ _%r170815%_))
                        (declare (not safe))
                        (__foldl1 _%f170854%_ _%iv170857%_ _%lst170860%_))
                      (let ((__tmp180424 (cons _%hd170837%_ _%r170815%_)))
                        (declare (not safe))
                        (_%lp170810%_ _%rest170836%_ __tmp180424))))))
          (if (pair? _%$%rest170817170825%_)
              (let ((_%$%hd170822170869%_ (##car _%$%rest170817170825%_))
                    (_%$%tl170823170871%_ (##cdr _%$%rest170817170825%_)))
                (let* ((_%hd170874%_ _%$%hd170822170869%_)
                       (_%rest170876%_ _%$%tl170823170871%_))
                  (declare (not safe))
                  (_%$%K170821170866%_ _%rest170876%_ _%hd170874%_)))
              (let () (declare (not safe)) (_%$%else170819170833%_)))))))
  (define remv1
    (lambda (_%el170695%_ _%lst170697%_)
      (let _%lp170717%_ ((_%rest170720%_ _%lst170697%_) (_%r170722%_ '()))
        (let* ((_%$%rest170724170732%_ _%rest170720%_)
               (_%$%else170726170740%_ (lambda () _%lst170697%_))
               (_%$%K170728170773%_
                (lambda (_%rest170743%_ _%hd170744%_)
                  (if (eqv? _%el170695%_ _%hd170744%_)
                      (let* ((_%f170761%_ cons)
                             (_%iv170764%_ _%rest170743%_)
                             (_%lst170767%_ _%r170722%_))
                        (declare (not safe))
                        (__foldl1 _%f170761%_ _%iv170764%_ _%lst170767%_))
                      (let ((__tmp180425 (cons _%hd170744%_ _%r170722%_)))
                        (declare (not safe))
                        (_%lp170717%_ _%rest170743%_ __tmp180425))))))
          (if (pair? _%$%rest170724170732%_)
              (let ((_%$%hd170729170776%_ (##car _%$%rest170724170732%_))
                    (_%$%tl170730170778%_ (##cdr _%$%rest170724170732%_)))
                (let* ((_%hd170781%_ _%$%hd170729170776%_)
                       (_%rest170783%_ _%$%tl170730170778%_))
                  (declare (not safe))
                  (_%$%K170728170773%_ _%rest170783%_ _%hd170781%_)))
              (let () (declare (not safe)) (_%$%else170726170740%_)))))))
  (define remq1
    (lambda (_%el170602%_ _%lst170604%_)
      (let _%lp170624%_ ((_%rest170627%_ _%lst170604%_) (_%r170629%_ '()))
        (let* ((_%$%rest170631170639%_ _%rest170627%_)
               (_%$%else170633170647%_ (lambda () _%lst170604%_))
               (_%$%K170635170680%_
                (lambda (_%rest170650%_ _%hd170651%_)
                  (if (eq? _%el170602%_ _%hd170651%_)
                      (let* ((_%f170668%_ cons)
                             (_%iv170671%_ _%rest170650%_)
                             (_%lst170674%_ _%r170629%_))
                        (declare (not safe))
                        (__foldl1 _%f170668%_ _%iv170671%_ _%lst170674%_))
                      (let ((__tmp180426 (cons _%hd170651%_ _%r170629%_)))
                        (declare (not safe))
                        (_%lp170624%_ _%rest170650%_ __tmp180426))))))
          (if (pair? _%$%rest170631170639%_)
              (let ((_%$%hd170636170683%_ (##car _%$%rest170631170639%_))
                    (_%$%tl170637170685%_ (##cdr _%$%rest170631170639%_)))
                (let* ((_%hd170688%_ _%$%hd170636170683%_)
                       (_%rest170690%_ _%$%tl170637170685%_))
                  (declare (not safe))
                  (_%$%K170635170680%_ _%rest170690%_ _%hd170688%_)))
              (let () (declare (not safe)) (_%$%else170633170647%_)))))))
  (define remf
    (lambda (_%proc170510%_ _%lst170511%_)
      (if (procedure? _%proc170510%_)
          (let ((_%proc170522%_ _%proc170510%_))
            (let _%lp170535%_ ((_%rest170537%_ _%lst170511%_)
                               (_%r170538%_ '()))
              (let* ((_%$%rest170539170547%_ _%rest170537%_)
                     (_%$%else170541170555%_ (lambda () _%lst170511%_))
                     (_%$%K170543170587%_
                      (lambda (_%rest170558%_ _%hd170559%_)
                        (if (let ()
                              (declare (not safe))
                              (_%proc170522%_ _%hd170559%_))
                            (let* ((_%f170575%_ cons)
                                   (_%iv170578%_ _%rest170558%_)
                                   (_%lst170581%_ _%r170538%_))
                              (declare (not safe))
                              (__foldl1
                               _%f170575%_
                               _%iv170578%_
                               _%lst170581%_))
                            (let ((__tmp180427
                                   (cons _%hd170559%_ _%r170538%_)))
                              (declare (not safe))
                              (_%lp170535%_ _%rest170558%_ __tmp180427))))))
                (if (pair? _%$%rest170539170547%_)
                    (let ((_%$%hd170544170590%_ (##car _%$%rest170539170547%_))
                          (_%$%tl170545170592%_
                           (##cdr _%$%rest170539170547%_)))
                      (let* ((_%hd170595%_ _%$%hd170544170590%_)
                             (_%rest170597%_ _%$%tl170545170592%_))
                        (declare (not safe))
                        (_%$%K170543170587%_ _%rest170597%_ _%hd170595%_)))
                    (let () (declare (not safe)) (_%$%else170541170555%_))))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@748.17-748.21"
               'contract:
               'procedure?
               'value:
               _%proc170510%_))
            '#!void))))
  (define __1+
    (lambda (_%x170487%_)
      (let ((_%x170496%_ _%x170487%_)) (+ _%x170496%_ '1))))
  (define 1+
    (lambda (_%x170463%_)
      (let ((_%x170475%_
             (let ((_%val170472%_ _%x170463%_))
               (if (number? _%val170472%_)
                   _%val170472%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@760.11-760.12"
                        'contract:
                        '(number? val)
                        'value:
                        _%val170472%_))
                     '#!void)))))
        (__1+ _%x170475%_))))
  (define __1-
    (lambda (_%x170442%_)
      (let ((_%x170451%_ _%x170442%_)) (- _%x170451%_ '1))))
  (define 1-
    (lambda (_%x170418%_)
      (let ((_%x170430%_
             (let ((_%val170427%_ _%x170418%_))
               (if (number? _%val170427%_)
                   _%val170427%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@768.11-768.12"
                        'contract:
                        '(number? val)
                        'value:
                        _%val170427%_))
                     '#!void)))))
        (__1- _%x170430%_))))
  (define __fx1+
    (lambda (_%x170397%_)
      (let ((_%x170406%_ _%x170397%_))
        (let ((_g177071_ _%x170406%_) (_g177072_ '1))
          (let ((_g177073_ (##fx+? _g177071_ _g177072_)))
            (if _g177073_ _g177073_ (fx+ _g177071_ _g177072_)))))))
  (define fx1+
    (lambda (_%x170373%_)
      (let ((_%x170385%_
             (let ((_%val170382%_ _%x170373%_))
               (if (fixnum? _%val170382%_)
                   _%val170382%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@776.13-776.14"
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val170382%_))
                     '#!void)))))
        (__fx1+ _%x170385%_))))
  (define __fx1-
    (lambda (_%x170352%_)
      (let ((_%x170361%_ _%x170352%_))
        (let ((_g177074_ _%x170361%_) (_g177075_ '1))
          (let ((_g177076_ (##fx-? _g177074_ _g177075_)))
            (if _g177076_ _g177076_ (fx- _g177074_ _g177075_)))))))
  (define fx1-
    (lambda (_%x170328%_)
      (let ((_%x170340%_
             (let ((_%val170337%_ _%x170328%_))
               (if (fixnum? _%val170337%_)
                   _%val170337%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@784.13-784.14"
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val170337%_))
                     '#!void)))))
        (__fx1- _%x170340%_))))
  (define fxshift fxarithmetic-shift)
  (define fx/ fxquotient)
  (define fx% fxremainder)
  (define fx>=0?
    (lambda (_%x170325%_)
      (if (fixnum? _%x170325%_) (##fx>= _%x170325%_ '0) '#f)))
  (define nonnegative-fixnum? fx>=0?)
  (define fx>0?
    (lambda (_%x170322%_)
      (if (fixnum? _%x170322%_) (##fx> _%x170322%_ '0) '#f)))
  (define fx=0? (lambda (_%x170319%_) (##fx= _%x170319%_ '0)))
  (define fx<0?
    (lambda (_%x170316%_)
      (if (fixnum? _%x170316%_) (##fx< _%x170316%_ '0) '#f)))
  (define fx<=0?
    (lambda (_%x170313%_)
      (if (fixnum? _%x170313%_) (##fx<= _%x170313%_ '0) '#f)))
  (define interned-symbol?
    (lambda (_%x170310%_)
      (if (symbol? _%x170310%_) (not (uninterned-symbol? _%x170310%_)) '#f)))
  (define @contract-display-as-string-port-1
    (lambda (_%x170307%_ _%port170308%_) (output-port? _%port170308%_)))
  (define __display-as-string
    (lambda (_%x170172%_ _%port170173%_)
      (let ((_%port170182%_ _%port170173%_))
        (if (or (string? _%x170172%_)
                (symbol? _%x170172%_)
                (keyword? _%x170172%_)
                (number? _%x170172%_)
                (char? _%x170172%_))
            (display _%x170172%_ _%port170182%_)
            (if (pair? _%x170172%_)
                (let ()
                  (let* ((_%x170238%_ (##car _%x170172%_))
                         (_%port170241%_ _%port170182%_))
                    (if (output-port? _%port170241%_)
                        (let ((_%port170246%_ _%port170241%_))
                          (__display-as-string _%x170238%_ _%port170246%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/runtime/util
                             'contract:
                             'output-port?
                             'value:
                             _%port170241%_))
                          '#!void)))
                  (let* ((_%x170257%_ (##cdr _%x170172%_))
                         (_%port170260%_ _%port170182%_))
                    (if (output-port? _%port170260%_)
                        (let ((_%port170265%_ _%port170260%_))
                          (__display-as-string _%x170257%_ _%port170265%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/runtime/util
                             'contract:
                             'output-port?
                             'value:
                             _%port170260%_))
                          '#!void))))
                (if (vector? _%x170172%_)
                    (vector-for-each
                     (lambda (_%$%g170273170275%_)
                       (let* ((_%x170278%_ _%$%g170273170275%_)
                              (_%port170281%_ _%port170182%_))
                         (if (output-port? _%port170281%_)
                             (let ((_%port170286%_ _%port170281%_))
                               (__display-as-string
                                _%x170278%_
                                _%port170286%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (raise-contract-violation-error
                                  '"contract violation"
                                  'context:
                                  'gerbil/runtime/util
                                  'contract:
                                  'output-port?
                                  'value:
                                  _%port170281%_))
                               '#!void))))
                     _%x170172%_)
                    (if (or (null? _%x170172%_)
                            (eq? _%x170172%_ '#!void)
                            (eof-object? _%x170172%_)
                            (boolean? _%x170172%_))
                        '#!void
                        (let ()
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"cannot convert as string"
                             'value:
                             _%x170172%_))
                          '#!void))))))))
  (define display-as-string
    (lambda (_%x170119%_ _%port170120%_)
      (if (output-port? _%port170120%_)
          (let ((_%port170130%_ _%port170120%_))
            (__display-as-string _%x170119%_ _%port170130%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@815.28-815.32"
               'contract:
               'output-port?
               'value:
               _%port170120%_))
            '#!void))))
  (define as-string__0
    (lambda (_%x170061%_)
      (if (string? _%x170061%_)
          _%x170061%_
          (if (symbol? _%x170061%_)
              (##symbol->string _%x170061%_)
              (if (keyword? _%x170061%_)
                  (##keyword->string _%x170061%_)
                  (if (number? _%x170061%_)
                      (##number->string _%x170061%_)
                      (call-with-output-string
                       '()
                       (lambda (_%$%g170068170070%_)
                         (let* ((_%x170073%_ _%x170061%_)
                                (_%port170076%_ _%$%g170068170070%_))
                           (if (output-port? _%port170076%_)
                               (let ((_%port170081%_ _%port170076%_))
                                 (__display-as-string
                                  _%x170073%_
                                  _%port170081%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (raise-contract-violation-error
                                    '"contract violation"
                                    'context:
                                    'gerbil/runtime/util
                                    'contract:
                                    'output-port?
                                    'value:
                                    _%port170076%_))
                                 '#!void)))))))))))
  (define as-string__1
    (lambda _%args170093%_
      (call-with-output-string
       '()
       (lambda (_%$%g170095170097%_)
         (let* ((_%x170100%_ _%args170093%_)
                (_%port170103%_ _%$%g170095170097%_))
           (if (output-port? _%port170103%_)
               (let ((_%port170108%_ _%port170103%_))
                 (__display-as-string _%x170100%_ _%port170108%_))
               (begin
                 (let ()
                   (declare (not safe))
                   (raise-contract-violation-error
                    '"contract violation"
                    'context:
                    'gerbil/runtime/util
                    'contract:
                    'output-port?
                    'value:
                    _%port170103%_))
                 '#!void)))))))
  (define as-string
    (lambda _g180428_
      (let ((_g180429_ (##length _g180428_)))
        (cond ((##fx= _g180429_ 1) (apply as-string__0 _g180428_))
              (#t
               (apply (lambda _%args170093%_
                        (##apply as-string__1 _%args170093%_))
                      _g180428_))
              (else
               (##raise-wrong-number-of-arguments-exception
                as-string
                _g180428_))))))
  (define string-template
    (lambda _%parts170047%_
      (let _%loop170050%_ ((_%rest170052%_ _%parts170047%_)
                           (_%strings170053%_ '()))
        (if (pair? _%rest170052%_)
            (let ((_%x170055%_ (##car _%rest170052%_)))
              (let ((__tmp180431 (##cdr _%rest170052%_))
                    (__tmp180430
                     (cons (if (string? _%x170055%_)
                               _%x170055%_
                               (call-with-output-string
                                '()
                                (lambda (_%$%g170056170058%_)
                                  (display _%x170055%_ _%$%g170056170058%_))))
                           _%strings170053%_)))
                (declare (not safe))
                (_%loop170050%_ __tmp180431 __tmp180430)))
            (##apply string-append (reverse! _%strings170053%_))))))
  (define make-symbol__0
    (lambda (_%x170038%_)
      (if (symbol? _%x170038%_)
          (if (uninterned-symbol? _%x170038%_)
              (##string->symbol (##symbol->string _%x170038%_))
              _%x170038%_)
          (##string->symbol (as-string__0 _%x170038%_)))))
  (define make-symbol__1
    (lambda _%args170044%_
      (##string->symbol (##apply as-string _%args170044%_))))
  (define make-symbol
    (lambda _g180432_
      (let ((_g180433_ (##length _g180432_)))
        (cond ((##fx= _g180433_ 1) (apply make-symbol__0 _g180432_))
              (#t
               (apply (lambda _%args170044%_
                        (##apply make-symbol__1 _%args170044%_))
                      _g180432_))
              (else
               (##raise-wrong-number-of-arguments-exception
                make-symbol
                _g180432_))))))
  (define make-keyword__0
    (lambda (_%x170029%_)
      (if (keyword? _%x170029%_)
          (if (uninterned-keyword? _%x170029%_)
              (##string->keyword (##keyword->string _%x170029%_))
              _%x170029%_)
          (##string->keyword (as-string__0 _%x170029%_)))))
  (define make-keyword__1
    (lambda _%args170035%_
      (##string->keyword (##apply as-string _%args170035%_))))
  (define make-keyword
    (lambda _g180434_
      (let ((_g180435_ (##length _g180434_)))
        (cond ((##fx= _g180435_ 1) (apply make-keyword__0 _g180434_))
              (#t
               (apply (lambda _%args170035%_
                        (##apply make-keyword__1 _%args170035%_))
                      _g180434_))
              (else
               (##raise-wrong-number-of-arguments-exception
                make-keyword
                _g180434_))))))
  (define interned-keyword?
    (lambda (_%x170026%_)
      (if (keyword? _%x170026%_) (not (uninterned-keyword? _%x170026%_)) '#f)))
  (define __symbol->keyword
    (lambda (_%sym170005%_)
      (let ((_%sym170014%_ _%sym170005%_))
        (if (uninterned-symbol? _%sym170014%_)
            (##string->uninterned-keyword (##symbol->string _%sym170014%_))
            (##string->keyword (##symbol->string _%sym170014%_))))))
  (define symbol->keyword
    (lambda (_%sym169981%_)
      (let ((_%sym169993%_
             (let ((_%val169990%_ _%sym169981%_))
               (if (symbol? _%val169990%_)
                   _%val169990%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@881.24-881.27"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val169990%_))
                     '#!void)))))
        (__symbol->keyword _%sym169993%_))))
  (define __keyword->symbol
    (lambda (_%sym169960%_)
      (let ((_%sym169969%_ _%sym169960%_))
        (if (uninterned-keyword? _%sym169969%_)
            (##string->uninterned-symbol (##keyword->string _%sym169969%_))
            (##string->symbol (##keyword->string _%sym169969%_))))))
  (define keyword->symbol
    (lambda (_%sym169936%_)
      (let ((_%sym169948%_
             (let ((_%val169945%_ _%sym169936%_))
               (if (keyword? _%val169945%_)
                   _%val169945%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@887.24-887.27"
                        'contract:
                        '(keyword? val)
                        'value:
                        _%val169945%_))
                     '#!void)))))
        (__keyword->symbol _%sym169948%_))))
  (define __bytes->string__%
    (lambda (_%bstr169892%_ _%enc169893%_)
      (let* ((_%bstr169902%_ _%bstr169892%_) (_%enc169907%_ _%enc169893%_))
        (if (eq? _%enc169907%_ 'UTF-8)
            (##utf8->string _%bstr169902%_)
            (let* ((_%in169917%_
                    (open-input-u8vector
                     (list 'char-encoding:
                           _%enc169907%_
                           'init:
                           _%bstr169902%_)))
                   (_%len169919%_ (##u8vector-length _%bstr169902%_))
                   (_%out169921%_ (##make-string _%len169919%_))
                   (_%n169923%_
                    (read-substring
                     _%out169921%_
                     '0
                     _%len169919%_
                     _%in169917%_)))
              (string-shrink! _%out169921%_ _%n169923%_)
              _%out169921%_)))))
  (define __bytes->string__0
    (lambda (_%bstr169929%_)
      (let ((_%enc169931%_ 'UTF-8))
        (__bytes->string__% _%bstr169929%_ _%enc169931%_))))
  (define __bytes->string
    (lambda (_g180436_ #!optional (_g180437_ '#!missing-argument))
      (cond ((##eq? _g180437_ '#!missing-argument)
             (__bytes->string__0 _g180436_))
            (else (__bytes->string__% _g180436_ _g180437_)))))
  (define bytes->string__%
    (lambda (_%bstr169850%_ _%enc169851%_)
      (let* ((_%bstr169863%_
              (let ((_%val169860%_ _%bstr169850%_))
                (if (u8vector? _%val169860%_)
                    _%val169860%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@893.22-893.26"
                         'contract:
                         '(u8vector? val)
                         'value:
                         _%val169860%_))
                      '#!void))))
             (_%enc169871%_
              (let ((_%val169868%_ _%enc169851%_))
                (if (symbol? _%val169868%_)
                    _%val169868%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@894.25-894.28"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val169868%_))
                      '#!void)))))
        (__bytes->string__% _%bstr169863%_ _%enc169871%_))))
  (define bytes->string__0
    (lambda (_%bstr169884%_)
      (let ((_%enc169886%_ 'UTF-8))
        (bytes->string__% _%bstr169884%_ _%enc169886%_))))
  (define bytes->string
    (lambda (_g180438_ #!optional (_g180439_ '#!missing-argument))
      (cond ((##eq? _g180439_ '#!missing-argument)
             (bytes->string__0 _g180438_))
            (else (bytes->string__% _g180438_ _g180439_)))))
  (define __string->bytes__%
    (lambda (_%str169778%_ _%enc169779%_)
      (let* ((_%str169788%_ _%str169778%_) (_%enc169793%_ _%enc169779%_))
        (if (eq? _%enc169793%_ 'UTF-8)
            (##string->utf8 _%str169788%_)
            (let* ((_%str169803%_ _%str169788%_)
                   (_%start169806%_ '0)
                   (_%end169809%_ (##string-length _%str169788%_))
                   (_%enc169812%_ _%enc169793%_)
                   (_%str169819%_
                    (let ((_%val169816%_ _%str169803%_)) _%val169816%_)))
              (if (fx>=0? _%start169806%_)
                  (let ((_%start169829%_ _%start169806%_))
                    (if (fx>=0? _%end169809%_)
                        (let ((_%end169834%_ _%end169809%_))
                          (__substring->bytes__%
                           _%str169819%_
                           _%start169829%_
                           _%end169834%_
                           _%enc169812%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/runtime/util
                             'contract:
                             'fx>=0?
                             'value:
                             _%end169809%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       'gerbil/runtime/util
                       'contract:
                       'fx>=0?
                       'value:
                       _%start169806%_))
                    '#!void)))))))
  (define __string->bytes__0
    (lambda (_%str169842%_)
      (let ((_%enc169844%_ 'UTF-8))
        (__string->bytes__% _%str169842%_ _%enc169844%_))))
  (define __string->bytes
    (lambda (_g180440_ #!optional (_g180441_ '#!missing-argument))
      (cond ((##eq? _g180441_ '#!missing-argument)
             (__string->bytes__0 _g180440_))
            (else (__string->bytes__% _g180440_ _g180441_)))))
  (define string->bytes__%
    (lambda (_%str169736%_ _%enc169737%_)
      (let* ((_%str169749%_
              (let ((_%val169746%_ _%str169736%_))
                (if (string? _%val169746%_)
                    _%val169746%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@905.22-905.25"
                         'contract:
                         '(string? val)
                         'value:
                         _%val169746%_))
                      '#!void))))
             (_%enc169757%_
              (let ((_%val169754%_ _%enc169737%_))
                (if (symbol? _%val169754%_)
                    _%val169754%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@906.25-906.28"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val169754%_))
                      '#!void)))))
        (__string->bytes__% _%str169749%_ _%enc169757%_))))
  (define string->bytes__0
    (lambda (_%str169770%_)
      (let ((_%enc169772%_ 'UTF-8))
        (string->bytes__% _%str169770%_ _%enc169772%_))))
  (define string->bytes
    (lambda (_g180442_ #!optional (_g180443_ '#!missing-argument))
      (cond ((##eq? _g180443_ '#!missing-argument)
             (string->bytes__0 _g180442_))
            (else (string->bytes__% _g180442_ _g180443_)))))
  (define @contract-substring->bytes-start-1
    (lambda (_%str169727%_ _%start169728%_)
      (let ((_%str169730%_ _%str169727%_)) (fx>=0? _%start169728%_))))
  (define @contract-substring->bytes-end-2
    (lambda (_%str169715%_ _%start169716%_ _%end169717%_)
      (let* ((_%str169719%_ _%str169715%_) (_%start169723%_ _%start169716%_))
        (fx>=0? _%end169717%_))))
  (define __substring->bytes__%
    (lambda (_%str169610%_ _%start169611%_ _%end169612%_ _%enc169613%_)
      (let* ((_%str169622%_ _%str169610%_)
             (_%start169627%_ _%start169611%_)
             (_%end169630%_ _%end169612%_))
        (if (eq? _%enc169613%_ 'UTF-8)
            (string->utf8 _%str169622%_ _%start169627%_ _%end169630%_)
            (let ((_%out169699%_
                   (open-output-u8vector
                    (list 'char-encoding: _%enc169613%_))))
              (write-substring
               _%str169622%_
               _%start169627%_
               _%end169630%_
               _%out169699%_)
              (get-output-u8vector _%out169699%_))))))
  (define __substring->bytes__0
    (lambda (_%str169704%_ _%start169705%_ _%end169706%_)
      (let ((_%enc169708%_ 'UTF-8))
        (__substring->bytes__%
         _%str169704%_
         _%start169705%_
         _%end169706%_
         _%enc169708%_))))
  (define __substring->bytes
    (lambda (_g180444_
             _g180445_
             _g180446_
             #!optional
             (_g180447_ '#!missing-argument))
      (cond ((##eq? _g180447_ '#!missing-argument)
             (__substring->bytes__0 _g180444_ _g180445_ _g180446_))
            (else
             (__substring->bytes__%
              _g180444_
              _g180445_
              _g180446_
              _g180447_)))))
  (define substring->bytes__%
    (lambda (_%str169500%_ _%start169501%_ _%end169502%_ _%enc169503%_)
      (let ((_%str169515%_
             (let ((_%val169512%_ _%str169500%_))
               (if (string? _%val169512%_)
                   _%val169512%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@912.25-912.28"
                        'contract:
                        '(string? val)
                        'value:
                        _%val169512%_))
                     '#!void)))))
        (if (fx>=0? _%start169501%_)
            (let ((_%start169521%_ _%start169501%_))
              (if (fx>=0? _%end169502%_)
                  (let ((_%end169526%_ _%end169502%_))
                    (__substring->bytes__%
                     _%str169515%_
                     _%start169521%_
                     _%end169526%_
                     _%enc169503%_))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@914.25-914.28"
                       'contract:
                       'fx>=0?
                       'value:
                       _%end169502%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@913.25-913.30"
                 'contract:
                 'fx>=0?
                 'value:
                 _%start169501%_))
              '#!void)))))
  (define substring->bytes__0
    (lambda (_%str169598%_ _%start169599%_ _%end169600%_)
      (let ((_%enc169602%_ 'UTF-8))
        (substring->bytes__%
         _%str169598%_
         _%start169599%_
         _%end169600%_
         _%enc169602%_))))
  (define substring->bytes
    (lambda (_g180448_
             _g180449_
             _g180450_
             #!optional
             (_g180451_ '#!missing-argument))
      (cond ((##eq? _g180451_ '#!missing-argument)
             (substring->bytes__0 _g180448_ _g180449_ _g180450_))
            (else
             (substring->bytes__% _g180448_ _g180449_ _g180450_ _g180451_)))))
  (define __string-empty?
    (lambda (_%str169478%_)
      (let ((_%str169487%_ _%str169478%_))
        (##fxzero? (##string-length _%str169487%_)))))
  (define string-empty?
    (lambda (_%str169454%_)
      (let ((_%str169466%_
             (let ((_%val169463%_ _%str169454%_))
               (if (string? _%val169463%_)
                   _%val169463%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@923.22-923.25"
                        'contract:
                        '(string? val)
                        'value:
                        _%val169463%_))
                     '#!void)))))
        (__string-empty? _%str169466%_))))
  (define @contract-string-index-criterion-1
    (lambda (_%str169440%_ _%criterion169441%_)
      (let* ((_%str169443%_ _%str169440%_)
             (_%$e169451%_ (char? _%criterion169441%_)))
        (if _%$e169451%_ _%$e169451%_ (procedure? _%criterion169441%_)))))
  (define @contract-string-index-start-2
    (lambda (_%str169428%_ _%criterion169429%_ _%start169430%_)
      (let* ((_%str169432%_ _%str169428%_)
             (_%criterion169436%_ _%criterion169429%_))
        (fx>=0? _%start169430%_))))
  (define @contract-string-index-end-3
    (lambda (_%str169403%_ _%criterion169404%_ _%start169405%_ _%end169406%_)
      (let* ((_%str169408%_ _%str169403%_)
             (_%criterion169412%_ _%criterion169404%_)
             (_%start169415%_ _%start169405%_)
             (_%$e169422%_ (not _%end169406%_)))
        (if _%$e169422%_
            _%$e169422%_
            (if (fixnum? _%end169406%_)
                (##fx<= _%end169406%_ (##string-length _%str169408%_))
                '#f)))))
  (define __string-index__%
    (lambda (_%str169191%_ _%criterion169192%_ _%start169193%_ _%end169194%_)
      (let* ((_%str169203%_ _%str169191%_)
             (_%criterion169208%_ _%criterion169192%_)
             (_%start169211%_ _%start169193%_)
             (_%end169214%_ _%end169194%_)
             (_%end169315%_
              (let ((_%$e169312%_ _%end169214%_))
                (if _%$e169312%_
                    _%$e169312%_
                    (##string-length _%str169203%_)))))
        (if (char? _%criterion169208%_)
            (let* ((_%str169317%_ _%str169203%_)
                   (_%char169320%_ _%criterion169208%_)
                   (_%start169323%_ _%start169211%_)
                   (_%end169326%_ _%end169315%_)
                   (_%str169330%_ _%str169317%_)
                   (_%char169341%_ _%char169320%_)
                   (_%start169344%_ _%start169323%_)
                   (_%end169347%_ _%end169326%_))
              (____string-index/char
               _%str169330%_
               _%char169341%_
               _%start169344%_
               _%end169347%_))
            (let* ((_%str169351%_ _%str169203%_)
                   (_%pred?169354%_ _%criterion169208%_)
                   (_%start169357%_ _%start169211%_)
                   (_%end169360%_ _%end169315%_)
                   (_%str169364%_ _%str169351%_)
                   (_%pred?169372%_ _%pred?169354%_)
                   (_%start169375%_ _%start169357%_)
                   (_%end169378%_ _%end169360%_))
              (____string-index/pred
               _%str169364%_
               _%pred?169372%_
               _%start169375%_
               _%end169378%_))))))
  (define __string-index__0
    (lambda (_%str169385%_ _%criterion169386%_)
      (let* ((_%start169388%_ '0) (_%end169390%_ '#f))
        (__string-index__%
         _%str169385%_
         _%criterion169386%_
         _%start169388%_
         _%end169390%_))))
  (define __string-index__1
    (lambda (_%str169392%_ _%criterion169393%_ _%start169394%_)
      (let ((_%end169396%_ '#f))
        (__string-index__%
         _%str169392%_
         _%criterion169393%_
         _%start169394%_
         _%end169396%_))))
  (define __string-index
    (lambda (_g180452_
             _g180453_
             #!optional
             (_g180454_ '#!missing-argument)
             (_g180455_ '#!missing-argument))
      (cond ((##eq? _g180454_ '#!missing-argument)
             (__string-index__0 _g180452_ _g180453_))
            ((##eq? _g180455_ '#!missing-argument)
             (__string-index__1 _g180452_ _g180453_ _g180454_))
            (else
             (__string-index__% _g180452_ _g180453_ _g180454_ _g180455_)))))
  (define string-index__%
    (lambda (_%str169025%_ _%criterion169026%_ _%start169027%_ _%end169028%_)
      (let ((_%str169040%_
             (let ((_%val169037%_ _%str169025%_))
               (if (string? _%val169037%_)
                   _%val169037%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@928.21-928.24"
                        'contract:
                        '(string? val)
                        'value:
                        _%val169037%_))
                     '#!void)))))
        (if (or (char? _%criterion169026%_) (procedure? _%criterion169026%_))
            (let ((_%criterion169052%_ _%criterion169026%_))
              (if (fx>=0? _%start169027%_)
                  (let ((_%start169057%_ _%start169027%_))
                    (if (or (not _%end169028%_)
                            (and (fixnum? _%end169028%_)
                                 (##fx<= _%end169028%_
                                         (##string-length _%str169040%_))))
                        (let ((_%end169071%_ _%end169028%_))
                          (__string-index__%
                           _%str169040%_
                           _%criterion169052%_
                           _%start169057%_
                           _%end169071%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             '"\"gerbil/runtime/util.ss\"@931.21-931.24"
                             'contract:
                             '(maybe (in-range-inclusive?
                                      #f
                                      (string-length str)))
                             'value:
                             _%end169028%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@930.21-930.26"
                       'contract:
                       'fx>=0?
                       'value:
                       _%start169027%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@929.21-929.30"
                 'contract:
                 '(? (or char? procedure?))
                 'value:
                 _%criterion169026%_))
              '#!void)))))
  (define string-index__0
    (lambda (_%str169172%_ _%criterion169173%_)
      (let* ((_%start169175%_ '0) (_%end169177%_ '#f))
        (string-index__%
         _%str169172%_
         _%criterion169173%_
         _%start169175%_
         _%end169177%_))))
  (define string-index__1
    (lambda (_%str169179%_ _%criterion169180%_ _%start169181%_)
      (let ((_%end169183%_ '#f))
        (string-index__%
         _%str169179%_
         _%criterion169180%_
         _%start169181%_
         _%end169183%_))))
  (define string-index
    (lambda (_g180456_
             _g180457_
             #!optional
             (_g180458_ '#!missing-argument)
             (_g180459_ '#!missing-argument))
      (cond ((##eq? _g180458_ '#!missing-argument)
             (string-index__0 _g180456_ _g180457_))
            ((##eq? _g180459_ '#!missing-argument)
             (string-index__1 _g180456_ _g180457_ _g180458_))
            (else (string-index__% _g180456_ _g180457_ _g180458_ _g180459_)))))
  (define ____string-index/char
    (lambda (_%str168987%_ _%char168988%_ _%start168989%_ _%end168990%_)
      (let* ((_%str168999%_ _%str168987%_)
             (_%char169004%_ _%char168988%_)
             (_%start169007%_ _%start168989%_)
             (_%end169010%_ _%end168990%_))
        (let _%lp169020%_ ((_%k169022%_ _%start169007%_))
          (if (##fx< _%k169022%_ _%end169010%_)
              (if (eq? _%char169004%_ (##string-ref _%str168999%_ _%k169022%_))
                  _%k169022%_
                  (let ((__tmp180460 (##fx+ _%k169022%_ '1)))
                    (declare (not safe))
                    (_%lp169020%_ __tmp180460)))
              '#f)))))
  (define __string-index/char
    (lambda (_%str168954%_ _%char168955%_ _%start168956%_ _%end168957%_)
      (let* ((_%str168966%_ _%str168954%_)
             (_%char168971%_ _%char168955%_)
             (_%start168974%_ _%start168956%_)
             (_%end168977%_ _%end168957%_))
        (____string-index/char
         _%str168966%_
         _%char168971%_
         _%start168974%_
         _%end168977%_))))
  (define ____string-index/pred
    (lambda (_%str168917%_ _%pred?168918%_ _%start168919%_ _%end168920%_)
      (let* ((_%str168929%_ _%str168917%_)
             (_%pred?168934%_ _%pred?168918%_)
             (_%start168937%_ _%start168919%_)
             (_%end168940%_ _%end168920%_))
        (let _%lp168950%_ ((_%k168952%_ _%start168937%_))
          (if (##fx< _%k168952%_ _%end168940%_)
              (if (let ((__tmp180461 (##string-ref _%str168929%_ _%k168952%_)))
                    (declare (not safe))
                    (_%pred?168934%_ __tmp180461))
                  _%k168952%_
                  (let ((__tmp180462 (##fx+ _%k168952%_ '1)))
                    (declare (not safe))
                    (_%lp168950%_ __tmp180462)))
              '#f)))))
  (define __string-index/pred
    (lambda (_%str168884%_ _%pred?168885%_ _%start168886%_ _%end168887%_)
      (let* ((_%str168896%_ _%str168884%_)
             (_%pred?168901%_ _%pred?168885%_)
             (_%start168904%_ _%start168886%_)
             (_%end168907%_ _%end168887%_))
        (____string-index/pred
         _%str168896%_
         _%pred?168901%_
         _%start168904%_
         _%end168907%_))))
  (define @contract-string-rindex-criterion-1
    (lambda (_%str168870%_ _%criterion168871%_)
      (let* ((_%str168873%_ _%str168870%_)
             (_%$e168881%_ (char? _%criterion168871%_)))
        (if _%$e168881%_ _%$e168881%_ (procedure? _%criterion168871%_)))))
  (define @contract-string-rindex-start-2
    (lambda (_%str168855%_ _%criterion168856%_ _%start168857%_)
      (let* ((_%str168859%_ _%str168855%_)
             (_%criterion168863%_ _%criterion168856%_))
        (if (fixnum? _%start168857%_)
            (##fx< _%start168857%_ (##string-length _%str168859%_))
            '#f))))
  (define @contract-string-rindex-end-3
    (lambda (_%str168839%_ _%criterion168840%_ _%start168841%_ _%end168842%_)
      (let* ((_%str168844%_ _%str168839%_)
             (_%criterion168848%_ _%criterion168840%_)
             (_%start168851%_ _%start168841%_))
        (fx>=0? _%end168842%_))))
  (define __string-rindex__%
    (lambda (_%str168633%_ _%criterion168634%_ _%start168635%_ _%end168636%_)
      (let* ((_%str168645%_ _%str168633%_)
             (_%criterion168650%_ _%criterion168634%_)
             (_%start168653%_ _%start168635%_)
             (_%end168656%_ _%end168636%_))
        (if (char? _%criterion168650%_)
            (let* ((_%str168754%_ _%str168645%_)
                   (_%char168757%_ _%criterion168650%_)
                   (_%start168760%_ _%start168653%_)
                   (_%end168763%_ _%end168656%_)
                   (_%str168767%_ _%str168754%_)
                   (_%char168777%_ _%char168757%_)
                   (_%start168780%_ _%start168760%_)
                   (_%end168783%_ _%end168763%_))
              (____string-rindex/char
               _%str168767%_
               _%char168777%_
               _%start168780%_
               _%end168783%_))
            (let* ((_%str168787%_ _%str168645%_)
                   (_%pred?168790%_ _%criterion168650%_)
                   (_%start168793%_ _%start168653%_)
                   (_%end168796%_ _%end168656%_)
                   (_%str168800%_ _%str168787%_)
                   (_%pred?168808%_ _%pred?168790%_)
                   (_%start168811%_ _%start168793%_)
                   (_%end168814%_ _%end168796%_))
              (____string-rindex/pred
               _%str168800%_
               _%pred?168808%_
               _%start168811%_
               _%end168814%_))))))
  (define __string-rindex__0
    (lambda (_%str168821%_ _%criterion168822%_)
      (let* ((_%start168824%_ (##fx- (string-length _%str168821%_) '1))
             (_%end168826%_ '0))
        (__string-rindex__%
         _%str168821%_
         _%criterion168822%_
         _%start168824%_
         _%end168826%_))))
  (define __string-rindex__1
    (lambda (_%str168828%_ _%criterion168829%_ _%start168830%_)
      (let ((_%end168832%_ '0))
        (__string-rindex__%
         _%str168828%_
         _%criterion168829%_
         _%start168830%_
         _%end168832%_))))
  (define __string-rindex
    (lambda (_g180463_
             _g180464_
             #!optional
             (_g180465_ '#!missing-argument)
             (_g180466_ '#!missing-argument))
      (cond ((##eq? _g180465_ '#!missing-argument)
             (__string-rindex__0 _g180463_ _g180464_))
            ((##eq? _g180466_ '#!missing-argument)
             (__string-rindex__1 _g180463_ _g180464_ _g180465_))
            (else
             (__string-rindex__% _g180463_ _g180464_ _g180465_ _g180466_)))))
  (define string-rindex__%
    (lambda (_%str168473%_ _%criterion168474%_ _%start168475%_ _%end168476%_)
      (let ((_%str168488%_
             (let ((_%val168485%_ _%str168473%_))
               (if (string? _%val168485%_)
                   _%val168485%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@960.22-960.25"
                        'contract:
                        '(string? val)
                        'value:
                        _%val168485%_))
                     '#!void)))))
        (if (or (char? _%criterion168474%_) (procedure? _%criterion168474%_))
            (let ((_%criterion168500%_ _%criterion168474%_))
              (if (and (fixnum? _%start168475%_)
                       (##fx< _%start168475%_ (##string-length _%str168488%_)))
                  (let ((_%start168508%_ _%start168475%_))
                    (if (fx>=0? _%end168476%_)
                        (let ((_%end168513%_ _%end168476%_))
                          (__string-rindex__%
                           _%str168488%_
                           _%criterion168500%_
                           _%start168508%_
                           _%end168513%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             '"\"gerbil/runtime/util.ss\"@964.22-964.25"
                             'contract:
                             'fx>=0?
                             'value:
                             _%end168476%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@962.22-962.27"
                       'contract:
                       '(in-range? #f (string-length str))
                       'value:
                       _%start168475%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@961.22-961.31"
                 'contract:
                 '(? (or char? procedure?))
                 'value:
                 _%criterion168474%_))
              '#!void)))))
  (define string-rindex__0
    (lambda (_%str168614%_ _%criterion168615%_)
      (let* ((_%start168617%_ (##fx- (string-length _%str168614%_) '1))
             (_%end168619%_ '0))
        (string-rindex__%
         _%str168614%_
         _%criterion168615%_
         _%start168617%_
         _%end168619%_))))
  (define string-rindex__1
    (lambda (_%str168621%_ _%criterion168622%_ _%start168623%_)
      (let ((_%end168625%_ '0))
        (string-rindex__%
         _%str168621%_
         _%criterion168622%_
         _%start168623%_
         _%end168625%_))))
  (define string-rindex
    (lambda (_g180467_
             _g180468_
             #!optional
             (_g180469_ '#!missing-argument)
             (_g180470_ '#!missing-argument))
      (cond ((##eq? _g180469_ '#!missing-argument)
             (string-rindex__0 _g180467_ _g180468_))
            ((##eq? _g180470_ '#!missing-argument)
             (string-rindex__1 _g180467_ _g180468_ _g180469_))
            (else
             (string-rindex__% _g180467_ _g180468_ _g180469_ _g180470_)))))
  (define ____string-rindex/char
    (lambda (_%str168414%_ _%char168415%_ _%start168416%_ _%end168417%_)
      (let* ((_%str168426%_ _%str168414%_)
             (_%char168431%_ _%char168415%_)
             (_%start168434%_ _%start168416%_)
             (_%end168437%_ _%end168417%_))
        (let _%lp168447%_ ((_%k168449%_ _%start168434%_))
          (let ((_%k168460%_ _%k168449%_))
            (if (##fx>= _%k168460%_ _%end168437%_)
                (if (eq? _%char168431%_
                         (##string-ref _%str168426%_ _%k168460%_))
                    _%k168460%_
                    (let ((__tmp180471 (##fx- _%k168460%_ '1)))
                      (declare (not safe))
                      (_%lp168447%_ __tmp180471)))
                '#f))))))
  (define __string-rindex/char
    (lambda (_%str168381%_ _%char168382%_ _%start168383%_ _%end168384%_)
      (let* ((_%str168393%_ _%str168381%_)
             (_%char168398%_ _%char168382%_)
             (_%start168401%_ _%start168383%_)
             (_%end168404%_ _%end168384%_))
        (____string-rindex/char
         _%str168393%_
         _%char168398%_
         _%start168401%_
         _%end168404%_))))
  (define ____string-rindex/pred
    (lambda (_%str168323%_ _%pred?168324%_ _%start168325%_ _%end168326%_)
      (let* ((_%str168335%_ _%str168323%_)
             (_%pred?168340%_ _%pred?168324%_)
             (_%start168343%_ _%start168325%_)
             (_%end168346%_ _%end168326%_))
        (let _%lp168356%_ ((_%k168358%_ _%start168343%_))
          (let ((_%k168369%_ _%k168358%_))
            (if (##fx>= _%k168369%_ _%end168346%_)
                (if (let ((__tmp180472
                           (##string-ref _%str168335%_ _%k168369%_)))
                      (declare (not safe))
                      (_%pred?168340%_ __tmp180472))
                    _%k168369%_
                    (let ((__tmp180473 (##fx- _%k168369%_ '1)))
                      (declare (not safe))
                      (_%lp168356%_ __tmp180473)))
                '#f))))))
  (define __string-rindex/pred
    (lambda (_%str168290%_ _%pred?168291%_ _%start168292%_ _%end168293%_)
      (let* ((_%str168302%_ _%str168290%_)
             (_%pred?168307%_ _%pred?168291%_)
             (_%start168310%_ _%start168292%_)
             (_%end168313%_ _%end168293%_))
        (____string-rindex/pred
         _%str168302%_
         _%pred?168307%_
         _%start168310%_
         _%end168313%_))))
  (define __string-split
    (lambda (_%str168127%_ _%char168128%_)
      (let* ((_%str168137%_ _%str168127%_)
             (_%char168142%_ _%char168128%_)
             (_%len168152%_ (##string-length _%str168137%_)))
        (let _%lp168154%_ ((_%start168156%_ '0) (_%r168157%_ '()))
          (let* ((_%start168169%_ _%start168156%_)
                 (_%$e168237%_
                  (let* ((_%str168181%_ _%str168137%_)
                         (_%criterion168184%_ _%char168142%_)
                         (_%start168187%_ _%start168169%_)
                         (_%end168190%_ '#f)
                         (_%str168197%_
                          (let ((_%val168194%_ _%str168181%_)) _%val168194%_)))
                    (if (let ((_%$e168209%_ '#t))
                          (and _%$e168209%_ _%$e168209%_))
                        (let ((_%criterion168213%_ _%criterion168184%_))
                          (if (fx>=0? _%start168187%_)
                              (let ((_%start168218%_ _%start168187%_))
                                (if (let ((_%$e168225%_ '#t))
                                      (and _%$e168225%_ _%$e168225%_))
                                    (let ((_%end168232%_ _%end168190%_))
                                      (__string-index__%
                                       _%str168197%_
                                       _%criterion168213%_
                                       _%start168218%_
                                       _%end168232%_))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         'gerbil/runtime/util
                                         'contract:
                                         '(maybe (in-range-inclusive?
                                                  #f
                                                  (string-length str)))
                                         'value:
                                         _%end168190%_))
                                      '#!void)))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/util
                                   'contract:
                                   'fx>=0?
                                   'value:
                                   _%start168187%_))
                                '#!void)))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/runtime/util
                             'contract:
                             '(? (or char? procedure?))
                             'value:
                             _%criterion168184%_))
                          '#!void)))))
            (if _%$e168237%_
                (let ((_%end168250%_ _%$e168237%_))
                  (let ((__tmp180475 (##fx+ _%end168250%_ '1))
                        (__tmp180474
                         (cons (##substring
                                _%str168137%_
                                _%start168169%_
                                _%end168250%_)
                               _%r168157%_)))
                    (declare (not safe))
                    (_%lp168154%_ __tmp180475 __tmp180474)))
                (if (##fx< _%start168169%_ _%len168152%_)
                    (let* ((_%f168277%_ cons)
                           (_%iv168280%_
                            (list (##substring
                                   _%str168137%_
                                   _%start168169%_
                                   _%len168152%_)))
                           (_%lst168283%_ _%r168157%_))
                      (declare (not safe))
                      (__foldl__case0 _%f168277%_ _%iv168280%_ _%lst168283%_))
                    (reverse! _%r168157%_))))))))
  (define string-split
    (lambda (_%str168096%_ _%char168097%_)
      (let* ((_%str168109%_
              (let ((_%val168106%_ _%str168096%_))
                (if (string? _%val168106%_)
                    _%val168106%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@990.21-990.24"
                         'contract:
                         '(string? val)
                         'value:
                         _%val168106%_))
                      '#!void))))
             (_%char168117%_
              (let ((_%val168114%_ _%char168097%_))
                (if (char? _%val168114%_)
                    _%val168114%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@990.37-990.41"
                         'contract:
                         '(char? val)
                         'value:
                         _%val168114%_))
                      '#!void)))))
        (__string-split _%str168109%_ _%char168117%_))))
  (define __string-join
    (lambda (_%strs167923%_ _%join167924%_)
      (let ((_%join167933%_ _%join167924%_))
        (letrec ((_%join-length167945%_
                  (lambda (_%strs168032%_ _%jlen168033%_)
                    (let _%lp168036%_ ((_%len168038%_ '0)
                                       (_%rest168039%_ _%strs168032%_))
                      (let* ((_%len168051%_ _%len168038%_)
                             (_%$%rest168062168070%_ _%rest168039%_)
                             (_%$%else168064168078%_ (lambda () '0))
                             (_%$%K168066168084%_
                              (lambda (_%rest168081%_ _%hd168082%_)
                                (if (string? _%hd168082%_)
                                    (if (pair? _%rest168081%_)
                                        (let ((__tmp180476
                                               (fx+ (##string-length
                                                     _%hd168082%_)
                                                    _%jlen168033%_
                                                    _%len168051%_)))
                                          (declare (not safe))
                                          (_%lp168036%_
                                           __tmp180476
                                           _%rest168081%_))
                                        (let ((_g177080_
                                               (##string-length _%hd168082%_))
                                              (_g177081_ _%len168051%_))
                                          (let ((_g177082_
                                                 (##fx+? _g177080_ _g177081_)))
                                            (if _g177082_
                                                _g177082_
                                                (fx+ _g177080_ _g177081_)))))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"expected string"
                                         'value:
                                         _%hd168082%_))
                                      '#!void)))))
                        (if (pair? _%$%rest168062168070%_)
                            (let ((_%$%hd168067168087%_
                                   (##car _%$%rest168062168070%_))
                                  (_%$%tl168068168089%_
                                   (##cdr _%$%rest168062168070%_)))
                              (let* ((_%hd168092%_ _%$%hd168067168087%_)
                                     (_%rest168094%_ _%$%tl168068168089%_))
                                (declare (not safe))
                                (_%$%K168066168084%_
                                 _%rest168094%_
                                 _%hd168092%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else168064168078%_))))))))
          (let* ((_%join167949%_
                  (if (char? _%join167933%_)
                      (##string _%join167933%_)
                      _%join167933%_))
                 (_%jlen167951%_ (##string-length _%join167949%_))
                 (_%olen167953%_
                  (let ()
                    (declare (not safe))
                    (_%join-length167945%_ _%strs167923%_ _%jlen167951%_)))
                 (_%ostr167958%_ (##make-string _%olen167953%_)))
            (let _%lp167961%_ ((_%rest167963%_ _%strs167923%_)
                               (_%k167964%_ '0))
              (let* ((_%k167976%_ _%k167964%_)
                     (_%$%rest167987167995%_ _%rest167963%_)
                     (_%$%else167989168003%_ (lambda () '""))
                     (_%$%K167991168020%_
                      (lambda (_%rest168006%_ _%hd168007%_)
                        (let ((_%hdlen168009%_ (##string-length _%hd168007%_)))
                          (if (pair? _%rest168006%_)
                              (let ((_%end168011%_
                                     (##fx+ _%k167976%_ _%hdlen168009%_)))
                                (##substring-move!
                                 _%hd168007%_
                                 '0
                                 _%hdlen168009%_
                                 _%ostr167958%_
                                 _%k167976%_)
                                (##substring-move!
                                 _%join167949%_
                                 '0
                                 _%jlen167951%_
                                 _%ostr167958%_
                                 _%end168011%_)
                                (let ((__tmp180477
                                       (##fx+ _%end168011%_ _%jlen167951%_)))
                                  (declare (not safe))
                                  (_%lp167961%_ _%rest168006%_ __tmp180477)))
                              (begin
                                (##substring-move!
                                 _%hd168007%_
                                 '0
                                 _%hdlen168009%_
                                 _%ostr167958%_
                                 _%k167976%_)
                                _%ostr167958%_))))))
                (if (pair? _%$%rest167987167995%_)
                    (let ((_%$%hd167992168023%_ (##car _%$%rest167987167995%_))
                          (_%$%tl167993168025%_
                           (##cdr _%$%rest167987167995%_)))
                      (let* ((_%hd168028%_ _%$%hd167992168023%_)
                             (_%rest168030%_ _%$%tl167993168025%_))
                        (declare (not safe))
                        (_%$%K167991168020%_ _%rest168030%_ _%hd168028%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%else167989168003%_))))))))))
  (define string-join
    (lambda (_%strs167893%_ _%join167894%_)
      (let ((_%join167911%_
             (let ((_%val167903%_ _%join167894%_))
               (if (or (char? _%val167903%_) (string? _%val167903%_))
                   _%val167903%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@1004.20-1004.24"
                        'contract:
                        '((lambda (val) (or (char? val) (string? val))) val)
                        'value:
                        _%val167903%_))
                     '#!void)))))
        (__string-join _%strs167893%_ _%join167911%_))))
  (define __byte-input-port?
    (lambda (_%obj167891%_)
      (if (input-port? _%obj167891%_) (binary-port? _%obj167891%_) '#f)))
  (define __byte-output-port?
    (lambda (_%obj167889%_)
      (if (output-port? _%obj167889%_) (binary-port? _%obj167889%_) '#f)))
  (define @contract-read-u8vector-port-1
    (lambda (_%bytes167881%_ _%port167882%_)
      (let ((_%bytes167884%_ _%bytes167881%_))
        (__byte-input-port? _%port167882%_))))
  (define @contract-read-u8vector-start-2
    (lambda (_%bytes167866%_ _%port167867%_ _%start167868%_)
      (let* ((_%bytes167870%_ _%bytes167866%_) (_%port167874%_ _%port167867%_))
        (if (fixnum? _%start167868%_)
            (if (##fx>= _%start167868%_ '0)
                (##fx< _%start167868%_ (##u8vector-length _%bytes167870%_))
                '#f)
            '#f))))
  (define @contract-read-u8vector-end-3
    (lambda (_%bytes167847%_ _%port167848%_ _%start167849%_ _%end167850%_)
      (let* ((_%bytes167852%_ _%bytes167847%_)
             (_%port167856%_ _%port167848%_)
             (_%start167859%_ _%start167849%_))
        (if (fixnum? _%end167850%_)
            (##fx<= _%start167859%_
                    _%end167850%_
                    (##u8vector-length _%bytes167852%_))
            '#f))))
  (define __read-u8vector__%
    (lambda (_%bytes167705%_ _%port167706%_ _%start167707%_ _%end167708%_)
      (let* ((_%bytes167717%_ _%bytes167705%_)
             (_%port167722%_ _%port167706%_)
             (_%start167725%_ _%start167707%_)
             (_%end167728%_ _%end167708%_))
        (##read-subu8vector
         _%bytes167717%_
         _%start167725%_
         _%end167728%_
         _%port167722%_))))
  (define __read-u8vector__0
    (lambda (_%bytes167829%_ _%port167830%_)
      (let* ((_%start167832%_ '0)
             (_%end167834%_ (u8vector-length _%bytes167829%_)))
        (__read-u8vector__%
         _%bytes167829%_
         _%port167830%_
         _%start167832%_
         _%end167834%_))))
  (define __read-u8vector__1
    (lambda (_%bytes167836%_ _%port167837%_ _%start167838%_)
      (let ((_%end167840%_ (u8vector-length _%bytes167836%_)))
        (__read-u8vector__%
         _%bytes167836%_
         _%port167837%_
         _%start167838%_
         _%end167840%_))))
  (define __read-u8vector
    (lambda (_g180478_
             _g180479_
             #!optional
             (_g180480_ '#!missing-argument)
             (_g180481_ '#!missing-argument))
      (cond ((##eq? _g180480_ '#!missing-argument)
             (__read-u8vector__0 _g180478_ _g180479_))
            ((##eq? _g180481_ '#!missing-argument)
             (__read-u8vector__1 _g180478_ _g180479_ _g180480_))
            (else
             (__read-u8vector__% _g180478_ _g180479_ _g180480_ _g180481_)))))
  (define read-u8vector__%
    (lambda (_%bytes167548%_ _%port167549%_ _%start167550%_ _%end167551%_)
      (let ((_%bytes167563%_
             (let ((_%val167560%_ _%bytes167548%_))
               (if (u8vector? _%val167560%_)
                   _%val167560%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@1047.22-1047.27"
                        'contract:
                        '(u8vector? val)
                        'value:
                        _%val167560%_))
                     '#!void)))))
        (if (__byte-input-port? _%port167549%_)
            (let ((_%port167569%_ _%port167549%_))
              (if (and (fixnum? _%start167550%_)
                       (##fx>= _%start167550%_ '0)
                       (##fx< _%start167550%_
                              (##u8vector-length _%bytes167563%_)))
                  (let ((_%start167577%_ _%start167550%_))
                    (if (and (fixnum? _%end167551%_)
                             (##fx<= _%start167577%_
                                     _%end167551%_
                                     (##u8vector-length _%bytes167563%_)))
                        (let ((_%end167585%_ _%end167551%_))
                          (__read-u8vector__%
                           _%bytes167563%_
                           _%port167569%_
                           _%start167577%_
                           _%end167585%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             '"\"gerbil/runtime/util.ss\"@1051.22-1051.25"
                             'contract:
                             '(in-range-inclusive?
                               start
                               (u8vector-length bytes))
                             'value:
                             _%end167551%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@1049.22-1049.27"
                       'contract:
                       '(in-range? 0 (u8vector-length bytes))
                       'value:
                       _%start167550%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@1048.22-1048.26"
                 'contract:
                 '__byte-input-port?
                 'value:
                 _%port167549%_))
              '#!void)))))
  (define read-u8vector__0
    (lambda (_%bytes167686%_ _%port167687%_)
      (let* ((_%start167689%_ '0)
             (_%end167691%_ (u8vector-length _%bytes167686%_)))
        (read-u8vector__%
         _%bytes167686%_
         _%port167687%_
         _%start167689%_
         _%end167691%_))))
  (define read-u8vector__1
    (lambda (_%bytes167693%_ _%port167694%_ _%start167695%_)
      (let ((_%end167697%_ (u8vector-length _%bytes167693%_)))
        (read-u8vector__%
         _%bytes167693%_
         _%port167694%_
         _%start167695%_
         _%end167697%_))))
  (define read-u8vector
    (lambda (_g180482_
             _g180483_
             #!optional
             (_g180484_ '#!missing-argument)
             (_g180485_ '#!missing-argument))
      (cond ((##eq? _g180484_ '#!missing-argument)
             (read-u8vector__0 _g180482_ _g180483_))
            ((##eq? _g180485_ '#!missing-argument)
             (read-u8vector__1 _g180482_ _g180483_ _g180484_))
            (else
             (read-u8vector__% _g180482_ _g180483_ _g180484_ _g180485_)))))
  (define @contract-write-u8vector-port-1
    (lambda (_%bytes167539%_ _%port167540%_)
      (let ((_%bytes167542%_ _%bytes167539%_))
        (__byte-output-port? _%port167540%_))))
  (define @contract-write-u8vector-end-2
    (lambda (_%bytes167520%_ _%port167521%_ _%start167522%_ _%end167523%_)
      (let* ((_%bytes167525%_ _%bytes167520%_)
             (_%port167529%_ _%port167521%_)
             (_%start167532%_ _%start167522%_))
        (if (fixnum? _%end167523%_)
            (##fx<= _%start167532%_
                    _%end167523%_
                    (##u8vector-length _%bytes167525%_))
            '#f))))
  (define __write-u8vector__%
    (lambda (_%bytes167407%_ _%port167408%_ _%start167409%_ _%end167410%_)
      (let* ((_%bytes167419%_ _%bytes167407%_)
             (_%port167424%_ _%port167408%_)
             (_%start167427%_ _%start167409%_)
             (_%end167430%_ _%end167410%_))
        (##write-subu8vector
         _%bytes167419%_
         _%start167427%_
         _%end167430%_
         _%port167424%_))))
  (define __write-u8vector__0
    (lambda (_%bytes167502%_ _%port167503%_)
      (let* ((_%start167505%_ '0)
             (_%end167507%_ (u8vector-length _%bytes167502%_)))
        (__write-u8vector__%
         _%bytes167502%_
         _%port167503%_
         _%start167505%_
         _%end167507%_))))
  (define __write-u8vector__1
    (lambda (_%bytes167509%_ _%port167510%_ _%start167511%_)
      (let ((_%end167513%_ (u8vector-length _%bytes167509%_)))
        (__write-u8vector__%
         _%bytes167509%_
         _%port167510%_
         _%start167511%_
         _%end167513%_))))
  (define __write-u8vector
    (lambda (_g180486_
             _g180487_
             #!optional
             (_g180488_ '#!missing-argument)
             (_g180489_ '#!missing-argument))
      (cond ((##eq? _g180488_ '#!missing-argument)
             (__write-u8vector__0 _g180486_ _g180487_))
            ((##eq? _g180489_ '#!missing-argument)
             (__write-u8vector__1 _g180486_ _g180487_ _g180488_))
            (else
             (__write-u8vector__% _g180486_ _g180487_ _g180488_ _g180489_)))))
  (define write-u8vector__%
    (lambda (_%bytes167284%_ _%port167285%_ _%start167286%_ _%end167287%_)
      (let ((_%bytes167299%_
             (let ((_%val167296%_ _%bytes167284%_))
               (if (u8vector? _%val167296%_)
                   _%val167296%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@1056.23-1056.28"
                        'contract:
                        '(u8vector? val)
                        'value:
                        _%val167296%_))
                     '#!void)))))
        (if (__byte-output-port? _%port167285%_)
            (let* ((_%port167305%_ _%port167285%_)
                   (_%start167309%_ _%start167286%_))
              (if (and (fixnum? _%end167287%_)
                       (##fx<= _%start167309%_
                               _%end167287%_
                               (##u8vector-length _%bytes167299%_)))
                  (let ((_%end167316%_ _%end167287%_))
                    (__write-u8vector__%
                     _%bytes167299%_
                     _%port167305%_
                     _%start167309%_
                     _%end167316%_))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@1059.23-1059.26"
                       'contract:
                       '(in-range-inclusive? start (u8vector-length bytes))
                       'value:
                       _%end167287%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@1057.23-1057.27"
                 'contract:
                 '__byte-output-port?
                 'value:
                 _%port167285%_))
              '#!void)))))
  (define write-u8vector__0
    (lambda (_%bytes167388%_ _%port167389%_)
      (let* ((_%start167391%_ '0)
             (_%end167393%_ (u8vector-length _%bytes167388%_)))
        (write-u8vector__%
         _%bytes167388%_
         _%port167389%_
         _%start167391%_
         _%end167393%_))))
  (define write-u8vector__1
    (lambda (_%bytes167395%_ _%port167396%_ _%start167397%_)
      (let ((_%end167399%_ (u8vector-length _%bytes167395%_)))
        (write-u8vector__%
         _%bytes167395%_
         _%port167396%_
         _%start167397%_
         _%end167399%_))))
  (define write-u8vector
    (lambda (_g180490_
             _g180491_
             #!optional
             (_g180492_ '#!missing-argument)
             (_g180493_ '#!missing-argument))
      (cond ((##eq? _g180492_ '#!missing-argument)
             (write-u8vector__0 _g180490_ _g180491_))
            ((##eq? _g180493_ '#!missing-argument)
             (write-u8vector__1 _g180490_ _g180491_ _g180492_))
            (else
             (write-u8vector__% _g180490_ _g180491_ _g180492_ _g180493_)))))
  (define DBG-printer (make-parameter write))
  (define DBG-helper
    (lambda (_%tag167252%_
             _%dbg-exprs167253%_
             _%dbg-thunks167254%_
             _%expr167255%_
             _%thunk167256%_)
      (letrec ((_%o167258%_ (current-output-port))
               (_%e167259%_ (current-error-port))
               (_%p167260%_ (let () (declare (not safe)) (DBG-printer)))
               (_%f167261%_
                (lambda ()
                  (force-output _%o167258%_)
                  (force-output _%e167259%_)))
               (_%d167262%_
                (lambda (_%x167269%_) (display _%x167269%_ _%e167259%_)))
               (_%w167263%_
                (lambda (_%x167271%_) (_%p167260%_ _%x167271%_ _%e167259%_)))
               (_%n167264%_ (lambda () (newline _%e167259%_)))
               (_%v167265%_
                (lambda (_%l167274%_)
                  (for-each
                   (lambda (_%x167276%_)
                     (let () (declare (not safe)) (_%d167262%_ '" "))
                     (let () (declare (not safe)) (_%w167263%_ _%x167276%_)))
                   _%l167274%_)
                  (let () (declare (not safe)) (_%n167264%_))))
               (_%x167266%_
                (lambda (_%expr167278%_ _%thunk167279%_)
                  (call-with-values
                   _%thunk167279%_
                   (lambda _%x167281%_
                     (let () (declare (not safe)) (_%f167261%_))
                     (let () (declare (not safe)) (_%d167262%_ '"  "))
                     (let () (declare (not safe)) (_%w167263%_ _%expr167278%_))
                     (let () (declare (not safe)) (_%d167262%_ '" =>"))
                     (let () (declare (not safe)) (_%v167265%_ _%x167281%_))
                     (let () (declare (not safe)) (_%f167261%_))
                     (let ((_g180333_ values) (_g180334_ _%x167281%_))
                       (if (list? _g180334_)
                           (##apply _g180333_ _g180334_)
                           (apply _g180333_ _g180334_))))))))
        (if _%tag167252%_
            (begin
              (if (eq? _%tag167252%_ '#!void)
                  '#!void
                  (begin
                    (let () (declare (not safe)) (_%f167261%_))
                    (let () (declare (not safe)) (_%d167262%_ _%tag167252%_))
                    (let () (declare (not safe)) (_%n167264%_))))
              (for-each _%x167266%_ _%dbg-exprs167253%_ _%dbg-thunks167254%_)
              (if _%thunk167256%_
                  (let ()
                    (declare (not safe))
                    (_%x167266%_ _%expr167255%_ _%thunk167256%_))
                  '#!void))
            (if _%thunk167256%_ (_%thunk167256%_) '#!void))))))
