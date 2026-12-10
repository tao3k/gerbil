;;; -*- Gerbil -*-
;;; Domain test suite for env-threaded core expression expansion, direct
;;; %%ref / %%app fast-path fusion, canonical expression-form dispatch guards,
;;; and fast using / with-class / with-interface expansion.
(import :std/test
        :gerbil/expander)
(export env-threading-and-direct-app-ref-fusion-test)

(defstruct box-point (x y) transparent: #t)
(defclass box-holder (pt) transparent: #t)

(interface BoxIface
  (get-sum))

(defmethod {get-sum box-point}
  (lambda (self)
    (+ (box-point-x self) (box-point-y self))))

(def (checked-add (a : :fixnum) (b : :fixnum)) => :fixnum
  (+ a b))

(def env-threading-and-direct-app-ref-fusion-test
  (test-suite "env-threading-and-direct-app-ref-fusion"

    (test-case "core-dotted-symbol? matches dotted-identifier? oracle on all edge cases"
      (check (gx#core-dotted-symbol? '||) => #f)
      (check (gx#core-dotted-symbol? 'a) => #f)
      (check (gx#core-dotted-symbol? 'ab) => #f)
      (check (gx#core-dotted-symbol? '|.|) => #f)
      (check (gx#core-dotted-symbol? '|..|) => #f)
      (check (gx#core-dotted-symbol? '|.ab|) => #f)
      (check (gx#core-dotted-symbol? '|ab.|) => #f)
      (check (gx#core-dotted-symbol? '|a..b|) => #f)
      (check (gx#core-dotted-symbol? 'abc) => #f)
      (check (gx#core-dotted-symbol? 'a.b) => #t)
      (check (gx#core-dotted-symbol? 'a.b.c) => #t)
      (check (gx#core-dotted-symbol? 'a.?b) => #t))

    (test-case "env-threaded core forms parameterize current-expander-context for nested macros"
      (let-syntax
          ((capture-local-flag
            (lambda (stx)
              (let ((ctx (gx#current-expander-context)))
                (if (gx#local-context? ctx)
                  #'#t
                  #'#f)))))
        (check (let-values (((x) 10))
                 (and (capture-local-flag) x))
               => 10)
        (check (let-values ()
                 (def y 20)
                 (and (capture-local-flag) y))
               => 20)
        (check (letrec-values (((f) (lambda (n)
                                      (if (fx= n 0)
                                        (and (capture-local-flag) 1)
                                        (f (fx- n 1))))))
                 (f 3))
               => 1)
        (check ((lambda (a b)
                  (if (capture-local-flag) (+ a b) 0))
                4 5)
               => 9)))

    (test-case "direct %%ref respects custom %%ref shadow and dotted fallback"
      ;; Dotted fallback under using
      (let ((p (make-box-point 3 4)))
        (check (using (p : box-point)
                 (+ p.x p.y))
               => 7))
      ;; Custom %%ref shadow via let-syntax must intercept non-dotted references
      (check (let ((x 10))
               (let-syntax ((%%ref (syntax-rules ()
                                     ((_ id) (%#call (%#ref +) (%#ref id) 5)))))
                 x))
             => 15)
      ;; Unbound non-extern identifier inside a module context must still raise syntax error
      (let* ((mctx (gx#make-module-context 'test-unbound-mod
                                           (gx#make-prelude-context (gx#import-module ':gerbil/core))
                                           #f #f))
             (err? (with-catch (lambda (_) #t)
                     (lambda ()
                       (parameterize ((gx#current-expander-context mctx)
                                      (gx#current-expander-phi 0)
                                      (gx#current-expander-marks '()))
                         (gx#core-expand-expression 'definitely-unbound-sym-xyz)
                         #f)))))
        (check err? => #t)))

    (test-case "direct %%app respects custom %%app shadow, custom %%ref shadow, improper args, and runtime-binding-macro"
      ;; Normal runtime-binding-macro (def/c checked-add) dispatch
      (check (checked-add 12 30) => 42)
      ;; Custom %%app shadow via let-syntax must intercept calls
      (check (let ((f (lambda (a b) (+ a b))))
               (let-syntax ((%%app (syntax-rules ()
                                     ((_ fn a b) (%#call (%#ref *) (%#call fn a b) 2)))))
                 (f 3 4)))
             => 14)
      ;; Custom %%ref shadow with default %%app must still run custom %%ref on operator
      (check (let ((f (lambda (x) (+ x 1)))
                   (g (lambda (x) (* x 10))))
               (let-syntax ((%%ref (lambda (stx)
                                     (syntax-case stx ()
                                       ((_ id)
                                        (if (eq? (gx#stx-e #'id) 'f)
                                          #'(%#ref g)
                                          #'(%#ref id)))))))
                 (f 5)))
             => 50)
      ;; Dotted call and ((%%ref-dotted ...) ...) fallback under using
      (let ((h (make-box-holder pt: (lambda (n) (* n 3)))))
        (check (using (h : box-holder)
                 (h.pt 7))
               => 21))
      ;; Improper argument list must raise syntax error
      (let* ((mctx (gx#make-module-context 'test-improper-app
                                           (gx#make-prelude-context (gx#import-module ':gerbil/core))
                                           #f #f))
             (err? (with-catch (lambda (_) #t)
                     (lambda ()
                       (parameterize ((gx#current-expander-context mctx)
                                      (gx#current-expander-phi 0)
                                      (gx#current-expander-marks '()))
                         (gx#core-expand-expression '(+ 1 . 2))
                         #f)))))
        (check err? => #t)))

    (test-case "fast using / with-class / with-interface preserves scoping, multi-fold, and contracts"
      ;; Empty using preserves local-block scope for internal definitions
      (check (using ()
               (def a 11)
               (def b 31)
               (+ a b))
             => 42)
      ;; Single-entry and multi-entry using fold cleanly without redundant empty wrapper
      (let ((p1 (make-box-point 2 5))
            (p2 (make-box-point 10 20)))
        (check (using ((p1 : box-point))
                 (def delta 1)
                 (+ p1.x p1.y delta))
               => 8)
        (check (using ((p1 :- box-point)
                       (p2 ::- box-point))
                 (+ p1.x p1.y p2.x p2.y))
               => 37)
        (check (using (p (make-box-point 6 7) : box-point)
                 (* p.x p.y))
               => 42)
        (check (using (q #f :? box-point)
                 (or q 'nil))
               => 'nil)
        (check (using (bi p2 : BoxIface)
                 (bi.get-sum))
               => 30)
        (check (using (n 9 :~ fixnum?)
                 (+ n 1))
               => 10)))

    (test-case "core-expand-core-expr/env respects canonical procedure identity guard"
      (let* ((called? #f)
             (custom-proc (lambda (stx)
                            (set! called? #t)
                            (gx#core-quote-form '%#quote '(custom-hit) #f)))
             (custom-exp (gx#make-expression-form custom-proc '%#call #f))
             (custom-bind (gx#make-syntax-binding 'custom-call 'custom-call 0 custom-exp))
             (tctx (gx#make-top-context))
             (res (parameterize ((gx#current-expander-context tctx)
                                 (gx#current-expander-phi 0)
                                 (gx#current-expander-marks '()))
                    (gx#core-expand-core-expr/env custom-bind '(%#call foo 1) 0 tctx '()))))
        (check called? => #t)
        (check (gx#syntax->datum res) => '(%#quote custom-hit))))))
