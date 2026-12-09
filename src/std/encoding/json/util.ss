;;; -*- Gerbil -*-
;;; © vyzo
;;; json utilities
(import :std/error
        :std/format/ioutil
        (only-in :std/io/util with-buffered-reader with-buffered-writer)
        :std/io/bio/api
        :std/io/bio/types
        :std/serde/scan
        :std/serde/scanner
        :std/list/alist
        :std/list/list
        :std/list/plist
        :std/list/walist
        (only-in :std/misc/ports read-all-as-string)
        ./env
        ./io
        ./writer
        ./reader)
(export #t)

;;; BufferedReader / BufferedWriter (direct, efficient)

(def* read-json
  ((reader options)
   (with-buffered-reader reader
     (parse-json reader options)))
  ((reader)
   (read-json reader (current-json-read-options)))
  ((reader . args)
   (read-json reader (apply make-JSONReadOptions args))))

(def* write-json
  ((writer obj ctx)
   (let ((wctx (json-write-context ctx)))
     (using (wctx :- JSONWriteContext)
       (when wctx.scan
         (scan-object! obj wctx.scan)))
     (with-buffered-writer writer
       (write-json-object writer obj wctx))))
  ((writer obj)
   (write-json writer obj (json-write-context)))
  ((writer obj . args)
   (write-json writer obj (apply make-JSONWriteOptions args))))

;;; String / bytes convenience

(def (string->json (str : :string)
                   (opt : JSONReadOptions := (current-json-read-options)))
  (u8vector->json (string->utf8 str) opt))

(def* json->string
  ((obj)
   (write-json #f obj (json-write-context)))
  ((obj ctx)
   (write-json #f obj ctx))
  ((obj . args)
   (write-json #f obj (apply make-JSONWriteOptions args))))

(def (u8vector->json (bytes : :u8vector)
                     (opt : JSONReadOptions := (current-json-read-options)))
  (let* ((reader (open-memory-buffered-reader bytes #f))
         (val (parse-json reader opt)))
    (when (eof-object? val)
      (raise-premature-end-of-input u8vector->json "Empty JSON input" bytes))
    ;; Verify trailing bytes are strictly RFC 8259 JSON whitespace (#x20, #x09, #x0a, #x0d).
    (using (bio (&interface-instance-object reader) :- basic-input-buffer)
      (let ((buf bio.buf)
            (rhi bio.rhi))
        (let lp ((i bio.rlo))
          (when (fx< i rhi)
            (let ((b (##u8vector-ref buf i)))
              (if (or (fx= b #x20) (fx= b #x09) (fx= b #x0a) (fx= b #x0d))
                (lp (fx+ i 1))
                (raise-io-error u8vector->json
                                "Unexpected trailing content after JSON value"
                                bytes (integer->char b))))))))
    val))

(def* json->u8vector
  ((obj)
   => :u8vector
   (: (write-json 'u8vector obj (json-write-context)) :u8vector))
  ((obj ctx)
   => :u8vector
   (: (write-json 'u8vector obj ctx) :u8vector)))

;;; Pretty-print variants

(def (pretty-json writer obj
                  scan: (scan #f)
                  indent: (indent 2)
                  style: (style 'standard)
                  sort-keys: (sort-keys #f))
  ;; standard style is the RFC 8259 / jq style; lisp style is compact Lisp-friendly indentation
  (let ((ctx (JSONWriteContext
              (JSONWriteOptions scan: scan sort-keys: sort-keys pretty: style indent: indent))))
    (using (ctx :- JSONWriteContext)
      (when ctx.scan
        (scan-object! obj ctx.scan)))
    (with-buffered-writer writer
      (write-json-object writer obj ctx)
      (writer.write-newline))))

;;; Simple default handling for objects

(def (json->alist json)
  (cond
   ((AList? json) (walist->list json))
   ((hash-table? json) (hash->list json))
   (else (raise-bad-argument json->alist "AList or hash" json))))

(def (trivial-object->json x)
  (check-argument (##structure? x) "structure" x)
  (let ((type (##structure-type x)))
    (walist (map (match <> ([name . index] (cons name (##structure-ref x index type name))))
                 (class-type-printable-slots type)))))

(def (trivial-json->object strukt json (defaults_ #f))
  (def offsets (HashTable (class-type-slot-table strukt)))
  (def slots (class-type-slot-vector strukt))
  (def n (vector-length slots))
  (def (get-pos key)
    (def slot
      (cond
       ((symbol? key) key)
       ((string? key) (##find-interned-symbol key))
       (else #f)))
    (or (and slot (hash-get offsets slot))
        (raise-bad-argument trivial-json->object "json key for struct" [key strukt json])))
  (def object (new-instance strukt))
  (def bound? (make-vector n #f))
  (vector-set! bound? 0 #t)
  (def (handle-slot k v)
    (let (p (get-pos k))
      (when (vector-ref bound? p)
        (raise-bad-argument trivial-json->object "field uniquely defined" [k strukt json]))
      (vector-set! bound? p #t)
      (##structure-set! object v p strukt 'trivial-json-object->struct)))
  (cond
   ((hash-table? json) (hash-for-each handle-slot json))
   ((AList? json) (for-each (lambda (kv) (handle-slot (car kv) (cdr kv))) (walist->list json)))
   (else (raise-bad-argument trivial-json->object "json object" json)))
  (let loop ((p 1) (unbounds '()))
    (if (fx< p n)
      (if (vector-ref bound? p)
        (loop (fx+ p 1) unbounds)
        (let ((slot (vector-ref slots p)))
          (if (and defaults_ (hash-key? defaults_ slot))
            (begin
              (##structure-set! object (hash-ref defaults_ slot) p strukt 'trivial-json-object->struct)
              (loop (fx+ p 1) unbounds))
            (loop (fx+ p 1) (cons slot unbounds)))))
      (unless (null? unbounds)
        (raise-bad-argument trivial-json->object "unbound fields"
                            [(reverse unbounds) strukt json
                             (if defaults_ (hash->list defaults_) '())]))))
  object)

(defmethod {:json :object}
  trivial-object->json)
