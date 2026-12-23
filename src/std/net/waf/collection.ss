;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Translated from OWASP Coraza v3.8.1 (Apache License 2.0): see NOTICE in this directory.
;;; The firewall's collections: what a rule looks at, kept as Coraza v3.8.1 keeps it
;;;
;;; A collection is one of:
;;; - a single: one value (REQUEST_URI, QUERY_STRING...); it always gives one match, even "";
;;; - a map: values under keys, any number per key (TX, ARGS_GET, REQUEST_HEADERS...); keys
;;;   compare lowercased, as Go's strings.ToLower does it, and keep the case they came in;
;;; - the names of a map (REQUEST_HEADERS_NAMES...): each key, as its own value;
;;; - a concatenation of maps or names under another name (ARGS, ARGS_NAMES);
;;; - a size: the length of every key and value of some maps together (ARGS_COMBINED_SIZE).
;;; Values are octet strings, as everywhere in the firewall.
(import :std/text/rx
        ./transform)
(export (struct-out matched single computed)
        cmap new-cmap cmap? cmap-put1! cmap-add! cmap-add-lowered! cmap-set! cmap-set-index! cmap-remove! cmap-reset!
        cmap-get cmap-count cmap-entries
        make-names make-concat make-size
        collection-all collection-find collection-find-rx collection-get key-match?
        lowercase)

;; One value a rule looks at: the variable's name, the key ("" for none) and the value
(defstruct matched
  ((variable :- :string)
   (key      :- :string)
   (value    :- :string))
  final: #t)

;; Go's strings.ToLower, on an octet string; ASCII without upper case is returned as it is
(def go-lowercase (transformation "lowercase"))

(def (lowercase (s : :string)) => :string
  (let ((n (string-length s)))
    (let scan ((i 0))
      (if (fx= i n)
        s
        (let (c (char->integer (string-ref s i)))
          (cond ((fx>= c 128) (:- (go-lowercase s) :string))
                ((fx<= 65 c 90) (ascii-lowercase s i))
                (else (scan (fx+ i 1)))))))))

;; s lowered from i on, or by Go's rules when it isn't ASCII
(def (ascii-lowercase (s :- :string) (i :- :fixnum)) => :string
  (let* ((n (string-length s)) (out (string-copy s)))
    (let loop ((i i))
      (if (fx= i n)
        out
        (let (c (char->integer (string-ref s i)))
          (cond ((fx>= c 128) (:- (go-lowercase s) :string))
                ((fx<= 65 c 90)
                 (string-set! out i (integer->char (fx+ c 32)))
                 (loop (fx+ i 1)))
                (else (loop (fx+ i 1)))))))))

;;; Tables of strings, Gambit's own
(def (new-table) (make-table test: string=?))
(def (tref t (k :- :string)) (table-ref t k []))
(def (tput! t (k :- :string) (v :- :list)) (table-set! t k v))
(def (tkey? t (k :- :string)) => :boolean (and (table-ref t k #f) #t))

;;; Singles
(defstruct single ((value :- :string)) final: #t)

;;; Maps
;; table: the lowered key -> its (key . value)s in their order; order: the lowered keys,
;; newest first; values and names: what every rule reading the whole map gets, as matched
;; under each variable's name (by eq?), kept until the map changes
(defstruct cmap
  ((table           :- :t)
   (order           :- :list)
   (case-sensitive? :- :boolean)
   (values          :- :list)
   (names           :- :list))
  final: #t)

(def (new-cmap (case-sensitive? #f))
  => cmap
  (cmap (new-table) [] (and case-sensitive? #t) [] []))

(def (changed! (m :- cmap))
  (set! m.values [])
  (set! m.names []))

(def (cmap-key (m :- cmap) (key :- :string)) => :string
  (if m.case-sensitive? key (lowercase key)))

(def (cmap-add! (m : cmap) (key : :string) (value : :string))
  => :void
  (cmap-add-lowered! m (cmap-key m key) key value))

;; cmap-add!, with the key lowered already (as cmap-key would)
(def (cmap-add-lowered! (m : cmap) (k : :string) (key : :string) (value : :string))
  => :void
  (changed! m)
  (let (old (tref m.table k))
    (when (null? old)
      (set! m.order (cons k m.order)))
    (tput! m.table k (append old [(cons key value)]))))

;; the key's values replaced by these
(def (cmap-set! (m : cmap) (key : :string) (values : :list))
  => :void
  (changed! m)
  (let (k (cmap-key m key))
    (unless (tkey? (cmap-table m) k)
      (cmap-order-set! m (cons k (cmap-order m))))
    (tput! (cmap-table m) k (map (lambda (v) (cons key v)) values))))

;; the key's value at index replaced, or added after the last
(def (cmap-set-index! (m : cmap) (key : :string) (index : :fixnum) (value : :string))
  => :void
  (changed! m)
  (let* ((k (cmap-key m key))
         (old (tref (cmap-table m) k))
         (entry (cons key value)))
    (cond ((null? old)
           (cmap-order-set! m (cons k (cmap-order m)))
           (tput! (cmap-table m) k [entry]))
          ((fx<= (length old) index)
           (tput! (cmap-table m) k (append old [entry])))
          (else
           (tput! (cmap-table m) k
                      (let loop ((old old) (i 0))
                        (cond ((null? old) [])
                              ((fx= i index) (cons entry (cdr old)))
                              (else (cons (car old) (loop (cdr old) (fx+ i 1)))))))))))

(def (cmap-remove! (m : cmap) (key : :string))
  => :void
  (let (k (cmap-key m key))
    (when (tkey? (cmap-table m) k)
      (changed! m)
      (table-set! (cmap-table m) k)
      (cmap-order-set! m (filter (lambda (x) (not (equal? x k))) (cmap-order m))))))

(def (cmap-reset! (m : cmap))
  => :void
  (unless (null? (cmap-order m))
    (changed! m)
    ;; a few keys are cheaper to take out than a new table to make (MATCHED_VARS, every rule)
    (let (table m.table)
      (let loop ((order m.order) (k 0))
        (cond
         ((null? order))
         ((fx= k 16) (set! m.table (new-table)))
         (else (table-set! table (car order)) (loop (cdr order) (fx+ k 1))))))
    (set! m.order [])))

;; the one value of a key already lowered, as SetIndex(key, 0, value) leaves it
(def (cmap-put1! (m : cmap) (lkey : :string) (key : :string) (value : :string))
  => :void
  (changed! m)
  (unless (tkey? (cmap-table m) lkey)
    (cmap-order-set! m (cons lkey (cmap-order m))))
  (tput! (cmap-table m) lkey [(cons key value)]))

;; the key's values
(def (cmap-get (m : cmap) (key : :string))
  => :list
  (map cdr (tref (cmap-table m) (cmap-key m key))))

;; how many keys
(def (cmap-count (m : cmap))
  => :fixnum
  (table-length (cmap-table m)))

;; every (key . value), in order
(def (cmap-entries (m : cmap))
  => :list
  (let (table (cmap-table m))
    (let loop ((order (cmap-order m)) (out []))
      (if (null? order)
        out
        (loop (cdr order) (append (tref table (car order)) out))))))

;; A key's pattern: a compiled regular expression, or a string for one that is only ^ and
;; letters, digits, _ and - (as CRS's TX:/^header_name_920450_/), read as a prefix
(def (key-match? re (key :- :string)) => :boolean
  (if (string? re)
    (let (k (string-length re))
      (and (fx<= k (string-length key))
           (let loop ((i 0))
             (or (fx= i k)
                 (and (eqv? (string-ref key i) (string-ref re i)) (loop (fx+ i 1)))))))
    (rx-match-octets? re key)))

;; the (key . value)s whose lowered key the regular expression finds
(def (cmap-entries-rx (m : cmap) re)
  (let (table (cmap-table m))
    (let loop ((order (cmap-order m)) (out []))
      (cond ((null? order) out)
            ((key-match? re (:- (car order) :string))
             (loop (cdr order) (append (tref table (car order)) out)))
            (else (loop (cdr order) out))))))

;;; Views
(defstruct names ((cmap :- cmap)) final: #t)

(defstruct concat ((parts :- :list)) final: #t)

(defstruct size ((cmaps :- :list)) final: #t)

(def (size-of (s : size))
  (let loop ((ms (size-cmaps s)) (n 0))
    (if (null? ms)
      n
      (loop (cdr ms)
            (foldl (lambda (e (n :- :fixnum)) (fx+ n (string-length (:- (car e) :string)) (string-length (:- (cdr e) :string))))
                   n (cmap-entries (:- (car ms) cmap)))))))

;;; Computed: a map made when it is read (RULE, which few rules read and every rule changes)
(defstruct computed ((proc :- :t)) final: #t)

(def (computed-cmap (c : computed))
  => cmap
  (let (proc (computed-proc c))
    (if proc (:- (proc) cmap) (new-cmap))))

;;; Finding
(def (append-map f (lst :- :list))
  (let loop ((lst lst :- :list))
    (if (pair? lst) (append (f (car lst)) (loop (cdr lst))) [])))

(def (entries->matched (variable :- :string) (entries :- :list))
  (let loop ((es entries :- :list))
    (if (pair? es)
      (let (e (car es)) (cons (matched variable (car e) (cdr e)) (loop (cdr es))))
      [])))

(def (entries->names (variable :- :string) (entries :- :list))
  (let loop ((es entries :- :list))
    (if (pair? es)
      (let (e (car es)) (cons (matched variable (car e) (car e)) (loop (cdr es))))
      [])))

;; the map's values, or its names, as matched under a variable's name: made once until it changes
(def (cmap-matched (m :- cmap) (variable :- :string))
  (let (hit (assq variable m.values))
    (if hit
      (cdr hit)
      (let (found (entries->matched variable (cmap-entries m)))
        (set! m.values (cons (cons variable found) m.values))
        found))))

(def (cmap-names-of (m :- cmap) (variable :- :string))
  (let (hit (assq variable m.names))
    (if hit
      (cdr hit)
      (let (found (entries->names variable (cmap-entries m)))
        (set! m.names (cons (cons variable found) m.names))
        found))))

;; every value of the collection, as matched under the variable's name
(def (collection-all c (variable : :string))
  => (:- :list)
  (cond ((single? c) [(matched variable "" (single-value c))])
        ((cmap? c) (cmap-matched c variable))
        ((names? c) (cmap-names-of (names-cmap c) variable))
        ((concat? c) (append-map (lambda (p) (collection-all p variable)) (concat-parts c)))
        ((size? c) [(matched variable "" (number->string (size-of c)))])
        ((computed? c) (collection-all (computed-cmap c) variable))
        (else [])))

;; the values under a key (the names of a map look for it as it is, not lowered)
(def (collection-find c (variable : :string) (key : :string))
  => (:- :list)
  (cond ((fx= (string-length key) 0) (if (cmap? c) (collection-all c variable) []))
        ((cmap? c)
         (entries->matched variable (tref (cmap-table c) (cmap-key c key))))
        ((names? c)
         (entries->names variable (tref (cmap-table (names-cmap c)) key)))
        ((concat? c)
         (append-map (lambda (p) (collection-find p variable key)) (concat-parts c)))
        ((computed? c) (collection-find (computed-cmap c) variable key))
        (else [])))

;; the values under the keys a regular expression finds, in their lowered form
(def (collection-find-rx c (variable : :string) re)
  => (:- :list)
  (cond ((cmap? c) (entries->matched variable (cmap-entries-rx c re)))
        ((names? c) (entries->names variable (cmap-entries-rx (names-cmap c) re)))
        ((concat? c)
         (append-map (lambda (p) (collection-find-rx p variable re)) (concat-parts c)))
        ((computed? c) (collection-find-rx (computed-cmap c) variable re))
        (else [])))

;; what a macro reads: the key's values for a map (its names give the values too, as in
;; Coraza), the value of a single, else the first of all; '() when there's nothing
(def (collection-get c (key : :string))
  => (:- :list)
  (cond ((single? c) [(single-value c)])
        ((cmap? c) (cmap-get c key))
        ((names? c) (cmap-get (names-cmap c) key))
        ((concat? c) (append-map (lambda (p) (collection-get p key)) (concat-parts c)))
        ((size? c) [(number->string (size-of c))])
        ((computed? c) (cmap-get (computed-cmap c) key))
        (else [])))
