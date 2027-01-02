;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Typed Relocatable Stage-0 Frontend CAS (with `.ssi`/`.ssxi`
;;; Semantic Early Cutoff) and Declarative Incremental Workspace Projection
;;; Reconciler (`lib/.make/cas-projection.sexp`) for Zero-`gerbil clean` Workflows.

(import :std/error
        :std/misc/ports
        :std/string/misc
        :std/string/path
        :std/sync/atomic
        ./toolchain
        ./store
        ./stat-index)
(export
  +cas-projection-filename+
  cas-stage0-lookup!
  cas-stage0-commit!
  expected-module-relpaths-from-stage0
  cas-with-projection-session
  cas-projection-record-module!
  cas-projection-reconcile-buildspec!
  cas-projection-clean-modules!
  cas-projection-stats)

(def +cas-projection-filename+ ".make/cas-projection.sexp")
(def +cas-projection-magic+    'gerbil-cas-projection)

(def +stage0-hits-box+     (make-padded-atomic-fxbox 0))
(def +stage0-misses-box+   (make-padded-atomic-fxbox 0))
(def +stage0-torn-aborts+  (make-padded-atomic-fxbox 0))
(def +pruned-outputs-box+  (make-padded-atomic-fxbox 0))
(def +pruned-modules-box+  (make-padded-atomic-fxbox 0))

(def (cas-projection-stats)
  => List
  [stage0-hits:        (atomic-fxbox-ref +stage0-hits-box+ 'relaxed)
   stage0-misses:      (atomic-fxbox-ref +stage0-misses-box+ 'relaxed)
   stage0-torn-aborts: (atomic-fxbox-ref +stage0-torn-aborts+ 'relaxed)
   pruned-outputs:     (atomic-fxbox-ref +pruned-outputs-box+ 'relaxed)
   pruned-modules:     (atomic-fxbox-ref +pruned-modules-box+ 'relaxed)])

;;;----------------------------------------------------------------------------
;;; Path Relativization Helpers (Cross-Worktree Relocatability)

(def (ensure-trailing-slash (dir : :string))
  => :string
  (if (string-suffix? "/" dir) dir (string-append dir "/")))

(def (safe-rel-path? (rel : :string))
  => :boolean
  (:- (and (not (string-empty? rel))
           (not (char=? (string-ref rel 0) #\/))
           (not (member ".." (string-split rel #\/)))
           #t)
      :boolean))

(def (relativize-under (abs-path : :string) (root-dir : :string))
  => (Maybe :string)
  (let* ((np (path-normalize (path-expand abs-path)))
         (nr (ensure-trailing-slash (path-normalize (path-expand root-dir)))))
    (if (not (string-prefix? nr np))
      #f
      (let (rel (substring np (string-length nr) (string-length np)))
        (and (safe-rel-path? rel) rel)))))

(def (relativize-native-jobs (jobs : List) (libdir : :string))
  => (Maybe List)
  (:- (let lp ((rest jobs :- List) (acc '() :- List))
        (if (null? rest)
          (reverse acc)
          (match (car rest)
            (['gsc 1 path dir _prog opts]
             (let* ((full (path-expand (: path :string) (: dir :string)))
                    (rel  (relativize-under full libdir)))
               (and rel
                    (lp (cdr rest) (cons ['gsc-rel 2 rel opts] acc)))))
            (else #f))))
      (Maybe List)))

(def (rehydrate-native-jobs (rel-jobs : List)
                            (libdir   : :string)
                            (exec-dir : :string)
                            (gsc-prog : :string))
  => List
  (map
   (lambda (j)
     (match j
       (['gsc-rel 2 rel opts]
        ['gsc 1 (path-expand (: rel :string) libdir) exec-dir gsc-prog opts])
       (else (error "invalid cached Stage-0 native job" j))))
   rel-jobs))

;;;----------------------------------------------------------------------------
;;; Relocatable Stage-0 Frontend CAS + Semantic Interface Early Cutoff

(def (phase-obj-ext? (entry : :string))
  => :boolean
  (let ((dot-o (string-rindex entry #\.))
        (len   (string-length entry)))
    (:- (and dot-o
             (fx> len (fx+ dot-o 2))
             (char=? (string-ref entry (fx+ dot-o 1)) #\o)
             (let lp ((i (fx+ dot-o 2) :- :fixnum))
               (or (fx= i len)
                   (let (ch (string-ref entry i))
                     (and (char>=? ch #\0) (char<=? ch #\9)
                          (lp (fx1+ i)))))))
        :boolean)))

(def (parse-positive-phase-entry (entry : :string) (stem : :string))
  => (Maybe :pair)
  ;; Match `<stem>~<k>.scm` or `<stem>~<k>.o<digits>` for any positive integer phase k >= 1.
  (let* ((pfx  (string-append stem "~"))
         (plen (string-length pfx))
         (elen (string-length entry)))
    (:- (and (string-prefix? pfx entry)
             (fx> elen plen)
             (let lp ((i plen :- :fixnum) (k 0 :- :fixnum))
               (if (fx>= i elen)
                 #f
                 (let (ch (string-ref entry i))
                   (cond
                    ((and (char>=? ch #\0) (char<=? ch #\9))
                     (lp (fx1+ i) (fx+ (fx* k 10) (fx- (char->integer ch) (char->integer #\0)))))
                    ((and (fx> i plen) (fx> k 0) (char=? ch #\.))
                     (cond
                      ((string-suffix? ".scm" entry) (cons k 'scm))
                      ((phase-obj-ext? entry)        (cons k 'obj))
                      (else #f)))
                    (else #f))))))
        (Maybe :pair))))

(def (index-dir-phase-entries (dir : :string))
  => HashTable
  ;; Scan `dir` once and group `<stem>~<k>.scm` / `<stem>~<k>.o<digits>` (k >= 1) by stem.
  (let (by-stem (make-hash-table))
    (when (and (file-exists? dir) (eq? (file-info-type (file-info dir #f)) 'directory))
      (for-each
        (lambda (name)
          (let (tilde (string-index name #\~))
            (when (and tilde (fx> tilde 0))
              (let* ((stem   (substring name 0 tilde))
                     (parsed (parse-positive-phase-entry name stem)))
                (when parsed
                  (hash-put! by-stem stem
                             (cons (vector (car parsed) (cdr parsed) (path-expand name dir))
                                   (hash-ref by-stem stem '()))))))))
        (list-sort string<? (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot]))))
    by-stem))

(def (collect-expander-phase-digests (store : CasStore)
                                     (base-no-ext : :string)
                                     (ssi-path : :string)
                                     (dir-index-cache :? HashTable := #f))
  (let* ((dir      (path-directory base-no-ext))
         (stem     (path-strip-directory base-no-ext))
         (ssib     (string-append base-no-ext ".ssib"))
         (ssxi-ssb (string-append base-no-ext ".ssxi.ssb"))
         (dir-tbl  (if dir-index-cache
                     (or (hash-get dir-index-cache dir)
                         (let (t (index-dir-phase-entries dir))
                           (hash-put! dir-index-cache dir t)
                           t))
                     (index-dir-phase-entries dir)))
         (entries  (hash-ref dir-tbl stem '()))
         (scm-by-k (make-hash-table-eq))
         (obj-by-k (make-hash-table-eq))
         (phases   (make-hash-table-eq)))
    ;; Scan all positive syntax-phase artifacts (`~k.scm`, `~k.o<n>` for any k >= 1),
    ;; preferring alpha-canonical `~k.scm` over native `.o*` when both exist.
    (for-each
      (lambda (rec)
        (let ((k    (: (vector-ref rec 0) :fixnum))
              (kind (: (vector-ref rec 1) :symbol))
              (full (: (vector-ref rec 2) :string)))
          (hash-put! phases k #t)
          (if (eq? kind 'scm)
            (hash-put! scm-by-k k full)
            (hash-put! obj-by-k k (cons full (hash-ref obj-by-k k '()))))))
      entries)
    (let* ((sorted-ks (list-sort fx< (hash-keys phases)))
           (phase-digs
            (apply append
                   (map (lambda (k)
                          (let (scm-p (hash-get scm-by-k k))
                            (if scm-p
                              (let (d (cas-alpha-canonical-scm-digest (: scm-p :string) store))
                                (if d (list (cons k d)) '()))
                              (filter-map
                               (lambda (op)
                                 (let (d (cas-file-sha256-memo (: op :string) store))
                                   (and d (cons k d))))
                               (list-sort string<? (hash-ref obj-by-k k '()))))))
                        sorted-ks)))
           (db1      (and (file-exists? ssib)     (cas-file-sha256-memo ssib store)))
           (db2      (and (file-exists? ssxi-ssb) (cas-file-sha256-memo ssxi-ssb store)))
           (phi-list (append phase-digs (filter (lambda (x) x) [db1 db2])))
           (has-for-syntax?
            (and (pair? phi-list)
                 (let (cached (cas-stat-cache-get store ssi-path 'ssi-has-fs))
                   (if (boolean? cached)
                     cached
                     (let (fs?
                           (with-catch
                            (lambda (_) #t)
                            (lambda ()
                              (let (txt (read-file-string ssi-path))
                                (and (or (string-contains txt "phi:")
                                         (string-contains txt "(in: 1")
                                         (string-contains txt "(in: +1"))
                                     #t)))))
                       (cas-stat-cache-put! store ssi-path 'ssi-has-fs fs?)
                       fs?))))))
      (values phi-list has-for-syntax?))))

;; Extract module IDs imported by an `.ssi` interface file separated into
;; phi-0 runtime/interface imports vs positive-phase (`phi: +k` / `in: +k`)
;; compile-time imports so Stage-0 CAS tracks exact phase-shifted dependencies
;; (e.g., A imports B whose macro runs helper C~0.o1 at expand time).
(def (extract-ssi-phase-imports (ssi-path : :string) (store :? CasStore := #f))
  (let (cached (and store (cas-stat-cache-get store ssi-path 'ssi-phase-imports)))
    (if (and (pair? cached) (list? (car cached)) (list? (cdr cached)))
      (values (car cached) (cdr cached))
      (begin
        (let ((res-phi0 '()) (res-phipos '()))
          (def (colon-sym->mod-id s)
            (and (symbol? s)
                 (let (str (symbol->string s))
                   (and (fx> (string-length str) 1)
                        (char=? (string-ref str 0) #\:)
                        (not (string=? str ":<root>"))
                        (string->symbol (substring str 1 (string-length str)))))))
          (let ((phi0-box    (box '()))
                (phi-pos-box (box '())))
            (def (record-id! id (phi : :fixnum))
              (if (fx> phi 0)
                (set-box! phi-pos-box (cons id (unbox phi-pos-box)))
                (set-box! phi0-box (cons id (unbox phi0-box)))))
            (def (spec-max-phase-delta clauses)
              (let lp ((cs clauses) (acc 0 :- :fixnum))
                (if (not (pair? cs))
                  acc
                  (let (c (car cs))
                    (lp (cdr cs)
                        (if (and (pair? c) (fixnum? (car c))
                                 (pair? (cdr c))
                                 (pair? (cddr c)) (fixnum? (caddr c)))
                          (let (d (fx- (: (car c) :fixnum) (: (caddr c) :fixnum)))
                            (if (fx> d acc) d acc))
                          acc))))))
            (def (collect-import-spec spec (phi : :fixnum))
              (cond
               ((colon-sym->mod-id spec) => (lambda (id) (record-id! id phi)))
               ((pair? spec)
                (let (hd (car spec))
                  (cond
                   ((eq? hd 'spec:)
                    (when (pair? (cdr spec))
                      (let ((target    (cadr spec))
                            (max-delta (spec-max-phase-delta (cddr spec))))
                        (collect-import-spec target phi)
                        (when (and (fx> max-delta 0) (fx> (fx+ phi max-delta) 0))
                          (collect-import-spec target (fx+ phi max-delta))))))
                   ((eq? hd 'phi:)
                    (when (pair? (cdr spec))
                      (let ((delta (cadr spec))
                            (rest  (cddr spec)))
                        (if (fixnum? delta)
                          (for-each (cut collect-import-spec <> (fx+ phi delta)) rest)
                          (for-each (cut collect-import-spec <> phi) (cdr spec))))))
                   ((eq? hd 'in:)
                    (when (pair? (cdr spec))
                      (collect-import-spec (cadr spec) phi)))
                   ((memq hd '(import: runtime:))
                    (for-each (cut collect-import-spec <> phi) (cdr spec)))
                   (else
                    (for-each (cut collect-import-spec <> phi) spec)))))))
            (def (walk-form form (phi : :fixnum := 0))
              (when (pair? form)
                (let (hd (car form))
                  (cond
                   ((eq? hd '%#import)
                    (for-each (cut collect-import-spec <> phi) (cdr form)))
                   ((eq? hd '%#begin)
                    (for-each (cut walk-form <> phi) (cdr form)))
                   ((eq? hd '%#begin-syntax)
                    (for-each (cut walk-form <> (fx1+ phi)) (cdr form)))
                   ((eq? hd '%#module)
                    (when (pair? (cdr form))
                      (for-each (cut walk-form <> phi) (cddr form))))))))
            (with-catch void
              (lambda ()
                (call-with-input-file ssi-path
                  (lambda (port)
                    (let lp ()
                      (let (datum (read port))
                        (cond
                         ((eof-object? datum) (void))
                         ((eq? datum 'prelude:)
                          (let (p (read port))
                            (let (id (colon-sym->mod-id p))
                              (when id (record-id! id 0)))
                            (lp)))
                         ((memq datum '(package: namespace:))
                          (read port)
                          (lp))
                         ((pair? datum)
                          (walk-form datum)
                          (lp))
                         (else (lp)))))))))
            (set! res-phi0 (unbox phi0-box))
            (set! res-phipos (unbox phi-pos-box)))
          (when store
            (cas-stat-cache-put! store ssi-path 'ssi-phase-imports (cons res-phi0 res-phipos)))
          (values res-phi0 res-phipos))))))

;; Inspect a Gerbil source file (and its static includes) with Scheme's native
;; reader to collect module IDs imported at compile-time phase (`for-syntax`,
;; `(phi: +k ...)`, `begin-syntax` / `begin-for-syntax`).
;; Returns `(values phi-pos-ids all-for-syntax?)` where `all-for-syntax?` is `#t`
;; if a relative/unresolved syntax-phase import is present (fail-closed).
(def (collect-source-syntax-phase-imports (srcpath : :string))
  (def (colon-sym->mod-id s)
    (and (symbol? s)
         (let (str (symbol->string s))
           (and (fx> (string-length str) 1)
                (char=? (string-ref str 0) #\:)
                (not (string=? str ":<root>"))
                (string->symbol (substring str 1 (string-length str)))))))
  (let ((visited      (make-hash-table))
        (phi-pos-ids  (make-hash-table-eq))
        (all-fs?      #f))
    (def (walk-import-spec spec (phi : :fixnum))
      (cond
       ((symbol? spec)
        (when (fx> phi 0)
          (let (id (colon-sym->mod-id spec))
            (if id
              (hash-put! phi-pos-ids id #t)
              (set! all-fs? #t)))))
       ((string? spec)
        (when (fx> phi 0)
          (set! all-fs? #t)))
       ((pair? spec)
        (let (hd (car spec))
          (cond
           ((memq hd '(only-in except-in rename-in prefix-in))
            (when (pair? (cdr spec))
              (walk-import-spec (cadr spec) phi)))
           ((eq? hd 'for-syntax)
            (for-each (cut walk-import-spec <> (fx1+ phi)) (cdr spec)))
           ((eq? hd 'for-template)
            (for-each (cut walk-import-spec <> (fx1- phi)) (cdr spec)))
           ((memq hd '(phi: in:))
            (when (and (pair? (cdr spec)) (pair? (cddr spec)))
              (let (delta (cadr spec))
                (if (fixnum? delta)
                  (for-each (cut walk-import-spec <> (fx+ phi delta)) (cddr spec))
                  (when (fx> phi 0) (set! all-fs? #t))))))
           ((eq? hd 'group-in)
            (when (and (fx> phi 0) (pair? (cdr spec)) (symbol? (cadr spec)))
              (let (pfx (symbol->string (cadr spec)))
                (for-each
                  (lambda (sub)
                    (if (symbol? sub)
                      (let (id (colon-sym->mod-id
                                (string->symbol (string-append pfx "/" (symbol->string sub)))))
                        (if id
                          (hash-put! phi-pos-ids id #t)
                          (set! all-fs? #t)))
                      (set! all-fs? #t)))
                  (cddr spec)))))
           ((eq? hd 'import:)
            (for-each (cut walk-import-spec <> phi) (cdr spec)))
           (else
            (when (fx> phi 0) (set! all-fs? #t))))))))
    (def (walk-form form (cur-dir : :string) (phi : :fixnum))
      (when (pair? form)
        (let (hd (car form))
          (cond
           ((memq hd '(import %#import))
            (for-each (cut walk-import-spec <> phi) (cdr form)))
           ((memq hd '(begin-syntax begin-for-syntax))
            (for-each (cut walk-form <> cur-dir (fx1+ phi)) (cdr form)))
           ((memq hd '(begin %#begin module))
            (for-each (cut walk-form <> cur-dir phi) (cdr form)))
           ((eq? hd 'cond-expand)
            (for-each
              (lambda (clause)
                (when (pair? clause)
                  (for-each (cut walk-form <> cur-dir phi) (cdr clause))))
              (cdr form)))
           ((and (memq hd '(include ##include))
                 (pair? (cdr form))
                 (string? (cadr form)))
            (let* ((full (path-expand (: (cadr form) :string) cur-dir))
                   (np   (with-catch (lambda (_) full) (lambda () (path-normalize full)))))
              (when (and (file-exists? np) (not (hash-key? visited np)))
                (scan-file! np phi))))))))
    (def (scan-file! (path : :string) (phi : :fixnum))
      (hash-put! visited path #t)
      (let (dir (path-directory path))
        (unless (with-catch (lambda (_) #f)
                  (lambda ()
                    (call-with-input-file path
                      (lambda (port)
                        (let lp ()
                          (let (form (read port))
                            (unless (eof-object? form)
                              (cond
                               ((memq form '(prelude: package: namespace:))
                                (read port))
                               (else
                                (walk-form form dir phi)))
                              (lp))))))
                    #t))
          (set! all-fs? #t))))
    (let (norm (with-catch (lambda (_) srcpath) (lambda () (path-normalize srcpath))))
      (if (file-exists? norm)
        (scan-file! norm 0)
        (set! all-fs? #t)))
    (values phi-pos-ids all-fs?)))

(def (resolve-import-interface-digests (store           : CasStore)
                                       (tc              : CasToolchain)
                                       (dep-ids         : List)
                                       (libdir          : :string)
                                       (search-paths    : List)
                                       syntax-dep-set:  (syntax-dep-set  :? HashTable := #f)
                                       all-for-syntax?: (all-for-syntax? : :boolean := #f))
  => (Maybe List)
  (let* ((roots       (cons libdir search-paths))
         ;; `seen-level`: mod-id -> 0 (interface/syntax only) or 1 (compile-time runtime executed)
         (seen-level  (make-hash-table-eq))
         (iface-map   (make-hash-table-eq))
         (rt-map      (make-hash-table-eq))
         (dir-cache   (make-hash-table))
         (init-queue
          (map (lambda (id)
                 (let (fs? (or all-for-syntax?
                               (and syntax-dep-set (hash-key? syntax-dep-set id) #t)))
                   (cons id (if fs? 1 0))))
               dep-ids)))
    (:- (let lp ((queue init-queue :- List))
          (if (null? queue)
            (let ((sorted-iface
                   (list-sort (lambda (a b)
                                (string<? (symbol->string (: (car a) :symbol))
                                          (symbol->string (: (car b) :symbol))))
                              (hash-values iface-map)))
                  (sorted-rt
                   (list-sort (lambda (a b)
                                (string<? (symbol->string (: (cadr a) :symbol))
                                          (symbol->string (: (cadr b) :symbol))))
                              (hash-values rt-map))))
              (append sorted-iface sorted-rt))
            (let* ((item     (car queue))
                   (id       (: (car item) :symbol))
                   (lvl      (: (cdr item) :fixnum))
                   (rest     (cdr queue))
                   (rel-base (symbol->string id))
                   (prev-lvl (hash-ref seen-level id -1)))
              (cond
               ((or (fx>= prev-lvl lvl)
                    (string-prefix? "gerbil/" rel-base))
                (lp rest))
               (else
                (hash-put! seen-level id lvl)
                (let find-root ((rs roots :- List))
                  (if (null? rs)
                    #f
                    (let* ((r   (: (car rs) :string))
                           (ssi (path-expand (string-append rel-base ".ssi") r)))
                      (if (file-exists? ssi)
                        (let* ((base-no-ext (path-strip-extension ssi))
                               (ssi-dig     (cas-semantic-interface-digest ssi store))
                               (ssxi        (string-append base-no-ext ".ssxi"))
                               (ssxi-dig    (and (file-exists? ssxi)
                                                 (cas-semantic-interface-digest ssxi store))))
                          (let-values (((phi-digs has-fs?)
                                        (collect-expander-phase-digests store base-no-ext ssi dir-cache))
                                       ((phi0-ids phi-pos-ids)
                                        (extract-ssi-phase-imports ssi store)))
                            (and ssi-dig
                                 (begin
                                   (unless (hash-key? iface-map id)
                                     (hash-put! iface-map id
                                                (if (null? phi-digs)
                                                  (list id ssi-dig ssxi-dig)
                                                  (list id ssi-dig ssxi-dig phi-digs))))
                                   ;; Level 1 (compile-time executed module via `for-syntax` /
                                   ;; `phi: +k`): digest its runtime artifact and propagate level 1
                                   ;; across all transitive imports. Prefer alpha-canonical `~0.scm`
                                   ;; for pure-Scheme modules so async parallel `~0.o1` completion
                                   ;; timing and C-vs-native backend switches never perturb Stage-0
                                   ;; keys or trigger false torn-commit aborts; use `~0.o1` for FFI
                                   ;; modules (where external C headers affect runtime behavior) or
                                   ;; pre-installed libraries whose `~0.scm` was stripped.
                                   (when (fx> lvl 0)
                                     (let* ((o1-p  (string-append base-no-ext "~0.o1"))
                                            (scm-p (string-append base-no-ext "~0.scm"))
                                            (rt-d  (cond
                                                    ((file-exists? scm-p)
                                                     (let-values (((_d ffi? _nh?) (cas-scm-file-info scm-p store)))
                                                       (if (and ffi? (file-exists? o1-p))
                                                         (cas-file-sha256-memo o1-p store)
                                                         (cas-alpha-canonical-scm-digest scm-p store))))
                                                    ((file-exists? o1-p)
                                                     (cas-file-sha256-memo o1-p store))
                                                    (else #f))))
                                       (when rt-d
                                         (hash-put! rt-map id (list 'for-syntax-rt id rt-d)))))
                                   (let* ((next-phi0-lvl (if (or (fx> lvl 0) has-fs?) 1 0))
                                          (q1 (foldl (lambda (tid q) (cons (cons tid next-phi0-lvl) q))
                                                     rest phi0-ids))
                                          (q2 (foldl (lambda (tid q) (cons (cons tid 1) q))
                                                     q1 phi-pos-ids)))
                                     (lp q2))))))
                        (find-root (cdr rs)))))))))))
        (Maybe List))))

(def (glob-pattern-string? (s : :string))
  => :boolean
  (:- (or (string-index s #\*) (string-index s #\?)) :boolean))

(def (glob-segment-match? (pat : :string) (str : :string))
  => :boolean
  (let ((plen (string-length pat))
        (slen (string-length str)))
    (:- (let lp ((pi 0 :- :fixnum) (si 0 :- :fixnum))
          (cond
           ((and (fx= pi plen) (fx= si slen)) #t)
           ((fx= pi plen) #f)
           ((char=? (string-ref pat pi) #\*)
            (or (lp (fx1+ pi) si)
                (and (fx< si slen) (lp pi (fx1+ si)))))
           ((and (fx< si slen)
                 (or (char=? (string-ref pat pi) #\?)
                     (char=? (string-ref pat pi) (string-ref str si))))
            (lp (fx1+ pi) (fx1+ si)))
           (else #f)))
        :boolean)))

(def (glob-path-match? (pat-segs : List) (path-segs : List))
  => :boolean
  (match [pat-segs path-segs]
    ([[] []] #t)
    ([["**" . ps] _]
     (or (glob-path-match? ps path-segs)
         (and (pair? path-segs) (glob-path-match? pat-segs (cdr path-segs)))))
    ([[p . ps] [s . ss]]
     (and (glob-segment-match? (: p :string) (: s :string))
          (glob-path-match? ps ss)))
    (else #f)))

(def (collect-regular-files-under (root : :string))
  => List
  (let ((acc     '())
        (visited (make-hash-table)))
    (def (walk dir)
      (when (and (file-exists? dir)
                 (with-catch (lambda (_) #f)
                   (lambda () (eq? (file-info-type (file-info dir #t)) 'directory))))
        (let (nd (with-catch (lambda (_) dir) (lambda () (path-normalize dir))))
          (unless (hash-key? visited nd)
            (hash-put! visited nd #t)
            (for-each
              (lambda (name)
                (unless (string-prefix? "." name)
                  (let (full (path-expand name dir))
                    (with-catch void
                      (lambda ()
                        (let (t (file-info-type (file-info full #t)))
                          (cond
                           ((eq? t 'directory) (walk full))
                           ((eq? t 'regular)   (set! acc (cons full acc))))))))))
              (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot]))))))
    (walk root)
    (list-sort string<? acc)))

(def (digest-extra-inputs (store        : CasStore)
                          (srcdir       : :string)
                          (extra-inputs : List))
  => (Maybe List)
  (def (add-entry acc key val)
    (if (assoc key acc) acc (cons (cons key val) acc)))
  (def (digest-rel-files files acc)
    (let lp ((fs files :- List) (cur acc :- List))
      (match fs
        ([] cur)
        ([[rel . full] . rest]
         (if (assoc rel cur)
           (lp rest cur)
           (let (dig (cas-file-sha256-memo (: full :string) store))
             (and dig (lp rest (cons (cons rel dig) cur)))))))))
  (:- (let lp ((xs extra-inputs :- List) (acc '() :- List))
        (match xs
          ([] (list-sort (lambda (a b) (string<? (car a) (car b))) acc))
          ([raw . rest]
           (let (s (: raw :string))
             (cond
              ((glob-pattern-string? s)
               (let* ((pat-segs (filter (lambda (seg) (not (string-empty? seg)))
                                        (string-split s #\/)))
                      (matched  (filter-map
                                 (lambda (full)
                                   (let (rel (relativize-under full srcdir))
                                     (and rel
                                          (glob-path-match? pat-segs (string-split rel #\/))
                                          (cons rel full))))
                                 (collect-regular-files-under srcdir)))
                      (next     (digest-rel-files matched
                                  (add-entry acc (string-append "glob:" s)
                                             (number->string (length matched))))))
                 (and next (lp rest next))))
              (else
               (let* ((full    (path-expand s srcdir))
                      (is-dir? (and (file-exists? full)
                                    (with-catch (lambda (_) #f)
                                      (lambda () (eq? (file-info-type (file-info full #t)) 'directory))))))
                 (if is-dir?
                   (let* ((files   (map (lambda (fp) (cons (or (relativize-under fp srcdir) fp) fp))
                                        (collect-regular-files-under full)))
                          (dir-rel (or (relativize-under full srcdir) s))
                          (next    (digest-rel-files files
                                     (add-entry acc (string-append "dir:" dir-rel)
                                                (number->string (length files))))))
                     (and next (lp rest next)))
                   (let* ((rel  (or (relativize-under full srcdir) s))
                          (next (digest-rel-files [(cons rel full)] acc)))
                     (and next (lp rest next)))))))))))
      (Maybe List)))

(def (stage0-action-key (store        : CasStore)
                        (tc           : CasToolchain)
                        (pkg-prefix   :? :string)
                        (mod-id       : :symbol)
                        (srcpath      : :string)
                        (srcdir       : :string)
                        (libdir       : :string)
                        (search-paths : List)
                        (import-ids   : List)
                        (extra-inputs : List)
                        (gxc-opts-sig : List))
  => (Maybe :string)
  (let-values (((src-dig nh?) (cas-source-file-info srcpath store)))
    (if (or (not (string? src-dig)) nh?)
      #f
      (let-values (((syntax-dep-set all-fs?) (collect-source-syntax-phase-imports srcpath)))
        (let ((tc-epoch   (cas-toolchain-epoch (cas-store-root store) tc.abi-key))
              (rel-src    (or (relativize-under srcpath srcdir)
                              (path-strip-directory srcpath)))
              (iface-digs (resolve-import-interface-digests
                           store tc import-ids libdir search-paths
                           syntax-dep-set: syntax-dep-set
                           all-for-syntax?: all-fs?))
              (extra-digs (digest-extra-inputs store srcdir extra-inputs)))
          (and iface-digs
               extra-digs
               (cas-sha256-hex-string
                (call-with-output-string
                 (lambda (p)
                   (write (list 'gerbil-stage0
                                tc.abi-key
                                tc-epoch
                                pkg-prefix
                                mod-id
                                rel-src
                                src-dig
                                gxc-opts-sig
                                iface-digs
                                extra-digs)
                          p))))))))))

(def (cas-stage0-lookup! (store        : CasStore)
                         (pkg-prefix   :? :string)
                         (mod-id       : :symbol)
                         (srcpath      : :string)
                         (srcdir       : :string)
                         (libdir       : :string)
                         (search-paths : List)
                         (import-ids   : List)
                         (extra-inputs : List)
                         (gxc-opts-sig : List)
                         lease: (lease :? CasLease := #f))
  (using (tc (cas-current-toolchain) :- CasToolchain)
    (let* ((refresh? (cas-refresh-mode?))
           (akey     (stage0-action-key store tc pkg-prefix mod-id srcpath srcdir libdir
                                        search-paths import-ids extra-inputs gxc-opts-sig))
           (found    (and (not refresh?) akey (cas-lookup-manifest store akey lease: lease))))
      (def (miss! (evict? #f))
        (when (and evict? akey)
          (cas-evict-manifest! store akey))
        (atomic-fxbox-fetch-add! +stage0-misses-box+ 1 'relaxed)
        (values #f akey #f))
      (def (decode-jobs jobs-entry)
        (with-catch (lambda (_) #f)
          (lambda ()
            (match (call-with-input-string
                    (utf8->string (cas-entry-bytes store jobs-entry verify?: #t))
                    read)
              (['gerbil-stage0-jobs (? list? jobs)] jobs)
              (else #f)))))
      (def (materialize-files (man : CasManifest) file-entries)
        (with-catch (lambda (_) #f)
          (lambda ()
            ;; Phase 1: Pre-verify ALL inline/external blobs before mutating `libdir`
            ;; so mid-manifest corruption leaves the workspace 100% untorn.
            (cas-verify-manifest-entries! store man)
            ;; Phase 2: Materialize verified entries atomically into `libdir`.
            (map (lambda (entry)
                   (let* ((rel (: (vector-ref entry 0) :string))
                          (dig (: (vector-ref entry 1) :string))
                          (dst (path-expand rel libdir)))
                     (cas-materialize-entry! store entry dst executable?: #f writable?: #t verify?: #f)
                     (cas-touch-file-now! dst)
                     (cas-record-file-sha256! dst dig store)
                     dst))
                 file-entries))))
      (if (not (CasManifest? found))
        (miss!)
        (using (man found :- CasManifest)
          (match man.outputs
            ([jobs-entry . file-entries]
             (if (not (and (pair? file-entries)
                           (string=? (: (vector-ref jobs-entry 0) :string) "__stage0_jobs__.sexp")
                           (andmap (lambda (e) (safe-rel-path? (: (vector-ref e 0) :string)))
                                   file-entries)))
               (miss! #t)
               (let* ((rel-jobs  (decode-jobs jobs-entry))
                      (out-paths (and rel-jobs (materialize-files man file-entries))))
                 (if (not (list? out-paths))
                   (miss! #t)
                   (let (jobs (rehydrate-native-jobs rel-jobs libdir
                                                     (if (not (string-empty? srcdir)) srcdir libdir)
                                                     tc.gsc-path))
                     (atomic-fxbox-fetch-add! +stage0-hits-box+ 1 'relaxed)
                     (values akey out-paths jobs))))))
            (else (miss! #t))))))))

(def (cas-stage0-commit! (store            : CasStore)
                         (pkg-prefix       :? :string)
                         (mod-id           : :symbol)
                         (srcpath          : :string)
                         (srcdir           : :string)
                         (libdir           : :string)
                         (search-paths     : List)
                         (import-ids       : List)
                         (extra-inputs     : List)
                         (gxc-opts-sig     : List)
                         (emitted-outputs  : List)
                         (native-jobs      : List)
                         expected-pre-key: (expected-pre-key :? :string := #f)
                         lease: (lease :? CasLease := #f))
  => (Maybe :string)
  (using (tc (cas-current-toolchain) :- CasToolchain)
    (let* ((post-akey   (stage0-action-key store tc pkg-prefix mod-id srcpath srcdir libdir
                                           search-paths import-ids extra-inputs gxc-opts-sig))
           (rel-jobs    (relativize-native-jobs native-jobs libdir))
           (raw-srcdir  (if (and (string? srcdir) (not (string-empty? srcdir)))
                          (path-strip-trailing-directory-separator (path-expand srcdir))
                          ""))
           (norm-srcdir (if (and (string? srcdir) (not (string-empty? srcdir)))
                          (path-strip-trailing-directory-separator (path-normalize srcdir))
                          ""))
           (embeds-srcdir?
            (lambda (path)
              (and (or (not (string-empty? raw-srcdir)) (not (string-empty? norm-srcdir)))
                   (with-catch
                    (lambda (_) #t)
                    (lambda ()
                      (let (txt (read-file-string path))
                        (or (and (not (string-empty? norm-srcdir))
                                 (string-contains txt norm-srcdir) #t)
                            (and (not (string-empty? raw-srcdir))
                                 (not (string=? raw-srcdir norm-srcdir))
                                 (string-contains txt raw-srcdir) #t)))))))))
      (cond
       ((and expected-pre-key
             (or (not post-akey) (not (string=? expected-pre-key post-akey))))
        ;; Pre-Snapshot Torn-Commit Gate: another agent edited inputs mid-compile!
        (atomic-fxbox-fetch-add! +stage0-torn-aborts+ 1 'relaxed)
        #f)
       ((not (and post-akey rel-jobs (pair? emitted-outputs)))
        #f)
       (else
        (:- (let* ((mod-str  (symbol->string mod-id))
                   (emitted-set
                    (let ((s (make-hash-table)))
                      (for-each (lambda (f)
                                  (when (string? f)
                                    (let (r (relativize-under f libdir))
                                      (when r (hash-put! s r f)))))
                                emitted-outputs)
                      s))
                   ;; Only include binary sibling caches (`.ssib` / `.ssxi.ssb`) whose
                   ;; corresponding source artifact was actually emitted by this compile
                   ;; and is not newer than the binary sibling (never absorb stale `.ssxi.ss`).
                   (bin-siblings
                    (let ((acc '()))
                      (for-each
                        (lambda (src-ext bin-ext)
                          (let ((src-f (hash-get emitted-set (string-append mod-str src-ext)))
                                (bin-f (path-expand (string-append mod-str bin-ext) libdir)))
                            (when (and src-f (file-exists? bin-f))
                              (let ((s-ns (cas-file-mtime-ns (: src-f :string)))
                                    (b-ns (cas-file-mtime-ns bin-f)))
                                (when (and s-ns b-ns (>= b-ns s-ns))
                                  (set! acc (cons bin-f acc)))))))
                        '(".ssi" ".ssxi.ss")
                        '(".ssib" ".ssxi.ssb"))
                      acc))
                   (all-outs
                    (foldl (lambda (bf acc) (if (member bf acc) acc (cons bf acc)))
                           emitted-outputs
                           bin-siblings)))
              (let lp ((outs all-outs :- List) (pairs '() :- List) (hermetic? #t :- :boolean))
                (if (or (not hermetic?) (null? outs))
                  (and hermetic?
                       (pair? pairs)
                       (let ((jobs-bv (string->utf8
                                       (call-with-output-string
                                        (lambda (p)
                                          (write (list 'gerbil-stage0-jobs rel-jobs) p)
                                          (newline p)))))
                             (sorted  (list-sort (lambda (a b) (string<? (car a) (car b))) pairs)))
                         (let (man (cas-publish-manifest! store post-akey
                                                          (cons (cons "__stage0_jobs__.sexp" jobs-bv) sorted)
                                                          meta: [kind: 'stage0 id: mod-id prefix: pkg-prefix]
                                                          lease: lease
                                                          detect-drift?: (cas-refresh-mode?)))
                           (using (m man :- CasManifest)
                             (when (pair? m.outputs)
                               (for-each
                                 (lambda (pair entry)
                                   (cas-record-file-sha256! (: (cdr pair) :string)
                                                            (: (vector-ref entry 1) :string)
                                                            store))
                                 sorted
                                 (cdr m.outputs)))))
                         post-akey))
                  (let* ((f   (: (car outs) :string))
                         (rel (and (file-exists? f) (relativize-under f libdir))))
                    (if (not rel)
                      (lp (cdr outs) pairs #f)
                      (let* ((phi-nh?
                              (and (string-suffix? ".scm" rel)
                                   (not (string-prefix? "static/" rel))
                                   (not (string-suffix? "~0.scm" rel))
                                   (not (string-suffix? "~0~types.scm" rel))
                                   (let-values (((_d _ffi nh?) (cas-scm-file-info f store)))
                                     nh?)))
                             ;; Reject non-relocatable Stage-0 artifacts that bake the
                             ;; workspace's absolute `srcdir` path (e.g. `(this-source-file)`,
                             ;; `(defbuild-script)`, `(yuanxu!)`) into emitted `.scm`/`.ssi`,
                             ;; preventing cross-worktree CAS poisoning when the originating
                             ;; worktree or temp directory is later removed or relocated.
                             (srcdir-nh?
                              (and (not phi-nh?)
                                   (or (string-suffix? ".scm" rel)
                                       (string-suffix? ".ssi" rel))
                                   (embeds-srcdir? f))))
                        (if (or phi-nh? srcdir-nh?)
                          (lp (cdr outs) pairs #f)
                          (lp (cdr outs) (cons (cons rel f) pairs) #t))))))))
            (Maybe :string)))))))

;;;----------------------------------------------------------------------------
;;; Declarative Incremental Workspace Projection Ledger (`lib/.make/cas-projection.sexp`)

(def (projection-file-path (libdir : :string))
  => :string
  (path-expand +cas-projection-filename+ libdir))

(def +projection-lock-mx+ (make-mutex 'cas-projection-lock))

(def (with-projection-lock (libdir : :string) (thunk : :procedure))
  (let (mdir (path-expand ".make" libdir))
    (create-directory* mdir)
    (with-lock +projection-lock-mx+
      (lambda ()
        (cas-with-file-lock (path-expand "cas-projection.lock" mdir) thunk)))))

(def (read-projection-table (libdir : :string))
  => HashTable
  (let ((outer (make-hash-table))
        (pf    (projection-file-path libdir)))
    (when (file-exists? pf)
      (let (ok?
            (with-catch
             (lambda (_) #f)
             (lambda ()
               (let (d (call-with-input-file pf read))
                 (and (pair? d) (eq? (car d) +cas-projection-magic+) (list? (cadr d))
                      (begin
                        (for-each
                          (lambda (pkg-row)
                            (when (and (pair? pkg-row) (string? (car pkg-row)) (list? (cadr pkg-row)))
                              (let (mtbl (make-hash-table-eq))
                                (for-each
                                  (lambda (mrow)
                                    (cond
                                     ((and (list? mrow) (fx= (length mrow) 4) (symbol? (car mrow)))
                                      (hash-put! mtbl (car mrow) [(cadr mrow) (caddr mrow) (cadddr mrow)]))
                                     ((and (list? mrow) (fx= (length mrow) 3) (symbol? (car mrow)))
                                      (hash-put! mtbl (car mrow) [(cadr mrow) "" (caddr mrow)]))))
                                  (cadr pkg-row))
                                (hash-put! outer (car pkg-row) mtbl))))
                          (cadr d))
                        #t))))))
        (unless ok?
          ;; L3 local workspace self-heal: atomically quarantine corrupt projection ledger
          (cas-quarantine-workspace-scope! pf))))
    outer))

(def +projection-tmp-seq+ (make-padded-atomic-fxbox 0))

(def (write-projection-table-atomic! (libdir : :string) (outer : HashTable))
  => :void
  (let* ((pf         (projection-file-path libdir))
         (seq        (atomic-fxbox-fetch-add! +projection-tmp-seq+ 1 'relaxed))
         (tmp        (path-expand (string-append ".make/cas-projection."
                                                 (number->string (cas-getpid)) "."
                                                 (number->string seq) ".tmp")
                                  libdir))
         (pkg-keys   (list-sort string<? (hash-keys outer)))
         (serialized
          (map
           (lambda (pk)
             (let* ((mtbl (hash-ref outer pk))
                    (mids (list-sort (lambda (a b) (string<? (symbol->string a) (symbol->string b)))
                                     (hash-keys mtbl))))
               (list pk
                     (map (lambda (mid)
                            (let (v (hash-ref mtbl mid))
                              (list mid (car v) (cadr v) (caddr v))))
                          mids))))
           pkg-keys))
         (done?      #f))
    (create-directory* (path-directory pf))
    (unwind-protect
      (begin
        (call-with-output-file tmp
          (lambda (port)
            (write (list +cas-projection-magic+ serialized) port)
            (newline port)))
        (rename-file tmp pf #t)
        (set! done? #t))
      (unless done?
        (when (file-exists? tmp)
          (with-catch void (lambda () (delete-file tmp)))))))
  (void))

(def (collect-module-current-relpaths (mod-id : :symbol) (libdir : :string))
  => List
  (let* ((mod-str        (symbol->string mod-id))
         (ssi-rel        (string-append mod-str ".ssi"))
         (ssib-rel       (string-append mod-str ".ssib"))
         (ssxi-rel       (string-append mod-str ".ssxi"))
         (ssxi-ss-rel    (string-append mod-str ".ssxi.ss"))
         (ssxi-ssb-rel   (string-append mod-str ".ssxi.ssb"))
         (static-base    (string-join (string-split mod-str #\/) "__"))
         (static-scm-rel (string-append "static/" static-base ".scm"))
         (static-ldd-rel (string-append "static/" static-base ".ldd"))
         (mod-dir-rel    (let (ix (string-rindex mod-str #\/))
                           (if ix (substring mod-str 0 ix) "")))
         (mod-stem       (path-strip-directory mod-str))
         (abs-dir        (if (string-empty? mod-dir-rel) libdir (path-expand mod-dir-rel libdir)))
         (acc            '()))
    (for-each
      (lambda (rel)
        (when (file-exists? (path-expand rel libdir))
          (set! acc (cons rel acc))))
      [ssi-rel ssib-rel ssxi-rel ssxi-ss-rel ssxi-ssb-rel static-scm-rel static-ldd-rel])
    (when (and (file-exists? abs-dir) (eq? (file-info-type (file-info abs-dir #f)) 'directory))
      (let ((tilde-pfx (string-append mod-stem "~"))
            (exact-o1  (string-append mod-stem ".o1"))
            (exact-scm (string-append mod-stem ".scm"))
            (exact-js  (string-append mod-stem ".js")))
        (for-each
          (lambda (entry)
            (when (or (string=? entry exact-o1)
                      (string=? entry exact-scm)
                      (string=? entry exact-js)
                      (and (string-prefix? tilde-pfx entry)
                           (or (string-suffix? ".o1" entry)
                               (string-suffix? ".scm" entry)
                               (string-suffix? ".js" entry)
                               (string-suffix? ".dSYM" entry))))
              (let (rel (if (string-empty? mod-dir-rel)
                          entry
                          (string-append mod-dir-rel "/" entry)))
                (set! acc (cons rel acc)))))
          (directory-files [path: abs-dir ignore-hidden: 'dot-and-dot-dot]))))
    (list-sort string<? acc)))

(def (unlink-relpath! (libdir : :string) (rel : :string))
  => :void
  (when (safe-rel-path? rel)
    (let (full (path-expand rel libdir))
      (when (file-exists? full)
        (with-catch void (lambda () (delete-file-or-directory full #t)))
        (atomic-fxbox-fetch-add! +pruned-outputs-box+ 1 'relaxed))))
  (void))

(def (recorded-module-source-missing? (srcdir     : :string)
                                      (pkg-prefix :? :string)
                                      (mod-id     : :symbol)
                                      (rel-src    : :string))
  => :boolean
  (if (not (string-empty? rel-src))
    (not (file-exists? (path-expand rel-src srcdir)))
    (let* ((ms  (symbol->string mod-id))
           (sub (if (and pkg-prefix
                         (not (string-empty? pkg-prefix))
                         (string-prefix? (string-append pkg-prefix "/") ms))
                  (substring ms (fx1+ (string-length pkg-prefix)) (string-length ms))
                  ms)))
      (not (or (file-exists? (path-expand (string-append sub ".ss") srcdir))
               (file-exists? (path-expand (string-append sub ".scm") srcdir)))))))

(def (expected-module-relpaths-from-stage0 (mod-id          : :symbol)
                                           (libdir          : :string)
                                           (emitted-outputs : List)
                                           (native-jobs     : List))
  => List
  (let* ((mod-str        (symbol->string mod-id))
         (static-base    (string-join (string-split mod-str #\/) "__"))
         (static-ldd-rel (string-append "static/" static-base ".ldd"))
         (tbl            (make-hash-table)))
    ;; Derive expected relpaths strictly from emitted Stage-0 outputs and planned
    ;; native targets (plus disk-present `.ldd` maintained by `write-module-link-options`)
    ;; so retired `.ssxi` / `.ssxi.ss` / `static/<mod>.scm` / `.o1.dSYM` files are
    ;; immediately pruned and no phantom paths pollute `cas-projection.sexp`.
    (for-each
      (lambda (f)
        (let (rel (and (string? f) (relativize-under f libdir)))
          (when rel
            (hash-put! tbl rel #t)
            (cond
             ((string-suffix? ".ssi" rel)
              (let (sib (string-append rel "b"))
                (when (file-exists? (path-expand sib libdir))
                  (hash-put! tbl sib #t))))
             ((string-suffix? ".ssxi.ss" rel)
              (let (sib (string-append rel "b"))
                (when (file-exists? (path-expand sib libdir))
                  (hash-put! tbl sib #t))))))))
      emitted-outputs)
    (when (file-exists? (path-expand static-ldd-rel libdir))
      (hash-put! tbl static-ldd-rel #t))
    (for-each
      (lambda (job)
        (match job
          (['gsc 1 path dir . _]
           (let* ((full (path-expand (: path :string) (: dir :string)))
                  (rel  (relativize-under full libdir)))
             (when rel
               (hash-put! tbl rel #t)
               (when (string-suffix? ".scm" rel)
                 (let (stem (substring rel 0 (fx- (string-length rel) 4)))
                   (hash-put! tbl (string-append stem ".o1") #t))))))
          (else (void))))
      native-jobs)
    (list-sort string<? (hash-keys tbl))))

(defstruct ProjectionSession
  ((mx         :- :mutex)
   (tables     :- HashTable)  ; nlib -> HashTable (in-process read cache)
   (dirty-mods :- HashTable)) ; nlib -> HashTable ((cons pk mod-id) -> row)
  final: #t)

(def current-projection-session (make-parameter #f))

(def (session-norm-libdir (libdir : :string))
  => :string
  (with-catch (lambda (_) (path-expand libdir))
    (lambda () (path-normalize (path-expand libdir)))))

(def (merge-session-deltas! (outer : HashTable) (deltas : HashTable))
  => :void
  (hash-for-each
    (lambda (k row)
      (let* ((pk     (: (car k) :string))
             (mod-id (: (cdr k) :symbol))
             (mtbl   (or (hash-get outer pk)
                         (let (t (make-hash-table-eq))
                           (hash-put! outer pk t)
                           t))))
        (hash-put! mtbl mod-id row)))
    deltas)
  (void))

(def (flush-projection-session! (sess : ProjectionSession))
  => :void
  (let (pending
        (with-lock sess.mx
          (lambda ()
            (let (acc '())
              (hash-for-each
                (lambda (nlib dtbl)
                  (when (and (hash-table? dtbl) (fx> (hash-length dtbl) 0))
                    (set! acc (cons (cons nlib dtbl) acc))))
                sess.dirty-mods)
              (hash-clear! sess.dirty-mods)
              acc))))
    (for-each
      (lambda (pair)
        (let ((nlib   (: (car pair) :string))
              (deltas (: (cdr pair) HashTable)))
          (with-catch void
            (lambda ()
              (with-projection-lock nlib
                (lambda ()
                  ;; Reload latest on-disk ledger inside lock and merge ONLY this
                  ;; session's dirty `(pkg, mod-id)` deltas (zero cross-agent lost updates).
                  (let (outer (read-projection-table nlib))
                    (merge-session-deltas! outer deltas)
                    (write-projection-table-atomic! nlib outer))))))))
      pending))
  (void))

;; Scope an in-memory projection ledger session for a single build: caches
;; `libdir/.make/cas-projection.sexp` for O(1) retired-file checks, records
;; per-module dirty deltas, and flock-merges atomically on reconcile or abnormal
;; exit via `unwind-protect` (zero cross-process lost updates).
(def (cas-with-projection-session (thunk : :procedure))
  (if (current-projection-session)
    (thunk)
    (let (sess (ProjectionSession (make-mutex 'cas-proj-session)
                                  (make-hash-table)
                                  (make-hash-table)))
      (unwind-protect
        (parameterize ((current-projection-session sess))
          (thunk))
        (flush-projection-session! sess)))))

(def (apply-projection-record-module! (outer         : HashTable)
                                      (libdir        : :string)
                                      (pk            : :string)
                                      (mod-id        : :symbol)
                                      (action-key    :? :string)
                                      (rel-src       : :string)
                                      (expected-rels :? List))
  => List
  (let* ((disk-rels (collect-module-current-relpaths mod-id libdir))
         (mtbl      (or (hash-get outer pk)
                        (let (t (make-hash-table-eq))
                          (hash-put! outer pk t)
                          t)))
         (prev      (hash-get mtbl mod-id))
         (eff-src   (if (not (string-empty? rel-src))
                      rel-src
                      (if prev (: (cadr prev) :string) "")))
         (prev-rels (if prev (: (caddr prev) List) '()))
         (keep-rels (or expected-rels disk-rels))
         (keep-set  (make-hash-table))
         (removed   (make-hash-table)))
    (for-each (cut hash-put! keep-set <> #t) keep-rels)
    ;; Surgically unlink any retired phase artifacts (both recorded `prev-rels`
    ;; and stale on-disk `mod~*.o1` / `mod~*.scm` files not in `keep-set`!).
    (for-each
      (lambda (old-rel)
        (unless (hash-get keep-set old-rel)
          (unlink-relpath! libdir (: old-rel :string))
          (hash-put! removed old-rel #t)))
      prev-rels)
    (when expected-rels
      (for-each
        (lambda (d-rel)
          (unless (hash-get keep-set d-rel)
            (unlink-relpath! libdir (: d-rel :string))
            (hash-put! removed d-rel #t)))
        disk-rels))
    (let (final-rels (if (fx= (hash-length removed) 0)
                       disk-rels
                       (filter (lambda (r) (not (hash-get removed r))) disk-rels)))
      (hash-put! mtbl mod-id [(or action-key "") eff-src
                              (if expected-rels
                                (list-sort string<?
                                           (let ((u (make-hash-table)))
                                             (for-each (cut hash-put! u <> #t) final-rels)
                                             (for-each (cut hash-put! u <> #t) expected-rels)
                                             (hash-keys u)))
                                final-rels)])
      final-rels)))

(def (cas-projection-record-module! (libdir     : :string)
                                    (pkg-prefix :? :string)
                                    (mod-id     : :symbol)
                                    (action-key :? :string := #f)
                                    srcdir:        (srcdir        :? :string := #f)
                                    srcpath:       (srcpath       :? :string := #f)
                                    expected-rels: (expected-rels :? List    := #f))
  => List
  (let ((pk      (or pkg-prefix "__root__"))
        (rel-src (or (and srcdir srcpath (relativize-under srcpath srcdir)) ""))
        (raw-sess (current-projection-session)))
    (if (ProjectionSession? raw-sess)
      (using (sess raw-sess :- ProjectionSession)
        (let (nlib (session-norm-libdir libdir))
          ;; Enforce strict total lock order (`with-projection-lock` -> `sess.mx`):
          ;; never acquire `with-projection-lock` while holding `sess.mx`.
          (when (and expected-rels
                     (not (with-lock sess.mx (lambda () (hash-key? sess.tables nlib)))))
            (let (loaded (with-projection-lock libdir
                           (lambda () (read-projection-table libdir))))
              (with-lock sess.mx
                (lambda ()
                  (unless (hash-key? sess.tables nlib)
                    (hash-put! sess.tables nlib loaded))))))
          (def (record-in-session!)
            (with-lock sess.mx
              (lambda ()
                (let* ((outer (or (hash-get sess.tables nlib)
                                  (let (loaded (read-projection-table libdir))
                                    (hash-put! sess.tables nlib loaded)
                                    loaded)))
                       (final-rels (apply-projection-record-module!
                                    outer libdir pk mod-id action-key rel-src expected-rels))
                       (mtbl       (hash-get outer pk))
                       (row        (and mtbl (hash-get mtbl mod-id))))
                  (when row
                    (let (dtbl (or (hash-get sess.dirty-mods nlib)
                                   (let (t (make-hash-table))
                                     (hash-put! sess.dirty-mods nlib t)
                                     t)))
                      (hash-put! dtbl (cons pk mod-id) row)))
                  final-rels))))
          ;; When `expected-rels` is absent, scan disk strictly inside the projection lock
          ;; to prevent TOCTOU races against concurrent sibling materializations.
          (if expected-rels
            (record-in-session!)
            (with-projection-lock libdir record-in-session!))))
      (with-projection-lock libdir
        (lambda ()
          ;; Scan on-disk module artifacts strictly INSIDE the projection lock to prevent
          ;; TOCTOU races against concurrent module materializations or reconcilers.
          (let* ((outer      (read-projection-table libdir))
                 (final-rels (apply-projection-record-module!
                              outer libdir pk mod-id action-key rel-src expected-rels)))
            (write-projection-table-atomic! libdir outer)
            final-rels))))))

(def (worktree-root-valid? (rp : :string))
  => :boolean
  (:- (and (file-exists? rp)
           (with-catch
            (lambda (_) #f)
            (lambda ()
              (let (d (call-with-input-file rp read))
                (and (pair? d) (eq? (car d) 'gerbil-cas-root))))))
      :boolean))

(def (cas-projection-reconcile-buildspec! (store                : CasStore)
                                          (libdir               : :string)
                                          (pkg-prefix           :? :string)
                                          (active-module-entries : List)
                                          srcdir: (srcdir :? :string := #f)
                                          authoritative-clean?: (authoritative-clean? : :boolean := #f)
                                          clean-noop?: (clean-noop? : :boolean := #f))
  => :fixnum
  (let ((pk               (or pkg-prefix "__root__"))
        (named-pkg?       (and (string? pkg-prefix) (not (string-empty? pkg-prefix))))
        (active-src-map   (make-hash-table-eq))
        (pruned-mods      0)
        (all-action-keys  '())
        (all-blob-digests '())
        (noop-skip?       #f)
        (raw-sess         (current-projection-session)))
    (for-each
      (lambda (entry)
        (if (pair? entry)
          (let* ((mid     (: (car entry) :symbol))
                 (sp      (: (cdr entry) :string))
                 (rel-src (or (and srcdir (not (string-empty? sp))
                                   (relativize-under sp srcdir))
                              "")))
            (hash-put! active-src-map mid rel-src))
          (hash-put! active-src-map (: entry :symbol) "")))
      active-module-entries)
    (with-projection-lock libdir
      (lambda ()
        (let* ((nlib   (and (ProjectionSession? raw-sess) (session-norm-libdir libdir)))
               (deltas (and (ProjectionSession? raw-sess)
                            (using (sess raw-sess :- ProjectionSession)
                              (with-lock sess.mx (lambda () (hash-get sess.dirty-mods (: nlib :string)))))))
               (had-deltas? (and (hash-table? deltas) (fx> (hash-length deltas) 0)))
               ;; Always reload latest on-disk ledger inside lock so concurrent peer
               ;; packages/modules are preserved across flock-merged updates.
               (outer  (let (tbl (read-projection-table libdir))
                         (when had-deltas?
                           (merge-session-deltas! tbl (: deltas HashTable)))
                         tbl))
               (mtbl   (or (hash-get outer pk)
                           (let (t (make-hash-table-eq))
                             (hash-put! outer pk t)
                             t)))
               (can-skip?
                (and clean-noop?
                     (not had-deltas?)
                     (not authoritative-clean?)
                     (file-exists? (projection-file-path libdir))
                     (worktree-root-valid? (cas-worktree-root-path store libdir))
                     (andmap (lambda (mid)
                               (let (row (hash-get mtbl mid))
                                 (and (pair? row)
                                      (let (rels (: (caddr row) List))
                                        (andmap (lambda (r) (file-exists? (path-expand (: r :string) libdir)))
                                                rels)))))
                             (hash-keys active-src-map))
                     (andmap (lambda (recorded-mid)
                               (or (hash-key? active-src-map recorded-mid)
                                   (let* ((row     (hash-get mtbl recorded-mid))
                                          (rel-src (if row (: (cadr row) :string) "")))
                                     (not (and srcdir
                                               named-pkg?
                                               (recorded-module-source-missing?
                                                srcdir pkg-prefix (: recorded-mid :symbol) rel-src))))))
                             (hash-keys mtbl)))))
          (if can-skip?
            (set! noop-skip? #t)
            (begin
              (hash-for-each
                (lambda (mid rel-src)
                  (let* ((cur-rels  (collect-module-current-relpaths (: mid :symbol) libdir))
                         (prev      (hash-get mtbl mid))
                         (prev-key  (if prev (car prev) ""))
                         (eff-src   (if (not (string-empty? (: rel-src :string)))
                                      rel-src
                                      (if prev (: (cadr prev) :string) "")))
                         (prev-rels (if prev (: (caddr prev) List) '()))
                         (cur-set   (make-hash-table)))
                    (for-each (cut hash-put! cur-set <> #t) cur-rels)
                    (for-each
                      (lambda (old-rel)
                        (unless (hash-get cur-set old-rel)
                          (unlink-relpath! libdir (: old-rel :string))))
                      prev-rels)
                    (hash-put! mtbl mid [prev-key eff-src cur-rels])))
                active-src-map)
              (for-each
                (lambda (recorded-mid)
                  (unless (hash-key? active-src-map recorded-mid)
                    (let* ((row     (hash-get mtbl recorded-mid))
                           (rel-src (if row (: (cadr row) :string) ""))
                           (prune?  (or authoritative-clean?
                                        (and srcdir
                                             named-pkg?
                                             (recorded-module-source-missing?
                                              srcdir pkg-prefix (: recorded-mid :symbol) rel-src)))))
                      (when prune?
                        (when row
                          (for-each (lambda (r) (unlink-relpath! libdir (: r :string)))
                                    (: (caddr row) List)))
                        (hash-remove! mtbl recorded-mid)
                        (set! pruned-mods (fx1+ pruned-mods))
                        (atomic-fxbox-fetch-add! +pruned-modules-box+ 1 'relaxed)))))
                (hash-keys mtbl))
              (hash-for-each
                (lambda (_pk tbl)
                  (hash-for-each
                    (lambda (_mid row)
                      (let ((akey (car row))
                            (rels (: (caddr row) List)))
                        (when (and (string? akey) (cas-valid-hex-key? akey))
                          (set! all-action-keys (cons akey all-action-keys)))
                        (for-each
                          (lambda (rel)
                            (let (d (cas-file-sha256-memo (path-expand (: rel :string) libdir) store))
                              (when d (set! all-blob-digests (cons d all-blob-digests)))))
                          rels)))
                    tbl))
                outer)
              (write-projection-table-atomic! libdir outer)
              (when (ProjectionSession? raw-sess)
                (using (sess raw-sess :- ProjectionSession)
                  (with-lock sess.mx
                    (lambda ()
                      (hash-put! sess.tables (: nlib :string) outer)
                      (hash-remove! sess.dirty-mods (: nlib :string)))))))))))
    (unless noop-skip?
      (cas-register-worktree-roots! store libdir (projection-file-path libdir)
                                    all-action-keys all-blob-digests)
      (cas-stat-cache-flush! store))
    (: pruned-mods :fixnum)))

;; Scoped clean for `make-clean`: unlink tracked projection outputs and remove
;; ledger rows ONLY for modules targeted by `cleaned-entries`, preserving any
;; extant sibling modules sharing the same `(libdir, pkg-prefix)` and keeping
;; surviving siblings pinned in worktree GC roots.
(def (cas-projection-clean-modules! (store           : CasStore)
                                    (libdir          : :string)
                                    (pkg-prefix      :? :string)
                                    (cleaned-entries : List)
                                    srcdir: (srcdir :? :string := #f))
  => :fixnum
  (let ((pk                (or pkg-prefix "__root__"))
        (clean-mids        (make-hash-table-eq))
        (clean-rel-srcs    (make-hash-table))
        (clean-rel-outputs (make-hash-table))
        (pruned-mods       0)
        (all-action-keys   '())
        (all-blob-digests  '())
        (wrote?            #f)
        (raw-sess          (current-projection-session)))
    (for-each
      (lambda (entry)
        (cond
         ((and (vector? entry) (fx>= (vector-length entry) 3))
          (let* ((mid     (: (vector-ref entry 0) :symbol))
                 (sp      (vector-ref entry 1))
                 (ssi     (vector-ref entry 2))
                 (rel-src (and srcdir (string? sp) (not (string-empty? sp))
                               (relativize-under sp srcdir)))
                 (rel-ssi (and (string? ssi) (not (string-empty? ssi))
                               (relativize-under ssi libdir))))
            (hash-put! clean-mids mid #t)
            (when rel-src (hash-put! clean-rel-srcs rel-src #t))
            (when rel-ssi (hash-put! clean-rel-outputs rel-ssi #t))))
         ((pair? entry)
          (let* ((mid     (: (car entry) :symbol))
                 (sp      (cdr entry))
                 (rel-src (and srcdir (string? sp) (not (string-empty? sp))
                               (relativize-under sp srcdir))))
            (hash-put! clean-mids mid #t)
            (when rel-src (hash-put! clean-rel-srcs rel-src #t))))
         ((symbol? entry)
          (hash-put! clean-mids entry #t))))
      cleaned-entries)
    (with-projection-lock libdir
      (lambda ()
        (let* ((nlib   (and (ProjectionSession? raw-sess) (session-norm-libdir libdir)))
               (deltas (and (ProjectionSession? raw-sess)
                            (using (sess raw-sess :- ProjectionSession)
                              (with-lock sess.mx (lambda () (hash-get sess.dirty-mods (: nlib :string)))))))
               (had-deltas? (and (hash-table? deltas) (fx> (hash-length deltas) 0)))
               (pf     (projection-file-path libdir)))
          (when (or had-deltas? (file-exists? pf))
            (let* ((outer (let (tbl (read-projection-table libdir))
                            (when had-deltas?
                              (merge-session-deltas! tbl (: deltas HashTable)))
                            tbl))
                   (mtbl  (hash-get outer pk)))
              (when (hash-table? mtbl)
                (for-each
                  (lambda (recorded-mid)
                    (let* ((row     (hash-get mtbl recorded-mid))
                           (rel-src (if row (: (cadr row) :string) ""))
                           (rels    (if row (: (caddr row) List) '()))
                           (match?
                            (or (hash-key? clean-mids recorded-mid)
                                (and (not (string-empty? rel-src))
                                     (hash-key? clean-rel-srcs rel-src))
                                (and (fx> (hash-length clean-rel-outputs) 0)
                                     (ormap (lambda (r) (hash-key? clean-rel-outputs r))
                                            rels)))))
                      (when match?
                        (for-each (lambda (r) (unlink-relpath! libdir (: r :string))) rels)
                        (hash-remove! mtbl recorded-mid)
                        (set! pruned-mods (fx1+ pruned-mods))
                        (atomic-fxbox-fetch-add! +pruned-modules-box+ 1 'relaxed))))
                  (hash-keys mtbl)))
              (when (or had-deltas? (fx> pruned-mods 0))
                (hash-for-each
                  (lambda (_pk tbl)
                    (hash-for-each
                      (lambda (_mid row)
                        (let ((akey (car row))
                              (rels (: (caddr row) List)))
                          (when (and (string? akey) (cas-valid-hex-key? akey))
                            (set! all-action-keys (cons akey all-action-keys)))
                          (for-each
                            (lambda (rel)
                              (let (d (cas-file-sha256-memo (path-expand (: rel :string) libdir) store))
                                (when d (set! all-blob-digests (cons d all-blob-digests)))))
                            rels)))
                      tbl))
                  outer)
                (write-projection-table-atomic! libdir outer)
                (set! wrote? #t)
                (when (ProjectionSession? raw-sess)
                  (using (sess raw-sess :- ProjectionSession)
                    (with-lock sess.mx
                      (lambda ()
                        (hash-put! sess.tables (: nlib :string) outer)
                        (hash-remove! sess.dirty-mods (: nlib :string))))))))))))
    (when wrote?
      (cas-register-worktree-roots! store libdir (projection-file-path libdir)
                                    all-action-keys all-blob-digests)
      (cas-stat-cache-flush! store))
    (: pruned-mods :fixnum)))
