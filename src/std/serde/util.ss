;;; -*- Gerbil -*-
;;; © vyzo
;;; serde utilities
(import :std/error)
(export #t)

(def (valid-module-namespace? (ns : :string))
  => :boolean
  (let ((len (string-length ns)))
    (and (fx> len 0)
         (not (char=? (string-ref ns 0) #\/))
         (not (char=? (string-ref ns (fx- len 1)) #\/))
         (not (string-index ns #\nul))
         (not (string-index ns #\\))
         (let loop ((i 0) (seg-start 0))
           (if (fx<= i len)
             (if (or (fx= i len) (char=? (string-ref ns i) #\/))
               (let ((seg-len (fx- i seg-start)))
                 (and (fx> seg-len 0)
                      (not (and (fx= seg-len 1) (char=? (string-ref ns seg-start) #\.)))
                      (not (and (fx= seg-len 2)
                                (char=? (string-ref ns seg-start) #\.)
                                (char=? (string-ref ns (fx+ seg-start 1)) #\.)))
                      (loop (fx+ i 1) (fx+ i 1))))
               (let ((c (string-ref ns i)))
                 (and (or (and (char>=? c #\a) (char<=? c #\z))
                          (and (char>=? c #\A) (char<=? c #\Z))
                          (and (char>=? c #\0) (char<=? c #\9))
                          (memv c '(#\_ #\- #\. #\~ #\: #\$ #\! #\? #\+)))
                      (loop (fx+ i 1) seg-start))))
             #t)))))

;; class loader
(def (load-class (name : :string))
  => class
  (def (reference-it)
    (try
     (let ((sym (weak-string->symbol name)))
       (if (##global-var? sym)
         (##global-var-ref sym)
         #!unbound))
     (catch (e)
       (runtime-contract-violation! load-class (global-ref name) e))))

  (when (string-index name #\nul)
    (raise-contract-violation load-class valid-module-namespace? name: name))
  ;; get namespace to find the appropriate module; if empty, it is builtin
  (let (klass
        (cond
         ((string-index name #\#)
          => (lambda (idx)
               (if (fx= idx 0)
                 (reference-it)
                 (let (namespace (substring name 0 idx))
                   (unless (valid-module-namespace? namespace)
                     (raise-contract-violation load-class valid-module-namespace? name: name namespace: namespace))
                   (load-module namespace)
                   (reference-it)))))
         (else
          (reference-it))))
    (when (eq? klass #!unbound)
      (raise-contract-violation load-class class-type-descriptor? name: name))
    (: klass class)))

;; a weak variant of symbol->string that does not inject
;; new entries to the symbol table
(def (weak-string->symbol (str : :string))
  => :symbol
  (cond
   ((##find-interned-symbol str))
   (else
    (runtime-contract-violation! "no interned symbol for string"
                                 (interned? str)
                                 str))))

(def (weak-string->keyword (str : :string))
  => :keyword
  (cond
   ((##find-interned-keyword str))
   (else
    (runtime-contract-violation! "no interned keyword for string"
                                 (interned? str)
                                 str))))
