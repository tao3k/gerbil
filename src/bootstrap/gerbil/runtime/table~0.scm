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
    (lambda (_%obj185313%_)
      (if (##structure? _%obj185313%_)
          (##structure-instance-of? _%obj185313%_ __table::t.id)
          '#f)))
  (define &raw-table-table
    (lambda (_%tab185311%_)
      (##unchecked-structure-ref
       _%tab185311%_
       '1
       __table::t
       'raw-table-table)))
  (define &raw-table-count
    (lambda (_%tab185308%_)
      (##unchecked-structure-ref
       _%tab185308%_
       '2
       __table::t
       'raw-table-count)))
  (define &raw-table-free
    (lambda (_%tab185305%_)
      (##unchecked-structure-ref _%tab185305%_ '3 __table::t 'raw-table-free)))
  (define &raw-table-hash
    (lambda (_%tab185303%_)
      (##unchecked-structure-ref _%tab185303%_ '4 __table::t 'raw-table-hash)))
  (define &raw-table-test
    (lambda (_%tab185301%_)
      (##unchecked-structure-ref _%tab185301%_ '5 __table::t 'raw-table-test)))
  (define &raw-table-seed
    (lambda (_%tab185299%_)
      (##unchecked-structure-ref _%tab185299%_ '6 __table::t 'raw-table-seed)))
  (define &raw-table-lock
    (lambda (_%tab185297%_)
      (##unchecked-structure-ref _%tab185297%_ '7 __table::t 'raw-table-lock)))
  (define &raw-table-table-set!
    (lambda (_%tab185294%_ _%val185295%_)
      (##unchecked-structure-set!
       _%tab185294%_
       _%val185295%_
       '1
       __table::t
       'raw-table-table-set!)))
  (define &raw-table-count-set!
    (lambda (_%tab185291%_ _%val185292%_)
      (##unchecked-structure-set!
       _%tab185291%_
       _%val185292%_
       '2
       __table::t
       'raw-table-count-set!)))
  (define &raw-table-free-set!
    (lambda (_%tab185288%_ _%val185289%_)
      (##unchecked-structure-set!
       _%tab185288%_
       _%val185289%_
       '3
       __table::t
       'raw-table-free-set!)))
  (define &raw-table-hash-set!
    (lambda (_%tab185285%_ _%val185286%_)
      (##unchecked-structure-set!
       _%tab185285%_
       _%val185286%_
       '4
       __table::t
       'raw-table-hash-set!)))
  (define &raw-table-test-set!
    (lambda (_%tab185282%_ _%val185283%_)
      (##unchecked-structure-set!
       _%tab185282%_
       _%val185283%_
       '5
       __table::t
       'raw-table-test-set!)))
  (define &raw-table-seed-set!
    (lambda (_%tab185279%_ _%val185280%_)
      (##unchecked-structure-set!
       _%tab185279%_
       _%val185280%_
       '6
       __table::t
       'raw-table-seed-set!)))
  (define &raw-table-lock-set!
    (lambda (_%tab185276%_ _%val185277%_)
      (##unchecked-structure-set!
       _%tab185276%_
       _%val185277%_
       '7
       __table::t
       'raw-table-lock-set!)))
  (define raw-table-size-hint->size
    (lambda (_%size-hint185274%_)
      (if (and (fixnum? _%size-hint185274%_) (##fx> _%size-hint185274%_ '0))
          (let ((_g185315_
                 (fxmax '2 (expt '2 (integer-length _%size-hint185274%_))))
                (_g185316_ '4))
            (let ((_g185317_ (##fx*? _g185315_ _g185316_)))
              (if _g185317_ _g185317_ (fx* _g185315_ _g185316_))))
          '16)))
  (define ensure-lock
    (lambda (_%lock185270%_)
      (if (eq? _%lock185270%_ '#t) (vector '0 '#f) _%lock185270%_)))
  (define make-raw-table__%
    (lambda (_%size-hint185235%_
             _%hash185236%_
             _%test185237%_
             _%seed185238%_
             _%lock185239%_)
      (let* ((_%size185241%_ (raw-table-size-hint->size _%size-hint185235%_))
             (_%table185243%_
              (##make-vector _%size185241%_ (macro-unused-obj))))
        (##structure
         __table::t
         _%table185243%_
         '0
         (##fxquotient _%size185241%_ '2)
         _%hash185236%_
         _%test185237%_
         _%seed185238%_
         (ensure-lock _%lock185239%_)))))
  (define make-raw-table__0
    (lambda (_%size-hint185249%_ _%hash185250%_ _%test185251%_)
      (let* ((_%seed185253%_ '0) (_%lock185255%_ '#f))
        (make-raw-table__%
         _%size-hint185249%_
         _%hash185250%_
         _%test185251%_
         _%seed185253%_
         _%lock185255%_))))
  (define make-raw-table__1
    (lambda (_%size-hint185257%_ _%hash185258%_ _%test185259%_ _%seed185260%_)
      (let ((_%lock185262%_ '#f))
        (make-raw-table__%
         _%size-hint185257%_
         _%hash185258%_
         _%test185259%_
         _%seed185260%_
         _%lock185262%_))))
  (define make-raw-table
    (lambda (_g185927_
             _g185928_
             _g185929_
             #!optional
             (_g185930_ '#!missing-argument)
             (_g185931_ '#!missing-argument))
      (cond ((##eq? _g185930_ '#!missing-argument)
             (make-raw-table__0 _g185927_ _g185928_ _g185929_))
            ((##eq? _g185931_ '#!missing-argument)
             (make-raw-table__1 _g185927_ _g185928_ _g185929_ _g185930_))
            (else
             (make-raw-table__%
              _g185927_
              _g185928_
              _g185929_
              _g185930_
              _g185931_)))))
  (define make-raw-table/lock__%
    (lambda (_%size-hint185215%_ _%hash185216%_ _%test185217%_ _%seed185218%_)
      (make-raw-table__%
       _%size-hint185215%_
       _%hash185216%_
       _%test185217%_
       _%seed185218%_
       '#t)))
  (define make-raw-table/lock__0
    (lambda (_%size-hint185223%_ _%hash185224%_ _%test185225%_)
      (let ((_%seed185227%_ '0))
        (make-raw-table/lock__%
         _%size-hint185223%_
         _%hash185224%_
         _%test185225%_
         _%seed185227%_))))
  (define make-raw-table/lock
    (lambda (_g185932_
             _g185933_
             _g185934_
             #!optional
             (_g185935_ '#!missing-argument))
      (cond ((##eq? _g185935_ '#!missing-argument)
             (make-raw-table/lock__0 _g185932_ _g185933_ _g185934_))
            (else
             (make-raw-table/lock__%
              _g185932_
              _g185933_
              _g185934_
              _g185935_)))))
  (define raw-table-length
    (lambda (_%tab185212%_) (&raw-table-count _%tab185212%_)))
  (define raw-table-length/lock
    (lambda (_%tab185185%_)
      (let ((_%lock185187%_ (&raw-table-lock _%tab185185%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again185192%_ ((_%spin185195%_ '0))
            (if (##fx= (##vector-cas! _%lock185187%_ '0 '1 '0) '0)
                (##vector-set! _%lock185187%_ '1 (current-thread))
                (if (##fx< _%spin185195%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again185192%_ (##fx+ _%spin185195%_ '1)))
                    (let ((_%owner185201%_ (##vector-ref _%lock185187%_ '1)))
                      (if (eq? _%owner185201%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner185201%_)
                              (let () (##thread-yield!) (_%again185192%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r185207%_ (&raw-table-count _%tab185185%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock185187%_ '1 '#f)
              (##vector-cas! _%lock185187%_ '0 '0 '1)))
          _%$r185207%_))))
  (define raw-table-ref
    (lambda (_%tab185137%_ _%key185138%_ _%default185139%_)
      (let ((_%table185141%_ (&raw-table-table _%tab185137%_))
            (_%seed185142%_ (&raw-table-seed _%tab185137%_))
            (_%hash185143%_ (&raw-table-hash _%tab185137%_))
            (_%test185144%_ (&raw-table-test _%tab185137%_)))
        (let* ((_%h185146%_
                (fxxor (_%hash185143%_ _%key185138%_) _%seed185142%_))
               (_%size185149%_ (vector-length _%table185141%_))
               (_%entries185152%_ (##fxquotient _%size185149%_ '2))
               (_%start185155%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h185146%_ _%entries185152%_)
                 '1)))
          (let _%loop185159%_ ((_%probe185162%_ _%start185155%_)
                               (_%i185164%_ '1)
                               (_%deleted185166%_ '#f))
            (let ((_%k185169%_ (vector-ref _%table185141%_ _%probe185162%_)))
              (if (eq? _%k185169%_ (macro-unused-obj))
                  _%default185139%_
                  (if (eq? _%k185169%_ (macro-deleted-obj))
                      (_%loop185159%_
                       (let ((_%next-probe185174%_
                              (fx+ _%start185155%_
                                   _%i185164%_
                                   (let ((_g185319_ _%i185164%_)
                                         (_g185320_ _%i185164%_))
                                     (let ((_g185321_
                                            (##fx*? _g185319_ _g185320_)))
                                       (if _g185321_
                                           _g185321_
                                           (fx* _g185319_ _g185320_)))))))
                         (fxmodulo _%next-probe185174%_ _%size185149%_))
                       (let ((_g185322_ _%i185164%_) (_g185323_ '1))
                         (let ((_g185324_ (##fx+? _g185322_ _g185323_)))
                           (if _g185324_ _g185324_ (fx+ _g185322_ _g185323_))))
                       (let ((_%$e185177%_ _%deleted185166%_))
                         (if _%$e185177%_ _%$e185177%_ _%probe185162%_)))
                      (if (_%test185144%_ _%key185138%_ _%k185169%_)
                          (vector-ref
                           _%table185141%_
                           (let ((_g185325_ _%probe185162%_) (_g185326_ '1))
                             (let ((_g185327_ (##fx+? _g185325_ _g185326_)))
                               (if _g185327_
                                   _g185327_
                                   (fx+ _g185325_ _g185326_)))))
                          (_%loop185159%_
                           (let ((_%next-probe185182%_
                                  (fx+ _%start185155%_
                                       _%i185164%_
                                       (let ((_g185328_ _%i185164%_)
                                             (_g185329_ _%i185164%_))
                                         (let ((_g185330_
                                                (##fx*? _g185328_ _g185329_)))
                                           (if _g185330_
                                               _g185330_
                                               (fx* _g185328_ _g185329_)))))))
                             (fxmodulo _%next-probe185182%_ _%size185149%_))
                           (let ((_g185331_ _%i185164%_) (_g185332_ '1))
                             (let ((_g185333_ (##fx+? _g185331_ _g185332_)))
                               (if _g185333_
                                   _g185333_
                                   (fx+ _g185331_ _g185332_))))
                           _%deleted185166%_))))))))))
  (define raw-table-ref/lock
    (lambda (_%tab185108%_ _%key185109%_ _%default185110%_)
      (let ((_%lock185112%_ (&raw-table-lock _%tab185108%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again185117%_ ((_%spin185120%_ '0))
            (if (##fx= (##vector-cas! _%lock185112%_ '0 '1 '0) '0)
                (##vector-set! _%lock185112%_ '1 (current-thread))
                (if (##fx< _%spin185120%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again185117%_ (##fx+ _%spin185120%_ '1)))
                    (let ((_%owner185126%_ (##vector-ref _%lock185112%_ '1)))
                      (if (eq? _%owner185126%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner185126%_)
                              (let () (##thread-yield!) (_%again185117%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r185132%_
               (raw-table-ref _%tab185108%_ _%key185109%_ _%default185110%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock185112%_ '1 '#f)
              (##vector-cas! _%lock185112%_ '0 '0 '1)))
          _%$r185132%_))))
  (define raw-table-set!
    (lambda (_%tab185104%_ _%key185105%_ _%value185106%_)
      (if (##fx< (&raw-table-free _%tab185104%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab185104%_))
                  '4))
          (__raw-table-rehash! _%tab185104%_)
          '#!void)
      (__raw-table-set! _%tab185104%_ _%key185105%_ _%value185106%_)))
  (define raw-table-set!/lock
    (lambda (_%tab185075%_ _%key185076%_ _%value185077%_)
      (let ((_%lock185079%_ (&raw-table-lock _%tab185075%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again185084%_ ((_%spin185087%_ '0))
            (if (##fx= (##vector-cas! _%lock185079%_ '0 '1 '0) '0)
                (##vector-set! _%lock185079%_ '1 (current-thread))
                (if (##fx< _%spin185087%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again185084%_ (##fx+ _%spin185087%_ '1)))
                    (let ((_%owner185093%_ (##vector-ref _%lock185079%_ '1)))
                      (if (eq? _%owner185093%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner185093%_)
                              (let () (##thread-yield!) (_%again185084%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r185099%_
               (raw-table-set! _%tab185075%_ _%key185076%_ _%value185077%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock185079%_ '1 '#f)
              (##vector-cas! _%lock185079%_ '0 '0 '1)))
          _%$r185099%_))))
  (define raw-table-update!
    (lambda (_%tab185070%_ _%key185071%_ _%update185072%_ _%default185073%_)
      (if (##fx< (&raw-table-free _%tab185070%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab185070%_))
                  '4))
          (__raw-table-rehash! _%tab185070%_)
          '#!void)
      (__raw-table-update!
       _%tab185070%_
       _%key185071%_
       _%update185072%_
       _%default185073%_)))
  (define raw-table-update!/lock
    (lambda (_%tab185040%_ _%key185041%_ _%update185042%_ _%default185043%_)
      (let ((_%lock185045%_ (&raw-table-lock _%tab185040%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again185050%_ ((_%spin185053%_ '0))
            (if (##fx= (##vector-cas! _%lock185045%_ '0 '1 '0) '0)
                (##vector-set! _%lock185045%_ '1 (current-thread))
                (if (##fx< _%spin185053%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again185050%_ (##fx+ _%spin185053%_ '1)))
                    (let ((_%owner185059%_ (##vector-ref _%lock185045%_ '1)))
                      (if (eq? _%owner185059%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner185059%_)
                              (let () (##thread-yield!) (_%again185050%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r185065%_
               (raw-table-update!
                _%tab185040%_
                _%key185041%_
                _%update185042%_
                _%default185043%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock185045%_ '1 '#f)
              (##vector-cas! _%lock185045%_ '0 '0 '1)))
          _%$r185065%_))))
  (define raw-table-delete!
    (lambda (_%tab184997%_ _%key184998%_)
      (let ((_%table185000%_ (&raw-table-table _%tab184997%_))
            (_%seed185001%_ (&raw-table-seed _%tab184997%_))
            (_%hash185002%_ (&raw-table-hash _%tab184997%_))
            (_%test185003%_ (&raw-table-test _%tab184997%_)))
        (let* ((_%h185005%_
                (fxxor (_%hash185002%_ _%key184998%_) _%seed185001%_))
               (_%size185008%_ (vector-length _%table185000%_))
               (_%entries185011%_ (##fxquotient _%size185008%_ '2))
               (_%start185014%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h185005%_ _%entries185011%_)
                 '1)))
          (let _%loop185018%_ ((_%probe185021%_ _%start185014%_)
                               (_%i185023%_ '1))
            (let ((_%k185026%_ (vector-ref _%table185000%_ _%probe185021%_)))
              (if (eq? _%k185026%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k185026%_ (macro-deleted-obj))
                      (_%loop185018%_
                       (let ((_%next-probe185031%_
                              (fx+ _%start185014%_
                                   _%i185023%_
                                   (let ((_g185337_ _%i185023%_)
                                         (_g185338_ _%i185023%_))
                                     (let ((_g185339_
                                            (##fx*? _g185337_ _g185338_)))
                                       (if _g185339_
                                           _g185339_
                                           (fx* _g185337_ _g185338_)))))))
                         (fxmodulo _%next-probe185031%_ _%size185008%_))
                       (let ((_g185340_ _%i185023%_) (_g185341_ '1))
                         (let ((_g185342_ (##fx+? _g185340_ _g185341_)))
                           (if _g185342_
                               _g185342_
                               (fx+ _g185340_ _g185341_)))))
                      (if (_%test185003%_ _%key184998%_ _%k185026%_)
                          (let ()
                            (vector-set!
                             _%table185000%_
                             _%probe185021%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table185000%_
                             (let ((_g185343_ _%probe185021%_) (_g185344_ '1))
                               (let ((_g185345_ (##fx+? _g185343_ _g185344_)))
                                 (if _g185345_
                                     _g185345_
                                     (fx+ _g185343_ _g185344_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab184997%_
                             (let ((_g185347_ (&raw-table-count _%tab184997%_))
                                   (_g185348_ '1))
                               (let ((_g185349_ (##fx-? _g185347_ _g185348_)))
                                 (if _g185349_
                                     _g185349_
                                     (fx- _g185347_ _g185348_))))))
                          (_%loop185018%_
                           (let ((_%next-probe185037%_
                                  (fx+ _%start185014%_
                                       _%i185023%_
                                       (let ((_g185350_ _%i185023%_)
                                             (_g185351_ _%i185023%_))
                                         (let ((_g185352_
                                                (##fx*? _g185350_ _g185351_)))
                                           (if _g185352_
                                               _g185352_
                                               (fx* _g185350_ _g185351_)))))))
                             (fxmodulo _%next-probe185037%_ _%size185008%_))
                           (let ((_g185353_ _%i185023%_) (_g185354_ '1))
                             (let ((_g185355_ (##fx+? _g185353_ _g185354_)))
                               (if _g185355_
                                   _g185355_
                                   (fx+ _g185353_ _g185354_))))))))))))))
  (define raw-table-delete!/lock
    (lambda (_%tab184969%_ _%key184970%_)
      (let ((_%lock184972%_ (&raw-table-lock _%tab184969%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184977%_ ((_%spin184980%_ '0))
            (if (##fx= (##vector-cas! _%lock184972%_ '0 '1 '0) '0)
                (##vector-set! _%lock184972%_ '1 (current-thread))
                (if (##fx< _%spin184980%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184977%_ (##fx+ _%spin184980%_ '1)))
                    (let ((_%owner184986%_ (##vector-ref _%lock184972%_ '1)))
                      (if (eq? _%owner184986%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184986%_)
                              (let () (##thread-yield!) (_%again184977%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184992%_ (raw-table-delete! _%tab184969%_ _%key184970%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184972%_ '1 '#f)
              (##vector-cas! _%lock184972%_ '0 '0 '1)))
          _%$r184992%_))))
  (define raw-table-for-each
    (lambda (_%tab184929%_ _%proc184930%_)
      (let* ((_%table184932%_ (&raw-table-table _%tab184929%_))
             (_%size184934%_ (vector-length _%table184932%_)))
        (let _%loop184937%_ ((_%i184939%_ '0))
          (let ((_%i184953%_ _%i184939%_))
            (if (##fx< _%i184953%_ _%size184934%_)
                (begin
                  (let ((_%key184965%_
                         (vector-ref _%table184932%_ _%i184953%_)))
                    (if (if (eq? _%key184965%_ (macro-unused-obj))
                            '#f
                            (not (eq? _%key184965%_ (macro-deleted-obj))))
                        (let ((_%value184967%_
                               (vector-ref
                                _%table184932%_
                                (##fx+ _%i184953%_ '1))))
                          (_%proc184930%_ _%key184965%_ _%value184967%_))
                        '#!void))
                  (_%loop184937%_ (##fx+ _%i184953%_ '2)))
                '#!void))))))
  (define raw-table-for-each/lock
    (lambda (_%tab184901%_ _%proc184902%_)
      (let ((_%lock184904%_ (&raw-table-lock _%tab184901%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184909%_ ((_%spin184912%_ '0))
            (if (##fx= (##vector-cas! _%lock184904%_ '0 '1 '0) '0)
                (##vector-set! _%lock184904%_ '1 (current-thread))
                (if (##fx< _%spin184912%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184909%_ (##fx+ _%spin184912%_ '1)))
                    (let ((_%owner184918%_ (##vector-ref _%lock184904%_ '1)))
                      (if (eq? _%owner184918%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184918%_)
                              (let () (##thread-yield!) (_%again184909%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184924%_ (raw-table-for-each _%tab184901%_ _%proc184902%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184904%_ '1 '#f)
              (##vector-cas! _%lock184904%_ '0 '0 '1)))
          _%$r184924%_))))
  (define raw-table-copy
    (lambda (_%tab184897%_)
      (let ((_%new-tab184899%_ (##structure-copy _%tab184897%_)))
        (&raw-table-table-set!
         _%new-tab184899%_
         (vector-copy (&raw-table-table _%tab184897%_)))
        (&raw-table-lock-set!
         _%new-tab184899%_
         (ensure-lock (if (&raw-table-lock _%tab184897%_) '#t '#f)))
        _%new-tab184899%_)))
  (define raw-table-copy/lock
    (lambda (_%tab184870%_)
      (let ((_%lock184872%_ (&raw-table-lock _%tab184870%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184877%_ ((_%spin184880%_ '0))
            (if (##fx= (##vector-cas! _%lock184872%_ '0 '1 '0) '0)
                (##vector-set! _%lock184872%_ '1 (current-thread))
                (if (##fx< _%spin184880%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184877%_ (##fx+ _%spin184880%_ '1)))
                    (let ((_%owner184886%_ (##vector-ref _%lock184872%_ '1)))
                      (if (eq? _%owner184886%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184886%_)
                              (let () (##thread-yield!) (_%again184877%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184892%_ (raw-table-copy _%tab184870%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184872%_ '1 '#f)
              (##vector-cas! _%lock184872%_ '0 '0 '1)))
          _%$r184892%_))))
  (define raw-table-new__%
    (lambda (_%tab184857%_ _%size-hint184858%_)
      (make-raw-table__%
       (if (eq? _%size-hint184858%_ '#t)
           (vector-length (&raw-table-table _%tab184857%_))
           _%size-hint184858%_)
       (&raw-table-hash _%tab184857%_)
       (&raw-table-test _%tab184857%_)
       (&raw-table-seed _%tab184857%_)
       (if (&raw-table-lock _%tab184857%_) '#t '#f))))
  (define raw-table-new__0
    (lambda (_%tab184863%_)
      (let ((_%size-hint184865%_ '#f))
        (raw-table-new__% _%tab184863%_ _%size-hint184865%_))))
  (define raw-table-new
    (lambda (_g185936_ #!optional (_g185937_ '#!missing-argument))
      (cond ((##eq? _g185937_ '#!missing-argument)
             (raw-table-new__0 _g185936_))
            (else (raw-table-new__% _g185936_ _g185937_)))))
  (define raw-table-clear!
    (lambda (_%tab184854%_)
      (vector-fill! (&raw-table-table _%tab184854%_) (macro-unused-obj))
      (&raw-table-count-set! _%tab184854%_ '0)
      (&raw-table-free-set!
       _%tab184854%_
       (##fxquotient (vector-length (&raw-table-table _%tab184854%_)) '2))))
  (define raw-table-clear!/lock
    (lambda (_%tab184827%_)
      (let ((_%lock184829%_ (&raw-table-lock _%tab184827%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184834%_ ((_%spin184837%_ '0))
            (if (##fx= (##vector-cas! _%lock184829%_ '0 '1 '0) '0)
                (##vector-set! _%lock184829%_ '1 (current-thread))
                (if (##fx< _%spin184837%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184834%_ (##fx+ _%spin184837%_ '1)))
                    (let ((_%owner184843%_ (##vector-ref _%lock184829%_ '1)))
                      (if (eq? _%owner184843%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184843%_)
                              (let () (##thread-yield!) (_%again184834%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184849%_ (raw-table-clear! _%tab184827%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184829%_ '1 '#f)
              (##vector-cas! _%lock184829%_ '0 '0 '1)))
          _%$r184849%_))))
  (define __raw-table-set!
    (lambda (_%tab184777%_ _%key184778%_ _%value184779%_)
      (let ((_%table184781%_ (&raw-table-table _%tab184777%_))
            (_%seed184782%_ (&raw-table-seed _%tab184777%_))
            (_%hash184783%_ (&raw-table-hash _%tab184777%_))
            (_%test184784%_ (&raw-table-test _%tab184777%_)))
        (let* ((_%h184786%_
                (fxxor (_%hash184783%_ _%key184778%_) _%seed184782%_))
               (_%size184789%_ (vector-length _%table184781%_))
               (_%entries184792%_ (##fxquotient _%size184789%_ '2))
               (_%start184795%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184786%_ _%entries184792%_)
                 '1)))
          (let _%loop184799%_ ((_%probe184802%_ _%start184795%_)
                               (_%i184804%_ '1)
                               (_%deleted184806%_ '#f))
            (let ((_%k184809%_ (vector-ref _%table184781%_ _%probe184802%_)))
              (if (eq? _%k184809%_ (macro-unused-obj))
                  (if _%deleted184806%_
                      (begin
                        (vector-set!
                         _%table184781%_
                         _%deleted184806%_
                         _%key184778%_)
                        (vector-set!
                         _%table184781%_
                         (fx+ _%deleted184806%_ '1)
                         _%value184779%_)
                        (&raw-table-count-set!
                         _%tab184777%_
                         (let ((_g185359_ (&raw-table-count _%tab184777%_))
                               (_g185360_ '1))
                           (let ((_g185361_ (##fx+? _g185359_ _g185360_)))
                             (if _g185361_
                                 _g185361_
                                 (fx+ _g185359_ _g185360_))))))
                      (begin
                        (vector-set!
                         _%table184781%_
                         _%probe184802%_
                         _%key184778%_)
                        (vector-set!
                         _%table184781%_
                         (let ((_g185362_ _%probe184802%_) (_g185363_ '1))
                           (let ((_g185364_ (##fx+? _g185362_ _g185363_)))
                             (if _g185364_
                                 _g185364_
                                 (fx+ _g185362_ _g185363_))))
                         _%value184779%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab184777%_
                           (let ((_g185366_ (&raw-table-free _%tab184777%_))
                                 (_g185367_ '1))
                             (let ((_g185368_ (##fx-? _g185366_ _g185367_)))
                               (if _g185368_
                                   _g185368_
                                   (fx- _g185366_ _g185367_)))))
                          (&raw-table-count-set!
                           _%tab184777%_
                           (let ((_g185370_ (&raw-table-count _%tab184777%_))
                                 (_g185371_ '1))
                             (let ((_g185372_ (##fx+? _g185370_ _g185371_)))
                               (if _g185372_
                                   _g185372_
                                   (fx+ _g185370_ _g185371_))))))))
                  (if (eq? _%k184809%_ (macro-deleted-obj))
                      (_%loop184799%_
                       (let ((_%next-probe184816%_
                              (fx+ _%start184795%_
                                   _%i184804%_
                                   (let ((_g185373_ _%i184804%_)
                                         (_g185374_ _%i184804%_))
                                     (let ((_g185375_
                                            (##fx*? _g185373_ _g185374_)))
                                       (if _g185375_
                                           _g185375_
                                           (fx* _g185373_ _g185374_)))))))
                         (fxmodulo _%next-probe184816%_ _%size184789%_))
                       (let ((_g185376_ _%i184804%_) (_g185377_ '1))
                         (let ((_g185378_ (##fx+? _g185376_ _g185377_)))
                           (if _g185378_ _g185378_ (fx+ _g185376_ _g185377_))))
                       (let ((_%$e184819%_ _%deleted184806%_))
                         (if _%$e184819%_ _%$e184819%_ _%probe184802%_)))
                      (if (_%test184784%_ _%key184778%_ _%k184809%_)
                          (let ()
                            (vector-set!
                             _%table184781%_
                             _%probe184802%_
                             _%key184778%_)
                            (vector-set!
                             _%table184781%_
                             (let ((_g185379_ _%probe184802%_) (_g185380_ '1))
                               (let ((_g185381_ (##fx+? _g185379_ _g185380_)))
                                 (if _g185381_
                                     _g185381_
                                     (fx+ _g185379_ _g185380_))))
                             _%value184779%_))
                          (_%loop184799%_
                           (let ((_%next-probe184824%_
                                  (fx+ _%start184795%_
                                       _%i184804%_
                                       (let ((_g185382_ _%i184804%_)
                                             (_g185383_ _%i184804%_))
                                         (let ((_g185384_
                                                (##fx*? _g185382_ _g185383_)))
                                           (if _g185384_
                                               _g185384_
                                               (fx* _g185382_ _g185383_)))))))
                             (fxmodulo _%next-probe184824%_ _%size184789%_))
                           (let ((_g185385_ _%i184804%_) (_g185386_ '1))
                             (let ((_g185387_ (##fx+? _g185385_ _g185386_)))
                               (if _g185387_
                                   _g185387_
                                   (fx+ _g185385_ _g185386_))))
                           _%deleted184806%_))))))))))
  (define __raw-table-update!
    (lambda (_%tab184716%_ _%key184717%_ _%update184718%_ _%default184719%_)
      (let ((_%table184721%_ (&raw-table-table _%tab184716%_))
            (_%seed184722%_ (&raw-table-seed _%tab184716%_))
            (_%hash184723%_ (&raw-table-hash _%tab184716%_))
            (_%test184724%_ (&raw-table-test _%tab184716%_)))
        (let* ((_%h184726%_
                (fxxor (_%hash184723%_ _%key184717%_) _%seed184722%_))
               (_%size184729%_ (vector-length _%table184721%_))
               (_%entries184732%_ (##fxquotient _%size184729%_ '2))
               (_%start184735%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184726%_ _%entries184732%_)
                 '1)))
          (let _%loop184739%_ ((_%probe184742%_ _%start184735%_)
                               (_%i184744%_ '1)
                               (_%deleted184746%_ '#f))
            (let ((_%k184749%_ (vector-ref _%table184721%_ _%probe184742%_)))
              (if (eq? _%k184749%_ (macro-unused-obj))
                  (let ((_%value184756%_ (_%update184718%_ _%default184719%_))
                        (_%slot184758%_
                         (let ((_%$e184753%_ _%deleted184746%_))
                           (if _%$e184753%_ _%$e184753%_ _%probe184742%_))))
                    (vector-set! _%table184721%_ _%slot184758%_ _%key184717%_)
                    (vector-set!
                     _%table184721%_
                     (fx+ _%slot184758%_ '1)
                     _%value184756%_)
                    (if _%deleted184746%_
                        (&raw-table-count-set!
                         _%tab184716%_
                         (let ((_g185390_ (&raw-table-count _%tab184716%_))
                               (_g185391_ '1))
                           (let ((_g185392_ (##fx+? _g185390_ _g185391_)))
                             (if _g185392_
                                 _g185392_
                                 (fx+ _g185390_ _g185391_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab184716%_
                           (let ((_g185394_ (&raw-table-free _%tab184716%_))
                                 (_g185395_ '1))
                             (let ((_g185396_ (##fx-? _g185394_ _g185395_)))
                               (if _g185396_
                                   _g185396_
                                   (fx- _g185394_ _g185395_)))))
                          (&raw-table-count-set!
                           _%tab184716%_
                           (let ((_g185398_ (&raw-table-count _%tab184716%_))
                                 (_g185399_ '1))
                             (let ((_g185400_ (##fx+? _g185398_ _g185399_)))
                               (if _g185400_
                                   _g185400_
                                   (fx+ _g185398_ _g185399_))))))))
                  (if (eq? _%k184749%_ (macro-deleted-obj))
                      (_%loop184739%_
                       (let ((_%next-probe184764%_
                              (fx+ _%start184735%_
                                   _%i184744%_
                                   (let ((_g185401_ _%i184744%_)
                                         (_g185402_ _%i184744%_))
                                     (let ((_g185403_
                                            (##fx*? _g185401_ _g185402_)))
                                       (if _g185403_
                                           _g185403_
                                           (fx* _g185401_ _g185402_)))))))
                         (fxmodulo _%next-probe184764%_ _%size184729%_))
                       (let ((_g185404_ _%i184744%_) (_g185405_ '1))
                         (let ((_g185406_ (##fx+? _g185404_ _g185405_)))
                           (if _g185406_ _g185406_ (fx+ _g185404_ _g185405_))))
                       (let ((_%$e184767%_ _%deleted184746%_))
                         (if _%$e184767%_ _%$e184767%_ _%probe184742%_)))
                      (if (_%test184724%_ _%key184717%_ _%k184749%_)
                          (let ((_%value184771%_
                                 (_%update184718%_
                                  (vector-ref
                                   _%table184721%_
                                   (let ((_g185407_ _%probe184742%_)
                                         (_g185408_ '1))
                                     (let ((_g185409_
                                            (##fx+? _g185407_ _g185408_)))
                                       (if _g185409_
                                           _g185409_
                                           (fx+ _g185407_ _g185408_))))))))
                            (vector-set!
                             _%table184721%_
                             _%probe184742%_
                             _%key184717%_)
                            (vector-set!
                             _%table184721%_
                             (let ((_g185410_ _%probe184742%_) (_g185411_ '1))
                               (let ((_g185412_ (##fx+? _g185410_ _g185411_)))
                                 (if _g185412_
                                     _g185412_
                                     (fx+ _g185410_ _g185411_))))
                             _%value184771%_))
                          (_%loop184739%_
                           (let ((_%next-probe184774%_
                                  (fx+ _%start184735%_
                                       _%i184744%_
                                       (let ((_g185413_ _%i184744%_)
                                             (_g185414_ _%i184744%_))
                                         (let ((_g185415_
                                                (##fx*? _g185413_ _g185414_)))
                                           (if _g185415_
                                               _g185415_
                                               (fx* _g185413_ _g185414_)))))))
                             (fxmodulo _%next-probe184774%_ _%size184729%_))
                           (let ((_g185416_ _%i184744%_) (_g185417_ '1))
                             (let ((_g185418_ (##fx+? _g185416_ _g185417_)))
                               (if _g185418_
                                   _g185418_
                                   (fx+ _g185416_ _g185417_))))
                           _%deleted184746%_))))))))))
  (define __raw-table-rehash!
    (lambda (_%tab184671%_)
      (let* ((_%old-table184673%_ (&raw-table-table _%tab184671%_))
             (_%old-size184675%_ (vector-length _%old-table184673%_))
             (_%new-size184677%_
              (if (##fx< (&raw-table-count _%tab184671%_)
                         (##fxquotient _%old-size184675%_ '4))
                  (vector-length _%old-table184673%_)
                  (let ((_g185420_ '2)
                        (_g185421_ (vector-length _%old-table184673%_)))
                    (let ((_g185422_ (##fx*? _g185420_ _g185421_)))
                      (if _g185422_ _g185422_ (fx* _g185420_ _g185421_))))))
             (_%new-table184679%_
              (##make-vector _%new-size184677%_ (macro-unused-obj))))
        (&raw-table-table-set! _%tab184671%_ _%new-table184679%_)
        (&raw-table-count-set! _%tab184671%_ '0)
        (&raw-table-free-set!
         _%tab184671%_
         (##fxquotient _%new-size184677%_ '2))
        (let _%lp184682%_ ((_%i184684%_ '0))
          (let ((_%i184700%_ _%i184684%_))
            (if (##fx< _%i184700%_ _%old-size184675%_)
                (begin
                  (let ((_%key184712%_
                         (vector-ref _%old-table184673%_ _%i184700%_)))
                    (if (if (eq? _%key184712%_ (macro-unused-obj))
                            '#f
                            (not (eq? _%key184712%_ (macro-deleted-obj))))
                        (let ((_%value184714%_
                               (vector-ref
                                _%old-table184673%_
                                (##fx+ _%i184700%_ '1))))
                          (__raw-table-set!
                           _%tab184671%_
                           _%key184712%_
                           _%value184714%_))
                        '#!void))
                  (_%lp184682%_ (##fx+ _%i184700%_ '2)))
                '#!void))))))
  (define eq-hash
    (lambda (_%obj184663%_)
      (let ((_%t184665%_ (##type _%obj184663%_)))
        (if (##fx= (fxand _%t184665%_ '1) '0)
            (fxand (##type-cast _%obj184663%_ (macro-type-fixnum))
                   (macro-max-fixnum32))
            (if (symbolic? _%obj184663%_)
                (##symbol-hash _%obj184663%_)
                (if (procedure? _%obj184663%_)
                    (procedure-hash _%obj184663%_)
                    (fxand (__object->eq-hash _%obj184663%_)
                           (macro-max-fixnum32))))))))
  (define procedure-hash
    (lambda (_%obj184659%_)
      (let ((_%h184661%_
             (if (##closure? _%obj184659%_)
                 (__object->eq-hash _%obj184659%_)
                 (##type-cast _%obj184659%_ '0))))
        (fxand _%h184661%_ (macro-max-fixnum32)))))
  (define __eq-hash (lambda (_%obj184657%_) (__object->eq-hash _%obj184657%_)))
  (define eqv-hash
    (lambda (_%obj184644%_)
      (letrec ((_%combine184646%_
                (lambda (_%a184654%_ _%b184655%_)
                  (fxand (let ((_g185424_
                                (fx+ _%a184654%_
                                     (fxarithmetic-shift-left _%b184655%_ '1)))
                               (_g185425_ '331804471))
                           (let ((_g185426_ (##fx*? _g185424_ _g185425_)))
                             (if _g185426_
                                 _g185426_
                                 (fx* _g185424_ _g185425_))))
                         (macro-max-fixnum32))))
               (_%hash184647%_
                (lambda (_%obj184649%_)
                  (macro-number-dispatch
                   _%obj184649%_
                   (eq-hash _%obj184649%_)
                   (fxand _%obj184649%_ (macro-max-fixnum32))
                   (modulo _%obj184649%_ '331804481)
                   (_%combine184646%_
                    (_%hash184647%_ (macro-ratnum-numerator _%obj184649%_))
                    (_%hash184647%_ (macro-ratnum-denominator _%obj184649%_)))
                   (##fleqv?-hash _%obj184649%_)
                   (_%combine184646%_
                    (_%hash184647%_ (macro-cpxnum-real _%obj184649%_))
                    (_%hash184647%_ (macro-cpxnum-imag _%obj184649%_)))))))
        (_%hash184647%_ _%obj184644%_))))
  (define symbolic?
    (lambda (_%obj184639%_)
      (let ((_%$e184641%_ (symbol? _%obj184639%_)))
        (if _%$e184641%_ _%$e184641%_ (keyword? _%obj184639%_)))))
  (define symbolic-hash (lambda (_%obj184637%_) (##symbol-hash _%obj184637%_)))
  (define string-hash (lambda (_%obj184635%_) (##string=?-hash _%obj184635%_)))
  (define immediate-hash
    (lambda (_%obj184632%_) (##type-cast _%obj184632%_ (macro-type-fixnum))))
  (define make-eq-table__%
    (lambda (_%size-hint184614%_ _%seed184615%_)
      (make-raw-table__1 _%size-hint184614%_ eq-hash eq? _%seed184615%_)))
  (define make-eq-table__0
    (lambda ()
      (let* ((_%size-hint184621%_ '#f) (_%seed184623%_ '0))
        (make-eq-table__% _%size-hint184621%_ _%seed184623%_))))
  (define make-eq-table__1
    (lambda (_%size-hint184625%_)
      (let ((_%seed184627%_ '0))
        (make-eq-table__% _%size-hint184625%_ _%seed184627%_))))
  (define make-eq-table
    (lambda (#!optional
             (_g185938_ '#!missing-argument)
             (_g185939_ '#!missing-argument))
      (cond ((##eq? _g185938_ '#!missing-argument) (make-eq-table__0))
            ((##eq? _g185939_ '#!missing-argument)
             (make-eq-table__1 _g185938_))
            (else (make-eq-table__% _g185938_ _g185939_)))))
  (define make-eq-table/lock__%
    (lambda (_%size-hint184594%_ _%seed184596%_)
      (make-raw-table/lock__% _%size-hint184594%_ eq-hash eq? _%seed184596%_)))
  (define make-eq-table/lock__0
    (lambda ()
      (let* ((_%size-hint184602%_ '#f) (_%seed184604%_ '0))
        (make-eq-table/lock__% _%size-hint184602%_ _%seed184604%_))))
  (define make-eq-table/lock__1
    (lambda (_%size-hint184606%_)
      (let ((_%seed184608%_ '0))
        (make-eq-table/lock__% _%size-hint184606%_ _%seed184608%_))))
  (define make-eq-table/lock
    (lambda (#!optional
             (_g185940_ '#!missing-argument)
             (_g185941_ '#!missing-argument))
      (cond ((##eq? _g185940_ '#!missing-argument) (make-eq-table/lock__0))
            ((##eq? _g185941_ '#!missing-argument)
             (make-eq-table/lock__1 _g185940_))
            (else (make-eq-table/lock__% _g185940_ _g185941_)))))
  (define eq-table-ref
    (lambda (_%tab184547%_ _%key184548%_ _%default184549%_)
      (let ((_%table184551%_ (&raw-table-table _%tab184547%_))
            (_%seed184552%_ (&raw-table-seed _%tab184547%_)))
        (let* ((_%h184554%_ (fxxor (eq-hash _%key184548%_) _%seed184552%_))
               (_%size184557%_ (vector-length _%table184551%_))
               (_%entries184560%_ (##fxquotient _%size184557%_ '2))
               (_%start184563%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184554%_ _%entries184560%_)
                 '1)))
          (let _%loop184567%_ ((_%probe184570%_ _%start184563%_)
                               (_%i184572%_ '1)
                               (_%deleted184574%_ '#f))
            (let ((_%k184577%_ (vector-ref _%table184551%_ _%probe184570%_)))
              (if (eq? _%k184577%_ (macro-unused-obj))
                  _%default184549%_
                  (if (eq? _%k184577%_ (macro-deleted-obj))
                      (_%loop184567%_
                       (let ((_%next-probe184582%_
                              (fx+ _%start184563%_
                                   _%i184572%_
                                   (let ((_g185428_ _%i184572%_)
                                         (_g185429_ _%i184572%_))
                                     (let ((_g185430_
                                            (##fx*? _g185428_ _g185429_)))
                                       (if _g185430_
                                           _g185430_
                                           (fx* _g185428_ _g185429_)))))))
                         (fxmodulo _%next-probe184582%_ _%size184557%_))
                       (let ((_g185431_ _%i184572%_) (_g185432_ '1))
                         (let ((_g185433_ (##fx+? _g185431_ _g185432_)))
                           (if _g185433_ _g185433_ (fx+ _g185431_ _g185432_))))
                       (let ((_%$e184585%_ _%deleted184574%_))
                         (if _%$e184585%_ _%$e184585%_ _%probe184570%_)))
                      (if (eq? _%key184548%_ _%k184577%_)
                          (vector-ref
                           _%table184551%_
                           (let ((_g185434_ _%probe184570%_) (_g185435_ '1))
                             (let ((_g185436_ (##fx+? _g185434_ _g185435_)))
                               (if _g185436_
                                   _g185436_
                                   (fx+ _g185434_ _g185435_)))))
                          (_%loop184567%_
                           (let ((_%next-probe184590%_
                                  (fx+ _%start184563%_
                                       _%i184572%_
                                       (let ((_g185437_ _%i184572%_)
                                             (_g185438_ _%i184572%_))
                                         (let ((_g185439_
                                                (##fx*? _g185437_ _g185438_)))
                                           (if _g185439_
                                               _g185439_
                                               (fx* _g185437_ _g185438_)))))))
                             (fxmodulo _%next-probe184590%_ _%size184557%_))
                           (let ((_g185440_ _%i184572%_) (_g185441_ '1))
                             (let ((_g185442_ (##fx+? _g185440_ _g185441_)))
                               (if _g185442_
                                   _g185442_
                                   (fx+ _g185440_ _g185441_))))
                           _%deleted184574%_))))))))))
  (define eq-table-ref/lock
    (lambda (_%tab184518%_ _%key184519%_ _%default184520%_)
      (let ((_%lock184522%_ (&raw-table-lock _%tab184518%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184527%_ ((_%spin184530%_ '0))
            (if (##fx= (##vector-cas! _%lock184522%_ '0 '1 '0) '0)
                (##vector-set! _%lock184522%_ '1 (current-thread))
                (if (##fx< _%spin184530%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184527%_ (##fx+ _%spin184530%_ '1)))
                    (let ((_%owner184536%_ (##vector-ref _%lock184522%_ '1)))
                      (if (eq? _%owner184536%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184536%_)
                              (let () (##thread-yield!) (_%again184527%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184542%_
               (eq-table-ref _%tab184518%_ _%key184519%_ _%default184520%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184522%_ '1 '#f)
              (##vector-cas! _%lock184522%_ '0 '0 '1)))
          _%$r184542%_))))
  (define __eq-table-set!
    (lambda (_%tab184470%_ _%key184471%_ _%value184472%_)
      (let ((_%table184474%_ (&raw-table-table _%tab184470%_))
            (_%seed184475%_ (&raw-table-seed _%tab184470%_)))
        (let* ((_%h184477%_ (fxxor (eq-hash _%key184471%_) _%seed184475%_))
               (_%size184480%_ (vector-length _%table184474%_))
               (_%entries184483%_ (##fxquotient _%size184480%_ '2))
               (_%start184486%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184477%_ _%entries184483%_)
                 '1)))
          (let _%loop184490%_ ((_%probe184493%_ _%start184486%_)
                               (_%i184495%_ '1)
                               (_%deleted184497%_ '#f))
            (let ((_%k184500%_ (vector-ref _%table184474%_ _%probe184493%_)))
              (if (eq? _%k184500%_ (macro-unused-obj))
                  (if _%deleted184497%_
                      (begin
                        (vector-set!
                         _%table184474%_
                         _%deleted184497%_
                         _%key184471%_)
                        (vector-set!
                         _%table184474%_
                         (fx+ _%deleted184497%_ '1)
                         _%value184472%_)
                        (&raw-table-count-set!
                         _%tab184470%_
                         (let ((_g185445_ (&raw-table-count _%tab184470%_))
                               (_g185446_ '1))
                           (let ((_g185447_ (##fx+? _g185445_ _g185446_)))
                             (if _g185447_
                                 _g185447_
                                 (fx+ _g185445_ _g185446_))))))
                      (begin
                        (vector-set!
                         _%table184474%_
                         _%probe184493%_
                         _%key184471%_)
                        (vector-set!
                         _%table184474%_
                         (let ((_g185448_ _%probe184493%_) (_g185449_ '1))
                           (let ((_g185450_ (##fx+? _g185448_ _g185449_)))
                             (if _g185450_
                                 _g185450_
                                 (fx+ _g185448_ _g185449_))))
                         _%value184472%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab184470%_
                           (let ((_g185452_ (&raw-table-free _%tab184470%_))
                                 (_g185453_ '1))
                             (let ((_g185454_ (##fx-? _g185452_ _g185453_)))
                               (if _g185454_
                                   _g185454_
                                   (fx- _g185452_ _g185453_)))))
                          (&raw-table-count-set!
                           _%tab184470%_
                           (let ((_g185456_ (&raw-table-count _%tab184470%_))
                                 (_g185457_ '1))
                             (let ((_g185458_ (##fx+? _g185456_ _g185457_)))
                               (if _g185458_
                                   _g185458_
                                   (fx+ _g185456_ _g185457_))))))))
                  (if (eq? _%k184500%_ (macro-deleted-obj))
                      (_%loop184490%_
                       (let ((_%next-probe184507%_
                              (fx+ _%start184486%_
                                   _%i184495%_
                                   (let ((_g185459_ _%i184495%_)
                                         (_g185460_ _%i184495%_))
                                     (let ((_g185461_
                                            (##fx*? _g185459_ _g185460_)))
                                       (if _g185461_
                                           _g185461_
                                           (fx* _g185459_ _g185460_)))))))
                         (fxmodulo _%next-probe184507%_ _%size184480%_))
                       (let ((_g185462_ _%i184495%_) (_g185463_ '1))
                         (let ((_g185464_ (##fx+? _g185462_ _g185463_)))
                           (if _g185464_ _g185464_ (fx+ _g185462_ _g185463_))))
                       (let ((_%$e184510%_ _%deleted184497%_))
                         (if _%$e184510%_ _%$e184510%_ _%probe184493%_)))
                      (if (eq? _%key184471%_ _%k184500%_)
                          (let ()
                            (vector-set!
                             _%table184474%_
                             _%probe184493%_
                             _%key184471%_)
                            (vector-set!
                             _%table184474%_
                             (let ((_g185465_ _%probe184493%_) (_g185466_ '1))
                               (let ((_g185467_ (##fx+? _g185465_ _g185466_)))
                                 (if _g185467_
                                     _g185467_
                                     (fx+ _g185465_ _g185466_))))
                             _%value184472%_))
                          (_%loop184490%_
                           (let ((_%next-probe184515%_
                                  (fx+ _%start184486%_
                                       _%i184495%_
                                       (let ((_g185468_ _%i184495%_)
                                             (_g185469_ _%i184495%_))
                                         (let ((_g185470_
                                                (##fx*? _g185468_ _g185469_)))
                                           (if _g185470_
                                               _g185470_
                                               (fx* _g185468_ _g185469_)))))))
                             (fxmodulo _%next-probe184515%_ _%size184480%_))
                           (let ((_g185471_ _%i184495%_) (_g185472_ '1))
                             (let ((_g185473_ (##fx+? _g185471_ _g185472_)))
                               (if _g185473_
                                   _g185473_
                                   (fx+ _g185471_ _g185472_))))
                           _%deleted184497%_))))))))))
  (define eq-table-set!
    (lambda (_%tab184466%_ _%key184467%_ _%value184468%_)
      (if (##fx< (&raw-table-free _%tab184466%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab184466%_))
                  '4))
          (__raw-table-rehash! _%tab184466%_)
          '#!void)
      (__eq-table-set! _%tab184466%_ _%key184467%_ _%value184468%_)))
  (define eq-table-set!/lock
    (lambda (_%tab184436%_ _%key184437%_ _%value184438%_)
      (let ((_%lock184441%_ (&raw-table-lock _%tab184436%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184446%_ ((_%spin184449%_ '0))
            (if (##fx= (##vector-cas! _%lock184441%_ '0 '1 '0) '0)
                (##vector-set! _%lock184441%_ '1 (current-thread))
                (if (##fx< _%spin184449%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184446%_ (##fx+ _%spin184449%_ '1)))
                    (let ((_%owner184455%_ (##vector-ref _%lock184441%_ '1)))
                      (if (eq? _%owner184455%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184455%_)
                              (let () (##thread-yield!) (_%again184446%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184461%_
               (eq-table-set! _%tab184436%_ _%key184437%_ _%value184438%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184441%_ '1 '#f)
              (##vector-cas! _%lock184441%_ '0 '0 '1)))
          _%$r184461%_))))
  (define __eq-table-update!
    (lambda (_%tab184377%_
             _%key184378%_
             _%eq-table-update!184379%_
             _%default184380%_)
      (let ((_%table184382%_ (&raw-table-table _%tab184377%_))
            (_%seed184383%_ (&raw-table-seed _%tab184377%_)))
        (let* ((_%h184385%_ (fxxor (eq-hash _%key184378%_) _%seed184383%_))
               (_%size184388%_ (vector-length _%table184382%_))
               (_%entries184391%_ (##fxquotient _%size184388%_ '2))
               (_%start184394%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184385%_ _%entries184391%_)
                 '1)))
          (let _%loop184398%_ ((_%probe184401%_ _%start184394%_)
                               (_%i184403%_ '1)
                               (_%deleted184405%_ '#f))
            (let ((_%k184408%_ (vector-ref _%table184382%_ _%probe184401%_)))
              (if (eq? _%k184408%_ (macro-unused-obj))
                  (let ((_%value184415%_
                         (_%eq-table-update!184379%_ _%default184380%_))
                        (_%slot184417%_
                         (let ((_%$e184412%_ _%deleted184405%_))
                           (if _%$e184412%_ _%$e184412%_ _%probe184401%_))))
                    (vector-set! _%table184382%_ _%slot184417%_ _%key184378%_)
                    (vector-set!
                     _%table184382%_
                     (fx+ _%slot184417%_ '1)
                     _%value184415%_)
                    (if _%deleted184405%_
                        (&raw-table-count-set!
                         _%tab184377%_
                         (let ((_g185477_ (&raw-table-count _%tab184377%_))
                               (_g185478_ '1))
                           (let ((_g185479_ (##fx+? _g185477_ _g185478_)))
                             (if _g185479_
                                 _g185479_
                                 (fx+ _g185477_ _g185478_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab184377%_
                           (let ((_g185481_ (&raw-table-free _%tab184377%_))
                                 (_g185482_ '1))
                             (let ((_g185483_ (##fx-? _g185481_ _g185482_)))
                               (if _g185483_
                                   _g185483_
                                   (fx- _g185481_ _g185482_)))))
                          (&raw-table-count-set!
                           _%tab184377%_
                           (let ((_g185485_ (&raw-table-count _%tab184377%_))
                                 (_g185486_ '1))
                             (let ((_g185487_ (##fx+? _g185485_ _g185486_)))
                               (if _g185487_
                                   _g185487_
                                   (fx+ _g185485_ _g185486_))))))))
                  (if (eq? _%k184408%_ (macro-deleted-obj))
                      (_%loop184398%_
                       (let ((_%next-probe184423%_
                              (fx+ _%start184394%_
                                   _%i184403%_
                                   (let ((_g185488_ _%i184403%_)
                                         (_g185489_ _%i184403%_))
                                     (let ((_g185490_
                                            (##fx*? _g185488_ _g185489_)))
                                       (if _g185490_
                                           _g185490_
                                           (fx* _g185488_ _g185489_)))))))
                         (fxmodulo _%next-probe184423%_ _%size184388%_))
                       (let ((_g185491_ _%i184403%_) (_g185492_ '1))
                         (let ((_g185493_ (##fx+? _g185491_ _g185492_)))
                           (if _g185493_ _g185493_ (fx+ _g185491_ _g185492_))))
                       (let ((_%$e184426%_ _%deleted184405%_))
                         (if _%$e184426%_ _%$e184426%_ _%probe184401%_)))
                      (if (eq? _%key184378%_ _%k184408%_)
                          (let ((_%value184430%_
                                 (_%eq-table-update!184379%_
                                  (vector-ref
                                   _%table184382%_
                                   (let ((_g185494_ _%probe184401%_)
                                         (_g185495_ '1))
                                     (let ((_g185496_
                                            (##fx+? _g185494_ _g185495_)))
                                       (if _g185496_
                                           _g185496_
                                           (fx+ _g185494_ _g185495_))))))))
                            (vector-set!
                             _%table184382%_
                             _%probe184401%_
                             _%key184378%_)
                            (vector-set!
                             _%table184382%_
                             (let ((_g185497_ _%probe184401%_) (_g185498_ '1))
                               (let ((_g185499_ (##fx+? _g185497_ _g185498_)))
                                 (if _g185499_
                                     _g185499_
                                     (fx+ _g185497_ _g185498_))))
                             _%value184430%_))
                          (_%loop184398%_
                           (let ((_%next-probe184433%_
                                  (fx+ _%start184394%_
                                       _%i184403%_
                                       (let ((_g185500_ _%i184403%_)
                                             (_g185501_ _%i184403%_))
                                         (let ((_g185502_
                                                (##fx*? _g185500_ _g185501_)))
                                           (if _g185502_
                                               _g185502_
                                               (fx* _g185500_ _g185501_)))))))
                             (fxmodulo _%next-probe184433%_ _%size184388%_))
                           (let ((_g185503_ _%i184403%_) (_g185504_ '1))
                             (let ((_g185505_ (##fx+? _g185503_ _g185504_)))
                               (if _g185505_
                                   _g185505_
                                   (fx+ _g185503_ _g185504_))))
                           _%deleted184405%_))))))))))
  (define eq-table-update!
    (lambda (_%tab184372%_
             _%key184373%_
             _%eq-table-update!184374%_
             _%default184375%_)
      (if (##fx< (&raw-table-free _%tab184372%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab184372%_))
                  '4))
          (__raw-table-rehash! _%tab184372%_)
          '#!void)
      (__eq-table-update!
       _%tab184372%_
       _%key184373%_
       _%eq-table-update!184374%_
       _%default184375%_)))
  (define eq-table-update!/lock
    (lambda (_%tab184341%_
             _%key184342%_
             _%eq-table-update!184343%_
             _%default184344%_)
      (let ((_%lock184347%_ (&raw-table-lock _%tab184341%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184352%_ ((_%spin184355%_ '0))
            (if (##fx= (##vector-cas! _%lock184347%_ '0 '1 '0) '0)
                (##vector-set! _%lock184347%_ '1 (current-thread))
                (if (##fx< _%spin184355%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184352%_ (##fx+ _%spin184355%_ '1)))
                    (let ((_%owner184361%_ (##vector-ref _%lock184347%_ '1)))
                      (if (eq? _%owner184361%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184361%_)
                              (let () (##thread-yield!) (_%again184352%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184367%_
               (_%eq-table-update!184343%_
                _%tab184341%_
                _%key184342%_
                _%eq-table-update!184343%_
                _%default184344%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184347%_ '1 '#f)
              (##vector-cas! _%lock184347%_ '0 '0 '1)))
          _%$r184367%_))))
  (define eq-table-delete!
    (lambda (_%tab184298%_ _%key184299%_)
      (let ((_%table184301%_ (&raw-table-table _%tab184298%_))
            (_%seed184303%_ (&raw-table-seed _%tab184298%_)))
        (let* ((_%h184306%_ (fxxor (eq-hash _%key184299%_) _%seed184303%_))
               (_%size184309%_ (vector-length _%table184301%_))
               (_%entries184312%_ (##fxquotient _%size184309%_ '2))
               (_%start184315%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184306%_ _%entries184312%_)
                 '1)))
          (let _%loop184319%_ ((_%probe184322%_ _%start184315%_)
                               (_%i184324%_ '1))
            (let ((_%k184327%_ (vector-ref _%table184301%_ _%probe184322%_)))
              (if (eq? _%k184327%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k184327%_ (macro-deleted-obj))
                      (_%loop184319%_
                       (let ((_%next-probe184332%_
                              (fx+ _%start184315%_
                                   _%i184324%_
                                   (let ((_g185508_ _%i184324%_)
                                         (_g185509_ _%i184324%_))
                                     (let ((_g185510_
                                            (##fx*? _g185508_ _g185509_)))
                                       (if _g185510_
                                           _g185510_
                                           (fx* _g185508_ _g185509_)))))))
                         (fxmodulo _%next-probe184332%_ _%size184309%_))
                       (let ((_g185511_ _%i184324%_) (_g185512_ '1))
                         (let ((_g185513_ (##fx+? _g185511_ _g185512_)))
                           (if _g185513_
                               _g185513_
                               (fx+ _g185511_ _g185512_)))))
                      (if (eq? _%key184299%_ _%k184327%_)
                          (let ()
                            (vector-set!
                             _%table184301%_
                             _%probe184322%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table184301%_
                             (let ((_g185514_ _%probe184322%_) (_g185515_ '1))
                               (let ((_g185516_ (##fx+? _g185514_ _g185515_)))
                                 (if _g185516_
                                     _g185516_
                                     (fx+ _g185514_ _g185515_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab184298%_
                             (let ((_g185518_ (&raw-table-count _%tab184298%_))
                                   (_g185519_ '1))
                               (let ((_g185520_ (##fx-? _g185518_ _g185519_)))
                                 (if _g185520_
                                     _g185520_
                                     (fx- _g185518_ _g185519_))))))
                          (_%loop184319%_
                           (let ((_%next-probe184338%_
                                  (fx+ _%start184315%_
                                       _%i184324%_
                                       (let ((_g185521_ _%i184324%_)
                                             (_g185522_ _%i184324%_))
                                         (let ((_g185523_
                                                (##fx*? _g185521_ _g185522_)))
                                           (if _g185523_
                                               _g185523_
                                               (fx* _g185521_ _g185522_)))))))
                             (fxmodulo _%next-probe184338%_ _%size184309%_))
                           (let ((_g185524_ _%i184324%_) (_g185525_ '1))
                             (let ((_g185526_ (##fx+? _g185524_ _g185525_)))
                               (if _g185526_
                                   _g185526_
                                   (fx+ _g185524_ _g185525_))))))))))))))
  (define eq-table-delete!/lock
    (lambda (_%tab184268%_ _%key184270%_)
      (let ((_%lock184273%_ (&raw-table-lock _%tab184268%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184278%_ ((_%spin184281%_ '0))
            (if (##fx= (##vector-cas! _%lock184273%_ '0 '1 '0) '0)
                (##vector-set! _%lock184273%_ '1 (current-thread))
                (if (##fx< _%spin184281%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184278%_ (##fx+ _%spin184281%_ '1)))
                    (let ((_%owner184287%_ (##vector-ref _%lock184273%_ '1)))
                      (if (eq? _%owner184287%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184287%_)
                              (let () (##thread-yield!) (_%again184278%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184293%_ (eq-table-delete! _%tab184268%_ _%key184270%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184273%_ '1 '#f)
              (##vector-cas! _%lock184273%_ '0 '0 '1)))
          _%$r184293%_))))
  (define make-eqv-table__%
    (lambda (_%size-hint184250%_ _%seed184251%_)
      (make-raw-table__1 _%size-hint184250%_ eqv-hash eqv? _%seed184251%_)))
  (define make-eqv-table__0
    (lambda ()
      (let* ((_%size-hint184257%_ '#f) (_%seed184259%_ '0))
        (make-eqv-table__% _%size-hint184257%_ _%seed184259%_))))
  (define make-eqv-table__1
    (lambda (_%size-hint184261%_)
      (let ((_%seed184263%_ '0))
        (make-eqv-table__% _%size-hint184261%_ _%seed184263%_))))
  (define make-eqv-table
    (lambda (#!optional
             (_g185942_ '#!missing-argument)
             (_g185943_ '#!missing-argument))
      (cond ((##eq? _g185942_ '#!missing-argument) (make-eqv-table__0))
            ((##eq? _g185943_ '#!missing-argument)
             (make-eqv-table__1 _g185942_))
            (else (make-eqv-table__% _g185942_ _g185943_)))))
  (define make-eqv-table/lock__%
    (lambda (_%size-hint184230%_ _%seed184232%_)
      (make-raw-table/lock__%
       _%size-hint184230%_
       eqv-hash
       eqv?
       _%seed184232%_)))
  (define make-eqv-table/lock__0
    (lambda ()
      (let* ((_%size-hint184238%_ '#f) (_%seed184240%_ '0))
        (make-eqv-table/lock__% _%size-hint184238%_ _%seed184240%_))))
  (define make-eqv-table/lock__1
    (lambda (_%size-hint184242%_)
      (let ((_%seed184244%_ '0))
        (make-eqv-table/lock__% _%size-hint184242%_ _%seed184244%_))))
  (define make-eqv-table/lock
    (lambda (#!optional
             (_g185944_ '#!missing-argument)
             (_g185945_ '#!missing-argument))
      (cond ((##eq? _g185944_ '#!missing-argument) (make-eqv-table/lock__0))
            ((##eq? _g185945_ '#!missing-argument)
             (make-eqv-table/lock__1 _g185944_))
            (else (make-eqv-table/lock__% _g185944_ _g185945_)))))
  (define eqv-table-ref
    (lambda (_%tab184183%_ _%key184184%_ _%default184185%_)
      (let ((_%table184187%_ (&raw-table-table _%tab184183%_))
            (_%seed184188%_ (&raw-table-seed _%tab184183%_)))
        (let* ((_%h184190%_ (fxxor (eqv-hash _%key184184%_) _%seed184188%_))
               (_%size184193%_ (vector-length _%table184187%_))
               (_%entries184196%_ (##fxquotient _%size184193%_ '2))
               (_%start184199%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184190%_ _%entries184196%_)
                 '1)))
          (let _%loop184203%_ ((_%probe184206%_ _%start184199%_)
                               (_%i184208%_ '1)
                               (_%deleted184210%_ '#f))
            (let ((_%k184213%_ (vector-ref _%table184187%_ _%probe184206%_)))
              (if (eq? _%k184213%_ (macro-unused-obj))
                  _%default184185%_
                  (if (eq? _%k184213%_ (macro-deleted-obj))
                      (_%loop184203%_
                       (let ((_%next-probe184218%_
                              (fx+ _%start184199%_
                                   _%i184208%_
                                   (let ((_g185528_ _%i184208%_)
                                         (_g185529_ _%i184208%_))
                                     (let ((_g185530_
                                            (##fx*? _g185528_ _g185529_)))
                                       (if _g185530_
                                           _g185530_
                                           (fx* _g185528_ _g185529_)))))))
                         (fxmodulo _%next-probe184218%_ _%size184193%_))
                       (let ((_g185531_ _%i184208%_) (_g185532_ '1))
                         (let ((_g185533_ (##fx+? _g185531_ _g185532_)))
                           (if _g185533_ _g185533_ (fx+ _g185531_ _g185532_))))
                       (let ((_%$e184221%_ _%deleted184210%_))
                         (if _%$e184221%_ _%$e184221%_ _%probe184206%_)))
                      (if (eqv? _%key184184%_ _%k184213%_)
                          (vector-ref
                           _%table184187%_
                           (let ((_g185534_ _%probe184206%_) (_g185535_ '1))
                             (let ((_g185536_ (##fx+? _g185534_ _g185535_)))
                               (if _g185536_
                                   _g185536_
                                   (fx+ _g185534_ _g185535_)))))
                          (_%loop184203%_
                           (let ((_%next-probe184226%_
                                  (fx+ _%start184199%_
                                       _%i184208%_
                                       (let ((_g185537_ _%i184208%_)
                                             (_g185538_ _%i184208%_))
                                         (let ((_g185539_
                                                (##fx*? _g185537_ _g185538_)))
                                           (if _g185539_
                                               _g185539_
                                               (fx* _g185537_ _g185538_)))))))
                             (fxmodulo _%next-probe184226%_ _%size184193%_))
                           (let ((_g185540_ _%i184208%_) (_g185541_ '1))
                             (let ((_g185542_ (##fx+? _g185540_ _g185541_)))
                               (if _g185542_
                                   _g185542_
                                   (fx+ _g185540_ _g185541_))))
                           _%deleted184210%_))))))))))
  (define eqv-table-ref/lock
    (lambda (_%tab184154%_ _%key184155%_ _%default184156%_)
      (let ((_%lock184158%_ (&raw-table-lock _%tab184154%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184163%_ ((_%spin184166%_ '0))
            (if (##fx= (##vector-cas! _%lock184158%_ '0 '1 '0) '0)
                (##vector-set! _%lock184158%_ '1 (current-thread))
                (if (##fx< _%spin184166%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184163%_ (##fx+ _%spin184166%_ '1)))
                    (let ((_%owner184172%_ (##vector-ref _%lock184158%_ '1)))
                      (if (eq? _%owner184172%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184172%_)
                              (let () (##thread-yield!) (_%again184163%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184178%_
               (eqv-table-ref _%tab184154%_ _%key184155%_ _%default184156%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184158%_ '1 '#f)
              (##vector-cas! _%lock184158%_ '0 '0 '1)))
          _%$r184178%_))))
  (define __eqv-table-set!
    (lambda (_%tab184106%_ _%key184107%_ _%value184108%_)
      (let ((_%table184110%_ (&raw-table-table _%tab184106%_))
            (_%seed184111%_ (&raw-table-seed _%tab184106%_)))
        (let* ((_%h184113%_ (fxxor (eqv-hash _%key184107%_) _%seed184111%_))
               (_%size184116%_ (vector-length _%table184110%_))
               (_%entries184119%_ (##fxquotient _%size184116%_ '2))
               (_%start184122%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184113%_ _%entries184119%_)
                 '1)))
          (let _%loop184126%_ ((_%probe184129%_ _%start184122%_)
                               (_%i184131%_ '1)
                               (_%deleted184133%_ '#f))
            (let ((_%k184136%_ (vector-ref _%table184110%_ _%probe184129%_)))
              (if (eq? _%k184136%_ (macro-unused-obj))
                  (if _%deleted184133%_
                      (begin
                        (vector-set!
                         _%table184110%_
                         _%deleted184133%_
                         _%key184107%_)
                        (vector-set!
                         _%table184110%_
                         (fx+ _%deleted184133%_ '1)
                         _%value184108%_)
                        (&raw-table-count-set!
                         _%tab184106%_
                         (let ((_g185545_ (&raw-table-count _%tab184106%_))
                               (_g185546_ '1))
                           (let ((_g185547_ (##fx+? _g185545_ _g185546_)))
                             (if _g185547_
                                 _g185547_
                                 (fx+ _g185545_ _g185546_))))))
                      (begin
                        (vector-set!
                         _%table184110%_
                         _%probe184129%_
                         _%key184107%_)
                        (vector-set!
                         _%table184110%_
                         (let ((_g185548_ _%probe184129%_) (_g185549_ '1))
                           (let ((_g185550_ (##fx+? _g185548_ _g185549_)))
                             (if _g185550_
                                 _g185550_
                                 (fx+ _g185548_ _g185549_))))
                         _%value184108%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab184106%_
                           (let ((_g185552_ (&raw-table-free _%tab184106%_))
                                 (_g185553_ '1))
                             (let ((_g185554_ (##fx-? _g185552_ _g185553_)))
                               (if _g185554_
                                   _g185554_
                                   (fx- _g185552_ _g185553_)))))
                          (&raw-table-count-set!
                           _%tab184106%_
                           (let ((_g185556_ (&raw-table-count _%tab184106%_))
                                 (_g185557_ '1))
                             (let ((_g185558_ (##fx+? _g185556_ _g185557_)))
                               (if _g185558_
                                   _g185558_
                                   (fx+ _g185556_ _g185557_))))))))
                  (if (eq? _%k184136%_ (macro-deleted-obj))
                      (_%loop184126%_
                       (let ((_%next-probe184143%_
                              (fx+ _%start184122%_
                                   _%i184131%_
                                   (let ((_g185559_ _%i184131%_)
                                         (_g185560_ _%i184131%_))
                                     (let ((_g185561_
                                            (##fx*? _g185559_ _g185560_)))
                                       (if _g185561_
                                           _g185561_
                                           (fx* _g185559_ _g185560_)))))))
                         (fxmodulo _%next-probe184143%_ _%size184116%_))
                       (let ((_g185562_ _%i184131%_) (_g185563_ '1))
                         (let ((_g185564_ (##fx+? _g185562_ _g185563_)))
                           (if _g185564_ _g185564_ (fx+ _g185562_ _g185563_))))
                       (let ((_%$e184146%_ _%deleted184133%_))
                         (if _%$e184146%_ _%$e184146%_ _%probe184129%_)))
                      (if (eqv? _%key184107%_ _%k184136%_)
                          (let ()
                            (vector-set!
                             _%table184110%_
                             _%probe184129%_
                             _%key184107%_)
                            (vector-set!
                             _%table184110%_
                             (let ((_g185565_ _%probe184129%_) (_g185566_ '1))
                               (let ((_g185567_ (##fx+? _g185565_ _g185566_)))
                                 (if _g185567_
                                     _g185567_
                                     (fx+ _g185565_ _g185566_))))
                             _%value184108%_))
                          (_%loop184126%_
                           (let ((_%next-probe184151%_
                                  (fx+ _%start184122%_
                                       _%i184131%_
                                       (let ((_g185568_ _%i184131%_)
                                             (_g185569_ _%i184131%_))
                                         (let ((_g185570_
                                                (##fx*? _g185568_ _g185569_)))
                                           (if _g185570_
                                               _g185570_
                                               (fx* _g185568_ _g185569_)))))))
                             (fxmodulo _%next-probe184151%_ _%size184116%_))
                           (let ((_g185571_ _%i184131%_) (_g185572_ '1))
                             (let ((_g185573_ (##fx+? _g185571_ _g185572_)))
                               (if _g185573_
                                   _g185573_
                                   (fx+ _g185571_ _g185572_))))
                           _%deleted184133%_))))))))))
  (define eqv-table-set!
    (lambda (_%tab184102%_ _%key184103%_ _%value184104%_)
      (if (##fx< (&raw-table-free _%tab184102%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab184102%_))
                  '4))
          (__raw-table-rehash! _%tab184102%_)
          '#!void)
      (__eqv-table-set! _%tab184102%_ _%key184103%_ _%value184104%_)))
  (define eqv-table-set!/lock
    (lambda (_%tab184072%_ _%key184073%_ _%value184074%_)
      (let ((_%lock184077%_ (&raw-table-lock _%tab184072%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again184082%_ ((_%spin184085%_ '0))
            (if (##fx= (##vector-cas! _%lock184077%_ '0 '1 '0) '0)
                (##vector-set! _%lock184077%_ '1 (current-thread))
                (if (##fx< _%spin184085%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again184082%_ (##fx+ _%spin184085%_ '1)))
                    (let ((_%owner184091%_ (##vector-ref _%lock184077%_ '1)))
                      (if (eq? _%owner184091%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner184091%_)
                              (let () (##thread-yield!) (_%again184082%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184097%_
               (eqv-table-set! _%tab184072%_ _%key184073%_ _%value184074%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock184077%_ '1 '#f)
              (##vector-cas! _%lock184077%_ '0 '0 '1)))
          _%$r184097%_))))
  (define __eqv-table-update!
    (lambda (_%tab184013%_
             _%key184014%_
             _%eqv-table-update!184015%_
             _%default184016%_)
      (let ((_%table184018%_ (&raw-table-table _%tab184013%_))
            (_%seed184019%_ (&raw-table-seed _%tab184013%_)))
        (let* ((_%h184021%_ (fxxor (eqv-hash _%key184014%_) _%seed184019%_))
               (_%size184024%_ (vector-length _%table184018%_))
               (_%entries184027%_ (##fxquotient _%size184024%_ '2))
               (_%start184030%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h184021%_ _%entries184027%_)
                 '1)))
          (let _%loop184034%_ ((_%probe184037%_ _%start184030%_)
                               (_%i184039%_ '1)
                               (_%deleted184041%_ '#f))
            (let ((_%k184044%_ (vector-ref _%table184018%_ _%probe184037%_)))
              (if (eq? _%k184044%_ (macro-unused-obj))
                  (let ((_%value184051%_
                         (_%eqv-table-update!184015%_ _%default184016%_))
                        (_%slot184053%_
                         (let ((_%$e184048%_ _%deleted184041%_))
                           (if _%$e184048%_ _%$e184048%_ _%probe184037%_))))
                    (vector-set! _%table184018%_ _%slot184053%_ _%key184014%_)
                    (vector-set!
                     _%table184018%_
                     (fx+ _%slot184053%_ '1)
                     _%value184051%_)
                    (if _%deleted184041%_
                        (&raw-table-count-set!
                         _%tab184013%_
                         (let ((_g185577_ (&raw-table-count _%tab184013%_))
                               (_g185578_ '1))
                           (let ((_g185579_ (##fx+? _g185577_ _g185578_)))
                             (if _g185579_
                                 _g185579_
                                 (fx+ _g185577_ _g185578_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab184013%_
                           (let ((_g185581_ (&raw-table-free _%tab184013%_))
                                 (_g185582_ '1))
                             (let ((_g185583_ (##fx-? _g185581_ _g185582_)))
                               (if _g185583_
                                   _g185583_
                                   (fx- _g185581_ _g185582_)))))
                          (&raw-table-count-set!
                           _%tab184013%_
                           (let ((_g185585_ (&raw-table-count _%tab184013%_))
                                 (_g185586_ '1))
                             (let ((_g185587_ (##fx+? _g185585_ _g185586_)))
                               (if _g185587_
                                   _g185587_
                                   (fx+ _g185585_ _g185586_))))))))
                  (if (eq? _%k184044%_ (macro-deleted-obj))
                      (_%loop184034%_
                       (let ((_%next-probe184059%_
                              (fx+ _%start184030%_
                                   _%i184039%_
                                   (let ((_g185588_ _%i184039%_)
                                         (_g185589_ _%i184039%_))
                                     (let ((_g185590_
                                            (##fx*? _g185588_ _g185589_)))
                                       (if _g185590_
                                           _g185590_
                                           (fx* _g185588_ _g185589_)))))))
                         (fxmodulo _%next-probe184059%_ _%size184024%_))
                       (let ((_g185591_ _%i184039%_) (_g185592_ '1))
                         (let ((_g185593_ (##fx+? _g185591_ _g185592_)))
                           (if _g185593_ _g185593_ (fx+ _g185591_ _g185592_))))
                       (let ((_%$e184062%_ _%deleted184041%_))
                         (if _%$e184062%_ _%$e184062%_ _%probe184037%_)))
                      (if (eqv? _%key184014%_ _%k184044%_)
                          (let ((_%value184066%_
                                 (_%eqv-table-update!184015%_
                                  (vector-ref
                                   _%table184018%_
                                   (let ((_g185594_ _%probe184037%_)
                                         (_g185595_ '1))
                                     (let ((_g185596_
                                            (##fx+? _g185594_ _g185595_)))
                                       (if _g185596_
                                           _g185596_
                                           (fx+ _g185594_ _g185595_))))))))
                            (vector-set!
                             _%table184018%_
                             _%probe184037%_
                             _%key184014%_)
                            (vector-set!
                             _%table184018%_
                             (let ((_g185597_ _%probe184037%_) (_g185598_ '1))
                               (let ((_g185599_ (##fx+? _g185597_ _g185598_)))
                                 (if _g185599_
                                     _g185599_
                                     (fx+ _g185597_ _g185598_))))
                             _%value184066%_))
                          (_%loop184034%_
                           (let ((_%next-probe184069%_
                                  (fx+ _%start184030%_
                                       _%i184039%_
                                       (let ((_g185600_ _%i184039%_)
                                             (_g185601_ _%i184039%_))
                                         (let ((_g185602_
                                                (##fx*? _g185600_ _g185601_)))
                                           (if _g185602_
                                               _g185602_
                                               (fx* _g185600_ _g185601_)))))))
                             (fxmodulo _%next-probe184069%_ _%size184024%_))
                           (let ((_g185603_ _%i184039%_) (_g185604_ '1))
                             (let ((_g185605_ (##fx+? _g185603_ _g185604_)))
                               (if _g185605_
                                   _g185605_
                                   (fx+ _g185603_ _g185604_))))
                           _%deleted184041%_))))))))))
  (define eqv-table-update!
    (lambda (_%tab184008%_
             _%key184009%_
             _%eqv-table-update!184010%_
             _%default184011%_)
      (if (##fx< (&raw-table-free _%tab184008%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab184008%_))
                  '4))
          (__raw-table-rehash! _%tab184008%_)
          '#!void)
      (__eqv-table-update!
       _%tab184008%_
       _%key184009%_
       _%eqv-table-update!184010%_
       _%default184011%_)))
  (define eqv-table-update!/lock
    (lambda (_%tab183977%_
             _%key183978%_
             _%eqv-table-update!183979%_
             _%default183980%_)
      (let ((_%lock183983%_ (&raw-table-lock _%tab183977%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183988%_ ((_%spin183991%_ '0))
            (if (##fx= (##vector-cas! _%lock183983%_ '0 '1 '0) '0)
                (##vector-set! _%lock183983%_ '1 (current-thread))
                (if (##fx< _%spin183991%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183988%_ (##fx+ _%spin183991%_ '1)))
                    (let ((_%owner183997%_ (##vector-ref _%lock183983%_ '1)))
                      (if (eq? _%owner183997%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183997%_)
                              (let () (##thread-yield!) (_%again183988%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r184003%_
               (_%eqv-table-update!183979%_
                _%tab183977%_
                _%key183978%_
                _%eqv-table-update!183979%_
                _%default183980%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183983%_ '1 '#f)
              (##vector-cas! _%lock183983%_ '0 '0 '1)))
          _%$r184003%_))))
  (define eqv-table-delete!
    (lambda (_%tab183934%_ _%key183935%_)
      (let ((_%table183937%_ (&raw-table-table _%tab183934%_))
            (_%seed183939%_ (&raw-table-seed _%tab183934%_)))
        (let* ((_%h183942%_ (fxxor (eqv-hash _%key183935%_) _%seed183939%_))
               (_%size183945%_ (vector-length _%table183937%_))
               (_%entries183948%_ (##fxquotient _%size183945%_ '2))
               (_%start183951%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183942%_ _%entries183948%_)
                 '1)))
          (let _%loop183955%_ ((_%probe183958%_ _%start183951%_)
                               (_%i183960%_ '1))
            (let ((_%k183963%_ (vector-ref _%table183937%_ _%probe183958%_)))
              (if (eq? _%k183963%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k183963%_ (macro-deleted-obj))
                      (_%loop183955%_
                       (let ((_%next-probe183968%_
                              (fx+ _%start183951%_
                                   _%i183960%_
                                   (let ((_g185608_ _%i183960%_)
                                         (_g185609_ _%i183960%_))
                                     (let ((_g185610_
                                            (##fx*? _g185608_ _g185609_)))
                                       (if _g185610_
                                           _g185610_
                                           (fx* _g185608_ _g185609_)))))))
                         (fxmodulo _%next-probe183968%_ _%size183945%_))
                       (let ((_g185611_ _%i183960%_) (_g185612_ '1))
                         (let ((_g185613_ (##fx+? _g185611_ _g185612_)))
                           (if _g185613_
                               _g185613_
                               (fx+ _g185611_ _g185612_)))))
                      (if (eqv? _%key183935%_ _%k183963%_)
                          (let ()
                            (vector-set!
                             _%table183937%_
                             _%probe183958%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table183937%_
                             (let ((_g185614_ _%probe183958%_) (_g185615_ '1))
                               (let ((_g185616_ (##fx+? _g185614_ _g185615_)))
                                 (if _g185616_
                                     _g185616_
                                     (fx+ _g185614_ _g185615_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab183934%_
                             (let ((_g185618_ (&raw-table-count _%tab183934%_))
                                   (_g185619_ '1))
                               (let ((_g185620_ (##fx-? _g185618_ _g185619_)))
                                 (if _g185620_
                                     _g185620_
                                     (fx- _g185618_ _g185619_))))))
                          (_%loop183955%_
                           (let ((_%next-probe183974%_
                                  (fx+ _%start183951%_
                                       _%i183960%_
                                       (let ((_g185621_ _%i183960%_)
                                             (_g185622_ _%i183960%_))
                                         (let ((_g185623_
                                                (##fx*? _g185621_ _g185622_)))
                                           (if _g185623_
                                               _g185623_
                                               (fx* _g185621_ _g185622_)))))))
                             (fxmodulo _%next-probe183974%_ _%size183945%_))
                           (let ((_g185624_ _%i183960%_) (_g185625_ '1))
                             (let ((_g185626_ (##fx+? _g185624_ _g185625_)))
                               (if _g185626_
                                   _g185626_
                                   (fx+ _g185624_ _g185625_))))))))))))))
  (define eqv-table-delete!/lock
    (lambda (_%tab183904%_ _%key183906%_)
      (let ((_%lock183909%_ (&raw-table-lock _%tab183904%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183914%_ ((_%spin183917%_ '0))
            (if (##fx= (##vector-cas! _%lock183909%_ '0 '1 '0) '0)
                (##vector-set! _%lock183909%_ '1 (current-thread))
                (if (##fx< _%spin183917%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183914%_ (##fx+ _%spin183917%_ '1)))
                    (let ((_%owner183923%_ (##vector-ref _%lock183909%_ '1)))
                      (if (eq? _%owner183923%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183923%_)
                              (let () (##thread-yield!) (_%again183914%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183929%_ (eqv-table-delete! _%tab183904%_ _%key183906%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183909%_ '1 '#f)
              (##vector-cas! _%lock183909%_ '0 '0 '1)))
          _%$r183929%_))))
  (define make-symbolic-table__%
    (lambda (_%size-hint183886%_ _%seed183887%_)
      (make-raw-table__1
       _%size-hint183886%_
       symbolic-hash
       eq?
       _%seed183887%_)))
  (define make-symbolic-table__0
    (lambda ()
      (let* ((_%size-hint183893%_ '#f) (_%seed183895%_ '0))
        (make-symbolic-table__% _%size-hint183893%_ _%seed183895%_))))
  (define make-symbolic-table__1
    (lambda (_%size-hint183897%_)
      (let ((_%seed183899%_ '0))
        (make-symbolic-table__% _%size-hint183897%_ _%seed183899%_))))
  (define make-symbolic-table
    (lambda (#!optional
             (_g185946_ '#!missing-argument)
             (_g185947_ '#!missing-argument))
      (cond ((##eq? _g185946_ '#!missing-argument) (make-symbolic-table__0))
            ((##eq? _g185947_ '#!missing-argument)
             (make-symbolic-table__1 _g185946_))
            (else (make-symbolic-table__% _g185946_ _g185947_)))))
  (define make-symbolic-table/lock__%
    (lambda (_%size-hint183866%_ _%seed183868%_)
      (make-raw-table/lock__%
       _%size-hint183866%_
       symbolic-hash
       eq?
       _%seed183868%_)))
  (define make-symbolic-table/lock__0
    (lambda ()
      (let* ((_%size-hint183874%_ '#f) (_%seed183876%_ '0))
        (make-symbolic-table/lock__% _%size-hint183874%_ _%seed183876%_))))
  (define make-symbolic-table/lock__1
    (lambda (_%size-hint183878%_)
      (let ((_%seed183880%_ '0))
        (make-symbolic-table/lock__% _%size-hint183878%_ _%seed183880%_))))
  (define make-symbolic-table/lock
    (lambda (#!optional
             (_g185948_ '#!missing-argument)
             (_g185949_ '#!missing-argument))
      (cond ((##eq? _g185948_ '#!missing-argument)
             (make-symbolic-table/lock__0))
            ((##eq? _g185949_ '#!missing-argument)
             (make-symbolic-table/lock__1 _g185948_))
            (else (make-symbolic-table/lock__% _g185948_ _g185949_)))))
  (define symbolic-table-ref
    (lambda (_%tab183819%_ _%key183820%_ _%default183821%_)
      (let ((_%table183823%_ (&raw-table-table _%tab183819%_))
            (_%seed183824%_ (&raw-table-seed _%tab183819%_)))
        (let* ((_%h183826%_
                (fxxor (##symbol-hash _%key183820%_) _%seed183824%_))
               (_%size183829%_ (vector-length _%table183823%_))
               (_%entries183832%_ (##fxquotient _%size183829%_ '2))
               (_%start183835%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183826%_ _%entries183832%_)
                 '1)))
          (let _%loop183839%_ ((_%probe183842%_ _%start183835%_)
                               (_%i183844%_ '1)
                               (_%deleted183846%_ '#f))
            (let ((_%k183849%_ (vector-ref _%table183823%_ _%probe183842%_)))
              (if (eq? _%k183849%_ (macro-unused-obj))
                  _%default183821%_
                  (if (eq? _%k183849%_ (macro-deleted-obj))
                      (_%loop183839%_
                       (let ((_%next-probe183854%_
                              (fx+ _%start183835%_
                                   _%i183844%_
                                   (let ((_g185628_ _%i183844%_)
                                         (_g185629_ _%i183844%_))
                                     (let ((_g185630_
                                            (##fx*? _g185628_ _g185629_)))
                                       (if _g185630_
                                           _g185630_
                                           (fx* _g185628_ _g185629_)))))))
                         (fxmodulo _%next-probe183854%_ _%size183829%_))
                       (let ((_g185631_ _%i183844%_) (_g185632_ '1))
                         (let ((_g185633_ (##fx+? _g185631_ _g185632_)))
                           (if _g185633_ _g185633_ (fx+ _g185631_ _g185632_))))
                       (let ((_%$e183857%_ _%deleted183846%_))
                         (if _%$e183857%_ _%$e183857%_ _%probe183842%_)))
                      (if (eq? _%key183820%_ _%k183849%_)
                          (vector-ref
                           _%table183823%_
                           (let ((_g185634_ _%probe183842%_) (_g185635_ '1))
                             (let ((_g185636_ (##fx+? _g185634_ _g185635_)))
                               (if _g185636_
                                   _g185636_
                                   (fx+ _g185634_ _g185635_)))))
                          (_%loop183839%_
                           (let ((_%next-probe183862%_
                                  (fx+ _%start183835%_
                                       _%i183844%_
                                       (let ((_g185637_ _%i183844%_)
                                             (_g185638_ _%i183844%_))
                                         (let ((_g185639_
                                                (##fx*? _g185637_ _g185638_)))
                                           (if _g185639_
                                               _g185639_
                                               (fx* _g185637_ _g185638_)))))))
                             (fxmodulo _%next-probe183862%_ _%size183829%_))
                           (let ((_g185640_ _%i183844%_) (_g185641_ '1))
                             (let ((_g185642_ (##fx+? _g185640_ _g185641_)))
                               (if _g185642_
                                   _g185642_
                                   (fx+ _g185640_ _g185641_))))
                           _%deleted183846%_))))))))))
  (define symbolic-table-ref/lock
    (lambda (_%tab183790%_ _%key183791%_ _%default183792%_)
      (let ((_%lock183794%_ (&raw-table-lock _%tab183790%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183799%_ ((_%spin183802%_ '0))
            (if (##fx= (##vector-cas! _%lock183794%_ '0 '1 '0) '0)
                (##vector-set! _%lock183794%_ '1 (current-thread))
                (if (##fx< _%spin183802%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183799%_ (##fx+ _%spin183802%_ '1)))
                    (let ((_%owner183808%_ (##vector-ref _%lock183794%_ '1)))
                      (if (eq? _%owner183808%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183808%_)
                              (let () (##thread-yield!) (_%again183799%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183814%_
               (symbolic-table-ref
                _%tab183790%_
                _%key183791%_
                _%default183792%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183794%_ '1 '#f)
              (##vector-cas! _%lock183794%_ '0 '0 '1)))
          _%$r183814%_))))
  (define __symbolic-table-set!
    (lambda (_%tab183742%_ _%key183743%_ _%value183744%_)
      (let ((_%table183746%_ (&raw-table-table _%tab183742%_))
            (_%seed183747%_ (&raw-table-seed _%tab183742%_)))
        (let* ((_%h183749%_
                (fxxor (##symbol-hash _%key183743%_) _%seed183747%_))
               (_%size183752%_ (vector-length _%table183746%_))
               (_%entries183755%_ (##fxquotient _%size183752%_ '2))
               (_%start183758%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183749%_ _%entries183755%_)
                 '1)))
          (let _%loop183762%_ ((_%probe183765%_ _%start183758%_)
                               (_%i183767%_ '1)
                               (_%deleted183769%_ '#f))
            (let ((_%k183772%_ (vector-ref _%table183746%_ _%probe183765%_)))
              (if (eq? _%k183772%_ (macro-unused-obj))
                  (if _%deleted183769%_
                      (begin
                        (vector-set!
                         _%table183746%_
                         _%deleted183769%_
                         _%key183743%_)
                        (vector-set!
                         _%table183746%_
                         (fx+ _%deleted183769%_ '1)
                         _%value183744%_)
                        (&raw-table-count-set!
                         _%tab183742%_
                         (let ((_g185645_ (&raw-table-count _%tab183742%_))
                               (_g185646_ '1))
                           (let ((_g185647_ (##fx+? _g185645_ _g185646_)))
                             (if _g185647_
                                 _g185647_
                                 (fx+ _g185645_ _g185646_))))))
                      (begin
                        (vector-set!
                         _%table183746%_
                         _%probe183765%_
                         _%key183743%_)
                        (vector-set!
                         _%table183746%_
                         (let ((_g185648_ _%probe183765%_) (_g185649_ '1))
                           (let ((_g185650_ (##fx+? _g185648_ _g185649_)))
                             (if _g185650_
                                 _g185650_
                                 (fx+ _g185648_ _g185649_))))
                         _%value183744%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab183742%_
                           (let ((_g185652_ (&raw-table-free _%tab183742%_))
                                 (_g185653_ '1))
                             (let ((_g185654_ (##fx-? _g185652_ _g185653_)))
                               (if _g185654_
                                   _g185654_
                                   (fx- _g185652_ _g185653_)))))
                          (&raw-table-count-set!
                           _%tab183742%_
                           (let ((_g185656_ (&raw-table-count _%tab183742%_))
                                 (_g185657_ '1))
                             (let ((_g185658_ (##fx+? _g185656_ _g185657_)))
                               (if _g185658_
                                   _g185658_
                                   (fx+ _g185656_ _g185657_))))))))
                  (if (eq? _%k183772%_ (macro-deleted-obj))
                      (_%loop183762%_
                       (let ((_%next-probe183779%_
                              (fx+ _%start183758%_
                                   _%i183767%_
                                   (let ((_g185659_ _%i183767%_)
                                         (_g185660_ _%i183767%_))
                                     (let ((_g185661_
                                            (##fx*? _g185659_ _g185660_)))
                                       (if _g185661_
                                           _g185661_
                                           (fx* _g185659_ _g185660_)))))))
                         (fxmodulo _%next-probe183779%_ _%size183752%_))
                       (let ((_g185662_ _%i183767%_) (_g185663_ '1))
                         (let ((_g185664_ (##fx+? _g185662_ _g185663_)))
                           (if _g185664_ _g185664_ (fx+ _g185662_ _g185663_))))
                       (let ((_%$e183782%_ _%deleted183769%_))
                         (if _%$e183782%_ _%$e183782%_ _%probe183765%_)))
                      (if (eq? _%key183743%_ _%k183772%_)
                          (let ()
                            (vector-set!
                             _%table183746%_
                             _%probe183765%_
                             _%key183743%_)
                            (vector-set!
                             _%table183746%_
                             (let ((_g185665_ _%probe183765%_) (_g185666_ '1))
                               (let ((_g185667_ (##fx+? _g185665_ _g185666_)))
                                 (if _g185667_
                                     _g185667_
                                     (fx+ _g185665_ _g185666_))))
                             _%value183744%_))
                          (_%loop183762%_
                           (let ((_%next-probe183787%_
                                  (fx+ _%start183758%_
                                       _%i183767%_
                                       (let ((_g185668_ _%i183767%_)
                                             (_g185669_ _%i183767%_))
                                         (let ((_g185670_
                                                (##fx*? _g185668_ _g185669_)))
                                           (if _g185670_
                                               _g185670_
                                               (fx* _g185668_ _g185669_)))))))
                             (fxmodulo _%next-probe183787%_ _%size183752%_))
                           (let ((_g185671_ _%i183767%_) (_g185672_ '1))
                             (let ((_g185673_ (##fx+? _g185671_ _g185672_)))
                               (if _g185673_
                                   _g185673_
                                   (fx+ _g185671_ _g185672_))))
                           _%deleted183769%_))))))))))
  (define symbolic-table-set!
    (lambda (_%tab183738%_ _%key183739%_ _%value183740%_)
      (if (##fx< (&raw-table-free _%tab183738%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab183738%_))
                  '4))
          (__raw-table-rehash! _%tab183738%_)
          '#!void)
      (__symbolic-table-set! _%tab183738%_ _%key183739%_ _%value183740%_)))
  (define symbolic-table-set!/lock
    (lambda (_%tab183708%_ _%key183709%_ _%value183710%_)
      (let ((_%lock183713%_ (&raw-table-lock _%tab183708%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183718%_ ((_%spin183721%_ '0))
            (if (##fx= (##vector-cas! _%lock183713%_ '0 '1 '0) '0)
                (##vector-set! _%lock183713%_ '1 (current-thread))
                (if (##fx< _%spin183721%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183718%_ (##fx+ _%spin183721%_ '1)))
                    (let ((_%owner183727%_ (##vector-ref _%lock183713%_ '1)))
                      (if (eq? _%owner183727%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183727%_)
                              (let () (##thread-yield!) (_%again183718%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183733%_
               (symbolic-table-set!
                _%tab183708%_
                _%key183709%_
                _%value183710%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183713%_ '1 '#f)
              (##vector-cas! _%lock183713%_ '0 '0 '1)))
          _%$r183733%_))))
  (define __symbolic-table-update!
    (lambda (_%tab183649%_
             _%key183650%_
             _%symbolic-table-update!183651%_
             _%default183652%_)
      (let ((_%table183654%_ (&raw-table-table _%tab183649%_))
            (_%seed183655%_ (&raw-table-seed _%tab183649%_)))
        (let* ((_%h183657%_
                (fxxor (##symbol-hash _%key183650%_) _%seed183655%_))
               (_%size183660%_ (vector-length _%table183654%_))
               (_%entries183663%_ (##fxquotient _%size183660%_ '2))
               (_%start183666%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183657%_ _%entries183663%_)
                 '1)))
          (let _%loop183670%_ ((_%probe183673%_ _%start183666%_)
                               (_%i183675%_ '1)
                               (_%deleted183677%_ '#f))
            (let ((_%k183680%_ (vector-ref _%table183654%_ _%probe183673%_)))
              (if (eq? _%k183680%_ (macro-unused-obj))
                  (let ((_%value183687%_
                         (_%symbolic-table-update!183651%_ _%default183652%_))
                        (_%slot183689%_
                         (let ((_%$e183684%_ _%deleted183677%_))
                           (if _%$e183684%_ _%$e183684%_ _%probe183673%_))))
                    (vector-set! _%table183654%_ _%slot183689%_ _%key183650%_)
                    (vector-set!
                     _%table183654%_
                     (fx+ _%slot183689%_ '1)
                     _%value183687%_)
                    (if _%deleted183677%_
                        (&raw-table-count-set!
                         _%tab183649%_
                         (let ((_g185677_ (&raw-table-count _%tab183649%_))
                               (_g185678_ '1))
                           (let ((_g185679_ (##fx+? _g185677_ _g185678_)))
                             (if _g185679_
                                 _g185679_
                                 (fx+ _g185677_ _g185678_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab183649%_
                           (let ((_g185681_ (&raw-table-free _%tab183649%_))
                                 (_g185682_ '1))
                             (let ((_g185683_ (##fx-? _g185681_ _g185682_)))
                               (if _g185683_
                                   _g185683_
                                   (fx- _g185681_ _g185682_)))))
                          (&raw-table-count-set!
                           _%tab183649%_
                           (let ((_g185685_ (&raw-table-count _%tab183649%_))
                                 (_g185686_ '1))
                             (let ((_g185687_ (##fx+? _g185685_ _g185686_)))
                               (if _g185687_
                                   _g185687_
                                   (fx+ _g185685_ _g185686_))))))))
                  (if (eq? _%k183680%_ (macro-deleted-obj))
                      (_%loop183670%_
                       (let ((_%next-probe183695%_
                              (fx+ _%start183666%_
                                   _%i183675%_
                                   (let ((_g185688_ _%i183675%_)
                                         (_g185689_ _%i183675%_))
                                     (let ((_g185690_
                                            (##fx*? _g185688_ _g185689_)))
                                       (if _g185690_
                                           _g185690_
                                           (fx* _g185688_ _g185689_)))))))
                         (fxmodulo _%next-probe183695%_ _%size183660%_))
                       (let ((_g185691_ _%i183675%_) (_g185692_ '1))
                         (let ((_g185693_ (##fx+? _g185691_ _g185692_)))
                           (if _g185693_ _g185693_ (fx+ _g185691_ _g185692_))))
                       (let ((_%$e183698%_ _%deleted183677%_))
                         (if _%$e183698%_ _%$e183698%_ _%probe183673%_)))
                      (if (eq? _%key183650%_ _%k183680%_)
                          (let ((_%value183702%_
                                 (_%symbolic-table-update!183651%_
                                  (vector-ref
                                   _%table183654%_
                                   (let ((_g185694_ _%probe183673%_)
                                         (_g185695_ '1))
                                     (let ((_g185696_
                                            (##fx+? _g185694_ _g185695_)))
                                       (if _g185696_
                                           _g185696_
                                           (fx+ _g185694_ _g185695_))))))))
                            (vector-set!
                             _%table183654%_
                             _%probe183673%_
                             _%key183650%_)
                            (vector-set!
                             _%table183654%_
                             (let ((_g185697_ _%probe183673%_) (_g185698_ '1))
                               (let ((_g185699_ (##fx+? _g185697_ _g185698_)))
                                 (if _g185699_
                                     _g185699_
                                     (fx+ _g185697_ _g185698_))))
                             _%value183702%_))
                          (_%loop183670%_
                           (let ((_%next-probe183705%_
                                  (fx+ _%start183666%_
                                       _%i183675%_
                                       (let ((_g185700_ _%i183675%_)
                                             (_g185701_ _%i183675%_))
                                         (let ((_g185702_
                                                (##fx*? _g185700_ _g185701_)))
                                           (if _g185702_
                                               _g185702_
                                               (fx* _g185700_ _g185701_)))))))
                             (fxmodulo _%next-probe183705%_ _%size183660%_))
                           (let ((_g185703_ _%i183675%_) (_g185704_ '1))
                             (let ((_g185705_ (##fx+? _g185703_ _g185704_)))
                               (if _g185705_
                                   _g185705_
                                   (fx+ _g185703_ _g185704_))))
                           _%deleted183677%_))))))))))
  (define symbolic-table-update!
    (lambda (_%tab183644%_
             _%key183645%_
             _%symbolic-table-update!183646%_
             _%default183647%_)
      (if (##fx< (&raw-table-free _%tab183644%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab183644%_))
                  '4))
          (__raw-table-rehash! _%tab183644%_)
          '#!void)
      (__symbolic-table-update!
       _%tab183644%_
       _%key183645%_
       _%symbolic-table-update!183646%_
       _%default183647%_)))
  (define symbolic-table-update!/lock
    (lambda (_%tab183613%_
             _%key183614%_
             _%symbolic-table-update!183615%_
             _%default183616%_)
      (let ((_%lock183619%_ (&raw-table-lock _%tab183613%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183624%_ ((_%spin183627%_ '0))
            (if (##fx= (##vector-cas! _%lock183619%_ '0 '1 '0) '0)
                (##vector-set! _%lock183619%_ '1 (current-thread))
                (if (##fx< _%spin183627%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183624%_ (##fx+ _%spin183627%_ '1)))
                    (let ((_%owner183633%_ (##vector-ref _%lock183619%_ '1)))
                      (if (eq? _%owner183633%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183633%_)
                              (let () (##thread-yield!) (_%again183624%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183639%_
               (_%symbolic-table-update!183615%_
                _%tab183613%_
                _%key183614%_
                _%symbolic-table-update!183615%_
                _%default183616%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183619%_ '1 '#f)
              (##vector-cas! _%lock183619%_ '0 '0 '1)))
          _%$r183639%_))))
  (define symbolic-table-delete!
    (lambda (_%tab183570%_ _%key183571%_)
      (let ((_%table183573%_ (&raw-table-table _%tab183570%_))
            (_%seed183575%_ (&raw-table-seed _%tab183570%_)))
        (let* ((_%h183578%_
                (fxxor (##symbol-hash _%key183571%_) _%seed183575%_))
               (_%size183581%_ (vector-length _%table183573%_))
               (_%entries183584%_ (##fxquotient _%size183581%_ '2))
               (_%start183587%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183578%_ _%entries183584%_)
                 '1)))
          (let _%loop183591%_ ((_%probe183594%_ _%start183587%_)
                               (_%i183596%_ '1))
            (let ((_%k183599%_ (vector-ref _%table183573%_ _%probe183594%_)))
              (if (eq? _%k183599%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k183599%_ (macro-deleted-obj))
                      (_%loop183591%_
                       (let ((_%next-probe183604%_
                              (fx+ _%start183587%_
                                   _%i183596%_
                                   (let ((_g185708_ _%i183596%_)
                                         (_g185709_ _%i183596%_))
                                     (let ((_g185710_
                                            (##fx*? _g185708_ _g185709_)))
                                       (if _g185710_
                                           _g185710_
                                           (fx* _g185708_ _g185709_)))))))
                         (fxmodulo _%next-probe183604%_ _%size183581%_))
                       (let ((_g185711_ _%i183596%_) (_g185712_ '1))
                         (let ((_g185713_ (##fx+? _g185711_ _g185712_)))
                           (if _g185713_
                               _g185713_
                               (fx+ _g185711_ _g185712_)))))
                      (if (eq? _%key183571%_ _%k183599%_)
                          (let ()
                            (vector-set!
                             _%table183573%_
                             _%probe183594%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table183573%_
                             (let ((_g185714_ _%probe183594%_) (_g185715_ '1))
                               (let ((_g185716_ (##fx+? _g185714_ _g185715_)))
                                 (if _g185716_
                                     _g185716_
                                     (fx+ _g185714_ _g185715_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab183570%_
                             (let ((_g185718_ (&raw-table-count _%tab183570%_))
                                   (_g185719_ '1))
                               (let ((_g185720_ (##fx-? _g185718_ _g185719_)))
                                 (if _g185720_
                                     _g185720_
                                     (fx- _g185718_ _g185719_))))))
                          (_%loop183591%_
                           (let ((_%next-probe183610%_
                                  (fx+ _%start183587%_
                                       _%i183596%_
                                       (let ((_g185721_ _%i183596%_)
                                             (_g185722_ _%i183596%_))
                                         (let ((_g185723_
                                                (##fx*? _g185721_ _g185722_)))
                                           (if _g185723_
                                               _g185723_
                                               (fx* _g185721_ _g185722_)))))))
                             (fxmodulo _%next-probe183610%_ _%size183581%_))
                           (let ((_g185724_ _%i183596%_) (_g185725_ '1))
                             (let ((_g185726_ (##fx+? _g185724_ _g185725_)))
                               (if _g185726_
                                   _g185726_
                                   (fx+ _g185724_ _g185725_))))))))))))))
  (define symbolic-table-delete!/lock
    (lambda (_%tab183540%_ _%key183542%_)
      (let ((_%lock183545%_ (&raw-table-lock _%tab183540%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183550%_ ((_%spin183553%_ '0))
            (if (##fx= (##vector-cas! _%lock183545%_ '0 '1 '0) '0)
                (##vector-set! _%lock183545%_ '1 (current-thread))
                (if (##fx< _%spin183553%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183550%_ (##fx+ _%spin183553%_ '1)))
                    (let ((_%owner183559%_ (##vector-ref _%lock183545%_ '1)))
                      (if (eq? _%owner183559%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183559%_)
                              (let () (##thread-yield!) (_%again183550%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183565%_
               (symbolic-table-delete! _%tab183540%_ _%key183542%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183545%_ '1 '#f)
              (##vector-cas! _%lock183545%_ '0 '0 '1)))
          _%$r183565%_))))
  (define make-string-table__%
    (lambda (_%size-hint183522%_ _%seed183523%_)
      (make-raw-table__1
       _%size-hint183522%_
       string-hash
       ##string=?
       _%seed183523%_)))
  (define make-string-table__0
    (lambda ()
      (let* ((_%size-hint183529%_ '#f) (_%seed183531%_ '0))
        (make-string-table__% _%size-hint183529%_ _%seed183531%_))))
  (define make-string-table__1
    (lambda (_%size-hint183533%_)
      (let ((_%seed183535%_ '0))
        (make-string-table__% _%size-hint183533%_ _%seed183535%_))))
  (define make-string-table
    (lambda (#!optional
             (_g185950_ '#!missing-argument)
             (_g185951_ '#!missing-argument))
      (cond ((##eq? _g185950_ '#!missing-argument) (make-string-table__0))
            ((##eq? _g185951_ '#!missing-argument)
             (make-string-table__1 _g185950_))
            (else (make-string-table__% _g185950_ _g185951_)))))
  (define make-string-table/lock__%
    (lambda (_%size-hint183502%_ _%seed183504%_)
      (make-raw-table/lock__%
       _%size-hint183502%_
       string-hash
       ##string=?
       _%seed183504%_)))
  (define make-string-table/lock__0
    (lambda ()
      (let* ((_%size-hint183510%_ '#f) (_%seed183512%_ '0))
        (make-string-table/lock__% _%size-hint183510%_ _%seed183512%_))))
  (define make-string-table/lock__1
    (lambda (_%size-hint183514%_)
      (let ((_%seed183516%_ '0))
        (make-string-table/lock__% _%size-hint183514%_ _%seed183516%_))))
  (define make-string-table/lock
    (lambda (#!optional
             (_g185952_ '#!missing-argument)
             (_g185953_ '#!missing-argument))
      (cond ((##eq? _g185952_ '#!missing-argument) (make-string-table/lock__0))
            ((##eq? _g185953_ '#!missing-argument)
             (make-string-table/lock__1 _g185952_))
            (else (make-string-table/lock__% _g185952_ _g185953_)))))
  (define string-table-ref
    (lambda (_%tab183455%_ _%key183456%_ _%default183457%_)
      (let ((_%table183459%_ (&raw-table-table _%tab183455%_))
            (_%seed183460%_ (&raw-table-seed _%tab183455%_)))
        (let* ((_%h183462%_
                (fxxor (##string=?-hash _%key183456%_) _%seed183460%_))
               (_%size183465%_ (vector-length _%table183459%_))
               (_%entries183468%_ (##fxquotient _%size183465%_ '2))
               (_%start183471%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183462%_ _%entries183468%_)
                 '1)))
          (let _%loop183475%_ ((_%probe183478%_ _%start183471%_)
                               (_%i183480%_ '1)
                               (_%deleted183482%_ '#f))
            (let ((_%k183485%_ (vector-ref _%table183459%_ _%probe183478%_)))
              (if (eq? _%k183485%_ (macro-unused-obj))
                  _%default183457%_
                  (if (eq? _%k183485%_ (macro-deleted-obj))
                      (_%loop183475%_
                       (let ((_%next-probe183490%_
                              (fx+ _%start183471%_
                                   _%i183480%_
                                   (let ((_g185728_ _%i183480%_)
                                         (_g185729_ _%i183480%_))
                                     (let ((_g185730_
                                            (##fx*? _g185728_ _g185729_)))
                                       (if _g185730_
                                           _g185730_
                                           (fx* _g185728_ _g185729_)))))))
                         (fxmodulo _%next-probe183490%_ _%size183465%_))
                       (let ((_g185731_ _%i183480%_) (_g185732_ '1))
                         (let ((_g185733_ (##fx+? _g185731_ _g185732_)))
                           (if _g185733_ _g185733_ (fx+ _g185731_ _g185732_))))
                       (let ((_%$e183493%_ _%deleted183482%_))
                         (if _%$e183493%_ _%$e183493%_ _%probe183478%_)))
                      (if (##string=? _%key183456%_ _%k183485%_)
                          (vector-ref
                           _%table183459%_
                           (let ((_g185734_ _%probe183478%_) (_g185735_ '1))
                             (let ((_g185736_ (##fx+? _g185734_ _g185735_)))
                               (if _g185736_
                                   _g185736_
                                   (fx+ _g185734_ _g185735_)))))
                          (_%loop183475%_
                           (let ((_%next-probe183498%_
                                  (fx+ _%start183471%_
                                       _%i183480%_
                                       (let ((_g185737_ _%i183480%_)
                                             (_g185738_ _%i183480%_))
                                         (let ((_g185739_
                                                (##fx*? _g185737_ _g185738_)))
                                           (if _g185739_
                                               _g185739_
                                               (fx* _g185737_ _g185738_)))))))
                             (fxmodulo _%next-probe183498%_ _%size183465%_))
                           (let ((_g185740_ _%i183480%_) (_g185741_ '1))
                             (let ((_g185742_ (##fx+? _g185740_ _g185741_)))
                               (if _g185742_
                                   _g185742_
                                   (fx+ _g185740_ _g185741_))))
                           _%deleted183482%_))))))))))
  (define string-table-ref/lock
    (lambda (_%tab183426%_ _%key183427%_ _%default183428%_)
      (let ((_%lock183430%_ (&raw-table-lock _%tab183426%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183435%_ ((_%spin183438%_ '0))
            (if (##fx= (##vector-cas! _%lock183430%_ '0 '1 '0) '0)
                (##vector-set! _%lock183430%_ '1 (current-thread))
                (if (##fx< _%spin183438%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183435%_ (##fx+ _%spin183438%_ '1)))
                    (let ((_%owner183444%_ (##vector-ref _%lock183430%_ '1)))
                      (if (eq? _%owner183444%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183444%_)
                              (let () (##thread-yield!) (_%again183435%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183450%_
               (string-table-ref
                _%tab183426%_
                _%key183427%_
                _%default183428%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183430%_ '1 '#f)
              (##vector-cas! _%lock183430%_ '0 '0 '1)))
          _%$r183450%_))))
  (define __string-table-set!
    (lambda (_%tab183378%_ _%key183379%_ _%value183380%_)
      (let ((_%table183382%_ (&raw-table-table _%tab183378%_))
            (_%seed183383%_ (&raw-table-seed _%tab183378%_)))
        (let* ((_%h183385%_
                (fxxor (##string=?-hash _%key183379%_) _%seed183383%_))
               (_%size183388%_ (vector-length _%table183382%_))
               (_%entries183391%_ (##fxquotient _%size183388%_ '2))
               (_%start183394%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183385%_ _%entries183391%_)
                 '1)))
          (let _%loop183398%_ ((_%probe183401%_ _%start183394%_)
                               (_%i183403%_ '1)
                               (_%deleted183405%_ '#f))
            (let ((_%k183408%_ (vector-ref _%table183382%_ _%probe183401%_)))
              (if (eq? _%k183408%_ (macro-unused-obj))
                  (if _%deleted183405%_
                      (begin
                        (vector-set!
                         _%table183382%_
                         _%deleted183405%_
                         _%key183379%_)
                        (vector-set!
                         _%table183382%_
                         (fx+ _%deleted183405%_ '1)
                         _%value183380%_)
                        (&raw-table-count-set!
                         _%tab183378%_
                         (let ((_g185745_ (&raw-table-count _%tab183378%_))
                               (_g185746_ '1))
                           (let ((_g185747_ (##fx+? _g185745_ _g185746_)))
                             (if _g185747_
                                 _g185747_
                                 (fx+ _g185745_ _g185746_))))))
                      (begin
                        (vector-set!
                         _%table183382%_
                         _%probe183401%_
                         _%key183379%_)
                        (vector-set!
                         _%table183382%_
                         (let ((_g185748_ _%probe183401%_) (_g185749_ '1))
                           (let ((_g185750_ (##fx+? _g185748_ _g185749_)))
                             (if _g185750_
                                 _g185750_
                                 (fx+ _g185748_ _g185749_))))
                         _%value183380%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab183378%_
                           (let ((_g185752_ (&raw-table-free _%tab183378%_))
                                 (_g185753_ '1))
                             (let ((_g185754_ (##fx-? _g185752_ _g185753_)))
                               (if _g185754_
                                   _g185754_
                                   (fx- _g185752_ _g185753_)))))
                          (&raw-table-count-set!
                           _%tab183378%_
                           (let ((_g185756_ (&raw-table-count _%tab183378%_))
                                 (_g185757_ '1))
                             (let ((_g185758_ (##fx+? _g185756_ _g185757_)))
                               (if _g185758_
                                   _g185758_
                                   (fx+ _g185756_ _g185757_))))))))
                  (if (eq? _%k183408%_ (macro-deleted-obj))
                      (_%loop183398%_
                       (let ((_%next-probe183415%_
                              (fx+ _%start183394%_
                                   _%i183403%_
                                   (let ((_g185759_ _%i183403%_)
                                         (_g185760_ _%i183403%_))
                                     (let ((_g185761_
                                            (##fx*? _g185759_ _g185760_)))
                                       (if _g185761_
                                           _g185761_
                                           (fx* _g185759_ _g185760_)))))))
                         (fxmodulo _%next-probe183415%_ _%size183388%_))
                       (let ((_g185762_ _%i183403%_) (_g185763_ '1))
                         (let ((_g185764_ (##fx+? _g185762_ _g185763_)))
                           (if _g185764_ _g185764_ (fx+ _g185762_ _g185763_))))
                       (let ((_%$e183418%_ _%deleted183405%_))
                         (if _%$e183418%_ _%$e183418%_ _%probe183401%_)))
                      (if (##string=? _%key183379%_ _%k183408%_)
                          (let ()
                            (vector-set!
                             _%table183382%_
                             _%probe183401%_
                             _%key183379%_)
                            (vector-set!
                             _%table183382%_
                             (let ((_g185765_ _%probe183401%_) (_g185766_ '1))
                               (let ((_g185767_ (##fx+? _g185765_ _g185766_)))
                                 (if _g185767_
                                     _g185767_
                                     (fx+ _g185765_ _g185766_))))
                             _%value183380%_))
                          (_%loop183398%_
                           (let ((_%next-probe183423%_
                                  (fx+ _%start183394%_
                                       _%i183403%_
                                       (let ((_g185768_ _%i183403%_)
                                             (_g185769_ _%i183403%_))
                                         (let ((_g185770_
                                                (##fx*? _g185768_ _g185769_)))
                                           (if _g185770_
                                               _g185770_
                                               (fx* _g185768_ _g185769_)))))))
                             (fxmodulo _%next-probe183423%_ _%size183388%_))
                           (let ((_g185771_ _%i183403%_) (_g185772_ '1))
                             (let ((_g185773_ (##fx+? _g185771_ _g185772_)))
                               (if _g185773_
                                   _g185773_
                                   (fx+ _g185771_ _g185772_))))
                           _%deleted183405%_))))))))))
  (define string-table-set!
    (lambda (_%tab183374%_ _%key183375%_ _%value183376%_)
      (if (##fx< (&raw-table-free _%tab183374%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab183374%_))
                  '4))
          (__raw-table-rehash! _%tab183374%_)
          '#!void)
      (__string-table-set! _%tab183374%_ _%key183375%_ _%value183376%_)))
  (define string-table-set!/lock
    (lambda (_%tab183344%_ _%key183345%_ _%value183346%_)
      (let ((_%lock183349%_ (&raw-table-lock _%tab183344%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183354%_ ((_%spin183357%_ '0))
            (if (##fx= (##vector-cas! _%lock183349%_ '0 '1 '0) '0)
                (##vector-set! _%lock183349%_ '1 (current-thread))
                (if (##fx< _%spin183357%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183354%_ (##fx+ _%spin183357%_ '1)))
                    (let ((_%owner183363%_ (##vector-ref _%lock183349%_ '1)))
                      (if (eq? _%owner183363%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183363%_)
                              (let () (##thread-yield!) (_%again183354%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183369%_
               (string-table-set!
                _%tab183344%_
                _%key183345%_
                _%value183346%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183349%_ '1 '#f)
              (##vector-cas! _%lock183349%_ '0 '0 '1)))
          _%$r183369%_))))
  (define __string-table-update!
    (lambda (_%tab183285%_
             _%key183286%_
             _%string-table-update!183287%_
             _%default183288%_)
      (let ((_%table183290%_ (&raw-table-table _%tab183285%_))
            (_%seed183291%_ (&raw-table-seed _%tab183285%_)))
        (let* ((_%h183293%_
                (fxxor (##string=?-hash _%key183286%_) _%seed183291%_))
               (_%size183296%_ (vector-length _%table183290%_))
               (_%entries183299%_ (##fxquotient _%size183296%_ '2))
               (_%start183302%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183293%_ _%entries183299%_)
                 '1)))
          (let _%loop183306%_ ((_%probe183309%_ _%start183302%_)
                               (_%i183311%_ '1)
                               (_%deleted183313%_ '#f))
            (let ((_%k183316%_ (vector-ref _%table183290%_ _%probe183309%_)))
              (if (eq? _%k183316%_ (macro-unused-obj))
                  (let ((_%value183323%_
                         (_%string-table-update!183287%_ _%default183288%_))
                        (_%slot183325%_
                         (let ((_%$e183320%_ _%deleted183313%_))
                           (if _%$e183320%_ _%$e183320%_ _%probe183309%_))))
                    (vector-set! _%table183290%_ _%slot183325%_ _%key183286%_)
                    (vector-set!
                     _%table183290%_
                     (fx+ _%slot183325%_ '1)
                     _%value183323%_)
                    (if _%deleted183313%_
                        (&raw-table-count-set!
                         _%tab183285%_
                         (let ((_g185777_ (&raw-table-count _%tab183285%_))
                               (_g185778_ '1))
                           (let ((_g185779_ (##fx+? _g185777_ _g185778_)))
                             (if _g185779_
                                 _g185779_
                                 (fx+ _g185777_ _g185778_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab183285%_
                           (let ((_g185781_ (&raw-table-free _%tab183285%_))
                                 (_g185782_ '1))
                             (let ((_g185783_ (##fx-? _g185781_ _g185782_)))
                               (if _g185783_
                                   _g185783_
                                   (fx- _g185781_ _g185782_)))))
                          (&raw-table-count-set!
                           _%tab183285%_
                           (let ((_g185785_ (&raw-table-count _%tab183285%_))
                                 (_g185786_ '1))
                             (let ((_g185787_ (##fx+? _g185785_ _g185786_)))
                               (if _g185787_
                                   _g185787_
                                   (fx+ _g185785_ _g185786_))))))))
                  (if (eq? _%k183316%_ (macro-deleted-obj))
                      (_%loop183306%_
                       (let ((_%next-probe183331%_
                              (fx+ _%start183302%_
                                   _%i183311%_
                                   (let ((_g185788_ _%i183311%_)
                                         (_g185789_ _%i183311%_))
                                     (let ((_g185790_
                                            (##fx*? _g185788_ _g185789_)))
                                       (if _g185790_
                                           _g185790_
                                           (fx* _g185788_ _g185789_)))))))
                         (fxmodulo _%next-probe183331%_ _%size183296%_))
                       (let ((_g185791_ _%i183311%_) (_g185792_ '1))
                         (let ((_g185793_ (##fx+? _g185791_ _g185792_)))
                           (if _g185793_ _g185793_ (fx+ _g185791_ _g185792_))))
                       (let ((_%$e183334%_ _%deleted183313%_))
                         (if _%$e183334%_ _%$e183334%_ _%probe183309%_)))
                      (if (##string=? _%key183286%_ _%k183316%_)
                          (let ((_%value183338%_
                                 (_%string-table-update!183287%_
                                  (vector-ref
                                   _%table183290%_
                                   (let ((_g185794_ _%probe183309%_)
                                         (_g185795_ '1))
                                     (let ((_g185796_
                                            (##fx+? _g185794_ _g185795_)))
                                       (if _g185796_
                                           _g185796_
                                           (fx+ _g185794_ _g185795_))))))))
                            (vector-set!
                             _%table183290%_
                             _%probe183309%_
                             _%key183286%_)
                            (vector-set!
                             _%table183290%_
                             (let ((_g185797_ _%probe183309%_) (_g185798_ '1))
                               (let ((_g185799_ (##fx+? _g185797_ _g185798_)))
                                 (if _g185799_
                                     _g185799_
                                     (fx+ _g185797_ _g185798_))))
                             _%value183338%_))
                          (_%loop183306%_
                           (let ((_%next-probe183341%_
                                  (fx+ _%start183302%_
                                       _%i183311%_
                                       (let ((_g185800_ _%i183311%_)
                                             (_g185801_ _%i183311%_))
                                         (let ((_g185802_
                                                (##fx*? _g185800_ _g185801_)))
                                           (if _g185802_
                                               _g185802_
                                               (fx* _g185800_ _g185801_)))))))
                             (fxmodulo _%next-probe183341%_ _%size183296%_))
                           (let ((_g185803_ _%i183311%_) (_g185804_ '1))
                             (let ((_g185805_ (##fx+? _g185803_ _g185804_)))
                               (if _g185805_
                                   _g185805_
                                   (fx+ _g185803_ _g185804_))))
                           _%deleted183313%_))))))))))
  (define string-table-update!
    (lambda (_%tab183280%_
             _%key183281%_
             _%string-table-update!183282%_
             _%default183283%_)
      (if (##fx< (&raw-table-free _%tab183280%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab183280%_))
                  '4))
          (__raw-table-rehash! _%tab183280%_)
          '#!void)
      (__string-table-update!
       _%tab183280%_
       _%key183281%_
       _%string-table-update!183282%_
       _%default183283%_)))
  (define string-table-update!/lock
    (lambda (_%tab183249%_
             _%key183250%_
             _%string-table-update!183251%_
             _%default183252%_)
      (let ((_%lock183255%_ (&raw-table-lock _%tab183249%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183260%_ ((_%spin183263%_ '0))
            (if (##fx= (##vector-cas! _%lock183255%_ '0 '1 '0) '0)
                (##vector-set! _%lock183255%_ '1 (current-thread))
                (if (##fx< _%spin183263%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183260%_ (##fx+ _%spin183263%_ '1)))
                    (let ((_%owner183269%_ (##vector-ref _%lock183255%_ '1)))
                      (if (eq? _%owner183269%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183269%_)
                              (let () (##thread-yield!) (_%again183260%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183275%_
               (_%string-table-update!183251%_
                _%tab183249%_
                _%key183250%_
                _%string-table-update!183251%_
                _%default183252%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183255%_ '1 '#f)
              (##vector-cas! _%lock183255%_ '0 '0 '1)))
          _%$r183275%_))))
  (define string-table-delete!
    (lambda (_%tab183206%_ _%key183207%_)
      (let ((_%table183209%_ (&raw-table-table _%tab183206%_))
            (_%seed183211%_ (&raw-table-seed _%tab183206%_)))
        (let* ((_%h183214%_
                (fxxor (##string=?-hash _%key183207%_) _%seed183211%_))
               (_%size183217%_ (vector-length _%table183209%_))
               (_%entries183220%_ (##fxquotient _%size183217%_ '2))
               (_%start183223%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183214%_ _%entries183220%_)
                 '1)))
          (let _%loop183227%_ ((_%probe183230%_ _%start183223%_)
                               (_%i183232%_ '1))
            (let ((_%k183235%_ (vector-ref _%table183209%_ _%probe183230%_)))
              (if (eq? _%k183235%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k183235%_ (macro-deleted-obj))
                      (_%loop183227%_
                       (let ((_%next-probe183240%_
                              (fx+ _%start183223%_
                                   _%i183232%_
                                   (let ((_g185808_ _%i183232%_)
                                         (_g185809_ _%i183232%_))
                                     (let ((_g185810_
                                            (##fx*? _g185808_ _g185809_)))
                                       (if _g185810_
                                           _g185810_
                                           (fx* _g185808_ _g185809_)))))))
                         (fxmodulo _%next-probe183240%_ _%size183217%_))
                       (let ((_g185811_ _%i183232%_) (_g185812_ '1))
                         (let ((_g185813_ (##fx+? _g185811_ _g185812_)))
                           (if _g185813_
                               _g185813_
                               (fx+ _g185811_ _g185812_)))))
                      (if (##string=? _%key183207%_ _%k183235%_)
                          (let ()
                            (vector-set!
                             _%table183209%_
                             _%probe183230%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table183209%_
                             (let ((_g185814_ _%probe183230%_) (_g185815_ '1))
                               (let ((_g185816_ (##fx+? _g185814_ _g185815_)))
                                 (if _g185816_
                                     _g185816_
                                     (fx+ _g185814_ _g185815_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab183206%_
                             (let ((_g185818_ (&raw-table-count _%tab183206%_))
                                   (_g185819_ '1))
                               (let ((_g185820_ (##fx-? _g185818_ _g185819_)))
                                 (if _g185820_
                                     _g185820_
                                     (fx- _g185818_ _g185819_))))))
                          (_%loop183227%_
                           (let ((_%next-probe183246%_
                                  (fx+ _%start183223%_
                                       _%i183232%_
                                       (let ((_g185821_ _%i183232%_)
                                             (_g185822_ _%i183232%_))
                                         (let ((_g185823_
                                                (##fx*? _g185821_ _g185822_)))
                                           (if _g185823_
                                               _g185823_
                                               (fx* _g185821_ _g185822_)))))))
                             (fxmodulo _%next-probe183246%_ _%size183217%_))
                           (let ((_g185824_ _%i183232%_) (_g185825_ '1))
                             (let ((_g185826_ (##fx+? _g185824_ _g185825_)))
                               (if _g185826_
                                   _g185826_
                                   (fx+ _g185824_ _g185825_))))))))))))))
  (define string-table-delete!/lock
    (lambda (_%tab183176%_ _%key183178%_)
      (let ((_%lock183181%_ (&raw-table-lock _%tab183176%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183186%_ ((_%spin183189%_ '0))
            (if (##fx= (##vector-cas! _%lock183181%_ '0 '1 '0) '0)
                (##vector-set! _%lock183181%_ '1 (current-thread))
                (if (##fx< _%spin183189%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183186%_ (##fx+ _%spin183189%_ '1)))
                    (let ((_%owner183195%_ (##vector-ref _%lock183181%_ '1)))
                      (if (eq? _%owner183195%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183195%_)
                              (let () (##thread-yield!) (_%again183186%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183201%_
               (string-table-delete! _%tab183176%_ _%key183178%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183181%_ '1 '#f)
              (##vector-cas! _%lock183181%_ '0 '0 '1)))
          _%$r183201%_))))
  (define make-immediate-table__%
    (lambda (_%size-hint183158%_ _%seed183159%_)
      (make-raw-table__1
       _%size-hint183158%_
       immediate-hash
       eq?
       _%seed183159%_)))
  (define make-immediate-table__0
    (lambda ()
      (let* ((_%size-hint183165%_ '#f) (_%seed183167%_ '0))
        (make-immediate-table__% _%size-hint183165%_ _%seed183167%_))))
  (define make-immediate-table__1
    (lambda (_%size-hint183169%_)
      (let ((_%seed183171%_ '0))
        (make-immediate-table__% _%size-hint183169%_ _%seed183171%_))))
  (define make-immediate-table
    (lambda (#!optional
             (_g185954_ '#!missing-argument)
             (_g185955_ '#!missing-argument))
      (cond ((##eq? _g185954_ '#!missing-argument) (make-immediate-table__0))
            ((##eq? _g185955_ '#!missing-argument)
             (make-immediate-table__1 _g185954_))
            (else (make-immediate-table__% _g185954_ _g185955_)))))
  (define make-immediate-table/lock__%
    (lambda (_%size-hint183138%_ _%seed183140%_)
      (make-raw-table/lock__%
       _%size-hint183138%_
       immediate-hash
       eq?
       _%seed183140%_)))
  (define make-immediate-table/lock__0
    (lambda ()
      (let* ((_%size-hint183146%_ '#f) (_%seed183148%_ '0))
        (make-immediate-table/lock__% _%size-hint183146%_ _%seed183148%_))))
  (define make-immediate-table/lock__1
    (lambda (_%size-hint183150%_)
      (let ((_%seed183152%_ '0))
        (make-immediate-table/lock__% _%size-hint183150%_ _%seed183152%_))))
  (define make-immediate-table/lock
    (lambda (#!optional
             (_g185956_ '#!missing-argument)
             (_g185957_ '#!missing-argument))
      (cond ((##eq? _g185956_ '#!missing-argument)
             (make-immediate-table/lock__0))
            ((##eq? _g185957_ '#!missing-argument)
             (make-immediate-table/lock__1 _g185956_))
            (else (make-immediate-table/lock__% _g185956_ _g185957_)))))
  (define immediate-table-ref
    (lambda (_%tab183091%_ _%key183092%_ _%default183093%_)
      (let ((_%table183095%_ (&raw-table-table _%tab183091%_))
            (_%seed183096%_ (&raw-table-seed _%tab183091%_)))
        (let* ((_%h183098%_
                (fxxor (immediate-hash _%key183092%_) _%seed183096%_))
               (_%size183101%_ (vector-length _%table183095%_))
               (_%entries183104%_ (##fxquotient _%size183101%_ '2))
               (_%start183107%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183098%_ _%entries183104%_)
                 '1)))
          (let _%loop183111%_ ((_%probe183114%_ _%start183107%_)
                               (_%i183116%_ '1)
                               (_%deleted183118%_ '#f))
            (let ((_%k183121%_ (vector-ref _%table183095%_ _%probe183114%_)))
              (if (eq? _%k183121%_ (macro-unused-obj))
                  _%default183093%_
                  (if (eq? _%k183121%_ (macro-deleted-obj))
                      (_%loop183111%_
                       (let ((_%next-probe183126%_
                              (fx+ _%start183107%_
                                   _%i183116%_
                                   (let ((_g185828_ _%i183116%_)
                                         (_g185829_ _%i183116%_))
                                     (let ((_g185830_
                                            (##fx*? _g185828_ _g185829_)))
                                       (if _g185830_
                                           _g185830_
                                           (fx* _g185828_ _g185829_)))))))
                         (fxmodulo _%next-probe183126%_ _%size183101%_))
                       (let ((_g185831_ _%i183116%_) (_g185832_ '1))
                         (let ((_g185833_ (##fx+? _g185831_ _g185832_)))
                           (if _g185833_ _g185833_ (fx+ _g185831_ _g185832_))))
                       (let ((_%$e183129%_ _%deleted183118%_))
                         (if _%$e183129%_ _%$e183129%_ _%probe183114%_)))
                      (if (eq? _%key183092%_ _%k183121%_)
                          (vector-ref
                           _%table183095%_
                           (let ((_g185834_ _%probe183114%_) (_g185835_ '1))
                             (let ((_g185836_ (##fx+? _g185834_ _g185835_)))
                               (if _g185836_
                                   _g185836_
                                   (fx+ _g185834_ _g185835_)))))
                          (_%loop183111%_
                           (let ((_%next-probe183134%_
                                  (fx+ _%start183107%_
                                       _%i183116%_
                                       (let ((_g185837_ _%i183116%_)
                                             (_g185838_ _%i183116%_))
                                         (let ((_g185839_
                                                (##fx*? _g185837_ _g185838_)))
                                           (if _g185839_
                                               _g185839_
                                               (fx* _g185837_ _g185838_)))))))
                             (fxmodulo _%next-probe183134%_ _%size183101%_))
                           (let ((_g185840_ _%i183116%_) (_g185841_ '1))
                             (let ((_g185842_ (##fx+? _g185840_ _g185841_)))
                               (if _g185842_
                                   _g185842_
                                   (fx+ _g185840_ _g185841_))))
                           _%deleted183118%_))))))))))
  (define immediate-table-ref/lock
    (lambda (_%tab183062%_ _%key183063%_ _%default183064%_)
      (let ((_%lock183066%_ (&raw-table-lock _%tab183062%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again183071%_ ((_%spin183074%_ '0))
            (if (##fx= (##vector-cas! _%lock183066%_ '0 '1 '0) '0)
                (##vector-set! _%lock183066%_ '1 (current-thread))
                (if (##fx< _%spin183074%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again183071%_ (##fx+ _%spin183074%_ '1)))
                    (let ((_%owner183080%_ (##vector-ref _%lock183066%_ '1)))
                      (if (eq? _%owner183080%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner183080%_)
                              (let () (##thread-yield!) (_%again183071%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183086%_
               (immediate-table-ref
                _%tab183062%_
                _%key183063%_
                _%default183064%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock183066%_ '1 '#f)
              (##vector-cas! _%lock183066%_ '0 '0 '1)))
          _%$r183086%_))))
  (define __immediate-table-set!
    (lambda (_%tab183014%_ _%key183015%_ _%value183016%_)
      (let ((_%table183018%_ (&raw-table-table _%tab183014%_))
            (_%seed183019%_ (&raw-table-seed _%tab183014%_)))
        (let* ((_%h183021%_
                (fxxor (immediate-hash _%key183015%_) _%seed183019%_))
               (_%size183024%_ (vector-length _%table183018%_))
               (_%entries183027%_ (##fxquotient _%size183024%_ '2))
               (_%start183030%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h183021%_ _%entries183027%_)
                 '1)))
          (let _%loop183034%_ ((_%probe183037%_ _%start183030%_)
                               (_%i183039%_ '1)
                               (_%deleted183041%_ '#f))
            (let ((_%k183044%_ (vector-ref _%table183018%_ _%probe183037%_)))
              (if (eq? _%k183044%_ (macro-unused-obj))
                  (if _%deleted183041%_
                      (begin
                        (vector-set!
                         _%table183018%_
                         _%deleted183041%_
                         _%key183015%_)
                        (vector-set!
                         _%table183018%_
                         (fx+ _%deleted183041%_ '1)
                         _%value183016%_)
                        (&raw-table-count-set!
                         _%tab183014%_
                         (let ((_g185845_ (&raw-table-count _%tab183014%_))
                               (_g185846_ '1))
                           (let ((_g185847_ (##fx+? _g185845_ _g185846_)))
                             (if _g185847_
                                 _g185847_
                                 (fx+ _g185845_ _g185846_))))))
                      (begin
                        (vector-set!
                         _%table183018%_
                         _%probe183037%_
                         _%key183015%_)
                        (vector-set!
                         _%table183018%_
                         (let ((_g185848_ _%probe183037%_) (_g185849_ '1))
                           (let ((_g185850_ (##fx+? _g185848_ _g185849_)))
                             (if _g185850_
                                 _g185850_
                                 (fx+ _g185848_ _g185849_))))
                         _%value183016%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab183014%_
                           (let ((_g185852_ (&raw-table-free _%tab183014%_))
                                 (_g185853_ '1))
                             (let ((_g185854_ (##fx-? _g185852_ _g185853_)))
                               (if _g185854_
                                   _g185854_
                                   (fx- _g185852_ _g185853_)))))
                          (&raw-table-count-set!
                           _%tab183014%_
                           (let ((_g185856_ (&raw-table-count _%tab183014%_))
                                 (_g185857_ '1))
                             (let ((_g185858_ (##fx+? _g185856_ _g185857_)))
                               (if _g185858_
                                   _g185858_
                                   (fx+ _g185856_ _g185857_))))))))
                  (if (eq? _%k183044%_ (macro-deleted-obj))
                      (_%loop183034%_
                       (let ((_%next-probe183051%_
                              (fx+ _%start183030%_
                                   _%i183039%_
                                   (let ((_g185859_ _%i183039%_)
                                         (_g185860_ _%i183039%_))
                                     (let ((_g185861_
                                            (##fx*? _g185859_ _g185860_)))
                                       (if _g185861_
                                           _g185861_
                                           (fx* _g185859_ _g185860_)))))))
                         (fxmodulo _%next-probe183051%_ _%size183024%_))
                       (let ((_g185862_ _%i183039%_) (_g185863_ '1))
                         (let ((_g185864_ (##fx+? _g185862_ _g185863_)))
                           (if _g185864_ _g185864_ (fx+ _g185862_ _g185863_))))
                       (let ((_%$e183054%_ _%deleted183041%_))
                         (if _%$e183054%_ _%$e183054%_ _%probe183037%_)))
                      (if (eq? _%key183015%_ _%k183044%_)
                          (let ()
                            (vector-set!
                             _%table183018%_
                             _%probe183037%_
                             _%key183015%_)
                            (vector-set!
                             _%table183018%_
                             (let ((_g185865_ _%probe183037%_) (_g185866_ '1))
                               (let ((_g185867_ (##fx+? _g185865_ _g185866_)))
                                 (if _g185867_
                                     _g185867_
                                     (fx+ _g185865_ _g185866_))))
                             _%value183016%_))
                          (_%loop183034%_
                           (let ((_%next-probe183059%_
                                  (fx+ _%start183030%_
                                       _%i183039%_
                                       (let ((_g185868_ _%i183039%_)
                                             (_g185869_ _%i183039%_))
                                         (let ((_g185870_
                                                (##fx*? _g185868_ _g185869_)))
                                           (if _g185870_
                                               _g185870_
                                               (fx* _g185868_ _g185869_)))))))
                             (fxmodulo _%next-probe183059%_ _%size183024%_))
                           (let ((_g185871_ _%i183039%_) (_g185872_ '1))
                             (let ((_g185873_ (##fx+? _g185871_ _g185872_)))
                               (if _g185873_
                                   _g185873_
                                   (fx+ _g185871_ _g185872_))))
                           _%deleted183041%_))))))))))
  (define immediate-table-set!
    (lambda (_%tab183010%_ _%key183011%_ _%value183012%_)
      (if (##fx< (&raw-table-free _%tab183010%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab183010%_))
                  '4))
          (__raw-table-rehash! _%tab183010%_)
          '#!void)
      (__immediate-table-set! _%tab183010%_ _%key183011%_ _%value183012%_)))
  (define immediate-table-set!/lock
    (lambda (_%tab182980%_ _%key182981%_ _%value182982%_)
      (let ((_%lock182985%_ (&raw-table-lock _%tab182980%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again182990%_ ((_%spin182993%_ '0))
            (if (##fx= (##vector-cas! _%lock182985%_ '0 '1 '0) '0)
                (##vector-set! _%lock182985%_ '1 (current-thread))
                (if (##fx< _%spin182993%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again182990%_ (##fx+ _%spin182993%_ '1)))
                    (let ((_%owner182999%_ (##vector-ref _%lock182985%_ '1)))
                      (if (eq? _%owner182999%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner182999%_)
                              (let () (##thread-yield!) (_%again182990%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r183005%_
               (immediate-table-set!
                _%tab182980%_
                _%key182981%_
                _%value182982%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock182985%_ '1 '#f)
              (##vector-cas! _%lock182985%_ '0 '0 '1)))
          _%$r183005%_))))
  (define __immediate-table-update!
    (lambda (_%tab182921%_
             _%key182922%_
             _%immediate-table-update!182923%_
             _%default182924%_)
      (let ((_%table182926%_ (&raw-table-table _%tab182921%_))
            (_%seed182927%_ (&raw-table-seed _%tab182921%_)))
        (let* ((_%h182929%_
                (fxxor (immediate-hash _%key182922%_) _%seed182927%_))
               (_%size182932%_ (vector-length _%table182926%_))
               (_%entries182935%_ (##fxquotient _%size182932%_ '2))
               (_%start182938%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h182929%_ _%entries182935%_)
                 '1)))
          (let _%loop182942%_ ((_%probe182945%_ _%start182938%_)
                               (_%i182947%_ '1)
                               (_%deleted182949%_ '#f))
            (let ((_%k182952%_ (vector-ref _%table182926%_ _%probe182945%_)))
              (if (eq? _%k182952%_ (macro-unused-obj))
                  (let ((_%value182959%_
                         (_%immediate-table-update!182923%_ _%default182924%_))
                        (_%slot182961%_
                         (let ((_%$e182956%_ _%deleted182949%_))
                           (if _%$e182956%_ _%$e182956%_ _%probe182945%_))))
                    (vector-set! _%table182926%_ _%slot182961%_ _%key182922%_)
                    (vector-set!
                     _%table182926%_
                     (fx+ _%slot182961%_ '1)
                     _%value182959%_)
                    (if _%deleted182949%_
                        (&raw-table-count-set!
                         _%tab182921%_
                         (let ((_g185877_ (&raw-table-count _%tab182921%_))
                               (_g185878_ '1))
                           (let ((_g185879_ (##fx+? _g185877_ _g185878_)))
                             (if _g185879_
                                 _g185879_
                                 (fx+ _g185877_ _g185878_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab182921%_
                           (let ((_g185881_ (&raw-table-free _%tab182921%_))
                                 (_g185882_ '1))
                             (let ((_g185883_ (##fx-? _g185881_ _g185882_)))
                               (if _g185883_
                                   _g185883_
                                   (fx- _g185881_ _g185882_)))))
                          (&raw-table-count-set!
                           _%tab182921%_
                           (let ((_g185885_ (&raw-table-count _%tab182921%_))
                                 (_g185886_ '1))
                             (let ((_g185887_ (##fx+? _g185885_ _g185886_)))
                               (if _g185887_
                                   _g185887_
                                   (fx+ _g185885_ _g185886_))))))))
                  (if (eq? _%k182952%_ (macro-deleted-obj))
                      (_%loop182942%_
                       (let ((_%next-probe182967%_
                              (fx+ _%start182938%_
                                   _%i182947%_
                                   (let ((_g185888_ _%i182947%_)
                                         (_g185889_ _%i182947%_))
                                     (let ((_g185890_
                                            (##fx*? _g185888_ _g185889_)))
                                       (if _g185890_
                                           _g185890_
                                           (fx* _g185888_ _g185889_)))))))
                         (fxmodulo _%next-probe182967%_ _%size182932%_))
                       (let ((_g185891_ _%i182947%_) (_g185892_ '1))
                         (let ((_g185893_ (##fx+? _g185891_ _g185892_)))
                           (if _g185893_ _g185893_ (fx+ _g185891_ _g185892_))))
                       (let ((_%$e182970%_ _%deleted182949%_))
                         (if _%$e182970%_ _%$e182970%_ _%probe182945%_)))
                      (if (eq? _%key182922%_ _%k182952%_)
                          (let ((_%value182974%_
                                 (_%immediate-table-update!182923%_
                                  (vector-ref
                                   _%table182926%_
                                   (let ((_g185894_ _%probe182945%_)
                                         (_g185895_ '1))
                                     (let ((_g185896_
                                            (##fx+? _g185894_ _g185895_)))
                                       (if _g185896_
                                           _g185896_
                                           (fx+ _g185894_ _g185895_))))))))
                            (vector-set!
                             _%table182926%_
                             _%probe182945%_
                             _%key182922%_)
                            (vector-set!
                             _%table182926%_
                             (let ((_g185897_ _%probe182945%_) (_g185898_ '1))
                               (let ((_g185899_ (##fx+? _g185897_ _g185898_)))
                                 (if _g185899_
                                     _g185899_
                                     (fx+ _g185897_ _g185898_))))
                             _%value182974%_))
                          (_%loop182942%_
                           (let ((_%next-probe182977%_
                                  (fx+ _%start182938%_
                                       _%i182947%_
                                       (let ((_g185900_ _%i182947%_)
                                             (_g185901_ _%i182947%_))
                                         (let ((_g185902_
                                                (##fx*? _g185900_ _g185901_)))
                                           (if _g185902_
                                               _g185902_
                                               (fx* _g185900_ _g185901_)))))))
                             (fxmodulo _%next-probe182977%_ _%size182932%_))
                           (let ((_g185903_ _%i182947%_) (_g185904_ '1))
                             (let ((_g185905_ (##fx+? _g185903_ _g185904_)))
                               (if _g185905_
                                   _g185905_
                                   (fx+ _g185903_ _g185904_))))
                           _%deleted182949%_))))))))))
  (define immediate-table-update!
    (lambda (_%tab182916%_
             _%key182917%_
             _%immediate-table-update!182918%_
             _%default182919%_)
      (if (##fx< (&raw-table-free _%tab182916%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab182916%_))
                  '4))
          (__raw-table-rehash! _%tab182916%_)
          '#!void)
      (__immediate-table-update!
       _%tab182916%_
       _%key182917%_
       _%immediate-table-update!182918%_
       _%default182919%_)))
  (define immediate-table-update!/lock
    (lambda (_%tab182885%_
             _%key182886%_
             _%immediate-table-update!182887%_
             _%default182888%_)
      (let ((_%lock182891%_ (&raw-table-lock _%tab182885%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again182896%_ ((_%spin182899%_ '0))
            (if (##fx= (##vector-cas! _%lock182891%_ '0 '1 '0) '0)
                (##vector-set! _%lock182891%_ '1 (current-thread))
                (if (##fx< _%spin182899%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again182896%_ (##fx+ _%spin182899%_ '1)))
                    (let ((_%owner182905%_ (##vector-ref _%lock182891%_ '1)))
                      (if (eq? _%owner182905%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner182905%_)
                              (let () (##thread-yield!) (_%again182896%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r182911%_
               (_%immediate-table-update!182887%_
                _%tab182885%_
                _%key182886%_
                _%immediate-table-update!182887%_
                _%default182888%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock182891%_ '1 '#f)
              (##vector-cas! _%lock182891%_ '0 '0 '1)))
          _%$r182911%_))))
  (define immediate-table-delete!
    (lambda (_%tab182842%_ _%key182843%_)
      (let ((_%table182845%_ (&raw-table-table _%tab182842%_))
            (_%seed182847%_ (&raw-table-seed _%tab182842%_)))
        (let* ((_%h182850%_
                (fxxor (immediate-hash _%key182843%_) _%seed182847%_))
               (_%size182853%_ (vector-length _%table182845%_))
               (_%entries182856%_ (##fxquotient _%size182853%_ '2))
               (_%start182859%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h182850%_ _%entries182856%_)
                 '1)))
          (let _%loop182863%_ ((_%probe182866%_ _%start182859%_)
                               (_%i182868%_ '1))
            (let ((_%k182871%_ (vector-ref _%table182845%_ _%probe182866%_)))
              (if (eq? _%k182871%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k182871%_ (macro-deleted-obj))
                      (_%loop182863%_
                       (let ((_%next-probe182876%_
                              (fx+ _%start182859%_
                                   _%i182868%_
                                   (let ((_g185908_ _%i182868%_)
                                         (_g185909_ _%i182868%_))
                                     (let ((_g185910_
                                            (##fx*? _g185908_ _g185909_)))
                                       (if _g185910_
                                           _g185910_
                                           (fx* _g185908_ _g185909_)))))))
                         (fxmodulo _%next-probe182876%_ _%size182853%_))
                       (let ((_g185911_ _%i182868%_) (_g185912_ '1))
                         (let ((_g185913_ (##fx+? _g185911_ _g185912_)))
                           (if _g185913_
                               _g185913_
                               (fx+ _g185911_ _g185912_)))))
                      (if (eq? _%key182843%_ _%k182871%_)
                          (let ()
                            (vector-set!
                             _%table182845%_
                             _%probe182866%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table182845%_
                             (let ((_g185914_ _%probe182866%_) (_g185915_ '1))
                               (let ((_g185916_ (##fx+? _g185914_ _g185915_)))
                                 (if _g185916_
                                     _g185916_
                                     (fx+ _g185914_ _g185915_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab182842%_
                             (let ((_g185918_ (&raw-table-count _%tab182842%_))
                                   (_g185919_ '1))
                               (let ((_g185920_ (##fx-? _g185918_ _g185919_)))
                                 (if _g185920_
                                     _g185920_
                                     (fx- _g185918_ _g185919_))))))
                          (_%loop182863%_
                           (let ((_%next-probe182882%_
                                  (fx+ _%start182859%_
                                       _%i182868%_
                                       (let ((_g185921_ _%i182868%_)
                                             (_g185922_ _%i182868%_))
                                         (let ((_g185923_
                                                (##fx*? _g185921_ _g185922_)))
                                           (if _g185923_
                                               _g185923_
                                               (fx* _g185921_ _g185922_)))))))
                             (fxmodulo _%next-probe182882%_ _%size182853%_))
                           (let ((_g185924_ _%i182868%_) (_g185925_ '1))
                             (let ((_g185926_ (##fx+? _g185924_ _g185925_)))
                               (if _g185926_
                                   _g185926_
                                   (fx+ _g185924_ _g185925_))))))))))))))
  (define immediate-table-delete!/lock
    (lambda (_%tab182812%_ _%key182814%_)
      (let ((_%lock182817%_ (&raw-table-lock _%tab182812%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again182822%_ ((_%spin182825%_ '0))
            (if (##fx= (##vector-cas! _%lock182817%_ '0 '1 '0) '0)
                (##vector-set! _%lock182817%_ '1 (current-thread))
                (if (##fx< _%spin182825%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again182822%_ (##fx+ _%spin182825%_ '1)))
                    (let ((_%owner182831%_ (##vector-ref _%lock182817%_ '1)))
                      (if (eq? _%owner182831%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner182831%_)
                              (let () (##thread-yield!) (_%again182822%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r182837%_
               (immediate-table-delete! _%tab182812%_ _%key182814%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock182817%_ '1 '#f)
              (##vector-cas! _%lock182817%_ '0 '0 '1)))
          _%$r182837%_))))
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
    (lambda (_%tab182810%_)
      (##unchecked-structure-ref
       _%tab182810%_
       '1
       __gc-table::t
       'gc-table-gcht)))
  (define &gc-table-immediate
    (lambda (_%tab182808%_)
      (##unchecked-structure-ref
       _%tab182808%_
       '2
       __gc-table::t
       'gc-table-immediate)))
  (define &gc-table-lock
    (lambda (_%tab182806%_)
      (##unchecked-structure-ref
       _%tab182806%_
       '3
       __gc-table::t
       'gc-table-lock)))
  (define &gc-table-gcht-set!
    (lambda (_%tab182803%_ _%val182804%_)
      (##unchecked-structure-set!
       _%tab182803%_
       _%val182804%_
       '1
       __gc-table::t
       'gc-table-gcht-set!)))
  (define &gc-table-immediate-set!
    (lambda (_%tab182800%_ _%val182801%_)
      (##unchecked-structure-set!
       _%tab182800%_
       _%val182801%_
       '2
       __gc-table::t
       'gc-table-immediate-set!)))
  (define &gc-table-lock-set!
    (lambda (_%tab182797%_ _%val182798%_)
      (##unchecked-structure-set!
       _%tab182797%_
       _%val182798%_
       '3
       __gc-table::t
       'gc-table-lock-set!)))
  (define make-gc-table__%
    (lambda (_%size-hint182761%_
             _%klass182762%_
             _%flags182763%_
             _%lock182764%_)
      (let ((_%gcht182766%_
             (__gc-table-new
              (if (fixnum? _%size-hint182761%_) _%size-hint182761%_ '16)
              _%flags182763%_)))
        (##structure _%klass182762%_ _%gcht182766%_ '#f _%lock182764%_))))
  (define make-gc-table__0
    (lambda (_%size-hint182771%_)
      (let* ((_%klass182773%_ __gc-table::t)
             (_%flags182775%_ '0)
             (_%lock182777%_ '#f))
        (make-gc-table__%
         _%size-hint182771%_
         _%klass182773%_
         _%flags182775%_
         _%lock182777%_))))
  (define make-gc-table__1
    (lambda (_%size-hint182779%_ _%klass182780%_)
      (let* ((_%flags182782%_ '0) (_%lock182784%_ '#f))
        (make-gc-table__%
         _%size-hint182779%_
         _%klass182780%_
         _%flags182782%_
         _%lock182784%_))))
  (define make-gc-table__2
    (lambda (_%size-hint182786%_ _%klass182787%_ _%flags182788%_)
      (let ((_%lock182790%_ '#f))
        (make-gc-table__%
         _%size-hint182786%_
         _%klass182787%_
         _%flags182788%_
         _%lock182790%_))))
  (define make-gc-table
    (lambda (_g185958_
             #!optional
             (_g185959_ '#!missing-argument)
             (_g185960_ '#!missing-argument)
             (_g185961_ '#!missing-argument))
      (cond ((##eq? _g185959_ '#!missing-argument)
             (make-gc-table__0 _g185958_))
            ((##eq? _g185960_ '#!missing-argument)
             (make-gc-table__1 _g185958_ _g185959_))
            ((##eq? _g185961_ '#!missing-argument)
             (make-gc-table__2 _g185958_ _g185959_ _g185960_))
            (else
             (make-gc-table__% _g185958_ _g185959_ _g185960_ _g185961_)))))
  (define make-gc-table/lock__%
    (lambda (_%size-hint182738%_ _%klass182739%_ _%flags182740%_)
      (make-gc-table__%
       _%size-hint182738%_
       _%klass182739%_
       _%flags182740%_
       (vector '0 '#f))))
  (define make-gc-table/lock__0
    (lambda (_%size-hint182745%_)
      (let* ((_%klass182747%_ __gc-table::t) (_%flags182749%_ '0))
        (make-gc-table/lock__%
         _%size-hint182745%_
         _%klass182747%_
         _%flags182749%_))))
  (define make-gc-table/lock__1
    (lambda (_%size-hint182751%_ _%klass182752%_)
      (let ((_%flags182754%_ '0))
        (make-gc-table/lock__%
         _%size-hint182751%_
         _%klass182752%_
         _%flags182754%_))))
  (define make-gc-table/lock
    (lambda (_g185962_
             #!optional
             (_g185963_ '#!missing-argument)
             (_g185964_ '#!missing-argument))
      (cond ((##eq? _g185963_ '#!missing-argument)
             (make-gc-table/lock__0 _g185962_))
            ((##eq? _g185964_ '#!missing-argument)
             (make-gc-table/lock__1 _g185962_ _g185963_))
            (else (make-gc-table/lock__% _g185962_ _g185963_ _g185964_)))))
  (define __gc-table-immediate
    (lambda (_%tab182729%_)
      (let ((_%$e182731%_ (&gc-table-immediate _%tab182729%_)))
        (if _%$e182731%_
            _%$e182731%_
            (let ((_%immediate182735%_ (make-immediate-table__% '#f '0)))
              (&gc-table-immediate-set! _%tab182729%_ _%immediate182735%_)
              _%immediate182735%_)))))
  (define __gc-table-new
    (lambda (_%size182719%_ _%flags182720%_)
      (let* ((_%flags182722%_
              (fxand _%flags182720%_
                     (fxnot (macro-gc-hash-table-flag-need-rehash))))
             (_%flags182724%_
              (fxior _%flags182722%_
                     (macro-gc-hash-table-flag-mem-alloc-keys)))
             (_%gcht182726%_
              (##gc-hash-table-allocate
               _%size182719%_
               _%flags182724%_
               __gc-table-loads)))
        _%gcht182726%_)))
  (define __gc-table-e
    (lambda (_%tab182714%_)
      (declare (not interrupts-enabled))
      (let ((_%gcht182717%_ (&gc-table-gcht _%tab182714%_)))
        (if (##fx= '0
                   (fxand (macro-gc-hash-table-flags _%gcht182717%_)
                          (macro-gc-hash-table-flag-need-rehash)))
            _%gcht182717%_
            (begin
              (__gc-table-rehash! _%tab182714%_)
              (&gc-table-gcht _%tab182714%_))))))
  (define __gc-table-rehash!
    (lambda (_%tab182705%_)
      (let* ((_%old-table182707%_ (&gc-table-gcht _%tab182705%_))
             (_%new-table182709%_
              (##gc-hash-table-resize! _%old-table182707%_ __gc-table-loads))
             (_%gcht182711%_
              (##gc-hash-table-rehash!
               _%old-table182707%_
               _%new-table182709%_)))
        (&gc-table-gcht-set! _%tab182705%_ _%gcht182711%_))))
  (define gc-table-ref
    (lambda (_%tab182689%_ _%key182690%_ _%default182691%_)
      (declare (not interrupts-enabled))
      (if (##mem-allocated? _%key182690%_)
          (let* ((_%gcht182695%_ (__gc-table-e _%tab182689%_))
                 (_%value182697%_
                  (##gc-hash-table-ref _%gcht182695%_ _%key182690%_)))
            (if (eq? _%value182697%_ (macro-unused-obj))
                _%default182691%_
                _%value182697%_))
          (let ((_%$e182699%_ (&gc-table-immediate _%tab182689%_)))
            (if _%$e182699%_
                (let ((_%immediate182702%_ _%$e182699%_))
                  (immediate-table-ref
                   _%immediate182702%_
                   _%key182690%_
                   _%default182691%_))
                _%default182691%_)))))
  (define gc-table-set!
    (lambda (_%tab182682%_ _%key182683%_ _%value182684%_)
      (declare (not interrupts-enabled))
      (if (##mem-allocated? _%key182683%_)
          (let ((_%gcht182687%_ (__gc-table-e _%tab182682%_)))
            (if (##gc-hash-table-set!
                 _%gcht182687%_
                 _%key182683%_
                 _%value182684%_)
                (begin
                  (__gc-table-rehash! _%tab182682%_)
                  (gc-table-set! _%tab182682%_ _%key182683%_ _%value182684%_))
                '#!void))
          (immediate-table-set!
           (__gc-table-immediate _%tab182682%_)
           _%key182683%_
           _%value182684%_))))
  (define gc-table-update!
    (lambda (_%tab182675%_ _%key182676%_ _%update182677%_ _%default182678%_)
      (if (##mem-allocated? _%key182676%_)
          (let ((_%value182680%_
                 (gc-table-ref _%tab182675%_ _%key182676%_ _%default182678%_)))
            (gc-table-set!
             _%tab182675%_
             _%key182676%_
             (_%update182677%_ _%value182680%_)))
          (immediate-table-update!
           (__gc-table-immediate _%tab182675%_)
           _%key182676%_
           _%update182677%_
           _%default182678%_))))
  (define gc-table-delete!
    (lambda (_%tab182663%_ _%key182664%_)
      (declare (not interrupts-enabled))
      (if (##mem-allocated? _%key182664%_)
          (let ((_%gcht182668%_ (__gc-table-e _%tab182663%_)))
            (if (##gc-hash-table-set!
                 _%gcht182668%_
                 _%key182664%_
                 (macro-absent-obj))
                (begin
                  (__gc-table-rehash! _%tab182663%_)
                  (gc-table-delete! _%tab182663%_ _%key182664%_))
                '#!void))
          (let ((_%$e182670%_ (&gc-table-immediate _%tab182663%_)))
            (if _%$e182670%_
                (let ((_%immediate182673%_ _%$e182670%_))
                  (immediate-table-delete! _%immediate182673%_ _%key182664%_))
                '#!void)))))
  (define gc-table-for-each
    (lambda (_%tab182652%_ _%proc182653%_)
      (declare (not interrupts-enabled))
      (begin
        (let ((_%gcht182656%_ (__gc-table-e _%tab182652%_)))
          (##gc-hash-table-for-each _%proc182653%_ _%gcht182656%_))
        (let ((_%$e182658%_ (&gc-table-immediate _%tab182652%_)))
          (if _%$e182658%_
              (let ((_%immediate182661%_ _%$e182658%_))
                (raw-table-for-each _%immediate182661%_ _%proc182653%_))
              '#!void)))))
  (define gc-table-new__%
    (lambda (_%tab182639%_ _%size-hint182640%_)
      (make-gc-table__%
       (if (eq? _%size-hint182640%_ '#t)
           (macro-gc-hash-table-count (__gc-table-e _%tab182639%_))
           _%size-hint182640%_)
       (##structure-type _%tab182639%_)
       (macro-gc-hash-table-flags (&gc-table-gcht _%tab182639%_))
       (if (&gc-table-lock _%tab182639%_) '#t '#f))))
  (define gc-table-new__0
    (lambda (_%tab182645%_)
      (let ((_%size-hint182647%_ '#f))
        (gc-table-new__% _%tab182645%_ _%size-hint182647%_))))
  (define gc-table-new
    (lambda (_g185965_ #!optional (_g185966_ '#!missing-argument))
      (cond ((##eq? _g185966_ '#!missing-argument) (gc-table-new__0 _g185965_))
            (else (gc-table-new__% _g185965_ _g185966_)))))
  (define gc-table-clear!
    (lambda (_%tab182631%_)
      (let* ((_%gcht182633%_ (__gc-table-e _%tab182631%_))
             (_%new-table182635%_
              (__gc-table-new '16 (macro-gc-hash-table-flags _%gcht182633%_))))
        (&gc-table-gcht-set! _%tab182631%_ _%new-table182635%_)
        (&gc-table-immediate-set! _%tab182631%_ '#f))))
  (define gc-table-length
    (lambda (_%tab182623%_)
      (let ((_%gcht182625%_ (__gc-table-e _%tab182623%_)))
        (fx+ (macro-gc-hash-table-count _%gcht182625%_)
             (let ((_%$e182627%_ (&gc-table-immediate _%tab182623%_)))
               (if _%$e182627%_ (&raw-table-count _%$e182627%_) '0))))))
  (define gc-table-ref/lock
    (lambda (_%tab182597%_ _%key182598%_ _%default182599%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182603%_ ((_%spin182606%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182597%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182597%_)
               '1
               (current-thread))
              (if (##fx< _%spin182606%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182603%_ (##fx+ _%spin182606%_ '1)))
                  (let ((_%owner182612%_
                         (##vector-ref (&gc-table-lock _%tab182597%_) '1)))
                    (if (eq? _%owner182612%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182612%_)
                            (let () (##thread-yield!) (_%again182603%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182618%_
             (gc-table-ref _%tab182597%_ _%key182598%_ _%default182599%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182597%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182597%_) '0 '0 '1)))
        _%$r182618%_)))
  (define gc-table-set/lock!
    (lambda (_%tab182571%_ _%key182572%_ _%value182573%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182577%_ ((_%spin182580%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182571%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182571%_)
               '1
               (current-thread))
              (if (##fx< _%spin182580%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182577%_ (##fx+ _%spin182580%_ '1)))
                  (let ((_%owner182586%_
                         (##vector-ref (&gc-table-lock _%tab182571%_) '1)))
                    (if (eq? _%owner182586%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182586%_)
                            (let () (##thread-yield!) (_%again182577%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182592%_
             (gc-table-set! _%tab182571%_ _%key182572%_ _%value182573%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182571%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182571%_) '0 '0 '1)))
        _%$r182592%_)))
  (define gc-table-update!/lock
    (lambda (_%tab182544%_ _%key182545%_ _%update182546%_ _%default182547%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182551%_ ((_%spin182554%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182544%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182544%_)
               '1
               (current-thread))
              (if (##fx< _%spin182554%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182551%_ (##fx+ _%spin182554%_ '1)))
                  (let ((_%owner182560%_
                         (##vector-ref (&gc-table-lock _%tab182544%_) '1)))
                    (if (eq? _%owner182560%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182560%_)
                            (let () (##thread-yield!) (_%again182551%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182566%_
             (gc-table-update!
              _%tab182544%_
              _%key182545%_
              _%update182546%_
              _%default182547%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182544%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182544%_) '0 '0 '1)))
        _%$r182566%_)))
  (define gc-table-delete!/lock
    (lambda (_%tab182519%_ _%key182520%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182524%_ ((_%spin182527%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182519%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182519%_)
               '1
               (current-thread))
              (if (##fx< _%spin182527%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182524%_ (##fx+ _%spin182527%_ '1)))
                  (let ((_%owner182533%_
                         (##vector-ref (&gc-table-lock _%tab182519%_) '1)))
                    (if (eq? _%owner182533%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182533%_)
                            (let () (##thread-yield!) (_%again182524%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182539%_ (gc-table-delete! _%tab182519%_ _%key182520%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182519%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182519%_) '0 '0 '1)))
        _%$r182539%_)))
  (define gc-table-for-each/lock
    (lambda (_%tab182494%_ _%proc182495%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182499%_ ((_%spin182502%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182494%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182494%_)
               '1
               (current-thread))
              (if (##fx< _%spin182502%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182499%_ (##fx+ _%spin182502%_ '1)))
                  (let ((_%owner182508%_
                         (##vector-ref (&gc-table-lock _%tab182494%_) '1)))
                    (if (eq? _%owner182508%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182508%_)
                            (let () (##thread-yield!) (_%again182499%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182514%_ (gc-table-for-each _%tab182494%_ _%proc182495%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182494%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182494%_) '0 '0 '1)))
        _%$r182514%_)))
  (define table-new__%
    (lambda (_%tab182468%_ _%size-hint182469%_)
      (if (table? _%tab182468%_)
          '#!void
          (error '"table-new: expected table" _%tab182468%_))
      (letrec* ((_%loads182471%_ (macro-table-loads _%tab182468%_)))
        (make-table
         'size:
         (let ((_%$e182475%_ _%size-hint182469%_))
           (if _%$e182475%_ _%$e182475%_ '16))
         'init:
         (macro-table-init _%tab182468%_)
         'weak-keys:
         (##fx< '0
                (fxand (macro-table-flags _%tab182468%_)
                       (macro-gc-hash-table-flag-weak-keys)))
         'weak-values:
         (##fx< '0
                (fxand (macro-table-flags _%tab182468%_)
                       (macro-gc-hash-table-flag-weak-vals)))
         'test:
         (let ((_%$e182478%_ (macro-table-test _%tab182468%_)))
           (if _%$e182478%_ _%$e182478%_ eq?))
         'hash:
         (let ((_%$e182481%_ (macro-table-hash _%tab182468%_)))
           (if _%$e182481%_ _%$e182481%_ eq?-hash))
         'min-load:
         (##f64vector-ref _%loads182471%_ '0)
         'max-load:
         (##f64vector-ref _%loads182471%_ '2)))))
  (define table-new__0
    (lambda (_%tab182487%_)
      (let ((_%size-hint182489%_ '#f))
        (table-new__% _%tab182487%_ _%size-hint182489%_))))
  (define table-new
    (lambda (_g185967_ #!optional (_g185968_ '#!missing-argument))
      (cond ((##eq? _g185968_ '#!missing-argument) (table-new__0 _g185967_))
            (else (table-new__% _g185967_ _g185968_)))))
  (define gc-table-copy
    (lambda (_%tab182460%_)
      (let ((_%result182462%_ (gc-table-new__% _%tab182460%_ '#t)))
        (gc-table-for-each
         _%tab182460%_
         (lambda (_%k182464%_ _%v182465%_)
           (gc-table-set! _%result182462%_ _%k182464%_ _%v182465%_)))
        _%result182462%_)))
  (define gc-table-copy/lock
    (lambda (_%tab182436%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182440%_ ((_%spin182443%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182436%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182436%_)
               '1
               (current-thread))
              (if (##fx< _%spin182443%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182440%_ (##fx+ _%spin182443%_ '1)))
                  (let ((_%owner182449%_
                         (##vector-ref (&gc-table-lock _%tab182436%_) '1)))
                    (if (eq? _%owner182449%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182449%_)
                            (let () (##thread-yield!) (_%again182440%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182455%_ (gc-table-copy _%tab182436%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182436%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182436%_) '0 '0 '1)))
        _%$r182455%_)))
  (define gc-table-clear!/lock
    (lambda (_%tab182412%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182416%_ ((_%spin182419%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182412%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182412%_)
               '1
               (current-thread))
              (if (##fx< _%spin182419%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182416%_ (##fx+ _%spin182419%_ '1)))
                  (let ((_%owner182425%_
                         (##vector-ref (&gc-table-lock _%tab182412%_) '1)))
                    (if (eq? _%owner182425%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182425%_)
                            (let () (##thread-yield!) (_%again182416%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182431%_ (gc-table-clear! _%tab182412%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182412%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182412%_) '0 '0 '1)))
        _%$r182431%_)))
  (define gc-table-length/lock
    (lambda (_%tab182388%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again182392%_ ((_%spin182395%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab182388%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab182388%_)
               '1
               (current-thread))
              (if (##fx< _%spin182395%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again182392%_ (##fx+ _%spin182395%_ '1)))
                  (let ((_%owner182401%_
                         (##vector-ref (&gc-table-lock _%tab182388%_) '1)))
                    (if (eq? _%owner182401%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner182401%_)
                            (let () (##thread-yield!) (_%again182392%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r182407%_ (gc-table-length _%tab182388%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab182388%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab182388%_) '0 '0 '1)))
        _%$r182407%_)))
  (define __object-eq-hash-lock (vector '0 '#f))
  (define __object-eq-hash-next '0)
  (define __object-eq-hash
    (make-gc-table__2
     '1024
     __gc-table::t
     (macro-gc-hash-table-flag-weak-keys)))
  (define __object->eq-hash
    (lambda (_%obj182354%_)
      (declare (not interrupts-enabled))
      (let ((_%val182357%_ (gc-table-ref __object-eq-hash _%obj182354%_ '#f)))
        (if _%val182357%_
            _%val182357%_
            (begin
              (let ()
                (declare (not interrupts-enabled))
                (let _%again182361%_ ((_%spin182364%_ '0))
                  (if (##fx= (##vector-cas! __object-eq-hash-lock '0 '1 '0) '0)
                      (##vector-set! __object-eq-hash-lock '1 (current-thread))
                      (if (##fx< _%spin182364%_ '10)
                          (let ()
                            (##thread-yield!)
                            (_%again182361%_ (##fx+ _%spin182364%_ '1)))
                          (let ((_%owner182370%_
                                 (##vector-ref __object-eq-hash-lock '1)))
                            (if (eq? _%owner182370%_ (macro-current-thread))
                                (##thread-deadlock-action!)
                                (if (macro-thread-end-condvar _%owner182370%_)
                                    (let ()
                                      (##thread-yield!)
                                      (_%again182361%_ '0))
                                    (##thread-deadlock-action!))))))))
              (let ((_%$r182383%_
                     (let ((_%val182376%_
                            (gc-table-ref __object-eq-hash _%obj182354%_ '#f)))
                       (if _%val182376%_
                           _%val182376%_
                           (let ((_%h182378%_
                                  (fxand __object-eq-hash-next
                                         (macro-max-fixnum32))))
                             (set! __object-eq-hash-next
                                   (let ((_%$e182380%_
                                          (##fx+? __object-eq-hash-next '1)))
                                     (if _%$e182380%_ _%$e182380%_ '0)))
                             (gc-table-set!
                              __object-eq-hash
                              _%obj182354%_
                              _%h182378%_)
                             _%h182378%_)))))
                (let ()
                  (declare (not interrupts-enabled))
                  (begin
                    (##vector-set! __object-eq-hash-lock '1 '#f)
                    (##vector-cas! __object-eq-hash-lock '0 '0 '1)))
                _%$r182383%_)))))))
