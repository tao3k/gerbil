;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Shared Package Bundle (`libgerbil-bundle.o1`) Linker & Unified Bundle Link CAS
;;; (`:std/make/build/bundle`).

(import :gerbil/compiler
        :std/list/list
        :std/string/path
        :std/make/build/settings
        :std/make/build/fastpath)
(export
  bundle-cas-reset-stats!
  bundle-link-cas-stats
  bundle-delta-link-count
  build-directory-bundle!)

(def +bundle-cas-stats-mx+ (make-mutex 'std/make/bundle-cas-stats))
(def +bundle-cas-last-hits+ 0)
(def +bundle-cas-last-misses+ 0)
(def +bundle-cas-last-native-links+ 0)
(def +bundle-delta-last-links+ 0)

(def +bundle-delta-name+ "libgerbil-bundle-delta.o1")
(def +bundle-base-meta-file+ ".bundle-base.sexp")
(def +bundle-delta-min-base-mods+ 8)
(def +bundle-delta-max-mods+ 16)

(def (bundle-link-cas-stats)
  (with-lock +bundle-cas-stats-mx+
    (lambda ()
      (vector +bundle-cas-last-hits+
              +bundle-cas-last-misses+
              +bundle-cas-last-native-links+))))

(def (bundle-delta-link-count)
  (with-lock +bundle-cas-stats-mx+
    (lambda () +bundle-delta-last-links+)))

(def (bundle-cas-reset-stats!)
  (with-lock +bundle-cas-stats-mx+
    (lambda ()
      (set! +bundle-cas-last-hits+ 0)
      (set! +bundle-cas-last-misses+ 0)
      (set! +bundle-cas-last-native-links+ 0)
      (set! +bundle-delta-last-links+ 0))))

(def (bundle-file-stat path)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (let ((fi (file-info path #t)))
       (vector (file-info-device fi)
               (file-info-inode fi)
               (file-info-size fi)
               (time->seconds (file-info-last-modification-time fi)))))))

(def (bundle-try-load-base-meta stage-dir base-path)
  (let ((meta-path (path-expand +bundle-base-meta-file+ stage-dir)))
    (and (file-exists? base-path)
         (file-exists? meta-path)
         (with-catch
          (lambda (_) #f)
          (lambda ()
            (let ((data (call-with-input-file meta-path read)))
              (and (pair? data)
                   (eq? (car data) 'gerbil-bundle-base-v1)
                   (fx= (length data) 8)
                   (let ((live-stat (bundle-file-stat base-path)))
                     (and live-stat
                          (equal? live-stat (list-ref data 6))
                          data)))))))))

(def (bundle-write-base-meta! stage-dir pkg-tag shared? gambit-libdir dyn-cc-opts
                              final-ld-opts base-path compiled-entries digest-tbl)
  (with-catch
   (lambda (_) (void))
   (lambda ()
     (let ((base-stat (bundle-file-stat base-path)))
       (when base-stat
         (let* ((entry-stats
                 (let lp ((es compiled-entries) (acc '()))
                   (if (null? es)
                     (reverse acc)
                     (let* ((e (car es))
                            (rel (vector-ref e 0))
                            (disk-o (vector-ref e 1))
                            (c-st (bundle-file-stat (path-expand (string-append rel ".c") stage-dir)))
                            (o-st (bundle-file-stat (path-expand (string-append rel ".o") stage-dir)))
                            (d-st (and disk-o (bundle-file-stat disk-o)))
                            (dig (hash-get digest-tbl rel)))
                       (if (and c-st o-st (or (not disk-o) d-st))
                         (lp (cdr es) (cons (list rel c-st o-st d-st dig) acc))
                         #f)))))
                (meta-path (path-expand +bundle-base-meta-file+ stage-dir))
                (tmp-path (path-expand
                           (string-append +bundle-base-meta-file+ "." (number->string (##os-getpid)) ".tmp")
                           stage-dir)))
           (when entry-stats
             (unwind-protect
               (begin
                 (call-with-output-file [path: tmp-path create: 'maybe truncate: #t]
                   (lambda (p)
                     (write (list 'gerbil-bundle-base-v1
                                  pkg-tag shared? gambit-libdir dyn-cc-opts final-ld-opts
                                  base-stat entry-stats)
                            p)
                     (newline p)))
                 (rename-file tmp-path meta-path #t))
               (when (file-exists? tmp-path)
                 (with-catch void (lambda () (delete-file tmp-path))))))))))))

;; Check whether an incremental two-tier overlay delta (`libgerbil-bundle-delta.o1`)
;; can link only the K changed/added objects without re-linking the base bundle.
;; Returns `(values delta-rels cached-digests base-stat)` when eligible, else `(values #f #f #f)`.
(def (bundle-compute-delta-plan stage-dir base-path pkg-tag shared? gambit-libdir
                                dyn-cc-opts final-ld-opts compiled-entries)
  (let ((n (length compiled-entries))
        (meta (bundle-try-load-base-meta stage-dir base-path)))
    (if (and meta
             (fx>= n +bundle-delta-min-base-mods+)
             (equal? (list-ref meta 1) pkg-tag)
             (equal? (list-ref meta 2) shared?)
             (equal? (list-ref meta 3) gambit-libdir)
             (equal? (list-ref meta 4) dyn-cc-opts)
             (equal? (list-ref meta 5) final-ld-opts))
      (let* ((base-stat (list-ref meta 6))
             (base-list (list-ref meta 7))
             (base-tbl (make-hash-table))
             (cur-tbl (make-hash-table))
             (now (time->seconds (current-time))))
        (for-each (lambda (rec) (hash-put! base-tbl (car rec) rec)) base-list)
        (for-each (lambda (e) (hash-put! cur-tbl (vector-ref e 0) e)) compiled-entries)
        ;; Every base compiled module must still exist; deletions force full compaction.
        (let ((deleted?
               (let lp ((bs base-list))
                 (and (pair? bs)
                      (or (not (hash-get cur-tbl (caar bs)))
                          (lp (cdr bs)))))))
          (if deleted?
            (values #f #f #f)
            (let ((dirty '())
                  (cached-digs (make-hash-table)))
              (for-each
                (lambda (e)
                  (let* ((rel (vector-ref e 0))
                         (disk-o (vector-ref e 1))
                         (rec (hash-get base-tbl rel)))
                    (if (not rec)
                      (set! dirty (cons e dirty))
                      (let* ((exp-c (list-ref rec 1))
                             (exp-o (list-ref rec 2))
                             (exp-d (list-ref rec 3))
                             (exp-dig (list-ref rec 4))
                             (cur-c (bundle-file-stat (path-expand (string-append rel ".c") stage-dir)))
                             (cur-o (bundle-file-stat (path-expand (string-append rel ".o") stage-dir)))
                             (cur-d (and disk-o (bundle-file-stat disk-o)))
                             ;; Enforce coarse 1s racy-window safety on unchanged stat tuples.
                             (settled?
                              (and cur-c cur-o
                                   (>= (- now (vector-ref cur-c 3)) 1.0)
                                   (>= (- now (vector-ref cur-o 3)) 1.0)
                                   (or (not disk-o)
                                       (and cur-d (>= (- now (vector-ref cur-d 3)) 1.0))))))
                        (if (and settled?
                                 (equal? cur-c exp-c)
                                 (equal? cur-o exp-o)
                                 (equal? cur-d exp-d))
                          (when exp-dig
                            (hash-put! cached-digs rel exp-dig))
                          (set! dirty (cons e dirty)))))))
                compiled-entries)
              (let ((k (length dirty)))
                (if (and (fx>= k 1)
                         (fx<= k +bundle-delta-max-mods+)
                         (fx<= (fx* k 4) n))
                  (values (reverse dirty) cached-digs base-stat)
                  (values #f #f #f)))))))
      (values #f #f #f))))

(def (bundle-find-executable name)
  (let loop ((dirs (string-split (getenv "PATH" "") #\:)))
    (match dirs
      ([dir . rest]
       (let (candidate (and (not (string-empty? dir)) (path-expand name dir)))
         (if (and candidate
                  (file-exists? candidate)
                  (eq? (file-type candidate) 'regular))
           candidate
           (loop rest))))
      (else #f))))

(def (bundle-invoke program args (capture? #f))
  (let* ((proc (open-process [path: program arguments: args
                                    stdout-redirection: capture?
                                    stderr-redirection: #f]))
         (output (and capture? (read-line proc #f)))
         (status (process-status proc)))
    (close-port proc)
    (unless (zero? status)
      (error "process exited abnormally" program status))
    (if (eof-object? output) "" output)))

(def (bundle-file-digests files)
  (def (cmd)
    (cond
     ((bundle-find-executable "sha256sum") => (lambda (c) [c "--"]))
     ((bundle-find-executable "shasum") => (lambda (c) [c "-a" "256" "--"]))
     (else (error "neither sha256sum nor shasum found in PATH"))))
  (def (batch group)
    (let* ((c (cmd))
           (out (bundle-invoke (car c) (append (cdr c) group) #t))
           (lines (filter (lambda (l) (not (string-empty? l)))
                          (string-split out #\newline))))
      (map (lambda (line)
             (let* ((w (car (filter (lambda (x) (not (string-empty? x)))
                                    (string-split line #\space))))
                    (d (if (string-prefix? "\\" w)
                         (substring w 1 (string-length w))
                         w)))
               d))
           lines)))
  (let lp ((rest files) (acc []))
    (if (null? rest)
      (reverse acc)
      (let-values (((group tail) (split-at rest (min (length rest) 32))))
        (lp tail (append (reverse (batch group)) acc))))))

(def (bundle-dedupe-flags flags)
  (let loop ((rest flags) (seen (make-hash-table)) (acc []))
    (match rest
      ([flag . tail]
       (if (and (> (string-length flag) 2)
                (or (string-prefix? "-L" flag) (string-prefix? "-l" flag))
                (hash-get seen flag))
         (loop tail seen acc)
         (begin
           (hash-put! seen flag #t)
           (loop tail seen (cons flag acc)))))
      (else (reverse acc)))))

;; Single-invocation fused bundle compiler/linker: compiles tiny generated
;; manifest/link `.c` files and links precompiled `.o` files into `tmp-out`
;; using Gambit's configured `gambuild-obj-config` compiler in ONE `cc` process
;; (zero intermediate `.o` files, zero extra `gsc-compile-object` spawns).
;; Transparently falls back to 2-stage compile + link on VisualC or missing config.
(def (bundle-fused-link! gsc gcc gambit-libdir dyn-cc-opts shared?
                         c-files o-files rsp-file tmp-out final-ld-opts)
  (let* ((cfg (and (not (os-visualc?)) (gambuild-obj-config gsc #f)))
         (bundle-flags
          (cond
           ((os-darwin?) ["-bundle" "-Wl,-S"])
           ((os-linux?) ["-shared" "-Wl,--strip-debug"])
           (else ["-shared"])))
         (lib-flags
          (if shared?
            [(string-append (if (os-darwin?) "-Wl,-rpath," "-Wl,-rpath=")
                            gambit-libdir)
             "-L" gambit-libdir]
            (if (os-darwin?) ["-undefined" "dynamic_lookup"] []))))
    (if cfg
      (let* ((dyn-tokens (filter (lambda (s) (not (string-empty? s)))
                                 (string-split dyn-cc-opts #\space)))
             (fast-plan (and (pair? c-files)
                             (gsc-resolve-fast-o0-cc-plan
                              (car cfg) (cadr cfg) dyn-tokens final-ld-opts (car c-files) #f)))
             (eff-cc    (if fast-plan (car fast-plan) (car cfg)))
             (eff-base  (if fast-plan (cadr fast-plan) (cadr cfg))))
        (when (pair? o-files)
          (call-with-output-file rsp-file
            (lambda (port)
              (for-each (lambda (o) (display o port) (newline port)) o-files))))
        (bundle-invoke eff-cc
                       [eff-base ...
                        dyn-tokens ...
                        bundle-flags ...
                        lib-flags ...
                        "-o" tmp-out
                        c-files ...
                        (if (pair? o-files) [(string-append "@" rsp-file)] []) ...
                        final-ld-opts ...]))
      (let ((compiled-os
             (map (lambda (c)
                    (gsc-compile-object gsc c ["-cc-options" dyn-cc-opts])
                    (string-append (path-strip-extension c) ".o"))
                  c-files)))
        (unwind-protect
          (begin
            (call-with-output-file rsp-file
              (lambda (port)
                (for-each (lambda (o) (display o port) (newline port))
                          (append o-files compiled-os))))
            (bundle-invoke gcc
                           [bundle-flags ...
                            lib-flags ...
                            "-o" tmp-out
                            (string-append "@" rsp-file)
                            final-ld-opts ...]))
          (for-each (lambda (o)
                      (when (file-exists? o)
                        (with-catch void (lambda () (delete-file o)))))
                    compiled-os))))))

(def (bundle-phase-scm-name? base)
  (let ((len (string-length base)))
    (and (fx> len 5)
         (string-suffix? ".scm" base)
         (let lp ((i (fx- len 5)) (saw-digit? #f))
           (and (fx>= i 0)
                (let ((ch (string-ref base i)))
                  (cond
                   ((and (char>=? ch #\0) (char<=? ch #\9))
                    (lp (fx- i 1) #t))
                   ((char=? ch #\~)
                    saw-digit?)
                   (else #f))))))))

;; Link staged dynamic objects and pure manifest loaders under <libdir> into
;; <libdir>/libgerbil-bundle.o1 whenever at least one bundleable module exists.
(def (build-directory-bundle! libdir-in (shutdown-gsc-pool? #t) (bundle-cas-hook #f) (force? #f))
  (let* ((libdir (path-expand "" (path-normalize (path-expand libdir-in))))
         (stage-dir (path-expand ".bundle-obj" libdir)))
    (let ((entries [])
          (ld-opts []))
      (def (walk path)
        (when (file-exists? path)
          (let (base (path-strip-directory path))
            (unless (or (string-prefix? "." base)
                        (string-suffix? ".dSYM" base)
                        (equal? base "static"))
              (cond
               ((eq? (file-type path) 'directory)
                (for-each (lambda (n) (walk (path-expand n path)))
                          (list-sort string<? (directory-files path))))
               ((string-suffix? ".scm" base)
                (let* ((norm (path-normalize path))
                       (rel-scm (substring norm (string-length libdir) (string-length norm)))
                       (rel (path-strip-extension rel-scm))
                       (stage-c (path-expand (string-append rel ".c") stage-dir))
                       (stage-o (path-expand (string-append rel ".o") stage-dir)))
                  (cond
                   ((and (file-exists? stage-c) (file-exists? stage-o))
                    (let ((disk-o (latest-compiled-object (path-strip-extension norm)))
                          (ldd-file (path-expand (string-append rel ".ldd") stage-dir)))
                      (set! entries (cons (vector rel disk-o #f) entries))
                      (when (file-exists? ldd-file)
                        (let (flags (call-with-input-file ldd-file read))
                          (when (list? flags)
                            (set! ld-opts (append (reverse flags) ld-opts)))))))
                   ((not (bundle-phase-scm-name? base))
                    (let* ((disk-o (latest-compiled-object (path-strip-extension norm)))
                           (pure-deps (and (not disk-o) (extract-pure-loader-deps norm))))
                      (when pure-deps
                        (set! entries (cons (vector rel #f pure-deps) entries)))))))))))))
      (walk libdir)
      (let* ((entries (reverse entries))
             (compiled-entries (filter (lambda (e) (not (vector-ref e 2))) entries))
             (pure-entries (filter (lambda (e) (vector-ref e 2)) entries)))
        (if (and (null? compiled-entries) (gsc-skip-runtime-native?))
          ;; Zero-C Dev Tier with 0 native objects: unlink any stale bundle so
          ;; old native code can never shadow fresh ~0.scm (`inv_ZeroCEmptyBundleUnlinked`).
          (for-each
            (lambda (p)
              (when (file-exists? p)
                (with-catch void (lambda () (delete-file p)))))
            (list (path-expand "libgerbil-bundle.o1" libdir)
                  (path-expand +bundle-delta-name+ libdir)
                  (path-expand +bundle-base-meta-file+ stage-dir)))
          (when (or (pair? compiled-entries) (pair? pure-entries))
          (create-directory* stage-dir)
          (let* ((pkg-tag (number->string (equal?-hash libdir) 16))
                 (mod-prefix (string-append "gerbil-pkg:" pkg-tag ":"))
                 (manifest-ref (string-append "gerbil-pkg:" pkg-tag ":manifest"))
                 (bundle-name "libgerbil-bundle.o1")
                 (gsc (or (getenv "GERBIL_GSC" #f) default-gambit-gsc))
                 (gcc (or (getenv "GERBIL_GCC" #f)
                          (getenv "CC" #f)
                          (if (os-visualc?) "cl" "gcc")))
                 (gambit-libdir (path-expand "lib" (gerbil-home)))
                 ;; Note: bundle manifests use only core Gambit primitives (`make-table`,
                 ;; `for-each`, `##load-module`), needing zero `_gambit#.scm` macros so
                 ;; `gsc-compile-to-c` hits the ~10ms warm persistent `gsc` worker pool!
                 (dyn-cc-opts (if (os-visualc?) "-D___DYNAMIC" "-O0 -D___DYNAMIC -fPIC"))
                 (rels (map (lambda (e) (vector-ref e 0)) compiled-entries))
                 (disk-entries (filter (lambda (e) (vector-ref e 1)) compiled-entries))
                 (digest-tbl (make-hash-table))
                 (_ (when (pair? disk-entries)
                      (for-each (lambda (entry digest)
                                  (hash-put! digest-tbl (vector-ref entry 0) digest))
                                disk-entries
                                (bundle-file-digests
                                 (map (lambda (e) (vector-ref e 1)) disk-entries)))))
                 (rows (map (lambda (entry)
                              (let ((rel (vector-ref entry 0))
                                    (pure-deps (vector-ref entry 2)))
                                (if pure-deps
                                  [rel #f pure-deps]
                                  [rel (string->symbol (string-append mod-prefix rel))
                                       (hash-get digest-tbl rel)])))
                            entries))
                 ;; PID-scoped per-link staging filenames prevent concurrent OS processes
                 ;; targeting the same libdir from racing on __bundle_manifest.c / objects.rsp!
                 (pid-tag (number->string (##os-getpid)))
                 (manifest-base (string-append "__bundle_manifest_" pid-tag))
                 (manifest-scm (path-expand (string-append manifest-base ".scm") stage-dir))
                 (manifest-c (path-expand (string-append manifest-base ".c") stage-dir))
                 (manifest-o (path-expand (string-append manifest-base ".o") stage-dir))
                 (link-c (string-append bundle-name "_" pid-tag "_.c"))
                 (link-o (string-append bundle-name "_" pid-tag "_.o"))
                 (rsp-file (path-expand (string-append "objects_" pid-tag ".rsp") stage-dir))
                 (rel-cs (append (map (lambda (r) (string-append r ".c")) rels)
                                 [(string-append manifest-base ".c")]))
                 (rel-os (append (map (lambda (r) (string-append r ".o")) rels)
                                 [(string-append manifest-base ".o") link-o]))
                 (shared? (enable-shared?))
                 (final-ld-opts
                  (bundle-dedupe-flags
                   (if shared?
                     (append (reverse ld-opts) ["-lgambit"])
                     (filter (lambda (f) (not (equal? f "-lgambit")))
                             (reverse ld-opts)))))
                 (tmp-out (path-expand (string-append bundle-name "_" pid-tag ".tmp") stage-dir))
                 (final-out (path-expand bundle-name libdir))
                 (delta-out (path-expand +bundle-delta-name+ libdir))
                 (compiled-pairs
                  (and bundle-cas-hook
                       (map (lambda (r)
                              (vector r
                                      (path-expand (string-append r ".c") stage-dir)
                                      (path-expand (string-append r ".o") stage-dir)))
                            rels))))
            ;; Fast path: two-tier incremental overlay delta (`libgerbil-bundle-delta.o1`)
            ;; when base `libgerbil-bundle.o1` is valid and only K <= 16 (<= 25%) modules changed.
            (let-values (((delta-entries delta-cached-digs base-stat)
                          (if force?
                            (values #f #f #f)
                            (bundle-compute-delta-plan
                             stage-dir final-out pkg-tag shared? gambit-libdir
                             dyn-cc-opts final-ld-opts compiled-entries))))
              (if delta-entries
                ;; True O(K) delta overlay: manifest contains ONLY the K changed/added
                ;; compiled modules (plus any newly added pure loaders), while untouched
                ;; base modules are served via the composed base manifest in `loader.ss`!
                (let* ((delta-rels (map (lambda (e) (vector-ref e 0)) delta-entries))
                       (delta-disk-entries (filter (lambda (e) (vector-ref e 1)) delta-entries))
                       (delta-dig-tbl (let ((t (make-hash-table)))
                                        (when (pair? delta-disk-entries)
                                          (for-each (lambda (entry digest)
                                                      (hash-put! t (vector-ref entry 0) digest))
                                                    delta-disk-entries
                                                    (bundle-file-digests
                                                     (map (lambda (e) (vector-ref e 1)) delta-disk-entries))))
                                        t))
                       (delta-rows
                        (map (lambda (entry)
                               (let ((rel (vector-ref entry 0)))
                                 [rel (string->symbol (string-append mod-prefix rel))
                                      (hash-get delta-dig-tbl rel)
                                      'delta]))
                             delta-entries))
                       (d-gen (inexact->exact (truncate (* (time->seconds (current-time)) 1000.0))))
                       (d-manifest-ref (string-append "gerbil-pkg:" pkg-tag ":delta-manifest:" (number->string d-gen)))
                       (d-manifest-base (string-append "__bundle_dmanifest_" pid-tag))
                       (d-manifest-scm (path-expand (string-append d-manifest-base ".scm") stage-dir))
                       (d-manifest-c (path-expand (string-append d-manifest-base ".c") stage-dir))
                       (d-link-c (string-append +bundle-delta-name+ "_" pid-tag "_.c"))
                       (d-rsp-file (path-expand (string-append "dobjects_" pid-tag ".rsp") stage-dir))
                       (d-rel-cs (append (map (lambda (r) (string-append r ".c")) delta-rels)
                                         [(string-append d-manifest-base ".c")]))
                       (d-rel-os (map (lambda (r) (string-append r ".o")) delta-rels))
                       (d-tmp-out (path-expand (string-append +bundle-delta-name+ "_" pid-tag ".tmp") stage-dir)))
                  (with-lock +bundle-cas-stats-mx+
                    (lambda () (set! +bundle-delta-last-links+ (fx1+ +bundle-delta-last-links+))))
                  (call-with-output-file d-manifest-scm
                    (lambda (port)
                      (write
                       `(let ((entries (make-table test: equal?)))
                          (for-each (lambda (row)
                                      (table-set! entries (car row) (cdr row)))
                                    ',delta-rows)
                          (__register-shared-bundle-delta!
                           ',base-stat
                           (lambda (modpath)
                             (let ((row (table-ref entries modpath #f)))
                               (and row (caddr row))))
                           (lambda (modpath)
                             (let ((row (table-ref entries modpath #f)))
                               (and row
                                    (if (car row)
                                      (begin (##load-module (car row)) #t)
                                      (begin (for-each load-module (cadr row)) #t)))))
                           (lambda (modpath disk-path)
                             (let ((row (table-ref entries modpath #f)))
                               (and row
                                    (car row)
                                    (cadr row)
                                    (__shared-bundle-file-matches? disk-path (cadr row))
                                    (begin (##load-module (car row)) disk-path))))))
                       port)
                      (newline port)))
                  (unwind-protect
                    (begin
                      ;; Warm persistent gsc worker (~4ms manifest + ~1ms link-flat!)
                      (gsc-compile-to-c gsc ["-c" "-o" d-manifest-c
                                             "-module-ref" d-manifest-ref
                                             "-target" "C"
                                             d-manifest-scm])
                      (parameterize ((current-directory stage-dir))
                        (gsc-link-flat gsc d-rel-cs d-link-c +bundle-delta-name+)
                        (bundle-fused-link! gsc gcc gambit-libdir dyn-cc-opts shared?
                                            [(string-append d-manifest-base ".c") d-link-c]
                                            d-rel-os d-rsp-file d-tmp-out final-ld-opts))
                      (rename-file d-tmp-out delta-out #t))
                    (begin
                      (for-each (lambda (p)
                                  (when (file-exists? p)
                                    (with-catch void (lambda () (delete-file p)))))
                                (list d-manifest-scm d-manifest-c
                                      (path-expand d-link-c stage-dir)
                                      d-rsp-file d-tmp-out))
                      (when shutdown-gsc-pool?
                        (gsc-worker-pool-shutdown!)))))
                ;; Full base bundle path: probe unified package bundle CAS before native link.
                (if (and bundle-cas-hook
                         (not force?)
                         ((vector-ref bundle-cas-hook 0)
                          pkg-tag shared? gambit-libdir dyn-cc-opts rows compiled-pairs final-ld-opts final-out))
                  (begin
                    (when (file-exists? delta-out)
                      (with-catch void (lambda () (delete-file delta-out))))
                    (bundle-write-base-meta! stage-dir pkg-tag shared? gambit-libdir dyn-cc-opts
                                             final-ld-opts final-out compiled-entries digest-tbl)
                    (with-lock +bundle-cas-stats-mx+
                      (lambda () (set! +bundle-cas-last-hits+ (fx1+ +bundle-cas-last-hits+))))
                    (when shutdown-gsc-pool?
                      (gsc-worker-pool-shutdown!)))
                  (begin
                    (with-lock +bundle-cas-stats-mx+
                      (lambda ()
                        (when bundle-cas-hook
                          (set! +bundle-cas-last-misses+ (fx1+ +bundle-cas-last-misses+)))
                        (set! +bundle-cas-last-native-links+ (fx1+ +bundle-cas-last-native-links+))))
                    (call-with-output-file manifest-scm
                      (lambda (port)
                        (write
                         `(let ((entries (make-table test: equal?)))
                            (for-each (lambda (row)
                                        (table-set! entries (car row) (cdr row)))
                                      ',rows)
                            (__register-shared-bundle!
                             (lambda (modpath)
                               (and (table-ref entries modpath #f) #t))
                             (lambda (modpath)
                               (let ((row (table-ref entries modpath #f)))
                                 (and row
                                      (if (car row)
                                        (begin (##load-module (car row)) #t)
                                        (begin (for-each load-module (cadr row)) #t)))))
                             (lambda (modpath disk-path)
                               (let ((row (table-ref entries modpath #f)))
                                 (and row
                                      (car row)
                                      (cadr row)
                                      (__shared-bundle-file-matches? disk-path (cadr row))
                                      (begin (##load-module (car row)) disk-path))))))
                         port)
                        (newline port)))
                    (unwind-protect
                      (begin
                        (gsc-compile-to-c gsc ["-c" "-o" manifest-c
                                               "-module-ref" manifest-ref
                                               "-target" "C"
                                               manifest-scm])
                        (parameterize ((current-directory stage-dir))
                          (gsc-link-flat gsc rel-cs link-c bundle-name)
                          (bundle-fused-link! gsc gcc gambit-libdir dyn-cc-opts shared?
                                              [(string-append manifest-base ".c") link-c]
                                              (map (lambda (r) (string-append r ".o")) rels)
                                              rsp-file tmp-out final-ld-opts))
                        ;; Crash-safe order: atomically rename new base FIRST, then unlink stale delta.
                        (rename-file tmp-out final-out #t)
                        (when (file-exists? delta-out)
                          (with-catch void (lambda () (delete-file delta-out))))
                        (bundle-write-base-meta! stage-dir pkg-tag shared? gambit-libdir dyn-cc-opts
                                                 final-ld-opts final-out compiled-entries digest-tbl)
                        (when bundle-cas-hook
                          ((vector-ref bundle-cas-hook 1)
                           pkg-tag shared? gambit-libdir dyn-cc-opts rows compiled-pairs final-ld-opts final-out)))
                      (begin
                        (for-each (lambda (p)
                                    (when (file-exists? p)
                                      (with-catch void (lambda () (delete-file p)))))
                                  (list manifest-scm manifest-c
                                        (path-expand link-c stage-dir)
                                        rsp-file tmp-out))
                        (when shutdown-gsc-pool?
                          (gsc-worker-pool-shutdown!)))))))))))))))

;; Dependencies may have been rebuilt since an earlier freshness check, including
;; in this invocation. Always observe the current file and library timestamps.
