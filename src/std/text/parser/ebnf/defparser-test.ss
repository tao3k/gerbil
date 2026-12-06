;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Tests for :std/text/parser/ebnf/defparser shared immutable CPS combinators
(import :std/test
        :std/error
        :std/sync/barrier
        ../base
        ./lexer
        ./rlang
        ./defparser
        ./rx-parser)
(export defparser-test)

(def dyn-eq-evals 0)
(def (next-dyn-target)
  (set! dyn-eq-evals (fx1+ dyn-eq-evals))
  'secret)

(defparser parse-sample
  (Top (@cat (@rep* (Item x)) $$) => x)
  (Item
   (@eq 'cut) !
   (@cat (@eq 'cut) (@eq '|;|)) => 'unreachable
   (@cat (@eq 'kw) (@maybe (Val v)) (@eq '|;|)) => (list 'kw v)
   (@cat (@eq 'plus) (@rep+ (Val vs)) (@eq '|;|)) => (cons 'plus vs)
   (@cat (@eq 'dyn) (@eq (next-dyn-target) eq?) (@eq '|;|)) => 'dyn-ok
   (@cat (@eq 'rec) (Nested n) (@eq '|;|)) => (list 'rec n))
  (Nested
   (@cat (@eq 'lp) (Val v) (@eq 'rp)) => v
   (@cat (@eq 'lp) (Nested n) (@eq 'rp)) => (list 'nest n))
  (Val %))

(def (make-val-stream pairs)
  (let* ((ts (lex "" [] []))
         (loc (token-stream-loc ts)))
    (token-stream-unget ts ($$ loc))
    (for-each (lambda (p)
                (token-stream-unget ts (make-token (car p) (cdr p) loc)))
              (reverse pairs))
    ts))

(def (run-sample pairs)
  (token-e (parse-sample (make-val-stream pairs) identity (lambda (v _) v))))

(def defparser-test
  (test-suite "test :std/text/parser/ebnf/defparser"
    (test-case "shared combinators preserve lazy dynamic @eq, backtrack, order, cut, and mutual recursion"
      ;; Dynamic @eq expression must not run during module initialization.
      (check dyn-eq-evals => 0)
      (let (res (run-sample
                 '((ID . kw) (Val . 1) (ID . |;|)
                   (ID . kw) (ID . |;|)
                   (ID . plus) (Val . 10) (Val . 20) (Val . 30) (ID . |;|)
                   (ID . rec) (ID . lp) (ID . lp) (Val . 7) (ID . rp) (ID . rp) (ID . |;|))))
        (check res => (list (list 'kw 1)
                            (list 'kw #f)
                            '(plus 10 20 30)
                            '(rec (nest 7))))
        (check dyn-eq-evals => 0))
      ;; Dynamic @eq evaluates lazily only when reached
      (let (res (run-sample '((ID . dyn) (ID . secret) (ID . |;|))))
        (check res => '(dyn-ok))
        (check dyn-eq-evals => 1))
      ;; Cut (!) rejects matching prefix and triggers parse failure
      (check-exception
       (run-sample '((ID . cut) (ID . |;|)))
       parse-error?)
      ;; Fail-closed equality predicate validation
      (check-exception (parser-match-pred 'x 'not-a-proc) true)
      (check-exception (parser-match-eq-token 'R 'x 'not-a-proc) true)
      ;; Zero-progress @rep* termination guard (nullable child consuming 0 tokens)
      (let ((done #f)
            (ts (make-val-stream '())))
        (parser-step-rep0-0 ts '() (lambda (v _) v)
                            (lambda (_ v) (set! done v))
                            (lambda (ts toks _ K _E) (K toks 'noop)))
        (check done => '$))
      (let ((done #f)
            (ts (make-val-stream '())))
        (parser-step-rep0-1 ts '() (lambda (v _) v)
                            (lambda (_ v) (set! done v))
                            (lambda (ts toks _ K _E) (K toks 'noop)))
        (check done => '())))

    (test-case "12-thread concurrent parsing over immutable shared combinators"
      (let* ((nt 12)
             (bar (make-barrier (fx1+ nt)))
             (ths (let lp ((i 0) (acc '()))
                    (if (fx= i nt) acc
                      (lp (fx1+ i)
                          (cons (spawn
                                  (lambda ()
                                    (barrier-post! bar)
                                    (barrier-wait! bar)
                                    (let k ((j 0))
                                      (when (fx< j 50)
                                        (let ((rx (parse-rx "[a-zA-Z_][a-zA-Z0-9_]*|[0-9]+")))
                                          (unless (token? rx) (error "expected token" rx)))
                                        (let (r (run-sample
                                                 '((ID . plus) (Val . 1) (Val . 2) (ID . |;|))))
                                          (unless (equal? r '((plus 1 2))) (error "bad parse" r)))
                                        (k (fx1+ j))))
                                    'ok))
                                acc))))))
        (barrier-post! bar)
        (barrier-wait! bar)
        (for-each (lambda (t) (check (thread-join! t 15.0) => 'ok)) ths)))))
