;;; -*- Gerbil -*-
;;; © vyzo
;;; format serializer
(import :std/error
        :std/interface
        :std/io/interface
        :std/io/bio/api
        :std/io/bio/cache
        :std/serde/interface
        :std/serde/serialize
        :std/iter
        ./env
        ./ascii
        ./ioutil)
(export #t)

(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)
   (C-ffi-macrology)
   (C-include "<sys/types.h>"
              "<stdio.h>")

   (def +max-float-format-width+ 65536)
   (def +max-float-format-precision+ 65536)

   (def (valid-float-flag? (c : :char))
     => :boolean
     (or (char=? c #\0) (char=? c #\-) (char=? c #\space)
         (char=? c #\+) (char=? c #\#)))

   (def (valid-flonum-repr? (r : :fixnum))
     => :boolean
     (or (fx= r (@char->int #\e)) (fx= r (@char->int #\E))
         (fx= r (@char->int #\f)) (fx= r (@char->int #\F))
         (fx= r (@char->int #\g)) (fx= r (@char->int #\G))))

   (def (buffer-write-digits (buf : :u8vector) (i : :fixnum) (int : :fixnum))
     => :fixnum
     (let loop ((i i :- :fixnum) (int int :- :fixnum))
       => :fixnum
       (if (fx< int 10)
         (begin
           (u8vector-set! buf i (fx+ #x30 int))
           (fx+ i 1))
         (let ((q (fx/ int 10))
               (r (fx% int 10)))
           (let (i (loop i q))
             (u8vector-set! buf i (fx+ #x30 r))
             (fx+ i 1))))))

   (def (buffer-cache-get-float-format-buffer flags width precision (flonum-repr : :fixnum)) => :u8vector
     (unless (valid-flonum-repr? flonum-repr)
       (raise-bad-argument format-float "float conversion specifier (e/E/f/F/g/G)" flonum-repr))
     (when (and width (not (and (fixnum? width) (fx<= 0 width +max-float-format-width+))))
       (raise-bad-argument format-float "non-negative bounded float width" width))
     (when (and precision (not (and (fixnum? precision) (fx<= 0 precision +max-float-format-precision+))))
       (raise-bad-argument format-float "non-negative bounded float precision" precision))
     (when flags
       (unless (and (list? flags) (fx<= (length flags) 8)
                    (andmap (lambda (c) (and (char? c) (valid-float-flag? c))) flags))
         (raise-bad-argument format-float "valid float format flags" flags)))
     (let (buf (buffer-cache.get 32))
       (u8vector-set! buf 0 (@char->int #\%))
       (let* ((i (if flags
                   (for/fold (i 1) (flag (in-list flags) : :char)
                     (u8vector-set! buf i (char->integer flag))
                     (fx+ i 1))
                   1))
              (i (if width
                   (buffer-write-digits buf i width)
                   i))
              (i (if precision
                   (begin
                     (u8vector-set! buf i (@char->int #\.))
                     (buffer-write-digits buf (fx+ i 1) precision))
                   i)))
         (u8vector-set! buf i flonum-repr)
         (u8vector-set! buf (fx+ i 1) 0)
         buf)))

   (def (buffer-cache-get-float-output-buffer flags width precision (flonum-repr :- :fixnum)) => :u8vector
     (let* (;; %f/%F output can have up to 309 integer digits for IEEE double max (~1e308)
            ;; plus sign, decimal separator, total 311 for fractional digits---plus precision.
            ;; %e precision plus 5 for exponent (and its sign and "e" indicator),
            ;; plus sign and decimal and leading digit, total 8---plus precision.
            ;; %g is total 7---plus precision.
            ;; And then, the width provides is a minimum.
            ;; Plus, add yet another byte for terminating NUL character.
            (int-part-reserve
             (if (or (fx= flonum-repr (@char->int #\f))
                     (fx= flonum-repr (@char->int #\F)))
               311 8))
            (buflen
             (fxmax 31
                    (or width 0)
                    (fx+ (or precision 6) int-part-reserve)))
            (buflen ;; round up to next power of 2 strictly after buflen (which accounts for the NUL).
             (fxshift 1 (integer-length buflen))))
       (buffer-cache.get buflen)))
   (C-declare #<<END-C
static int ffi_format_print_float(___SCMOBJ out_obj, ___SCMOBJ fmt_obj, double val)
{
  ___SCMOBJ ___temp;
  if (!___U8VECTORP(out_obj) || !___U8VECTORP(fmt_obj)) {
    return -1;
  }
  size_t out_len = (size_t)U8_LEN(out_obj);
  size_t fmt_len = (size_t)U8_LEN(fmt_obj);
  if (out_len == 0 || fmt_len == 0) {
    return -1;
  }
  const unsigned char *fmt = U8_DATA(fmt_obj);
  /* Require NUL-terminated validated single-specifier float format string. */
  size_t nul = 0;
  while (nul < fmt_len && fmt[nul] != 0) {
    nul++;
  }
  if (nul == fmt_len || nul < 2 || fmt[0] != '%') {
    return -1;
  }
  unsigned char conv = fmt[nul - 1];
  if (conv != 'e' && conv != 'E' && conv != 'f' && conv != 'F' && conv != 'g' && conv != 'G') {
    return -1;
  }
  for (size_t i = 1; i + 1 < nul; i++) {
    unsigned char ch = fmt[i];
    if (!((ch >= '0' && ch <= '9') || ch == '.' || ch == '-' || ch == '+' || ch == ' ' || ch == '#')) {
      return -1;
    }
  }
  return snprintf((char *)U8_DATA(out_obj), out_len, (const char *)fmt, val);
}
END-C
   )
   (def-C-lambda (__print-float (output-buf : scheme-object)
                                (fmt-buf    : scheme-object)
                                (float      : double))
     => int
     "ffi_format_print_float")
   (defwriter-ext (format-float writer (num : :flonum) flags width precision (flonum-repr :- :fixnum))
     (let* ((fmt-buf (buffer-cache-get-float-format-buffer flags width precision flonum-repr))
            (str-buf #f))
       (:- (unwind-protect
             (let ((sbuf (buffer-cache-get-float-output-buffer flags width precision flonum-repr)))
               (set! str-buf sbuf)
               (let* ((buflen (u8vector-length sbuf))
                      (wr (__print-float sbuf fmt-buf num)))
                 (if (fx< 0 wr buflen) ;; success!
                   (writer.write sbuf 0 wr)
                   (raise-io-error format-flonum "failed to format float"
                                   num flags width precision flonum-repr buflen wr))))
             (begin
               (when str-buf (buffer-cache.put! (:- str-buf :u8vector)))
               (buffer-cache.put! fmt-buf)))
           :fixnum))))
  (else
   (defwriter-ext (format-float writer (num : :flonum) flags width precision (flonum-repr :- :fixnum))
     (writer.write-string-utf8 (number->string num)))
   (syntax-error "unsupported target")))

(def __hvector-prefixes
  (vector
   (@string->utf8 "s8")
   (@string->utf8 "u8")
   (@string->utf8 "s16")
   (@string->utf8 "u16")
   (@string->utf8 "s32")
   (@string->utf8 "u32")
   (@string->utf8 "f32")
   (@string->utf8 "s64")
   (@string->utf8 "u64")
   (@string->utf8 "f64")))

(def (hvector-prefix (v : :hvector)) => :u8vector
  (let (st (##subtype v))
    (:- (##vector-ref __hvector-prefixes (fx- st (##subtype '#s8())))
        :u8vector)))

(implement WriteTraits FormatEnv
  (write-delimiter
   (lambda (self writer ctx)
     (writer.write-space)))
  (write-field-delimiter
   (lambda (self writer ctx)
     (writer.write-space)))
  (write-pair-delimiter
   (lambda (self writer ctx)
     (writer.write-dot)))
  (write-anchor-begin
   (lambda (self writer id ctx)
     (do-write (wr 0)
       (writer.write-sharp)
       (writer.write-fixnum-decimal id)
       (writer.write-equal)
       wr)))
  (write-anchor-end
   (lambda (self writer ctx)
     0))
  (write-reference
   (lambda (self writer id ctx)
     (do-write (wr 0)
       (writer.write-sharp)
       (writer.write-fixnum-decimal id)
       (writer.write-sharp)
       wr)))
  (write-object-begin
   (lambda (self writer ctx)
     (do-write (wr 0)
       (writer.write-sharp)
       (writer.write-lbrace)
       wr)))
  (write-object-end
   (lambda (self writer ctx)
     (writer.write-rbrace)))
  (write-list-begin
   (lambda (self writer ctx)
     (do-write (wr 0)
       (writer.write-lparen)
       wr)))
  (write-list-end
   (lambda (self writer ctx)
     (writer.write-rparen)))
  (write-class
   (lambda (self writer klass ctx)
     (do-format-style format-class self.opt
       (writer.write-symbol/quote klass.id)
       (writer.write-symbol/quote klass.name))))
  (write-slot
   (lambda (self writer slot ctx)
     (do-write (wr 0)
       (writer.write-symbol/quote slot)
       (writer.write-colon)
       wr)))
  (write-char
   (lambda (self writer char ctx)
     (do-format-style format-char self.opt
       (do-write (wr 0)
         (writer.write-sharp)
         (writer.write-backslash)
         (let (aint (char->integer char))
           (try-ascii-special-char aint
             (lambda ((asci :- ascii-special-char-info)) => :fixnum
                (if asci.char-esc?
                  (do-format-char-ascii-names format-char self.opt
                    (if asci.char-scm-name
                      (writer.write-symbol/raw asci.char-scm-name)
                      (writer.write-char-utf8 char))
                    (if asci.char-std-name
                      (writer.write-symbol/raw asci.char-std-name)
                      (writer.write-char-utf8 char)))
                  (writer.write-char-utf8 char)))
             (writer.write-char-utf8 char)))
         wr)
       (writer.write-char-utf8 char))))
  (write-boolean
   (lambda (self writer bool ctx)
     (do-write (wr 0)
       (writer.write-sharp)
       (writer.write-u8 (if bool (@char->int #\t) (@char->int #\f)))
       wr)))
  (write-special
   (lambda (self writer atom ctx)
     (do-write (wr 0)
       (writer.write-sharp)
       (writer.write-bang)
       (let (sym
             (cond
              ((void? atom)            'void)
              ((eof-object? atom)      'eof)
              ((unbound-object? atom)  'unbound)
              ((unbound2-object? atom) 'unbound2)
              ((unused-object? atom)   'unused)
              ((deleted-object? atom)  'deleted)
              ((absent-object? atom)   'absent)
              ((dssl-key? atom)        'key)
              ((dssl-optional? atom)   'optional)
              ((dssl-rest? atom)       'rest)
              (else                    'unknown)))
         (writer.write-interned-symbol sym))
       wr)))
  (write-integer
   (lambda (self writer int ctx)
     (do-write-integer writer int #f #f #f #f 10 #f)))
  (write-flonum
   (lambda (self writer num ctx)
     (cond
      ((##flfinite? num)
       (writer.write-string-utf8 (number->string num)))
      ((##flinfinite? num)
       (if (##flnegative? num)
         (writer.write (@string->utf8 "-inf.0"))
         (writer.write (@string->utf8 "+inf.0"))))
      (else                       ; nan, has no sign (always positive)
       (writer.write (@string->utf8 "+nan.0"))))))
  (write-ratnum
   (lambda (self writer num ctx)
     (do-write (wr 0)
       (ctx.methods.write-integer writer (##ratnum-numerator num) ctx)
       (writer.write-slash)
       (ctx.methods.write-integer writer (##ratnum-denominator num) ctx)
       wr)))
  (write-cpxnum
   (lambda (self writer num ctx)
     (let ((real (##cpxnum-real num))
           (imag (##cpxnum-imag num)))
       (do-write (wr 0)
         (if (zero? real)
           0
           (writer.serialize real ctx))
         (cond
          ((and (exact? imag) (= imag 1))
           (do-write (wr 0)
             (writer.write-u8 (@char->int #\+))
             (writer.write-u8 (@char->int #\i))
             wr))
          ((and (exact? imag) (= imag -1))
           (do-write (wr 0)
             (writer.write-u8 (@char->int #\-))
             (writer.write-u8 (@char->int #\i))
             wr))
          (else
           (do-write (wr 0)
             (if (or (negative? imag)
                     (and (flonum? imag)
                          (or (not (##flfinite? imag))
                              (##flnegative? (##flcopysign 1.0 imag)))))
               0
               (writer.write-plus))
             (writer.serialize imag ctx)
             (writer.write-u8 (@char->int #\i))
             wr)))
	 wr))))
  (write-symbol
   (lambda (self writer sym ctx)
     (do-format-style format-symbol self.opt
       (writer.write-symbol/quote sym)
       (writer.write-symbol/raw sym))))
  (write-keyword
   (lambda (self writer key ctx)
     (do-format-style format-keyword self.opt
       (writer.write-keyword/quote key)
       (writer.write-keyword/raw key))))
  (write-string
   (lambda (self writer str ctx)
     (do-format-style format-string self.opt
       (writer.write-string/quote str)
       (writer.write-string-utf8 str))))
  (write-vector-begin
   (lambda (self writer v ctx)
     (do-write (wr 0)
       (writer.write-sharp)
       (writer.write-lparen)
       wr)))
  (write-vector-end
   (lambda (self writer ctx)
     (writer.write-rparen)))
  (write-hvector-begin
   (lambda (self writer v ctx)
     (do-write (wr 0)
       (writer.write-sharp)
       (writer.write (hvector-prefix v))
       (writer.write-lparen)
       wr)))
  (write-hvector-end
   (lambda (self writer ctx)
     (writer.write-rparen)))
  (write-values-begin
   (lambda (self writer v ctx)
     (do-write (wr 0)
       (writer.write-sharp)
       (writer.write-lbracket)
       wr)))
  (write-values-end
   (lambda (self writer ctx)
     (writer.write-rbracket)))
  (write-box-begin
   (lambda (self writer ctx)
     (do-write (wr 0)
       (writer.write-sharp)
       (writer.write-ampersand)
       wr)))
  (write-box-end
   (lambda (self writer ctx)
     0))
  (write-hash-table
   (lambda (self writer ht ctx)
     (do-write (wr 0)
       (writer.write-sharp)
       (writer.write-lbrace)
       (writer.write-object-type (object-class ht) ctx)
       (writer.write-space)
       (writer.write-keyword/quote object:)
       (writer.write-space)
       (writer.write-sharp)
       (writer.write-char-utf8 #\:)
       (writer.write-lbrace)
       (writer.write-symbol/quote (##type-id (class-of (&interface-instance-object ht))))
       (writer.write-space)
       (writer.write-list (hash->list ht) ctx)
       (writer.write-rbrace)
       (writer.write-rbrace)
       wr))))
