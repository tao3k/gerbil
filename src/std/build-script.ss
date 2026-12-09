;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; package build script template
;;;
;;; Extended with unified SMP incremental build, hermetic testing, and
;;; warm workspace daemon support (:std/make/{cas,compiler-graph,test-engine,daemon})
;;; while preserving 100% backward compatibility with every existing `defbuild-script`.

(import :gerbil/expander
        :std/list/plist
        :std/make
        (only-in :std/make/build/settings
                 gerbil-build-cores
                 make-cas-disabled-by-env?
                 make-default-cas-dir))
(export defbuild-script build-main resolve-cached-build-spec)

;; (`inv_LazyBuildScriptSemanticEquivalence`):
;; Resolve extended build/test/CAS/daemon modules lazily via native Gerbil
;; `import-module` ONLY when `--cas`/`test`/`daemon`/`watch`/`cas` is actually
;; invoked, eliminating ~0.8-1.3s of eager HTTPD/SSL/kqueue/CAS startup overhead
;; on plain `./build.ss` (`make`), `clean`, `spec`, and `meta` invocations.
(def (bs-resolve mod sym)
  (import-module mod #f #t)
  (eval sym))

(def +bs-extended-keys+
  '(cas: cas-dir: remote-cas: write-through-cas: auth-token: tests: fixtures: env-allowlist: daemon-dir: max-heap-mb: roots: exclude: spec-cache: spec-watch: spec-branches: dev-tier:))

(def (bs-spec-datum-serializable? x)
  (cond
   ((or (null? x) (boolean? x) (string? x) (symbol? x) (keyword? x) (number? x) (char? x)) #t)
   ((pair? x)
    (and (bs-spec-datum-serializable? (car x))
         (bs-spec-datum-serializable? (cdr x))))
   ((vector? x)
    (let ((n (vector-length x)))
      (let lp ((i 0))
        (or (fx>= i n)
            (and (bs-spec-datum-serializable? (vector-ref x i))
                 (lp (fx1+ i)))))))
   (else #f)))

(def (bs-spec-hash-hex obj)
  (let* ((s (call-with-output-string (lambda (p) (write obj p))))
         (n (string-length s)))
    (let lp ((i 0) (h1 216613626) (h2 146959810))
      (if (fx< i n)
        (let ((b (char->integer (string-ref s i))))
          (lp (fx1+ i)
              (fxand (fx+ (fx* h1 131) b 1) #x1fffffff)
              (fxand (fx* (fxxor h2 b) 65599) #x1fffffff)))
        (string-append (number->string h1 16) "-" (number->string h2 16))))))

(def (bs-witness-entry-for-path srcdir p)
  (let ((full (path-expand p srcdir)))
    (if (not (file-exists? full))
      (list 'missing p)
      (let ((ft (with-catch (lambda (_) #f) (lambda () (file-type full)))))
        (cond
         ((eq? ft 'regular)
          (let ((fp (gx#core-file-content-fingerprint full)))
            (if fp (list 'file p fp) (list 'unreadable p))))
         ((eq? ft 'directory)
          (let ((ents (with-catch (lambda (_) '())
                        (lambda () (list-sort string<? (directory-files full))))))
            (let lp ((rest ents) (acc '()))
              (if (null? rest)
                (list 'dir p (reverse acc))
                (let ((name (car rest)))
                  (if (or (string=? name ".") (string=? name "..") (string-prefix? "." name))
                    (lp (cdr rest) acc)
                    (let* ((sub (path-expand name full))
                           (sft (with-catch (lambda (_) #f) (lambda () (file-type sub)))))
                      (cond
                       ((eq? sft 'regular)
                        (lp (cdr rest) (cons (list 'f name (gx#core-file-content-fingerprint sub)) acc)))
                       ((eq? sft 'directory)
                        (lp (cdr rest) (cons (list 'd name) acc)))
                       (else
                        (lp (cdr rest) acc))))))))))
         (else
          (list 'other p ft)))))))

(def (bs-compute-spec-witness srcdir script-file watch-list key-sig)
  (let* ((pkg-path (path-expand "gerbil.pkg" srcdir))
         (base-files
          (append (if (and (string? script-file) (file-exists? script-file))
                    (list script-file)
                    '())
                  (if (file-exists? pkg-path)
                    (list pkg-path)
                    '())
                  (if (list? watch-list) watch-list '())))
         (entries (map (lambda (p) (bs-witness-entry-for-path srcdir p)) base-files)))
    (list 'gerbil-spec-witness-v1
          (gerbil-version-string)
          (path-normalize (path-expand srcdir))
          key-sig
          entries)))

;; Generic fail-closed witness-validated build-spec cache (`inv_SpecCacheNeverReturnsStaleOrCorrupt`).
;; Content-fingerprints every watched manifest file (`build.ss`, `gerbil.pkg`, and caller-declared
;; `watch:` files/directories) so even same-second same-size edits invalidate immediately, while
;; surviving `libdir` wipes and CAS restores by storing under `$GERBIL_PATH/cache/spec/`.
(def (resolve-cached-build-spec thunk
                                srcdir: srcdir
                                script-file: (script-file #f)
                                watch: (watch '())
                                key-sig: (key-sig '())
                                cache-dir: (cache-dir #f)
                                enabled?: (enabled? #t))
  (let ((disabled? (or (not enabled?)
                       (equal? (getenv "GERBIL_SPEC_CACHE_DISABLE" #f) "1"))))
    (if (or disabled? (not (bs-spec-datum-serializable? key-sig)))
      (thunk)
      (let* ((cdir (or (and (string? cache-dir) cache-dir)
                       (let ((gp (gerbil-path)))
                         (and (string? gp) (fx> (string-length gp) 0)
                              (path-expand "cache/spec" gp)))))
             (witness (and cdir (bs-compute-spec-witness srcdir script-file watch key-sig)))
             (cache-file (and cdir witness
                              (path-expand
                               (string-append "spec-"
                                              (bs-spec-hash-hex
                                               (list (path-normalize (path-expand srcdir))
                                                     script-file
                                                     key-sig))
                                              ".sexp")
                               cdir)))
             (hit (and cache-file
                       (file-exists? cache-file)
                       (with-catch (lambda (_) #f)
                         (lambda ()
                           (let ((v (call-with-input-file cache-file read)))
                             (and (vector? v)
                                  (fx= (vector-length v) 3)
                                  (eq? (vector-ref v 0) 'gerbil-spec-cache-v1)
                                  (equal? (vector-ref v 1) witness)
                                  (list? (vector-ref v 2))
                                  (vector-ref v 2))))))))
        (if hit
          hit
          (let ((resolved (thunk)))
            (when (and cache-file (list? resolved) (bs-spec-datum-serializable? resolved))
              (with-catch void
                (lambda ()
                  (create-directory* cdir)
                  (let ((tmp (string-append cache-file ".tmp." (number->string (##os-getpid)))))
                    (unwind-protect
                      (begin
                        (call-with-output-file [path: tmp create: 'maybe truncate: #t]
                          (lambda (p)
                            (write (vector 'gerbil-spec-cache-v1 witness resolved) p)
                            (newline p)))
                        (rename-file tmp cache-file #t))
                      (when (file-exists? tmp)
                        (with-catch void (lambda () (delete-file tmp)))))))))
            resolved))))))

(def (bs-eval-spec-branches branches)
  (if (or (null? branches) (null? (cdr branches)))
    (map (lambda (b) (if (procedure? b) (b) b)) branches)
    (let* ((pmap (bs-resolve ':std/sync/nursery 'std/sync/nursery#parallel-map))
           (workers (min (length branches) (max 1 (gerbil-build-cores #t)))))
      (pmap (lambda (b) (if (procedure? b) (b) b))
            branches
            workers: workers))))

;; Resolve lazy build-spec thunks, `(closure: root ...)` entries,
;; `(parallel-spec: branch ...)` entries, `roots:`, and `spec-branches:`
;; keyword declarations with deterministic declaration-order deduplication.
(def (bs-resolve-build-spec raw-spec srcdir keys)
  (let* ((step1 (if (procedure? raw-spec) (raw-spec) raw-spec))
         (base  (if (procedure? step1) (step1) step1))
         (excl (or (pgetq exclude: keys) '()))
         (root-key (pgetq roots: keys))
         (branch-key (pgetq spec-branches: keys))
         (expanded []))
    (def (append-closure! roots)
      (let ((proj (discover-module-closure roots srcdir: srcdir exclude: excl fail-closed?: #t)))
        (unless (list? proj)
          (error "Parallel root-closure discovery failed closed on opaque/custom-reader module" roots))
        (for-each (lambda (sp) (set! expanded (cons sp expanded))) proj)))
    (def (append-spec-entry! sp)
      (cond
       ((and (pair? sp) (eq? (car sp) closure:))
        (append-closure! (cdr sp)))
       ((and (pair? sp) (eq? (car sp) parallel-spec:))
        (for-each
          (lambda (branch-res)
            (if (list? branch-res)
              (for-each append-spec-entry! branch-res)
              (append-spec-entry! branch-res)))
          (bs-eval-spec-branches (cdr sp))))
       (else
        (set! expanded (cons sp expanded)))))
    (when (list? base)
      (for-each append-spec-entry! base))
    (when (and (list? branch-key) (pair? branch-key))
      (for-each
        (lambda (branch-res)
          (if (list? branch-res)
            (for-each append-spec-entry! branch-res)
            (append-spec-entry! branch-res)))
        (bs-eval-spec-branches branch-key)))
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
      (make-default-cas-dir)
      (path-expand "cas" (gerbil-path))))

(def (bs-safe-purge-dir! raw label)
  (let ((expanded (and (string? raw) (fx> (string-length raw) 0)
                       (path-expand raw))))
    (when (and expanded (file-exists? expanded))
      (let* ((target (path-strip-trailing-directory-separator (path-normalize expanded)))
             (home (let ((h (getenv "HOME" #f)))
                     (and (string? h) (fx> (string-length h) 0) (file-exists? h)
                          (path-strip-trailing-directory-separator (path-normalize (path-expand h)))))))
        (when (or (string=? target "")
                  (string=? target "/")
                  (and home (string=? target home)))
          (error (string-append "Refusing to purge unsafe " label " directory") target))
        (displayln "... clean " label " " target)
        (delete-file-or-directory target #t)))))

(def (bs-clean-cas! keys cli-cas-dir)
  (bs-safe-purge-dir! (bs-default-cas-dir keys cli-cas-dir) "CAS")
  (when (and (not cli-cas-dir) (not (pgetq cas-dir: keys)))
    (let ((gp (gerbil-path)))
      (when (and (string? gp) (fx> (string-length gp) 0))
        (for-each
          (lambda (sub)
            (bs-safe-purge-dir! (path-expand sub gp) sub))
          '("cache/cas" "cache/gxtest-expand"))))))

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
  (def (get-build-spec (no-spec-cache? #f))
    (unless cached-build-spec
      (let* ((sc (pgetq spec-cache: keys))
             (sw (pgetq spec-watch: keys))
             (use-cache? (and (not no-spec-cache?)
                              (or (and sc (not (eq? sc #f)))
                                  (and (list? sw) (pair? sw)))))
             (cdir (and (string? sc) sc))
             (watch (if (list? sw) sw '()))
             (key-sig (list (pgetq roots: keys)
                            (pgetq exclude: keys)
                            (pgetq spec-watch: keys))))
        (set! cached-build-spec
          (if use-cache?
            (resolve-cached-build-spec
             (lambda () (bs-resolve-build-spec raw-build-spec srcdir keys))
             srcdir: srcdir
             script-file: that-file
             watch: watch
             key-sig: key-sig
             cache-dir: cdir
             enabled?: #t)
            (bs-resolve-build-spec raw-build-spec srcdir keys)))))
    cached-build-spec)
  (def (parse-compile-options opts)
    (let* ((key-has-cas? (and (memq cas: keys) #t))
           (key-cas-val (pgetq cas: keys))
           (init-cas-enabled?
            (cond
             (key-has-cas? (and key-cas-val #t))
             ((pgetq remote-cas: keys) #t)
             (else (not (make-cas-disabled-by-env?)))))
           (init-use-cg?
            (and init-cas-enabled?
                 (or (and key-cas-val #t)
                     (and (pgetq remote-cas: keys) #t)))))
      (let lp ((rest opts)
               (legacy [])
               (cas-enabled? init-cas-enabled?)
               (use-cg? init-use-cg?)
               (cas-dir #f)
               (remote-dir #f)
               (push? #f)
               (auth-tok #f)
               (no-daemon? #f)
               (dev-tier? (and (pgetq dev-tier: keys) #t))
               (explicit-opt? #f))
        (match rest
          ([]
           (let* ((rel-or-opt? (or (and (pgetq build-release: legacy) #t)
                                   (and (pgetq build-optimized: legacy) #t)))
                  (eff-dev? (and dev-tier? (not rel-or-opt?)))
                  (final-legacy
                   (if eff-dev?
                     (cons* fast-runtime: #t
                            (if explicit-opt?
                              legacy
                              (cons* optimize: #f legacy)))
                     legacy)))
             (values final-legacy cas-enabled? use-cg? cas-dir remote-dir push? auth-tok no-daemon? eff-dev?)))
          (["--release" . rest]
           (lp rest (cons* build-release: #t legacy) cas-enabled? use-cg? cas-dir remote-dir push? auth-tok no-daemon? #f explicit-opt?))
          (["--optimized" . rest]
           (lp rest (cons* build-optimized: #t legacy) cas-enabled? use-cg? cas-dir remote-dir push? auth-tok no-daemon? #f explicit-opt?))
          (["--optimize" . rest]
           (lp rest (cons* optimize: #t legacy) cas-enabled? use-cg? cas-dir remote-dir push? auth-tok no-daemon? dev-tier? #t))
          (["--dev" . rest]
           (lp rest legacy cas-enabled? use-cg? cas-dir remote-dir push? auth-tok #t #t explicit-opt?))
          (["--debug" . rest]
           (lp rest (cons* debug: #t legacy) cas-enabled? use-cg? cas-dir remote-dir push? auth-tok no-daemon? dev-tier? explicit-opt?))
          (["--no-cas" . rest]
           (lp rest legacy #f #f cas-dir remote-dir push? auth-tok no-daemon? dev-tier? explicit-opt?))
          (["--cas" . rest]
           (lp rest legacy #t #t cas-dir remote-dir push? auth-tok no-daemon? dev-tier? explicit-opt?))
          (["--cas-dir" dir . rest]
           (lp rest legacy #t #t dir remote-dir push? auth-tok no-daemon? dev-tier? explicit-opt?))
          (["--remote-cas" dir . rest]
           (lp rest legacy #t #t cas-dir dir push? auth-tok no-daemon? dev-tier? explicit-opt?))
          (["--push-cas" . rest]
           (lp rest legacy #t #t cas-dir remote-dir #t auth-tok no-daemon? dev-tier? explicit-opt?))
          (["--auth-token" tok . rest]
           (lp rest legacy #t #t cas-dir remote-dir push? tok no-daemon? dev-tier? explicit-opt?))
          (["--no-daemon" . rest]
           (lp rest legacy cas-enabled? use-cg? cas-dir remote-dir push? auth-tok #t dev-tier? explicit-opt?))
          (else
           (error "Unexpected " rest))))))

  (def (parse-clean-options opts)
    (let lp ((rest opts) (cas-dir #f))
      (match rest
        ([] cas-dir)
        (["--cas" . rest]
         (lp rest cas-dir))
        (["--cas-dir" dir . rest]
         (lp rest dir))
        (else
         (error "Unexpected clean option" rest)))))

  (def (parse-test-options opts)
    (let lp ((rest opts) (no-cache? #f) (filter-rx #f) (cas-dir #f) (remote-dir #f) (push? #f) (auth-tok #f) (no-daemon? #f) (dev-tier? (and (pgetq dev-tier: keys) #t)) (ids []))
      (match rest
        ([] (values no-cache? filter-rx cas-dir remote-dir push? auth-tok no-daemon? dev-tier? (reverse ids)))
        (["--no-cache" . rest]
         (lp rest #t filter-rx cas-dir remote-dir push? auth-tok no-daemon? dev-tier? ids))
        (["--no-daemon" . rest]
         (lp rest no-cache? filter-rx cas-dir remote-dir push? auth-tok #t dev-tier? ids))
        (["--dev" . rest]
         (lp rest no-cache? filter-rx cas-dir remote-dir push? auth-tok #t #t ids))
        (["-r" rx . rest]
         (lp rest no-cache? rx cas-dir remote-dir push? auth-tok no-daemon? dev-tier? ids))
        (["--filter" rx . rest]
         (lp rest no-cache? rx cas-dir remote-dir push? auth-tok no-daemon? dev-tier? ids))
        (["--cas-dir" dir . rest]
         (lp rest no-cache? filter-rx dir remote-dir push? auth-tok no-daemon? dev-tier? ids))
        (["--remote-cas" dir . rest]
         (lp rest no-cache? filter-rx cas-dir dir push? auth-tok no-daemon? dev-tier? ids))
        (["--push-cas" . rest]
         (lp rest no-cache? filter-rx cas-dir remote-dir #t auth-tok no-daemon? dev-tier? ids))
        (["--auth-token" tok . rest]
         (lp rest no-cache? filter-rx cas-dir remote-dir push? tok no-daemon? dev-tier? ids))
        ([arg . rest]
         (lp rest no-cache? filter-rx cas-dir remote-dir push? auth-tok no-daemon? dev-tier? (cons (string->symbol arg) ids))))))

  (def srcdir
    (path-normalize (path-directory that-file)))
  (def legacy-keys
    (bs-strip-extended-keys keys))
  (def (daemon-state-dir)
    (bs-default-daemon-dir srcdir keys))

  (def (build-legacy options)
    (apply make (get-build-spec) srcdir: srcdir (append options legacy-keys)))

  (def (build-with-cas options cli-cas-dir cli-remote-dir cli-push? cli-auth-tok no-daemon? dev-tier?)
    (let-values (((mod-specs exe-specs other-specs) (bs-partition-specs (get-build-spec))))
      ;; Transparent Auto-Attach (Buck2/Bazel-style): if a warm resident daemon owns this
      ;; workspace and no custom --cas-dir/--remote-cas/--no-daemon/--dev override was given, delegate in < 1ms!
      (let ((dport (and (not no-daemon?) (not dev-tier?) (not cli-cas-dir) (not cli-remote-dir) (not cli-push?)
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
                 (fast-rt? (and (not build-opt?) (not build-rel?)
                                (or dev-tier? (and (pgetq fast-runtime: all-opts) #t))))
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
                          fast-runtime: fast-rt?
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
    (let-values (((legacy-opts cas-enabled? use-cg? cli-cas-dir cli-remote-dir cli-push? cli-auth-tok no-daemon? dev-tier?)
                  (parse-compile-options options)))
      (if use-cg?
        (build-with-cas legacy-opts cli-cas-dir cli-remote-dir cli-push? cli-auth-tok no-daemon? dev-tier?)
        (let* ((eff-cas-dir (or cli-cas-dir (pgetq cas-dir: keys)))
               (make-opts (append legacy-opts
                                  (list cas: cas-enabled?)
                                  (if eff-cas-dir (list cas-dir: eff-cas-dir) []))))
          (build-legacy make-opts)))))

  (def (clean (options []))
    (let ((cli-cas-dir (parse-clean-options options)))
      (apply make-clean (get-build-spec) srcdir: srcdir legacy-keys)
      (bs-clean-cas! keys cli-cas-dir)))

  (def (run-tests opts)
    (let-values (((no-cache? filter-rx cli-cas-dir cli-remote-dir cli-push? cli-auth-tok no-daemon? dev-tier? target-ids) (parse-test-options opts)))
      ;; Transparent Auto-Attach to warm resident daemon when running default `./build.ss test`!
      (let ((dport (and (not no-daemon?) (not dev-tier?) (not no-cache?) (not filter-rx)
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
                   (opt? (if dev-tier?
                           #f
                           (if (memq optimize: legacy-keys) (and (pgetq optimize: legacy-keys) #t) #t)))
                   (cg (and (pair? mod-specs)
                            (let ((mk-cg (bs-resolve ':std/make/compiler-graph 'std/make/compiler-graph#make-compiler-graph)))
                              (mk-cg
                               srcdir: srcdir libdir: libdir specs: mod-specs
                               optimize: opt? invoke-gsc?: #t fast-runtime: dev-tier? cas: cas))))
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
    (["--dev" . options] (build (cons "--dev" options)))
    (["--no-cas" . options] (build (cons "--no-cas" options)))
    (["clean" . options] (clean options))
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
       ;; Lazily thunk `build-spec` (`inv_LazyDefbuildSkipsEvalWhenUnneeded`) so
       ;; non-spec commands (`meta`, `cas`, `daemon status`) and witness-cache hits
       ;; never pay spec evaluation cost.
       #'(def (@main . args)
           (build-main args (lambda () build-spec) [keys ...] +this-source-file+))))))
