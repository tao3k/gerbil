(import :std/test :gerbil/expander
        :gerbil/compiler/base :gerbil/compiler/optimize-ann)
(export annotation-substitution-test)

(def (with-substitution-context thunk)
  (parameterize ((current-compile-symbol-table (make-symbol-table)))
    (thunk)))

(def (parameter-block id body)
  `(,id continue: (%#lambda (x) ,body) () ()))

(def (optimize-test body blocks)
  (optimize-match-block body [] [] blocks))

(def annotation-substitution-test
  (test-suite "annotation raw substitution reuse"
    (test-case "syntax-case skips a known prefix and shares the remaining tests"
      (with-substitution-context
       (lambda ()
         (parameterize ((current-annotation-optimizer '(@syntax-case)))
           (check
            (syntax->datum
             (optimize-test
              '(%#if (%#ref guard)
                     (%#if (%#ref first) (%#quote one)
                            (%#call (%#ref next) (%#ref value)))
                     (%#quote miss))
              (list (parameter-block 'next
                      '(%#if (%#ref guard) (%#call (%#ref remaining) (%#ref x)) (%#quote miss)))
                    (parameter-block 'remaining
                      '(%#if (%#ref undecided) (%#quote two) (%#quote three))))))
            => '(%#if (%#ref guard)
                      (%#if (%#ref first) (%#quote one)
                             (%#call (%#ref remaining) (%#ref value)))
                      (%#quote miss)))))))
    (test-case "reused substitution still sees opposite branch facts"
      (with-substitution-context
       (lambda ()
         (check
           (syntax->datum
            (optimize-test
             '(%#if (%#call (%#ref pair?) (%#ref value))
                    (%#call (%#ref target) (%#ref value))
                    (%#call (%#ref target) (%#ref value)))
             (list (parameter-block 'target
                     '(%#if (%#call (%#ref pair?) (%#ref x))
                            (%#quote pair) (%#quote other))))))
           => '(%#if (%#call (%#ref pair?) (%#ref value))
                     (%#quote pair) (%#quote other))))))
    (test-case "changing arguments replaces the last substitution"
      (with-substitution-context
       (lambda ()
         (check
           (syntax->datum
            (optimize-test
             '(%#if (%#ref flag)
                    (%#call (%#ref target) (%#ref a))
                    (%#if (%#ref flag2)
                           (%#call (%#ref target) (%#ref b))
                           (%#call (%#ref target) (%#ref a))))
             (list (parameter-block 'target '(%#call (%#ref use) (%#ref x))))))
           => '(%#if (%#ref flag)
                     (%#call (%#ref use) (%#ref a))
                     (%#if (%#ref flag2)
                            (%#call (%#ref use) (%#ref b))
                            (%#call (%#ref use) (%#ref a))))))))
    (test-case "same-spelled actual arguments retain distinct lexical bindings"
      (with-substitution-context
       (lambda ()
         (let* ((first (let (value #f) (quote-syntax value)))
                (second (let (value #f) (quote-syntax value)))
                (result
                 (optimize-test
                  `(%#if (%#ref flag)
                         (%#call (%#ref target) (%#ref ,first))
                         (%#call (%#ref target) (%#ref ,second)))
                  (list (parameter-block 'target '(%#call (%#ref use) (%#ref x)))))))
           (check (runtime-identifier=? first second) => #f)
           (ast-case result (%#if %#call %#ref)
             ((%#if _ (%#call _ (%#ref a)) (%#call _ (%#ref b)))
              (check (runtime-identifier=? #'a first) => #t)
              (check (runtime-identifier=? #'b second) => #t))
             (_ (error "lost distinct argument branches" result)))))))
    (test-case "different blocks with the same arguments remain distinct"
      (with-substitution-context
       (lambda ()
         (check
           (syntax->datum
            (optimize-test
             '(%#if (%#ref flag)
                    (%#call (%#ref first) (%#ref value))
                    (%#call (%#ref second) (%#ref value)))
             (list (parameter-block 'first '(%#quote first))
                   (parameter-block 'second '(%#quote second)))))
           => '(%#if (%#ref flag) (%#quote first) (%#quote second))))))
    (test-case "assignment targets and right-hand sides are substituted"
      (with-substitution-context
       (lambda ()
         (check
           (syntax->datum
            (optimize-test
             '(%#if (%#ref flag)
                    (%#call (%#ref target) (%#ref value))
                    (%#call (%#ref target) (%#ref value)))
             (list (parameter-block 'target
                     '(%#set! x (%#call (%#ref copy) (%#ref x)))))))
           => '(%#set! value (%#call (%#ref copy) (%#ref value)))))))
    (test-case "raw substitutions do not survive an optimization invocation"
      (with-substitution-context
       (lambda ()
         (let ((block (parameter-block 'target '(%#quote first)))
               (body '(%#call (%#ref target) (%#ref value))))
           (check (syntax->datum (optimize-test body (list block))) => '(%#quote first))
           ;; Mutation is between invocations, never during one block's walk.
           (set-car! (cddr block) '(%#lambda (x) (%#quote second)))
           (check (syntax->datum (optimize-test body (list block)))
                  => '(%#quote second))))))))
