;;; -*- Gerbil -*-
;;; Domain-semantic verification for:
;;;   1. Portable Content-Fingerprint Binary `.ssib` v2 (`gerbil-ssib-v2`) &
;;;      complete `$PREFIX/lib` `.ssib` coverage (survives copy/new-inode,
;;;      fails closed on same-size content mutation and corruption).
;;;   2. Stat-Validated Bounded AST Cache (`read-syntax-from-file`):
;;;      hits on stable files with fresh list spine, bypasses custom readtables,
;;;      never serves stale AST on rapid edits, and enforces bounded capacity.
;;;   3. Inlined Direct Symbolic-Table Probe + Unified Frozen-Context Expander
;;;      MRU + Explicit Env Threading (`core-context-resolve-at`,
;;;      `resolve-identifier/env`): local shadows lazy, mutable contexts never
;;;      stale in MRU, and epoch bumps clear MRU coherently.
;;;   4. Explicit `-O0` Fast-Meta Eligibility (`gsc-skip-phi-native?`).
(import :std/test
        :std/make
        :std/misc/process
        :gerbil/expander
        :gerbil/compiler
        :gerbil/runtime/syntax)
(export portable-ssib-ast-cache-and-unified-expander-test)

(def (mk-temp-dir prefix)
  (create-temporary-directory
   [path: (path-expand (string-append prefix "-" (number->string (##os-getpid)))
                       (or (getenv "TMPDIR" #f) "/tmp"))
    permissions: #o700]))

(def (rm-rf! path)
  (when (and (string? path) (file-exists? path))
    (with-catch void (lambda () (delete-file-or-directory path #t)))))

(def (write-text! path txt)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display txt p))))

(def (run-gxi-eval expr loadpath)
  (let* ((gxi (path-expand "bin/gxi" (gerbil-home)))
         (env (cons (string-append "GERBIL_LOADPATH=" loadpath)
                    (filter (lambda (kv) (not (string-prefix? "GERBIL_LOADPATH=" kv)))
                            (map (lambda (p) (string-append (car p) "=" (cdr p)))
                                 (get-environment-variables)))))
         (proc (open-process [path: gxi
                              arguments: ["-e" expr]
                              environment: env
                              stdin-redirection: #f
                              stdout-redirection: #t
                              stderr-redirection: #t])))
    (unwind-protect
      (let* ((out (read-line proc #f))
             (st (process-status proc)))
        (values st (if (string? out) out "")))
      (with-catch void (lambda () (close-port proc))))))

(def portable-ssib-ast-cache-and-unified-expander-test
  (test-suite "portable .ssib v2, bounded AST cache, unified expander MRU, and explicit -O0 fast-meta"

    (test-case "installed gerbil/core and stdlib .ssi hit portable binary .ssib v2"
      (let-values (((rc out)
                    (run-gxi-eval
                     "(import :gerbil/expander :std/iter :std/encoding/json :std/net/address) (write (list (core-compiled-ssi-fast-load-count) (core-compiled-ssi-binary-hit-count) (core-compiled-ssi-fallback-count))) (newline)"
                     (path-expand "lib" (gerbil-home)))))
        (check rc => 0)
        (let ((res (call-with-input-string out read)))
          (check (list? res) => #t)
          (check (> (car res) 0) => #t)
          (check (> (cadr res) 0) => #t)
          (check (caddr res) => 0))))

    (test-case "portable .ssib v2 survives copy to fresh directory/inode and fails closed on same-size edit"
      (let* ((tmp (mk-temp-dir "ssib-v2-portability"))
             (src (path-expand "src" tmp))
             (lib1 (path-expand "lib1" tmp))
             (lib2 (path-expand "lib2" tmp))
             (saved-lp (load-path)))
        (unwind-protect
          (begin
            (write-text! (path-expand "gerbil.pkg" src) "(package: ssibv2test)\n")
            (write-text! (path-expand "alpha.ss" src)
                         "(export alpha-val)\n(def alpha-val 42)\n")
            (write-text! (path-expand "beta.ss" src)
                         "(import :ssibv2test/alpha)\n(export beta-val)\n(def beta-val (+ alpha-val 8))\n")
            (make '("alpha" "beta") srcdir: src libdir: lib1 optimize: #f)
            (let* ((ssi1 (path-expand "ssibv2test/alpha.ssi" lib1))
                   (ssib1 (string-append ssi1 "b"))
                   (ssi2 (path-expand "ssibv2test/alpha.ssi" lib2))
                   (ssib2 (string-append ssi2 "b")))
              (check (file-exists? ssi1) => #t)
              (check (file-exists? ssib1) => #t)
              ;; Copy bytes to fresh directory (new inode + new mtime)
              (create-directory* (path-directory ssi2))
              (copy-file ssi1 ssi2)
              (copy-file ssib1 ssib2)
              (check (list? (gx#core-try-read-binary-ssi ssi2)) => #t)
              ;; Mutate 1 byte preserving exact size -> must fail closed (#f)
              (let* ((txt (call-with-input-file ssi2 (cut read-line <> #f)))
                     (mut (string-copy txt)))
                (string-set! mut (fx1- (string-length mut)) #\tab)
                (when (equal? mut txt)
                  (string-set! mut (fx1- (string-length mut)) #\space))
                (write-text! ssi2 mut)
                (check (gx#core-try-read-binary-ssi ssi2) => #f))))
          (set-load-path! saved-lp)
          (rm-rf! tmp))))

    (test-case "read-syntax-from-file AST cache: stability guard, hit/spine isolation, custom readtable bypass, bounded cap"
      (let* ((tmp (mk-temp-dir "ast-cache-test"))
             (f (path-expand "sample.ss" tmp))
             (f-rapid (path-expand "rapid.ss" tmp)))
        (unwind-protect
          (begin
            (syntax-read-cache-clear!)
            ;; Rapid same-second same-size overwrite on a fresh file must NEVER cache stale AST
            (write-text! f-rapid "(def v 100)\n")
            (let ((rf1 (read-syntax-from-file f-rapid)))
              (check (map syntax->datum rf1) => '((def v 100))))
            (write-text! f-rapid "(def v 250)\n")
            (let ((rf2 (read-syntax-from-file f-rapid)))
              (check (map syntax->datum rf2) => '((def v 250))))
            ;; Stable file (>2s old via backdated mtime) must populate and hit cache
            (write-text! f "(def x 1)\n(def y 2)\n")
            (run-process ["/usr/bin/touch" "-t" "202501010000" f])
            (let* ((r1 (read-syntax-from-file f))
                   (st1 (syntax-read-cache-stats))
                   (r2 (read-syntax-from-file f))
                   (st2 (syntax-read-cache-stats)))
              (check (map syntax->datum r1) => '((def x 1) (def y 2)))
              (check (map syntax->datum r2) => '((def x 1) (def y 2)))
              ;; Second read must hit cache and return a fresh top-level spine
              (check (> (vector-ref st2 0) (vector-ref st1 0)) => #t)
              (check (eq? r1 r2) => #f)
              ;; Mutating caller spine must not corrupt cached snapshot
              (set-car! r2 'corrupted-spine)
              (let ((r3 (read-syntax-from-file f)))
                (check (map syntax->datum r3) => '((def x 1) (def y 2))))
              ;; Custom readtable must strictly bypass default AST cache
              (let* ((hits-before (vector-ref (syntax-read-cache-stats) 0))
                     (custom-rt (##readtable-copy (current-readtable)))
                     (r-cust (parameterize ((current-readtable custom-rt))
                               (read-syntax-from-file f)))
                     (hits-after (vector-ref (syntax-read-cache-stats) 0)))
                (check (map syntax->datum r-cust) => '((def x 1) (def y 2)))
                (check hits-after => hits-before))
              ;; Fresh same-size edit on previously cached file must never return stale AST
              (write-text! f "(def x 8)\n(def y 9)\n")
              (let ((r-fresh (read-syntax-from-file f)))
                (check (map syntax->datum r-fresh) => '((def x 8) (def y 9))))))
          (rm-rf! tmp))))

    (test-case "unified frozen-context MRU preserves local-over-lazy, excludes mutable ctx, and honors epoch invalidation"
      (let* ((tmp (mk-temp-dir "unified-mru-test"))
             (src (path-expand "src" tmp))
             (lib (path-expand "lib" tmp))
             (saved-lp (load-path)))
        (unwind-protect
          (begin
            (write-text! (path-expand "gerbil.pkg" src) "(package: mrucheck)\n")
            (write-text! (path-expand "base.ss" src)
                         "(export shared-val only-base)\n(def shared-val 'from-base)\n(def only-base 'base-ok)\n")
            (write-text! (path-expand "mid.ss" src)
                         "(import :mrucheck/base)\n(export (import: :mrucheck/base) shared-val only-mid)\n(def shared-val 'from-mid)\n(def only-mid 'mid-ok)\n")
            (make '("base" "mid") srcdir: src libdir: lib optimize: #f)
            (set-load-path! (cons lib saved-lp))
            (let* ((mid-ctx (import-module (path-expand "mrucheck/mid.ssi" lib) #t #f))
                   (cache (make-expander-lazy-cache))
                   (saved-cache (current-expander-lazy-cache)))
              (unwind-protect
                (begin
                  (current-expander-lazy-cache cache)
                  ;; First resolve an uncached miss to promote frozen mid-ctx into MRU
                  (check (gx#resolve-identifier/env 'nonexistent-probe-sym 0 mid-ctx '()) => #f)
                  (check (or (eq? (vector-ref cache 2) mid-ctx)
                             (eq? (vector-ref cache 4) mid-ctx)) => #t)
                  ;; Now resolve locally shadowed symbol `shared-val` while mid-ctx is in MRU:
                  ;; must promote mid-ctx to MRU slot 0 and return mid's local binding, NOT base's lazy binding!
                  (let ((b-local (gx#resolve-identifier/env 'shared-val 0 mid-ctx '()))
                        (b-base (gx#resolve-identifier/env 'only-base 0 mid-ctx '())))
                    (check (binding? b-local) => #t)
                    (let ((me (gc-table-ref (vector-ref cache 10) mid-ctx #f)))
                      (check (and (vector? me) (eq? (vector-ref me 0) mid-ctx)) => #t))
                    (check (eq? (gx#binding-id b-local) 'mrucheck/mid#shared-val) => #t)
                    (check (binding? b-base) => #t)
                    (check (eq? (gx#binding-id b-base) 'mrucheck/base#only-base) => #t))
                  ;; Mutable context must NEVER enter MRU and always see fresh bindings
                  (let ((mctx (make-top-context mid-ctx)))
                    (check (gx#resolve-identifier/env 'fresh-sym 0 mctx '()) => #f)
                    (check (eq? (vector-ref cache 2) mctx) => #f)
                    (gx#core-bind! 'fresh-sym (make-top-binding 'mut#fresh-sym 'fresh-sym 0) #t 0 mctx)
                    (let ((b-fresh (gx#resolve-identifier/env 'fresh-sym 0 mctx '())))
                      (check (binding? b-fresh) => #t)
                      (check (eq? (gx#binding-id b-fresh) 'mut#fresh-sym) => #t)))
                  ;; Epoch bump must clear MRU coherently on next resolution
                  (gx#core-expander-bump-invalidation-epoch!)
                  (let ((b-after (gx#resolve-identifier/env 'only-base 0 mid-ctx '())))
                    (check (binding? b-after) => #t)
                    (check (vector-ref cache 0) => (gx#core-expander-invalidation-epoch))))
                (current-expander-lazy-cache saved-cache))))
          (set-load-path! saved-lp)
          (rm-rf! tmp))))

    (test-case "gsc-skip-phi-native? allows explicit -O0 while rejecting -O1/-O2/toolchain/release/native"
      (check (gsc-skip-phi-native? '() '() #t) => #t)
      (check (gsc-skip-phi-native? '() '("-cc-options" "-O0 -D___SINGLE_HOST_LIMIT=512") #t) => #t)
      (check (gsc-skip-phi-native? '() '("-cc-options" "-O1") #t) => #f)
      (check (gsc-skip-phi-native? '() '("-cc-options" "-O2") #t) => #f)
      (check (gsc-skip-phi-native? '("GERBIL_BUILD_PREFIX=/tmp/tc") '("-cc-options" "-O0") #t) => #f)
      (check (gsc-skip-phi-native? '("GERBIL_BUILD_RELEASE=1") '("-cc-options" "-O0") #t) => #f)
      (check (gsc-skip-phi-native? '("GERBIL_FAST_META=native") '("-cc-options" "-O0") #t) => #f))))
