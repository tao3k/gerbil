;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/error
        :std/format
        (only-in :std/format/env FORMAT-DISPLAY)
        :std/io/util
        :std/serde/interface
        :std/serde/marshal
        :std/serde/unmarshal
        :std/serde/deserialize)
(export pretty-test)

(defclass PrettyConfig
  ((label : :string)
   (items : :list)
   (next  : :t := #f))
  final: #t)
(defobject-untaint PrettyConfig)

(def (pretty value width: (width 80) options: (opt (format-options)))
  (call-with-buffered-writer 'string
    (lambda ((writer : BufferedWriter))
      (pretty-object writer value opt width: width))))

(def pretty-test
  (test-suite "pretty objects and serial references"
    (test-case "dense layout and escaped atoms"
      (check (pretty '(a b (c d))) => "(a b (c d))")
      (check (pretty '(alpha beta gamma delta) width: 18)
             => "(alpha beta gamma\n  delta)")
      (for-each
       (lambda (value)
         (check (read-object-from-string (pretty value width: 16)) => value))
       ['("a\"b" "λ\n" |two words|) '#u8(1 2 3) '#(1/3 1+2i #\newline)
        [#!void #!eof #f #t] (box '(a b))])
      (check-exception (pretty 1 width: 0) ContractViolation?))
    (test-case "readable escaping overrides ambient display style"
      (parameterize ((current-format-opt (FormatOpt style: FORMAT-DISPLAY)))
        (check (pretty '(a "b")) => "(a \"b\")")))
    (test-case "hex escapes retain control characters"
      (let (text (make-string 128))
        (let loop ((i 0))
          (when (fx< i 128)
            (string-set! text i (integer->char i))
            (loop (fx1+ i))))
        (check (read-object-from-string (pretty text)) => text))
      (check (read-object-from-string "\"\\u03bb\"") => "λ"))
    (test-case "escaped symbols remain compatible with the symbolic reader"
      (let (symbol (string->symbol (string #\a (integer->char 1) #\b)))
        (check (read-object-from-string (pretty symbol)) => symbol))
      (check (read-object-from-string "\"\\x3bb;\"") => "λ"))
    (test-case "character literals and binary characters round-trip"
      (let loop ((i 0))
        (when (fx< i 128)
          (let (char (integer->char i))
            (check (read-object-from-string (pretty char)) => char)
            (check (unmarshal (marshal char)) => char))
          (loop (fx1+ i))))
      (check (read-object-from-string "(#\\) #\\λ #\\SOH #\\x03bb)")
             => [#\) #\λ (integer->char 1) #\λ]))
    (test-case "vertical slots in nested objects even when the value fits"
      (let* ((leaf (PrettyConfig label: "leaf" items: []))
             (tree (PrettyConfig label: "root" items: '(one two) next: leaf))
             (options (FormatOpt class-names: #t vertical-slots: #t)))
        (check (pretty tree width: 200 options: options)
               => (string-append "#{PrettyConfig\n  label: \"root\"\n  items: (one two)"
                                 "\n  next: #{PrettyConfig\n          label: \"leaf\""
                                 "\n          items: ()\n          next: #f}}"))
        (check (pretty [leaf] width: 200 options: options)
               => "(#{PrettyConfig\n   label: \"leaf\"\n   items: ()\n   next: #f})")
        (check (pretty leaf options: (FormatOpt class-names: #t))
               => "#{PrettyConfig label: \"leaf\" items: () next: #f}")))
    (test-case "class names, type IDs, and opt-in serial annotations"
      (using (config (PrettyConfig label: "Alice" items: '(alpha beta gamma)) : PrettyConfig)
        (let (text (pretty config width: 30 options: (FormatOpt class-names: #t)))
          (check (string-contains text "#{PrettyConfig ") => 0)
          (check (string-contains text "::t") => #f))
        (let (text (pretty config options: (FormatOpt serials: #t)))
          (check (string-contains text (string-append "#" (number->string (object->serial-number config))))
                 ? integer?))
        (set! config.next config)
        ;; Test modules are interpreted, so register this fixture rather than
        ;; asking the runtime loader for a compiled test module.
        (using ((env (reader-environment) : ReaderEnv)
                (klass PrettyConfig::t : :class))
          (env.ctx.classes.set! (symbol->string klass.id) klass)
          (using (copy (read-object-from-string
                         (pretty config width: 35 options: (FormatOpt vertical-slots: #t))
                         env)
                       : PrettyConfig)
            (check copy.label => "Alice")
            (check copy.items => '(alpha beta gamma))
            (check (eq? copy.next copy) => #t)))))
    (test-case "cycles and shared tails remain readable"
      (let* ((tail (list 'shared 'tail))
             (value (vector (cons 'a tail) tail #f)))
        (set-cdr! (cdr tail) tail)
        (vector-set! value 2 value)
        (let (copy (read-object-from-string (pretty value width: 12)))
          (check (eq? (cdr (vector-ref copy 0)) (vector-ref copy 1)) => #t)
          (check (eq? copy (vector-ref copy 2)) => #t))))
    (test-case "hash tables preserve the reader representation"
      (let (table (make-hash-table))
        (hash-put! table "key" '(one two three))
        (hash-put! table "self" table)
        (let (copy (read-object-from-string (pretty table width: 30)))
          (check (hash-ref copy "key") => '(one two three))
          (check (eq? copy (hash-ref copy "self")) => #t))))
    (test-case "format configuration supplies presentation options"
      (let* ((config (PrettyConfig label: "configured" items: []))
             (serial (string-append " #" (number->string (object->serial-number config)))))
        (parameterize ((current-format-opt (FormatOpt class-names: #t serials: #t)))
          (let (text (call-with-buffered-writer 'string
                        (lambda ((writer : BufferedWriter))
                          (pretty-object writer config))))
            (check (string-contains text "#{PrettyConfig ") => 0)
            (check (string-contains text serial) ? integer?))
          (let (text (pretty config options: (FormatOpt)))
            (check (string-contains text "::t") ? integer?)
            (check (string-contains text serial) => #f)))))
    (test-case "bare decimal serials reject by default or wrap without resolving"
      (check-exception (ReaderOpt serial-number: 123) ContractViolation?)
      (check-exception (read-object-from-string "#123") ParseError?)
      (check-exception (read-object-from-string "(#123)") ParseError?)
      (let (env (reader-environment opt: (ReaderOpt serial-number: 'remote-object)))
        (check (read-object-from-string "#123" env) => '(remote-object 123))
        (check (read-object-from-string "(#123 #456)" env)
               => '((remote-object 123) (remote-object 456)))
        (check-exception (read-object-from-string "#123abc" env) ParseError?)))
    (test-case "local serial lookup preserves identity"
      (let* ((object (list 'live))
             (serial (object->serial-number object))
             (env (reader-environment opt: (ReaderOpt serial-number: #t))))
        (check (eq? object (read-object-from-string (string-append "#" (number->string serial)) env))
               => #t)))
    (test-case "local serials preserve live objects and anchored aliases"
      (let* ((object (make-mutex 'local-reference))
             (serial (object->serial-number object))
             (env (reader-environment opt: (ReaderOpt serial-number: #t)))
             (copy (read-object-from-string (format "(#0=#%d #0#)" serial) env)))
        (check (eq? (car copy) object) => #t)
        (check (eq? (cadr copy) object) => #t)))
    (test-case "cycle labels remain independent of serial policy"
      (for-each
       (lambda (mode)
         (let (copy (read-object-from-string "#123=(x . #123#)"
                      (reader-environment opt: (ReaderOpt serial-number: mode))))
           (check (eq? copy (cdr copy)) => #t)))
       [#f #t 'remote-object]))
    (test-case "quotation, splicing, and end of input"
      (let (env (reader-environment
                 opt: (ReaderOpt quote: 'quote quasiquote: 'quasiquote
                                 unquote: 'unquote unquote-splicing: 'unquote-splicing
                                 syntax: 'syntax quasisyntax: 'quasisyntax
                                 unsyntax: 'unsyntax unsyntax-splicing: 'unsyntax-splicing)))
        (check (read-object-from-string "`(a ,x ,@xs)" env)
               => '(quasiquote (a (unquote x) (unquote-splicing xs))))
        (check (read-object-from-string "#`(a #,x #,@xs)" env)
               => '(quasisyntax (a (unsyntax x) (unsyntax-splicing xs))))
        (check (read-object-from-string "'x" env) => '(quote x))
        (check (eof-object? (read-object-from-string " ; end\n" env)) => #t)))))
