(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define __table::t.id 'gerbil#__table::t)
  (define __table::t
    (##structure
     ##type-type
     __table::t.id
     'raw-table
     '26
     '#f
     '#(table
        1
        #f
        count
        0
        #f
        free
        0
        #f
        hash
        0
        #f
        test
        0
        #f
        seed
        0
        #f
        lock
        0
        #f)))
  (define raw-table?
    (lambda (_%obj185070%_)
      (if (##structure? _%obj185070%_)
          (##structure-instance-of? _%obj185070%_ __table::t.id)
          '#f)))
  (define &raw-table-table
    (lambda (_%tab185068%_)
      (##unchecked-structure-ref
       _%tab185068%_
       '1
       __table::t
       'raw-table-table)))
  (define &raw-table-count
    (lambda (_%tab185065%_)
      (##unchecked-structure-ref
       _%tab185065%_
       '2
       __table::t
       'raw-table-count)))
  (define &raw-table-free
    (lambda (_%tab185062%_)
      (##unchecked-structure-ref _%tab185062%_ '3 __table::t 'raw-table-free)))
  (define &raw-table-hash
    (lambda (_%tab185060%_)
      (##unchecked-structure-ref _%tab185060%_ '4 __table::t 'raw-table-hash)))
  (define &raw-table-test
    (lambda (_%tab185058%_)
      (##unchecked-structure-ref _%tab185058%_ '5 __table::t 'raw-table-test)))
  (define &raw-table-seed
    (lambda (_%tab185056%_)
      (##unchecked-structure-ref _%tab185056%_ '6 __table::t 'raw-table-seed)))
  (define &raw-table-lock
    (lambda (_%tab185054%_)
      (##unchecked-structure-ref _%tab185054%_ '7 __table::t 'raw-table-lock)))
  (define &raw-table-table-set!
    (lambda (_%tab185051%_ _%val185052%_)
      (##unchecked-structure-set!
       _%tab185051%_
       _%val185052%_
       '1
       __table::t
       'raw-table-table-set!)))
  (define &raw-table-count-set!
    (lambda (_%tab185048%_ _%val185049%_)
      (##unchecked-structure-set!
       _%tab185048%_
       _%val185049%_
       '2
       __table::t
       'raw-table-count-set!)))
  (define &raw-table-free-set!
    (lambda (_%tab185045%_ _%val185046%_)
      (##unchecked-structure-set!
       _%tab185045%_
       _%val185046%_
       '3
       __table::t
       'raw-table-free-set!)))
  (define &raw-table-hash-set!
    (lambda (_%tab185042%_ _%val185043%_)
      (##unchecked-structure-set!
       _%tab185042%_
       _%val185043%_
       '4
       __table::t
       'raw-table-hash-set!)))
  (define &raw-table-test-set!
    (lambda (_%tab185039%_ _%val185040%_)
      (##unchecked-structure-set!
       _%tab185039%_
       _%val185040%_
       '5
       __table::t
       'raw-table-test-set!)))
  (define &raw-table-seed-set!
    (lambda (_%tab185036%_ _%val185037%_)
      (##unchecked-structure-set!
       _%tab185036%_
       _%val185037%_
       '6
       __table::t
       'raw-table-seed-set!)))
  (define &raw-table-lock-set!
    (lambda (_%tab185033%_ _%val185034%_)
      (##unchecked-structure-set!
       _%tab185033%_
       _%val185034%_
       '7
       __table::t
       'raw-table-lock-set!)))
  (define raw-table-size-hint->size
    (lambda (_%size-hint185031%_)
      (if (and (fixnum? _%size-hint185031%_) (##fx> _%size-hint185031%_ '0))
          (let ((_g185072_
                 (fxmax '2 (expt '2 (integer-length _%size-hint185031%_))))
                (_g185073_ '4))
            (let ((_g185074_ (##fx*? _g185072_ _g185073_)))
              (if _g185074_ _g185074_ (fx* _g185072_ _g185073_))))
          '16)))
  (define ensure-lock
    (lambda (_%lock185027%_)
      (if (eq? _%lock185027%_ '#t) (vector '0 '#f) _%lock185027%_)))
  (define make-raw-table__%
    (lambda (_%size-hint184992%_
             _%hash184993%_
             _%test184994%_
             _%seed184995%_
             _%lock184996%_)
      (let* ((_%size184998%_ (raw-table-size-hint->size _%size-hint184992%_))
             (_%table185000%_
              (##make-vector _%size184998%_ (macro-unused-obj))))
        (##structure
         __table::t
         _%table185000%_
         '0
         (##fxquotient _%size184998%_ '2)
         _%hash184993%_
         _%test184994%_
         _%seed184995%_
         (ensure-lock _%lock184996%_)))))
  (define make-raw-table__0
    (lambda (_%size-hint185006%_ _%hash185007%_ _%test185008%_)
      (let* ((_%seed185010%_ '0) (_%lock185012%_ '#f))
        (make-raw-table__%
         _%size-hint185006%_
         _%hash185007%_
         _%test185008%_
         _%seed185010%_
         _%lock185012%_))))
  (define make-raw-table__1
    (lambda (_%size-hint185014%_ _%hash185015%_ _%test185016%_ _%seed185017%_)
      (let ((_%lock185019%_ '#f))
        (make-raw-table__%
         _%size-hint185014%_
         _%hash185015%_
         _%test185016%_
         _%seed185017%_
         _%lock185019%_))))
  (define make-raw-table
    (lambda (_g185684_
             _g185685_
             _g185686_
             #!optional
             (_g185687_ '#!missing-argument)
             (_g185688_ '#!missing-argument))
      (cond ((##eq? _g185687_ '#!missing-argument)
             (make-raw-table__0 _g185684_ _g185685_ _g185686_))
            ((##eq? _g185688_ '#!missing-argument)
             (make-raw-table__1 _g185684_ _g185685_ _g185686_ _g185687_))
            (else
             (make-raw-table__%
              _g185684_
              _g185685_
              _g185686_
              _g185687_
              _g185688_)))))
  (define make-raw-table/lock__%
    (lambda (_%size-hint184972%_ _%hash184973%_ _%test184974%_ _%seed184975%_)
      (make-raw-table__%
       _%size-hint184972%_
       _%hash184973%_
       _%test184974%_
       _%seed184975%_
       '#t)))
  (define make-raw-table/lock__0
    (lambda (_%size-hint184980%_ _%hash184981%_ _%test184982%_)
      (let ((_%seed184984%_ '0))
        (make-raw-table/lock__%
         _%size-hint184980%_
         _%hash184981%_
         _%test184982%_
         _%seed184984%_))))
  (define make-raw-table/lock
    (lambda (_g185689_
             _g185690_
             _g185691_
             #!optional
             (_g185692_ '#!missing-argument))
      (cond ((##eq? _g185692_ '#!missing-argument)
             (make-raw-table/lock__0 _g185689_ _g185690_ _g185691_))
            (else
             (make-raw-table/lock__%
              _g185689_
              _g185690_
              _g185691_
              _g185692_)))))
  (define raw-table-length
    (lambda (_%tab184969%_) (&raw-table-count _%tab184969%_)))
  (define raw-table-length/lock
    (lambda (_%tab184942%_)
      (let ((_%lock184944%_ (&raw-table-lock _%tab184942%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184949%_ ((_%spin184952%_ '0))
            (if (##fx= (##vector-cas! _%lock184944%_ '0 '1 '0) '0)
                (##vector-set! _%lock184944%_ '1 (current-thread))
                (if (##fx< _%spin184952%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184949%_ (##fx+ _%spin184952%_ '1)))
                    (let ((_%owner184958%_ (##vector-ref _%lock184944%_ '1)))
                      (if (eq? _%owner184958%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184958%_)
                              (let () (##thread-yield!) (_%again184949%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184964%_ (&raw-table-count _%tab184942%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184944%_ '1 '#f)
              (##vector-cas! _%lock184944%_ '0 '0 '1)))
          _%$r184964%_))))
  (define raw-table-ref
    (lambda (_%tab184894%_ _%key184895%_ _%default184896%_)
      (let ((_%table184898%_ (&raw-table-table _%tab184894%_))
            (_%seed184899%_ (&raw-table-seed _%tab184894%_))
            (_%hash184900%_ (&raw-table-hash _%tab184894%_))
            (_%test184901%_ (&raw-table-test _%tab184894%_)))
        (let* ((_%h184903%_
                (fxxor (_%hash184900%_ _%key184895%_) _%seed184899%_))
               (_%size184906%_ (vector-length _%table184898%_))
               (_%entries184909%_ (##fxquotient _%size184906%_ '2))
               (_%start184912%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184903%_ _%entries184909%_)
                 '1)))
          (let _%loop184916%_ ((_%probe184919%_ _%start184912%_)
                               (_%i184921%_ '1)
                               (_%deleted184923%_ '#f))
            (let ((_%k184926%_ (vector-ref _%table184898%_ _%probe184919%_)))
              (if (eq? _%k184926%_ (macro-unused-obj))
                  _%default184896%_
                  (if (eq? _%k184926%_ (macro-deleted-obj))
                      (_%loop184916%_
                       (let ((_%next-probe184931%_
                              (fx+ _%start184912%_
                                   _%i184921%_
                                   (let ((_g185076_ _%i184921%_)
                                         (_g185077_ _%i184921%_))
                                     (let ((_g185078_
                                            (##fx*? _g185076_ _g185077_)))
                                       (if _g185078_
                                           _g185078_
                                           (fx* _g185076_ _g185077_)))))))
                         (fxmodulo _%next-probe184931%_ _%size184906%_))
                       (let ((_g185079_ _%i184921%_) (_g185080_ '1))
                         (let ((_g185081_ (##fx+? _g185079_ _g185080_)))
                           (if _g185081_ _g185081_ (fx+ _g185079_ _g185080_))))
                       (let ((_%$e184934%_ _%deleted184923%_))
                         (if _%$e184934%_ _%$e184934%_ _%probe184919%_)))
                      (if (_%test184901%_ _%key184895%_ _%k184926%_)
                          (vector-ref
                           _%table184898%_
                           (let ((_g185082_ _%probe184919%_) (_g185083_ '1))
                             (let ((_g185084_ (##fx+? _g185082_ _g185083_)))
                               (if _g185084_
                                   _g185084_
                                   (fx+ _g185082_ _g185083_)))))
                          (_%loop184916%_
                           (let ((_%next-probe184939%_
                                  (fx+ _%start184912%_
                                       _%i184921%_
                                       (let ((_g185085_ _%i184921%_)
                                             (_g185086_ _%i184921%_))
                                         (let ((_g185087_
                                                (##fx*? _g185085_ _g185086_)))
                                           (if _g185087_
                                               _g185087_
                                               (fx* _g185085_ _g185086_)))))))
                             (fxmodulo _%next-probe184939%_ _%size184906%_))
                           (let ((_g185088_ _%i184921%_) (_g185089_ '1))
                             (let ((_g185090_ (##fx+? _g185088_ _g185089_)))
                               (if _g185090_
                                   _g185090_
                                   (fx+ _g185088_ _g185089_))))
                           _%deleted184923%_))))))))))
  (define raw-table-ref/lock
    (lambda (_%tab184865%_ _%key184866%_ _%default184867%_)
      (let ((_%lock184869%_ (&raw-table-lock _%tab184865%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184874%_ ((_%spin184877%_ '0))
            (if (##fx= (##vector-cas! _%lock184869%_ '0 '1 '0) '0)
                (##vector-set! _%lock184869%_ '1 (current-thread))
                (if (##fx< _%spin184877%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184874%_ (##fx+ _%spin184877%_ '1)))
                    (let ((_%owner184883%_ (##vector-ref _%lock184869%_ '1)))
                      (if (eq? _%owner184883%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184883%_)
                              (let () (##thread-yield!) (_%again184874%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184889%_
               (raw-table-ref _%tab184865%_ _%key184866%_ _%default184867%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184869%_ '1 '#f)
              (##vector-cas! _%lock184869%_ '0 '0 '1)))
          _%$r184889%_))))
  (define raw-table-set!
    (lambda (_%tab184861%_ _%key184862%_ _%value184863%_)
      (if (##fx< (&raw-table-free _%tab184861%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab184861%_))
                  '4))
          (__raw-table-rehash! _%tab184861%_)
          '#!void)
      (__raw-table-set! _%tab184861%_ _%key184862%_ _%value184863%_)))
  (define raw-table-set!/lock
    (lambda (_%tab184832%_ _%key184833%_ _%value184834%_)
      (let ((_%lock184836%_ (&raw-table-lock _%tab184832%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184841%_ ((_%spin184844%_ '0))
            (if (##fx= (##vector-cas! _%lock184836%_ '0 '1 '0) '0)
                (##vector-set! _%lock184836%_ '1 (current-thread))
                (if (##fx< _%spin184844%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184841%_ (##fx+ _%spin184844%_ '1)))
                    (let ((_%owner184850%_ (##vector-ref _%lock184836%_ '1)))
                      (if (eq? _%owner184850%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184850%_)
                              (let () (##thread-yield!) (_%again184841%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184856%_
               (raw-table-set! _%tab184832%_ _%key184833%_ _%value184834%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184836%_ '1 '#f)
              (##vector-cas! _%lock184836%_ '0 '0 '1)))
          _%$r184856%_))))
  (define raw-table-update!
    (lambda (_%tab184827%_ _%key184828%_ _%update184829%_ _%default184830%_)
      (if (##fx< (&raw-table-free _%tab184827%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab184827%_))
                  '4))
          (__raw-table-rehash! _%tab184827%_)
          '#!void)
      (__raw-table-update!
       _%tab184827%_
       _%key184828%_
       _%update184829%_
       _%default184830%_)))
  (define raw-table-update!/lock
    (lambda (_%tab184797%_ _%key184798%_ _%update184799%_ _%default184800%_)
      (let ((_%lock184802%_ (&raw-table-lock _%tab184797%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184807%_ ((_%spin184810%_ '0))
            (if (##fx= (##vector-cas! _%lock184802%_ '0 '1 '0) '0)
                (##vector-set! _%lock184802%_ '1 (current-thread))
                (if (##fx< _%spin184810%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184807%_ (##fx+ _%spin184810%_ '1)))
                    (let ((_%owner184816%_ (##vector-ref _%lock184802%_ '1)))
                      (if (eq? _%owner184816%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184816%_)
                              (let () (##thread-yield!) (_%again184807%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184822%_
               (raw-table-update!
                _%tab184797%_
                _%key184798%_
                _%update184799%_
                _%default184800%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184802%_ '1 '#f)
              (##vector-cas! _%lock184802%_ '0 '0 '1)))
          _%$r184822%_))))
  (define raw-table-delete!
    (lambda (_%tab184754%_ _%key184755%_)
      (let ((_%table184757%_ (&raw-table-table _%tab184754%_))
            (_%seed184758%_ (&raw-table-seed _%tab184754%_))
            (_%hash184759%_ (&raw-table-hash _%tab184754%_))
            (_%test184760%_ (&raw-table-test _%tab184754%_)))
        (let* ((_%h184762%_
                (fxxor (_%hash184759%_ _%key184755%_) _%seed184758%_))
               (_%size184765%_ (vector-length _%table184757%_))
               (_%entries184768%_ (##fxquotient _%size184765%_ '2))
               (_%start184771%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184762%_ _%entries184768%_)
                 '1)))
          (let _%loop184775%_ ((_%probe184778%_ _%start184771%_)
                               (_%i184780%_ '1))
            (let ((_%k184783%_ (vector-ref _%table184757%_ _%probe184778%_)))
              (if (eq? _%k184783%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k184783%_ (macro-deleted-obj))
                      (_%loop184775%_
                       (let ((_%next-probe184788%_
                              (fx+ _%start184771%_
                                   _%i184780%_
                                   (let ((_g185094_ _%i184780%_)
                                         (_g185095_ _%i184780%_))
                                     (let ((_g185096_
                                            (##fx*? _g185094_ _g185095_)))
                                       (if _g185096_
                                           _g185096_
                                           (fx* _g185094_ _g185095_)))))))
                         (fxmodulo _%next-probe184788%_ _%size184765%_))
                       (let ((_g185097_ _%i184780%_) (_g185098_ '1))
                         (let ((_g185099_ (##fx+? _g185097_ _g185098_)))
                           (if _g185099_
                               _g185099_
                               (fx+ _g185097_ _g185098_)))))
                      (if (_%test184760%_ _%key184755%_ _%k184783%_)
                          (let ()
                            (vector-set!
                             _%table184757%_
                             _%probe184778%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table184757%_
                             (let ((_g185100_ _%probe184778%_) (_g185101_ '1))
                               (let ((_g185102_ (##fx+? _g185100_ _g185101_)))
                                 (if _g185102_
                                     _g185102_
                                     (fx+ _g185100_ _g185101_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab184754%_
                             (let ((_g185104_ (&raw-table-count _%tab184754%_))
                                   (_g185105_ '1))
                               (let ((_g185106_ (##fx-? _g185104_ _g185105_)))
                                 (if _g185106_
                                     _g185106_
                                     (fx- _g185104_ _g185105_))))))
                          (_%loop184775%_
                           (let ((_%next-probe184794%_
                                  (fx+ _%start184771%_
                                       _%i184780%_
                                       (let ((_g185107_ _%i184780%_)
                                             (_g185108_ _%i184780%_))
                                         (let ((_g185109_
                                                (##fx*? _g185107_ _g185108_)))
                                           (if _g185109_
                                               _g185109_
                                               (fx* _g185107_ _g185108_)))))))
                             (fxmodulo _%next-probe184794%_ _%size184765%_))
                           (let ((_g185110_ _%i184780%_) (_g185111_ '1))
                             (let ((_g185112_ (##fx+? _g185110_ _g185111_)))
                               (if _g185112_
                                   _g185112_
                                   (fx+ _g185110_ _g185111_))))))))))))))
  (define raw-table-delete!/lock
    (lambda (_%tab184726%_ _%key184727%_)
      (let ((_%lock184729%_ (&raw-table-lock _%tab184726%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184734%_ ((_%spin184737%_ '0))
            (if (##fx= (##vector-cas! _%lock184729%_ '0 '1 '0) '0)
                (##vector-set! _%lock184729%_ '1 (current-thread))
                (if (##fx< _%spin184737%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184734%_ (##fx+ _%spin184737%_ '1)))
                    (let ((_%owner184743%_ (##vector-ref _%lock184729%_ '1)))
                      (if (eq? _%owner184743%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184743%_)
                              (let () (##thread-yield!) (_%again184734%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184749%_ (raw-table-delete! _%tab184726%_ _%key184727%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184729%_ '1 '#f)
              (##vector-cas! _%lock184729%_ '0 '0 '1)))
          _%$r184749%_))))
  (define raw-table-for-each
    (lambda (_%tab184686%_ _%proc184687%_)
      (let* ((_%table184689%_ (&raw-table-table _%tab184686%_))
             (_%size184691%_ (vector-length _%table184689%_)))
        (let _%loop184694%_ ((_%i184696%_ '0))
          (let ((_%i184710%_ _%i184696%_))
            (if (##fx< _%i184710%_ _%size184691%_)
                (begin
                  (let ((_%key184722%_
                         (vector-ref _%table184689%_ _%i184710%_)))
                    (if (if (eq? _%key184722%_ (macro-unused-obj))
                            '#f
                            (not (eq? _%key184722%_ (macro-deleted-obj))))
                        (let ((_%value184724%_
                               (vector-ref
                                _%table184689%_
                                (##fx+ _%i184710%_ '1))))
                          (_%proc184687%_ _%key184722%_ _%value184724%_))
                        '#!void))
                  (_%loop184694%_ (##fx+ _%i184710%_ '2)))
                '#!void))))))
  (define raw-table-for-each/lock
    (lambda (_%tab184658%_ _%proc184659%_)
      (let ((_%lock184661%_ (&raw-table-lock _%tab184658%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184666%_ ((_%spin184669%_ '0))
            (if (##fx= (##vector-cas! _%lock184661%_ '0 '1 '0) '0)
                (##vector-set! _%lock184661%_ '1 (current-thread))
                (if (##fx< _%spin184669%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184666%_ (##fx+ _%spin184669%_ '1)))
                    (let ((_%owner184675%_ (##vector-ref _%lock184661%_ '1)))
                      (if (eq? _%owner184675%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184675%_)
                              (let () (##thread-yield!) (_%again184666%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184681%_ (raw-table-for-each _%tab184658%_ _%proc184659%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184661%_ '1 '#f)
              (##vector-cas! _%lock184661%_ '0 '0 '1)))
          _%$r184681%_))))
  (define raw-table-copy
    (lambda (_%tab184654%_)
      (let ((_%new-tab184656%_ (##structure-copy _%tab184654%_)))
        (&raw-table-table-set!
         _%new-tab184656%_
         (vector-copy (&raw-table-table _%tab184654%_)))
        (&raw-table-lock-set!
         _%new-tab184656%_
         (ensure-lock (if (&raw-table-lock _%tab184654%_) '#t '#f)))
        _%new-tab184656%_)))
  (define raw-table-copy/lock
    (lambda (_%tab184627%_)
      (let ((_%lock184629%_ (&raw-table-lock _%tab184627%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184634%_ ((_%spin184637%_ '0))
            (if (##fx= (##vector-cas! _%lock184629%_ '0 '1 '0) '0)
                (##vector-set! _%lock184629%_ '1 (current-thread))
                (if (##fx< _%spin184637%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184634%_ (##fx+ _%spin184637%_ '1)))
                    (let ((_%owner184643%_ (##vector-ref _%lock184629%_ '1)))
                      (if (eq? _%owner184643%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184643%_)
                              (let () (##thread-yield!) (_%again184634%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184649%_ (raw-table-copy _%tab184627%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184629%_ '1 '#f)
              (##vector-cas! _%lock184629%_ '0 '0 '1)))
          _%$r184649%_))))
  (define raw-table-new__%
    (lambda (_%tab184614%_ _%size-hint184615%_)
      (make-raw-table__%
       (if (eq? _%size-hint184615%_ '#t)
           (vector-length (&raw-table-table _%tab184614%_))
           _%size-hint184615%_)
       (&raw-table-hash _%tab184614%_)
       (&raw-table-test _%tab184614%_)
       (&raw-table-seed _%tab184614%_)
       (if (&raw-table-lock _%tab184614%_) '#t '#f))))
  (define raw-table-new__0
    (lambda (_%tab184620%_)
      (let ((_%size-hint184622%_ '#f))
        (raw-table-new__% _%tab184620%_ _%size-hint184622%_))))
  (define raw-table-new
    (lambda (_g185693_ #!optional (_g185694_ '#!missing-argument))
      (cond ((##eq? _g185694_ '#!missing-argument)
             (raw-table-new__0 _g185693_))
            (else (raw-table-new__% _g185693_ _g185694_)))))
  (define raw-table-clear!
    (lambda (_%tab184611%_)
      (vector-fill! (&raw-table-table _%tab184611%_) (macro-unused-obj))
      (&raw-table-count-set! _%tab184611%_ '0)
      (&raw-table-free-set!
       _%tab184611%_
       (##fxquotient (vector-length (&raw-table-table _%tab184611%_)) '2))))
  (define raw-table-clear!/lock
    (lambda (_%tab184584%_)
      (let ((_%lock184586%_ (&raw-table-lock _%tab184584%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184591%_ ((_%spin184594%_ '0))
            (if (##fx= (##vector-cas! _%lock184586%_ '0 '1 '0) '0)
                (##vector-set! _%lock184586%_ '1 (current-thread))
                (if (##fx< _%spin184594%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184591%_ (##fx+ _%spin184594%_ '1)))
                    (let ((_%owner184600%_ (##vector-ref _%lock184586%_ '1)))
                      (if (eq? _%owner184600%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184600%_)
                              (let () (##thread-yield!) (_%again184591%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184606%_ (raw-table-clear! _%tab184584%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184586%_ '1 '#f)
              (##vector-cas! _%lock184586%_ '0 '0 '1)))
          _%$r184606%_))))
  (define __raw-table-set!
    (lambda (_%tab184534%_ _%key184535%_ _%value184536%_)
      (let ((_%table184538%_ (&raw-table-table _%tab184534%_))
            (_%seed184539%_ (&raw-table-seed _%tab184534%_))
            (_%hash184540%_ (&raw-table-hash _%tab184534%_))
            (_%test184541%_ (&raw-table-test _%tab184534%_)))
        (let* ((_%h184543%_
                (fxxor (_%hash184540%_ _%key184535%_) _%seed184539%_))
               (_%size184546%_ (vector-length _%table184538%_))
               (_%entries184549%_ (##fxquotient _%size184546%_ '2))
               (_%start184552%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184543%_ _%entries184549%_)
                 '1)))
          (let _%loop184556%_ ((_%probe184559%_ _%start184552%_)
                               (_%i184561%_ '1)
                               (_%deleted184563%_ '#f))
            (let ((_%k184566%_ (vector-ref _%table184538%_ _%probe184559%_)))
              (if (eq? _%k184566%_ (macro-unused-obj))
                  (if _%deleted184563%_
                      (begin
                        (vector-set!
                         _%table184538%_
                         _%deleted184563%_
                         _%key184535%_)
                        (vector-set!
                         _%table184538%_
                         (fx+ _%deleted184563%_ '1)
                         _%value184536%_)
                        (&raw-table-count-set!
                         _%tab184534%_
                         (let ((_g185116_ (&raw-table-count _%tab184534%_))
                               (_g185117_ '1))
                           (let ((_g185118_ (##fx+? _g185116_ _g185117_)))
                             (if _g185118_
                                 _g185118_
                                 (fx+ _g185116_ _g185117_))))))
                      (begin
                        (vector-set!
                         _%table184538%_
                         _%probe184559%_
                         _%key184535%_)
                        (vector-set!
                         _%table184538%_
                         (let ((_g185119_ _%probe184559%_) (_g185120_ '1))
                           (let ((_g185121_ (##fx+? _g185119_ _g185120_)))
                             (if _g185121_
                                 _g185121_
                                 (fx+ _g185119_ _g185120_))))
                         _%value184536%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab184534%_
                           (let ((_g185123_ (&raw-table-free _%tab184534%_))
                                 (_g185124_ '1))
                             (let ((_g185125_ (##fx-? _g185123_ _g185124_)))
                               (if _g185125_
                                   _g185125_
                                   (fx- _g185123_ _g185124_)))))
                          (&raw-table-count-set!
                           _%tab184534%_
                           (let ((_g185127_ (&raw-table-count _%tab184534%_))
                                 (_g185128_ '1))
                             (let ((_g185129_ (##fx+? _g185127_ _g185128_)))
                               (if _g185129_
                                   _g185129_
                                   (fx+ _g185127_ _g185128_))))))))
                  (if (eq? _%k184566%_ (macro-deleted-obj))
                      (_%loop184556%_
                       (let ((_%next-probe184573%_
                              (fx+ _%start184552%_
                                   _%i184561%_
                                   (let ((_g185130_ _%i184561%_)
                                         (_g185131_ _%i184561%_))
                                     (let ((_g185132_
                                            (##fx*? _g185130_ _g185131_)))
                                       (if _g185132_
                                           _g185132_
                                           (fx* _g185130_ _g185131_)))))))
                         (fxmodulo _%next-probe184573%_ _%size184546%_))
                       (let ((_g185133_ _%i184561%_) (_g185134_ '1))
                         (let ((_g185135_ (##fx+? _g185133_ _g185134_)))
                           (if _g185135_ _g185135_ (fx+ _g185133_ _g185134_))))
                       (let ((_%$e184576%_ _%deleted184563%_))
                         (if _%$e184576%_ _%$e184576%_ _%probe184559%_)))
                      (if (_%test184541%_ _%key184535%_ _%k184566%_)
                          (let ()
                            (vector-set!
                             _%table184538%_
                             _%probe184559%_
                             _%key184535%_)
                            (vector-set!
                             _%table184538%_
                             (let ((_g185136_ _%probe184559%_) (_g185137_ '1))
                               (let ((_g185138_ (##fx+? _g185136_ _g185137_)))
                                 (if _g185138_
                                     _g185138_
                                     (fx+ _g185136_ _g185137_))))
                             _%value184536%_))
                          (_%loop184556%_
                           (let ((_%next-probe184581%_
                                  (fx+ _%start184552%_
                                       _%i184561%_
                                       (let ((_g185139_ _%i184561%_)
                                             (_g185140_ _%i184561%_))
                                         (let ((_g185141_
                                                (##fx*? _g185139_ _g185140_)))
                                           (if _g185141_
                                               _g185141_
                                               (fx* _g185139_ _g185140_)))))))
                             (fxmodulo _%next-probe184581%_ _%size184546%_))
                           (let ((_g185142_ _%i184561%_) (_g185143_ '1))
                             (let ((_g185144_ (##fx+? _g185142_ _g185143_)))
                               (if _g185144_
                                   _g185144_
                                   (fx+ _g185142_ _g185143_))))
                           _%deleted184563%_))))))))))
  (define __raw-table-update!
    (lambda (_%tab184473%_ _%key184474%_ _%update184475%_ _%default184476%_)
      (let ((_%table184478%_ (&raw-table-table _%tab184473%_))
            (_%seed184479%_ (&raw-table-seed _%tab184473%_))
            (_%hash184480%_ (&raw-table-hash _%tab184473%_))
            (_%test184481%_ (&raw-table-test _%tab184473%_)))
        (let* ((_%h184483%_
                (fxxor (_%hash184480%_ _%key184474%_) _%seed184479%_))
               (_%size184486%_ (vector-length _%table184478%_))
               (_%entries184489%_ (##fxquotient _%size184486%_ '2))
               (_%start184492%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184483%_ _%entries184489%_)
                 '1)))
          (let _%loop184496%_ ((_%probe184499%_ _%start184492%_)
                               (_%i184501%_ '1)
                               (_%deleted184503%_ '#f))
            (let ((_%k184506%_ (vector-ref _%table184478%_ _%probe184499%_)))
              (if (eq? _%k184506%_ (macro-unused-obj))
                  (let ((_%value184513%_ (_%update184475%_ _%default184476%_))
                        (_%slot184515%_
                         (let ((_%$e184510%_ _%deleted184503%_))
                           (if _%$e184510%_ _%$e184510%_ _%probe184499%_))))
                    (vector-set! _%table184478%_ _%slot184515%_ _%key184474%_)
                    (vector-set!
                     _%table184478%_
                     (fx+ _%slot184515%_ '1)
                     _%value184513%_)
                    (if _%deleted184503%_
                        (&raw-table-count-set!
                         _%tab184473%_
                         (let ((_g185147_ (&raw-table-count _%tab184473%_))
                               (_g185148_ '1))
                           (let ((_g185149_ (##fx+? _g185147_ _g185148_)))
                             (if _g185149_
                                 _g185149_
                                 (fx+ _g185147_ _g185148_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab184473%_
                           (let ((_g185151_ (&raw-table-free _%tab184473%_))
                                 (_g185152_ '1))
                             (let ((_g185153_ (##fx-? _g185151_ _g185152_)))
                               (if _g185153_
                                   _g185153_
                                   (fx- _g185151_ _g185152_)))))
                          (&raw-table-count-set!
                           _%tab184473%_
                           (let ((_g185155_ (&raw-table-count _%tab184473%_))
                                 (_g185156_ '1))
                             (let ((_g185157_ (##fx+? _g185155_ _g185156_)))
                               (if _g185157_
                                   _g185157_
                                   (fx+ _g185155_ _g185156_))))))))
                  (if (eq? _%k184506%_ (macro-deleted-obj))
                      (_%loop184496%_
                       (let ((_%next-probe184521%_
                              (fx+ _%start184492%_
                                   _%i184501%_
                                   (let ((_g185158_ _%i184501%_)
                                         (_g185159_ _%i184501%_))
                                     (let ((_g185160_
                                            (##fx*? _g185158_ _g185159_)))
                                       (if _g185160_
                                           _g185160_
                                           (fx* _g185158_ _g185159_)))))))
                         (fxmodulo _%next-probe184521%_ _%size184486%_))
                       (let ((_g185161_ _%i184501%_) (_g185162_ '1))
                         (let ((_g185163_ (##fx+? _g185161_ _g185162_)))
                           (if _g185163_ _g185163_ (fx+ _g185161_ _g185162_))))
                       (let ((_%$e184524%_ _%deleted184503%_))
                         (if _%$e184524%_ _%$e184524%_ _%probe184499%_)))
                      (if (_%test184481%_ _%key184474%_ _%k184506%_)
                          (let ((_%value184528%_
                                 (_%update184475%_
                                  (vector-ref
                                   _%table184478%_
                                   (let ((_g185164_ _%probe184499%_)
                                         (_g185165_ '1))
                                     (let ((_g185166_
                                            (##fx+? _g185164_ _g185165_)))
                                       (if _g185166_
                                           _g185166_
                                           (fx+ _g185164_ _g185165_))))))))
                            (vector-set!
                             _%table184478%_
                             _%probe184499%_
                             _%key184474%_)
                            (vector-set!
                             _%table184478%_
                             (let ((_g185167_ _%probe184499%_) (_g185168_ '1))
                               (let ((_g185169_ (##fx+? _g185167_ _g185168_)))
                                 (if _g185169_
                                     _g185169_
                                     (fx+ _g185167_ _g185168_))))
                             _%value184528%_))
                          (_%loop184496%_
                           (let ((_%next-probe184531%_
                                  (fx+ _%start184492%_
                                       _%i184501%_
                                       (let ((_g185170_ _%i184501%_)
                                             (_g185171_ _%i184501%_))
                                         (let ((_g185172_
                                                (##fx*? _g185170_ _g185171_)))
                                           (if _g185172_
                                               _g185172_
                                               (fx* _g185170_ _g185171_)))))))
                             (fxmodulo _%next-probe184531%_ _%size184486%_))
                           (let ((_g185173_ _%i184501%_) (_g185174_ '1))
                             (let ((_g185175_ (##fx+? _g185173_ _g185174_)))
                               (if _g185175_
                                   _g185175_
                                   (fx+ _g185173_ _g185174_))))
                           _%deleted184503%_))))))))))
  (define __raw-table-rehash!
    (lambda (_%tab184428%_)
      (let* ((_%old-table184430%_ (&raw-table-table _%tab184428%_))
             (_%old-size184432%_ (vector-length _%old-table184430%_))
             (_%new-size184434%_
              (if (##fx< (&raw-table-count _%tab184428%_)
                         (##fxquotient _%old-size184432%_ '4))
                  (vector-length _%old-table184430%_)
                  (let ((_g185177_ '2)
                        (_g185178_ (vector-length _%old-table184430%_)))
                    (let ((_g185179_ (##fx*? _g185177_ _g185178_)))
                      (if _g185179_ _g185179_ (fx* _g185177_ _g185178_))))))
             (_%new-table184436%_
              (##make-vector _%new-size184434%_ (macro-unused-obj))))
        (&raw-table-table-set! _%tab184428%_ _%new-table184436%_)
        (&raw-table-count-set! _%tab184428%_ '0)
        (&raw-table-free-set!
         _%tab184428%_
         (##fxquotient _%new-size184434%_ '2))
        (let _%lp184439%_ ((_%i184441%_ '0))
          (let ((_%i184457%_ _%i184441%_))
            (if (##fx< _%i184457%_ _%old-size184432%_)
                (begin
                  (let ((_%key184469%_
                         (vector-ref _%old-table184430%_ _%i184457%_)))
                    (if (if (eq? _%key184469%_ (macro-unused-obj))
                            '#f
                            (not (eq? _%key184469%_ (macro-deleted-obj))))
                        (let ((_%value184471%_
                               (vector-ref
                                _%old-table184430%_
                                (##fx+ _%i184457%_ '1))))
                          (__raw-table-set!
                           _%tab184428%_
                           _%key184469%_
                           _%value184471%_))
                        '#!void))
                  (_%lp184439%_ (##fx+ _%i184457%_ '2)))
                '#!void))))))
  (define eq-hash
    (lambda (_%obj184420%_)
      (let ((_%t184422%_ (##type _%obj184420%_)))
        (if (##fx= (fxand _%t184422%_ '1) '0)
            (fxand (##type-cast _%obj184420%_ (macro-type-fixnum))
                   (macro-max-fixnum32))
            (if (symbolic? _%obj184420%_)
                (##symbol-hash _%obj184420%_)
                (if (procedure? _%obj184420%_)
                    (procedure-hash _%obj184420%_)
                    (fxand (__object->eq-hash _%obj184420%_)
                           (macro-max-fixnum32))))))))
  (define procedure-hash
    (lambda (_%obj184416%_)
      (let ((_%h184418%_
             (if (##closure? _%obj184416%_)
                 (__object->eq-hash _%obj184416%_)
                 (##type-cast _%obj184416%_ '0))))
        (fxand _%h184418%_ (macro-max-fixnum32)))))
  (define __eq-hash (lambda (_%obj184414%_) (__object->eq-hash _%obj184414%_)))
  (define eqv-hash
    (lambda (_%obj184404%_)
      (letrec ((_%combine184406%_
                (lambda (_%a184411%_ _%b184412%_)
                  (fxand (let ((_g185181_
                                (fx+ _%a184411%_
                                     (fxarithmetic-shift-left _%b184412%_ '1)))
                               (_g185182_ '331804471))
                           (let ((_g185183_ (##fx*? _g185181_ _g185182_)))
                             (if _g185183_
                                 _g185183_
                                 (fx* _g185181_ _g185182_))))
                         (macro-max-fixnum32))))
               (_%hash184407%_
                (lambda (_%obj184409%_)
                  (macro-number-dispatch
                   _%obj184409%_
                   (eq-hash _%obj184409%_)
                   (fxand _%obj184409%_ (macro-max-fixnum32))
                   (modulo _%obj184409%_ '331804481)
                   (_%combine184406%_
                    (_%hash184407%_ (macro-ratnum-numerator _%obj184409%_))
                    (_%hash184407%_ (macro-ratnum-denominator _%obj184409%_)))
                   (_%combine184406%_
                    (##u16vector-ref _%obj184409%_ '0)
                    (_%combine184406%_
                     (##u16vector-ref _%obj184409%_ '1)
                     (_%combine184406%_
                      (##u16vector-ref _%obj184409%_ '2)
                      (##u16vector-ref _%obj184409%_ '3))))
                   (_%combine184406%_
                    (_%hash184407%_ (macro-cpxnum-real _%obj184409%_))
                    (_%hash184407%_ (macro-cpxnum-imag _%obj184409%_)))))))
        (_%hash184407%_ _%obj184404%_))))
  (define symbolic?
    (lambda (_%obj184399%_)
      (let ((_%$e184401%_ (symbol? _%obj184399%_)))
        (if _%$e184401%_ _%$e184401%_ (keyword? _%obj184399%_)))))
  (define symbolic-hash (lambda (_%obj184397%_) (##symbol-hash _%obj184397%_)))
  (define string-hash (lambda (_%obj184395%_) (##string=?-hash _%obj184395%_)))
  (define immediate-hash
    (lambda (_%obj184393%_) (##type-cast _%obj184393%_ (macro-type-fixnum))))
  (define make-eq-table__%
    (lambda (_%size-hint184375%_ _%seed184376%_)
      (make-raw-table__1 _%size-hint184375%_ eq-hash eq? _%seed184376%_)))
  (define make-eq-table__0
    (lambda ()
      (let* ((_%size-hint184382%_ '#f) (_%seed184384%_ '0))
        (make-eq-table__% _%size-hint184382%_ _%seed184384%_))))
  (define make-eq-table__1
    (lambda (_%size-hint184386%_)
      (let ((_%seed184388%_ '0))
        (make-eq-table__% _%size-hint184386%_ _%seed184388%_))))
  (define make-eq-table
    (lambda (#!optional
             (_g185695_ '#!missing-argument)
             (_g185696_ '#!missing-argument))
      (cond ((##eq? _g185695_ '#!missing-argument) (make-eq-table__0))
            ((##eq? _g185696_ '#!missing-argument)
             (make-eq-table__1 _g185695_))
            (else (make-eq-table__% _g185695_ _g185696_)))))
  (define make-eq-table/lock__%
    (lambda (_%size-hint184355%_ _%seed184357%_)
      (make-raw-table/lock__% _%size-hint184355%_ eq-hash eq? _%seed184357%_)))
  (define make-eq-table/lock__0
    (lambda ()
      (let* ((_%size-hint184363%_ '#f) (_%seed184365%_ '0))
        (make-eq-table/lock__% _%size-hint184363%_ _%seed184365%_))))
  (define make-eq-table/lock__1
    (lambda (_%size-hint184367%_)
      (let ((_%seed184369%_ '0))
        (make-eq-table/lock__% _%size-hint184367%_ _%seed184369%_))))
  (define make-eq-table/lock
    (lambda (#!optional
             (_g185697_ '#!missing-argument)
             (_g185698_ '#!missing-argument))
      (cond ((##eq? _g185697_ '#!missing-argument) (make-eq-table/lock__0))
            ((##eq? _g185698_ '#!missing-argument)
             (make-eq-table/lock__1 _g185697_))
            (else (make-eq-table/lock__% _g185697_ _g185698_)))))
  (define eq-table-ref
    (lambda (_%tab184308%_ _%key184309%_ _%default184310%_)
      (let ((_%table184312%_ (&raw-table-table _%tab184308%_))
            (_%seed184313%_ (&raw-table-seed _%tab184308%_)))
        (let* ((_%h184315%_ (fxxor (eq-hash _%key184309%_) _%seed184313%_))
               (_%size184318%_ (vector-length _%table184312%_))
               (_%entries184321%_ (##fxquotient _%size184318%_ '2))
               (_%start184324%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184315%_ _%entries184321%_)
                 '1)))
          (let _%loop184328%_ ((_%probe184331%_ _%start184324%_)
                               (_%i184333%_ '1)
                               (_%deleted184335%_ '#f))
            (let ((_%k184338%_ (vector-ref _%table184312%_ _%probe184331%_)))
              (if (eq? _%k184338%_ (macro-unused-obj))
                  _%default184310%_
                  (if (eq? _%k184338%_ (macro-deleted-obj))
                      (_%loop184328%_
                       (let ((_%next-probe184343%_
                              (fx+ _%start184324%_
                                   _%i184333%_
                                   (let ((_g185185_ _%i184333%_)
                                         (_g185186_ _%i184333%_))
                                     (let ((_g185187_
                                            (##fx*? _g185185_ _g185186_)))
                                       (if _g185187_
                                           _g185187_
                                           (fx* _g185185_ _g185186_)))))))
                         (fxmodulo _%next-probe184343%_ _%size184318%_))
                       (let ((_g185188_ _%i184333%_) (_g185189_ '1))
                         (let ((_g185190_ (##fx+? _g185188_ _g185189_)))
                           (if _g185190_ _g185190_ (fx+ _g185188_ _g185189_))))
                       (let ((_%$e184346%_ _%deleted184335%_))
                         (if _%$e184346%_ _%$e184346%_ _%probe184331%_)))
                      (if (eq? _%key184309%_ _%k184338%_)
                          (vector-ref
                           _%table184312%_
                           (let ((_g185191_ _%probe184331%_) (_g185192_ '1))
                             (let ((_g185193_ (##fx+? _g185191_ _g185192_)))
                               (if _g185193_
                                   _g185193_
                                   (fx+ _g185191_ _g185192_)))))
                          (_%loop184328%_
                           (let ((_%next-probe184351%_
                                  (fx+ _%start184324%_
                                       _%i184333%_
                                       (let ((_g185194_ _%i184333%_)
                                             (_g185195_ _%i184333%_))
                                         (let ((_g185196_
                                                (##fx*? _g185194_ _g185195_)))
                                           (if _g185196_
                                               _g185196_
                                               (fx* _g185194_ _g185195_)))))))
                             (fxmodulo _%next-probe184351%_ _%size184318%_))
                           (let ((_g185197_ _%i184333%_) (_g185198_ '1))
                             (let ((_g185199_ (##fx+? _g185197_ _g185198_)))
                               (if _g185199_
                                   _g185199_
                                   (fx+ _g185197_ _g185198_))))
                           _%deleted184335%_))))))))))
  (define eq-table-ref/lock
    (lambda (_%tab184279%_ _%key184280%_ _%default184281%_)
      (let ((_%lock184283%_ (&raw-table-lock _%tab184279%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184288%_ ((_%spin184291%_ '0))
            (if (##fx= (##vector-cas! _%lock184283%_ '0 '1 '0) '0)
                (##vector-set! _%lock184283%_ '1 (current-thread))
                (if (##fx< _%spin184291%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184288%_ (##fx+ _%spin184291%_ '1)))
                    (let ((_%owner184297%_ (##vector-ref _%lock184283%_ '1)))
                      (if (eq? _%owner184297%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184297%_)
                              (let () (##thread-yield!) (_%again184288%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184303%_
               (eq-table-ref _%tab184279%_ _%key184280%_ _%default184281%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184283%_ '1 '#f)
              (##vector-cas! _%lock184283%_ '0 '0 '1)))
          _%$r184303%_))))
  (define __eq-table-set!
    (lambda (_%tab184231%_ _%key184232%_ _%value184233%_)
      (let ((_%table184235%_ (&raw-table-table _%tab184231%_))
            (_%seed184236%_ (&raw-table-seed _%tab184231%_)))
        (let* ((_%h184238%_ (fxxor (eq-hash _%key184232%_) _%seed184236%_))
               (_%size184241%_ (vector-length _%table184235%_))
               (_%entries184244%_ (##fxquotient _%size184241%_ '2))
               (_%start184247%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184238%_ _%entries184244%_)
                 '1)))
          (let _%loop184251%_ ((_%probe184254%_ _%start184247%_)
                               (_%i184256%_ '1)
                               (_%deleted184258%_ '#f))
            (let ((_%k184261%_ (vector-ref _%table184235%_ _%probe184254%_)))
              (if (eq? _%k184261%_ (macro-unused-obj))
                  (if _%deleted184258%_
                      (begin
                        (vector-set!
                         _%table184235%_
                         _%deleted184258%_
                         _%key184232%_)
                        (vector-set!
                         _%table184235%_
                         (fx+ _%deleted184258%_ '1)
                         _%value184233%_)
                        (&raw-table-count-set!
                         _%tab184231%_
                         (let ((_g185202_ (&raw-table-count _%tab184231%_))
                               (_g185203_ '1))
                           (let ((_g185204_ (##fx+? _g185202_ _g185203_)))
                             (if _g185204_
                                 _g185204_
                                 (fx+ _g185202_ _g185203_))))))
                      (begin
                        (vector-set!
                         _%table184235%_
                         _%probe184254%_
                         _%key184232%_)
                        (vector-set!
                         _%table184235%_
                         (let ((_g185205_ _%probe184254%_) (_g185206_ '1))
                           (let ((_g185207_ (##fx+? _g185205_ _g185206_)))
                             (if _g185207_
                                 _g185207_
                                 (fx+ _g185205_ _g185206_))))
                         _%value184233%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab184231%_
                           (let ((_g185209_ (&raw-table-free _%tab184231%_))
                                 (_g185210_ '1))
                             (let ((_g185211_ (##fx-? _g185209_ _g185210_)))
                               (if _g185211_
                                   _g185211_
                                   (fx- _g185209_ _g185210_)))))
                          (&raw-table-count-set!
                           _%tab184231%_
                           (let ((_g185213_ (&raw-table-count _%tab184231%_))
                                 (_g185214_ '1))
                             (let ((_g185215_ (##fx+? _g185213_ _g185214_)))
                               (if _g185215_
                                   _g185215_
                                   (fx+ _g185213_ _g185214_))))))))
                  (if (eq? _%k184261%_ (macro-deleted-obj))
                      (_%loop184251%_
                       (let ((_%next-probe184268%_
                              (fx+ _%start184247%_
                                   _%i184256%_
                                   (let ((_g185216_ _%i184256%_)
                                         (_g185217_ _%i184256%_))
                                     (let ((_g185218_
                                            (##fx*? _g185216_ _g185217_)))
                                       (if _g185218_
                                           _g185218_
                                           (fx* _g185216_ _g185217_)))))))
                         (fxmodulo _%next-probe184268%_ _%size184241%_))
                       (let ((_g185219_ _%i184256%_) (_g185220_ '1))
                         (let ((_g185221_ (##fx+? _g185219_ _g185220_)))
                           (if _g185221_ _g185221_ (fx+ _g185219_ _g185220_))))
                       (let ((_%$e184271%_ _%deleted184258%_))
                         (if _%$e184271%_ _%$e184271%_ _%probe184254%_)))
                      (if (eq? _%key184232%_ _%k184261%_)
                          (let ()
                            (vector-set!
                             _%table184235%_
                             _%probe184254%_
                             _%key184232%_)
                            (vector-set!
                             _%table184235%_
                             (let ((_g185222_ _%probe184254%_) (_g185223_ '1))
                               (let ((_g185224_ (##fx+? _g185222_ _g185223_)))
                                 (if _g185224_
                                     _g185224_
                                     (fx+ _g185222_ _g185223_))))
                             _%value184233%_))
                          (_%loop184251%_
                           (let ((_%next-probe184276%_
                                  (fx+ _%start184247%_
                                       _%i184256%_
                                       (let ((_g185225_ _%i184256%_)
                                             (_g185226_ _%i184256%_))
                                         (let ((_g185227_
                                                (##fx*? _g185225_ _g185226_)))
                                           (if _g185227_
                                               _g185227_
                                               (fx* _g185225_ _g185226_)))))))
                             (fxmodulo _%next-probe184276%_ _%size184241%_))
                           (let ((_g185228_ _%i184256%_) (_g185229_ '1))
                             (let ((_g185230_ (##fx+? _g185228_ _g185229_)))
                               (if _g185230_
                                   _g185230_
                                   (fx+ _g185228_ _g185229_))))
                           _%deleted184258%_))))))))))
  (define eq-table-set!
    (lambda (_%tab184227%_ _%key184228%_ _%value184229%_)
      (if (##fx< (&raw-table-free _%tab184227%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab184227%_))
                  '4))
          (__raw-table-rehash! _%tab184227%_)
          '#!void)
      (__eq-table-set! _%tab184227%_ _%key184228%_ _%value184229%_)))
  (define eq-table-set!/lock
    (lambda (_%tab184197%_ _%key184198%_ _%value184199%_)
      (let ((_%lock184202%_ (&raw-table-lock _%tab184197%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184207%_ ((_%spin184210%_ '0))
            (if (##fx= (##vector-cas! _%lock184202%_ '0 '1 '0) '0)
                (##vector-set! _%lock184202%_ '1 (current-thread))
                (if (##fx< _%spin184210%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184207%_ (##fx+ _%spin184210%_ '1)))
                    (let ((_%owner184216%_ (##vector-ref _%lock184202%_ '1)))
                      (if (eq? _%owner184216%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184216%_)
                              (let () (##thread-yield!) (_%again184207%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184222%_
               (eq-table-set! _%tab184197%_ _%key184198%_ _%value184199%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184202%_ '1 '#f)
              (##vector-cas! _%lock184202%_ '0 '0 '1)))
          _%$r184222%_))))
  (define __eq-table-update!
    (lambda (_%tab184138%_
             _%key184139%_
             _%eq-table-update!184140%_
             _%default184141%_)
      (let ((_%table184143%_ (&raw-table-table _%tab184138%_))
            (_%seed184144%_ (&raw-table-seed _%tab184138%_)))
        (let* ((_%h184146%_ (fxxor (eq-hash _%key184139%_) _%seed184144%_))
               (_%size184149%_ (vector-length _%table184143%_))
               (_%entries184152%_ (##fxquotient _%size184149%_ '2))
               (_%start184155%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184146%_ _%entries184152%_)
                 '1)))
          (let _%loop184159%_ ((_%probe184162%_ _%start184155%_)
                               (_%i184164%_ '1)
                               (_%deleted184166%_ '#f))
            (let ((_%k184169%_ (vector-ref _%table184143%_ _%probe184162%_)))
              (if (eq? _%k184169%_ (macro-unused-obj))
                  (let ((_%value184176%_
                         (_%eq-table-update!184140%_ _%default184141%_))
                        (_%slot184178%_
                         (let ((_%$e184173%_ _%deleted184166%_))
                           (if _%$e184173%_ _%$e184173%_ _%probe184162%_))))
                    (vector-set! _%table184143%_ _%slot184178%_ _%key184139%_)
                    (vector-set!
                     _%table184143%_
                     (fx+ _%slot184178%_ '1)
                     _%value184176%_)
                    (if _%deleted184166%_
                        (&raw-table-count-set!
                         _%tab184138%_
                         (let ((_g185234_ (&raw-table-count _%tab184138%_))
                               (_g185235_ '1))
                           (let ((_g185236_ (##fx+? _g185234_ _g185235_)))
                             (if _g185236_
                                 _g185236_
                                 (fx+ _g185234_ _g185235_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab184138%_
                           (let ((_g185238_ (&raw-table-free _%tab184138%_))
                                 (_g185239_ '1))
                             (let ((_g185240_ (##fx-? _g185238_ _g185239_)))
                               (if _g185240_
                                   _g185240_
                                   (fx- _g185238_ _g185239_)))))
                          (&raw-table-count-set!
                           _%tab184138%_
                           (let ((_g185242_ (&raw-table-count _%tab184138%_))
                                 (_g185243_ '1))
                             (let ((_g185244_ (##fx+? _g185242_ _g185243_)))
                               (if _g185244_
                                   _g185244_
                                   (fx+ _g185242_ _g185243_))))))))
                  (if (eq? _%k184169%_ (macro-deleted-obj))
                      (_%loop184159%_
                       (let ((_%next-probe184184%_
                              (fx+ _%start184155%_
                                   _%i184164%_
                                   (let ((_g185245_ _%i184164%_)
                                         (_g185246_ _%i184164%_))
                                     (let ((_g185247_
                                            (##fx*? _g185245_ _g185246_)))
                                       (if _g185247_
                                           _g185247_
                                           (fx* _g185245_ _g185246_)))))))
                         (fxmodulo _%next-probe184184%_ _%size184149%_))
                       (let ((_g185248_ _%i184164%_) (_g185249_ '1))
                         (let ((_g185250_ (##fx+? _g185248_ _g185249_)))
                           (if _g185250_ _g185250_ (fx+ _g185248_ _g185249_))))
                       (let ((_%$e184187%_ _%deleted184166%_))
                         (if _%$e184187%_ _%$e184187%_ _%probe184162%_)))
                      (if (eq? _%key184139%_ _%k184169%_)
                          (let ((_%value184191%_
                                 (_%eq-table-update!184140%_
                                  (vector-ref
                                   _%table184143%_
                                   (let ((_g185251_ _%probe184162%_)
                                         (_g185252_ '1))
                                     (let ((_g185253_
                                            (##fx+? _g185251_ _g185252_)))
                                       (if _g185253_
                                           _g185253_
                                           (fx+ _g185251_ _g185252_))))))))
                            (vector-set!
                             _%table184143%_
                             _%probe184162%_
                             _%key184139%_)
                            (vector-set!
                             _%table184143%_
                             (let ((_g185254_ _%probe184162%_) (_g185255_ '1))
                               (let ((_g185256_ (##fx+? _g185254_ _g185255_)))
                                 (if _g185256_
                                     _g185256_
                                     (fx+ _g185254_ _g185255_))))
                             _%value184191%_))
                          (_%loop184159%_
                           (let ((_%next-probe184194%_
                                  (fx+ _%start184155%_
                                       _%i184164%_
                                       (let ((_g185257_ _%i184164%_)
                                             (_g185258_ _%i184164%_))
                                         (let ((_g185259_
                                                (##fx*? _g185257_ _g185258_)))
                                           (if _g185259_
                                               _g185259_
                                               (fx* _g185257_ _g185258_)))))))
                             (fxmodulo _%next-probe184194%_ _%size184149%_))
                           (let ((_g185260_ _%i184164%_) (_g185261_ '1))
                             (let ((_g185262_ (##fx+? _g185260_ _g185261_)))
                               (if _g185262_
                                   _g185262_
                                   (fx+ _g185260_ _g185261_))))
                           _%deleted184166%_))))))))))
  (define eq-table-update!
    (lambda (_%tab184133%_
             _%key184134%_
             _%eq-table-update!184135%_
             _%default184136%_)
      (if (##fx< (&raw-table-free _%tab184133%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab184133%_))
                  '4))
          (__raw-table-rehash! _%tab184133%_)
          '#!void)
      (__eq-table-update!
       _%tab184133%_
       _%key184134%_
       _%eq-table-update!184135%_
       _%default184136%_)))
  (define eq-table-update!/lock
    (lambda (_%tab184102%_
             _%key184103%_
             _%eq-table-update!184104%_
             _%default184105%_)
      (let ((_%lock184108%_ (&raw-table-lock _%tab184102%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184113%_ ((_%spin184116%_ '0))
            (if (##fx= (##vector-cas! _%lock184108%_ '0 '1 '0) '0)
                (##vector-set! _%lock184108%_ '1 (current-thread))
                (if (##fx< _%spin184116%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184113%_ (##fx+ _%spin184116%_ '1)))
                    (let ((_%owner184122%_ (##vector-ref _%lock184108%_ '1)))
                      (if (eq? _%owner184122%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184122%_)
                              (let () (##thread-yield!) (_%again184113%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184128%_
               (_%eq-table-update!184104%_
                _%tab184102%_
                _%key184103%_
                _%eq-table-update!184104%_
                _%default184105%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184108%_ '1 '#f)
              (##vector-cas! _%lock184108%_ '0 '0 '1)))
          _%$r184128%_))))
  (define eq-table-delete!
    (lambda (_%tab184059%_ _%key184060%_)
      (let ((_%table184062%_ (&raw-table-table _%tab184059%_))
            (_%seed184064%_ (&raw-table-seed _%tab184059%_)))
        (let* ((_%h184067%_ (fxxor (eq-hash _%key184060%_) _%seed184064%_))
               (_%size184070%_ (vector-length _%table184062%_))
               (_%entries184073%_ (##fxquotient _%size184070%_ '2))
               (_%start184076%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184067%_ _%entries184073%_)
                 '1)))
          (let _%loop184080%_ ((_%probe184083%_ _%start184076%_)
                               (_%i184085%_ '1))
            (let ((_%k184088%_ (vector-ref _%table184062%_ _%probe184083%_)))
              (if (eq? _%k184088%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k184088%_ (macro-deleted-obj))
                      (_%loop184080%_
                       (let ((_%next-probe184093%_
                              (fx+ _%start184076%_
                                   _%i184085%_
                                   (let ((_g185265_ _%i184085%_)
                                         (_g185266_ _%i184085%_))
                                     (let ((_g185267_
                                            (##fx*? _g185265_ _g185266_)))
                                       (if _g185267_
                                           _g185267_
                                           (fx* _g185265_ _g185266_)))))))
                         (fxmodulo _%next-probe184093%_ _%size184070%_))
                       (let ((_g185268_ _%i184085%_) (_g185269_ '1))
                         (let ((_g185270_ (##fx+? _g185268_ _g185269_)))
                           (if _g185270_
                               _g185270_
                               (fx+ _g185268_ _g185269_)))))
                      (if (eq? _%key184060%_ _%k184088%_)
                          (let ()
                            (vector-set!
                             _%table184062%_
                             _%probe184083%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table184062%_
                             (let ((_g185271_ _%probe184083%_) (_g185272_ '1))
                               (let ((_g185273_ (##fx+? _g185271_ _g185272_)))
                                 (if _g185273_
                                     _g185273_
                                     (fx+ _g185271_ _g185272_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab184059%_
                             (let ((_g185275_ (&raw-table-count _%tab184059%_))
                                   (_g185276_ '1))
                               (let ((_g185277_ (##fx-? _g185275_ _g185276_)))
                                 (if _g185277_
                                     _g185277_
                                     (fx- _g185275_ _g185276_))))))
                          (_%loop184080%_
                           (let ((_%next-probe184099%_
                                  (fx+ _%start184076%_
                                       _%i184085%_
                                       (let ((_g185278_ _%i184085%_)
                                             (_g185279_ _%i184085%_))
                                         (let ((_g185280_
                                                (##fx*? _g185278_ _g185279_)))
                                           (if _g185280_
                                               _g185280_
                                               (fx* _g185278_ _g185279_)))))))
                             (fxmodulo _%next-probe184099%_ _%size184070%_))
                           (let ((_g185281_ _%i184085%_) (_g185282_ '1))
                             (let ((_g185283_ (##fx+? _g185281_ _g185282_)))
                               (if _g185283_
                                   _g185283_
                                   (fx+ _g185281_ _g185282_))))))))))))))
  (define eq-table-delete!/lock
    (lambda (_%tab184029%_ _%key184031%_)
      (let ((_%lock184034%_ (&raw-table-lock _%tab184029%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184039%_ ((_%spin184042%_ '0))
            (if (##fx= (##vector-cas! _%lock184034%_ '0 '1 '0) '0)
                (##vector-set! _%lock184034%_ '1 (current-thread))
                (if (##fx< _%spin184042%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184039%_ (##fx+ _%spin184042%_ '1)))
                    (let ((_%owner184048%_ (##vector-ref _%lock184034%_ '1)))
                      (if (eq? _%owner184048%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184048%_)
                              (let () (##thread-yield!) (_%again184039%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184054%_ (eq-table-delete! _%tab184029%_ _%key184031%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184034%_ '1 '#f)
              (##vector-cas! _%lock184034%_ '0 '0 '1)))
          _%$r184054%_))))
  (define make-eqv-table__%
    (lambda (_%size-hint184011%_ _%seed184012%_)
      (make-raw-table__1 _%size-hint184011%_ eqv-hash eqv? _%seed184012%_)))
  (define make-eqv-table__0
    (lambda ()
      (let* ((_%size-hint184018%_ '#f) (_%seed184020%_ '0))
        (make-eqv-table__% _%size-hint184018%_ _%seed184020%_))))
  (define make-eqv-table__1
    (lambda (_%size-hint184022%_)
      (let ((_%seed184024%_ '0))
        (make-eqv-table__% _%size-hint184022%_ _%seed184024%_))))
  (define make-eqv-table
    (lambda (#!optional
             (_g185699_ '#!missing-argument)
             (_g185700_ '#!missing-argument))
      (cond ((##eq? _g185699_ '#!missing-argument) (make-eqv-table__0))
            ((##eq? _g185700_ '#!missing-argument)
             (make-eqv-table__1 _g185699_))
            (else (make-eqv-table__% _g185699_ _g185700_)))))
  (define make-eqv-table/lock__%
    (lambda (_%size-hint183991%_ _%seed183993%_)
      (make-raw-table/lock__%
       _%size-hint183991%_
       eqv-hash
       eqv?
       _%seed183993%_)))
  (define make-eqv-table/lock__0
    (lambda ()
      (let* ((_%size-hint183999%_ '#f) (_%seed184001%_ '0))
        (make-eqv-table/lock__% _%size-hint183999%_ _%seed184001%_))))
  (define make-eqv-table/lock__1
    (lambda (_%size-hint184003%_)
      (let ((_%seed184005%_ '0))
        (make-eqv-table/lock__% _%size-hint184003%_ _%seed184005%_))))
  (define make-eqv-table/lock
    (lambda (#!optional
             (_g185701_ '#!missing-argument)
             (_g185702_ '#!missing-argument))
      (cond ((##eq? _g185701_ '#!missing-argument) (make-eqv-table/lock__0))
            ((##eq? _g185702_ '#!missing-argument)
             (make-eqv-table/lock__1 _g185701_))
            (else (make-eqv-table/lock__% _g185701_ _g185702_)))))
  (define eqv-table-ref
    (lambda (_%tab183944%_ _%key183945%_ _%default183946%_)
      (let ((_%table183948%_ (&raw-table-table _%tab183944%_))
            (_%seed183949%_ (&raw-table-seed _%tab183944%_)))
        (let* ((_%h183951%_ (fxxor (eqv-hash _%key183945%_) _%seed183949%_))
               (_%size183954%_ (vector-length _%table183948%_))
               (_%entries183957%_ (##fxquotient _%size183954%_ '2))
               (_%start183960%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183951%_ _%entries183957%_)
                 '1)))
          (let _%loop183964%_ ((_%probe183967%_ _%start183960%_)
                               (_%i183969%_ '1)
                               (_%deleted183971%_ '#f))
            (let ((_%k183974%_ (vector-ref _%table183948%_ _%probe183967%_)))
              (if (eq? _%k183974%_ (macro-unused-obj))
                  _%default183946%_
                  (if (eq? _%k183974%_ (macro-deleted-obj))
                      (_%loop183964%_
                       (let ((_%next-probe183979%_
                              (fx+ _%start183960%_
                                   _%i183969%_
                                   (let ((_g185285_ _%i183969%_)
                                         (_g185286_ _%i183969%_))
                                     (let ((_g185287_
                                            (##fx*? _g185285_ _g185286_)))
                                       (if _g185287_
                                           _g185287_
                                           (fx* _g185285_ _g185286_)))))))
                         (fxmodulo _%next-probe183979%_ _%size183954%_))
                       (let ((_g185288_ _%i183969%_) (_g185289_ '1))
                         (let ((_g185290_ (##fx+? _g185288_ _g185289_)))
                           (if _g185290_ _g185290_ (fx+ _g185288_ _g185289_))))
                       (let ((_%$e183982%_ _%deleted183971%_))
                         (if _%$e183982%_ _%$e183982%_ _%probe183967%_)))
                      (if (eqv? _%key183945%_ _%k183974%_)
                          (vector-ref
                           _%table183948%_
                           (let ((_g185291_ _%probe183967%_) (_g185292_ '1))
                             (let ((_g185293_ (##fx+? _g185291_ _g185292_)))
                               (if _g185293_
                                   _g185293_
                                   (fx+ _g185291_ _g185292_)))))
                          (_%loop183964%_
                           (let ((_%next-probe183987%_
                                  (fx+ _%start183960%_
                                       _%i183969%_
                                       (let ((_g185294_ _%i183969%_)
                                             (_g185295_ _%i183969%_))
                                         (let ((_g185296_
                                                (##fx*? _g185294_ _g185295_)))
                                           (if _g185296_
                                               _g185296_
                                               (fx* _g185294_ _g185295_)))))))
                             (fxmodulo _%next-probe183987%_ _%size183954%_))
                           (let ((_g185297_ _%i183969%_) (_g185298_ '1))
                             (let ((_g185299_ (##fx+? _g185297_ _g185298_)))
                               (if _g185299_
                                   _g185299_
                                   (fx+ _g185297_ _g185298_))))
                           _%deleted183971%_))))))))))
  (define eqv-table-ref/lock
    (lambda (_%tab183915%_ _%key183916%_ _%default183917%_)
      (let ((_%lock183919%_ (&raw-table-lock _%tab183915%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183924%_ ((_%spin183927%_ '0))
            (if (##fx= (##vector-cas! _%lock183919%_ '0 '1 '0) '0)
                (##vector-set! _%lock183919%_ '1 (current-thread))
                (if (##fx< _%spin183927%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183924%_ (##fx+ _%spin183927%_ '1)))
                    (let ((_%owner183933%_ (##vector-ref _%lock183919%_ '1)))
                      (if (eq? _%owner183933%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183933%_)
                              (let () (##thread-yield!) (_%again183924%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183939%_
               (eqv-table-ref _%tab183915%_ _%key183916%_ _%default183917%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183919%_ '1 '#f)
              (##vector-cas! _%lock183919%_ '0 '0 '1)))
          _%$r183939%_))))
  (define __eqv-table-set!
    (lambda (_%tab183867%_ _%key183868%_ _%value183869%_)
      (let ((_%table183871%_ (&raw-table-table _%tab183867%_))
            (_%seed183872%_ (&raw-table-seed _%tab183867%_)))
        (let* ((_%h183874%_ (fxxor (eqv-hash _%key183868%_) _%seed183872%_))
               (_%size183877%_ (vector-length _%table183871%_))
               (_%entries183880%_ (##fxquotient _%size183877%_ '2))
               (_%start183883%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183874%_ _%entries183880%_)
                 '1)))
          (let _%loop183887%_ ((_%probe183890%_ _%start183883%_)
                               (_%i183892%_ '1)
                               (_%deleted183894%_ '#f))
            (let ((_%k183897%_ (vector-ref _%table183871%_ _%probe183890%_)))
              (if (eq? _%k183897%_ (macro-unused-obj))
                  (if _%deleted183894%_
                      (begin
                        (vector-set!
                         _%table183871%_
                         _%deleted183894%_
                         _%key183868%_)
                        (vector-set!
                         _%table183871%_
                         (fx+ _%deleted183894%_ '1)
                         _%value183869%_)
                        (&raw-table-count-set!
                         _%tab183867%_
                         (let ((_g185302_ (&raw-table-count _%tab183867%_))
                               (_g185303_ '1))
                           (let ((_g185304_ (##fx+? _g185302_ _g185303_)))
                             (if _g185304_
                                 _g185304_
                                 (fx+ _g185302_ _g185303_))))))
                      (begin
                        (vector-set!
                         _%table183871%_
                         _%probe183890%_
                         _%key183868%_)
                        (vector-set!
                         _%table183871%_
                         (let ((_g185305_ _%probe183890%_) (_g185306_ '1))
                           (let ((_g185307_ (##fx+? _g185305_ _g185306_)))
                             (if _g185307_
                                 _g185307_
                                 (fx+ _g185305_ _g185306_))))
                         _%value183869%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab183867%_
                           (let ((_g185309_ (&raw-table-free _%tab183867%_))
                                 (_g185310_ '1))
                             (let ((_g185311_ (##fx-? _g185309_ _g185310_)))
                               (if _g185311_
                                   _g185311_
                                   (fx- _g185309_ _g185310_)))))
                          (&raw-table-count-set!
                           _%tab183867%_
                           (let ((_g185313_ (&raw-table-count _%tab183867%_))
                                 (_g185314_ '1))
                             (let ((_g185315_ (##fx+? _g185313_ _g185314_)))
                               (if _g185315_
                                   _g185315_
                                   (fx+ _g185313_ _g185314_))))))))
                  (if (eq? _%k183897%_ (macro-deleted-obj))
                      (_%loop183887%_
                       (let ((_%next-probe183904%_
                              (fx+ _%start183883%_
                                   _%i183892%_
                                   (let ((_g185316_ _%i183892%_)
                                         (_g185317_ _%i183892%_))
                                     (let ((_g185318_
                                            (##fx*? _g185316_ _g185317_)))
                                       (if _g185318_
                                           _g185318_
                                           (fx* _g185316_ _g185317_)))))))
                         (fxmodulo _%next-probe183904%_ _%size183877%_))
                       (let ((_g185319_ _%i183892%_) (_g185320_ '1))
                         (let ((_g185321_ (##fx+? _g185319_ _g185320_)))
                           (if _g185321_ _g185321_ (fx+ _g185319_ _g185320_))))
                       (let ((_%$e183907%_ _%deleted183894%_))
                         (if _%$e183907%_ _%$e183907%_ _%probe183890%_)))
                      (if (eqv? _%key183868%_ _%k183897%_)
                          (let ()
                            (vector-set!
                             _%table183871%_
                             _%probe183890%_
                             _%key183868%_)
                            (vector-set!
                             _%table183871%_
                             (let ((_g185322_ _%probe183890%_) (_g185323_ '1))
                               (let ((_g185324_ (##fx+? _g185322_ _g185323_)))
                                 (if _g185324_
                                     _g185324_
                                     (fx+ _g185322_ _g185323_))))
                             _%value183869%_))
                          (_%loop183887%_
                           (let ((_%next-probe183912%_
                                  (fx+ _%start183883%_
                                       _%i183892%_
                                       (let ((_g185325_ _%i183892%_)
                                             (_g185326_ _%i183892%_))
                                         (let ((_g185327_
                                                (##fx*? _g185325_ _g185326_)))
                                           (if _g185327_
                                               _g185327_
                                               (fx* _g185325_ _g185326_)))))))
                             (fxmodulo _%next-probe183912%_ _%size183877%_))
                           (let ((_g185328_ _%i183892%_) (_g185329_ '1))
                             (let ((_g185330_ (##fx+? _g185328_ _g185329_)))
                               (if _g185330_
                                   _g185330_
                                   (fx+ _g185328_ _g185329_))))
                           _%deleted183894%_))))))))))
  (define eqv-table-set!
    (lambda (_%tab183863%_ _%key183864%_ _%value183865%_)
      (if (##fx< (&raw-table-free _%tab183863%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab183863%_))
                  '4))
          (__raw-table-rehash! _%tab183863%_)
          '#!void)
      (__eqv-table-set! _%tab183863%_ _%key183864%_ _%value183865%_)))
  (define eqv-table-set!/lock
    (lambda (_%tab183833%_ _%key183834%_ _%value183835%_)
      (let ((_%lock183838%_ (&raw-table-lock _%tab183833%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183843%_ ((_%spin183846%_ '0))
            (if (##fx= (##vector-cas! _%lock183838%_ '0 '1 '0) '0)
                (##vector-set! _%lock183838%_ '1 (current-thread))
                (if (##fx< _%spin183846%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183843%_ (##fx+ _%spin183846%_ '1)))
                    (let ((_%owner183852%_ (##vector-ref _%lock183838%_ '1)))
                      (if (eq? _%owner183852%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183852%_)
                              (let () (##thread-yield!) (_%again183843%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183858%_
               (eqv-table-set! _%tab183833%_ _%key183834%_ _%value183835%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183838%_ '1 '#f)
              (##vector-cas! _%lock183838%_ '0 '0 '1)))
          _%$r183858%_))))
  (define __eqv-table-update!
    (lambda (_%tab183774%_
             _%key183775%_
             _%eqv-table-update!183776%_
             _%default183777%_)
      (let ((_%table183779%_ (&raw-table-table _%tab183774%_))
            (_%seed183780%_ (&raw-table-seed _%tab183774%_)))
        (let* ((_%h183782%_ (fxxor (eqv-hash _%key183775%_) _%seed183780%_))
               (_%size183785%_ (vector-length _%table183779%_))
               (_%entries183788%_ (##fxquotient _%size183785%_ '2))
               (_%start183791%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183782%_ _%entries183788%_)
                 '1)))
          (let _%loop183795%_ ((_%probe183798%_ _%start183791%_)
                               (_%i183800%_ '1)
                               (_%deleted183802%_ '#f))
            (let ((_%k183805%_ (vector-ref _%table183779%_ _%probe183798%_)))
              (if (eq? _%k183805%_ (macro-unused-obj))
                  (let ((_%value183812%_
                         (_%eqv-table-update!183776%_ _%default183777%_))
                        (_%slot183814%_
                         (let ((_%$e183809%_ _%deleted183802%_))
                           (if _%$e183809%_ _%$e183809%_ _%probe183798%_))))
                    (vector-set! _%table183779%_ _%slot183814%_ _%key183775%_)
                    (vector-set!
                     _%table183779%_
                     (fx+ _%slot183814%_ '1)
                     _%value183812%_)
                    (if _%deleted183802%_
                        (&raw-table-count-set!
                         _%tab183774%_
                         (let ((_g185334_ (&raw-table-count _%tab183774%_))
                               (_g185335_ '1))
                           (let ((_g185336_ (##fx+? _g185334_ _g185335_)))
                             (if _g185336_
                                 _g185336_
                                 (fx+ _g185334_ _g185335_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab183774%_
                           (let ((_g185338_ (&raw-table-free _%tab183774%_))
                                 (_g185339_ '1))
                             (let ((_g185340_ (##fx-? _g185338_ _g185339_)))
                               (if _g185340_
                                   _g185340_
                                   (fx- _g185338_ _g185339_)))))
                          (&raw-table-count-set!
                           _%tab183774%_
                           (let ((_g185342_ (&raw-table-count _%tab183774%_))
                                 (_g185343_ '1))
                             (let ((_g185344_ (##fx+? _g185342_ _g185343_)))
                               (if _g185344_
                                   _g185344_
                                   (fx+ _g185342_ _g185343_))))))))
                  (if (eq? _%k183805%_ (macro-deleted-obj))
                      (_%loop183795%_
                       (let ((_%next-probe183820%_
                              (fx+ _%start183791%_
                                   _%i183800%_
                                   (let ((_g185345_ _%i183800%_)
                                         (_g185346_ _%i183800%_))
                                     (let ((_g185347_
                                            (##fx*? _g185345_ _g185346_)))
                                       (if _g185347_
                                           _g185347_
                                           (fx* _g185345_ _g185346_)))))))
                         (fxmodulo _%next-probe183820%_ _%size183785%_))
                       (let ((_g185348_ _%i183800%_) (_g185349_ '1))
                         (let ((_g185350_ (##fx+? _g185348_ _g185349_)))
                           (if _g185350_ _g185350_ (fx+ _g185348_ _g185349_))))
                       (let ((_%$e183823%_ _%deleted183802%_))
                         (if _%$e183823%_ _%$e183823%_ _%probe183798%_)))
                      (if (eqv? _%key183775%_ _%k183805%_)
                          (let ((_%value183827%_
                                 (_%eqv-table-update!183776%_
                                  (vector-ref
                                   _%table183779%_
                                   (let ((_g185351_ _%probe183798%_)
                                         (_g185352_ '1))
                                     (let ((_g185353_
                                            (##fx+? _g185351_ _g185352_)))
                                       (if _g185353_
                                           _g185353_
                                           (fx+ _g185351_ _g185352_))))))))
                            (vector-set!
                             _%table183779%_
                             _%probe183798%_
                             _%key183775%_)
                            (vector-set!
                             _%table183779%_
                             (let ((_g185354_ _%probe183798%_) (_g185355_ '1))
                               (let ((_g185356_ (##fx+? _g185354_ _g185355_)))
                                 (if _g185356_
                                     _g185356_
                                     (fx+ _g185354_ _g185355_))))
                             _%value183827%_))
                          (_%loop183795%_
                           (let ((_%next-probe183830%_
                                  (fx+ _%start183791%_
                                       _%i183800%_
                                       (let ((_g185357_ _%i183800%_)
                                             (_g185358_ _%i183800%_))
                                         (let ((_g185359_
                                                (##fx*? _g185357_ _g185358_)))
                                           (if _g185359_
                                               _g185359_
                                               (fx* _g185357_ _g185358_)))))))
                             (fxmodulo _%next-probe183830%_ _%size183785%_))
                           (let ((_g185360_ _%i183800%_) (_g185361_ '1))
                             (let ((_g185362_ (##fx+? _g185360_ _g185361_)))
                               (if _g185362_
                                   _g185362_
                                   (fx+ _g185360_ _g185361_))))
                           _%deleted183802%_))))))))))
  (define eqv-table-update!
    (lambda (_%tab183769%_
             _%key183770%_
             _%eqv-table-update!183771%_
             _%default183772%_)
      (if (##fx< (&raw-table-free _%tab183769%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab183769%_))
                  '4))
          (__raw-table-rehash! _%tab183769%_)
          '#!void)
      (__eqv-table-update!
       _%tab183769%_
       _%key183770%_
       _%eqv-table-update!183771%_
       _%default183772%_)))
  (define eqv-table-update!/lock
    (lambda (_%tab183738%_
             _%key183739%_
             _%eqv-table-update!183740%_
             _%default183741%_)
      (let ((_%lock183744%_ (&raw-table-lock _%tab183738%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183749%_ ((_%spin183752%_ '0))
            (if (##fx= (##vector-cas! _%lock183744%_ '0 '1 '0) '0)
                (##vector-set! _%lock183744%_ '1 (current-thread))
                (if (##fx< _%spin183752%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183749%_ (##fx+ _%spin183752%_ '1)))
                    (let ((_%owner183758%_ (##vector-ref _%lock183744%_ '1)))
                      (if (eq? _%owner183758%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183758%_)
                              (let () (##thread-yield!) (_%again183749%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183764%_
               (_%eqv-table-update!183740%_
                _%tab183738%_
                _%key183739%_
                _%eqv-table-update!183740%_
                _%default183741%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183744%_ '1 '#f)
              (##vector-cas! _%lock183744%_ '0 '0 '1)))
          _%$r183764%_))))
  (define eqv-table-delete!
    (lambda (_%tab183695%_ _%key183696%_)
      (let ((_%table183698%_ (&raw-table-table _%tab183695%_))
            (_%seed183700%_ (&raw-table-seed _%tab183695%_)))
        (let* ((_%h183703%_ (fxxor (eqv-hash _%key183696%_) _%seed183700%_))
               (_%size183706%_ (vector-length _%table183698%_))
               (_%entries183709%_ (##fxquotient _%size183706%_ '2))
               (_%start183712%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183703%_ _%entries183709%_)
                 '1)))
          (let _%loop183716%_ ((_%probe183719%_ _%start183712%_)
                               (_%i183721%_ '1))
            (let ((_%k183724%_ (vector-ref _%table183698%_ _%probe183719%_)))
              (if (eq? _%k183724%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k183724%_ (macro-deleted-obj))
                      (_%loop183716%_
                       (let ((_%next-probe183729%_
                              (fx+ _%start183712%_
                                   _%i183721%_
                                   (let ((_g185365_ _%i183721%_)
                                         (_g185366_ _%i183721%_))
                                     (let ((_g185367_
                                            (##fx*? _g185365_ _g185366_)))
                                       (if _g185367_
                                           _g185367_
                                           (fx* _g185365_ _g185366_)))))))
                         (fxmodulo _%next-probe183729%_ _%size183706%_))
                       (let ((_g185368_ _%i183721%_) (_g185369_ '1))
                         (let ((_g185370_ (##fx+? _g185368_ _g185369_)))
                           (if _g185370_
                               _g185370_
                               (fx+ _g185368_ _g185369_)))))
                      (if (eqv? _%key183696%_ _%k183724%_)
                          (let ()
                            (vector-set!
                             _%table183698%_
                             _%probe183719%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table183698%_
                             (let ((_g185371_ _%probe183719%_) (_g185372_ '1))
                               (let ((_g185373_ (##fx+? _g185371_ _g185372_)))
                                 (if _g185373_
                                     _g185373_
                                     (fx+ _g185371_ _g185372_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab183695%_
                             (let ((_g185375_ (&raw-table-count _%tab183695%_))
                                   (_g185376_ '1))
                               (let ((_g185377_ (##fx-? _g185375_ _g185376_)))
                                 (if _g185377_
                                     _g185377_
                                     (fx- _g185375_ _g185376_))))))
                          (_%loop183716%_
                           (let ((_%next-probe183735%_
                                  (fx+ _%start183712%_
                                       _%i183721%_
                                       (let ((_g185378_ _%i183721%_)
                                             (_g185379_ _%i183721%_))
                                         (let ((_g185380_
                                                (##fx*? _g185378_ _g185379_)))
                                           (if _g185380_
                                               _g185380_
                                               (fx* _g185378_ _g185379_)))))))
                             (fxmodulo _%next-probe183735%_ _%size183706%_))
                           (let ((_g185381_ _%i183721%_) (_g185382_ '1))
                             (let ((_g185383_ (##fx+? _g185381_ _g185382_)))
                               (if _g185383_
                                   _g185383_
                                   (fx+ _g185381_ _g185382_))))))))))))))
  (define eqv-table-delete!/lock
    (lambda (_%tab183665%_ _%key183667%_)
      (let ((_%lock183670%_ (&raw-table-lock _%tab183665%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183675%_ ((_%spin183678%_ '0))
            (if (##fx= (##vector-cas! _%lock183670%_ '0 '1 '0) '0)
                (##vector-set! _%lock183670%_ '1 (current-thread))
                (if (##fx< _%spin183678%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183675%_ (##fx+ _%spin183678%_ '1)))
                    (let ((_%owner183684%_ (##vector-ref _%lock183670%_ '1)))
                      (if (eq? _%owner183684%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183684%_)
                              (let () (##thread-yield!) (_%again183675%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183690%_ (eqv-table-delete! _%tab183665%_ _%key183667%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183670%_ '1 '#f)
              (##vector-cas! _%lock183670%_ '0 '0 '1)))
          _%$r183690%_))))
  (define make-symbolic-table__%
    (lambda (_%size-hint183647%_ _%seed183648%_)
      (make-raw-table__1
       _%size-hint183647%_
       symbolic-hash
       eq?
       _%seed183648%_)))
  (define make-symbolic-table__0
    (lambda ()
      (let* ((_%size-hint183654%_ '#f) (_%seed183656%_ '0))
        (make-symbolic-table__% _%size-hint183654%_ _%seed183656%_))))
  (define make-symbolic-table__1
    (lambda (_%size-hint183658%_)
      (let ((_%seed183660%_ '0))
        (make-symbolic-table__% _%size-hint183658%_ _%seed183660%_))))
  (define make-symbolic-table
    (lambda (#!optional
             (_g185703_ '#!missing-argument)
             (_g185704_ '#!missing-argument))
      (cond ((##eq? _g185703_ '#!missing-argument) (make-symbolic-table__0))
            ((##eq? _g185704_ '#!missing-argument)
             (make-symbolic-table__1 _g185703_))
            (else (make-symbolic-table__% _g185703_ _g185704_)))))
  (define make-symbolic-table/lock__%
    (lambda (_%size-hint183627%_ _%seed183629%_)
      (make-raw-table/lock__%
       _%size-hint183627%_
       symbolic-hash
       eq?
       _%seed183629%_)))
  (define make-symbolic-table/lock__0
    (lambda ()
      (let* ((_%size-hint183635%_ '#f) (_%seed183637%_ '0))
        (make-symbolic-table/lock__% _%size-hint183635%_ _%seed183637%_))))
  (define make-symbolic-table/lock__1
    (lambda (_%size-hint183639%_)
      (let ((_%seed183641%_ '0))
        (make-symbolic-table/lock__% _%size-hint183639%_ _%seed183641%_))))
  (define make-symbolic-table/lock
    (lambda (#!optional
             (_g185705_ '#!missing-argument)
             (_g185706_ '#!missing-argument))
      (cond ((##eq? _g185705_ '#!missing-argument)
             (make-symbolic-table/lock__0))
            ((##eq? _g185706_ '#!missing-argument)
             (make-symbolic-table/lock__1 _g185705_))
            (else (make-symbolic-table/lock__% _g185705_ _g185706_)))))
  (define symbolic-table-ref
    (lambda (_%tab183580%_ _%key183581%_ _%default183582%_)
      (let ((_%table183584%_ (&raw-table-table _%tab183580%_))
            (_%seed183585%_ (&raw-table-seed _%tab183580%_)))
        (let* ((_%h183587%_
                (fxxor (##symbol-hash _%key183581%_) _%seed183585%_))
               (_%size183590%_ (vector-length _%table183584%_))
               (_%entries183593%_ (##fxquotient _%size183590%_ '2))
               (_%start183596%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183587%_ _%entries183593%_)
                 '1)))
          (let _%loop183600%_ ((_%probe183603%_ _%start183596%_)
                               (_%i183605%_ '1)
                               (_%deleted183607%_ '#f))
            (let ((_%k183610%_ (vector-ref _%table183584%_ _%probe183603%_)))
              (if (eq? _%k183610%_ (macro-unused-obj))
                  _%default183582%_
                  (if (eq? _%k183610%_ (macro-deleted-obj))
                      (_%loop183600%_
                       (let ((_%next-probe183615%_
                              (fx+ _%start183596%_
                                   _%i183605%_
                                   (let ((_g185385_ _%i183605%_)
                                         (_g185386_ _%i183605%_))
                                     (let ((_g185387_
                                            (##fx*? _g185385_ _g185386_)))
                                       (if _g185387_
                                           _g185387_
                                           (fx* _g185385_ _g185386_)))))))
                         (fxmodulo _%next-probe183615%_ _%size183590%_))
                       (let ((_g185388_ _%i183605%_) (_g185389_ '1))
                         (let ((_g185390_ (##fx+? _g185388_ _g185389_)))
                           (if _g185390_ _g185390_ (fx+ _g185388_ _g185389_))))
                       (let ((_%$e183618%_ _%deleted183607%_))
                         (if _%$e183618%_ _%$e183618%_ _%probe183603%_)))
                      (if (eq? _%key183581%_ _%k183610%_)
                          (vector-ref
                           _%table183584%_
                           (let ((_g185391_ _%probe183603%_) (_g185392_ '1))
                             (let ((_g185393_ (##fx+? _g185391_ _g185392_)))
                               (if _g185393_
                                   _g185393_
                                   (fx+ _g185391_ _g185392_)))))
                          (_%loop183600%_
                           (let ((_%next-probe183623%_
                                  (fx+ _%start183596%_
                                       _%i183605%_
                                       (let ((_g185394_ _%i183605%_)
                                             (_g185395_ _%i183605%_))
                                         (let ((_g185396_
                                                (##fx*? _g185394_ _g185395_)))
                                           (if _g185396_
                                               _g185396_
                                               (fx* _g185394_ _g185395_)))))))
                             (fxmodulo _%next-probe183623%_ _%size183590%_))
                           (let ((_g185397_ _%i183605%_) (_g185398_ '1))
                             (let ((_g185399_ (##fx+? _g185397_ _g185398_)))
                               (if _g185399_
                                   _g185399_
                                   (fx+ _g185397_ _g185398_))))
                           _%deleted183607%_))))))))))
  (define symbolic-table-ref/lock
    (lambda (_%tab183551%_ _%key183552%_ _%default183553%_)
      (let ((_%lock183555%_ (&raw-table-lock _%tab183551%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183560%_ ((_%spin183563%_ '0))
            (if (##fx= (##vector-cas! _%lock183555%_ '0 '1 '0) '0)
                (##vector-set! _%lock183555%_ '1 (current-thread))
                (if (##fx< _%spin183563%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183560%_ (##fx+ _%spin183563%_ '1)))
                    (let ((_%owner183569%_ (##vector-ref _%lock183555%_ '1)))
                      (if (eq? _%owner183569%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183569%_)
                              (let () (##thread-yield!) (_%again183560%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183575%_
               (symbolic-table-ref
                _%tab183551%_
                _%key183552%_
                _%default183553%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183555%_ '1 '#f)
              (##vector-cas! _%lock183555%_ '0 '0 '1)))
          _%$r183575%_))))
  (define __symbolic-table-set!
    (lambda (_%tab183503%_ _%key183504%_ _%value183505%_)
      (let ((_%table183507%_ (&raw-table-table _%tab183503%_))
            (_%seed183508%_ (&raw-table-seed _%tab183503%_)))
        (let* ((_%h183510%_
                (fxxor (##symbol-hash _%key183504%_) _%seed183508%_))
               (_%size183513%_ (vector-length _%table183507%_))
               (_%entries183516%_ (##fxquotient _%size183513%_ '2))
               (_%start183519%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183510%_ _%entries183516%_)
                 '1)))
          (let _%loop183523%_ ((_%probe183526%_ _%start183519%_)
                               (_%i183528%_ '1)
                               (_%deleted183530%_ '#f))
            (let ((_%k183533%_ (vector-ref _%table183507%_ _%probe183526%_)))
              (if (eq? _%k183533%_ (macro-unused-obj))
                  (if _%deleted183530%_
                      (begin
                        (vector-set!
                         _%table183507%_
                         _%deleted183530%_
                         _%key183504%_)
                        (vector-set!
                         _%table183507%_
                         (fx+ _%deleted183530%_ '1)
                         _%value183505%_)
                        (&raw-table-count-set!
                         _%tab183503%_
                         (let ((_g185402_ (&raw-table-count _%tab183503%_))
                               (_g185403_ '1))
                           (let ((_g185404_ (##fx+? _g185402_ _g185403_)))
                             (if _g185404_
                                 _g185404_
                                 (fx+ _g185402_ _g185403_))))))
                      (begin
                        (vector-set!
                         _%table183507%_
                         _%probe183526%_
                         _%key183504%_)
                        (vector-set!
                         _%table183507%_
                         (let ((_g185405_ _%probe183526%_) (_g185406_ '1))
                           (let ((_g185407_ (##fx+? _g185405_ _g185406_)))
                             (if _g185407_
                                 _g185407_
                                 (fx+ _g185405_ _g185406_))))
                         _%value183505%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab183503%_
                           (let ((_g185409_ (&raw-table-free _%tab183503%_))
                                 (_g185410_ '1))
                             (let ((_g185411_ (##fx-? _g185409_ _g185410_)))
                               (if _g185411_
                                   _g185411_
                                   (fx- _g185409_ _g185410_)))))
                          (&raw-table-count-set!
                           _%tab183503%_
                           (let ((_g185413_ (&raw-table-count _%tab183503%_))
                                 (_g185414_ '1))
                             (let ((_g185415_ (##fx+? _g185413_ _g185414_)))
                               (if _g185415_
                                   _g185415_
                                   (fx+ _g185413_ _g185414_))))))))
                  (if (eq? _%k183533%_ (macro-deleted-obj))
                      (_%loop183523%_
                       (let ((_%next-probe183540%_
                              (fx+ _%start183519%_
                                   _%i183528%_
                                   (let ((_g185416_ _%i183528%_)
                                         (_g185417_ _%i183528%_))
                                     (let ((_g185418_
                                            (##fx*? _g185416_ _g185417_)))
                                       (if _g185418_
                                           _g185418_
                                           (fx* _g185416_ _g185417_)))))))
                         (fxmodulo _%next-probe183540%_ _%size183513%_))
                       (let ((_g185419_ _%i183528%_) (_g185420_ '1))
                         (let ((_g185421_ (##fx+? _g185419_ _g185420_)))
                           (if _g185421_ _g185421_ (fx+ _g185419_ _g185420_))))
                       (let ((_%$e183543%_ _%deleted183530%_))
                         (if _%$e183543%_ _%$e183543%_ _%probe183526%_)))
                      (if (eq? _%key183504%_ _%k183533%_)
                          (let ()
                            (vector-set!
                             _%table183507%_
                             _%probe183526%_
                             _%key183504%_)
                            (vector-set!
                             _%table183507%_
                             (let ((_g185422_ _%probe183526%_) (_g185423_ '1))
                               (let ((_g185424_ (##fx+? _g185422_ _g185423_)))
                                 (if _g185424_
                                     _g185424_
                                     (fx+ _g185422_ _g185423_))))
                             _%value183505%_))
                          (_%loop183523%_
                           (let ((_%next-probe183548%_
                                  (fx+ _%start183519%_
                                       _%i183528%_
                                       (let ((_g185425_ _%i183528%_)
                                             (_g185426_ _%i183528%_))
                                         (let ((_g185427_
                                                (##fx*? _g185425_ _g185426_)))
                                           (if _g185427_
                                               _g185427_
                                               (fx* _g185425_ _g185426_)))))))
                             (fxmodulo _%next-probe183548%_ _%size183513%_))
                           (let ((_g185428_ _%i183528%_) (_g185429_ '1))
                             (let ((_g185430_ (##fx+? _g185428_ _g185429_)))
                               (if _g185430_
                                   _g185430_
                                   (fx+ _g185428_ _g185429_))))
                           _%deleted183530%_))))))))))
  (define symbolic-table-set!
    (lambda (_%tab183499%_ _%key183500%_ _%value183501%_)
      (if (##fx< (&raw-table-free _%tab183499%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab183499%_))
                  '4))
          (__raw-table-rehash! _%tab183499%_)
          '#!void)
      (__symbolic-table-set! _%tab183499%_ _%key183500%_ _%value183501%_)))
  (define symbolic-table-set!/lock
    (lambda (_%tab183469%_ _%key183470%_ _%value183471%_)
      (let ((_%lock183474%_ (&raw-table-lock _%tab183469%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183479%_ ((_%spin183482%_ '0))
            (if (##fx= (##vector-cas! _%lock183474%_ '0 '1 '0) '0)
                (##vector-set! _%lock183474%_ '1 (current-thread))
                (if (##fx< _%spin183482%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183479%_ (##fx+ _%spin183482%_ '1)))
                    (let ((_%owner183488%_ (##vector-ref _%lock183474%_ '1)))
                      (if (eq? _%owner183488%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183488%_)
                              (let () (##thread-yield!) (_%again183479%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183494%_
               (symbolic-table-set!
                _%tab183469%_
                _%key183470%_
                _%value183471%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183474%_ '1 '#f)
              (##vector-cas! _%lock183474%_ '0 '0 '1)))
          _%$r183494%_))))
  (define __symbolic-table-update!
    (lambda (_%tab183410%_
             _%key183411%_
             _%symbolic-table-update!183412%_
             _%default183413%_)
      (let ((_%table183415%_ (&raw-table-table _%tab183410%_))
            (_%seed183416%_ (&raw-table-seed _%tab183410%_)))
        (let* ((_%h183418%_
                (fxxor (##symbol-hash _%key183411%_) _%seed183416%_))
               (_%size183421%_ (vector-length _%table183415%_))
               (_%entries183424%_ (##fxquotient _%size183421%_ '2))
               (_%start183427%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183418%_ _%entries183424%_)
                 '1)))
          (let _%loop183431%_ ((_%probe183434%_ _%start183427%_)
                               (_%i183436%_ '1)
                               (_%deleted183438%_ '#f))
            (let ((_%k183441%_ (vector-ref _%table183415%_ _%probe183434%_)))
              (if (eq? _%k183441%_ (macro-unused-obj))
                  (let ((_%value183448%_
                         (_%symbolic-table-update!183412%_ _%default183413%_))
                        (_%slot183450%_
                         (let ((_%$e183445%_ _%deleted183438%_))
                           (if _%$e183445%_ _%$e183445%_ _%probe183434%_))))
                    (vector-set! _%table183415%_ _%slot183450%_ _%key183411%_)
                    (vector-set!
                     _%table183415%_
                     (fx+ _%slot183450%_ '1)
                     _%value183448%_)
                    (if _%deleted183438%_
                        (&raw-table-count-set!
                         _%tab183410%_
                         (let ((_g185434_ (&raw-table-count _%tab183410%_))
                               (_g185435_ '1))
                           (let ((_g185436_ (##fx+? _g185434_ _g185435_)))
                             (if _g185436_
                                 _g185436_
                                 (fx+ _g185434_ _g185435_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab183410%_
                           (let ((_g185438_ (&raw-table-free _%tab183410%_))
                                 (_g185439_ '1))
                             (let ((_g185440_ (##fx-? _g185438_ _g185439_)))
                               (if _g185440_
                                   _g185440_
                                   (fx- _g185438_ _g185439_)))))
                          (&raw-table-count-set!
                           _%tab183410%_
                           (let ((_g185442_ (&raw-table-count _%tab183410%_))
                                 (_g185443_ '1))
                             (let ((_g185444_ (##fx+? _g185442_ _g185443_)))
                               (if _g185444_
                                   _g185444_
                                   (fx+ _g185442_ _g185443_))))))))
                  (if (eq? _%k183441%_ (macro-deleted-obj))
                      (_%loop183431%_
                       (let ((_%next-probe183456%_
                              (fx+ _%start183427%_
                                   _%i183436%_
                                   (let ((_g185445_ _%i183436%_)
                                         (_g185446_ _%i183436%_))
                                     (let ((_g185447_
                                            (##fx*? _g185445_ _g185446_)))
                                       (if _g185447_
                                           _g185447_
                                           (fx* _g185445_ _g185446_)))))))
                         (fxmodulo _%next-probe183456%_ _%size183421%_))
                       (let ((_g185448_ _%i183436%_) (_g185449_ '1))
                         (let ((_g185450_ (##fx+? _g185448_ _g185449_)))
                           (if _g185450_ _g185450_ (fx+ _g185448_ _g185449_))))
                       (let ((_%$e183459%_ _%deleted183438%_))
                         (if _%$e183459%_ _%$e183459%_ _%probe183434%_)))
                      (if (eq? _%key183411%_ _%k183441%_)
                          (let ((_%value183463%_
                                 (_%symbolic-table-update!183412%_
                                  (vector-ref
                                   _%table183415%_
                                   (let ((_g185451_ _%probe183434%_)
                                         (_g185452_ '1))
                                     (let ((_g185453_
                                            (##fx+? _g185451_ _g185452_)))
                                       (if _g185453_
                                           _g185453_
                                           (fx+ _g185451_ _g185452_))))))))
                            (vector-set!
                             _%table183415%_
                             _%probe183434%_
                             _%key183411%_)
                            (vector-set!
                             _%table183415%_
                             (let ((_g185454_ _%probe183434%_) (_g185455_ '1))
                               (let ((_g185456_ (##fx+? _g185454_ _g185455_)))
                                 (if _g185456_
                                     _g185456_
                                     (fx+ _g185454_ _g185455_))))
                             _%value183463%_))
                          (_%loop183431%_
                           (let ((_%next-probe183466%_
                                  (fx+ _%start183427%_
                                       _%i183436%_
                                       (let ((_g185457_ _%i183436%_)
                                             (_g185458_ _%i183436%_))
                                         (let ((_g185459_
                                                (##fx*? _g185457_ _g185458_)))
                                           (if _g185459_
                                               _g185459_
                                               (fx* _g185457_ _g185458_)))))))
                             (fxmodulo _%next-probe183466%_ _%size183421%_))
                           (let ((_g185460_ _%i183436%_) (_g185461_ '1))
                             (let ((_g185462_ (##fx+? _g185460_ _g185461_)))
                               (if _g185462_
                                   _g185462_
                                   (fx+ _g185460_ _g185461_))))
                           _%deleted183438%_))))))))))
  (define symbolic-table-update!
    (lambda (_%tab183405%_
             _%key183406%_
             _%symbolic-table-update!183407%_
             _%default183408%_)
      (if (##fx< (&raw-table-free _%tab183405%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab183405%_))
                  '4))
          (__raw-table-rehash! _%tab183405%_)
          '#!void)
      (__symbolic-table-update!
       _%tab183405%_
       _%key183406%_
       _%symbolic-table-update!183407%_
       _%default183408%_)))
  (define symbolic-table-update!/lock
    (lambda (_%tab183374%_
             _%key183375%_
             _%symbolic-table-update!183376%_
             _%default183377%_)
      (let ((_%lock183380%_ (&raw-table-lock _%tab183374%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183385%_ ((_%spin183388%_ '0))
            (if (##fx= (##vector-cas! _%lock183380%_ '0 '1 '0) '0)
                (##vector-set! _%lock183380%_ '1 (current-thread))
                (if (##fx< _%spin183388%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183385%_ (##fx+ _%spin183388%_ '1)))
                    (let ((_%owner183394%_ (##vector-ref _%lock183380%_ '1)))
                      (if (eq? _%owner183394%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183394%_)
                              (let () (##thread-yield!) (_%again183385%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183400%_
               (_%symbolic-table-update!183376%_
                _%tab183374%_
                _%key183375%_
                _%symbolic-table-update!183376%_
                _%default183377%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183380%_ '1 '#f)
              (##vector-cas! _%lock183380%_ '0 '0 '1)))
          _%$r183400%_))))
  (define symbolic-table-delete!
    (lambda (_%tab183331%_ _%key183332%_)
      (let ((_%table183334%_ (&raw-table-table _%tab183331%_))
            (_%seed183336%_ (&raw-table-seed _%tab183331%_)))
        (let* ((_%h183339%_
                (fxxor (##symbol-hash _%key183332%_) _%seed183336%_))
               (_%size183342%_ (vector-length _%table183334%_))
               (_%entries183345%_ (##fxquotient _%size183342%_ '2))
               (_%start183348%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183339%_ _%entries183345%_)
                 '1)))
          (let _%loop183352%_ ((_%probe183355%_ _%start183348%_)
                               (_%i183357%_ '1))
            (let ((_%k183360%_ (vector-ref _%table183334%_ _%probe183355%_)))
              (if (eq? _%k183360%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k183360%_ (macro-deleted-obj))
                      (_%loop183352%_
                       (let ((_%next-probe183365%_
                              (fx+ _%start183348%_
                                   _%i183357%_
                                   (let ((_g185465_ _%i183357%_)
                                         (_g185466_ _%i183357%_))
                                     (let ((_g185467_
                                            (##fx*? _g185465_ _g185466_)))
                                       (if _g185467_
                                           _g185467_
                                           (fx* _g185465_ _g185466_)))))))
                         (fxmodulo _%next-probe183365%_ _%size183342%_))
                       (let ((_g185468_ _%i183357%_) (_g185469_ '1))
                         (let ((_g185470_ (##fx+? _g185468_ _g185469_)))
                           (if _g185470_
                               _g185470_
                               (fx+ _g185468_ _g185469_)))))
                      (if (eq? _%key183332%_ _%k183360%_)
                          (let ()
                            (vector-set!
                             _%table183334%_
                             _%probe183355%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table183334%_
                             (let ((_g185471_ _%probe183355%_) (_g185472_ '1))
                               (let ((_g185473_ (##fx+? _g185471_ _g185472_)))
                                 (if _g185473_
                                     _g185473_
                                     (fx+ _g185471_ _g185472_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab183331%_
                             (let ((_g185475_ (&raw-table-count _%tab183331%_))
                                   (_g185476_ '1))
                               (let ((_g185477_ (##fx-? _g185475_ _g185476_)))
                                 (if _g185477_
                                     _g185477_
                                     (fx- _g185475_ _g185476_))))))
                          (_%loop183352%_
                           (let ((_%next-probe183371%_
                                  (fx+ _%start183348%_
                                       _%i183357%_
                                       (let ((_g185478_ _%i183357%_)
                                             (_g185479_ _%i183357%_))
                                         (let ((_g185480_
                                                (##fx*? _g185478_ _g185479_)))
                                           (if _g185480_
                                               _g185480_
                                               (fx* _g185478_ _g185479_)))))))
                             (fxmodulo _%next-probe183371%_ _%size183342%_))
                           (let ((_g185481_ _%i183357%_) (_g185482_ '1))
                             (let ((_g185483_ (##fx+? _g185481_ _g185482_)))
                               (if _g185483_
                                   _g185483_
                                   (fx+ _g185481_ _g185482_))))))))))))))
  (define symbolic-table-delete!/lock
    (lambda (_%tab183301%_ _%key183303%_)
      (let ((_%lock183306%_ (&raw-table-lock _%tab183301%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183311%_ ((_%spin183314%_ '0))
            (if (##fx= (##vector-cas! _%lock183306%_ '0 '1 '0) '0)
                (##vector-set! _%lock183306%_ '1 (current-thread))
                (if (##fx< _%spin183314%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183311%_ (##fx+ _%spin183314%_ '1)))
                    (let ((_%owner183320%_ (##vector-ref _%lock183306%_ '1)))
                      (if (eq? _%owner183320%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183320%_)
                              (let () (##thread-yield!) (_%again183311%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183326%_
               (symbolic-table-delete! _%tab183301%_ _%key183303%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183306%_ '1 '#f)
              (##vector-cas! _%lock183306%_ '0 '0 '1)))
          _%$r183326%_))))
  (define make-string-table__%
    (lambda (_%size-hint183283%_ _%seed183284%_)
      (make-raw-table__1
       _%size-hint183283%_
       string-hash
       ##string=?
       _%seed183284%_)))
  (define make-string-table__0
    (lambda ()
      (let* ((_%size-hint183290%_ '#f) (_%seed183292%_ '0))
        (make-string-table__% _%size-hint183290%_ _%seed183292%_))))
  (define make-string-table__1
    (lambda (_%size-hint183294%_)
      (let ((_%seed183296%_ '0))
        (make-string-table__% _%size-hint183294%_ _%seed183296%_))))
  (define make-string-table
    (lambda (#!optional
             (_g185707_ '#!missing-argument)
             (_g185708_ '#!missing-argument))
      (cond ((##eq? _g185707_ '#!missing-argument) (make-string-table__0))
            ((##eq? _g185708_ '#!missing-argument)
             (make-string-table__1 _g185707_))
            (else (make-string-table__% _g185707_ _g185708_)))))
  (define make-string-table/lock__%
    (lambda (_%size-hint183263%_ _%seed183265%_)
      (make-raw-table/lock__%
       _%size-hint183263%_
       string-hash
       ##string=?
       _%seed183265%_)))
  (define make-string-table/lock__0
    (lambda ()
      (let* ((_%size-hint183271%_ '#f) (_%seed183273%_ '0))
        (make-string-table/lock__% _%size-hint183271%_ _%seed183273%_))))
  (define make-string-table/lock__1
    (lambda (_%size-hint183275%_)
      (let ((_%seed183277%_ '0))
        (make-string-table/lock__% _%size-hint183275%_ _%seed183277%_))))
  (define make-string-table/lock
    (lambda (#!optional
             (_g185709_ '#!missing-argument)
             (_g185710_ '#!missing-argument))
      (cond ((##eq? _g185709_ '#!missing-argument) (make-string-table/lock__0))
            ((##eq? _g185710_ '#!missing-argument)
             (make-string-table/lock__1 _g185709_))
            (else (make-string-table/lock__% _g185709_ _g185710_)))))
  (define string-table-ref
    (lambda (_%tab183216%_ _%key183217%_ _%default183218%_)
      (let ((_%table183220%_ (&raw-table-table _%tab183216%_))
            (_%seed183221%_ (&raw-table-seed _%tab183216%_)))
        (let* ((_%h183223%_
                (fxxor (##string=?-hash _%key183217%_) _%seed183221%_))
               (_%size183226%_ (vector-length _%table183220%_))
               (_%entries183229%_ (##fxquotient _%size183226%_ '2))
               (_%start183232%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183223%_ _%entries183229%_)
                 '1)))
          (let _%loop183236%_ ((_%probe183239%_ _%start183232%_)
                               (_%i183241%_ '1)
                               (_%deleted183243%_ '#f))
            (let ((_%k183246%_ (vector-ref _%table183220%_ _%probe183239%_)))
              (if (eq? _%k183246%_ (macro-unused-obj))
                  _%default183218%_
                  (if (eq? _%k183246%_ (macro-deleted-obj))
                      (_%loop183236%_
                       (let ((_%next-probe183251%_
                              (fx+ _%start183232%_
                                   _%i183241%_
                                   (let ((_g185485_ _%i183241%_)
                                         (_g185486_ _%i183241%_))
                                     (let ((_g185487_
                                            (##fx*? _g185485_ _g185486_)))
                                       (if _g185487_
                                           _g185487_
                                           (fx* _g185485_ _g185486_)))))))
                         (fxmodulo _%next-probe183251%_ _%size183226%_))
                       (let ((_g185488_ _%i183241%_) (_g185489_ '1))
                         (let ((_g185490_ (##fx+? _g185488_ _g185489_)))
                           (if _g185490_ _g185490_ (fx+ _g185488_ _g185489_))))
                       (let ((_%$e183254%_ _%deleted183243%_))
                         (if _%$e183254%_ _%$e183254%_ _%probe183239%_)))
                      (if (##string=? _%key183217%_ _%k183246%_)
                          (vector-ref
                           _%table183220%_
                           (let ((_g185491_ _%probe183239%_) (_g185492_ '1))
                             (let ((_g185493_ (##fx+? _g185491_ _g185492_)))
                               (if _g185493_
                                   _g185493_
                                   (fx+ _g185491_ _g185492_)))))
                          (_%loop183236%_
                           (let ((_%next-probe183259%_
                                  (fx+ _%start183232%_
                                       _%i183241%_
                                       (let ((_g185494_ _%i183241%_)
                                             (_g185495_ _%i183241%_))
                                         (let ((_g185496_
                                                (##fx*? _g185494_ _g185495_)))
                                           (if _g185496_
                                               _g185496_
                                               (fx* _g185494_ _g185495_)))))))
                             (fxmodulo _%next-probe183259%_ _%size183226%_))
                           (let ((_g185497_ _%i183241%_) (_g185498_ '1))
                             (let ((_g185499_ (##fx+? _g185497_ _g185498_)))
                               (if _g185499_
                                   _g185499_
                                   (fx+ _g185497_ _g185498_))))
                           _%deleted183243%_))))))))))
  (define string-table-ref/lock
    (lambda (_%tab183187%_ _%key183188%_ _%default183189%_)
      (let ((_%lock183191%_ (&raw-table-lock _%tab183187%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183196%_ ((_%spin183199%_ '0))
            (if (##fx= (##vector-cas! _%lock183191%_ '0 '1 '0) '0)
                (##vector-set! _%lock183191%_ '1 (current-thread))
                (if (##fx< _%spin183199%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183196%_ (##fx+ _%spin183199%_ '1)))
                    (let ((_%owner183205%_ (##vector-ref _%lock183191%_ '1)))
                      (if (eq? _%owner183205%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183205%_)
                              (let () (##thread-yield!) (_%again183196%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183211%_
               (string-table-ref
                _%tab183187%_
                _%key183188%_
                _%default183189%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183191%_ '1 '#f)
              (##vector-cas! _%lock183191%_ '0 '0 '1)))
          _%$r183211%_))))
  (define __string-table-set!
    (lambda (_%tab183139%_ _%key183140%_ _%value183141%_)
      (let ((_%table183143%_ (&raw-table-table _%tab183139%_))
            (_%seed183144%_ (&raw-table-seed _%tab183139%_)))
        (let* ((_%h183146%_
                (fxxor (##string=?-hash _%key183140%_) _%seed183144%_))
               (_%size183149%_ (vector-length _%table183143%_))
               (_%entries183152%_ (##fxquotient _%size183149%_ '2))
               (_%start183155%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183146%_ _%entries183152%_)
                 '1)))
          (let _%loop183159%_ ((_%probe183162%_ _%start183155%_)
                               (_%i183164%_ '1)
                               (_%deleted183166%_ '#f))
            (let ((_%k183169%_ (vector-ref _%table183143%_ _%probe183162%_)))
              (if (eq? _%k183169%_ (macro-unused-obj))
                  (if _%deleted183166%_
                      (begin
                        (vector-set!
                         _%table183143%_
                         _%deleted183166%_
                         _%key183140%_)
                        (vector-set!
                         _%table183143%_
                         (fx+ _%deleted183166%_ '1)
                         _%value183141%_)
                        (&raw-table-count-set!
                         _%tab183139%_
                         (let ((_g185502_ (&raw-table-count _%tab183139%_))
                               (_g185503_ '1))
                           (let ((_g185504_ (##fx+? _g185502_ _g185503_)))
                             (if _g185504_
                                 _g185504_
                                 (fx+ _g185502_ _g185503_))))))
                      (begin
                        (vector-set!
                         _%table183143%_
                         _%probe183162%_
                         _%key183140%_)
                        (vector-set!
                         _%table183143%_
                         (let ((_g185505_ _%probe183162%_) (_g185506_ '1))
                           (let ((_g185507_ (##fx+? _g185505_ _g185506_)))
                             (if _g185507_
                                 _g185507_
                                 (fx+ _g185505_ _g185506_))))
                         _%value183141%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab183139%_
                           (let ((_g185509_ (&raw-table-free _%tab183139%_))
                                 (_g185510_ '1))
                             (let ((_g185511_ (##fx-? _g185509_ _g185510_)))
                               (if _g185511_
                                   _g185511_
                                   (fx- _g185509_ _g185510_)))))
                          (&raw-table-count-set!
                           _%tab183139%_
                           (let ((_g185513_ (&raw-table-count _%tab183139%_))
                                 (_g185514_ '1))
                             (let ((_g185515_ (##fx+? _g185513_ _g185514_)))
                               (if _g185515_
                                   _g185515_
                                   (fx+ _g185513_ _g185514_))))))))
                  (if (eq? _%k183169%_ (macro-deleted-obj))
                      (_%loop183159%_
                       (let ((_%next-probe183176%_
                              (fx+ _%start183155%_
                                   _%i183164%_
                                   (let ((_g185516_ _%i183164%_)
                                         (_g185517_ _%i183164%_))
                                     (let ((_g185518_
                                            (##fx*? _g185516_ _g185517_)))
                                       (if _g185518_
                                           _g185518_
                                           (fx* _g185516_ _g185517_)))))))
                         (fxmodulo _%next-probe183176%_ _%size183149%_))
                       (let ((_g185519_ _%i183164%_) (_g185520_ '1))
                         (let ((_g185521_ (##fx+? _g185519_ _g185520_)))
                           (if _g185521_ _g185521_ (fx+ _g185519_ _g185520_))))
                       (let ((_%$e183179%_ _%deleted183166%_))
                         (if _%$e183179%_ _%$e183179%_ _%probe183162%_)))
                      (if (##string=? _%key183140%_ _%k183169%_)
                          (let ()
                            (vector-set!
                             _%table183143%_
                             _%probe183162%_
                             _%key183140%_)
                            (vector-set!
                             _%table183143%_
                             (let ((_g185522_ _%probe183162%_) (_g185523_ '1))
                               (let ((_g185524_ (##fx+? _g185522_ _g185523_)))
                                 (if _g185524_
                                     _g185524_
                                     (fx+ _g185522_ _g185523_))))
                             _%value183141%_))
                          (_%loop183159%_
                           (let ((_%next-probe183184%_
                                  (fx+ _%start183155%_
                                       _%i183164%_
                                       (let ((_g185525_ _%i183164%_)
                                             (_g185526_ _%i183164%_))
                                         (let ((_g185527_
                                                (##fx*? _g185525_ _g185526_)))
                                           (if _g185527_
                                               _g185527_
                                               (fx* _g185525_ _g185526_)))))))
                             (fxmodulo _%next-probe183184%_ _%size183149%_))
                           (let ((_g185528_ _%i183164%_) (_g185529_ '1))
                             (let ((_g185530_ (##fx+? _g185528_ _g185529_)))
                               (if _g185530_
                                   _g185530_
                                   (fx+ _g185528_ _g185529_))))
                           _%deleted183166%_))))))))))
  (define string-table-set!
    (lambda (_%tab183135%_ _%key183136%_ _%value183137%_)
      (if (##fx< (&raw-table-free _%tab183135%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab183135%_))
                  '4))
          (__raw-table-rehash! _%tab183135%_)
          '#!void)
      (__string-table-set! _%tab183135%_ _%key183136%_ _%value183137%_)))
  (define string-table-set!/lock
    (lambda (_%tab183105%_ _%key183106%_ _%value183107%_)
      (let ((_%lock183110%_ (&raw-table-lock _%tab183105%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183115%_ ((_%spin183118%_ '0))
            (if (##fx= (##vector-cas! _%lock183110%_ '0 '1 '0) '0)
                (##vector-set! _%lock183110%_ '1 (current-thread))
                (if (##fx< _%spin183118%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183115%_ (##fx+ _%spin183118%_ '1)))
                    (let ((_%owner183124%_ (##vector-ref _%lock183110%_ '1)))
                      (if (eq? _%owner183124%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183124%_)
                              (let () (##thread-yield!) (_%again183115%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183130%_
               (string-table-set!
                _%tab183105%_
                _%key183106%_
                _%value183107%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183110%_ '1 '#f)
              (##vector-cas! _%lock183110%_ '0 '0 '1)))
          _%$r183130%_))))
  (define __string-table-update!
    (lambda (_%tab183046%_
             _%key183047%_
             _%string-table-update!183048%_
             _%default183049%_)
      (let ((_%table183051%_ (&raw-table-table _%tab183046%_))
            (_%seed183052%_ (&raw-table-seed _%tab183046%_)))
        (let* ((_%h183054%_
                (fxxor (##string=?-hash _%key183047%_) _%seed183052%_))
               (_%size183057%_ (vector-length _%table183051%_))
               (_%entries183060%_ (##fxquotient _%size183057%_ '2))
               (_%start183063%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183054%_ _%entries183060%_)
                 '1)))
          (let _%loop183067%_ ((_%probe183070%_ _%start183063%_)
                               (_%i183072%_ '1)
                               (_%deleted183074%_ '#f))
            (let ((_%k183077%_ (vector-ref _%table183051%_ _%probe183070%_)))
              (if (eq? _%k183077%_ (macro-unused-obj))
                  (let ((_%value183084%_
                         (_%string-table-update!183048%_ _%default183049%_))
                        (_%slot183086%_
                         (let ((_%$e183081%_ _%deleted183074%_))
                           (if _%$e183081%_ _%$e183081%_ _%probe183070%_))))
                    (vector-set! _%table183051%_ _%slot183086%_ _%key183047%_)
                    (vector-set!
                     _%table183051%_
                     (fx+ _%slot183086%_ '1)
                     _%value183084%_)
                    (if _%deleted183074%_
                        (&raw-table-count-set!
                         _%tab183046%_
                         (let ((_g185534_ (&raw-table-count _%tab183046%_))
                               (_g185535_ '1))
                           (let ((_g185536_ (##fx+? _g185534_ _g185535_)))
                             (if _g185536_
                                 _g185536_
                                 (fx+ _g185534_ _g185535_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab183046%_
                           (let ((_g185538_ (&raw-table-free _%tab183046%_))
                                 (_g185539_ '1))
                             (let ((_g185540_ (##fx-? _g185538_ _g185539_)))
                               (if _g185540_
                                   _g185540_
                                   (fx- _g185538_ _g185539_)))))
                          (&raw-table-count-set!
                           _%tab183046%_
                           (let ((_g185542_ (&raw-table-count _%tab183046%_))
                                 (_g185543_ '1))
                             (let ((_g185544_ (##fx+? _g185542_ _g185543_)))
                               (if _g185544_
                                   _g185544_
                                   (fx+ _g185542_ _g185543_))))))))
                  (if (eq? _%k183077%_ (macro-deleted-obj))
                      (_%loop183067%_
                       (let ((_%next-probe183092%_
                              (fx+ _%start183063%_
                                   _%i183072%_
                                   (let ((_g185545_ _%i183072%_)
                                         (_g185546_ _%i183072%_))
                                     (let ((_g185547_
                                            (##fx*? _g185545_ _g185546_)))
                                       (if _g185547_
                                           _g185547_
                                           (fx* _g185545_ _g185546_)))))))
                         (fxmodulo _%next-probe183092%_ _%size183057%_))
                       (let ((_g185548_ _%i183072%_) (_g185549_ '1))
                         (let ((_g185550_ (##fx+? _g185548_ _g185549_)))
                           (if _g185550_ _g185550_ (fx+ _g185548_ _g185549_))))
                       (let ((_%$e183095%_ _%deleted183074%_))
                         (if _%$e183095%_ _%$e183095%_ _%probe183070%_)))
                      (if (##string=? _%key183047%_ _%k183077%_)
                          (let ((_%value183099%_
                                 (_%string-table-update!183048%_
                                  (vector-ref
                                   _%table183051%_
                                   (let ((_g185551_ _%probe183070%_)
                                         (_g185552_ '1))
                                     (let ((_g185553_
                                            (##fx+? _g185551_ _g185552_)))
                                       (if _g185553_
                                           _g185553_
                                           (fx+ _g185551_ _g185552_))))))))
                            (vector-set!
                             _%table183051%_
                             _%probe183070%_
                             _%key183047%_)
                            (vector-set!
                             _%table183051%_
                             (let ((_g185554_ _%probe183070%_) (_g185555_ '1))
                               (let ((_g185556_ (##fx+? _g185554_ _g185555_)))
                                 (if _g185556_
                                     _g185556_
                                     (fx+ _g185554_ _g185555_))))
                             _%value183099%_))
                          (_%loop183067%_
                           (let ((_%next-probe183102%_
                                  (fx+ _%start183063%_
                                       _%i183072%_
                                       (let ((_g185557_ _%i183072%_)
                                             (_g185558_ _%i183072%_))
                                         (let ((_g185559_
                                                (##fx*? _g185557_ _g185558_)))
                                           (if _g185559_
                                               _g185559_
                                               (fx* _g185557_ _g185558_)))))))
                             (fxmodulo _%next-probe183102%_ _%size183057%_))
                           (let ((_g185560_ _%i183072%_) (_g185561_ '1))
                             (let ((_g185562_ (##fx+? _g185560_ _g185561_)))
                               (if _g185562_
                                   _g185562_
                                   (fx+ _g185560_ _g185561_))))
                           _%deleted183074%_))))))))))
  (define string-table-update!
    (lambda (_%tab183041%_
             _%key183042%_
             _%string-table-update!183043%_
             _%default183044%_)
      (if (##fx< (&raw-table-free _%tab183041%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab183041%_))
                  '4))
          (__raw-table-rehash! _%tab183041%_)
          '#!void)
      (__string-table-update!
       _%tab183041%_
       _%key183042%_
       _%string-table-update!183043%_
       _%default183044%_)))
  (define string-table-update!/lock
    (lambda (_%tab183010%_
             _%key183011%_
             _%string-table-update!183012%_
             _%default183013%_)
      (let ((_%lock183016%_ (&raw-table-lock _%tab183010%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183021%_ ((_%spin183024%_ '0))
            (if (##fx= (##vector-cas! _%lock183016%_ '0 '1 '0) '0)
                (##vector-set! _%lock183016%_ '1 (current-thread))
                (if (##fx< _%spin183024%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183021%_ (##fx+ _%spin183024%_ '1)))
                    (let ((_%owner183030%_ (##vector-ref _%lock183016%_ '1)))
                      (if (eq? _%owner183030%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183030%_)
                              (let () (##thread-yield!) (_%again183021%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183036%_
               (_%string-table-update!183012%_
                _%tab183010%_
                _%key183011%_
                _%string-table-update!183012%_
                _%default183013%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183016%_ '1 '#f)
              (##vector-cas! _%lock183016%_ '0 '0 '1)))
          _%$r183036%_))))
  (define string-table-delete!
    (lambda (_%tab182967%_ _%key182968%_)
      (let ((_%table182970%_ (&raw-table-table _%tab182967%_))
            (_%seed182972%_ (&raw-table-seed _%tab182967%_)))
        (let* ((_%h182975%_
                (fxxor (##string=?-hash _%key182968%_) _%seed182972%_))
               (_%size182978%_ (vector-length _%table182970%_))
               (_%entries182981%_ (##fxquotient _%size182978%_ '2))
               (_%start182984%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h182975%_ _%entries182981%_)
                 '1)))
          (let _%loop182988%_ ((_%probe182991%_ _%start182984%_)
                               (_%i182993%_ '1))
            (let ((_%k182996%_ (vector-ref _%table182970%_ _%probe182991%_)))
              (if (eq? _%k182996%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k182996%_ (macro-deleted-obj))
                      (_%loop182988%_
                       (let ((_%next-probe183001%_
                              (fx+ _%start182984%_
                                   _%i182993%_
                                   (let ((_g185565_ _%i182993%_)
                                         (_g185566_ _%i182993%_))
                                     (let ((_g185567_
                                            (##fx*? _g185565_ _g185566_)))
                                       (if _g185567_
                                           _g185567_
                                           (fx* _g185565_ _g185566_)))))))
                         (fxmodulo _%next-probe183001%_ _%size182978%_))
                       (let ((_g185568_ _%i182993%_) (_g185569_ '1))
                         (let ((_g185570_ (##fx+? _g185568_ _g185569_)))
                           (if _g185570_
                               _g185570_
                               (fx+ _g185568_ _g185569_)))))
                      (if (##string=? _%key182968%_ _%k182996%_)
                          (let ()
                            (vector-set!
                             _%table182970%_
                             _%probe182991%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table182970%_
                             (let ((_g185571_ _%probe182991%_) (_g185572_ '1))
                               (let ((_g185573_ (##fx+? _g185571_ _g185572_)))
                                 (if _g185573_
                                     _g185573_
                                     (fx+ _g185571_ _g185572_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab182967%_
                             (let ((_g185575_ (&raw-table-count _%tab182967%_))
                                   (_g185576_ '1))
                               (let ((_g185577_ (##fx-? _g185575_ _g185576_)))
                                 (if _g185577_
                                     _g185577_
                                     (fx- _g185575_ _g185576_))))))
                          (_%loop182988%_
                           (let ((_%next-probe183007%_
                                  (fx+ _%start182984%_
                                       _%i182993%_
                                       (let ((_g185578_ _%i182993%_)
                                             (_g185579_ _%i182993%_))
                                         (let ((_g185580_
                                                (##fx*? _g185578_ _g185579_)))
                                           (if _g185580_
                                               _g185580_
                                               (fx* _g185578_ _g185579_)))))))
                             (fxmodulo _%next-probe183007%_ _%size182978%_))
                           (let ((_g185581_ _%i182993%_) (_g185582_ '1))
                             (let ((_g185583_ (##fx+? _g185581_ _g185582_)))
                               (if _g185583_
                                   _g185583_
                                   (fx+ _g185581_ _g185582_))))))))))))))
  (define string-table-delete!/lock
    (lambda (_%tab182937%_ _%key182939%_)
      (let ((_%lock182942%_ (&raw-table-lock _%tab182937%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again182947%_ ((_%spin182950%_ '0))
            (if (##fx= (##vector-cas! _%lock182942%_ '0 '1 '0) '0)
                (##vector-set! _%lock182942%_ '1 (current-thread))
                (if (##fx< _%spin182950%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again182947%_ (##fx+ _%spin182950%_ '1)))
                    (let ((_%owner182956%_ (##vector-ref _%lock182942%_ '1)))
                      (if (eq? _%owner182956%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner182956%_)
                              (let () (##thread-yield!) (_%again182947%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r182962%_
               (string-table-delete! _%tab182937%_ _%key182939%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock182942%_ '1 '#f)
              (##vector-cas! _%lock182942%_ '0 '0 '1)))
          _%$r182962%_))))
  (define make-immediate-table__%
    (lambda (_%size-hint182919%_ _%seed182920%_)
      (make-raw-table__1
       _%size-hint182919%_
       immediate-hash
       eq?
       _%seed182920%_)))
  (define make-immediate-table__0
    (lambda ()
      (let* ((_%size-hint182926%_ '#f) (_%seed182928%_ '0))
        (make-immediate-table__% _%size-hint182926%_ _%seed182928%_))))
  (define make-immediate-table__1
    (lambda (_%size-hint182930%_)
      (let ((_%seed182932%_ '0))
        (make-immediate-table__% _%size-hint182930%_ _%seed182932%_))))
  (define make-immediate-table
    (lambda (#!optional
             (_g185711_ '#!missing-argument)
             (_g185712_ '#!missing-argument))
      (cond ((##eq? _g185711_ '#!missing-argument) (make-immediate-table__0))
            ((##eq? _g185712_ '#!missing-argument)
             (make-immediate-table__1 _g185711_))
            (else (make-immediate-table__% _g185711_ _g185712_)))))
  (define make-immediate-table/lock__%
    (lambda (_%size-hint182899%_ _%seed182901%_)
      (make-raw-table/lock__%
       _%size-hint182899%_
       immediate-hash
       eq?
       _%seed182901%_)))
  (define make-immediate-table/lock__0
    (lambda ()
      (let* ((_%size-hint182907%_ '#f) (_%seed182909%_ '0))
        (make-immediate-table/lock__% _%size-hint182907%_ _%seed182909%_))))
  (define make-immediate-table/lock__1
    (lambda (_%size-hint182911%_)
      (let ((_%seed182913%_ '0))
        (make-immediate-table/lock__% _%size-hint182911%_ _%seed182913%_))))
  (define make-immediate-table/lock
    (lambda (#!optional
             (_g185713_ '#!missing-argument)
             (_g185714_ '#!missing-argument))
      (cond ((##eq? _g185713_ '#!missing-argument)
             (make-immediate-table/lock__0))
            ((##eq? _g185714_ '#!missing-argument)
             (make-immediate-table/lock__1 _g185713_))
            (else (make-immediate-table/lock__% _g185713_ _g185714_)))))
  (define immediate-table-ref
    (lambda (_%tab182852%_ _%key182853%_ _%default182854%_)
      (let ((_%table182856%_ (&raw-table-table _%tab182852%_))
            (_%seed182857%_ (&raw-table-seed _%tab182852%_)))
        (let* ((_%h182859%_
                (fxxor (immediate-hash _%key182853%_) _%seed182857%_))
               (_%size182862%_ (vector-length _%table182856%_))
               (_%entries182865%_ (##fxquotient _%size182862%_ '2))
               (_%start182868%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h182859%_ _%entries182865%_)
                 '1)))
          (let _%loop182872%_ ((_%probe182875%_ _%start182868%_)
                               (_%i182877%_ '1)
                               (_%deleted182879%_ '#f))
            (let ((_%k182882%_ (vector-ref _%table182856%_ _%probe182875%_)))
              (if (eq? _%k182882%_ (macro-unused-obj))
                  _%default182854%_
                  (if (eq? _%k182882%_ (macro-deleted-obj))
                      (_%loop182872%_
                       (let ((_%next-probe182887%_
                              (fx+ _%start182868%_
                                   _%i182877%_
                                   (let ((_g185585_ _%i182877%_)
                                         (_g185586_ _%i182877%_))
                                     (let ((_g185587_
                                            (##fx*? _g185585_ _g185586_)))
                                       (if _g185587_
                                           _g185587_
                                           (fx* _g185585_ _g185586_)))))))
                         (fxmodulo _%next-probe182887%_ _%size182862%_))
                       (let ((_g185588_ _%i182877%_) (_g185589_ '1))
                         (let ((_g185590_ (##fx+? _g185588_ _g185589_)))
                           (if _g185590_ _g185590_ (fx+ _g185588_ _g185589_))))
                       (let ((_%$e182890%_ _%deleted182879%_))
                         (if _%$e182890%_ _%$e182890%_ _%probe182875%_)))
                      (if (eq? _%key182853%_ _%k182882%_)
                          (vector-ref
                           _%table182856%_
                           (let ((_g185591_ _%probe182875%_) (_g185592_ '1))
                             (let ((_g185593_ (##fx+? _g185591_ _g185592_)))
                               (if _g185593_
                                   _g185593_
                                   (fx+ _g185591_ _g185592_)))))
                          (_%loop182872%_
                           (let ((_%next-probe182895%_
                                  (fx+ _%start182868%_
                                       _%i182877%_
                                       (let ((_g185594_ _%i182877%_)
                                             (_g185595_ _%i182877%_))
                                         (let ((_g185596_
                                                (##fx*? _g185594_ _g185595_)))
                                           (if _g185596_
                                               _g185596_
                                               (fx* _g185594_ _g185595_)))))))
                             (fxmodulo _%next-probe182895%_ _%size182862%_))
                           (let ((_g185597_ _%i182877%_) (_g185598_ '1))
                             (let ((_g185599_ (##fx+? _g185597_ _g185598_)))
                               (if _g185599_
                                   _g185599_
                                   (fx+ _g185597_ _g185598_))))
                           _%deleted182879%_))))))))))
  (define immediate-table-ref/lock
    (lambda (_%tab182823%_ _%key182824%_ _%default182825%_)
      (let ((_%lock182827%_ (&raw-table-lock _%tab182823%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again182832%_ ((_%spin182835%_ '0))
            (if (##fx= (##vector-cas! _%lock182827%_ '0 '1 '0) '0)
                (##vector-set! _%lock182827%_ '1 (current-thread))
                (if (##fx< _%spin182835%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again182832%_ (##fx+ _%spin182835%_ '1)))
                    (let ((_%owner182841%_ (##vector-ref _%lock182827%_ '1)))
                      (if (eq? _%owner182841%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner182841%_)
                              (let () (##thread-yield!) (_%again182832%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r182847%_
               (immediate-table-ref
                _%tab182823%_
                _%key182824%_
                _%default182825%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock182827%_ '1 '#f)
              (##vector-cas! _%lock182827%_ '0 '0 '1)))
          _%$r182847%_))))
  (define __immediate-table-set!
    (lambda (_%tab182775%_ _%key182776%_ _%value182777%_)
      (let ((_%table182779%_ (&raw-table-table _%tab182775%_))
            (_%seed182780%_ (&raw-table-seed _%tab182775%_)))
        (let* ((_%h182782%_
                (fxxor (immediate-hash _%key182776%_) _%seed182780%_))
               (_%size182785%_ (vector-length _%table182779%_))
               (_%entries182788%_ (##fxquotient _%size182785%_ '2))
               (_%start182791%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h182782%_ _%entries182788%_)
                 '1)))
          (let _%loop182795%_ ((_%probe182798%_ _%start182791%_)
                               (_%i182800%_ '1)
                               (_%deleted182802%_ '#f))
            (let ((_%k182805%_ (vector-ref _%table182779%_ _%probe182798%_)))
              (if (eq? _%k182805%_ (macro-unused-obj))
                  (if _%deleted182802%_
                      (begin
                        (vector-set!
                         _%table182779%_
                         _%deleted182802%_
                         _%key182776%_)
                        (vector-set!
                         _%table182779%_
                         (fx+ _%deleted182802%_ '1)
                         _%value182777%_)
                        (&raw-table-count-set!
                         _%tab182775%_
                         (let ((_g185602_ (&raw-table-count _%tab182775%_))
                               (_g185603_ '1))
                           (let ((_g185604_ (##fx+? _g185602_ _g185603_)))
                             (if _g185604_
                                 _g185604_
                                 (fx+ _g185602_ _g185603_))))))
                      (begin
                        (vector-set!
                         _%table182779%_
                         _%probe182798%_
                         _%key182776%_)
                        (vector-set!
                         _%table182779%_
                         (let ((_g185605_ _%probe182798%_) (_g185606_ '1))
                           (let ((_g185607_ (##fx+? _g185605_ _g185606_)))
                             (if _g185607_
                                 _g185607_
                                 (fx+ _g185605_ _g185606_))))
                         _%value182777%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab182775%_
                           (let ((_g185609_ (&raw-table-free _%tab182775%_))
                                 (_g185610_ '1))
                             (let ((_g185611_ (##fx-? _g185609_ _g185610_)))
                               (if _g185611_
                                   _g185611_
                                   (fx- _g185609_ _g185610_)))))
                          (&raw-table-count-set!
                           _%tab182775%_
                           (let ((_g185613_ (&raw-table-count _%tab182775%_))
                                 (_g185614_ '1))
                             (let ((_g185615_ (##fx+? _g185613_ _g185614_)))
                               (if _g185615_
                                   _g185615_
                                   (fx+ _g185613_ _g185614_))))))))
                  (if (eq? _%k182805%_ (macro-deleted-obj))
                      (_%loop182795%_
                       (let ((_%next-probe182812%_
                              (fx+ _%start182791%_
                                   _%i182800%_
                                   (let ((_g185616_ _%i182800%_)
                                         (_g185617_ _%i182800%_))
                                     (let ((_g185618_
                                            (##fx*? _g185616_ _g185617_)))
                                       (if _g185618_
                                           _g185618_
                                           (fx* _g185616_ _g185617_)))))))
                         (fxmodulo _%next-probe182812%_ _%size182785%_))
                       (let ((_g185619_ _%i182800%_) (_g185620_ '1))
                         (let ((_g185621_ (##fx+? _g185619_ _g185620_)))
                           (if _g185621_ _g185621_ (fx+ _g185619_ _g185620_))))
                       (let ((_%$e182815%_ _%deleted182802%_))
                         (if _%$e182815%_ _%$e182815%_ _%probe182798%_)))
                      (if (eq? _%key182776%_ _%k182805%_)
                          (let ()
                            (vector-set!
                             _%table182779%_
                             _%probe182798%_
                             _%key182776%_)
                            (vector-set!
                             _%table182779%_
                             (let ((_g185622_ _%probe182798%_) (_g185623_ '1))
                               (let ((_g185624_ (##fx+? _g185622_ _g185623_)))
                                 (if _g185624_
                                     _g185624_
                                     (fx+ _g185622_ _g185623_))))
                             _%value182777%_))
                          (_%loop182795%_
                           (let ((_%next-probe182820%_
                                  (fx+ _%start182791%_
                                       _%i182800%_
                                       (let ((_g185625_ _%i182800%_)
                                             (_g185626_ _%i182800%_))
                                         (let ((_g185627_
                                                (##fx*? _g185625_ _g185626_)))
                                           (if _g185627_
                                               _g185627_
                                               (fx* _g185625_ _g185626_)))))))
                             (fxmodulo _%next-probe182820%_ _%size182785%_))
                           (let ((_g185628_ _%i182800%_) (_g185629_ '1))
                             (let ((_g185630_ (##fx+? _g185628_ _g185629_)))
                               (if _g185630_
                                   _g185630_
                                   (fx+ _g185628_ _g185629_))))
                           _%deleted182802%_))))))))))
  (define immediate-table-set!
    (lambda (_%tab182771%_ _%key182772%_ _%value182773%_)
      (if (##fx< (&raw-table-free _%tab182771%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab182771%_))
                  '4))
          (__raw-table-rehash! _%tab182771%_)
          '#!void)
      (__immediate-table-set! _%tab182771%_ _%key182772%_ _%value182773%_)))
  (define immediate-table-set!/lock
    (lambda (_%tab182741%_ _%key182742%_ _%value182743%_)
      (let ((_%lock182746%_ (&raw-table-lock _%tab182741%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again182751%_ ((_%spin182754%_ '0))
            (if (##fx= (##vector-cas! _%lock182746%_ '0 '1 '0) '0)
                (##vector-set! _%lock182746%_ '1 (current-thread))
                (if (##fx< _%spin182754%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again182751%_ (##fx+ _%spin182754%_ '1)))
                    (let ((_%owner182760%_ (##vector-ref _%lock182746%_ '1)))
                      (if (eq? _%owner182760%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner182760%_)
                              (let () (##thread-yield!) (_%again182751%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r182766%_
               (immediate-table-set!
                _%tab182741%_
                _%key182742%_
                _%value182743%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock182746%_ '1 '#f)
              (##vector-cas! _%lock182746%_ '0 '0 '1)))
          _%$r182766%_))))
  (define __immediate-table-update!
    (lambda (_%tab182682%_
             _%key182683%_
             _%immediate-table-update!182684%_
             _%default182685%_)
      (let ((_%table182687%_ (&raw-table-table _%tab182682%_))
            (_%seed182688%_ (&raw-table-seed _%tab182682%_)))
        (let* ((_%h182690%_
                (fxxor (immediate-hash _%key182683%_) _%seed182688%_))
               (_%size182693%_ (vector-length _%table182687%_))
               (_%entries182696%_ (##fxquotient _%size182693%_ '2))
               (_%start182699%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h182690%_ _%entries182696%_)
                 '1)))
          (let _%loop182703%_ ((_%probe182706%_ _%start182699%_)
                               (_%i182708%_ '1)
                               (_%deleted182710%_ '#f))
            (let ((_%k182713%_ (vector-ref _%table182687%_ _%probe182706%_)))
              (if (eq? _%k182713%_ (macro-unused-obj))
                  (let ((_%value182720%_
                         (_%immediate-table-update!182684%_ _%default182685%_))
                        (_%slot182722%_
                         (let ((_%$e182717%_ _%deleted182710%_))
                           (if _%$e182717%_ _%$e182717%_ _%probe182706%_))))
                    (vector-set! _%table182687%_ _%slot182722%_ _%key182683%_)
                    (vector-set!
                     _%table182687%_
                     (fx+ _%slot182722%_ '1)
                     _%value182720%_)
                    (if _%deleted182710%_
                        (&raw-table-count-set!
                         _%tab182682%_
                         (let ((_g185634_ (&raw-table-count _%tab182682%_))
                               (_g185635_ '1))
                           (let ((_g185636_ (##fx+? _g185634_ _g185635_)))
                             (if _g185636_
                                 _g185636_
                                 (fx+ _g185634_ _g185635_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab182682%_
                           (let ((_g185638_ (&raw-table-free _%tab182682%_))
                                 (_g185639_ '1))
                             (let ((_g185640_ (##fx-? _g185638_ _g185639_)))
                               (if _g185640_
                                   _g185640_
                                   (fx- _g185638_ _g185639_)))))
                          (&raw-table-count-set!
                           _%tab182682%_
                           (let ((_g185642_ (&raw-table-count _%tab182682%_))
                                 (_g185643_ '1))
                             (let ((_g185644_ (##fx+? _g185642_ _g185643_)))
                               (if _g185644_
                                   _g185644_
                                   (fx+ _g185642_ _g185643_))))))))
                  (if (eq? _%k182713%_ (macro-deleted-obj))
                      (_%loop182703%_
                       (let ((_%next-probe182728%_
                              (fx+ _%start182699%_
                                   _%i182708%_
                                   (let ((_g185645_ _%i182708%_)
                                         (_g185646_ _%i182708%_))
                                     (let ((_g185647_
                                            (##fx*? _g185645_ _g185646_)))
                                       (if _g185647_
                                           _g185647_
                                           (fx* _g185645_ _g185646_)))))))
                         (fxmodulo _%next-probe182728%_ _%size182693%_))
                       (let ((_g185648_ _%i182708%_) (_g185649_ '1))
                         (let ((_g185650_ (##fx+? _g185648_ _g185649_)))
                           (if _g185650_ _g185650_ (fx+ _g185648_ _g185649_))))
                       (let ((_%$e182731%_ _%deleted182710%_))
                         (if _%$e182731%_ _%$e182731%_ _%probe182706%_)))
                      (if (eq? _%key182683%_ _%k182713%_)
                          (let ((_%value182735%_
                                 (_%immediate-table-update!182684%_
                                  (vector-ref
                                   _%table182687%_
                                   (let ((_g185651_ _%probe182706%_)
                                         (_g185652_ '1))
                                     (let ((_g185653_
                                            (##fx+? _g185651_ _g185652_)))
                                       (if _g185653_
                                           _g185653_
                                           (fx+ _g185651_ _g185652_))))))))
                            (vector-set!
                             _%table182687%_
                             _%probe182706%_
                             _%key182683%_)
                            (vector-set!
                             _%table182687%_
                             (let ((_g185654_ _%probe182706%_) (_g185655_ '1))
                               (let ((_g185656_ (##fx+? _g185654_ _g185655_)))
                                 (if _g185656_
                                     _g185656_
                                     (fx+ _g185654_ _g185655_))))
                             _%value182735%_))
                          (_%loop182703%_
                           (let ((_%next-probe182738%_
                                  (fx+ _%start182699%_
                                       _%i182708%_
                                       (let ((_g185657_ _%i182708%_)
                                             (_g185658_ _%i182708%_))
                                         (let ((_g185659_
                                                (##fx*? _g185657_ _g185658_)))
                                           (if _g185659_
                                               _g185659_
                                               (fx* _g185657_ _g185658_)))))))
                             (fxmodulo _%next-probe182738%_ _%size182693%_))
                           (let ((_g185660_ _%i182708%_) (_g185661_ '1))
                             (let ((_g185662_ (##fx+? _g185660_ _g185661_)))
                               (if _g185662_
                                   _g185662_
                                   (fx+ _g185660_ _g185661_))))
                           _%deleted182710%_))))))))))
  (define immediate-table-update!
    (lambda (_%tab182677%_
             _%key182678%_
             _%immediate-table-update!182679%_
             _%default182680%_)
      (if (##fx< (&raw-table-free _%tab182677%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab182677%_))
                  '4))
          (__raw-table-rehash! _%tab182677%_)
          '#!void)
      (__immediate-table-update!
       _%tab182677%_
       _%key182678%_
       _%immediate-table-update!182679%_
       _%default182680%_)))
  (define immediate-table-update!/lock
    (lambda (_%tab182646%_
             _%key182647%_
             _%immediate-table-update!182648%_
             _%default182649%_)
      (let ((_%lock182652%_ (&raw-table-lock _%tab182646%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again182657%_ ((_%spin182660%_ '0))
            (if (##fx= (##vector-cas! _%lock182652%_ '0 '1 '0) '0)
                (##vector-set! _%lock182652%_ '1 (current-thread))
                (if (##fx< _%spin182660%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again182657%_ (##fx+ _%spin182660%_ '1)))
                    (let ((_%owner182666%_ (##vector-ref _%lock182652%_ '1)))
                      (if (eq? _%owner182666%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner182666%_)
                              (let () (##thread-yield!) (_%again182657%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r182672%_
               (_%immediate-table-update!182648%_
                _%tab182646%_
                _%key182647%_
                _%immediate-table-update!182648%_
                _%default182649%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock182652%_ '1 '#f)
              (##vector-cas! _%lock182652%_ '0 '0 '1)))
          _%$r182672%_))))
  (define immediate-table-delete!
    (lambda (_%tab182603%_ _%key182604%_)
      (let ((_%table182606%_ (&raw-table-table _%tab182603%_))
            (_%seed182608%_ (&raw-table-seed _%tab182603%_)))
        (let* ((_%h182611%_
                (fxxor (immediate-hash _%key182604%_) _%seed182608%_))
               (_%size182614%_ (vector-length _%table182606%_))
               (_%entries182617%_ (##fxquotient _%size182614%_ '2))
               (_%start182620%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h182611%_ _%entries182617%_)
                 '1)))
          (let _%loop182624%_ ((_%probe182627%_ _%start182620%_)
                               (_%i182629%_ '1))
            (let ((_%k182632%_ (vector-ref _%table182606%_ _%probe182627%_)))
              (if (eq? _%k182632%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k182632%_ (macro-deleted-obj))
                      (_%loop182624%_
                       (let ((_%next-probe182637%_
                              (fx+ _%start182620%_
                                   _%i182629%_
                                   (let ((_g185665_ _%i182629%_)
                                         (_g185666_ _%i182629%_))
                                     (let ((_g185667_
                                            (##fx*? _g185665_ _g185666_)))
                                       (if _g185667_
                                           _g185667_
                                           (fx* _g185665_ _g185666_)))))))
                         (fxmodulo _%next-probe182637%_ _%size182614%_))
                       (let ((_g185668_ _%i182629%_) (_g185669_ '1))
                         (let ((_g185670_ (##fx+? _g185668_ _g185669_)))
                           (if _g185670_
                               _g185670_
                               (fx+ _g185668_ _g185669_)))))
                      (if (eq? _%key182604%_ _%k182632%_)
                          (let ()
                            (vector-set!
                             _%table182606%_
                             _%probe182627%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table182606%_
                             (let ((_g185671_ _%probe182627%_) (_g185672_ '1))
                               (let ((_g185673_ (##fx+? _g185671_ _g185672_)))
                                 (if _g185673_
                                     _g185673_
                                     (fx+ _g185671_ _g185672_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab182603%_
                             (let ((_g185675_ (&raw-table-count _%tab182603%_))
                                   (_g185676_ '1))
                               (let ((_g185677_ (##fx-? _g185675_ _g185676_)))
                                 (if _g185677_
                                     _g185677_
                                     (fx- _g185675_ _g185676_))))))
                          (_%loop182624%_
                           (let ((_%next-probe182643%_
                                  (fx+ _%start182620%_
                                       _%i182629%_
                                       (let ((_g185678_ _%i182629%_)
                                             (_g185679_ _%i182629%_))
                                         (let ((_g185680_
                                                (##fx*? _g185678_ _g185679_)))
                                           (if _g185680_
                                               _g185680_
                                               (fx* _g185678_ _g185679_)))))))
                             (fxmodulo _%next-probe182643%_ _%size182614%_))
                           (let ((_g185681_ _%i182629%_) (_g185682_ '1))
                             (let ((_g185683_ (##fx+? _g185681_ _g185682_)))
                               (if _g185683_
                                   _g185683_
                                   (fx+ _g185681_ _g185682_))))))))))))))
  (define immediate-table-delete!/lock
    (lambda (_%tab182573%_ _%key182575%_)
      (let ((_%lock182578%_ (&raw-table-lock _%tab182573%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again182583%_ ((_%spin182586%_ '0))
            (if (##fx= (##vector-cas! _%lock182578%_ '0 '1 '0) '0)
                (##vector-set! _%lock182578%_ '1 (current-thread))
                (if (##fx< _%spin182586%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again182583%_ (##fx+ _%spin182586%_ '1)))
                    (let ((_%owner182592%_ (##vector-ref _%lock182578%_ '1)))
                      (if (eq? _%owner182592%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner182592%_)
                              (let () (##thread-yield!) (_%again182583%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r182598%_
               (immediate-table-delete! _%tab182573%_ _%key182575%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock182578%_ '1 '#f)
              (##vector-cas! _%lock182578%_ '0 '0 '1)))
          _%$r182598%_))))
  (define unused-obj (values (macro-unused-obj)))
  (define deleted-obj (values (macro-deleted-obj)))
  (define __gc-table::t.id 'gerbil#__gc-table::t)
  (define __gc-table::t
    (##structure
     ##type-type
     __gc-table::t.id
     'gc-table
     '26
     '#f
     '#(gcht 5 #f immediate 5 #f lock 5 #f)))
  (define __gc-table-loads '#f64(.45 .6363961030678927 .9))
  (define &gc-table-gcht
    (lambda (_%tab182571%_)
      (##unchecked-structure-ref
       _%tab182571%_
       '1
       __gc-table::t
       'gc-table-gcht)))
  (define &gc-table-immediate
    (lambda (_%tab182569%_)
      (##unchecked-structure-ref
       _%tab182569%_
       '2
       __gc-table::t
       'gc-table-immediate)))
  (define &gc-table-lock
    (lambda (_%tab182567%_)
      (##unchecked-structure-ref
       _%tab182567%_
       '3
       __gc-table::t
       'gc-table-lock)))
  (define &gc-table-gcht-set!
    (lambda (_%tab182564%_ _%val182565%_)
      (##unchecked-structure-set!
       _%tab182564%_
       _%val182565%_
       '1
       __gc-table::t
       'gc-table-gcht-set!)))
  (define &gc-table-immediate-set!
    (lambda (_%tab182561%_ _%val182562%_)
      (##unchecked-structure-set!
       _%tab182561%_
       _%val182562%_
       '2
       __gc-table::t
       'gc-table-immediate-set!)))
  (define &gc-table-lock-set!
    (lambda (_%tab182558%_ _%val182559%_)
      (##unchecked-structure-set!
       _%tab182558%_
       _%val182559%_
       '3
       __gc-table::t
       'gc-table-lock-set!)))
  (define make-gc-table__%
    (lambda (_%size-hint182522%_
             _%klass182523%_
             _%flags182524%_
             _%lock182525%_)
      (let ((_%gcht182527%_
             (__gc-table-new
              (if (fixnum? _%size-hint182522%_) _%size-hint182522%_ '16)
              _%flags182524%_)))
        (##structure _%klass182523%_ _%gcht182527%_ '#f _%lock182525%_))))
  (define make-gc-table__0
    (lambda (_%size-hint182532%_)
      (let* ((_%klass182534%_ __gc-table::t)
             (_%flags182536%_ '0)
             (_%lock182538%_ '#f))
        (make-gc-table__%
         _%size-hint182532%_
         _%klass182534%_
         _%flags182536%_
         _%lock182538%_))))
  (define make-gc-table__1
    (lambda (_%size-hint182540%_ _%klass182541%_)
      (let* ((_%flags182543%_ '0) (_%lock182545%_ '#f))
        (make-gc-table__%
         _%size-hint182540%_
         _%klass182541%_
         _%flags182543%_
         _%lock182545%_))))
  (define make-gc-table__2
    (lambda (_%size-hint182547%_ _%klass182548%_ _%flags182549%_)
      (let ((_%lock182551%_ '#f))
        (make-gc-table__%
         _%size-hint182547%_
         _%klass182548%_
         _%flags182549%_
         _%lock182551%_))))
  (define make-gc-table
    (lambda (_g185715_
             #!optional
             (_g185716_ '#!missing-argument)
             (_g185717_ '#!missing-argument)
             (_g185718_ '#!missing-argument))
      (cond ((##eq? _g185716_ '#!missing-argument)
             (make-gc-table__0 _g185715_))
            ((##eq? _g185717_ '#!missing-argument)
             (make-gc-table__1 _g185715_ _g185716_))
            ((##eq? _g185718_ '#!missing-argument)
             (make-gc-table__2 _g185715_ _g185716_ _g185717_))
            (else
             (make-gc-table__% _g185715_ _g185716_ _g185717_ _g185718_)))))
  (define make-gc-table/lock__%
    (lambda (_%size-hint182499%_ _%klass182500%_ _%flags182501%_)
      (make-gc-table__%
       _%size-hint182499%_
       _%klass182500%_
       _%flags182501%_
       (vector '0 '#f))))
  (define make-gc-table/lock__0
    (lambda (_%size-hint182506%_)
      (let* ((_%klass182508%_ __gc-table::t) (_%flags182510%_ '0))
        (make-gc-table/lock__%
         _%size-hint182506%_
         _%klass182508%_
         _%flags182510%_))))
  (define make-gc-table/lock__1
    (lambda (_%size-hint182512%_ _%klass182513%_)
      (let ((_%flags182515%_ '0))
        (make-gc-table/lock__%
         _%size-hint182512%_
         _%klass182513%_
         _%flags182515%_))))
  (define make-gc-table/lock
    (lambda (_g185719_
             #!optional
             (_g185720_ '#!missing-argument)
             (_g185721_ '#!missing-argument))
      (cond ((##eq? _g185720_ '#!missing-argument)
             (make-gc-table/lock__0 _g185719_))
            ((##eq? _g185721_ '#!missing-argument)
             (make-gc-table/lock__1 _g185719_ _g185720_))
            (else (make-gc-table/lock__% _g185719_ _g185720_ _g185721_)))))
  (define __gc-table-immediate
    (lambda (_%tab182490%_)
      (let ((_%$e182492%_ (&gc-table-immediate _%tab182490%_)))
        (if _%$e182492%_
            _%$e182492%_
            (let ((_%immediate182496%_ (make-immediate-table__% '#f '0)))
              (&gc-table-immediate-set! _%tab182490%_ _%immediate182496%_)
              _%immediate182496%_)))))
  (define __gc-table-new
    (lambda (_%size182480%_ _%flags182481%_)
      (let* ((_%flags182483%_
              (fxand _%flags182481%_
                     (fxnot (macro-gc-hash-table-flag-need-rehash))))
             (_%flags182485%_
              (fxior _%flags182483%_
                     (macro-gc-hash-table-flag-mem-alloc-keys)))
             (_%gcht182487%_
              (##gc-hash-table-allocate
               _%size182480%_
               _%flags182485%_
               __gc-table-loads)))
        _%gcht182487%_)))
  (define __gc-table-e
    (lambda (_%tab182475%_)
      (declare (not interrupts-enabled))
      (let ((_%gcht182478%_ (&gc-table-gcht _%tab182475%_)))
        (if (##fx= '0
                   (fxand (macro-gc-hash-table-flags _%gcht182478%_)
                          (macro-gc-hash-table-flag-need-rehash)))
            _%gcht182478%_
            (begin
              (__gc-table-rehash! _%tab182475%_)
              (&gc-table-gcht _%tab182475%_))))))
  (define __gc-table-rehash!
    (lambda (_%tab182466%_)
      (let* ((_%old-table182468%_ (&gc-table-gcht _%tab182466%_))
             (_%new-table182470%_
              (##gc-hash-table-resize! _%old-table182468%_ __gc-table-loads))
             (_%gcht182472%_
              (##gc-hash-table-rehash!
               _%old-table182468%_
               _%new-table182470%_)))
        (&gc-table-gcht-set! _%tab182466%_ _%gcht182472%_))))
  (define gc-table-ref
    (lambda (_%tab182450%_ _%key182451%_ _%default182452%_)
      (declare (not interrupts-enabled))
      (if (##mem-allocated? _%key182451%_)
          (let* ((_%gcht182456%_ (__gc-table-e _%tab182450%_))
                 (_%value182458%_
                  (##gc-hash-table-ref _%gcht182456%_ _%key182451%_)))
            (if (eq? _%value182458%_ (macro-unused-obj))
                _%default182452%_
                _%value182458%_))
          (let ((_%$e182460%_ (&gc-table-immediate _%tab182450%_)))
            (if _%$e182460%_
                (let ((_%immediate182463%_ _%$e182460%_))
                  (immediate-table-ref
                   _%immediate182463%_
                   _%key182451%_
                   _%default182452%_))
                _%default182452%_)))))
  (define gc-table-ref/lock
    (lambda (_%tab182424%_ _%key182425%_ _%default182426%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182430%_ ((_%spin182433%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182424%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182424%_)
               '1
               (current-thread))
              (if (##fx< _%spin182433%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182430%_ (##fx+ _%spin182433%_ '1)))
                  (let ((_%owner182439%_
                         (##vector-ref (&gc-table-lock _%tab182424%_) '1)))
                    (if (eq? _%owner182439%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182439%_)
                            (let () (##thread-yield!) (_%again182430%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182445%_
             (gc-table-ref _%tab182424%_ _%key182425%_ _%default182426%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182424%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182424%_) '0 '0 '1)))
        _%$r182445%_)))
  (define gc-table-set!
    (lambda (_%tab182417%_ _%key182418%_ _%value182419%_)
      (declare (not interrupts-enabled))
      (if (##mem-allocated? _%key182418%_)
          (let ((_%gcht182422%_ (__gc-table-e _%tab182417%_)))
            (if (##gc-hash-table-set!
                 _%gcht182422%_
                 _%key182418%_
                 _%value182419%_)
                (begin
                  (__gc-table-rehash! _%tab182417%_)
                  (gc-table-set! _%tab182417%_ _%key182418%_ _%value182419%_))
                '#!void))
          (immediate-table-set!
           (__gc-table-immediate _%tab182417%_)
           _%key182418%_
           _%value182419%_))))
  (define gc-table-set/lock!
    (lambda (_%tab182391%_ _%key182392%_ _%value182393%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182397%_ ((_%spin182400%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182391%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182391%_)
               '1
               (current-thread))
              (if (##fx< _%spin182400%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182397%_ (##fx+ _%spin182400%_ '1)))
                  (let ((_%owner182406%_
                         (##vector-ref (&gc-table-lock _%tab182391%_) '1)))
                    (if (eq? _%owner182406%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182406%_)
                            (let () (##thread-yield!) (_%again182397%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182412%_
             (gc-table-set! _%tab182391%_ _%key182392%_ _%value182393%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182391%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182391%_) '0 '0 '1)))
        _%$r182412%_)))
  (define gc-table-update!
    (lambda (_%tab182384%_ _%key182385%_ _%update182386%_ _%default182387%_)
      (if (##mem-allocated? _%key182385%_)
          (let ((_%value182389%_
                 (gc-table-ref _%tab182384%_ _%key182385%_ _%default182387%_)))
            (gc-table-set!
             _%tab182384%_
             _%key182385%_
             (_%update182386%_ _%value182389%_)))
          (immediate-table-update!
           (__gc-table-immediate _%tab182384%_)
           _%key182385%_
           _%update182386%_
           _%default182387%_))))
  (define gc-table-update!/lock
    (lambda (_%tab182357%_ _%key182358%_ _%update182359%_ _%default182360%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182364%_ ((_%spin182367%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182357%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182357%_)
               '1
               (current-thread))
              (if (##fx< _%spin182367%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182364%_ (##fx+ _%spin182367%_ '1)))
                  (let ((_%owner182373%_
                         (##vector-ref (&gc-table-lock _%tab182357%_) '1)))
                    (if (eq? _%owner182373%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182373%_)
                            (let () (##thread-yield!) (_%again182364%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182379%_
             (gc-table-update!
              _%tab182357%_
              _%key182358%_
              _%update182359%_
              _%default182360%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182357%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182357%_) '0 '0 '1)))
        _%$r182379%_)))
  (define gc-table-delete!
    (lambda (_%tab182345%_ _%key182346%_)
      (declare (not interrupts-enabled))
      (if (##mem-allocated? _%key182346%_)
          (let ((_%gcht182350%_ (__gc-table-e _%tab182345%_)))
            (if (##gc-hash-table-set!
                 _%gcht182350%_
                 _%key182346%_
                 (macro-absent-obj))
                (begin
                  (__gc-table-rehash! _%tab182345%_)
                  (gc-table-delete! _%tab182345%_ _%key182346%_))
                '#!void))
          (let ((_%$e182352%_ (&gc-table-immediate _%tab182345%_)))
            (if _%$e182352%_
                (let ((_%immediate182355%_ _%$e182352%_))
                  (immediate-table-delete! _%immediate182355%_ _%key182346%_))
                '#!void)))))
  (define gc-table-delete!/lock
    (lambda (_%tab182320%_ _%key182321%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182325%_ ((_%spin182328%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182320%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182320%_)
               '1
               (current-thread))
              (if (##fx< _%spin182328%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182325%_ (##fx+ _%spin182328%_ '1)))
                  (let ((_%owner182334%_
                         (##vector-ref (&gc-table-lock _%tab182320%_) '1)))
                    (if (eq? _%owner182334%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182334%_)
                            (let () (##thread-yield!) (_%again182325%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182340%_ (gc-table-delete! _%tab182320%_ _%key182321%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182320%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182320%_) '0 '0 '1)))
        _%$r182340%_)))
  (define gc-table-for-each
    (lambda (_%tab182309%_ _%proc182310%_)
      (declare (not interrupts-enabled))
      (begin
        (let ((_%gcht182313%_ (__gc-table-e _%tab182309%_)))
          (##gc-hash-table-for-each _%proc182310%_ _%gcht182313%_))
        (let ((_%$e182315%_ (&gc-table-immediate _%tab182309%_)))
          (if _%$e182315%_
              (let ((_%immediate182318%_ _%$e182315%_))
                (raw-table-for-each _%immediate182318%_ _%proc182310%_))
              '#!void)))))
  (define gc-table-for-each/lock
    (lambda (_%tab182284%_ _%proc182285%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182289%_ ((_%spin182292%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182284%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182284%_)
               '1
               (current-thread))
              (if (##fx< _%spin182292%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182289%_ (##fx+ _%spin182292%_ '1)))
                  (let ((_%owner182298%_
                         (##vector-ref (&gc-table-lock _%tab182284%_) '1)))
                    (if (eq? _%owner182298%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182298%_)
                            (let () (##thread-yield!) (_%again182289%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182304%_ (gc-table-for-each _%tab182284%_ _%proc182285%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182284%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182284%_) '0 '0 '1)))
        _%$r182304%_)))
  (define table-new__%
    (lambda (_%tab182264%_ _%size-hint182265%_)
      (if (table? _%tab182264%_)
          '#!void
          (error '"table-new: expected table" _%tab182264%_))
      (letrec* ((_%loads182267%_ (macro-table-loads _%tab182264%_)))
        (make-table
         'size:
         (let ((_%$e182271%_ _%size-hint182265%_))
           (if _%$e182271%_ _%$e182271%_ '16))
         'init:
         (macro-table-init _%tab182264%_)
         'weak-keys:
         (##fx< '0
                (fxand (macro-table-flags _%tab182264%_)
                       (macro-gc-hash-table-flag-weak-keys)))
         'weak-values:
         (##fx< '0
                (fxand (macro-table-flags _%tab182264%_)
                       (macro-gc-hash-table-flag-weak-vals)))
         'test:
         (macro-table-test _%tab182264%_)
         'hash:
         (macro-table-hash _%tab182264%_)
         'min-load:
         (##f64vector-ref _%loads182267%_ '0)
         'max-load:
         (##f64vector-ref _%loads182267%_ '2)))))
  (define table-new__0
    (lambda (_%tab182277%_)
      (let ((_%size-hint182279%_ '#f))
        (table-new__% _%tab182277%_ _%size-hint182279%_))))
  (define table-new
    (lambda (_g185722_ #!optional (_g185723_ '#!missing-argument))
      (cond ((##eq? _g185723_ '#!missing-argument) (table-new__0 _g185722_))
            (else (table-new__% _g185722_ _g185723_)))))
  (define gc-table-new__%
    (lambda (_%tab182250%_ _%size-hint182251%_)
      (make-gc-table__%
       (if (eq? _%size-hint182251%_ '#t)
           (macro-gc-hash-table-count (__gc-table-e _%tab182250%_))
           _%size-hint182251%_)
       (##structure-type _%tab182250%_)
       (macro-gc-hash-table-flags (&gc-table-gcht _%tab182250%_))
       (if (&gc-table-lock _%tab182250%_) '#t '#f))))
  (define gc-table-new__0
    (lambda (_%tab182256%_)
      (let ((_%size-hint182258%_ '#f))
        (gc-table-new__% _%tab182256%_ _%size-hint182258%_))))
  (define gc-table-new
    (lambda (_g185724_ #!optional (_g185725_ '#!missing-argument))
      (cond ((##eq? _g185725_ '#!missing-argument) (gc-table-new__0 _g185724_))
            (else (gc-table-new__% _g185724_ _g185725_)))))
  (define gc-table-copy
    (lambda (_%tab182242%_)
      (let ((_%result182244%_ (gc-table-new__% _%tab182242%_ '#t)))
        (gc-table-for-each
         _%tab182242%_
         (lambda (_%k182246%_ _%v182247%_)
           (gc-table-set! _%result182244%_ _%k182246%_ _%v182247%_)))
        _%result182244%_)))
  (define gc-table-copy/lock
    (lambda (_%tab182218%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182222%_ ((_%spin182225%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182218%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182218%_)
               '1
               (current-thread))
              (if (##fx< _%spin182225%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182222%_ (##fx+ _%spin182225%_ '1)))
                  (let ((_%owner182231%_
                         (##vector-ref (&gc-table-lock _%tab182218%_) '1)))
                    (if (eq? _%owner182231%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182231%_)
                            (let () (##thread-yield!) (_%again182222%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182237%_ (gc-table-copy _%tab182218%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182218%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182218%_) '0 '0 '1)))
        _%$r182237%_)))
  (define gc-table-clear!
    (lambda (_%tab182211%_)
      (let* ((_%gcht182213%_ (__gc-table-e _%tab182211%_))
             (_%new-table182215%_
              (__gc-table-new '16 (macro-gc-hash-table-flags _%gcht182213%_))))
        (&gc-table-gcht-set! _%tab182211%_ _%new-table182215%_)
        (&gc-table-immediate-set! _%tab182211%_ '#f))))
  (define gc-table-clear!/lock
    (lambda (_%tab182187%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182191%_ ((_%spin182194%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182187%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182187%_)
               '1
               (current-thread))
              (if (##fx< _%spin182194%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182191%_ (##fx+ _%spin182194%_ '1)))
                  (let ((_%owner182200%_
                         (##vector-ref (&gc-table-lock _%tab182187%_) '1)))
                    (if (eq? _%owner182200%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182200%_)
                            (let () (##thread-yield!) (_%again182191%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182206%_ (gc-table-clear! _%tab182187%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182187%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182187%_) '0 '0 '1)))
        _%$r182206%_)))
  (define gc-table-length
    (lambda (_%tab182179%_)
      (let ((_%gcht182181%_ (__gc-table-e _%tab182179%_)))
        (fx+ (macro-gc-hash-table-count _%gcht182181%_)
             (let ((_%$e182183%_ (&gc-table-immediate _%tab182179%_)))
               (if _%$e182183%_ (&raw-table-count _%$e182183%_) '0))))))
  (define gc-table-length/lock
    (lambda (_%tab182155%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182159%_ ((_%spin182162%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182155%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182155%_)
               '1
               (current-thread))
              (if (##fx< _%spin182162%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182159%_ (##fx+ _%spin182162%_ '1)))
                  (let ((_%owner182168%_
                         (##vector-ref (&gc-table-lock _%tab182155%_) '1)))
                    (if (eq? _%owner182168%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182168%_)
                            (let () (##thread-yield!) (_%again182159%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182174%_ (gc-table-length _%tab182155%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182155%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182155%_) '0 '0 '1)))
        _%$r182174%_)))
  (define __object-eq-hash-lock (vector '0 '#f))
  (define __object-eq-hash-next '0)
  (define __object-eq-hash
    (make-gc-table__2
     '1024
     __gc-table::t
     (macro-gc-hash-table-flag-weak-keys)))
  (define __object->eq-hash
    (lambda (_%obj182121%_)
      (declare (not interrupts-enabled))
      (let ((_%val182124%_ (gc-table-ref __object-eq-hash _%obj182121%_ '#f)))
        (if _%val182124%_
            _%val182124%_
            (begin
              (let ()
                (declare (not interrupts-enabled))
                (let _%again182128%_ ((_%spin182131%_ '0))
                  (if (##fx= (##vector-cas! __object-eq-hash-lock '0 '1 '0) '0)
                      (##vector-set! __object-eq-hash-lock '1 (current-thread))
                      (if (##fx< _%spin182131%_ '10)
                          (let ()
                            (##thread-yield!)
                            (_%again182128%_ (##fx+ _%spin182131%_ '1)))
                          (let ((_%owner182137%_
                                 (##vector-ref __object-eq-hash-lock '1)))
                            (if (eq? _%owner182137%_ (macro-current-thread))
                                (##thread-deadlock-action!)
                                (if (macro-thread-end-condvar _%owner182137%_)
                                    (let ()
                                      (##thread-yield!)
                                      (_%again182128%_ '0))
                                    (##thread-deadlock-action!))))))))
              (let ((_%$r182150%_
                     (let ((_%val182143%_
                            (gc-table-ref __object-eq-hash _%obj182121%_ '#f)))
                       (if _%val182143%_
                           _%val182143%_
                           (let ((_%h182145%_
                                  (fxand __object-eq-hash-next
                                         (macro-max-fixnum32))))
                             (set! __object-eq-hash-next
                                   (let ((_%$e182147%_
                                          (##fx+? __object-eq-hash-next '1)))
                                     (if _%$e182147%_ _%$e182147%_ '0)))
                             (gc-table-set!
                              __object-eq-hash
                              _%obj182121%_
                              _%h182145%_)
                             _%h182145%_)))))
                (let ()
                  (declare (not interrupts-enabled))
                  (begin
                    (##vector-set! __object-eq-hash-lock '1 '#f)
                    (##vector-cas! __object-eq-hash-lock '0 '0 '1)))
                _%$r182150%_)))))))
