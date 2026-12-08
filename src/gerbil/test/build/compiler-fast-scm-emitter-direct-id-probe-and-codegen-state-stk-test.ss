;;; -*- Gerbil -*-
;;; Tests for Fast Buffered Non-Debug .scm S-Expression Emitter, Chunked Byte
;;; Comparison, Direct-Slot gc-table ID-Cache Probe, and 14-Slot stk Codegen State.
(import :std/test
        :std/misc/ports
        :gerbil/expander
        :gerbil/compiler/base
        :gerbil/compiler/method
        :gerbil/compiler/compile
        :gerbil/compiler/driver)
(export compiler-fast-scm-emitter-direct-id-probe-and-codegen-state-stk-test)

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

(def compiler-fast-scm-emitter-direct-id-probe-and-codegen-state-stk-test
  (test-suite "compiler fast .scm emitter, direct-slot id-cache probe, and 14-slot stk codegen state"

    (test-case "fast buffered non-debug .scm emitter matches Gambit write across edge-case datums, cycles, deep nesting, debug, and custom readtables"
      ;; Edge-case symbols, keywords, strings, numbers, improper lists, read-macros, and quotes
      (let* ((u-sym (string->uninterned-symbol "unint"))
             (u-kw (string->uninterned-keyword "ukw"))
             (deep-list (let lp ((i 0) (acc '(leaf)))
                          (if (fx< i 540)
                            (lp (fx+ i 1) (list 'wrap acc))
                            acc)))
             (edge-datums
              (list
               `(begin
                  (define foo (lambda (x y) (##fx+ x y)))
                  (define gerbil/core#bar (lambda () foo::t))
                  (define + 1)
                  (define - -42)
                  (define @at (a.b a#b a##b 0 1 255 256 -99999 #t #f ()))
                  (quote foo)
                  (quote ())
                  (quote #t)
                  (quote 42)
                  (quote "plain ascii 123 !@#")
                  (quote "escaped \"quote\" \\slash\nnewline\ttab")
                  (quote "utf8-\x3b1;-\x3b2;")
                  (quote (1 2 . 3))
                  (quote #(1 "two" #f))
                  (quote #u8(1 2 255))
                  ,(cons 'tricky-syms
                         (map (lambda (s) (list 'quote (string->symbol s)))
                              '("#" "##" "###" "#a" "foo:" ":foo" ":"
                                "+1" "-1" "+foo+" "->" "." ".." "..." ""
                                "a b" "a;b" "a\"b" "a\\b" "a|b" "123" "1+")))
                  ,(cons 'tricky-kws
                         (map string->keyword '("foo" "a b" "#k" "a:b")))
                  (list 3.14 1/3 #\a #\newline #!void)
                  ,(list 'quasiquote (list 'a (list 'unquote 'b) (list 'unquote-splicing 'c)))
                  (cons 'head 'tail))
               deep-list)))
        (for-each
         (lambda (datum)
           (let* ((fast-s (emit-to-string datum #f))
                  (ref-s (write-to-string datum)))
             (check (read-from-string fast-s) => (read-from-string ref-s))))
         edge-datums)
        ;; Uninterned symbol & keyword fallback preserves #: prefix and round-trips cleanly
        (let ((u-str (emit-to-string (list 'begin u-sym u-kw) #f)))
          (check (string-contains u-str "#:unint") ? values)
          (check (string-contains u-str "#:ukw:") ? values))
        ;; Cyclic compound quoted datum delegates to Gambit write with sharing preserved
        (let* ((cyc (list 'a 'b))
               (_ (set-cdr! (cdr cyc) cyc))
               (form (list 'define 'x (list 'quote cyc)))
               (s (emit-to-string form #f))
               (r (read-from-string s))
               (q (cadr (caddr r))))
          (check (pair? q) => #t)
          (check (eq? (car q) 'a) => #t)
          (check (eq? (cadr q) 'b) => #t)
          (check (eq? (cddr q) q) => #t))
        ;; Debug mode preserves pretty-print multi-line layout
        (let* ((big `(begin ,@(map (lambda (i) `(define ,(make-symbol 'f i) (lambda (x) (##fx+ x ,i))))
                                   '(1 2 3 4 5 6 7 8))))
               (dbg-s (emit-to-string big #t))
               (fast-s (emit-to-string big #f)))
          (check (fx> (length (string-split dbg-s #\newline)) 3) => #t)
          (check (read-from-string dbg-s) => (read-from-string fast-s)))
        ;; Custom case-converting readtable falls back cleanly to Gambit write
        (let ((s (call-with-output-string ""
                   (lambda (p)
                     (output-port-readtable-set!
                      p (readtable-case-conversion?-set (output-port-readtable p) #t))
                     (parameterize ((current-output-port p)
                                    (current-compile-debug #f))
                       (emit-scm-code '(define FooBar 42)))))))
          (check (string-contains s "|FooBar|") ? values))))

    (test-case "64KB chunked files-byte-equal? and u8vector-range-equal? across full and partial chunk boundaries"
      (let* ((dir (create-temporary-directory))
             (fa (path-expand "a.bin" dir))
             (fb (path-expand "b.bin" dir)))
        (unwind-protect
          (begin
            (for-each
             (lambda (sz)
               (let ((v (make-u8vector sz 0)))
                 (let lp ((i 0))
                   (when (fx< i sz)
                     (u8vector-set! v i (fxand (fx+ (fx* i 31) 7) 255))
                     (lp (fx+ i 1))))
                 (call-with-output-file fa (lambda (p) (write-subu8vector v 0 sz p)))
                 (call-with-output-file fb (lambda (p) (write-subu8vector v 0 sz p)))
                 (check (files-byte-equal? fa fb) => #t)
                 ;; Flip last byte (specifically tests partial tail chunk after full 64KB chunk)
                 (when (fx> sz 0)
                   (u8vector-set! v (fx- sz 1) (fxxor (u8vector-ref v (fx- sz 1)) 1))
                   (call-with-output-file fb (lambda (p) (write-subu8vector v 0 sz p)))
                   (check (files-byte-equal? fa fb) => #f))))
             '(0 1 17 65535 65536 65537 131072 131089))
            ;; u8vector-range-equal? full match, subrange match/mismatch, and bounds guard
            (let ((a (u8vector 1 2 3 4 5 6))
                  (b (u8vector 1 2 3 4 5 6))
                  (c (u8vector 9 2 3 4 9 9)))
              (check (u8vector-range-equal? a 0 b 0 6) => #t)
              (check (u8vector-range-equal? a 1 c 1 3) => #t)
              (check (u8vector-range-equal? a 1 c 1 4) => #f)
              (check (u8vector-range-equal? a 0 b 0 7) => #f)
              (check (u8vector-range-equal? a -1 b 0 2) => #f)))
          (delete-file-or-directory dir #t))))

    (test-case "direct-slot gc-table id-cache-ref/set! type guard and GC rehash survival"
      (let* ((st (make-symbol-table))
             (c0 (compile-active-id-cache st 0))
             (c1 (compile-active-id-cache st 1)))
        (check (and c0 (##structure? c0)
                    (eq? (##type-id (##structure-type c0)) 'gerbil#__gc-table::t))
               => #t)
        (check c1 => #f)
        (check (compile-active-id-cache #f 0) => #f)
        ;; Insert 500 distinct keys across multiple rehashes and GC cycles
        (let ((keys (let lp ((i 0) (acc []))
                      (if (fx< i 500)
                        (lp (fx+ i 1) (cons (cons 'k i) acc))
                        acc))))
          (for-each
           (lambda (k)
             (id-cache-set! c0 k (make-symbol 'v (cdr k))))
           keys)
          (##gc)
          (for-each
           (lambda (k)
             (check (id-cache-ref c0 k) => (make-symbol 'v (cdr k))))
           keys))))

    (test-case "14-slot stk codegen state coherence across boolean-context, begin-annotation, %#declare, and exception unwind"
      (let ((stk (make-compile-context-stack)))
        (check (fx>= (##vector-length stk) 14) => #t)
        ;; compile-decls-unsafe-list? precedence
        (check (compile-decls-unsafe-list? '()) => #f)
        (check (compile-decls-unsafe-list? '((not safe))) => #t)
        (check (compile-decls-unsafe-list? '((safe) (not safe))) => #f)
        (check (compile-decls-unsafe-list? '((not safe) (safe))) => #t)
        (check (compile-decls-unsafe-list? '((block) (not safe))) => #t)
        ;; Activate carrier slots and test coherence + exception unwind
        (##vector-set! stk 4 #t)
        (##vector-set! stk 12 #f)
        (##vector-set! stk 13 #f)
        (parameterize ((current-compile-context-stack stk)
                       (current-compile-boolean-context #f)
                       (current-compile-decls '()))
          (check (compile-boolean-context/stk stk) => #f)
          (check (compile-decls-unsafe?/stk stk) => #f)
          ;; Short-circuit when unchanged + update when changed
          (with-compile-boolean-context/stk stk #f
            (check (compile-boolean-context/stk stk) => #f)
            (check (current-compile-boolean-context) => #f))
          (with-compile-boolean-context/stk stk #t
            (check (compile-boolean-context/stk stk) => #t)
            (check (current-compile-boolean-context) => #t)
            (with-compile-boolean-context/stk stk #t
              (check (compile-boolean-context/stk stk) => #t)))
          (check (compile-boolean-context/stk stk) => #f)
          (check (current-compile-boolean-context) => #f)
          ;; Exception unwind restores stk[12] and stk[13]
          (check (with-catch (lambda (_) 'caught)
                   (lambda ()
                     (with-compile-boolean-context/stk stk #t
                       (with-compile-decls/stk stk '((not safe))
                         (check (compile-decls-unsafe?/stk stk) => #t)
                         (check (current-compile-decls-unsafe?) => #t)
                         (error "boom")))))
                 => 'caught)
          (check (compile-boolean-context/stk stk) => #f)
          (check (current-compile-boolean-context) => #f)
          (check (compile-decls-unsafe?/stk stk) => #f)
          (check (current-compile-decls-unsafe?) => #f)
          ;; In-place top-level %#declare sync via set-compile-decls!/stk
          (set-compile-decls!/stk '((not safe)) stk)
          (check (compile-decls-unsafe?/stk stk) => #t)
          (check (current-compile-decls-unsafe?) => #t)
          (set-compile-decls!/stk '((safe) (not safe)) stk)
          (check (compile-decls-unsafe?/stk stk) => #f)
          (check (current-compile-decls-unsafe?) => #f))))

    (test-case "4-thread concurrent SMP compile-module determinism with fast .scm emitter and 14-slot stk"
      (let* ((tmp (create-temporary-directory))
             (src (path-expand "smp-emitter-codegen-sample.ss" tmp)))
        (unwind-protect
          (begin
            (call-with-output-file src
              (lambda (p)
                (display "export: #t\n" p)
                (display "(def (safe-add x y) (if (and (fixnum? x) (fixnum? y)) (fx+ x y) 0))\n" p)
                (display "(def (unsafe-add x y) (declare (not safe)) (fx+ x y))\n" p)
                (display "(def (quoted-data) '(foo |bar:| \"hello \\\"world\\\"\" #(1 2 3)))\n" p)
                (display "(def (branch-bool a b c) (if (or a (and b c)) 'yes 'no))\n" p)))
            (for-each
             (lambda (opt?)
               (let* ((outs (map (lambda (i)
                                   (let ((d (path-expand (string-append "out-" (if opt? "opt-" "noopt-") (number->string i)) tmp)))
                                     (create-directory* d)
                                     d))
                                 '(0 1 2 3)))
                      (threads
                       (map (lambda (d)
                              (spawn
                               (lambda ()
                                 (compile-module src [output-dir: d invoke-gsc: #f optimize: opt? keep-scm: #t generate-ssxi: #f])
                                 (let ((scm (path-expand "smp-emitter-codegen-sample~0.scm" d)))
                                   (call-with-input-file scm
                                     (lambda (p)
                                       (let ((forms (read-all p)))
                                         ;; Strip timestamp define form, compare compiled body
                                         (caddr (cadr forms)))))))))
                            outs))
                      (results (map thread-join! threads)))
                 (check (equal? (car results) (cadr results)) => #t)
                 (check (equal? (car results) (caddr results)) => #t)
                 (check (equal? (car results) (cadddr results)) => #t)))
             '(#t #f)))
          (delete-file-or-directory tmp #t))))))
