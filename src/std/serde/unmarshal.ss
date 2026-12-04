;;; -*- Gerbil -*-
;;; © vyzo
;;; binary serialization marshaller
(import :std/error
        :std/interface
        :std/io/interface
        :std/io/bio/api
        ./interface
        ./deserialize
        ./binary
        ./util)
(export #t)

(defclass UnmarshalEnv
  ((ctx                :- ReadContext)
   (max-integer-bits   :- :fixnum)
   (max-elements       :- :fixnum)
   (max-depth          :- :fixnum)
   (depth              :- :fixnum)
   (remaining-elements :- :fixnum))
  final: #t)

(def +initial-container-cap+ 64)
(def +read-chunk-bytes+ 4096)

(def (unmarshal-charge-elements! (env :- UnmarshalEnv) (n :- :fixnum))
  (when (or (fx< n 0) (fx> n env.remaining-elements))
    (runtime-contract-violation! "unmarshal cumulative element budget exceeded"
                                 (<= n env.remaining-elements)
                                 n))
  (set! env.remaining-elements (fx- env.remaining-elements n)))

(def (unmarshal-environment max-integer-bits:   (max-integer-bits   : :fixnum := 65536)
                            max-element:        (max-elements       : :fixnum := 65536)
                            max-total-elements: (max-total-elements :? :fixnum := #f)
                            max-depth:          (max-depth          : :fixnum := 1024)
                            allow-class:        (allow-class?       : :procedure := (lambda (x) #t))
                            allow-procedure:    (allow-procedure?   : :procedure := (lambda (x) #f))
                            intern-symbol:      (intern-symbol      : :procedure := weak-string->symbol)
                            intern-keyword:     (intern-keyword     : :procedure := weak-string->keyword)
                            dag:                (dag?               : :boolean := #f))
  (let ((budget (or max-total-elements
                    (fxmax max-elements 16777216))))
    (UnmarshalEnv
     ctx: (ReadContext allow-class:     allow-class?
                       allow-procedure: allow-procedure?
                       intern-symbol:   intern-symbol
                       intern-keyword:  intern-keyword
                       dag:             dag?)
     max-integer-bits:   max-integer-bits
     max-elements:       max-elements
     max-depth:          max-depth
     depth:              0
     remaining-elements: budget)))

(def (unmarshal (bytes : :u8vector) (env (unmarshal-environment) : UnmarshalEnv))
  (using (reader (open-buffered-reader bytes #f) : BufferedReader)
    (reader.deserialize env)))

(defreader-ext (deserialize reader (env : UnmarshalEnv))
  (using (top (top-anchor) : Anchor)
    (parse reader env top)
    (top.resolve! env.ctx)))

(def (parse (reader : BufferedReader)
            (env    : UnmarshalEnv)
            (anchor : Anchor))
  (when (fx>= env.depth env.max-depth)
    (runtime-contract-violation! parse (< env.depth env.max-depth) env.depth))
  (set! env.depth (fx+ env.depth 1))
  (unwind-protect
    (let (next (reader.read-u8))
      (cond
       ((eof-object? next)
        (raise-premature-end-of-input parse))
       ((vector-ref __tag-parsers next)
        => (lambda ((parsef :- :procedure))
             (parsef reader env anchor)))
       (else
        (raise-parse-error parse "unparsable tag" tag: next))))
    (set! env.depth (fx- env.depth 1))))

(def (parse/resolve (reader : BufferedReader)
                    (env    : UnmarshalEnv)
                    (anchor : Anchor))
  (let (result (parse reader env anchor))
    (if (Anchor? result)
      (Anchor-resolve! result env.ctx)
      result)))

(def (parse-anchor (reader : BufferedReader)
                   (env    : UnmarshalEnv)
                   (anchor : Anchor))
  (let* ((index (reader.read-varuint))
         (ranchor (env.ctx.methods.anchor! index env.ctx)))
    (anchor.set! (parse reader env ranchor))))

(def (parse-reference (reader : BufferedReader)
                      (env    : UnmarshalEnv)
                      (anchor : Anchor))
  (let (index (reader.read-varuint))
    (anchor.set! (env.ctx.methods.reference index env.ctx))))

(def (parse-class (reader : BufferedReader)
                  (env    : UnmarshalEnv)
                  (anchor : Anchor))
  (let (klass (parse/resolve reader env (anchor.temporary)))
    (anchor.set!
     (env.ctx.methods.resolve-class!
      (: klass :string)
      env.ctx))))

(def (parse-object (reader : BufferedReader)
                   (env    : UnmarshalEnv)
                   (anchor : Anchor))
  (let (klass (: (parse/resolve reader env (anchor.temporary)) class))
    (using (kons (anchor.cons! klass #f) : ObjectBuilder)
      (let loop ()
        (if (eq? (reader.peek-u8) object-end-tag)
          (begin
            (reader.read-u8)
            (kons.finish!))
          (let* ((slot  (parse/resolve reader env (anchor.temporary)))
                 (value (parse reader env (anchor.temporary))))
            (kons.push! value slot env.ctx)
            (loop)))))))

(def (parse-hash-table (reader : BufferedReader)
                       (env    : UnmarshalEnv)
                       (anchor : Anchor))
  (let* ((klass (: (parse/resolve reader env (anchor.temporary)) class))
         (size (: (reader.read-varuint) :fixnum)))
    (when (or (fx< size 0) (fx> size env.max-elements))
      (runtime-contract-violation! "hash table too large"
                                   (<= size env.max-elements)
                                   size))
    ;; Cap upfront allocation so nested truncated headers cannot amplify heap usage.
    (using (kons (anchor.cons! klass (fxmin size +initial-container-cap+)) : ObjectBuilder)
      (let loop ((i 0 :- :fixnum))
        (if (fx< i size)
          (begin
            (unmarshal-charge-elements! env 1)
            (let* ((key   (parse/resolve reader env (anchor.temporary)))
                   (value (parse reader env (anchor.temporary))))
              (kons.push! value key env.ctx)
              (loop (fx+ i 1))))
          (kons.finish!))))))

(def (parse-uint (reader : BufferedReader)
                 (env    : UnmarshalEnv)
                 (anchor : Anchor))
  (anchor.set! (reader.read-varuint env.max-integer-bits)))

(def (parse-sint (reader : BufferedReader)
                 (env    : UnmarshalEnv)
                 (anchor : Anchor))
  (anchor.set! (reader.read-varint env.max-integer-bits)))

(def (parse-float32 (reader : BufferedReader)
                    (env    : UnmarshalEnv)
                    (anchor : Anchor))
  (anchor.set! (reader.read-f32)))

(def (parse-float64 (reader : BufferedReader)
                    (env    : UnmarshalEnv)
                    (anchor : Anchor))
  (anchor.set! (reader.read-f64)))

(def (parse-char (reader : BufferedReader)
                 (env    : UnmarshalEnv)
                 (anchor : Anchor))
  (let ((c (reader.read-char-utf8)))
    (when (eof-object? c)
      (raise-premature-end-of-input parse-char))
    (anchor.set! c)))

(defrule (defatom-parsers (parsef atom) ...)
  (begin (defparse-atom parsef atom) ...))

(defsyntax-case defparse-atom ()
  ((_ parsef atom)
   (with-identifiers ((reader '$reader)
                      (env    '$env)
                      (anchor '$anchor)
                      (anchor.set!
                       #'anchor #'anchor ".set!"))
     #'(def (parsef (reader : BufferedReader)
                    (env    : UnmarshalEnv)
                    (anchor : Anchor))
         (anchor.set! atom)))))

(def (read-exact-u8vector-chunked (reader : BufferedReader) (size : :fixnum))
  => :u8vector
  (cond
   ((fx= size 0) (##make-u8vector 0))
   ((fx<= size +read-chunk-bytes+)
    (let ((buf (##make-u8vector size)))
      (reader.read buf 0 size size)
      buf))
   (else
    ;; Read in bounded chunks before assembling so a truncated header claiming
    ;; max-elements cannot force an upfront full allocation.
    (let loop ((rem size) (chunks '()))
      (if (fx> rem 0)
        (let* ((take (fxmin rem +read-chunk-bytes+))
               (chunk (##make-u8vector take)))
          (reader.read chunk 0 take take)
          (loop (fx- rem take) (cons chunk chunks)))
        (let ((out (##make-u8vector size)))
          (let copy ((cs (reverse chunks)) (off 0))
            (when (pair? cs)
              (let* ((c (##car cs))
                     (n (##u8vector-length c)))
                (##subu8vector-move! c 0 n out off)
                (copy (##cdr cs) (fx+ off n)))))
          out))))))

(def (parse-vector-elements (reader : BufferedReader)
                            (env    : UnmarshalEnv)
                            (anchor : Anchor)
                            (size   : :fixnum))
  (let ((init-cap (fxmin size +initial-container-cap+)))
    (let loop ((vec (##make-vector init-cap))
               (cap init-cap)
               (i 0))
      (if (fx< i size)
        (begin
          (unmarshal-charge-elements! env 1)
          (let ((next (parse reader env (anchor.temporary))))
            (if (fx< i cap)
              (begin
                (##vector-set! vec i next)
                (loop vec cap (fx+ i 1)))
              (let* ((ncap (fxmin size (fxmax (fx+ i 1) (fx* cap 2))))
                     (nvec (##make-vector ncap)))
                (##subvector-move! vec 0 i nvec 0)
                (##vector-set! nvec i next)
                (loop nvec ncap (fx+ i 1))))))
        vec))))

(defsyntax-case defparse-hvector ()
  ((_ parsef make ref setf method)
   (with-identifiers ((reader '$reader)
                      (reader.read-varuint
                       #'reader #'reader ".read-varuint")
                      (reader.method
                       #'reader #'reader "." #'method)
                      (env    '$env)
                      (env.max-elements
                       #'env #'env ".max-elements")
                      (anchor '$anchor)
                      (anchor.set!
                       #'anchor #'anchor ".set!"))
     #'(def (parsef (reader : BufferedReader)
                    (env    : UnmarshalEnv)
                    (anchor : Anchor))
         (let (size (: (reader.read-varuint) :fixnum))
           (when (or (fx< size 0) (fx> size env.max-elements))
             (runtime-contract-violation! "hunk too large"
                                          (<= size env.max-elements)
                                          size))
           (let ((init-cap (fxmin size +initial-container-cap+)))
             (let loop ((vec (make init-cap))
                        (cap init-cap)
                        (i 0))
               (if (fx< i size)
                 (begin
                   (unmarshal-charge-elements! env 1)
                   (let ((next (reader.method)))
                     (if (fx< i cap)
                       (begin
                         (setf vec i next)
                         (loop vec cap (fx+ i 1)))
                       (let* ((ncap (fxmin size (fxmax (fx+ i 1) (fx* cap 2))))
                              (nvec (make ncap)))
                         (let cp ((j 0 :- :fixnum))
                           (when (fx< j i)
                             (setf nvec j (ref vec j))
                             (cp (fx+ j 1))))
                         (setf nvec i next)
                         (loop nvec ncap (fx+ i 1))))))
                 (anchor.set! vec)))))))))

(def (read-exact-utf8-string (reader : BufferedReader) (size : :fixnum))
  => :string
  (if (fx= size 0)
    ""
    (utf8->string (read-exact-u8vector-chunked reader size))))

(defsyntax-case defparse-string ()
  ((_ parsef wrap)
   (with-identifiers ((reader '$reader)
                      (reader.read-varuint
                       #'reader #'reader ".read-varuint")
                      (env    '$env)
                      (env.max-elements
                       #'env #'env ".max-elements")
                      (anchor '$anchor)
                      (anchor.set!
                       #'anchor #'anchor ".set!"))
     #'(def (parsef (reader : BufferedReader)
                    (env    : UnmarshalEnv)
                    (anchor : Anchor))
         (let (size (: (reader.read-varuint) :fixnum))
           (when (or (fx< size 0) (fx> size env.max-elements))
             (runtime-contract-violation! "hunk too large"
                                          (<= size env.max-elements)
                                          size))
           (unmarshal-charge-elements! env size)
           (let (str (read-exact-utf8-string reader size))
             (anchor.set! (wrap str env))))))))

(def (parse-vector (reader : BufferedReader)
                   (env    : UnmarshalEnv)
                   (anchor : Anchor))
  (let (size (: (reader.read-varuint) :fixnum))
    (when (or (fx< size 0) (fx> size env.max-elements))
      (runtime-contract-violation! "hunk too large"
                                   (<= size env.max-elements)
                                   size))
    (anchor.set! (parse-vector-elements reader env anchor size))))

(def (parse-values (reader : BufferedReader)
                   (env    : UnmarshalEnv)
                   (anchor : Anchor))
  (let (size (: (reader.read-varuint) :fixnum))
    (when (or (fx< size 0) (fx> size env.max-elements))
      (runtime-contract-violation! "hunk too large"
                                   (<= size env.max-elements)
                                   size))
    (let* ((tmp (parse-vector-elements reader env anchor size))
           (vals (##make-values size)))
      (let cp ((i 0 :- :fixnum))
        (when (fx< i size)
          (##values-set! vals i (##vector-ref tmp i))
          (cp (fx+ i 1))))
      (anchor.set! vals))))

(def (parse-u8vector (reader : BufferedReader)
                     (env    : UnmarshalEnv)
                     (anchor : Anchor))
  (let (size (: (reader.read-varuint) :fixnum))
    (when (or (fx< size 0) (fx> size env.max-elements))
      (runtime-contract-violation! "hunk too large"
                                   (<= size env.max-elements)
                                   size))
    (unmarshal-charge-elements! env size)
    (anchor.set! (read-exact-u8vector-chunked reader size))))

(defparse-hvector parse-s8vector ##make-s8vector ##s8vector-ref ##s8vector-set!
  read-s8)
(defparse-hvector parse-s16vector ##make-s16vector ##s16vector-ref ##s16vector-set!
  read-s16)
(defparse-hvector parse-u16vector ##make-u16vector ##u16vector-ref ##u16vector-set!
  read-u16)
(defparse-hvector parse-s32vector ##make-s32vector ##s32vector-ref ##s32vector-set!
  read-s32)
(defparse-hvector parse-u32vector ##make-u32vector ##u32vector-ref ##u32vector-set!
  read-u32)
(defparse-hvector parse-f32vector ##make-f32vector ##f32vector-ref ##f32vector-set!
  read-f32)
(defparse-hvector parse-s64vector ##make-s64vector ##s64vector-ref ##s64vector-set!
  read-s64)
(defparse-hvector parse-u64vector ##make-u64vector ##u64vector-ref ##u64vector-set!
  read-u64)
(defparse-hvector parse-f64vector ##make-f64vector ##f64vector-ref ##f64vector-set!
  read-f64)

(defparse-string parse-string (lambda (str env) str))
(defparse-string parse-symbol
  (lambda (str env)
    (using (env : UnmarshalEnv)
      (env.ctx.intern-symbol str))))
(defparse-string parse-keyword
  (lambda (str env)
    (using (env : UnmarshalEnv)
      (env.ctx.intern-keyword str))))

(def (parse-box (reader : BufferedReader)
                (env    : UnmarshalEnv)
                (anchor : Anchor))
  (let (val (parse reader env (anchor.temporary)))
    (anchor.set! (box val))))

(def (parse-ratnum (reader : BufferedReader)
                   (env    : UnmarshalEnv)
                   (anchor : Anchor))
  (let* ((numerator   (: (parse/resolve reader env (anchor.temporary))
                         :integer))
         (denominator (: (parse/resolve reader env (anchor.temporary))
                         :integer)))
    (when (zero? denominator)
      (raise-parse-error parse-ratnum "zero denominator" numerator denominator))
    (anchor.set! (/ numerator denominator))))

(def (parse-cpxnum (reader : BufferedReader)
                   (env    : UnmarshalEnv)
                   (anchor : Anchor))
  (let* ((real (: (parse/resolve reader env (anchor.temporary))
                  :real))
         (imag (: (parse/resolve reader env (anchor.temporary))
                  :real))
         (cpxnum (make-rectangular real imag)))
    (anchor.set! cpxnum)))

(def (parse-list (reader : BufferedReader)
                 (env    : UnmarshalEnv)
                 (anchor : Anchor))
  (let (next (reader.peek-u8))
    (cond
     ((eq? next list-end-tag)
      (reader.read-u8)
      (anchor.set! []))
     ((eq? next list-tail-tag)
      (reader.read-u8)
      (raise-parse-error parse-list "unexpected list tail"))
     (else
      (let* ((first (parse reader env (anchor.temporary)))
             (head  [first]))
        (let loop ((prev head) (count 1))
          (let (next (reader.peek-u8))
            (cond
             ((eq? next list-end-tag)
              (reader.read-u8)
              (anchor.set! head))
             ((eq? next list-tail-tag)
              (reader.read-u8)
              (let ((tail (parse reader env (anchor.temporary)))
                    (end-tag (reader.read-u8)))
                (unless (eq? end-tag list-end-tag)
                  (raise-parse-error parse-list "expected list end after tail" end-tag))
                (set! (cdr prev) tail)
                (anchor.set! head)))
             (else
              (when (fx>= count env.max-elements)
                (runtime-contract-violation! "list too large"
                                             (<= count env.max-elements)
                                             count))
              (let* ((obj (parse reader env (anchor.temporary)))
                     (tail [obj]))
                (set! (cdr prev) tail)
                (loop tail (fx+ count 1))))))))))))

(extern namespace: #f
  macro-unused-obj
  macro-deleted-obj
  macro-absent-obj)

(defatom-parsers
  (parse-null     [])
  (parse-false    #f)
  (parse-true     #t)
  (parse-void     #!void)
  (parse-eof      #!eof)
  (parse-unbound  #!unbound)
  (parse-unbound2 #!unbound2)
  (parse-unused   (macro-unused-obj))
  (parse-deleted  (macro-deleted-obj))
  (parse-absent   (macro-absent-obj))
  (parse-optional #!optional)
  (parse-key      #!key)
  (parse-rest     #!rest))

(def __tag-parsers
  (make-vector 256 #f))

(defrule (deftag-parsers (tag parsef) ...)
  (begin (vector-set! __tag-parsers tag parsef) ...))

(deftag-parsers
  (anchor-tag parse-anchor)
  (reference-tag parse-reference)
  (class-tag parse-class)
  (object-begin-tag parse-object)
  (hash-table-tag parse-hash-table)
  (uint-tag parse-uint)
  (sint-tag parse-sint)
  (float32-tag parse-float32)
  (float64-tag parse-float64)
  (char-tag parse-char)
  (null-tag parse-null)
  (false-tag parse-false)
  (true-tag parse-true)
  (void-tag parse-void)
  (eof-tag parse-eof)
  (unbound-tag parse-unbound)
  (unbound2-tag parse-unbound2)
  (unused-tag parse-unused)
  (deleted-tag parse-deleted)
  (absent-tag parse-absent)
  (optional-tag parse-optional)
  (key-tag parse-key)
  (rest-tag parse-rest)
  (vector-tag parse-vector)
  (box-tag parse-box)
  (s8vector-tag parse-s8vector)
  (u8vector-tag parse-u8vector)
  (s16vector-tag parse-s16vector)
  (u16vector-tag parse-u16vector)
  (s32vector-tag parse-s32vector)
  (u32vector-tag parse-u32vector)
  (s64vector-tag parse-s64vector)
  (u64vector-tag parse-u64vector)
  (f32vector-tag parse-f32vector)
  (f64vector-tag parse-f64vector)
  (string-tag parse-string)
  (symbol-tag parse-symbol)
  (keyword-tag parse-keyword)
  (ratnum-tag parse-ratnum)
  (cpxnum-tag parse-cpxnum)
  (values-tag parse-values)
  (list-begin-tag parse-list)
  )
