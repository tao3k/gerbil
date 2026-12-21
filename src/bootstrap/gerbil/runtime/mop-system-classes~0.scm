(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare
    (not optimize-dead-definitions
         builtin::t
         subtyped::t
         structure::t
         immediate::t
         special::t
         atom::t
         char::t
         boolean::t
         true::t
         false::t
         eof::t
         void::t
         unbound::t
         unbound2::t
         dssl-token::t
         optional::t
         rest::t
         key::t
         number::t
         real::t
         integer::t
         fixnum::t
         bignum::t
         ratnum::t
         flonum::t
         stflonum::t
         haflonum::t
         cpxnum::t
         symbolic::t
         symbol::t
         keyword::t
         pair::t
         null::t
         sequence::t
         vector::t
         string::t
         hvector::t
         u8vector::t
         s8vector::t
         u16vector::t
         s16vector::t
         u32vector::t
         s32vector::t
         u64vector::t
         s64vector::t
         f32vector::t
         f64vector::t
         values::t
         box::t
         frame::t
         continuation::t
         promise::t
         weak::t
         foreign::t
         procedure::t
         return::t))
  (define builtin::t
    (let ((__tmp200496 (cons t::t '())))
      (##fast-call __make-system-class 'builtin __tmp200496 '())))
  (define subtyped::t
    (let ((__tmp200497 (cons builtin::t '())))
      (##fast-call __make-system-class 'subtyped __tmp200497 '())))
  (define structure::t
    (let ((__tmp200498 (cons subtyped::t '())))
      (##fast-call __make-system-class 'structure __tmp200498 '())))
  (define immediate::t
    (let ((__tmp200499 (cons builtin::t '())))
      (##fast-call
       __make-system-class
       'immediate
       __tmp200499
       '((acyclic: . #t)))))
  (define special::t
    (let ((__tmp200500 (cons immediate::t '())))
      (##fast-call
       __make-system-class
       'special
       __tmp200500
       '((acyclic: . #t)))))
  (define atom::t
    (let ((__tmp200501 (cons special::t '())))
      (##fast-call __make-system-class 'atom __tmp200501 '((acyclic: . #t)))))
  (define char::t
    (let ((__tmp200502 (cons special::t '())))
      (##fast-call __make-system-class 'char __tmp200502 '((acyclic: . #t)))))
  (define boolean::t
    (let ((__tmp200503 (cons special::t '())))
      (##fast-call
       __make-system-class
       'boolean
       __tmp200503
       '((acyclic: . #t)))))
  (define true::t
    (let ((__tmp200504 (cons boolean::t (cons atom::t '()))))
      (##fast-call __make-system-class 'true __tmp200504 '((acyclic: . #t)))))
  (define false::t
    (let ((__tmp200505 (cons boolean::t (cons atom::t '()))))
      (##fast-call __make-system-class 'false __tmp200505 '((acyclic: . #t)))))
  (define eof::t
    (let ((__tmp200506 (cons atom::t '())))
      (##fast-call __make-system-class 'eof __tmp200506 '((acyclic: . #t)))))
  (define void::t
    (let ((__tmp200507 (cons atom::t '())))
      (##fast-call __make-system-class 'void __tmp200507 '((acyclic: . #t)))))
  (define unbound::t
    (let ((__tmp200508 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unbound
       __tmp200508
       '((acyclic: . #t)))))
  (define unbound2::t
    (let ((__tmp200509 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unbound2
       __tmp200509
       '((acyclic: . #t)))))
  (define unused::t
    (let ((__tmp200510 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unused
       __tmp200510
       '((acyclic: . #t)))))
  (define deleted::t
    (let ((__tmp200511 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'deleted
       __tmp200511
       '((acyclic: . #t)))))
  (define absent::t
    (let ((__tmp200512 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'absent
       __tmp200512
       '((acyclic: . #t)))))
  (define dssl-token::t
    (let ((__tmp200513 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'dssl-token
       __tmp200513
       '((acyclic: . #t)))))
  (define optional::t
    (let ((__tmp200514 (cons dssl-token::t '())))
      (##fast-call
       __make-system-class
       'optional
       __tmp200514
       '((acyclic: . #t)))))
  (define rest::t
    (let ((__tmp200515 (cons dssl-token::t '())))
      (##fast-call __make-system-class 'rest __tmp200515 '((acyclic: . #t)))))
  (define key::t
    (let ((__tmp200516 (cons dssl-token::t '())))
      (##fast-call __make-system-class 'key __tmp200516 '((acyclic: . #t)))))
  (define unknown::t
    (let ((__tmp200517 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unknown
       __tmp200517
       '((acyclic: . #t)))))
  (define number::t
    (let ((__tmp200518 (cons builtin::t '())))
      (##fast-call
       __make-system-class
       'number
       __tmp200518
       '((acyclic: . #t)))))
  (define real::t
    (let ((__tmp200519 (cons number::t '())))
      (##fast-call __make-system-class 'real __tmp200519 '((acyclic: . #t)))))
  (define integer::t
    (let ((__tmp200520 (cons real::t '())))
      (##fast-call
       __make-system-class
       'integer
       __tmp200520
       '((acyclic: . #t)))))
  (define fixnum::t
    (let ((__tmp200521 (cons integer::t (cons immediate::t '()))))
      (##fast-call
       __make-system-class
       'fixnum
       __tmp200521
       '((acyclic: . #t)))))
  (define bignum::t
    (let ((__tmp200522 (cons integer::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'bignum
       __tmp200522
       '((acyclic: . #t)))))
  (define ratnum::t
    (let ((__tmp200523 (cons real::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'ratnum
       __tmp200523
       '((acyclic: . #t)))))
  (define flonum::t
    (let ((__tmp200524 (cons real::t '())))
      (##fast-call
       __make-system-class
       'flonum
       __tmp200524
       '((acyclic: . #t)))))
  (define stflonum::t
    (let ((__tmp200525 (cons flonum::t (cons immediate::t '()))))
      (##fast-call
       __make-system-class
       'stflonum
       __tmp200525
       '((acyclic: . #t)))))
  (define haflonum::t
    (let ((__tmp200526 (cons flonum::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'haflonum
       __tmp200526
       '((acyclic: . #t)))))
  (define cpxnum::t
    (let ((__tmp200527 (cons number::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'cpxnum
       __tmp200527
       '((acyclic: . #t)))))
  (define symbolic::t
    (let ((__tmp200528 (cons subtyped::t '())))
      (##fast-call
       __make-system-class
       'symbolic
       __tmp200528
       '((acyclic: . #t)))))
  (define symbol::t
    (let ((__tmp200529 (cons symbolic::t '())))
      (##fast-call
       __make-system-class
       'symbol
       __tmp200529
       '((acyclic: . #t)))))
  (define keyword::t
    (let ((__tmp200530 (cons symbolic::t '())))
      (##fast-call
       __make-system-class
       'keyword
       __tmp200530
       '((acyclic: . #t)))))
  (define pair::t
    (let ((__tmp200531 (cons subtyped::t '())))
      (##fast-call __make-system-class 'pair __tmp200531 '())))
  (define null::t
    (let ((__tmp200532 (cons atom::t '())))
      (##fast-call __make-system-class 'null __tmp200532 '((acyclic: . #t)))))
  (define sequence::t
    (let ((__tmp200533 (cons subtyped::t '())))
      (##fast-call __make-system-class 'sequence __tmp200533 '())))
  (define vector::t
    (let ((__tmp200534 (cons sequence::t '())))
      (##fast-call __make-system-class 'vector __tmp200534 '())))
  (define string::t
    (let ((__tmp200535 (cons sequence::t '())))
      (##fast-call
       __make-system-class
       'string
       __tmp200535
       '((acyclic: . #t)))))
  (define hvector::t
    (let ((__tmp200536 (cons sequence::t '())))
      (##fast-call
       __make-system-class
       'hvector
       __tmp200536
       '((acyclic: . #t)))))
  (define u8vector::t
    (let ((__tmp200537 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u8vector
       __tmp200537
       '((acyclic: . #t)))))
  (define s8vector::t
    (let ((__tmp200538 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's8vector
       __tmp200538
       '((acyclic: . #t)))))
  (define u16vector::t
    (let ((__tmp200539 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u16vector
       __tmp200539
       '((acyclic: . #t)))))
  (define s16vector::t
    (let ((__tmp200540 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's16vector
       __tmp200540
       '((acyclic: . #t)))))
  (define u32vector::t
    (let ((__tmp200541 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u32vector
       __tmp200541
       '((acyclic: . #t)))))
  (define s32vector::t
    (let ((__tmp200542 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's32vector
       __tmp200542
       '((acyclic: . #t)))))
  (define u64vector::t
    (let ((__tmp200543 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u64vector
       __tmp200543
       '((acyclic: . #t)))))
  (define s64vector::t
    (let ((__tmp200544 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's64vector
       __tmp200544
       '((acyclic: . #t)))))
  (define f32vector::t
    (let ((__tmp200545 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'f32vector
       __tmp200545
       '((acyclic: . #t)))))
  (define f64vector::t
    (let ((__tmp200546 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'f64vector
       __tmp200546
       '((acyclic: . #t)))))
  (define hunk::t
    (let ((__tmp200547 (cons subtyped::t '())))
      (##fast-call __make-system-class 'hunk __tmp200547 '())))
  (define values::t
    (let ((__tmp200548 (cons hunk::t (cons sequence::t '()))))
      (##fast-call __make-system-class 'values __tmp200548 '())))
  (define box::t
    (let ((__tmp200549 (cons hunk::t '())))
      (##fast-call __make-system-class 'box __tmp200549 '())))
  (define frame::t
    (let ((__tmp200550 (cons subtyped::t '())))
      (##fast-call __make-system-class 'frame __tmp200550 '())))
  (define continuation::t
    (let ((__tmp200551 (cons subtyped::t '())))
      (##fast-call __make-system-class 'continuation __tmp200551 '())))
  (define promise::t
    (let ((__tmp200552 (cons subtyped::t '())))
      (##fast-call __make-system-class 'promise __tmp200552 '())))
  (define weak::t
    (let ((__tmp200553 (cons subtyped::t '())))
      (##fast-call __make-system-class 'weak __tmp200553 '())))
  (define foreign::t
    (let ((__tmp200554 (cons subtyped::t '())))
      (##fast-call
       __make-system-class
       'foreign
       __tmp200554
       '((acyclic: . #t)))))
  (define procedure::t
    (let ((__tmp200555 (cons subtyped::t '())))
      (##fast-call __make-system-class 'procedure __tmp200555 '())))
  (define return::t
    (let ((__tmp200556 (cons subtyped::t '())))
      (##fast-call __make-system-class 'return __tmp200556 '())))
  (define time::t
    (let ((__tmp200557 (macro-type-time)))
      (##fast-call __shadow-class__% __tmp200557 '((acyclic: . #t)))))
  (define thread::t
    (let ((__tmp200558 (macro-type-thread)))
      (##fast-call __shadow-class__% __tmp200558 '())))
  (define thread-group::t
    (let ((__tmp200559 (macro-type-tgroup)))
      (##fast-call __shadow-class__% __tmp200559 '())))
  (define mutex::t
    (let ((__tmp200560 (macro-type-mutex)))
      (##fast-call __shadow-class__% __tmp200560 '())))
  (define condvar::t
    (let ((__tmp200561 (macro-type-condvar)))
      (##fast-call __shadow-class__% __tmp200561 '())))
  (define port::t
    (let ((__tmp200562 (macro-type-port)))
      (##fast-call __shadow-class__% __tmp200562 '())))
  (define object-port::t
    (let ((__tmp200563 (macro-type-object-port)))
      (##fast-call __shadow-class__% __tmp200563 '())))
  (define character-port::t
    (let ((__tmp200564 (macro-type-character-port)))
      (##fast-call __shadow-class__% __tmp200564 '())))
  (define byte-port::t
    (let ((__tmp200565 (macro-type-byte-port)))
      (##fast-call __shadow-class__% __tmp200565 '())))
  (define device-port::t
    (let ((__tmp200566 (macro-type-device-port)))
      (##fast-call __shadow-class__% __tmp200566 '())))
  (define vector-port::t
    (let ((__tmp200567 (macro-type-vector-port)))
      (##fast-call __shadow-class__% __tmp200567 '())))
  (define string-port::t
    (let ((__tmp200568 (macro-type-string-port)))
      (##fast-call __shadow-class__% __tmp200568 '())))
  (define u8vector-port::t
    (let ((__tmp200569 (macro-type-u8vector-port)))
      (##fast-call __shadow-class__% __tmp200569 '())))
  (define raw-device-port::t
    (let ((__tmp200570 (macro-type-raw-device-port)))
      (##fast-call __shadow-class__% __tmp200570 '())))
  (define tcp-server-port::t
    (let ((__tmp200571 (macro-type-tcp-server-port)))
      (##fast-call __shadow-class__% __tmp200571 '())))
  (define udp-port::t
    (let ((__tmp200572 (macro-type-udp-port)))
      (##fast-call __shadow-class__% __tmp200572 '())))
  (define directory-port::t
    (let ((__tmp200573 (macro-type-directory-port)))
      (##fast-call __shadow-class__% __tmp200573 '())))
  (define event-queue-port::t
    (let ((__tmp200574 (macro-type-event-queue-port)))
      (##fast-call __shadow-class__% __tmp200574 '())))
  (define table::t
    (let ((__tmp200575 (macro-type-table)))
      (##fast-call __shadow-class__% __tmp200575 '())))
  (define readenv::t
    (let ((__tmp200576 (macro-type-readenv)))
      (##fast-call __shadow-class__% __tmp200576 '())))
  (define writeenv::t
    (let ((__tmp200577 (macro-type-writeenv)))
      (##fast-call __shadow-class__% __tmp200577 '())))
  (define readtable::t
    (let ((__tmp200578 (macro-type-readtable)))
      (##fast-call __shadow-class__% __tmp200578 '())))
  (define processor::t
    (let ((__tmp200579 (macro-type-processor)))
      (##fast-call __shadow-class__% __tmp200579 '())))
  (define vm::t
    (let ((__tmp200580 (macro-type-vm)))
      (##fast-call __shadow-class__% __tmp200580 '())))
  (define file-info::t
    (let ((__tmp200581 (macro-type-file-info)))
      (##fast-call __shadow-class__% __tmp200581 '((acyclic: . #t)))))
  (define socket-info::t
    (let ((__tmp200582 (macro-type-socket-info)))
      (##fast-call __shadow-class__% __tmp200582 '((acyclic: . #t)))))
  (define address-info::t
    (let ((__tmp200583 (macro-type-address-info)))
      (##fast-call __shadow-class__% __tmp200583 '((acyclic: . #t)))))
  (define builtin-object?
    (lambda (_%obj200492%_)
      (let ((_%$e200494%_ (not (##structure? _%obj200492%_))))
        (if _%$e200494%_
            _%$e200494%_
            (not (##structure-instance-of?
                  (##structure-type _%obj200492%_)
                  'class))))))
  (define builtin-subtyped?
    (lambda (_%obj200489%_)
      (if (##mem-allocated? _%obj200489%_)
          (builtin-object? _%obj200489%_)
          '#f)))
  (define builtin-structure?
    (lambda (_%obj200487%_)
      (if (##structure? _%obj200487%_)
          (not (##structure-instance-of?
                (##structure-type _%obj200487%_)
                'class))
          '#f)))
  (define atom?
    (lambda (_%obj200484%_)
      (if (##special? _%obj200484%_)
          (##fx< (##type-cast _%obj200484%_ '0) '0)
          '#f)))
  (define special-object? (lambda (_%obj200481%_) (##special? _%obj200481%_)))
  (define unbound-object?
    (lambda (_%obj200479%_) (eq? _%obj200479%_ '#!unbound)))
  (define unbound2-object?
    (lambda (_%obj200477%_) (eq? _%obj200477%_ '#!unbound2)))
  (define unused-object?
    (lambda (_%obj200475%_) (eq? _%obj200475%_ (macro-unused-obj))))
  (define deleted-object?
    (lambda (_%obj200473%_) (eq? _%obj200473%_ (macro-deleted-obj))))
  (define absent-object?
    (lambda (_%obj200471%_) (eq? _%obj200471%_ (macro-absent-obj))))
  (define dssl-token?
    (lambda (_%obj200463%_)
      (let ((_%$e200465%_ (eq? _%obj200463%_ '#!key)))
        (if _%$e200465%_
            _%$e200465%_
            (let ((_%$e200468%_ (eq? _%obj200463%_ '#!optional)))
              (if _%$e200468%_ _%$e200468%_ (eq? _%obj200463%_ '#!rest)))))))
  (define dssl-key? (lambda (_%obj200461%_) (eq? _%obj200461%_ '#!key)))
  (define dssl-optional?
    (lambda (_%obj200459%_) (eq? _%obj200459%_ '#!optional)))
  (define dssl-rest? (lambda (_%obj200457%_) (eq? _%obj200457%_ '#!rest)))
  (define stflonum?
    (lambda (_%obj200454%_)
      (if (##mem-allocated? _%obj200454%_) '#f (flonum? _%obj200454%_))))
  (define haflonum?
    (lambda (_%obj200451%_)
      (if (##mem-allocated? _%obj200451%_) (flonum? _%obj200451%_) '#f)))
  (define __subtyped-class-sequence
    (let ((_%vec200448%_ (##make-vector '32 '#f)))
      (vector-set! _%vec200448%_ (macro-subtype-boxvalues) '#t)
      (vector-set! _%vec200448%_ (macro-subtype-vector) '#t)
      (vector-set! _%vec200448%_ (macro-subtype-string) '#t)
      (vector-set! _%vec200448%_ (macro-subtype-s8vector) '#t)
      (vector-set! _%vec200448%_ (macro-subtype-u8vector) '#t)
      (vector-set! _%vec200448%_ (macro-subtype-s16vector) '#t)
      (vector-set! _%vec200448%_ (macro-subtype-u16vector) '#t)
      (vector-set! _%vec200448%_ (macro-subtype-s32vector) '#t)
      (vector-set! _%vec200448%_ (macro-subtype-u32vector) '#t)
      (vector-set! _%vec200448%_ (macro-subtype-f32vector) '#t)
      (vector-set! _%vec200448%_ (macro-subtype-s64vector) '#t)
      (vector-set! _%vec200448%_ (macro-subtype-u64vector) '#t)
      (vector-set! _%vec200448%_ (macro-subtype-f64vector) '#t)
      _%vec200448%_))
  (define sequence?
    (lambda (_%obj200445%_)
      (if (##subtyped? _%obj200445%_)
          (##vector-ref __subtyped-class-sequence (##subtype _%obj200445%_))
          (##vector? _%obj200445%_))))
  (define __subtyped-class-hvector
    (let ((_%vec200442%_ (##make-vector '32 '#f)))
      (vector-set! _%vec200442%_ (macro-subtype-s8vector) '#t)
      (vector-set! _%vec200442%_ (macro-subtype-u8vector) '#t)
      (vector-set! _%vec200442%_ (macro-subtype-s16vector) '#t)
      (vector-set! _%vec200442%_ (macro-subtype-u16vector) '#t)
      (vector-set! _%vec200442%_ (macro-subtype-s32vector) '#t)
      (vector-set! _%vec200442%_ (macro-subtype-u32vector) '#t)
      (vector-set! _%vec200442%_ (macro-subtype-f32vector) '#t)
      (vector-set! _%vec200442%_ (macro-subtype-s64vector) '#t)
      (vector-set! _%vec200442%_ (macro-subtype-u64vector) '#t)
      (vector-set! _%vec200442%_ (macro-subtype-f64vector) '#t)
      _%vec200442%_))
  (define hvector?
    (lambda (_%obj200439%_)
      (if (##subtyped? _%obj200439%_)
          (##vector-ref __subtyped-class-hvector (##subtype _%obj200439%_))
          '#f)))
  (define weak?
    (lambda (_%obj200436%_)
      (if (##subtyped? _%obj200436%_)
          (eq? (##subtype _%obj200436%_) (macro-subtype-weak))
          '#f)))
  (define object-port?
    (lambda (_%obj200434%_)
      (##structure-instance-of?
       _%obj200434%_
       (##type-id (macro-type-object-port)))))
  (define character-port?
    (lambda (_%obj200432%_)
      (##structure-instance-of?
       _%obj200432%_
       (##type-id (macro-type-character-port)))))
  (define byte-port?
    (lambda (_%obj200430%_)
      (##structure-instance-of?
       _%obj200430%_
       (##type-id (macro-type-byte-port)))))
  (define device-port?
    (lambda (_%obj200428%_)
      (##structure-instance-of?
       _%obj200428%_
       (##type-id (macro-type-device-port)))))
  (define vector-port?
    (lambda (_%obj200426%_)
      (##structure-instance-of?
       _%obj200426%_
       (##type-id (macro-type-vector-port)))))
  (define string-port?
    (lambda (_%obj200424%_)
      (##structure-instance-of?
       _%obj200424%_
       (##type-id (macro-type-string-port)))))
  (define u8vector-port?
    (lambda (_%obj200422%_)
      (##structure-instance-of?
       _%obj200422%_
       (##type-id (macro-type-u8vector-port)))))
  (define raw-device-port?
    (lambda (_%obj200420%_)
      (##structure-instance-of?
       _%obj200420%_
       (##type-id (macro-type-raw-device-port)))))
  (define tcp-server-port?
    (lambda (_%obj200418%_)
      (##structure-instance-of?
       _%obj200418%_
       (##type-id (macro-type-tcp-server-port)))))
  (define udp-port?
    (lambda (_%obj200416%_)
      (##structure-instance-of?
       _%obj200416%_
       (##type-id (macro-type-udp-port)))))
  (define directory-port?
    (lambda (_%obj200414%_)
      (##structure-instance-of?
       _%obj200414%_
       (##type-id (macro-type-directory-port)))))
  (define event-queue-port?
    (lambda (_%obj200412%_)
      (##structure-instance-of?
       _%obj200412%_
       (##type-id (macro-type-event-queue-port)))))
  (define readenv?
    (lambda (_%obj200410%_)
      (##structure-instance-of?
       _%obj200410%_
       (##type-id (macro-type-readenv)))))
  (define writeenv?
    (lambda (_%obj200408%_)
      (##structure-instance-of?
       _%obj200408%_
       (##type-id (macro-type-writeenv)))))
  (define vm?
    (lambda (_%obj200406%_)
      (##structure-instance-of? _%obj200406%_ (##type-id (macro-type-vm))))))
