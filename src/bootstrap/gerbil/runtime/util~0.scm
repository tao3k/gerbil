(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define raise-contract-violation-error
    (let ((_%val176417%_ error))
      (if (procedure? _%val176417%_)
          _%val176417%_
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
               _%val176417%_))
            '#!void))))
  (set! raise-contract-violation-error
        (let ((_%val176414%_ raise-contract-violation-error)) _%val176414%_))
  (define displayln
    (lambda _%args176411%_
      (let () (for-each display _%args176411%_) (newline))))
  (define display* (lambda _%args176408%_ (for-each display _%args176408%_)))
  (define __file-newer?
    (lambda (_%file1176315%_ _%file2176316%_)
      (let* ((_%file1176325%_ _%file1176315%_)
             (_%file2176330%_ _%file2176316%_))
        (letrec ((_%__modification-time176343%_
                  (lambda (_%file176387%_)
                    (let ((_%file176396%_ _%file176387%_))
                      (##time->seconds
                       (##file-info-last-modification-time
                        (##file-info _%file176396%_ '#t))))))
                 (_%modification-time176344%_
                  (lambda (_%file176366%_)
                    (let ((_%file176375%_ _%file176366%_))
                      (declare (not safe))
                      (_%__modification-time176343%_ _%file176375%_)))))
          (##fl> (let* ((_%file176346%_ _%file1176325%_)
                        (_%file176350%_ _%file176346%_))
                   (declare (not safe))
                   (_%__modification-time176343%_ _%file176350%_))
                 (let* ((_%file176356%_ _%file2176330%_)
                        (_%file176360%_ _%file176356%_))
                   (declare (not safe))
                   (_%__modification-time176343%_ _%file176360%_)))))))
  (define file-newer?
    (lambda (_%file1176284%_ _%file2176285%_)
      (let* ((_%file1176297%_
              (let ((_%val176294%_ _%file1176284%_))
                (if (string? _%val176294%_)
                    _%val176294%_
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
                         _%val176294%_))
                      '#!void))))
             (_%file2176305%_
              (let ((_%val176302%_ _%file2176285%_))
                (if (string? _%val176302%_)
                    _%val176302%_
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
                         _%val176302%_))
                      '#!void)))))
        (__file-newer? _%file1176297%_ _%file2176305%_))))
  (define __create-directory*__%
    (lambda (_%dir176070%_ _%perms176071%_)
      (let* ((_%dir176080%_ _%dir176070%_) (_%perms176085%_ _%perms176071%_))
        (letrec ((_%__create1176098%_
                  (lambda (_%path176250%_)
                    (let ((_%path176259%_ _%path176250%_))
                      (if (##file-exists? _%path176259%_)
                          (if (eq? (file-type _%path176259%_) 'directory)
                              '#!void
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"Path component is not a directory"
                                   'value:
                                   _%path176259%_))
                                '#!void))
                          (if _%perms176085%_
                              (create-directory
                               (cons 'path:
                                     (cons _%path176259%_
                                           (cons 'permissions:
                                                 (cons _%perms176085%_ '())))))
                              (create-directory _%path176259%_))))))
                 (_%create1176099%_
                  (lambda (_%path176229%_)
                    (let ((_%path176238%_ _%path176229%_))
                      (declare (not safe))
                      (_%__create1176098%_ _%path176238%_)))))
          (if (##file-exists? _%dir176080%_)
              '#!void
              (let _%lp176101%_ ((_%start176103%_ '0))
                (let* ((_%start176113%_ _%start176103%_)
                       (_%$e176181%_
                        (let* ((_%str176125%_ _%dir176080%_)
                               (_%criterion176128%_ '#\/)
                               (_%start176131%_ _%start176113%_)
                               (_%end176134%_ '#f)
                               (_%str176141%_
                                (let ((_%val176138%_ _%str176125%_))
                                  _%val176138%_)))
                          (if (let ((_%$e176153%_ '#t))
                                (and _%$e176153%_ _%$e176153%_))
                              (let ((_%criterion176157%_ _%criterion176128%_))
                                (if (fx>=0? _%start176131%_)
                                    (let ((_%start176162%_ _%start176131%_))
                                      (if (let ((_%$e176169%_ '#t))
                                            (and _%$e176169%_ _%$e176169%_))
                                          (let ((_%end176176%_ _%end176134%_))
                                            (__string-index__%
                                             _%str176141%_
                                             _%criterion176157%_
                                             _%start176162%_
                                             _%end176176%_))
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
                                               _%end176134%_))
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
                                         _%start176131%_))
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
                                   _%criterion176128%_))
                                '#!void)))))
                  (if _%$e176181%_
                      (let ((_%x176194%_ _%$e176181%_))
                        (if (##fx> _%x176194%_ '0)
                            (let* ((_%path176206%_
                                    (substring _%dir176080%_ '0 _%x176194%_))
                                   (_%path176210%_ _%path176206%_))
                              (declare (not safe))
                              (_%__create1176098%_ _%path176210%_))
                            '#!void)
                        (let ((__tmp180102 (##fx+ _%x176194%_ '1)))
                          (declare (not safe))
                          (_%lp176101%_ __tmp180102)))
                      (let* ((_%path176218%_ _%dir176080%_)
                             (_%path176222%_ _%path176218%_))
                        (declare (not safe))
                        (_%__create1176098%_ _%path176222%_))))))
          '#!void))))
  (define __create-directory*__0
    (lambda (_%dir176277%_)
      (let ((_%perms176279%_ '493))
        (__create-directory*__% _%dir176277%_ _%perms176279%_))))
  (define __create-directory*
    (lambda (_g180103_ #!optional (_g180104_ '#!missing-argument))
      (cond ((##eq? _g180104_ '#!missing-argument)
             (__create-directory*__0 _g180103_))
            (else (__create-directory*__% _g180103_ _g180104_)))))
  (define create-directory*__%
    (lambda (_%dir176028%_ _%perms176029%_)
      (let* ((_%dir176041%_
              (let ((_%val176038%_ _%dir176028%_))
                (if (string? _%val176038%_)
                    _%val176038%_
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
                         _%val176038%_))
                      '#!void))))
             (_%perms176049%_
              (let ((_%val176046%_ _%perms176029%_))
                (if (fixnum? _%val176046%_)
                    _%val176046%_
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
                         _%val176046%_))
                      '#!void)))))
        (__create-directory*__% _%dir176041%_ _%perms176049%_))))
  (define create-directory*__0
    (lambda (_%dir176062%_)
      (let ((_%perms176064%_ '493))
        (create-directory*__% _%dir176062%_ _%perms176064%_))))
  (define create-directory*
    (lambda (_g180105_ #!optional (_g180106_ '#!missing-argument))
      (cond ((##eq? _g180106_ '#!missing-argument)
             (create-directory*__0 _g180105_))
            (else (create-directory*__% _g180105_ _g180106_)))))
  (define __move-file__%
    (lambda (_%src175972%_ _%dest175973%_ _%replace?175974%_)
      (let* ((_%src175983%_ _%src175972%_)
             (_%dest175988%_ _%dest175973%_)
             (_%replace?175991%_ _%replace?175974%_))
        (letrec ((_%force-move-it176001%_
                  (lambda ()
                    (let ((_%tmp176007%_
                           (if _%replace?175991%_
                               (if (##file-exists? _%dest175988%_)
                                   (##string-append
                                    _%dest175988%_
                                    '"."
                                    (number->string (##current-time-point)))
                                   '#f)
                               '#f)))
                      (if _%tmp176007%_
                          (##rename-file _%dest175988%_ _%tmp176007%_)
                          '#!void)
                      (with-exception-catcher
                       (lambda (_%e176009%_)
                         (if _%tmp176007%_
                             (##rename-file _%tmp176007%_ _%dest175988%_ '#t)
                             '#!void)
                         (raise _%e176009%_))
                       (lambda ()
                         (let ((_%fi176012%_ (##file-info _%src175983%_ '#f)))
                           (if (eq? (##file-info-type _%fi176012%_)
                                    'symbolic-link)
                               (##create-symbolic-link
                                (path-normalize _%src175983%_)
                                _%dest175988%_)
                               (##copy-file _%src175983%_ _%dest175988%_)))
                         (##delete-file _%src175983%_)
                         (if _%tmp176007%_
                             (with-exception-catcher
                              void
                              (lambda () (##delete-file _%tmp176007%_)))
                             '#!void)))))))
          (with-exception-catcher
           (lambda (_%e176003%_)
             (if (##file-exists? _%src175983%_)
                 (let () (declare (not safe)) (_%force-move-it176001%_))
                 (raise _%e176003%_)))
           (lambda ()
             (##rename-file _%src175983%_ _%dest175988%_ _%replace?175991%_)))
          '#!void))))
  (define __move-file__0
    (lambda (_%src176018%_ _%dest176019%_)
      (let ((_%replace?176021%_ '#t))
        (__move-file__% _%src176018%_ _%dest176019%_ _%replace?176021%_))))
  (define __move-file
    (lambda (_g180107_ _g180108_ #!optional (_g180109_ '#!missing-argument))
      (cond ((##eq? _g180109_ '#!missing-argument)
             (__move-file__0 _g180107_ _g180108_))
            (else (__move-file__% _g180107_ _g180108_ _g180109_)))))
  (define move-file__%
    (lambda (_%src175921%_ _%dest175922%_ _%replace?175923%_)
      (let* ((_%src175935%_
              (let ((_%val175932%_ _%src175921%_))
                (if (string? _%val175932%_)
                    _%val175932%_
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
                         _%val175932%_))
                      '#!void))))
             (_%dest175943%_
              (let ((_%val175940%_ _%dest175922%_))
                (if (string? _%val175940%_)
                    _%val175940%_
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
                         _%val175940%_))
                      '#!void))))
             (_%replace?175949%_
              (let ((_%val175946%_ _%replace?175923%_))
                (if (boolean? _%val175946%_)
                    _%val175946%_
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
                         _%val175946%_))
                      '#!void)))))
        (__move-file__% _%src175935%_ _%dest175943%_ _%replace?175949%_))))
  (define move-file__0
    (lambda (_%src175962%_ _%dest175963%_)
      (let ((_%replace?175965%_ '#t))
        (move-file__% _%src175962%_ _%dest175963%_ _%replace?175965%_))))
  (define move-file
    (lambda (_g180110_ _g180111_ #!optional (_g180112_ '#!missing-argument))
      (cond ((##eq? _g180112_ '#!missing-argument)
             (move-file__0 _g180110_ _g180111_))
            (else (move-file__% _g180110_ _g180111_ _g180112_)))))
  (define absent-obj (##absent-object))
  (define absent-value '#(#!void))
  (define true (lambda _%ignore175917%_ '#t))
  (define true? (lambda (_%obj175914%_) (eq? _%obj175914%_ '#t)))
  (define false (lambda _%ignore175911%_ '#f))
  (define void (lambda _%ignore175908%_ '#!void))
  (define void? (lambda (_%obj175905%_) (eq? _%obj175905%_ '#!void)))
  (define dssl-object?
    (lambda (_%obj175902%_)
      (if (memq _%obj175902%_ '(#!key #!rest #!optional)) '#t '#f)))
  (define dssl-key-object? (lambda (_%obj175899%_) (eq? _%obj175899%_ '#!key)))
  (define dssl-rest-object?
    (lambda (_%obj175896%_) (eq? _%obj175896%_ '#!rest)))
  (define dssl-optional-object?
    (lambda (_%obj175893%_) (eq? _%obj175893%_ '#!optional)))
  (define immediate?
    (lambda (_%obj175890%_) (not (##mem-allocated? _%obj175890%_))))
  (define u8?
    (lambda (_%x175887%_)
      (if (fixnum? _%x175887%_) (##fx<= '0 _%x175887%_ '255) '#f)))
  (define s8?
    (lambda (_%x175884%_)
      (if (fixnum? _%x175884%_) (##fx<= '-128 _%x175884%_ '127) '#f)))
  (define u16?
    (lambda (_%x175881%_)
      (if (fixnum? _%x175881%_) (##fx<= '0 _%x175881%_ '65535) '#f)))
  (define s16?
    (lambda (_%x175877%_)
      (if (fixnum? _%x175877%_) (##fx<= '-32768 _%x175877%_ '32767) '#f)))
  (define u32?
    (lambda (_%x175874%_)
      (if (exact-integer? _%x175874%_) (<= '0 _%x175874%_ '4294967295) '#f)))
  (define s32?
    (lambda (_%x175871%_)
      (if (exact-integer? _%x175871%_)
          (<= '-2147483648 _%x175871%_ '2147483647)
          '#f)))
  (define u64?
    (lambda (_%x175868%_)
      (if (exact-integer? _%x175868%_)
          (<= '0 _%x175868%_ '18446744073709551615)
          '#f)))
  (define s64?
    (lambda (_%x175864%_)
      (if (exact-integer? _%x175864%_)
          (<= '-9223372036854775808 _%x175864%_ '9223372036854775807)
          '#f)))
  (define pair-or-null?
    (lambda (_%obj175858%_)
      (let ((_%$e175861%_ (pair? _%obj175858%_)))
        (if _%$e175861%_ _%$e175861%_ (null? _%obj175858%_)))))
  (define values-count
    (lambda (_%obj175855%_)
      (if (##values? _%obj175855%_) (##values-length _%obj175855%_) '1)))
  (define __values-ref
    (lambda (_%obj175833%_ _%k175834%_)
      (let ((_%k175843%_ _%k175834%_))
        (if (##values? _%obj175833%_)
            (##values-ref _%obj175833%_ _%k175843%_)
            _%obj175833%_))))
  (define values-ref
    (lambda (_%obj175808%_ _%k175809%_)
      (let ((_%k175821%_
             (let ((_%val175818%_ _%k175809%_))
               (if (fixnum? _%val175818%_)
                   _%val175818%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@263.23-263.24"
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val175818%_))
                     '#!void)))))
        (__values-ref _%obj175808%_ _%k175821%_))))
  (define values->list
    (lambda (_%obj175805%_)
      (if (##values? _%obj175805%_)
          (##values->list _%obj175805%_)
          (list _%obj175805%_))))
  (define __foldl1
    (lambda (_%f175739%_ _%iv175740%_ _%lst175741%_)
      (let* ((_%f175751%_ _%f175739%_) (_%iv175756%_ _%iv175740%_))
        (let _%lp175767%_ ((_%rest175769%_ _%lst175741%_)
                           (_%r175770%_ _%iv175756%_))
          (let* ((_%$%rest175771175779%_ _%rest175769%_)
                 (_%$%else175773175787%_ (lambda () _%r175770%_))
                 (_%$%K175775175793%_
                  (lambda (_%rest175790%_ _%x175791%_)
                    (let ((__tmp180113
                           (let ()
                             (declare (not safe))
                             (_%f175751%_ _%x175791%_ _%r175770%_))))
                      (declare (not safe))
                      (_%lp175767%_ _%rest175790%_ __tmp180113)))))
            (if (pair? _%$%rest175771175779%_)
                (let ((_%$%hd175776175796%_ (##car _%$%rest175771175779%_))
                      (_%$%tl175777175798%_ (##cdr _%$%rest175771175779%_)))
                  (let* ((_%x175801%_ _%$%hd175776175796%_)
                         (_%rest175803%_ _%$%tl175777175798%_))
                    (declare (not safe))
                    (_%$%K175775175793%_ _%rest175803%_ _%x175801%_)))
                (let () (declare (not safe)) (_%$%else175773175787%_))))))))
  (define foldl1
    (lambda (_%f175706%_ _%iv175707%_ _%lst175708%_)
      (if (procedure? _%f175706%_)
          (let* ((_%f175719%_ _%f175706%_) (_%iv175725%_ _%iv175707%_))
            (declare (not safe))
            (__foldl1 _%f175719%_ _%iv175725%_ _%lst175708%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@286.23-286.24"
               'contract:
               'procedure?
               'value:
               _%f175706%_))
            '#!void))))
  (define __foldl2
    (lambda (_%f175601%_ _%iv175602%_ _%lst1175603%_ _%lst2175604%_)
      (let* ((_%f175614%_ _%f175601%_) (_%iv175619%_ _%iv175602%_))
        (let _%lp175630%_ ((_%rest1175632%_ _%lst1175603%_)
                           (_%rest2175633%_ _%lst2175604%_)
                           (_%r175634%_ _%iv175619%_))
          (let* ((_%$%rest1175635175643%_ _%rest1175632%_)
                 (_%$%else175637175651%_ (lambda () _%r175634%_))
                 (_%$%K175639175690%_
                  (lambda (_%rest1175654%_ _%x1175655%_)
                    (let* ((_%$%rest2175656175664%_ _%rest2175633%_)
                           (_%$%else175658175672%_ (lambda () _%r175634%_))
                           (_%$%K175660175678%_
                            (lambda (_%rest2175675%_ _%x2175676%_)
                              (let ((__tmp180114
                                     (let ()
                                       (declare (not safe))
                                       (_%f175614%_
                                        _%x1175655%_
                                        _%x2175676%_
                                        _%r175634%_))))
                                (declare (not safe))
                                (_%lp175630%_
                                 _%rest1175654%_
                                 _%rest2175675%_
                                 __tmp180114)))))
                      (if (pair? _%$%rest2175656175664%_)
                          (let ((_%$%hd175661175681%_
                                 (##car _%$%rest2175656175664%_))
                                (_%$%tl175662175683%_
                                 (##cdr _%$%rest2175656175664%_)))
                            (let* ((_%x2175686%_ _%$%hd175661175681%_)
                                   (_%rest2175688%_ _%$%tl175662175683%_))
                              (declare (not safe))
                              (_%$%K175660175678%_
                               _%rest2175688%_
                               _%x2175686%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else175658175672%_)))))))
            (if (pair? _%$%rest1175635175643%_)
                (let ((_%$%hd175640175693%_ (##car _%$%rest1175635175643%_))
                      (_%$%tl175641175695%_ (##cdr _%$%rest1175635175643%_)))
                  (let* ((_%x1175698%_ _%$%hd175640175693%_)
                         (_%rest1175700%_ _%$%tl175641175695%_))
                    (declare (not safe))
                    (_%$%K175639175690%_ _%rest1175700%_ _%x1175698%_)))
                (let () (declare (not safe)) (_%$%else175637175651%_))))))))
  (define foldl2
    (lambda (_%f175566%_ _%iv175567%_ _%lst1175568%_ _%lst2175569%_)
      (if (procedure? _%f175566%_)
          (let* ((_%f175580%_ _%f175566%_) (_%iv175586%_ _%iv175567%_))
            (declare (not safe))
            (__foldl2 _%f175580%_ _%iv175586%_ _%lst1175568%_ _%lst2175569%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@296.27-296.28"
               'contract:
               'procedure?
               'value:
               _%f175566%_))
            '#!void))))
  (define __foldl__case0
    (lambda (_%f175533%_ _%iv175534%_ _%lst175535%_)
      (let* ((_%f175545%_ _%f175533%_) (_%iv175550%_ _%iv175534%_))
        (declare (not safe))
        (__foldl1 _%f175545%_ _%iv175550%_ _%lst175535%_))))
  (define foldl__case0
    (lambda (_%f175497%_ _%iv175498%_ _%lst175499%_)
      (if (procedure? _%f175497%_)
          (let* ((_%f175510%_ _%f175497%_) (_%iv175516%_ _%iv175498%_))
            (declare (not safe))
            (__foldl__case0 _%f175510%_ _%iv175516%_ _%lst175499%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@311.6-311.7"
               'contract:
               'procedure?
               'value:
               _%f175497%_))
            '#!void))))
  (define __foldl__case1
    (lambda (_%f175461%_ _%iv175462%_ _%lst1175463%_ _%lst2175464%_)
      (let* ((_%f175474%_ _%f175461%_) (_%iv175479%_ _%iv175462%_))
        (declare (not safe))
        (__foldl2 _%f175474%_ _%iv175479%_ _%lst1175463%_ _%lst2175464%_))))
  (define foldl__case1
    (lambda (_%f175424%_ _%iv175425%_ _%lst1175426%_ _%lst2175427%_)
      (if (procedure? _%f175424%_)
          (let* ((_%f175438%_ _%f175424%_) (_%iv175444%_ _%iv175425%_))
            (declare (not safe))
            (__foldl__case1
             _%f175438%_
             _%iv175444%_
             _%lst1175426%_
             _%lst2175427%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@316.6-316.7"
               'contract:
               'procedure?
               'value:
               _%f175424%_))
            '#!void))))
  (define foldl__0
    (lambda (_%$%arg160846175292%_ _%$%arg160847175293%_ _%$%arg160848175294%_)
      (let* ((_%f175311%_ _%$%arg160846175292%_)
             (_%iv175314%_ _%$%arg160847175293%_)
             (_%lst175317%_ _%$%arg160848175294%_))
        (if (procedure? _%f175311%_)
            (let ()
              (declare (not safe))
              (__foldl__case0 _%f175311%_ _%iv175314%_ _%lst175317%_))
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
                 _%f175311%_))
              '#!void)))))
  (define foldl__1
    (lambda (_%$%arg160849175323%_
             _%$%arg160850175324%_
             _%$%arg160851175325%_
             _%$%arg160852175326%_)
      (let* ((_%f175342%_ _%$%arg160849175323%_)
             (_%iv175345%_ _%$%arg160850175324%_)
             (_%lst1175348%_ _%$%arg160851175325%_)
             (_%lst2175351%_ _%$%arg160852175326%_))
        (if (procedure? _%f175342%_)
            (let ()
              (declare (not safe))
              (__foldl__case1
               _%f175342%_
               _%iv175345%_
               _%lst1175348%_
               _%lst2175351%_))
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
                 _%f175342%_))
              '#!void)))))
  (define foldl__2
    (lambda (_%f175357%_
             _%iv175358%_
             _%lst1175359%_
             _%lst2175360%_
             _%lst3175361%_
             .
             _%rest175362%_)
      (if (procedure? _%f175357%_)
          (let* ((_%f175372%_ _%f175357%_) (_%iv175378%_ _%iv175358%_))
            (##apply __foldl*
                     _%f175372%_
                     _%iv175378%_
                     _%lst1175359%_
                     _%lst2175360%_
                     _%lst3175361%_
                     _%rest175362%_))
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
               _%f175357%_))
            '#!void))))
  (define foldl
    (lambda (_g180115_
             _g180116_
             _g180117_
             #!optional
             (_g180118_ '#!missing-argument)
             (_g180119_ '#!missing-argument)
             #!rest
             _g180120_)
      (cond ((##eq? _g180118_ '#!missing-argument)
             (foldl__0 _g180115_ _g180116_ _g180117_))
            ((##eq? _g180119_ '#!missing-argument)
             (foldl__1 _g180115_ _g180116_ _g180117_ _g180118_))
            (else
             ((lambda (_%f175357%_
                       _%iv175358%_
                       _%lst1175359%_
                       _%lst2175360%_
                       _%lst3175361%_
                       _%rest175362%_)
                (##apply foldl__2
                         _%f175357%_
                         _%iv175358%_
                         _%lst1175359%_
                         _%lst2175360%_
                         _%lst3175361%_
                         _%rest175362%_))
              _g180115_
              _g180116_
              _g180117_
              _g180118_
              _g180119_
              _g180120_)))))
  (define __foldl*
    (lambda (_%f175220%_ _%iv175221%_ . _%rest175222%_)
      (let ((_%f175231%_ _%f175220%_))
        (let _%recur175243%_ ((_%iv175245%_ _%iv175221%_)
                              (_%rest175246%_ _%rest175222%_))
          (if (let* ((_%f175254%_ pair?) (_%lst175257%_ _%rest175246%_))
                (declare (not safe))
                (__andmap1 _%f175254%_ _%lst175257%_))
              (let ((__tmp180122
                     (let ((_g180096_ _%f175231%_)
                           (_g180097_
                            (let* ((_%f175273%_
                                    (lambda (_%xs175270%_ _%r175271%_)
                                      (cons (car _%xs175270%_) _%r175271%_)))
                                   (_%iv175276%_ (list _%iv175245%_))
                                   (_%lst175279%_ _%rest175246%_))
                              (declare (not safe))
                              (__foldr1
                               _%f175273%_
                               _%iv175276%_
                               _%lst175279%_))))
                       (if (list? _g180097_)
                           (##apply _g180096_ _g180097_)
                           (apply _g180096_ _g180097_))))
                    (__tmp180121 (map cdr _%rest175246%_)))
                (declare (not safe))
                (_%recur175243%_ __tmp180122 __tmp180121))
              _%iv175245%_)))))
  (define foldl*
    (lambda (_%f175194%_ _%iv175195%_ . _%rest175196%_)
      (let ((_%f175208%_
             (let ((_%val175205%_ _%f175194%_))
               (if (procedure? _%val175205%_)
                   _%val175205%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@331.15-331.16"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val175205%_))
                     '#!void)))))
        (##apply __foldl* _%f175208%_ _%iv175195%_ _%rest175196%_))))
  (define __foldr1
    (lambda (_%f175129%_ _%iv175130%_ _%lst175131%_)
      (let* ((_%f175141%_ _%f175129%_) (_%iv175146%_ _%iv175130%_))
        (let _%recur175157%_ ((_%rest175159%_ _%lst175131%_))
          (let* ((_%$%rest175160175168%_ _%rest175159%_)
                 (_%$%else175162175176%_ (lambda () _%iv175146%_))
                 (_%$%K175164175182%_
                  (lambda (_%rest175179%_ _%x175180%_)
                    (let ((__tmp180123
                           (let ()
                             (declare (not safe))
                             (_%recur175157%_ _%rest175179%_))))
                      (declare (not safe))
                      (_%f175141%_ _%x175180%_ __tmp180123)))))
            (if (pair? _%$%rest175160175168%_)
                (let ((_%$%hd175165175185%_ (##car _%$%rest175160175168%_))
                      (_%$%tl175166175187%_ (##cdr _%$%rest175160175168%_)))
                  (let* ((_%x175190%_ _%$%hd175165175185%_)
                         (_%rest175192%_ _%$%tl175166175187%_))
                    (declare (not safe))
                    (_%$%K175164175182%_ _%rest175192%_ _%x175190%_)))
                (let () (declare (not safe)) (_%$%else175162175176%_))))))))
  (define foldr1
    (lambda (_%f175096%_ _%iv175097%_ _%lst175098%_)
      (if (procedure? _%f175096%_)
          (let* ((_%f175109%_ _%f175096%_) (_%iv175115%_ _%iv175097%_))
            (declare (not safe))
            (__foldr1 _%f175109%_ _%iv175115%_ _%lst175098%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@341.23-341.24"
               'contract:
               'procedure?
               'value:
               _%f175096%_))
            '#!void))))
  (define __foldr2
    (lambda (_%f174992%_ _%iv174993%_ _%lst1174994%_ _%lst2174995%_)
      (let* ((_%f175005%_ _%f174992%_) (_%iv175010%_ _%iv174993%_))
        (let _%recur175021%_ ((_%rest1175023%_ _%lst1174994%_)
                              (_%rest2175024%_ _%lst2174995%_))
          (let* ((_%$%rest1175025175033%_ _%rest1175023%_)
                 (_%$%else175027175041%_ (lambda () _%iv175010%_))
                 (_%$%K175029175080%_
                  (lambda (_%rest1175044%_ _%x1175045%_)
                    (let* ((_%$%rest2175046175054%_ _%rest2175024%_)
                           (_%$%else175048175062%_ (lambda () _%iv175010%_))
                           (_%$%K175050175068%_
                            (lambda (_%rest2175065%_ _%x2175066%_)
                              (let ((__tmp180124
                                     (let ()
                                       (declare (not safe))
                                       (_%recur175021%_
                                        _%rest1175044%_
                                        _%rest2175065%_))))
                                (declare (not safe))
                                (_%f175005%_
                                 _%x1175045%_
                                 _%x2175066%_
                                 __tmp180124)))))
                      (if (pair? _%$%rest2175046175054%_)
                          (let ((_%$%hd175051175071%_
                                 (##car _%$%rest2175046175054%_))
                                (_%$%tl175052175073%_
                                 (##cdr _%$%rest2175046175054%_)))
                            (let* ((_%x2175076%_ _%$%hd175051175071%_)
                                   (_%rest2175078%_ _%$%tl175052175073%_))
                              (declare (not safe))
                              (_%$%K175050175068%_
                               _%rest2175078%_
                               _%x2175076%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else175048175062%_)))))))
            (if (pair? _%$%rest1175025175033%_)
                (let ((_%$%hd175030175083%_ (##car _%$%rest1175025175033%_))
                      (_%$%tl175031175085%_ (##cdr _%$%rest1175025175033%_)))
                  (let* ((_%x1175088%_ _%$%hd175030175083%_)
                         (_%rest1175090%_ _%$%tl175031175085%_))
                    (declare (not safe))
                    (_%$%K175029175080%_ _%rest1175090%_ _%x1175088%_)))
                (let () (declare (not safe)) (_%$%else175027175041%_))))))))
  (define foldr2
    (lambda (_%f174957%_ _%iv174958%_ _%lst1174959%_ _%lst2174960%_)
      (if (procedure? _%f174957%_)
          (let* ((_%f174971%_ _%f174957%_) (_%iv174977%_ _%iv174958%_))
            (declare (not safe))
            (__foldr2 _%f174971%_ _%iv174977%_ _%lst1174959%_ _%lst2174960%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@351.27-351.28"
               'contract:
               'procedure?
               'value:
               _%f174957%_))
            '#!void))))
  (define __foldr__case0
    (lambda (_%f174924%_ _%iv174925%_ _%lst174926%_)
      (let* ((_%f174936%_ _%f174924%_) (_%iv174941%_ _%iv174925%_))
        (declare (not safe))
        (__foldr1 _%f174936%_ _%iv174941%_ _%lst174926%_))))
  (define foldr__case0
    (lambda (_%f174888%_ _%iv174889%_ _%lst174890%_)
      (if (procedure? _%f174888%_)
          (let* ((_%f174901%_ _%f174888%_) (_%iv174907%_ _%iv174889%_))
            (declare (not safe))
            (__foldr__case0 _%f174901%_ _%iv174907%_ _%lst174890%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@366.6-366.7"
               'contract:
               'procedure?
               'value:
               _%f174888%_))
            '#!void))))
  (define __foldr__case1
    (lambda (_%f174852%_ _%iv174853%_ _%lst1174854%_ _%lst2174855%_)
      (let* ((_%f174865%_ _%f174852%_) (_%iv174870%_ _%iv174853%_))
        (declare (not safe))
        (__foldr2 _%f174865%_ _%iv174870%_ _%lst1174854%_ _%lst2174855%_))))
  (define foldr__case1
    (lambda (_%f174815%_ _%iv174816%_ _%lst1174817%_ _%lst2174818%_)
      (if (procedure? _%f174815%_)
          (let* ((_%f174829%_ _%f174815%_) (_%iv174835%_ _%iv174816%_))
            (declare (not safe))
            (__foldr__case1
             _%f174829%_
             _%iv174835%_
             _%lst1174817%_
             _%lst2174818%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@371.6-371.7"
               'contract:
               'procedure?
               'value:
               _%f174815%_))
            '#!void))))
  (define foldr__0
    (lambda (_%$%arg161300174683%_ _%$%arg161301174684%_ _%$%arg161302174685%_)
      (let* ((_%f174702%_ _%$%arg161300174683%_)
             (_%iv174705%_ _%$%arg161301174684%_)
             (_%lst174708%_ _%$%arg161302174685%_))
        (if (procedure? _%f174702%_)
            (let ()
              (declare (not safe))
              (__foldr__case0 _%f174702%_ _%iv174705%_ _%lst174708%_))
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
                 _%f174702%_))
              '#!void)))))
  (define foldr__1
    (lambda (_%$%arg161303174714%_
             _%$%arg161304174715%_
             _%$%arg161305174716%_
             _%$%arg161306174717%_)
      (let* ((_%f174733%_ _%$%arg161303174714%_)
             (_%iv174736%_ _%$%arg161304174715%_)
             (_%lst1174739%_ _%$%arg161305174716%_)
             (_%lst2174742%_ _%$%arg161306174717%_))
        (if (procedure? _%f174733%_)
            (let ()
              (declare (not safe))
              (__foldr__case1
               _%f174733%_
               _%iv174736%_
               _%lst1174739%_
               _%lst2174742%_))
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
                 _%f174733%_))
              '#!void)))))
  (define foldr__2
    (lambda (_%f174748%_
             _%iv174749%_
             _%lst1174750%_
             _%lst2174751%_
             _%lst3174752%_
             .
             _%rest174753%_)
      (if (procedure? _%f174748%_)
          (let* ((_%f174763%_ _%f174748%_) (_%iv174769%_ _%iv174749%_))
            (##apply __foldr*
                     _%f174763%_
                     _%iv174769%_
                     _%lst1174750%_
                     _%lst2174751%_
                     _%lst3174752%_
                     _%rest174753%_))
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
               _%f174748%_))
            '#!void))))
  (define foldr
    (lambda (_g180125_
             _g180126_
             _g180127_
             #!optional
             (_g180128_ '#!missing-argument)
             (_g180129_ '#!missing-argument)
             #!rest
             _g180130_)
      (cond ((##eq? _g180128_ '#!missing-argument)
             (foldr__0 _g180125_ _g180126_ _g180127_))
            ((##eq? _g180129_ '#!missing-argument)
             (foldr__1 _g180125_ _g180126_ _g180127_ _g180128_))
            (else
             ((lambda (_%f174748%_
                       _%iv174749%_
                       _%lst1174750%_
                       _%lst2174751%_
                       _%lst3174752%_
                       _%rest174753%_)
                (##apply foldr__2
                         _%f174748%_
                         _%iv174749%_
                         _%lst1174750%_
                         _%lst2174751%_
                         _%lst3174752%_
                         _%rest174753%_))
              _g180125_
              _g180126_
              _g180127_
              _g180128_
              _g180129_
              _g180130_)))))
  (define __foldr*
    (lambda (_%f174612%_ _%iv174613%_ . _%rest174614%_)
      (let ((_%f174623%_ _%f174612%_))
        (let _%recur174635%_ ((_%rest174637%_ _%rest174614%_))
          (if (let* ((_%f174645%_ pair?) (_%lst174648%_ _%rest174637%_))
                (declare (not safe))
                (__andmap1 _%f174645%_ _%lst174648%_))
              (let ((_g180098_ _%f174623%_)
                    (_g180099_
                     (let* ((_%f174664%_
                             (lambda (_%xs174661%_ _%r174662%_)
                               (cons (car _%xs174661%_) _%r174662%_)))
                            (_%iv174667%_
                             (list (let ((__tmp180131
                                          (map cdr _%rest174637%_)))
                                     (declare (not safe))
                                     (_%recur174635%_ __tmp180131))))
                            (_%lst174670%_ _%rest174637%_))
                       (declare (not safe))
                       (__foldr1 _%f174664%_ _%iv174667%_ _%lst174670%_))))
                (if (list? _g180099_)
                    (##apply _g180098_ _g180099_)
                    (apply _g180098_ _g180099_)))
              _%iv174613%_)))))
  (define foldr*
    (lambda (_%f174586%_ _%iv174587%_ . _%rest174588%_)
      (let ((_%f174600%_
             (let ((_%val174597%_ _%f174586%_))
               (if (procedure? _%val174597%_)
                   _%val174597%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@386.15-386.16"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val174597%_))
                     '#!void)))))
        (##apply __foldr* _%f174600%_ _%iv174587%_ _%rest174588%_))))
  (define remove-nulls!
    (lambda (_%lists174473%_)
      (letrec ((_%process-tails!174475%_
                (lambda (_%previous-cell174530%_ _%rest174531%_)
                  (let* ((_%$%rest174532174545%_ _%rest174531%_)
                         (_%$%E174536174549%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%rest174532174545%_
                                   '([[] . r])
                                   '([_ . r])
                                   '(_))
                            '#!void)))
                    (let ((_%$%K174541174576%_
                           (lambda (_%r174574%_)
                             (##set-cdr!
                              _%previous-cell174530%_
                              (remove-nulls! _%r174574%_))))
                          (_%$%K174538174563%_
                           (lambda (_%r174561%_)
                             (let ()
                               (declare (not safe))
                               (_%process-tails!174475%_
                                _%rest174531%_
                                _%r174561%_))))
                          (_%$%K174537174554%_ (lambda () '#!void)))
                      (if (pair? _%$%rest174532174545%_)
                          (let ((_%$%tl174543174581%_
                                 (##cdr _%$%rest174532174545%_))
                                (_%$%hd174542174579%_
                                 (##car _%$%rest174532174545%_)))
                            (if (null? _%$%hd174542174579%_)
                                (let ((_%r174584%_ _%$%tl174543174581%_))
                                  (declare (not safe))
                                  (_%$%K174541174576%_ _%r174584%_))
                                (let ((_%r174569%_ _%$%tl174543174581%_))
                                  (declare (not safe))
                                  (_%$%K174538174563%_ _%r174569%_))))
                          '#!void))))))
        (let* ((_%$%lists174476174489%_ _%lists174473%_)
               (_%$%E174480174493%_
                (lambda ()
                  (error '"No clause matching"
                         _%$%lists174476174489%_
                         '([[] . r])
                         '([_ . r])
                         '(_))
                  '#!void)))
          (let ((_%$%K174485174520%_
                 (lambda (_%r174518%_) (remove-nulls! _%r174518%_)))
                (_%$%K174482174507%_
                 (lambda (_%r174505%_)
                   (let ()
                     (declare (not safe))
                     (_%process-tails!174475%_ _%lists174473%_ _%r174505%_))
                   _%lists174473%_))
                (_%$%K174481174498%_ (lambda () _%lists174473%_)))
            (if (pair? _%$%lists174476174489%_)
                (let ((_%$%tl174487174525%_ (##cdr _%$%lists174476174489%_))
                      (_%$%hd174486174523%_ (##car _%$%lists174476174489%_)))
                  (if (null? _%$%hd174486174523%_)
                      (let ((_%r174528%_ _%$%tl174487174525%_))
                        (remove-nulls! _%r174528%_))
                      (let ((_%r174513%_ _%$%tl174487174525%_))
                        (declare (not safe))
                        (_%$%K174482174507%_ _%r174513%_))))
                (let () (declare (not safe)) (_%$%K174481174498%_))))))))
  (define append1!
    (lambda (_%l174467%_ _%x174468%_)
      (let ((_%l2174471%_ (cons _%x174468%_ '())))
        (if (pair? _%l174467%_)
            (begin
              (##set-cdr! (##last-pair _%l174467%_) _%l2174471%_)
              _%l174467%_)
            _%l2174471%_))))
  (define __append-reverse-until
    (lambda (_%pred174400%_ _%rhead174401%_ _%tail174402%_)
      (let ((_%pred174411%_ _%pred174400%_))
        (let _%loop174423%_ ((_%rhead174425%_ _%rhead174401%_)
                             (_%tail174426%_ _%tail174402%_))
          (let* ((_%$%rhead174428174437%_ _%rhead174425%_)
                 (_%$%E174431174441%_
                  (lambda ()
                    (error '"No clause matching"
                           _%$%rhead174428174437%_
                           '([])
                           '([a :: r]))
                    '#!void)))
            (let ((_%$%K174435174464%_ (lambda () (values '() _%tail174426%_)))
                  (_%$%K174432174448%_
                   (lambda (_%r174445%_ _%a174446%_)
                     (if (let ()
                           (declare (not safe))
                           (_%pred174411%_ _%a174446%_))
                         (values _%rhead174425%_ _%tail174426%_)
                         (let ((__tmp180132 (cons _%a174446%_ _%tail174426%_)))
                           (declare (not safe))
                           (_%loop174423%_ _%r174445%_ __tmp180132))))))
              (let ((_%$%try-match174430174460%_
                     (lambda ()
                       (if (pair? _%$%rhead174428174437%_)
                           (let ((_%$%tl174434174453%_
                                  (##cdr _%$%rhead174428174437%_))
                                 (_%$%hd174433174451%_
                                  (##car _%$%rhead174428174437%_)))
                             (let ((_%a174456%_ _%$%hd174433174451%_)
                                   (_%r174458%_ _%$%tl174434174453%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K174432174448%_
                                  _%r174458%_
                                  _%a174456%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%E174431174441%_))))))
                (if (null? _%$%rhead174428174437%_)
                    (let () (declare (not safe)) (_%$%K174435174464%_))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match174430174460%_))))))))))
  (define append-reverse-until
    (lambda (_%pred174374%_ _%rhead174375%_ _%tail174376%_)
      (let ((_%pred174388%_
             (let ((_%val174385%_ _%pred174374%_))
               (if (procedure? _%val174385%_)
                   _%val174385%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@425.29-425.33"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val174385%_))
                     '#!void)))))
        (__append-reverse-until
         _%pred174388%_
         _%rhead174375%_
         _%tail174376%_))))
  (define __box-of?__case0
    (lambda (_%pred174332%_)
      (let ((_%pred174341%_ _%pred174332%_))
        (lambda (_%value174353%_)
          (let* ((_%pred174355%_ _%pred174341%_)
                 (_%value174358%_ _%value174353%_)
                 (_%pred174365%_
                  (let ((_%val174362%_ _%pred174355%_)) _%val174362%_)))
            (__box-of?__case1 _%pred174365%_ _%value174358%_))))))
  (define box-of?__case0
    (lambda (_%pred174308%_)
      (let ((_%pred174320%_
             (let ((_%val174317%_ _%pred174308%_))
               (if (procedure? _%val174317%_)
                   _%val174317%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@437.6-437.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val174317%_))
                     '#!void)))))
        (__box-of?__case0 _%pred174320%_))))
  (define __box-of?__case1
    (lambda (_%pred174286%_ _%value174287%_)
      (let ((_%pred174296%_ _%pred174286%_))
        (if (box? _%value174287%_)
            (if (let ((__tmp180133 (unbox _%value174287%_)))
                  (declare (not safe))
                  (_%pred174296%_ __tmp180133))
                '#t
                '#f)
            '#f))))
  (define box-of?__case1
    (lambda (_%pred174261%_ _%value174262%_)
      (let ((_%pred174274%_
             (let ((_%val174271%_ _%pred174261%_))
               (if (procedure? _%val174271%_)
                   _%val174271%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@439.6-439.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val174271%_))
                     '#!void)))))
        (__box-of?__case1 _%pred174274%_ _%value174262%_))))
  (define box-of?__0
    (lambda (_%$%arg161754174224%_)
      (let* ((_%pred174226%_ _%$%arg161754174224%_)
             (_%pred174233%_
              (let ((_%val174230%_ _%pred174226%_))
                (if (procedure? _%val174230%_)
                    _%val174230%_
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
                         _%val174230%_))
                      '#!void)))))
        (__box-of?__case0 _%pred174233%_))))
  (define box-of?__1
    (lambda (_%$%arg161755174240%_ _%$%arg161756174241%_)
      (let* ((_%pred174243%_ _%$%arg161755174240%_)
             (_%value174246%_ _%$%arg161756174241%_)
             (_%pred174253%_
              (let ((_%val174250%_ _%pred174243%_))
                (if (procedure? _%val174250%_)
                    _%val174250%_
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
                         _%val174250%_))
                      '#!void)))))
        (__box-of?__case1 _%pred174253%_ _%value174246%_))))
  (define box-of?
    (lambda (_g180134_ #!optional (_g180135_ '#!missing-argument))
      (cond ((##eq? _g180135_ '#!missing-argument) (box-of?__0 _g180134_))
            (else (box-of?__1 _g180134_ _g180135_)))))
  (define __pair-of?__case0
    (lambda (_%head?174168%_ _%tail?174169%_)
      (let* ((_%head?174178%_ _%head?174168%_)
             (_%tail?174183%_ _%tail?174169%_))
        (lambda (_%val174193%_)
          (let* ((_%head?174195%_ _%head?174178%_)
                 (_%tail?174198%_ _%tail?174183%_)
                 (_%val174201%_ _%val174193%_)
                 (_%head?174208%_
                  (let ((_%val174205%_ _%head?174195%_)) _%val174205%_))
                 (_%tail?174220%_
                  (let ((_%val174217%_ _%tail?174198%_)) _%val174217%_)))
            (__pair-of?__case1
             _%head?174208%_
             _%tail?174220%_
             _%val174201%_))))))
  (define pair-of?__case0
    (lambda (_%head?174137%_ _%tail?174138%_)
      (let* ((_%head?174150%_
              (let ((_%val174147%_ _%head?174137%_))
                (if (procedure? _%val174147%_)
                    _%val174147%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@444.6-444.11"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174147%_))
                      '#!void))))
             (_%tail?174158%_
              (let ((_%val174155%_ _%tail?174138%_))
                (if (procedure? _%val174155%_)
                    _%val174155%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@444.27-444.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174155%_))
                      '#!void)))))
        (__pair-of?__case0 _%head?174150%_ _%tail?174158%_))))
  (define __pair-of?__case1
    (lambda (_%head?174111%_ _%tail?174112%_ _%val174113%_)
      (let* ((_%head?174122%_ _%head?174111%_)
             (_%tail?174127%_ _%tail?174112%_))
        (if (pair? _%val174113%_)
            (if (let ((__tmp180136 (##car _%val174113%_)))
                  (declare (not safe))
                  (_%head?174122%_ __tmp180136))
                (if (let ((__tmp180137 (##cdr _%val174113%_)))
                      (declare (not safe))
                      (_%tail?174127%_ __tmp180137))
                    '#t
                    '#f)
                '#f)
            '#f))))
  (define pair-of?__case1
    (lambda (_%head?174079%_ _%tail?174080%_ _%val174081%_)
      (let* ((_%head?174093%_
              (let ((_%val174090%_ _%head?174079%_))
                (if (procedure? _%val174090%_)
                    _%val174090%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@446.6-446.11"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174090%_))
                      '#!void))))
             (_%tail?174101%_
              (let ((_%val174098%_ _%tail?174080%_))
                (if (procedure? _%val174098%_)
                    _%val174098%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@446.27-446.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val174098%_))
                      '#!void)))))
        (__pair-of?__case1 _%head?174093%_ _%tail?174101%_ _%val174081%_))))
  (define pair-of?__0
    (lambda (_%$%arg161942174020%_ _%$%arg161943174021%_)
      (let* ((_%head?174023%_ _%$%arg161942174020%_)
             (_%tail?174026%_ _%$%arg161943174021%_)
             (_%head?174033%_
              (let ((_%val174030%_ _%head?174023%_))
                (if (procedure? _%val174030%_)
                    _%val174030%_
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
                         _%val174030%_))
                      '#!void))))
             (_%tail?174043%_
              (let ((_%val174040%_ _%tail?174026%_))
                (if (procedure? _%val174040%_)
                    _%val174040%_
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
                         _%val174040%_))
                      '#!void)))))
        (__pair-of?__case0 _%head?174033%_ _%tail?174043%_))))
  (define pair-of?__1
    (lambda (_%$%arg161944174047%_ _%$%arg161945174048%_ _%$%arg161946174049%_)
      (let* ((_%head?174051%_ _%$%arg161944174047%_)
             (_%tail?174054%_ _%$%arg161945174048%_)
             (_%val174057%_ _%$%arg161946174049%_)
             (_%head?174064%_
              (let ((_%val174061%_ _%head?174051%_))
                (if (procedure? _%val174061%_)
                    _%val174061%_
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
                         _%val174061%_))
                      '#!void))))
             (_%tail?174075%_
              (let ((_%val174072%_ _%tail?174054%_))
                (if (procedure? _%val174072%_)
                    _%val174072%_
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
                         _%val174072%_))
                      '#!void)))))
        (__pair-of?__case1 _%head?174064%_ _%tail?174075%_ _%val174057%_))))
  (define pair-of?
    (lambda (_g180138_ _g180139_ #!optional (_g180140_ '#!missing-argument))
      (cond ((##eq? _g180140_ '#!missing-argument)
             (pair-of?__0 _g180138_ _g180139_))
            (else (pair-of?__1 _g180138_ _g180139_ _g180140_)))))
  (define __list-of?__case0
    (lambda (_%pred173978%_)
      (let ((_%pred173987%_ _%pred173978%_))
        (lambda (_%xs173999%_)
          (let* ((_%pred174001%_ _%pred173987%_)
                 (_%xs174004%_ _%xs173999%_)
                 (_%pred174011%_
                  (let ((_%val174008%_ _%pred174001%_)) _%val174008%_)))
            (__list-of?__case1 _%pred174011%_ _%xs174004%_))))))
  (define list-of?__case0
    (lambda (_%pred173954%_)
      (let ((_%pred173966%_
             (let ((_%val173963%_ _%pred173954%_))
               (if (procedure? _%val173963%_)
                   _%val173963%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@453.6-453.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val173963%_))
                     '#!void)))))
        (__list-of?__case0 _%pred173966%_))))
  (define __list-of?__case1
    (lambda (_%pred173920%_ _%xs173921%_)
      (let ((_%pred173930%_ _%pred173920%_))
        (let _%loop173942%_ ((_%rest173944%_ _%xs173921%_)
                             (_%slow173945%_ _%xs173921%_)
                             (_%advance?173946%_ '#f))
          (if (pair? _%rest173944%_)
              (if (let ((__tmp180141 (##car _%rest173944%_)))
                    (declare (not safe))
                    (_%pred173930%_ __tmp180141))
                  (let ((_%next173950%_ (##cdr _%rest173944%_))
                        (_%slow173951%_
                         (if _%advance?173946%_
                             (cdr _%slow173945%_)
                             _%slow173945%_)))
                    (if (eq? _%next173950%_ _%slow173951%_)
                        '#f
                        (let ((__tmp180142 (not _%advance?173946%_)))
                          (declare (not safe))
                          (_%loop173942%_
                           _%next173950%_
                           _%slow173951%_
                           __tmp180142))))
                  '#f)
              (null? _%rest173944%_))))))
  (define list-of?__case1
    (lambda (_%pred173895%_ _%xs173896%_)
      (let ((_%pred173908%_
             (let ((_%val173905%_ _%pred173895%_))
               (if (procedure? _%val173905%_)
                   _%val173905%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@455.6-455.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val173905%_))
                     '#!void)))))
        (__list-of?__case1 _%pred173908%_ _%xs173896%_))))
  (define list-of?__0
    (lambda (_%$%arg162170173858%_)
      (let* ((_%pred173860%_ _%$%arg162170173858%_)
             (_%pred173867%_
              (let ((_%val173864%_ _%pred173860%_))
                (if (procedure? _%val173864%_)
                    _%val173864%_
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
                         _%val173864%_))
                      '#!void)))))
        (__list-of?__case0 _%pred173867%_))))
  (define list-of?__1
    (lambda (_%$%arg162171173874%_ _%$%arg162172173875%_)
      (let* ((_%pred173877%_ _%$%arg162171173874%_)
             (_%xs173880%_ _%$%arg162172173875%_)
             (_%pred173887%_
              (let ((_%val173884%_ _%pred173877%_))
                (if (procedure? _%val173884%_)
                    _%val173884%_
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
                         _%val173884%_))
                      '#!void)))))
        (__list-of?__case1 _%pred173887%_ _%xs173880%_))))
  (define list-of?
    (lambda (_g180143_ #!optional (_g180144_ '#!missing-argument))
      (cond ((##eq? _g180144_ '#!missing-argument) (list-of?__0 _g180143_))
            (else (list-of?__1 _g180143_ _g180144_)))))
  (define __vector-of?__case0
    (lambda (_%pred173816%_)
      (let ((_%pred173825%_ _%pred173816%_))
        (lambda (_%v173837%_)
          (let* ((_%pred173839%_ _%pred173825%_)
                 (_%v173842%_ _%v173837%_)
                 (_%pred173849%_
                  (let ((_%val173846%_ _%pred173839%_)) _%val173846%_)))
            (__vector-of?__case1 _%pred173849%_ _%v173842%_))))))
  (define vector-of?__case0
    (lambda (_%pred173792%_)
      (let ((_%pred173804%_
             (let ((_%val173801%_ _%pred173792%_))
               (if (procedure? _%val173801%_)
                   _%val173801%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@469.6-469.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val173801%_))
                     '#!void)))))
        (__vector-of?__case0 _%pred173804%_))))
  (define __vector-of?__case1
    (lambda (_%pred173761%_ _%v173762%_)
      (let ((_%pred173771%_ _%pred173761%_))
        (if (vector? _%v173762%_)
            (let ((_%n173783%_ (##vector-length _%v173762%_)))
              (let _%loop173785%_ ((_%i173787%_ '0))
                (let ((_%$e173789%_ (= _%i173787%_ _%n173783%_)))
                  (if _%$e173789%_
                      _%$e173789%_
                      (if (let ((__tmp180145
                                 (vector-ref _%v173762%_ _%i173787%_)))
                            (declare (not safe))
                            (_%pred173771%_ __tmp180145))
                          (let ((__tmp180146 (+ _%i173787%_ '1)))
                            (declare (not safe))
                            (_%loop173785%_ __tmp180146))
                          '#f)))))
            '#f))))
  (define vector-of?__case1
    (lambda (_%pred173736%_ _%v173737%_)
      (let ((_%pred173749%_
             (let ((_%val173746%_ _%pred173736%_))
               (if (procedure? _%val173746%_)
                   _%val173746%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@471.6-471.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val173746%_))
                     '#!void)))))
        (__vector-of?__case1 _%pred173749%_ _%v173737%_))))
  (define vector-of?__0
    (lambda (_%$%arg162358173699%_)
      (let* ((_%pred173701%_ _%$%arg162358173699%_)
             (_%pred173708%_
              (let ((_%val173705%_ _%pred173701%_))
                (if (procedure? _%val173705%_)
                    _%val173705%_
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
                         _%val173705%_))
                      '#!void)))))
        (__vector-of?__case0 _%pred173708%_))))
  (define vector-of?__1
    (lambda (_%$%arg162359173715%_ _%$%arg162360173716%_)
      (let* ((_%pred173718%_ _%$%arg162359173715%_)
             (_%v173721%_ _%$%arg162360173716%_)
             (_%pred173728%_
              (let ((_%val173725%_ _%pred173718%_))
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
                      '#!void)))))
        (__vector-of?__case1 _%pred173728%_ _%v173721%_))))
  (define vector-of?
    (lambda (_g180147_ #!optional (_g180148_ '#!missing-argument))
      (cond ((##eq? _g180148_ '#!missing-argument) (vector-of?__0 _g180147_))
            (else (vector-of?__1 _g180147_ _g180148_)))))
  (define __plist-of?__case0
    (lambda (_%key?173643%_ _%value?173644%_)
      (let* ((_%key?173653%_ _%key?173643%_)
             (_%value?173658%_ _%value?173644%_))
        (lambda (_%xs173668%_)
          (let* ((_%key?173670%_ _%key?173653%_)
                 (_%value?173673%_ _%value?173658%_)
                 (_%xs173676%_ _%xs173668%_)
                 (_%key?173683%_
                  (let ((_%val173680%_ _%key?173670%_)) _%val173680%_))
                 (_%value?173695%_
                  (let ((_%val173692%_ _%value?173673%_)) _%val173692%_)))
            (__plist-of?__case1
             _%key?173683%_
             _%value?173695%_
             _%xs173676%_))))))
  (define plist-of?__case0
    (lambda (_%key?173612%_ _%value?173613%_)
      (let* ((_%key?173625%_
              (let ((_%val173622%_ _%key?173612%_))
                (if (procedure? _%val173622%_)
                    _%val173622%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@481.6-481.10"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173622%_))
                      '#!void))))
             (_%value?173633%_
              (let ((_%val173630%_ _%value?173613%_))
                (if (procedure? _%val173630%_)
                    _%val173630%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@481.26-481.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173630%_))
                      '#!void)))))
        (__plist-of?__case0 _%key?173625%_ _%value?173633%_))))
  (define __plist-of?__case1
    (lambda (_%key?173573%_ _%value?173574%_ _%xs173575%_)
      (let* ((_%key?173584%_ _%key?173573%_)
             (_%value?173589%_ _%value?173574%_))
        (let _%loop173599%_ ((_%rest173601%_ _%xs173575%_)
                             (_%slow173602%_ _%xs173575%_))
          (if (pair? _%rest173601%_)
              (if (let ((__tmp180149 (##car _%rest173601%_)))
                    (declare (not safe))
                    (_%key?173584%_ __tmp180149))
                  (let ((_%entry173606%_ (##cdr _%rest173601%_)))
                    (if (pair? _%entry173606%_)
                        (if (let ((__tmp180150 (##car _%entry173606%_)))
                              (declare (not safe))
                              (_%value?173589%_ __tmp180150))
                            (let ((_%next173608%_ (##cdr _%entry173606%_))
                                  (_%slow173609%_ (cdr _%slow173602%_)))
                              (if (eq? _%next173608%_ _%slow173609%_)
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%loop173599%_
                                     _%next173608%_
                                     _%slow173609%_))))
                            '#f)
                        '#f))
                  '#f)
              (null? _%rest173601%_))))))
  (define plist-of?__case1
    (lambda (_%key?173541%_ _%value?173542%_ _%xs173543%_)
      (let* ((_%key?173555%_
              (let ((_%val173552%_ _%key?173541%_))
                (if (procedure? _%val173552%_)
                    _%val173552%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@483.6-483.10"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173552%_))
                      '#!void))))
             (_%value?173563%_
              (let ((_%val173560%_ _%value?173542%_))
                (if (procedure? _%val173560%_)
                    _%val173560%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@483.26-483.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val173560%_))
                      '#!void)))))
        (__plist-of?__case1 _%key?173555%_ _%value?173563%_ _%xs173543%_))))
  (define plist-of?__0
    (lambda (_%$%arg162546173482%_ _%$%arg162547173483%_)
      (let* ((_%key?173485%_ _%$%arg162546173482%_)
             (_%value?173488%_ _%$%arg162547173483%_)
             (_%key?173495%_
              (let ((_%val173492%_ _%key?173485%_))
                (if (procedure? _%val173492%_)
                    _%val173492%_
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
                         _%val173492%_))
                      '#!void))))
             (_%value?173505%_
              (let ((_%val173502%_ _%value?173488%_))
                (if (procedure? _%val173502%_)
                    _%val173502%_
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
                         _%val173502%_))
                      '#!void)))))
        (__plist-of?__case0 _%key?173495%_ _%value?173505%_))))
  (define plist-of?__1
    (lambda (_%$%arg162548173509%_ _%$%arg162549173510%_ _%$%arg162550173511%_)
      (let* ((_%key?173513%_ _%$%arg162548173509%_)
             (_%value?173516%_ _%$%arg162549173510%_)
             (_%xs173519%_ _%$%arg162550173511%_)
             (_%key?173526%_
              (let ((_%val173523%_ _%key?173513%_))
                (if (procedure? _%val173523%_)
                    _%val173523%_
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
                         _%val173523%_))
                      '#!void))))
             (_%value?173537%_
              (let ((_%val173534%_ _%value?173516%_))
                (if (procedure? _%val173534%_)
                    _%val173534%_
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
                         _%val173534%_))
                      '#!void)))))
        (__plist-of?__case1 _%key?173526%_ _%value?173537%_ _%xs173519%_))))
  (define plist-of?
    (lambda (_g180151_ _g180152_ #!optional (_g180153_ '#!missing-argument))
      (cond ((##eq? _g180153_ '#!missing-argument)
             (plist-of?__0 _g180151_ _g180152_))
            (else (plist-of?__1 _g180151_ _g180152_ _g180153_)))))
  (define __andmap1
    (lambda (_%f173420%_ _%lst173421%_)
      (let ((_%f173431%_ _%f173420%_))
        (let _%lp173444%_ ((_%rest173446%_ _%lst173421%_))
          (let* ((_%$%rest173448173456%_ _%rest173446%_)
                 (_%$%else173450173464%_ (lambda () '#t))
                 (_%$%K173452173470%_
                  (lambda (_%rest173467%_ _%x173468%_)
                    (if (let () (declare (not safe)) (_%f173431%_ _%x173468%_))
                        (let ()
                          (declare (not safe))
                          (_%lp173444%_ _%rest173467%_))
                        '#f))))
            (if (pair? _%$%rest173448173456%_)
                (let ((_%$%hd173453173473%_ (##car _%$%rest173448173456%_))
                      (_%$%tl173454173475%_ (##cdr _%$%rest173448173456%_)))
                  (let* ((_%x173478%_ _%$%hd173453173473%_)
                         (_%rest173480%_ _%$%tl173454173475%_))
                    (declare (not safe))
                    (_%$%K173452173470%_ _%rest173480%_ _%x173478%_)))
                (let () (declare (not safe)) (_%$%else173450173464%_))))))))
  (define andmap1
    (lambda (_%f173393%_ _%lst173394%_)
      (if (procedure? _%f173393%_)
          (let ((_%f173405%_ _%f173393%_))
            (declare (not safe))
            (__andmap1 _%f173405%_ _%lst173394%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@496.20-496.21"
               'contract:
               'procedure?
               'value:
               _%f173393%_))
            '#!void))))
  (define __andmap2
    (lambda (_%f173294%_ _%lst1173295%_ _%lst2173296%_)
      (let ((_%f173306%_ _%f173294%_))
        (let _%lp173319%_ ((_%rest1173321%_ _%lst1173295%_)
                           (_%rest2173322%_ _%lst2173296%_))
          (let* ((_%$%rest1173324173332%_ _%rest1173321%_)
                 (_%$%else173326173340%_ (lambda () '#t))
                 (_%$%K173328173379%_
                  (lambda (_%rest1173343%_ _%x1173344%_)
                    (let* ((_%$%rest2173345173353%_ _%rest2173322%_)
                           (_%$%else173347173361%_ (lambda () '#t))
                           (_%$%K173349173367%_
                            (lambda (_%rest2173364%_ _%x2173365%_)
                              (if (let ()
                                    (declare (not safe))
                                    (_%f173306%_ _%x1173344%_ _%x2173365%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%lp173319%_
                                     _%rest1173343%_
                                     _%rest2173364%_))
                                  '#f))))
                      (if (pair? _%$%rest2173345173353%_)
                          (let ((_%$%hd173350173370%_
                                 (##car _%$%rest2173345173353%_))
                                (_%$%tl173351173372%_
                                 (##cdr _%$%rest2173345173353%_)))
                            (let* ((_%x2173375%_ _%$%hd173350173370%_)
                                   (_%rest2173377%_ _%$%tl173351173372%_))
                              (declare (not safe))
                              (_%$%K173349173367%_
                               _%rest2173377%_
                               _%x2173375%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else173347173361%_)))))))
            (if (pair? _%$%rest1173324173332%_)
                (let ((_%$%hd173329173382%_ (##car _%$%rest1173324173332%_))
                      (_%$%tl173330173384%_ (##cdr _%$%rest1173324173332%_)))
                  (let* ((_%x1173387%_ _%$%hd173329173382%_)
                         (_%rest1173389%_ _%$%tl173330173384%_))
                    (declare (not safe))
                    (_%$%K173328173379%_ _%rest1173389%_ _%x1173387%_)))
                (let () (declare (not safe)) (_%$%else173326173340%_))))))))
  (define andmap2
    (lambda (_%f173265%_ _%lst1173266%_ _%lst2173267%_)
      (if (procedure? _%f173265%_)
          (let ((_%f173278%_ _%f173265%_))
            (declare (not safe))
            (__andmap2 _%f173278%_ _%lst1173266%_ _%lst2173267%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@506.24-506.25"
               'contract:
               'procedure?
               'value:
               _%f173265%_))
            '#!void))))
  (define __andmap__case0
    (lambda (_%f173238%_ _%lst173239%_)
      (let ((_%f173249%_ _%f173238%_))
        (declare (not safe))
        (__andmap1 _%f173249%_ _%lst173239%_))))
  (define andmap__case0
    (lambda (_%f173208%_ _%lst173209%_)
      (if (procedure? _%f173208%_)
          (let ((_%f173220%_ _%f173208%_))
            (declare (not safe))
            (__andmap__case0 _%f173220%_ _%lst173209%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@521.6-521.7"
               'contract:
               'procedure?
               'value:
               _%f173208%_))
            '#!void))))
  (define __andmap__case1
    (lambda (_%f173178%_ _%lst1173179%_ _%lst2173180%_)
      (let ((_%f173190%_ _%f173178%_))
        (declare (not safe))
        (__andmap2 _%f173190%_ _%lst1173179%_ _%lst2173180%_))))
  (define andmap__case1
    (lambda (_%f173147%_ _%lst1173148%_ _%lst2173149%_)
      (if (procedure? _%f173147%_)
          (let ((_%f173160%_ _%f173147%_))
            (declare (not safe))
            (__andmap__case1 _%f173160%_ _%lst1173148%_ _%lst2173149%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@525.6-525.7"
               'contract:
               'procedure?
               'value:
               _%f173147%_))
            '#!void))))
  (define andmap__0
    (lambda (_%$%arg162774173037%_ _%$%arg162775173038%_)
      (let* ((_%f173051%_ _%$%arg162774173037%_)
             (_%lst173054%_ _%$%arg162775173038%_))
        (if (procedure? _%f173051%_)
            (let ()
              (declare (not safe))
              (__andmap__case0 _%f173051%_ _%lst173054%_))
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
                 _%f173051%_))
              '#!void)))))
  (define andmap__1
    (lambda (_%$%arg162776173060%_ _%$%arg162777173061%_ _%$%arg162778173062%_)
      (let* ((_%f173074%_ _%$%arg162776173060%_)
             (_%lst1173077%_ _%$%arg162777173061%_)
             (_%lst2173080%_ _%$%arg162778173062%_))
        (if (procedure? _%f173074%_)
            (let ()
              (declare (not safe))
              (__andmap__case1 _%f173074%_ _%lst1173077%_ _%lst2173080%_))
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
                 _%f173074%_))
              '#!void)))))
  (define andmap__2
    (lambda (_%f173086%_
             _%lst1173087%_
             _%lst2173088%_
             _%lst3173089%_
             .
             _%rest173090%_)
      (if (procedure? _%f173086%_)
          (let ((_%f173100%_ _%f173086%_))
            (##apply __andmap*
                     _%f173100%_
                     _%lst1173087%_
                     _%lst2173088%_
                     _%lst3173089%_
                     _%rest173090%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@530.6-530.7"
               'contract:
               'procedure?
               'value:
               _%f173086%_))
            '#!void))))
  (define andmap
    (lambda (_g180154_
             _g180155_
             #!optional
             (_g180156_ '#!missing-argument)
             (_g180157_ '#!missing-argument)
             #!rest
             _g180158_)
      (cond ((##eq? _g180156_ '#!missing-argument)
             (andmap__0 _g180154_ _g180155_))
            ((##eq? _g180157_ '#!missing-argument)
             (andmap__1 _g180154_ _g180155_ _g180156_))
            (else
             ((lambda (_%f173086%_
                       _%lst1173087%_
                       _%lst2173088%_
                       _%lst3173089%_
                       _%rest173090%_)
                (##apply andmap__2
                         _%f173086%_
                         _%lst1173087%_
                         _%lst2173088%_
                         _%lst3173089%_
                         _%rest173090%_))
              _g180154_
              _g180155_
              _g180156_
              _g180157_
              _g180158_)))))
  (define __andmap*
    (lambda (_%f172989%_ . _%rest172990%_)
      (let ((_%f172999%_ _%f172989%_))
        (let _%recur173011%_ ((_%rest173013%_ _%rest172990%_))
          (if (let* ((_%f173023%_ pair?) (_%lst173026%_ _%rest173013%_))
                (declare (not safe))
                (__andmap1 _%f173023%_ _%lst173026%_))
              (if (##apply _%f172999%_ (map car _%rest173013%_))
                  (let ((__tmp180159 (map cdr _%rest173013%_)))
                    (declare (not safe))
                    (_%recur173011%_ __tmp180159))
                  '#f)
              '#t)))))
  (define andmap*
    (lambda (_%f172964%_ . _%rest172965%_)
      (let ((_%f172977%_
             (let ((_%val172974%_ _%f172964%_))
               (if (procedure? _%val172974%_)
                   _%val172974%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@538.16-538.17"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val172974%_))
                     '#!void)))))
        (##apply __andmap* _%f172977%_ _%rest172965%_))))
  (define __ormap1
    (lambda (_%f172900%_ _%lst172901%_)
      (let ((_%f172911%_ _%f172900%_))
        (let _%lp172924%_ ((_%rest172926%_ _%lst172901%_))
          (let* ((_%$%rest172927172935%_ _%rest172926%_)
                 (_%$%else172929172943%_ (lambda () '#f))
                 (_%$%K172931172952%_
                  (lambda (_%rest172946%_ _%x172947%_)
                    (let ((_%$e172949%_
                           (let ()
                             (declare (not safe))
                             (_%f172911%_ _%x172947%_))))
                      (if _%$e172949%_
                          _%$e172949%_
                          (let ()
                            (declare (not safe))
                            (_%lp172924%_ _%rest172946%_)))))))
            (if (pair? _%$%rest172927172935%_)
                (let ((_%$%hd172932172955%_ (##car _%$%rest172927172935%_))
                      (_%$%tl172933172957%_ (##cdr _%$%rest172927172935%_)))
                  (let* ((_%x172960%_ _%$%hd172932172955%_)
                         (_%rest172962%_ _%$%tl172933172957%_))
                    (declare (not safe))
                    (_%$%K172931172952%_ _%rest172962%_ _%x172960%_)))
                (let () (declare (not safe)) (_%$%else172929172943%_))))))))
  (define ormap1
    (lambda (_%f172872%_ _%lst172873%_)
      (if (procedure? _%f172872%_)
          (let ((_%f172884%_ _%f172872%_))
            (declare (not safe))
            (__ormap1 _%f172884%_ _%lst172873%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@547.21-547.22"
               'contract:
               'procedure?
               'value:
               _%f172872%_))
            '#!void))))
  (define __ormap2
    (lambda (_%f172770%_ _%lst1172771%_ _%lst2172772%_)
      (let ((_%f172782%_ _%f172770%_))
        (let _%lp172795%_ ((_%rest1172797%_ _%lst1172771%_)
                           (_%rest2172798%_ _%lst2172772%_))
          (let* ((_%$%rest1172799172807%_ _%rest1172797%_)
                 (_%$%else172801172815%_ (lambda () '#f))
                 (_%$%K172803172857%_
                  (lambda (_%rest1172818%_ _%x1172819%_)
                    (let* ((_%$%rest2172820172828%_ _%rest2172798%_)
                           (_%$%else172822172836%_ (lambda () '#f))
                           (_%$%K172824172845%_
                            (lambda (_%rest2172839%_ _%x2172840%_)
                              (let ((_%$e172842%_
                                     (let ()
                                       (declare (not safe))
                                       (_%f172782%_
                                        _%x1172819%_
                                        _%x2172840%_))))
                                (if _%$e172842%_
                                    _%$e172842%_
                                    (let ()
                                      (declare (not safe))
                                      (_%lp172795%_
                                       _%rest1172818%_
                                       _%rest2172839%_)))))))
                      (if (pair? _%$%rest2172820172828%_)
                          (let ((_%$%hd172825172848%_
                                 (##car _%$%rest2172820172828%_))
                                (_%$%tl172826172850%_
                                 (##cdr _%$%rest2172820172828%_)))
                            (let* ((_%x2172853%_ _%$%hd172825172848%_)
                                   (_%rest2172855%_ _%$%tl172826172850%_))
                              (declare (not safe))
                              (_%$%K172824172845%_
                               _%rest2172855%_
                               _%x2172853%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else172822172836%_)))))))
            (if (pair? _%$%rest1172799172807%_)
                (let ((_%$%hd172804172860%_ (##car _%$%rest1172799172807%_))
                      (_%$%tl172805172862%_ (##cdr _%$%rest1172799172807%_)))
                  (let* ((_%x1172865%_ _%$%hd172804172860%_)
                         (_%rest1172867%_ _%$%tl172805172862%_))
                    (declare (not safe))
                    (_%$%K172803172857%_ _%rest1172867%_ _%x1172865%_)))
                (let () (declare (not safe)) (_%$%else172801172815%_))))))))
  (define ormap2
    (lambda (_%f172740%_ _%lst1172741%_ _%lst2172742%_)
      (if (procedure? _%f172740%_)
          (let ((_%f172753%_ _%f172740%_))
            (declare (not safe))
            (__ormap2 _%f172753%_ _%lst1172741%_ _%lst2172742%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@556.25-556.26"
               'contract:
               'procedure?
               'value:
               _%f172740%_))
            '#!void))))
  (define __ormap__case0
    (lambda (_%f172712%_ _%lst172713%_)
      (let ((_%f172723%_ _%f172712%_))
        (declare (not safe))
        (__ormap1 _%f172723%_ _%lst172713%_))))
  (define ormap__case0
    (lambda (_%f172681%_ _%lst172682%_)
      (if (procedure? _%f172681%_)
          (let ((_%f172693%_ _%f172681%_))
            (declare (not safe))
            (__ormap__case0 _%f172693%_ _%lst172682%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@570.6-570.7"
               'contract:
               'procedure?
               'value:
               _%f172681%_))
            '#!void))))
  (define __ormap__case1
    (lambda (_%f172650%_ _%lst1172651%_ _%lst2172652%_)
      (let ((_%f172662%_ _%f172650%_))
        (declare (not safe))
        (__ormap2 _%f172662%_ _%lst1172651%_ _%lst2172652%_))))
  (define ormap__case1
    (lambda (_%f172618%_ _%lst1172619%_ _%lst2172620%_)
      (if (procedure? _%f172618%_)
          (let ((_%f172631%_ _%f172618%_))
            (declare (not safe))
            (__ormap__case1 _%f172631%_ _%lst1172619%_ _%lst2172620%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@574.6-574.7"
               'contract:
               'procedure?
               'value:
               _%f172618%_))
            '#!void))))
  (define ormap__0
    (lambda (_%$%arg163168172503%_ _%$%arg163169172504%_)
      (let* ((_%f172519%_ _%$%arg163168172503%_)
             (_%lst172522%_ _%$%arg163169172504%_))
        (if (procedure? _%f172519%_)
            (let ()
              (declare (not safe))
              (__ormap__case0 _%f172519%_ _%lst172522%_))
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
                 _%f172519%_))
              '#!void)))))
  (define ormap__1
    (lambda (_%$%arg163170172528%_ _%$%arg163171172529%_ _%$%arg163172172530%_)
      (let* ((_%f172544%_ _%$%arg163170172528%_)
             (_%lst1172547%_ _%$%arg163171172529%_)
             (_%lst2172550%_ _%$%arg163172172530%_))
        (if (procedure? _%f172544%_)
            (let ()
              (declare (not safe))
              (__ormap__case1 _%f172544%_ _%lst1172547%_ _%lst2172550%_))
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
                 _%f172544%_))
              '#!void)))))
  (define ormap__2
    (lambda (_%f172556%_
             _%lst1172557%_
             _%lst2172558%_
             _%lst3172559%_
             .
             _%rest172560%_)
      (if (procedure? _%f172556%_)
          (let ((_%f172570%_ _%f172556%_))
            (##apply __ormap*
                     _%f172570%_
                     _%lst1172557%_
                     _%lst2172558%_
                     _%lst3172559%_
                     _%rest172560%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@579.6-579.7"
               'contract:
               'procedure?
               'value:
               _%f172556%_))
            '#!void))))
  (define ormap
    (lambda (_g180160_
             _g180161_
             #!optional
             (_g180162_ '#!missing-argument)
             (_g180163_ '#!missing-argument)
             #!rest
             _g180164_)
      (cond ((##eq? _g180162_ '#!missing-argument)
             (ormap__0 _g180160_ _g180161_))
            ((##eq? _g180163_ '#!missing-argument)
             (ormap__1 _g180160_ _g180161_ _g180162_))
            (else
             ((lambda (_%f172556%_
                       _%lst1172557%_
                       _%lst2172558%_
                       _%lst3172559%_
                       _%rest172560%_)
                (##apply ormap__2
                         _%f172556%_
                         _%lst1172557%_
                         _%lst2172558%_
                         _%lst3172559%_
                         _%rest172560%_))
              _g180160_
              _g180161_
              _g180162_
              _g180163_
              _g180164_)))))
  (define __ormap*
    (lambda (_%f172453%_ . _%rest172454%_)
      (let ((_%f172463%_ _%f172453%_))
        (let _%recur172475%_ ((_%rest172477%_ _%rest172454%_))
          (if (let* ((_%f172485%_ pair?) (_%lst172488%_ _%rest172477%_))
                (declare (not safe))
                (__andmap1 _%f172485%_ _%lst172488%_))
              (let ((_%$e172494%_
                     (##apply _%f172463%_ (map car _%rest172477%_))))
                (if _%$e172494%_
                    _%$e172494%_
                    (let ((__tmp180165 (map cdr _%rest172477%_)))
                      (declare (not safe))
                      (_%recur172475%_ __tmp180165))))
              '#f)))))
  (define ormap*
    (lambda (_%f172428%_ . _%rest172429%_)
      (let ((_%f172441%_
             (let ((_%val172438%_ _%f172428%_))
               (if (procedure? _%val172438%_)
                   _%val172438%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@587.15-587.16"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val172438%_))
                     '#!void)))))
        (##apply __ormap* _%f172441%_ _%rest172429%_))))
  (define __filter-map1
    (lambda (_%f172351%_ _%lst172352%_)
      (let ((_%f172362%_ _%f172351%_))
        (let _%recur172375%_ ((_%rest172377%_ _%lst172352%_))
          (let* ((_%$%rest172378172386%_ _%rest172377%_)
                 (_%$%else172380172394%_ (lambda () '()))
                 (_%$%K172382172416%_
                  (lambda (_%rest172397%_ _%x172398%_)
                    (let ((_%$e172400%_
                           (let ()
                             (declare (not safe))
                             (_%f172362%_ _%x172398%_))))
                      (if _%$e172400%_
                          (let ((_%r172412%_ _%$e172400%_))
                            (cons _%r172412%_
                                  (let ()
                                    (declare (not safe))
                                    (_%recur172375%_ _%rest172397%_))))
                          (let ()
                            (declare (not safe))
                            (_%recur172375%_ _%rest172397%_)))))))
            (if (pair? _%$%rest172378172386%_)
                (let ((_%$%hd172383172419%_ (##car _%$%rest172378172386%_))
                      (_%$%tl172384172421%_ (##cdr _%$%rest172378172386%_)))
                  (let* ((_%x172424%_ _%$%hd172383172419%_)
                         (_%rest172426%_ _%$%tl172384172421%_))
                    (declare (not safe))
                    (_%$%K172382172416%_ _%rest172426%_ _%x172424%_)))
                (let () (declare (not safe)) (_%$%else172380172394%_))))))))
  (define filter-map1
    (lambda (_%f172323%_ _%lst172324%_)
      (if (procedure? _%f172323%_)
          (let ((_%f172335%_ _%f172323%_))
            (declare (not safe))
            (__filter-map1 _%f172335%_ _%lst172324%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@594.26-594.27"
               'contract:
               'procedure?
               'value:
               _%f172323%_))
            '#!void))))
  (define __filter-map2
    (lambda (_%f172204%_ _%lst1172205%_ _%lst2172206%_)
      (let ((_%f172216%_ _%f172204%_))
        (let _%recur172229%_ ((_%rest1172231%_ _%lst1172205%_)
                              (_%rest2172232%_ _%lst2172206%_))
          (let* ((_%$%rest1172233172241%_ _%rest1172231%_)
                 (_%$%else172235172249%_ (lambda () '()))
                 (_%$%K172237172308%_
                  (lambda (_%rest1172252%_ _%x1172253%_)
                    (let* ((_%$%rest2172254172262%_ _%rest2172232%_)
                           (_%$%else172256172270%_ (lambda () '()))
                           (_%$%K172258172296%_
                            (lambda (_%rest2172273%_ _%x2172274%_)
                              (let ((_%$e172276%_
                                     (let ()
                                       (declare (not safe))
                                       (_%f172216%_
                                        _%x1172253%_
                                        _%x2172274%_))))
                                (if _%$e172276%_
                                    (let ((_%r172292%_ _%$e172276%_))
                                      (cons _%r172292%_
                                            (let ()
                                              (declare (not safe))
                                              (_%recur172229%_
                                               _%rest1172252%_
                                               _%rest2172273%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%recur172229%_
                                       _%rest1172252%_
                                       _%rest2172273%_)))))))
                      (if (pair? _%$%rest2172254172262%_)
                          (let ((_%$%hd172259172299%_
                                 (##car _%$%rest2172254172262%_))
                                (_%$%tl172260172301%_
                                 (##cdr _%$%rest2172254172262%_)))
                            (let* ((_%x2172304%_ _%$%hd172259172299%_)
                                   (_%rest2172306%_ _%$%tl172260172301%_))
                              (declare (not safe))
                              (_%$%K172258172296%_
                               _%rest2172306%_
                               _%x2172304%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else172256172270%_)))))))
            (if (pair? _%$%rest1172233172241%_)
                (let ((_%$%hd172238172311%_ (##car _%$%rest1172233172241%_))
                      (_%$%tl172239172313%_ (##cdr _%$%rest1172233172241%_)))
                  (let* ((_%x1172316%_ _%$%hd172238172311%_)
                         (_%rest1172318%_ _%$%tl172239172313%_))
                    (declare (not safe))
                    (_%$%K172237172308%_ _%rest1172318%_ _%x1172316%_)))
                (let () (declare (not safe)) (_%$%else172235172249%_))))))))
  (define filter-map2
    (lambda (_%f172174%_ _%lst1172175%_ _%lst2172176%_)
      (if (procedure? _%f172174%_)
          (let ((_%f172187%_ _%f172174%_))
            (declare (not safe))
            (__filter-map2 _%f172187%_ _%lst1172175%_ _%lst2172176%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@605.30-605.31"
               'contract:
               'procedure?
               'value:
               _%f172174%_))
            '#!void))))
  (define __filter-map__case0
    (lambda (_%f172146%_ _%lst172147%_)
      (let ((_%f172157%_ _%f172146%_))
        (declare (not safe))
        (__filter-map1 _%f172157%_ _%lst172147%_))))
  (define filter-map__case0
    (lambda (_%f172115%_ _%lst172116%_)
      (if (procedure? _%f172115%_)
          (let ((_%f172127%_ _%f172115%_))
            (declare (not safe))
            (__filter-map__case0 _%f172127%_ _%lst172116%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@621.6-621.7"
               'contract:
               'procedure?
               'value:
               _%f172115%_))
            '#!void))))
  (define __filter-map__case1
    (lambda (_%f172084%_ _%lst1172085%_ _%lst2172086%_)
      (let ((_%f172096%_ _%f172084%_))
        (declare (not safe))
        (__filter-map2 _%f172096%_ _%lst1172085%_ _%lst2172086%_))))
  (define filter-map__case1
    (lambda (_%f172052%_ _%lst1172053%_ _%lst2172054%_)
      (if (procedure? _%f172052%_)
          (let ((_%f172065%_ _%f172052%_))
            (declare (not safe))
            (__filter-map__case1 _%f172065%_ _%lst1172053%_ _%lst2172054%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@625.6-625.7"
               'contract:
               'procedure?
               'value:
               _%f172052%_))
            '#!void))))
  (define filter-map__0
    (lambda (_%$%arg163562171937%_ _%$%arg163563171938%_)
      (let* ((_%f171953%_ _%$%arg163562171937%_)
             (_%lst171956%_ _%$%arg163563171938%_))
        (if (procedure? _%f171953%_)
            (let ()
              (declare (not safe))
              (__filter-map__case0 _%f171953%_ _%lst171956%_))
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
                 _%f171953%_))
              '#!void)))))
  (define filter-map__1
    (lambda (_%$%arg163564171962%_ _%$%arg163565171963%_ _%$%arg163566171964%_)
      (let* ((_%f171978%_ _%$%arg163564171962%_)
             (_%lst1171981%_ _%$%arg163565171963%_)
             (_%lst2171984%_ _%$%arg163566171964%_))
        (if (procedure? _%f171978%_)
            (let ()
              (declare (not safe))
              (__filter-map__case1 _%f171978%_ _%lst1171981%_ _%lst2171984%_))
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
                 _%f171978%_))
              '#!void)))))
  (define filter-map__2
    (lambda (_%f171990%_
             _%lst1171991%_
             _%lst2171992%_
             _%lst3171993%_
             .
             _%rest171994%_)
      (if (procedure? _%f171990%_)
          (let ((_%f172004%_ _%f171990%_))
            (##apply __filter-map*
                     _%f172004%_
                     _%lst1171991%_
                     _%lst2171992%_
                     _%lst3171993%_
                     _%rest171994%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@630.6-630.7"
               'contract:
               'procedure?
               'value:
               _%f171990%_))
            '#!void))))
  (define filter-map
    (lambda (_g180166_
             _g180167_
             #!optional
             (_g180168_ '#!missing-argument)
             (_g180169_ '#!missing-argument)
             #!rest
             _g180170_)
      (cond ((##eq? _g180168_ '#!missing-argument)
             (filter-map__0 _g180166_ _g180167_))
            ((##eq? _g180169_ '#!missing-argument)
             (filter-map__1 _g180166_ _g180167_ _g180168_))
            (else
             ((lambda (_%f171990%_
                       _%lst1171991%_
                       _%lst2171992%_
                       _%lst3171993%_
                       _%rest171994%_)
                (##apply filter-map__2
                         _%f171990%_
                         _%lst1171991%_
                         _%lst2171992%_
                         _%lst3171993%_
                         _%rest171994%_))
              _g180166_
              _g180167_
              _g180168_
              _g180169_
              _g180170_)))))
  (define __filter-map*
    (lambda (_%f171884%_ . _%rest171885%_)
      (let ((_%f171894%_ _%f171884%_))
        (let _%recur171906%_ ((_%rest171908%_ _%rest171885%_))
          (if (let* ((_%f171916%_ pair?) (_%lst171919%_ _%rest171908%_))
                (declare (not safe))
                (__andmap1 _%f171916%_ _%lst171919%_))
              (let ((_%$e171925%_
                     (##apply _%f171894%_ (map car _%rest171908%_))))
                (if _%$e171925%_
                    (let ((_%r171928%_ _%$e171925%_))
                      (cons _%r171928%_
                            (let ((__tmp180171 (map cdr _%rest171908%_)))
                              (declare (not safe))
                              (_%recur171906%_ __tmp180171))))
                    (let ((__tmp180172 (map cdr _%rest171908%_)))
                      (declare (not safe))
                      (_%recur171906%_ __tmp180172))))
              '())))))
  (define filter-map*
    (lambda (_%f171859%_ . _%rest171860%_)
      (let ((_%f171872%_
             (let ((_%val171869%_ _%f171859%_))
               (if (procedure? _%val171869%_)
                   _%val171869%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@638.20-638.21"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val171869%_))
                     '#!void)))))
        (##apply __filter-map* _%f171872%_ _%rest171860%_))))
  (define agetq__case1
    (lambda (_%key171830%_ _%lst171831%_ _%default171832%_)
      (let* ((_%default171843%_ _%default171832%_)
             (_%$e171855%_
              (if (pair? _%lst171831%_)
                  (assq _%key171830%_ _%lst171831%_)
                  '#f)))
        (if _%$e171855%_ (##cdr _%$e171855%_) _%default171843%_))))
  (define agetq__0
    (lambda (_%key171798%_ _%lst171799%_)
      (let ((_%$e171818%_
             (if (pair? _%lst171799%_)
                 (assq _%key171798%_ _%lst171799%_)
                 '#f)))
        (if _%$e171818%_ (##cdr _%$e171818%_) '#f))))
  (define agetq
    (lambda (_g180173_ _g180174_ #!optional (_g180175_ '#!missing-argument))
      (cond ((##eq? _g180175_ '#!missing-argument)
             (agetq__0 _g180173_ _g180174_))
            (else
             ((lambda (_%$%arg164180171822%_
                       _%$%arg164181171823%_
                       _%$%arg164182171824%_)
                (let ()
                  (declare (not safe))
                  (agetq__case1
                   _%$%arg164180171822%_
                   _%$%arg164181171823%_
                   _%$%arg164182171824%_)))
              _g180173_
              _g180174_
              _g180175_)))))
  (define agetq/else
    (lambda (_%key171761%_ _%lst171763%_ _%on-miss171765%_)
      (if (procedure? _%on-miss171765%_)
          (let* ((_%on-miss171777%_ _%on-miss171765%_)
                 (_%$e171790%_
                  (if (pair? _%lst171763%_)
                      (assq _%key171761%_ _%lst171763%_)
                      '#f)))
            (if _%$e171790%_
                (##cdr _%$e171790%_)
                (let () (declare (not safe)) (_%on-miss171777%_))))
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
               _%on-miss171765%_))
            '#!void))))
  (define agetv__case1
    (lambda (_%key171725%_ _%lst171726%_ _%default171727%_)
      (let* ((_%default171738%_ _%default171727%_)
             (_%$e171750%_
              (if (pair? _%lst171726%_)
                  (assv _%key171725%_ _%lst171726%_)
                  '#f)))
        (if _%$e171750%_ (##cdr _%$e171750%_) _%default171738%_))))
  (define agetv__0
    (lambda (_%key171693%_ _%lst171694%_)
      (let ((_%$e171713%_
             (if (pair? _%lst171694%_)
                 (assv _%key171693%_ _%lst171694%_)
                 '#f)))
        (if _%$e171713%_ (##cdr _%$e171713%_) '#f))))
  (define agetv
    (lambda (_g180176_ _g180177_ #!optional (_g180178_ '#!missing-argument))
      (cond ((##eq? _g180178_ '#!missing-argument)
             (agetv__0 _g180176_ _g180177_))
            (else
             ((lambda (_%$%arg164408171717%_
                       _%$%arg164409171718%_
                       _%$%arg164410171719%_)
                (let ()
                  (declare (not safe))
                  (agetv__case1
                   _%$%arg164408171717%_
                   _%$%arg164409171718%_
                   _%$%arg164410171719%_)))
              _g180176_
              _g180177_
              _g180178_)))))
  (define agetv/else
    (lambda (_%key171656%_ _%lst171658%_ _%on-miss171660%_)
      (if (procedure? _%on-miss171660%_)
          (let* ((_%on-miss171672%_ _%on-miss171660%_)
                 (_%$e171685%_
                  (if (pair? _%lst171658%_)
                      (assv _%key171656%_ _%lst171658%_)
                      '#f)))
            (if _%$e171685%_
                (##cdr _%$e171685%_)
                (let () (declare (not safe)) (_%on-miss171672%_))))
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
               _%on-miss171660%_))
            '#!void))))
  (define aget__case1
    (lambda (_%key171620%_ _%lst171621%_ _%default171622%_)
      (let* ((_%default171633%_ _%default171622%_)
             (_%$e171645%_
              (if (pair? _%lst171621%_)
                  (assoc _%key171620%_ _%lst171621%_)
                  '#f)))
        (if _%$e171645%_ (##cdr _%$e171645%_) _%default171633%_))))
  (define aget__0
    (lambda (_%key171588%_ _%lst171589%_)
      (let ((_%$e171608%_
             (if (pair? _%lst171589%_)
                 (assoc _%key171588%_ _%lst171589%_)
                 '#f)))
        (if _%$e171608%_ (##cdr _%$e171608%_) '#f))))
  (define aget
    (lambda (_g180179_ _g180180_ #!optional (_g180181_ '#!missing-argument))
      (cond ((##eq? _g180181_ '#!missing-argument)
             (aget__0 _g180179_ _g180180_))
            (else
             ((lambda (_%$%arg164636171612%_
                       _%$%arg164637171613%_
                       _%$%arg164638171614%_)
                (let ()
                  (declare (not safe))
                  (aget__case1
                   _%$%arg164636171612%_
                   _%$%arg164637171613%_
                   _%$%arg164638171614%_)))
              _g180179_
              _g180180_
              _g180181_)))))
  (define aget/else
    (lambda (_%key171551%_ _%lst171553%_ _%on-miss171555%_)
      (if (procedure? _%on-miss171555%_)
          (let* ((_%on-miss171567%_ _%on-miss171555%_)
                 (_%$e171580%_
                  (if (pair? _%lst171553%_)
                      (assoc _%key171551%_ _%lst171553%_)
                      '#f)))
            (if _%$e171580%_
                (##cdr _%$e171580%_)
                (let () (declare (not safe)) (_%on-miss171567%_))))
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
               _%on-miss171555%_))
            '#!void))))
  (define assgetq agetq)
  (define assgetv agetv)
  (define assget aget)
  (define pgetq__case1
    (lambda (_%key171468%_ _%lst171469%_ _%default171470%_)
      (let ((_%default171481%_ _%default171470%_))
        (let _%lp171493%_ ((_%rest171496%_ _%lst171469%_))
          (let* ((_%$%rest171498171508%_ _%rest171496%_)
                 (_%$%else171500171516%_ (lambda () _%default171481%_))
                 (_%$%K171502171525%_
                  (lambda (_%rest171519%_ _%v171520%_ _%k171522%_)
                    (if (eq? _%k171522%_ _%key171468%_)
                        _%v171520%_
                        (let ()
                          (declare (not safe))
                          (_%lp171493%_ _%rest171519%_))))))
            (if (pair? _%$%rest171498171508%_)
                (let ((_%$%hd171503171528%_ (##car _%$%rest171498171508%_))
                      (_%$%tl171504171530%_ (##cdr _%$%rest171498171508%_)))
                  (let ((_%k171533%_ _%$%hd171503171528%_))
                    (if (pair? _%$%tl171504171530%_)
                        (let ((_%$%hd171505171535%_
                               (##car _%$%tl171504171530%_))
                              (_%$%tl171506171537%_
                               (##cdr _%$%tl171504171530%_)))
                          (let* ((_%v171540%_ _%$%hd171505171535%_)
                                 (_%rest171542%_ _%$%tl171506171537%_))
                            (declare (not safe))
                            (_%$%K171502171525%_
                             _%rest171542%_
                             _%v171540%_
                             _%k171533%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else171500171516%_)))))
                (let () (declare (not safe)) (_%$%else171500171516%_))))))))
  (define pgetq__0
    (lambda (_%key171389%_ _%lst171390%_)
      (let _%lp171409%_ ((_%rest171412%_ _%lst171390%_))
        (let* ((_%$%rest171414171424%_ _%rest171412%_)
               (_%$%else171416171432%_ (lambda () '#f))
               (_%$%K171418171441%_
                (lambda (_%rest171435%_ _%v171436%_ _%k171438%_)
                  (if (eq? _%k171438%_ _%key171389%_)
                      _%v171436%_
                      (let ()
                        (declare (not safe))
                        (_%lp171409%_ _%rest171435%_))))))
          (if (pair? _%$%rest171414171424%_)
              (let ((_%$%hd171419171444%_ (##car _%$%rest171414171424%_))
                    (_%$%tl171420171446%_ (##cdr _%$%rest171414171424%_)))
                (let ((_%k171449%_ _%$%hd171419171444%_))
                  (if (pair? _%$%tl171420171446%_)
                      (let ((_%$%hd171421171451%_ (##car _%$%tl171420171446%_))
                            (_%$%tl171422171453%_
                             (##cdr _%$%tl171420171446%_)))
                        (let* ((_%v171456%_ _%$%hd171421171451%_)
                               (_%rest171458%_ _%$%tl171422171453%_))
                          (declare (not safe))
                          (_%$%K171418171441%_
                           _%rest171458%_
                           _%v171456%_
                           _%k171449%_)))
                      (let () (declare (not safe)) (_%$%else171416171432%_)))))
              (let () (declare (not safe)) (_%$%else171416171432%_)))))))
  (define pgetq
    (lambda (_g180182_ _g180183_ #!optional (_g180184_ '#!missing-argument))
      (cond ((##eq? _g180184_ '#!missing-argument)
             (pgetq__0 _g180182_ _g180183_))
            (else
             ((lambda (_%$%arg165086171460%_
                       _%$%arg165087171461%_
                       _%$%arg165088171462%_)
                (let ()
                  (declare (not safe))
                  (pgetq__case1
                   _%$%arg165086171460%_
                   _%$%arg165087171461%_
                   _%$%arg165088171462%_)))
              _g180182_
              _g180183_
              _g180184_)))))
  (define pgetq/else
    (lambda (_%key171305%_ _%lst171307%_ _%on-miss171309%_)
      (if (procedure? _%on-miss171309%_)
          (let ((_%on-miss171321%_ _%on-miss171309%_))
            (let _%lp171334%_ ((_%rest171337%_ _%lst171307%_))
              (let* ((_%$%rest171339171349%_ _%rest171337%_)
                     (_%$%else171341171357%_
                      (lambda ()
                        (let () (declare (not safe)) (_%on-miss171321%_))))
                     (_%$%K171343171366%_
                      (lambda (_%rest171360%_ _%v171361%_ _%k171363%_)
                        (if (eq? _%k171363%_ _%key171305%_)
                            _%v171361%_
                            (let ()
                              (declare (not safe))
                              (_%lp171334%_ _%rest171360%_))))))
                (if (pair? _%$%rest171339171349%_)
                    (let ((_%$%hd171344171369%_ (##car _%$%rest171339171349%_))
                          (_%$%tl171345171371%_
                           (##cdr _%$%rest171339171349%_)))
                      (let ((_%k171374%_ _%$%hd171344171369%_))
                        (if (pair? _%$%tl171345171371%_)
                            (let ((_%$%hd171346171376%_
                                   (##car _%$%tl171345171371%_))
                                  (_%$%tl171347171378%_
                                   (##cdr _%$%tl171345171371%_)))
                              (let* ((_%v171381%_ _%$%hd171346171376%_)
                                     (_%rest171383%_ _%$%tl171347171378%_))
                                (declare (not safe))
                                (_%$%K171343171366%_
                                 _%rest171383%_
                                 _%v171381%_
                                 _%k171374%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else171341171357%_)))))
                    (let () (declare (not safe)) (_%$%else171341171357%_))))))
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
               _%on-miss171309%_))
            '#!void))))
  (define pgetv__case1
    (lambda (_%key171222%_ _%lst171223%_ _%default171224%_)
      (let ((_%default171235%_ _%default171224%_))
        (let _%lp171247%_ ((_%rest171250%_ _%lst171223%_))
          (let* ((_%$%rest171252171262%_ _%rest171250%_)
                 (_%$%else171254171270%_ (lambda () _%default171235%_))
                 (_%$%K171256171279%_
                  (lambda (_%rest171273%_ _%v171274%_ _%k171276%_)
                    (if (eqv? _%k171276%_ _%key171222%_)
                        _%v171274%_
                        (let ()
                          (declare (not safe))
                          (_%lp171247%_ _%rest171273%_))))))
            (if (pair? _%$%rest171252171262%_)
                (let ((_%$%hd171257171282%_ (##car _%$%rest171252171262%_))
                      (_%$%tl171258171284%_ (##cdr _%$%rest171252171262%_)))
                  (let ((_%k171287%_ _%$%hd171257171282%_))
                    (if (pair? _%$%tl171258171284%_)
                        (let ((_%$%hd171259171289%_
                               (##car _%$%tl171258171284%_))
                              (_%$%tl171260171291%_
                               (##cdr _%$%tl171258171284%_)))
                          (let* ((_%v171294%_ _%$%hd171259171289%_)
                                 (_%rest171296%_ _%$%tl171260171291%_))
                            (declare (not safe))
                            (_%$%K171256171279%_
                             _%rest171296%_
                             _%v171294%_
                             _%k171287%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else171254171270%_)))))
                (let () (declare (not safe)) (_%$%else171254171270%_))))))))
  (define pgetv__0
    (lambda (_%key171143%_ _%lst171144%_)
      (let _%lp171163%_ ((_%rest171166%_ _%lst171144%_))
        (let* ((_%$%rest171168171178%_ _%rest171166%_)
               (_%$%else171170171186%_ (lambda () '#f))
               (_%$%K171172171195%_
                (lambda (_%rest171189%_ _%v171190%_ _%k171192%_)
                  (if (eqv? _%k171192%_ _%key171143%_)
                      _%v171190%_
                      (let ()
                        (declare (not safe))
                        (_%lp171163%_ _%rest171189%_))))))
          (if (pair? _%$%rest171168171178%_)
              (let ((_%$%hd171173171198%_ (##car _%$%rest171168171178%_))
                    (_%$%tl171174171200%_ (##cdr _%$%rest171168171178%_)))
                (let ((_%k171203%_ _%$%hd171173171198%_))
                  (if (pair? _%$%tl171174171200%_)
                      (let ((_%$%hd171175171205%_ (##car _%$%tl171174171200%_))
                            (_%$%tl171176171207%_
                             (##cdr _%$%tl171174171200%_)))
                        (let* ((_%v171210%_ _%$%hd171175171205%_)
                               (_%rest171212%_ _%$%tl171176171207%_))
                          (declare (not safe))
                          (_%$%K171172171195%_
                           _%rest171212%_
                           _%v171210%_
                           _%k171203%_)))
                      (let () (declare (not safe)) (_%$%else171170171186%_)))))
              (let () (declare (not safe)) (_%$%else171170171186%_)))))))
  (define pgetv
    (lambda (_g180185_ _g180186_ #!optional (_g180187_ '#!missing-argument))
      (cond ((##eq? _g180187_ '#!missing-argument)
             (pgetv__0 _g180185_ _g180186_))
            (else
             ((lambda (_%$%arg165314171214%_
                       _%$%arg165315171215%_
                       _%$%arg165316171216%_)
                (let ()
                  (declare (not safe))
                  (pgetv__case1
                   _%$%arg165314171214%_
                   _%$%arg165315171215%_
                   _%$%arg165316171216%_)))
              _g180185_
              _g180186_
              _g180187_)))))
  (define pgetv/else
    (lambda (_%key171059%_ _%lst171061%_ _%on-miss171063%_)
      (if (procedure? _%on-miss171063%_)
          (let ((_%on-miss171075%_ _%on-miss171063%_))
            (let _%lp171088%_ ((_%rest171091%_ _%lst171061%_))
              (let* ((_%$%rest171093171103%_ _%rest171091%_)
                     (_%$%else171095171111%_
                      (lambda ()
                        (let () (declare (not safe)) (_%on-miss171075%_))))
                     (_%$%K171097171120%_
                      (lambda (_%rest171114%_ _%v171115%_ _%k171117%_)
                        (if (eqv? _%k171117%_ _%key171059%_)
                            _%v171115%_
                            (let ()
                              (declare (not safe))
                              (_%lp171088%_ _%rest171114%_))))))
                (if (pair? _%$%rest171093171103%_)
                    (let ((_%$%hd171098171123%_ (##car _%$%rest171093171103%_))
                          (_%$%tl171099171125%_
                           (##cdr _%$%rest171093171103%_)))
                      (let ((_%k171128%_ _%$%hd171098171123%_))
                        (if (pair? _%$%tl171099171125%_)
                            (let ((_%$%hd171100171130%_
                                   (##car _%$%tl171099171125%_))
                                  (_%$%tl171101171132%_
                                   (##cdr _%$%tl171099171125%_)))
                              (let* ((_%v171135%_ _%$%hd171100171130%_)
                                     (_%rest171137%_ _%$%tl171101171132%_))
                                (declare (not safe))
                                (_%$%K171097171120%_
                                 _%rest171137%_
                                 _%v171135%_
                                 _%k171128%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else171095171111%_)))))
                    (let () (declare (not safe)) (_%$%else171095171111%_))))))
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
               _%on-miss171063%_))
            '#!void))))
  (define pget__case1
    (lambda (_%key170976%_ _%lst170977%_ _%default170978%_)
      (let ((_%default170989%_ _%default170978%_))
        (let _%lp171001%_ ((_%rest171004%_ _%lst170977%_))
          (let* ((_%$%rest171006171016%_ _%rest171004%_)
                 (_%$%else171008171024%_ (lambda () _%default170989%_))
                 (_%$%K171010171033%_
                  (lambda (_%rest171027%_ _%v171028%_ _%k171030%_)
                    (if (equal? _%k171030%_ _%key170976%_)
                        _%v171028%_
                        (let ()
                          (declare (not safe))
                          (_%lp171001%_ _%rest171027%_))))))
            (if (pair? _%$%rest171006171016%_)
                (let ((_%$%hd171011171036%_ (##car _%$%rest171006171016%_))
                      (_%$%tl171012171038%_ (##cdr _%$%rest171006171016%_)))
                  (let ((_%k171041%_ _%$%hd171011171036%_))
                    (if (pair? _%$%tl171012171038%_)
                        (let ((_%$%hd171013171043%_
                               (##car _%$%tl171012171038%_))
                              (_%$%tl171014171045%_
                               (##cdr _%$%tl171012171038%_)))
                          (let* ((_%v171048%_ _%$%hd171013171043%_)
                                 (_%rest171050%_ _%$%tl171014171045%_))
                            (declare (not safe))
                            (_%$%K171010171033%_
                             _%rest171050%_
                             _%v171048%_
                             _%k171041%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else171008171024%_)))))
                (let () (declare (not safe)) (_%$%else171008171024%_))))))))
  (define pget__0
    (lambda (_%key170897%_ _%lst170898%_)
      (let _%lp170917%_ ((_%rest170920%_ _%lst170898%_))
        (let* ((_%$%rest170922170932%_ _%rest170920%_)
               (_%$%else170924170940%_ (lambda () '#f))
               (_%$%K170926170949%_
                (lambda (_%rest170943%_ _%v170944%_ _%k170946%_)
                  (if (equal? _%k170946%_ _%key170897%_)
                      _%v170944%_
                      (let ()
                        (declare (not safe))
                        (_%lp170917%_ _%rest170943%_))))))
          (if (pair? _%$%rest170922170932%_)
              (let ((_%$%hd170927170952%_ (##car _%$%rest170922170932%_))
                    (_%$%tl170928170954%_ (##cdr _%$%rest170922170932%_)))
                (let ((_%k170957%_ _%$%hd170927170952%_))
                  (if (pair? _%$%tl170928170954%_)
                      (let ((_%$%hd170929170959%_ (##car _%$%tl170928170954%_))
                            (_%$%tl170930170961%_
                             (##cdr _%$%tl170928170954%_)))
                        (let* ((_%v170964%_ _%$%hd170929170959%_)
                               (_%rest170966%_ _%$%tl170930170961%_))
                          (declare (not safe))
                          (_%$%K170926170949%_
                           _%rest170966%_
                           _%v170964%_
                           _%k170957%_)))
                      (let () (declare (not safe)) (_%$%else170924170940%_)))))
              (let () (declare (not safe)) (_%$%else170924170940%_)))))))
  (define pget
    (lambda (_g180188_ _g180189_ #!optional (_g180190_ '#!missing-argument))
      (cond ((##eq? _g180190_ '#!missing-argument)
             (pget__0 _g180188_ _g180189_))
            (else
             ((lambda (_%$%arg165542170968%_
                       _%$%arg165543170969%_
                       _%$%arg165544170970%_)
                (let ()
                  (declare (not safe))
                  (pget__case1
                   _%$%arg165542170968%_
                   _%$%arg165543170969%_
                   _%$%arg165544170970%_)))
              _g180188_
              _g180189_
              _g180190_)))))
  (define pget/else
    (lambda (_%key170813%_ _%lst170815%_ _%on-miss170817%_)
      (if (procedure? _%on-miss170817%_)
          (let ((_%on-miss170829%_ _%on-miss170817%_))
            (let _%lp170842%_ ((_%rest170845%_ _%lst170815%_))
              (let* ((_%$%rest170847170857%_ _%rest170845%_)
                     (_%$%else170849170865%_
                      (lambda ()
                        (let () (declare (not safe)) (_%on-miss170829%_))))
                     (_%$%K170851170874%_
                      (lambda (_%rest170868%_ _%v170869%_ _%k170871%_)
                        (if (equal? _%k170871%_ _%key170813%_)
                            _%v170869%_
                            (let ()
                              (declare (not safe))
                              (_%lp170842%_ _%rest170868%_))))))
                (if (pair? _%$%rest170847170857%_)
                    (let ((_%$%hd170852170877%_ (##car _%$%rest170847170857%_))
                          (_%$%tl170853170879%_
                           (##cdr _%$%rest170847170857%_)))
                      (let ((_%k170882%_ _%$%hd170852170877%_))
                        (if (pair? _%$%tl170853170879%_)
                            (let ((_%$%hd170854170884%_
                                   (##car _%$%tl170853170879%_))
                                  (_%$%tl170855170886%_
                                   (##cdr _%$%tl170853170879%_)))
                              (let* ((_%v170889%_ _%$%hd170854170884%_)
                                     (_%rest170891%_ _%$%tl170855170886%_))
                                (declare (not safe))
                                (_%$%K170851170874%_
                                 _%rest170891%_
                                 _%v170889%_
                                 _%k170882%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else170849170865%_)))))
                    (let () (declare (not safe)) (_%$%else170849170865%_))))))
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
               _%on-miss170817%_))
            '#!void))))
  (define __find
    (lambda (_%pred170764%_ _%lst170765%_)
      (let* ((_%pred170775%_ _%pred170764%_)
             (_%$e170802%_
              (let* ((_%proc170793%_ _%pred170775%_)
                     (_%lst170796%_ _%lst170765%_))
                (declare (not safe))
                (__memf _%proc170793%_ _%lst170796%_))))
        (if _%$e170802%_ (##car _%$e170802%_) '#f))))
  (define find
    (lambda (_%pred170737%_ _%lst170738%_)
      (if (procedure? _%pred170737%_)
          (let ((_%pred170749%_ _%pred170737%_))
            (declare (not safe))
            (__find _%pred170749%_ _%lst170738%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@710.17-710.21"
               'contract:
               'procedure?
               'value:
               _%pred170737%_))
            '#!void))))
  (define __memf
    (lambda (_%proc170674%_ _%lst170675%_)
      (let ((_%proc170685%_ _%proc170674%_))
        (let _%lp170698%_ ((_%rest170700%_ _%lst170675%_))
          (let* ((_%$%rest170701170709%_ _%rest170700%_)
                 (_%$%else170703170717%_ (lambda () '#f))
                 (_%$%K170705170723%_
                  (lambda (_%tl170720%_ _%hd170721%_)
                    (if (let ()
                          (declare (not safe))
                          (_%proc170685%_ _%hd170721%_))
                        _%rest170700%_
                        (let ()
                          (declare (not safe))
                          (_%lp170698%_ _%tl170720%_))))))
            (if (pair? _%$%rest170701170709%_)
                (let ((_%$%hd170706170726%_ (##car _%$%rest170701170709%_))
                      (_%$%tl170707170728%_ (##cdr _%$%rest170701170709%_)))
                  (let* ((_%hd170731%_ _%$%hd170706170726%_)
                         (_%tl170733%_ _%$%tl170707170728%_))
                    (declare (not safe))
                    (_%$%K170705170723%_ _%tl170733%_ _%hd170731%_)))
                (let () (declare (not safe)) (_%$%else170703170717%_))))))))
  (define memf
    (lambda (_%proc170647%_ _%lst170648%_)
      (if (procedure? _%proc170647%_)
          (let ((_%proc170659%_ _%proc170647%_))
            (declare (not safe))
            (__memf _%proc170659%_ _%lst170648%_))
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
               _%proc170647%_))
            '#!void))))
  (define remove1
    (lambda (_%el170555%_ _%lst170557%_)
      (let _%lp170577%_ ((_%rest170580%_ _%lst170557%_) (_%r170582%_ '()))
        (let* ((_%$%rest170584170592%_ _%rest170580%_)
               (_%$%else170586170600%_ (lambda () _%lst170557%_))
               (_%$%K170588170633%_
                (lambda (_%rest170603%_ _%hd170604%_)
                  (if (equal? _%el170555%_ _%hd170604%_)
                      (let* ((_%f170621%_ cons)
                             (_%iv170624%_ _%rest170603%_)
                             (_%lst170627%_ _%r170582%_))
                        (declare (not safe))
                        (__foldl1 _%f170621%_ _%iv170624%_ _%lst170627%_))
                      (let ((__tmp180191 (cons _%hd170604%_ _%r170582%_)))
                        (declare (not safe))
                        (_%lp170577%_ _%rest170603%_ __tmp180191))))))
          (if (pair? _%$%rest170584170592%_)
              (let ((_%$%hd170589170636%_ (##car _%$%rest170584170592%_))
                    (_%$%tl170590170638%_ (##cdr _%$%rest170584170592%_)))
                (let* ((_%hd170641%_ _%$%hd170589170636%_)
                       (_%rest170643%_ _%$%tl170590170638%_))
                  (declare (not safe))
                  (_%$%K170588170633%_ _%rest170643%_ _%hd170641%_)))
              (let () (declare (not safe)) (_%$%else170586170600%_)))))))
  (define remv1
    (lambda (_%el170462%_ _%lst170464%_)
      (let _%lp170484%_ ((_%rest170487%_ _%lst170464%_) (_%r170489%_ '()))
        (let* ((_%$%rest170491170499%_ _%rest170487%_)
               (_%$%else170493170507%_ (lambda () _%lst170464%_))
               (_%$%K170495170540%_
                (lambda (_%rest170510%_ _%hd170511%_)
                  (if (eqv? _%el170462%_ _%hd170511%_)
                      (let* ((_%f170528%_ cons)
                             (_%iv170531%_ _%rest170510%_)
                             (_%lst170534%_ _%r170489%_))
                        (declare (not safe))
                        (__foldl1 _%f170528%_ _%iv170531%_ _%lst170534%_))
                      (let ((__tmp180192 (cons _%hd170511%_ _%r170489%_)))
                        (declare (not safe))
                        (_%lp170484%_ _%rest170510%_ __tmp180192))))))
          (if (pair? _%$%rest170491170499%_)
              (let ((_%$%hd170496170543%_ (##car _%$%rest170491170499%_))
                    (_%$%tl170497170545%_ (##cdr _%$%rest170491170499%_)))
                (let* ((_%hd170548%_ _%$%hd170496170543%_)
                       (_%rest170550%_ _%$%tl170497170545%_))
                  (declare (not safe))
                  (_%$%K170495170540%_ _%rest170550%_ _%hd170548%_)))
              (let () (declare (not safe)) (_%$%else170493170507%_)))))))
  (define remq1
    (lambda (_%el170369%_ _%lst170371%_)
      (let _%lp170391%_ ((_%rest170394%_ _%lst170371%_) (_%r170396%_ '()))
        (let* ((_%$%rest170398170406%_ _%rest170394%_)
               (_%$%else170400170414%_ (lambda () _%lst170371%_))
               (_%$%K170402170447%_
                (lambda (_%rest170417%_ _%hd170418%_)
                  (if (eq? _%el170369%_ _%hd170418%_)
                      (let* ((_%f170435%_ cons)
                             (_%iv170438%_ _%rest170417%_)
                             (_%lst170441%_ _%r170396%_))
                        (declare (not safe))
                        (__foldl1 _%f170435%_ _%iv170438%_ _%lst170441%_))
                      (let ((__tmp180193 (cons _%hd170418%_ _%r170396%_)))
                        (declare (not safe))
                        (_%lp170391%_ _%rest170417%_ __tmp180193))))))
          (if (pair? _%$%rest170398170406%_)
              (let ((_%$%hd170403170450%_ (##car _%$%rest170398170406%_))
                    (_%$%tl170404170452%_ (##cdr _%$%rest170398170406%_)))
                (let* ((_%hd170455%_ _%$%hd170403170450%_)
                       (_%rest170457%_ _%$%tl170404170452%_))
                  (declare (not safe))
                  (_%$%K170402170447%_ _%rest170457%_ _%hd170455%_)))
              (let () (declare (not safe)) (_%$%else170400170414%_)))))))
  (define remf
    (lambda (_%proc170277%_ _%lst170278%_)
      (if (procedure? _%proc170277%_)
          (let ((_%proc170289%_ _%proc170277%_))
            (let _%lp170302%_ ((_%rest170304%_ _%lst170278%_)
                               (_%r170305%_ '()))
              (let* ((_%$%rest170306170314%_ _%rest170304%_)
                     (_%$%else170308170322%_ (lambda () _%lst170278%_))
                     (_%$%K170310170354%_
                      (lambda (_%rest170325%_ _%hd170326%_)
                        (if (let ()
                              (declare (not safe))
                              (_%proc170289%_ _%hd170326%_))
                            (let* ((_%f170342%_ cons)
                                   (_%iv170345%_ _%rest170325%_)
                                   (_%lst170348%_ _%r170305%_))
                              (declare (not safe))
                              (__foldl1
                               _%f170342%_
                               _%iv170345%_
                               _%lst170348%_))
                            (let ((__tmp180194
                                   (cons _%hd170326%_ _%r170305%_)))
                              (declare (not safe))
                              (_%lp170302%_ _%rest170325%_ __tmp180194))))))
                (if (pair? _%$%rest170306170314%_)
                    (let ((_%$%hd170311170357%_ (##car _%$%rest170306170314%_))
                          (_%$%tl170312170359%_
                           (##cdr _%$%rest170306170314%_)))
                      (let* ((_%hd170362%_ _%$%hd170311170357%_)
                             (_%rest170364%_ _%$%tl170312170359%_))
                        (declare (not safe))
                        (_%$%K170310170354%_ _%rest170364%_ _%hd170362%_)))
                    (let () (declare (not safe)) (_%$%else170308170322%_))))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@742.17-742.21"
               'contract:
               'procedure?
               'value:
               _%proc170277%_))
            '#!void))))
  (define __1+
    (lambda (_%x170254%_)
      (let ((_%x170263%_ _%x170254%_)) (+ _%x170263%_ '1))))
  (define 1+
    (lambda (_%x170230%_)
      (let ((_%x170242%_
             (let ((_%val170239%_ _%x170230%_))
               (if (number? _%val170239%_)
                   _%val170239%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@754.11-754.12"
                        'contract:
                        '(number? val)
                        'value:
                        _%val170239%_))
                     '#!void)))))
        (__1+ _%x170242%_))))
  (define __1-
    (lambda (_%x170209%_)
      (let ((_%x170218%_ _%x170209%_)) (- _%x170218%_ '1))))
  (define 1-
    (lambda (_%x170185%_)
      (let ((_%x170197%_
             (let ((_%val170194%_ _%x170185%_))
               (if (number? _%val170194%_)
                   _%val170194%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@762.11-762.12"
                        'contract:
                        '(number? val)
                        'value:
                        _%val170194%_))
                     '#!void)))))
        (__1- _%x170197%_))))
  (define __fx1+
    (lambda (_%x170164%_)
      (let ((_%x170173%_ _%x170164%_))
        (let ((_g176838_ _%x170173%_) (_g176839_ '1))
          (let ((_g176840_ (##fx+? _g176838_ _g176839_)))
            (if _g176840_ _g176840_ (fx+ _g176838_ _g176839_)))))))
  (define fx1+
    (lambda (_%x170140%_)
      (let ((_%x170152%_
             (let ((_%val170149%_ _%x170140%_))
               (if (fixnum? _%val170149%_)
                   _%val170149%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@770.13-770.14"
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val170149%_))
                     '#!void)))))
        (__fx1+ _%x170152%_))))
  (define __fx1-
    (lambda (_%x170119%_)
      (let ((_%x170128%_ _%x170119%_))
        (let ((_g176841_ _%x170128%_) (_g176842_ '1))
          (let ((_g176843_ (##fx-? _g176841_ _g176842_)))
            (if _g176843_ _g176843_ (fx- _g176841_ _g176842_)))))))
  (define fx1-
    (lambda (_%x170095%_)
      (let ((_%x170107%_
             (let ((_%val170104%_ _%x170095%_))
               (if (fixnum? _%val170104%_)
                   _%val170104%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@778.13-778.14"
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val170104%_))
                     '#!void)))))
        (__fx1- _%x170107%_))))
  (define fxshift fxarithmetic-shift)
  (define fx/ fxquotient)
  (define fx% fxremainder)
  (define fx>=0?
    (lambda (_%x170092%_)
      (if (fixnum? _%x170092%_) (##fx>= _%x170092%_ '0) '#f)))
  (define nonnegative-fixnum? fx>=0?)
  (define fx>0?
    (lambda (_%x170089%_)
      (if (fixnum? _%x170089%_) (##fx> _%x170089%_ '0) '#f)))
  (define fx=0? (lambda (_%x170086%_) (##fx= _%x170086%_ '0)))
  (define fx<0?
    (lambda (_%x170083%_)
      (if (fixnum? _%x170083%_) (##fx< _%x170083%_ '0) '#f)))
  (define fx<=0?
    (lambda (_%x170080%_)
      (if (fixnum? _%x170080%_) (##fx<= _%x170080%_ '0) '#f)))
  (define interned-symbol?
    (lambda (_%x170077%_)
      (if (symbol? _%x170077%_) (not (uninterned-symbol? _%x170077%_)) '#f)))
  (define @contract-display-as-string-port-1
    (lambda (_%x170074%_ _%port170075%_) (output-port? _%port170075%_)))
  (define __display-as-string
    (lambda (_%x169939%_ _%port169940%_)
      (let ((_%port169949%_ _%port169940%_))
        (if (or (string? _%x169939%_)
                (symbol? _%x169939%_)
                (keyword? _%x169939%_)
                (number? _%x169939%_)
                (char? _%x169939%_))
            (display _%x169939%_ _%port169949%_)
            (if (pair? _%x169939%_)
                (let ()
                  (let* ((_%x170005%_ (##car _%x169939%_))
                         (_%port170008%_ _%port169949%_))
                    (if (output-port? _%port170008%_)
                        (let ((_%port170013%_ _%port170008%_))
                          (__display-as-string _%x170005%_ _%port170013%_))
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
                             _%port170008%_))
                          '#!void)))
                  (let* ((_%x170024%_ (##cdr _%x169939%_))
                         (_%port170027%_ _%port169949%_))
                    (if (output-port? _%port170027%_)
                        (let ((_%port170032%_ _%port170027%_))
                          (__display-as-string _%x170024%_ _%port170032%_))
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
                             _%port170027%_))
                          '#!void))))
                (if (vector? _%x169939%_)
                    (vector-for-each
                     (lambda (_%$%g170040170042%_)
                       (let* ((_%x170045%_ _%$%g170040170042%_)
                              (_%port170048%_ _%port169949%_))
                         (if (output-port? _%port170048%_)
                             (let ((_%port170053%_ _%port170048%_))
                               (__display-as-string
                                _%x170045%_
                                _%port170053%_))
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
                                  _%port170048%_))
                               '#!void))))
                     _%x169939%_)
                    (if (or (null? _%x169939%_)
                            (eq? _%x169939%_ '#!void)
                            (eof-object? _%x169939%_)
                            (boolean? _%x169939%_))
                        '#!void
                        (let ()
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"cannot convert as string"
                             'value:
                             _%x169939%_))
                          '#!void))))))))
  (define display-as-string
    (lambda (_%x169886%_ _%port169887%_)
      (if (output-port? _%port169887%_)
          (let ((_%port169897%_ _%port169887%_))
            (__display-as-string _%x169886%_ _%port169897%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@809.28-809.32"
               'contract:
               'output-port?
               'value:
               _%port169887%_))
            '#!void))))
  (define as-string__0
    (lambda (_%x169828%_)
      (if (string? _%x169828%_)
          _%x169828%_
          (if (symbol? _%x169828%_)
              (##symbol->string _%x169828%_)
              (if (keyword? _%x169828%_)
                  (##keyword->string _%x169828%_)
                  (if (number? _%x169828%_)
                      (##number->string _%x169828%_)
                      (call-with-output-string
                       '()
                       (lambda (_%$%g169835169837%_)
                         (let* ((_%x169840%_ _%x169828%_)
                                (_%port169843%_ _%$%g169835169837%_))
                           (if (output-port? _%port169843%_)
                               (let ((_%port169848%_ _%port169843%_))
                                 (__display-as-string
                                  _%x169840%_
                                  _%port169848%_))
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
                                    _%port169843%_))
                                 '#!void)))))))))))
  (define as-string__1
    (lambda _%args169860%_
      (call-with-output-string
       '()
       (lambda (_%$%g169862169864%_)
         (let* ((_%x169867%_ _%args169860%_)
                (_%port169870%_ _%$%g169862169864%_))
           (if (output-port? _%port169870%_)
               (let ((_%port169875%_ _%port169870%_))
                 (__display-as-string _%x169867%_ _%port169875%_))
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
                    _%port169870%_))
                 '#!void)))))))
  (define as-string
    (lambda _g180195_
      (let ((_g180196_ (##length _g180195_)))
        (cond ((##fx= _g180196_ 1) (apply as-string__0 _g180195_))
              (#t
               (apply (lambda _%args169860%_
                        (##apply as-string__1 _%args169860%_))
                      _g180195_))
              (else
               (##raise-wrong-number-of-arguments-exception
                as-string
                _g180195_))))))
  (define string-template
    (lambda _%parts169814%_
      (let _%loop169817%_ ((_%rest169819%_ _%parts169814%_)
                           (_%strings169820%_ '()))
        (if (pair? _%rest169819%_)
            (let ((_%x169822%_ (##car _%rest169819%_)))
              (let ((__tmp180198 (##cdr _%rest169819%_))
                    (__tmp180197
                     (cons (if (string? _%x169822%_)
                               _%x169822%_
                               (call-with-output-string
                                '()
                                (lambda (_%$%g169823169825%_)
                                  (display _%x169822%_ _%$%g169823169825%_))))
                           _%strings169820%_)))
                (declare (not safe))
                (_%loop169817%_ __tmp180198 __tmp180197)))
            (##apply string-append (reverse! _%strings169820%_))))))
  (define make-symbol__0
    (lambda (_%x169805%_)
      (if (symbol? _%x169805%_)
          (if (uninterned-symbol? _%x169805%_)
              (##string->symbol (##symbol->string _%x169805%_))
              _%x169805%_)
          (##string->symbol (as-string__0 _%x169805%_)))))
  (define make-symbol__1
    (lambda _%args169811%_
      (##string->symbol (##apply as-string _%args169811%_))))
  (define make-symbol
    (lambda _g180199_
      (let ((_g180200_ (##length _g180199_)))
        (cond ((##fx= _g180200_ 1) (apply make-symbol__0 _g180199_))
              (#t
               (apply (lambda _%args169811%_
                        (##apply make-symbol__1 _%args169811%_))
                      _g180199_))
              (else
               (##raise-wrong-number-of-arguments-exception
                make-symbol
                _g180199_))))))
  (define make-keyword__0
    (lambda (_%x169796%_)
      (if (keyword? _%x169796%_)
          (if (uninterned-keyword? _%x169796%_)
              (##string->keyword (##keyword->string _%x169796%_))
              _%x169796%_)
          (##string->keyword (as-string__0 _%x169796%_)))))
  (define make-keyword__1
    (lambda _%args169802%_
      (##string->keyword (##apply as-string _%args169802%_))))
  (define make-keyword
    (lambda _g180201_
      (let ((_g180202_ (##length _g180201_)))
        (cond ((##fx= _g180202_ 1) (apply make-keyword__0 _g180201_))
              (#t
               (apply (lambda _%args169802%_
                        (##apply make-keyword__1 _%args169802%_))
                      _g180201_))
              (else
               (##raise-wrong-number-of-arguments-exception
                make-keyword
                _g180201_))))))
  (define interned-keyword?
    (lambda (_%x169793%_)
      (if (keyword? _%x169793%_) (not (uninterned-keyword? _%x169793%_)) '#f)))
  (define __symbol->keyword
    (lambda (_%sym169772%_)
      (let ((_%sym169781%_ _%sym169772%_))
        (if (uninterned-symbol? _%sym169781%_)
            (##string->uninterned-keyword (##symbol->string _%sym169781%_))
            (##string->keyword (##symbol->string _%sym169781%_))))))
  (define symbol->keyword
    (lambda (_%sym169748%_)
      (let ((_%sym169760%_
             (let ((_%val169757%_ _%sym169748%_))
               (if (symbol? _%val169757%_)
                   _%val169757%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@875.24-875.27"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val169757%_))
                     '#!void)))))
        (__symbol->keyword _%sym169760%_))))
  (define __keyword->symbol
    (lambda (_%sym169727%_)
      (let ((_%sym169736%_ _%sym169727%_))
        (if (uninterned-keyword? _%sym169736%_)
            (##string->uninterned-symbol (##keyword->string _%sym169736%_))
            (##string->symbol (##keyword->string _%sym169736%_))))))
  (define keyword->symbol
    (lambda (_%sym169703%_)
      (let ((_%sym169715%_
             (let ((_%val169712%_ _%sym169703%_))
               (if (keyword? _%val169712%_)
                   _%val169712%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@881.24-881.27"
                        'contract:
                        '(keyword? val)
                        'value:
                        _%val169712%_))
                     '#!void)))))
        (__keyword->symbol _%sym169715%_))))
  (define __bytes->string__%
    (lambda (_%bstr169659%_ _%enc169660%_)
      (let* ((_%bstr169669%_ _%bstr169659%_) (_%enc169674%_ _%enc169660%_))
        (if (eq? _%enc169674%_ 'UTF-8)
            (##utf8->string _%bstr169669%_)
            (let* ((_%in169684%_
                    (open-input-u8vector
                     (list 'char-encoding:
                           _%enc169674%_
                           'init:
                           _%bstr169669%_)))
                   (_%len169686%_ (##u8vector-length _%bstr169669%_))
                   (_%out169688%_ (##make-string _%len169686%_))
                   (_%n169690%_
                    (read-substring
                     _%out169688%_
                     '0
                     _%len169686%_
                     _%in169684%_)))
              (string-shrink! _%out169688%_ _%n169690%_)
              _%out169688%_)))))
  (define __bytes->string__0
    (lambda (_%bstr169696%_)
      (let ((_%enc169698%_ 'UTF-8))
        (__bytes->string__% _%bstr169696%_ _%enc169698%_))))
  (define __bytes->string
    (lambda (_g180203_ #!optional (_g180204_ '#!missing-argument))
      (cond ((##eq? _g180204_ '#!missing-argument)
             (__bytes->string__0 _g180203_))
            (else (__bytes->string__% _g180203_ _g180204_)))))
  (define bytes->string__%
    (lambda (_%bstr169617%_ _%enc169618%_)
      (let* ((_%bstr169630%_
              (let ((_%val169627%_ _%bstr169617%_))
                (if (u8vector? _%val169627%_)
                    _%val169627%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@887.22-887.26"
                         'contract:
                         '(u8vector? val)
                         'value:
                         _%val169627%_))
                      '#!void))))
             (_%enc169638%_
              (let ((_%val169635%_ _%enc169618%_))
                (if (symbol? _%val169635%_)
                    _%val169635%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@888.25-888.28"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val169635%_))
                      '#!void)))))
        (__bytes->string__% _%bstr169630%_ _%enc169638%_))))
  (define bytes->string__0
    (lambda (_%bstr169651%_)
      (let ((_%enc169653%_ 'UTF-8))
        (bytes->string__% _%bstr169651%_ _%enc169653%_))))
  (define bytes->string
    (lambda (_g180205_ #!optional (_g180206_ '#!missing-argument))
      (cond ((##eq? _g180206_ '#!missing-argument)
             (bytes->string__0 _g180205_))
            (else (bytes->string__% _g180205_ _g180206_)))))
  (define __string->bytes__%
    (lambda (_%str169545%_ _%enc169546%_)
      (let* ((_%str169555%_ _%str169545%_) (_%enc169560%_ _%enc169546%_))
        (if (eq? _%enc169560%_ 'UTF-8)
            (##string->utf8 _%str169555%_)
            (let* ((_%str169570%_ _%str169555%_)
                   (_%start169573%_ '0)
                   (_%end169576%_ (##string-length _%str169555%_))
                   (_%enc169579%_ _%enc169560%_)
                   (_%str169586%_
                    (let ((_%val169583%_ _%str169570%_)) _%val169583%_)))
              (if (fx>=0? _%start169573%_)
                  (let ((_%start169596%_ _%start169573%_))
                    (if (fx>=0? _%end169576%_)
                        (let ((_%end169601%_ _%end169576%_))
                          (__substring->bytes__%
                           _%str169586%_
                           _%start169596%_
                           _%end169601%_
                           _%enc169579%_))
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
                             _%end169576%_))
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
                       _%start169573%_))
                    '#!void)))))))
  (define __string->bytes__0
    (lambda (_%str169609%_)
      (let ((_%enc169611%_ 'UTF-8))
        (__string->bytes__% _%str169609%_ _%enc169611%_))))
  (define __string->bytes
    (lambda (_g180207_ #!optional (_g180208_ '#!missing-argument))
      (cond ((##eq? _g180208_ '#!missing-argument)
             (__string->bytes__0 _g180207_))
            (else (__string->bytes__% _g180207_ _g180208_)))))
  (define string->bytes__%
    (lambda (_%str169503%_ _%enc169504%_)
      (let* ((_%str169516%_
              (let ((_%val169513%_ _%str169503%_))
                (if (string? _%val169513%_)
                    _%val169513%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@899.22-899.25"
                         'contract:
                         '(string? val)
                         'value:
                         _%val169513%_))
                      '#!void))))
             (_%enc169524%_
              (let ((_%val169521%_ _%enc169504%_))
                (if (symbol? _%val169521%_)
                    _%val169521%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@900.25-900.28"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val169521%_))
                      '#!void)))))
        (__string->bytes__% _%str169516%_ _%enc169524%_))))
  (define string->bytes__0
    (lambda (_%str169537%_)
      (let ((_%enc169539%_ 'UTF-8))
        (string->bytes__% _%str169537%_ _%enc169539%_))))
  (define string->bytes
    (lambda (_g180209_ #!optional (_g180210_ '#!missing-argument))
      (cond ((##eq? _g180210_ '#!missing-argument)
             (string->bytes__0 _g180209_))
            (else (string->bytes__% _g180209_ _g180210_)))))
  (define @contract-substring->bytes-start-1
    (lambda (_%str169494%_ _%start169495%_)
      (let ((_%str169497%_ _%str169494%_)) (fx>=0? _%start169495%_))))
  (define @contract-substring->bytes-end-2
    (lambda (_%str169482%_ _%start169483%_ _%end169484%_)
      (let* ((_%str169486%_ _%str169482%_) (_%start169490%_ _%start169483%_))
        (fx>=0? _%end169484%_))))
  (define __substring->bytes__%
    (lambda (_%str169377%_ _%start169378%_ _%end169379%_ _%enc169380%_)
      (let* ((_%str169389%_ _%str169377%_)
             (_%start169394%_ _%start169378%_)
             (_%end169397%_ _%end169379%_))
        (if (eq? _%enc169380%_ 'UTF-8)
            (string->utf8 _%str169389%_ _%start169394%_ _%end169397%_)
            (let ((_%out169466%_
                   (open-output-u8vector
                    (list 'char-encoding: _%enc169380%_))))
              (write-substring
               _%str169389%_
               _%start169394%_
               _%end169397%_
               _%out169466%_)
              (get-output-u8vector _%out169466%_))))))
  (define __substring->bytes__0
    (lambda (_%str169471%_ _%start169472%_ _%end169473%_)
      (let ((_%enc169475%_ 'UTF-8))
        (__substring->bytes__%
         _%str169471%_
         _%start169472%_
         _%end169473%_
         _%enc169475%_))))
  (define __substring->bytes
    (lambda (_g180211_
             _g180212_
             _g180213_
             #!optional
             (_g180214_ '#!missing-argument))
      (cond ((##eq? _g180214_ '#!missing-argument)
             (__substring->bytes__0 _g180211_ _g180212_ _g180213_))
            (else
             (__substring->bytes__%
              _g180211_
              _g180212_
              _g180213_
              _g180214_)))))
  (define substring->bytes__%
    (lambda (_%str169267%_ _%start169268%_ _%end169269%_ _%enc169270%_)
      (let ((_%str169282%_
             (let ((_%val169279%_ _%str169267%_))
               (if (string? _%val169279%_)
                   _%val169279%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@906.25-906.28"
                        'contract:
                        '(string? val)
                        'value:
                        _%val169279%_))
                     '#!void)))))
        (if (fx>=0? _%start169268%_)
            (let ((_%start169288%_ _%start169268%_))
              (if (fx>=0? _%end169269%_)
                  (let ((_%end169293%_ _%end169269%_))
                    (__substring->bytes__%
                     _%str169282%_
                     _%start169288%_
                     _%end169293%_
                     _%enc169270%_))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@908.25-908.28"
                       'contract:
                       'fx>=0?
                       'value:
                       _%end169269%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@907.25-907.30"
                 'contract:
                 'fx>=0?
                 'value:
                 _%start169268%_))
              '#!void)))))
  (define substring->bytes__0
    (lambda (_%str169365%_ _%start169366%_ _%end169367%_)
      (let ((_%enc169369%_ 'UTF-8))
        (substring->bytes__%
         _%str169365%_
         _%start169366%_
         _%end169367%_
         _%enc169369%_))))
  (define substring->bytes
    (lambda (_g180215_
             _g180216_
             _g180217_
             #!optional
             (_g180218_ '#!missing-argument))
      (cond ((##eq? _g180218_ '#!missing-argument)
             (substring->bytes__0 _g180215_ _g180216_ _g180217_))
            (else
             (substring->bytes__% _g180215_ _g180216_ _g180217_ _g180218_)))))
  (define __string-empty?
    (lambda (_%str169245%_)
      (let ((_%str169254%_ _%str169245%_))
        (##fxzero? (##string-length _%str169254%_)))))
  (define string-empty?
    (lambda (_%str169221%_)
      (let ((_%str169233%_
             (let ((_%val169230%_ _%str169221%_))
               (if (string? _%val169230%_)
                   _%val169230%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@917.22-917.25"
                        'contract:
                        '(string? val)
                        'value:
                        _%val169230%_))
                     '#!void)))))
        (__string-empty? _%str169233%_))))
  (define @contract-string-index-criterion-1
    (lambda (_%str169207%_ _%criterion169208%_)
      (let* ((_%str169210%_ _%str169207%_)
             (_%$e169218%_ (char? _%criterion169208%_)))
        (if _%$e169218%_ _%$e169218%_ (procedure? _%criterion169208%_)))))
  (define @contract-string-index-start-2
    (lambda (_%str169195%_ _%criterion169196%_ _%start169197%_)
      (let* ((_%str169199%_ _%str169195%_)
             (_%criterion169203%_ _%criterion169196%_))
        (fx>=0? _%start169197%_))))
  (define @contract-string-index-end-3
    (lambda (_%str169170%_ _%criterion169171%_ _%start169172%_ _%end169173%_)
      (let* ((_%str169175%_ _%str169170%_)
             (_%criterion169179%_ _%criterion169171%_)
             (_%start169182%_ _%start169172%_)
             (_%$e169189%_ (not _%end169173%_)))
        (if _%$e169189%_
            _%$e169189%_
            (if (fixnum? _%end169173%_)
                (##fx<= _%end169173%_ (##string-length _%str169175%_))
                '#f)))))
  (define __string-index__%
    (lambda (_%str168958%_ _%criterion168959%_ _%start168960%_ _%end168961%_)
      (let* ((_%str168970%_ _%str168958%_)
             (_%criterion168975%_ _%criterion168959%_)
             (_%start168978%_ _%start168960%_)
             (_%end168981%_ _%end168961%_)
             (_%end169082%_
              (let ((_%$e169079%_ _%end168981%_))
                (if _%$e169079%_
                    _%$e169079%_
                    (##string-length _%str168970%_)))))
        (if (char? _%criterion168975%_)
            (let* ((_%str169084%_ _%str168970%_)
                   (_%char169087%_ _%criterion168975%_)
                   (_%start169090%_ _%start168978%_)
                   (_%end169093%_ _%end169082%_)
                   (_%str169097%_ _%str169084%_)
                   (_%char169108%_ _%char169087%_)
                   (_%start169111%_ _%start169090%_)
                   (_%end169114%_ _%end169093%_))
              (____string-index/char
               _%str169097%_
               _%char169108%_
               _%start169111%_
               _%end169114%_))
            (let* ((_%str169118%_ _%str168970%_)
                   (_%pred?169121%_ _%criterion168975%_)
                   (_%start169124%_ _%start168978%_)
                   (_%end169127%_ _%end169082%_)
                   (_%str169131%_ _%str169118%_)
                   (_%pred?169139%_ _%pred?169121%_)
                   (_%start169142%_ _%start169124%_)
                   (_%end169145%_ _%end169127%_))
              (____string-index/pred
               _%str169131%_
               _%pred?169139%_
               _%start169142%_
               _%end169145%_))))))
  (define __string-index__0
    (lambda (_%str169152%_ _%criterion169153%_)
      (let* ((_%start169155%_ '0) (_%end169157%_ '#f))
        (__string-index__%
         _%str169152%_
         _%criterion169153%_
         _%start169155%_
         _%end169157%_))))
  (define __string-index__1
    (lambda (_%str169159%_ _%criterion169160%_ _%start169161%_)
      (let ((_%end169163%_ '#f))
        (__string-index__%
         _%str169159%_
         _%criterion169160%_
         _%start169161%_
         _%end169163%_))))
  (define __string-index
    (lambda (_g180219_
             _g180220_
             #!optional
             (_g180221_ '#!missing-argument)
             (_g180222_ '#!missing-argument))
      (cond ((##eq? _g180221_ '#!missing-argument)
             (__string-index__0 _g180219_ _g180220_))
            ((##eq? _g180222_ '#!missing-argument)
             (__string-index__1 _g180219_ _g180220_ _g180221_))
            (else
             (__string-index__% _g180219_ _g180220_ _g180221_ _g180222_)))))
  (define string-index__%
    (lambda (_%str168792%_ _%criterion168793%_ _%start168794%_ _%end168795%_)
      (let ((_%str168807%_
             (let ((_%val168804%_ _%str168792%_))
               (if (string? _%val168804%_)
                   _%val168804%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@922.21-922.24"
                        'contract:
                        '(string? val)
                        'value:
                        _%val168804%_))
                     '#!void)))))
        (if (or (char? _%criterion168793%_) (procedure? _%criterion168793%_))
            (let ((_%criterion168819%_ _%criterion168793%_))
              (if (fx>=0? _%start168794%_)
                  (let ((_%start168824%_ _%start168794%_))
                    (if (or (not _%end168795%_)
                            (and (fixnum? _%end168795%_)
                                 (##fx<= _%end168795%_
                                         (##string-length _%str168807%_))))
                        (let ((_%end168838%_ _%end168795%_))
                          (__string-index__%
                           _%str168807%_
                           _%criterion168819%_
                           _%start168824%_
                           _%end168838%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             '"\"gerbil/runtime/util.ss\"@925.21-925.24"
                             'contract:
                             '(maybe (in-range-inclusive?
                                      #f
                                      (string-length str)))
                             'value:
                             _%end168795%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@924.21-924.26"
                       'contract:
                       'fx>=0?
                       'value:
                       _%start168794%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@923.21-923.30"
                 'contract:
                 '(? (or char? procedure?))
                 'value:
                 _%criterion168793%_))
              '#!void)))))
  (define string-index__0
    (lambda (_%str168939%_ _%criterion168940%_)
      (let* ((_%start168942%_ '0) (_%end168944%_ '#f))
        (string-index__%
         _%str168939%_
         _%criterion168940%_
         _%start168942%_
         _%end168944%_))))
  (define string-index__1
    (lambda (_%str168946%_ _%criterion168947%_ _%start168948%_)
      (let ((_%end168950%_ '#f))
        (string-index__%
         _%str168946%_
         _%criterion168947%_
         _%start168948%_
         _%end168950%_))))
  (define string-index
    (lambda (_g180223_
             _g180224_
             #!optional
             (_g180225_ '#!missing-argument)
             (_g180226_ '#!missing-argument))
      (cond ((##eq? _g180225_ '#!missing-argument)
             (string-index__0 _g180223_ _g180224_))
            ((##eq? _g180226_ '#!missing-argument)
             (string-index__1 _g180223_ _g180224_ _g180225_))
            (else (string-index__% _g180223_ _g180224_ _g180225_ _g180226_)))))
  (define ____string-index/char
    (lambda (_%str168754%_ _%char168755%_ _%start168756%_ _%end168757%_)
      (let* ((_%str168766%_ _%str168754%_)
             (_%char168771%_ _%char168755%_)
             (_%start168774%_ _%start168756%_)
             (_%end168777%_ _%end168757%_))
        (let _%lp168787%_ ((_%k168789%_ _%start168774%_))
          (if (##fx< _%k168789%_ _%end168777%_)
              (if (eq? _%char168771%_ (##string-ref _%str168766%_ _%k168789%_))
                  _%k168789%_
                  (let ((__tmp180227 (##fx+ _%k168789%_ '1)))
                    (declare (not safe))
                    (_%lp168787%_ __tmp180227)))
              '#f)))))
  (define __string-index/char
    (lambda (_%str168721%_ _%char168722%_ _%start168723%_ _%end168724%_)
      (let* ((_%str168733%_ _%str168721%_)
             (_%char168738%_ _%char168722%_)
             (_%start168741%_ _%start168723%_)
             (_%end168744%_ _%end168724%_))
        (____string-index/char
         _%str168733%_
         _%char168738%_
         _%start168741%_
         _%end168744%_))))
  (define ____string-index/pred
    (lambda (_%str168684%_ _%pred?168685%_ _%start168686%_ _%end168687%_)
      (let* ((_%str168696%_ _%str168684%_)
             (_%pred?168701%_ _%pred?168685%_)
             (_%start168704%_ _%start168686%_)
             (_%end168707%_ _%end168687%_))
        (let _%lp168717%_ ((_%k168719%_ _%start168704%_))
          (if (##fx< _%k168719%_ _%end168707%_)
              (if (let ((__tmp180228 (##string-ref _%str168696%_ _%k168719%_)))
                    (declare (not safe))
                    (_%pred?168701%_ __tmp180228))
                  _%k168719%_
                  (let ((__tmp180229 (##fx+ _%k168719%_ '1)))
                    (declare (not safe))
                    (_%lp168717%_ __tmp180229)))
              '#f)))))
  (define __string-index/pred
    (lambda (_%str168651%_ _%pred?168652%_ _%start168653%_ _%end168654%_)
      (let* ((_%str168663%_ _%str168651%_)
             (_%pred?168668%_ _%pred?168652%_)
             (_%start168671%_ _%start168653%_)
             (_%end168674%_ _%end168654%_))
        (____string-index/pred
         _%str168663%_
         _%pred?168668%_
         _%start168671%_
         _%end168674%_))))
  (define @contract-string-rindex-criterion-1
    (lambda (_%str168637%_ _%criterion168638%_)
      (let* ((_%str168640%_ _%str168637%_)
             (_%$e168648%_ (char? _%criterion168638%_)))
        (if _%$e168648%_ _%$e168648%_ (procedure? _%criterion168638%_)))))
  (define @contract-string-rindex-start-2
    (lambda (_%str168622%_ _%criterion168623%_ _%start168624%_)
      (let* ((_%str168626%_ _%str168622%_)
             (_%criterion168630%_ _%criterion168623%_))
        (if (fixnum? _%start168624%_)
            (##fx< _%start168624%_ (##string-length _%str168626%_))
            '#f))))
  (define @contract-string-rindex-end-3
    (lambda (_%str168606%_ _%criterion168607%_ _%start168608%_ _%end168609%_)
      (let* ((_%str168611%_ _%str168606%_)
             (_%criterion168615%_ _%criterion168607%_)
             (_%start168618%_ _%start168608%_))
        (fx>=0? _%end168609%_))))
  (define __string-rindex__%
    (lambda (_%str168400%_ _%criterion168401%_ _%start168402%_ _%end168403%_)
      (let* ((_%str168412%_ _%str168400%_)
             (_%criterion168417%_ _%criterion168401%_)
             (_%start168420%_ _%start168402%_)
             (_%end168423%_ _%end168403%_))
        (if (char? _%criterion168417%_)
            (let* ((_%str168521%_ _%str168412%_)
                   (_%char168524%_ _%criterion168417%_)
                   (_%start168527%_ _%start168420%_)
                   (_%end168530%_ _%end168423%_)
                   (_%str168534%_ _%str168521%_)
                   (_%char168544%_ _%char168524%_)
                   (_%start168547%_ _%start168527%_)
                   (_%end168550%_ _%end168530%_))
              (____string-rindex/char
               _%str168534%_
               _%char168544%_
               _%start168547%_
               _%end168550%_))
            (let* ((_%str168554%_ _%str168412%_)
                   (_%pred?168557%_ _%criterion168417%_)
                   (_%start168560%_ _%start168420%_)
                   (_%end168563%_ _%end168423%_)
                   (_%str168567%_ _%str168554%_)
                   (_%pred?168575%_ _%pred?168557%_)
                   (_%start168578%_ _%start168560%_)
                   (_%end168581%_ _%end168563%_))
              (____string-rindex/pred
               _%str168567%_
               _%pred?168575%_
               _%start168578%_
               _%end168581%_))))))
  (define __string-rindex__0
    (lambda (_%str168588%_ _%criterion168589%_)
      (let* ((_%start168591%_ (##fx- (string-length _%str168588%_) '1))
             (_%end168593%_ '0))
        (__string-rindex__%
         _%str168588%_
         _%criterion168589%_
         _%start168591%_
         _%end168593%_))))
  (define __string-rindex__1
    (lambda (_%str168595%_ _%criterion168596%_ _%start168597%_)
      (let ((_%end168599%_ '0))
        (__string-rindex__%
         _%str168595%_
         _%criterion168596%_
         _%start168597%_
         _%end168599%_))))
  (define __string-rindex
    (lambda (_g180230_
             _g180231_
             #!optional
             (_g180232_ '#!missing-argument)
             (_g180233_ '#!missing-argument))
      (cond ((##eq? _g180232_ '#!missing-argument)
             (__string-rindex__0 _g180230_ _g180231_))
            ((##eq? _g180233_ '#!missing-argument)
             (__string-rindex__1 _g180230_ _g180231_ _g180232_))
            (else
             (__string-rindex__% _g180230_ _g180231_ _g180232_ _g180233_)))))
  (define string-rindex__%
    (lambda (_%str168240%_ _%criterion168241%_ _%start168242%_ _%end168243%_)
      (let ((_%str168255%_
             (let ((_%val168252%_ _%str168240%_))
               (if (string? _%val168252%_)
                   _%val168252%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@954.22-954.25"
                        'contract:
                        '(string? val)
                        'value:
                        _%val168252%_))
                     '#!void)))))
        (if (or (char? _%criterion168241%_) (procedure? _%criterion168241%_))
            (let ((_%criterion168267%_ _%criterion168241%_))
              (if (and (fixnum? _%start168242%_)
                       (##fx< _%start168242%_ (##string-length _%str168255%_)))
                  (let ((_%start168275%_ _%start168242%_))
                    (if (fx>=0? _%end168243%_)
                        (let ((_%end168280%_ _%end168243%_))
                          (__string-rindex__%
                           _%str168255%_
                           _%criterion168267%_
                           _%start168275%_
                           _%end168280%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             '"\"gerbil/runtime/util.ss\"@958.22-958.25"
                             'contract:
                             'fx>=0?
                             'value:
                             _%end168243%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@956.22-956.27"
                       'contract:
                       '(in-range? #f (string-length str))
                       'value:
                       _%start168242%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@955.22-955.31"
                 'contract:
                 '(? (or char? procedure?))
                 'value:
                 _%criterion168241%_))
              '#!void)))))
  (define string-rindex__0
    (lambda (_%str168381%_ _%criterion168382%_)
      (let* ((_%start168384%_ (##fx- (string-length _%str168381%_) '1))
             (_%end168386%_ '0))
        (string-rindex__%
         _%str168381%_
         _%criterion168382%_
         _%start168384%_
         _%end168386%_))))
  (define string-rindex__1
    (lambda (_%str168388%_ _%criterion168389%_ _%start168390%_)
      (let ((_%end168392%_ '0))
        (string-rindex__%
         _%str168388%_
         _%criterion168389%_
         _%start168390%_
         _%end168392%_))))
  (define string-rindex
    (lambda (_g180234_
             _g180235_
             #!optional
             (_g180236_ '#!missing-argument)
             (_g180237_ '#!missing-argument))
      (cond ((##eq? _g180236_ '#!missing-argument)
             (string-rindex__0 _g180234_ _g180235_))
            ((##eq? _g180237_ '#!missing-argument)
             (string-rindex__1 _g180234_ _g180235_ _g180236_))
            (else
             (string-rindex__% _g180234_ _g180235_ _g180236_ _g180237_)))))
  (define ____string-rindex/char
    (lambda (_%str168181%_ _%char168182%_ _%start168183%_ _%end168184%_)
      (let* ((_%str168193%_ _%str168181%_)
             (_%char168198%_ _%char168182%_)
             (_%start168201%_ _%start168183%_)
             (_%end168204%_ _%end168184%_))
        (let _%lp168214%_ ((_%k168216%_ _%start168201%_))
          (let ((_%k168227%_ _%k168216%_))
            (if (##fx>= _%k168227%_ _%end168204%_)
                (if (eq? _%char168198%_
                         (##string-ref _%str168193%_ _%k168227%_))
                    _%k168227%_
                    (let ((__tmp180238 (##fx- _%k168227%_ '1)))
                      (declare (not safe))
                      (_%lp168214%_ __tmp180238)))
                '#f))))))
  (define __string-rindex/char
    (lambda (_%str168148%_ _%char168149%_ _%start168150%_ _%end168151%_)
      (let* ((_%str168160%_ _%str168148%_)
             (_%char168165%_ _%char168149%_)
             (_%start168168%_ _%start168150%_)
             (_%end168171%_ _%end168151%_))
        (____string-rindex/char
         _%str168160%_
         _%char168165%_
         _%start168168%_
         _%end168171%_))))
  (define ____string-rindex/pred
    (lambda (_%str168090%_ _%pred?168091%_ _%start168092%_ _%end168093%_)
      (let* ((_%str168102%_ _%str168090%_)
             (_%pred?168107%_ _%pred?168091%_)
             (_%start168110%_ _%start168092%_)
             (_%end168113%_ _%end168093%_))
        (let _%lp168123%_ ((_%k168125%_ _%start168110%_))
          (let ((_%k168136%_ _%k168125%_))
            (if (##fx>= _%k168136%_ _%end168113%_)
                (if (let ((__tmp180239
                           (##string-ref _%str168102%_ _%k168136%_)))
                      (declare (not safe))
                      (_%pred?168107%_ __tmp180239))
                    _%k168136%_
                    (let ((__tmp180240 (##fx- _%k168136%_ '1)))
                      (declare (not safe))
                      (_%lp168123%_ __tmp180240)))
                '#f))))))
  (define __string-rindex/pred
    (lambda (_%str168057%_ _%pred?168058%_ _%start168059%_ _%end168060%_)
      (let* ((_%str168069%_ _%str168057%_)
             (_%pred?168074%_ _%pred?168058%_)
             (_%start168077%_ _%start168059%_)
             (_%end168080%_ _%end168060%_))
        (____string-rindex/pred
         _%str168069%_
         _%pred?168074%_
         _%start168077%_
         _%end168080%_))))
  (define __string-split
    (lambda (_%str167894%_ _%char167895%_)
      (let* ((_%str167904%_ _%str167894%_)
             (_%char167909%_ _%char167895%_)
             (_%len167919%_ (##string-length _%str167904%_)))
        (let _%lp167921%_ ((_%start167923%_ '0) (_%r167924%_ '()))
          (let* ((_%start167936%_ _%start167923%_)
                 (_%$e168004%_
                  (let* ((_%str167948%_ _%str167904%_)
                         (_%criterion167951%_ _%char167909%_)
                         (_%start167954%_ _%start167936%_)
                         (_%end167957%_ '#f)
                         (_%str167964%_
                          (let ((_%val167961%_ _%str167948%_)) _%val167961%_)))
                    (if (let ((_%$e167976%_ '#t))
                          (and _%$e167976%_ _%$e167976%_))
                        (let ((_%criterion167980%_ _%criterion167951%_))
                          (if (fx>=0? _%start167954%_)
                              (let ((_%start167985%_ _%start167954%_))
                                (if (let ((_%$e167992%_ '#t))
                                      (and _%$e167992%_ _%$e167992%_))
                                    (let ((_%end167999%_ _%end167957%_))
                                      (__string-index__%
                                       _%str167964%_
                                       _%criterion167980%_
                                       _%start167985%_
                                       _%end167999%_))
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
                                         _%end167957%_))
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
                                   _%start167954%_))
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
                             _%criterion167951%_))
                          '#!void)))))
            (if _%$e168004%_
                (let ((_%end168017%_ _%$e168004%_))
                  (let ((__tmp180242 (##fx+ _%end168017%_ '1))
                        (__tmp180241
                         (cons (##substring
                                _%str167904%_
                                _%start167936%_
                                _%end168017%_)
                               _%r167924%_)))
                    (declare (not safe))
                    (_%lp167921%_ __tmp180242 __tmp180241)))
                (if (##fx< _%start167936%_ _%len167919%_)
                    (let* ((_%f168044%_ cons)
                           (_%iv168047%_
                            (list (##substring
                                   _%str167904%_
                                   _%start167936%_
                                   _%len167919%_)))
                           (_%lst168050%_ _%r167924%_))
                      (declare (not safe))
                      (__foldl__case0 _%f168044%_ _%iv168047%_ _%lst168050%_))
                    (reverse! _%r167924%_))))))))
  (define string-split
    (lambda (_%str167863%_ _%char167864%_)
      (let* ((_%str167876%_
              (let ((_%val167873%_ _%str167863%_))
                (if (string? _%val167873%_)
                    _%val167873%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@984.21-984.24"
                         'contract:
                         '(string? val)
                         'value:
                         _%val167873%_))
                      '#!void))))
             (_%char167884%_
              (let ((_%val167881%_ _%char167864%_))
                (if (char? _%val167881%_)
                    _%val167881%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@984.37-984.41"
                         'contract:
                         '(char? val)
                         'value:
                         _%val167881%_))
                      '#!void)))))
        (__string-split _%str167876%_ _%char167884%_))))
  (define __string-join
    (lambda (_%strs167690%_ _%join167691%_)
      (let ((_%join167700%_ _%join167691%_))
        (letrec ((_%join-length167712%_
                  (lambda (_%strs167799%_ _%jlen167800%_)
                    (let _%lp167803%_ ((_%len167805%_ '0)
                                       (_%rest167806%_ _%strs167799%_))
                      (let* ((_%len167818%_ _%len167805%_)
                             (_%$%rest167829167837%_ _%rest167806%_)
                             (_%$%else167831167845%_ (lambda () '0))
                             (_%$%K167833167851%_
                              (lambda (_%rest167848%_ _%hd167849%_)
                                (if (string? _%hd167849%_)
                                    (if (pair? _%rest167848%_)
                                        (let ((__tmp180243
                                               (fx+ (##string-length
                                                     _%hd167849%_)
                                                    _%jlen167800%_
                                                    _%len167818%_)))
                                          (declare (not safe))
                                          (_%lp167803%_
                                           __tmp180243
                                           _%rest167848%_))
                                        (let ((_g176847_
                                               (##string-length _%hd167849%_))
                                              (_g176848_ _%len167818%_))
                                          (let ((_g176849_
                                                 (##fx+? _g176847_ _g176848_)))
                                            (if _g176849_
                                                _g176849_
                                                (fx+ _g176847_ _g176848_)))))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"expected string"
                                         'value:
                                         _%hd167849%_))
                                      '#!void)))))
                        (if (pair? _%$%rest167829167837%_)
                            (let ((_%$%hd167834167854%_
                                   (##car _%$%rest167829167837%_))
                                  (_%$%tl167835167856%_
                                   (##cdr _%$%rest167829167837%_)))
                              (let* ((_%hd167859%_ _%$%hd167834167854%_)
                                     (_%rest167861%_ _%$%tl167835167856%_))
                                (declare (not safe))
                                (_%$%K167833167851%_
                                 _%rest167861%_
                                 _%hd167859%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else167831167845%_))))))))
          (let* ((_%join167716%_
                  (if (char? _%join167700%_)
                      (##string _%join167700%_)
                      _%join167700%_))
                 (_%jlen167718%_ (##string-length _%join167716%_))
                 (_%olen167720%_
                  (let ()
                    (declare (not safe))
                    (_%join-length167712%_ _%strs167690%_ _%jlen167718%_)))
                 (_%ostr167725%_ (##make-string _%olen167720%_)))
            (let _%lp167728%_ ((_%rest167730%_ _%strs167690%_)
                               (_%k167731%_ '0))
              (let* ((_%k167743%_ _%k167731%_)
                     (_%$%rest167754167762%_ _%rest167730%_)
                     (_%$%else167756167770%_ (lambda () '""))
                     (_%$%K167758167787%_
                      (lambda (_%rest167773%_ _%hd167774%_)
                        (let ((_%hdlen167776%_ (##string-length _%hd167774%_)))
                          (if (pair? _%rest167773%_)
                              (let ((_%end167778%_
                                     (##fx+ _%k167743%_ _%hdlen167776%_)))
                                (##substring-move!
                                 _%hd167774%_
                                 '0
                                 _%hdlen167776%_
                                 _%ostr167725%_
                                 _%k167743%_)
                                (##substring-move!
                                 _%join167716%_
                                 '0
                                 _%jlen167718%_
                                 _%ostr167725%_
                                 _%end167778%_)
                                (let ((__tmp180244
                                       (##fx+ _%end167778%_ _%jlen167718%_)))
                                  (declare (not safe))
                                  (_%lp167728%_ _%rest167773%_ __tmp180244)))
                              (begin
                                (##substring-move!
                                 _%hd167774%_
                                 '0
                                 _%hdlen167776%_
                                 _%ostr167725%_
                                 _%k167743%_)
                                _%ostr167725%_))))))
                (if (pair? _%$%rest167754167762%_)
                    (let ((_%$%hd167759167790%_ (##car _%$%rest167754167762%_))
                          (_%$%tl167760167792%_
                           (##cdr _%$%rest167754167762%_)))
                      (let* ((_%hd167795%_ _%$%hd167759167790%_)
                             (_%rest167797%_ _%$%tl167760167792%_))
                        (declare (not safe))
                        (_%$%K167758167787%_ _%rest167797%_ _%hd167795%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%else167756167770%_))))))))))
  (define string-join
    (lambda (_%strs167660%_ _%join167661%_)
      (let ((_%join167678%_
             (let ((_%val167670%_ _%join167661%_))
               (if (or (char? _%val167670%_) (string? _%val167670%_))
                   _%val167670%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@998.20-998.24"
                        'contract:
                        '((lambda (val) (or (char? val) (string? val))) val)
                        'value:
                        _%val167670%_))
                     '#!void)))))
        (__string-join _%strs167660%_ _%join167678%_))))
  (define @contract-read-u8vector-port-1
    (lambda (_%bytes167652%_ _%port167653%_)
      (let ((_%bytes167655%_ _%bytes167652%_)) (input-port? _%port167653%_))))
  (define @contract-read-u8vector-start-2
    (lambda (_%bytes167637%_ _%port167638%_ _%start167639%_)
      (let* ((_%bytes167641%_ _%bytes167637%_) (_%port167645%_ _%port167638%_))
        (if (fixnum? _%start167639%_)
            (if (##fx>= _%start167639%_ '0)
                (##fx< _%start167639%_ (##u8vector-length _%bytes167641%_))
                '#f)
            '#f))))
  (define @contract-read-u8vector-end-3
    (lambda (_%bytes167618%_ _%port167619%_ _%start167620%_ _%end167621%_)
      (let* ((_%bytes167623%_ _%bytes167618%_)
             (_%port167627%_ _%port167619%_)
             (_%start167630%_ _%start167620%_))
        (if (fixnum? _%end167621%_)
            (##fx<= _%start167630%_
                    _%end167621%_
                    (##u8vector-length _%bytes167623%_))
            '#f))))
  (define __read-u8vector__%
    (lambda (_%bytes167476%_ _%port167477%_ _%start167478%_ _%end167479%_)
      (let* ((_%bytes167488%_ _%bytes167476%_)
             (_%port167493%_ _%port167477%_)
             (_%start167496%_ _%start167478%_)
             (_%end167499%_ _%end167479%_))
        (##read-subu8vector
         _%bytes167488%_
         _%start167496%_
         _%end167499%_
         _%port167493%_))))
  (define __read-u8vector__0
    (lambda (_%bytes167600%_ _%port167601%_)
      (let* ((_%start167603%_ '0)
             (_%end167605%_ (u8vector-length _%bytes167600%_)))
        (__read-u8vector__%
         _%bytes167600%_
         _%port167601%_
         _%start167603%_
         _%end167605%_))))
  (define __read-u8vector__1
    (lambda (_%bytes167607%_ _%port167608%_ _%start167609%_)
      (let ((_%end167611%_ (u8vector-length _%bytes167607%_)))
        (__read-u8vector__%
         _%bytes167607%_
         _%port167608%_
         _%start167609%_
         _%end167611%_))))
  (define __read-u8vector
    (lambda (_g180245_
             _g180246_
             #!optional
             (_g180247_ '#!missing-argument)
             (_g180248_ '#!missing-argument))
      (cond ((##eq? _g180247_ '#!missing-argument)
             (__read-u8vector__0 _g180245_ _g180246_))
            ((##eq? _g180248_ '#!missing-argument)
             (__read-u8vector__1 _g180245_ _g180246_ _g180247_))
            (else
             (__read-u8vector__% _g180245_ _g180246_ _g180247_ _g180248_)))))
  (define read-u8vector__%
    (lambda (_%bytes167319%_ _%port167320%_ _%start167321%_ _%end167322%_)
      (let ((_%bytes167334%_
             (let ((_%val167331%_ _%bytes167319%_))
               (if (u8vector? _%val167331%_)
                   _%val167331%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@1034.22-1034.27"
                        'contract:
                        '(u8vector? val)
                        'value:
                        _%val167331%_))
                     '#!void)))))
        (if (input-port? _%port167320%_)
            (let ((_%port167340%_ _%port167320%_))
              (if (and (fixnum? _%start167321%_)
                       (##fx>= _%start167321%_ '0)
                       (##fx< _%start167321%_
                              (##u8vector-length _%bytes167334%_)))
                  (let ((_%start167348%_ _%start167321%_))
                    (if (and (fixnum? _%end167322%_)
                             (##fx<= _%start167348%_
                                     _%end167322%_
                                     (##u8vector-length _%bytes167334%_)))
                        (let ((_%end167356%_ _%end167322%_))
                          (__read-u8vector__%
                           _%bytes167334%_
                           _%port167340%_
                           _%start167348%_
                           _%end167356%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             '"\"gerbil/runtime/util.ss\"@1038.22-1038.25"
                             'contract:
                             '(in-range-inclusive?
                               start
                               (u8vector-length bytes))
                             'value:
                             _%end167322%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@1036.22-1036.27"
                       'contract:
                       '(in-range? 0 (u8vector-length bytes))
                       'value:
                       _%start167321%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@1035.22-1035.26"
                 'contract:
                 'input-port?
                 'value:
                 _%port167320%_))
              '#!void)))))
  (define read-u8vector__0
    (lambda (_%bytes167457%_ _%port167458%_)
      (let* ((_%start167460%_ '0)
             (_%end167462%_ (u8vector-length _%bytes167457%_)))
        (read-u8vector__%
         _%bytes167457%_
         _%port167458%_
         _%start167460%_
         _%end167462%_))))
  (define read-u8vector__1
    (lambda (_%bytes167464%_ _%port167465%_ _%start167466%_)
      (let ((_%end167468%_ (u8vector-length _%bytes167464%_)))
        (read-u8vector__%
         _%bytes167464%_
         _%port167465%_
         _%start167466%_
         _%end167468%_))))
  (define read-u8vector
    (lambda (_g180249_
             _g180250_
             #!optional
             (_g180251_ '#!missing-argument)
             (_g180252_ '#!missing-argument))
      (cond ((##eq? _g180251_ '#!missing-argument)
             (read-u8vector__0 _g180249_ _g180250_))
            ((##eq? _g180252_ '#!missing-argument)
             (read-u8vector__1 _g180249_ _g180250_ _g180251_))
            (else
             (read-u8vector__% _g180249_ _g180250_ _g180251_ _g180252_)))))
  (define @contract-write-u8vector-port-1
    (lambda (_%bytes167310%_ _%port167311%_)
      (let ((_%bytes167313%_ _%bytes167310%_)) (output-port? _%port167311%_))))
  (define @contract-write-u8vector-end-2
    (lambda (_%bytes167291%_ _%port167292%_ _%start167293%_ _%end167294%_)
      (let* ((_%bytes167296%_ _%bytes167291%_)
             (_%port167300%_ _%port167292%_)
             (_%start167303%_ _%start167293%_))
        (if (fixnum? _%end167294%_)
            (##fx<= _%start167303%_
                    _%end167294%_
                    (##u8vector-length _%bytes167296%_))
            '#f))))
  (define __write-u8vector__%
    (lambda (_%bytes167178%_ _%port167179%_ _%start167180%_ _%end167181%_)
      (let* ((_%bytes167190%_ _%bytes167178%_)
             (_%port167195%_ _%port167179%_)
             (_%start167198%_ _%start167180%_)
             (_%end167201%_ _%end167181%_))
        (##write-subu8vector
         _%bytes167190%_
         _%start167198%_
         _%end167201%_
         _%port167195%_))))
  (define __write-u8vector__0
    (lambda (_%bytes167273%_ _%port167274%_)
      (let* ((_%start167276%_ '0)
             (_%end167278%_ (u8vector-length _%bytes167273%_)))
        (__write-u8vector__%
         _%bytes167273%_
         _%port167274%_
         _%start167276%_
         _%end167278%_))))
  (define __write-u8vector__1
    (lambda (_%bytes167280%_ _%port167281%_ _%start167282%_)
      (let ((_%end167284%_ (u8vector-length _%bytes167280%_)))
        (__write-u8vector__%
         _%bytes167280%_
         _%port167281%_
         _%start167282%_
         _%end167284%_))))
  (define __write-u8vector
    (lambda (_g180253_
             _g180254_
             #!optional
             (_g180255_ '#!missing-argument)
             (_g180256_ '#!missing-argument))
      (cond ((##eq? _g180255_ '#!missing-argument)
             (__write-u8vector__0 _g180253_ _g180254_))
            ((##eq? _g180256_ '#!missing-argument)
             (__write-u8vector__1 _g180253_ _g180254_ _g180255_))
            (else
             (__write-u8vector__% _g180253_ _g180254_ _g180255_ _g180256_)))))
  (define write-u8vector__%
    (lambda (_%bytes167055%_ _%port167056%_ _%start167057%_ _%end167058%_)
      (let ((_%bytes167070%_
             (let ((_%val167067%_ _%bytes167055%_))
               (if (u8vector? _%val167067%_)
                   _%val167067%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@1043.23-1043.28"
                        'contract:
                        '(u8vector? val)
                        'value:
                        _%val167067%_))
                     '#!void)))))
        (if (output-port? _%port167056%_)
            (let* ((_%port167076%_ _%port167056%_)
                   (_%start167080%_ _%start167057%_))
              (if (and (fixnum? _%end167058%_)
                       (##fx<= _%start167080%_
                               _%end167058%_
                               (##u8vector-length _%bytes167070%_)))
                  (let ((_%end167087%_ _%end167058%_))
                    (__write-u8vector__%
                     _%bytes167070%_
                     _%port167076%_
                     _%start167080%_
                     _%end167087%_))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@1046.23-1046.26"
                       'contract:
                       '(in-range-inclusive? start (u8vector-length bytes))
                       'value:
                       _%end167058%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@1044.23-1044.27"
                 'contract:
                 'output-port?
                 'value:
                 _%port167056%_))
              '#!void)))))
  (define write-u8vector__0
    (lambda (_%bytes167159%_ _%port167160%_)
      (let* ((_%start167162%_ '0)
             (_%end167164%_ (u8vector-length _%bytes167159%_)))
        (write-u8vector__%
         _%bytes167159%_
         _%port167160%_
         _%start167162%_
         _%end167164%_))))
  (define write-u8vector__1
    (lambda (_%bytes167166%_ _%port167167%_ _%start167168%_)
      (let ((_%end167170%_ (u8vector-length _%bytes167166%_)))
        (write-u8vector__%
         _%bytes167166%_
         _%port167167%_
         _%start167168%_
         _%end167170%_))))
  (define write-u8vector
    (lambda (_g180257_
             _g180258_
             #!optional
             (_g180259_ '#!missing-argument)
             (_g180260_ '#!missing-argument))
      (cond ((##eq? _g180259_ '#!missing-argument)
             (write-u8vector__0 _g180257_ _g180258_))
            ((##eq? _g180260_ '#!missing-argument)
             (write-u8vector__1 _g180257_ _g180258_ _g180259_))
            (else
             (write-u8vector__% _g180257_ _g180258_ _g180259_ _g180260_)))))
  (define DBG-printer (make-parameter write))
  (define DBG-helper
    (lambda (_%tag167023%_
             _%dbg-exprs167024%_
             _%dbg-thunks167025%_
             _%expr167026%_
             _%thunk167027%_)
      (letrec ((_%o167029%_ (current-output-port))
               (_%e167030%_ (current-error-port))
               (_%p167031%_ (let () (declare (not safe)) (DBG-printer)))
               (_%f167032%_
                (lambda ()
                  (force-output _%o167029%_)
                  (force-output _%e167030%_)))
               (_%d167033%_
                (lambda (_%x167040%_) (display _%x167040%_ _%e167030%_)))
               (_%w167034%_
                (lambda (_%x167042%_) (_%p167031%_ _%x167042%_ _%e167030%_)))
               (_%n167035%_ (lambda () (newline _%e167030%_)))
               (_%v167036%_
                (lambda (_%l167045%_)
                  (for-each
                   (lambda (_%x167047%_)
                     (let () (declare (not safe)) (_%d167033%_ '" "))
                     (let () (declare (not safe)) (_%w167034%_ _%x167047%_)))
                   _%l167045%_)
                  (let () (declare (not safe)) (_%n167035%_))))
               (_%x167037%_
                (lambda (_%expr167049%_ _%thunk167050%_)
                  (call-with-values
                   _%thunk167050%_
                   (lambda _%x167052%_
                     (let () (declare (not safe)) (_%f167032%_))
                     (let () (declare (not safe)) (_%d167033%_ '"  "))
                     (let () (declare (not safe)) (_%w167034%_ _%expr167049%_))
                     (let () (declare (not safe)) (_%d167033%_ '" =>"))
                     (let () (declare (not safe)) (_%v167036%_ _%x167052%_))
                     (let () (declare (not safe)) (_%f167032%_))
                     (let ((_g180100_ values) (_g180101_ _%x167052%_))
                       (if (list? _g180101_)
                           (##apply _g180100_ _g180101_)
                           (apply _g180100_ _g180101_))))))))
        (if _%tag167023%_
            (begin
              (if (eq? _%tag167023%_ '#!void)
                  '#!void
                  (begin
                    (let () (declare (not safe)) (_%f167032%_))
                    (let () (declare (not safe)) (_%d167033%_ _%tag167023%_))
                    (let () (declare (not safe)) (_%n167035%_))))
              (for-each _%x167037%_ _%dbg-exprs167024%_ _%dbg-thunks167025%_)
              (if _%thunk167027%_
                  (let ()
                    (declare (not safe))
                    (_%x167037%_ _%expr167026%_ _%thunk167027%_))
                  '#!void))
            (if _%thunk167027%_ (_%thunk167027%_) '#!void))))))
