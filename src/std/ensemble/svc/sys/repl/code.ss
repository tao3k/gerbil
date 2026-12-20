;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Wire representation of lowered Scheme and results, independent of the expander
(import :std/error
        :std/format
        :std/io/util
        :std/serde/marshal
        :std/serde/unmarshal
        ./interface)
(export encode-repl-code
        decode-repl-code
        repl-result-values
        repl-result
        repl-print)

;; The format writer handles cycles and shared subobjects.
(def (repl-print (value : :t)
                 pretty: (pretty : :boolean := #f)
                 width: (width :~ repl-positive? :- :fixnum := 80)
                 serials: (serials : :boolean := #f)
                 class-names: (class-names : :boolean := #t))
  => (:- :string)
  (if pretty
    (call-with-buffered-writer 'string
      (lambda ((writer : BufferedWriter))
        (pretty-object writer value
          (FormatOpt serials: serials class-names: class-names)
          width: width)))
    (format "%s" value)))

(def (pack-source (code : :t))
  => :t
  (cond
   ((##source? code)
    (let (loc (##source-locat code))
      (ReplSource code: (pack-source (##source-code code))
                  path: (and loc (##container->path (##locat-container loc)))
                  start: (and loc (##locat-start-position loc))
                  end: (and loc (##locat-end-position loc)))))
   ((pair? code) (cons (pack-source (car code)) (pack-source (cdr code))))
   ((vector? code) (vector-map pack-source code))
   ((box? code) (box (pack-source (unbox code))))
   (else code)))

(def (unpack-source (code : :t))
  => :t
  (cond
   ((ReplSource? code)
    (using (source code : ReplSource)
      (##make-source (unpack-source source.code)
                    (and source.path source.start
                         (##make-locat source.path source.start source.end)))))
   ((pair? code) (cons (unpack-source (car code)) (unpack-source (cdr code))))
   ((vector? code) (vector-map unpack-source code))
   ((box? code) (box (unpack-source (unbox code))))
   (else code)))

(def (encode-repl-code (code : :t))
  => :u8vector
  (marshal (pack-source code) (marshal-context dag: #t)))

;; New identifiers are expected in definitions sent by an authorized evaluator.
(def (decode-repl-code (bytes : :u8vector))
  => :t
  (unpack-source
   (unmarshal bytes (unmarshal-environment dag: #t
                      intern-symbol: string->symbol intern-keyword: string->keyword))))

(def (repl-result (values : :list)
                   (mode   :~ (one-of print object))
                   pretty: (pretty : :boolean := #f)
                   width: (width :~ repl-positive? :- :fixnum := 80)
                   serials: (serials : :boolean := #f)
                   class-names: (class-names : :boolean := #t))
  => EvalResult
  (case mode
    ((print)
     (EvalResult mode: mode
                  printed: (map (lambda (value)
                                  (and (not (void? value))
                                       (repl-print value pretty: pretty width: width
                                                   serials: serials class-names: class-names)))
                                values)))
    (else ; object
     (try
      (EvalResult mode: mode
                   payload: (marshal values
                                     (marshal-context allow-class: repl-result-class?)))
      (catch (e)
        (EvalResult mode: mode
                     error: (string-append "result serialization failed: " (exception->string e))))))))

;; Serde can describe these resources, but cannot transfer their live identity.
;; Its class policy checks nested resources as well as the outer result values.
(def (repl-result-class? (klass : :t))
  => :boolean
  (not (ormap (cut subclass? klass <>)
              [procedure::t thread::t continuation::t mutex::t condvar::t port::t foreign::t])))

(def (repl-result-values (result : EvalResult))
  => :list
  (when result.error
    (raise-io-error repl-result-values result.error))
  (if (eq? result.mode 'print)
    result.printed
    (: (unmarshal result.payload
                  (unmarshal-environment intern-symbol: string->symbol
                                         intern-keyword: string->keyword))
       :list)))
