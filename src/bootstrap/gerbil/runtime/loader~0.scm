(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __scheme-source (make-parameter '#f))
  (define load-scheme
    (lambda (_%path228016%_)
      (let ((__tmp228026 (lambda () (load _%path228016%_))))
        (##fast-call
         call-with-parameters__1
         __tmp228026
         __scheme-source
         _%path228016%_))))
  (define __modules
    (let ()
      (##fast-call
       make-hash-table__%
       '#f
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value)))
  (define __load-mx (make-mutex 'loader))
  (define __load-cv (make-condition-variable 'loader))
  (define __load-path '())
  (define __load-order
    (let ()
      (##fast-call
       make-hash-table__%
       '#f
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value)))
  (define __load-order-next (let ((_%val228008%_ '1)) _%val228008%_))
  (define load-path (lambda () __load-path))
  (define add-load-path!
    (lambda _%paths227994%_
      (set! __load-path
            (let ((_%val227996%_ (append _%paths227994%_ __load-path)))
              (if (let () (##fast-call list-of?__1 string? _%paths227994%_))
                  _%val227996%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/loader.ss\"@33.21-33.47"
                       'contract:
                       '((lambda (val) (and (true val) (list-of? string? val)))
                         val)
                       'value:
                       _%val227996%_))
                    '#!void))))))
  (define __set-load-path!
    (lambda (_%paths227968%_)
      (let ((_%paths227977%_ _%paths227968%_))
        (set! __load-path _%paths227977%_))))
  (define set-load-path!
    (lambda (_%paths227942%_)
      (let ((_%paths227956%_
             (let ((_%val227951%_ _%paths227942%_))
               (if (let () (##fast-call list-of?__1 string? _%val227951%_))
                   _%val227951%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/loader.ss\"@35.23-35.28"
                        'contract:
                        '((lambda (val)
                            (and (true val) (list-of? string? val)))
                          val)
                        'value:
                        _%val227951%_))
                     '#!void)))))
        (__set-load-path! _%paths227956%_))))
  (define __load-module
    (lambda (_%modpath227618%_)
      (let ((_%modpath227627%_ _%modpath227618%_))
        (mutex-lock! __load-mx)
        (let ((_%$e227671%_
               (let* ((_%h227645%_ __modules)
                      (_%key227648%_ _%modpath227627%_)
                      (_%key227669%_
                       (let ((_%owner227661%_ _%h227645%_)
                             (_%candidate227663%_ _%key227648%_))
                         _%candidate227663%_)))
                 (##fast-call __hash-get _%h227645%_ _%key227669%_))))
          (if _%$e227671%_
              (let ((_%state227675%_ _%$e227671%_))
                (if (or (eq? 'builtin _%state227675%_)
                        (string? _%state227675%_))
                    (let () (mutex-unlock! __load-mx) _%state227675%_)
                    (if (eq? 'loading _%state227675%_)
                        (let ()
                          (mutex-unlock! __load-mx __load-cv)
                          (let* ((_%modpath227683%_ _%modpath227627%_)
                                 (_%modpath227690%_
                                  (let ((_%val227687%_ _%modpath227683%_))
                                    _%val227687%_)))
                            (__load-module _%modpath227690%_)))
                        (if (and (pair? _%state227675%_)
                                 (eq? (##car _%state227675%_) 'error))
                            (let ()
                              (mutex-unlock! __load-mx)
                              (let ((__tmp228027 (cadr _%state227675%_)))
                                (##fast-call raise __tmp228027)))
                            (let ()
                              (mutex-unlock! __load-mx)
                              (let ()
                                (declare (not safe))
                                (error '"inernal error; unexpected loading state"
                                       _%state227675%_)))))))
              (let ((_%$e227699%_ (__find-library-module _%modpath227627%_)))
                (if _%$e227699%_
                    (let ((_%path227702%_ _%$e227699%_))
                      (let* ((_%h227711%_ __modules)
                             (_%key227714%_ _%modpath227627%_)
                             (_%value227717%_ 'loading)
                             (_%key227739%_
                              (let ((_%owner227731%_ _%h227711%_)
                                    (_%candidate227733%_ _%key227714%_))
                                _%candidate227733%_))
                             (_%value227749%_
                              (let ((_%owner227741%_ _%h227711%_)
                                    (_%candidate227743%_ _%value227717%_))
                                _%candidate227743%_)))
                        (##fast-call
                         __hash-put!
                         _%h227711%_
                         _%key227739%_
                         _%value227749%_))
                      (mutex-unlock! __load-mx)
                      (let ((__tmp228029
                             (lambda (_%exn227751%_)
                               (mutex-lock! __load-mx)
                               (let* ((_%h227759%_ __modules)
                                      (_%key227762%_ _%modpath227627%_)
                                      (_%value227765%_
                                       (list 'error _%exn227751%_))
                                      (_%key227787%_
                                       (let ((_%owner227779%_ _%h227759%_)
                                             (_%candidate227781%_
                                              _%key227762%_))
                                         _%candidate227781%_))
                                      (_%value227797%_
                                       (let ((_%owner227789%_ _%h227759%_)
                                             (_%candidate227791%_
                                              _%value227765%_))
                                         _%candidate227791%_)))
                                 (##fast-call
                                  __hash-put!
                                  _%h227759%_
                                  _%key227787%_
                                  _%value227797%_))
                               (condition-variable-broadcast! __load-cv)
                               (mutex-unlock! __load-mx)
                               (let () (##fast-call raise _%exn227751%_))))
                            (__tmp228028
                             (lambda ()
                               (let ((_%loaded-path227800%_
                                      (load-scheme _%path227702%_)))
                                 (mutex-lock! __load-mx)
                                 (let* ((_%h227809%_ __modules)
                                        (_%key227812%_ _%modpath227627%_)
                                        (_%value227815%_ _%loaded-path227800%_)
                                        (_%key227837%_
                                         (let ((_%owner227829%_ _%h227809%_)
                                               (_%candidate227831%_
                                                _%key227812%_))
                                           _%candidate227831%_))
                                        (_%value227847%_
                                         (let ((_%owner227839%_ _%h227809%_)
                                               (_%candidate227841%_
                                                _%value227815%_))
                                           _%candidate227841%_)))
                                   (##fast-call
                                    __hash-put!
                                    _%h227809%_
                                    _%key227837%_
                                    _%value227847%_))
                                 (if (let* ((_%h227854%_ __load-order)
                                            (_%key227857%_ _%modpath227627%_)
                                            (_%key227878%_
                                             (let ((_%owner227870%_
                                                    _%h227854%_)
                                                   (_%candidate227872%_
                                                    _%key227857%_))
                                               _%candidate227872%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h227854%_
                                        _%key227878%_))
                                     '#!void
                                     (begin
                                       (let* ((_%h227885%_ __load-order)
                                              (_%key227888%_ _%modpath227627%_)
                                              (_%value227891%_
                                               __load-order-next)
                                              (_%key227913%_
                                               (let ((_%owner227905%_
                                                      _%h227885%_)
                                                     (_%candidate227907%_
                                                      _%key227888%_))
                                                 _%candidate227907%_))
                                              (_%value227923%_
                                               (let ((_%owner227915%_
                                                      _%h227885%_)
                                                     (_%candidate227917%_
                                                      _%value227891%_))
                                                 _%candidate227917%_)))
                                         (##fast-call
                                          __hash-put!
                                          _%h227885%_
                                          _%key227913%_
                                          _%value227923%_))
                                       (set! __load-order-next
                                             (let ((_%val227938%_
                                                    (let* ((_%x227925%_
                                                            __load-order-next)
                                                           (_%x227932%_
                                                            (let ((_%val227929%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%x227925%_))
                      _%val227929%_)))
              (##fast-call __1+ _%x227932%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (if (exact-integer?
                                                    _%val227938%_)
                                                   _%val227938%_
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (raise-contract-violation-error
                                                        '"contract violation"
                                                        'context:
                                                        '"\"gerbil/runtime/loader.ss\"@73.42-73.64"
                                                        'contract:
                                                        '(exact-integer? val)
                                                        'value:
                                                        _%val227938%_))
                                                     '#!void))))))
                                 (condition-variable-broadcast! __load-cv)
                                 (mutex-unlock! __load-mx)
                                 _%loaded-path227800%_))))
                        (##fast-call with-catch __tmp228029 __tmp228028)))
                    (let ()
                      (mutex-unlock! __load-mx)
                      (let ()
                        (declare (not safe))
                        (error '"module not found" _%modpath227627%_))))))))))
  (define load-module
    (lambda (_%modpath227594%_)
      (let ((_%modpath227606%_
             (let ((_%val227603%_ _%modpath227594%_))
               (if (string? _%val227603%_)
                   _%val227603%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/loader.ss\"@38.20-38.27"
                        'contract:
                        '(string? val)
                        'value:
                        _%val227603%_))
                     '#!void)))))
        (__load-module _%modpath227606%_))))
  (define __reload-module!
    (lambda (_%modpath227418%_)
      (let ((_%modpath227427%_ _%modpath227418%_))
        (mutex-lock! __load-mx)
        (let ((_%$e227471%_
               (let* ((_%h227445%_ __modules)
                      (_%key227448%_ _%modpath227427%_)
                      (_%key227469%_
                       (let ((_%owner227461%_ _%h227445%_)
                             (_%candidate227463%_ _%key227448%_))
                         _%candidate227463%_)))
                 (##fast-call __hash-get _%h227445%_ _%key227469%_))))
          (if _%$e227471%_
              (let ((_%state227475%_ _%$e227471%_))
                (if (eq? _%state227475%_ 'builtin)
                    (let ()
                      (mutex-unlock! __load-mx)
                      (let ()
                        (declare (not safe))
                        (error '"cannot reload builtin module"
                               _%modpath227427%_)))
                    (if (eq? 'loading _%state227475%_)
                        (let ()
                          (mutex-unlock! __load-mx __load-cv)
                          (let ()
                            (declare (not safe))
                            (error '"module is still loading")))
                        (if (string? _%state227475%_)
                            (let ((_%latest-path227481%_
                                   (__find-library-module _%modpath227427%_)))
                              (if (or (equal? (path-extension _%state227475%_)
                                              '".scm")
                                      (not (equal? _%state227475%_
                                                   _%latest-path227481%_)))
                                  (begin
                                    (let* ((_%h227493%_ __modules)
                                           (_%key227496%_ _%modpath227427%_)
                                           (_%key227517%_
                                            (let ((_%owner227509%_ _%h227493%_)
                                                  (_%candidate227511%_
                                                   _%key227496%_))
                                              _%candidate227511%_)))
                                      (##fast-call
                                       __hash-remove!
                                       _%h227493%_
                                       _%key227517%_))
                                    (mutex-unlock! __load-mx)
                                    (let* ((_%modpath227519%_
                                            _%modpath227427%_)
                                           (_%modpath227526%_
                                            (let ((_%val227523%_
                                                   _%modpath227519%_))
                                              _%val227523%_)))
                                      (__load-module _%modpath227526%_)))
                                  (mutex-unlock! __load-mx)))
                            (if (and (pair? _%state227475%_)
                                     (eq? (##car _%state227475%_) 'error))
                                (let ()
                                  (let* ((_%h227539%_ __modules)
                                         (_%key227542%_ _%modpath227427%_)
                                         (_%key227563%_
                                          (let ((_%owner227555%_ _%h227539%_)
                                                (_%candidate227557%_
                                                 _%key227542%_))
                                            _%candidate227557%_)))
                                    (##fast-call
                                     __hash-remove!
                                     _%h227539%_
                                     _%key227563%_))
                                  (mutex-unlock! __load-mx)
                                  (let* ((_%modpath227565%_ _%modpath227427%_)
                                         (_%modpath227572%_
                                          (let ((_%val227569%_
                                                 _%modpath227565%_))
                                            _%val227569%_)))
                                    (__load-module _%modpath227572%_)))
                                (let ()
                                  (mutex-unlock! __load-mx)
                                  (let ()
                                    (declare (not safe))
                                    (error '"inernal error; unexpected loading state"
                                           _%state227475%_))))))))
              (let ()
                (mutex-unlock! __load-mx)
                (let* ((_%modpath227580%_ _%modpath227427%_)
                       (_%modpath227587%_
                        (let ((_%val227584%_ _%modpath227580%_))
                          _%val227584%_)))
                  (__load-module _%modpath227587%_))))))))
  (define reload-module!
    (lambda (_%modpath227394%_)
      (let ((_%modpath227406%_
             (let ((_%val227403%_ _%modpath227394%_))
               (if (string? _%val227403%_)
                   _%val227403%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/loader.ss\"@81.23-81.30"
                        'contract:
                        '(string? val)
                        'value:
                        _%val227403%_))
                     '#!void)))))
        (__reload-module! _%modpath227406%_))))
  (define __find-library-module
    (lambda (_%modpath227266%_)
      (letrec ((_%find-compiled-file227268%_
                (lambda (_%npath227361%_)
                  (let ((_%basepath227363%_
                         (##string-append _%npath227361%_ '".o")))
                    (let _%lp227365%_ ((_%n227367%_ '1)
                                       (_%current227368%_ '#f))
                      (let* ((_%n227380%_ _%n227367%_)
                             (_%next227392%_
                              (##string-append
                               _%basepath227363%_
                               (##number->string _%n227380%_))))
                        (if (##file-exists? _%next227392%_)
                            (let ((__tmp228030 (##fx+ _%n227380%_ '1)))
                              (declare (not safe))
                              (_%lp227365%_ __tmp228030 _%next227392%_))
                            _%current227368%_))))))
               (_%find-source-file227269%_
                (lambda (_%npath227357%_)
                  (let ((_%spath227359%_
                         (##string-append _%npath227357%_ '".scm")))
                    (if (##file-exists? _%spath227359%_)
                        _%spath227359%_
                        '#f)))))
        (let _%lp227271%_ ((_%rest227273%_ (load-path)))
          (let* ((_%$%rest227274227282%_ _%rest227273%_)
                 (_%$%else227276227290%_ (lambda () '#f))
                 (_%$%K227278227345%_
                  (lambda (_%rest227293%_ _%dir227294%_)
                    (let* ((_%npath227296%_
                            (path-expand
                             _%modpath227266%_
                             (path-expand _%dir227294%_)))
                           (_%native227298%_
                            (let ()
                              (declare (not safe))
                              (_%find-compiled-file227268%_ _%npath227296%_)))
                           (_%source227300%_
                            (let ()
                              (declare (not safe))
                              (_%find-source-file227269%_ _%npath227296%_))))
                      (if (and _%source227300%_
                               (or (not _%native227298%_)
                                   (let* ((_%file1227306%_ _%source227300%_)
                                          (_%file2227309%_ _%native227298%_)
                                          (_%file1227316%_
                                           (let ((_%val227313%_
                                                  _%file1227306%_))
                                             _%val227313%_))
                                          (_%file2227338%_
                                           (let ((_%val227335%_
                                                  _%file2227309%_))
                                             (if (string? _%val227335%_)
                                                 _%val227335%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/runtime/loader
                                                      'contract:
                                                      '(string? val)
                                                      'value:
                                                      _%val227335%_))
                                                   '#!void)))))
                                     (##fast-call
                                      __file-newer?
                                      _%file1227316%_
                                      _%file2227338%_))))
                          (path-normalize _%source227300%_)
                          (if _%native227298%_
                              (path-normalize _%native227298%_)
                              (let ()
                                (declare (not safe))
                                (_%lp227271%_ _%rest227293%_))))))))
            (if (pair? _%$%rest227274227282%_)
                (let ((_%$%hd227279227348%_ (##car _%$%rest227274227282%_))
                      (_%$%tl227280227350%_ (##cdr _%$%rest227274227282%_)))
                  (let* ((_%dir227353%_ _%$%hd227279227348%_)
                         (_%rest227355%_ _%$%tl227280227350%_))
                    (declare (not safe))
                    (_%$%K227278227345%_ _%rest227355%_ _%dir227353%_)))
                (let () (declare (not safe)) (_%$%else227276227290%_))))))))
  (define list-modules
    (lambda ()
      (let ()
        (mutex-lock! __load-mx)
        (let ((_%result227263%_
               (let ((_%h227251%_ __modules))
                 (##fast-call __hash->list _%h227251%_))))
          (mutex-unlock! __load-mx)
          _%result227263%_))))
  (define __module-load-order
    (lambda (_%modpath227151%_)
      (let ((_%modpath227160%_ _%modpath227151%_))
        (mutex-lock! __load-mx)
        (let ((_%ord227240%_
               (if (eq? (let* ((_%h227178%_ __modules)
                               (_%key227181%_ _%modpath227160%_)
                               (_%key227202%_
                                (let ((_%owner227194%_ _%h227178%_)
                                      (_%candidate227196%_ _%key227181%_))
                                  _%candidate227196%_)))
                          (##fast-call __hash-get _%h227178%_ _%key227202%_))
                        'builtin)
                   '0
                   (let ((_%$e227236%_
                          (let* ((_%h227210%_ __load-order)
                                 (_%key227213%_ _%modpath227160%_)
                                 (_%key227234%_
                                  (let ((_%owner227226%_ _%h227210%_)
                                        (_%candidate227228%_ _%key227213%_))
                                    _%candidate227228%_)))
                            (##fast-call
                             __hash-get
                             _%h227210%_
                             _%key227234%_))))
                     (if _%$e227236%_ _%$e227236%_ '#f)))))
          (mutex-unlock! __load-mx)
          (if (exact-integer? _%ord227240%_)
              _%ord227240%_
              (begin
                (let ()
                  (declare (not safe))
                  (error '"unknown module load order"
                         'module:
                         _%modpath227160%_))
                '#!void))))))
  (define module-load-order
    (lambda (_%modpath227127%_)
      (let ((_%modpath227139%_
             (let ((_%val227136%_ _%modpath227127%_))
               (if (string? _%val227136%_)
                   _%val227136%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/loader.ss\"@146.26-146.33"
                        'contract:
                        '(string? val)
                        'value:
                        _%val227136%_))
                     '#!void)))))
        (__module-load-order _%modpath227139%_)))))
