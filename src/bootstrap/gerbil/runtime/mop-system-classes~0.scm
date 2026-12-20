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
    (let ((__tmp200245 (cons t::t '())))
      (##fast-call __make-system-class 'builtin __tmp200245 '())))
  (define subtyped::t
    (let ((__tmp200246 (cons builtin::t '())))
      (##fast-call __make-system-class 'subtyped __tmp200246 '())))
  (define structure::t
    (let ((__tmp200247 (cons subtyped::t '())))
      (##fast-call __make-system-class 'structure __tmp200247 '())))
  (define immediate::t
    (let ((__tmp200248 (cons builtin::t '())))
      (##fast-call
       __make-system-class
       'immediate
       __tmp200248
       '((acyclic: . #t)))))
  (define special::t
    (let ((__tmp200249 (cons immediate::t '())))
      (##fast-call
       __make-system-class
       'special
       __tmp200249
       '((acyclic: . #t)))))
  (define atom::t
    (let ((__tmp200250 (cons special::t '())))
      (##fast-call __make-system-class 'atom __tmp200250 '((acyclic: . #t)))))
  (define char::t
    (let ((__tmp200251 (cons special::t '())))
      (##fast-call __make-system-class 'char __tmp200251 '((acyclic: . #t)))))
  (define boolean::t
    (let ((__tmp200252 (cons special::t '())))
      (##fast-call
       __make-system-class
       'boolean
       __tmp200252
       '((acyclic: . #t)))))
  (define true::t
    (let ((__tmp200253 (cons boolean::t (cons atom::t '()))))
      (##fast-call __make-system-class 'true __tmp200253 '((acyclic: . #t)))))
  (define false::t
    (let ((__tmp200254 (cons boolean::t (cons atom::t '()))))
      (##fast-call __make-system-class 'false __tmp200254 '((acyclic: . #t)))))
  (define eof::t
    (let ((__tmp200255 (cons atom::t '())))
      (##fast-call __make-system-class 'eof __tmp200255 '((acyclic: . #t)))))
  (define void::t
    (let ((__tmp200256 (cons atom::t '())))
      (##fast-call __make-system-class 'void __tmp200256 '((acyclic: . #t)))))
  (define unbound::t
    (let ((__tmp200257 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unbound
       __tmp200257
       '((acyclic: . #t)))))
  (define unbound2::t
    (let ((__tmp200258 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unbound2
       __tmp200258
       '((acyclic: . #t)))))
  (define unused::t
    (let ((__tmp200259 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unused
       __tmp200259
       '((acyclic: . #t)))))
  (define deleted::t
    (let ((__tmp200260 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'deleted
       __tmp200260
       '((acyclic: . #t)))))
  (define absent::t
    (let ((__tmp200261 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'absent
       __tmp200261
       '((acyclic: . #t)))))
  (define dssl-token::t
    (let ((__tmp200262 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'dssl-token
       __tmp200262
       '((acyclic: . #t)))))
  (define optional::t
    (let ((__tmp200263 (cons dssl-token::t '())))
      (##fast-call
       __make-system-class
       'optional
       __tmp200263
       '((acyclic: . #t)))))
  (define rest::t
    (let ((__tmp200264 (cons dssl-token::t '())))
      (##fast-call __make-system-class 'rest __tmp200264 '((acyclic: . #t)))))
  (define key::t
    (let ((__tmp200265 (cons dssl-token::t '())))
      (##fast-call __make-system-class 'key __tmp200265 '((acyclic: . #t)))))
  (define unknown::t
    (let ((__tmp200266 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unknown
       __tmp200266
       '((acyclic: . #t)))))
  (define number::t
    (let ((__tmp200267 (cons builtin::t '())))
      (##fast-call
       __make-system-class
       'number
       __tmp200267
       '((acyclic: . #t)))))
  (define real::t
    (let ((__tmp200268 (cons number::t '())))
      (##fast-call __make-system-class 'real __tmp200268 '((acyclic: . #t)))))
  (define integer::t
    (let ((__tmp200269 (cons real::t '())))
      (##fast-call
       __make-system-class
       'integer
       __tmp200269
       '((acyclic: . #t)))))
  (define fixnum::t
    (let ((__tmp200270 (cons integer::t (cons immediate::t '()))))
      (##fast-call
       __make-system-class
       'fixnum
       __tmp200270
       '((acyclic: . #t)))))
  (define bignum::t
    (let ((__tmp200271 (cons integer::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'bignum
       __tmp200271
       '((acyclic: . #t)))))
  (define ratnum::t
    (let ((__tmp200272 (cons real::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'ratnum
       __tmp200272
       '((acyclic: . #t)))))
  (define flonum::t
    (let ((__tmp200273 (cons real::t '())))
      (##fast-call
       __make-system-class
       'flonum
       __tmp200273
       '((acyclic: . #t)))))
  (define stflonum::t
    (let ((__tmp200274 (cons flonum::t (cons immediate::t '()))))
      (##fast-call
       __make-system-class
       'stflonum
       __tmp200274
       '((acyclic: . #t)))))
  (define haflonum::t
    (let ((__tmp200275 (cons flonum::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'haflonum
       __tmp200275
       '((acyclic: . #t)))))
  (define cpxnum::t
    (let ((__tmp200276 (cons number::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'cpxnum
       __tmp200276
       '((acyclic: . #t)))))
  (define symbolic::t
    (let ((__tmp200277 (cons subtyped::t '())))
      (##fast-call
       __make-system-class
       'symbolic
       __tmp200277
       '((acyclic: . #t)))))
  (define symbol::t
    (let ((__tmp200278 (cons symbolic::t '())))
      (##fast-call
       __make-system-class
       'symbol
       __tmp200278
       '((acyclic: . #t)))))
  (define keyword::t
    (let ((__tmp200279 (cons symbolic::t '())))
      (##fast-call
       __make-system-class
       'keyword
       __tmp200279
       '((acyclic: . #t)))))
  (define pair::t
    (let ((__tmp200280 (cons subtyped::t '())))
      (##fast-call __make-system-class 'pair __tmp200280 '())))
  (define null::t
    (let ((__tmp200281 (cons atom::t '())))
      (##fast-call __make-system-class 'null __tmp200281 '((acyclic: . #t)))))
  (define sequence::t
    (let ((__tmp200282 (cons subtyped::t '())))
      (##fast-call __make-system-class 'sequence __tmp200282 '())))
  (define vector::t
    (let ((__tmp200283 (cons sequence::t '())))
      (##fast-call __make-system-class 'vector __tmp200283 '())))
  (define string::t
    (let ((__tmp200284 (cons sequence::t '())))
      (##fast-call
       __make-system-class
       'string
       __tmp200284
       '((acyclic: . #t)))))
  (define hvector::t
    (let ((__tmp200285 (cons sequence::t '())))
      (##fast-call
       __make-system-class
       'hvector
       __tmp200285
       '((acyclic: . #t)))))
  (define u8vector::t
    (let ((__tmp200286 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u8vector
       __tmp200286
       '((acyclic: . #t)))))
  (define s8vector::t
    (let ((__tmp200287 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's8vector
       __tmp200287
       '((acyclic: . #t)))))
  (define u16vector::t
    (let ((__tmp200288 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u16vector
       __tmp200288
       '((acyclic: . #t)))))
  (define s16vector::t
    (let ((__tmp200289 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's16vector
       __tmp200289
       '((acyclic: . #t)))))
  (define u32vector::t
    (let ((__tmp200290 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u32vector
       __tmp200290
       '((acyclic: . #t)))))
  (define s32vector::t
    (let ((__tmp200291 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's32vector
       __tmp200291
       '((acyclic: . #t)))))
  (define u64vector::t
    (let ((__tmp200292 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u64vector
       __tmp200292
       '((acyclic: . #t)))))
  (define s64vector::t
    (let ((__tmp200293 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's64vector
       __tmp200293
       '((acyclic: . #t)))))
  (define f32vector::t
    (let ((__tmp200294 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'f32vector
       __tmp200294
       '((acyclic: . #t)))))
  (define f64vector::t
    (let ((__tmp200295 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'f64vector
       __tmp200295
       '((acyclic: . #t)))))
  (define hunk::t
    (let ((__tmp200296 (cons subtyped::t '())))
      (##fast-call __make-system-class 'hunk __tmp200296 '())))
  (define values::t
    (let ((__tmp200297 (cons hunk::t (cons sequence::t '()))))
      (##fast-call __make-system-class 'values __tmp200297 '())))
  (define box::t
    (let ((__tmp200298 (cons hunk::t '())))
      (##fast-call __make-system-class 'box __tmp200298 '())))
  (define frame::t
    (let ((__tmp200299 (cons subtyped::t '())))
      (##fast-call __make-system-class 'frame __tmp200299 '())))
  (define continuation::t
    (let ((__tmp200300 (cons subtyped::t '())))
      (##fast-call __make-system-class 'continuation __tmp200300 '())))
  (define promise::t
    (let ((__tmp200301 (cons subtyped::t '())))
      (##fast-call __make-system-class 'promise __tmp200301 '())))
  (define weak::t
    (let ((__tmp200302 (cons subtyped::t '())))
      (##fast-call __make-system-class 'weak __tmp200302 '())))
  (define foreign::t
    (let ((__tmp200303 (cons subtyped::t '())))
      (##fast-call
       __make-system-class
       'foreign
       __tmp200303
       '((acyclic: . #t)))))
  (define procedure::t
    (let ((__tmp200304 (cons subtyped::t '())))
      (##fast-call __make-system-class 'procedure __tmp200304 '())))
  (define return::t
    (let ((__tmp200305 (cons subtyped::t '())))
      (##fast-call __make-system-class 'return __tmp200305 '())))
  (define time::t
    (let ((__tmp200306 (macro-type-time)))
      (##fast-call __shadow-class__% __tmp200306 '((acyclic: . #t)))))
  (define thread::t
    (let ((__tmp200307 (macro-type-thread)))
      (##fast-call __shadow-class__% __tmp200307 '())))
  (define thread-group::t
    (let ((__tmp200308 (macro-type-tgroup)))
      (##fast-call __shadow-class__% __tmp200308 '())))
  (define mutex::t
    (let ((__tmp200309 (macro-type-mutex)))
      (##fast-call __shadow-class__% __tmp200309 '())))
  (define condvar::t
    (let ((__tmp200310 (macro-type-condvar)))
      (##fast-call __shadow-class__% __tmp200310 '())))
  (define port::t
    (let ((__tmp200311 (macro-type-port)))
      (##fast-call __shadow-class__% __tmp200311 '())))
  (define object-port::t
    (let ((__tmp200312 (macro-type-object-port)))
      (##fast-call __shadow-class__% __tmp200312 '())))
  (define character-port::t
    (let ((__tmp200313 (macro-type-character-port)))
      (##fast-call __shadow-class__% __tmp200313 '())))
  (define byte-port::t
    (let ((__tmp200314 (macro-type-byte-port)))
      (##fast-call __shadow-class__% __tmp200314 '())))
  (define device-port::t
    (let ((__tmp200315 (macro-type-device-port)))
      (##fast-call __shadow-class__% __tmp200315 '())))
  (define vector-port::t
    (let ((__tmp200316 (macro-type-vector-port)))
      (##fast-call __shadow-class__% __tmp200316 '())))
  (define string-port::t
    (let ((__tmp200317 (macro-type-string-port)))
      (##fast-call __shadow-class__% __tmp200317 '())))
  (define u8vector-port::t
    (let ((__tmp200318 (macro-type-u8vector-port)))
      (##fast-call __shadow-class__% __tmp200318 '())))
  (define raw-device-port::t
    (let ((__tmp200319 (macro-type-raw-device-port)))
      (##fast-call __shadow-class__% __tmp200319 '())))
  (define tcp-server-port::t
    (let ((__tmp200320 (macro-type-tcp-server-port)))
      (##fast-call __shadow-class__% __tmp200320 '())))
  (define udp-port::t
    (let ((__tmp200321 (macro-type-udp-port)))
      (##fast-call __shadow-class__% __tmp200321 '())))
  (define directory-port::t
    (let ((__tmp200322 (macro-type-directory-port)))
      (##fast-call __shadow-class__% __tmp200322 '())))
  (define event-queue-port::t
    (let ((__tmp200323 (macro-type-event-queue-port)))
      (##fast-call __shadow-class__% __tmp200323 '())))
  (define table::t
    (let ((__tmp200324 (macro-type-table)))
      (##fast-call __shadow-class__% __tmp200324 '())))
  (define readenv::t
    (let ((__tmp200325 (macro-type-readenv)))
      (##fast-call __shadow-class__% __tmp200325 '())))
  (define writeenv::t
    (let ((__tmp200326 (macro-type-writeenv)))
      (##fast-call __shadow-class__% __tmp200326 '())))
  (define readtable::t
    (let ((__tmp200327 (macro-type-readtable)))
      (##fast-call __shadow-class__% __tmp200327 '())))
  (define processor::t
    (let ((__tmp200328 (macro-type-processor)))
      (##fast-call __shadow-class__% __tmp200328 '())))
  (define vm::t
    (let ((__tmp200329 (macro-type-vm)))
      (##fast-call __shadow-class__% __tmp200329 '())))
  (define file-info::t
    (let ((__tmp200330 (macro-type-file-info)))
      (##fast-call __shadow-class__% __tmp200330 '((acyclic: . #t)))))
  (define socket-info::t
    (let ((__tmp200331 (macro-type-socket-info)))
      (##fast-call __shadow-class__% __tmp200331 '((acyclic: . #t)))))
  (define address-info::t
    (let ((__tmp200332 (macro-type-address-info)))
      (##fast-call __shadow-class__% __tmp200332 '((acyclic: . #t)))))
  (define builtin-object?
    (lambda (_%obj200241%_)
      (let ((_%$e200243%_ (not (##structure? _%obj200241%_))))
        (if _%$e200243%_
            _%$e200243%_
            (not (##structure-instance-of?
                  (##structure-type _%obj200241%_)
                  'class))))))
  (define builtin-subtyped?
    (lambda (_%obj200239%_)
      (if (##mem-allocated? _%obj200239%_)
          (builtin-object? _%obj200239%_)
          '#f)))
  (define builtin-structure?
    (lambda (_%obj200237%_)
      (if (##structure? _%obj200237%_)
          (not (##structure-instance-of?
                (##structure-type _%obj200237%_)
                'class))
          '#f)))
  (define atom?
    (lambda (_%obj200235%_)
      (if (##special? _%obj200235%_)
          (##fx< (##type-cast _%obj200235%_ '0) '0)
          '#f)))
  (define special-object? (lambda (_%obj200233%_) (##special? _%obj200233%_)))
  (define unbound-object?
    (lambda (_%obj200231%_) (eq? _%obj200231%_ '#!unbound)))
  (define unbound2-object?
    (lambda (_%obj200229%_) (eq? _%obj200229%_ '#!unbound2)))
  (define unused-object?
    (lambda (_%obj200227%_) (eq? _%obj200227%_ (macro-unused-obj))))
  (define deleted-object?
    (lambda (_%obj200225%_) (eq? _%obj200225%_ (macro-deleted-obj))))
  (define absent-object?
    (lambda (_%obj200223%_) (eq? _%obj200223%_ (macro-absent-obj))))
  (define dssl-token?
    (lambda (_%obj200215%_)
      (let ((_%$e200217%_ (eq? _%obj200215%_ '#!key)))
        (if _%$e200217%_
            _%$e200217%_
            (let ((_%$e200220%_ (eq? _%obj200215%_ '#!optional)))
              (if _%$e200220%_ _%$e200220%_ (eq? _%obj200215%_ '#!rest)))))))
  (define dssl-key? (lambda (_%obj200213%_) (eq? _%obj200213%_ '#!key)))
  (define dssl-optional?
    (lambda (_%obj200211%_) (eq? _%obj200211%_ '#!optional)))
  (define dssl-rest? (lambda (_%obj200209%_) (eq? _%obj200209%_ '#!rest)))
  (define stflonum?
    (lambda (_%obj200207%_)
      (if (flonum? _%obj200207%_) (not (##mem-allocated? _%obj200207%_)) '#f)))
  (define haflonum?
    (lambda (_%obj200205%_)
      (if (flonum? _%obj200205%_) (##mem-allocated? _%obj200205%_) '#f)))
  (define __subtyped-class-sequence
    (let ((_%vec200202%_ (##make-vector '32 '#f)))
      (vector-set! _%vec200202%_ (macro-subtype-boxvalues) '#t)
      (vector-set! _%vec200202%_ (macro-subtype-vector) '#t)
      (vector-set! _%vec200202%_ (macro-subtype-string) '#t)
      (vector-set! _%vec200202%_ (macro-subtype-s8vector) '#t)
      (vector-set! _%vec200202%_ (macro-subtype-u8vector) '#t)
      (vector-set! _%vec200202%_ (macro-subtype-s16vector) '#t)
      (vector-set! _%vec200202%_ (macro-subtype-u16vector) '#t)
      (vector-set! _%vec200202%_ (macro-subtype-s32vector) '#t)
      (vector-set! _%vec200202%_ (macro-subtype-u32vector) '#t)
      (vector-set! _%vec200202%_ (macro-subtype-f32vector) '#t)
      (vector-set! _%vec200202%_ (macro-subtype-s64vector) '#t)
      (vector-set! _%vec200202%_ (macro-subtype-u64vector) '#t)
      (vector-set! _%vec200202%_ (macro-subtype-f64vector) '#t)
      _%vec200202%_))
  (define sequence?
    (lambda (_%obj200200%_)
      (if (##subtyped? _%obj200200%_)
          (##vector-ref __subtyped-class-sequence (##subtype _%obj200200%_))
          (##vector? _%obj200200%_))))
  (define __subtyped-class-hvector
    (let ((_%vec200197%_ (##make-vector '32 '#f)))
      (vector-set! _%vec200197%_ (macro-subtype-s8vector) '#t)
      (vector-set! _%vec200197%_ (macro-subtype-u8vector) '#t)
      (vector-set! _%vec200197%_ (macro-subtype-s16vector) '#t)
      (vector-set! _%vec200197%_ (macro-subtype-u16vector) '#t)
      (vector-set! _%vec200197%_ (macro-subtype-s32vector) '#t)
      (vector-set! _%vec200197%_ (macro-subtype-u32vector) '#t)
      (vector-set! _%vec200197%_ (macro-subtype-f32vector) '#t)
      (vector-set! _%vec200197%_ (macro-subtype-s64vector) '#t)
      (vector-set! _%vec200197%_ (macro-subtype-u64vector) '#t)
      (vector-set! _%vec200197%_ (macro-subtype-f64vector) '#t)
      _%vec200197%_))
  (define hvector?
    (lambda (_%obj200195%_)
      (if (##subtyped? _%obj200195%_)
          (##vector-ref __subtyped-class-hvector (##subtype _%obj200195%_))
          '#f)))
  (define weak?
    (lambda (_%obj200193%_)
      (if (##subtyped? _%obj200193%_)
          (eq? (##subtype _%obj200193%_) (macro-subtype-weak))
          '#f)))
  (define object-port?
    (lambda (_%obj200191%_)
      (##structure-instance-of?
       _%obj200191%_
       (##type-id (macro-type-object-port)))))
  (define character-port?
    (lambda (_%obj200189%_)
      (##structure-instance-of?
       _%obj200189%_
       (##type-id (macro-type-character-port)))))
  (define byte-port?
    (lambda (_%obj200187%_)
      (##structure-instance-of?
       _%obj200187%_
       (##type-id (macro-type-byte-port)))))
  (define device-port?
    (lambda (_%obj200185%_)
      (##structure-instance-of?
       _%obj200185%_
       (##type-id (macro-type-device-port)))))
  (define vector-port?
    (lambda (_%obj200183%_)
      (##structure-instance-of?
       _%obj200183%_
       (##type-id (macro-type-vector-port)))))
  (define string-port?
    (lambda (_%obj200181%_)
      (##structure-instance-of?
       _%obj200181%_
       (##type-id (macro-type-string-port)))))
  (define u8vector-port?
    (lambda (_%obj200179%_)
      (##structure-instance-of?
       _%obj200179%_
       (##type-id (macro-type-u8vector-port)))))
  (define raw-device-port?
    (lambda (_%obj200177%_)
      (##structure-instance-of?
       _%obj200177%_
       (##type-id (macro-type-raw-device-port)))))
  (define tcp-server-port?
    (lambda (_%obj200175%_)
      (##structure-instance-of?
       _%obj200175%_
       (##type-id (macro-type-tcp-server-port)))))
  (define udp-port?
    (lambda (_%obj200173%_)
      (##structure-instance-of?
       _%obj200173%_
       (##type-id (macro-type-udp-port)))))
  (define directory-port?
    (lambda (_%obj200171%_)
      (##structure-instance-of?
       _%obj200171%_
       (##type-id (macro-type-directory-port)))))
  (define event-queue-port?
    (lambda (_%obj200169%_)
      (##structure-instance-of?
       _%obj200169%_
       (##type-id (macro-type-event-queue-port)))))
  (define readenv?
    (lambda (_%obj200167%_)
      (##structure-instance-of?
       _%obj200167%_
       (##type-id (macro-type-readenv)))))
  (define writeenv?
    (lambda (_%obj200165%_)
      (##structure-instance-of?
       _%obj200165%_
       (##type-id (macro-type-writeenv)))))
  (define vm?
    (lambda (_%obj200163%_)
      (##structure-instance-of? _%obj200163%_ (##type-id (macro-type-vm))))))
