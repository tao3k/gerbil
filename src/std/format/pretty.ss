;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Layout over the serde traversal: scanning, escaping and printable slots are shared.
(import :std/io/interface
        :std/io/bio/api
        :std/io/util
        :std/interface
        :std/serde/interface
        :std/serde/serialize
        ./env
        ./ioutil
        ./writer)
(export pretty-object)

(defstruct pretty-text
  ((text  : :string)
   (width : :fixnum))
  final: #t)

(defstruct pretty-group
  ((open   : :string)
   (close  : :string)
   (kind   : :symbol)
   (parts  : :list := [])
   (width  : :fixnum := 0)
   (serial : :t := #f))
  final: #t)

(defstruct pretty-env
  ((groups : :list)
   (plain  : WriteContext)
   (opt    : FormatOpt))
  final: #t)

;; Parts are text, groups, or #f (a soft break). Widths are computed once.
(def (pretty-add! (env   : pretty-env)
                  (part  : :t)
                  (width : :fixnum))
  => :fixnum
  (using (group (car env.groups) : pretty-group)
    (set! group.parts (cons part group.parts))
    (set! group.width (fx+ group.width width)))
  0)

(def (pretty-text! (env  : pretty-env)
                   (text : :string))
  => :fixnum
  (let (width (string-length text))
    (pretty-add! env (pretty-text text width) width)))

(def (pretty-open! (env   : pretty-env)
                   (open  : :string)
                   (close : :string)
                   (kind  : :symbol))
  => :fixnum
  (using (group (pretty-group open: open close: close kind: kind) : pretty-group)
    (set! group.width (fx+ (string-length open) (string-length close)))
    (set! env.groups (cons group env.groups)))
  0)

(def (pretty-close! (env : pretty-env))
  => :fixnum
  (using (group (car env.groups) : pretty-group)
    (set! group.parts (reverse! group.parts))
    (set! env.groups (cdr env.groups))
    (pretty-add! env group group.width)))

(def (pretty-end-field! (env : pretty-env))
  => :void
  (using (group (car env.groups) : pretty-group)
    (when (eq? group.kind 'field)
      (pretty-close! env))))

;; Leaf formatting uses the ordinary writer, including its escaping rules. Its
;; temporary byte buffers come from the IO cache and are released after each leaf.
(defsyntax (defpretty-traits stx)
  (syntax-case stx ()
    ((_ (atom ...) clause ...)
     (with-syntax
         (((atomic-clause ...)
           (map (lambda (method)
                  (with-syntax ((method method)
                                (write (stx-identifier #'ctx "plain.methods." method)))
                    #'(method
                       (lambda (self writer value ctx)
                         (using (plain self.plain : WriteContext)
                           (pretty-text! self
                             (call-with-buffered-writer 'string
                               (lambda ((out : BufferedWriter))
                                 (write out value plain)))))))))
                #'(atom ...))))
       #'(implement WriteTraits pretty-env
           atomic-clause ...
           clause ...)))))

(defpretty-traits
  (write-char write-boolean write-special write-integer write-flonum
   write-ratnum write-cpxnum write-symbol write-keyword write-string write-slot)
  (write-delimiter
   (lambda (self writer ctx)
     (pretty-end-field! self)
     (pretty-add! self #f 1)
     (using (group (car self.groups) : pretty-group)
       (if (eq? group.kind 'object)
         (pretty-open! self "" "" 'field)
         0))))
  (write-field-delimiter
   (lambda (self writer ctx)
     (pretty-text! self " ")))
  (write-pair-delimiter
   (lambda (self writer ctx)
     (pretty-text! self ".")))
  (write-anchor-begin
   (lambda (self writer id ctx)
     (pretty-text! self (string-append "#" (number->string id) "="))))
  (write-anchor-end
   (lambda (self writer ctx)
     0))
  (write-reference
   (lambda (self writer id ctx)
     (pretty-text! self (string-append "#" (number->string id) "#"))))
  (write-object-begin
   (lambda (self writer object ctx)
     (pretty-open! self "#{" "}" 'object)
     (using (group (car self.groups) : pretty-group)
       (when self.opt.serials
         (set! group.serial (object->serial-number object))))
     0))
  (write-object-end
   (lambda (self writer ctx)
     (pretty-end-field! self)
     (pretty-close! self)))
  (write-class
   (lambda (self writer klass ctx)
     (pretty-text! self
       (call-with-buffered-writer 'string
         (lambda ((out : BufferedWriter))
           (out.write-symbol/quote (if self.opt.class-names klass.name klass.id)))))
     (using (group (car self.groups) : pretty-group)
       (if group.serial
         (pretty-text! self (string-append " #" (number->string group.serial)))
         0))))
  (write-list-begin
   (lambda (self writer ctx)
     (pretty-open! self "(" ")" 'list)))
  (write-list-end
   (lambda (self writer ctx)
     (pretty-close! self)))
  (write-vector-begin
   (lambda (self writer value ctx)
     (pretty-open! self "#(" ")" 'vector)))
  (write-vector-end
   (lambda (self writer ctx)
     (pretty-close! self)))
  (write-hvector-begin
   (lambda (self writer value ctx)
     (pretty-open! self (string-append "#" (utf8->string (hvector-prefix value)) "(") ")" 'vector)))
  (write-hvector-end
   (lambda (self writer ctx)
     (pretty-close! self)))
  (write-values-begin
   (lambda (self writer value ctx)
     (pretty-open! self "#[" "]" 'vector)))
  (write-values-end
   (lambda (self writer ctx)
     (pretty-close! self)))
  (write-box-begin
   (lambda (self writer ctx)
     (pretty-open! self "#&" "" 'box)))
  (write-box-end
   (lambda (self writer ctx)
     (pretty-close! self)))
  (write-hash-table
   (lambda (self writer ht ctx)
     (ctx.methods.write-object-begin writer ht ctx)
     (ctx.methods.write-class writer (object-class ht) ctx)
     (ctx.methods.write-delimiter writer ctx)
     (pretty-text! self "object: ")
     (pretty-open! self "#:{" "}" 'table)
     (pretty-text! self
       (call-with-buffered-writer 'string
         (lambda ((out : BufferedWriter))
           (out.write-symbol/quote (##type-id (class-of (&interface-instance-object ht)))))))
     (pretty-add! self #f 1)
     (writer.write-list (hash->list ht) ctx)
     (pretty-close! self)
     (ctx.methods.write-object-end writer ctx))))

(def (pretty-part-width (part : :t))
  => :fixnum
  (cond
   ((pretty-text? part) (using (part :- pretty-text) part.width))
   ((pretty-group? part) (using (part :- pretty-group) part.width))
   (else 1)))

;; Fitting groups stay flat. Broken groups fill a line greedily; each next
;; unbroken run is measured from cached widths, not by rendering it again.
(def (pretty-render (writer          : BufferedWriter)
                    (root            : pretty-group)
                    (width           : :fixnum)
                    (vertical-slots? : :boolean))
  => :fixnum
  (let ((column 0) (written 0))
    (def (emit text)
      (set! written (fx+ written (writer.write-string-utf8 text)))
      (set! column (fx+ column (string-length text))))
    (def (next-width parts)
      (let loop ((rest parts) (size 0))
        (if (or (null? rest) (not (car rest)))
          size
          (loop (cdr rest) (fx+ size (pretty-part-width (car rest)))))))
    (def (render (group : pretty-group) flat?)
      (let* ((vertical? (and vertical-slots? (eq? group.kind 'object)))
             (flat? (or flat? (fx<= (fx+ column group.width) width)))
             (indent (fx+ column (if (eq? group.kind 'list) 2 (string-length group.open)))))
        (emit group.open)
        (let loop ((parts group.parts))
          (unless (null? parts)
            (let (part (car parts))
              (cond
               ((not part)
                (if (and (not vertical?)
                         (or flat?
                             (fx<= (fx+ column 1 (next-width (cdr parts)) (string-length group.close)) width)))
                  (emit " ")
                  (begin
                    (emit "\n")
                    (set! column 0)
                    (emit (make-string indent #\space)))))
               ((pretty-text? part)
                (using (part :- pretty-text) (emit part.text)))
               (else (render part flat?))))
            (loop (cdr parts))))
        (emit group.close)))
    (render root #f)
    written))

;; Type IDs without serial annotations preserve the readable object format.
;; Class names and serials are presentation options. Serials do not pin objects.
(defrule (pretty-width? value)
  (and (fixnum? value) (fxpositive? value)))

(def (pretty-object (writer : BufferedWriter)
                    (value  : :t)
                    (opt    : FormatOpt := (format-options))
                    width: (width :~ pretty-width? :- :fixnum := 80))
  => :fixnum
  (using ((root (pretty-group open: "" close: "" kind: 'root) : pretty-group)
          (plain (format-context opt) : WriteContext)
          (env (pretty-env [root] (@format-env plain (style: FORMAT-WRITE)) opt)
               : pretty-env)
          (ctx (WriteContext plain.scan (WriteTraits env) plain.allow-class?)
               : WriteContext))
    (writer.serialize value ctx)
    (set! root.parts (reverse! root.parts))
    (pretty-render writer root width opt.vertical-slots)))
