;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the sections of the documentation about a binding, for @doc and gerbil doc
(export show-documentation
        find-documentation
        documented-names
        display-documentation)

(def (index-file)
  (or (getenv "GERBIL_DOC_INDEX" #f)
      (ormap (lambda (directory)
               (let (file (path-expand "doc-index.scm" directory))
                 (and (file-exists? file) file)))
             (load-path))
      (error "There is no doc-index.scm in the load path; make doc-index writes it")))

;; doc/doc-index.ss writes it: (sections (name (module index rank) ...) ...), where sections
;; is a vector of (file line text). It takes a moment to read, so it is read once for a file.
(def last-index #f)                     ; (file . index)
(def (index)
  (let (file (index-file))
    (unless (and last-index (equal? (car last-index) file))
      (set! last-index (cons file (call-with-input-file file read))))
    (cdr last-index)))

(def entry-module car)
(def entry-rank caddr)

(def (all-entries name)
  (let (entry (assq name (cdr (index))))
    (if entry (cdr entry) [])))

(def (example? entry) (= (entry-rank entry) 2))

(def (above? module other)
  (string-prefix? (string-append module "/") other))

;; The best rank first, then the longest path, which is the closest one above a module.
(def (closer? a b)
  (let ((x (entry-rank a)) (y (entry-rank b)))
    (or (< x y)
        (and (= x y)
             (> (string-length (entry-module a)) (string-length (entry-module b)))))))

;; The entries of module and of the ones above it. An example counts only for module itself.
(def (home-entries module name)
  (list-sort closer?
             (filter (lambda (entry)
                       (or (string=? (entry-module entry) module)
                           (and (above? (entry-module entry) module) (not (example? entry)))))
                     (all-entries name))))

;; The entries of all the modules. gerbil or gambit document a binding of the prelude, before
;; a module of std.
(def (other-entries name prelude?)
  (def (place entry)
    (let (module (entry-module entry))
      (cond
       ((string-prefix? "gerbil" module) 0)
       ((string-prefix? (if prelude? "gambit-doc/" "std/") module) 1)
       (else 2))))
  (def (order entry)
    (let (rank (entry-rank entry))
      (+ (if (= rank 3) 100 0) (* 10 (place entry)) rank)))
  (let* ((all (all-entries name))
         (others (filter (lambda (entry) (not (example? entry))) all)))
    (list-sort (lambda (a b) (< (order a) (order b)))
               (if (pair? others) others all))))

;; The module of a binding id, such as std/format/api#format, or #f.
(def (id-module id)
  (let (end (or (string-index id #\[) (string-index id #\#)))
    (and end (substring id 0 end))))

;; The entries for name, the best first; id is the id of its binding, or #f if it has none.
;; gerbil/js/library.js does the same.
(def (binding-entries id name)
  (let* ((module (and id (id-module id)))
         (home (if module (home-entries module name) [])))
    (if (pair? home)
      home
      (other-entries name (and id (not (and module (string-prefix? "std/" module))))))))

;; The entries for the name that a module exports: its own, those of the modules above it, or
;; those of the modules below it, as it can export their bindings. If module is #f, they are
;; those of all the modules, with a binding of the prelude first.
(def (find-documentation module name)
  (let (home (if module (home-entries module name) (other-entries name #t)))
    (if (or (pair? home) (not module))
      home
      (list-sort closer?
                 (filter (lambda (entry)
                           (and (above? module (entry-module entry)) (not (example? entry))))
                         (all-entries name))))))

;; The names that the page of a module documents.
(def (documented-names module)
  (filter-map (lambda (entry)
                (and (find (lambda (e) (and (string=? (entry-module e) module) (< (entry-rank e) 2)))
                           (cdr entry))
                     (car entry)))
              (cdr (index))))

;; the fences are only for the site
(def (fence? line)
  (let loop ((i 0))
    (and (< i (string-length line))
         (if (char=? (string-ref line i) #\space)
           (loop (+ i 1))
           (let (rest (substring line i (string-length line)))
             (or (string-prefix? ":::" rest) (string-prefix? "```" rest)))))))

;; Show the first entry, and where the others are.
(def (display-documentation entries)
  (with* (([entry . others] entries)
          ([module section _] entry)
          ([file line text] (vector-ref (car (index)) section)))
    (displayln ";; :" module "  (" file ":" line ")")
    (for-each (lambda (line) (unless (fence? line) (displayln line)))
              (string-split text #\newline))
    (let loop ((others others) (seen [module]))
      (match others
        ([other . rest]
         (let (module (entry-module other))
           (if (member module seen)
             (loop rest seen)
             (begin
               (display (if (null? (cdr seen)) ";; also in: :" ", :"))
               (display module)
               (loop rest (cons module seen))))))
        (else (unless (null? (cdr seen)) (newline)))))))

;; Show the documentation of a binding; id is its id, or #f if name isn't bound.
(def (show-documentation id name)
  (let (entries (binding-entries id name))
    (if (pair? entries)
      (display-documentation entries)
      (displayln "No documentation for " name))
    (void)))
