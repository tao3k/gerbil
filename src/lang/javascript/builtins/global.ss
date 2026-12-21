;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; 19.2.6 URI Handling Functions, and some globals that aren't in ECMAScript but everywhere else:
;;; structuredClone, performance, TextEncoder and TextDecoder
(import :std/error
        ../ordered ../object ../operator ../runtime ./define ./object ./regexp ./date ./binary ./data)
(export encodeURI encodeURIComponent decodeURI decodeURIComponent structuredClone performance
        TextEncoder TextDecoder)

;;; 19.2.6 URI Handling Functions

(def uri-reserved ";/?:@&=+$,")
(def uri-unescaped "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_.!~*'()")

(def (uri-error message) (raise (new-error URIError.prototype message)))

;; 19.2.6.5 Encode: “the UTF-8 encoding”, with %XX for each byte
(def (encode str unescaped)
  (call-with-output-string ""
    (lambda (port)
      (string-for-each
       (lambda (c)
         (if (string-index unescaped c)
           (write-char c port)
           (for-each (lambda (byte)
                       (write-string (string-append (if (< byte 16) "%0" "%") (string-upcase (number->string byte 16))) port))
                     (u8vector->list (string->bytes (string c))))))
       str))))

;; 19.2.6.6 Decode, where the characters of `preserved` stay as they are
(def (decode (str : :string) preserved)
  (def size (string-length str))
  (def (byte-at i)
    (let ((high (and (< (+ i 2) size) (digit-value (string-ref str (+ i 1)) 16)))
          (low (and (< (+ i 2) size) (digit-value (string-ref str (+ i 2)) 16))))
      (unless (and high low (eqv? (string-ref str i) #\%)) (uri-error "URI malformed"))
      (+ (* 16 high) low)))
  (let loop ((i 0) (parts []))
    (cond
     ((>= i size) (apply string-append (reverse parts)))
     ((eqv? (string-ref str i) #\%)
      (let* ((first (byte-at i))
             (n (cond ((< first #x80) 1) ((<= #xc2 first #xdf) 2) ((<= #xe0 first #xef) 3) ((<= #xf0 first #xf4) 4)
                      (else (uri-error "URI malformed"))))
             (end (+ i (* 3 n)))
             (more (map (lambda (k) (byte-at (+ i (* 3 k)))) (iota (1- n) 1)))
             (code (foldl (lambda (byte code)
                            (unless (<= #x80 byte #xbf) (uri-error "URI malformed"))
                            (+ (* code 64) (- byte #x80)))
                          (case n ((1) first) ((2) (- first #xc0)) ((3) (- first #xe0)) (else (- first #xf0)))
                          more)))
        (when (or (< code (vector-ref #(0 0 #x80 #x800 #x10000) n)) (<= #xd800 code #xdfff) (> code #x10ffff))
          (uri-error "URI malformed"))
        (let (c (integer->char code))
          (loop end [(if (string-index preserved c) (substring str i end) (string c)) . parts]))))
     (else
      (let find-end ((j i))
        (if (and (< j size) (not (eqv? (string-ref str j) #\%)))
          (find-end (1+ j))
          (loop j [(substring str i j) . parts])))))))

(def encodeURI (named-function (make-info 'encodeURI 1) (fn (x) (encode (to-string x) (string-append uri-reserved uri-unescaped "#")))))
(def encodeURIComponent (named-function (make-info 'encodeURIComponent 1) (fn (x) (encode (to-string x) uri-unescaped))))
(def decodeURI (named-function (make-info 'decodeURI 1) (fn (x) (decode (to-string x) (string-append uri-reserved "#")))))
(def decodeURIComponent (named-function (make-info 'decodeURIComponent 1) (fn (x) (decode (to-string x) ""))))

;;; structuredClone, from the HTML standard

(def structuredClone
  (named-function
   (make-info 'structuredClone 1)
   (fn (x)
     (def seen (make-hash-table-eq))
     (def (kept x copy) (hash-put! seen x copy) copy)
     (def (copy-properties x copy)
       (for-each (lambda (key) (unless (JSSymbol? key) (define-own! copy key (clone (get x key))))) (enumerable-own-keys x))
       copy)
     (def (clone x)
       (cond
        ((not (object-value? x))
         (when (JSSymbol? x) (fail x))
         x)
        ((hash-get seen x) => values)
        ((procedure? x) (fail x))
        ((JSArray? x) (copy-properties x (kept x (list->array []))))
        ((JSDate? x) (kept x (new-date (JSDate-time x))))
        ((JSRegExp? x) (kept x (new-regexp (JSRegExp-source x) (JSRegExp-flags x))))
        ((JSMap? x)
         (let* ((map? (JSMap-map? x)) (copy (kept x (new-collection (if map? Map.prototype Set.prototype) map?))))
           (for-each (lambda (p) (map-set! copy (clone (car p)) (clone (cdr p)))) (iteration-list (map-iteration x identity)))
           copy))
        ((JSBuffer? x) (kept x (new-buffer (u8vector-copy (buffer-bytes x)))))
        ((JSTyped? x)
         (kept x (new-typed (JSTyped-kind x) (clone (JSTyped-buffer x)) (JSTyped-offset x) (JSTyped-count x))))
        ((JSError? x)
         (let* ((name (get x 'name))
                (proto (cond ((assoc name error-prototypes) => cdr) (else Error.prototype))))
           (kept x (new-error proto (to-string (get x 'message))))))
        ((JSObject? x)
         (if (or (JSWeakMap? x) (JSProxy? x)) (fail x) (copy-properties x (kept x (new-object)))))
        ;; an object of Gerbil
        (else x)))
     (def (fail x)
       (let (e (new-error Error.prototype (string-append (inspect x) " could not be cloned.")))
         (define-own! e 'name "DataCloneError" HIDDEN)
         (raise e)))
     (clone x))))

(def error-prototypes
  [(cons "TypeError" TypeError.prototype) (cons "RangeError" RangeError.prototype)
   (cons "ReferenceError" ReferenceError.prototype) (cons "SyntaxError" SyntaxError.prototype)
   (cons "URIError" URIError.prototype) (cons "EvalError" EvalError.prototype)])

;;; performance

(def (milliseconds) (* 1000. (time->seconds (current-time))))
(def performance (new-object))
(def time-origin (milliseconds))
(define-own! performance 'timeOrigin time-origin)
(def-functions performance
  ((now) (normalize (- (milliseconds) time-origin))))

;;; TextEncoder and TextDecoder, only for UTF-8

(def TextEncoder.prototype (new-object))
(def TextEncoder
  (make-constructor 'TextEncoder TextEncoder.prototype (needs-new "TextEncoder")
                    (lambda (new-target . _) (new-object (prototype-for new-target TextEncoder.prototype)))))
(def-getters TextEncoder.prototype ((encoding this) "utf-8"))
(def-methods TextEncoder.prototype
  ((encode this str) (js-new Uint8Array (string->bytes (if (undefined? str) "" (to-string str))))))

(def TextDecoder.prototype (new-object))
(def TextDecoder
  (make-constructor 'TextDecoder TextDecoder.prototype (needs-new "TextDecoder")
                    (lambda (new-target (label (undefined)) . _)
                      (unless (or (undefined? label) (member (string-downcase (to-string label)) '("utf-8" "utf8")))
                        (throw-range-error "only utf-8 is supported"))
                      (new-object (prototype-for new-target TextDecoder.prototype)))))
(def-getters TextDecoder.prototype ((encoding this) "utf-8"))
(def-methods TextDecoder.prototype
  ((decode this bytes)
   (if (undefined? bytes)
     ""
     (let (str (bytes->string (js-bytes bytes)))
       ;; a byte order mark isn't part of the text
       (if (and (not (string-empty? str)) (eqv? (string-ref str 0) #\xfeff)) (substring str 1 (string-length str)) str)))))
