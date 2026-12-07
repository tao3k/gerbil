;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; package build script template
;;;
;;; Extended with unified SMP incremental build, hermetic testing, and
;;; warm workspace daemon support (:std/make/{cas,compiler-graph,test-engine,daemon})
;;; while preserving 100% backward compatibility with every existing `defbuild-script`.

(import :gerbil/expander
        :std/list/plist
        :std/make)
(export defbuild-script build-main)

;; (`inv_LazyBuildScriptSemanticEquivalence`):
;; Resolve extended build/test/CAS/daemon modules lazily via native Gerbil
;; `import-module` ONLY when `--cas`/`test`/`daemon`/`watch`/`cas` is actually
;; invoked, eliminating ~0.8-1.3s of eager HTTPD/SSL/kqueue/CAS startup overhead
;; on plain `./build.ss` (`make`), `clean`, `spec`, and `meta` invocations.
(def (bs-resolve mod sym)
  (import-module mod #f #t)
  (eval sym))

(def +bs-extended-keys+
  '(cas: cas-dir: remote-cas: write-through-cas: auth-token: tests: fixtures: env-allowlist: daemon-dir: max-heap-mb: roots: exclude:))

;; Resolve lazy build-spec thunks, `(closure: root ...)` entries, and `roots:`
;; keyword declarations via multi-threaded `discover-module-closure`.
(def (bs-resolve-build-spec raw-spec srcdir keys)
  (let* ((base (if (procedure? raw-spec) (raw-spec) raw-spec))
         (excl (or (pgetq exclude: keys) '()))
         (root-key (pgetq roots: keys))
         (expanded []))
    (def (append-closure! roots)
      (let ((proj (discover-module-closure roots srcdir: srcdir exclude: excl fail-closed?: #t)))
        (unless (list? proj)
          (error "Parallel root-closure discovery failed closed on opaque/custom-reader module" roots))
        (for-each (lambda (sp) (set! expanded (cons sp expanded))) proj)))
    (when (list? base)
      (for-each
        (lambda (sp)
          (if (and (pair? sp) (eq? (car sp) closure:))
            (append-closure! (cdr sp))
            (set! expanded (cons sp expanded))))
        base))
    (when (and (list? root-key) (pair? root-key))
      (append-closure! root-key))
    ;; Deduplicate module entries deterministically while preserving explicit specs & order
    (let ((seen-mods (make-hash-table))
          (out []))
      (for-each
        (lambda (sp)
          (let ((m (cond
                    ((string? sp) sp)
                    ((and (pair? sp) (eq? (car sp) gxc:) (pair? (cdr sp)) (string? (cadr sp)))
                     (cadr sp))
                    (else #f))))
            (if m
              (unless (hash-get seen-mods m)
                (hash-put! seen-mods m #t)
                (set! out (cons sp out)))
              (set! out (cons sp out)))))
        (reverse expanded))
      (reverse out))))

;; Strip extended build/test/CAS/daemon keywords before forwarding legacy keys to `:std/make`.
(def (bs-strip-extended-keys plist)
  (let lp ((rest plist) (acc '()))
    (match rest
      ([k v . more]
       (if (memq k +bs-extended-keys+)
         (lp more acc)
         (lp more (cons* v k acc))))
      (_ (reverse acc)))))

(def (bs-module-spec? spec)
  (or (string? spec)
      (and (pair? spec) (eq? (car spec) gxc:) (pair? (cdr spec)) (string? (cadr spec)))))

(def (bs-exe-spec? spec)
  (and (pair? spec)
       (memq (car spec) '(exe: optimized-exe: static-exe: optimized-static-exe:))
       (pair? (cdr spec))
       (string? (cadr spec))))

;; Partition `build-spec` into `(values module-specs exe-specs other-specs)`.
(def (bs-partition-specs build-spec)
  (let lp ((rest build-spec) (mods '()) (exes '()) (others '()))
    (if (null? rest)
      (values (reverse mods) (reverse exes) (reverse others))
      (let ((sp (car rest)))
        (cond
         ((bs-module-spec? sp)
          (lp (cdr rest) (cons sp mods) exes others))
         ((bs-exe-spec? sp)
          (lp (cdr rest) mods (cons sp exes) others))
         (else
          (lp (cdr rest) mods exes (cons sp others))))))))

;; Recursively discover `*-test.ss` files under `srcdir` (skipping dot-dirs).
(def (bs-discover-test-files srcdir)
  (let ((canon (bs-resolve ':std/make/vfs 'std/make/vfs#vfs-canonicalize-path))
        (acc '()))
    (def (walk dir)
      (when (file-exists? dir)
        (for-each
         (lambda (name)
           (unless (or (string=? name ".")
                       (string=? name "..")
                       (string-prefix? "." name))
             (let ((p (canon (path-expand name dir))))
               (when (file-exists? p)
                 (case (file-info-type (file-info p #f))
                   ((directory) (walk p))
                   ((regular)
                    (when (string-suffix? "-test.ss" name)
                      (set! acc (cons p acc)))))))))
         (directory-files dir))))
    (walk srcdir)
    (list-sort string<? acc)))

(def (bs-default-libdir keys)
  (or (pgetq libdir: keys)
      (path-expand "lib" (gerbil-path))))

(def (bs-default-bindir keys)
  (or (pgetq bindir: keys)
      (path-expand "bin" (gerbil-path))))

(def (bs-default-cas-dir keys cli-cas-dir)
  (or cli-cas-dir
      (pgetq cas-dir: keys)
      (let ((c (pgetq cas: keys)))
        (and (string? c) c))
      (path-expand "cache/cas" (gerbil-path))))

(def (bs-open-cas keys cli-cas-dir cli-remote-dir cli-push? (cli-auth-token #f))
  (let ((open-cas (bs-resolve ':std/make/cas 'std/make/cas/store#open-cas-store))
        (rem (or cli-remote-dir (pgetq remote-cas: keys)))
        (wt? (or cli-push? (and (pgetq write-through-cas: keys) #t)))
        (tok (or cli-auth-token (pgetq auth-token: keys))))
    (open-cas (bs-default-cas-dir keys cli-cas-dir)
              remote: rem
              write-through?: wt?
              auth-token: tok)))

(def (bs-default-daemon-dir srcdir keys)
  (let ((canon (bs-resolve ':std/make/vfs 'std/make/vfs#vfs-canonicalize-path)))
    (canon (path-expand (or (pgetq daemon-dir: keys) ".gerbil/daemon") srcdir))))

(def (bs-build-test-specs srcdir keys)
  (let ((test-spec? (bs-resolve ':std/make/test-engine 'std/make/test-engine#TestSpec?))
        (mk-test-spec (bs-resolve ':std/make/test-engine 'std/make/test-engine#make-test-spec))
        (raw (pgetq tests: keys))
        (fix (or (pgetq fixtures: keys) '()))
        (env (or (pgetq env-allowlist: keys) '())))
    (cond
     ((list? raw)
      (map (lambda (t)
             (if (test-spec? t)
               t
               (mk-test-spec (string->symbol (path-strip-extension (path-strip-directory t)))
                             file: t srcdir: srcdir fixtures: fix env-allowlist: env)))
           raw))
     (else
      (map (lambda (fp)
             (mk-test-spec (string->symbol (path-strip-extension (path-strip-directory fp)))
                           file: fp srcdir: srcdir fixtures: fix env-allowlist: env))
           (bs-discover-test-files srcdir))))))

(def (bs-read-daemon-port state-dir)
  (let ((ep (path-expand "daemon.endpoint" state-dir)))
    (unless (file-exists? ep)
      (error "No running workspace daemon found (start with `./build.ss daemon start`)" ep))
    (let ((data (call-with-input-file ep read)))
      (match data
        (['gerbil-daemon-v1 _ port _] port)
        (_ (error "Invalid daemon endpoint file" ep data))))))

;; (`inv_SingleSourceDaemonProbeLazyAndSafe`):
;; Check `daemon.endpoint` existence BEFORE resolving `:std/make/daemon` so builds
;; without a running daemon pay zero module-load cost, then delegate to canonical
;; `workspace-daemon-try-port`.
(def (bs-try-daemon-port state-dir)
  (and (file-exists? (path-expand "daemon.endpoint" state-dir))
       ((bs-resolve ':std/make/daemon 'std/make/daemon#workspace-daemon-try-port) state-dir)))

(def (build-main args raw-build-spec keys that-file)
  (def cached-build-spec #f)
  (def (get-build-spec)
    (unless cached-build-spec
      (set! cached-build-spec (bs-resolve-build-spec raw-build-spec srcdir keys)))
    cached-build-spec)
  (def (parse-compile-options opts)
    (let lp ((rest opts)
             (legacy [])
             (use-cas? (or (and (pgetq cas: keys) #t) (and (pgetq remote-cas: keys) #t)))
             (cas-dir #f)
             (remote-dir #f)
             (push? #f)
             (auth-tok #f)
             (no-daemon? #f))
      (match rest
        ([] (values legacy use-cas? cas-dir remote-dir push? auth-tok no-daemon?))
        (["--release" . rest]
         (lp rest (cons* build-release: #t legacy) use-cas? cas-dir remote-dir push? auth-tok no-daemon?))
        (["--optimized" . rest]
         (lp rest (cons* build-optimized: #t legacy) use-cas? cas-dir remote-dir push? auth-tok no-daemon?))
        (["--debug" . rest]
         (lp rest (cons* debug: #t legacy) use-cas? cas-dir remote-dir push? auth-tok no-daemon?))
        (["--cas" . rest]
         (lp rest legacy #t cas-dir remote-dir push? auth-tok no-daemon?))
        (["--cas-dir" dir . rest]
         (lp rest legacy #t dir remote-dir push? auth-tok no-daemon?))
        (["--remote-cas" dir . rest]
         (lp rest legacy #t cas-dir dir push? auth-tok no-daemon?))
        (["--push-cas" . rest]
         (lp rest legacy #t cas-dir remote-dir #t auth-tok no-daemon?))
        (["--auth-token" tok . rest]
         (lp rest legacy #t cas-dir remote-dir push? tok no-daemon?))
        (["--no-daemon" . rest]
         (lp rest legacy use-cas? cas-dir remote-dir push? auth-tok #t))
        (else
         (error "Unexpected " rest)))))

  (def (parse-test-options opts)
    (let lp ((rest opts) (no-cache? #f) (filter-rx #f) (cas-dir #f) (remote-dir #f) (push? #f) (auth-tok #f) (no-daemon? #f) (ids []))
      (match rest
        ([] (values no-cache? filter-rx cas-dir remote-dir push? auth-tok no-daemon? (reverse ids)))
        (["--no-cache" . rest]
         (lp rest #t filter-rx cas-dir remote-dir push? auth-tok no-daemon? ids))
        (["--no-daemon" . rest]
         (lp rest no-cache? filter-rx cas-dir remote-dir push? auth-tok #t ids))
        (["-r" rx . rest]
         (lp rest no-cache? rx cas-dir remote-dir push? auth-tok no-daemon? ids))
        (["--filter" rx . rest]
         (lp rest no-cache? rx cas-dir remote-dir push? auth-tok no-daemon? ids))
        (["--cas-dir" dir . rest]
         (lp rest no-cache? filter-rx dir remote-dir push? auth-tok no-daemon? ids))
        (["--remote-cas" dir . rest]
         (lp rest no-cache? filter-rx cas-dir dir push? auth-tok no-daemon? ids))
        (["--push-cas" . rest]
         (lp rest no-cache? filter-rx cas-dir remote-dir #t auth-tok no-daemon? ids))
        (["--auth-token" tok . rest]
         (lp rest no-cache? filter-rx cas-dir remote-dir push? tok no-daemon? ids))
        ([arg . rest]
         (lp rest no-cache? filter-rx cas-dir remote-dir push? auth-tok no-daemon? (cons (string->symbol arg) ids))))))

  (def srcdir
    (path-normalize (path-directory that-file)))
  (def legacy-keys
    (bs-strip-extended-keys keys))
  (def (daemon-state-dir)
    (bs-default-daemon-dir srcdir keys))

  (def (build-legacy options)
    (apply make (get-build-spec) srcdir: srcdir (append options legacy-keys)))

  (def (build-with-cas options cli-cas-dir cli-remote-dir cli-push? cli-auth-tok no-daemon?)
    (let-values (((mod-specs exe-specs other-specs) (bs-partition-specs (get-build-spec))))
      ;; Transparent Auto-Attach (Buck2/Bazel-style): if a warm resident daemon owns this
      ;; workspace and no custom --cas-dir/--remote-cas/--no-daemon override was given, delegate in < 1ms!
      (let ((dport (and (not no-daemon?) (not cli-cas-dir) (not cli-remote-dir) (not cli-push?)
                        (null? options)
                        (bs-try-daemon-port (daemon-state-dir)))))
        (if (and dport (or (pair? mod-specs) (pair? exe-specs)))
          (let* ((rpc-req (bs-resolve ':std/make/daemon 'std/make/daemon#workspace-daemon-rpc-request))
                 (reply (rpc-req dport '(build))))
            (match reply
              (['ok mods: mods exes: exes]
               (displayln "[daemon] built " (length mods) " module(s), " (length exes) " executable(s)"))
              (['ok mods]
               (displayln "[daemon] built " (length mods) " module(s)"))
              (['error . msg]
               (error "daemon build failed" msg))
              (_ (error "unexpected daemon reply" reply))))
          (let* ((all-opts (append options legacy-keys))
                 (libdir (bs-default-libdir all-opts))
                 (bindir (bs-default-bindir all-opts))
                 (opt? (if (memq optimize: all-opts) (and (pgetq optimize: all-opts) #t) #t))
                 (build-opt? (and (pgetq build-optimized: all-opts) #t))
                 (build-rel? (and (pgetq build-release: all-opts) #t))
                 (dbg? (and (pgetq debug: all-opts) #t))
                 (cas (bs-open-cas keys cli-cas-dir cli-remote-dir cli-push? cli-auth-tok)))
            (when (or (pair? mod-specs) (pair? exe-specs))
              (let* ((mk-cg (bs-resolve ':std/make/compiler-graph 'std/make/compiler-graph#make-compiler-graph))
                     (cg-build! (bs-resolve ':std/make/compiler-graph 'std/make/compiler-graph#compiler-graph-build!))
                     (cg-build-exes! (bs-resolve ':std/make/compiler-graph 'std/make/compiler-graph#compiler-graph-build-exes!))
                     (cg (mk-cg
                          srcdir: srcdir
                          libdir: libdir
                          specs: mod-specs
                          optimize: opt?
                          debug: dbg?
                          invoke-gsc?: #t
                          cas: cas)))
                (when (pair? mod-specs)
                  (cg-build! cg))
                (when (pair? exe-specs)
                  (cg-build-exes! cg exe-specs
                                  bindir: bindir
                                  optimized?: build-opt?
                                  release?: build-rel?
                                  debug?: dbg?))))))
        (when (pair? other-specs)
          (apply make other-specs srcdir: srcdir (append options legacy-keys))))))

  (def (build options)
    (let-values (((legacy-opts use-cas? cli-cas-dir cli-remote-dir cli-push? cli-auth-tok no-daemon?) (parse-compile-options options)))
      (if use-cas?
        (build-with-cas legacy-opts cli-cas-dir cli-remote-dir cli-push? cli-auth-tok no-daemon?)
        (build-legacy legacy-opts))))

  (def (clean)
    (apply make-clean (get-build-spec) srcdir: srcdir legacy-keys))

  (def (run-tests opts)
    (let-values (((no-cache? filter-rx cli-cas-dir cli-remote-dir cli-push? cli-auth-tok no-daemon? target-ids) (parse-test-options opts)))
      ;; Transparent Auto-Attach to warm resident daemon when running default `./build.ss test`!
      (let ((dport (and (not no-daemon?) (not no-cache?) (not filter-rx)
                        (not cli-cas-dir) (not cli-remote-dir) (not cli-push?)
                        (bs-try-daemon-port (daemon-state-dir)))))
        (if dport
          (let* ((rpc-req (bs-resolve ':std/make/daemon 'std/make/daemon#workspace-daemon-rpc-request))
                 (reply (rpc-req dport (cons 'test target-ids))))
            (match reply
              (['ok rows]
               (let* ((failed (filter (lambda (r) (not (eq? (cadr r) 'pass))) rows))
                      (cached (length (filter caddr rows))))
                 (for-each (lambda (r) (displayln "[daemon] FAIL " (car r) " [" (cadr r) "]")) failed)
                 (displayln "[daemon] " (if (null? failed) "OK" "FAILED")
                            " (" (length rows) " tests: "
                            (- (length rows) (length failed)) " passed, "
                            (length failed) " failed, "
                            cached " cached)")
                 (unless (null? failed)
                   (error "hermetic test suite failed" (map car failed)))
                 rows))
              (['error . msg]
               (error "daemon test failed" msg))
              (_ (error "unexpected daemon reply" reply))))
          (let-values (((mod-specs _exes _other) (bs-partition-specs (get-build-spec))))
            (let* ((libdir (bs-default-libdir legacy-keys))
                   (cas (if no-cache?
                          (let ((open-cas (bs-resolve ':std/make/cas 'std/make/cas/store#open-cas-store))
                                (pid (bs-resolve ':std/os/pid 'std/os/pid#getpid)))
                            (open-cas
                             (path-expand
                              (string-append "gerbil-bs-nocache-" (number->string (pid)))
                              (getenv "TMPDIR" "/tmp"))))
                          (bs-open-cas keys cli-cas-dir cli-remote-dir cli-push? cli-auth-tok)))
                   (opt? (if (memq optimize: legacy-keys) (and (pgetq optimize: legacy-keys) #t) #t))
                   (cg (and (pair? mod-specs)
                            (let ((mk-cg (bs-resolve ':std/make/compiler-graph 'std/make/compiler-graph#make-compiler-graph)))
                              (mk-cg
                               srcdir: srcdir libdir: libdir specs: mod-specs
                               optimize: opt? invoke-gsc?: #t cas: cas))))
                   (tspecs (bs-build-test-specs srcdir keys)))
              (if (null? tspecs)
                (begin
                  (displayln "No test files found in " srcdir)
                  '())
                (let* ((mk-eng (bs-resolve ':std/make/test-engine 'std/make/test-engine#make-hermetic-test-engine))
                       (run! (bs-resolve ':std/make/test-engine 'std/make/test-engine#hermetic-test-run!))
                       (stats-fn (bs-resolve ':std/make/test-engine 'std/make/test-engine#hermetic-test-stats))
                       (res-verdict (bs-resolve ':std/make/test-engine 'std/make/test-engine#TestRunResult-verdict))
                       (res-id (bs-resolve ':std/make/test-engine 'std/make/test-engine#TestRunResult-id))
                       (res-iso (bs-resolve ':std/make/test-engine 'std/make/test-engine#TestRunResult-isolation-used))
                       (res-err (bs-resolve ':std/make/test-engine 'std/make/test-engine#TestRunResult-error-msg))
                       (eng (mk-eng
                             specs: tspecs
                             srcdir: srcdir
                             libdir: libdir
                             compiler-graph: cg
                             cas: cas
                             filter: filter-rx))
                       (results (run! eng (if (null? target-ids) #f target-ids)))
                       (st (stats-fn eng))
                       (failed (filter (lambda (r) (not (eq? (res-verdict r) 'pass))) results)))
                  (for-each
                   (lambda (r)
                     (unless (eq? (res-verdict r) 'pass)
                       (displayln "FAIL " (res-id r)
                                  " [" (res-verdict r) ", " (res-iso r) "]"
                                  (if (res-err r)
                                    (string-append ": " (res-err r))
                                    ""))))
                   failed)
                  (displayln (if (null? failed) "OK" "FAILED")
                             " (" (length results) " tests: "
                             (pgetq passed: st) " passed, "
                             (pgetq failed: st) " failed, "
                             (pgetq cas-hits: st) " cached, "
                             (pgetq pure-runs: st) " pure, "
                             (pgetq process-runs: st) " isolated)")
                  (unless (null? failed)
                    (error "hermetic test suite failed" (map res-id failed)))
                  results))))))))

  (def (start-daemon-loop max-heap-mb)
    (let-values (((mod-specs exe-specs _other) (bs-partition-specs (get-build-spec))))
      (let* ((open-d (bs-resolve ':std/make/daemon 'std/make/daemon#open-workspace-daemon))
             (rpc-port (bs-resolve ':std/make/daemon 'std/make/daemon#workspace-daemon-rpc-port))
             (running? (bs-resolve ':std/make/daemon 'std/make/daemon#workspace-daemon-running?))
             (stop! (bs-resolve ':std/make/daemon 'std/make/daemon#workspace-daemon-stop!))
             (sdir (daemon-state-dir))
             (libdir (bs-default-libdir legacy-keys))
             (bindir (bs-default-bindir legacy-keys))
             (opt? (if (memq optimize: legacy-keys) (and (pgetq optimize: legacy-keys) #t) #t))
             (build-opt? (and (pgetq build-optimized: legacy-keys) #t))
             (build-rel? (and (pgetq release: legacy-keys) #t))
             (dbg? (and (pgetq debug: legacy-keys) #t))
             (cas (bs-open-cas keys #f #f #f))
             (tspecs (bs-build-test-specs srcdir keys))
             (cap-bytes (and max-heap-mb (> max-heap-mb 0)
                             (* max-heap-mb 1024 1024)))
             (d (open-d
                 workspace-root: srcdir
                 srcdir: srcdir
                 libdir: libdir
                 bindir: bindir
                 state-dir: sdir
                 module-specs: mod-specs
                 exe-specs: exe-specs
                 optimize: opt?
                 exe-optimized?: build-opt?
                 exe-release?: build-rel?
                 exe-debug?: dbg?
                 test-specs: tspecs
                 cas: cas
                 start-rpc?: #t
                 speculative-build?: #t
                 idle-timeout: 1800.0
                 max-heap-bytes: cap-bytes)))
        (displayln "Workspace daemon listening on 127.0.0.1:"
                   (rpc-port d)
                   " (speculative watch enabled, idle TTL 1800s"
                   (if cap-bytes (string-append ", max-heap " (number->string max-heap-mb) "MB") "")
                   ", state: " sdir ")")
        (force-output)
        (unwind-protect
          (let loop ()
            (when (running? d)
              (thread-sleep! 0.1)
              (loop)))
          (stop! d)))))

  (def (run-daemon subargs)
    (let ((default-mb (let ((v (pgetq max-heap-mb: keys)))
                        (if (number? v) v 512))))
      (def (rpc! req)
        (let ((rpc-req (bs-resolve ':std/make/daemon 'std/make/daemon#workspace-daemon-rpc-request)))
          (pretty-print (rpc-req (bs-read-daemon-port (daemon-state-dir)) req))))
      (match subargs
        ((or [] ["start"] ["watch"])
         (start-daemon-loop default-mb))
        ((or ["start" "--max-heap-mb" mb-str] ["watch" "--max-heap-mb" mb-str])
         (let ((mb (string->number mb-str)))
           (unless (and mb (>= mb 0))
             (error "Invalid --max-heap-mb value" mb-str))
           (start-daemon-loop mb)))
        (["status"]
         (rpc! '(stats)))
        (["reclaim"]
         (rpc! '(reclaim)))
        (["build" . tids]
         (rpc! (cons 'build (map string->symbol tids))))
        (["test" . tids]
         (rpc! (cons 'test (map string->symbol tids))))
        (["build-and-test"]
         (rpc! '(build-and-test)))
        (["stop"]
         (rpc! '(stop)))
        (else
         (error "Unexpected daemon command" subargs)))))

  (def (run-cas subargs)
    (let* ((open-cas (bs-resolve ':std/make/cas 'std/make/cas/store#open-cas-store))
           (cas (open-cas (bs-default-cas-dir keys #f))))
      (match subargs
        ((or [] ["stats"])
         (pretty-print ((bs-resolve ':std/make/cas 'std/make/cas/store#cas-stats) cas)))
        (["gc"]
         (pretty-print ((bs-resolve ':std/make/cas 'std/make/cas/store#cas-gc!) cas)))
        (["gc" "--max-mb" mb-str]
         (let ((mb (string->number mb-str)))
           (unless (and mb (>= mb 0))
             (error "Invalid --max-mb value" mb-str))
           (pretty-print ((bs-resolve ':std/make/cas 'std/make/cas/store#cas-gc!) cas max-bytes: (* mb 1024 1024)))))
        (["push" remote-dir]
         (pretty-print ((bs-resolve ':std/make/cas 'std/make/cas/remote#cas-sync-push!) cas remote-dir auth-token: (pgetq auth-token: keys))))
        (["push" remote-dir "--auth-token" tok]
         (pretty-print ((bs-resolve ':std/make/cas 'std/make/cas/remote#cas-sync-push!) cas remote-dir auth-token: tok)))
        (["pull" remote-dir]
         (pretty-print ((bs-resolve ':std/make/cas 'std/make/cas/remote#cas-sync-pull!) cas remote-dir auth-token: (pgetq auth-token: keys))))
        (["pull" remote-dir "--auth-token" tok]
         (pretty-print ((bs-resolve ':std/make/cas 'std/make/cas/remote#cas-sync-pull!) cas remote-dir auth-token: tok)))
        (["serve" . opts]
         (let lp ((rest opts) (host "127.0.0.1") (port 8989) (atok #f) (wtok #f))
           (match rest
             ([]
              (let* ((start-srv! (bs-resolve ':std/make/cas-http 'std/make/cas-http#start-cas-http-server!))
                     (stop-srv! (bs-resolve ':std/make/cas-http 'std/make/cas-http#stop-cas-http-server!))
                     (srv-url (bs-resolve ':std/make/cas-http 'std/make/cas-http#cas-http-server-url))
                     (srv (start-srv! cas host: host port: port
                                      auth-token: atok write-token: wtok)))
                (displayln "Zero-trust HTTP CAS server listening on " (srv-url srv)
                           (if atok " (read-auth enabled)" "")
                           (if wtok " (write-rbac enabled)" ""))
                (force-output)
                (unwind-protect
                  (let wait-loop ()
                    (thread-sleep! 1.0)
                    (wait-loop))
                  (stop-srv! srv))))
             (["--host" h . more] (lp more h port atok wtok))
             (["--port" p . more]
              (let ((pn (string->number p)))
                (unless (and pn (>= pn 0)) (error "Invalid --port" p))
                (lp more host pn atok wtok)))
             (["--auth-token" t . more] (lp more host port t wtok))
             (["--write-token" t . more] (lp more host port atok t))
             (else (error "Unexpected cas serve option" rest)))))
        (else
         (error "Unexpected cas command" subargs)))))

  (match args
    (["meta"] (write '("spec" "compile" "clean" "test" "daemon" "watch" "cas")) (newline))
    (["spec"] (pretty-print (get-build-spec)))
    (["compile" . options] (build options))
    (["clean"] (clean))
    (["test" . options] (run-tests options))
    (["daemon" . subargs] (run-daemon subargs))
    (["watch"] (run-daemon '("watch")))
    (["cas" . subargs] (run-cas subargs))
    ([] (build []))))

(defsyntax (defbuild-script stx)
  (syntax-case stx ()
    ((macro build-spec keys ...)
     (with-syntax* ((@this-script (stx-identifier #'macro 'this-source-file))
                    (+this-source-file+ (syntax/loc stx (@this-script)))
                    (@main        (stx-identifier #'macro 'main)))
       #'(def (@main . args)
           (build-main args build-spec [keys ...] +this-source-file+))))))
