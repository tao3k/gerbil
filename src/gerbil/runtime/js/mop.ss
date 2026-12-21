;;; -*- Gerbil -*-
;;; The parts of mop.ss for the js target, which it includes.

;; the js backend has no type tags or subtypes, so we dispatch on predicates.
;; the type-of operator
(def (type-of obj)
  => (:- :symbol)
  (declare (not interrupts-enabled))
  (cond
   ((##fixnum? obj) 'fixnum)
   ((##pair? obj)   'pair)
   ((##flonum? obj) 'haflonum)
   ((or (##char? obj) (__special-type obj)) 'special)
   (else 'subtyped)))

;; the class-of operator
(def (class-of obj)
  => (:- :class)
  (declare (not interrupts-enabled))
  (cond
   ((##structure? obj)                  ; object
    (let (klass (##structure-type obj))
      (if (class-type? klass)
        klass
        (__shadow-class klass))))
   ((__special-type obj) => __system-class)
   (else
    (__system-class (__builtin-type obj)))))

;; the class id of a special object, or #f if it is not one
(def (__special-type obj)
  (declare (not interrupts-enabled))
  (cond
   ((eq? obj '())                 'null)
   ((eq? obj #f)                  'false)
   ((eq? obj #t)                  'true)
   ((eq? obj #!void)              'void)
   ((eq? obj #!eof)               'eof)
   ((eq? obj #!unbound)           'unbound)
   ((eq? obj #!unbound2)          'unbound2)
   ((eq? obj #!optional)          'optional)
   ((eq? obj #!rest)              'rest)
   ((eq? obj #!key)               'key)
   ((eq? obj (macro-unused-obj))  'unused)
   ((eq? obj (macro-deleted-obj)) 'deleted)
   ((eq? obj (macro-absent-obj))  'absent)
   (else #f)))

;; the class id of an object that is neither a structure nor special
(def (__builtin-type obj)
  (declare (not interrupts-enabled))
  (cond
   ((##fixnum? obj)       'fixnum)
   ((##pair? obj)         'pair)
   ((##symbol? obj)       'symbol)
   ((##string? obj)       'string)
   ((##return? obj)       'return)
   ((##procedure? obj)    'procedure)
   ((##vector? obj)       'vector)   ; must precede ##frame?
   ((##flonum? obj)       'haflonum) ; flonums are always boxed
   ((##char? obj)         'char)
   ((##keyword? obj)      'keyword)
   ((##u8vector? obj)     'u8vector)
   ((##box? obj)          'box)
   ((##values? obj)       'values)
   ((##bignum? obj)       'bignum)
   ((##ratnum? obj)       'ratnum)
   ((##cpxnum? obj)       'cpxnum)
   ((##promise? obj)      'promise)
   ((##continuation? obj) 'continuation)
   ((##will? obj)         'weak)     ; ##weak? is not supported
   ((##s8vector? obj)     's8vector)
   ((##s16vector? obj)    's16vector)
   ((##u16vector? obj)    'u16vector)
   ((##s32vector? obj)    's32vector)
   ((##u32vector? obj)    'u32vector)
   ((##s64vector? obj)    's64vector)
   ((##u64vector? obj)    'u64vector)
   ((##f32vector? obj)    'f32vector)
   ((##f64vector? obj)    'f64vector)
   ((##foreign? obj)      'foreign)
   ((##frame? obj)        'frame)
   (else                  'unknown)))
