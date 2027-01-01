;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler compilation methods
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-key? hash-keys hash-put! hash-ref hash-remove!)
        (only-in "../core/expander" target-uses-portable-fixnums?)
        "../expander"
        "../runtime/error"
        "base"
        "compile"
        "js"
        "optimize-base"
        "optimize")
(export compile-module compile-exe
        compile-module-source source-build-outputs source-build-native-jobs
        execute-native-compile-job! queue-native-compile-job!
        compile-dependency-graph dependency-graph-modules call-with-compilation-target user-libdir
        (struct-out ModuleDependencies)
        module-build-dependencies syntactic-module-build-dependencies
        call-with-syntactic-dependency-session
        module-dependencies->datum datum->module-dependencies
        replace-output-file remove-output-file
        module-source-file? module-source-changed? module-stale-source module-file-id
        gambit-c-compiler preserve-dyld-command
        current-compile-dynamic-cas-hook
        current-compile-static-cas-hook
        current-compile-exe-link-cas-hook)

(extern namespace: #f gerbil-path __current-load-path) ;; needed until bootstrap re-generated

(def default-gerbil-gsc
  (path-expand "gsc" (path-expand "bin" (path-expand "~~"))))
(def default-gerbil-ar "ar")

(def +driver-mutex+ (make-mutex 'compiler/driver))
(defrules with-driver-mutex ()
  ((_ expr)
   (with-lock +driver-mutex+ (lambda () expr))))

(def (compile-timestamp)
  (inexact->exact (floor (time->seconds (current-time)))))

(def (compile-timestamp-nanos)
  (time->seconds (current-time)))

(def scheme-file-settings '(permissions: #o644 char-encoding: UTF-8 eol-encoding: lf))

(def current-compile-output-collector (make-parameter #f))
(def current-compile-native-job-collector (make-parameter #f))
(def current-compile-dynamic-cas-hook (make-parameter #f))
(def current-compile-static-cas-hook (make-parameter #f))
(def current-compile-exe-link-cas-hook (make-parameter #f))

(def +lazy-driver-cas-hooks+ #f)

(def +driver-cas-o1-files+
  '("std/make/cas~0.o1"
    "std/make/cas/toolchain~0.o1"
    "std/make/cas/store~0.o1"
    "std/make/cas/stat-index~0.o1"
    "std/make/cas/sharding~0.o1"
    "std/make/cas/projection~0.o1"))

(def (__cas-driver-enabled?)
  => :boolean
  (let (v (getenv "GERBIL_CAS" #f))
    (not (and v
              (member (list->string (map char-downcase (string->list v)))
                      '("0" "false" "no" "off"))))))

(def (__compiled-std-cas-dir)
  (let (roots (cons (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
                    (load-path)))
    (let lp ((rs roots :- List))
      (if (null? rs)
        #f
        (let (dir (car rs))
          (if (and (string? dir)
                   (or (file-exists? (path-expand "std/make/cas.scm" dir))
                       (file-exists? (path-expand "std/make/cas.o1" dir)))
                   (andmap (lambda (rel) (file-exists? (path-expand rel dir)))
                           +driver-cas-o1-files+))
            dir
            (lp (cdr rs))))))))

(def (__driver-cas-runtime-proc (sym : :symbol))
  (let (val (##global-var-ref (##make-global-var sym)))
    (if (and (not (##unbound? val)) (procedure? val))
      val
      (error "unbound CAS driver procedure" sym))))

(def (__resolve-driver-cas-hooks)
  (cond
   ((not (__cas-driver-enabled?)) #f)
   ((vector? +lazy-driver-cas-hooks+) +lazy-driver-cas-hooks+)
   ((eq? +lazy-driver-cas-hooks+ 'unavailable) #f)
   (else
    (let (cas-dir (__compiled-std-cas-dir))
      (and cas-dir
           (with-driver-mutex
             (cond
              ((vector? +lazy-driver-cas-hooks+) +lazy-driver-cas-hooks+)
              ((eq? +lazy-driver-cas-hooks+ 'unavailable) #f)
              (else
               (with-catch
                (lambda (_)
                  (set! +lazy-driver-cas-hooks+ 'unavailable)
                  #f)
                (lambda ()
                  (unless (member cas-dir (load-path))
                    (add-load-path! cas-dir))
                  (load-module "std/make/cas")
                  (let (hooks (vector (__driver-cas-runtime-proc 'std/make/cas#cas-driver-compile-dynamic-o1!)
                                      (__driver-cas-runtime-proc 'std/make/cas#cas-driver-compile-static-module!)
                                      (__driver-cas-runtime-proc 'std/make/cas#cas-driver-link-executable!)))
                    (set! +lazy-driver-cas-hooks+ hooks)
                    hooks)))))))))))

(def (__driver-cas-dyn-hook)
  (or (current-compile-dynamic-cas-hook)
      (let (v (__resolve-driver-cas-hooks))
        (and (vector? v) (vector-ref v 0)))))

(def (__driver-cas-static-hook)
  (or (current-compile-static-cas-hook)
      (let (v (__resolve-driver-cas-hooks))
        (and (vector? v) (vector-ref v 1)))))

(def (__driver-cas-exe-link-hook)
  (or (current-compile-exe-link-cas-hook)
      (let (v (__resolve-driver-cas-hooks))
        (and (vector? v) (vector-ref v 2)))))

(def (collect-compile-output! path)
  (when (current-compile-output-collector)
    ((current-compile-output-collector) path)))

;; Another compiler of the same module can remove the file first.
(def (remove-output-file (path : :string))
  => :void
  (with-catch
   (lambda (exn)
     (unless (no-such-file-or-directory-exception? exn)
       (raise exn)))
   (cut delete-file path))
  (void))

;; Publish a complete file by renaming one from a private directory beside it.
;; Readers never see a partial file, a failure keeps the old one, and a link at
;; the path is replaced, not written through. Each file is replaced on its own:
;; the outputs of a module aren't published together.
(def (replace-output-file (path : :string) (write-file : :procedure))
  => :void
  (let* ((dir (create-temporary-directory
               [path: (string-append (path-directory path) ".gxc-" (number->string (##os-getpid)))
                permissions: #o700]))
         (tmp (path-expand "output" dir)))
    (unwind-protect
      (begin
        (write-file tmp)
        (rename-file tmp path #t))
      (begin
        (remove-output-file tmp)
        (delete-directory dir))))
  (void))

(def (with-output-to-scheme-file path fun)
  (replace-output-file path
    (lambda (tmp) (with-output-to-file [path: tmp . scheme-file-settings] fun)))
  (collect-compile-output! path))

;; gambit doesn't implement copy-file in js
(def (copy-scheme-file from to)
  (cond-expand
    (,(compilation-target? C)
     (copy-file from to))
    (,(compilation-target? js)
     (let (text (call-with-input-file [path: from char-encoding: 'UTF-8] (cut read-line <> #f)))
       (with-output-to-file [path: to . scheme-file-settings] (cut display text))))
    (else
     (syntax-error "unsupported compilation target"))))

;; Only names cross the process boundary; no expansion contexts survive discovery.
;; The files are those that macros read, apart from the source: a change of one is a change of the module.
(defstruct ModuleDependencies ((id :- :symbol) (imports :- List) (files :- List)) final: #t)

(def (module-file-id (id : :symbol))
  => :symbol
  (let (name (symbol->string id))
    (cond
     ((string-index name #\~)
      => (lambda (ix) (make-symbol (substring name 0 ix))))
     (else id))))

(def dependency-source-contents (make-hash-table-eq weak-keys: #t))

;; Walk a file's imports, including those of its nested and phased modules.
(def (for-each-module-dependency ctx proc)
  (let ((id (module-file-id (expander-context-id ctx))) (seen (make-hash-table-eq)))
    (def (visit-module mod)
      (unless (hash-get seen mod)
        (hash-put! seen mod #t)
        (alet (prelude (core-context-prelude mod))
          (visit prelude))
        (for-each visit (module-context-import mod))
        (for-each visit-module (module-context-submodules mod))))
    (def (visit in)
      (cond
       ((or (module-context? in) (prelude-context? in))
        (alet (dependency (expander-context-id in))
          (let (owner (module-file-id dependency))
            (if (eq? owner id)
              (when (module-context? in)
                (visit-module in))
              (proc owner in)))))
       ((module-import? in) (visit (module-import-source in)))
       ((module-export? in) (visit (module-export-context in)))
       ((import-set? in) (visit (import-set-source in)))
       (else (raise-compile-error "unexpected module import" in))))
    (visit-module ctx)))

;; Scheme library manifests participate in the same build graph as .ss
;; modules. Raw .scm inputs can also be foreign compilation units.
(def (module-source-file? (path : :string))
  => :boolean
  (let (ext (path-extension path))
    (or (equal? ext ".ss") (equal? ext ".sld"))))

;; Associate the first observation with this expansion. Keep it on a mismatch
;; so that retrying with the same stale context still detects the edit.
(def (module-source-changed? ctx (file : :string))
  => :boolean
  (let (text (and (file-exists? file) (call-with-input-source-file file (cut read-line <> #f))))
    (cond
     ((not text) #t)
     ((and (module-context? ctx) (input-files-changed? ctx)) #t)
     ((hash-get dependency-source-contents ctx) => (lambda (old) (not (equal? old text))))
     (else (hash-put! dependency-source-contents ctx text) #f))))

(def (input-files-changed? ctx)
  => :boolean
  (ormap (lambda (input) (not (equal? (cdr input) (input-file-time (car input)))))
         (module-input-files ctx)))

;; Return the first changed source captured by this expansion, including its
;; imports and prelude. Check the original contexts before deciding to reload.
(def (module-stale-source ctx (path : :string) checked import-source)
  => (Maybe :string)
  (def (visit ctx)
    (if (hash-key? checked ctx)
      (hash-ref checked ctx)
      (let (file (if (prelude-context? ctx) (prelude-context-path ctx) (module-source-path ctx)))
        (hash-put! checked ctx #f)
        (and (string? file)
             (or (equal? file path) (module-source-file? file))
             (let (changed
                   (cond
                    ((module-source-changed? ctx file) file)
                    ((prelude-context? ctx) (visit (import-source file #f)))
                    (else
                     (let/cc return
                       (for-each-module-dependency ctx
                         (lambda (_ dep) (alet (source (visit dep)) (return source))))
                       #f))))
               (hash-put! checked ctx changed)
               changed)))))
  (visit ctx))

;; Core :gerbil/core and :gerbil/base top-level forms whose built-in semantics
;; cannot synthesize module imports or register dynamic macro input files.
(def +syntactic-dep-core-forms+
  (let (tbl (make-hash-table-eq))
    (for-each (lambda (sym) (hash-put! tbl sym #t))
      '(extern declare namespace provide
        def define def* defvalues defconst definline defalias
        def/c def*/c defstruct/c defclass/c defmethod/c
        defstruct defclass defmethod definterface defgeneric deftype
        defstruct-type defclass-type definstance defmutable defmutable*
        defpred defsubtype defshadow-class defsystem-class
        defruntime-exception defruntime-exceptions interface
        defrule defrules defsyntax define-syntax defsyntax% defsyntax-case
        defsyntax-call defsyntax-for-import defsyntax-for-export
        defsyntax-for-import-export defsyntax-for-match defsyntax-for-type
        deftemplate defrules-for-match
        begin-annotation begin-foreign
        let let* letrec letrec* let-values let*-values
        when unless if cond case match match* and or while until do do-while
        begin0 set! lambda case-lambda quote quasiquote
        alet alet* try unwind-protect unwind-protect! parameterize using with with*
        delay delay-atomic))
    tbl))

(def +syntactic-dep-value-definers+
  (let (tbl (make-hash-table-eq))
    (for-each (lambda (sym) (hash-put! tbl sym #t))
      '(def define def* defvalues defconst definline defalias
        def/c def*/c defstruct/c defclass/c defmethod/c
        defstruct defclass defmethod definterface defgeneric deftype
        defstruct-type defclass-type definstance defmutable defmutable*
        defpred defsubtype defshadow-class defsystem-class
        defruntime-exception defruntime-exceptions interface))
    tbl))

(def +syntactic-dep-macro-definers+
  (let (tbl (make-hash-table-eq))
    (for-each (lambda (sym) (hash-put! tbl sym #t))
      '(defrule defrules defsyntax define-syntax defsyntax% defsyntax-case
        defsyntax-call defsyntax-for-import defsyntax-for-export
        defsyntax-for-import-export defsyntax-for-match defsyntax-for-type
        deftemplate defrules-for-match))
    tbl))

(def +syntactic-dep-export-heads+
  (let (tbl (make-hash-table-eq))
    (for-each (lambda (sym) (hash-put! tbl sym #t))
      '(rename: import: phi: begin: spec: for-syntax for-template
        struct-out class-out interface-out
        except-out except-from-out prefix-out only-out rename-out group-out))
    tbl))

;; Core forms that a dependency-pure macro provider must never shadow.
(def +syntactic-dep-shadow-syms+
  (let (tbl (make-hash-table-eq))
    (for-each (lambda (sym) (hash-put! tbl sym #t))
      '(import export include begin cond-expand module))
    tbl))

;; Symbols that must never appear inside arguments to a non-core top-level form
;; (prevents wrapper macros like `(my-begin (import :foo))` from hiding deps).
(def +syntactic-dep-unsafe-arg-syms+
  (let (tbl (make-hash-table-eq))
    (for-each (lambda (sym) (hash-put! tbl sym #t))
      '(import %#import include %#include include-js require eval-when-compile
        for-syntax begin-syntax
        defsyntax-for-import defsyntax-for-export defsyntax-for-import-export))
    tbl))

;; Complete set of dependency-introducing, file-reading, dynamic-eval, and
;; expander-mutation entry points that disqualify a macro provider from
;; static dependency purity.
(def +syntactic-dep-impure-macro-syms+
  (let (tbl (make-hash-table-eq))
    (for-each (lambda (sym) (hash-put! tbl sym #t))
      '(import %#import include %#include include-js require eval-when-compile
        core-add-input-file! module-input-files-table
        module-context-import-set! &module-context-import-set!
        import-module core-import-module
        core-expand core-expand* core-expand1 core-expand-top core-expand-block
        core-expand-head core-expand-expression core-expand-expression+1
        core-expand-module-begin core-expand-module-body
        core-expand-import% core-expand-include% core-expand-import-source
        core-expand-module% core-read-module
        core-resolve-module-path core-resolve-path
        eval eval-syntax eval-syntax* eval-syntax+1 eval-expression+1
        load load-module
        open-input-file call-with-input-file with-input-from-file
        read-file-string read-file-u8vector read-file-lines directory-files
        defsyntax-for-import defsyntax-for-export defsyntax-for-import-export
        make-import-expander make-export-expander))
    tbl))

;; Foreign C FFI forms: safe at phase 0 (cannot synthesize Gerbil imports or
;; macro inputs), but disqualify whole-file purity (`dependency-pure-all`)
;; because they cannot be evaluated interpreted via `(import (for-syntax ...))`.
(def +syntactic-dep-foreign-syms+
  (let (tbl (make-hash-table-eq))
    (for-each (lambda (sym) (hash-put! tbl sym #t))
      '(begin-foreign c-lambda ##c-lambda c-declare ##c-declare
        c-define ##c-define c-define-type ##c-define-type
        c-initialize ##c-initialize))
    tbl))

;; Subset of impure macro symbols (plus AST-constructing / macro-defining forms)
;; that could allow a top-level macro invocation to synthesize exported macros,
;; imports, or exports. Strictly string/byte/path input readers (read-file-string,
;; read-file-u8vector, read-file-lines, directory-files, core-resolve-path,
;; core-add-input-file!) are excluded: invoking such a macro still disqualifies
;; the caller from fast dependency discovery, but cannot create hidden exported
;; macros for downstream importers.
(def +syntactic-dep-meta-impure-syms+
  (let (tbl (make-hash-table-eq))
    (for-each (lambda (sym) (hash-put! tbl sym #t))
      '(import %#import export %#export include %#include include-js require eval-when-compile
        module-context-import-set! &module-context-import-set!
        import-module core-import-module
        core-expand core-expand* core-expand1 core-expand-top core-expand-block
        core-expand-head core-expand-expression core-expand-expression+1
        core-expand-module-begin core-expand-module-body
        core-expand-import% core-expand-include% core-expand-import-source
        core-expand-module% core-read-module
        eval eval-syntax eval-syntax* eval-syntax+1 eval-expression+1
        load load-module
        open-input-file call-with-input-file with-input-from-file
        read read-all read-syntax datum->syntax
        defsyntax-for-import defsyntax-for-export defsyntax-for-import-export
        make-import-expander make-export-expander
        defrule defrules defsyntax define-syntax defsyntax% defsyntax-case
        defsyntax-call defsyntax-for-match defsyntax-for-type
        deftemplate defrules-for-match))
    tbl))

;; Per-process purity memo table: key -> ((mtime-sec . size) . pure?),
;; guarded by a mutex for SMP safety outside scoped discovery sessions.
(def +dependency-purity-mx+ (make-mutex 'dependency-purity))
(def +dependency-purity-cache+ (make-hash-table))

;; Scoped per-discovery-pass memo session (thread-local via parameter, discarded
;; on exit so there is zero cross-build staleness and zero lock contention across
;; SMP discovery workers).
;; Layout: #(load-path-snapshot resolve-tbl mod-purity-tbl pkg-dir-tbl mod-id-tbl file-purity-tbl)
(def current-syntactic-dependency-session (make-parameter #f))

(def (make-syntactic-dependency-session)
  (vector (load-path)
          (make-hash-table-eq)
          (make-hash-table)
          (make-hash-table)
          (make-hash-table)
          (make-hash-table)))

(def (call-with-syntactic-dependency-session thunk)
  (if (current-syntactic-dependency-session)
    (thunk)
    (parameterize ((current-syntactic-dependency-session (make-syntactic-dependency-session)))
      (thunk))))

(def (active-syntactic-dependency-session)
  (let (s (current-syntactic-dependency-session))
    (and s
         (let (lp (load-path))
           (if (or (eq? (vector-ref s 0) lp)
                   (equal? (vector-ref s 0) lp))
             s
             (begin
               (vector-set! s 0 lp)
               (hash-clear! (vector-ref s 1))
               (hash-clear! (vector-ref s 2))
               s))))))

(def (dependency-purity-cache-get ckey stat)
  (let (s (active-syntactic-dependency-session))
    (if s
      (hash-ref (vector-ref s 5) ckey #!void)
      (if (not stat)
        #!void
        (let (cached (with-lock +dependency-purity-mx+
                       (lambda () (hash-get +dependency-purity-cache+ ckey))))
          (if (and cached (equal? (car cached) stat))
            (cdr cached)
            #!void))))))

(def (dependency-purity-cache-put! ckey stat res)
  (let (s (active-syntactic-dependency-session))
    (if s
      (hash-put! (vector-ref s 5) ckey res)
      (when stat
        (with-lock +dependency-purity-mx+
          (lambda () (hash-put! +dependency-purity-cache+ ckey (cons stat res))))))))

(def (read-source-module-package (path : :string) pre ns)
  (let (s (active-syntactic-dependency-session))
    (if (and s (not pre) (not ns))
      (let* ((dir (path-directory (path-normalize path)))
             (tbl (vector-ref s 3))
             (hit (hash-get tbl dir)))
        (if hit
          (values (vector-ref hit 0) (vector-ref hit 1) (vector-ref hit 2))
          (let-values (((p2 n2 pkg2) (core-read-module-package path pre ns)))
            (hash-put! tbl dir (vector p2 n2 pkg2))
            (values p2 n2 pkg2))))
      (core-read-module-package path pre ns))))

(def (syntax-tree-has-symbol? x sym-tbl check-strings?)
  => :boolean
  (cond
   ((symbol? x)
    (or (hash-key? sym-tbl x)
        (and check-strings?
             (let* ((s (symbol->string x))
                    (idx (string-rindex s #\#)))
               (and idx
                    (fx< (fx1+ idx) (string-length s))
                    (hash-key? sym-tbl
                      (string->symbol (substring s (fx1+ idx) (string-length s)))))))))
   ((and check-strings? (string? x))
    (or (equal? x "import") (equal? x "include")))
   ((pair? x)
    (or (syntax-tree-has-symbol? (car x) sym-tbl check-strings?)
        (syntax-tree-has-symbol? (cdr x) sym-tbl check-strings?)))
   ((vector? x)
    (let ((len (vector-length x)))
      (let lp ((i 0))
        (and (fx< i len)
             (or (syntax-tree-has-symbol? (vector-ref x i) sym-tbl check-strings?)
                 (lp (fx1+ i)))))))
   (else #f)))

(def (source-file-stat-key (path : :string))
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (let (fi (file-info path #t))
       (cons (time->seconds (file-info-last-modification-time fi))
             (file-info-size fi))))))

(def (resolve-module-source-or-ssi (mod-sym : :symbol))
  (let* ((s (active-syntactic-dependency-session))
         (tbl (and s (vector-ref s 1))))
    (if tbl
      (let (hit (hash-ref tbl mod-sym #!void))
        (if (not (void? hit))
          hit
          (let (res
                (with-catch
                 (lambda (_) #f)
                 (lambda ()
                   (let (p (core-resolve-library-module-path
                            (string->symbol (string-append ":" (symbol->string mod-sym)))))
                     (and (string? p) (file-exists? p) (path-normalize p))))))
            (hash-put! tbl mod-sym res)
            res)))
      (with-catch
       (lambda (_) #f)
       (lambda ()
         (let (p (core-resolve-library-module-path
                  (string->symbol (string-append ":" (symbol->string mod-sym)))))
           (and (string? p) (file-exists? p) (path-normalize p))))))))

(def (builtin-core-module? (mod-sym : :symbol))
  => :boolean
  (let (s (symbol->string mod-sym))
    (or (eq? mod-sym 'gerbil/base)
        (eq? mod-sym 'gerbil/core)
        (eq? mod-sym 'gerbil/expander)
        (eq? mod-sym 'gerbil/runtime)
        (string-prefix? "gerbil/core/" s)
        (string-prefix? "gerbil/expander/" s)
        (string-prefix? "gerbil/runtime/" s))))

(def (ssi-types-load-form? form)
  => :boolean
  (match form
    (['%#begin-syntax ['%#call ['%#ref 'load-module] ['%#quote (? string? mod)]]]
     (let ((len (string-length mod)))
       (let lp ((i 0))
         (and (fx<= (fx+ i 6) len)
              (or (and (eq? (string-ref mod i) #\~)
                       (equal? (substring mod i (fx+ i 6)) "~types"))
                  (lp (fx1+ i)))))))
    (else #f)))

;; Resolve a bare submodule exported by a built-in prelude (:gerbil/base or
;; :gerbil/core) to its owning top-level module id, or #f if not a prelude submodule.
;; Memoized under +driver-mutex+ because built-in preludes are immutable once loaded.
(def +prelude-submodule-cache+ (make-hash-table))
(def (resolve-prelude-submodule (prelude-id : :symbol) (sym : :symbol))
  (let (key (cons prelude-id sym))
    (with-driver-mutex
      (let (hit (hash-ref +prelude-submodule-cache+ key #!void))
        (if (not (void? hit))
          hit
          (let (res
                (with-catch
                 (lambda (_) #f)
                 (lambda ()
                   (let* ((pre-ctx (import-module (if (eq? prelude-id 'gerbil/core) ':gerbil/core ':gerbil/base)))
                          (b (and pre-ctx (core-context-resolve pre-ctx sym)))
                          (e (cond
                              ((import-binding? b) (import-binding-e b))
                              ((syntax-binding? b) b)
                              (else #f)))
                          (v (and (syntax-binding? e) (syntax-binding-e e))))
                     (and (module-context? v)
                          (let lp ((c v))
                            (let (sup (phi-context-super c))
                              (if (module-context? sup)
                                (lp sup)
                                (expander-context-id c)))))))))
            (hash-put! +prelude-submodule-cache+ key res)
            res))))))

(def (ssi-dependency-purity (path : :string) (whole-file? : :boolean) visiting)
  (let (forms (read-source-forms path))
    (if (not forms)
      'impure
      (let lp ((rest forms))
        (match rest
          ([(or prelude: package: namespace:) _ . tail]
           (lp tail))
          (else
           (let (cert
                 (let clp ((fs rest))
                   (match fs
                     ([['%#declare ['dependency-pure-all]] . _] 'pure)
                     ([['%#declare ['dependency-pure]] . _]
                      (if whole-file? 'impure 'pure))
                     ([['%#declare ['dependency-pure-except . syms]] . _]
                      (if (and (not whole-file?) (list? syms) (andmap symbol? syms))
                        (if (null? syms) 'pure (cons 'impure-macros syms))
                        'impure))
                     ([['%#declare ['dependency-pure-except-inputs . syms]] . _]
                      (if (and (not whole-file?) (list? syms) (andmap symbol? syms))
                        (if (null? syms) 'pure (cons 'input-macros syms))
                        'impure))
                     ([_ . tail] (clp tail))
                     (else #f))))
             (or cert
                 (if whole-file?
                   'impure
                   ;; Existing .ssi without explicit certification: pure iff it
                   ;; defines zero macros / syntax sections and every re-exported
                   ;; or imported module has no impure macros.
                   (let ((impure? #f)
                         (imports []))
                     (def (scan f)
                       (unless impure?
                         (when (pair? f)
                           (case (car f)
                             ((%#begin)
                              (for-each scan (cdr f)))
                             ((%#define-syntax)
                              (set! impure? #t))
                             ((%#begin-syntax)
                              (unless (ssi-types-load-form? f)
                                (set! impure? #t)))
                             ((%#import)
                              (let ilp ((xs (cdr f)))
                                (when (pair? xs)
                                  (let (x (car xs))
                                    (cond
                                     ((symbol? x)
                                      (let (s (symbol->string x))
                                        (when (and (fx> (string-length s) 1)
                                                   (eq? (string-ref s 0) #\:))
                                          (set! imports
                                            (cons (string->symbol (substring s 1 (string-length s)))
                                                  imports)))))
                                     ((and (pair? x) (eq? (car x) 'phi:) (pair? (cdr x)))
                                      (ilp (cddr x)))
                                     ((and (pair? x) (eq? (car x) 'in:) (pair? (cdr x)))
                                      (if (symbol? (cadr x))
                                        (ilp (list (cadr x)))
                                        (ilp (cdr x))))
                                     ((and (pair? x) (eq? (car x) 'spec:) (pair? (cdr x)))
                                      (let (target (cadr x))
                                        (cond
                                         ((pair? target) (ilp target))
                                         ((symbol? target) (ilp (list target))))))))
                                  (ilp (cdr xs)))))
                             (else (void))))))
                     (for-each scan rest)
                     (if impure?
                       'impure
                       (let ((bad (make-hash-table-eq))
                             (has-meta? #f)
                             (failed? #f))
                         (for-each
                           (lambda (dep)
                             (unless failed?
                               (let (info (module-dependency-purity dep #f visiting))
                                 (cond
                                  ((eq? info 'pure) (void))
                                  ((and (pair? info) (memq (car info) '(impure-macros input-macros)))
                                   (when (eq? (car info) 'impure-macros)
                                     (set! has-meta? #t))
                                   (for-each (lambda (s) (hash-put! bad s #t)) (cdr info)))
                                  (else (set! failed? #t))))))
                           imports)
                         (cond
                          (failed? 'impure)
                          ((fxzero? (hash-length bad)) 'pure)
                          (else (cons (if has-meta? 'impure-macros 'input-macros) (hash-keys bad))))))))))))))))

;; Conservative check: can module `mod-sym` export a submodule named `sub-sym`?
;; Returns #f only when we can prove `mod-sym` neither defines `(module sub-sym ...)`
;; nor explicitly exports `sub-sym` nor re-exports a module that may export `sub-sym`.
(def (module-may-export-submodule? (mod-sym : :symbol) (sub-sym : :symbol)
                                        (seen : HashTable := (make-hash-table-eq)))
  => :boolean
  (cond
   ((builtin-core-module? mod-sym) #f)
   ((hash-key? seen mod-sym) #f)
   (else
    (hash-put! seen mod-sym #t)
    (let (p (resolve-module-source-or-ssi mod-sym))
      (if (not p)
        #t
        (let ((ext (path-extension p))
              (forms (read-source-forms p)))
          (cond
           ((not forms) #t)
           ((equal? ext ".ssi")
            (if (let sscan ((xs forms))
                  (cond
                   ((null? xs) #f)
                   ((pair? xs)
                    (let (x (car xs))
                      (or (and (pair? x)
                               (cond
                                ((and (eq? (car x) '%#module) (pair? (cdr x)) (eq? (cadr x) sub-sym)) #t)
                                ((eq? (car x) '%#begin) (sscan (cdr x)))
                                ((eq? (car x) '%#export)
                                 (syntax-tree-has-symbol? (cdr x)
                                   (let (t (make-hash-table-eq)) (hash-put! t sub-sym #t) t) #f))
                                (else #f)))
                          (sscan (cdr xs)))))
                   (else #f)))
              #t #f))
           ((or (equal? ext ".ss") (equal? ext ".sld"))
            (let ((mod-str (symbol->string mod-sym))
                  (sub-tbl (let (t (make-hash-table-eq)) (hash-put! t sub-sym #t) t)))
              (def (resolve-rel spath)
                (let rlp ((s spath) (mpath mod-str))
                  (cond
                   ((string-prefix? "../" s)
                    (and-let* ((idx (string-rindex mpath #\/)))
                      (rlp (substring s 3 (string-length s)) (substring mpath 0 idx))))
                   ((string-prefix? "./" s)
                    (rlp (substring s 2 (string-length s)) mpath))
                   (else
                    (let (clean (strip-module-extension s))
                      (cond
                       ((string-rindex mpath #\/)
                        => (lambda (idx)
                             (string->symbol (string-append (substring mpath 0 idx) "/" clean))))
                       (else (string->symbol clean))))))))
              (def (resolve-reexp m)
                (cond
                 ((symbol? m)
                  (let (s (symbol->string m))
                    (cond
                     ((and (fx> (string-length s) 1) (eq? (string-ref s 0) #\:))
                      (string->symbol (strip-module-extension (substring s 1 (string-length s)))))
                     ((or (string-prefix? "./" s) (string-prefix? "../" s))
                      (resolve-rel s))
                     (else #f))))
                 ((string? m)
                  (let (target (with-catch (lambda (_) #f)
                                 (lambda () (core-resolve-module-path m p))))
                    (and (string? target) (file-exists? target) (source-file-module-id target))))
                 (else #f)))
              (def (exp-may? spec)
                (cond
                 ((eq? spec #t) #f)
                 ((symbol? spec) (eq? spec sub-sym))
                 ((pair? spec)
                  (case (car spec)
                    ((import:)
                     (ormap
                       (lambda (m)
                         (let (sym (resolve-reexp m))
                           (if sym
                             (module-may-export-submodule? sym sub-sym seen)
                             #t)))
                       (cdr spec)))
                    ((begin: group-out) (ormap exp-may? (cdr spec)))
                    ((phi:) (and (pair? (cdr spec)) (ormap exp-may? (cddr spec))))
                    ((except-out except-from-out only-out prefix-out rename-out)
                     (and (pair? (cdr spec)) (exp-may? (cadr spec))))
                    ((struct-out class-out interface-out) #f)
                    (else (syntax-tree-has-symbol? spec sub-tbl #f))))
                 (else #f)))
              (if (let fscan ((fs forms))
                    (cond
                     ((null? fs) #f)
                     ((pair? fs)
                      (let (f (car fs))
                        (or (and (pair? f)
                                 (case (car f)
                                   ((module) (and (pair? (cdr f)) (eq? (cadr f) sub-sym)))
                                   ((export) (and (list? (cdr f)) (ormap exp-may? (cdr f))))
                                   ((begin) (and (list? (cdr f)) (fscan (cdr f))))
                                   ((cond-expand)
                                    (and (list? (cdr f))
                                         (ormap (lambda (cl) (and (pair? cl) (list? (cdr cl)) (fscan (cdr cl))))
                                                (cdr f))))
                                   ((include)
                                    (match f
                                      (['include (? string? inc)]
                                       (let (rpath (with-catch (lambda (_) #f)
                                                     (lambda () (core-resolve-path inc p))))
                                         (if (and (string? rpath) (file-exists? rpath))
                                           (let (ifs (read-source-forms rpath))
                                             (if ifs (fscan ifs) #t))
                                           #t)))
                                      (else #t)))
                                   (else #f)))
                            (fscan (cdr fs)))))
                     (else #f)))
                #t #f)))
           (else #t))))))))

;; Compute per-macro dependency purity for a source module (.ss/.sld).
;; Returns:
;;   'pure                       -- every exported macro is dependency-pure
;;   ('impure-macros sym ...)    -- only the listed macros may introduce deps/read files
;;   'impure                     -- module cannot be statically verified
;; When whole-file? is #t (imported for-syntax by a macro provider), all forms in
;; the file are checked because runtime definitions are callable at expansion time.
(def (file-dependency-purity (path : :string) (whole-file? : :boolean := #f) (visiting : HashTable := (make-hash-table)))
  (let* ((npath (path-normalize path))
         (ckey (if whole-file? (cons 'all npath) npath))
         (stat (if (active-syntactic-dependency-session) #f (source-file-stat-key npath)))
         (cached (dependency-purity-cache-get ckey stat)))
    (cond
     ((not (void? cached)) cached)
     ((hash-key? visiting ckey) 'impure)
     (else
      (hash-put! visiting ckey #t)
      (let (res
            (let/cc bail
              (def (fail!) (bail 'impure))
              (let (forms (read-source-forms npath))
                (unless forms (fail!))
                (let lp ((rest forms) (raw-pre #f))
                  (match rest
                    ([prelude: p . tail] (lp tail p))
                    ([(or namespace: package:) _ . tail] (lp tail raw-pre))
                    (else
                     (let* ((mod-id (source-file-module-id npath))
                            (mod-id-str (and (symbol? mod-id) (symbol->string mod-id)))
                            (pre (if raw-pre
                                   (cond
                                    ((symbol? raw-pre)
                                     (let (s (symbol->string raw-pre))
                                       (and (fx> (string-length s) 1)
                                            (eq? (string-ref s 0) #\:)
                                            (string->symbol (substring s 1 (string-length s))))))
                                    ((string? raw-pre)
                                     (let (target (with-catch (lambda (_) #f)
                                                    (lambda () (core-resolve-module-path raw-pre npath))))
                                       (and (string? target) (file-exists? target)
                                            (source-file-module-id target))))
                                    (else #f))
                                   'gerbil/base)))
                       (unless (and mod-id-str (memq pre '(gerbil/base gerbil/core)))
                         (fail!))
                       (let ((local-mods (make-hash-table-eq))
                             (local-mod-bodies (make-hash-table-eq))
                             (local-defs (make-hash-table-eq))
                             (normal-imports (make-hash-table-eq))
                             (normal-only-map (make-hash-table-eq))
                             (syntax-imports (make-hash-table-eq))
                             (bare-stx-imports (make-hash-table-eq))
                             (reexported-imports (make-hash-table-eq))
                             (used-top-heads (make-hash-table-eq))
                             (exported-syms [])
                             (export-all? #f)
                             (open-export? #f)
                             (has-reexport-wildcard? #f)
                             (reexports-unknown? #f)
                             (has-renamed-import? #f)
                             (has-bare-import? #f)
                             (has-nested-macro-def? #f)
                             (nested-macro-forms [])
                             (has-noncore-top-call? #f)
                             (phase1-impure? #f)
                             (macro-defs [])
                             (impure-macros (make-hash-table-eq))
                             (meta-impure-macros (make-hash-table-eq)))
                         (def (resolve-rel-sym (spath : :string))
                           (let rlp ((s spath) (mpath mod-id-str))
                             (cond
                              ((string-prefix? "../" s)
                               (cond
                                ((string-rindex mpath #\/)
                                 => (lambda (idx)
                                      (rlp (substring s 3 (string-length s))
                                           (substring mpath 0 idx))))
                                (else (fail!))))
                              ((string-prefix? "./" s)
                               (rlp (substring s 2 (string-length s)) mpath))
                              (else
                               (let (clean (strip-module-extension s))
                                 (cond
                                  ((string-rindex mpath #\/)
                                   => (lambda (idx)
                                        (string->symbol
                                         (string-append (substring mpath 0 idx) "/" clean))))
                                  (else (string->symbol clean))))))))
                         (def (resolve-mod-spec spec cur-file (allow-bare? #t))
                           (cond
                            ((symbol? spec)
                             (if (hash-key? local-mods spec)
                               #f
                               (let (s (symbol->string spec))
                                 (cond
                                  ((and (fx> (string-length s) 1) (eq? (string-ref s 0) #\:))
                                   (string->symbol (strip-module-extension (substring s 1 (string-length s)))))
                                  ((or (string-prefix? "./" s) (string-prefix? "../" s))
                                   (resolve-rel-sym s))
                                  ((resolve-prelude-submodule pre spec)
                                   => (lambda (owner) owner))
                                  (allow-bare?
                                   ;; Bare symbol not defined as a local submodule:
                                   ;; submodule exported by an already-imported module.
                                   (set! has-bare-import? #t)
                                   #f)
                                  (else (fail!))))))
                            ((string? spec)
                             (let (target (with-catch (lambda (_) #f)
                                            (lambda () (core-resolve-module-path spec cur-file))))
                               (unless (and (string? target) (file-exists? target)) (fail!))
                               (let (tid (source-file-module-id target))
                                 (unless (symbol? tid) (fail!))
                                 tid)))
                            (else (fail!))))
                         (def (record-imp! sym stx? (only-syms #f))
                           (when (and (symbol? sym) (not (eq? sym mod-id)))
                             (if stx?
                               (hash-put! syntax-imports sym #t)
                               (begin
                                 (hash-put! normal-imports sym #t)
                                 (cond
                                  ((not only-syms)
                                   (hash-put! normal-only-map sym #f))
                                  ((hash-key? normal-only-map sym)
                                   (let (cur (hash-ref normal-only-map sym))
                                     (when cur
                                       (for-each (lambda (s) (hash-put! cur s #t)) only-syms))))
                                  (else
                                   (let (t (make-hash-table-eq))
                                     (for-each (lambda (s) (hash-put! t s #t)) only-syms)
                                     (hash-put! normal-only-map sym t))))))))
                         (def (parse-imp spec cur-file stx? (only-syms #f) (renamed? #f))
                           (cond
                            ((or (symbol? spec) (string? spec))
                             (cond
                              ((and stx? (symbol? spec) (hash-key? local-mod-bodies spec))
                               (for-each
                                 (lambda (mf)
                                   (unless (and (pair? mf) (memq (car mf) '(import export)))
                                     (when (syntax-tree-has-symbol? mf +syntactic-dep-impure-macro-syms+ #t)
                                       (if whole-file? (fail!) (set! phase1-impure? #t)))))
                                 (hash-ref local-mod-bodies spec)))
                              ((and stx? (symbol? spec)
                                    (not (hash-key? local-mods spec))
                                    (let (s (symbol->string spec))
                                      (not (or (and (fx> (string-length s) 1) (eq? (string-ref s 0) #\:))
                                               (string-prefix? "./" s)
                                               (string-prefix? "../" s)))))
                               (cond
                                ((resolve-prelude-submodule pre spec)
                                 => (lambda (owner) (record-imp! owner stx?)))
                                (else (hash-put! bare-stx-imports spec #t))))
                              (else
                               (alet (sym (resolve-mod-spec spec cur-file (not stx?)))
                                 (record-imp! sym stx? (and (not renamed?) only-syms))))))
                            ((pair? spec)
                             (case (car spec)
                               ((only-in)
                                (unless (and (list? spec) (pair? (cdr spec))) (fail!))
                                (let (next-only
                                      (and (not renamed?)
                                           (andmap symbol? (cddr spec))
                                           (if only-syms
                                             (filter (cut memq <> (cddr spec)) only-syms)
                                             (cddr spec))))
                                  (parse-imp (cadr spec) cur-file stx? next-only renamed?)))
                               ((except-in)
                                (unless (and (list? spec) (pair? (cdr spec))) (fail!))
                                (parse-imp (cadr spec) cur-file stx? #f renamed?))
                               ((prefix-in rename-in)
                                (unless (and (list? spec) (pair? (cdr spec))) (fail!))
                                (set! has-renamed-import? #t)
                                (parse-imp (cadr spec) cur-file stx? #f #t))
                               ((for-syntax)
                                (unless (list? (cdr spec)) (fail!))
                                (for-each (cut parse-imp <> cur-file #t #f #f) (cdr spec)))
                               ((for-template begin: runtime:)
                                (unless (list? (cdr spec)) (fail!))
                                (for-each (cut parse-imp <> cur-file stx? only-syms renamed?) (cdr spec)))
                               ((phi:)
                                (unless (and (list? spec) (pair? (cdr spec)) (fixnum? (cadr spec))) (fail!))
                                (let (s? (or stx? (fx> (cadr spec) 0)))
                                  (for-each (cut parse-imp <> cur-file s? (if s? #f only-syms) (if s? #f renamed?)) (cddr spec))))
                               ((group-in)
                                (unless (and (list? spec) (pair? (cdr spec)) (symbol? (cadr spec))) (fail!))
                                (let (pfx (symbol->string (cadr spec)))
                                  (for-each
                                    (lambda (sub)
                                      (cond
                                       ((symbol? sub)
                                        (parse-imp (string->symbol (string-append pfx "/" (symbol->string sub))) cur-file stx? only-syms renamed?))
                                       ((and (pair? sub) (pair? (cdr sub)) (symbol? (cadr sub)))
                                        (parse-imp (cons (car sub)
                                                         (cons (string->symbol (string-append pfx "/" (symbol->string (cadr sub))))
                                                               (cddr sub)))
                                                   cur-file stx? only-syms renamed?))
                                       (else (fail!))))
                                    (cddr spec))))
                               (else (fail!))))
                            (else (fail!))))
                         (def (parse-exp spec cur-file)
                           (cond
                            ((eq? spec #t)
                             (set! export-all? #t)
                             (set! open-export? #t))
                            ((symbol? spec)
                             (set! exported-syms (cons spec exported-syms)))
                            ((pair? spec)
                             (let (eh (car spec))
                               (case eh
                                 ((import:)
                                  (set! open-export? #t)
                                  (for-each
                                    (lambda (m)
                                      (cond
                                       ((and (symbol? m) (hash-key? local-mods m)) (void))
                                       ((and (symbol? m)
                                             (let (s (symbol->string m))
                                               (not (or (and (fx> (string-length s) 1) (eq? (string-ref s 0) #\:))
                                                        (string-prefix? "./" s)
                                                        (string-prefix? "../" s)))))
                                        (set! reexports-unknown? #t))
                                       (else
                                        (alet (sym (resolve-mod-spec m cur-file #f))
                                          (when (not (eq? sym mod-id))
                                            (hash-put! reexported-imports sym #t))))))
                                    (cdr spec)))
                                 ((phi:)
                                  (when (and (pair? (cdr spec)) (fixnum? (cadr spec)))
                                    (for-each (cut parse-exp <> cur-file) (cddr spec))))
                                 ((begin: group-out for-syntax for-template)
                                  (for-each (cut parse-exp <> cur-file) (cdr spec)))
                                 ((only-out)
                                  (for-each (cut parse-exp <> cur-file) (cdr spec)))
                                 ((except-out except-from-out prefix-out rename-out)
                                  (set! open-export? #t)
                                  (set! has-reexport-wildcard? #t)
                                  (when (pair? (cdr spec))
                                    (parse-exp (cadr spec) cur-file)))
                                 ((struct-out class-out interface-out)
                                  ;; Struct/class/interface descriptors are type records, never arbitrary
                                  ;; imported macros.
                                  (void))
                                 (else
                                  (set! open-export? #t)
                                  (set! has-reexport-wildcard? #t)
                                  (set! reexports-unknown? #t)))))
                            (else
                             (set! open-export? #t)
                             (set! has-reexport-wildcard? #t)
                             (set! reexports-unknown? #t))))
                         (def (extract-target-sym form)
                           (match form
                             ([_ target . _]
                              (cond
                               ((symbol? target) target)
                               ((and (pair? target) (symbol? (car target))) (car target))
                               (else #f)))
                             (else #f)))
                         (def (record-local-sym! nm)
                           (when (symbol? nm)
                             (when (hash-key? +syntactic-dep-shadow-syms+ nm)
                               (fail!))
                             (hash-put! local-defs nm #t)))
                         (def (record-def-name! form)
                           (cond
                            ((and (pair? form) (eq? (car form) 'defvalues)
                                  (pair? (cdr form)) (list? (cadr form)))
                             (for-each record-local-sym! (cadr form)))
                            ((and (pair? form) (memq (car form) '(defstruct defclass defstruct/c defclass/c)))
                             (alet (nm (extract-target-sym form))
                               (let (ns (symbol->string nm))
                                 (record-local-sym! nm)
                                 (record-local-sym! (string->symbol (string-append ns "::t")))
                                 (record-local-sym! (string->symbol (string-append "make-" ns)))
                                 (record-local-sym! (string->symbol (string-append ns "?")))
                                 (when (and (pair? (cddr form)) (list? (caddr form)))
                                   (for-each
                                     (lambda (slot)
                                       (let (sn (cond
                                                 ((symbol? slot) slot)
                                                 ((and (pair? slot) (symbol? (car slot))) (car slot))
                                                 (else #f)))
                                         (when sn
                                           (let (ss (symbol->string sn))
                                             (record-local-sym! (string->symbol (string-append ns "-" ss)))
                                             (record-local-sym! (string->symbol (string-append ns "-" ss "-set!")))
                                             (record-local-sym! (string->symbol (string-append "&" ns "-" ss)))
                                             (record-local-sym! (string->symbol (string-append "&" ns "-" ss "-set!")))))))
                                     (caddr form))))))
                            (else
                             (alet (nm (extract-target-sym form))
                               (record-local-sym! nm)))))
                         (def (scan-forms! fs cur-file seen-inc)
                           (for-each
                             (lambda (form)
                               (when (pair? form)
                                 (let (hd (car form))
                                   (unless (symbol? hd) (fail!))
                                   (cond
                                    ((eq? hd 'import)
                                     (unless (list? (cdr form)) (fail!))
                                     (for-each (cut parse-imp <> cur-file #f) (cdr form)))
                                    ((eq? hd 'export)
                                     (unless (list? (cdr form)) (fail!))
                                     (for-each (cut parse-exp <> cur-file) (cdr form)))
                                    ((eq? hd 'begin)
                                     (unless (list? (cdr form)) (fail!))
                                     (scan-forms! (cdr form) cur-file seen-inc))
                                    ((eq? hd 'module)
                                     (match form
                                       (['module (? symbol? mname) . mbody]
                                        (hash-put! local-mods mname #t)
                                        (hash-put! local-mod-bodies mname mbody)
                                        (hash-put! local-defs mname #t)
                                        (scan-forms! mbody cur-file seen-inc))
                                       (else (fail!))))
                                    ((eq? hd 'require)
                                     ;; Static compile-time target/feature assertion.
                                     (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-impure-macro-syms+ #t)
                                       (fail!)))
                                    ((eq? hd 'cond-expand)
                                     (for-each
                                       (lambda (clause)
                                         (when (and (pair? clause) (list? (cdr clause)))
                                           (scan-forms! (cdr clause) cur-file seen-inc)))
                                       (cdr form)))
                                    ((eq? hd 'include)
                                     (match form
                                       (['include (? string? inc)]
                                        (let (rpath (with-catch (lambda (_) #f)
                                                      (lambda () (core-resolve-path inc cur-file))))
                                          (unless (and (string? rpath) (file-exists? rpath)
                                                       (not (member rpath seen-inc)))
                                            (fail!))
                                          (let (iforms (read-source-forms rpath))
                                            (unless iforms (fail!))
                                            (scan-forms! iforms rpath (cons rpath seen-inc)))))
                                       (else (fail!))))
                                    ((eq? hd 'begin-syntax)
                                     ;; Shared syntax-phase helpers can be called by any macro in this module.
                                     (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-impure-macro-syms+ #t)
                                       (if whole-file? (fail!) (set! phase1-impure? #t))))
                                    ((hash-key? +syntactic-dep-macro-definers+ hd)
                                     (when (memq hd '(defsyntax-for-import defsyntax-for-export defsyntax-for-import-export))
                                       (fail!))
                                     (let (nm (extract-target-sym form))
                                       (unless nm (fail!))
                                       (when (hash-key? +syntactic-dep-shadow-syms+ nm)
                                         (fail!))
                                       (hash-put! local-defs nm #t)
                                       (set! macro-defs (cons (cons nm (cdr form)) macro-defs))
                                       (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-impure-macro-syms+ #t)
                                         (if whole-file?
                                           (fail!)
                                           (begin
                                             (hash-put! impure-macros nm #t)
                                             (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-meta-impure-syms+ #t)
                                               (hash-put! meta-impure-macros nm #t)))))))
                                    ((hash-key? +syntactic-dep-core-forms+ hd)
                                     (when (hash-key? +syntactic-dep-value-definers+ hd)
                                       (record-def-name! form))
                                     (when (and whole-file?
                                                (or (syntax-tree-has-symbol? form +syntactic-dep-foreign-syms+ #t)
                                                    (syntax-tree-has-symbol? (cdr form) +syntactic-dep-impure-macro-syms+ #t)))
                                       (fail!)))
                                    (else
                                     (set! has-noncore-top-call? #t)
                                     (hash-put! used-top-heads hd #t)
                                     ;; Record target name of declarative top-level macros (e.g. defstruct-like)
                                     ;; so explicit (export Name) does not force unknown-reexport fallback.
                                     (alet (nm (extract-target-sym form))
                                       (hash-put! local-defs nm #t))
                                     (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-unsafe-arg-syms+ #f)
                                       (fail!))
                                     (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-macro-definers+ #f)
                                       (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-impure-macro-syms+ #t)
                                         (fail!))
                                       (set! has-nested-macro-def? #t)
                                       (set! nested-macro-forms (cons form nested-macro-forms)))
                                     (when (and whole-file?
                                                (or (syntax-tree-has-symbol? form +syntactic-dep-foreign-syms+ #t)
                                                    (syntax-tree-has-symbol? form +syntactic-dep-impure-macro-syms+ #t)))
                                       (fail!)))))))
                             fs))
                         (scan-forms! rest npath [npath])
                         (let ((exp-set (and (not open-export?) (not has-renamed-import?)
                                             (let (t (make-hash-table-eq))
                                               (for-each (lambda (s) (hash-put! t s #t)) exported-syms)
                                               t)))
                               (explicit-exp-set (and (not has-reexport-wildcard?) (not has-renamed-import?)
                                                      (let (t (make-hash-table-eq))
                                                        (for-each (lambda (s) (hash-put! t s #t)) exported-syms)
                                                        t))))
                           (unless reexports-unknown?
                             (for-each
                               (lambda (sym)
                                 (unless (hash-key? local-defs sym)
                                   (set! reexports-unknown? #t)))
                               exported-syms))
                           ;; Check for-syntax imports (must be whole-file pure when macros or whole-file? exist).
                           (when (or whole-file? (pair? macro-defs) has-nested-macro-def?)
                             (for-each
                               (lambda (dep)
                                 (unless (eq? (module-dependency-purity dep #t visiting) 'pure)
                                   (if whole-file? (fail!) (set! phase1-impure? #t))))
                               (hash-keys syntax-imports))
                             ;; For each bare submodule imported for-syntax, every normal-import
                             ;; that may export that submodule must be whole-file pure.
                             (for-each
                               (lambda (sub-sym)
                                 (for-each
                                   (lambda (dep)
                                     (when (module-may-export-submodule? dep sub-sym)
                                       (unless (eq? (module-dependency-purity dep #t visiting) 'pure)
                                         (if whole-file? (fail!) (set! phase1-impure? #t)))))
                                   (hash-keys normal-imports)))
                               (hash-keys bare-stx-imports)))
                           ;; Impure syntax-phase helpers taint all local macros when no hidden
                           ;; macro-defining top-level calls exist; otherwise bail conservatively.
                           (when phase1-impure?
                             (if (or whole-file? has-nested-macro-def? has-noncore-top-call?)
                               (fail!)
                               (for-each
                                 (lambda (mdef)
                                   (hash-put! impure-macros (car mdef) #t)
                                   (hash-put! meta-impure-macros (car mdef) #t))
                                 macro-defs)))
                           ;; Merge re-exported modules' impure macros (propagate whole-file? so
                           ;; for-syntax providers cannot re-export non-whole-file-pure bindings).
                           (for-each
                             (lambda (dep)
                               (let (info (module-dependency-purity dep whole-file? visiting))
                                 (cond
                                  ((eq? info 'pure) (void))
                                  ((and (not whole-file?) (pair? info) (memq (car info) '(impure-macros input-macros)))
                                   (let (is-meta? (eq? (car info) 'impure-macros))
                                     (for-each
                                       (lambda (s)
                                         (hash-put! impure-macros s #t)
                                         (when is-meta? (hash-put! meta-impure-macros s #t)))
                                       (cdr info))))
                                  (else (fail!)))))
                             (hash-keys reexported-imports))
                           ;; A module with closed explicit exports, zero unknown re-exports, zero
                           ;; exported macros, zero nested macro defs, and zero non-core top-level
                           ;; calls exports only core value/type bindings, never macros.
                           (let (exports-only-core-values?
                                 (and (not whole-file?)
                                      exp-set
                                      (not reexports-unknown?)
                                      (not has-nested-macro-def?)
                                      (not has-noncore-top-call?)
                                      (not (ormap (lambda (mdef) (hash-key? exp-set (car mdef)))
                                                  macro-defs))))
                             ;; Check normal imports when whole-file?, macros defined, unknown re-exports,
                             ;; or non-core top-level macro calls exist (a top-level macro could define macros).
                             (when (and (not exports-only-core-values?)
                                        (or whole-file? (pair? macro-defs) reexports-unknown?
                                            has-nested-macro-def? has-noncore-top-call?))
                               (let ((imported-bad (make-hash-table-eq))
                                     (imported-meta-bad (make-hash-table-eq)))
                                 (for-each
                                   (lambda (dep)
                                     (let ((info (module-dependency-purity dep whole-file? visiting))
                                           (only-set (hash-ref normal-only-map dep #f)))
                                       (cond
                                        ((eq? info 'pure) (void))
                                        ((and (not whole-file?) (not has-bare-import?)
                                              (pair? info) (memq (car info) '(impure-macros input-macros)))
                                         (let* ((is-meta? (eq? (car info) 'impure-macros))
                                                (active-bad
                                                 (if only-set
                                                   (filter (cut hash-key? only-set <>) (cdr info))
                                                   (cdr info))))
                                           (when is-meta?
                                             (for-each
                                               (lambda (s)
                                                 (when (hash-key? used-top-heads s)
                                                   (fail!)))
                                               active-bad))
                                           (when (and has-nested-macro-def? (pair? active-bad))
                                             (when has-renamed-import? (fail!))
                                             (let (bt (make-hash-table-eq))
                                               (for-each (lambda (s) (hash-put! bt s #t)) active-bad)
                                               (when (syntax-tree-has-symbol? nested-macro-forms bt #f)
                                                 (fail!))))
                                           (if (or has-renamed-import? reexports-unknown?)
                                             (for-each
                                               (lambda (s)
                                                 (if (and explicit-exp-set (not (hash-key? explicit-exp-set s)))
                                                   (begin
                                                     (hash-put! imported-bad s #t)
                                                     (when is-meta? (hash-put! imported-meta-bad s #t)))
                                                   (begin
                                                     (hash-put! impure-macros s #t)
                                                     (when is-meta? (hash-put! meta-impure-macros s #t)))))
                                               active-bad)
                                             (for-each
                                               (lambda (s)
                                                 (hash-put! imported-bad s #t)
                                                 (when is-meta? (hash-put! imported-meta-bad s #t)))
                                               active-bad))))
                                        ((and (not whole-file?) (not has-bare-import?)
                                              (not has-renamed-import?) (not has-nested-macro-def?)
                                              only-set explicit-exp-set
                                              (not (ormap (cut hash-key? used-top-heads <>) (hash-keys only-set)))
                                              (not (ormap (cut hash-key? explicit-exp-set <>) (hash-keys only-set)))
                                              (not (ormap (lambda (mdef) (syntax-tree-has-symbol? (cdr mdef) only-set #f))
                                                          macro-defs)))
                                         (void))
                                        (else (fail!)))))
                                   (hash-keys normal-imports))
                                 ;; If any local macro references an imported impure macro, mark it impure.
                                 (when (fx> (hash-length imported-bad) 0)
                                   (for-each
                                     (lambda (mdef)
                                       (when (syntax-tree-has-symbol? (cdr mdef) imported-bad #f)
                                         (hash-put! impure-macros (car mdef) #t)
                                         (when (or (fx> (hash-length imported-meta-bad) 0)
                                                   (syntax-tree-has-symbol? (cdr mdef) +syntactic-dep-meta-impure-syms+ #t))
                                           (hash-put! meta-impure-macros (car mdef) #t))))
                                     macro-defs))))
                             ;; Fixed-point propagation: any local macro calling an impure local macro is impure.
                             (when (and (pair? macro-defs) (fx> (hash-length impure-macros) 0))
                               (let flp ()
                                 (let (changed? #f)
                                   (for-each
                                     (lambda (mdef)
                                       (let (nm (car mdef))
                                         (when (and (not (hash-key? impure-macros nm))
                                                    (syntax-tree-has-symbol? (cdr mdef) impure-macros #f))
                                           (hash-put! impure-macros nm #t)
                                           (set! changed? #t))
                                         (when (and (not (hash-key? meta-impure-macros nm))
                                                    (or (syntax-tree-has-symbol? (cdr mdef) meta-impure-macros #f)
                                                        (and (hash-key? impure-macros nm)
                                                             (syntax-tree-has-symbol? (cdr mdef) +syntactic-dep-meta-impure-syms+ #t))))
                                           (hash-put! meta-impure-macros nm #t)
                                           (set! changed? #t))))
                                     macro-defs)
                                   (when changed? (flp)))))
                             ;; Filter impure-macros to symbols that may be exported.
                             (let (out (if exp-set
                                         (filter (lambda (s) (hash-key? exp-set s))
                                                 (hash-keys impure-macros))
                                         (hash-keys impure-macros)))
                               (cond
                                ((null? out) 'pure)
                                (whole-file? 'impure)
                                ((ormap (cut hash-key? meta-impure-macros <>) out)
                                 (cons 'impure-macros out))
                                (else
                                 (cons 'input-macros out))))))))))))))
        (hash-remove! visiting ckey)
        (dependency-purity-cache-put! ckey stat res)
        res)))))

(def (module-dependency-purity (mod-sym : :symbol) (whole-file? : :boolean := #f) (visiting : HashTable := (make-hash-table)))
  (cond
   ((builtin-core-module? mod-sym) 'pure)
   (else
    (let* ((s (active-syntactic-dependency-session))
           (mtbl (and s (vector-ref s 2)))
           (mkey (and mtbl (if whole-file? (cons 'all mod-sym) mod-sym)))
           (mhit (if mkey (hash-ref mtbl mkey #!void) #!void)))
      (if (not (void? mhit))
        mhit
        (let (res
              (cond
               ((resolve-module-source-or-ssi mod-sym)
                => (lambda (p)
                     (let (ext (path-extension p))
                       (cond
                        ((or (equal? ext ".ss") (equal? ext ".sld"))
                         (file-dependency-purity p whole-file? visiting))
                        ((equal? ext ".ssi")
                         (let* ((ckey (if whole-file? (cons 'all p) p))
                                (stat (if s #f (source-file-stat-key p)))
                                (cached (dependency-purity-cache-get ckey stat)))
                           (cond
                            ((not (void? cached)) cached)
                            ((hash-key? visiting ckey) 'impure)
                            (else
                             (hash-put! visiting ckey #t)
                             (let (r (ssi-dependency-purity p whole-file? visiting))
                               (hash-remove! visiting ckey)
                               (dependency-purity-cache-put! ckey stat r)
                               r)))))
                        (else 'impure)))))
               (else 'impure)))
          ;; Cache all non-cyclic results (visiting is only an active-cycle guard;
          ;; file-dependency-purity already skips caching when a cycle edge fires).
          (when (and mkey (not (eq? res 'impure)))
            (hash-put! mtbl mkey res))
          res))))))

(def (file-dependency-pure? (path : :string) (whole-file? : :boolean := #f) (visiting : HashTable := (make-hash-table)))
  => :boolean
  (eq? (file-dependency-purity path whole-file? visiting) 'pure))

(def (module-dependency-pure? (mod-sym : :symbol) (whole-file? : :boolean := #f) (visiting : HashTable := (make-hash-table)))
  => :boolean
  (eq? (module-dependency-purity mod-sym whole-file? visiting) 'pure))

;; Read raw S-expression forms without allocating AST/source-location wrappers.
(def (read-source-forms (path : :string))
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (let (r (##read-all-as-a-begin-expr-from-path
               (path-normalize path)
               (current-readtable)
               (lambda (_ e) e)
               (lambda (_ e) e)))
       (and (vector? r)
            (pair? (vector-ref r 1))
            (cdr (vector-ref r 1)))))))

(def (strip-module-extension (s : :string))
  => :string
  (let (ext (path-extension s))
    (if (member ext '(".ss" ".sld" ".scm" ".ssi"))
      (path-strip-extension s)
      s)))

;; Resolve a target source file's module id by reading only its leading header
;; directives (prelude:/namespace:/package:) and gerbil.pkg chain.
(def (source-file-module-id (target : :string))
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (let* ((target (path-normalize target))
            (s (active-syntactic-dependency-session))
            (tbl (and s (vector-ref s 4)))
            (hit (if tbl (hash-ref tbl target #!void) #!void)))
       (if (not (void? hit))
         hit
         (let (res
               (let-values (((pkg has-pkg?)
                             (call-with-input-source-file target
                               (lambda (port)
                                 (let lp ((pkg #f) (has? #f))
                                   (let (tok (read port))
                                     (cond
                                      ((eof-object? tok) (values pkg has?))
                                      ((eq? tok package:)
                                       (let (val (read port))
                                         (cond
                                          ((eof-object? val) (values pkg has?))
                                          ((symbol? val) (lp (symbol->string val) #t))
                                          ((or (string? val) (not val)) (lp val #t))
                                          (else (values #f #f)))))
                                      ((or (eq? tok prelude:) (eq? tok namespace:))
                                       (let (_ (read port)) (lp pkg has?)))
                                      (else (values pkg has?)))))))))
                 (let-values (((_pre _ns resolved-pkg)
                               (if has-pkg?
                                 (values #f #f pkg)
                                 (read-source-module-package target #f #f))))
                   (let* ((path-id (core-module-path->namespace target))
                          (pkg-str (cond
                                    ((string? resolved-pkg) resolved-pkg)
                                    ((symbol? resolved-pkg) (symbol->string resolved-pkg))
                                    (else #f)))
                          (pkg-id  (if pkg-str (string-append pkg-str "/" path-id) path-id)))
                     (string->symbol pkg-id)))))
           (when tbl (hash-put! tbl target res))
           res))))))

;; Sound syntactic dependency extractor for standard core-prelude modules whose
;; top-level forms invoke no user macros, begin-syntax, or #lang readers.
;; Returns ModuleDependencies on proof of completeness, or #f to fall back to
;; full expander discovery.
(def (syntactic-module-build-dependencies (path : :string)
                                         (default-prelude-id :? :symbol := #f)
                                         (pure-core-box #f)
                                         (includes-box #f))
  (and (module-source-file? path)
       (file-exists? path)
       (let (forms (read-source-forms path))
         (and forms
              (let/cc abort
                (def (bail!) (abort #f))
                ;; 1. Parse leading header directives (prelude:, namespace:, package:)
                (let-values (((raw-pre raw-ns raw-pkg body)
                              (let lp ((rest forms) (pre #f) (ns #f) (pkg #f) (has-pkg? #f))
                                (match rest
                                  ([prelude: p . more]
                                   (lp more p ns pkg has-pkg?))
                                  ([namespace: n . more]
                                   (lp more pre n pkg has-pkg?))
                                  ([package: p . more]
                                   (cond
                                    ((symbol? p) (lp more pre ns (symbol->string p) #t))
                                    ((or (string? p) (not p)) (lp more pre ns p #t))
                                    (else (bail!))))
                                  (else
                                   (if has-pkg?
                                     (values pre ns pkg rest)
                                     (let-values (((p2 n2 pkg2) (read-source-module-package path pre ns)))
                                       (values p2 n2 pkg2 rest))))))))
                  ;; 2. Verify standard built-in prelude (:gerbil/base or :gerbil/core)
                  (def prelude-id
                    (cond
                     ((not raw-pre)
                      (if default-prelude-id
                        default-prelude-id
                        (let (cur (current-expander-module-prelude))
                          (cond
                           ((prelude-context? cur)
                            (let (pid (expander-context-id cur))
                              (if (or (not pid) (memq pid '(gerbil/base gerbil/core)))
                                pid
                                (bail!))))
                           ((not cur) #f)
                           (else (bail!))))))
                     ((eq? raw-pre ':gerbil/base) 'gerbil/base)
                     ((eq? raw-pre ':gerbil/core) 'gerbil/core)
                     ((string? raw-pre)
                      (let* ((target (with-catch (lambda (_) #f)
                                       (lambda () (core-resolve-module-path raw-pre path))))
                             (tid (and (string? target) (file-exists? target)
                                       (source-file-module-id target))))
                        (if (memq tid '(gerbil/base gerbil/core))
                          tid
                          (bail!))))
                     (else (bail!))))
                  (def pkg-str
                    (cond
                     ((string? raw-pkg) raw-pkg)
                     ((symbol? raw-pkg) (symbol->string raw-pkg))
                     ((not raw-pkg) #f)
                     (else (bail!))))
                  (def mod-id
                    (let* ((path-id (core-module-path->namespace path))
                           (pkg-id  (if pkg-str (string-append pkg-str "/" path-id) path-id)))
                      (string->symbol pkg-id)))
                  (def mod-id-str (symbol->string mod-id))
                  (def imports (make-hash-table-eq))
                  (def import-only-map (make-hash-table-eq))
                  (def syntax-imports (make-hash-table-eq))
                  (def local-mods (make-hash-table-eq))
                  (def local-mod-bodies (make-hash-table-eq))
                  (def local-macros (make-hash-table-eq))
                  (def root-ctx (core-context-root))

                  (when (and prelude-id (not (eq? prelude-id mod-id)))
                    (hash-put! imports prelude-id #t)
                    (hash-put! import-only-map prelude-id #f))

                  (def (feature-satisfied? c)
                    (cond
                     ((symbol? c)
                      (or (eq? c 'gerbil-module)
                          (and root-ctx
                               (let (b (core-context-resolve root-ctx c))
                                 (and b (feature-binding? b))))))
                     ((pair? c)
                      (case (car c)
                        ((unquote)
                         (match (cdr c)
                           ([['compilation-target? (? symbol? tgt)]]
                            (eq? (current-compilation-target) tgt))
                           (else (bail!))))
                        ((not)
                         (unless (list? (cdr c)) (bail!))
                         (not (ormap feature-satisfied? (cdr c))))
                        ((and)
                         (unless (list? (cdr c)) (bail!))
                         (andmap feature-satisfied? (cdr c)))
                        ((or)
                         (unless (list? (cdr c)) (bail!))
                         (ormap feature-satisfied? (cdr c)))
                        (else (bail!))))
                     (else (bail!))))

                  (def (select-cond-expand clauses)
                    (unless (list? clauses) (bail!))
                    (let lp ((rest clauses))
                      (match rest
                        ([[cond-expr . cbody] . more]
                         (cond
                          ((eq? cond-expr 'else)
                           (unless (null? more) (bail!))
                           cbody)
                          ((feature-satisfied? cond-expr) cbody)
                          (else (lp more))))
                        ([] [])
                        (else (bail!)))))

                  (def (resolve-rel-sym (spath : :string))
                    (let lp ((s spath) (mpath mod-id-str))
                      (cond
                       ((string-prefix? "../" s)
                        (cond
                         ((string-rindex mpath #\/)
                          => (lambda (idx)
                               (lp (substring s 3 (string-length s))
                                   (substring mpath 0 idx))))
                         (else (bail!))))
                       ((string-prefix? "./" s)
                        (lp (substring s 2 (string-length s)) mpath))
                       (else
                        (let (clean (strip-module-extension s))
                          (cond
                           ((string-rindex mpath #\/)
                            => (lambda (idx)
                                 (string->symbol
                                  (string-append (substring mpath 0 idx) "/" clean))))
                           (else (string->symbol clean))))))))

                  (def (record-import! sym (stx? #f) (only-syms #f))
                    (when (and (symbol? sym) (not (eq? sym mod-id)))
                      (hash-put! imports sym #t)
                      (if stx?
                        (hash-put! syntax-imports sym #t)
                        (cond
                         ((not only-syms)
                          (hash-put! import-only-map sym #f))
                         ((hash-key? import-only-map sym)
                          (let (cur (hash-ref import-only-map sym))
                            (when cur
                              (for-each (lambda (s) (hash-put! cur s #t)) only-syms))))
                         (else
                          (let (t (make-hash-table-eq))
                            (for-each (lambda (s) (hash-put! t s #t)) only-syms)
                            (hash-put! import-only-map sym t)))))))

                  (def (parse-import-spec spec cur-file (stx? #f) (only-syms #f) (renamed? #f))
                    (cond
                     ((symbol? spec)
                      (cond
                       ((hash-key? local-mods spec)
                        (when stx?
                          (for-each
                            (lambda (mf)
                              (unless (and (pair? mf) (memq (car mf) '(import export)))
                                (when (syntax-tree-has-symbol? mf +syntactic-dep-impure-macro-syms+ #t)
                                  (bail!))))
                            (hash-ref local-mod-bodies spec []))))
                       (else
                        (let (s (symbol->string spec))
                          (cond
                           ((and (fx> (string-length s) 1) (eq? (string-ref s 0) #\:))
                            (record-import!
                             (string->symbol
                              (strip-module-extension (substring s 1 (string-length s))))
                             stx? (and (not renamed?) only-syms)))
                           ((or (string-prefix? "./" s) (string-prefix? "../" s))
                            (record-import! (resolve-rel-sym s) stx? (and (not renamed?) only-syms)))
                           ((and prelude-id (resolve-prelude-submodule prelude-id spec))
                            => (lambda (owner) (record-import! owner stx? (and (not renamed?) only-syms))))
                           (else (bail!)))))))
                     ((string? spec)
                      (let (target (with-catch (lambda (_) #f)
                                     (lambda () (core-resolve-module-path spec cur-file))))
                        (unless (and (string? target) (file-exists? target)) (bail!))
                        (let (tid (source-file-module-id target))
                          (unless (symbol? tid) (bail!))
                          (record-import! tid stx? (and (not renamed?) only-syms)))))
                     ((pair? spec)
                      (case (car spec)
                        ((only-in)
                         (unless (and (list? spec) (pair? (cdr spec))) (bail!))
                         (let (next-only
                               (and (not renamed?)
                                    (andmap symbol? (cddr spec))
                                    (if only-syms
                                      (filter (cut memq <> (cddr spec)) only-syms)
                                      (cddr spec))))
                           (parse-import-spec (cadr spec) cur-file stx? next-only renamed?)))
                        ((except-in)
                         (unless (and (list? spec) (pair? (cdr spec))) (bail!))
                         (parse-import-spec (cadr spec) cur-file stx? #f renamed?))
                        ((prefix-in)
                         (unless (and (list? spec) (pair? (cdr spec))) (bail!))
                         (set! has-renamed-import? #t)
                         (parse-import-spec (cadr spec) cur-file stx? #f #t))
                        ((rename-in)
                         (unless (and (list? spec) (pair? (cdr spec))) (bail!))
                         (set! has-renamed-import? #t)
                         (for-each
                           (lambda (pair)
                             (when (and (pair? pair) (pair? (cdr pair))
                                        (symbol? (cadr pair))
                                        (or (hash-key? +syntactic-dep-core-forms+ (cadr pair))
                                            (memq (cadr pair) '(import export include begin cond-expand module))))
                               (bail!)))
                           (cddr spec))
                         (parse-import-spec (cadr spec) cur-file stx? #f #t))
                        ((for-syntax)
                         (unless (list? (cdr spec)) (bail!))
                         (for-each (cut parse-import-spec <> cur-file #t #f #f) (cdr spec)))
                        ((for-template begin: runtime:)
                         (unless (list? (cdr spec)) (bail!))
                         (for-each (cut parse-import-spec <> cur-file stx? only-syms renamed?) (cdr spec)))
                        ((phi:)
                         (unless (and (list? spec) (pair? (cdr spec)) (fixnum? (cadr spec)))
                           (bail!))
                         (let (s? (or stx? (fx> (cadr spec) 0)))
                           (for-each (cut parse-import-spec <> cur-file s? (if s? #f only-syms) (if s? #f renamed?)) (cddr spec))))
                        ((group-in)
                         (unless (and (list? spec) (pair? (cdr spec)) (symbol? (cadr spec)))
                           (bail!))
                         (let (pfx (symbol->string (cadr spec)))
                           (for-each
                             (lambda (sub)
                               (cond
                                ((symbol? sub)
                                 (parse-import-spec
                                  (string->symbol (string-append pfx "/" (symbol->string sub)))
                                  cur-file stx? only-syms renamed?))
                                ((and (pair? sub) (pair? (cdr sub)) (symbol? (cadr sub)))
                                 (parse-import-spec
                                  (cons (car sub)
                                        (cons (string->symbol
                                               (string-append pfx "/" (symbol->string (cadr sub))))
                                              (cddr sub)))
                                  cur-file stx? only-syms renamed?))
                                (else (bail!))))
                             (cddr spec))))
                        (else (bail!))))
                     (else (bail!))))

                  (def (check-export-spec spec)
                    (cond
                     ((or (eq? spec #t) (symbol? spec)) (void))
                     ((and (pair? spec) (list? spec)
                           (or (symbol? (car spec)) (keyword? (car spec)))
                           (hash-key? +syntactic-dep-export-heads+ (car spec)))
                      (case (car spec)
                        ((phi:)
                         (unless (and (pair? (cdr spec)) (fixnum? (cadr spec))) (bail!))
                         (for-each check-export-spec (cddr spec)))
                        ((begin: except-out except-from-out only-out prefix-out group-out for-syntax for-template)
                         (for-each check-export-spec (cdr spec)))
                        (else (void))))
                     (else (bail!))))

                  (def local-macro-defs [])
                  (def local-impure-macros (make-hash-table-eq))
                  (def (record-macro-name! form)
                    (match form
                      ([head target . _]
                       (let (nm (cond
                                 ((symbol? target) target)
                                 ((and (pair? target) (symbol? (car target))) (car target))
                                 (else #f)))
                         (unless nm (bail!))
                         (hash-put! local-macros nm #t)
                         (set! local-macro-defs (cons (cons nm (cdr form)) local-macro-defs))
                         (when (or (memq head '(defsyntax-for-import defsyntax-for-export defsyntax-for-import-export))
                                   (hash-key? +syntactic-dep-shadow-syms+ nm)
                                   (syntax-tree-has-symbol? (cdr form) +syntactic-dep-impure-macro-syms+ #t))
                           (hash-put! local-impure-macros nm #t))))
                      (else (bail!))))

                  ;; Pass 1: collect local submodules, local macros & local runtime
                  ;; definitions across top-level forms.
                  (def local-runtime-defs (make-hash-table-eq))
                  (def has-renamed-import? #f)
                  (def used-local-macro? #f)
                  (def has-nested-macro-def? #f)
                  (def (record-runtime-def! form)
                    (match form
                      ([_ target . _]
                       (cond
                        ((symbol? target) (hash-put! local-runtime-defs target #t))
                        ((and (pair? target) (symbol? (car target)))
                         (hash-put! local-runtime-defs (car target) #t))
                        (else (void))))
                      (else (void))))
                  (def (scan-locals! forms cur-file seen-inc)
                    (for-each
                      (lambda (form)
                        (when (pair? form)
                          (let (hd (car form))
                            (cond
                             ((not (symbol? hd)) (bail!))
                             ((eq? hd 'begin)
                              (unless (list? (cdr form)) (bail!))
                              (scan-locals! (cdr form) cur-file seen-inc))
                             ((eq? hd 'module)
                              (match form
                                (['module (? symbol? mname) . mbody]
                                 (hash-put! local-mods mname #t)
                                 (hash-put! local-mod-bodies mname mbody)
                                 (scan-locals! mbody cur-file seen-inc))
                                (else (bail!))))
                             ((eq? hd 'cond-expand)
                              (scan-locals! (select-cond-expand (cdr form)) cur-file seen-inc))
                             ((eq? hd 'include)
                              (match form
                                (['include (? string? inc)]
                                 (let (rpath (with-catch (lambda (_) #f)
                                               (lambda () (core-resolve-path inc cur-file))))
                                   (unless (and (string? rpath) (file-exists? rpath)
                                                (not (member rpath seen-inc)))
                                     (bail!))
                                   (let (iforms (read-source-forms rpath))
                                     (unless iforms (bail!))
                                     (scan-locals! iforms rpath (cons rpath seen-inc)))))
                                (else (bail!))))
                             ((hash-key? +syntactic-dep-macro-definers+ hd)
                              (record-macro-name! form))
                             ((memq hd '(def define def* defvalues defconst definline defalias def/c def*/c))
                              (record-runtime-def! form))))))
                      forms))

                  ;; Pass 2: verify top-level purity and extract all direct imports.
                  (def used-external-heads (make-hash-table-eq))
                  (def body-code-forms [])
                  (def included-files (make-hash-table))
                  (def (walk-forms! forms cur-file seen-inc)
                    (for-each
                      (lambda (form)
                        (unless (pair? form) (bail!))
                        (let (hd (car form))
                          (unless (symbol? hd) (bail!))
                          (cond
                           ((hash-key? local-macros hd)
                            (set! body-code-forms (cons form body-code-forms))
                            (when (hash-key? local-impure-macros hd) (bail!))
                            (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-unsafe-arg-syms+ #f)
                              (bail!))
                            (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-macro-definers+ #f)
                              (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-impure-macro-syms+ #t)
                                (bail!))
                              (set! has-nested-macro-def? #t))
                            (set! used-local-macro? #t))
                           ((eq? hd 'import)
                            (unless (list? (cdr form)) (bail!))
                            (for-each (cut parse-import-spec <> cur-file) (cdr form)))
                           ((eq? hd 'export)
                            (unless (list? (cdr form)) (bail!))
                            (for-each check-export-spec (cdr form)))
                           ((eq? hd 'begin)
                            (unless (list? (cdr form)) (bail!))
                            (walk-forms! (cdr form) cur-file seen-inc))
                           ((eq? hd 'module)
                            (match form
                              (['module (? symbol? _mname) . mbody]
                               (walk-forms! mbody cur-file seen-inc))
                              (else (bail!))))
                           ((eq? hd 'cond-expand)
                            (walk-forms! (select-cond-expand (cdr form)) cur-file seen-inc))
                           ((eq? hd 'include)
                            (match form
                              (['include (? string? inc)]
                               (let (rpath (with-catch (lambda (_) #f)
                                             (lambda () (core-resolve-path inc cur-file))))
                                 (unless (and (string? rpath) (file-exists? rpath)
                                              (not (member rpath seen-inc)))
                                   (bail!))
                                 (hash-put! included-files (path-normalize rpath) #t)
                                 (let (iforms (read-source-forms rpath))
                                   (unless iforms (bail!))
                                   (walk-forms! iforms rpath (cons rpath seen-inc)))))
                              (else (bail!))))
                           ((eq? hd 'begin-syntax)
                            ;; Only allow side-effect-free syntax-phase definitions
                            ;; (procedure/type/method/macro defs) with no impure primitives.
                            (unless (and (list? (cdr form))
                                         (andmap
                                           (lambda (sf)
                                             (and (pair? sf)
                                                  (symbol? (car sf))
                                                  (or (and (memq (car sf) '(def define def*))
                                                           (pair? (cdr sf))
                                                           (pair? (cadr sf)))
                                                      (memq (car sf)
                                                            '(defstruct defclass defmethod
                                                              defstruct-type defclass-type
                                                              defrule defrules defsyntax define-syntax
                                                              defsyntax-case)))
                                                  (not (syntax-tree-has-symbol? sf +syntactic-dep-impure-macro-syms+ #t))))
                                           (cdr form)))
                              (bail!)))
                           ((eq? hd 'require)
                            (unless (and (list? (cdr form))
                                         (pair? (cdr form))
                                         (andmap feature-satisfied? (cdr form)))
                              (bail!)))
                           ((hash-key? +syntactic-dep-core-forms+ hd)
                            (set! body-code-forms (cons form body-code-forms)))
                           ((hash-key? local-runtime-defs hd)
                            (set! body-code-forms (cons form body-code-forms)))
                           ((or (eq? hd 'eval-when-compile)
                                (eq? hd 'include-js)
                                (hash-key? +syntactic-dep-impure-macro-syms+ hd))
                            (bail!))
                           (else
                            (set! body-code-forms (cons form body-code-forms))
                            (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-unsafe-arg-syms+ #f)
                              (bail!))
                            (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-macro-definers+ #f)
                              (when (syntax-tree-has-symbol? (cdr form) +syntactic-dep-impure-macro-syms+ #t)
                                (bail!))
                              (set! has-nested-macro-def? #t))
                            (hash-put! used-external-heads hd #t)))))
                      forms))

                  (scan-locals! body path [path])
                  ;; Fixed-point propagate local macro impurity before walking invocations.
                  (when (and (pair? local-macro-defs) (fx> (hash-length local-impure-macros) 0))
                    (let flp ()
                      (let (changed? #f)
                        (for-each
                          (lambda (mdef)
                            (let (nm (car mdef))
                              (unless (hash-key? local-impure-macros nm)
                                (when (syntax-tree-has-symbol? (cdr mdef) local-impure-macros #f)
                                  (hash-put! local-impure-macros nm #t)
                                  (set! changed? #t)))))
                          local-macro-defs)
                        (when changed? (flp)))))
                  (walk-forms! body path [path])
                  (let ((visiting (make-hash-table))
                        (bad-sym-tbl (make-hash-table-eq)))
                    (for-each
                      (lambda (dep)
                        (unless (eq? (module-dependency-purity dep #t visiting) 'pure)
                          (bail!)))
                      (hash-keys syntax-imports))
                    ;; Verify every phase-0 import (even when top-level heads are core forms,
                    ;; because expression-position macros can call core-add-input-file!).
                    (for-each
                      (lambda (dep)
                        (when (hash-key? import-only-map dep)
                          (let ((info (module-dependency-purity dep #f visiting))
                                (only-set (hash-ref import-only-map dep #f)))
                            (cond
                             ((eq? info 'pure) (void))
                             ((and (pair? info) (memq (car info) '(impure-macros input-macros)))
                              (let (active-bad
                                    (if only-set
                                      (filter (cut hash-key? only-set <>) (cdr info))
                                      (cdr info)))
                                (when (pair? active-bad)
                                  (when (or has-renamed-import? used-local-macro? has-nested-macro-def?)
                                    (bail!))
                                  (for-each (lambda (s) (hash-put! bad-sym-tbl s #t)) active-bad))))
                             ((and only-set
                                   (not has-renamed-import?)
                                   (not used-local-macro?)
                                   (not has-nested-macro-def?))
                              ;; Impure module imported only via (only-in dep s ...): sound iff
                              ;; none of the selected symbols appears anywhere in module code.
                              (for-each (lambda (s) (hash-put! bad-sym-tbl s #t))
                                        (hash-keys only-set)))
                             (else (bail!))))))
                      (hash-keys imports))
                    (when (and (fx> (hash-length bad-sym-tbl) 0)
                               (syntax-tree-has-symbol? body-code-forms bad-sym-tbl #f))
                      (bail!))
                    (when (box? pure-core-box)
                      (set-box! pure-core-box (and (fxzero? (hash-length used-external-heads))
                                                   (not used-local-macro?)
                                                   (not has-nested-macro-def?)
                                                   (fxzero? (hash-length syntax-imports)))))
                    (when (box? includes-box)
                      (set-box! includes-box (hash-keys included-files))))
                  (ModuleDependencies mod-id
                    (list-sort (lambda (a b) (string<? (symbol->string a) (symbol->string b)))
                      (hash-keys imports))
                    [])))))))

(def (module-build-dependencies (path : :string) (checked : HashTable := (make-hash-table-eq)))
  => ModuleDependencies
  (if (or (module-source-file? path) (equal? (path-extension path) ".ssi"))
    (let ((import (current-expander-module-import)) (imports (make-hash-table-eq)) (files (make-hash-table)))
      (def (stale? ctx) (module-stale-source ctx path checked import))
      (def (fresh-import source reload?)
        (let (ctx (import source reload?))
          (if (and (string? source) (not reload?) (stale? ctx))
            (begin
              ;; Prelude resolution in the expander uses its own import cache.
              (alet (prelude (core-context-prelude ctx))
                (when (stale? prelude) (fresh-import (prelude-context-path prelude) #f)))
              (import source #t))
            ctx)))
      (let (id (parameterize ((current-expander-module-import fresh-import))
                 (let (ctx (import-module path))
                   (stale? ctx)
                   (for-each-module-dependency ctx (lambda (owner _) (hash-put! imports owner #t)))
                   (for-each (lambda (input) (hash-put! files (car input) #t)) (module-input-files ctx))
                   (expander-context-id ctx))))
        (ModuleDependencies id
          (list-sort (lambda (a b) (string<? (symbol->string a) (symbol->string b)))
            (hash-keys imports))
          (list-sort string<? (hash-keys files)))))
    (ModuleDependencies (make-symbol path) [] [])))

(def (module-dependencies->datum (dependencies : ModuleDependencies))
  => List
  ['module-dependencies 2
   (ModuleDependencies-id dependencies)
   (ModuleDependencies-imports dependencies)
   (ModuleDependencies-files dependencies)])

;; A malformed worker result is a build failure, not an incomplete dependency
;; graph that would allow a consumer to race its provider.
(def (datum->module-dependencies datum)
  (match datum
    (['module-dependencies 2 (? symbol? id) (? list? imports) (? list? files)]
     (unless (and (andmap symbol? imports) (andmap string? files))
       (error "invalid module dependencies" datum))
     (ModuleDependencies id imports files))
    (else (error "invalid module dependencies" datum))))

;; Call thunk with the parameters of the expander and the library for the target in opts. All of
;; it is in parameters, so another thread, or a call in thunk, can be for another target.
(def (call-with-compilation-target opts thunk)
  (def target (option-compilation-target opts))
  (def (run)
    (parameterize ((current-compilation-target target)
                   (current-portable-fixnums? (option-portable-fixnums? opts)))
      (thunk)))
  (if (eq? target 'js)
    (call-with-js-library run)
    (parameterize ((__current-load-path #f))
      (run))))

;; The user's library for a target, where gxc puts modules without -d
(def (user-libdir target)
  (path-expand (if (eq? target 'js) "lib/js" "lib") (gerbil-path)))

;; Expand a batch in one compiler process. Its module cache is shared only for
;; this process lifetime; the parent receives plain names and edges, never ASTs.
;; No optimizer, code generation, output directories or native jobs are needed.
(def (compile-dependency-graph (paths : List) (opts []))
  => List
  ['dependency-graph 1
   (call-with-compilation-target opts
     (lambda ()
       (call-with-syntactic-dependency-session
         (lambda ()
           (parameterize ((current-expander-compiling? #t)
                          (current-expander-postpone-bodies? #t))
             (let ((checked (make-hash-table-eq))
                   (default-pre (let (p (current-expander-module-prelude))
                                  (and (prelude-context? p) (expander-context-id p)))))
               (map (lambda (path)
                      (module-dependencies->datum
                        (or (syntactic-module-build-dependencies path default-pre)
                            (module-build-dependencies path checked))))
                 paths)))))))])

(def (dependency-graph-modules packet)
  (match packet
    (['dependency-graph 1 (? list? records)]
     (map datum->module-dependencies records))
    (else (error "invalid dependency graph from worker" packet))))

;; The result contains data only, so a source worker can write it for its parent.
;; Collection finishes after the complete module, including all phases, is emitted.
(def (compile-module-source (srcpath : :string) (opts []))
  => List
  (let ((outputs []) (jobs []))
    (parameterize ((current-compile-output-collector (lambda (path) (set! outputs (cons path outputs))))
                   (current-compile-native-job-collector (lambda (job) (set! jobs (cons job jobs)))))
      (compile-module srcpath [invoke-gsc: #f keep-scm: #t opts ...]))
    ['source-build 1 (reverse outputs) (reverse jobs)]))

(def (source-build-outputs result)
  (match result
    (['source-build 1 outputs _] (: outputs List))
    (else (error "invalid source build result" result))))

(def (source-build-native-jobs result)
  (match result
    (['source-build 1 _ jobs] (: jobs List))
    (else (error "invalid source build result" result))))

(def +gerbil-gsc+ #f)
(def (gerbil-gsc)
  (unless +gerbil-gsc+
    (set! +gerbil-gsc+ (getenv "GERBIL_GSC" default-gerbil-gsc)))
  +gerbil-gsc+)

(def +gerbil-gcc+ #f)
(def (gerbil-gcc)
  (unless +gerbil-gcc+
    (set! +gerbil-gcc+ (or (getenv "GERBIL_GCC" #f) (gambit-c-compiler))))
  +gerbil-gcc+)

;; The C compiler that Gambit was configured with, which gsc uses to compile
;; the objects we link; it is recorded in gambuild-C next to gsc.
(def (gambit-c-compiler (gsc (gerbil-gsc)))
  (or (gambuild-c-compiler (path-expand "gambuild-C" (path-directory gsc)))
      "gcc"))

(def (gambuild-c-compiler script)
  (def prefix "C_COMPILER=\"")
  (and (file-exists? script)
       (call-with-input-file script
         (lambda (port)
           (let lp ()
             (let (line (read-line port))
               (cond
                ((eof-object? line) #f)
                ((and (string-prefix? prefix line)
                      (string-suffix? "\"" line))
                 (let (cc (substring line (string-length prefix)
                                     (fx- (string-length line) 1)))
                   ;; a command with arguments can't be invoked as one program
                   (and (not (string-empty? cc))
                        (not (string-index cc #\space))
                        cc)))
                (else (lp)))))))))

(def (gambuild-preserve-none-or-clang?)
  (let* ((p1 (path-expand "gambuild-C" (path-directory (gerbil-gsc))))
         (p2 (path-expand "bin/gambuild-C" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
         (script (cond
                  ((file-exists? p1) p1)
                  ((file-exists? p2) p2)
                  (else #f))))
    (and script
         (call-with-input-file script
           (lambda (port)
             (let lp ()
               (let (line (read-line port))
                 (cond
                  ((eof-object? line) #f)
                  ((or (equal? line "CONF_PRESERVE_NONE=1")
                       (equal? line "CONF_PRESERVE_NONE=\"1\"")
                       (equal? line "BUILD_FEATURE_C_COMP=\"clang\""))
                   #t)
                  (else (lp))))))))))

(def +gerbil-ar+ #f)
(def (gerbil-ar)
  (unless +gerbil-ar+
    (set! +gerbil-ar+ (getenv "GERBIL_AR" default-gerbil-ar)))
  +gerbil-ar+)

(def (gerbil-rpath gerbil-libdir)
  (string-append
   (cond-expand (darwin "-Wl,-rpath,") (else "-Wl,-rpath="))
   gerbil-libdir))

;; The LDFLAGS that Gerbil was configured with, which Gambit records in its configure
;; command as 'LDFLAGS=...'. An executable links with them as gxi did, so that a library
;; from another prefix (-L) is also found when it runs (-Wl,-rpath=).
(def (gerbil-configured-ld-options (command (configure-command-string)))
  (let loop ((parts (string-split command #\')))
    (match parts
      ([part . rest]
       (if (and (fx> (string-length part) 8)
                (string=? (substring part 0 8) "LDFLAGS="))
         (filter not-string-empty?
                 (string-split (substring part 8 (string-length part)) #\space))
         (loop rest)))
      (else []))))

(def compiler-obj-suffix
  (cond-expand
    (visualc ".obj")
    (else ".o")))

; generates an `include` form for use in a source code, gsc's -e option etc.
; It takes care of windows paths where we need to escape the path.
; e.g. (displayln (include-source "d:\\gerbil\\mycode.scm")) should print
; (include "d:\\gerbil\\mycode.scm")
; instead of:
; (include "d:\gerbil\mycode.scm")
; which results in an error:
; *** ERROR -- Invalid escaped character: #\g
(def (include-source path)
  (string-append "(include " (object->string path) ")"))

(def gerbil-runtime-modules
  '("gerbil/runtime/gambit"
    "gerbil/runtime/util"
    "gerbil/runtime/table"
    "gerbil/runtime/control"
    "gerbil/runtime/system"
    "gerbil/runtime/c3"
    "gerbil/runtime/mop"
    "gerbil/runtime/mop-system-classes"
    "gerbil/runtime/error"
    "gerbil/runtime/interface"
    "gerbil/runtime/hash"
    "gerbil/runtime/thread"
    "gerbil/runtime/readtable"
    "gerbil/runtime/repl"
    "gerbil/runtime/loader"
    "gerbil/runtime/init"
    "gerbil/runtime"))

(def (delete-directory* dir)
  (delete-file-or-directory dir #t))

;; The targets that the code of Gerbil supports. An unknown target fails here, before any
;; expansion: a cond-expand with no clause for it would otherwise drop its definitions.
(def compilation-targets '(C js))

(def (option-compilation-target opts)
  (let (target (or (pgetq target: opts) 'C))
    (if (memq target compilation-targets)
      target
      (raise-compile-error "unsupported compilation target" target))))

;; gxc -portable and -portable-fixnums: the code has to work with the fixnums of every target
(def (option-portable-fixnums? opts)
  (and (or (pgetq portable: opts) (pgetq portable-fixnums: opts)) #t))

(def (target-fixnum-bounds target opts)
  (if (target-uses-portable-fixnums? target (option-portable-fixnums? opts))
    portable-fixnum-bounds
    native-fixnum-bounds))

;; Establish compilation options for one source path. Once expansion has
;; produced a module context, compile-top-module coordinates the passes over its
;; code.
(def (compile-module srcpath (opts []))
  (unless (string? srcpath)
    (raise-compile-error "Invalid module source path" srcpath))

  (let* ((outdir      (pgetq output-dir: opts))
         (invoke-gsc? (pgetq invoke-gsc: opts))
         (target      (option-compilation-target opts))
         (gsc-options (append
		       ["-target" (symbol->string target)]
		       (or (pgetq gsc-options: opts) [])))
         (keep-scm?   (pgetq keep-scm: opts))
         (verbosity   (pgetq verbose: opts))
         (optimize    (pgetq optimize: opts #t))
         (fast-call   (pgetq fast-call: opts (current-compile-fast-call)))
         (debug       (pgetq debug: opts))
         (parallel?   (pgetq parallel: opts)))

    (when outdir
      (with-driver-mutex (create-directory* outdir)))
    (when optimize
      (with-driver-mutex (optimizer-info-init!)))
    (parameterize ((current-compile-output-dir outdir)
                   (current-compile-invoke-gsc invoke-gsc?)
                   (current-compile-gsc-options gsc-options)
                   (current-compile-keep-scm keep-scm?)
                   (current-compile-verbose verbosity)
                   (current-compile-budgets (compiler-budgets opts))
                   (current-compile-warnings-as-errors (pgetq warnings-as-errors: opts))
                   (current-compile-warning-groups
                    (append (map compiler-warning-option (pgetq warning-groups: opts []))
                            compiler-warning-groups))
                   (current-compile-optimize optimize)
                   (current-compile-fast-call fast-call)
                   (current-compile-fixnum-bounds (target-fixnum-bounds target opts))
                   (current-compile-debug debug)
                   (current-compile-timestamp (compile-timestamp))
                   (current-compile-context `((compile-module ,srcpath)))
                   (current-compile-identifiers (make-bound-identifier-table))
                   (current-compile-parallel parallel?)
                   (current-expander-compiling? #t))
      (verbose "compile " srcpath)
      (call-with-compilation-target opts
        (lambda ()
          (let (ctx (with-driver-mutex
                      (let (ctx (import-module srcpath))
                        (if (module-context-code ctx)
                          (begin (core-finish-module-body! ctx) ctx)
                          (import-module srcpath #t)))))
            (compile-top-module ctx opts)
            (when outdir
              (copy-provided-files ctx outdir))))))))

;; A library that is used elsewhere needs the modules that its macros made in the cache of the user. The files that a macro names
;; together are from one build, and can't be mixed with those of another one, even if it had the same source. So either all of
;; them are there already, or all are copied.
(def (copy-provided-files ctx (outdir : :string))
  (def (same? (from : :string) (to : :string))
    (and (file-exists? to)
         (= (file-info-size (file-info to)) (file-info-size (file-info from)))
         (equal? (read-file-u8vector to) (read-file-u8vector from))))
  ;; The loader compares the times of the files of a module: with other times it can take the Scheme code and not the object
  (def (same-time? (from : :string) (to : :string))
    (def (time path) (time->seconds (file-info-last-modification-time (file-info path))))
    (< (abs (- (time to) (time from))) .001))
  (def (copy! (from : :string) (to : :string))
    (create-directory* (path-directory to))
    (let (info (file-info from))
      (replace-output-file to
        (lambda (tmp)
          (copy-file from tmp)
          (file-last-access-and-modification-times-set!
           tmp (file-info-last-access-time info) (file-info-last-modification-time info))))))
  ;; Another process can copy at the same time, or make the entry of the cache again. So look at all of them after a copy too,
  ;; but not at the times: a file system can have coarser ones than that of the cache.
  (def (copy-together! files)
    (let loop ((tries 10))
      (when (fxzero? tries)
        (raise-compile-error "The files of a module change while they are copied" (cdar files)))
      (for-each (match <> ([from . to] (copy! from to))) files)
      (unless (andmap (match <> ([from . to] (same? from to))) files)
        (loop (fx1- tries)))))
  (for-each
    (match <>
      ([(? string? root) . files]
       (when (file-exists? root)
         (unless (equal? (path-normalize root) (path-normalize outdir))
           (let (files (map (lambda (file) (cons (path-expand file root) (path-expand file outdir))) files))
             (unless (andmap (match <> ([from . to] (and (same? from to) (same-time? from to)))) files)
               (copy-together! files)))))))
    (module-provided-files ctx)))

(def (compile-exe srcpath (opts []))
  (unless (string? srcpath)
    (raise-compile-error "Invalid module source path" srcpath))

  (let* ((outdir      (pgetq output-dir: opts))
         (invoke-gsc? (pgetq invoke-gsc: opts))
         (target      (option-compilation-target opts))
         (gsc-options (append
		       ["-target" (symbol->string target)]
		       (or (pgetq gsc-options: opts) [])))
         (keep-scm?   (pgetq keep-scm: opts))
         (verbosity   (pgetq verbose: opts))
         (debug       (pgetq debug: opts))
         (parallel?   (pgetq parallel: opts)))
    (when outdir
      (with-driver-mutex (create-directory* outdir)))
    (parameterize ((current-compile-output-dir outdir)
                   (current-compile-invoke-gsc invoke-gsc?)
                   (current-compile-fixnum-bounds (target-fixnum-bounds target opts))
                   (current-compile-gsc-options gsc-options)
                   (current-compile-keep-scm keep-scm?)
                   (current-compile-verbose verbosity)
                   (current-compile-budgets (compiler-budgets opts))
                   (current-compile-warnings-as-errors (pgetq warnings-as-errors: opts))
                   (current-compile-warning-groups
                    (append (map compiler-warning-option (pgetq warning-groups: opts []))
                            compiler-warning-groups))
                   (current-compile-debug debug)
                   (current-compile-timestamp (compile-timestamp))
                   (current-compile-context `((compile-exe ,srcpath)))
                   (current-compile-identifiers (make-bound-identifier-table))
                   (current-compile-parallel parallel?)
                   (current-expander-compiling? #t))
      (verbose "compile exe " srcpath)
      (call-with-compilation-target opts
        (lambda ()
          (compile-executable-module
           (with-driver-mutex
             (let (ctx (import-module srcpath))
               (if (module-context-code ctx)
                 (begin (core-finish-module-body! ctx) ctx)
                 (import-module srcpath #t))))
           opts))))))

(def (compile-executable-module ctx opts)
  (cond
   ((eq? (current-compilation-target) 'js)
    (compile-executable-module/js ctx opts))
   ((pgetq full-program-optimization: opts)
    (compile-executable-module/full-program-optimization ctx opts))
   (else
    (compile-executable-module/separate ctx opts))))

(def (module-build-options (modules : List))
  ;; The first datum in a .ldd is the linker argument list. A second,
  ;; optional string holds the module's -cc-options for whole-program builds.
  (def system-options
    (cond-expand
     ((or freebsd netbsd) ["-lutil" "-lm" "-lpthread"])
     ;; the static winpthread, as its DLL isn't a part of Windows
     ((or windows mingw64 mingw32)
      ["-lws2_32" "-lnetapi32" "-lwinmm" "-lm" "-l:libwinpthread.a"])
     (else ["-ldl" "-lm"])))
  (let loop ((rest modules) (cc []) (ld system-options))
    (match rest
      ([scm . rest]
       (let (path (string-append (path-strip-extension scm) ".ldd"))
         (if (file-exists? path)
           (let-values (((libs flags)
                         (call-with-input-file path
                           (lambda (port)
                             (let (libs (read port))
                               (values libs (read port)))))))
             (loop rest
                   (if (eof-object? flags) cc (cons* flags "-cc-options" cc))
                   (append libs ld)))
           (loop rest cc ld))))
      (else (values (reverse cc) (order-link-options ld))))))

(def (module-link-options modules)
  (let-values (((cc ld) (module-build-options modules)))
    ld))

(def (order-link-options (options : List))
  ;; Modules are linked dependency first. Unix archive search needs libraries
  ;; requested by their dependents first, keeping the last mention of a library.
  ;; Preserve groups, framework operands and other positional linker options.
  (if (andmap (lambda ((opt : :string))
                (or (string-prefix? "-l" opt) (string-prefix? "-L" opt)))
              options)
    (let loop ((rest options) (dirs []) (result []))
      (match rest
        ([opt . rest]
         (cond
          ((string-prefix? "-L" opt)
           (if (member opt dirs)
             (loop rest dirs result)
             (loop rest (cons opt dirs) (cons opt result))))
          ((member opt rest)
           (loop rest dirs result))
          (else
           (loop rest dirs (cons opt result)))))
        (else (reverse result))))
    options))

(def (make-atomic-temp-path target)
  (string-append (path-strip-extension target)
                 ".tmp."
                 (number->string (##os-getpid))
                 "."
                 (symbol->string (gensym))
                 (path-extension target)))

;; macOS SIP strips DYLD_* across /bin/sh, /usr/bin/env, and lockf.
;; Forward active DYLD paths as explicit argv to env so non-SIP tools
;; (e.g. gsc, gxc) retain them during clean shared builds.
(def (preserve-dyld-command args)
  (cond-expand
   (darwin
    (let lp ((vars '("DYLD_LIBRARY_PATH" "DYLD_FALLBACK_LIBRARY_PATH")) (dyld []))
      (match vars
        ([var . rest]
         (let (val (getenv var #f))
           (lp rest
               (if (and val (fx> (string-length val) 0))
                 (cons (string-append var "=" val) dyld)
                 dyld))))
        (else
         (let (dyld (reverse dyld))
           (cond
            ((null? dyld) args)
            ((and (pair? args) (equal? (car args) "env"))
             (cons "env" (append dyld (cdr args))))
            (else
             (cons "env" (append dyld args)))))))))
   (else args)))

(cond-expand
  ((or windows mingw64 mingw32)
   ;; There is no flock or sh. Concurrent builds may both compile an object, but
   ;; they publish it by an atomic rename. That fails while another process reads
   ;; the target, which is fine when it is up to date by then.
   (def (invoke-with-object-file-lock lock-path target source program arguments)
     (def (fresh?)
       (and (file-exists? target) (not (file-newer? source target))))
     (unless (fresh?)
       (let (tmp (make-atomic-temp-path target))
         (unwind-protect
           (begin
             (invoke program (arguments tmp))
             (with-catch
              (lambda (exn) (unless (fresh?) (raise exn)))
              (cut rename-file tmp target)))
           (when (file-exists? tmp)
             (delete-file tmp)))))))
  (else
   (def object-file-lock-command
     (delay-atomic
       (cond
        ((zero? (shell-command "command -v flock >/dev/null 2>&1")) '("flock"))
        ((zero? (shell-command "command -v lockf >/dev/null 2>&1")) '("lockf" "-k"))
        (else (raise-compile-error "Object compilation requires flock or lockf on PATH" #f)))))

   ;; Keep the lock file: waiters must all lock the same inode. Recheck
   ;; freshness inside the lock and publish via atomic rename so concurrent
   ;; builds reuse compiled outputs without racing on partial writes.
   (def (invoke-with-object-file-lock lock-path target source program arguments)
     (let ((command (force object-file-lock-command))
           (tmp (make-atomic-temp-path target)))
       (invoke (car command)
         [(cdr command) ... lock-path "/bin/sh" "-c"
          "src=$1; dst=$2; tmp=$3; shift 3
           [ ! -f \"$dst\" ] || [ \"$src\" -nt \"$dst\" ] || exit 0
           trap 'rm -f \"$tmp\"' EXIT
           \"$@\" && mv -f \"$tmp\" \"$dst\""
          "sh" source target tmp (preserve-dyld-command [program (arguments tmp) ...]) ...])))))

(def (writable-lock-path? lock-path)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (let (dir (path-directory lock-path))
       (and (not (fxzero? (fxand (file-info-mode (file-info dir)) #o222)))
            (let (port (open-output-file [path: lock-path append: #t create: 'maybe]))
              (close-output-port port)
              #t))))))

;; The stub and its intermediate files sit beside the executable. The stub is
;; written without a lock, so no other build can be waiting on its object
;; locks once the link is done.
(def (delete-exe-stub-files (output-scm : :string) keep-scm? (files : List))
  (for-each (lambda (file) (when (file-exists? file) (delete-file file))) files)
  (unless keep-scm?
    (delete-file output-scm)))

;; The program's stub: it starts the runtime with the modules that are linked in, and calls main.
(def (generate-separate-stub ctx builtin-modules)
  (let (mod-main (find-runtime-symbol ctx 'main))
    (write `(define builtin-modules (quote ,builtin-modules)))
    (write `(define (gerbil-main)
              (with-unwind-protect
               (lambda ()
                 (gerbil-runtime-init! builtin-modules)
                 (apply ,mod-main (cdr (command-line))))
               (lambda ()
                 (with-catch void (lambda () (force-output (current-output-port))))
                 (with-catch void (lambda () (force-output (current-error-port))))))))
    (write '(gerbil-main))
    (newline)))

;; The same for a whole program in one file, which includes its modules.
(def (generate-full-program-stub ctx opts deps)
  (def (reset-declare)
    '(declare
       (gambit-scheme)
       (block)
       (core)
       (inline)
       (inline-primitives)
       (inlining-limit 350)
       (constant-fold)
       (lambda-lift)
       (standard-bindings)
       (extended-bindings)
       (run-time-bindings)
       (safe)
       (interrupts-enabled)
       (proper-tail-calls)
       (not generative-lambda)
       (optimize-dead-local-variables)
       (optimize-dead-definitions)
       (generic)
       (mostly-fixnum-flonum)))

  (def (user-declare)
    (let* ((gsc-opts (pgetq gsc-options: opts))
           (gsc-prelude (and gsc-opts (member "-prelude" gsc-opts)))
           (gsc-prelude
            (and gsc-prelude
                 (read (open-input-string (cadr gsc-prelude))))))
      (let lp ((rest [gsc-prelude]) (user-decls []))
        (match rest
          ([expr . rest]
           (match expr
             (['declare . decls]
              (lp rest (foldl cons user-decls decls)))
             (['begin . exprs]
              (lp (append exprs rest) user-decls))
             (else
              (lp rest user-decls))))
          (else
           (if (null? user-decls)
             #f
             (cons 'declare (reverse user-decls))))))))

  (let ((mod-main (find-runtime-symbol ctx 'main))
        (reset-decl (reset-declare))
        (user-decl (user-declare)))
    (for-each
      (lambda (dep)
        (write '(##namespace ("")))
        (newline)
        (write reset-decl)
        (newline)
        (when user-decl
          (write user-decl)
          (newline))
        (write `(include ,dep))
        (newline))
      deps)
    (write `(define (gerbil-main)
              ;; we don't know what the tree shaker will throw out
              ;; so we cannot assume that compiled in modules are fully present
              ;; thus we initialize the runtime with an empty builtin module list
              ;; so that the user can actually load things if he needs to
              (gerbil-runtime-init! '())
              (apply ,mod-main (cdr (command-line)))))
    (write '(gerbil-main))
    (newline)))

(def (compile-executable-module/js ctx opts)
  (let* ((full? (pgetq full-program-optimization: opts))
         (output-bin (path-expand (or (pgetq output-file: opts)
                                      (string-append (compile-exe-output-file ctx opts) ".js"))))
         (output-scm (string-append output-bin "__exe.scm"))
         (keep-scm? (current-compile-keep-scm))
         (libdir (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
         ;; Code for C can't be used, neither the distribution's nor the user's.
         (modules (resolve-link-modules ctx (js-distribution-libdir) (not full?)
                                        exclude: [libdir (user-libdir 'C)] interfaces: libdir))
         (sources (filter-map cdr modules))
         (gsc-options
          (js-gsc-options
           ;; with -debug-source, a program prints each basic block that it enters
           (parameterize ((current-compile-debug #f)) (gsc-link-options))
           (include-source (path-expand "_gambit#.scm" libdir)))))
    (with-driver-mutex (create-directory* (path-directory output-bin)))
    (with-output-to-scheme-file output-scm
      (if full?
        (cut generate-full-program-stub ctx opts sources)
        (cut generate-separate-stub ctx (map car modules))))
    (when (current-compile-invoke-gsc)
      ;; It can run later, without the parameters of this call.
      (let* ((gsc (gerbil-gsc))
             (compile-it
              (lambda ()
                (call-with-cleanup
                 (lambda ()
                   (call-with-cached-gsc gsc output-scm
                     (lambda (compile-file)
                       (link-js-program output-bin output-scm (if full? [] sources) gsc-options
                                        (cut invoke gsc <>) compile-file))))
                 (cut delete-exe-stub-files output-scm keep-scm? [])))))
        (if (current-compile-parallel)
          (add-compile-job! compile-it)
          (compile-it))))))

;; Call proc with a procedure that makes a file from another with gsc, unless it is there and
;; newer, and returns its path. As for the objects of C, that is shared by all builds if its
;; directory can be written, and otherwise only for this program.
(def (call-with-cached-gsc gsc output-scm proc)
  (def private #f)
  (def (compile-file source target arguments)
    (let (lock (string-append target ".lock"))
      (cond
       ((and (file-exists? target) (not (file-newer? source target)))
        target)
       ((writable-lock-path? lock)
        (invoke-with-object-file-lock lock target source gsc arguments)
        target)
       (else
        (unless private
          (set! private
            (create-temporary-directory
             [path: (string-append output-scm ".objects") permissions: #o700])))
        (let (tmp (path-expand (path-strip-directory target) private))
          (invoke gsc (arguments tmp))
          tmp)))))
  (call-with-cleanup
   (cut proc compile-file)
   (lambda ()
     (when (and private (file-exists? private))
       (delete-directory* private)))))

(def (compile-executable-module/separate ctx opts)
  (def (replace-extension path ext)
    (string-append (path-strip-extension path) ext))

  (def (replace-extension-with-c path)
    (replace-extension path ".c"))

  (def (replace-extension-with-object path)
    (replace-extension path compiler-obj-suffix))

  (def (compile-stub output-scm output-bin)
    (let* ((keep-scm?        (current-compile-keep-scm))
           (gerbil-home      (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
           (gerbil-libdir    (path-expand "lib" gerbil-home))
           (gerbil-staticdir (path-expand "static" gerbil-libdir))
           (modules          (resolve-link-modules ctx gerbil-libdir #t))
           (link-modules     (filter-map cdr modules))
           (output-bin       (path-expand output-bin))
           (output-scm       (path-expand output-scm))
           (output-c         (replace-extension-with-c output-scm))
           (output-o         (replace-extension-with-object output-scm))
           (output_-c        (replace-extension output-scm "_.c"))
           (output_-o        (replace-extension output-scm (string-append "_" compiler-obj-suffix)))
           (gsc-link-opts    (gsc-link-options))
           (gambit-sharp     (path-expand "lib/_gambit#.scm" gerbil-home))
           (include-gambit-sharp (include-source gambit-sharp))
           (gsc-gx-macros
            (let (base ["-e" include-gambit-sharp
                        "-e" "(define-cond-expand-feature|gerbil-separate-compilation|)"])
              (if (gerbil-runtime-smp?)
                (cons* "-e" "(define-cond-expand-feature|enable-smp|)" base)
                base)))
           (gsc-c-opts       (append gsc-link-opts gsc-gx-macros))
           (gsc-cc-opts      (gsc-cc-options static: #f))
           (gsc-static-opts  (gsc-static-include-options gerbil-staticdir))
           (output-ld-opts   (gcc-ld-options))
           (configured-ld-opts (gerbil-configured-ld-options))
           (rpath (gerbil-rpath gerbil-libdir))
           (builtin-modules  (map car modules)))

      (def (compile-stub-obj c-path)
        (invoke (gerbil-gsc)
                ["-obj" gsc-cc-opts ... gsc-static-opts ... c-path]))

      (with-driver-mutex (create-directory* (path-directory output-bin)))
      (with-output-to-scheme-file output-scm
                                  (cut generate-separate-stub ctx builtin-modules))
      (when (current-compile-invoke-gsc)
        (let* ((parallel? (current-compile-parallel))
               (env-cores (let (n (string->number (getenv "GERBIL_BUILD_CORES" "1")))
                            (if (and (fixnum? n) (> n 0)) n 1)))
               (max-prep-workers
                (cond
                 ((and (fixnum? parallel?) (> parallel? 0)) parallel?)
                 (parallel? (min env-cores 4))
                 (else env-cores)))
               (compile-it
                (lambda ()
                  (let ((private #f)
                        (private-mx (make-mutex 'separate-private-dir)))
                    (def (ensure-private!)
                      (with-lock private-mx
                        (lambda ()
                          (unless private
                            (set! private
                              (create-temporary-directory
                               [path: (string-append output-scm ".objects") permissions: #o700])))
                          private)))
                    (def (module-fresh? scm)
                      (let ((c (replace-extension-with-c scm))
                            (o (replace-extension-with-object scm)))
                        (and (file-exists? c) (file-exists? o)
                             (not (file-newer? scm c)) (not (file-newer? c o)))))
                    ;; Writable static directories reuse .c/.o across builds under
                    ;; a shared lock with atomic publication. Read-only directories
                    ;; emit into a per-executable private temporary directory.
                    (def (prepare-module scm)
                      (let* ((c (replace-extension-with-c scm))
                             (o (replace-extension-with-object scm))
                             (lock (string-append o ".lock"))
                             (ref (path-strip-directory (path-strip-extension scm))))
                        (def (compile-c output)
                          ["-c" "-o" output "-module-ref" ref "-linker-name" ref
                           gsc-c-opts ... scm])
                        (def (compile-object input output)
                          (let-values (((cc _) (module-build-options [scm])))
                            ["-obj" "-o" output cc ... gsc-cc-opts ... gsc-static-opts ...
                             (gsc-source-include-options [scm]) ... input]))
                        (def cas-static (__driver-cas-static-hook))
                        (def (cas-static-cc-opts)
                          (let-values (((cc _) (module-build-options [scm])))
                            [cc ... gsc-cc-opts ... gsc-static-opts ...
                             (gsc-source-include-options [scm]) ...]))
                        (cond
                         ;; Reuse depends on freshness, independently of who owns the ID.
                         ((and (file-exists? c) (file-exists? o)
                               (not (file-newer? scm c)) (not (file-newer? c o)))
                          [scm c o])
                         ((and cas-static (not (writable-lock-path? lock)))
                          (let* ((tmp (path-expand (path-strip-directory c) (ensure-private!)))
                                 (obj (replace-extension-with-object tmp)))
                            (unless (cas-static scm tmp obj ref gsc-c-opts (cas-static-cc-opts))
                              (invoke (gerbil-gsc) (compile-c tmp))
                              (invoke (gerbil-gsc) (compile-object tmp obj)))
                            [scm tmp obj]))
                         ((writable-lock-path? lock)
                          (unless (and cas-static
                                       (if (current-compile-static-cas-hook)
                                         (cas-static scm c o ref gsc-c-opts (cas-static-cc-opts))
                                         (cas-static scm c o ref gsc-c-opts (cas-static-cc-opts) lock)))
                            (invoke-with-object-file-lock lock c scm (gerbil-gsc) compile-c)
                            (invoke-with-object-file-lock lock o c (gerbil-gsc) (cut compile-object c <>)))
                          [scm c o])
                         (else
                          (let* ((tmp (path-expand (path-strip-directory c) (ensure-private!)))
                                 (obj (replace-extension-with-object tmp)))
                            (invoke (gerbil-gsc) (compile-c tmp))
                            (invoke (gerbil-gsc) (compile-object tmp obj))
                            [scm tmp obj])))))
                    (def (prepare-modules scms)
                      (let* ((n (length scms))
                             (results (make-vector n #f))
                             (stale []))
                        (let lp ((rest scms) (i 0))
                          (match rest
                            ([scm . more]
                             (if (module-fresh? scm)
                               (vector-set! results i
                                 [scm (replace-extension-with-c scm)
                                      (replace-extension-with-object scm)])
                               (set! stale (cons (cons i scm) stale)))
                             (lp more (fx1+ i)))
                            (else (void))))
                        (let ((workers (min max-prep-workers (length stale))))
                          (cond
                           ((<= workers 1)
                            (for-each (lambda (p)
                                        (vector-set! results (car p) (prepare-module (cdr p))))
                                      (reverse stale)))
                           (else
                            (let* ((ordered
                                    (list-sort!
                                     (lambda (a b)
                                       (> (with-catch (lambda (_) 0) (cut file-size (cdr a)))
                                          (with-catch (lambda (_) 0) (cut file-size (cdr b)))))
                                     stale))
                                   (q ordered)
                                   (mx (make-mutex 'separate-prepare-queue))
                                   (failed #f))
                              (def (next-item!)
                                (with-lock mx
                                  (lambda ()
                                    (if (or failed (null? q))
                                      #f
                                      (let (x (car q))
                                        (set! q (cdr q))
                                        x)))))
                              (def (worker-loop)
                                (let lp ()
                                  (alet (item (next-item!))
                                    (vector-set! results (car item) (prepare-module (cdr item)))
                                    (lp))))
                              (let ((threads
                                     (let lp ((k 0) (acc []))
                                       (if (fx< k workers)
                                         (lp (fx1+ k)
                                             (cons
                                              (thread-start!
                                               (make-thread
                                                (lambda ()
                                                  (with-catch
                                                   (lambda (exn)
                                                     (with-lock mx
                                                       (lambda ()
                                                         (unless failed (set! failed exn))
                                                         (set! q []))))
                                                   worker-loop))
                                                `(prepare-module: ,k)))
                                              acc))
                                         (reverse acc)))))
                                (for-each join! threads)
                                (when failed (raise failed)))))))
                        (vector->list results)))
                    (unwind-protect
                      (let* ((resolved (prepare-modules link-modules))
                           (all-scm  (map car resolved))
                           (all-c    (map cadr resolved))
                           (all-o    (map caddr resolved)))
                      (invoke (gerbil-gsc)
                              ["-link"
                               gsc-link-opts ...
                               all-c ...
                               output-scm])
                      (for-each compile-stub-obj [output-c output_-c])
                      (let* ((all-link-objs [all-o ... output-o output_-o])
                             (link-tail-args [output-ld-opts ...
                                              configured-ld-opts ...
                                              (if (gerbil-enable-shared?) [rpath] []) ...
                                              "-L" gerbil-libdir "-lgambit"
                                              (module-link-options all-scm) ...])
                             (do-link!
                              (lambda ((extra-ld-args []))
                                (invoke (gerbil-gcc)
                                        ["-w" "-o" output-bin
                                         all-link-objs ...
                                         extra-ld-args ...
                                         link-tail-args ...])))
                             (cas-exe-link (__driver-cas-exe-link-hook)))
                        (if cas-exe-link
                          (cas-exe-link (gerbil-gcc) all-link-objs link-tail-args output-bin do-link! #t)
                          (do-link!)))
                      ;; clean up
                      (for-each delete-file [output-c output_-c output-o output_-o])
                      (delete-exe-stub-files output-scm keep-scm? []))
                    (when (and private (file-exists? private))
                      (delete-directory* private)))))))
          (if parallel?
            (add-compile-job! compile-it)
            (compile-it))))))

  (let* ((output-bin (compile-exe-output-file ctx opts))
         (output-scm (string-append output-bin "__exe.scm")))
    (compile-stub output-scm output-bin)))

(def (compile-executable-module/full-program-optimization ctx opts)
  (def (compile-stub output-scm output-bin)
    (let* ((keep-scm? (current-compile-keep-scm))
           (gerbil-home (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
           (gerbil-libdir (path-expand "lib" gerbil-home))
           (sources (filter-map cdr (resolve-link-modules ctx gerbil-libdir #f)))
           (gambit-sharp (path-expand "lib/_gambit#.scm" gerbil-home))
           (include-gambit-sharp (include-source gambit-sharp))
           (output-base (string-append (path-strip-extension output-scm)))
           (output-c (string-append output-base ".c"))
           (output-o (string-append output-base compiler-obj-suffix))
           (output-c_ (string-append output-base "_.c"))
           (output-o_ (string-append output-base (string-append "_" compiler-obj-suffix)))
           (gsc-link-opts (gsc-link-options))
           (gsc-cc-opts (gsc-cc-options static: #t))
           (gsc-static-opts (gsc-static-include-options (path-expand "static" gerbil-libdir)))
           (output-ld-opts (gcc-ld-options))
           (configured-ld-opts (gerbil-configured-ld-options))
           (gsc-gx-macros
            (if (gerbil-runtime-smp?)
              ["-e" "(define-cond-expand-feature|enable-smp|)"
               "-e" include-gambit-sharp]
              ["-e" include-gambit-sharp]))
           (gsc-link-opts
            (append gsc-link-opts gsc-gx-macros))
           (rpath
            (gerbil-rpath gerbil-libdir)))
      (with-driver-mutex (create-directory* (path-directory output-bin)))
      (with-output-to-scheme-file output-scm
        (cut generate-full-program-stub ctx opts sources))
      (when (current-compile-invoke-gsc)
        (let (compile-it
              (lambda ()
                (invoke (gerbil-gsc)
                        ["-link" "-o" output-c_ gsc-link-opts ... output-scm])
                (let-values (((cc ld) (module-build-options sources)))
                  (invoke (gerbil-gsc)
                          ["-obj" cc ... gsc-cc-opts ... gsc-static-opts ...
                           (gsc-source-include-options sources) ...
                           output-c output-c_])
                  (invoke (gerbil-gcc)
                          ["-w" "-o" output-bin
                           output-o output-o_ output-ld-opts ... configured-ld-opts ...
                           (if (gerbil-enable-shared?) [rpath] []) ...
                           "-L" gerbil-libdir "-lgambit" ld ...]))
                (delete-exe-stub-files output-scm keep-scm?
                                       [output-c output-c_ output-o output-o_])))
          (if (current-compile-parallel)
            (add-compile-job! compile-it)
            (compile-it))))))

  (let* ((output-bin (compile-exe-output-file ctx opts))
         (output-scm (string-append output-bin "__exe.scm")))
    (compile-stub output-scm output-bin)))

(def (find-export-binding ctx id)
  (cond
   ((find (match <>
            ((module-export _ _ 0 (eq? id)) #t)
            (else #f))
          (module-context-export ctx))
    => core-resolve-module-export)
   (else #f)))

(def (find-runtime-symbol ctx id)
  (cond
   ((find-export-binding ctx id)
    => (lambda (bind)
         (unless (runtime-binding? bind)
           (raise-compile-error "export is not a runtime binding" id))
         (binding-id bind)))
   (else
    (raise-compile-error "module does not export symbol"
                         (expander-context-id ctx) id))))

(def (static-module-search-path staticdir)
  (let* ((dirs (load-path))
         (dirs
          (let (user-libpath (getenv "GERBIL_PATH" #f))
            ;; this might have changed if we programmatically set it
            ;; can happen in tests
            (if user-libpath
              (let (user-libpath (user-libdir (current-compilation-target)))
                (if (member user-libpath dirs)
                  dirs
                  (cons user-libpath dirs)))
              dirs)))
         (dirs
          (cond
           ((current-compile-output-dir)
            => (cut cons <> dirs))
           (else dirs)))
         (dirs (map (cut path-expand "static" <>) dirs)))
    (if (member staticdir dirs) dirs (append dirs [staticdir]))))

;; Both executable linkers must choose the same implementation. Keep the
;; builtin IDs of empty re-exports, but omit them from the native inputs.
;; Those in the libraries to exclude can't be used, unless the output goes there too. The
;; interfaces of modules can be in another library than their code.
(def (resolve-link-modules ctx libdir separate? exclude: (exclude []) interfaces: (interfaces libdir))
  (def staticdir (path-expand "static" libdir))
  (def dirs
    (let ((excluded (map (cut path-expand "static" <>) exclude))
          (output (path-expand "static" (or (current-compile-output-dir) "."))))
      (filter (lambda (dir) (or (equal? dir output) (not (member dir excluded))))
              (static-module-search-path staticdir))))
  (def seen (make-hash-table))
  (def result [])

  ;; A new std/ ID is an overlay. A replacement can disagree with callers
  ;; already compiled against the installed interface (including fast calls).
  ;; Test ownership against distribution files, never cached C or object files.
  (def (check-origin id selected installed)
    (def (same-file?)
      (and (file-exists? installed)
           (equal? (path-normalize selected) (path-normalize installed))))
    (unless (equal? selected installed)
      (cond
       ((or (equal? id "gerbil") (string-prefix? "gerbil/" id))
        (unless (same-file?)
          (raise-compile-error "the :gerbil namespace is reserved" id selected installed)))
       ((or (equal? id "std") (string-prefix? "std/" id))
        (when (and (file-exists? installed) (not (same-file?)))
          (raise-compile-error "cannot replace an installed :std module" id selected installed))))))

  (def (resolve id)
    (let (file (string-append (static-module-name id) ".scm"))
      (let lp ((rest dirs))
        (match rest
          ([dir . rest]
           (let (path (path-expand file dir))
             (if (file-exists? path)
               (begin
                 (check-origin id path (path-expand file staticdir))
                 path)
               (lp rest))))
          (else (raise-compile-error "cannot find static module" id file))))))

  (def (add! mod)
    (let* ((runtime? (string? mod))
           (id (if runtime? mod (symbol->string (expander-context-id mod)))))
      ;; Check the imported interface independently: the load path may
      ;; supply only an .ssi while the static source comes from Gerbil.
      (when (module-context? mod)
        (alet (path (module-source-path mod))
          (when (equal? (path-extension path) ".ssi")
            (let* ((owner (module-file-id (expander-context-id mod)))
                   (ssi (string-append (module-id->path-string owner) ".ssi")))
              (check-origin id path
                            (let (installed (path-expand ssi libdir))
                              (if (file-exists? installed)
                                installed
                                (path-expand ssi interfaces))))))))
      (unless (hash-get seen id)
        (hash-put! seen id #t)
        (let* ((scm (resolve id))
               (core? (and separate? (string-prefix? "gerbil/core" id)))
               (source (and (not core?) (or runtime? (eq? ctx mod) (not (file-empty? scm))) scm)))
          (set! result (cons (cons id source) result))))))
  (for-each add! gerbil-runtime-modules)
  (for-each add! (core-runtime-module-deps ctx))
  (add! ctx)
  (reverse! result))

(def (file-empty? path)
  (zero? (file-info-size (file-info path #t))))

;; This is the boundary between expansion and compilation. Verify the expanded
;; tree, optionally optimize it, then assign names shared by all output
;; sections. The .ssi describes bindings for the expander and the .ssxi supplies
;; facts to later compiler invocations.
(def (compile-top-module ctx opts)
  (with-driver-mutex (core-finish-module-body! ctx))
  (parameterize ((current-expander-context ctx)
                 (current-expander-phi 0)
                 ;; Verification and SSXI generation need the same declaration tables.
                 (current-compile-optimizer-info
                  (if (current-compile-optimize)
                    (current-compile-optimizer-info)
                    (make-optimizer-info)))
                 (current-expander-marks [])
                 (current-compile-symbol-table
                  (make-symbol-table))
                 (current-compile-runtime-sections
                  (make-hash-table-eq))
                 ;; not tried for other targets
                 (current-compile-keyword-entries
                  (and (eq? (current-compilation-target) 'C) (make-hash-table-eq)))
                 (current-compile-runtime-names
                  (make-hash-table)))
    ;; The distributed bootstrap must respect the target build's host policy.
    (def method-modules
      (and (eq? (current-compilation-target) 'C) hybrid-hosts?
           (not (pgetq portable: opts)) (make-hash-table-eq)))
    (def source-records
      (begin
        (verbose "compile " (expander-context-id ctx))
        (with-driver-mutex
          (optimize! ctx (current-compile-optimize) method-modules))))
    (collect-bindings ctx)

    (compile-runtime-code ctx method-modules)
    ;; A failed rebuild must never pair a new SSI with stale effects.
    (let (path (compile-output-file ctx #f ".ssxi"))
      (hash-remove! compiled-ssxi-sources (path-expand path))
      (remove-output-file path))
    (compile-meta-code ctx)

    (compile-ssxi-code ctx ['begin (apply-generate-ssxi (module-context-code ctx)) source-records ...])))

(def (collect-bindings ctx)
  (apply-collect-bindings
   (module-context-code ctx)))

;; An explicit host choice applies to every module. Gerbil's
;; --enable-multiple-hosts reaches Gambit as --disable-single-host.
;; Under multi-host preserve_none, --enable-trust-c-tco, or Clang, keep
;; multi-host so generated C preserves direct tail jumps, Two-Stage PCH, and
;; GVM host sharding.
(def hybrid-hosts?
  (and (not (find (lambda (arg)
                    (or (equal? arg "--disable-single-host")
                        (equal? arg "--enable-single-host")
                        (string-prefix? "--enable-single-host=" arg)
                        (equal? arg "--enable-trust-c-tco")))
                  (string-split (configure-command-string) #\')))
       (not (gambuild-preserve-none-or-clang?))))

;; Keep local calls in a single C function for small, single-entry programs.
;; Ignore syntax, re-exports and duplicate names for the same binding.
;; Registered methods are additional entry points outside the export list.
(def (single-entry-module? ctx)
  (let lp ((rest (module-context-export ctx)) (entry #f))
    (match rest
      ([out . rest]
       (let (bind (and (fxzero? (module-export-phi out)) (core-resolve-module-export out)))
         (cond
          ((not (and (module-binding? bind) (eq? ctx (module-binding-context bind))))
           (lp rest entry))
          ((or (not entry) (eq? entry bind))
           (lp rest bind))
          (else #f))))
      (else #t))))

;; Generate a loader even for a module with no runtime expressions of its own.
;; If a phase-zero body exists, record its section for the interface and load it
;; after its dependencies.
(def (compile-runtime-code ctx method-modules)
  (def (compile1 ctx)
    (let* ((code (module-context-code ctx))
           (rtm  (let (idstr (module-id->path-string (expander-context-id ctx)))
                   (string-append idstr "~0")))
           (rtc? (apply-find-runtime-code code)))
      (when rtc?
        (hash-put! (current-compile-runtime-sections) ctx rtm))
      (generate-runtime-code ctx code (and rtc? rtm))))

  (def (generate-runtime-code ctx code rtm)
    (let* ((runtime-code? (and rtm #t))
           (lifts (box []))
           (runtime-code
            (and runtime-code?
                 (parameterize ((current-expander-context ctx)
                                (current-expander-phi 0)
                                (current-compile-lift lifts)
                                (current-compile-marks (make-hash-table-eq))
                                (current-compile-fixed-entries
                                 (and (current-compile-optimize)
                                      (current-compile-fast-call)
                                      (eq? (current-compilation-target) 'C)
                                      (optimizer-info-fixed-entries (current-compile-optimizer-info)))))
                   (apply-generate-runtime code))))
           (runtime-code
            (and runtime-code?
                 (if (null? (unbox lifts))
                   runtime-code
                   ['begin (reverse (unbox lifts)) ... runtime-code])))
           (loader-code
            (parameterize ((current-expander-context ctx))
              (apply-generate-loader code)))
           (loader-code
            ['begin loader-code (if runtime-code? ['load-module rtm] '(begin))])
           (scm0 (compile-output-file ctx 0 ".scm"))
           (scmrt (compile-output-file ctx #f ".scm"))
           (scms (compile-static-output-file ctx)))
      (when runtime-code?
        ;; Gambit knows the final label count after lifting and inlining.
        ;; Keep the choice with the Scheme source for static builds too.
        (compile-scm-file scm0
          (if (and method-modules (not (hash-get method-modules ctx)) (single-entry-module? ctx))
            ['begin '(##meta-info cc-options "-D___SINGLE_HOST -D___SINGLE_HOST_LIMIT=4096")
                    runtime-code]
            runtime-code)))
      ;; Module dependency loaders (`::generate-loader`) emit only one-shot
      ;; `(load-module ...)` glue with no user code or loops; keep them as
      ;; source `.scm` so `load-module` evaluates them directly without native
      ;; object compilation or dynamic-linker load overhead.
      (parameterize ((current-compile-gsc-options #f)
                     (current-compile-debug #f))
        (compile-scm-file scmrt loader-code #f #f #f #f))
      (replace-output-file scms
        (lambda (tmp)
          (if runtime-code?
            (copy-scheme-file scm0 tmp)
            (call-with-output-file tmp void))))
      (collect-compile-output! scms)))

  (let (all-modules (cons ctx (lift-nested-modules ctx)))
    (for-each
      (lambda (ctx)
        ;; declarations are module scoped and are not inherited by nested modules
        (parameterize ((current-compile-decls []))
          (compile1 ctx)))
      all-modules)))

;; Write the interface with the module's prelude and namespace. Emit the
;; executable blocks accumulated by the meta generator separately so importers
;; can load compiled transformers.
(def (compile-meta-code ctx)
  (def (compile-ssi code)
    (let* ((path (compile-output-file ctx #f ".ssi"))
           (prelude
            (let (super (phi-context-super ctx))
              (cond
               ((expander-context-id super) => (cut make-symbol ":" <>))
               (else ':<root>))))
           (ns (module-context-ns ctx))
           (idstr (symbol->string (expander-context-id ctx)))
           (pkg
            (cond
             ((string-rindex idstr #\/)
              => (lambda (x) (string->symbol (substring idstr 0 x))))
             (else #f)))
           (rt (hash-get (current-compile-runtime-sections) ctx))
           (src-path (module-source-path ctx))
           (has-src? (and (string? src-path)
                          (module-source-file? src-path)
                          (file-exists? src-path)))
           (purity
            (and has-src?
                 (call-with-syntactic-dependency-session
                   (lambda ()
                     (if (eq? (file-dependency-purity src-path #t) 'pure)
                       'pure-all
                       (file-dependency-purity src-path #f)))))))
      (verbose "compile " path)
      (with-output-to-scheme-file path
        (lambda ()
          (displayln "prelude:" " " prelude)
          (when pkg (displayln "package:" " " pkg))
          (displayln "namespace:" " " ns)
          (newline)
          (cond
           ((eq? purity 'pure-all)
            (pretty-print '(%#declare (dependency-pure-all))))
           ((eq? purity 'pure)
            (pretty-print '(%#declare (dependency-pure))))
           ((and (pair? purity) (eq? (car purity) 'impure-macros))
            (pretty-print ['%#declare (cons 'dependency-pure-except (cdr purity))]))
           ((and (pair? purity) (eq? (car purity) 'input-macros))
            (pretty-print ['%#declare (cons 'dependency-pure-except-inputs (cdr purity))])))
          (write-scheme-forms code)
          (when rt
            (write
             ['%#call ['%#ref 'load-module] ['%#quote rt]])
            (newline))))))

  (def (compile-phi part)
    (match part
      ([phi-ctx phi n code]
       (let ((code
              (parameterize ((current-expander-context phi-ctx)
                             (current-expander-phi phi))
                (generate-runtime-phi code (native-phase-section?))))
             (types? (string? n)))
         ;; Numbered syntax sections share the outer compilation unit.
         ;; Named type sections belong to the module that declares the types.
         ;; Type sections are compiler-synthesized one-shot descriptors, so they
         ;; need neither user gsc options (such as _gambit#.scm), debug info, nor inlining.
         (if types?
           (parameterize ((current-compile-gsc-options
                           ["-target" (symbol->string (current-compilation-target))])
                          (current-compile-debug #f))
             (compile-scm-file (compile-output-file phi-ctx n ".scm")
                               code #t #f))
           (let (path (compile-output-file ctx n ".scm"))
             (cond
              ((hash-get other-files n)
               => (lambda (other)
                    (compile-scm-file other code #t #t (path-directory path))))
              (else
               (compile-scm-file path code #t)))))))))

  ;; sections whose Scheme file can't have its usual name: number -> path
  (def other-files (make-hash-table))

  (let ((values ssi-code phi-code)
        (generate-meta-code ctx))
    (compile-ssi ssi-code)
    (claim-section-files! ctx phi-code other-files)
    (for-each compile-phi phi-code)))

;; On most Windows PCs, C: gives a long name a short one too: module~0~types.scm can be
;; MODULE~1.SCM, and writing module~1.scm would then overwrite it. A file that is there
;; before keeps its name to itself, so create those of the syntax sections first. If a name is
;; taken, that file stays as it is, and the Scheme file of the section goes in a directory of
;; its own, where all names are short. gsc picks an unused name for the object file.
(cond-expand
  ((or windows mingw64 mingw32)
   (def (claim-section-files! ctx phi-code other-files)
     (for-each
       (match <>
         ([_ _ (? number? n) _]
          (let (path (compile-output-file ctx n ".scm"))
            (unless (and (claim-file-name! path)
                         ;; one gsc at a time doesn't mix up its .c files
                         (or (not (or (current-compile-native-job-collector) (current-compile-parallel)))
                             (claim-file-name! (compile-output-file ctx n ".c"))
                             ;; not an empty one for the loader
                             (begin (remove-output-file path) #f)))
              ;; without an object, the loader needs the Scheme file next to those of the module
              (unless (native-phase-section?)
                (raise-compile-error "Windows has this file name as the short name of another file" path))
              (let (dir (path-expand "short~" (path-directory path)))
                (with-driver-mutex (create-directory* dir))
                (hash-put! other-files n (path-expand (path-strip-directory path) dir))))))
         (_ (void)))
       phi-code))

   ;; => #f if path is the short name of another file. That file is never opened, moved or removed.
   (def (claim-file-name! path)
     (let* ((path (path-expand path))
            (dir (path-directory path))
            (name (path-strip-directory path)))
       (def (listed?)
         (and (ormap (cut string-ci=? name <>) (directory-files dir)) #t))
       ;; => #f if there is a file; another compiler can have made it just now
       (def (create-file)
         (with-catch
          (lambda (exn)
            (if (file-exists? path) #f (raise exn)))
          (lambda ()
            (close-port (open-output-file [path: path create: #t]))
            #t)))
       (with-driver-mutex
        (or (listed?)
            (let (created? (create-file))
              (or (listed?)
                  (begin
                    ;; NTFS remembers a removed name for 15 seconds: a file made by the short
                    ;; name then gets the long name that went with it.
                    (when created? (delete-file path))
                    #f))))))))
  (else
   (defrule (claim-section-files! ctx phi-code other-files) (void))))

;; Associate the sidecar with this expansion only after it is published.
(def (compile-ssxi-code (ctx :- module-context) records)
  (let (path (compile-output-file ctx #f ".ssxi"))
    (verbose "compile " path)
    (replace-output-file path
      (lambda (tmp)
        (call-with-output-file [path: tmp . scheme-file-settings]
          (lambda (port)
            (write-ssxi (expander-context-id ctx) records port)))))
    (hash-put! compiled-ssxi-sources (path-expand path) ctx)
    (collect-compile-output! path)))

(def (generate-meta-code ctx)
  ;; => ssi-code [[phi-ctx phi n phi-code] ...]
  (let* ((state (make-meta-state ctx))
         (ssi-code (generate-meta-type-section state
                     (lambda () (apply-generate-meta (module-context-code ctx) state: state)))))
    (values ssi-code (meta-state-end! state))))

(def (lift-nested-modules ctx)
  (let (modules (box []))
    (apply-lift-modules (module-context-code ctx) modules: modules)
    (reverse (unbox modules))))

;;; utilities
;; Machine-consumed .ssi and intermediate native .scm files avoid Gambit's
;; multi-pass 79-column pretty-printer while keeping one top-level form per
;; line for -track-scheme diagnostics. Keep pretty-print for -S, -keep-scm,
;; JS targets, and bootstrap regeneration.
(def (write-scheme-forms form)
  (if (and (pair? form) (memq (car form) '(begin %#begin)))
    (begin
      (display "(")
      (write (car form))
      (newline)
      (for-each (lambda (e) (write e) (newline)) (cdr form))
      (display ")")
      (newline))
    (begin
      (write form)
      (newline))))

;; Remove any stale compiled objects corresponding to a source-only `.scm`
;; section so `load-module` cannot shadow the fresh `.scm` on equal mtime.
(def (remove-stale-compiled-objects! (scm-path : :string))
  (when (string-suffix? ".scm" scm-path)
    (let (base (substring scm-path 0 (fx- (string-length scm-path) 4)))
      (let lp ((n 1))
        (let (obj (string-append base ".o" (number->string n)))
          (when (file-exists? obj)
            (with-catch void (lambda () (delete-file obj)))
            (let (dsym (string-append obj ".dSYM"))
              (when (file-exists? dsym)
                (with-catch void (lambda () (delete-file-or-directory dsym #t)))))
            (lp (fx1+ n))))))))

;; The object file goes in output-dir, or next to path.
(def (compile-scm-file path code (phi? #f) (inline? phi?) (output-dir #f) (native? #t))
  (verbose "compile " path)
  (let ((decl `(declare
                 (block)
                 (standard-bindings)
                 (extended-bindings)
                 ,@(if inline? '((inlining-limit 200)) '())))
        ;; `compile-module-source` sets `keep-scm: #t` only to retain intermediate
        ;; `.scm` files for Stage-1 native workers while binding
        ;; `current-compile-native-job-collector`; keep compact `write-scheme-forms`
        ;; for that path while preserving `pretty-print` for `-S`, `-keep-scm`,
        ;; JS targets, and bootstrap regeneration.
        (emit (if (and (native-phase-section?)
                       (or (current-compile-native-job-collector)
                           (not (current-compile-keep-scm))))
                write-scheme-forms
                pretty-print)))
    (with-output-to-scheme-file path
      (lambda ()
        (emit decl)
        (emit code))))
  ;; Only target C has objects. For js the code of a module stays Scheme: -exe or a loader
  ;; makes the JavaScript, and the compiler runs the code of the macros from the .scm.
  (cond
   ((and native? (native-phase-section?))
    (let (job (make-native-compile-job path phi? output-dir))
      (cond
       ((current-compile-native-job-collector) => (cut <> job))
       ((current-compile-parallel) (queue-native-compile-job! job))
       (else (execute-native-compile-job! job)))))
   ((not native?)
    (remove-stale-compiled-objects! path))))

(def (gsc-link-options (phi? #f))
  (let lp ((rest (current-compile-gsc-options)) (opts []))
    (match rest
      (["-cc-options" _ . rest]
       (lp rest opts))
      (["-ld-options" _ . rest]
       (lp rest opts))
      ([opt . rest]
       (lp rest (cons opt opts)))
      (else
       (if (current-compile-debug)
         ["-debug-source" "-track-scheme" (reverse opts) ...]
         (reverse opts))))))

;; Only native code gains from data. Leave the Scheme readable when there will be
;; none; the bootstrap sources are such output too.
(def (native-phase-section?)
  (and (eq? (current-compilation-target) 'C)
       (or (current-compile-native-job-collector) (current-compile-invoke-gsc))
       #t))

(def (gsc-cc-options (phi? #f) static: (static? #f))
  (let (c-debug? (eq? (current-compile-debug) #t))
    (if phi?
      (if c-debug?
        ["-cc-options" "-g"]
        [])
      (let lp ((rest (current-compile-gsc-options)) (opts []))
        (match rest
          (["-cc-options" (and opt "-Bstatic") . rest]
           (if static?
             (lp rest (cons* opt "-cc-options" opts))
             (lp rest opts)))
          (["-cc-options" opt . rest]
           (lp rest (cons* opt "-cc-options" opts)))
          (["-ld-options" _ . rest]
           (lp rest opts))
          ([_ . rest]
           (lp rest opts))
          (else
           (if c-debug?
             ["-cc-options" "-g" (reverse! opts) ...]
             (reverse! opts))))))))

(def (gsc-ld-options (phi? #f) static: (static? #f))
  (if phi?
    []
    (let lp ((rest (current-compile-gsc-options)) (opts []))
      (match rest
        (["-ld-options" (and opt "-static") . rest]
         (if static?
           (lp rest (cons* opt "-ld-options" opts))
           (lp rest opts)))
        (["-ld-options" opt . rest]
         (lp rest (cons* opt "-ld-options" opts)))
        (["-cc-options" _ . rest]
         (lp rest opts))
        ([_ . rest]
         (lp rest opts))
        (else
         (reverse! opts))))))

(def (gsc-static-include-options staticdir)
  (let (user-staticdir
        (path-expand
            (path-expand "lib/static" (gerbil-path))))
    ["-cc-options" (string-append "-I " (shell-quote staticdir)
                                  " -I " (shell-quote user-staticdir))]))

;; The C code of a module can include files that are found from the directory of its static code, and can be compiled elsewhere
(def (gsc-source-include-options sources)
  (def directories
    (foldl (lambda (source directories)
             (let (directory (path-directory (path-expand source)))
               (if (member directory directories) directories (cons directory directories))))
           [] sources))
  ["-cc-options" (string-join (map (lambda (directory) (string-append "-I " (shell-quote directory))) (reverse directories)) " ")])

;; Gambit evaluates -cc-options in a shell command, so a path in them must be
;; quoted: it can have spaces. On Windows the shell is cmd, and a path has no ".
(def (shell-quote (str : :string))
  => :string
  (cond-expand
    ((or windows mingw64 mingw32)
     (string-append "\"" str "\""))
    (else
     (string-append
      "'"
      (apply string-append
        (map (lambda (c) (if (eqv? c #\') "'\\''" (string c)))
             (string->list str)))
      "'"))))

(def (gcc-ld-options)
    (let lp ((rest (current-compile-gsc-options)) (opts []))
      (match rest
        (["-cc-options" _ . rest]
         (lp rest opts))
        (["-ld-options" opt . rest]
         (lp rest
             (append opts (filter not-string-empty? (string-split opt #\space)))))
        ([_ . rest]
         (lp rest opts))
        (else opts))))

(def (not-string-empty? str)
  (not (string-empty? str)))

(def __canonical-o1-seq (box 0))

(def (__next-canonical-o1-seq)
  (with-driver-mutex
    (let (n (fx1+ (unbox __canonical-o1-seq)))
      (set-box! __canonical-o1-seq n)
      n)))

(def (__object-generation-number (name : :string) (stem : :string))
  (let* ((base (if (string-suffix? ".dSYM" name)
                 (substring name 0 (fx- (string-length name) 5))
                 name))
         (prefix (string-append stem ".o"))
         (plen (string-length prefix))
         (blen (string-length base)))
    (and (fx> blen plen)
         (string-prefix? prefix base)
         (let lp ((i plen) (acc 0))
           (if (fx= i blen)
             (and (fx> acc 0) acc)
             (let (ch (string-ref base i))
               (and (char>=? ch #\0) (char<=? ch #\9)
                    (lp (fx1+ i)
                        (fx+ (fx* acc 10)
                             (fx- (char->integer ch) (char->integer #\0)))))))))))

;; Directory-scan purge of `<stem>.o<N>` (and macOS `.dSYM` bundles) for `N >= min-gen`,
;; handling numbering gaps left by incremental or external builds.
(def (purge-module-object-files! (scm-path : :string) (min-gen : :fixnum := 1))
  => :void
  (let* ((full (path-expand scm-path))
         (dir  (path-directory full))
         (stem (path-strip-extension (path-strip-directory full))))
    (when (and (file-exists? dir) (eq? (file-type dir) 'directory))
      (for-each
        (lambda (entry)
          (let (gen (__object-generation-number entry stem))
            (when (and gen (fx>= gen min-gen))
              (with-catch void
                (lambda () (delete-file-or-directory (path-expand entry dir) #t))))))
        (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot]))))
  (void))

(def (__gsc-smp-prefix (options : List))
  => List
  (if (and (gerbil-runtime-smp?)
           (not (ormap (lambda (opt)
                         (and (string? opt) (string-prefix? "-:" opt)))
                       options)))
    ["-:p1"]
    []))

(def (__canonical-c-object-compile? (path : :string) (options : List))
  => :boolean
  (and (string-suffix? ".scm" path)
       (not (member "-c" options))
       (not (member "-o" options))
       (not (member "-link" options))
       (not (member "-exe" options))
       (let lp ((rest options))
         (match rest
           (["-target" tgt . _] (equal? tgt "C"))
           ([_ . rest] (lp rest))
           (else #t)))))

(def (make-native-compile-job path phi? (output-dir #f))
  (let ((gsc-link-opts (gsc-link-options phi?))
        (gsc-cc-opts (gsc-cc-options phi?))
        (gsc-ld-opts (gsc-ld-options phi?)))
    ['gsc 1 path (current-directory) (gerbil-gsc)
     [(if output-dir ["-o" output-dir] []) ... gsc-cc-opts ... gsc-ld-opts ... gsc-link-opts ...]]))

(def (__split-gsc-runtime-options (options : List))
  (let lp ((rest options) (rt []))
    (match rest
      ([opt . tail]
       (if (and (string? opt) (string-prefix? "-:" opt))
         (lp tail (cons opt rt))
         (values (reverse rt) rest)))
      (else
       (values (reverse rt) [])))))

(def (execute-native-compile-job! job (run invoke))
  => :void
  (match job
    (['gsc 1 path directory program options]
     (parameterize ((current-directory directory))
       (let (smp-prefix (__gsc-smp-prefix options))
         (if (__canonical-c-object-compile? path options)
           ;; Emit canonical `<stem>.o1` atomically via a same-directory temp file
           ;; and purge any stale `.o2+` shadow files via directory scan.
           (let* ((full (path-expand path))
                  (dir  (path-directory full))
                  (stem (path-strip-extension (path-strip-directory full)))
                  (o1-name (string-append stem ".o1"))
                  (o1-path (path-expand o1-name dir))
                  (tmp-path (path-expand
                             (string-append "." o1-name "."
                                            (number->string (##os-getpid)) "."
                                            (number->string (__next-canonical-o1-seq))
                                            ".tmp")
                             dir))
                  (tmp-dsym (string-append tmp-path ".dSYM"))
                  (o1-dsym  (string-append o1-path ".dSYM")))
             (let-values (((rt-opts compile-opts) (__split-gsc-runtime-options options)))
               (let (cas-dyn (__driver-cas-dyn-hook))
                 (with-unwind-protect
                   (lambda ()
                     (if cas-dyn
                       (cas-dyn full tmp-path stem o1-name rt-opts compile-opts
                                #f dir
                                (lambda (prog args) (run prog args)))
                       (run program [smp-prefix ... rt-opts ...
                                     "-module-ref" stem
                                     "-linker-name" o1-name
                                     "-o" tmp-path
                                     compile-opts ...
                                     path]))
                     (purge-module-object-files! full 2)
                     (rename-file tmp-path o1-path #t)
                     (when (file-exists? tmp-dsym)
                       (when (file-exists? o1-dsym)
                         (with-catch void (lambda () (delete-file-or-directory o1-dsym #t))))
                       (rename-file tmp-dsym o1-dsym #t)))
                   (lambda ()
                     (when (file-exists? tmp-path)
                       (with-catch void (lambda () (delete-file tmp-path))))
                     (when (file-exists? tmp-dsym)
                       (with-catch void (lambda () (delete-file-or-directory tmp-dsym #t)))))))))
           (run program [smp-prefix ... options ... path])))))
    (else (error "invalid native compile job" job)))
  (void))

(def (queue-native-compile-job! job)
  => :void
  (match job
    (['gsc 1 path directory _ _]
     (queue-compile-job! (cut execute-native-compile-job! job) job
                         (file-size (path-expand path directory))))
    (else (error "invalid native compile job" job)))
  (void))

(def (gsc-compile-file path phi?)
  (execute-native-compile-job! (make-native-compile-job path phi?)))

(def (compile-output-file ctx n ext)
  (def (section-string n)
    (cond
     ((number? n) (number->string n))
     ((symbol? n) (symbol->string n))
     ((string? n) n)
     (else
      (raise-compile-error "Unexpected section" n))))

  (let* ((base (compile-module-output-base ctx))
         (path (if n
                 (string-append base "~" (section-string n) ext)
                 (string-append base ext))))
    (with-driver-mutex (create-directory* (path-directory path)))
    path))

(def (compile-static-output-file ctx)
  (def (file-name id)
    (string-append (static-module-name id) ".scm"))

  (def (file-path)
    (let (file (file-name (expander-context-id ctx)))
      (cond
       ((current-compile-output-dir)
        => (lambda (outdir)
             (path-expand file (path-expand "static" outdir))))
       (else
        (path-expand file "static")))))

  (let (path (file-path))
    (with-driver-mutex (create-directory* (path-directory path)))
    path))

(def (compile-exe-output-file ctx opts)
  (cond
   ((pgetq output-file: opts))
   (else
    (path-strip-directory (symbol->string (expander-context-id ctx))))))

(def (static-module-name idstr)
  (cond
   ((string? idstr)
    (let* ((str (module-id->path-string idstr))
           (strs (string-split str #\/)))
      (string-join strs "__")))
   ((symbol? idstr)
    (static-module-name (symbol->string idstr)))
   (else
    (error "Bad module id" idstr))))

(def (gerbil-enable-shared?)
  (member "--enable-shared" (string-split (configure-command-string) #\')))

(def (invoke program args
             stdout-redirection: (stdout-redirection #f)
             stderr-redirection: (stderr-redirection #f))
  (verbose "invoke " [program . args])
  (let* ((proc (open-process [path: program arguments: args
                                    stdout-redirection: stdout-redirection
                                    stderr-redirection: stderr-redirection]))
         (output (and (or stdout-redirection stderr-redirection)
                      (read-line proc #f))))
    (let (status (process-status proc))
      (close-port proc)
      (unless (zero? status)
        (display output)
        (raise-compile-error "Compilation error; process exit with nonzero status"
                             [program . args]
                             status)))))
