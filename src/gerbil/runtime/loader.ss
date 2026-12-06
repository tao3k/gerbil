;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil module loader
prelude: "../core"
package: gerbil/runtime
namespace: #f

(export #t)
(import "gambit" "util" "control" "hash" "thread" "system")

(def __modules (make-hash-table))
(def __modules-ready-cell (vector (make-hash-table-string))) ; CoW snapshot: loaded modpath -> 'builtin | loaded-path
(def __load-mx (make-mutex 'loader))
(def __load-cv (make-condition-variable 'loader))
(def __load-path-mx (make-mutex 'load-path))
(def __load-path [])
(def __load-path-cell (vector []))
(def __load-order (make-hash-table))
(def __load-order-next 1)
(def __load-owners (make-hash-table))      ; modpath -> owner-thread while 'loading
(def __load-wait-for (make-hash-table-eq)) ; waiting-thread -> owner-thread

(def (__load-cycle? self owner)
  (let lp ((cur owner) (seen []))
    (cond
     ((not cur) #f)
     ((eq? cur self) #t)
     ((memq cur seen) #f)
     (else (lp (hash-get __load-wait-for cur) (cons cur seen))))))
(def __shared-bundle-mx (make-mutex 'shared-bundle))
(def __shared-bundles (make-hash-table-string)) ; normalized-dir -> #(bundle-path has-mod? load-bundle! load-disk! bundle-mtime companion-mtime) | 'absent
(def __shared-bundles-cell (vector __shared-bundles)) ; CoW immutable string-table snapshot
(def __shared-bundle-state 'uninitialized) ; reflects <home>/lib bundle for introspection
(def __pending-shared-bundle #f)
(def __pending-shared-bundle-delta #f)
(def __loading-bundle-dir #f)
(def __companion-bundles (make-hash-table-string)) ; companion-path -> 'ready | 'absent
(def __companion-bundles-cell (vector __companion-bundles)) ; CoW immutable string-table snapshot
(def __bundle-file-matches?-cell (vector #f))
(def __load-scheme-cell (vector load))
(def __norm-dir-mx (make-mutex 'norm-dir))
(def __norm-dir-cell (vector (make-hash-table-string))) ; CoW snapshot: absolute dir -> normalized dir
(def +norm-path-shard-count+ 64)
(def +norm-path-shard-mask+ 63)
(def +norm-path-shard-cap+ 64)
(def __norm-path-shards
  (let ((v (make-vector +norm-path-shard-count+ #f)))
    (let lp ((i 0))
      (when (fx< i +norm-path-shard-count+)
        (vector-set! v i (make-hash-table-string))
        (lp (fx1+ i))))
    v))
(def __norm-path-locks
  (let ((v (make-vector +norm-path-shard-count+ #f)))
    (let lp ((i 0))
      (when (fx< i +norm-path-shard-count+)
        (vector-set! v i (make-mutex 'norm-path-shard))
        (lp (fx1+ i))))
    v))

;; Caller must hold the writer mutex associated with `cell`.
;; Clones into a fresh immutable string raw-table and release-publishes it.
(def (__string-table-cow-put! cell key val)
  (let* ((cur (__atomic-slot-load cell 0 (__memory-order-code acquire)))
         (nxt (make-hash-table-string size: (fx+ (hash-length cur) 1))))
    (hash-for-each (lambda (k v) (hash-put! nxt k v)) cur)
    (hash-put! nxt key val)
    (__atomic-slot-exchange! cell 0 nxt (__memory-order-code release))
    nxt))

;; Caller must hold the writer mutex associated with `cell`.
;; Clones without `key` into a fresh immutable string raw-table and release-publishes it.
(def (__string-table-cow-remove! cell key)
  (let ((cur (__atomic-slot-load cell 0 (__memory-order-code acquire))))
    (if (hash-key? cur key)
      (let* ((len (hash-length cur))
             (nxt (make-hash-table-string size: (if (fx> len 1) (fx1- len) 1))))
        (hash-for-each
         (lambda (k v)
           (unless (equal? k key)
             (hash-put! nxt k v)))
         cur)
        (__atomic-slot-exchange! cell 0 nxt (__memory-order-code release))
        nxt)
      cur)))

;; Caller must hold `__load-mx`. Publishes all builtin module entries in one batch snapshot.
(def (__modules-ready-publish-builtins! mods)
  (let* ((cur (__atomic-slot-load __modules-ready-cell 0 (__memory-order-code acquire)))
         (nxt (make-hash-table-string size: (fx+ (hash-length cur) (fx* 2 (length mods))))))
    (hash-for-each (lambda (k v) (hash-put! nxt k v)) cur)
    (for-each
     (lambda (mod)
       (hash-put! nxt mod 'builtin)
       (hash-put! nxt (string-append mod "~0") 'builtin))
     mods)
    (__atomic-slot-exchange! __modules-ready-cell 0 nxt (__memory-order-code release))
    nxt))

(def (__file-mtime path)
  (time->seconds
   (file-info-last-modification-time
    (file-info path #t))))

(def (__bundle-file-stat path)
  (let (fi (file-info path #t))
    (vector (file-info-device fi)
            (file-info-inode fi)
            (file-info-size fi)
            (time->seconds (file-info-last-modification-time fi)))))

;; Lexically collapse only `//` and internal `/./` on absolute paths while
;; preserving trailing `/` and failing closed (`#f`) on relative paths, `/..`,
;; or trailing `/.` so symlink semantics remain strictly POSIX-exact.
(def (__norm-path-canonical-key path)
  (and (string? path)
       (let ((len (string-length path)))
         (and (fx> len 0)
              (eqv? (string-ref path 0) #\/)
              (let scan ((i 0) (dirty? #f))
                (cond
                 ((fx>= i len)
                  (if (not dirty?)
                    path
                    (let ((out (make-string len)))
                      (let cp ((r 0) (w 0))
                        (cond
                         ((fx>= r len)
                          (substring out 0 w))
                         ((and (eqv? (string-ref path r) #\/)
                               (fx< (fx1+ r) len)
                               (eqv? (string-ref path (fx1+ r)) #\/))
                          (cp (fx1+ r) w))
                         ((and (eqv? (string-ref path r) #\/)
                               (fx< (fx+ r 2) len)
                               (eqv? (string-ref path (fx1+ r)) #\.)
                               (eqv? (string-ref path (fx+ r 2)) #\/))
                          (cp (fx+ r 2) w))
                         (else
                          (string-set! out w (string-ref path r))
                          (cp (fx1+ r) (fx1+ w))))))))
                 ((eqv? (string-ref path i) #\/)
                  (let ((n1 (fx1+ i)))
                    (cond
                     ((fx>= n1 len) (scan n1 dirty?))
                     ((eqv? (string-ref path n1) #\/)
                      (scan n1 #t))
                     ((eqv? (string-ref path n1) #\.)
                      (let ((n2 (fx+ i 2)))
                        (cond
                         ((fx>= n2 len) #f)
                         ((eqv? (string-ref path n2) #\/)
                          (scan n2 #t))
                         ((eqv? (string-ref path n2) #\.)
                          (if (or (fx>= (fx+ i 3) len)
                                  (eqv? (string-ref path (fx+ i 3)) #\/))
                            #f
                            (scan n1 dirty?)))
                         (else (scan n1 dirty?)))))
                     (else (scan n1 dirty?)))))
                 (else (scan (fx1+ i) dirty?))))))))

(def (__norm-path-lstat path)
  (with-catch
   (lambda (e)
     (if (or (no-such-file-or-directory-exception? e)
             (os-exception? e))
       #f
       (raise e)))
   (lambda () (file-info path #f))))

(def (__clear-norm-path-cache!)
  (let lp ((i 0))
    (when (fx< i +norm-path-shard-count+)
      (with-lock (vector-ref __norm-path-locks i)
        (lambda ()
          (__atomic-slot-exchange! __norm-path-shards i (make-hash-table-string) (__memory-order-code release))))
      (lp (fx1+ i))))
  (void))

;; Captured reference to Gambit's original checked `path-normalize` procedure
;; (never points to `__gerbil-path-normalize`; avoids unchecked `##path-normalize`
;; on invalid non-string arguments and guarantees zero recursion on fallback).
(def __raw-path-normalize-cell (vector path-normalize))

;; Wait-free 64-shard CoW stat-validated canonical path normalizer.
;; Avoids Gambit's `chdir()`/`getcwd()` global CWD lock on repeated absolute
;; paths while failing closed to Gambit's checked `path-normalize` on relative
;; paths, `/..`, trailing `/.`, missing files, leaf symlinks, or inode/device mismatches.
(def (__path-normalize-fast path)
  (let ((key (__norm-path-canonical-key path))
        (raw (##vector-ref __raw-path-normalize-cell 0)))
    (if (not key)
      (raw path)
      (let* ((shard (fxand (string-hash key) +norm-path-shard-mask+))
             (snap  (__atomic-slot-load __norm-path-shards shard (__memory-order-code acquire)))
             (entry (hash-get snap key))
             (fi    (__norm-path-lstat key)))
        (cond
         ((or (not fi) (eq? (file-info-type fi) 'symbolic-link))
          (raw path))
         ((and entry
               (eqv? (file-info-device fi) (##vector-ref entry 1))
               (eqv? (file-info-inode fi)  (##vector-ref entry 2))
               (or (##vector-ref entry 3)
                   (let ((nfi (__norm-path-lstat (##vector-ref entry 0))))
                     (and nfi
                          (not (eq? (file-info-type nfi) 'symbolic-link))
                          (eqv? (file-info-device nfi) (##vector-ref entry 1))
                          (eqv? (file-info-inode nfi)  (##vector-ref entry 2))))))
          (##vector-ref entry 0))
         (else
          (let* ((norm (raw path))
                 (dev  (file-info-device fi))
                 (ino  (file-info-inode fi))
                 (eq-k (string=? key norm))
                 (rec  (vector norm dev ino eq-k)))
            (with-lock (vector-ref __norm-path-locks shard)
              (lambda ()
                (let* ((cur (__atomic-slot-load __norm-path-shards shard (__memory-order-code acquire)))
                       (len (hash-length cur))
                       (nxt (if (fx>= len +norm-path-shard-cap+)
                              (make-hash-table-string size: 8)
                              (let ((t (make-hash-table-string size: (fx+ len 1))))
                                (hash-for-each (lambda (k v) (hash-put! t k v)) cur)
                                t))))
                  (hash-put! nxt key rec)
                  (__atomic-slot-exchange! __norm-path-shards shard nxt (__memory-order-code release)))))
            norm)))))))

;; Runtime-wide `path-normalize` accelerator preserving exact Gambit 1/2/3-arg
;; arity and checked type-error semantics while routing 1-arg canonical absolute
;; strings through `__path-normalize-fast`.
(def __gerbil-path-normalize
  (case-lambda
    ((path)
     (if (string? path)
       (__path-normalize-fast path)
       ((##vector-ref __raw-path-normalize-cell 0) path)))
    ((path allow-relative?)
     ((##vector-ref __raw-path-normalize-cell 0) path allow-relative?))
    ((path allow-relative? origin)
     ((##vector-ref __raw-path-normalize-cell 0) path allow-relative? origin))))

(def (__normalize-dir-path expanded)
  (with-catch
   (lambda (_) (path-expand "" expanded))
   (lambda () (path-expand "" (__path-normalize-fast expanded)))))

(def (__normalize-load-dir dir)
  (let (expanded (path-expand dir))
    (if (equal? dir expanded)
      ;; Absolute load-path entry: wait-free CoW acquire snapshot lookup, writer-locked clone on miss.
      (let* ((snap (__atomic-slot-load __norm-dir-cell 0 (__memory-order-code acquire)))
             (cached (hash-get snap dir)))
        (or cached
            (let (norm (__normalize-dir-path expanded))
              (with-lock __norm-dir-mx
                (lambda ()
                  (let ((cur (__atomic-slot-load __norm-dir-cell 0 (__memory-order-code acquire))))
                    (unless (hash-key? cur dir)
                      (__string-table-cow-put! __norm-dir-cell dir norm)))))
              norm)))
      ;; Relative load-path entry: always resolve against the current working directory.
      (__normalize-dir-path expanded))))

(def (__clear-norm-dir-cache!)
  (with-lock __norm-dir-mx
    (lambda ()
      (__atomic-slot-exchange! __norm-dir-cell 0 (make-hash-table-string) (__memory-order-code release))))
  (__clear-norm-path-cache!))

(def (__set-bundle-file-matches?! fn)
  (__atomic-slot-exchange! __bundle-file-matches?-cell 0 fn (__memory-order-code release))
  (void))

(def (__set-load-scheme! fn)
  (__atomic-slot-exchange! __load-scheme-cell 0 fn (__memory-order-code release))
  (void))

(def (__shared-bundle-file-matches? path hex)
  (let ((fn (or (__atomic-slot-load __bundle-file-matches?-cell 0 (__memory-order-code acquire))
                (begin
                  (let (libdir (__shared-bundle-libdir))
                    (when libdir (__get-dir-bundle libdir)))
                  (__atomic-slot-load __bundle-file-matches?-cell 0 (__memory-order-code acquire))))))
    (and fn (fn path hex))))

(def (__register-shared-bundle! has-mod? load-bundle! load-disk!)
  (set! __pending-shared-bundle (vector #f has-mod? load-bundle! load-disk! 0.0 #f)))

(def (__register-shared-bundle-delta! base-stat has-mod? load-bundle! load-disk!)
  (set! __pending-shared-bundle-delta (vector base-stat has-mod? load-bundle! load-disk!)))

(def (__shared-bundle-libdir)
  (with-catch
   false
   (lambda ()
     (let (home (or (getenv "GERBIL_HOME" #f)
                    (getenv "GERBIL_BUILD_PREFIX" #f)
                    (gerbil-home)))
       (path-expand "" (__path-normalize-fast (path-expand "lib" home)))))))

(def (__find-dir-bundle-file dir)
  (let (std-bundle (path-expand "libgerbil-std.o1" dir))
    (if (##file-exists? std-bundle)
      std-bundle
      (let (pkg-bundle (path-expand "libgerbil-bundle.o1" dir))
        (and (##file-exists? pkg-bundle) pkg-bundle)))))

;; Register only bundle module descriptors not already registered in Gambit
;; (for example by libgerbil.{dylib,so} or static executable linkage), avoiding
;; descriptor replacement, double initialization, and broken type identity.
(def (__register-unregistered-module-descrs! descrs)
  (let (n (##vector-length descrs))
    (let loop1 ((i 0))
      (when (##fx< i n)
        (let* ((descr (##vector-ref descrs i))
               (refs (##vector-ref descr 0))
               (m (##vector-length refs)))
          (let loop2 ((j 0))
            (when (##fx< j m)
              (let (ref (##vector-ref refs j))
                (unless (##lookup-registered-module ref)
                  (##register-module-descr! ref descr)))
              (loop2 (##fx+ j 1)))))
        (loop1 (##fx+ i 1))))))

;; (`inv_DylibHostNeverLoadsStd0Bundle`, `inv_GxiLazyLoadsStd0OnceOnDemand`):
;; Single-flight lazy companion bundle loader (e.g. `libgerbil-std0.o1`).
;; Executables linking `libgerbil.{dylib,so}` already have `std0` modules registered
;; and never invoke this; `gxi`/`gxc` dlopen the companion bundle at most once on
;; first `:std/*` demand.
(def (__ensure-companion-bundle! dir filename)
  (and (string? dir)
       (let* ((path (path-expand filename dir))
              (snap (__atomic-slot-load __companion-bundles-cell 0 (__memory-order-code acquire)))
              (fast (hash-get snap path)))
         (if fast
           (eq? fast 'ready)
           (with-lock __shared-bundle-mx
             (lambda ()
               (let* ((cur (__atomic-slot-load __companion-bundles-cell 0 (__memory-order-code acquire)))
                      (cached (hash-get cur path)))
                 (if cached
                   (eq? cached 'ready)
                   (let ((st (if (##file-exists? path)
                               (let ((res (##load-object-file path filename #t)))
                                 (if (and (vector? res) (fx= (vector-length res) 3))
                                   (begin
                                     (__register-unregistered-module-descrs! (##vector-ref res 0))
                                     'ready)
                                   'absent))
                               'absent)))
                     (set! __companion-bundles
                       (__string-table-cow-put! __companion-bundles-cell path st))
                     (eq? st 'ready))))))))))

;; Attempt to load a coherent two-tier incremental overlay bundle
;; (`libgerbil-bundle-delta.o1` over `libgerbil-bundle.o1`).
;; Verifies the embedded `(dev ino size mtime)` base identity inside the delta
;; manifest BEFORE registering any module descriptor from the delta; on any
;; mismatch or corruption, zero delta descriptors are registered and `#f` is
;; returned so the caller falls back cleanly to `libgerbil-bundle.o1` alone.
(def (__try-load-dir-bundle-delta dir base-path)
  (let (delta-path (path-expand "libgerbil-bundle-delta.o1" dir))
    (and (equal? (path-strip-directory base-path) "libgerbil-bundle.o1")
         (##file-exists? delta-path)
         (with-catch
          (lambda (_)
            (set! __pending-shared-bundle-delta #f)
            #f)
          (lambda ()
            (set! __pending-shared-bundle-delta #f)
            (let (d-res (##load-object-file delta-path "libgerbil-bundle-delta.o1" #t))
              (and (vector? d-res)
                   (fx= (vector-length d-res) 3)
                   (let* ((d-descrs (##vector-ref d-res 0))
                          (dn (and (vector? d-descrs) (##vector-length d-descrs)))
                          (d-last (and dn (fx> dn 0) (##vector-ref d-descrs (fx1- dn))))
                          (d-refs (and (vector? d-last) (fx> (##vector-length d-last) 0)
                                       (##vector-ref d-last 0)))
                          (d-manifest-sym (and (vector? d-refs) (fx> (##vector-length d-refs) 0)
                                               (##vector-ref d-refs 0))))
                     (and d-manifest-sym
                          (begin
                            (unless (##lookup-registered-module d-manifest-sym)
                              (##register-module-descr! d-manifest-sym d-last))
                            (##load-module d-manifest-sym)
                            (let (dreg __pending-shared-bundle-delta)
                              (set! __pending-shared-bundle-delta #f)
                              (and (vector? dreg)
                                   (fx= (vector-length dreg) 4)
                                   (equal? (##vector-ref dreg 0) (__bundle-file-stat base-path))
                                   (let (b-res (##load-object-file base-path "libgerbil-bundle.o1" #t))
                                     (and (vector? b-res)
                                          (fx= (vector-length b-res) 3)
                                          (let* ((b-descrs (##vector-ref b-res 0))
                                                 (bn (and (vector? b-descrs) (##vector-length b-descrs)))
                                                 (b-last (and bn (fx> bn 0) (##vector-ref b-descrs (fx1- bn))))
                                                 (b-refs (and (vector? b-last) (fx> (##vector-length b-last) 0)
                                                              (##vector-ref b-last 0)))
                                                 (b-manifest-sym (and (vector? b-refs) (fx> (##vector-length b-refs) 0)
                                                                      (##vector-ref b-refs 0))))
                                            (and b-manifest-sym
                                                 (begin
                                                   ;; Register fresh delta descriptors FIRST, then untouched base descriptors
                                                   ;; (already-registered delta refs shadow stale base refs automatically).
                                                   (__register-unregistered-module-descrs! d-descrs)
                                                   (__register-unregistered-module-descrs! b-descrs)
                                                   (set! __pending-shared-bundle #f)
                                                   (set! __loading-bundle-dir dir)
                                                   (##load-module b-manifest-sym)
                                                   (set! __loading-bundle-dir #f)
                                                   (let ((breg __pending-shared-bundle)
                                                         (d-has? (##vector-ref dreg 1))
                                                         (d-load! (##vector-ref dreg 2))
                                                         (d-load-disk! (##vector-ref dreg 3)))
                                                     (set! __pending-shared-bundle #f)
                                                     (and (vector? breg)
                                                          (let ((b-has? (##vector-ref breg 1))
                                                                (b-load! (##vector-ref breg 2))
                                                                (b-load-disk! (##vector-ref breg 3)))
                                                            (vector delta-path
                                                                    (lambda (modpath)
                                                                      (cond
                                                                       ((d-has? modpath) => (lambda (k) k))
                                                                       ((b-has? modpath) 'base)
                                                                       (else #f)))
                                                                    (lambda (modpath)
                                                                      (or (d-load! modpath)
                                                                          (b-load! modpath)))
                                                                    (lambda (modpath disk-path)
                                                                      (or (d-load-disk! modpath disk-path)
                                                                          (b-load-disk! modpath disk-path)))
                                                                    (__file-mtime delta-path)
                                                                    (__file-mtime base-path))))))))))))))))))))))

;; Lazily map a directory's shared multi-module Gambit bundle (libgerbil-std.o1
;; or libgerbil-bundle.o1, optionally overlaid by libgerbil-bundle-delta.o1) once
;; on first demand, registering all bundled modules without initializing them
;; until individually requested via ##load-module.
(def (__get-dir-bundle dir)
  (let* ((snap (__atomic-slot-load __shared-bundles-cell 0 (__memory-order-code acquire)))
         (fast (hash-get snap dir)))
    (if fast
      (and (vector? fast) fast)
      (with-lock __shared-bundle-mx
        (lambda ()
          (let* ((cur (__atomic-slot-load __shared-bundles-cell 0 (__memory-order-code acquire)))
                 (cached (hash-get cur dir)))
            (if cached
              (and (vector? cached) cached)
              (let (entry
                    (with-catch
                     (lambda (_)
                       (set! __loading-bundle-dir #f)
                       'absent)
                     (lambda ()
                       (let (bundle (__find-dir-bundle-file dir))
                         (if bundle
                           (or (__try-load-dir-bundle-delta dir bundle)
                               (begin
                                 (set! __pending-shared-bundle #f)
                                 (let (res (##load-object-file bundle (path-strip-directory bundle) #t))
                                   (if (and (vector? res) (fx= (vector-length res) 3))
                                     (let* ((descrs (##vector-ref res 0))
                                            (n (and (vector? descrs) (##vector-length descrs)))
                                            (last-d (and n (fx> n 0) (##vector-ref descrs (fx1- n))))
                                            (refs (and (vector? last-d) (fx> (##vector-length last-d) 0)
                                                       (##vector-ref last-d 0)))
                                            (manifest-sym (and (vector? refs) (fx> (##vector-length refs) 0)
                                                               (##vector-ref refs 0))))
                                       (if manifest-sym
                                         (begin
                                           (__register-unregistered-module-descrs! descrs)
                                           (set! __loading-bundle-dir dir)
                                           (##load-module manifest-sym)
                                           (set! __loading-bundle-dir #f)
                                           (let (reg __pending-shared-bundle)
                                             (set! __pending-shared-bundle #f)
                                             (if (vector? reg)
                                               (begin
                                                 (##vector-set! reg 0 bundle)
                                                 (##vector-set! reg 4 (__file-mtime bundle))
                                                 (let (std0 (path-expand "libgerbil-std0.o1" dir))
                                                   (when (##file-exists? std0)
                                                     (##vector-set! reg 5 (__file-mtime std0))))
                                                 reg)
                                               'absent)))
                                         'absent))
                                     'absent))))
                           'absent)))))
                (when (equal? dir (__shared-bundle-libdir))
                  (set! __shared-bundle-state (if (vector? entry) 'ready 'absent)))
                (set! __shared-bundles
                  (__string-table-cow-put! __shared-bundles-cell dir entry))
                (and (vector? entry) entry)))))))))

(def (__load-resolved-module resolved)
  (match resolved
    (['disk dir path modpath]
     (let (bundle (__get-dir-bundle dir))
       (or (and bundle ((##vector-ref bundle 3) modpath path))
           (load path))))
    (['bundle dir entry modpath]
     ((##vector-ref entry 2) modpath)
     (##string-append dir modpath ".bundle"))
    (['source path]
     ((__atomic-slot-load __load-scheme-cell 0 (__memory-order-code acquire)) path))))

(def (load-path) => :list
  (:- (__atomic-slot-load __load-path-cell 0 (__memory-order-code acquire)) :list))

(def (add-load-path! . paths)
  (unless (andmap string? paths)
    (error "bad load path; expected list of paths" paths))
  (with-lock __load-path-mx
    (lambda ()
      (let ((next (append paths __load-path)))
        (set! __load-path next)
        (__atomic-slot-exchange! __load-path-cell 0 next (__memory-order-code release)))))
  (__clear-norm-dir-cache!))

(def (set-load-path! (paths : :list))
  (unless (andmap string? paths)
    (error "bad load path; expected list of paths" paths))
  (with-lock __load-path-mx
    (lambda ()
      (set! __load-path paths)
      (__atomic-slot-exchange! __load-path-cell 0 paths (__memory-order-code release))))
  (__clear-norm-dir-cache!))

(def (load-module (modpath : :string))
  (let ((fast (hash-get (__atomic-slot-load __modules-ready-cell 0 (__memory-order-code acquire))
                        modpath)))
    (if fast
      fast
      (let loop ()
    ;; Install the outer single-flight handler BEFORE acquiring __load-mx and
    ;; BEFORE publishing 'loading, so neither I/O errors nor async interrupts can
    ;; leak __load-mx or strand peer waiters on 'loading / __load-cv.
    (let ((claimed (##vector #f))
          (done-box (##vector #f #f)) ; #(completed? loaded-path)
          (eh (##current-exception-handler)))
      (let ((res
             (##with-exception-handler
              (lambda (exn)
                (declare (not interrupts-enabled))
                (let ((phase (##vector-ref claimed 0)))
                  (when phase
                    (__runtime-mx-call-uninterruptible!
                     __load-mx
                     (lambda ()
                       (let ((p (##vector-ref claimed 0)))
                         (when p
                           (##vector-set! claimed 0 #f)
                           (when (eq? (hash-get __modules modpath) 'loading)
                             (hash-remove! __load-owners modpath)
                             (cond
                              ((##vector-ref done-box 0)
                               (let ((lp (##vector-ref done-box 1)))
                                 (hash-put! __modules modpath lp)
                                 (when (or (eq? lp 'builtin) (string? lp))
                                   (__string-table-cow-put! __modules-ready-cell modpath lp))
                                 (unless (hash-get __load-order modpath)
                                   (hash-put! __load-order modpath __load-order-next)
                                   (set! __load-order-next (1+ __load-order-next)))))
                              ((or (eq? p 'resolving) (terminated-thread-exception? exn))
                               (hash-remove! __modules modpath))
                              (else
                               (hash-put! __modules modpath (list 'error exn))))
                             (__runtime-cv-broadcast! __load-cv))))))))
                (eh exn))
              (lambda ()
                (let ((decision
                       (let ((self (##current-thread))
                             (state (##vector 0))
                             (waiting? (##vector #f))
                             (inner-eh (##current-exception-handler)))
                         (##with-exception-handler
                          (lambda (e)
                            (declare (not interrupts-enabled))
                            (when (##vector-ref waiting? 0)
                              (##vector-set! waiting? 0 #f)
                              (if (##fx= (##vector-ref state 0) 2)
                                (hash-remove! __load-wait-for self)
                                (__runtime-mx-call-uninterruptible!
                                 __load-mx
                                 (lambda () (hash-remove! __load-wait-for self)))))
                            (__runtime-mx-unlock-if-held! __load-mx self state)
                            (inner-eh e))
                          (lambda ()
                            (__runtime-mx-lock-into! __load-mx self state)
                            (cond
                             ((hash-get __modules modpath)
                              => (lambda (st)
                                   (cond
                                    ((or (eq? 'builtin st) (string? st))
                                     (__runtime-mx-unlock-if-held! __load-mx self state)
                                     (cons 'done st))
                                    ((eq? 'loading st)
                                     (let ((owner (hash-get __load-owners modpath)))
                                       (if (__load-cycle? self owner)
                                         (begin
                                           (__runtime-mx-unlock-if-held! __load-mx self state)
                                           '(cycle))
                                         (begin
                                           (let ()
                                             (declare (not interrupts-enabled))
                                             (when owner
                                               (##vector-set! waiting? 0 #t)
                                               (hash-put! __load-wait-for self owner))
                                             (##vector-set! state 0 3)
                                             (__runtime-cv-wait! __load-mx __load-cv))
                                           (when (##vector-ref waiting? 0)
                                             (__runtime-mx-call-uninterruptible!
                                              __load-mx
                                              (lambda ()
                                                (hash-remove! __load-wait-for self)
                                                (##vector-set! waiting? 0 #f))))
                                           '(retry)))))
                                    ((and (pair? st) (eq? (car st) 'error))
                                     (__runtime-mx-unlock-if-held! __load-mx self state)
                                     (cons 'error (cadr st)))
                                    (else
                                     (__runtime-mx-unlock-if-held! __load-mx self state)
                                     (cons 'unexpected st)))))
                             (else
                              (let ()
                                (declare (not interrupts-enabled))
                                (##vector-set! claimed 0 'resolving))
                              (hash-put! __modules modpath 'loading)
                              (hash-put! __load-owners modpath self)
                              (__runtime-mx-unlock-if-held! __load-mx self state)
                              '(resolve))))))))
                  (if (eq? (car decision) 'resolve)
                    (let ((resolved (__call-with-runtime-barrier
                                     (lambda () (__resolve-library-module modpath)))))
                      (if resolved
                        (begin
                          (let ()
                            (declare (not interrupts-enabled))
                            (##vector-set! claimed 0 'loading))
                          (let ((loaded-path (__call-with-runtime-barrier
                                              (lambda () (__load-resolved-module resolved)))))
                            (let ()
                              (declare (not interrupts-enabled))
                              (##vector-set! done-box 1 loaded-path)
                              (##vector-set! done-box 0 #t))
                            (__runtime-mx-call-uninterruptible!
                             __load-mx
                             (lambda ()
                               (hash-put! __modules modpath loaded-path)
                               (when (or (eq? loaded-path 'builtin) (string? loaded-path))
                                 (__string-table-cow-put! __modules-ready-cell modpath loaded-path))
                               (hash-remove! __load-owners modpath)
                               (unless (hash-get __load-order modpath)
                                 (hash-put! __load-order modpath __load-order-next)
                                 (set! __load-order-next (1+ __load-order-next)))
                               (##vector-set! claimed 0 #f)
                               (__runtime-cv-broadcast! __load-cv)))
                            (cons 'done loaded-path)))
                        (begin
                          (__runtime-mx-call-uninterruptible!
                           __load-mx
                           (lambda ()
                             (##vector-set! claimed 0 #f)
                             (when (eq? (hash-get __modules modpath) 'loading)
                               (hash-remove! __load-owners modpath)
                               (hash-remove! __modules modpath))
                             (__runtime-cv-broadcast! __load-cv)))
                          '(not-found))))
                    decision))))))
        (case (car res)
          ((done) (cdr res))
          ((retry) (loop))
          ((cycle) (error "cyclic module load" modpath))
          ((error) (raise (cdr res)))
          ((not-found) (error "module not found" modpath))
          ((unexpected) (error "inernal error; unexpected loading state" (cdr res))))))))))

(def (reload-module! (modpath : :string))
  (let loop ()
    (let ((action
           (let ((self (##current-thread))
                 (state (##vector 0))
                 (waiting? (##vector #f))
                 (eh (##current-exception-handler)))
             (##with-exception-handler
              (lambda (e)
                (declare (not interrupts-enabled))
                (when (##vector-ref waiting? 0)
                  (##vector-set! waiting? 0 #f)
                  (if (##fx= (##vector-ref state 0) 2)
                    (hash-remove! __load-wait-for self)
                    (__runtime-mx-call-uninterruptible!
                     __load-mx
                     (lambda () (hash-remove! __load-wait-for self)))))
                (__runtime-mx-unlock-if-held! __load-mx self state)
                (eh e))
              (lambda ()
                (__runtime-mx-lock-into! __load-mx self state)
                (cond
                 ((hash-get __modules modpath)
                  => (lambda (st)
                       (cond
                        ((eq? st 'builtin)
                         (__runtime-mx-unlock-if-held! __load-mx self state)
                         '(builtin))
                        ((eq? 'loading st)
                         (let ((owner (hash-get __load-owners modpath)))
                           (if (__load-cycle? self owner)
                             (begin
                               (__runtime-mx-unlock-if-held! __load-mx self state)
                               '(still-loading))
                             (begin
                               (let ()
                                 (declare (not interrupts-enabled))
                                 (when owner
                                   (##vector-set! waiting? 0 #t)
                                   (hash-put! __load-wait-for self owner))
                                 (##vector-set! state 0 3)
                                 (__runtime-cv-wait! __load-mx __load-cv))
                               (when (##vector-ref waiting? 0)
                                 (__runtime-mx-call-uninterruptible!
                                  __load-mx
                                  (lambda ()
                                    (hash-remove! __load-wait-for self)
                                    (##vector-set! waiting? 0 #f))))
                               '(retry)))))
                        ((string? st)
                         (__runtime-mx-unlock-if-held! __load-mx self state)
                         (cons 'check-string st))
                        ((and (pair? st) (eq? (car st) 'error))
                         (hash-remove! __modules modpath)
                         (__runtime-mx-unlock-if-held! __load-mx self state)
                         '(reload))
                        (else
                         (__runtime-mx-unlock-if-held! __load-mx self state)
                         (cons 'unexpected st)))))
                 (else
                  (__runtime-mx-unlock-if-held! __load-mx self state)
                  '(reload))))))))
      (case (car action)
        ((builtin) (error "cannot reload builtin module" modpath))
        ((still-loading) (error "module is still loading"))
        ((retry) (loop))
        ((check-string)
         (let* ((st (cdr action))
                (latest-path (if (equal? (path-extension st) ".scm")
                               #f
                               (__find-library-module modpath))))
           (if (or (equal? (path-extension st) ".scm")
                   (not (equal? st latest-path)))
             (let ((evicted?
                    (let ((self (##current-thread))
                          (state (##vector 0))
                          (eh (##current-exception-handler)))
                      (##with-exception-handler
                       (lambda (e)
                         (declare (not interrupts-enabled))
                         (__runtime-mx-unlock-if-held! __load-mx self state)
                         (eh e))
                       (lambda ()
                         (__runtime-mx-lock-into! __load-mx self state)
                         (let ((cur (hash-get __modules modpath)))
                           (if (equal? cur st)
                             (begin
                               (hash-remove! __modules modpath)
                               (__string-table-cow-remove! __modules-ready-cell modpath)
                               (__runtime-mx-unlock-if-held! __load-mx self state)
                               #t)
                             (begin
                               (__runtime-mx-unlock-if-held! __load-mx self state)
                               #f))))))))
               (if evicted?
                 (load-module modpath)
                 (loop)))
             (void))))
        ((reload) (load-module modpath))
        ((noop) (void))
        ((unexpected) (error "inernal error; unexpected loading state" (cdr action)))))))

(def (__resolve-library-module modpath)
  (def (find-compiled-file npath)
    (let (basepath (##string-append npath ".o"))
      (let lp ((current #f) (n 1))
        (let (next (##string-append basepath (number->string n)))
          (if (##file-exists? next)
            (lp next (##fx+ n 1))
            current)))))

  (def (find-source-file npath)
    (let ((spath (##string-append npath ".scm")))
      (and (##file-exists? spath) spath)))

  (let lp ((rest (load-path)))
    (match rest
      ([dir . rest]
       (let* ((dir-norm (__normalize-load-dir dir))
              (npath (path-expand modpath dir-norm)))
         (cond
          ((find-compiled-file npath)
           => (lambda (path) ['disk dir-norm (__path-normalize-fast path) modpath]))
          ((let ((entry (__get-dir-bundle dir-norm)))
             (and entry
                  (let ((kind ((##vector-ref entry 1) modpath)))
                    (and kind
                         (let ((bmtime
                                (cond
                                 ((eq? kind 'std0) (##vector-ref entry 5))
                                 ((eq? kind 'base) (##vector-ref entry 5))
                                 ((eq? kind 'builtin-std0)
                                  (or (##vector-ref entry 5) (##vector-ref entry 4)))
                                 (else (##vector-ref entry 4)))))
                           (and bmtime
                                (let ((spath (find-source-file npath)))
                                  (or (not spath)
                                      (let ((mt (with-catch
                                                 (lambda (e)
                                                   (if (no-such-file-or-directory-exception? e) #f (raise e)))
                                                 (lambda () (__file-mtime spath)))))
                                        (or (not mt) (not (fl> mt bmtime))))))
                                entry))))))
           => (lambda (entry) ['bundle dir-norm entry modpath]))
          ((find-source-file npath)
           => (lambda (path) ['source (__path-normalize-fast path)]))
          (else (lp rest)))))
      (else #f))))

(def (__find-library-module modpath)
  (match (__resolve-library-module modpath)
    (['disk _ path _] path)
    (['bundle dir _ mod] (##string-append dir mod ".bundle"))
    (['source path] path)
    (else #f)))

(def (list-modules)
  => :list
  (:- (with-lock __load-mx (lambda () (hash->list __modules))) :list))

(def (module-load-order (modpath : :string))
  => :integer
  (let (ord
        (with-lock __load-mx
          (lambda ()
            (cond
             ((eq? (hash-get __modules modpath) 'builtin) 0)
             ((hash-get __load-order modpath))
             (else #f)))))
    (if (exact-integer? ord)
      ord
      (abort! (error "unknown module load order" module: modpath)))))
