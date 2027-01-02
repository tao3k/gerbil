;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Typed GVM Multi-Host Shard-Level Native Object CAS:
;;;   - Streaming `___LINKER_INFO` & `#if ... ___GAMBIT_SHARD == k` Slicer
;;;   - Structured Data-Parallel Shard Compilation (native Gambit threads)
;;;   - Two-Stage PCH (LLVM Clang `.pch` & GCC 16+ `.gch`) + Pure-Shard `c2mir`/`TPDE`
;;;   - Two-Level `-MD -MF` C-FFI Header Depfile Tracking

(import :std/error
        :std/misc/ports
        :std/misc/process
        :std/string/misc
        :std/string/path
        :std/sync/atomic
        ./toolchain
        ./store
        ./stat-index)
(export
  GvmSlicedC GvmSlicedC?
  GvmSlicedC-shard-count
  GvmSlicedC-linker-info
  GvmSlicedC-linker-info-digest
  GvmSlicedC-common-pre
  GvmSlicedC-common-post
  GvmSlicedC-envelope-digest
  GvmSlicedC-shard-bodies
  cas-extract-c-linker-info
  cas-extract-c-meta-info
  cas-slice-gvm-c-file
  cas-sharding-allowed?
  cas-detect-o1-format
  cas-o1-format-compatible?
  cas-c2m-sidecar-paths
  cas-compile-sharded-c-to-obj!
  cas-resolve-external-lib-digests
  cas-compile-dynamic-o1-cached!
  cas-compile-static-module-cached!
  cas-link-executable-cached!
  cas-shard-stats)

(defstruct GvmSlicedC
  ((shard-count        :- :fixnum)
   (linker-info        :- :string)
   (linker-info-digest :- :string)
   (common-pre         :- :string)
   (common-post        :- :string)
   (envelope-digest    :- :string)
   (shard-bodies       :- :vector))
  transparent: #t final: #t)

(def +shard-hits-box+   (make-padded-atomic-fxbox 0))
(def +shard-misses-box+ (make-padded-atomic-fxbox 0))
(def +whole-hits-box+   (make-padded-atomic-fxbox 0))
(def +whole-misses-box+ (make-padded-atomic-fxbox 0))

(def (cas-shard-stats)
  => List
  [whole-hits:   (atomic-fxbox-ref +whole-hits-box+ 'relaxed)
   whole-misses: (atomic-fxbox-ref +whole-misses-box+ 'relaxed)
   shard-hits:   (atomic-fxbox-ref +shard-hits-box+ 'relaxed)
   shard-misses: (atomic-fxbox-ref +shard-misses-box+ 'relaxed)])

;;;----------------------------------------------------------------------------
;;; Pure-Scheme GVM `___LINKER_INFO` & `#if ... ___GAMBIT_SHARD == k` Slicer

(def (cas-extract-c-linker-info (c-path : :string))
  => (Maybe :string)
  (:- (and (file-exists? c-path)
           (with-catch
            (lambda (_) #f)
            (lambda ()
              (call-with-input-file c-path
                (lambda (port)
                  (let (first (read-line port))
                    (and (string? first)
                         (string=? first "#ifdef ___LINKER_INFO")
                         (call-with-output-string
                          (lambda (out)
                            (display first out)
                            (newline out)
                            (let lp ()
                              (let (line (read-line port))
                                (when (and (string? line) (not (string=? line "#else")))
                                  (display line out)
                                  (newline out)
                                  (lp)))))))))))))
      (Maybe :string)))

(def (parse-host-shards-from-linker-info (linfo : :string))
  => :fixnum
  (let* ((marker " #|*/\"*/\"host-shards|#")
         (idx (string-contains linfo marker)))
    (if (not idx)
      1
      (let* ((after (fx+ idx (string-length marker)))
             (nl    (or (string-index linfo #\newline after) (string-length linfo)))
             (raw   (string-trim (substring linfo after nl)))
             (unq   (if (and (fx>= (string-length raw) 2)
                             (char=? (string-ref raw 0) #\")
                             (char=? (string-ref raw (fx1- (string-length raw))) #\"))
                      (substring raw 1 (fx1- (string-length raw)))
                      raw))
             (n     (string->number unq)))
        (if (and n (fixnum? n) (fx> n 1)) (: n :fixnum) 1)))))

(def (parse-shard-guard-index (line : :string))
  => (Maybe :fixnum)
  (if (not (string-prefix? "#if !defined(" line))
    #f
    (let (idx (string-contains line "GAMBIT_SHARD == "))
      (if (not idx)
        #f
        (let* ((start (fx+ idx 16))
               (raw   (string-trim (substring line start (string-length line))))
               (n     (string->number raw)))
          (and n (fixnum? n) (fx>= n 0) (: n :fixnum)))))))

(def (pp-directive-kind (line : :string))
  => (Maybe :symbol)
  (let* ((len (string-length line))
         (i   (:- (let skip ((j 0 :- :fixnum))
                    (if (and (fx< j len) (memv (string-ref line j) '(#\space #\tab)))
                      (skip (fx1+ j))
                      j))
                  :fixnum)))
    (if (not (and (fx< i len) (char=? (string-ref line i) #\#)))
      #f
      (let* ((k    (:- (let skip2 ((j (fx1+ i) :- :fixnum))
                         (if (and (fx< j len) (memv (string-ref line j) '(#\space #\tab)))
                           (skip2 (fx1+ j))
                           j))
                       :fixnum))
             (tail (substring line k len)))
        (cond
         ((or (string-prefix? "ifdef" tail)
              (string-prefix? "ifndef" tail)
              (and (string-prefix? "if" tail)
                   (or (fx= (fx+ k 2) len)
                       (memv (string-ref line (fx+ k 2)) '(#\space #\tab #\( #\/)))))
          'if)
         ((and (string-prefix? "endif" tail)
               (or (fx= (fx+ k 5) len)
                   (memv (string-ref line (fx+ k 5)) '(#\space #\tab #\/ #\return))))
          'endif)
         (else #f))))))

(def (cas-slice-gvm-c-file (c-path : :string))
  => (Maybe GvmSlicedC)
  (:- (and (file-exists? c-path)
           (with-catch
            (lambda (_) #f)
            (lambda ()
              (call-with-input-file c-path
                (lambda (port)
                  (let (first (read-line port))
                    (if (eof-object? first)
                      #f
                      (let* ((has-linfo? (string=? first "#ifdef ___LINKER_INFO"))
                             (linfo
                              (if (not has-linfo?)
                                ""
                                (call-with-output-string
                                 (lambda (out)
                                   (display first out) (newline out)
                                   (let lp ()
                                     (let (l (read-line port))
                                       (when (and (string? l) (not (string=? l "#else")))
                                         (display l out) (newline out)
                                         (lp))))))))
                             (k         (if has-linfo? (parse-host-shards-from-linker-info linfo) 1))
                             (linfo-dig (cas-sha256-hex-string linfo)))
                        (if (fx<= k 1)
                          (let (body (read-file-string c-path))
                            (GvmSlicedC 1 linfo linfo-dig "" "" linfo-dig (vector body)))
                          (let ((pre-out     (open-output-string))
                                (post-out    (open-output-string))
                                (shard-outs  (make-vector k #f))
                                (cur         -1)
                                (depth       0)
                                (seen-pure?  #f)
                                (outer-depth 0)
                                (done?       #f))
                            (let init ((i 0 :- :fixnum))
                              (when (fx< i k)
                                (vector-set! shard-outs i (open-output-string))
                                (init (fx1+ i))))
                            (let loop ()
                              (unless done?
                                (let (line (read-line port))
                                  (unless (eof-object? line)
                                    (cond
                                     ((and (fx< cur 0) (parse-shard-guard-index line))
                                      => (lambda (sidx)
                                           (set! cur sidx)
                                           (set! depth 1)
                                           (when (and (fx>= sidx 1) (not seen-pure?))
                                             (set! seen-pure? #t))
                                           (loop)))
                                     ((fx>= cur 0)
                                      (if (string=? line "#endif /* ___GAMBIT_SHARD */")
                                        (begin
                                          (set! cur -1)
                                          (set! depth 0)
                                          (loop))
                                        (let (dk (pp-directive-kind line))
                                          (cond
                                           ((eq? dk 'if)
                                            (set! depth (fx1+ depth))
                                            (when (fx< cur k)
                                              (display line (vector-ref shard-outs cur))
                                              (newline (vector-ref shard-outs cur)))
                                            (loop))
                                           ((eq? dk 'endif)
                                            (set! depth (fx1- depth))
                                            (if (fx= depth 0)
                                              (begin (set! cur -1) (loop))
                                              (begin
                                                (when (fx< cur k)
                                                  (display line (vector-ref shard-outs cur))
                                                  (newline (vector-ref shard-outs cur)))
                                                (loop))))
                                           (else
                                            (when (fx< cur k)
                                              (display line (vector-ref shard-outs cur))
                                              (newline (vector-ref shard-outs cur)))
                                            (loop))))))
                                     (else
                                      (let (dk (pp-directive-kind line))
                                        (cond
                                         ((eq? dk 'if)
                                          (set! outer-depth (fx1+ outer-depth)))
                                         ((eq? dk 'endif)
                                          (if (and has-linfo? (fx= outer-depth 0))
                                            (set! done? #t)
                                            (when (fx> outer-depth 0)
                                              (set! outer-depth (fx1- outer-depth)))))))
                                      (unless done?
                                        (display line (vector-ref shard-outs 0))
                                        (newline (vector-ref shard-outs 0))
                                        (if (not seen-pure?)
                                          (begin (display line pre-out) (newline pre-out))
                                          (begin (display line post-out) (newline post-out)))
                                        (loop))))))))
                            (let* ((pre-str  (get-output-string pre-out))
                                   (post-str (get-output-string post-out))
                                   (env-dig  (cas-sha256-hex-string
                                              (string-append pre-str "\n/*---POST---*/\n" post-str)))
                                   (bodies   (make-vector k "")))
                              (let fin ((i 0 :- :fixnum))
                                (when (fx< i k)
                                  (vector-set! bodies i (get-output-string (vector-ref shard-outs i)))
                                  (fin (fx1+ i))))
                              (GvmSlicedC k linfo linfo-dig pre-str post-str env-dig bodies))))))))))))
      (Maybe GvmSlicedC)))

;;;----------------------------------------------------------------------------
;;; Two-Level C-FFI Header Depfile Helpers

(def (resolve-two-level-or-direct-manifest (store  : CasStore)
                                           (base-k : :string)
                                           (tag    : :symbol)
                                           (lease  :? CasLease))
  => (Maybe CasManifest)
  (let (dm (cas-lookup-manifest store base-k lease: lease))
    (if (not (CasManifest? dm))
      #f
      (using (man dm :- CasManifest)
        (if (and (fx= (length man.outputs) 1)
                 (string=? (: (vector-ref (car man.outputs) 0) :string) "deps.sexp"))
          (:- (with-catch
               (lambda (e)
                 (when (or (CasDigestMismatchError? e) (CasMissingBlobError? e))
                   (cas-evict-manifest! store base-k))
                 #f)
               (lambda ()
                 (let* ((bv (cas-entry-bytes store (car man.outputs) verify?: #t))
                        (d  (call-with-input-string (utf8->string bv) read)))
                   (and (pair? d)
                        (eq? (car d) 'gerbil-ffi-deps)
                        (list? (cadr d))
                        (let lp ((hs (cadr d) :- List) (pairs '() :- List))
                          (if (null? hs)
                            (let (fk (cas-sha256-hex-string
                                      (call-with-output-string
                                       (lambda (p) (write (list tag base-k (reverse pairs)) p)))))
                              (cas-lookup-manifest store fk lease: lease))
                            (let* ((h  (car hs))
                                   (hd (and (string? h) (cas-file-sha256-memo h store))))
                              (and hd (lp (cdr hs) (cons (cons h hd) pairs))))))))))
              (Maybe CasManifest))
          man)))))

(def (lookup-two-level-ffi-manifest (store  : CasStore)
                                    (base-k : :string)
                                    (tag    : :symbol)
                                    (lease  :? CasLease))
  => (Maybe CasManifest)
  (let (dm (cas-lookup-manifest store base-k lease: lease))
    (if (not (CasManifest? dm))
      #f
      (using (deps-man dm :- CasManifest)
        (if (not (and (fx= (length deps-man.outputs) 1)
                      (string=? (: (vector-ref (car deps-man.outputs) 0) :string) "deps.sexp")))
          #f
          (:- (with-catch
               (lambda (e)
                 (when (or (CasDigestMismatchError? e) (CasMissingBlobError? e))
                   (cas-evict-manifest! store base-k))
                 #f)
               (lambda ()
                 (let* ((bv (cas-entry-bytes store (car deps-man.outputs) verify?: #t))
                        (d  (call-with-input-string (utf8->string bv) read)))
                   (and (pair? d)
                        (eq? (car d) 'gerbil-ffi-deps)
                        (list? (cadr d))
                        (let lp ((hs (cadr d) :- List) (pairs '() :- List))
                          (if (null? hs)
                            (let (fk (cas-sha256-hex-string
                                      (call-with-output-string
                                       (lambda (p) (write (list tag base-k (reverse pairs)) p)))))
                              (cas-lookup-manifest store fk lease: lease))
                            (let* ((h  (car hs))
                                   (hd (and (string? h) (cas-file-sha256-memo h store))))
                              (and hd (lp (cdr hs) (cons (cons h hd) pairs))))))))))
              (Maybe CasManifest)))))))

(def (read-two-level-ffi-headers (store  : CasStore)
                                 (base-k : :string)
                                 (lease  :? CasLease))
  => (Maybe List)
  (let (dm (cas-lookup-manifest store base-k lease: lease promote-on-hit?: #f))
    (if (not (CasManifest? dm))
      #f
      (using (deps-man dm :- CasManifest)
        (:- (and (fx= (length deps-man.outputs) 1)
                 (with-catch
                  (lambda (e)
                    (when (or (CasDigestMismatchError? e) (CasMissingBlobError? e))
                      (cas-evict-manifest! store base-k))
                    #f)
                  (lambda ()
                    (let* ((bv (cas-entry-bytes store (car deps-man.outputs) verify?: #t))
                           (d  (call-with-input-string (utf8->string bv) read)))
                      (and (pair? d)
                           (eq? (car d) 'gerbil-ffi-deps)
                           (list? (cadr d))
                           (cadr d))))))
            (Maybe List))))))

(def (cas-try-materialize-hit! (store          : CasStore)
                               (found          :? CasManifest)
                               (expected-count : :fixnum)
                               (materialize!   : :procedure))
  => :boolean
  (:- (and (CasManifest? found)
           (using (hm found :- CasManifest)
             (and (fx>= (length hm.outputs) expected-count)
                  (with-catch
                   (lambda (_)
                     (cas-evict-manifest! store hm.action-key)
                     #f)
                   (lambda ()
                     ;; Two-phase pre-verification gate: ensure ALL outputs are intact
                     ;; before writing any file into the target workspace.
                     (cas-verify-manifest-entries! store hm)
                     (materialize! hm)
                     #t)))))
      :boolean))

(def (publish-two-level-ffi-manifest! (store      : CasStore)
                                      (base-k     : :string)
                                      (tag        : :symbol)
                                      (hdrs       : List)
                                      (out-max-ns : :integer)
                                      (outputs    : List)
                                      (meta       : List)
                                      (lease      :? CasLease)
                                      detect-drift?: (detect-drift? : :boolean := #f))
  => :boolean
  (:- (let lp ((hs hdrs :- List) (pairs '() :- List))
        (if (null? hs)
          (let* ((fk      (cas-sha256-hex-string
                           (call-with-output-string
                            (lambda (p) (write (list tag base-k (reverse pairs)) p)))))
                 (deps-bv (string->utf8
                           (call-with-output-string
                            (lambda (p)
                              (write (list 'gerbil-ffi-deps hdrs) p)
                              (newline p))))))
            (cas-publish-manifest! store fk outputs meta: meta lease: lease
                                   detect-drift?: detect-drift?)
            (cas-publish-manifest! store base-k [(cons "deps.sexp" deps-bv)]
                                   meta: [kind: 'ffi-deps leaf: fk] lease: lease)
            #t)
          (let* ((h    (: (car hs) :string))
                 (h-ns (cas-file-mtime-ns h))
                 (hd   (and h-ns (<= h-ns out-max-ns) (cas-file-sha256-memo h store))))
            (if hd
              (lp (cdr hs) (cons (cons h hd) pairs))
              #f))))
      :boolean))

;;;----------------------------------------------------------------------------
;;; Data-Parallel Per-Shard Compilation & CAS Caching (`s0.o .. s{K-1}.o`)

(def (extract-gsc-flag-values (key : :string) (opts : List))
  => List
  (:- (let lp ((rest opts :- List) (acc '() :- List))
        (match rest
          ([k v . tail]
           (if (and (string? k) (string=? k key) (string? v))
             (lp tail (append (reverse (cas-split-shell-words v)) acc))
             (lp (cons v tail) acc)))
          ([_ . tail] (lp tail acc))
          (else (reverse acc))))
      List))

;; Normalize either GSC `-cc-options "..."` plists (as passed by `driver.ss`)
;; or direct C compiler flag lists into flat C argv tokens.
(def (normalize-gsc-or-raw-cc-opts (opts : List))
  => List
  (:- (let lp ((rest opts :- List) (acc '() :- List))
        (match rest
          (["-cc-options" v . tail]
           (if (string? v)
             (lp tail (append (reverse (cas-split-shell-words v)) acc))
             (lp tail acc)))
          ([k _ . tail]
           (if (and (string? k)
                    (member k '("-ld-options" "-ld-options-prelude"
                                "-pkg-config" "-pkg-config-path")))
             (lp tail acc)
             (lp (cdr rest)
                 (if (string? (car rest))
                   (append (reverse (cas-split-shell-words (: (car rest) :string))) acc)
                   acc))))
          ([x . tail]
           (lp tail
               (if (string? x)
                 (append (reverse (cas-split-shell-words (: x :string))) acc)
                 acc)))
          (else (reverse acc))))
      List))

(def (eval-gambit-meta-bool expr (tc : CasToolchain))
  => :boolean
  (cond
   ((boolean? expr) expr)
   ((symbol? expr)
    (case expr
      ((unix) #t)
      ((windows visualc) #f)
      ((clang) (eq? tc.cc-family 'clang))
      ((gcc) (eq? tc.cc-family 'gcc))
      ((cc) (not (memq tc.cc-family '(clang gcc))))
      (else #f)))
   ((pair? expr)
    (case (car expr)
      ((and) (andmap (cut eval-gambit-meta-bool <> tc) (cdr expr)))
      ((or)  (and (ormap (cut eval-gambit-meta-bool <> tc) (cdr expr)) #t))
      ((not) (and (pair? (cdr expr)) (not (eval-gambit-meta-bool (cadr expr) tc))))
      (else #f)))
   (else #f)))

(def (eval-gambit-meta-value expr (tc : CasToolchain))
  => (Maybe :string)
  (cond
   ((string? expr) expr)
   ((and (pair? expr) (eq? (car expr) 'when) (fx= (length expr) 3))
    (and (eval-gambit-meta-bool (cadr expr) tc)
         (eval-gambit-meta-value (caddr expr) tc)))
   (else #f)))

;; Extract embedded Gambit `(##meta-info cc-options / ld-options / pkg-config ...)`
;; lines from `#ifdef ___LINKER_INFO` (e.g. single-entry module
;; `-D___SINGLE_HOST -D___SINGLE_HOST_LIMIT=4096`), matching `gambuild-C` semantics.
(def (cas-extract-c-meta-info (linker-info : :string) (tc : CasToolchain))
  (if (not (string-contains linker-info "#|*/\"*/\""))
    (values '() '() '() #f)
    (let ((cc-acc  '())
          (ldp-acc '())
          (ld-acc  '())
          (has-pc? #f))
      (def (parse-after (line : :string) (pfx : :string))
        => (Maybe :string)
        (and (string-prefix? pfx line)
             (with-catch
              (lambda (_) #f)
              (lambda ()
                (let (sexpr (call-with-input-string
                             (substring line (string-length pfx) (string-length line))
                             read))
                  (and (not (eof-object? sexpr))
                       (eval-gambit-meta-value sexpr tc)))))))
      (call-with-input-string linker-info
        (lambda (port)
          (let lp ()
            (let (line (read-line port))
              (unless (eof-object? line)
                (cond
                 ((parse-after line " #|*/\"*/\"cc-options|#")
                  => (lambda (v)
                       (set! cc-acc (append (reverse (cas-split-shell-words v)) cc-acc))))
                 ((parse-after line " #|*/\"*/\"ld-options-prelude|#")
                  => (lambda (v)
                       (set! ldp-acc (append (reverse (cas-split-shell-words v)) ldp-acc))))
                 ((parse-after line " #|*/\"*/\"ld-options|#")
                  => (lambda (v)
                       (set! ld-acc (append (reverse (cas-split-shell-words v)) ld-acc))))
                 ((or (string-prefix? " #|*/\"*/\"pkg-config|#" line)
                      (string-prefix? " #|*/\"*/\"pkg-config-path|#" line))
                  (set! has-pc? #t)))
                (lp))))))
      (values (reverse cc-acc) (reverse ldp-acc) (reverse ld-acc) has-pc?))))

(def (strip-gsc-cc-ld-options (opts : List))
  => List
  (:- (let lp ((rest opts :- List) (acc '() :- List))
        (match rest
          ([k _ . tail]
           (if (and (string? k)
                    (member k '("-cc-options" "-ld-options" "-ld-options-prelude"
                                "-pkg-config" "-pkg-config-path")))
             (lp tail acc)
             (lp (cdr rest) (cons (car rest) acc))))
          ([x . tail] (lp tail (cons x acc)))
          (else (reverse acc))))
      List))

(def (gsc-opts-have-pkg-config? (opts : List))
  => :boolean
  (:- (and (or (member "-pkg-config" opts) (member "-pkg-config-path" opts)) #t)
      :boolean))

(def (cc-opts-have-header-include? (opts : List))
  => :boolean
  (:- (and (ormap (lambda (f)
                    (and (string? f)
                         (or (string=? f "-include")
                             (string=? f "-imacros")
                             (string-prefix? "-include" f)
                             (string-prefix? "-imacros" f))))
                  opts)
           #t)
      :boolean))

(def (scm-file-has-meta-info? (scm-path : :string))
  => :boolean
  (:- (with-catch
       (lambda (_) #f)
       (lambda ()
         (let (s (read-file-string scm-path))
           (and (or (string-contains s "(##meta-info")
                    (string-contains s "(meta-info"))
                #t))))
      :boolean))

;; Mirror Gambit's `gambuild-C` sharding guard: never slice a C module when
;; sharding was explicitly disabled (`GAMBIT_SHARD_LD_R=""`), when compiling with
;; `c2m`, or when `-D___SINGLE_HOST*`, `-D___GAMBIT_SHARD*`, or `-flto*` is active
;; (LLVM ThinLTO bitcode objects cannot be merged with `ld -r -nostdlib`).
(def (sharding-blocker-flag? (flag : :string))
  => :boolean
  (:- (or (string-prefix? "-D___SINGLE_HOST" flag)
          (string-prefix? "-D___GAMBIT_SHARD" flag)
          (string-prefix? "-flto" flag))
      :boolean))

(def (cas-sharding-allowed? (tc            : CasToolchain)
                            (mode          : :symbol := 'obj)
                            (extra-cc-opts : List := '()))
  => :boolean
  (let ((mode-flags (if (eq? mode 'dyn) tc.flags-dyn tc.flags-obj))
        (defs       (if (eq? mode 'dyn) tc.defs-dyn tc.defs-obj)))
    (:- (and tc.shard-ld-r
             (not (string-empty? tc.shard-ld-r))
             (not (cas-c2m-compiler? tc.cc tc.cc-family))
             (not (ormap (lambda (f) (and (string? f) (sharding-blocker-flag? f)))
                         (append tc.flags-opt mode-flags defs extra-cc-opts))))
        :boolean)))

(def +gmirx-magic+ '#u8(35 33 71 77 73 82 88 10)) ; "#!GMIRX\n"
(def +gmirb-magic+ '#u8(35 33 71 77 73 82 66 10)) ; "#!GMIRB\n"
(def +gmir1-magic+ '#u8(35 33 71 77 73 82 49 10)) ; "#!GMIR1\n"

(def (cas-parallel-map (fn : :procedure) (xs : List))
  => List
  (if (or (null? xs) (null? (cdr xs)))
    (map fn xs)
    (let ((threads (map (lambda (x) (thread-start! (make-thread (lambda () (fn x))))) xs)))
      (with-catch
       (lambda (e)
         (for-each (lambda (t) (with-catch void (lambda () (thread-terminate! t)))) threads)
         (raise e))
       (lambda ()
         (map thread-join! threads))))))

(def (cas-detect-o1-format (path : :string))
  => :symbol
  (:- (with-catch
       (lambda (_) 'native)
       (lambda ()
         (if (not (file-exists? path))
           'native
           (let* ((buf (make-u8vector 8 0))
                  (n   (call-with-input-file path
                         (lambda (p) (read-subu8vector buf 0 8 p)))))
             (cond
              ((and (fx= n 8) (equal? buf +gmirx-magic+)) 'gmirx)
              ((and (fx= n 8) (equal? buf +gmirb-magic+)) 'gmirb)
              ((and (fx= n 8) (equal? buf +gmir1-magic+)) 'gmir1)
              (else 'native))))))
      :symbol))

(def (cas-o1-format-compatible? (fmt : :symbol) (tc : CasToolchain))
  => :boolean
  (:- (if (memq fmt '(gmirx gmirb gmir1))
        (and tc.direct-mir-mode tc.libmir-path #t)
        #t)
      :boolean))

(def (manifest-o1-format (store : CasStore) (man : CasManifest))
  => :symbol
  (:- (let (tagged (let lp ((xs man.meta))
                     (if (and (pair? xs) (pair? (cdr xs)))
                       (if (eq? (car xs) fmt:) (cadr xs) (lp (cddr xs)))
                       #f)))
        (if (symbol? tagged)
          tagged
          (if (pair? man.outputs)
            (let (dig (: (vector-ref (car man.outputs) 1) :string))
              (cas-detect-o1-format (cas-blob-path store dig)))
            'native)))
      :symbol))

(def (cas-c2m-sidecar-paths (obj-paths : List))
  => List
  (:- (filter file-exists?
              (map (lambda (p) (string-append (: p :string) ".mir.bmir")) obj-paths))
      List))

(def (cas-compile-sharded-c-files! (store    : CasStore)
                                   (tc       : CasToolchain)
                                   (c-path   : :string)
                                   (work-dir : :string)
                                   mode:          (mode          : :symbol := 'obj)
                                   track:         (track         : :symbol := 'prod)
                                   ffi?:          (ffi?          : :boolean := #f)
                                   extra-cc-opts: (extra-cc-opts : List := '())
                                   srcdir:        (srcdir        :? :string := #f)
                                   libdir:        (libdir        :? :string := #f)
                                   orig-c-dir:    (orig-c-dir    :? :string := #f)
                                   lease:         (lease         :? CasLease := #f))
  (let (raw-sliced (cas-slice-gvm-c-file c-path))
    (unless (GvmSlicedC? raw-sliced)
      (error "failed to slice generated C file" c-path))
    (using (sliced raw-sliced :- GvmSlicedC)
      (let-values (((meta-cc meta-ldp meta-ld meta-pc?)
                    (cas-extract-c-meta-info sliced.linker-info tc)))
        (let* ((eff-cc-opts (append meta-cc extra-cc-opts))
               (sharded?    (and (fx> sliced.shard-count 1)
                                 (cas-sharding-allowed? tc mode eff-cc-opts)))
               (k           (if sharded? sliced.shard-count 1))
               (c-dir       (path-directory (path-expand c-path)))
               (opt-flags   (cas-track-opt-flags tc track))
               (mode-flags  (cas-filter-compile-only-flags
                             (if (eq? mode 'dyn) tc.flags-dyn tc.flags-obj)))
               (defs        (if (eq? mode 'dyn) tc.defs-dyn tc.defs-obj))
               (reloc-flags (cas-relocation-cc-flags tc srcdir: srcdir libdir: libdir))
               (pch-flags   (cas-ensure-two-stage-pch! tc (cas-store-root store) mode
                                                       track: track
                                                       extra-cc-opts: eff-cc-opts))
               (tc-epoch    (cas-toolchain-epoch (cas-store-root store) tc.abi-key))
               (s0-headers  #f))
          (when sharded?
            (write-file-string (path-expand "common_pre.h" work-dir) sliced.common-pre)
            (write-file-string (path-expand "common_post.h" work-dir) sliced.common-post))

          (def (shard-base-key (idx : :fixnum) (body-dig : :string) (pure-shard? : :boolean))
            => :string
            (cas-sha256-hex-string
             (call-with-output-string
              (lambda (p)
                (write (list 'gerbil-gvm-shard
                             tc.abi-key tc-epoch mode track sharded? idx
                             (if pure-shard? (list tc.pure-shard-cc tc.pure-shard-cflags) 'primary)
                             (if sharded? sliced.envelope-digest "single-tu")
                             body-dig
                             eff-cc-opts)
                       p)))))

        (def (compile-one-shard! (idx : :fixnum))
          => :string
          (let* ((pure-shard? (and (fx> idx 0) (not tc.preserve-none?)
                                   (or tc.pure-shard-cc tc.pure-shard-cflags) #t))
                 (body        (if sharded?
                                (: (vector-ref sliced.shard-bodies idx) :string)
                                (if (fx= sliced.shard-count 1)
                                  (: (vector-ref sliced.shard-bodies 0) :string)
                                  (read-file-string c-path))))
                 (body-dig    (cas-sha256-hex-string body))
                 (base-k      (shard-base-key idx body-dig pure-shard?))
                 (out-o       (path-expand (string-append "s" (number->string idx) ".o") work-dir))
                 (shard-ffi?  (and ffi? (fx= idx 0)))
                 (refresh?    (cas-refresh-mode?))
                 (found       (and (not refresh?)
                                   (if (not shard-ffi?)
                                     (cas-lookup-manifest store base-k lease: lease)
                                     (lookup-two-level-ffi-manifest store base-k 'gerbil-ffi-shard lease)))))
            (if (cas-try-materialize-hit! store found 1
                  (lambda (hm)
                    (using (m hm :- CasManifest)
                      (when shard-ffi?
                        (set! s0-headers (read-two-level-ffi-headers store base-k lease)))
                      (cas-materialize-entry! store (car m.outputs) out-o
                                              executable?: #f writable?: #t)
                      (atomic-fxbox-fetch-add! +shard-hits-box+ 1 'relaxed))))
              out-o
              (begin
                (atomic-fxbox-fetch-add! +shard-misses-box+ 1 'relaxed)
                (let* ((in-c      (if (not sharded?)
                                    c-path
                                    (let (sc (path-expand (string-append "s" (number->string idx) ".c") work-dir))
                                      (if (fx= idx 0)
                                        (write-file-string sc body)
                                        (write-file-string sc
                                          (string-append "#include \"common_pre.h\"\n"
                                                         body
                                                         "#include \"common_post.h\"\n")))
                                      sc)))
                       (depfile   (and shard-ffi? (path-expand "s0.d" work-dir)))
                       (cc-bin    (if pure-shard? (or tc.pure-shard-cc tc.cc) tc.cc))
                       (cc-opt    (if (and pure-shard? tc.pure-shard-cflags)
                                    (cas-split-shell-words (: tc.pure-shard-cflags :string))
                                    opt-flags))
                       (use-pch   (if pure-shard? [] pch-flags))
                       (use-reloc (if pure-shard? [] reloc-flags))
                       (shard-def (if sharded?
                                    [(string-append "-D___GAMBIT_SHARD=" (number->string idx))]
                                    []))
                       (orig-inc  (if (and orig-c-dir (not (string-empty? orig-c-dir)))
                                    [(string-append "-I" orig-c-dir)]
                                    []))
                       (inc-flags (if sharded?
                                    [(string-append "-I" tc.gambit-incdir)
                                     orig-inc ...
                                     (string-append "-I" c-dir)
                                     (string-append "-I" work-dir)]
                                    [(string-append "-I" tc.gambit-incdir)
                                     orig-inc ...
                                     (string-append "-I" c-dir)]))
                       (dep-flags (if depfile ["-MD" "-MF" depfile] [])))
                  (run-process [cc-bin
                                cc-opt ...
                                mode-flags ...
                                defs ...
                                inc-flags ...
                                use-pch ...
                                use-reloc ...
                                eff-cc-opts ...
                                dep-flags ...
                                shard-def ...
                                "-c" "-o" out-o in-c]
                               stdin-redirection: #f
                               stdout-redirection: #f
                               stderr-redirection: #f
                               coprocess: void)
                  ;; Epoch Torn-Commit Gate: only publish shard if toolchain epoch did not
                  ;; advance via concurrent L2 quarantine while this shard was compiling.
                  (when (fx= (cas-toolchain-epoch (cas-store-root store) tc.abi-key) tc-epoch)
                    (if (not shard-ffi?)
                      (cas-publish-manifest! store base-k
                                             [(cons "shard.o" out-o)]
                                             meta: [kind: 'gvm-shard idx: idx mode: mode]
                                             lease: lease
                                             detect-drift?: refresh?)
                      (let (hdrs (and depfile (cas-parse-cc-depfile depfile in-c)))
                        (when (pair? hdrs)
                          (set! s0-headers hdrs)
                          (let (o-ns (or (cas-file-mtime-ns out-o) 0))
                            (publish-two-level-ffi-manifest!
                             store base-k 'gerbil-ffi-shard hdrs o-ns
                             [(cons "shard.o" out-o)]
                             [kind: 'gvm-ffi-shard idx: 0 mode: mode]
                             lease
                             detect-drift?: refresh?))))))
                  out-o)))))

        (let* ((indices (let lp ((i 0 :- :fixnum) (acc '() :- List))
                          (if (fx= i k) (reverse acc) (lp (fx1+ i) (cons i acc)))))
               ;; Structured data-parallel shard compilation on N:M Gambit threads when K > 1!
               (objs    (if (fx> k 1)
                          (cas-parallel-map compile-one-shard! indices)
                          (map compile-one-shard! indices))))
          (values objs s0-headers meta-ldp meta-ld meta-pc?)))))))

(def (cas-compile-sharded-c-to-obj! (store  : CasStore)
                                    (tc     : CasToolchain)
                                    (c-path : :string)
                                    (out-o  : :string)
                                    track:         (track         : :symbol := 'prod)
                                    ffi?:          (ffi?          : :boolean := #f)
                                    extra-cc-opts: (extra-cc-opts : List := '())
                                    srcdir:        (srcdir        :? :string := #f)
                                    libdir:        (libdir        :? :string := #f)
                                    orig-c-dir:    (orig-c-dir    :? :string := #f)
                                    lease:         (lease         :? CasLease := #f))
  => (Maybe List)
  (let (work-dir (path-expand (string-append ".shards." (number->string (cas-getpid)) "."
                                             (number->string (random-integer 1000000)) "."
                                             (path-strip-directory out-o))
                              (path-expand "tmp" (cas-store-root store))))
    (create-directory* work-dir)
    (:- (unwind-protect
          (let-values (((objs hdrs _mldp _mld _mpc)
                        (cas-compile-sharded-c-files! store tc c-path work-dir
                                                      mode: 'obj
                                                      track: track
                                                      ffi?: ffi?
                                                      extra-cc-opts: extra-cc-opts
                                                      srcdir: srcdir
                                                      libdir: libdir
                                                      orig-c-dir: orig-c-dir
                                                      lease: lease)))
            (if (fx= (length objs) 1)
              (begin
                (cas-atomic-place-file! (: (car objs) :string) out-o executable?: #f)
                hdrs)
              (let* ((merged     (path-expand "merged.o" work-dir))
                     (ld-r-words (cas-split-shell-words (or tc.shard-ld-r (string-append tc.cc " -r -nostdlib")))))
                (run-process [ld-r-words ... "-o" merged objs ...]
                             stdin-redirection: #f
                             stdout-redirection: #f
                             stderr-redirection: #f
                             coprocess: void)
                (when tc.shard-localize
                  (let (loc-words (cas-split-shell-words (: tc.shard-localize :string)))
                    (run-process [loc-words ... merged]
                                 stdin-redirection: #f
                                 stdout-redirection: #f
                                 stderr-redirection: #f
                                 coprocess: void)))
                (cas-atomic-place-file! merged out-o executable?: #f)
                hdrs)))
          (when (file-exists? work-dir)
            (with-catch void (lambda () (delete-file-or-directory work-dir #t)))))
        (Maybe List))))

;;;----------------------------------------------------------------------------
;;; External Native Library Input Digestion (`.dylib` / `.so` / `.a` / `-L`/`-l`)

(def (external-lib-file-path? (arg : :string))
  => :boolean
  (:- (and (fx> (string-length arg) 2)
           (not (char=? (string-ref arg 0) #\-))
           (or (string-suffix? ".dylib" arg)
               (string-suffix? ".so" arg)
               (string-suffix? ".a" arg)
               (string-suffix? ".dll" arg)
               (string-suffix? ".lib" arg)
               (and (string-contains arg ".so.") #t)))
      :boolean))

(def (resolve-lib-in-dirs (name : :string) (dirs : List) (static-only? : :boolean := #f))
  => (Maybe :string)
  (let ((cands (cond
                ((and (fx> (string-length name) 1)
                      (char=? (string-ref name 0) #\:))
                 [(substring name 1 (string-length name))])
                (static-only?
                 [(string-append "lib" name ".a")])
                (else
                 [(string-append "lib" name ".dylib")
                  (string-append "lib" name ".so")
                  (string-append "lib" name ".a")]))))
    (let lp ((ds dirs :- List))
      (if (null? ds)
        #f
        (let (d (: (car ds) :string))
          (let clp ((cs cands :- List))
            (if (null? cs)
              (lp (cdr ds))
              (let (p (path-expand (: (car cs) :string) d))
                (if (file-exists? p)
                  p
                  (clp (cdr cs)))))))))))

(def (resolve-framework-in-dirs (name : :string) (dirs : List))
  => (Maybe :string)
  (let ((fw-dir (string-append name ".framework")))
    (let lp ((ds dirs :- List))
      (if (null? ds)
        #f
        (let* ((d  (: (car ds) :string))
               (p1 (path-expand (string-append fw-dir "/" name) d))
               (p2 (path-expand (string-append fw-dir "/Versions/Current/" name) d)))
          (cond
           ((file-exists? p1) p1)
           ((file-exists? p2) p2)
           (else (lp (cdr ds)))))))))

(def (expand-linker-tokens (args : List))
  (let ((visited-rsp (make-hash-table))
        (rsp-files   '()))
    (def (expand-list (xs : List) (acc : List))
      => List
      (match xs
        (["-Xlinker" tok . rest]
         ;; `-Xlinker <tok>` forwards `<tok>` directly to the linker (identical to `-Wl,<tok>`).
         (expand-list (cons tok rest) acc))
        ([a . rest]
         (cond
          ((and (string? a) (string-prefix? "-Wl," a) (fx> (string-length a) 4))
           (let (subs (filter (lambda (s) (not (string-empty? s)))
                              (string-split (substring a 4 (string-length a)) #\,)))
             (expand-list (append subs rest) acc)))
          ((and (string? a) (fx> (string-length a) 1) (char=? (string-ref a 0) #\@))
           (let ((rsp (substring a 1 (string-length a))))
             (if (file-exists? rsp)
               (let (norm (with-catch (lambda (_) rsp) (lambda () (path-normalize rsp))))
                 (if (hash-key? visited-rsp norm)
                   (expand-list rest acc)
                   (begin
                     (hash-put! visited-rsp norm #t)
                     (set! rsp-files (cons norm rsp-files))
                     (let (words (with-catch (lambda (_) '())
                                   (lambda () (cas-split-shell-words (read-file-string norm)))))
                       (expand-list (append words rest) acc)))))
               (expand-list rest (cons a acc)))))
          (else
           (expand-list rest (cons a acc)))))
        (else acc)))
    (values (reverse (expand-list args '())) rsp-files)))

(def +linker-two-arg-file-flags+
  '("-force_load" "-load_hidden" "-lazy_library" "-needed_library" "-weak_library"
    "-exported_symbols_list" "-unexported_symbols_list" "-reexported_symbols_list"
    "-order_file" "-filelist" "--version-script" "--dynamic-list" "-T" "--script"))

(def +linker-eq-file-prefixes+
  '("--version-script=" "--dynamic-list=" "--script="))

(def (extract-eq-flag-value (s : :string) (prefixes : List))
  => (Maybe :string)
  (:- (let lp ((ps prefixes :- List))
        (if (null? ps)
          #f
          (let (p (: (car ps) :string))
            (if (and (string-prefix? p s) (fx> (string-length s) (string-length p)))
              (substring s (string-length p) (string-length s))
              (lp (cdr ps))))))
      (Maybe :string)))

(def (cas-resolve-external-lib-digests (store : CasStore) (args : List))
  => List
  (let-values (((flat-args rsp-files) (expand-linker-tokens args)))
    (let* ((env-lp (let (raw (getenv "LIBRARY_PATH" #f))
                     (if (and raw (not (string-empty? raw)))
                       (filter (lambda (s) (not (string-empty? s))) (string-split raw #\:))
                       '())))
           (search-dirs     '())
           (framework-dirs  '())
           (framework-names '())
           (lib-entries     '())
           (direct-files    rsp-files)
           (static-mode?    #f))
      (def (add-filelist-entries! (flpath : :string))
        => :void
        (with-catch void
          (lambda ()
            (for-each
              (lambda (ln)
                (let (p (string-trim-eol ln))
                  (when (and (not (string-empty? p)) (file-exists? p))
                    (set! direct-files (cons p direct-files)))))
              (read-file-lines flpath))))
        (void))
      (def (handle-single-token! (s : :string))
        => :void
        (cond
         ((member s '("-static" "-Bstatic" "-dn" "-non_shared"))
          (set! static-mode? #t))
         ((member s '("-Bdynamic" "-dy" "-call_shared"))
          (set! static-mode? #f))
         ((and (string-prefix? "--library-path=" s) (fx> (string-length s) 15))
          (set! search-dirs (cons (substring s 15 (string-length s)) search-dirs)))
         ((and (string-prefix? "-L=" s) (fx> (string-length s) 3))
          (set! search-dirs (cons (substring s 3 (string-length s)) search-dirs)))
         ((and (string-prefix? "-L" s) (fx> (string-length s) 2))
          (set! search-dirs (cons (substring s 2 (string-length s)) search-dirs)))
         ((and (string-prefix? "-F" s) (fx> (string-length s) 2))
          (set! framework-dirs (cons (substring s 2 (string-length s)) framework-dirs)))
         ((and (string-prefix? "--library=" s) (fx> (string-length s) 10))
          (set! lib-entries (cons (cons (substring s 10 (string-length s)) static-mode?) lib-entries)))
         ((and (string-prefix? "-l" s) (fx> (string-length s) 2))
          (set! lib-entries (cons (cons (substring s 2 (string-length s)) static-mode?) lib-entries)))
         ((extract-eq-flag-value s +linker-eq-file-prefixes+)
          => (lambda (fp)
               (when (file-exists? (: fp :string))
                 (set! direct-files (cons (: fp :string) direct-files)))))
         ((and (string-prefix? "-T" s) (fx> (string-length s) 2)
               (file-exists? (substring s 2 (string-length s))))
          (set! direct-files (cons (substring s 2 (string-length s)) direct-files)))
         ((and (external-lib-file-path? s) (file-exists? s))
          (set! direct-files (cons s direct-files))))
        (void))
      (let lp ((xs flat-args :- List))
        (match xs
          ([(or "-L" "--library-path") dir . rest]
           (set! search-dirs (cons (: dir :string) search-dirs))
           (lp rest))
          ([(or "-l" "--library") nm . rest]
           (set! lib-entries (cons (cons (: nm :string) static-mode?) lib-entries))
           (lp rest))
          (["-F" dir . rest]
           (set! framework-dirs (cons (: dir :string) framework-dirs))
           (lp rest))
          (["-framework" nm . rest]
           (set! framework-names (cons (: nm :string) framework-names))
           (lp rest))
          ([flag path . rest]
           (if (and (string? flag)
                    (member flag +linker-two-arg-file-flags+)
                    (string? path)
                    (file-exists? (: path :string)))
             (begin
               (set! direct-files (cons (: path :string) direct-files))
               (when (string=? (: flag :string) "-filelist")
                 (add-filelist-entries! (: path :string)))
               (lp rest))
             (begin
               (handle-single-token! (: flag :string))
               (lp (cons path rest)))))
          ([a . rest]
           (handle-single-token! (: a :string))
           (lp rest))
          (else (void))))
      (let* ((dirs    (append (reverse search-dirs) env-lp))
             (fw-dirs (reverse framework-dirs))
             (res-libs
              (foldl (lambda (entry acc)
                       (let (p (resolve-lib-in-dirs (: (car entry) :string) dirs (: (cdr entry) :boolean)))
                         (if p (cons p acc) acc)))
                     direct-files
                     (reverse lib-entries)))
             (resolved
              (foldl (lambda (nm acc)
                       (let (p (resolve-framework-in-dirs (: nm :string) fw-dirs))
                         (if p (cons p acc) acc)))
                     res-libs
                     (reverse framework-names)))
             (seen (make-hash-table))
             (digs '()))
        (for-each
          (lambda (p)
            (let (norm (with-catch (lambda (_) p) (lambda () (path-normalize p))))
              (unless (hash-key? seen norm)
                (hash-put! seen norm #t)
                (let (d (cas-file-sha256-memo norm store))
                  (when d
                    (set! digs (cons (cons norm d) digs)))))))
          resolved)
        (list-sort (lambda (a b) (string<? (car a) (car b))) digs)))))

;;;----------------------------------------------------------------------------
;;; Whole-Module Dynamic `.o1` & Static Module Compilation with Shard Fallback

(def (cas-compile-dynamic-o1-cached! (store        : CasStore)
                                     (scm-path     : :string)
                                     (o1-dest      : :string)
                                     (stem         : :string)
                                     (o1-name      : :string)
                                     (rt-opts      : List)
                                     (compile-opts : List)
                                     track:        (track        : :symbol := 'prod)
                                     srcdir:       (srcdir       :? :string := #f)
                                     libdir:       (libdir       :? :string := #f)
                                     lease:        (lease        :? CasLease := #f)
                                     fallback-run: (fallback-run :? :procedure := #f))
  => :symbol
  (using (tc (cas-current-toolchain) :- CasToolchain)
    (let-values (((scm-dig raw-ffi? _nh) (cas-scm-file-info scm-path store)))
      (unless (string? scm-dig)
        (error "missing Scheme input for native compile" scm-path))
      (if (gsc-opts-have-pkg-config? compile-opts)
        ;; CLI `-pkg-config` / `-pkg-config-path` resolves dynamic external flags/libs
        ;; outside CAS input digestion: fail closed (never serve or publish into CAS).
        (let ((work-dir (path-expand (string-append ".dynpc." (number->string (cas-getpid)) "." stem
                                                    "." (number->string (random-integer 1000000)))
                                     (path-expand "tmp" (cas-store-root store))))
              (runner   (or fallback-run
                            (lambda (prog args)
                              (run-process [prog args ...]
                                           stdin-redirection: #f
                                           stdout-redirection: #f
                                           stderr-redirection: #f
                                           coprocess: void)))))
          (atomic-fxbox-fetch-add! +whole-misses-box+ 1 'relaxed)
          (create-directory* work-dir)
          (:- (unwind-protect
                (let (tmp-o1 (path-expand o1-name work-dir))
                  (runner tc.gsc-path
                          [(if (gerbil-runtime-smp?) ["-:p1"] []) ...
                           rt-opts ...
                           "-module-ref" stem
                           "-linker-name" o1-name
                           "-o" tmp-o1
                           compile-opts ...
                           scm-path])
                  (cas-atomic-place-file! tmp-o1 o1-dest executable?: #t)
                  'pkg-config-built)
                (when (file-exists? work-dir)
                  (with-catch void (lambda () (delete-file-or-directory work-dir #t)))))
              :symbol))
      (let* ((ld-prelude     (extract-gsc-flag-values "-ld-options-prelude" compile-opts))
             (ld-opts        (extract-gsc-flag-values "-ld-options" compile-opts))
             (cc-opts        (extract-gsc-flag-values "-cc-options" compile-opts))
             (ffi?           (or raw-ffi? (cc-opts-have-header-include? cc-opts)))
             (simple-cc?     (or (null? cc-opts) (equal? cc-opts '("-g"))))
             (direct-mir?    (and (not ffi?)
                                  simple-cc?
                                  (null? ld-prelude)
                                  (null? ld-opts)
                                  (not (gsc-opts-have-pkg-config? compile-opts))
                                  (memq tc.direct-mir-mode '(all dyn))
                                  #t))
             (native-obj-dyn?
              (and (not direct-mir?)
                   (cas-toolchain-native-obj-enabled? tc)
                   (not ffi?)
                   simple-cc?
                   (not tc.pure-shard-cc)
                   (not tc.pure-shard-cflags)
                   (not (gsc-opts-have-pkg-config? compile-opts))
                   (not (member "-host-shard-weight" compile-opts))
                   #t))
             (eff-track      (cond
                              (direct-mir?     'mir)
                              (native-obj-dyn? 'native)
                              (else            track)))
             (ext-lib-digs   (cas-resolve-external-lib-digests store (append ld-prelude ld-opts)))
             (tc-epoch       (cas-toolchain-epoch (cas-store-root store) tc.abi-key))
             (refresh?       (cas-refresh-mode?))
             (base-k
              (cas-sha256-hex-string
               (call-with-output-string
                (lambda (p)
                  (write (list 'gerbil-dyn-o1
                               tc.abi-key tc-epoch eff-track stem o1-name scm-dig compile-opts ext-lib-digs)
                         p)))))
             (raw-found
              (and (not refresh?)
                   (if (not ffi?)
                     (resolve-two-level-or-direct-manifest store base-k 'gerbil-dyn-ffi-o1 lease)
                     (lookup-two-level-ffi-manifest store base-k 'gerbil-dyn-ffi-o1 lease))))
             (found
              (and (CasManifest? raw-found)
                   (using (rm raw-found :- CasManifest)
                     (let (fmt (manifest-o1-format store rm))
                       (if (cas-o1-format-compatible? fmt tc)
                         rm
                         (begin
                           (cas-evict-manifest! store rm.action-key)
                           #f)))))))
        (if (cas-try-materialize-hit! store found 1
              (lambda (hm)
                (using (m hm :- CasManifest)
                  (cas-materialize-entry! store (car m.outputs) o1-dest
                                          executable?: #t writable?: #t)
                  (cas-touch-file-now! o1-dest)
                  (cas-record-file-sha256! o1-dest (: (vector-ref (car m.outputs) 1) :string) store)
                  (atomic-fxbox-fetch-add! +whole-hits-box+ 1 'relaxed))))
          'whole-hit
          (let* ((gsc-only-opts  (strip-gsc-cc-ld-options compile-opts))
                 (gambit-dyn-pch?
                  (and (not direct-mir?)
                       (not native-obj-dyn?)
                       tc.two-stage-pch?
                       (not (cas-c2m-compiler? tc.cc tc.cc-family))
                       tc.gambuild-cc-matches?
                       (not (getenv "CORCXXFLAGS_GAMBUILD" #f))
                       (not (getenv "LDFLAGS_GAMBUILD" #f))
                       (let* ((dbg-g? (and (member "-g" cc-opts) #t))
                              (suffix (if dbg-g? "-dyn-g" "-dyn")))
                         (cas-toolchain-prebuilt-pch-valid? tc suffix))))
                 (gsc-fast-dyn?  (and gambit-dyn-pch?
                                      (not ffi?)
                                      (eq? track 'prod)
                                      (not tc.pure-shard-cc)
                                      (not tc.pure-shard-cflags)
                                      (null? ld-prelude)
                                      (null? ld-opts)
                                      simple-cc?
                                      (not (gsc-opts-have-pkg-config? compile-opts))
                                      (not (member "-host-shard-weight" compile-opts))))
                 (can-direct?    (and (not direct-mir?)
                                      (not native-obj-dyn?)
                                      (not gsc-fast-dyn?)
                                      (not (cas-c2m-compiler? tc.cc tc.cc-family))
                                      (not (gsc-opts-have-pkg-config? compile-opts))
                                      (not (string-empty? tc.cc))
                                      (pair? tc.flags-dyn)))
                 (work-dir       (path-expand (string-append ".dyn." (number->string (cas-getpid)) "." stem
                                                             "." (number->string (random-integer 1000000)))
                                              (path-expand "tmp" (cas-store-root store)))))
            (atomic-fxbox-fetch-add! +whole-misses-box+ 1 'relaxed)
            (create-directory* work-dir)
            (:- (unwind-protect
                  (if can-direct?
                    (let ((tmp-c      (path-expand (string-append stem ".c") work-dir))
                          (tmp-o1     (path-expand o1-name work-dir))
                          (orig-c-dir (path-directory (path-expand scm-path)))
                          (gsc-c-args [(if (gerbil-runtime-smp?) ["-:p1"] []) ...
                                       rt-opts ...
                                       "-target" "C"
                                       "-c" "-o" (path-expand (string-append stem ".c") work-dir)
                                       "-module-ref" stem
                                       "-linker-name" o1-name
                                       gsc-only-opts ...
                                       scm-path]))
                      ;; Route Scheme->C through the persistent gsc worker pool when available.
                      (if fallback-run
                        (fallback-run tc.gsc-path gsc-c-args)
                        (run-process [tc.gsc-path gsc-c-args ...]
                                     stdin-redirection: #f
                                     stdout-redirection: #f
                                     stderr-redirection: #f
                                     coprocess: void))
                      (let* ((linfo (or (cas-extract-c-linker-info tmp-c) ""))
                             (shard-count (parse-host-shards-from-linker-info linfo)))
                        (let-values (((meta-cc meta-ldp meta-ld meta-pc?)
                                      (cas-extract-c-meta-info linfo tc)))
                          (if meta-pc?
                            ;; Embedded `(##meta-info pkg-config ...)` resolves dynamic external
                            ;; flags/headers/libs via `gsc`: delegate directly without running
                            ;; `tc.cc` without pkg-config cflags and fail closed (never publish
                            ;; unverified pkg-config outputs into shared CAS).
                            (let (runner (or fallback-run
                                             (lambda (prog args)
                                               (run-process [prog args ...]
                                                            stdin-redirection: #f
                                                            stdout-redirection: #f
                                                            stderr-redirection: #f
                                                            coprocess: void))))
                              (runner tc.gsc-path
                                      [(if (gerbil-runtime-smp?) ["-:p1"] []) ...
                                       rt-opts ...
                                       "-o" tmp-o1
                                       compile-opts ...
                                       tmp-c])
                              (cas-atomic-place-file! tmp-o1 o1-dest executable?: #t)
                              'pkg-config-built)
                            (let* ((eff-cc-opts   (append meta-cc cc-opts))
                                   (eff-ffi?      (or ffi? (cc-opts-have-header-include? meta-cc)))
                                   (meta-ext-pre  (cas-resolve-external-lib-digests store (append meta-ldp meta-ld)))
                                   (sharded?      (and (fx> shard-count 1)
                                                       (cas-sharding-allowed? tc 'dyn eff-cc-opts)))
                                   (single-step?  (not sharded?)))
                              (let-values (((hdrs shard-cnt build-tag)
                                            (if single-step?
                                              ;; Single-TU unsharded module: compile and link `.c -> .o1`
                                              ;; in one C compiler invocation without redundant `s0.o`
                                              ;; slicing, intermediate object I/O, or duplicate shard CAS write.
                                              (let* ((opt-flags   (cas-track-opt-flags tc track))
                                                     (pch-flags   (cas-ensure-two-stage-pch!
                                                                   tc (cas-store-root store) 'dyn
                                                                   track: track
                                                                   extra-cc-opts: eff-cc-opts))
                                                     (reloc-flags (cas-relocation-cc-flags
                                                                   tc srcdir: srcdir libdir: libdir))
                                                     (depfile     (and eff-ffi? (path-expand "s0.d" work-dir)))
                                                     (dep-flags   (if depfile ["-MD" "-MF" depfile] []))
                                                     (orig-inc    (if (and orig-c-dir (not (string-empty? orig-c-dir)))
                                                                    [(string-append "-I" orig-c-dir)]
                                                                    []))
                                                     (lto-cache   (cas-thinlto-cache-flags
                                                                   tc (cas-store-root store)
                                                                   (append meta-ldp ld-prelude meta-ld ld-opts))))
                                                (run-process [tc.cc
                                                              opt-flags ...
                                                              tc.flags-dyn ...
                                                              tc.defs-dyn ...
                                                              (string-append "-I" tc.gambit-incdir)
                                                              orig-inc ...
                                                              (string-append "-I" work-dir)
                                                              pch-flags ...
                                                              reloc-flags ...
                                                              eff-cc-opts ...
                                                              dep-flags ...
                                                              meta-ldp ...
                                                              ld-prelude ...
                                                              lto-cache ...
                                                              "-o" tmp-o1
                                                              tmp-c
                                                              meta-ld ...
                                                              ld-opts ...]
                                                             stdin-redirection: #f
                                                             stdout-redirection: #f
                                                             stderr-redirection: #f
                                                             coprocess: void)
                                                (values (and depfile (cas-parse-cc-depfile depfile tmp-c))
                                                        1
                                                        'direct-built))
                                              (let-values (((objs sh-hdrs sh-mldp sh-mld _sh-mpc?)
                                                            (cas-compile-sharded-c-files!
                                                             store tc tmp-c work-dir
                                                             mode: 'dyn
                                                             track: track
                                                             ffi?: eff-ffi?
                                                             extra-cc-opts: cc-opts
                                                             srcdir: srcdir
                                                             libdir: libdir
                                                             orig-c-dir: orig-c-dir
                                                             lease: lease)))
                                                (let (lto-cache (cas-thinlto-cache-flags
                                                                 tc (cas-store-root store)
                                                                 (append sh-mldp ld-prelude sh-mld ld-opts)))
                                                  (run-process [tc.cc
                                                                (cas-track-opt-flags tc track) ...
                                                                tc.flags-dyn ...
                                                                tc.defs-dyn ...
                                                                sh-mldp ...
                                                                ld-prelude ...
                                                                lto-cache ...
                                                                "-o" tmp-o1
                                                                objs ...
                                                                sh-mld ...
                                                                ld-opts ...]
                                                               stdin-redirection: #f
                                                               stdout-redirection: #f
                                                               stderr-redirection: #f
                                                               coprocess: void))
                                                (values sh-hdrs (length objs) 'shard-built)))))
                                (let* ((out-ns        (or (cas-file-mtime-ns tmp-o1) 0))
                                       (o1-fmt        (cas-detect-o1-format tmp-o1))
                                       (o1-dig        #f)
                                       (meta-ext-post (cas-resolve-external-lib-digests store (append meta-ldp meta-ld)))
                                       (meta-paths    (map car meta-ext-post))
                                       (same-in?      (and (fx= (cas-toolchain-epoch (cas-store-root store) tc.abi-key) tc-epoch)
                                                           (let-values (((post-dig _f _n) (cas-scm-file-info scm-path store)))
                                                             (and (string? post-dig) (string=? scm-dig post-dig)))
                                                           (equal? (cas-resolve-external-lib-digests store (append ld-prelude ld-opts))
                                                                   ext-lib-digs)
                                                           (equal? meta-ext-post meta-ext-pre))))
                                  (when same-in?
                                    (if (and (not eff-ffi?) (null? meta-paths))
                                      (let (man (cas-publish-manifest! store base-k
                                                                       [(cons o1-name tmp-o1)]
                                                                       meta: [kind: 'dyn-o1 stem: stem fmt: o1-fmt shards: shard-cnt]
                                                                       lease: lease
                                                                       detect-drift?: refresh?))
                                        (using (m man :- CasManifest)
                                          (when (pair? m.outputs)
                                            (set! o1-dig (: (vector-ref (car m.outputs) 1) :string)))))
                                      (let (all-deps
                                            (list-sort string<?
                                                       (let ((seen (make-hash-table)))
                                                         (for-each (cut hash-put! seen <> #t) (or hdrs '()))
                                                         (for-each (cut hash-put! seen <> #t) meta-paths)
                                                         (hash-keys seen))))
                                        (when (and (or (not eff-ffi?) (pair? hdrs)) (pair? all-deps))
                                          (publish-two-level-ffi-manifest!
                                           store base-k 'gerbil-dyn-ffi-o1 all-deps out-ns
                                           [(cons o1-name tmp-o1)]
                                           [kind: 'dyn-ffi-o1 stem: stem fmt: o1-fmt shards: shard-cnt]
                                           lease
                                           detect-drift?: refresh?))))
                                    (cas-reset-toolchain-faults! store tc.abi-key))
                                  (cas-atomic-place-file! tmp-o1 o1-dest executable?: #t)
                                  (when (string? o1-dig)
                                    (cas-record-file-sha256! o1-dest (: o1-dig :string) store))
                                  build-tag)))))))
                    ;; Fast single-pass delegation to Gambit's zero-fork direct-exec + prebuilt
                    ;; dyn two-phase PCH (or Direct-MIR #!GMIRB when GAMBIT_DIRECT_MIR is active).
                    ;; Preserves `simple-cc-opts?` (no injected `-ffile-prefix-map`) so neither
                    ;; Direct-MIR (`try-mir-dyn?`) nor `##gambuild-try-direct-c-exec` degrades.
                    (let* ((tmp-o1      (path-expand o1-name work-dir))
                           (depfile     (and ffi? (path-expand (string-append stem ".d") work-dir)))
                           (keep-fast?  (and (or direct-mir? native-obj-dyn? gsc-fast-dyn?) (not ffi?)))
                           (need-reloc? (and (not keep-fast?)
                                             (or ffi? (and (member "-g" cc-opts) #t))))
                           (reloc       (if need-reloc?
                                          (cas-relocation-cc-flags tc srcdir: srcdir libdir: libdir)
                                          []))
                           (injected-cc (append reloc (if depfile ["-MD" "-MF" depfile] [])))
                           (lto-cache   (if keep-fast?
                                          []
                                          (cas-thinlto-cache-flags tc (cas-store-root store)
                                                                   (append ld-prelude ld-opts))))
                           (eff-opts    (let* ((o1 (if (pair? injected-cc)
                                                     (cons* "-cc-options" (string-join injected-cc " ") compile-opts)
                                                     compile-opts)))
                                          (if (pair? lto-cache)
                                            (cons* "-ld-options" (string-join lto-cache " ") o1)
                                            o1)))
                           (mir-env     (if direct-mir? (cas-toolchain-mir-env tc) '()))
                           (runner      (or fallback-run
                                            (lambda (prog args)
                                              (let (cmd (if (pair? mir-env)
                                                          ["env"
                                                           (map (lambda (kv)
                                                                  (string-append (: (car kv) :string) "=" (: (cdr kv) :string)))
                                                                mir-env) ...
                                                           prog args ...]
                                                          [prog args ...]))
                                                (run-process cmd
                                                             stdin-redirection: #f
                                                             stdout-redirection: #f
                                                             stderr-redirection: #f
                                                             coprocess: void))))))
                      (runner tc.gsc-path
                              [(if (gerbil-runtime-smp?) ["-:p1"] []) ...
                               rt-opts ...
                               "-module-ref" stem
                               "-linker-name" o1-name
                               "-o" tmp-o1
                               eff-opts ...
                               scm-path])
                      (let ((out-ns   (or (cas-file-mtime-ns tmp-o1) 0))
                            (o1-fmt   (cas-detect-o1-format tmp-o1))
                            (o1-dig   #f)
                            (same-in? (and (not (and ffi? (scm-file-has-meta-info? scm-path)))
                                           (fx= (cas-toolchain-epoch (cas-store-root store) tc.abi-key) tc-epoch)
                                           (let-values (((post-dig _f _n) (cas-scm-file-info scm-path store)))
                                             (and (string? post-dig) (string=? scm-dig post-dig)))
                                           (equal? (cas-resolve-external-lib-digests store (append ld-prelude ld-opts))
                                                   ext-lib-digs))))
                        (when same-in?
                          (if (not ffi?)
                            (let (man (cas-publish-manifest! store base-k
                                                             [(cons o1-name tmp-o1)]
                                                             meta: [kind: 'dyn-o1 stem: stem fmt: o1-fmt]
                                                             lease: lease
                                                             detect-drift?: refresh?))
                              (using (m man :- CasManifest)
                                (when (pair? m.outputs)
                                  (set! o1-dig (: (vector-ref (car m.outputs) 1) :string)))))
                            (let (hdrs (and depfile (cas-parse-cc-depfile depfile "" allow-missing-c?: #t)))
                              (when (pair? hdrs)
                                (publish-two-level-ffi-manifest!
                                 store base-k 'gerbil-dyn-ffi-o1 hdrs out-ns
                                 [(cons o1-name tmp-o1)]
                                 [kind: 'dyn-ffi-o1 stem: stem fmt: o1-fmt]
                                 lease
                                 detect-drift?: refresh?))))
                          (cas-reset-toolchain-faults! store tc.abi-key))
                        (cas-atomic-place-file! tmp-o1 o1-dest executable?: #t)
                        (when (string? o1-dig)
                          (cas-record-file-sha256! o1-dest (: o1-dig :string) store))
                        (cond
                         (native-obj-dyn? 'gsc-native-built)
                         ((or direct-mir? gsc-fast-dyn?) 'gsc-fast-built)
                         (else 'fallback-built)))))
                  (when (file-exists? work-dir)
                    (with-catch void (lambda () (delete-file-or-directory work-dir #t)))))
                :symbol))))))))

(def (cas-compile-static-module-cached! (store      : CasStore)
                                        (scm-path   : :string)
                                        (c-dest     : :string)
                                        (o-dest     : :string)
                                        (ref        : :string)
                                        (gsc-c-opts : List)
                                        (cc-opts    : List)
                                        track:     (track     : :symbol := 'prod)
                                        lease:     (lease     :? CasLease := #f)
                                        lock-path: (lock-path :? :string := #f))
  => :boolean
  (using (tc (cas-current-toolchain) :- CasToolchain)
    (let-values (((scm-dig raw-ffi? _nh) (cas-scm-file-info scm-path store)))
      (if (or (not (string? scm-dig))
              (string-empty? tc.cc)
              (gsc-opts-have-pkg-config? cc-opts))
        #f
        (let* ((norm-cc-opts (normalize-gsc-or-raw-cc-opts cc-opts))
               (ffi?         (or raw-ffi? (cc-opts-have-header-include? norm-cc-opts)))
               (tc-epoch     (cas-toolchain-epoch (cas-store-root store) tc.abi-key))
               (refresh?     (cas-refresh-mode?))
               (bmir-dest    (string-append o-dest ".mir.bmir"))
               (with-out-lock
                (lambda (thunk)
                  (if (and lock-path (not (string-empty? lock-path)))
                    (cas-with-file-lock lock-path thunk)
                    (thunk))))
               (base-k
                (cas-sha256-hex-string
                 (call-with-output-string
                  (lambda (p)
                    (write (list 'gerbil-static-mod
                                 tc.abi-key tc-epoch track ref scm-dig gsc-c-opts norm-cc-opts)
                           p)))))
               (found
                (and (not refresh?)
                     (if (not ffi?)
                       (resolve-two-level-or-direct-manifest store base-k 'gerbil-static-ffi-mod lease)
                       (lookup-two-level-ffi-manifest store base-k 'gerbil-static-ffi-mod lease)))))
          (if (cas-try-materialize-hit! store found 2
                (lambda (hm)
                  (using (m hm :- CasManifest)
                    (with-out-lock
                      (lambda ()
                        (cas-materialize-entry! store (car m.outputs) c-dest
                                                executable?: #f writable?: #t)
                        (cas-materialize-entry! store (cadr m.outputs) o-dest
                                                executable?: #f writable?: #t)
                        (cas-touch-file-now! c-dest)
                        (cas-touch-file-now! o-dest)
                        (if (and (pair? (cddr m.outputs))
                                 (string=? (: (vector-ref (caddr m.outputs) 0) :string) "mod.o.mir.bmir"))
                          (begin
                            (cas-materialize-entry! store (caddr m.outputs) bmir-dest
                                                    executable?: #f writable?: #t)
                            (cas-touch-file-now! bmir-dest))
                          (when (file-exists? bmir-dest)
                            (with-catch void (lambda () (delete-file bmir-dest)))))))
                    (atomic-fxbox-fetch-add! +whole-hits-box+ 1 'relaxed))))
            #t
            (let (work-dir (path-expand (string-append ".st." (number->string (cas-getpid)) "."
                                                       (number->string (random-integer 1000000)) "." ref)
                                        (path-expand "tmp" (cas-store-root store))))
              (atomic-fxbox-fetch-add! +whole-misses-box+ 1 'relaxed)
              (create-directory* work-dir)
              (:- (unwind-protect
                    (let* ((tmp-c (path-expand (string-append ref ".c") work-dir))
                           (tmp-o (path-expand (string-append ref ".o") work-dir))
                           (native-obj-static?
                            (and (cas-toolchain-native-obj-enabled? tc)
                                 (not ffi?)
                                 (or (null? norm-cc-opts) (equal? norm-cc-opts '("-g")))
                                 (not tc.pure-shard-cc)
                                 (not tc.pure-shard-cflags)
                                 (not (member "-host-shard-weight" gsc-c-opts)))))
                      (if native-obj-static?
                        ;; Emit native `.o` and its minimal `___LINKER_INFO` `.c` stub in one `gsc`
                        ;; pass; if embedded `(##meta-info ...)` introduces C headers/flags, fall
                        ;; back to the two-level `-MD -MF` C-compile path below.
                        (begin
                          (run-process [tc.gsc-path
                                        (if (gerbil-runtime-smp?) ["-:p1"] []) ...
                                        "-obj" "-keep-temp" "-o" tmp-o
                                        "-module-ref" ref "-linker-name" ref
                                        gsc-c-opts ... scm-path]
                                       stdin-redirection: #f
                                       stdout-redirection: #f
                                       stderr-redirection: #f
                                       coprocess: void)
                          (let* ((scm-c (path-expand
                                         (string-append (path-strip-extension (path-strip-directory scm-path)) ".c")
                                         work-dir))
                                 (gen-c (cond
                                         ((file-exists? tmp-c) tmp-c)
                                         ((file-exists? scm-c) scm-c)
                                         (else tmp-c)))
                                 (linker-info (or (cas-extract-c-linker-info gen-c) "")))
                            (let-values (((meta-cc _mldp _mld meta-pc?)
                                          (cas-extract-c-meta-info linker-info tc)))
                              (cond
                               (meta-pc? #f)
                               ((or (pair? meta-cc)
                                    (cc-opts-have-header-include? meta-cc)
                                    (not (file-exists? tmp-o))
                                    (not (file-exists? gen-c)))
                                (run-process [tc.gsc-path
                                              (if (gerbil-runtime-smp?) ["-:p1"] []) ...
                                              "-c" "-o" tmp-c
                                              "-module-ref" ref "-linker-name" ref
                                              gsc-c-opts ... scm-path]
                                             stdin-redirection: #f
                                             stdout-redirection: #f
                                             stderr-redirection: #f
                                             coprocess: void)
                                (let* ((eff-ffi? (or ffi? (cc-opts-have-header-include? meta-cc)))
                                       (hdrs     (cas-compile-sharded-c-to-obj!
                                                  store tc tmp-c tmp-o
                                                  track: track
                                                  ffi?: eff-ffi?
                                                  extra-cc-opts: norm-cc-opts
                                                  orig-c-dir: (path-directory (path-expand scm-path))
                                                  lease: lease))
                                       (out-ns   (or (cas-file-mtime-ns tmp-o) 0))
                                       (same-in? (and (fx= (cas-toolchain-epoch (cas-store-root store) tc.abi-key) tc-epoch)
                                                      (let-values (((post-dig _f _n) (cas-scm-file-info scm-path store)))
                                                        (and (string? post-dig) (string=? scm-dig post-dig)))))
                                       (outs-spec [(cons "mod.c" tmp-c) (cons "mod.o" tmp-o)]))
                                  (when same-in?
                                    (if (not eff-ffi?)
                                      (cas-publish-manifest! store base-k outs-spec
                                                             meta: [kind: 'static-mod ref: ref mir-sidecar?: #f]
                                                             lease: lease detect-drift?: refresh?)
                                      (when (pair? hdrs)
                                        (publish-two-level-ffi-manifest!
                                         store base-k 'gerbil-static-ffi-mod hdrs out-ns outs-spec
                                         [kind: 'static-ffi-mod ref: ref mir-sidecar?: #f]
                                         lease detect-drift?: refresh?)))
                                    (cas-reset-toolchain-faults! store tc.abi-key))
                                  (with-out-lock
                                    (lambda ()
                                      (cas-atomic-place-file! tmp-c c-dest executable?: #f)
                                      (cas-atomic-place-file! tmp-o o-dest executable?: #f)
                                      (when (file-exists? bmir-dest)
                                        (with-catch void (lambda () (delete-file bmir-dest))))))
                                  #t))
                               (else
                                (let* ((same-in?  (and (fx= (cas-toolchain-epoch (cas-store-root store) tc.abi-key) tc-epoch)
                                                       (let-values (((post-dig _f _n) (cas-scm-file-info scm-path store)))
                                                         (and (string? post-dig) (string=? scm-dig post-dig)))))
                                       (outs-spec [(cons "mod.c" gen-c) (cons "mod.o" tmp-o)]))
                                  (when same-in?
                                    (cas-publish-manifest! store base-k outs-spec
                                                           meta: [kind: 'static-mod ref: ref mir-sidecar?: #f native-obj?: #t]
                                                           lease: lease detect-drift?: refresh?)
                                    (cas-reset-toolchain-faults! store tc.abi-key))
                                  (with-out-lock
                                    (lambda ()
                                      (cas-atomic-place-file! gen-c c-dest executable?: #f)
                                      (cas-atomic-place-file! tmp-o o-dest executable?: #f)
                                      (when (file-exists? bmir-dest)
                                        (with-catch void (lambda () (delete-file bmir-dest))))))
                                  #t))))))
                        (begin
                          (run-process [tc.gsc-path
                                        (if (gerbil-runtime-smp?) ["-:p1"] []) ...
                                        "-c" "-o" tmp-c
                                        "-module-ref" ref "-linker-name" ref
                                        gsc-c-opts ... scm-path]
                                       stdin-redirection: #f
                                       stdout-redirection: #f
                                       stderr-redirection: #f
                                       coprocess: void)
                          (let* ((linker-info (or (cas-extract-c-linker-info tmp-c) "")))
                            (let-values (((meta-cc _mldp _mld meta-pc?)
                                          (cas-extract-c-meta-info linker-info tc)))
                              (if meta-pc?
                                #f
                                (let* ((eff-ffi? (or ffi? (cc-opts-have-header-include? meta-cc)))
                                       (tmp-mir  (string-append (path-strip-extension tmp-c) ".mir"))
                                       (c2m-mir? (and (cas-c2m-compiler? tc.cc tc.cc-family)
                                                      (file-exists? tmp-mir)))
                                       (tmp-bmir (and c2m-mir? (string-append tmp-o ".mir.bmir")))
                                       (eff-cc   (if c2m-mir?
                                                   (cons "-D___GAMBIT_DIRECT_MIR" norm-cc-opts)
                                                   norm-cc-opts))
                                       (hdrs
                                        (if c2m-mir?
                                          ;; Overlap Direct-MIR `.mir -> .o.mir.bmir` with `.c -> .o`
                                          ;; just like `gambuild-C` under `c2m`.
                                          (let (res
                                                (cas-parallel-map
                                                  (lambda (task)
                                                    (if (eq? task 'mir)
                                                      (begin
                                                        (run-process [tc.cc
                                                                      (cas-track-opt-flags tc track) ...
                                                                      "-c" "-o" (: tmp-bmir :string)
                                                                      tmp-mir]
                                                                     stdin-redirection: #f
                                                                     stdout-redirection: #f
                                                                     stderr-redirection: #f
                                                                     coprocess: void)
                                                        #f)
                                                      (cas-compile-sharded-c-to-obj!
                                                       store tc tmp-c tmp-o
                                                       track: track
                                                       ffi?: eff-ffi?
                                                       extra-cc-opts: eff-cc
                                                       orig-c-dir: (path-directory (path-expand scm-path))
                                                       lease: lease)))
                                                  '(obj mir)))
                                            (car res))
                                          (cas-compile-sharded-c-to-obj!
                                           store tc tmp-c tmp-o
                                           track: track
                                           ffi?: eff-ffi?
                                           extra-cc-opts: eff-cc
                                           orig-c-dir: (path-directory (path-expand scm-path))
                                           lease: lease)))
                                       (out-ns   (or (cas-file-mtime-ns tmp-o) 0))
                                       (same-in? (and (fx= (cas-toolchain-epoch (cas-store-root store) tc.abi-key) tc-epoch)
                                                      (let-values (((post-dig _f _n) (cas-scm-file-info scm-path store)))
                                                        (and (string? post-dig) (string=? scm-dig post-dig)))))
                                       (outs-spec (if (and tmp-bmir (file-exists? tmp-bmir))
                                                    [(cons "mod.c" tmp-c)
                                                     (cons "mod.o" tmp-o)
                                                     (cons "mod.o.mir.bmir" tmp-bmir)]
                                                    [(cons "mod.c" tmp-c)
                                                     (cons "mod.o" tmp-o)])))
                                  (when same-in?
                                    (if (not eff-ffi?)
                                      (cas-publish-manifest! store base-k
                                                             outs-spec
                                                             meta: [kind: 'static-mod ref: ref mir-sidecar?: (and tmp-bmir #t)]
                                                             lease: lease
                                                             detect-drift?: refresh?)
                                      (when (pair? hdrs)
                                        (publish-two-level-ffi-manifest!
                                         store base-k 'gerbil-static-ffi-mod hdrs out-ns
                                         outs-spec
                                         [kind: 'static-ffi-mod ref: ref mir-sidecar?: (and tmp-bmir #t)]
                                         lease
                                         detect-drift?: refresh?)))
                                    (cas-reset-toolchain-faults! store tc.abi-key))
                                  (with-out-lock
                                    (lambda ()
                                      (cas-atomic-place-file! tmp-c c-dest executable?: #f)
                                      (cas-atomic-place-file! tmp-o o-dest executable?: #f)
                                      (if (and tmp-bmir (file-exists? tmp-bmir))
                                        (cas-atomic-place-file! tmp-bmir bmir-dest executable?: #f)
                                        (when (file-exists? bmir-dest)
                                          (with-catch void (lambda () (delete-file bmir-dest)))))))
                                  #t)))))))
                    (when (file-exists? work-dir)
                      (with-catch void (lambda () (delete-file-or-directory work-dir #t)))))
                  :boolean))))))))

(def (cas-link-executable-cached! (store      : CasStore)
                                  (cc-bin     : :string)
                                  (obj-paths  : List)
                                  (link-args  : List)
                                  (dest-bin   : :string)
                                  (link-thunk : :procedure)
                                  accepts-extra-args?: (accepts-extra-args? : :boolean := #f)
                                  lease: (lease :? CasLease := #f))
  => :symbol
  (using (tc (cas-current-toolchain) :- CasToolchain)
    (let* ((sidecars     (cas-c2m-sidecar-paths obj-paths))
           (all-inputs   (append obj-paths sidecars))
           (obj-digs
            (let lp ((ps all-inputs :- List) (acc '() :- List))
              (if (null? ps)
                (reverse acc)
                (let (d (cas-file-sha256-memo (: (car ps) :string) store))
                  (and d (lp (cdr ps) (cons d acc)))))))
           (ext-lib-digs (cas-resolve-external-lib-digests store link-args))
           (tc-epoch     (cas-toolchain-epoch (cas-store-root store) tc.abi-key))
           (refresh?     (cas-refresh-mode?))
           (key
            (and obj-digs
                 (cas-sha256-hex-string
                  (call-with-output-string
                   (lambda (p)
                     (write (list 'gerbil-exe-bin tc.abi-key tc-epoch cc-bin obj-digs link-args ext-lib-digs) p))))))
           (found (and (not refresh?) key (cas-lookup-manifest store key lease: lease))))
      (if (cas-try-materialize-hit! store found 1
            (lambda (hm)
              (using (m hm :- CasManifest)
                (cas-materialize-entry! store (car m.outputs) dest-bin
                                        executable?: #t writable?: #t)
                (cas-touch-file-now! dest-bin)
                (atomic-fxbox-fetch-add! +whole-hits-box+ 1 'relaxed))))
        'hit
        (let* ((lto-cache  (cas-thinlto-cache-flags tc (cas-store-root store) link-args))
               (mir-extra  (if (and (cas-c2m-compiler? cc-bin tc.cc-family) (pair? sidecars))
                             sidecars
                             []))
               (extra-args (append lto-cache mir-extra)))
          (atomic-fxbox-fetch-add! +whole-misses-box+ 1 'relaxed)
          (if (and accepts-extra-args? (pair? extra-args))
            (link-thunk extra-args)
            (link-thunk))
          (when (and key (file-exists? dest-bin))
            ;; Pre/Post Torn-Commit Gate: verify inputs, external libs, and toolchain
            ;; epoch did not change mid-link before publishing executable to shared CAS.
            (let* ((post-sidecars (cas-c2m-sidecar-paths obj-paths))
                   (post-inputs   (append obj-paths post-sidecars))
                   (post-digs
                    (let lp ((ps post-inputs :- List) (acc '() :- List))
                      (if (null? ps)
                        (reverse acc)
                        (let (d (cas-file-sha256-memo (: (car ps) :string) store))
                          (and d (lp (cdr ps) (cons d acc)))))))
                   (post-ext      (cas-resolve-external-lib-digests store link-args))
                   (post-epoch    (cas-toolchain-epoch (cas-store-root store) tc.abi-key)))
              (when (and (fx= post-epoch tc-epoch)
                         (equal? post-digs obj-digs)
                         (equal? post-ext ext-lib-digs))
                (cas-publish-manifest! store key
                                       [(cons (path-strip-directory dest-bin) dest-bin)]
                                       meta: [kind: 'exe-bin mir-sidecars: (length sidecars)]
                                       lease: lease
                                       detect-drift?: refresh?)
                (cas-reset-toolchain-faults! store tc.abi-key))))
          'built)))))
