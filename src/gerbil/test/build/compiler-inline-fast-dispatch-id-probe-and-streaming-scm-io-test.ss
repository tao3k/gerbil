;;; -*- Gerbil -*-
;;; Tests for Pair-First Single-Hop AST Dispatch, Hoisted compile-e-map/frame,
;;; Inlined id-cache Probe & Single-Miss Identifier Resolution, Zero-Flush
;;; Atomic/Escaped .scm Emission, and Streaming 64KB Timestamp-Ignoring Cutoff.
(import :std/test
        :std/misc/ports
        :gerbil/expander
        :gerbil/compiler/base
        :gerbil/compiler/method
        :gerbil/compiler/compile
        :gerbil/compiler/driver)
(export compiler-inline-fast-dispatch-id-probe-and-streaming-scm-io-test)

(def (emit-to-string code debug?)
  (parameterize ((current-compile-debug debug?))
    (call-with-output-string ""
      (lambda (p)
        (parameterize ((current-output-port p))
          (emit-scm-code code))))))

(def (write-to-string code)
  (call-with-output-string ""
    (lambda (p)
      (write code p)
      (newline p))))

(def (read-from-string str)
  (call-with-input-string str read))

(def (write-bytes-file path bytes)
  (call-with-output-file [path: path permissions: #o644]
    (lambda (p)
      (write-subu8vector bytes 0 (u8vector-length bytes) p))))

;; Test passes exercising pair-first dispatch and hoisted vs open-class compile-e-map/frame
(defcompile-method (apply-pair-first-sealed) (::pair-first-sealed ::identity) ()
  final:
  (%#call   pair-first-call/method)
  (%#ref    pair-first-ref/method)
  (%#quote  pair-first-quote/method))

(def (pair-first-call/frame self _stx e frame)
  (let ((args (compile-e-map/frame self (##cdr e) frame)))
    (cons 'mapped-call args)))

(def (pair-first-call/method self stx)
  (pair-first-call/frame self stx (stx-e stx) (current-compile-pass-frame)))

(def (pair-first-ref/frame _self _stx e _frame)
  (list 'ref (stx-e (##cadr e))))

(def (pair-first-ref/method self stx)
  (pair-first-ref/frame self stx (stx-e stx) (current-compile-pass-frame)))

(def (pair-first-quote/frame _self _stx e _frame)
  (list 'q (stx-e (##cadr e))))

(def (pair-first-quote/method self stx)
  (pair-first-quote/frame self stx (stx-e stx) (current-compile-pass-frame)))

(register-compile-frame-handler! pair-first-call/method pair-first-call/frame)
(register-compile-frame-handler! pair-first-ref/method pair-first-ref/frame)
(register-compile-frame-handler! pair-first-quote/method pair-first-quote/frame)

(defcompile-method (apply-pair-first-open) (::pair-first-open ::identity) ()
  (%#call   pair-first-call/method)
  (%#ref    pair-first-ref/method)
  (%#quote  pair-first-quote/method))

(def compiler-inline-fast-dispatch-id-probe-and-streaming-scm-io-test
  (test-suite "compiler pair-first inline dispatch, id-cache probe, atomic/escaped scm emitter, and streaming timestamp cutoff"

    (test-case "pair-first single-hop compile-e-fast and hoisted compile-e-map/frame preserve AST source stack and open-class epoch safety"
      (let* ((stk (make-compile-context-stack))
             ;; Mix plain pairs, AST::t with source, and AST::t without source
             (src-loc (vector "inline-dispatch-test.ss" 10 2))
             (ast-ref-src (make-AST '(%#ref x) src-loc))
             (ast-q-nosrc (make-AST '(%#quote 42) #f))
             (pair-ref '(%#ref y))
             (pair-call (list '%#call ast-ref-src ast-q-nosrc pair-ref))
             (ast-call-src (make-AST (list '%#call pair-ref ast-ref-src) src-loc)))
        (parameterize ((current-compile-context-stack stk))
          ;; Sealed hoisted map/frame path
          (check (apply-pair-first-sealed pair-call)
                 => '(mapped-call (ref x) (q 42) (ref y)))
          (check (##vector-ref stk 1) => 0)
          (check (apply-pair-first-sealed ast-call-src)
                 => '(mapped-call (ref y) (ref x)))
          (check (##vector-ref stk 1) => 0)
          ;; Open-class unsealed fallback path
          (check (apply-pair-first-open pair-call)
                 => '(mapped-call (ref x) (q 42) (ref y)))
          (check (##vector-ref stk 1) => 0))))

    (test-case "right-sized id-cache inline probe and single-miss identifier-symbol+local?/stk survive rehash and isolate phi!=0"
      (let* ((st (make-symbol-table))
             (cache (symbol-table-id-cache st))
             (stk (make-compile-context-stack)))
        (check (compile-active-id-cache st 0) => cache)
        (check (compile-active-id-cache st 1) => #f)
        ;; Insert 700 distinct AST keys (exceeding initial 512 capacity) and force GC rehash
        (let ((keys (let lp ((i 0) (acc '()))
                      (if (fx< i 700)
                        (let ((k (make-AST (string->symbol (string-append "id$" (number->string i))) #f)))
                          (id-cache-set! cache k
                            (if (fx= (fxand i 1) 0)
                              (string->symbol (string-append "g$" (number->string i)))
                              (cons (string->symbol (string-append "l$" (number->string i))) #t)))
                          (lp (fx+ i 1) (cons (cons i k) acc)))
                        acc))))
          (##gc)
          (for-each
           (lambda (pair)
             (let* ((i (car pair))
                    (k (cdr pair))
                    (v (id-cache-ref cache k)))
               (if (fx= (fxand i 1) 0)
                 (check v => (string->symbol (string-append "g$" (number->string i))))
                 (begin
                   (check (pair? v) => #t)
                   (check (car v) => (string->symbol (string-append "l$" (number->string i))))))))
           keys))
        ;; Single-miss identifier-symbol+local?/stk on symbol and AST with local-env
        (##vector-set! stk 2 '(loc-var))
        (##vector-set! stk 4 #t)
        (##vector-set! stk 5 st)
        (##vector-set! stk 10 0)
        (##vector-set! stk 11 cache)
        (let-values (((s1 l1) (identifier-symbol+local?/stk 'loc-var stk)))
          (check s1 => 'loc-var)
          (check l1 => #t))
        (let-values (((s2 l2) (identifier-symbol+local?/stk 'glob-var stk)))
          (check s2 => 'glob-var)
          (check l2 => #f))))

    (test-case "zero-flush fast .scm emitter matches Gambit write byte-for-byte on #!void, all 128 ASCII chars, escaped ASCII strings, and exotic datums"
      ;; 1. All 128 ASCII chars standalone and inside quotes
      (let* ((all-chars (let lp ((c 0) (acc '()))
                          (if (fx< c 128)
                            (lp (fx+ c 1) (cons (integer->char c) acc))
                            (reverse acc))))
             (quoted-chars (map (lambda (ch) (list 'quote ch)) all-chars))
             ;; 2. All 128 ASCII single-char strings + compound escaped strings + Unicode
             (all-str-chars (map (lambda (ch) (string ch)) all-chars))
             (mixed-form
              `(begin
                 (define void-val '#!void)
                 (define raw-void ,#!void)
                 (define chars (list ,@all-chars))
                 (define qchars (list ,@quoted-chars))
                 (define strs (list ,@all-str-chars))
                 (define esc-strs
                   (list ""
                         "plain ascii 0123456789 !@#$%^&*()"
                         "escaped \"quotes\" and \\backslash\\"
                         "multi\nline\twith\rcarriage"
                         "bell\x07;nul\x00;del\x7f;esc\x1b;"
                         "unicode-\x3b1;-\x3b2;-\x2603;"))
                 (define q-esc '"quoted \"esc\"\n\t\r\\")
                 (define q-cmp '(1 2 #(3 4) . 5)))))
        (let ((fast-out (emit-to-string mixed-form #f))
              (ref-out (write-to-string mixed-form)))
          (check fast-out => ref-out)
          (check (equal? (read-from-string fast-out) mixed-form) => #t)))
      ;; 3. Cyclic compound quote still delegates safely with flush-before-fallback
      (let ((cyc (list 1 2)))
        (set-cdr! (cdr cyc) cyc)
        (let* ((form `(begin #!void "esc\n\"\\" #\newline (quote ,cyc)))
               (fast-out (emit-to-string form #f))
               (ref-out (write-to-string form)))
          (check fast-out => ref-out))))

    (test-case "streaming 64KB two-cursor files-byte-equal-ignoring-timestamp? matches full-file oracle across shifted widths, multi-chunk tails, and >64KB preamble"
      (let* ((dir (create-temporary-directory "gerbil-streaming-ts-"))
             (ts-sym 'mod#__timestamp)
             (prefix-small (string->utf8 "(declare (block))\n(begin\n  "))
             (tail-small (string->utf8 "\n  (define x 12345))\n"))
             ;; > 140KB tail spanning multiple 64KB chunks
             (tail-large (let* ((n 145000)
                                (v (make-u8vector n 65)))
                           (u8vector-set! v 0 41)
                           (u8vector-set! v 65535 66)
                           (u8vector-set! v 65536 67)
                           (u8vector-set! v 131072 68)
                           (u8vector-set! v (fx- n 1) 10)
                           v))
             (build-bytes
              (lambda (pre ts-str tail)
                (let* ((m (string->utf8 (string-append "(define mod#__timestamp " ts-str ")")))
                       (p-len (u8vector-length pre))
                       (m-len (u8vector-length m))
                       (t-len (u8vector-length tail))
                       (out (make-u8vector (fx+ p-len m-len t-len))))
                  (subu8vector-move! pre 0 p-len out 0)
                  (subu8vector-move! m 0 m-len out p-len)
                  (subu8vector-move! tail 0 t-len out (fx+ p-len m-len))
                  out))))
        (unwind-protect
          (let ((fa (path-expand "a.scm" dir))
                (fb (path-expand "b.scm" dir)))
            ;; 1. Small files: same & shifted timestamp widths
            (write-bytes-file fa (build-bytes prefix-small "1234567890" tail-small))
            (write-bytes-file fb (build-bytes prefix-small "9876543210" tail-small))
            (check (files-byte-equal-ignoring-timestamp? fa fb ts-sym) => #t)
            (write-bytes-file fb (build-bytes prefix-small "   42" tail-small))
            (check (files-byte-equal-ignoring-timestamp? fa fb ts-sym) => #t)

            ;; 2. Large (>145KB) files: exact equality
            (let ((ba (build-bytes prefix-small "1700000001" tail-large)))
              (write-bytes-file fa ba)
              (write-bytes-file fb ba)
              (check (files-byte-equal-ignoring-timestamp? fa fb ts-sym) => #t))

            ;; 3. Large (>145KB) files: same timestamp width (aligned 64KB ##equal? chunks)
            (write-bytes-file fa (build-bytes prefix-small "1700000001" tail-large))
            (write-bytes-file fb (build-bytes prefix-small "1700009999" tail-large))
            (check (files-byte-equal-ignoring-timestamp? fa fb ts-sym) => #t)

            ;; 4. Large (>145KB) files: shifted timestamp width (3 digits vs 16 digits across chunk boundaries)
            (write-bytes-file fa (build-bytes prefix-small "123" tail-large))
            (write-bytes-file fb (build-bytes prefix-small "1234567890123456" tail-large))
            (check (files-byte-equal-ignoring-timestamp? fa fb ts-sym) => #t)

            ;; 5. Large (>145KB) files with shifted timestamp + single-byte diff at byte ~140,000 -> #f
            (let ((tail-diff (u8vector-copy tail-large)))
              (u8vector-set! tail-diff 140000 90)
              (write-bytes-file fb (build-bytes prefix-small "1234567890123456" tail-diff))
              (check (files-byte-equal-ignoring-timestamp? fa fb ts-sym) => #f))

            ;; 6. Prefix difference before timestamp -> #f
            (let ((pre-diff (u8vector-copy prefix-small)))
              (u8vector-set! pre-diff 1 88)
              (write-bytes-file fb (build-bytes pre-diff "1234567890123456" tail-large))
              (check (files-byte-equal-ignoring-timestamp? fa fb ts-sym) => #f))

            ;; 7. >64KB preamble placing timestamp marker past chunk 0 -> exercises full fallback!
            (let ((pre-huge (make-u8vector 70000 32)))
              (write-bytes-file fa (build-bytes pre-huge "111" tail-small))
              (write-bytes-file fb (build-bytes pre-huge "2222222222" tail-small))
              (check (files-byte-equal-ignoring-timestamp? fa fb ts-sym) => #t)
              (let ((tail-bad (u8vector-copy tail-small)))
                (u8vector-set! tail-bad 5 88)
                (write-bytes-file fb (build-bytes pre-huge "2222222222" tail-bad))
                (check (files-byte-equal-ignoring-timestamp? fa fb ts-sym) => #f)))

            ;; 8. Missing timestamp marker -> #f
            (write-bytes-file fa (string->utf8 "(begin 1)"))
            (write-bytes-file fb (string->utf8 "(begin 2)"))
            (check (files-byte-equal-ignoring-timestamp? fa fb ts-sym) => #f))
          (with-catch void (lambda () (delete-file-or-directory dir #t))))))

    (test-case "4-thread concurrent SMP compile-module produces byte-identical .scm output with new dispatch, id-cache, and emitter"
      (let* ((dir (create-temporary-directory "gerbil-inline-smp-"))
             (src (path-expand "smp-inline-dispatch-sample.ss" dir)))
        (unwind-protect
          (begin
            (call-with-output-file [path: src permissions: #o644]
              (lambda (p)
                (display
                 "(export run-sample)\n(def (run-sample x)\n  (let ((a (if (fixnum? x) (fx+ x 1) 0))\n        (msg \"hello\\n\\\"world\\\"\\t\\\\\")\n        (ch #\\newline)\n        (v #!void))\n    (list a msg ch v)))\n"
                 p)))
            (let* ((threads
                    (map (lambda (i)
                           (spawn
                            (lambda ()
                              (let ((out (path-expand (string-append "out-" (number->string i)) dir)))
                                (create-directory* out)
                                (compile-module src [output-dir: out invoke-gsc: #f optimize: #t generate-ssxi: #f])
                                (let ((scm (path-expand "smp-inline-dispatch-sample~0.scm" out)))
                                  (check (file-exists? scm) => #t)
                                  scm)))))
                         '(0 1 2 3)))
                   (scms (map thread-join! threads))
                   (ref (car scms)))
              (for-each
               (lambda (other)
                 (check (files-byte-equal-ignoring-timestamp?
                         ref other 'smp-inline-dispatch-sample#__timestamp)
                        => #t))
               (cdr scms))))
          (with-catch void (lambda () (delete-file-or-directory dir #t))))))))
