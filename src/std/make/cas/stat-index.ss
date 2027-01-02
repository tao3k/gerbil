;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Typed Nanosecond 7-Tuple Stat-Validated Digest Index,
;;; Semantic Interface Early-Cutoff (`.ssi` / `.ssxi`), Hermeticity & C-FFI
;;; Classification, and `-MD -MF` C Header Depfile Parser.

(import :std/error
        :std/misc/ports
        :std/string/misc
        :std/string/path
        :std/sync/atomic
        :std/sync/mutex-guard
        ./toolchain
        ./store)
(export
  StatIndex StatIndex?
  cas-file-stat-sig
  cas-file-mtime-ns
  cas-stat-sig-trustable?
  cas-stat-cache-get
  cas-stat-cache-put!
  call-with-cas-stat-memo
  cas-file-sha256-memo
  cas-record-file-sha256!
  cas-semantic-interface-digest
  cas-alpha-canonical-scm-digest
  cas-module-deps-lookup
  cas-module-deps-store!
  cas-source-has-conflict?
  cas-check-source-no-conflict!
  cas-source-file-info
  cas-scm-file-info
  cas-parse-cc-depfile
  cas-stat-cache-flush!)

(def +stat-cache-magic+ 'gerbil-cas-stat)

(defstruct StatIndex
  ((dir        :- :string)
   (tmp-dir    :- :string)
   (mx         :- :mutex)
   (dir-tables :- HashTable)
   (dirty-dirs :- HashTable)
   (clock-hwm  :- :box)
   (skew-floor :- :box))
  final: #t)

(def +stat-indices-mx+ (make-mutex 'cas-stat-indices))
(def +stat-indices+ (make-hash-table))

(def (stat-index-for (store : CasStore))
  => StatIndex
  (let (root (cas-store-root store))
    (:- (with-deferred-mutex +stat-indices-mx+
          (or (hash-get +stat-indices+ root)
              (let ((dir (path-expand "stat-cache" root))
                    (tmp (path-expand "tmp" root)))
                (create-directory* dir)
                (let (idx (StatIndex dir tmp (make-mutex 'cas-stat-idx)
                                     (make-hash-table) (make-hash-table)
                                     (box (time->seconds (current-time)))
                                     (box #f)))
                  (hash-put! +stat-indices+ root idx)
                  idx))))
        StatIndex)))

(def (cas-file-stat-sig (path : :string))
  => (Maybe :u8vector)
  (let (bv (make-u8vector 56 0))
    (and (= (ffi-cas-stat-sig path bv) 0) bv)))

;; Thread-local per-pass stat signature memo table for batch discovery passes.
(def current-cas-stat-memo (make-parameter #f))

(def (call-with-cas-stat-memo (thunk : :procedure))
  (if (current-cas-stat-memo)
    (thunk)
    (parameterize ((current-cas-stat-memo (make-hash-table)))
      (thunk))))

(def (cas-file-stat-sig-memo (path : :string))
  => (Maybe :u8vector)
  (let (memo (current-cas-stat-memo))
    (if memo
      (let (hit (hash-ref memo path #!void))
        (if (not (void? hit))
          hit
          (let (sig (cas-file-stat-sig path))
            (hash-put! memo path sig)
            sig)))
      (cas-file-stat-sig path))))

(def (cas-file-mtime-ns (path : :string))
  => (Maybe :integer)
  (let (sig (cas-file-stat-sig path))
    (and sig
         (+ (* (ffi-cas-u8-s64-ref sig 3) 1000000000)
            (ffi-cas-u8-s64-ref sig 4)))))

(def (cas-stat-sig-trustable? (sig : :u8vector) (now-sec :? :flonum := #f))
  => :boolean
  (:- (and (fx= (u8vector-length sig) 56)
           (let* ((now     (or now-sec (time->seconds (current-time))))
                  (mt-sec  (ffi-cas-u8-s64-ref sig 3))
                  (mt-nsec (ffi-cas-u8-s64-ref sig 4))
                  (ct-sec  (ffi-cas-u8-s64-ref sig 5))
                  (ct-nsec (ffi-cas-u8-s64-ref sig 6))
                  (max-sec (max mt-sec ct-sec)))
             (if (and (= mt-nsec 0) (= ct-nsec 0))
               (>= (- now max-sec) 1.1)
               (<= max-sec (+ now 1.0)))))
      :boolean))

(def (dir-shard-file (idx : StatIndex) (dir : :string))
  => :string
  (path-expand (string-append (substring (cas-sha256-hex-string dir) 0 20) ".sexp")
               idx.dir))

(def (stat-sig-max-sec (sig : :u8vector))
  => :integer
  (max (ffi-cas-u8-s64-ref sig 3)
       (ffi-cas-u8-s64-ref sig 5)))

(def (read-shard-file (sf : :string))
  (let ((tbl      (make-hash-table))
        (disk-hwm 0.0)
        (ok?      #t))
    (when (file-exists? sf)
      (set! ok?
            (with-catch
             (lambda (_) #f)
             (lambda ()
               (let (d (call-with-input-file sf read))
                 (and (pair? d) (eq? (car d) +stat-cache-magic+)
                      (pair? (cdr d)) (list? (cadr d))
                      (begin
                        (when (and (pair? (cddr d)) (real? (caddr d)))
                          (set! disk-hwm (exact->inexact (caddr d))))
                        (for-each
                          (lambda (row)
                            (when (and (vector? row) (fx= (vector-length row) 3))
                              (hash-put! tbl (vector-ref row 0)
                                         (cons (vector-ref row 1) (vector-ref row 2)))))
                          (cadr d))
                        #t)))))))
    (values tbl disk-hwm ok?)))

(def (record-clock-observation! (store : CasStore) (idx : StatIndex) (now : :flonum) (seen-hwm : :flonum))
  => :void
  (let* ((cur-hwm  (: (unbox idx.clock-hwm) :flonum))
         (eff-hwm  (max cur-hwm seen-hwm))
         (already? (real? (unbox idx.skew-floor))))
    (cond
     ((or (< now (- cur-hwm 1.0))
          (< now (- seen-hwm 1.0)))
      ;; Backward wall-clock jump (in-process or detected from on-disk shard HWM):
      ;; discard all in-memory stat tables/deltas, latch skew-floor, and propagate
      ;; skew into `CasStore` so blob/manifest caches and stat index stay coherent.
      (unless already?
        (hash-clear! idx.dir-tables)
        (hash-clear! idx.dirty-dirs)
        (set-box! idx.skew-floor 0.0))
      (set-box! idx.clock-hwm eff-hwm)
      (cas-store-mark-clock-skewed! store))
     (else
      (set-box! idx.clock-hwm (max eff-hwm now)))))
  (void))

(def (load-dir-table! (store : CasStore) (idx : StatIndex) (dir : :string))
  => HashTable
  (:- (or (hash-get idx.dir-tables dir)
          (let ((sf  (dir-shard-file idx dir))
                (now (time->seconds (current-time))))
            (let-values (((tbl disk-hwm ok?) (read-shard-file sf)))
              (let (backward-jump? (and ok? (< now (- disk-hwm 1.0))))
                (when (or (not ok?) backward-jump?)
                  ;; L3 local workspace self-heal: atomically quarantine corrupt or
                  ;; backward-clock-skewed stat shard so pre-jump digests can never
                  ;; survive an arbitrary-depth NTP/VM clock step.
                  (cas-quarantine-workspace-scope! sf))
                (record-clock-observation! store idx now disk-hwm)
                (let (clean-tbl (if (or (not ok?) backward-jump?) (make-hash-table) tbl))
                  (unless (real? (unbox idx.skew-floor))
                    (hash-put! idx.dir-tables dir clean-tbl))
                  clean-tbl)))))
      HashTable))

(def (stat-cache-get (store    : CasStore)
                     (abs-path : :string)
                     (sig      : :u8vector)
                     (kind     : :symbol))
  (let (now (time->seconds (current-time)))
    (and (cas-store-observe-clock! store now)
         (cas-stat-sig-trustable? sig now)
         (using (idx (stat-index-for store) :- StatIndex)
           (let ((dir (path-directory abs-path))
                 (key (string-append (symbol->string kind) ":" (path-strip-directory abs-path))))
             (with-deferred-mutex idx.mx
               (record-clock-observation! store idx now 0.0)
               (let (fl (unbox idx.skew-floor))
                 (if (or (cas-store-clock-skewed? store)
                         (and (real? fl) (>= (stat-sig-max-sec sig) (- fl 2.0))))
                   #f
                   (let* ((tbl  (load-dir-table! store idx dir))
                          (fl2  (unbox idx.skew-floor)))
                     (if (or (cas-store-clock-skewed? store)
                             (and (real? fl2) (>= (stat-sig-max-sec sig) (- fl2 2.0))))
                       #f
                       (let (hit (hash-get tbl key))
                         (and hit (equal? (car hit) sig) (cdr hit)))))))))))))

(def (stat-cache-put! (store    : CasStore)
                      (abs-path : :string)
                      (sig      : :u8vector)
                      (kind     : :symbol)
                      val)
  => :void
  (let (now (time->seconds (current-time)))
    (when (and (cas-store-observe-clock! store now)
               (cas-stat-sig-trustable? sig now))
      (using (idx (stat-index-for store) :- StatIndex)
        (let ((dir (path-directory abs-path))
              (key (string-append (symbol->string kind) ":" (path-strip-directory abs-path))))
          (with-deferred-mutex idx.mx
            (record-clock-observation! store idx now 0.0)
            (let (fl (unbox idx.skew-floor))
              (unless (or (cas-store-clock-skewed? store)
                          (and (real? fl) (>= (stat-sig-max-sec sig) (- fl 2.0))))
                (let* ((tbl (load-dir-table! store idx dir))
                       (fl2 (unbox idx.skew-floor)))
                  (unless (or (cas-store-clock-skewed? store)
                              (and (real? fl2) (>= (stat-sig-max-sec sig) (- fl2 2.0))))
                    (let (dirty (or (hash-get idx.dirty-dirs dir)
                                    (let (dt (make-hash-table))
                                      (hash-put! idx.dirty-dirs dir dt)
                                      dt)))
                      (hash-put! tbl key (cons sig val))
                      (hash-put! dirty key (cons sig val))))))))))))
  (void))

(def +stat-tmp-seq+ (make-padded-atomic-fxbox 0))
(def +stat-flush-mx+ (make-mutex 'cas-stat-flush))

(def (cas-stat-cache-flush! (store : CasStore))
  => :void
  (using (idx (stat-index-for store) :- StatIndex)
    (let ((to-write '())
          (cur-hwm  0.0)
          (skewed?  #f))
      (with-deferred-mutex idx.mx
        (set! cur-hwm (: (unbox idx.clock-hwm) :flonum))
        (set! skewed? (or (cas-store-clock-skewed? store)
                          (real? (unbox idx.skew-floor))))
        (hash-for-each
          (lambda (dir dirty-tbl)
            (when (and (hash-table? dirty-tbl) (fx> (hash-length dirty-tbl) 0))
              (let (delta '())
                (hash-for-each
                  (lambda (k pr) (set! delta (cons (cons k pr) delta)))
                  dirty-tbl)
                (set! to-write (cons (cons (dir-shard-file idx dir) delta) to-write)))))
          idx.dirty-dirs)
        (hash-clear! idx.dirty-dirs))
      (for-each
        (lambda (item)
          (let* ((sf        (: (car item) :string))
                 (delta     (cdr item))
                 (lock-path (string-append sf ".lock"))
                 (seq       (atomic-fxbox-fetch-add! +stat-tmp-seq+ 1 'relaxed))
                 (tmp       (path-expand (string-append ".stat." (number->string (cas-getpid)) "."
                                                        (number->string seq) "."
                                                        (path-strip-directory sf))
                                         idx.tmp-dir))
                 (done?     #f))
            (with-catch void
              (lambda ()
                ;; Serialize per-shard read-modify-write via flock so concurrent agents
                ;; flushing disjoint files in the same directory never clobber peer entries.
                (with-lock +stat-flush-mx+
                  (lambda ()
                    (cas-with-file-lock lock-path
                      (lambda ()
                        (let-values (((disk-tbl disk-hwm ok?) (read-shard-file sf)))
                          (let* ((flush-now      (time->seconds (current-time)))
                                 (backward-jump? (and ok? (< flush-now (- disk-hwm 1.0))))
                                 (merged         (if (or (not ok?) backward-jump?)
                                                   (begin
                                                     (cas-quarantine-workspace-scope! sf)
                                                     (make-hash-table))
                                                   disk-tbl)))
                            (for-each
                              (lambda (kv) (hash-put! merged (car kv) (cdr kv)))
                              delta)
                            (let ((rows '())
                                  ;; Never propagate a poisoned future HWM into unrelated shards.
                                  (eff-hwm (if (or backward-jump? skewed? (> cur-hwm (+ flush-now 1.0)))
                                             (if backward-jump? flush-now (max disk-hwm flush-now))
                                             (max cur-hwm disk-hwm flush-now))))
                              (hash-for-each
                                (lambda (k pr) (set! rows (cons (vector k (car pr) (cdr pr)) rows)))
                                merged)
                              (unwind-protect
                                (begin
                                  (call-with-output-file tmp
                                    (lambda (p)
                                      (write (list +stat-cache-magic+ rows eff-hwm) p)
                                      (newline p)))
                                  (rename-file tmp sf #t)
                                  (set! done? #t))
                                (unless done?
                                  (when (file-exists? tmp)
                                    (with-catch void (lambda () (delete-file tmp)))))))))))))))))
        to-write)))
  (void))

(def (cas-stat-cache-get (store : CasStore) (path : :string) (kind : :symbol))
  (if (not (file-exists? path))
    #f
    (let* ((np  (path-normalize (path-expand path)))
           (sig (cas-file-stat-sig-memo np)))
      (and sig (stat-cache-get store np sig kind)))))

(def (cas-stat-cache-put! (store : CasStore) (path : :string) (kind : :symbol) val)
  => :void
  (when (file-exists? path)
    (let* ((np  (path-normalize (path-expand path)))
           (sig (cas-file-stat-sig-memo np)))
      (when sig (stat-cache-put! store np sig kind val))))
  (void))

(def (cas-file-sha256-memo (path  : :string)
                           (store :? CasStore := #f))
  => (Maybe :string)
  (if (not (file-exists? path))
    #f
    (let* ((np  (path-normalize (path-expand path)))
           (sig (cas-file-stat-sig np)))
      (if (not sig)
        #f
        (let (cached (and store (stat-cache-get store np sig 'sha256)))
          (if (string? cached)
            cached
            (let (dig (cas-sha256-hex-file np))
              (when (and store (string? dig)) (stat-cache-put! store np sig 'sha256 dig))
              dig)))))))

(def (cas-record-file-sha256! (path   : :string)
                              (digest : :string)
                              (store  :? CasStore := #f))
  => :void
  (when (and store (file-exists? path))
    (let* ((np  (path-normalize (path-expand path)))
           (sig (cas-file-stat-sig np)))
      (when sig
        (stat-cache-put! store np sig 'sha256 digest))))
  (void))

;; Detect compiler-generated ephemeral local identifiers (`_%$...%_` and
;; `__tmp<digits>`) whose numeric suffixes vary across expansion orders without
;; changing module semantics.
(def (ephemeral-compiler-gensym? (sym : :symbol))
  => :boolean
  (let* ((s   (symbol->string sym))
         (len (string-length s)))
    (:- (or (and (fx> len 5)
                 (string-prefix? "_%$" s)
                 (string-suffix? "%_" s))
            (and (fx> len 5)
                 (string-prefix? "__tmp" s)
                 (let lp ((i 5 :- :fixnum))
                   (or (fx= i len)
                       (let (ch (string-ref s i))
                         (and (char>=? ch #\0) (char<=? ch #\9) (lp (fx1+ i)))))))
            (and (fx> len 3)
                 (string-prefix? "_g" s)
                 (string-suffix? "_" s)
                 (let lp ((i 2 :- :fixnum))
                   (or (fx= i (fx1- len))
                       (let (ch (string-ref s i))
                         (and (char>=? ch #\0) (char<=? ch #\9) (lp (fx1+ i))))))))
        :boolean)))

(def (canonicalize-sexpr-forms (forms : List) (strip-empty-begin? : :boolean))
  (let ((gmap (make-hash-table-eq))
        (gseq 0))
    (def (norm-sym (s : :symbol))
      (if (ephemeral-compiler-gensym? s)
        (or (hash-get gmap s)
            (let (fresh (string->symbol (string-append "__g" (number->string gseq))))
              (set! gseq (fx1+ gseq))
              (hash-put! gmap s fresh)
              fresh))
        s))
    (def (walk x)
      (cond
       ((symbol? x) (norm-sym x))
       ((pair? x)
        (if (and strip-empty-begin?
                 (eq? (car x) '%#begin)
                 (pair? (cdr x)))
          (let (filtered
                (let lp ((xs (cdr x)) (acc '()))
                  (cond
                   ((null? xs) (reverse acc))
                   ((pair? xs)
                    (let (item (car xs))
                      (if (and (pair? item) (eq? (car item) '%#begin) (null? (cdr item)))
                        (lp (cdr xs) acc)
                        (lp (cdr xs) (cons (walk item) acc)))))
                   (else
                    (append (reverse acc) (walk xs))))))
            (cons '%#begin filtered))
          (cons (walk (car x)) (walk (cdr x)))))
       ((vector? x)
        (let* ((n (vector-length x))
               (v (make-vector n)))
          (let lp ((i 0 :- :fixnum))
            (when (fx< i n)
              (vector-set! v i (walk (vector-ref x i)))
              (lp (fx1+ i))))
          v))
       (else x)))
    (map walk forms)))

;; Semantic Interface Digest for Early Cutoff on `.ssi` and `.ssxi`:
;; Canonicalizes S-expression forms, strips no-op `(%#begin)` runtime body
;; placeholders, and alpha-normalizes ephemeral gensyms so body-only edits
;; leave downstream Stage-0 & gxtest L2 action keys 100% unchanged.
(def (cas-semantic-interface-digest (path  : :string)
                                    (store :? CasStore := #f))
  => (Maybe :string)
  (if (not (file-exists? path))
    #f
    (let* ((np  (path-normalize (path-expand path)))
           (sig (cas-file-stat-sig np)))
      (if (not sig)
        #f
        (let (cached (and store (stat-cache-get store np sig 'sem-iface)))
          (if (string? cached)
            cached
            (let (dig
                  (:- (with-catch
                       (lambda (_) (cas-sha256-hex-file np))
                       (lambda ()
                         (let* ((forms
                                 (call-with-input-file np
                                   (lambda (port)
                                     (let lp ((acc '() :- List))
                                       (let (datum (read port))
                                         (if (eof-object? datum)
                                           (reverse acc)
                                           (lp (cons datum acc))))))))
                                (canon (canonicalize-sexpr-forms forms #t)))
                           (cas-sha256-hex-string
                            (call-with-output-string
                             (lambda (p) (write canon p)))))))
                      :string))
              (when (and store (string? dig)) (stat-cache-put! store np sig 'sem-iface dig))
              dig)))))))

;; Alpha-canonical digest for compiled syntax-phase `.scm` files (`~1.scm`, `~2.scm`):
;; normalizes ephemeral compiler gensyms so macro modules produce identical digests
;; across body-only edits and different compilation orders.
(def (cas-alpha-canonical-scm-digest (path  : :string)
                                     (store :? CasStore := #f))
  => (Maybe :string)
  (if (not (file-exists? path))
    #f
    (let* ((np  (path-normalize (path-expand path)))
           (sig (cas-file-stat-sig np)))
      (if (not sig)
        #f
        (let (cached (and store (stat-cache-get store np sig 'alpha-scm)))
          (if (string? cached)
            cached
            (let (dig
                  (:- (with-catch
                       (lambda (_) (cas-sha256-hex-file np))
                       (lambda ()
                         (let* ((forms
                                 (call-with-input-file np
                                   (lambda (port)
                                     (let lp ((acc '() :- List))
                                       (let (datum (read port))
                                         (if (eof-object? datum)
                                           (reverse acc)
                                           (lp (cons datum acc))))))))
                                (canon (canonicalize-sexpr-forms forms #f)))
                           (cas-sha256-hex-string
                            (call-with-output-string
                             (lambda (p) (write canon p)))))))
                      :string))
              (when (and store (string? dig)) (stat-cache-put! store np sig 'alpha-scm dig))
              dig)))))))

;; Verify that every `(abs-path . expected-sig-or-#f)` in a cached
;; ModuleDependencies watch list still matches the live filesystem under
;; trustable nanosecond stat signatures + NTP skew guard.
(def (watched-stamps-valid? (store : CasStore) (watched : List))
  => :boolean
  (let* ((now (time->seconds (current-time)))
         (fl  (using (idx (stat-index-for store) :- StatIndex)
                (with-deferred-mutex idx.mx (unbox idx.skew-floor)))))
    (:- (let lp ((ws watched :- List))
          (if (null? ws)
            #t
            (let* ((entry (car ws))
                   (p     (: (car entry) :string))
                   (exp   (cdr entry)))
              (if (not exp)
                ;; Watched file was absent at discovery time (e.g. gerbil.pkg).
                (and (not (cas-file-stat-sig-memo p)) (lp (cdr ws)))
                (let (live (cas-file-stat-sig-memo p))
                  (and live
                       (equal? live exp)
                       (cas-store-stat-sig-trustable? store live)
                       (cas-stat-sig-trustable? live now)
                       (or (not (real? fl)) (< (stat-sig-max-sec live) (- fl 2.0)))
                       (lp (cdr ws))))))))
        :boolean)))

(def (cas-module-deps-lookup (store : CasStore) (path : :string) (abi-key : :string))
  (if (or (cas-refresh-mode?) (not (file-exists? path)))
    #f
    (let* ((np  (path-normalize (path-expand path)))
           (sig (cas-file-stat-sig np)))
      (and sig
           (let (hit (stat-cache-get store np sig 'mod-deps))
             (and (vector? hit)
                  (fx= (vector-length hit) 5)
                  (string? (vector-ref hit 0))
                  (string=? (: (vector-ref hit 0) :string) abi-key)
                  (symbol? (vector-ref hit 1))
                  (list? (vector-ref hit 2))
                  (list? (vector-ref hit 3))
                  (list? (vector-ref hit 4))
                  (watched-stamps-valid? store (: (vector-ref hit 4) List))
                  (vector (vector-ref hit 1) (vector-ref hit 2) (vector-ref hit 3))))))))

(def (cas-module-deps-store! (store         : CasStore)
                             (path          : :string)
                             (abi-key       : :string)
                             (mod-id        : :symbol)
                             (imports       : List)
                             (files         : List)
                             (watched-paths : List))
  => :void
  (when (file-exists? path)
    (let* ((np  (path-normalize (path-expand path)))
           (sig (cas-file-stat-sig np))
           (now (time->seconds (current-time))))
      (when (and sig (cas-stat-sig-trustable? sig now))
        (let (stamps
              (let lp ((ps watched-paths :- List) (acc '() :- List))
                (if (null? ps)
                  (reverse acc)
                  (let* ((wp   (: (car ps) :string))
                         (wsig (cas-file-stat-sig-memo wp)))
                    (cond
                     ((not wsig)
                      (lp (cdr ps) (cons (cons wp #f) acc)))
                     ((cas-stat-sig-trustable? wsig now)
                      (lp (cdr ps) (cons (cons wp wsig) acc)))
                     (else #f))))))
          (when stamps
            (stat-cache-put! store np sig 'mod-deps
                             (vector abi-key mod-id imports files stamps)))))))
  (void))

(def (cas-source-has-conflict? (path  : :string)
                               (store :? CasStore := #f))
  => :boolean
  (if (not (file-exists? path))
    #f
    (let* ((np  (path-normalize (path-expand path)))
           (sig (cas-file-stat-sig np)))
      (if (not sig)
        #f
        (let (hit (and store (stat-cache-get store np sig 'src-info)))
          (if (and (vector? hit) (fx= (vector-length hit) 3))
            (: (vector-ref hit 2) :boolean)
            (let* ((bv        (read-file-u8vector np))
                   (dig       (cas-sha256-hex-bytes bv))
                   (conflict? (= (ffi-cas-scan-markers bv 3) 1))
                   (nh?       (or conflict? (= (ffi-cas-scan-markers bv 1) 1))))
              (when store (stat-cache-put! store np sig 'src-info (vector dig nh? conflict?)))
              conflict?)))))))

(def (cas-check-source-no-conflict! (path  : :string)
                                    (store :? CasStore := #f))
  => :void
  (when (cas-source-has-conflict? path store)
    (raise-cas-conflict-marker 'cas-check-source-no-conflict! path))
  (void))

(def (cas-source-file-info (path  : :string)
                           (store :? CasStore := #f))
  (let* ((np  (path-normalize (path-expand path)))
         (sig (cas-file-stat-sig np)))
    (if (not sig)
      (values #f #t)
      (let (hit (and store (stat-cache-get store np sig 'src-info)))
        (if (and (vector? hit) (fx>= (vector-length hit) 2))
          (values (: (vector-ref hit 0) :string) (: (vector-ref hit 1) :boolean))
          (let* ((bv        (read-file-u8vector np))
                 (dig       (cas-sha256-hex-bytes bv))
                 (conflict? (= (ffi-cas-scan-markers bv 3) 1))
                 (nh?       (or conflict? (= (ffi-cas-scan-markers bv 1) 1))))
            (when store (stat-cache-put! store np sig 'src-info (vector dig nh? conflict?)))
            (values dig nh?)))))))

(def (cas-scm-file-info (path  : :string)
                        (store :? CasStore := #f))
  (let* ((np  (path-normalize (path-expand path)))
         (sig (cas-file-stat-sig np)))
    (if (not sig)
      (values #f #f #t)
      (let (hit (and store (stat-cache-get store np sig 'scm-info)))
        (if (and (vector? hit) (fx= (vector-length hit) 3))
          (values (: (vector-ref hit 0) :string)
                  (: (vector-ref hit 1) :boolean)
                  (: (vector-ref hit 2) :boolean))
          (let* ((bv   (read-file-u8vector np))
                 (dig  (cas-sha256-hex-bytes bv))
                 (ffi? (= (ffi-cas-scan-markers bv 0) 1))
                 (nh?  (= (ffi-cas-scan-markers bv 2) 1)))
            (when store (stat-cache-put! store np sig 'scm-info (vector dig ffi? nh?)))
            (values dig ffi? nh?)))))))

(def (parse-depfile-tokens (s : :string))
  => List
  (let (len (string-length s))
    (:- (let lp ((i 0 :- :fixnum) (cur '() :- List) (acc '() :- List))
          (if (fx>= i len)
            (reverse (if (null? cur) acc (cons (list->string (reverse cur)) acc)))
            (let (ch (string-ref s i))
              (cond
               ((and (char=? ch #\\) (fx< (fx1+ i) len)
                     (memv (string-ref s (fx1+ i)) '(#\space #\# #\\ #\:)))
                (lp (fx+ i 2) (cons (string-ref s (fx1+ i)) cur) acc))
               ((and (char=? ch #\$) (fx< (fx1+ i) len)
                     (char=? (string-ref s (fx1+ i)) #\$))
                (lp (fx+ i 2) (cons #\$ cur) acc))
               ((char-whitespace? ch)
                (if (null? cur)
                  (lp (fx1+ i) '() acc)
                  (lp (fx1+ i) '() (cons (list->string (reverse cur)) acc))))
               (else
                (lp (fx1+ i) (cons ch cur) acc))))))
        List)))

;; Locate the Make rule target/prereq separator `:` in a joined depfile line,
;; skipping escaped colons (`\:`) and colons embedded inside directory names
;; (e.g. `/tmp/foo:bar/s0.o: /inc/a.h`).
(def (find-depfile-rule-colon (s : :string))
  => (Maybe :fixnum)
  (let (len (string-length s))
    (:- (let lp ((i 0 :- :fixnum))
          (cond
           ((fx>= i len) #f)
           ((and (char=? (string-ref s i) #\\) (fx< (fx1+ i) len))
            (lp (fx+ i 2)))
           ((and (char=? (string-ref s i) #\:)
                 (or (fx= (fx1+ i) len)
                     (char-whitespace? (string-ref s (fx1+ i)))))
            i)
           (else (lp (fx1+ i)))))
        (Maybe :fixnum))))

(def (cas-parse-cc-depfile (depfile   : :string)
                           (primary-c : :string)
                           allow-missing-c?: (allow-missing-c? : :boolean := #f)
                           base-dir:         (base-dir         :? :string := #f))
  => (Maybe List)
  (:- (and (file-exists? depfile)
           (with-catch
            (lambda (_) #f)
            (lambda ()
              (let* ((raw (read-file-string depfile))
                     (joined
                      (let (len (string-length raw))
                        (call-with-output-string
                         (lambda (out)
                           (let lp ((i 0 :- :fixnum))
                             (when (fx< i len)
                               (let (ch (string-ref raw i))
                                 (cond
                                  ((and (char=? ch #\\)
                                        (fx< (fx1+ i) len)
                                        (char=? (string-ref raw (fx1+ i)) #\newline))
                                   (write-char #\space out)
                                   (lp (fx+ i 2)))
                                  ((and (char=? ch #\\)
                                        (fx< (fx+ i 2) len)
                                        (char=? (string-ref raw (fx1+ i)) #\return)
                                        (char=? (string-ref raw (fx+ i 2)) #\newline))
                                   (write-char #\space out)
                                   (lp (fx+ i 3)))
                                  (else
                                   (write-char ch out)
                                   (lp (fx1+ i)))))))))))
                     (colon (find-depfile-rule-colon joined)))
                (and colon
                     (let* ((rhs    (substring joined (fx1+ colon) (string-length joined)))
                            (norm-c (and (not (string-empty? primary-c))
                                         (file-exists? primary-c)
                                         (path-normalize primary-c)))
                            (seen   (make-hash-table))
                            (tokens (parse-depfile-tokens rhs))
                            (hdrs   '())
                            (complete? #t))
                       (for-each
                         (lambda (tok)
                           (when (and complete? (string? tok) (not (string-empty? tok)))
                             (let (resolved (cond
                                             ((file-exists? tok) tok)
                                             ((and base-dir
                                                   (not (char=? (string-ref tok 0) #\/))
                                                   (file-exists? (path-expand tok base-dir)))
                                              (path-expand tok base-dir))
                                             (else #f)))
                               (cond
                                (resolved
                                 (let (np (path-normalize resolved))
                                   (unless (or (and norm-c (string=? np norm-c))
                                               (hash-get seen np))
                                     (hash-put! seen np #t)
                                     (set! hdrs (cons np hdrs)))))
                                ((and allow-missing-c? (string-suffix? ".c" tok))
                                 ;; Transient `.c` deleted by `gsc` after single-pass compile.
                                 (void))
                                ((and (not (string-empty? primary-c)) (string=? tok primary-c))
                                 (void))
                                (else
                                 ;; Header vanished mid-compile: refuse incomplete depfile.
                                 (set! complete? #f))))))
                         tokens)
                       (and complete?
                            (list-sort string<? hdrs))))))))
      (Maybe List)))
