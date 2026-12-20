;;; -*- Gerbil -*-
;;; Experimental flow-graph verification and semantic round trips.
(import :std/test :std/source :std/io/tempfile
        :gerbil/expander :gerbil/compiler/base :gerbil/compiler/optimize-flow
        (only-in :gerbil/runtime/error Error? ContractViolation?)
        (only-in :gerbil/expander/ast syntax-error?))
(export flow-ir-test)

(def (flow-eval source roundtrip?)
  (parameterize ((current-compile-symbol-table (make-symbol-table)))
    (let* ((expanded (core-expand source #t))
           (code (case roundtrip?
                   ((values) (apply-flow-values-roundtrip expanded))
                   ((#t) (apply-flow-roundtrip expanded))
                   (else expanded))))
      (call-with-values (lambda () (eval-syntax* code)) list))))

(def (check-flow-eval source expected)
  (check (flow-eval source #f) => expected)
  (check (flow-eval source #t) => expected)
  (check (flow-eval source 'values) => expected))

(def (flow-test-process expression)
  (let (process (open-process
                [path: "gxi" arguments: ["-e" (object->string expression)]
                 stdout-redirection: #f stderr-redirection: #f]))
    (unwind-protect
      (let (status (process-status process))
        (unless (zero? status)
          (error "flow IR subprocess failed" status expression)))
      (close-port process))))

(def flow-ir-test
  (test-suite "structured flow IR"
    (test-case "explicit branch joins and normal successors"
      (let* ((code '(%#begin
                    (%#quote first)
                    (%#if (%#ref flag) (%#quote yes) (%#quote no))
                    (%#quote last)))
             (graph (lower-flow-graph code)))
        (check (verify-flow-graph graph) => #t)
        (check (length (flow-graph-blocks graph)) => 5)
        (for-each
          (lambda (block)
            (let (exit (flow-block-exit block))
              (when (flow-branch? exit)
                (check (length (flow-block-normal-successors block)) => 2)
                (check (fixnum? (flow-branch-join exit)) => #t))))
          (flow-graph-blocks graph))))
    (test-case "abort has no normal edge but preserves unreachable syntax"
      (let* ((code '(%#begin
                    (%#begin-annotation (@abort) (%#call (%#ref stop)))
                    (%#quote unreachable)))
             (graph (lower-flow-graph code)))
        (check (verify-flow-graph graph) => #t)
        (check (syntax->datum (flow-graph->syntax graph)) => code)
        (for-each
          (lambda (block)
            (when (flow-abort? (flow-block-exit block))
              (check (flow-block-normal-successors block) => [])
              (check (fixnum? (flow-abort-resume (flow-block-exit block)))
                     => #t)))
          (flow-graph-blocks graph)))
      ;; A spelling is not evidence: raw, shadowed and unknown calls stay opaque.
      (let (graph (lower-flow-graph '(%#call (%#ref raise) (%#quote signal))))
        (check (flow-return? (flow-block-exit (car (flow-graph-blocks graph))))
               => #t)))
    (test-case "opaque annotations and procedure values retain their boundaries"
      (let ((code '(%#begin
                    (%#begin-annotation (@type fixnum::t)
                      (%#if (%#ref flag) (%#quote 1) (%#quote 2)))
                    (%#quote outside)))
            (procedure '(%#lambda () (%#if (%#ref flag) (%#quote 1) (%#quote 2)))))
        (check (syntax->datum
                (flow-graph->syntax (lower-flow-graph code))) => code)
        (check (eq? procedure
                    (flow-graph->syntax (lower-flow-graph procedure)))
               => #t)))
    (test-case "branch source origins survive reification"
      (let* ((source (stx-source #'source-marker))
             (code (stx-wrap-source
                    '(%#if (%#ref flag) (%#quote 1) (%#quote 2)) source)))
        (check (stx-source
                (flow-graph->syntax (lower-flow-graph code)))
               => source)
        (check (stx-source
                (flow-values->syntax (lower-flow-values code)))
               => source)))
    (test-case "typed flow boundaries reject malformed shapes"
      (def (reject-apply procedure arguments)
        (check-exception (apply procedure arguments) ContractViolation?))
      (reject-apply verify-flow-graph [#f])
      (reject-apply flow-graph->syntax ['not-a-graph])
      (reject-apply flow-block-normal-successors ['not-a-block])
      (reject-apply make-flow-graph [0 'not-a-list])
      (reject-apply make-flow-graph ['not-an-id []])
      (reject-apply verify-flow-graph [(make-flow-graph 0 '(not-a-block))])
      (reject-apply make-flow-block
        ['not-an-id '(%#quote value) (make-flow-return) #f])
      (reject-apply make-flow-next [#f])
      (reject-apply make-flow-branch ['(%#quote #t) 'not-an-id 1 #f])
      (reject-apply make-flow-branch ['(%#quote #t) 1 2 'not-an-id])
      (reject-apply make-flow-abort ['not-an-id])
      (let (next (make-flow-next 0))
        (reject-apply flow-next-target-set! [next #f])
        (check (flow-next-target next) => 0)))
    (test-case "compiler bugs carry source context and evaluate arguments once"
      (let ((messages 0) (details 0))
        (let (failure
              (parameterize ((current-compile-context '((compile-module "bug-fixture.ss"))))
                (with-catch identity
                  (lambda ()
                    (BUG compiler-bug-test
                         (begin (set! messages (+ messages 1)) "broken invariant")
                         (begin (set! details (+ details 1)) 'detail))))))
          (check messages => 1)
          (check details => 1)
          (check (CompilerBug? failure) => #t)
          (check (Error? failure) => #t)
          (check (CompilerBug-message failure) => "BUG: broken invariant")
          (check (CompilerBug-irritants failure)
                 => '(compiler-bug-test compilation-context:
                       ((compile-module "bug-fixture.ss")) detail))
          (check (and (string-contains (CompilerBug-where failure) "flow-ir-test.ss") #t)
                 => #t)
          (check (continuation? (CompilerBug-continuation failure)) => #t)
          (let (text (call-with-output-string "" (cut display-exception failure <>)))
            (check (and (string-contains text "BUG: broken invariant")
                        (string-contains text "flow-ir-test.ss")
                        (string-contains text "bug-fixture.ss") #t)
                   => #t))))
      (let (failure (with-catch identity
                      (lambda () (raise-compile-error "bad source" '(fixture)))))
        (check (syntax-error? failure) => #t)
        (check (CompilerBug? failure) => #f)))
    (test-case "malformed graphs are rejected"
      (def (block id exit)
        (make-flow-block id '(%#quote value) exit '(%#quote value)))
      (def (reject blocks)
        (check-exception (verify-flow-graph (make-flow-graph 0 blocks))
                         CompilerBug?))
      (reject [])
      (reject (list (block 0 (make-flow-return))
                    (block 0 (make-flow-return))))
      (reject (list (block 0 (make-flow-next 1))))
      (reject (list (block 0 (make-flow-next 0))))
      (reject (list (block 0 (make-flow-return))
                    (block 1 (make-flow-return))))
      (reject (list (block 0 (make-flow-abort #f))))
      (reject (list (make-flow-block 0 #f
                     (make-flow-branch '(%#quote #t) 1 1 #f) '(%#quote #t))
                    (block 1 (make-flow-return))))
      (reject (list (make-flow-block 0 #f
                     (make-flow-branch '(%#quote #t) 1 2 3) '(%#quote #t))
                    (block 1 (make-flow-return))
                    (block 2 (make-flow-next 3))
                    (block 3 (make-flow-return)))))
    (test-case "native compilation before and after the IR round trip"
      (let ((root (make-temporary-file-name "flow-ir.out"))
            (source (path-expand "compiler-test-support/flow-roundtrip.ss"
                                 (this-source-directory))))
        (unwind-protect
          (for-each
            (lambda (roundtrip?)
              (let (output (path-expand
                            (case roundtrip? ((values) "values") ((#t) "ir") (else "direct"))
                            root))
                (flow-test-process
                 `(begin
                    (import :gerbil/compiler :gerbil/expander
                            :gerbil/compiler/base :gerbil/compiler/optimize-flow)
                    (parameterize ((current-compilation-target 'C)
                                   (current-compile-symbol-table
                                    (make-symbol-table)))
                      (let (ctx (import-module ,source))
                        (when ',roundtrip?
                          (parameterize ((current-expander-context ctx))
                            (set! (module-context-code ctx)
                              (case ',roundtrip?
                                ((values) (apply-flow-values-roundtrip (module-context-code ctx)))
                                (else (apply-flow-roundtrip (module-context-code ctx)))))))))
                    (compile-module ,source
                      '(output-dir: ,output invoke-gsc: #t optimize: #t))))
                ;; A new process must load the native artifact, not the source
                ;; module context retained by the compilation process.
                (flow-test-process
                 `(begin
                    (add-load-path! ,output)
                    (eval '(import :test/flow-roundtrip))
                    (unless (eq? (eval '(main)) 'ok)
                      (error "native flow round trip failed"))))))
            '(#f #t values))
          (when (file-exists? root) (delete-file-or-directory root #t)))))
    (test-case "zero single and multiple values"
      (check-flow-eval '(begin (values 1 2) (if #t (values) (values 3))) [])
      (check-flow-eval '(begin (values) (if #f (values 3) (values 4 5))) '(4 5))
      (check-flow-eval '(begin (if #t (values 1 2) (values)) 6) '(6)))
    (test-case "evaluation order and nested branch joins"
      (check-flow-eval
       '(let (events [])
          (def (mark x) (set! events (cons x events)) x)
          (begin
            (mark 'first)
            (if (begin (mark 'test) #t)
              (begin (mark 'yes) (if #f (mark 'wrong) (mark 'nested)))
              (mark 'wrong))
            (mark 'last)
            (reverse events)))
       '((first test yes nested last))))
    (test-case "lexical locations and procedure identity"
      (check-flow-eval
       '(let (x 0)
          (let* ((get (lambda () x)) (same get))
            (begin
              (if #t (set! x 9) (set! x 10))
              (list (eq? get same) (get)))))
       '((#t 9))))
    (test-case "tail recursion and case-lambda results"
      (check-flow-eval
       '(let loop ((n 20000))
          (begin
            (if (= n 0)
              (values 'done n)
              (loop (- n 1)))))
       '(done 0))
      (check-flow-eval
       '(let (f (case-lambda
                  (() (begin (values) (values 1 2)))
                  ((x) (if x (values x) (values)))))
          (f))
       '(1 2)))
    (test-case "catch recovery and continuable handlers"
      (check-flow-eval
       '(with-catch (lambda (e) (list 'caught e))
          (lambda () (begin (if #t (raise 'signal) #f) 'unreachable)))
       '((caught signal)))
      (check-flow-eval
       '(with-exception-handler (lambda (e) 17)
          (lambda () (begin (raise-continuable 'signal) 18)))
       '(18)))
    (test-case "continuation escape preserves cleanup"
      (check-flow-eval
       '(let (events [])
          (let (result
                (call/cc
                 (lambda (escape)
                   (unwind-protect
                     (begin (set! events (cons 'body events)) (escape 19))
                     (set! events (cons 'cleanup events))))))
            (list result (reverse events))))
       '((19 (body cleanup)))))
    (test-case "continuation reentry retains locations"
      (check-flow-eval
       '(let ((resume #f) (count 0))
          (let (result (call/cc (lambda (k) (set! resume k) 20)))
            (set! count (+ count 1))
            (if (= count 1) (resume 21) (list result count))))
       '((21 2))))))
