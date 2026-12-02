;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; B1_SnapshotVFS: Lock-Striped Epoch-Stamped Virtual Filesystem, Salsa Durability Tiers &
;;; Stat-Keyed Content Digest Store
;;;
;;; Implements REL-01 & Model 33 (memo_dice_epoch_invalidation.qnt):
;;;   - Lock-free atomic epoch & Salsa 3.0 Durability Tiers (LOW=0, MEDIUM=1, HIGH=2)
;;;   - Pure-Scheme lexical path canonicalization (zero path-normalize realpath/getcwd lock!)
;;;   - 16-shard lock-striped per-epoch observation cache & stat-keyed digest-db
;;;   - First-class tracking of 'file, 'dir (sorted listing digest), and 'missing (ENOENT)
;;;   - 1.0-second mtime race-window guard (never trusts or persists unstable recent edits)
;;;   - Atomic tmp.<pid>.<seq> + rename-file persistence

(import :std/crypto/digest
        :std/encoding/hex
        :std/error
        :std/io
        :std/misc/ports
        :std/os/pid
        :std/sync/atomic)
(export
  +vfs-durability-low+
  +vfs-durability-medium+
  +vfs-durability-high+
  VfsObservation VfsObservation?
  VfsObservation-path
  VfsObservation-kind
  VfsObservation-size
  VfsObservation-mtime
  VfsObservation-inode
  VfsObservation-digest
  VfsObservation-entries
  VfsObservation-epoch
  VfsObservation-durability
  vfs-observation-equal?
  SnapshotVFS SnapshotVFS?
  open-snapshot-vfs
  vfs-register-durability-prefix!
  vfs-path-durability
  vfs-epoch
  vfs-durability-last-changed
  vfs-advance-epoch!
  vfs-observe
  vfs-canonicalize-path
  vfs-read-bytes
  vfs-save-db!
  vfs-stats)

(def +vfs-db-magic+ 'gerbil-vfs-digest-db-v1)
(def +vfs-race-window-sec+ 1.0)
(def +vfs-tmp-seq+ (make-atomic-fxbox 0))
(def +vfs-shards+ 16)
(def +vfs-shard-mask+ (fx- +vfs-shards+ 1))
(def +vfs-small-file-threshold+ 65536)

;; Salsa-style Durability Tiers (monotonic: LOW < MEDIUM < HIGH)
(def +vfs-durability-low+    0)  ; active workspace sources & tests
(def +vfs-durability-medium+ 1)  ; linked local packages & generated files
(def +vfs-durability-high+   2)  ; installed stdlib, CAS locked packages, runtime ABI

;; kind: 'file | 'dir | 'missing
;; digest: hex SHA-256 string (for 'file and 'dir) or #f (for 'missing)
;; entries: sorted list of entry names (for 'dir) or #f
(defstruct VfsObservation (path kind size mtime inode digest entries epoch durability)
  final: #t)

(defstruct VfsShard
  (mx        ; per-shard mutex protecting observations & digest-db
   obs-tbl   ; hash table: canonical-path -> VfsObservation (current epoch)
   db-tbl)   ; hash table: canonical-path -> #(size mtime inode digest-hex)
  final: #t)

(defstruct SnapshotVFS
  (meta-mx             ; mutex protecting rare metadata updates (epoch advance / prefixes / save)
   epoch-box           ; atomic-fxbox: monotonic fixnum (1, 2, ...)
   tier0-box           ; atomic-fxbox: last epoch where tier >= LOW changed
   tier1-box           ; atomic-fxbox: last epoch where tier >= MEDIUM changed
   tier2-box           ; atomic-fxbox: last epoch where tier >= HIGH changed
   prefixes-box        ; immutable box holding sorted list of (canonical-prefix . tier)
   shards              ; vector of +vfs-shards+ VfsShard structs
   db-path             ; string path for persistent digest-db, or #f
   db-dirty-box        ; atomic-fxbox (0=clean, 1=dirty)
   stat-hits-box       ; atomic-fxbox (stat-keyed digest-db hits)
   hash-computes-box)  ; atomic-fxbox (full SHA-256 file reads)
  final: #t)

;; Content-semantic equality (intentionally ignores mtime, inode, and epoch).
(def (vfs-observation-equal? (a :- VfsObservation) (b :- VfsObservation))
  (and (eq? (VfsObservation-kind a) (VfsObservation-kind b))
       (equal? (VfsObservation-digest a) (VfsObservation-digest b))))

;; Fast check: true iff `path` is already an absolute lexical canonical path
;; (starts with `/`, no `//`, no `/./`, no `/../`, no trailing `/` unless `"/"`).
;; Zero allocations and zero syscalls in the 99.9% common case!
(def (vfs-path-already-canonical? (path : :string))
  (let ((len (string-length path)))
    (and (fx> len 0)
         (char=? (string-ref path 0) #\/)
         (or (fx= len 1)
             (and (not (char=? (string-ref path (fx- len 1)) #\/))
                  (let loop ((i 1) (prev-slash? #t))
                    (if (fx= i len)
                      #t
                      (let ((c (string-ref path i)))
                        (cond
                         ((char=? c #\/)
                          (if prev-slash?
                            #f
                            (loop (fx+ i 1) #t)))
                         ((and prev-slash? (char=? c #\.))
                          (let ((i1 (fx+ i 1)))
                            (cond
                             ((fx= i1 len) #f) ; trailing `/.`
                             ((char=? (string-ref path i1) #\/) #f) ; `/./`
                             ((char=? (string-ref path i1) #\.)
                              (let ((i2 (fx+ i 2)))
                                (if (or (fx= i2 len) (char=? (string-ref path i2) #\/))
                                  #f ; `/..` or `/../`
                                  (loop (fx+ i 1) #f))))
                             (else (loop (fx+ i 1) #f)))))
                         (else (loop (fx+ i 1) #f)))))))))))

;; Pure-Scheme lexical canonicalization without invoking Gambit's global-locked
;; realpath/getcwd syscall on already-absolute paths.
(def (vfs-canonicalize-path (path : :string))
  (if (vfs-path-already-canonical? path)
    path
    (let* ((abs (if (and (fx> (string-length path) 0)
                         (char=? (string-ref path 0) #\/))
                  path
                  (path-expand path)))
           (len (string-length abs)))
      ;; Split on `/` and resolve `.` and `..` lexically.
      (let loop ((i 1) (seg-start 1) (parts '()))
        (if (fx> i len)
          (if (null? parts)
            "/"
            (let build ((ps (reverse parts)) (acc ""))
              (if (null? ps)
                acc
                (build (cdr ps) (string-append acc "/" (car ps))))))
          (let ((at-end? (fx= i len)))
            (if (or at-end? (char=? (string-ref abs i) #\/))
              (let ((seg (substring abs seg-start i)))
                (cond
                 ((or (fx= (string-length seg) 0) (string=? seg "."))
                  (loop (fx+ i 1) (fx+ i 1) parts))
                 ((string=? seg "..")
                  (loop (fx+ i 1) (fx+ i 1) (if (pair? parts) (cdr parts) '())))
                 (else
                  (loop (fx+ i 1) (fx+ i 1) (cons seg parts)))))
              (loop (fx+ i 1) seg-start parts))))))))

(def (vfs-shard-for (vfs :- SnapshotVFS) (np : :string))
  (vector-ref (SnapshotVFS-shards vfs)
              (fxand (string=?-hash np) +vfs-shard-mask+)))

(def (vfs-now-sec)
  (time->seconds (current-time)))

(def (vfs-string-prefix? prefix str)
  (let ((plen (string-length prefix))
        (slen (string-length str)))
    (and (fx<= plen slen)
         (let loop ((i 0))
           (if (fx= i plen)
             (or (fx= plen slen)
                 (char=? (string-ref str plen) #\/)
                 (and (fx> plen 0) (char=? (string-ref prefix (fx- plen 1)) #\/)))
             (and (char=? (string-ref prefix i) (string-ref str i))
                  (loop (fx+ i 1))))))))

;; Lock-free classification against the CoW immutable prefix list.
(def (vfs-classify-path (vfs :- SnapshotVFS) np)
  (let loop ((ps (unbox (SnapshotVFS-prefixes-box vfs))))
    (cond
     ((null? ps) +vfs-durability-low+)
     ((vfs-string-prefix? (caar ps) np) (cdar ps))
     (else (loop (cdr ps))))))

(def (vfs-load-db! shards path)
  (when (and path (file-exists? path))
    (let ((data (call-with-input-file path read)))
      (when (and (pair? data) (eq? (car data) +vfs-db-magic+))
        (for-each
         (lambda (entry)
           (when (and (vector? entry)
                      (fx= (vector-length entry) 5)
                      (string? (vector-ref entry 0))
                      (integer? (vector-ref entry 1))
                      (real? (vector-ref entry 2))
                      (integer? (vector-ref entry 3))
                      (string? (vector-ref entry 4)))
             (let* ((np (vfs-canonicalize-path (vector-ref entry 0)))
                    (shard (vector-ref shards (fxand (string=?-hash np) +vfs-shard-mask+))))
               (hash-put! (VfsShard-db-tbl shard)
                          np
                          (vector (vector-ref entry 1)
                                  (vector-ref entry 2)
                                  (vector-ref entry 3)
                                  (vector-ref entry 4))))))
         (cdr data))))))

(def (open-snapshot-vfs (db-path #f))
  (let ((shards (make-vector +vfs-shards+)))
    (let loop ((i 0))
      (when (fx< i +vfs-shards+)
        (vector-set! shards i
                     (VfsShard (make-mutex 'std/make/vfs/shard)
                               (make-hash-table-string)
                               (make-hash-table-string)))
        (loop (fx+ i 1))))
    (when db-path
      (vfs-load-db! shards db-path))
    (SnapshotVFS
     (make-mutex 'std/make/vfs/meta)
     (make-atomic-fxbox 1)
     (make-atomic-fxbox 1)
     (make-atomic-fxbox 1)
     (make-atomic-fxbox 1)
     (box '())
     shards
     db-path
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0))))

;; Declaratively associate a directory prefix with a Durability Tier (longest-prefix match).
(def (vfs-register-durability-prefix! (vfs :- SnapshotVFS) prefix (tier : :fixnum))
  (let ((np (vfs-canonicalize-path prefix)))
    (with-lock (SnapshotVFS-meta-mx vfs)
      (lambda ()
        (let* ((cur (unbox (SnapshotVFS-prefixes-box vfs)))
               (filtered (filter (lambda (p) (not (string=? (car p) np))) cur))
               (updated (list-sort
                         (lambda (a b)
                           (fx> (string-length (car a))
                                (string-length (car b))))
                         (cons (cons np tier) filtered))))
          (set-box! (SnapshotVFS-prefixes-box vfs) updated))))))

(def (vfs-path-durability (vfs :- SnapshotVFS) path)
  (vfs-classify-path vfs (vfs-canonicalize-path path)))

;; Lock-free O(1) atomic epoch read.
(def (vfs-epoch (vfs :- SnapshotVFS))
  (atomic-fxbox-ref (SnapshotVFS-epoch-box vfs) (memory-order acquire)))

;; Lock-free O(1) atomic durability read: most recent epoch where any input with durability >= tier changed.
(def (vfs-durability-last-changed (vfs :- SnapshotVFS) (tier : :fixnum))
  (cond
   ((fx<= tier +vfs-durability-low+)
    (atomic-fxbox-ref (SnapshotVFS-tier0-box vfs) (memory-order acquire)))
   ((fx= tier +vfs-durability-medium+)
    (atomic-fxbox-ref (SnapshotVFS-tier1-box vfs) (memory-order acquire)))
   (else
    (atomic-fxbox-ref (SnapshotVFS-tier2-box vfs) (memory-order acquire)))))

;; Advance the VFS epoch monotonically (E -> E+1).
(def (vfs-advance-epoch! (vfs :- SnapshotVFS)
                         (dirty-paths #f)
                         max-tier: (max-tier #f))
  (with-lock (SnapshotVFS-meta-mx vfs)
    (lambda ()
      (let* ((next-epoch (fx+ (atomic-fxbox-ref (SnapshotVFS-epoch-box vfs) (memory-order relaxed)) 1))
             (shards (SnapshotVFS-shards vfs))
             (effective-max-tier
              (cond
               (max-tier max-tier)
               ((not dirty-paths) +vfs-durability-high+)
               (else
                (let loop ((ps dirty-paths) (mt +vfs-durability-low+))
                  (if (null? ps)
                    mt
                    (let* ((np (vfs-canonicalize-path (car ps)))
                           (pt (vfs-classify-path vfs np)))
                      (loop (cdr ps) (fxmax mt pt)))))))))
        (if (not dirty-paths)
          ;; Full invalidation: reset per-shard observation tables.
          (let sloop ((i 0))
            (when (fx< i +vfs-shards+)
              (let ((sh (vector-ref shards i)))
                (with-lock (VfsShard-mx sh)
                  (lambda ()
                    (set! (VfsShard-obs-tbl sh) (make-hash-table-string)))))
              (sloop (fx+ i 1))))
          ;; Targeted invalidation: remove only dirty paths and their parent directories.
          (for-each
           (lambda (p)
             (let* ((np (vfs-canonicalize-path p))
                    (raw-dir (path-directory np))
                    (sh1 (vfs-shard-for vfs np)))
               (with-lock (VfsShard-mx sh1)
                 (lambda () (hash-remove! (VfsShard-obs-tbl sh1) np)))
               (when (> (string-length raw-dir) 0)
                 (let* ((dir (vfs-canonicalize-path raw-dir))
                        (sh2 (vfs-shard-for vfs dir)))
                   (with-lock (VfsShard-mx sh2)
                     (lambda () (hash-remove! (VfsShard-obs-tbl sh2) dir)))))))
           dirty-paths))
        ;; Publish updated durability tiers before publishing the new epoch.
        (when (fx>= effective-max-tier +vfs-durability-low+)
          (atomic-fxbox-set! (SnapshotVFS-tier0-box vfs) next-epoch (memory-order release)))
        (when (fx>= effective-max-tier +vfs-durability-medium+)
          (atomic-fxbox-set! (SnapshotVFS-tier1-box vfs) next-epoch (memory-order release)))
        (when (fx>= effective-max-tier +vfs-durability-high+)
          (atomic-fxbox-set! (SnapshotVFS-tier2-box vfs) next-epoch (memory-order release)))
        (atomic-fxbox-set! (SnapshotVFS-epoch-box vfs) next-epoch (memory-order release))
        next-epoch))))

(def (vfs-sha256-file path size)
  (if (fx<= size +vfs-small-file-threshold+)
    ;; Fast path for typical source files (<= 64 KB): avoids global buffer-cache mutex.
    (hex-encode (sha256 (read-file-u8vector path)))
    ;; Streaming path for large artifacts (> 64 KB): bounded memory footprint.
    (using (reader (open-file-reader path) : Reader)
      (unwind-protect
        (hex-encode (digest-from-reader! (Digest::sha256) reader))
        (reader.close)))))

(def (vfs-sha256-dir-entries entries)
  (let ((out (open-output-u8vector)))
    (for-each
     (lambda (name)
       (let ((bs (string->utf8 name)))
         (write-subu8vector bs 0 (u8vector-length bs) out)
         (write-u8 0 out)))
     entries)
    (hex-encode (sha256 (get-output-u8vector out)))))

;; Stat a path in a single syscall; treat only ENOENT as 'missing (re-raise real errors).
(def (vfs-safe-file-info np)
  (with-catch
   (lambda (exn)
     (if (no-such-file-or-directory-exception? exn)
       #f
       (raise exn)))
   (lambda () (file-info np #t))))

(def (vfs-observe (vfs :- SnapshotVFS) path)
  (let* ((np (vfs-canonicalize-path path))
         (shard (vfs-shard-for vfs np))
         (cur-epoch (atomic-fxbox-ref (SnapshotVFS-epoch-box vfs) (memory-order acquire)))
         (hit-and-db
          (with-lock (VfsShard-mx shard)
            (lambda ()
              (let ((obs (hash-get (VfsShard-obs-tbl shard) np)))
                (if obs
                  (cons obs #f)
                  (cons #f (hash-get (VfsShard-db-tbl shard) np))))))))
    (if (car hit-and-db)
      (car hit-and-db)
      (let* ((cached-db (cdr hit-and-db))
             (dur (vfs-classify-path vfs np))
             (info (vfs-safe-file-info np))
             (new-db-entry #f)
             (obs
              (if (not info)
                (VfsObservation np 'missing 0 0 0 #f #f cur-epoch dur)
                (let ((ft (file-info-type info)))
                  (cond
                   ((eq? ft 'directory)
                    (let* ((entries (list-sort string<? (directory-files np)))
                           (digest (vfs-sha256-dir-entries entries))
                           (mt (time->seconds (file-info-last-modification-time info)))
                           (ino (file-info-inode info)))
                      (VfsObservation np 'dir (length entries) mt ino digest entries cur-epoch dur)))
                   (else
                    (let* ((sz (file-info-size info))
                           (mt (time->seconds (file-info-last-modification-time info)))
                           (ino (file-info-inode info))
                           (now (vfs-now-sec))
                           (within-race? (< (- now mt) +vfs-race-window-sec+)))
                      (if (and cached-db
                               (not within-race?)
                               (= (vector-ref cached-db 0) sz)
                               (= (vector-ref cached-db 1) mt)
                               (= (vector-ref cached-db 2) ino))
                        (begin
                          (atomic-fxbox-fetch-add! (SnapshotVFS-stat-hits-box vfs) 1 (memory-order relaxed))
                          (VfsObservation np 'file sz mt ino (vector-ref cached-db 3) #f cur-epoch dur))
                        (let ((hex (vfs-sha256-file np sz)))
                          (atomic-fxbox-fetch-add! (SnapshotVFS-hash-computes-box vfs) 1 (memory-order relaxed))
                          (unless within-race?
                            (set! new-db-entry (vector sz mt ino hex)))
                          (VfsObservation np 'file sz mt ino hex #f cur-epoch dur))))))))))
        ;; Single shard lock acquisition for both digest-db update and epoch observation install!
        (with-lock (VfsShard-mx shard)
          (lambda ()
            (when new-db-entry
              (hash-put! (VfsShard-db-tbl shard) np new-db-entry)
              (atomic-fxbox-set! (SnapshotVFS-db-dirty-box vfs) 1 (memory-order release)))
            (if (fx= (atomic-fxbox-ref (SnapshotVFS-epoch-box vfs) (memory-order acquire)) cur-epoch)
              (let ((existing (hash-get (VfsShard-obs-tbl shard) np)))
                (if existing
                  existing
                  (begin
                    (hash-put! (VfsShard-obs-tbl shard) np obs)
                    obs)))
              obs)))))))

(def (vfs-read-bytes (vfs :- SnapshotVFS) path)
  (let ((obs (vfs-observe vfs path)))
    (if (eq? (VfsObservation-kind obs) 'file)
      (values (read-file-u8vector (VfsObservation-path obs)) obs)
      (values #f obs))))

;; Atomically persist stable stat-keyed digest-db entries via tmp.<pid>.<seq> + rename-file.
(def (vfs-save-db! (vfs :- SnapshotVFS))
  (let ((db-path (SnapshotVFS-db-path vfs)))
    (when (and db-path
               (fx= (atomic-fxbox-compare-and-swap! (SnapshotVFS-db-dirty-box vfs)
                                                    1 0 (memory-order acquire-release))
                    1))
      (let* ((now (vfs-now-sec))
             (shards (SnapshotVFS-shards vfs))
             (rows '()))
        (let sloop ((i 0))
          (when (fx< i +vfs-shards+)
            (let ((sh (vector-ref shards i)))
              (with-lock (VfsShard-mx sh)
                (lambda ()
                  (hash-for-each
                   (lambda (k v)
                     (when (>= (- now (vector-ref v 1)) +vfs-race-window-sec+)
                       (set! rows (cons (vector k
                                                (vector-ref v 0)
                                                (vector-ref v 1)
                                                (vector-ref v 2)
                                                (vector-ref v 3))
                                        rows))))
                   (VfsShard-db-tbl sh)))))
            (sloop (fx+ i 1))))
        (let* ((dir (path-directory db-path))
               (seq (atomic-fxbox-fetch-add! +vfs-tmp-seq+ 1 (memory-order relaxed)))
               (tmp (string-append db-path ".tmp."
                                   (number->string (getpid)) "."
                                   (number->string seq))))
          (when (and (> (string-length dir) 0) (not (file-exists? dir)))
            (create-directory* dir))
          (call-with-output-file tmp
            (lambda (port)
              (write (cons +vfs-db-magic+ rows) port)
              (newline port)))
          (rename-file tmp db-path))))))

(def (vfs-stats (vfs :- SnapshotVFS))
  (list epoch: (vfs-epoch vfs)
        tier-changed: (vector (vfs-durability-last-changed vfs +vfs-durability-low+)
                              (vfs-durability-last-changed vfs +vfs-durability-medium+)
                              (vfs-durability-last-changed vfs +vfs-durability-high+))
        stat-hits: (atomic-fxbox-ref (SnapshotVFS-stat-hits-box vfs) (memory-order acquire))
        hash-computes: (atomic-fxbox-ref (SnapshotVFS-hash-computes-box vfs) (memory-order acquire))))
