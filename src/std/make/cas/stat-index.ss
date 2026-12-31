;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Typed Nanosecond 7-Tuple Stat-Validated Digest Index,
;;; Semantic Interface Early-Cutoff (`.ssi` / `.ssxi`), Hermeticity & C-FFI
;;; Classification, and `-MD -MF` C Header Depfile Parser.

(import :std/error
        :std/misc/ports
        :std/os/device
        :std/os/flock
        :std/os/pid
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
  cas-file-sha256-memo
  cas-record-file-sha256!
  cas-semantic-interface-digest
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

(def (record-clock-observation! (idx : StatIndex) (now : :flonum) (seen-hwm : :flonum))
  => :void
  (let* ((cur-hwm (: (unbox idx.clock-hwm) :flonum))
         (eff-hwm (max cur-hwm seen-hwm)))
    (if (< now (- eff-hwm 1.0))
      ;; Backward wall-clock jump detected: tighten skew-floor so pre-jump
      ;; stat-sigs whose mtime >= (skew-floor - 2.0) are never trusted blindly.
      (let (prev-floor (unbox idx.skew-floor))
        (set-box! idx.clock-hwm eff-hwm)
        (set-box! idx.skew-floor (if (real? prev-floor) (min prev-floor now) now)))
      (set-box! idx.clock-hwm (max eff-hwm now))))
  (void))

(def (load-dir-table! (idx : StatIndex) (dir : :string))
  => HashTable
  (:- (or (hash-get idx.dir-tables dir)
          (let ((sf  (dir-shard-file idx dir))
                (now (time->seconds (current-time))))
            (let-values (((tbl disk-hwm ok?) (read-shard-file sf)))
              (unless ok?
                ;; L3 local workspace self-heal: atomically quarantine corrupt stat shard
                (cas-quarantine-workspace-scope! sf))
              (record-clock-observation! idx now disk-hwm)
              (hash-put! idx.dir-tables dir tbl)
              tbl)))
      HashTable))

(def (stat-cache-get (store    : CasStore)
                     (abs-path : :string)
                     (sig      : :u8vector)
                     (kind     : :symbol))
  (let (now (time->seconds (current-time)))
    (and (cas-stat-sig-trustable? sig now)
         (using (idx (stat-index-for store) :- StatIndex)
           (let ((dir (path-directory abs-path))
                 (key (string-append (symbol->string kind) ":" (path-strip-directory abs-path))))
             (with-deferred-mutex idx.mx
               (let* ((tbl (load-dir-table! idx dir))
                      (_   (record-clock-observation! idx now 0.0))
                      (fl  (unbox idx.skew-floor)))
                 (if (and (real? fl) (>= (stat-sig-max-sec sig) (- fl 2.0)))
                   #f
                   (let (hit (hash-get tbl key))
                     (and hit (equal? (car hit) sig) (cdr hit)))))))))))

(def (stat-cache-put! (store    : CasStore)
                      (abs-path : :string)
                      (sig      : :u8vector)
                      (kind     : :symbol)
                      val)
  => :void
  (let (now (time->seconds (current-time)))
    (when (cas-stat-sig-trustable? sig now)
      (using (idx (stat-index-for store) :- StatIndex)
        (let ((dir (path-directory abs-path))
              (key (string-append (symbol->string kind) ":" (path-strip-directory abs-path))))
          (with-deferred-mutex idx.mx
            (let ((tbl   (load-dir-table! idx dir))
                  (dirty (or (hash-get idx.dirty-dirs dir)
                             (let (dt (make-hash-table))
                               (hash-put! idx.dirty-dirs dir dt)
                               dt))))
              (record-clock-observation! idx now 0.0)
              (when (let (fl (unbox idx.skew-floor))
                      (or (not (real? fl)) (< (stat-sig-max-sec sig) (- fl 2.0))))
                (hash-put! tbl key (cons sig val))
                (hash-put! dirty key (cons sig val)))))))))
  (void))

(def +stat-tmp-seq+ (make-padded-atomic-fxbox 0))
(def +stat-flush-mx+ (make-mutex 'cas-stat-flush))

(def (cas-stat-cache-flush! (store : CasStore))
  => :void
  (using (idx (stat-index-for store) :- StatIndex)
    (let ((to-write '())
          (cur-hwm  0.0))
      (with-deferred-mutex idx.mx
        (set! cur-hwm (: (unbox idx.clock-hwm) :flonum))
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
                 (tmp       (path-expand (string-append ".stat." (number->string (getpid)) "."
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
                    (let (lock (open-output-file/lock lock-path))
                      (unwind-protect
                        (let-values (((merged disk-hwm ok?) (read-shard-file sf)))
                          (unless ok?
                            (cas-quarantine-workspace-scope! sf))
                          (for-each
                            (lambda (kv) (hash-put! merged (car kv) (cdr kv)))
                            delta)
                          (let ((rows '())
                                (eff-hwm (max cur-hwm disk-hwm)))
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
                                  (with-catch void (lambda () (delete-file tmp))))))))
                        (device-close lock)))))))))
        to-write)))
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
            (let (dig (cas-sha256-hex-bytes (read-file-u8vector np)))
              (when store (stat-cache-put! store np sig 'sha256 dig))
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

;; Semantic Interface Digest for Early Cutoff on `.ssi` and `.ssxi`:
;; Canonicalizes S-expression forms so body-only implementation edits leave
;; downstream Stage-0 action keys 100% unchanged.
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
                       (lambda (_) (cas-sha256-hex-bytes (read-file-u8vector np)))
                       (lambda ()
                         (let (forms
                               (call-with-input-file np
                                 (lambda (port)
                                   (let lp ((acc '() :- List))
                                     (let (datum (read port))
                                       (if (eof-object? datum)
                                         (reverse acc)
                                         (lp (cons datum acc))))))))
                           (cas-sha256-hex-string
                            (call-with-output-string
                             (lambda (p) (write forms p)))))))
                      :string))
              (when store (stat-cache-put! store np sig 'sem-iface dig))
              dig)))))))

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
                     (memv (string-ref s (fx1+ i)) '(#\space #\# #\\)))
                (lp (fx+ i 2) (cons (string-ref s (fx1+ i)) cur) acc))
               ((char-whitespace? ch)
                (if (null? cur)
                  (lp (fx1+ i) '() acc)
                  (lp (fx1+ i) '() (cons (list->string (reverse cur)) acc))))
               (else
                (lp (fx1+ i) (cons ch cur) acc))))))
        List)))

(def (cas-parse-cc-depfile (depfile   : :string)
                           (primary-c : :string))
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
                     (colon (string-index joined #\:)))
                (and colon
                     (let* ((rhs    (substring joined (fx1+ colon) (string-length joined)))
                            (norm-c (and (not (string-empty? primary-c))
                                         (file-exists? primary-c)
                                         (path-normalize primary-c)))
                            (seen   (make-hash-table))
                            (tokens (parse-depfile-tokens rhs))
                            (hdrs   '()))
                       (for-each
                         (lambda (tok)
                           (when (and (string? tok) (not (string-empty? tok)) (file-exists? tok))
                             (let (np (path-normalize tok))
                               (unless (or (and norm-c (string=? np norm-c))
                                           (hash-get seen np))
                                 (hash-put! seen np #t)
                                 (set! hdrs (cons np hdrs))))))
                         tokens)
                       (list-sort string<? hdrs)))))))
      (Maybe List)))
