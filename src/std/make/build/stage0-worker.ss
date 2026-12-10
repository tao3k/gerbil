;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Compiled Stage-0 Frontend Worker & Pre-Warmed POSIX Copy-on-Write
;;; Fork-Zygote Seed (`:std/make/build/stage0-worker`).
;;;
;;; Implements the worker-side contract of `stage0_cow_zygote_and_expander_algebra.qnt`:
;;;   - Compiled worker loop (zero runtime `-e` string interpretation);
;;;   - Single-threaded (`-:p1`) Zygote seed pre-initializing `:gerbil/compiler`,
;;;     `(optimizer-info-init!)`, and external-only read-only library `.ssi`/`.ssib`
;;;     modules strictly with `srcdir` and `libdir` excluded from `load-path`
;;;     (`inv_ZeroActiveModuleShadowingInZygote`);
;;;   - Fail-closed kernel single-thread verification immediately before every
;;;     `zygote-fork-safe` (`inv_NeverForkMultiThreaded`);
;;;   - Synchronous child reaping on parent pipe close / shutdown
;;;     (`inv_ZeroOrphanedWorkersOnShutdown`).

(import :gerbil/expander
        :gerbil/compiler
        :gerbil/compiler/base
        :gerbil/compiler/optimize
        :std/os/zygote)
(export
  +stage0-zygote-max-prewarm+
  stage0-external-prewarm-ids
  stage0-worker-handle-request
  stage0-worker-stdio-main
  stage0-zygote-seed-main)

(def +stage0-zygote-max-prewarm+ 64)

(def (stage0-zygote-skip-prewarm-id? id)
  (let ((s (symbol->string id)))
    (or (string-prefix? "std/os/zygote" s)
        (string-prefix? "std/net/httpd" s)
        (string-prefix? "std/net/http/server" s)
        (string-prefix? "std/db/" s)
        (string-prefix? "std/misc/process" s)
        (string-prefix? "std/make/daemon" s)
        (string-prefix? "std/make/build/stage0-" s)
        (string-prefix? "gerbil/compiler" s)
        (string-prefix? "gerbil/expander" s))))

;; Select the most frequently imported immutable external library module symbols
;; (`:foo/bar`) from `pre-scanned-hints`, strictly excluding every module in
;; `active-id-set` and any FFI/daemon/server side-effect module.
(def (stage0-external-prewarm-ids pre-scanned-hints active-id-set)
  (if (not pre-scanned-hints)
    '()
    (let ((counts (make-hash-table-eq)))
      (hash-for-each
        (lambda (_mod deps)
          (when (list? deps)
            (for-each
              (lambda (d)
                (when (and (symbol? d)
                           (not (and active-id-set (hash-get active-id-set d)))
                           (not (stage0-zygote-skip-prewarm-id? d)))
                  (hash-put! counts d (fx1+ (hash-ref counts d 0)))))
              deps)))
        pre-scanned-hints)
      (let* ((pairs (list-sort (lambda (a b) (fx> (cdr a) (cdr b)))
                               (hash->list counts)))
             (limit +stage0-zygote-max-prewarm+))
        (let lp ((rest pairs) (n 0) (acc '()))
          (if (or (null? rest) (fx>= n limit))
            (reverse acc)
            (let* ((sym (caar rest))
                   (lib-sym (string->symbol (string-append ":" (symbol->string sym)))))
              (lp (cdr rest) (fx1+ n) (cons lib-sym acc)))))))))

(def (stage0-strip-nest id)
  (let* ((s (symbol->string id))
         (len (string-length s)))
    (let lp ((i 0))
      (cond
       ((fx>= i len) id)
       ((eqv? (string-ref s i) #\~) (string->symbol (substring s 0 i)))
       (else (lp (fx1+ i)))))))

(def (stage0-ctx-path-str ctx)
  (let ((mp (and (module-context? ctx) (module-context-path ctx))))
    (cond
     ((string? mp) mp)
     ((and (pair? mp) (string? (car mp))) (car mp))
     (else #f))))

(def (stage0-collect-deps mod self-id)
  (let ((seen (make-hash-table-eq))
        (acc '())
        (ss-paths '()))
    (def (add! in)
      (cond
       ((or (module-context? in) (prelude-context? in))
        (let ((did (expander-context-id in)))
          (when did
            (let ((top (stage0-strip-nest did)))
              (when (and (not (eq? top self-id)) (not (hash-get seen top)))
                (hash-put! seen top #t)
                (set! acc (cons top acc))
                (let ((p (stage0-ctx-path-str in)))
                  (when (and p (string-suffix? ".ss" p))
                    (set! ss-paths (cons p ss-paths)))))))))
       ((module-import? in) (add! (module-import-source in)))
       ((module-export? in) (add! (module-export-context in)))
       ((import-set? in) (add! (import-set-source in)))))
    (let ((pre (core-context-prelude mod)))
      (when pre (add! pre)))
    (for-each add! (module-context-import mod))
    (cons acc ss-paths)))

(def (stage0-collect-transitive-cas-deps mod self-id srcpath home-lib)
  (let ((visited (make-hash-table-eq))
        (dep-ids (make-hash-table-eq))
        (dep-files (make-hash-table)))
    (def (add-file! p)
      (when (and (string? p) (file-exists? p))
        (let ((np (path-normalize (path-expand p))))
          (unless (string-prefix? home-lib np)
            (hash-put! dep-files np #t)))))
    (def (add-fps! np)
      (let ((fps (hash-get gx#__module-source-fingerprints np)))
        (when (list? fps)
          (for-each (lambda (e) (when (pair? e) (add-file! (car e)))) fps))))
    (def (visit-ctx! c)
      (when (and c (not (hash-get visited c)))
        (hash-put! visited c #t)
        (let ((did (expander-context-id c)))
          (when did
            (let ((top (stage0-strip-nest did)))
              (unless (eq? top self-id)
                (hash-put! dep-ids top #t)
                (let ((p (stage0-ctx-path-str c)))
                  (when (and p (file-exists? p))
                    (let ((np (path-normalize (path-expand p))))
                      (unless (string-prefix? home-lib np)
                        (hash-put! dep-files np #t)
                        (add-fps! np)
                        (when (string-suffix? ".ssi" np)
                          (let* ((base (path-strip-extension np))
                                 (ssxi (string-append base ".ssxi.ss")))
                            (when (file-exists? ssxi) (hash-put! dep-files ssxi #t))
                            (let ((ph0 (string-append base "~0.scm")))
                              (when (file-exists? ph0) (hash-put! dep-files ph0 #t)))
                            (let lp ((k 1))
                              (let ((ph (string-append base "~" (number->string k) ".scm")))
                                (when (file-exists? ph)
                                  (hash-put! dep-files ph #t)
                                  (lp (fx1+ k)))))))))))))))
        (let ((pre (core-context-prelude c)))
          (when pre (visit! pre)))
        (when (module-context? c)
          (for-each visit! (module-context-import c)))))
    (def (visit! in)
      (cond
       ((or (module-context? in) (prelude-context? in)) (visit-ctx! in))
       ((module-import? in) (visit! (module-import-source in)))
       ((module-export? in) (visit! (module-export-context in)))
       ((import-set? in) (visit! (import-set-source in)))))
    (visit-ctx! mod)
    (add-fps! (path-normalize (path-expand srcpath)))
    (cons (hash-keys dep-ids) (hash-keys dep-files))))

(def (stage0-over-watermark? recycle-bytes)
  (let* ((ps (##process-statistics))
         (live (max (f64vector-ref ps 15)
                    (+ (f64vector-ref ps 17) (f64vector-ref ps 19)))))
    (> live recycle-bytes)))

(def (stage0-find-missing-active-dep-in-exn e active-tbl done-tbl)
  (let ((msg (call-with-output-string (lambda (p) (display-exception e p))))
        (hits '()))
    (when (or (string-contains msg "Cannot find library module")
              (string-contains msg "cannot find library module"))
      (hash-for-each
        (lambda (id _)
          (when (not (hash-get done-tbl id))
            (let ((sym-str (string-append ":" (symbol->string id))))
              (when (string-contains msg sym-str)
                (set! hits (cons id hits))))))
        active-tbl))
    hits))

;; Execute one Stage-0 compile request datum and return the reply S-expr:
;;   (__STAGE0_REPLY__ seq ok jobs recycle? cas-dep-ids cas-dep-files emitted)
;;   (__STAGE0_REPLY__ seq need-deps missing recycle?)
;;   (__STAGE0_REPLY__ seq err msg)
(def (stage0-worker-handle-request req home-lib)
  (let* ((seq (list-ref req 0))
         (srcdir (list-ref req 1))
         (pkg-bundle-dir (list-ref req 2))
         (w-load-path (list-ref req 3))
         (srcpath (list-ref req 4))
         (gxc-opts (list-ref req 5))
         (active-ids (list-ref req 6))
         (completed-ids (list-ref req 7))
         (recycle-bytes (list-ref req 8))
         (active-tbl (make-hash-table-eq))
         (done-tbl (make-hash-table-eq)))
    (for-each (lambda (x) (hash-put! active-tbl x #t)) active-ids)
    (for-each (lambda (x) (hash-put! done-tbl x #t)) completed-ids)
    (with-catch
      (lambda (e)
        (let ((missing (stage0-find-missing-active-dep-in-exn e active-tbl done-tbl)))
          (if (pair? missing)
            (begin
              (with-catch void (lambda () (core-invalidate-module! srcpath)))
              (list '__STAGE0_REPLY__ seq 'need-deps missing #f))
            (let ((msg (call-with-output-string (lambda (p) (display-exception e p)))))
              (list '__STAGE0_REPLY__ seq 'err msg)))))
      (lambda ()
        (current-directory srcdir)
        (set-load-path! w-load-path)
        (parameterize ((current-compilation-target 'C)
                       (current-compile-bundle-libdir pkg-bundle-dir)
                       (current-expander-compiling? #t))
          (let* ((mod (import-module srcpath #f #f))
                 (eid (expander-context-id mod))
                 (dep-info (stage0-collect-deps mod eid))
                 (deps (car dep-info))
                 (dep-ss-paths (cdr dep-info))
                 (missing (filter (lambda (d)
                                    (and (hash-get active-tbl d)
                                         (not (hash-get done-tbl d))))
                                  deps)))
            (if (pair? missing)
              (begin
                (core-invalidate-module! srcpath)
                (list '__STAGE0_REPLY__ seq 'need-deps missing #t))
              (let ((co (vector (make-mutex 'stage0/out)
                                (make-hash-table) '() (make-hash-table))))
                (parameterize ((current-compilation-output co))
                  (compile-module srcpath gxc-opts))
                (let* ((cas-deps (stage0-collect-transitive-cas-deps mod eid srcpath home-lib))
                       (raw (reverse (vector-ref co 2)))
                       (jobs (map (lambda (e)
                                    (list (list-ref e 0) (list-ref e 2)
                                          (list-ref e 3) (list-ref e 4)))
                                  raw))
                       (emitted (hash-keys (vector-ref co 1)))
                       (rec? (stage0-over-watermark? recycle-bytes)))
                  (with-catch void (lambda () (core-invalidate-module! srcpath)))
                  (for-each (lambda (p) (with-catch void (lambda () (core-invalidate-module! p))))
                            dep-ss-paths)
                  (list '__STAGE0_REPLY__ seq 'ok jobs rec?
                        (car cas-deps) (cdr cas-deps) emitted))))))))))

;; Compiled direct-subprocess entry point (boosted retries and non-Zygote fallback).
(def (stage0-worker-stdio-main)
  (let ((out-port (current-output-port))
        (home-lib (path-expand "" (path-normalize (path-expand "lib" (gerbil-home))))))
    (let loop ()
      (let ((req (read)))
        (unless (eof-object? req)
          (let ((reply (stage0-worker-handle-request req home-lib)))
            (write reply out-port)
            (newline out-port)
            (force-output out-port))
          (loop))))))

;; Forked single-threaded CoW worker request loop over raw AF_UNIX client FD.
(def (stage0-worker-serve-fd! cfd home-lib)
  (let loop ()
    (let ((line (zygote-fd-read-line cfd 60000)))
      (cond
       ((eof-object? line) (void))
       ((eqv? line -2) (loop)) ;; idle read timeout: re-wait until request or parent close
       ((not (string? line)) (void))
       ((string-empty? line) (loop))
       (else
        (let ((req (with-catch (lambda (_) #f)
                     (lambda () (call-with-input-string line read)))))
          (when (pair? req)
            (let* ((reply (stage0-worker-handle-request req home-lib))
                   (out-str (call-with-output-string
                              (lambda (p) (write reply p) (newline p)))))
              (when (zygote-fd-write-all cfd out-str)
                (loop))))))))))

(def (stage0-zygote-reap-all! children)
  (when (fx> (hash-length children) 0)
    (hash-for-each (lambda (pid _) (zygote-kill-pid! pid 15)) children)
    (let ((deadline (+ (time->seconds (current-time)) 0.25)))
      (let lp ()
        (when (fx> (hash-length children) 0)
          (let ((res (zygote-waitpid-any)))
            (cond
             (res
              (hash-remove! children (vector-ref res 0))
              (lp))
             ((< (time->seconds (current-time)) deadline)
              (thread-sleep! 0.005)
              (lp))
             (else
              (hash-for-each (lambda (pid _) (zygote-kill-pid! pid 9)) children)
              (let kill-lp ((tries 0))
                (when (and (fx> (hash-length children) 0) (fx< tries 200))
                  (let ((r2 (zygote-waitpid-any)))
                    (if r2
                      (begin
                        (hash-remove! children (vector-ref r2 0))
                        (kill-lp tries))
                      (begin
                        (thread-sleep! 0.002)
                        (kill-lp (fx1+ tries)))))))))))))))

(def (stage0-norm-dir-key p)
  (and (string? p)
       (with-catch (lambda (_) (path-expand p))
         (lambda () (path-expand "" (path-normalize (path-expand p)))))))

;; Pre-warmed single-threaded POSIX CoW Fork-Zygote Seed for Stage-0 workers.
;; Reads config from regular file `cfg-path` (zero Gambit kqueue/pipe ports!),
;; pre-warms external-only libraries with `srcdir`/`libdir` excluded from
;; `load-path`, listens on `AF_UNIX`, atomically signals `ready-path`, and
;; forks CoW workers via kernel-checked `zygote-fork-safe`.
(def (stage0-zygote-seed-main cfg-path)
  (let* ((cfg (call-with-input-file cfg-path read))
         (sock-path (list-ref cfg 0))
         (ready-path (list-ref cfg 1))
         (srcdir (list-ref cfg 2))
         (libdir (list-ref cfg 3))
         (w-load-path (list-ref cfg 4))
         (prewarm-ids (list-ref cfg 5))
         (home-lib (path-expand "" (path-normalize (path-expand "lib" (gerbil-home)))))
         (norm-src (stage0-norm-dir-key srcdir))
         (norm-lib (stage0-norm-dir-key libdir))
         ;; Strict `inv_ZeroActiveModuleShadowingInZygote`: exclude srcdir & libdir
         ;; while pre-warming immutable external dependencies.
         (ext-load-path
          (filter (lambda (p)
                    (let ((np (stage0-norm-dir-key p)))
                      (and np
                           (not (equal? np norm-src))
                           (not (equal? np norm-lib)))))
                  w-load-path)))
    ;; Fail-closed check BEFORE pre-warm.
    (unless (and (zygote-supported?) (zygote-single-threaded?))
      (zygote-child-exit! 2))
    (set-load-path! ext-load-path)
    (with-catch void (lambda () (optimizer-info-init!)))
    ;; Pre-warm strictly immutable builtin/runtime `.ssxi.ss` inside the CoW
    ;; Zygote seed so every forked worker inherits them with zero re-parsing.
    (with-catch void
      (lambda ()
        (for-each
          (lambda (id)
            (when (zygote-single-threaded?)
              (with-catch void (lambda () (gxc#optimizer-import-ssxi-by-id id)))))
          '(gerbil/builtin
            gerbil/builtin-inline-rules
            gerbil/runtime/gambit
            gerbil/runtime/util
            gerbil/runtime/table
            gerbil/runtime/control
            gerbil/runtime/system
            gerbil/runtime/c3
            gerbil/runtime/mop
            gerbil/runtime/mop-system-classes
            gerbil/runtime/error
            gerbil/runtime/interface
            gerbil/runtime/hash
            gerbil/runtime/thread
            gerbil/runtime/syntax
            gerbil/runtime/eval
            gerbil/runtime/repl
            gerbil/runtime/loader
            gerbil/runtime/init
            gerbil/runtime))))
    ;; Pre-warm both expander `.ssi`/`.ssib` AND optimizer `.ssxi.ss`/`.ssxi.ssb`
    ;; closures of immutable external dependencies strictly while `srcdir`/`libdir`
    ;; are excluded from `load-path` (`inv_Stage0ZygoteSsxiPrewarmExcludesActive`).
    (for-each
      (lambda (mod-sym)
        (when (zygote-single-threaded?)
          (with-catch void
            (lambda ()
              (let ((m (import-module mod-sym #f #f)))
                (when (and m (module-context? m) (zygote-single-threaded?))
                  (with-catch void (lambda () (gxc#optimizer-load-ssxi-deps m)))
                  (with-catch void (lambda () (gxc#optimizer-load-ssxi m)))))))))
      prewarm-ids)
    ;; Restore full worker load-path & srcdir before accepting worker connections.
    (current-directory srcdir)
    (set-load-path! w-load-path)
    ;; Fail-closed check AFTER pre-warm (`inv_NeverForkMultiThreaded`).
    (unless (zygote-single-threaded?)
      (zygote-child-exit! 2))
    (let ((lfd (zygote-unix-listen sock-path)))
      (when (fx< lfd 0)
        (zygote-child-exit! 3))
      (let ((tmp-ready (string-append ready-path ".tmp")))
        (with-catch void
          (lambda ()
            (call-with-output-file [path: tmp-ready create: 'maybe truncate: #t]
              (lambda (p) (display "READY\n" p)))
            (rename-file tmp-ready ready-path))))
      (let ((children (make-hash-table-eq)))
        (def (reap-exited!)
          (let lp ()
            (let ((res (zygote-waitpid-any)))
              (when res
                (hash-remove! children (vector-ref res 0))
                (lp)))))
        (let accept-loop ()
          (reap-exited!)
          (let ((mask (zygote-poll-two lfd 0 250)))
            (cond
             ;; Parent closed stdin pipe (POLLHUP/POLLERR/POLLIN on FD 0): clean shutdown.
             ((fx> (fxand mask 6) 0)
              (void))
             ((fx> (fxand mask 1) 0)
              (let ((cfd (zygote-unix-accept lfd)))
                (if (fx< cfd 0)
                  (accept-loop)
                  (let ((pid (zygote-fork-safe)))
                    (cond
                     ((fx= pid 0)
                      ;; Child: close listener, serve requests on cfd, exit via _exit.
                      (zygote-fd-close lfd)
                      (with-catch void (lambda () (stage0-worker-serve-fd! cfd home-lib)))
                      (zygote-fd-close cfd)
                      (zygote-child-exit! 0))
                     ((fx> pid 0)
                      ;; Seed parent: close client fd, track child PID, keep accepting.
                      (zygote-fd-close cfd)
                      (hash-put! children pid #t)
                      (accept-loop))
                     (else
                      ;; Kernel refused fork (e.g. multi-threaded = -2): fail-closed exit.
                      (zygote-fd-close cfd)
                      (void)))))))
             (else
              (accept-loop)))))
        (zygote-fd-close lfd)
        (with-catch void (lambda () (when (file-exists? sock-path) (delete-file sock-path))))
        (with-catch void (lambda () (when (file-exists? ready-path) (delete-file ready-path))))
        (stage0-zygote-reap-all! children)
        (zygote-child-exit! 0)))))
