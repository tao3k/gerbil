;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; package build script template
;;;
;;; Extended with unified SMP incremental build, hermetic testing, and
;;; warm workspace daemon support (B1-B7: :std/make/{cas,compiler-graph,test-engine,daemon})
;;; while preserving 100% backward compatibility with every existing `defbuild-script`.

(import :std/list/plist
        :std/make
        :std/make/cas
        :std/make/cas-http
        :std/make/compiler-graph
        :std/make/test-engine
        :std/make/daemon
        :std/make/vfs
        :std/os/pid
        :std/string/path)
(export defbuild-script build-main)

(def +bs-extended-keys+
  '(cas: cas-dir: remote-cas: write-through-cas: auth-token: tests: fixtures: env-allowlist: daemon-dir: max-heap-mb:))

;; Strip B1-B7 extension keywords before forwarding legacy keys to `:std/make`.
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
  (let ((acc '()))
    (def (walk dir)
      (when (file-exists? dir)
        (for-each
         (lambda (name)
           (unless (or (string=? name ".")
                       (string=? name "..")
                       (string-prefix? "." name))
             (let ((p (vfs-canonicalize-path (path-expand name dir))))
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
  (let ((rem (or cli-remote-dir (pgetq remote-cas: keys)))
        (wt? (or cli-push? (and (pgetq write-through-cas: keys) #t)))
        (tok (or cli-auth-token (pgetq auth-token: keys))))
    (open-cas-store (bs-default-cas-dir keys cli-cas-dir)
                    remote: rem
                    write-through?: wt?
                    auth-token: tok)))

(def (bs-default-daemon-dir srcdir keys)
  (vfs-canonicalize-path
   (path-expand (or (pgetq daemon-dir: keys) ".gerbil/daemon") srcdir)))

(def (bs-build-test-specs srcdir keys)
  (let ((raw (pgetq tests: keys))
        (fix (or (pgetq fixtures: keys) '()))
        (env (or (pgetq env-allowlist: keys) '())))
    (cond
     ((list? raw)
      (map (lambda (t)
             (if (TestSpec? t)
               t
               (make-test-spec (string->symbol (path-strip-extension (path-strip-directory t)))
                               file: t srcdir: srcdir fixtures: fix env-allowlist: env)))
           raw))
     (else
      (map (lambda (fp)
             (make-test-spec (string->symbol (path-strip-extension (path-strip-directory fp)))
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

;; Probe for a live warm resident daemon on `state-dir` via loopback ping.
;; Returns integer port if responsive, or `#f` if absent/stale (zero crash on stale endpoint!).
(def (bs-try-daemon-port state-dir)
  (let ((ep (path-expand "daemon.endpoint" state-dir)))
    (and (file-exists? ep)
         (with-catch
          (lambda (_) #f)
          (lambda ()
            (let ((data (call-with-input-file ep read)))
              (match data
                (['gerbil-daemon-v1 _ port _]
                 (let ((pong (workspace-daemon-rpc-request port '(ping))))
                   (and (pair? pong) (eq? (car pong) 'pong) port)))
                (_ #f))))))))

(def (build-main args build-spec keys that-file)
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
  (def state-dir
    (bs-default-daemon-dir srcdir keys))

  (def (build-legacy options)
    (apply make build-spec srcdir: srcdir (append options legacy-keys)))

  (def (build-with-cas options cli-cas-dir cli-remote-dir cli-push? cli-auth-tok no-daemon?)
    (let-values (((mod-specs exe-specs other-specs) (bs-partition-specs build-spec)))
      ;; Transparent Auto-Attach (Buck2/Bazel-style): if a warm resident daemon owns this
      ;; workspace and no custom --cas-dir/--remote-cas/--no-daemon override was given, delegate in < 1ms!
      (let ((dport (and (not no-daemon?) (not cli-cas-dir) (not cli-remote-dir) (not cli-push?)
                        (null? options) (null? exe-specs)
                        (bs-try-daemon-port state-dir))))
        (if (and dport (pair? mod-specs))
          (let ((reply (workspace-daemon-rpc-request dport '(build))))
            (match reply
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
              (let ((cg (make-compiler-graph
                         srcdir: srcdir
                         libdir: libdir
                         specs: mod-specs
                         optimize: opt?
                         debug: dbg?
                         invoke-gsc?: #t
                         cas: cas)))
                (when (pair? mod-specs)
                  (compiler-graph-build! cg))
                (when (pair? exe-specs)
                  (compiler-graph-build-exes! cg exe-specs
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
    (apply make-clean build-spec srcdir: srcdir legacy-keys))

  (def (run-tests opts)
    (let-values (((no-cache? filter-rx cli-cas-dir cli-remote-dir cli-push? cli-auth-tok no-daemon? target-ids) (parse-test-options opts)))
      ;; Transparent Auto-Attach to warm resident daemon when running default `./build.ss test`!
      (let ((dport (and (not no-daemon?) (not no-cache?) (not filter-rx)
                        (not cli-cas-dir) (not cli-remote-dir) (not cli-push?)
                        (bs-try-daemon-port state-dir))))
        (if dport
          (let ((reply (workspace-daemon-rpc-request dport (cons 'test target-ids))))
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
          (let-values (((mod-specs _exes _other) (bs-partition-specs build-spec)))
            (let* ((libdir (bs-default-libdir legacy-keys))
                   (cas (if no-cache?
                          (open-cas-store
                           (path-expand
                            (string-append "gerbil-bs-nocache-" (number->string (getpid)))
                            (getenv "TMPDIR" "/tmp")))
                          (bs-open-cas keys cli-cas-dir cli-remote-dir cli-push? cli-auth-tok)))
                   (opt? (if (memq optimize: legacy-keys) (and (pgetq optimize: legacy-keys) #t) #t))
                   (cg (and (pair? mod-specs)
                            (make-compiler-graph
                             srcdir: srcdir libdir: libdir specs: mod-specs
                             optimize: opt? invoke-gsc?: #t cas: cas)))
                   (tspecs (bs-build-test-specs srcdir keys)))
              (if (null? tspecs)
                (begin
                  (displayln "No test files found in " srcdir)
                  '())
                (let* ((eng (make-hermetic-test-engine
                             specs: tspecs
                             srcdir: srcdir
                             libdir: libdir
                             compiler-graph: cg
                             cas: cas
                             filter: filter-rx))
                       (results (hermetic-test-run! eng (if (null? target-ids) #f target-ids)))
                       (st (hermetic-test-stats eng))
                       (failed (filter (lambda (r) (not (eq? (TestRunResult-verdict r) 'pass))) results)))
                  (for-each
                   (lambda (r)
                     (unless (eq? (TestRunResult-verdict r) 'pass)
                       (displayln "FAIL " (TestRunResult-id r)
                                  " [" (TestRunResult-verdict r) ", " (TestRunResult-isolation-used r) "]"
                                  (if (TestRunResult-error-msg r)
                                    (string-append ": " (TestRunResult-error-msg r))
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
                    (error "hermetic test suite failed" (map TestRunResult-id failed)))
                  results))))))))

  (def (start-daemon-loop max-heap-mb)
    (let-values (((mod-specs _exes _other) (bs-partition-specs build-spec)))
      (let* ((libdir (bs-default-libdir legacy-keys))
             (cas (bs-open-cas keys #f #f #f))
             (tspecs (bs-build-test-specs srcdir keys))
             (cap-bytes (and max-heap-mb (> max-heap-mb 0)
                             (* max-heap-mb 1024 1024)))
             (d (open-workspace-daemon
                 workspace-root: srcdir
                 srcdir: srcdir
                 libdir: libdir
                 state-dir: state-dir
                 module-specs: mod-specs
                 test-specs: tspecs
                 cas: cas
                 start-rpc?: #t
                 speculative-build?: #t
                 idle-timeout: 1800.0
                 max-heap-bytes: cap-bytes)))
        (displayln "Workspace daemon listening on 127.0.0.1:"
                   (workspace-daemon-rpc-port d)
                   " (speculative watch enabled, idle TTL 1800s"
                   (if cap-bytes (string-append ", max-heap " (number->string max-heap-mb) "MB") "")
                   ", state: " state-dir ")")
        (force-output)
        (unwind-protect
          (let loop ()
            (when (workspace-daemon-running? d)
              (thread-sleep! 0.1)
              (loop)))
          (workspace-daemon-stop! d)))))

  (def (run-daemon subargs)
    (let ((default-mb (let ((v (pgetq max-heap-mb: keys)))
                        (if (number? v) v 512))))
      (match subargs
        ((or [] ["start"] ["watch"])
         (start-daemon-loop default-mb))
        ((or ["start" "--max-heap-mb" mb-str] ["watch" "--max-heap-mb" mb-str])
         (let ((mb (string->number mb-str)))
           (unless (and mb (>= mb 0))
             (error "Invalid --max-heap-mb value" mb-str))
           (start-daemon-loop mb)))
        (["status"]
         (pretty-print (workspace-daemon-rpc-request (bs-read-daemon-port state-dir) '(stats))))
        (["reclaim"]
         (pretty-print (workspace-daemon-rpc-request (bs-read-daemon-port state-dir) '(reclaim))))
        (["build" . tids]
         (pretty-print (workspace-daemon-rpc-request
                        (bs-read-daemon-port state-dir)
                        (cons 'build (map string->symbol tids)))))
        (["test" . tids]
         (pretty-print (workspace-daemon-rpc-request
                        (bs-read-daemon-port state-dir)
                        (cons 'test (map string->symbol tids)))))
        (["build-and-test"]
         (pretty-print (workspace-daemon-rpc-request (bs-read-daemon-port state-dir) '(build-and-test))))
        (["stop"]
         (pretty-print (workspace-daemon-rpc-request (bs-read-daemon-port state-dir) '(stop))))
        (else
         (error "Unexpected daemon command" subargs)))))

  (def (run-cas subargs)
    (let ((cas (open-cas-store (bs-default-cas-dir keys #f))))
      (match subargs
        ((or [] ["stats"])
         (pretty-print (cas-stats cas)))
        (["gc"]
         (pretty-print (cas-gc! cas)))
        (["gc" "--max-mb" mb-str]
         (let ((mb (string->number mb-str)))
           (unless (and mb (>= mb 0))
             (error "Invalid --max-mb value" mb-str))
           (pretty-print (cas-gc! cas max-bytes: (* mb 1024 1024)))))
        (["push" remote-dir]
         (pretty-print (cas-sync-push! cas remote-dir auth-token: (pgetq auth-token: keys))))
        (["push" remote-dir "--auth-token" tok]
         (pretty-print (cas-sync-push! cas remote-dir auth-token: tok)))
        (["pull" remote-dir]
         (pretty-print (cas-sync-pull! cas remote-dir auth-token: (pgetq auth-token: keys))))
        (["pull" remote-dir "--auth-token" tok]
         (pretty-print (cas-sync-pull! cas remote-dir auth-token: tok)))
        (["serve" . opts]
         (let lp ((rest opts) (host "127.0.0.1") (port 8989) (atok #f) (wtok #f))
           (match rest
             ([]
              (let ((srv (start-cas-http-server! cas host: host port: port
                                                 auth-token: atok write-token: wtok)))
                (displayln "Zero-trust HTTP CAS server listening on " (cas-http-server-url srv)
                           (if atok " (read-auth enabled)" "")
                           (if wtok " (write-rbac enabled)" ""))
                (force-output)
                (unwind-protect
                  (let wait-loop ()
                    (thread-sleep! 1.0)
                    (wait-loop))
                  (stop-cas-http-server! srv))))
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
    (["spec"] (pretty-print build-spec))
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
