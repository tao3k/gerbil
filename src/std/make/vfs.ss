;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; B1_SnapshotVFS: Epoch-stamped Virtual Filesystem, Salsa Durability Tiers &
;;; Stat-Keyed Content Digest Store
;;;
;;; Implements REL-01 & Model 33 (memo_dice_epoch_invalidation.qnt):
;;;   - Epoch-immutable FileObservation cache per (path, epoch)
;;;   - Salsa 3.0 Durability Tiers (LOW=0 workspace, MEDIUM=1 linked pkg, HIGH=2 stdlib/CAS):
;;;     tracks per-tier last-changed-epoch so editing LOW workspace files skips O(1)
;;;     revalidation of entire HIGH-durability stdlib & locked-package subtrees!
;;;   - First-class tracking of 'file, 'dir (sorted listing digest), and 'missing (ENOENT)
;;;   - Persistent stat-keyed SHA-256 digest-db keyed on (size, mtime, inode)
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
  vfs-read-bytes
  vfs-save-db!
  vfs-stats)

(def +vfs-db-magic+ 'gerbil-vfs-digest-db-v1)
(def +vfs-race-window-sec+ 1.0)
(def +vfs-tmp-seq+ (make-atomic-fxbox 0))

;; Salsa-style Durability Tiers (monotonic: LOW < MEDIUM < HIGH)
(def +vfs-durability-low+    0)  ; active workspace sources & tests
(def +vfs-durability-medium+ 1)  ; linked local packages & generated files
(def +vfs-durability-high+   2)  ; installed stdlib, CAS locked packages, runtime ABI

;; kind: 'file | 'dir | 'missing
;; digest: hex SHA-256 string (for 'file and 'dir) or #f (for 'missing)
;; entries: sorted list of entry names (for 'dir) or #f
(defstruct VfsObservation (path kind size mtime inode digest entries epoch durability)
  final: #t)

(defstruct SnapshotVFS
  (mx                  ; named owned mutex protecting epoch/observations/digest-db
   epoch               ; monotonic fixnum (1, 2, ...)
   tier-changed-epoch  ; vector #(e-low e-med e-high): last epoch where tier >= i changed
   durability-prefixes ; list of (normalized-prefix . tier), longest prefix first
   observations        ; hash table: normalized-path -> VfsObservation (current epoch)
   digest-db           ; hash table: normalized-path -> #(size mtime inode digest-hex)
   db-path             ; string path for persistent digest-db, or #f
   db-dirty?           ; boolean
   stat-hits           ; fixnum counter (stat-keyed digest-db hits)
   hash-computes)      ; fixnum counter (full SHA-256 file reads)
  final: #t)

;; Content-semantic equality (intentionally ignores mtime, inode, and epoch).
(def (vfs-observation-equal? (a :- VfsObservation) (b :- VfsObservation))
  (and (eq? (VfsObservation-kind a) (VfsObservation-kind b))
       (equal? (VfsObservation-digest a) (VfsObservation-digest b))))

(def (vfs-normalize-path path)
  (let* ((np (path-normalize path #f))
         (len (string-length np)))
    (if (and (fx> len 1) (char=? (string-ref np (fx- len 1)) #\/))
      (substring np 0 (fx- len 1))
      np)))

(def (vfs-now-sec)
  (time->seconds (current-time)))

(def (vfs-string-prefix? prefix str)
  (let ((plen (string-length prefix))
        (slen (string-length str)))
    (and (fx<= plen slen)
         (string=? prefix (substring str 0 plen))
         (or (fx= plen slen)
             (char=? (string-ref str plen) #\/)
             (and (fx> plen 0) (char=? (string-ref prefix (fx- plen 1)) #\/))))))

(def (vfs-classify-path-unlocked (vfs :- SnapshotVFS) np)
  (let loop ((ps (SnapshotVFS-durability-prefixes vfs)))
    (cond
     ((null? ps) +vfs-durability-low+)
     ((vfs-string-prefix? (caar ps) np) (cdar ps))
     (else (loop (cdr ps))))))

(def (vfs-load-db! db path)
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
             (hash-put! db
                        (vector-ref entry 0)
                        (vector (vector-ref entry 1)
                                (vector-ref entry 2)
                                (vector-ref entry 3)
                                (vector-ref entry 4)))))
         (cdr data))))))

(def (open-snapshot-vfs (db-path #f))
  (let ((db (make-hash-table)))
    (when db-path
      (vfs-load-db! db db-path))
    (SnapshotVFS
     (make-mutex 'std/make/vfs)
     1
     (vector 1 1 1)
     '()
     (make-hash-table)
     db
     db-path
     #f
     0
     0)))

;; Declaratively associate a directory prefix with a Durability Tier (longest-prefix match).
(def (vfs-register-durability-prefix! (vfs :- SnapshotVFS) prefix (tier : :fixnum))
  (let ((np (path-strip-trailing-directory-separator (vfs-normalize-path prefix))))
    (with-lock (SnapshotVFS-mx vfs)
      (lambda ()
        (let* ((filtered (filter (lambda (p) (not (string=? (car p) np)))
                                 (SnapshotVFS-durability-prefixes vfs)))
               (updated (list-sort
                         (lambda (a b)
                           (fx> (string-length (car a))
                                (string-length (car b))))
                         (cons (cons np tier) filtered))))
          (set! (SnapshotVFS-durability-prefixes vfs) updated))))))

(def (vfs-path-durability (vfs :- SnapshotVFS) path)
  (let ((np (vfs-normalize-path path)))
    (with-lock (SnapshotVFS-mx vfs)
      (lambda () (vfs-classify-path-unlocked vfs np)))))

(def (vfs-epoch (vfs :- SnapshotVFS))
  (with-lock (SnapshotVFS-mx vfs)
    (lambda () (SnapshotVFS-epoch vfs))))

;; Return the most recent epoch in which any input with durability >= `tier` changed.
(def (vfs-durability-last-changed (vfs :- SnapshotVFS) (tier : :fixnum))
  (with-lock (SnapshotVFS-mx vfs)
    (lambda ()
      (let ((t (max +vfs-durability-low+ (min +vfs-durability-high+ tier))))
        (vector-ref (SnapshotVFS-tier-changed-epoch vfs) t)))))

;; Advance the VFS epoch monotonically (E -> E+1).
;; - When `dirty-paths` is #f (full rescan / watch queue overflow): bumps ALL durability
;;   tiers up to `max-tier` (default HIGH) and clears cached per-epoch observations.
;; - When `dirty-paths` is a list: invalidates only those paths (+ parent dirs) and bumps
;;   `tier-changed-epoch[t]` ONLY for tiers t <= max-dirty-tier (Salsa O(1) high-tier skip!).
(def (vfs-advance-epoch! (vfs :- SnapshotVFS)
                         (dirty-paths #f)
                         max-tier: (max-tier #f))
  (with-lock (SnapshotVFS-mx vfs)
    (lambda ()
      (let* ((next-epoch (fx+ (SnapshotVFS-epoch vfs) 1))
             (obs-tbl (SnapshotVFS-observations vfs))
             (tiers (SnapshotVFS-tier-changed-epoch vfs))
             (effective-max-tier
              (cond
               (max-tier max-tier)
               ((not dirty-paths) +vfs-durability-high+)
               (else
                (let loop ((ps dirty-paths) (mt +vfs-durability-low+))
                  (if (null? ps)
                    mt
                    (let* ((np (vfs-normalize-path (car ps)))
                           (pt (vfs-classify-path-unlocked vfs np)))
                      (loop (cdr ps) (fxmax mt pt)))))))))
        (set! (SnapshotVFS-epoch vfs) next-epoch)
        ;; Bump tier-changed-epoch for every tier <= effective-max-tier!
        ;; Tiers strictly above effective-max-tier remain untouched -> O(1) subtree skip!
        (let tloop ((t 0))
          (when (fx<= t effective-max-tier)
            (vector-set! tiers t next-epoch)
            (tloop (fx+ t 1))))
        (if (not dirty-paths)
          (set! (SnapshotVFS-observations vfs) (make-hash-table))
          (for-each
           (lambda (p)
             (let* ((np (vfs-normalize-path p))
                    (dir (path-strip-trailing-directory-separator (path-directory np))))
               (hash-remove! obs-tbl np)
               (when (> (string-length dir) 0)
                 (hash-remove! obs-tbl dir))))
           dirty-paths))
        next-epoch))))

(def (vfs-sha256-file path)
  (using (reader (open-file-reader path) : Reader)
    (unwind-protect
      (hex-encode (digest-from-reader! (Digest::sha256) reader))
      (reader.close))))

(def (vfs-sha256-dir-entries entries)
  (let ((out (open-output-u8vector)))
    (for-each
     (lambda (name)
       (let ((bs (string->utf8 name)))
         (write-subu8vector bs 0 (u8vector-length bs) out)
         (write-u8 0 out)))
     entries)
    (hex-encode (sha256 (get-output-u8vector out)))))

(def (vfs-stat-and-hash-file vfs np info cur-epoch dur)
  (let* ((sz (file-info-size info))
         (mt (time->seconds (file-info-last-modification-time info)))
         (ino (file-info-inode info))
         (now (vfs-now-sec))
         (within-race? (< (- now mt) +vfs-race-window-sec+))
         (cached
          (with-lock (SnapshotVFS-mx vfs)
            (lambda () (hash-get (SnapshotVFS-digest-db vfs) np)))))
    (if (and cached
             (not within-race?)
             (= (vector-ref cached 0) sz)
             (= (vector-ref cached 1) mt)
             (= (vector-ref cached 2) ino))
      (begin
        (with-lock (SnapshotVFS-mx vfs)
          (lambda ()
            (set! (SnapshotVFS-stat-hits vfs) (fx+ (SnapshotVFS-stat-hits vfs) 1))))
        (VfsObservation np 'file sz mt ino (vector-ref cached 3) #f cur-epoch dur))
      ;; Cache miss or inside 1.0s mtime race window -> streaming SHA-256!
      (let ((hex (vfs-sha256-file np)))
        (with-lock (SnapshotVFS-mx vfs)
          (lambda ()
            (set! (SnapshotVFS-hash-computes vfs) (fx+ (SnapshotVFS-hash-computes vfs) 1))
            ;; Persist into digest-db ONLY when outside the 1.0s race window!
            (unless within-race?
              (hash-put! (SnapshotVFS-digest-db vfs) np (vector sz mt ino hex))
              (set! (SnapshotVFS-db-dirty? vfs) #t))))
        (VfsObservation np 'file sz mt ino hex #f cur-epoch dur)))))

(def (vfs-observe (vfs :- SnapshotVFS) path)
  (let* ((np (vfs-normalize-path path))
         (hit-epoch-dur
          (with-lock (SnapshotVFS-mx vfs)
            (lambda ()
              (vector (hash-get (SnapshotVFS-observations vfs) np)
                      (SnapshotVFS-epoch vfs)
                      (vfs-classify-path-unlocked vfs np))))))
    (if (vector-ref hit-epoch-dur 0)
      (vector-ref hit-epoch-dur 0)
      (let* ((cur-epoch (vector-ref hit-epoch-dur 1))
             (dur (vector-ref hit-epoch-dur 2))
             (obs
              (if (not (file-exists? np))
                (VfsObservation np 'missing 0 0 0 #f #f cur-epoch dur)
                (let* ((info (file-info np #t))
                       (ft (file-info-type info)))
                  (cond
                   ((eq? ft 'directory)
                    (let* ((entries (list-sort string<? (directory-files np)))
                           (digest (vfs-sha256-dir-entries entries))
                           (mt (time->seconds (file-info-last-modification-time info)))
                           (ino (file-info-inode info)))
                      (VfsObservation np 'dir (length entries) mt ino digest entries cur-epoch dur)))
                   (else
                    (vfs-stat-and-hash-file vfs np info cur-epoch dur)))))))
        (with-lock (SnapshotVFS-mx vfs)
          (lambda ()
            (if (fx= (SnapshotVFS-epoch vfs) cur-epoch)
              (let ((existing (hash-get (SnapshotVFS-observations vfs) np)))
                (if existing
                  existing
                  (begin
                    (hash-put! (SnapshotVFS-observations vfs) np obs)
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
    (when db-path
      (let* ((now (vfs-now-sec))
             (snapshot
              (with-lock (SnapshotVFS-mx vfs)
                (lambda ()
                  (if (not (SnapshotVFS-db-dirty? vfs))
                    #f
                    (let ((rows '()))
                      (hash-for-each
                       (lambda (k v)
                         (when (>= (- now (vector-ref v 1)) +vfs-race-window-sec+)
                           (set! rows (cons (vector k
                                                    (vector-ref v 0)
                                                    (vector-ref v 1)
                                                    (vector-ref v 2)
                                                    (vector-ref v 3))
                                            rows))))
                       (SnapshotVFS-digest-db vfs))
                      (set! (SnapshotVFS-db-dirty? vfs) #f)
                      rows))))))
        (when snapshot
          (let* ((dir (path-directory db-path))
                 (seq (atomic-fxbox-fetch-add! +vfs-tmp-seq+ 1 (memory-order relaxed)))
                 (tmp (string-append db-path ".tmp."
                                     (number->string (getpid)) "."
                                     (number->string seq))))
            (when (and (> (string-length dir) 0) (not (file-exists? dir)))
              (create-directory* dir))
            (call-with-output-file tmp
              (lambda (port)
                (write (cons +vfs-db-magic+ snapshot) port)
                (newline port)))
            (rename-file tmp db-path)))))))

(def (vfs-stats (vfs :- SnapshotVFS))
  (with-lock (SnapshotVFS-mx vfs)
    (lambda ()
      (list epoch: (SnapshotVFS-epoch vfs)
            tier-changed: (vector-copy (SnapshotVFS-tier-changed-epoch vfs))
            stat-hits: (SnapshotVFS-stat-hits vfs)
            hash-computes: (SnapshotVFS-hash-computes vfs)
            db-size: (hash-length (SnapshotVFS-digest-db vfs))))))
