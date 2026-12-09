;;; -*- Gerbil -*-
;;; © vyzo
;;; The Gerbil Package Manager
;;;
;;; Usage:
;;;   gxpkg action arg ....
;;; Actions:
;;;   install pkg[@tag] ...
;;;   update pkg[@tag] ...
;;;   uninstall pkg ...
;;;   link pkg src
;;;   unlink pkg ...
;;;   build pkg ...
;;;   clean pkg ...
;;;   list
;;;   retag
;;;   search kw ...
;;; Packages:
;;;   git.cons.io/user/package   -- cons.io gitea based packages
;;;   github.com/user/package    -- github based packages
;;;   gitlab.com/user/package    -- gitlab based packages
;;;   bitbucket.org/user/package -- bitbucket based packages
;;;   all                        -- action applies to all packages where sensible to do so
;;; TODO: add private repos support

(import :std/cli/getopt
        (only-in :std/error ignore-errors)
        :std/format
        :std/hash/misc
        :std/iter
        :std/list/plist
        :std/make/broker
        :std/make/cas
        :std/make/compiler-graph
        :std/make/daemon
        :std/make/vfs
        :std/make/workspace
        :std/misc/ports
        :std/misc/process
        :std/os/pid
        (only-in :gerbil/expander current-expander-context make-top-context eval-syntax)
        :std/string/misc
        :std/sync/atomic
        :std/sync/nursery
        :std/text/pregexp
        :std/text/template
        ./env)
(export main
        ;; script api
        pkg-root-dir
        pkg-install pkg-uninstall pkg-update
        pkg-fetch-graph! pkg-build-graph!
        pkg-link pkg-unlink
        with-pkg-build-env pkg-build pkg-clean pkg-clean-cas!
        pkg-list pkg-topo-layers
        pkg-retag
        pkg-plist pkg-dependents pkg-dependents*
        pkg-build-cas? pkg-build-cas-dir pkg-build-remote-cas
        pkg-build-push-cas? pkg-build-auth-token pkg-no-tags?
        pkg-deps-frozen? pkg-deps-no-lock? pkg-build-no-daemon?
        pkg-manifest-lock-path pkg-manifest-lock-read pkg-manifest-lock-write!
        pkg-try-daemon-port
        pkg-last-fetch-count)

;; TODO: have a generic version command, and a DSL to describe the API
;; with all of both CLI, REPL, JSON-RPC and Gerbil actor variants.

(def (main . args)
  (def force-flag
    (flag 'force "-f" "--force"
      help: "force the action"))
  (def cas-flag
    (flag 'build-cas "--cas" help: "build packages using content-addressed incremental CAS"))
  (def no-cas-flag
    (flag 'no-cas "--no-cas" help: "disable content-addressed CAS fast-path"))
  (def cas-dir-opt
    (option 'cas-dir "--cas-dir" help: "override local shared CAS directory"))
  (def remote-cas-opt
    (option 'remote-cas "--remote-cas" help: "remote CAS directory or http(s):// URL mirror"))
  (def push-cas-flag
    (flag 'push-cas "--push-cas" help: "enable write-through push to --remote-cas"))
  (def auth-token-opt
    (option 'auth-token "--auth-token" help: "Bearer token for authenticated HTTP remote CAS"))
  (def no-tags-flag
    (flag 'no-tags "--no-tags" help: "skip gxtags retagging after install/update"))
  (def frozen-flag
    (flag 'frozen "--frozen" help: "fail if manifest.lock is missing, incomplete, or drifted"))
  (def no-lock-flag
    (flag 'no-lock "--no-lock" help: "do not read or write manifest.lock"))
  (def no-daemon-flag
    (flag 'no-daemon "--no-daemon" help: "bypass resident workspace daemon auto-attach"))
  (def version-cmd
    (command 'version help: "print version"))
  (def install-cmd
    (command 'install help: "install one or more packages (two-phase concurrent fetch + CAS build)"
      global-env-flag cas-flag no-cas-flag cas-dir-opt remote-cas-opt push-cas-flag auth-token-opt no-tags-flag
      frozen-flag no-lock-flag
      (rest-arguments 'pkg help: "package to install; use @tag to checkout a specific tag")))
  (def uninstall-cmd
    (command 'uninstall help: "uninstall one or more packages"
      global-env-flag force-flag
      (rest-arguments 'pkg help: "package to uninstall")))
  (def update-cmd
    (command 'update help: "update one or more packages"
      global-env-flag cas-flag no-cas-flag cas-dir-opt remote-cas-opt push-cas-flag auth-token-opt no-tags-flag
      no-lock-flag
      (rest-arguments 'pkg help: "package to update; use @tag to checkout a specific tag; all for all packages")))
  (def link-cmd
    (command 'link help: "link a local development package"
      global-env-flag
      (argument 'pkg help: "package to link")
      (argument 'src help: "path to package source directory")))
  (def unlink-cmd
    (command 'unlink help: "unlink one or more local development packages"
      global-env-flag force-flag
      (rest-arguments 'pkg help: "package to unlink")))
  (def build-cmd
    (command 'build help: "rebuild one or more packages and their dependents"
      global-env-flag
      (flag 'build-dependencies "-d" "--dependencies" help: "build package dependencies")
      (flag 'build-dependents "-r" "--dependents" ;; "--reverse-dependencies" "--rebuild-dependents"
            help: "rebuild installed package dependents")
      (flag 'build-release "-R" "--release" help: "build released (static) executables")
      (flag 'build-optimized "-O" "--optimized" help: "build full program optimized executables")
      (flag 'build-debug "--debug" help: "build with debug symbols")
      cas-flag no-cas-flag cas-dir-opt remote-cas-opt push-cas-flag auth-token-opt no-daemon-flag
      (rest-arguments 'pkg help: "package to build; all for all packages, omit to build in current directory")))
  (def clean-cmd
    (command 'clean help: "clean compilation artefacts and build/CAS caches"
      global-env-flag
      cas-dir-opt
      (rest-arguments 'pkg help: "package to clean; all for all packages, omit to clean in current directory")))
  (def new-cmd
    (command 'new help: "create a new package template in the current directory"
      (option 'package "-p" "--package"
        help: "the package prefix for your project; defaults to the current username")
      (option 'name "-n" "--name"
        help: "the package name; defaults to the current directory name")
      (option 'link "-l" "--link"
        help: "link this package with a public package name; for example: git.cons.io/your-user/your-package")))
  (def deps-cmd
    (command 'deps help: "manage dependencies for the current project"
      (flag 'add "-a" "--add"
        help: "add dependencies")
      (flag 'install "-i" "--install"
        help: "install dependencies (two-phase concurrent fetch + CAS build)")
      (flag 'update "-u" "--update"
        help: "update dependencies")
      (flag 'remove "-r" "--remove"
        help: "remove dependencies")
      cas-flag no-cas-flag cas-dir-opt remote-cas-opt push-cas-flag auth-token-opt no-tags-flag
      frozen-flag no-lock-flag
      (rest-arguments 'deps
        help: "the list of dependencies to add, update or remove; empty for all; if no flags are specified it displays current deps")))
  (def list-cmd
    (command 'list
      global-env-flag
      help: "list installed packages"))
  (def retag-cmd
    (command 'retag
      global-env-flag
      help: "retag installed packages"))
  (def search-cmd
    (command 'search help: "search the package directory"
      global-env-flag
      (option 'directory "-d" "--directory"
        help: "A specific directory to use; by default the mighty-gerbils directory and all user configured directories are searched")
      (flag 'as-list "--list"
        help: "Print the results as a list, do not format it")
      (rest-arguments 'keywords help: "keywords to search for, as a boolean and")))

  (def dir-cmd
    (command 'dir help: "manage the directory list"
      global-env-flag
      (flag 'add "-a" "--add"
        help: "add a directory to the list of searched directories")
      (flag 'remove "-r" "--remove"
        help: "remove a directory from the list")
      (rest-arguments 'directories
        help: "the directory to add or remove; the directory can be a fully qualified https url to the package-list or a git.cons.io, github.com or gitlab.com repo of the form git.cons.io/some-org/some-repo")))

  (def env-cmd
    (command 'env help: "execute a command within the local package context"
      (argument 'command help: "the command to execute")
      (rest-arguments 'command-args help: "the command arguments")))

  (call-with-getopt gxpkg-main args
    program: "gxpkg"
    help: "The Gerbil Package Manager"
    new-cmd
    build-cmd
    clean-cmd
    deps-cmd
    link-cmd
    unlink-cmd
    install-cmd
    uninstall-cmd
    update-cmd
    list-cmd
    retag-cmd
    search-cmd
    dir-cmd
    env-cmd
    version-cmd))

(def (gxpkg-main cmd opt)
  (let-hash opt
    (def (with-cas-opts default-cas? thunk)
      (let ((eff-cas? (cond
                       (.?no-cas #f)
                       ((or .?build-cas .?cas-dir .?remote-cas .?push-cas) #t)
                       ((cas-disabled-by-env?) #f)
                       (else default-cas?))))
        (when (and .?frozen .?no-lock)
          (error "--frozen cannot be combined with --no-lock"))
        (parameterize ((pkg-build-cas? eff-cas?)
                       (pkg-build-cas-dir .?cas-dir)
                       (pkg-build-remote-cas .?remote-cas)
                       (pkg-build-push-cas? (and .?push-cas #t))
                       (pkg-build-auth-token .?auth-token)
                       (pkg-no-tags? (and .?no-tags #t))
                       (pkg-deps-frozen? (and .?frozen #t))
                       (pkg-deps-no-lock? (and .?no-lock #t))
                       (pkg-build-no-daemon? (and .?no-daemon #t)))
          (thunk))))
    (case cmd
      ((version)
       (displayln "gxpkg " (gerbil-version-string)))
      ((new)
       (pkg-new .?package .?name .?link))
      ((build)
       ;; Unified `gerbil build`: shared CAS + transparent resident daemon auto-attach by default (`--no-cas` / `--no-daemon` opt out).
       (with-cas-opts #t
         (lambda ()
           (build-pkgs .pkg .?build-dependencies .?build-dependents .?build-release
                       .?build-optimized .?build-debug .?global-env))))
      ((clean)
       (clean-pkgs .pkg .?global-env .?cas-dir))
      ((deps)
       ;; `gerbil deps -i` / `-u` enables shared cross-project CAS & two-phase concurrency by default!
       (with-cas-opts #t
         (lambda ()
           (manage-deps .deps .?add .?install .?update .?remove .?global-env))))
      ((link)
       (link-pkg .pkg .src .?global-env))
      ((unlink)
       (unlink-pkgs .pkg .?force .?global-env))
      ((install)
       (with-cas-opts #t
         (lambda ()
           (install-pkgs .pkg .?global-env))))
      ((uninstall)
       (uninstall-pkgs .pkg .?force .?global-env))
      ((update)
       (with-cas-opts #t
         (lambda ()
           (update-pkgs .pkg .?global-env))))
      ((list)
       (list-pkgs .?global-env))
      ((retag)
       (retag-pkgs .?global-env))
      ((search)
       (search-pkgs .keywords .?directory .?as-list .?global-env))
      ((dir)
       (manage-dirs .directories .?add .?remove .?global-env))
      ((env)
       (env-exec .command .command-args .?global-env)))))

;;; commands
(def (env-exec command args global?)
  (setup-pkg-env! global? #t)
  (setup-local-path!)
  (invoke command args
          stdin-redirection: #f
          stdout-redirection: #f
          stderr-redirection: #f))

(defrules fold-pkgs ()
  ((_ pkgs action action-arg ...)
   (let lp ((rest pkgs) (result #f))
     (match rest
       ([pkg . rest]
        (if (action pkg action-arg ...)
          (lp rest #t)
          (lp rest result)))
       (else
        result)))))

(defrules fold-pkgs-retag ()
  ((_ pkgs action action-arg ...)
   (when (fold-pkgs pkgs action action-arg ...)
     (pkg-retag))))

(def (install-pkgs pkgs global?)
  (with-pkg-build-env
   (setup-pkg-env! global? #t)
   (when (pair? pkgs)
;; + Two-Phase Concurrent Install with `manifest.lock`:
     ;;   Phase 1: Concurrent BFS fetch with single-flight diamond dedup & lockfile pinning (`pkg-fetch-graph!`)
     ;;   Phase 2: Kahn topological parallel build with hybrid in-process WorkspaceGraph CAS (`pkg-build-graph!`)
     (let ((fetched (pkg-fetch-graph! pkgs)))
       (when (pair? fetched)
         (pkg-build-graph! fetched)
         (pkg-maybe-write-project-lock! fetched)
         (unless (pkg-no-tags?)
           (pkg-retag)))))))

(def (uninstall-pkgs pkgs force? global?)
  (setup-pkg-env! global? #t)
  (fold-pkgs-retag pkgs pkg-uninstall force?))

;; parameter for hash-table from pkg to status:
;; #f (untouched), 'installing-dependencies, 'dependencies-installed, 'building, 'built
;; TODO: add some lock to the pkg-build-env to allow for parallel building.
;; TODO: add timestamp or hash-based status for build caching (see ASDF3.3?)
;; TODO: for hash-based status, let users explicitly declare their dependencies;
;; TODO: in absence of explicit declaration, intercept all relevant system calls (open, fstat, etc.),
;; and make sure they return the same (like vestasys)? or in presence of explicit declaration, enforce them (like bazel)?
;; TODO: add completions for each stage for the build???
(def pkg-build-env (make-parameter #f))
(def pkg-build-env-mx (make-mutex 'pkg-build-env))
(def pkg-build-cas? (make-parameter #t))
(def pkg-build-cas-dir (make-parameter #f))
(def pkg-build-remote-cas (make-parameter #f))
(def pkg-build-push-cas? (make-parameter #f))
(def pkg-build-auth-token (make-parameter #f))
(def pkg-no-tags? (make-parameter #f))
(def pkg-deps-frozen? (make-parameter #f))
(def pkg-deps-no-lock? (make-parameter #f))
(def pkg-deps-ignore-lock-read? (make-parameter #f))
(def pkg-build-no-daemon? (make-parameter #f))
(def +pkg-last-fetch-count+ (make-atomic-fxbox 0))
(def +pkg-tmp-seq+ (make-atomic-fxbox 0))
(def (pkg-last-fetch-count)
  (atomic-fxbox-ref +pkg-last-fetch-count+ (memory-order acquire)))

;; (`inv_LockfileAtomicNoTornRead`, `inv_ManifestWriteIfChangedNoWatchStorm`):
;; Atomic tmp.<pid>.<seq> + POSIX rename(2) write, skipping FS writes completely when
;; disk bytes already match (eliminates spurious kqueue/inotify watch storms!).
(def (pkg-write-file-atomic! path content)
  (let* ((dir (path-directory path))
         (seq (atomic-fxbox-fetch-add! +pkg-tmp-seq+ 1 (memory-order relaxed)))
         (tmp (string-append path ".tmp." (number->string (getpid)) "." (number->string seq)))
         (ok? #f))
    (create-directory* dir)
    (unwind-protect
      (begin
        (call-with-output-file [path: tmp create: 'maybe truncate: #t]
          (lambda (port) (display content port)))
        (rename-file tmp path)
        (set! ok? #t))
      (unless ok?
        (when (file-exists? tmp)
          (delete-file tmp))))))

(def (pkg-write-file-if-changed! path content)
  (let ((same? (and (file-exists? path)
                    (string=? (read-file-string path) content))))
    (unless same?
      (pkg-write-file-atomic! path content))
    (not same?)))

;; (`inv_FrozenFailsOnMissingOrDriftedLock`, `inv_LockedCheckoutMatchesExactCommit`,
;;           `inv_LockedLocalCommitSkipsNetworkFetch`, `inv_LockfileAtomicNoTornRead`):
;; Deterministic `manifest.lock` extending upstream's `manifest.ss` / `<pkg>.manifest` family.
(def (pkg-manifest-lock-path (dir (current-directory)))
  (path-expand "manifest.lock" dir))

(def (pkg-git-head-sha dir)
  (and (file-exists? (path-expand ".git" dir))
       (with-catch
        (lambda (_) #f)
        (lambda ()
          (let ((sha (run-process ["git" "rev-parse" "HEAD"]
                                  directory: dir
                                  coprocess: read-line)))
            (and (string? sha) (> (string-length sha) 0) sha))))))

(def (pkg-manifest-lock-read (dir (current-directory)))
  (let ((path (pkg-manifest-lock-path dir)))
    (if (not (file-exists? path))
      #f
      (let ((data (call-with-input-file path read)))
        (match data
          (['gerbil-manifest-lock-v1 . entries]
           (let ((tbl (make-hash-table)))
             (for-each
              (lambda (entry)
                (match entry
                  ([(and (? string?) pkg) . plist]
                   (hash-put! tbl pkg plist))
                  (_ (error "Malformed manifest.lock entry" path entry))))
              entries)
             tbl))
          (_ (error "Unsupported or malformed manifest.lock format" path data)))))))

(def (pkg-manifest-lock-write! pkgs (dir (current-directory)))
  (let* ((root (pkg-root-dir))
         (sorted (list-sort string<? (remove-duplicates pkgs)))
         (entries
          (filter-map
           (lambda (p)
             (let ((dest (path-expand p root)))
               (and (file-exists? dest)
                    (not (file-symbolic-link? dest))
                    (let ((sha (pkg-git-head-sha dest)))
                      (and sha
                           (let* ((tag (pkg-tag-get p))
                                  (deps (if (file-exists? (pkg-plist-path p))
                                          (list-sort string<?
                                                     (map (lambda (d) (let-values (((dn _) (pkg+tag d))) dn))
                                                          (pgetq depend: (pkg-plist p) [])))
                                          '())))
                             [p commit: sha tag: tag deps: deps]))))))
           sorted))
         (content (call-with-output-string
                    (lambda (port)
                      (pretty-print (cons 'gerbil-manifest-lock-v1 entries) port)))))
    (pkg-write-file-if-changed! (pkg-manifest-lock-path dir) content)))

(def (pkg-collect-transitive-deps initial-specs)
  (let ((seen (make-hash-table))
        (ordered '()))
    (let lp ((queue initial-specs))
      (unless (null? queue)
        (let-values (((pkg _) (pkg+tag (car queue))))
          (if (hash-get seen pkg)
            (lp (cdr queue))
            (begin
              (hash-put! seen pkg #t)
              (set! ordered (cons pkg ordered))
              (let ((deps (if (file-exists? (pkg-plist-path pkg))
                            (pgetq depend: (pkg-plist pkg) [])
                            [])))
                (lp (append (cdr queue) deps))))))))
    (reverse ordered)))

(def (pkg-maybe-write-project-lock! fallback-pkgs)
  (when (and (not (pkg-deps-frozen?))
             (not (pkg-deps-no-lock?))
             (file-exists? (path-expand "gerbil.pkg" (current-directory))))
    (let* ((proj-deps (pgetq depend: (pkg-plist ".") []))
           (all-pkgs (if (pair? proj-deps)
                       (pkg-collect-transitive-deps proj-deps)
                       fallback-pkgs)))
      (when (pair? all-pkgs)
        (pkg-manifest-lock-write! all-pkgs)))))

;; (`inv_SingleSourceDaemonProbeLazyAndSafe`):
;; Delegate to canonical `workspace-daemon-try-port` in `:std/make/daemon`.
(def (pkg-try-daemon-port state-dir)
  (workspace-daemon-try-port state-dir))

(def (pkg-build-has-daemon-override?)
  (or (pkg-build-no-daemon?)
      (not (pkg-build-cas?))
      (pkg-build-cas-dir)
      (pkg-build-remote-cas)
      (pkg-build-push-cas?)
      (pkg-build-auth-token)
      (getenv "GERBIL_BUILD_RELEASE" #f)
      (getenv "GERBIL_BUILD_OPTIMIZED" #f)
      (getenv "GERBIL_BUILD_DEBUG" #f)))

(def (pkg-shared-cas-dir)
  (default-cas-dir (pkg-build-cas-dir)))

(def (pkg-shared-git-cache-dir)
  (let ((home (getenv "HOME" #f)))
    (and home (> (string-length home) 0)
         (path-expand ".gerbil/cache/git" home))))
(def (pkg-build-env-status pkg)
  (with-lock pkg-build-env-mx
    (lambda () (hash-get (pkg-build-env) pkg))))
(def (pkg-build-env-status-set! pkg val)
  (with-lock pkg-build-env-mx
    (lambda () (hash-put! (pkg-build-env) pkg val))))
(def (call-with-pkg-build-env thunk)
  (if (pkg-build-env)
    (thunk)
    (parameterize ((pkg-build-env (make-hash-table))) (thunk))))
(defrule (with-pkg-build-env body ...) (call-with-pkg-build-env (lambda () body ...)))

(def (update-pkgs pkgs global?)
  (with-pkg-build-env
   (setup-pkg-env! global? #t)
   (parameterize ((pkg-deps-ignore-lock-read? #t))
     (when (fold-pkgs pkgs pkg-update)
       ;; the package dependencies might have changed, so fetch missing deps in parallel
       (let* ((targets (if (member "all" pkgs) (pkg-list) pkgs))
              (dep-specs (apply append (map (lambda (p) (pgetq depend: (pkg-plist p) [])) targets)))
              (fetched (if (pair? dep-specs) (pkg-fetch-graph! dep-specs) '()))
              (to-build (remove-duplicates (append fetched targets))))
         ;; rebuild packages in parallel topological layers with hybrid WorkspaceGraph CAS!
         (pkg-build-graph! to-build)
         (pkg-maybe-write-project-lock! to-build)
         (unless (pkg-no-tags?)
           (pkg-retag)))))))

(def (link-pkg pkg src global?)
  (with-pkg-build-env
   (setup-pkg-env! global? #t)
   (pkg-link pkg src)))

(def (unlink-pkgs pkgs force? global?)
  (with-pkg-build-env
   (setup-pkg-env! global? #t)
   (for-each (cut pkg-unlink <> force?) pkgs)))

(def (build-pkgs pkgs dependencies? dependents? release? optimized? debug? global?)
  (with-pkg-build-env
   (setup-pkg-env! global? #t)
   (when release?
     (setenv "GERBIL_BUILD_RELEASE" "t"))
   (when optimized?
     (setenv "GERBIL_BUILD_OPTIMIZED" "t"))
   (when debug?
     (setenv "GERBIL_BUILD_DEBUG" "t"))
   (if (null? pkgs)
     ;; do local build
     (pkg-build "." dependencies? dependents?)
     (for-each (cut pkg-build <> dependencies? dependents?) pkgs))))

(def (pkg-safe-purge-dir! target label)
  (let ((expanded (and (string? target) (fx> (string-length target) 0)
                       (path-expand target))))
    (when (and expanded (file-exists? expanded))
      (let* ((norm (path-strip-trailing-directory-separator (path-normalize expanded)))
             (home (let ((h (getenv "HOME" #f)))
                     (and (string? h) (fx> (string-length h) 0) (file-exists? h)
                          (path-strip-trailing-directory-separator (path-normalize (path-expand h)))))))
        (when (or (string=? norm "")
                  (string=? norm "/")
                  (and home (string=? norm home)))
          (error (string-append "Refusing to purge unsafe " label " directory") norm))
        (displayln "... clean " label " " norm)
        (delete-file-or-directory norm #t)))))

(def (pkg-clean-cas! (cas-dir #f))
  (let ((raw (default-cas-dir (or cas-dir (pkg-build-cas-dir)))))
    (pkg-safe-purge-dir! raw "CAS")))

(def (clean-pkgs pkgs global? (cas-dir #f))
  (with-pkg-build-env
   (setup-pkg-env! global? #t)
   (let* ((gp (gerbil-path))
          (gp-norm (and (string? gp) (fx> (string-length gp) 0)
                        (path-strip-trailing-directory-separator
                         (if (file-exists? gp) (path-normalize (path-expand gp)) (path-expand gp)))))
          (global-raw (path-expand "~/.gerbil"))
          (global-norm (path-strip-trailing-directory-separator
                        (if (file-exists? global-raw) (path-normalize global-raw) global-raw)))
          (local-env? (and (not global?)
                           gp-norm
                           (not (string=? gp-norm global-norm)))))
     (if (null? pkgs)
       (when (file-exists? (path-expand "build.ss" (current-directory)))
         (if local-env?
           (with-catch
            (lambda (e)
              (displayln "... warning: build.ss clean failed (" e "); proceeding with local clean"))
            (lambda () (pkg-clean ".")))
           (pkg-clean ".")))
       (for-each pkg-clean pkgs))
     ;; Clean build caches & CAS completely (never touching `<gerbil-path>/pkg` dependencies).
     (when (and local-env? (null? pkgs))
       (for-each
         (lambda (sub)
           (pkg-safe-purge-dir! (path-expand sub gp) sub))
         '("lib" "bin" "cache")))
     (when (and (not local-env?) gp-norm)
       (for-each
         (lambda (sub)
           (pkg-safe-purge-dir! (path-expand sub gp) sub))
         '("cache/gxtest" "cache/gxtest-expand" "cache/spec" "cache/owned" "cache/cas")))
     (pkg-clean-cas! cas-dir))))

(def (list-pkgs global?)
  (with-pkg-build-env
   (setup-pkg-env! global? #t)
   (for (pkg (pkg-list))
     (let (tag (pkg-tag-get pkg))
       (display pkg)
       (when tag
         (display* "@" tag))
       (newline)))))

(def (retag-pkgs global?)
  (with-pkg-build-env
   (setup-pkg-env! global? #t)
   (pkg-retag)))

(def (search-pkgs keywords dir as-list? (global? #f))
  (setup-pkg-env! global? #t)
  (pkg-search keywords dir as-list?))

(def (manage-dirs dirs add? remove? global?)
  (with-pkg-build-env
   (pkg-directory-manage dirs add? remove? global?)))

(def (manage-deps deps add? install? update? remove? global?)
  (with-pkg-build-env
   (setup-pkg-env! global? #t)
   (pkg-deps-manage deps add? install? update? remove?)))

(def (setup-local-path!)
  (let* (($GERBIL_PATH (gerbil-path))
         ($PATH (getenv "PATH"))
         ($PATH (string-append $GERBIL_PATH "/bin" ":" $PATH)))
    (setenv "PATH" $PATH)))

;;; action implementation -- script api
(def +root-dir+
  (delay-atomic (gerbil-path)))
(def +pkg-root-dir+
  (delay-atomic (path-expand "pkg" (force +root-dir+))))
(def +pkg-lib-dir+
  (delay-atomic (path-expand "lib" (force +root-dir+))))
(def +pkg-lib-static-dir+
  (delay-atomic (path-expand "static" (force +pkg-lib-dir+))))
(def +pkg-bin-dir+
  (delay-atomic (path-expand "bin" (force +root-dir+))))

(def pkg-root-dir
  (let (once
        (delay-atomic
          (begin
            (create-directory* (force +root-dir+))
            (create-directory* (force +pkg-root-dir+))
            (create-directory* (force +pkg-lib-dir+))
            (create-directory* (force +pkg-lib-static-dir+))
            (create-directory* (force +pkg-bin-dir+)))))
    (lambda ()
      (force once)
      (force +pkg-root-dir+))))

(def (pkg-new package-prefix package-name maybe-link)
  (with-pkg-build-env
   (def prefix (or package-prefix
                   (getenv "USER" #f)
                   (error "Package prefix not specified with -p or --package, and USER not defined")))
   (def name (or package-name
                 (path-strip-directory (path-normalize* (current-directory)))))

   (write-template "gerbil.pkg" gerbil.pkg-template
                   package: prefix)
   (create-directory name)
   (write-template (path-expand "main.ss" name) main.ss-template
                   name: name)
   (write-template (path-expand "lib.ss" name) lib.ss-template)
   (write-template [path: "build.ss" permissions: #o755] build.ss-template
                   name: name)
   (write-template ".gitignore" gitignore-template)

   (write-template "Makefile" Makefile-template name: name)

   ;; TODO: mark the pkg unbuilt... except that we don't know the name for it yet,
   ;; just the package name(!)

   (when maybe-link
     (pkg-link maybe-link (current-directory)))))

(def (validate-pkg-name! pkg)
  (unless (and (string? pkg)
               (let ((len (string-length pkg)))
                 (and (fx> len 0)
                      (not (eqv? (string-ref pkg 0) #\/))
                      (not (eqv? (string-ref pkg (fx- len 1)) #\/))
                      (not (eqv? (string-ref pkg 0) #\-))
                      (not (string-index pkg #\nul))
                      (not (string-index pkg #\\))
                      (let loop ((i 0) (seg 0))
                        (if (fx<= i len)
                          (if (or (fx= i len) (eqv? (string-ref pkg i) #\/))
                            (let ((slen (fx- i seg)))
                              (and (fx> slen 0)
                                   (not (and (fx= slen 1) (eqv? (string-ref pkg seg) #\.)))
                                   (not (and (fx= slen 2)
                                             (eqv? (string-ref pkg seg) #\.)
                                             (eqv? (string-ref pkg (fx+ seg 1)) #\.)))
                                   (loop (fx+ i 1) (fx+ i 1))))
                            (loop (fx+ i 1) seg))
                          #t)))))
    (error "Invalid package name" pkg))
  pkg)

(def (validate-pkg-tag! tag)
  (when tag
    (unless (and (string? tag)
                 (fx> (string-length tag) 0)
                 (not (eqv? (string-ref tag 0) #\-))
                 (not (string-index tag #\nul))
                 (not (string-contains tag "..")))
      (error "Invalid package tag" tag)))
  tag)

(def (path-within-dir? dir candidate)
  (let* ((base (path-normalize* dir))
         (prefix (string-append base "/"))
         (norm (path-normalize* candidate)))
    (string-prefix? prefix norm)))

(def (pkg-path-in-root pkg (root (pkg-root-dir)))
  (validate-pkg-name! pkg)
  (let ((dest (path-expand pkg root)))
    (unless (path-within-dir? root dest)
      (error "Package path escapes package root" pkg dest))
    dest))

(def (pkg+tag pkg)
  (let* ((pt (string-split pkg #\@))
         (pkg (car pt))
         (tag (let (kdr (cdr pt))
                (and (not (null? kdr))
                     (car kdr)))))
    (validate-pkg-tag! tag)
    (values pkg tag)))

;; + Phase 1 (`inv_DiamondDepFetchedOncePerSession`,
;; `inv_AllTransitiveDepsFetchedBeforeTopoBuild`, `inv_FrozenFailsOnMissingOrDriftedLock`,
;; `inv_LockedCheckoutMatchesExactCommit`, `inv_LockedLocalCommitSkipsNetworkFetch`):
;; Concurrent BFS dependency graph fetcher with single-flight diamond deduplication,
;; deterministic `manifest.lock` pinning, `--frozen` drift rejection, and zero-network-RTT
;; skip when local HEAD already matches the locked commit SHA!
(def (pkg-fetch-graph! initial-specs)
  (atomic-fxbox-set! +pkg-last-fetch-count+ 0 (memory-order release))
  (when (and (pkg-deps-frozen?) (pkg-deps-no-lock?))
    (error "--frozen cannot be combined with --no-lock"))
  (let* ((frozen? (pkg-deps-frozen?))
         (lock-tbl (and (not (pkg-deps-no-lock?))
                        (not (pkg-deps-ignore-lock-read?))
                        (pkg-manifest-lock-read)))
         (root (pkg-root-dir))
         (fetched-tbl (make-hash-table)) ; pkg-name -> chosen-tag-or-#t
         (ordered '()))
    (when (and frozen? (not lock-tbl))
      (error "manifest.lock is required under --frozen" (pkg-manifest-lock-path)))
    (let wave-loop ((frontier initial-specs))
      (if (null? frontier)
        (reverse ordered)
        (let ((wave '()))
          ;; Deduplicate this frontier wave against session `fetched-tbl`, validate SemVer,
;; and enforce `manifest.lock` / `--frozen` invariants BEFORE any mutation!
          (for-each
           (lambda (spec)
             (let-values (((pkg tag) (pkg+tag spec)))
               (let ((prev (hash-get fetched-tbl pkg)))
                 (if prev
                   ;; Already fetched in this session: verify tag compatibility, ZERO duplicate fetch!
                   (let ((prev-tag (if (eq? prev #t) #f prev)))
                     (when (pkg-tag-incompatible? prev-tag tag)
                       (error "Incompatible dependency tags in session" pkg tag prev-tag)))
                   (let* ((lock-entry (and lock-tbl (hash-get lock-tbl pkg)))
                          (locked-commit (and lock-entry (pgetq commit: lock-entry)))
                          (dest (path-expand pkg root))
                          (local-sha (and (file-exists? dest)
                                          (not (file-symbolic-link? dest))
                                          (pkg-git-head-sha dest))))
                     (when (and frozen? (not locked-commit))
                       (error "Package missing from manifest.lock under --frozen" pkg))
                     (when (and frozen? local-sha (not (equal? local-sha locked-commit)))
                       (error "Local package commit drifted from manifest.lock under --frozen"
                              pkg local-sha locked-commit))
                     (let ((cur-tag (pkg-tag-get pkg)))
                       (when (and (not locked-commit) cur-tag (pkg-tag-incompatible? cur-tag tag))
                         (error "Package already installed with an incompatible tag" pkg tag cur-tag))
                       (let ((chosen (if cur-tag
                                       (or (pkg-tag-choose cur-tag tag) tag)
                                       tag)))
                         (hash-put! fetched-tbl pkg (or chosen #t))
                         (set! ordered (cons pkg ordered))
                         (set! wave (cons (vector pkg chosen locked-commit) wave)))))))))
           frontier)
          (if (null? wave)
            (reverse ordered)
            (let ((do-fetch-item
                   (lambda (item)
                     (when (pkg-fetch (vector-ref item 0) (vector-ref item 1)
                                      locked-commit: (vector-ref item 2))
                       (atomic-fxbox-fetch-add! +pkg-last-fetch-count+ 1 (memory-order relaxed))))))
              ;; Fetch all unique packages in this BFS frontier IN PARALLEL!
              ;; Locked packages already at exact local SHA return #f (ZERO network fetch!).
              (if (null? (cdr wave))
                (do-fetch-item (car wave))
                (with-nursery
                 (lambda (nur)
                   (for-each
                    (lambda (item)
                      (nursery-spawn/name nur 'gxpkg-fetch
                        (lambda () (do-fetch-item item))))
                    wave))
                 name: 'gxpkg-fetch-wave))
              ;; Invalidate cached plists for freshly fetched packages & gather next BFS wave!
              (let ((next-frontier '()))
                (for-each
                 (lambda (item)
                   (let ((pkg (vector-ref item 0)))
                     (pkg-plist-invalidate! pkg)
                     (let ((deps (pgetq depend: (pkg-plist pkg) [])))
                       (for-each (lambda (d) (set! next-frontier (cons d next-frontier))) deps))))
                 wave)
                (wave-loop (reverse next-frontier))))))))))

(def (pkg-install pkg)
  (with-pkg-build-env
   (let (((values p _) (pkg+tag pkg)))
     (unless (or (string-prefix? "file://" p)
                 (string-prefix? "https://" p)
                 (string-prefix? "http://" p))
       (validate-pkg-name! p)))
   (let ((fetched (pkg-fetch-graph! (list pkg))))
     (when (pair? fetched)
       (pkg-build-graph! fetched)))))

(def (pkg-install-deps pkg)
  (with-pkg-build-env
   (let* (((values pkg _) (pkg+tag pkg))
          (st (pkg-build-env-status pkg)))
     (unless (memq st '(installing-dependencies dependencies-installed building built))
       (pkg-build-env-status-set! pkg 'installing-dependencies)
       (let* ((plist (pkg-plist pkg))
              (deps  (pgetq depend: plist [])))
         (when (pair? deps)
           (let ((fetched (pkg-fetch-graph! deps)))
             (when (pair? fetched)
               (pkg-build-graph! fetched)))))
       (pkg-build-env-status-set! pkg 'dependencies-installed)))))

(def (pkg-uninstall pkg (force? #f))
  (with-pkg-build-env
   (let* ((root (pkg-root-dir))
          (dest (pkg-path-in-root pkg root)))
     (and (file-exists? dest #f)
          (not (file-symbolic-link? dest))
          (begin
            (unless force?
              (let (deps (pkg-dependents pkg))
                (unless (null? deps)
                  (error "Refuse to uninstall package; orphaned dependencies" deps))))
            (pkg-clean pkg)
            (displayln "... uninstall " pkg)
            (run-process ["rm" "-rf" "--" (path-normalize* dest)]
                         coprocess: void)
            (pkg-plist-invalidate! pkg)
            (let (tagf (pkg-tag-file pkg))
              (when (file-exists? tagf)
                (delete-file tagf)))
            #t)))))

(def (valid-package-provider? pkg)
  ;; Before: a whitelist of hosts. What should we do now?
  #;(ormap (cut string-prefix? <> pkg)
           '("git.cons.io/" "github.com/" "gitlab.com/" "bitbucket.org/"))
  #t)

(def (pkg-update pkg)
  (cond
   ((equal? pkg "all")
    (fold-pkgs (pkg-list) pkg-update))
   (else
    (pkg-update-git pkg))))

(def (pkg-update-git pkg)
  (let* ((root (pkg-root-dir))
         ((values pkg tag) (pkg+tag pkg))
         (dest (pkg-path-in-root pkg root)))
    (unless (file-exists? dest)
      (error "Cannot update unknown package" pkg))
    (and (not (file-symbolic-link? dest))
         (pkg-fetch-git pkg tag))))

(def (pkg-fetch pkg tag locked-commit: (locked-commit #f))
  (unless (or (string-prefix? "file://" pkg)
              (string-prefix? "https://" pkg)
              (string-prefix? "http://" pkg))
    (validate-pkg-name! pkg))
  (validate-pkg-tag! tag)
  (pkg-fetch-git pkg tag locked-commit: locked-commit))

(def +pkg-git-mirror-mx+ (make-mutex 'gxpkg-git-mirror))

(def (pkg-local-git-spec? pkg clone-url)
  (or (string-prefix? "file://" clone-url)
      (string-prefix? "local/" pkg)))

(def (pkg-ensure-git-mirror pkg clone-url)
  (let ((cache-root (pkg-shared-git-cache-dir)))
    (and cache-root
         (not (pkg-local-git-spec? pkg clone-url))
         (let ((mirror (path-expand (string-append pkg ".git") cache-root)))
           (with-lock +pkg-git-mirror-mx+
             (lambda ()
               (create-directory* (path-directory mirror))
               (if (file-exists? mirror)
                 (with-catch void
                   (lambda ()
                     (run-process ["git" "fetch" "-q" "--all" "--prune"]
                                  directory: mirror
                                  coprocess: void
                                  stdout-redirection: #f)))
                 (with-catch void
                   (lambda ()
                     (run-process ["git" "clone" "-q" "--mirror" clone-url mirror]
                                  coprocess: void
                                  stdout-redirection: #f))))))
           (and (file-exists? mirror) mirror)))))

(def (pkg-fetch-git pkg tag locked-commit: (locked-commit #f))
  (validate-pkg-tag! tag)
  (let* ((root (pkg-root-dir))
         (dest (pkg-path-in-root pkg root))
         (existed? (file-exists? dest)))
    (cond
     ((and existed? (file-symbolic-link? dest))
      #f)
;; (`inv_LockedLocalCommitSkipsNetworkFetch`):
     ;; Exact locked commit already checked out locally -> ZERO git network RTT!
     ((and locked-commit existed? (equal? (pkg-git-head-sha dest) locked-commit))
      #f)
     (else
      (if existed?
        (begin
          (displayln "... fetching " pkg)
          (run-process ["git" "fetch" "-q" "--"]
                       directory: dest
                       coprocess: void
                       stdout-redirection: #f))
        (let* ((path (path-directory dest))
               (clone-url (git-clone-url pkg))
               (mirror (pkg-ensure-git-mirror pkg clone-url)))
          (displayln "... cloning " pkg)
          (create-directory* path)
          (if mirror
            (run-process ["git" "clone" "-q" "--reference-if-able" mirror "--" clone-url dest]
                         coprocess: void
                         stdout-redirection: #f)
            (run-process ["git" "clone" "-q" "--" clone-url dest]
                         coprocess: void
                         stdout-redirection: #f))))
      (if locked-commit
;; (`inv_LockedCheckoutMatchesExactCommit`):
        ;; Pin to exact locked commit SHA; never float to remote HEAD!
        (begin
          (displayln "... checking out locked " pkg "@" (substring locked-commit 0 (min 12 (string-length locked-commit))))
          (run-process ["git" "checkout" "-q" locked-commit]
                       directory: dest
                       coprocess: void
                       stdout-redirection: #f)
          (let ((actual (pkg-git-head-sha dest)))
            (unless (equal? actual locked-commit)
              (error "Locked checkout commit mismatch" pkg locked-commit actual)))
          (when tag
            (pkg-write-file-if-changed! (pkg-tag-file pkg)
                                        (call-with-output-string (cut write tag <>)))))
        (begin
          (when tag
            (displayln "... checking out " tag)
            (run-process ["git" "checkout" "-q" tag]
                         directory: dest
                         coprocess: void
                         stdout-redirection: #f)
            (pkg-write-file-if-changed! (pkg-tag-file pkg)
                                        (call-with-output-string (cut write tag <>))))
          ;; Only pull on already-existing repos (fresh `git clone` is already at remote HEAD!).
          (when existed?
            (let (cur-tag (pkg-tag-get pkg))
              (cond
               ((and (string? cur-tag) (not (string-empty? cur-tag)) (not (pkg-tag-semver? cur-tag)))
                (validate-pkg-tag! cur-tag)
                (displayln "... pulling")
                (run-process ["git" "pull" "-q" "--" "origin" cur-tag]
                             directory: dest
                             coprocess: void
                             stdout-redirection: #f))
               ((and (not cur-tag) (not tag))
                ;; Previously detached at a locked commit -> advance to remote default HEAD on explicit update.
                (run-process ["git" "checkout" "-q" "origin/HEAD"]
                             directory: dest
                             coprocess: void
                             stdout-redirection: #f)))))))
      (pkg-plist-invalidate! pkg)
      #t))))

(def (pkg-tag-file pkg)
  (let* ((root (pkg-root-dir))
         (dest (pkg-path-in-root pkg root)))
    (string-append dest ".tag")))

(def (pkg-tag-get pkg)
  (let ((tagf (pkg-tag-file pkg))
        (top (pkg-path-in-root pkg (pkg-root-dir))))
    (cond
     ((file-exists? tagf)
      (let ((v (call-with-input-file tagf read)))
        (and (string? v) v)))
     ((file-exists? top)
      (let ((v (run-process ["git" "branch" "--show-current"]
                            directory: top
                            coprocess: read-line)))
        (and (string? v) (not (string-empty? v)) v)))
     (else #f))))

(def (pkg-tag-incompatible? current other)
  (cond
   ((or (not current) (not other)) #f)
   ((and (pkg-tag-semver? current)
         (pkg-tag-semver? other))
    #f)
   ((or (member current '("master" "main"))
        (member other '("master" "main")))
    #f)
   (else
    (not (equal? current other)))))

;; Note: in this implementation of semver, we always keep the greatest version.
;; We don't pay attention to majors and we consider master/main to be the frontier.
(def (pkg-tag-choose current other)
  (cond
   ((equal? current other)
    current)
   ((not other)
    current)
   ((member current '("master" "main"))
    current)
   ((member other '("master" "main"))
    other)
   (else
    (let ((current-version (pkg-tag-semver current))
          (other-version (pkg-tag-semver other)))
      (let lp ((current-rest current-version)
               (other-rest other-version))
        (match current-rest
          ([current-hd . current-rest]
           (match other-rest
             ([other-hd . other-rest]
              (cond
               ((= current-hd other-hd)
                (lp current-rest other-rest))
               ((> current-hd other-hd)
                current)
               (else other)))
             (else current)))
          (else other)))))))

(def +rx-semver+
  (pregexp "^v(\\d+\\.)*\\d+$"))

(def (pkg-tag-semver? tag)
  (and (string? tag) (pregexp-match +rx-semver+ tag)))

(def (pkg-tag-semver tag)
  (map string->number
       (string-split (substring tag 1 (string-length tag)) ; drop the v
                     #\.)))

(def (pkg-link pkg src)
  (let* ((root (pkg-root-dir))
         (dest (pkg-path-in-root pkg root)))
    (when (file-exists? dest #f)
      (error "Cannot link package; destination already exists" pkg dest))
    ;; We could do some sanity checks about the source package:
    ;; - make sure the source exists, and is a directory
    ;; - make sure it's a valid pkg with a build.ss
    ;; - install dependencies of the package (as listed in gerbil.pkg)
    ;; - etc ...
    ;; ... but where to stop, so just trust the user and link!
    (create-directory* (path-directory dest))
    (create-symbolic-link src dest)
    (pkg-plist-invalidate! pkg)))

(def (pkg-unlink pkg (force? #f))
  (let* ((root (pkg-root-dir))
         (dest (pkg-path-in-root pkg root)))
    (when (file-exists? dest #f)
      (unless (file-symbolic-link? dest)
        (error "Cannot unlink package; not a symbolic link" dest))
      (unless force?
        (let (deps (pkg-dependents pkg))
          (unless (null? deps)
            (error "Refuse to unlink package; orphaned dependencies" deps))))
      (when (file-exists? dest)
        (pkg-clean pkg))
      (delete-file dest)
      (pkg-plist-invalidate! pkg))))

(def (pkg-reverse-deps-table pkgs)
  (let ((rdeps (make-hash-table)))
    (for-each
      (lambda (xpkg)
        (let* (((values xname _) (pkg+tag xpkg))
               (deps (pgetq depend: (pkg-plist xpkg) [])))
          (for-each
            (lambda (dep)
              (let ((values dname _) (pkg+tag dep))
                (hash-put! rdeps dname (cons xname (hash-ref rdeps dname [])))))
            deps)))
      pkgs)
    (hash-for-each
      (lambda (k vs)
        (hash-put! rdeps k (remove-duplicates (reverse! vs))))
      rdeps)
    rdeps))

(def (pkg-topo-sort pkgs)
  ;; DFS post-order topological sort: dependencies appear before their dependents.
  (let ((state (make-hash-table))
        (rdeps (pkg-reverse-deps-table pkgs))
        (order []))
    (def (visit pkg)
      (let (st (hash-get state pkg))
        (cond
         ((eq? st 'done) (void))
         ((eq? st 'visiting)
          (error "Circular dependency between packages" pkg))
         (else
          (hash-put! state pkg 'visiting)
          (for-each visit (hash-ref rdeps pkg []))
          (hash-put! state pkg 'done)
          (set! order (cons pkg order))))))
    (for-each visit pkgs)
    order))

;; Compute Kahn's parallel topological layers for a list of packages.
;; `deps-of` maps pkg -> list of in-set upstream dependencies.
;; Rejects cyclic package graphs deterministically (inv_CycleDetectedNoDeadlock).
(def (pkg-topo-layers pkgs deps-of)
  (let ((in-set (make-hash-table))
        (indeg (make-hash-table))
        (rdeps (make-hash-table)))
    (for-each
     (lambda (p)
       (hash-put! in-set p #t)
       (hash-put! indeg p 0)
       (hash-put! rdeps p '()))
     pkgs)
    (for-each
     (lambda (p)
       (for-each
        (lambda (d)
          (when (and (hash-get in-set d) (not (equal? d p)))
            (hash-put! indeg p (fx+ (hash-get indeg p) 1))
            (hash-put! rdeps d (cons p (hash-get rdeps d)))))
        (deps-of p)))
     pkgs)
    (let loop ((ready (filter (lambda (p) (fx= (hash-get indeg p) 0)) pkgs))
               (visited 0)
               (layers '()))
      (if (null? ready)
        (if (fx< visited (length pkgs))
          (error "Circular dependency building packages"
                 (filter (lambda (p) (fx> (hash-get indeg p) 0)) pkgs))
          (reverse layers))
        (let ((next-ready '()))
          (for-each
           (lambda (u)
             (for-each
              (lambda (v)
                (let ((d (fx- (hash-get indeg v) 1)))
                  (hash-put! indeg v d)
                  (when (fx= d 0)
                    (set! next-ready (cons v next-ready)))))
              (hash-get rdeps u)))
           ready)
          (loop (reverse next-ready) (fx+ visited (length ready)) (cons ready layers)))))))

(def (pkg-build-options-list)
  (let* ((options [])
         (options (if (pkg-build-cas?)
                    (cons* "--cas" "--cas-dir" (pkg-shared-cas-dir) options)
                    (cons "--no-cas" options)))
         (options (if (pkg-build-remote-cas)
                    (cons* "--remote-cas" (pkg-build-remote-cas) options)
                    options))
         (options (if (pkg-build-push-cas?)
                    (cons "--push-cas" options)
                    options))
         (options (if (pkg-build-auth-token)
                    (cons* "--auth-token" (pkg-build-auth-token) options)
                    options))
         (options (if (getenv "GERBIL_BUILD_RELEASE" #f)
                    (cons "--release" options)
                    options))
         (options (if (getenv "GERBIL_BUILD_OPTIMIZED" #f)
                    (cons "--optimized" options)
                    options))
         (options (if (getenv "GERBIL_BUILD_DEBUG" #f)
                    (cons "--debug" options)
                    options)))
    options))

;; Phase 2 (`inv_AllTransitiveDepsFetchedBeforeTopoBuild`, `inv_UpstreamDepBuiltBeforeDependent`):
;; Build a set of installed packages in Kahn topological layers.
;; Standard `defbuild-script` packages execute IN-PROCESS inside ONE shared `B8_WorkspaceGraph`
;; (shared SnapshotVFS, shared cross-project CAS + optional authenticated HTTP remote mirror,
;; single global ResourceBroker, ZERO `gxi` subprocess cold-start overhead!).
;; Any package with a custom dynamic `build.ss` seamlessly falls back to a brokered subprocess.
(def (pkg-build-graph! pkgs)
  (with-pkg-build-env
   (let* ((todo (filter (lambda (p) (not (eq? (pkg-build-env-status p) 'built)))
                        (remove-duplicates pkgs)))
          (deps-of (lambda (p)
                     (map (lambda (d) (let-values (((dn _) (pkg+tag d))) dn))
                          (pgetq depend: (pkg-plist p) []))))
          (layers (pkg-topo-layers todo deps-of)))
     (when (pair? todo)
       (let* ((root (pkg-root-dir))
              (libdir (force +pkg-lib-dir+))
              (bindir (force +pkg-bin-dir+))
              (use-cas? (pkg-build-cas?))
              (rel? (and (getenv "GERBIL_BUILD_RELEASE" #f) #t))
              (bopt? (and (getenv "GERBIL_BUILD_OPTIMIZED" #f) #t))
              (dbg? (and (getenv "GERBIL_BUILD_DEBUG" #f) #t))
              (static-info (make-hash-table)) ; pkg -> (vector mods exes keys) or #f
              (all-static? use-cas?))
         ;; Generate manifests in topological order first (downstream depends on upstream .manifest!)
         (for-each
          (lambda (layer)
            (for-each
             (lambda (p)
               (pkg-manifest! p)
               (if use-cas?
                 (let ((ppath (path-expand p root)))
                   (let-values (((mods exes keys pure?) (workspace-parse-build-script-static ppath)))
                     (if pure?
                       (hash-put! static-info p (vector mods exes keys))
                       (begin
                         (hash-put! static-info p #f)
                         (set! all-static? #f)))))
                 (hash-put! static-info p #f)))
             layer))
          layers)
         (let ((broker (make-resource-broker))
               (vfs (and use-cas? (open-snapshot-vfs)))
               (cas (and use-cas?
                         (open-cas-store (pkg-shared-cas-dir)
                                         remote: (pkg-build-remote-cas)
                                         write-through?: (pkg-build-push-cas?)
                                         auth-token: (pkg-build-auth-token)))))
           (def (make-ws-pkg p in-set-tbl)
             (let* ((ppath (path-expand p root))
                    (info (hash-get static-info p))
                    (mods (vector-ref info 0))
                    (exes (vector-ref info 1))
                    (keys (vector-ref info 2))
                    (opt? (if (memq optimize: keys) (and (pgetq optimize: keys) #t) #t))
                    (pdeps (filter (lambda (d) (and (hash-get in-set-tbl d) (not (equal? d p))))
                                   (deps-of p))))
               (make-workspace-package
                id: (string->symbol p)
                root: ppath
                libdir: libdir
                bindir: bindir
                deps: (map string->symbol pdeps)
                module-specs: mods
                exe-specs: exes
                optimize: opt?
                build-optimized: (or bopt? (and (pgetq build-optimized: keys) #t))
                debug: (or dbg? (and (pgetq debug: keys) #t))
                release: (or rel? (and (pgetq release: keys) #t)))))

           (if all-static?
             ;; Fast path: ALL packages are pure static defbuild-script -> ONE unified WorkspaceGraph!
             (let ((in-set (make-hash-table)))
               (for-each (lambda (p)
                           (displayln "... build (CAS) " p)
                           (hash-put! in-set p #t)
                           (pkg-build-env-status-set! p 'building))
                         todo)
               (let ((wg (make-workspace-graph
                          root: root
                          packages: (map (lambda (p) (make-ws-pkg p in-set)) todo)
                          libdir: libdir
                          bindir: bindir
                          vfs: vfs
                          cas: cas
                          broker: broker)))
                 (workspace-graph-build! wg))
               (for-each (lambda (p) (pkg-build-env-status-set! p 'built)) todo))
             ;; Hybrid path: walk Kahn layers strictly in topological order; static pkgs in each
             ;; layer share in-process VFS/CAS/Broker, dynamic pkgs run via brokered subprocess!
             (for-each
              (lambda (layer)
                (let* ((st-pkgs (filter (lambda (p) (hash-get static-info p)) layer))
                       (dy-pkgs (filter (lambda (p) (not (hash-get static-info p))) layer)))
                  (when (pair? st-pkgs)
                    (let ((in-set (make-hash-table)))
                      (for-each (lambda (p)
                                  (displayln "... build (CAS) " p)
                                  (hash-put! in-set p #t)
                                  (pkg-build-env-status-set! p 'building))
                                st-pkgs)
                      (let ((wg (make-workspace-graph
                                 root: root
                                 packages: (map (lambda (p) (make-ws-pkg p in-set)) st-pkgs)
                                 libdir: libdir
                                 bindir: bindir
                                 vfs: vfs
                                 cas: cas
                                 broker: broker)))
                        (workspace-graph-build! wg))
                      (for-each (lambda (p) (pkg-build-env-status-set! p 'built)) st-pkgs)))
                  (when (pair? dy-pkgs)
                    (if (null? (cdr dy-pkgs))
                      (pkg-build (car dy-pkgs) #f #f)
                      (with-nursery
                       (lambda (nur)
                         (for-each
                          (lambda (p)
                            (nursery-spawn/name nur 'gxpkg-build
                              (lambda ()
                                (broker-with-credit broker (lambda () (pkg-build p #f #f)) tier: 'native))))
                          dy-pkgs))
                       name: 'gxpkg-build-layer)))))
              layers))))))))

(def (pkg-build pkg (dependencies? #f) (dependents? #f))
  (def build-options (pkg-build-options-list))
  (with-pkg-build-env
   (cond
    ((equal? pkg "all")
     (pkg-build-graph! (pkg-list)))
    ((equal? pkg ".")
     (when dependencies?
       (for-each
         (lambda (dep)
           (let ((values dpkg _) (pkg+tag dep))
             (pkg-build dpkg #t #f)))
         (pgetq depend: (pkg-plist ".") [])))
     (displayln "... build in current directory")
;; (`inv_ManifestWriteIfChangedNoWatchStorm`):
     ;; Watch-safe manifest update (skips FS write when bytes already match).
     (pkg-manifest! pkg)
     (let* ((cwd (path-normalize (current-directory)))
            (build.ss (path-expand "build.ss" cwd)))
       (let-values (((mods exes keys pure?) (workspace-parse-build-script-static cwd)))
         (let* ((state-dir (vfs-canonicalize-path
                            (path-expand (or (pgetq daemon-dir: keys) ".gerbil/daemon") cwd)))
;; (`inv_BuildAutoAttachProbesLiveness`, `inv_BuildOverrideBypassesDaemon`,
                ;; `inv_DaemonExeBuildConsistentWithMods`):
                ;; Auto-attach to live resident B7_WorkspaceDaemon for pure static module & executable
                ;; packages when no override flag was given and loopback (ping) succeeds!
                (dport (and pure?
                            (or (pair? mods) (pair? exes))
                            (not dependencies?)
                            (not dependents?)
                            (not (pkg-build-has-daemon-override?))
                            (pkg-try-daemon-port state-dir))))
           (cond
            (dport
             (let ((reply (workspace-daemon-rpc-request dport '(build))))
               (match reply
                 (['ok mods: built-mods exes: built-exes]
                  (displayln "... [daemon] built " (length built-mods)
                             " module(s), " (length built-exes) " executable(s)"))
                 (['ok built-mods]
                  (displayln "... [daemon] built " (length built-mods) " module(s)"))
                 (['error . msg]
                  (error "daemon build failed" msg))
                 (_ (error "unexpected daemon reply" reply)))))
            ;; Fast-Path 2: Zero-subprocess in-process CompilerGraph + shared CAS!
            ((and (pkg-build-cas?) pure? (or (pair? mods) (pair? exes)))
             (let* ((srcdir (if (pgetq srcdir: keys)
                              (path-expand (pgetq srcdir: keys) cwd)
                              cwd))
                    (libdir (if (pgetq libdir: keys)
                              (path-expand (pgetq libdir: keys) cwd)
                              (force +pkg-lib-dir+)))
                    (bindir (if (pgetq bindir: keys)
                              (path-expand (pgetq bindir: keys) cwd)
                              (force +pkg-bin-dir+)))
                    (opt? (if (memq optimize: keys) (and (pgetq optimize: keys) #t) #t))
                    (bopt? (or (and (getenv "GERBIL_BUILD_OPTIMIZED" #f) #t)
                               (and (pgetq build-optimized: keys) #t)))
                    (rel? (or (and (getenv "GERBIL_BUILD_RELEASE" #f) #t)
                              (and (pgetq release: keys) #t)))
                    (dbg? (or (and (getenv "GERBIL_BUILD_DEBUG" #f) #t)
                              (and (pgetq debug: keys) #t)))
                    (cas-dir (or (pkg-build-cas-dir)
                                 (pgetq cas-dir: keys)
                                 (pkg-shared-cas-dir)))
                    (remote (or (pkg-build-remote-cas)
                                (pgetq remote-cas: keys)))
                    (push? (or (pkg-build-push-cas?)
                               (and (pgetq write-through-cas: keys) #t)))
                    (tok (or (pkg-build-auth-token)
                             (pgetq auth-token: keys)))
                    (cas (open-cas-store cas-dir
                                         remote: remote
                                         write-through?: push?
                                         auth-token: tok)))
               (create-directory* libdir)
               (add-load-path! libdir)
               (let ((cg (make-compiler-graph
                          srcdir: srcdir
                          libdir: libdir
                          specs: mods
                          optimize: opt?
                          debug: dbg?
                          invoke-gsc?: #t
                          cas: cas)))
                 (when (pair? mods)
                   (compiler-graph-build! cg))
                 (when (pair? exes)
                   (create-directory* bindir)
                   (compiler-graph-build-exes! cg exes
                                               bindir: bindir
                                               optimized?: bopt?
                                               release?: rel?
                                               debug?: dbg?)))))
            ;; Fallback: custom dynamic build.ss or explicit `--no-cas`
            (else
             (run-process [build.ss "compile" build-options ...]
                          stdout-redirection: #f)))))))
    (else
     (let ((values pkg _) (pkg+tag pkg))
       (validate-pkg-name! pkg)
       (case (pkg-build-env-status pkg)
         ((built) (void)) ;; already built, do not rebuild.
         ((installing-dependencies building) (error "Circular dependency building" pkg))
         ((#f dependencies-installed)
          (let ((prev-status (pkg-build-env-status pkg))
                (built? #f))
            (pkg-build-env-status-set! pkg 'building)
            (unwind-protect
              (let* ((root (pkg-root-dir))
                     (path (pkg-path-in-root pkg root))
                     (_ (unless (file-exists? path)
                          (error "Cannot build unknown package" pkg)))
                     (build.ss (pkg-build-script pkg)))
                (when dependencies?
                  (for-each
                    (lambda (dep)
                      (let ((values dpkg _) (pkg+tag dep))
                        (pkg-build dpkg #t #f)))
                    (pgetq depend: (pkg-plist pkg) [])))
                (displayln "... build " pkg)
                (pkg-manifest! pkg)
                (run-process [build.ss "compile" build-options ...]
                             directory: path
                             coprocess: void
                             stdout-redirection: #f)
                (pkg-build-env-status-set! pkg 'built)
                (set! built? #t))
              (unless built?
                (pkg-build-env-status-set! pkg prev-status)))
            (when dependents?
              (for-each
                (lambda (p)
                  (unless (pkg-build-env-status p)
                    (pkg-build p #t #t)))
                (pkg-dependents pkg)))))))))))

(def (pkg-manifest! pkg)
  (let* (((values pkg _) (pkg+tag pkg))
         (_ (unless (equal? pkg ".") (validate-pkg-name! pkg)))
         (plist (pkg-plist pkg))
         (deps (pgetq depend: plist []))
         (seen (make-hash-table))
         (_ (hash-put! seen pkg #t))
         (deps
          (remove-duplicates
           (let recur ((rest deps) (result []))
             (match rest
               ([dep . rest]
                (let ((values dep _) (pkg+tag dep))
                  (if (hash-get seen dep)
                    (recur rest result)
                    (begin
                      (hash-put! seen dep #t)
                      ;; check for external package manager installed deps (eg Nix)
                      (if (file-exists? (pkg-plist-path dep))
                        (let* ((plist (pkg-plist dep))
                               (deps (pgetq depend: plist [])))
                          (recur rest (recur deps (cons dep result))))
                        ;; record external dep without crashing on missing transitive metadata
                        (recur rest (cons dep result)))))))
               (else result)))))
         (manifests
          (let lp ((rest deps) (result []))
            (match rest
              ([dep . rest]
               (let ((manifest-path (string-append (pkg-path-in-root dep) ".manifest")))
                 (if (file-exists? manifest-path)
                   (let ((manifest (call-with-input-file manifest-path read)))
                     (lp rest (if (list? manifest) (foldl cons result manifest) result)))
                   (lp rest result))))
              (else
               (remove-duplicates (reverse! result))))))
         (gerbil-version
          (cons "Gerbil" (gerbil-version-string)))
         (gambit-version
          (cons "Gambit" (system-version-string)))
         (write-version-manifest
          (lambda (manifest1 output)
            (pretty-print
             `(def version-manifest
                (quote
                 ,(remove-duplicates
                   (cons* manifest1 gerbil-version gambit-version manifests))))
             output)))
         (write-pkg-manifest
          (lambda (manifest1 output)
            (pretty-print
             (remove-duplicates (cons* manifest1 gerbil-version gambit-version manifests))
             output))))

    (if (equal? pkg ".")
      (let* ((version
              (if (file-exists? ".git")
                (run-process ["git" "describe" "--tags" "--always"]
                             coprocess: read-line)
                "unknown"))
             (manifest1
              (cons (path-strip-directory
                     (path-normalize (current-directory)))
                    version))
             (content (call-with-output-string (cut write-version-manifest manifest1 <>))))
        (pkg-write-file-if-changed! (path-expand "manifest.ss" (current-directory)) content))
      (let (pkg-path (pkg-path-in-root pkg))
        (when (file-exists? pkg-path)
          (let* ((version
                  (if (file-exists? (path-expand ".git" pkg-path))
                    (run-process ["git" "describe" "--tags" "--always"]
                                 directory: pkg-path
                                 coprocess: read-line)
                    "unknown"))
                 (manifest1
                  (cons pkg version))
                 (ver-content (call-with-output-string (cut write-version-manifest manifest1 <>)))
                 (pkg-content (call-with-output-string (cut write-pkg-manifest manifest1 <>))))
            (pkg-write-file-if-changed! (path-expand "manifest.ss" pkg-path) ver-content)
            (pkg-write-file-if-changed! (string-append pkg-path ".manifest") pkg-content)))))))

(def (pkg-clean pkg)
  (cond
   ((equal? pkg "all")
    (for-each pkg-clean (pkg-topo-sort (pkg-list))))
   ((equal? pkg ".")
    (displayln "... clean current package")
    (let (build.ss (path-expand "build.ss" (current-directory)))
      (run-process [build.ss "clean"]
                   stdout-redirection: #f)))
   (else
     (let* ((root (pkg-root-dir))
            (path (pkg-path-in-root pkg root))
            (_ (unless (file-exists? path)
                 (error "Cannot clean unknown package" pkg)))
            (build.ss (pkg-build-script pkg)))
       (displayln "... clean " pkg)
       (run-process [build.ss "clean"]
                    directory: path
                    coprocess: void
                    stdout-redirection: #f)))))

(def (pkg-list)
  (def root (pkg-root-dir))

  (def (walk yield dir pkgpath)
    (for-each
      (lambda (file)
        (let* ((path (path-expand file dir))
               (gerbil.pkg (path-expand "gerbil.pkg" path))
               (pkgpath
                (if (string-empty? pkgpath)
                  file
                  (string-append pkgpath "/" file))))
          (cond
           ((file-exists? gerbil.pkg)
            (yield pkgpath))
           ((file-directory? path)
            (walk yield path pkgpath)))))
    (directory-files dir)))

  (for/collect (pkg (cut walk <> root "")) pkg))

(def (pkg-retag)
  (let* ((root (pkg-root-dir))
         (dirs (filter (lambda (file) (file-directory? (path-expand file root)))
                       (directory-files root))))
    (displayln "... tagging packages")
    (force-output)
    (run-process/batch
      [(path-expand "~~bin/gxtags") "--" dirs ...]
      directory: root)))

;; package directory search
(def (pkg-search keywords dir as-list?)
  (def (search lst)
    (def (try-match kw)
      (let (rx (pregexp (string-append "(?i:" kw ")")))
        (lambda (pkg desc)
          (or (pregexp-match rx pkg) (pregexp-match rx desc)))))

    (def matching
      (map try-match keywords))

    (let lp ((rest lst) (result []))
      (match rest
        ([hd . rest]
         (match hd
           ([pkg . plist]
            (let ((description (pgetq description: plist)))
              (if (andmap (lambda (matches?) (matches? pkg (if (string? description) description "")))
                          matching)
                (lp rest (cons (cons pkg description) result))
                (lp rest result))))
           (else
            (lp rest result))))
        (else
         (reverse result)))))

  (def (display-pkgs alst)
    (if as-list?
      (pretty-print alst)
      (for ([pkg . desc] alst)
        (displayln pkg ": " desc))))

  (let (alst (if dir (pkg-directory-list dir) (pkg-directory-list-all)))
    (let (matches (search alst))
      (display-pkgs matches))))

(def +mighty-gerbils-pkg-directory+
  "git.cons.io/mighty-gerbils/gerbil-directory")

(def (pkg-directory-url dir)
  (cond
   ((string-prefix? "https://" dir)
    dir)
   ((string-prefix? "git.cons.io/" dir)
    (string-append "https://" dir "/raw/branch/main/package-list"))
   ((string-prefix? "github.com/" dir)
    (let (repo (substring dir (string-index dir #\/) (string-length dir)))
      (string-append "https://raw.githubusercontent.com" repo "/main/package-list")))
   (else
    (error "bad directory" dir))))

(def (pkg-directory-user-dirs-path)
  (path-expand "pkg/directory-list" (path-expand "~/.gerbil")))

(def (pkg-directory-local-dirs-path)
  (path-expand "pkg/directory-list" (gerbil-path)))

(def (pkg-directory-dirs)
  (let* ((user-dir (pkg-directory-user-dirs-path))
         (local-dir (pkg-directory-local-dirs-path))
         (user-dirs
          (if (file-exists? user-dir)
            (call-with-input-file user-dir read)
            [])))
    (remove-duplicates
     (cond
      ((equal? user-dir local-dir)
       user-dirs)
      ((file-exists? local-dir)
       (append (call-with-input-file local-dir read)
               user-dirs))
      (else
       user-dirs)))))

(def (pkg-directory-user-dirs (get-path pkg-directory-user-dirs-path))
  (let (dir (get-path))
    (if (file-exists? dir)
      (call-with-input-file dir read)
      [])))

(def (pkg-directory-local-dirs)
  (pkg-directory-user-dirs pkg-directory-local-dirs-path))

(def (pkg-directory-dirs-add add-dirs global?)
  (let* ((current
          (if global?
            (pkg-directory-user-dirs)
            (pkg-directory-local-dirs)))
         (new
          (let lp ((rest add-dirs) (new []))
            (match rest
              ([dir . rest]
               (if (or (member dir current)
                       (member dir new))
                 (lp rest new)
                 (lp rest (cons dir new))))
              (else
               (remove-duplicates
                (append current (reverse new))))))))
    (let (out-path (if global?
                     (pkg-directory-user-dirs-path)
                     (pkg-directory-local-dirs-path)))
      (create-directory* (path-directory out-path))
      (call-with-output-file out-path
        (cut write new <>)))))

(def (pkg-directory-dirs-remove remove-dirs global?)
  (let* ((current
          (if global?
            (pkg-directory-user-dirs)
            (pkg-directory-local-dirs)))
         (new
          (let lp ((rest current) (new []))
            (match rest
              ([dir . rest]
               (if (member dir remove-dirs)
                 (lp rest new)
                 (lp rest (cons dir new))))
              (else
               (reverse new))))))
    (let (out-path (if global?
                     (pkg-directory-user-dirs-path)
                     (pkg-directory-local-dirs-path)))
      (create-directory* (path-directory out-path))
      (call-with-output-file out-path
        (cut write new <>)))))

(def (pkg-directory-urls)
  (let* ((default-dirs [+mighty-gerbils-pkg-directory+])
         (other-dirs (pkg-directory-dirs))
         (all-dirs (remove-duplicates (append default-dirs other-dirs))))
    (map pkg-directory-url all-dirs)))

;; HTTP is needed only for directory search. Use the ordinary Gerbil
;; importer so build, clean, and dependency installation do not initialize it.
(def (pkg-directory-http)
  (parameterize ((current-expander-context (make-top-context)))
    (eval-syntax '(import :std/net/request))
    (apply values
      (map eval-syntax '(http-get request-status request-status-text request-url request-text request-close)))))

(def (read-pkg-directory-list text)
  (let ((val (call-with-input-string
              text
              (lambda (p)
                (input-port-readtable-set!
                 p
                 (readtable-sharing-allowed?-set (input-port-readtable p) #f))
                (read p)))))
    (if (list? val)
      val
      (error "Expected list in package directory response" val))))

(def (pkg-directory-list-all)
  (defvalues (http-get request-status request-status-text request-url request-text request-close)
    (pkg-directory-http))
  (remove-duplicates
   (for/fold (result []) (url (pkg-directory-urls))
     (let (req (with-catch
                (lambda (exn)
                  (displayln/err "*** WARNING error retrieving packages from " url
                                 ": " (or (error-message exn) "(unknown error)"))
                  #f)
                (cut http-get url)))
       (unwind-protect
         (if (and req (fx= (request-status req) 200))
           (let (pkgs (with-catch
                       (lambda (exn)
                         (displayln/err "*** WARNING error retrieving packages from "
                                        (request-url req)
                                        ": " (or (error-message exn) "(unknown error)"))
                         [])
                       (lambda () (read-pkg-directory-list (request-text req)))))
             (append result pkgs))
           (begin
             (when req
               (displayln/err "error retrieving packages from " url
                              ": " (request-status-text req)))
             result))
         (when req
           (ignore-errors (request-close req))))))))

(def (pkg-directory-list dir)
  (defvalues (http-get request-status request-status-text _request-url request-text request-close)
    (pkg-directory-http))
  (let* ((url (pkg-directory-url dir))
         (req (http-get url)))
    (unwind-protect
      (if (fx= (request-status req) 200)
        (read-pkg-directory-list (request-text req))
        (error "error retrieving packages" url (request-status-text req)))
      (ignore-errors (request-close req)))))

;; package directory management
(def (pkg-directory-manage dirs add? remove? global?)
  (cond
   ((null? dirs)
    (if (or add? remove?)
      (error "no directory specified")
      (let (user-dirs (pkg-directory-dirs))
        (for (dir user-dirs)
          (let (url (pkg-directory-url dir))
            (if (equal? dir url)
              (displayln dir)
              (displayln dir " -> " url)))))))
   ((and add? remove?)
    (error "do you want to add or remove"))
   (add?
    (pkg-directory-dirs-add dirs global?))
   (remove?
    (pkg-directory-dirs-remove dirs global?))
   (else
    (for (dir dirs)
      (pretty-print (pkg-directory-list dir))))))

;; package dependency management
(def (pkg-deps-manage deps add? install? update? remove?)
  (let* ((plist (pkg-plist "."))
         (current-deps (pgetq depend: plist [])))

    (def (add-dep! dep)
      (let ((values xpkg _) (pkg+tag dep))
        (let lp ((rest current-deps))
          (match rest
            ([hd . tl]
             (let ((values dpkg _) (pkg+tag hd))
               (if (equal? xpkg dpkg)
                 (set! (car rest) dep)
                 (lp tl))))
            (else
             (set! current-deps (append current-deps [dep])))))))

    (def (remove-dep! dep)
      (let ((values xpkg _) (pkg+tag dep))
        (set! current-deps
          (filter (lambda (hd)
                    (let ((values dpkg _) (pkg+tag hd))
                      (not (equal? dpkg xpkg))))
                  current-deps))))

    (def (write-deps!)
      (let (hd (member depend: plist))
        (if hd
          (set! (car (cdr hd)) current-deps)
          (set! plist (append plist [depend: current-deps]))))
      (call-with-output-file (path-expand "gerbil.pkg" (current-directory))
        (cut pretty-print plist <>)))

    (with-pkg-build-env
     (if (null? deps)
       (cond
        (add? (error "nothing to add"))
        (remove? (error "nothing to remove"))
        (install?
         (install-pkgs current-deps #t))
        (update?
         (update-pkgs current-deps #t))
        (else
         (for-each displayln current-deps)))
       (cond
        ((and add? remove?)
         (error "cannot both add and remove"))
        ((and remove? install?)
         (error "cannot both remove and install"))
        ((and add? update?)
         (error "cannot both add and update"))
        (add?
         (for (dep deps)
           (add-dep! dep))
         (write-deps!)
         (when install?
           (install-pkgs deps #t)))
        (update?
         (update-pkgs deps #t))
        (remove?
         (for (dep deps)
           (remove-dep! dep))
         (write-deps!))
        (else
         (error "unspecified action; use --add, --update or --remove")))))))

;;; internal
(def +pkg-plist-mx+
  (make-mutex 'gxpkg/plist))
(def +pkg-plist+
  (make-hash-table))

(def (pkg-plist-invalidate! pkg)
  (with-lock +pkg-plist-mx+
    (lambda () (hash-remove! +pkg-plist+ pkg))))

(def (pkg-plist pkg)
  (cond
   ((equal? pkg ".")
    (let* ((gerbil.pkg (path-expand "gerbil.pkg" (current-directory)))
           (plist (call-with-input-file gerbil.pkg read)))
      (if (eof-object? plist) [] plist)))
   ((with-lock +pkg-plist-mx+ (lambda () (hash-get +pkg-plist+ pkg))))
   (else
    (let* ((gerbil.pkg (pkg-plist-path pkg))
           (_ (unless (file-exists? gerbil.pkg)
                (error "bad package; missing gerbil.pkg" pkg)))
           (plist (call-with-input-file gerbil.pkg read))
           (plist (if (eof-object? plist) [] plist)))
      (with-lock +pkg-plist-mx+ (lambda () (hash-put! +pkg-plist+ pkg plist)))
      plist))))

(def (pkg-plist-path pkg)
  (let* ((root (pkg-root-dir))
         (path (pkg-path-in-root pkg root)))
    (path-expand "gerbil.pkg" path)))

(def (pkg-build-script pkg)
  (let* ((root (pkg-root-dir))
         (path (pkg-path-in-root pkg root))
         (plist (pkg-plist pkg))
         (build (pgetq build: plist))
         (_ (when (and build (or (not (string? build)) (string-index build #\nul)))
              (error "bad package; invalid build script" pkg build)))
         (build.ss (path-expand (or build "build.ss") path)))
    (unless (path-within-dir? path build.ss)
      (error "bad package; build script escapes package directory" pkg build.ss))
    (unless (file-exists? build.ss)
      (error "bad package; missing build script" pkg build.ss))
    (path-normalize build.ss)))

(def (pkg-dependents pkg (pkgs (pkg-list)))
  (let ((values pkg _) (pkg+tag pkg))
    (def (dependent xpkg)
      (let* ((plist (pkg-plist xpkg))
             (deps (pgetq depend: plist [])))
        (let lp ((rest deps) (dpkgs []))
          (match rest
            ([hd . rest]
             (let ((values dpkg _) (pkg+tag hd))
               (lp rest (cons dpkg dpkgs))))
            (else
             (and (member pkg dpkgs)
                  (let ((values xpkg _) (pkg+tag xpkg))
                    xpkg)))))))
    (filter-map dependent pkgs)))

(def (pkg-dependents* pkg (pkgs (pkg-list)))
  (let* (((values pkg _) (pkg+tag pkg))
         (rdeps (pkg-reverse-deps-table pkgs))
         (seen (make-hash-table)))
    (let lp ((rest (hash-ref rdeps pkg [])) (r []))
      (match rest
        ([p . rest]
         (if (hash-get seen p)
           (lp rest r)
           (begin
             (hash-put! seen p #t)
             (lp (foldl cons rest (hash-ref rdeps p []))
                 (cons p r)))))
        (else r)))))

(def (file-directory? path)
  (eq? (file-type path) 'directory))

(def (file-symbolic-link? path)
  (eq? (file-info-type (file-info path #f))
       'symbolic-link))

(def (displayln/err . args)
  (parameterize ((current-output-port (current-error-port)))
    (apply displayln args)))


(def (remove-duplicates lst)
  (def seen (make-hash-table))
  (let lp ((rest lst) (result []))
    (match rest
      ([hd . rest]
       (if (hash-get seen hd)
         (lp rest result)
         (begin
           (hash-put! seen hd #t)
           (lp rest (cons hd result)))))
      (else
       (reverse! result)))))

(def (git-clone-url pkg)
  (cond
   ((or (string-prefix? "file://" pkg)
        (string-prefix? "https://" pkg)
        (string-prefix? "http://" pkg))
    pkg)
   ((string-prefix? "local/" pkg)
    (let ((local-path (substring pkg 5 (string-length pkg))))
      (if (file-exists? local-path)
        (string-append "file://" local-path)
        (string-append "https://" pkg ".git"))))
   ((getenv "GERBIL_PKG_GIT_USER" #f)
    (let ((split-at (string-index pkg #\/)))
      (unless split-at
        (error "Invalid package name for git SSH URL; missing '/'" pkg))
      (let ((base (substring pkg 0 split-at))
            (repo  (substring pkg (1+ split-at) (string-length pkg))))
        (string-append "git@" base ":" repo ".git"))))
   (else
    (string-append "https://" pkg ".git"))))

(def (path-normalize* (path : :string)) => :string
  (def (strip-slash s)
    (let ((len (string-length s)))
      (if (and (fx> len 1) (eqv? (string-ref s (fx1- len)) #\/))
        (substring s 0 (fx1- len))
        s)))
  (let loop ((cur (strip-slash (path-expand path))) (tail []))
    (if (file-exists? cur)
      (let ((base (strip-slash (path-normalize cur))))
        (let join ((acc base) (rest tail))
          (if (null? rest)
            acc
            (join (path-expand (car rest) acc) (cdr rest)))))
      (let ((parent (strip-slash (path-directory cur)))
            (leaf (path-strip-directory cur)))
        (if (or (string=? parent cur) (string-empty? leaf))
          (strip-slash (path-normalize cur #t))
          (loop parent (cons leaf tail)))))))

;;; templates
(def gerbil.pkg-template #<<END
(package: ${package})

END
)

(def main.ss-template #<<END
;;; -*- Gerbil -*-
(import :std/error
        :std/sugar
        :std/cli/getopt
        ./lib)
(export main)

;; build manifest; generated during the build
;; defines version-manifest which you can use for exact versioning
(include "../manifest.ss")

(def (main . args)
  (call-with-getopt ${name}-main args
    program: "${name}"
    help: "A one line description of your program"
    ;; commands/options/flags for your program; see :std/cli/getopt
    ;; ...
    ))

(def* ${name}-main
  ((opt)
   (${name}-main/options opt))
  ((cmd opt)
   (${name}-main/command cmd opt)))

;;; Implement this if your CLI doesn't have commands
(def (${name}-main/options opt)
  (error "Implement me!"))

;;; Implement this if your CLI has commands
(def (${name}-main/command cmd opt)
  (error "Implement me!"))

END
)

(def lib.ss-template #<<END
;;; -*- Gerbil -*-
(import :std/error
        :std/sugar)
(export #t)

;;; Your library support code
;;; ...

END
)

(def Makefile-template #<<END
ARCH := \$(shell uname -m)
DOCKER_IMAGE := "gerbil/gerbilxx:\$(ARCH)"
default: linux-static

build-release:
	/opt/gerbil/bin/gxpkg deps -i
	/opt/gerbil/bin/gxpkg build --release

linux-static:
	docker run -it \\
	-e USER=\$(USER) \\
	-e GERBIL_PATH=/src/.gerbil \\
	-v \$(PWD):/src:z \\
	\$(DOCKER_IMAGE) \\
	make -C /src/ build-release

install:
	mv .gerbil/bin/${name} /usr/local/bin/${name}

clean:
	gerbil clean
	gerbil clean all

END
)

(def build.ss-template #<<END
#!/usr/bin/env gxi
;;; -*- Gerbil -*-
(import :std/build-script)

(defbuild-script
  '("${name}/lib"
    (exe: "${name}/main" bin: "${name}")))

END
)

(def gitignore-template #<<END
*~
build-deps
/manifest.ss
.gerbil

END
)
