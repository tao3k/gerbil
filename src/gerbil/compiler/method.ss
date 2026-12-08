;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler compilation methods
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "../core/expander"
        "../expander"
        (only-in "../runtime/util"
                 __atomic-slot-load __atomic-slot-cas! __memory-order-code)
        "base")
(export #t)
(extern namespace: #f symbolic-table-ref specialize-class __mop-method-epoch)

;;; Overview of compilation methods
;;; ------------------------------
;;; Compilation methods are classes that can make a pass over an AST
;;; of Gerbil code.
;;;
;;; After expansion, and during compilation, ASTs are normalized to have
;;; a terminal "macro" symbol at the head.
;;; Compilation method instances can then be applied to them to produce
;;; an arbitrary value or another AST.
;;;
;;; Compilation methods are defined with defcompile-method (see below)
;;; which creates a "method" object, initialized with the parameters of
;;; the transfor.
;;; Method implementations (one for each terminal macro the pass can process)
;;; are dispatched with compile-e. The signature accepts a single value, the
;;; syntax object to be processed.

;;; current compilation method instance & pass dispatch frame
(def current-compile-method
  (make-parameter #f))

;; Thread-local pass dispatch frame `#(klass-type dispatch-tab sealed? mop-ep ctx-stack)`.
;; Enables O(1) direct `symbolic-table-ref` method dispatch (when exact class matches and
;; either sealed or `__mop-method-epoch` unchanged) plus zero-allocation source-context
;; stack push/pop on every AST node without `parameterize`.
(def current-compile-pass-frame
  (make-parameter #f))

;; context propagation (retained as macro for any direct callers outside `compile-e`)
(defrule (with-context stx expr)
  (cond
   ((stx-source stx)
    => (lambda (source)
         (let ((stk (current-compile-context-stack)))
           (if stk
             (begin
               (compile-context-stack-push! stk source)
               (let ((res expr))
                 (compile-context-stack-pop! stk)
                 res))
             (parameterize ((current-compile-context
                             (cons `(@ ,source) (or (current-compile-context) []))))
               expr)))))
   (else expr)))

;; Inline zero-call compiler AST helpers (`compile-ast-e*` and
;; `compile-ast-head-e`). Exact `##type-id` dispatch recognizes both
;; `gx#syntax-quote::t` (100% of expanded AST nodes; 72.7% of AST head symbols)
;; and `gerbil#AST::t` (`xform-wrap-source` nodes), falling back to `stx-e` /
;; `stx-source` for `syntax-wrap` or custom structs.
(defrule (compile-ast-e* stx)
  (let ((__x stx))
    (cond
     ((##pair? __x) __x)
     ((##structure? __x)
      (let ((__tid (##type-id (##structure-type __x))))
        (if (or (##eq? __tid 'gx#syntax-quote::t)
                (##eq? __tid 'gerbil#AST::t))
          (&AST-e __x)
          (stx-e __x))))
     (else __x))))

(defrule (compile-ast-head-e hd)
  (let ((__h hd))
    (cond
     ((##symbol? __h) __h)
     ((and (##structure? __h)
           (let ((__tid (##type-id (##structure-type __h))))
             (or (##eq? __tid 'gx#syntax-quote::t)
                 (##eq? __tid 'gerbil#AST::t))))
      (&AST-e __h))
     (else (stx-e __h)))))

(def (compile-ast-e stx)
  (declare (not safe))
  (compile-ast-e* stx))

(def (compile-ast-source stx)
  (declare (not safe))
  (if (##structure? stx)
    (let ((tid (##type-id (##structure-type stx))))
      (if (or (##eq? tid 'gx#syntax-quote::t)
              (##eq? tid 'gerbil#AST::t))
        (&AST-source stx)
        (stx-source stx)))
    #f))

(def (compile-ast-tag stx)
  (declare (not safe))
  (let ((e (compile-ast-e* stx)))
    (if (##pair? e)
      (compile-ast-head-e (##car e))
      #f)))

(def (compile-ast-last tail)
  (declare (not safe))
  (let lp ((cur tail))
    (cond
     ((##pair? cur)
      (let ((nxt (##cdr cur)))
        (if (##null? nxt)
          (##car cur)
          (if (##pair? nxt)
            (lp nxt)
            (let ((ne (compile-ast-e* nxt)))
              (if (##pair? ne) (lp ne) (##car cur)))))))
     (else
      (let ((e (compile-ast-e* cur)))
        (if (##pair? e) (lp e) cur))))))

;; Lock-free CAS copy-on-write registry mapping 2-arg compile methods to
;; semantically equivalent 4-arg `(self stx e frame)` handlers.
(def +compile-frame-handlers-box+ (##vector '#()))

(def (compile-frame-handler-ref fn)
  (declare (not safe))
  (let* ((vec (__atomic-slot-load +compile-frame-handlers-box+ 0 (__memory-order-code acquire)))
         (len (##vector-length vec)))
    (let lp ((i 0))
      (cond
       ((##fx>= i len) #f)
       ((##eq? (##vector-ref vec i) fn)
        (##vector-ref vec (##fx+ i 1)))
       (else (lp (##fx+ i 2)))))))

(def (register-compile-frame-handler! fn handler)
  (declare (not safe))
  (let loop ()
    (let* ((cur (__atomic-slot-load +compile-frame-handlers-box+ 0 (__memory-order-code acquire)))
           (len (##vector-length cur))
           (idx (let scan ((i 0))
                  (cond
                   ((##fx>= i len) #f)
                   ((##eq? (##vector-ref cur i) fn) i)
                   (else (scan (##fx+ i 2)))))))
      (if (and idx (##eq? (##vector-ref cur (##fx+ idx 1)) handler))
        (void)
        (let* ((nlen (if idx len (##fx+ len 2)))
               (next (##make-vector nlen #f)))
          (let cp ((i 0))
            (when (##fx< i len)
              (##vector-set! next i (##vector-ref cur i))
              (cp (##fx+ i 1))))
          (if idx
            (##vector-set! next (##fx+ idx 1) handler)
            (begin
              (##vector-set! next len fn)
              (##vector-set! next (##fx+ len 1) handler)))
          (unless (__atomic-slot-cas! +compile-frame-handlers-box+ 0 cur next (__memory-order-code acquire-release))
            (loop)))))))

;; Pre-resolved 17-slot tag-cache:
;;   slot 0: dtab
;;   slots (1,2)..(15,16): (callable, mode) for Top 8 AST tags (%#ref, %#call,
;;     %#quote, %#begin-annotation, %#let-values, %#if, %#begin, %#lambda)
;;   modes: 0=void, 1=identity, 2=false, 3=true, 4=4-arg frame handler,
;;          5=2-arg standard method, -1=missing.
(def (compile-tag-cache-resolve-mode method)
  (declare (not safe))
  (cond
   ((##eq? method void-method) (values #f 0))
   ((##eq? method identity-method) (values #f 1))
   ((##eq? method false-method) (values #f 2))
   ((##eq? method true-method) (values #f 3))
   ((not method) (values #f -1))
   ((compile-frame-handler-ref method)
    => (lambda (h) (values h 4)))
   (else (values method 5))))

(def (make-compile-tag-cache dtab)
  (let-values (((c1 m1) (compile-tag-cache-resolve-mode (symbolic-table-ref dtab '%#ref #f)))
               ((c2 m2) (compile-tag-cache-resolve-mode (symbolic-table-ref dtab '%#call #f)))
               ((c3 m3) (compile-tag-cache-resolve-mode (symbolic-table-ref dtab '%#quote #f)))
               ((c4 m4) (compile-tag-cache-resolve-mode (symbolic-table-ref dtab '%#begin-annotation #f)))
               ((c5 m5) (compile-tag-cache-resolve-mode (symbolic-table-ref dtab '%#let-values #f)))
               ((c6 m6) (compile-tag-cache-resolve-mode (symbolic-table-ref dtab '%#if #f)))
               ((c7 m7) (compile-tag-cache-resolve-mode (symbolic-table-ref dtab '%#begin #f)))
               ((c8 m8) (compile-tag-cache-resolve-mode (symbolic-table-ref dtab '%#lambda #f))))
    (##vector dtab
              c1 m1 c2 m2 c3 m3 c4 m4
              c5 m5 c6 m6 c7 m7 c8 m8)))

(def (compile-e-dispatch self tag frame)
  (declare (not safe))
  (if (and frame
           (##eq? (##structure-type self) (##vector-ref frame 0))
           (or (##vector-ref frame 2)
               (##fx= (##vector-ref frame 3) (__mop-method-epoch))))
    (symbolic-table-ref (##vector-ref frame 1) tag #f)
    (method-ref self tag)))

(def (compile-e-invoke self stx e method frame)
  (declare (not safe))
  (let ((h (compile-frame-handler-ref method)))
    (if h
      (h self stx e frame)
      (method self stx))))

(def (compile-e-apply self stx method frame)
  (declare (not safe))
  (let ((src (if (##pair? stx) #f (compile-ast-source stx))))
    (if src
      (let ((stk (if frame (##vector-ref frame 4) (current-compile-context-stack))))
        (if stk
          (let* ((buf (##vector-ref stk 0))
                 (top (##vector-ref stk 1)))
            (if (##fx< top (##vector-length buf))
              (begin
                (##vector-set! buf top src)
                (##vector-set! stk 1 (##fx+ top 1))
                (let ((res (method self stx)))
                  (##vector-set! buf top #f)
                  (##vector-set! stk 1 top)
                  res))
              (begin
                (compile-context-stack-push! stk src)
                (let ((res (method self stx)))
                  (compile-context-stack-pop! stk)
                  res))))
          (parameterize ((current-compile-context
                          (cons `(@ ,src) (or (current-compile-context) []))))
            (method self stx))))
      (method self stx))))

;; Inline tag-cache dispatch macro shared by `compile-e-fast`, `compile-e-fast/pre`,
;; and hoisted `compile-e-map/frame`. Eliminates the extra cross-procedure hop on
;; every recursive AST node while preserving the Top-8 tag ordering (`%#call` first)
;; and `src`-stack push/pop discipline.
(defrules compile-e-dispatch-tc! ()
  ((_ self stx e tag fast-ast? frame tc)
   (let ((slot (cond
                ((##eq? tag '%#call) 3)
                ((##eq? tag '%#ref) 1)
                ((##eq? tag '%#begin-annotation) 7)
                ((##eq? tag '%#let-values) 9)
                ((##eq? tag '%#if) 11)
                ((##eq? tag '%#begin) 13)
                ((##eq? tag '%#lambda) 15)
                ((##eq? tag '%#quote) 5)
                (else 0))))
     (if (##fx> slot 0)
       (let ((mode (##vector-ref tc (##fx+ slot 1))))
         (cond
          ((##fx= mode 0) #!void)
          ((##fx= mode 1) stx)
          ((##fx= mode 2) #f)
          ((##fx= mode 3) #t)
          ((##fx= mode 4)
           (let ((fn4 (##vector-ref tc slot)))
             (cond
              ((##pair? stx)
               (fn4 self stx e frame))
              (fast-ast?
               (let ((src (&AST-source stx)))
                 (if src
                   (let ((stk (##vector-ref frame 4)))
                     (if stk
                       (let* ((buf (##vector-ref stk 0))
                              (top (##vector-ref stk 1)))
                         (if (##fx< top (##vector-length buf))
                           (begin
                             (##vector-set! buf top src)
                             (##vector-set! stk 1 (##fx+ top 1))
                             (let ((res (fn4 self stx e frame)))
                               (##vector-set! buf top #f)
                               (##vector-set! stk 1 top)
                               res))
                           (begin
                             (compile-context-stack-push! stk src)
                             (let ((res (fn4 self stx e frame)))
                               (compile-context-stack-pop! stk)
                               res))))
                       (parameterize ((current-compile-context
                                       (cons `(@ ,src) (or (current-compile-context) []))))
                         (fn4 self stx e frame))))
                   (fn4 self stx e frame))))
              (else
               (let ((src (compile-ast-source stx)))
                 (if src
                   (let ((stk (##vector-ref frame 4)))
                     (if stk
                       (begin
                         (compile-context-stack-push! stk src)
                         (let ((res (fn4 self stx e frame)))
                           (compile-context-stack-pop! stk)
                           res))
                       (parameterize ((current-compile-context
                                       (cons `(@ ,src) (or (current-compile-context) []))))
                         (fn4 self stx e frame))))
                   (fn4 self stx e frame)))))))
          ((##fx= mode 5)
           (let ((fn2 (##vector-ref tc slot)))
             (cond
              ((##pair? stx)
               (fn2 self stx))
              (fast-ast?
               (let ((src (&AST-source stx)))
                 (if src
                   (let ((stk (##vector-ref frame 4)))
                     (if stk
                       (let* ((buf (##vector-ref stk 0))
                              (top (##vector-ref stk 1)))
                         (if (##fx< top (##vector-length buf))
                           (begin
                             (##vector-set! buf top src)
                             (##vector-set! stk 1 (##fx+ top 1))
                             (let ((res (fn2 self stx)))
                               (##vector-set! buf top #f)
                               (##vector-set! stk 1 top)
                               res))
                           (begin
                             (compile-context-stack-push! stk src)
                             (let ((res (fn2 self stx)))
                               (compile-context-stack-pop! stk)
                               res))))
                       (compile-e-apply self stx fn2 frame)))
                   (fn2 self stx))))
              (else
               (compile-e-apply self stx fn2 frame)))))
          (else
           (error "missing method" self tag (syntax->datum stx)))))
       ;; Non-top-8 AST tag (~3% of nodes): dispatch via `dtab`
       (let ((method (symbolic-table-ref (##vector-ref tc 0) tag #f)))
         (cond
          ((##eq? method void-method) #!void)
          ((##eq? method identity-method) stx)
          ((##eq? method false-method) #f)
          ((##eq? method true-method) #t)
          (method
           (cond
            ((##pair? stx)
             (compile-e-invoke self stx e method frame))
            (fast-ast?
             (let ((src (&AST-source stx)))
               (if src
                 (let ((stk (##vector-ref frame 4)))
                   (if stk
                     (let* ((buf (##vector-ref stk 0))
                            (top (##vector-ref stk 1)))
                       (if (##fx< top (##vector-length buf))
                         (begin
                           (##vector-set! buf top src)
                           (##vector-set! stk 1 (##fx+ top 1))
                           (let ((res (compile-e-invoke self stx e method frame)))
                             (##vector-set! buf top #f)
                             (##vector-set! stk 1 top)
                             res))
                         (begin
                           (compile-context-stack-push! stk src)
                           (let ((res (compile-e-invoke self stx e method frame)))
                             (compile-context-stack-pop! stk)
                             res))))
                     (compile-e-apply self stx method frame)))
                 (compile-e-invoke self stx e method frame))))
            (else
             (compile-e-apply self stx method frame))))
          (else
           (error "missing method" self tag (syntax->datum stx)))))))))

;; Pre-unwrapped fast dispatch invoked when `frame` is already validated for
;; `self` and `stx` has already been unwrapped into `(e, tag, fast-ast?)`.
(def (compile-e-fast/pre self stx e tag fast-ast? frame tc)
  (declare (not safe))
  (let ((slot (cond
               ((##eq? tag '%#call) 3)
               ((##eq? tag '%#ref) 1)
               ((##eq? tag '%#begin-annotation) 7)
               ((##eq? tag '%#let-values) 9)
               ((##eq? tag '%#if) 11)
               ((##eq? tag '%#begin) 13)
               ((##eq? tag '%#lambda) 15)
               ((##eq? tag '%#quote) 5)
               (else 0))))
    (if (##fx> slot 0)
      (let ((mode (##vector-ref tc (##fx+ slot 1))))
        (cond
         ((##fx= mode 0) #!void)
         ((##fx= mode 1) stx)
         ((##fx= mode 2) #f)
         ((##fx= mode 3) #t)
         ((##fx= mode 4)
          (let ((fn4 (##vector-ref tc slot)))
            (cond
             ((##pair? stx)
              (fn4 self stx e frame))
             (fast-ast?
              (let ((src (&AST-source stx)))
                (if src
                  (let ((stk (##vector-ref frame 4)))
                    (if stk
                      (let* ((buf (##vector-ref stk 0))
                             (top (##vector-ref stk 1)))
                        (if (##fx< top (##vector-length buf))
                          (begin
                            (##vector-set! buf top src)
                            (##vector-set! stk 1 (##fx+ top 1))
                            (let ((res (fn4 self stx e frame)))
                              (##vector-set! buf top #f)
                              (##vector-set! stk 1 top)
                              res))
                          (begin
                            (compile-context-stack-push! stk src)
                            (let ((res (fn4 self stx e frame)))
                              (compile-context-stack-pop! stk)
                              res))))
                      (parameterize ((current-compile-context
                                      (cons `(@ ,src) (or (current-compile-context) []))))
                        (fn4 self stx e frame))))
                  (fn4 self stx e frame))))
             (else
              (let ((src (compile-ast-source stx)))
                (if src
                  (let ((stk (##vector-ref frame 4)))
                    (if stk
                      (begin
                        (compile-context-stack-push! stk src)
                        (let ((res (fn4 self stx e frame)))
                          (compile-context-stack-pop! stk)
                          res))
                      (parameterize ((current-compile-context
                                      (cons `(@ ,src) (or (current-compile-context) []))))
                        (fn4 self stx e frame))))
                  (fn4 self stx e frame)))))))
         ((##fx= mode 5)
          (let ((fn2 (##vector-ref tc slot)))
            (cond
             ((##pair? stx)
              (fn2 self stx))
             (fast-ast?
              (let ((src (&AST-source stx)))
                (if src
                  (let ((stk (##vector-ref frame 4)))
                    (if stk
                      (let* ((buf (##vector-ref stk 0))
                             (top (##vector-ref stk 1)))
                        (if (##fx< top (##vector-length buf))
                          (begin
                            (##vector-set! buf top src)
                            (##vector-set! stk 1 (##fx+ top 1))
                            (let ((res (fn2 self stx)))
                              (##vector-set! buf top #f)
                              (##vector-set! stk 1 top)
                              res))
                          (begin
                            (compile-context-stack-push! stk src)
                            (let ((res (fn2 self stx)))
                              (compile-context-stack-pop! stk)
                              res))))
                      (compile-e-apply self stx fn2 frame)))
                  (fn2 self stx))))
             (else
              (compile-e-apply self stx fn2 frame)))))
         (else
          (error "missing method" self tag (syntax->datum stx)))))
      ;; Non-top-8 AST tag (3% of nodes): dispatch via `dtab`
      (let ((method (symbolic-table-ref (##vector-ref tc 0) tag #f)))
        (cond
         ((##eq? method void-method) #!void)
         ((##eq? method identity-method) stx)
         ((##eq? method false-method) #f)
         ((##eq? method true-method) #t)
         (method
          (cond
           ((##pair? stx)
            (compile-e-invoke self stx e method frame))
           (fast-ast?
            (let ((src (&AST-source stx)))
              (if src
                (let ((stk (##vector-ref frame 4)))
                  (if stk
                    (let* ((buf (##vector-ref stk 0))
                           (top (##vector-ref stk 1)))
                      (if (##fx< top (##vector-length buf))
                        (begin
                          (##vector-set! buf top src)
                          (##vector-set! stk 1 (##fx+ top 1))
                          (let ((res (compile-e-invoke self stx e method frame)))
                            (##vector-set! buf top #f)
                            (##vector-set! stk 1 top)
                            res))
                        (begin
                          (compile-context-stack-push! stk src)
                          (let ((res (compile-e-invoke self stx e method frame)))
                            (compile-context-stack-pop! stk)
                            res))))
                    (compile-e-apply self stx method frame)))
                (compile-e-invoke self stx e method frame))))
           (else
            (compile-e-apply self stx method frame))))
         (else
          (error "missing method" self tag (syntax->datum stx))))))))

(def (compile-e-fast self stx frame)
  (declare (not safe))
  (when __DEBUG-COMPILE
    (displayln "@compile " (syntax->datum stx)))
  (let* ((pair? (##pair? stx))
         (fast-ast? (and (not pair?)
                         (##structure? stx)
                         (let ((tid (##type-id (##structure-type stx))))
                           (or (##eq? tid 'gerbil#AST::t)
                               (##eq? tid 'gx#syntax-quote::t)))))
         (e (cond
             (pair? stx)
             (fast-ast? (&AST-e stx))
             (else (stx-e stx))))
         (tag (compile-ast-head-e (##car e))))
    (if (and frame
             (##eq? (##structure-type self) (##vector-ref frame 0))
             (or (##vector-ref frame 2)
                 (##fx= (##vector-ref frame 3) (__mop-method-epoch)))
             (##fx>= (##vector-length frame) 6))
      (compile-e-dispatch-tc! self stx e tag fast-ast? frame (##vector-ref frame 5))
      ;; Fallback when frame is absent, mismatched class, or open-class epoch changed
      (let ((method (method-ref self tag)))
        (cond
         ((##eq? method void-method) #!void)
         ((##eq? method identity-method) stx)
         ((##eq? method false-method) #f)
         ((##eq? method true-method) #t)
         (method
          (compile-e-apply self stx method frame))
         (else
          (error "missing method" self tag (syntax->datum stx))))))))

;;; compilation method application
(def* compile-e
  ((stx)
   (compile-e-fast (current-compile-method) stx (current-compile-pass-frame)))
  ((self stx)
   (compile-e-fast self stx (current-compile-pass-frame))))

(def (stx-car-e stx)
  (compile-ast-tag stx))

;;; compilation method definitions
(defsyntax (defcompile-method stx)
  (syntax-case stx ()
    ((_ compile-method klass slots . methods)
     (identifier? #'klass)
     #'(defcompile-method compile-method (klass) slots . methods))

    ((_ #f (klass super ...) slots (method implementation) ...)
     (with-syntax ((klass-bind-methods! (stx-identifier #'klass #'klass "-bind-methods!"))
                   ((super-bind-methods! ...)
                    (map (lambda (super) (stx-identifier super super "-bind-methods!"))
                         #'(super ...)))
                   (klass::t (stx-identifier #'klass #'klass "::t")))
       #'(begin
           (defclass (klass super ...) slots)
           (def klass-bind-methods!
             (delay-atomic
               (begin
                 (force super-bind-methods!) ...
                 (bind-method! klass::t 'method implementation) ...))))))

    ((_ (compile-method arg ...) (klass super ...) slots (method implementation) ...)
     (with-syntax ((klass-bind-methods! (stx-identifier #'klass #'klass "-bind-methods!"))
                   ((super-bind-methods! ...)
                    (map (lambda (super) (stx-identifier super super "-bind-methods!"))
                         #'(super ...)))
                   (klass::t (stx-identifier #'klass #'klass "::t")))
       #'(begin
           (defclass (klass super ...) slots)
           (def klass-bind-methods!
             (delay-atomic
               (begin
                 (force super-bind-methods!) ...
                 (bind-method! klass::t 'method implementation) ...)))
           (def (compile-method stx arg ...)
             (force klass-bind-methods!)
             (let* ((self (klass arg ...))
                    (ep (__mop-method-epoch))
                    (dtab (specialize-class klass::t))
                    (stk (or (current-compile-context-stack)
                             (make-compile-context-stack)))
                    (saved-top (##vector-ref stk 1))
                    (has-state? (##fx>= (##vector-length stk) 5))
                    (has-session? (##fx>= (##vector-length stk) 11))
                    (has-idc? (##fx>= (##vector-length stk) 12))
                    (has-cg? (##fx>= (##vector-length stk) 14))
                    (saved-le (and has-state? (##vector-ref stk 2)))
                    (saved-pt (and has-state? (##vector-ref stk 3)))
                    (saved-act (and has-state? (##vector-ref stk 4)))
                    (saved-st (and has-session? (##vector-ref stk 5)))
                    (saved-lt (and has-session? (##vector-ref stk 6)))
                    (saved-mut (and has-session? (##vector-ref stk 7)))
                    (saved-ov (and has-session? (##vector-ref stk 8)))
                    (saved-tc (and has-session? (##vector-ref stk 9)))
                    (saved-phi (and has-session? (##vector-ref stk 10)))
                    (saved-idc (and has-idc? (##vector-ref stk 11)))
                    (saved-bc (and has-cg? (##vector-ref stk 12)))
                    (saved-du (and has-cg? (##vector-ref stk 13)))
                    (tc (make-compile-tag-cache dtab))
                    (ectx (current-expander-context))
                    (cid (and ectx (expander-context-id ectx)))
                    (frame (##vector klass::t dtab #f ep stk tc cid)))
               (when (and has-state? (not saved-act))
                 (##vector-set! stk 2 (current-compile-local-env))
                 (##vector-set! stk 3 (current-compile-path-type))
                 (##vector-set! stk 4 #t))
               (when has-session?
                 (let ((st (current-compile-symbol-table))
                       (phi (current-expander-phi)))
                   (##vector-set! stk 5 st)
                   (##vector-set! stk 6 (compile-unwrap-symtab (current-compile-local-type)))
                   (##vector-set! stk 7 (compile-unwrap-symtab (current-compile-mutators)))
                   (##vector-set! stk 8 (current-compile-optimizer-overlay))
                   (##vector-set! stk 9 (current-compile-type-changed?))
                   (##vector-set! stk 10 phi)
                   (when has-idc?
                     (##vector-set! stk 11 (compile-active-id-cache st phi)))
                   (when has-cg?
                     (##vector-set! stk 12 (and (current-compile-boolean-context) #t))
                     (##vector-set! stk 13 (compile-decls-unsafe-list? (current-compile-decls))))))
               (unwind-protect
                 (parameterize ((current-compile-method self)
                                (current-compile-pass-frame frame)
                                (current-compile-context-stack stk))
                   (compile-e-fast self stx frame))
                 (begin
                   (compile-context-stack-restore! stk saved-top)
                   (when has-state?
                     (##vector-set! stk 2 saved-le)
                     (##vector-set! stk 3 saved-pt)
                     (##vector-set! stk 4 saved-act))
                   (when has-session?
                     (##vector-set! stk 5 saved-st)
                     (##vector-set! stk 6 saved-lt)
                     (##vector-set! stk 7 saved-mut)
                     (##vector-set! stk 8 saved-ov)
                     (##vector-set! stk 9 saved-tc)
                     (##vector-set! stk 10 saved-phi)
                     (when has-idc?
                       (##vector-set! stk 11 saved-idc))
                     (when has-cg?
                       (##vector-set! stk 12 saved-bc)
                       (##vector-set! stk 13 saved-du))))))))))

    ((_ (compile-method arg ...) (klass super ...) slots final: (method implementation) ...)
     (with-syntax ((klass-bind-methods! (stx-identifier #'klass #'klass "-bind-methods!"))
                   ((super-bind-methods! ...)
                    (map (lambda (super) (stx-identifier super super "-bind-methods!"))
                         #'(super ...)))
                   (klass::t (stx-identifier #'klass #'klass "::t")))
       #'(begin
           (defclass (klass super ...) slots final: #t)
           (def klass-bind-methods!
             (delay-atomic
               (begin
                 (force super-bind-methods!) ...
                 (bind-method! klass::t 'method implementation) ...
                 (seal-class! klass::t)
                 (make-compile-tag-cache (specialize-class klass::t)))))
           (def (compile-method stx arg ...)
             (let* ((tc (force klass-bind-methods!))
                    (dtab (##vector-ref tc 0))
                    (self (klass arg ...))
                    (stk (or (current-compile-context-stack)
                             (make-compile-context-stack)))
                    (saved-top (##vector-ref stk 1))
                    (has-state? (##fx>= (##vector-length stk) 5))
                    (has-session? (##fx>= (##vector-length stk) 11))
                    (has-idc? (##fx>= (##vector-length stk) 12))
                    (has-cg? (##fx>= (##vector-length stk) 14))
                    (saved-le (and has-state? (##vector-ref stk 2)))
                    (saved-pt (and has-state? (##vector-ref stk 3)))
                    (saved-act (and has-state? (##vector-ref stk 4)))
                    (saved-st (and has-session? (##vector-ref stk 5)))
                    (saved-lt (and has-session? (##vector-ref stk 6)))
                    (saved-mut (and has-session? (##vector-ref stk 7)))
                    (saved-ov (and has-session? (##vector-ref stk 8)))
                    (saved-tc (and has-session? (##vector-ref stk 9)))
                    (saved-phi (and has-session? (##vector-ref stk 10)))
                    (saved-idc (and has-idc? (##vector-ref stk 11)))
                    (saved-bc (and has-cg? (##vector-ref stk 12)))
                    (saved-du (and has-cg? (##vector-ref stk 13)))
                    (ectx (current-expander-context))
                    (cid (and ectx (expander-context-id ectx)))
                    (frame (##vector klass::t dtab #t 0 stk tc cid)))
               (when (and has-state? (not saved-act))
                 (##vector-set! stk 2 (current-compile-local-env))
                 (##vector-set! stk 3 (current-compile-path-type))
                 (##vector-set! stk 4 #t))
               (when has-session?
                 (let ((st (current-compile-symbol-table))
                       (phi (current-expander-phi)))
                   (##vector-set! stk 5 st)
                   (##vector-set! stk 6 (compile-unwrap-symtab (current-compile-local-type)))
                   (##vector-set! stk 7 (compile-unwrap-symtab (current-compile-mutators)))
                   (##vector-set! stk 8 (current-compile-optimizer-overlay))
                   (##vector-set! stk 9 (current-compile-type-changed?))
                   (##vector-set! stk 10 phi)
                   (when has-idc?
                     (##vector-set! stk 11 (compile-active-id-cache st phi)))
                   (when has-cg?
                     (##vector-set! stk 12 (and (current-compile-boolean-context) #t))
                     (##vector-set! stk 13 (compile-decls-unsafe-list? (current-compile-decls))))))
               (unwind-protect
                 (parameterize ((current-compile-method self)
                                (current-compile-pass-frame frame)
                                (current-compile-context-stack stk))
                   (compile-e-fast self stx frame))
                 (begin
                   (compile-context-stack-restore! stk saved-top)
                   (when has-state?
                     (##vector-set! stk 2 saved-le)
                     (##vector-set! stk 3 saved-pt)
                     (##vector-set! stk 4 saved-act))
                   (when has-session?
                     (##vector-set! stk 5 saved-st)
                     (##vector-set! stk 6 saved-lt)
                     (##vector-set! stk 7 saved-mut)
                     (##vector-set! stk 8 saved-ov)
                     (##vector-set! stk 9 saved-tc)
                     (##vector-set! stk 10 saved-phi)
                     (when has-idc?
                       (##vector-set! stk 11 saved-idc))
                     (when has-cg?
                       (##vector-set! stk 12 saved-bc)
                       (##vector-set! stk 13 saved-du))))))))))))

;;; some primitive method mixins
(def (void-method self stx)
  #!void)

(def (false-method self stx)
  #f)

(def (true-method self stx)
  #t)

(def (identity-method self stx)
  stx)

(defcompile-method #f ::void-expression ()
  (%#begin-annotation        void-method)
  (%#lambda                       void-method)
  (%#case-lambda                  void-method)
  (%#let-values              void-method)
  (%#letrec-values           void-method)
  (%#letrec*-values          void-method)
  (%#quote                   void-method)
  (%#quote-syntax            void-method)
  (%#call                    void-method)
  (%#call-unchecked          void-method)
  (%#if                      void-method)
  (%#ref                     void-method)
  (%#set!                    void-method)
  (%#struct-instance?        void-method)
  (%#struct-direct-instance? void-method)
  (%#struct-ref              void-method)
  (%#struct-set!             void-method)
  (%#struct-direct-ref       void-method)
  (%#struct-direct-set!      void-method)
  (%#struct-unchecked-ref    void-method)
  (%#struct-unchecked-set!   void-method))

(defcompile-method #f ::void-special-form ()
  (%#begin          void-method)
  (%#begin-syntax   void-method)
  (%#begin-foreign  void-method)
  (%#module         void-method)
  (%#import         void-method)
  (%#export         void-method)
  (%#provide        void-method)
  (%#extern         void-method)
  (%#define-values  void-method)
  (%#define-syntax  void-method)
  (%#define-alias   void-method)
  (%#define-runtime void-method)
  (%#declare        void-method))

(defcompile-method #f (::void ::void-special-form ::void-expression) ())

(defcompile-method #f ::false-expression ()
  (%#begin-annotation        false-method)
  (%#lambda                       false-method)
  (%#case-lambda                  false-method)
  (%#let-values              false-method)
  (%#letrec-values           false-method)
  (%#letrec*-values          false-method)
  (%#quote                   false-method)
  (%#quote-syntax            false-method)
  (%#call                    false-method)
  (%#call-unchecked          false-method)
  (%#if                      false-method)
  (%#ref                     false-method)
  (%#set!                    false-method)
  (%#struct-instance?        false-method)
  (%#struct-direct-instance? false-method)
  (%#struct-ref              false-method)
  (%#struct-set!             false-method)
  (%#struct-direct-ref       false-method)
  (%#struct-direct-set!      false-method)
  (%#struct-unchecked-ref    false-method)
  (%#struct-unchecked-set!   false-method))

(defcompile-method #f ::false-special-form ()
  (%#begin          false-method)
  (%#begin-syntax   false-method)
  (%#begin-foreign  false-method)
  (%#module         false-method)
  (%#import         false-method)
  (%#export         false-method)
  (%#provide        false-method)
  (%#extern         false-method)
  (%#define-values  false-method)
  (%#define-syntax  false-method)
  (%#define-alias   false-method)
  (%#define-runtime false-method)
  (%#declare        false-method))

(defcompile-method #f (::false ::false-special-form ::false-expression) ())

(defcompile-method #f ::identity-expression ()
  (%#begin-annotation        identity-method)
  (%#lambda                       identity-method)
  (%#case-lambda                  identity-method)
  (%#let-values              identity-method)
  (%#letrec-values           identity-method)
  (%#letrec*-values          identity-method)
  (%#quote                   identity-method)
  (%#quote-syntax            identity-method)
  (%#call                    identity-method)
  (%#call-unchecked          identity-method)
  (%#if                      identity-method)
  (%#ref                     identity-method)
  (%#set!                    identity-method)
  (%#struct-instance?        identity-method)
  (%#struct-direct-instance? identity-method)
  (%#struct-ref              identity-method)
  (%#struct-set!             identity-method)
  (%#struct-direct-ref       identity-method)
  (%#struct-direct-set!      identity-method)
  (%#struct-unchecked-ref    identity-method)
  (%#struct-unchecked-set!   identity-method))

(defcompile-method #f ::identity-special-form ()
  (%#begin          identity-method)
  (%#begin-syntax   identity-method)
  (%#begin-foreign  identity-method)
  (%#module         identity-method)
  (%#import         identity-method)
  (%#export         identity-method)
  (%#provide        identity-method)
  (%#extern         identity-method)
  (%#define-values  identity-method)
  (%#define-syntax  identity-method)
  (%#define-alias   identity-method)
  (%#define-runtime identity-method)
  (%#declare        identity-method))

(defcompile-method #f (::identity ::identity-special-form ::identity-expression) ())

;;; Source to Source transforms
(defcompile-method #f ::basic-xform-expression ()
  (%#begin-annotation        xform-begin-annotation%)
  (%#lambda                       xform-lambda%)
  (%#case-lambda                  xform-case-lambda%)
  (%#let-values              xform-let-values%)
  (%#letrec-values           xform-letrec-values%)
  (%#letrec*-values          xform-letrec-values%)
  (%#quote                   identity-method)
  (%#quote-syntax            identity-method)
  (%#call                    xform-operands)
  (%#call-unchecked          xform-operands)
  (%#if                      xform-operands)
  (%#ref                     identity-method)
  (%#set!                    xform-setq%)
  (%#struct-instance?        xform-operands)
  (%#struct-direct-instance? xform-operands)
  (%#struct-ref              xform-operands)
  (%#struct-set!             xform-operands)
  (%#struct-direct-ref       xform-operands)
  (%#struct-direct-set!      xform-operands)
  (%#struct-unchecked-ref    xform-operands)
  (%#struct-unchecked-set!   xform-operands))

(defcompile-method #f (::basic-xform ::basic-xform-expression ::identity) ()
  (%#begin          xform-begin%)
  (%#begin-syntax   xform-begin-syntax%)
  (%#module         xform-module%)
  (%#define-values  xform-define-values%)
  (%#define-syntax  xform-define-syntax%))


;;; Frame-threaded zero-closure traversal & structural-sharing helpers
;;; Sealed (`final:`) passes with `__DEBUG-COMPILE == #f` bypass pure-void
;;; (`each`) and pure-identity (`map/share`) `%#ref` / `%#quote` children inline
;;; and dispatch non-leaves via pre-unwrapped `compile-e-fast/pre`. Open classes
;;; always validate `__mop-method-epoch` on every child via `compile-e-fast`.
(def (compile-e-each/frame self tail frame)
  (declare (not safe))
  (if (and frame
           (not __DEBUG-COMPILE)
           (##vector-ref frame 2)
           (##eq? (##structure-type self) (##vector-ref frame 0))
           (##fx>= (##vector-length frame) 6))
    (let* ((tc (##vector-ref frame 5))
           (ref-void? (##fx= (##vector-ref tc 2) 0))
           (quote-void? (##fx= (##vector-ref tc 6) 0)))
      (let lp ((rest tail))
        (cond
         ((##pair? rest)
          (let* ((el (##car rest))
                 (el-pair? (##pair? el))
                 (fast-ast? (and (not el-pair?)
                                 (##structure? el)
                                 (let ((tid (##type-id (##structure-type el))))
                                   (or (##eq? tid 'gerbil#AST::t)
                                       (##eq? tid 'gx#syntax-quote::t)))))
                 (e (cond
                     (el-pair? el)
                     (fast-ast? (&AST-e el))
                     (else (stx-e el))))
                 (tag (compile-ast-head-e (##car e))))
            (unless (or (and ref-void? (##eq? tag '%#ref))
                        (and quote-void? (##eq? tag '%#quote)))
              (compile-e-fast/pre self el e tag fast-ast? frame tc)))
          (lp (##cdr rest)))
         ((##null? rest) (void))
         (else
          (let ((e (compile-ast-e* rest)))
            (when (##pair? e)
              (lp e)))))))
    (let lp ((rest tail))
      (cond
       ((##pair? rest)
        (compile-e-fast self (##car rest) frame)
        (lp (##cdr rest)))
       ((##null? rest) (void))
       (else
        (let ((e (compile-ast-e* rest)))
          (when (##pair? e)
            (compile-e-fast self (##car e) frame)
            (lp (##cdr e)))))))))

(def (compile-e-map/share self tail frame)
  (declare (not safe))
  (if (and frame
           (not __DEBUG-COMPILE)
           (##vector-ref frame 2)
           (##eq? (##structure-type self) (##vector-ref frame 0))
           (##fx>= (##vector-length frame) 6))
    (let* ((tc (##vector-ref frame 5))
           (ref-id? (##fx= (##vector-ref tc 2) 1))
           (quote-id? (##fx= (##vector-ref tc 6) 1)))
      (let scan ((cur tail) (idx 0))
        (cond
         ((##pair? cur)
          (let* ((el (##car cur))
                 (el-pair? (##pair? el))
                 (fast-ast? (and (not el-pair?)
                                 (##structure? el)
                                 (let ((tid (##type-id (##structure-type el))))
                                   (or (##eq? tid 'gerbil#AST::t)
                                       (##eq? tid 'gx#syntax-quote::t)))))
                 (e (cond
                     (el-pair? el)
                     (fast-ast? (&AST-e el))
                     (else (stx-e el))))
                 (tag (compile-ast-head-e (##car e))))
            (if (or (and ref-id? (##eq? tag '%#ref))
                    (and quote-id? (##eq? tag '%#quote)))
              (scan (##cdr cur) (##fx+ idx 1))
              (let ((el* (compile-e-fast/pre self el e tag fast-ast? frame tc)))
                (if (##eq? el* el)
                  (scan (##cdr cur) (##fx+ idx 1))
                  (let ((rest* (let lp ((r (##cdr cur)) (acc '()))
                                 (cond
                                  ((##pair? r)
                                   (let* ((rel (##car r))
                                          (rel-pair? (##pair? rel))
                                          (rfast? (and (not rel-pair?)
                                                       (##structure? rel)
                                                       (let ((rtid (##type-id (##structure-type rel))))
                                                         (or (##eq? rtid 'gerbil#AST::t)
                                                             (##eq? rtid 'gx#syntax-quote::t)))))
                                          (re (cond
                                               (rel-pair? rel)
                                               (rfast? (&AST-e rel))
                                               (else (stx-e rel))))
                                          (rtag (compile-ast-head-e (##car re)))
                                          (rel* (if (or (and ref-id? (##eq? rtag '%#ref))
                                                        (and quote-id? (##eq? rtag '%#quote)))
                                                  rel
                                                  (compile-e-fast/pre self rel re rtag rfast? frame tc))))
                                     (lp (##cdr r) (##cons rel* acc))))
                                  ((##null? r) (reverse acc))
                                  (else
                                   (let ((re (compile-ast-e* r)))
                                     (if (##pair? re)
                                       (lp re acc)
                                       (reverse acc))))))))
                    (let copy ((p tail) (i 0) (racc '()))
                      (if (##fx< i idx)
                        (let ((pe (if (##pair? p) p (compile-ast-e* p))))
                          (copy (##cdr pe) (##fx+ i 1) (##cons (##car pe) racc)))
                        (values (foldl ##cons (##cons el* rest*) racc) #t)))))))))
         ((##null? cur)
          (values tail #f))
         (else
          (let ((e (compile-ast-e* cur)))
            (if (##pair? e)
              (scan e idx)
              (values tail #f)))))))
    (let scan ((cur tail) (idx 0))
      (cond
       ((##pair? cur)
        (let* ((el (##car cur))
               (el* (compile-e-fast self el frame)))
          (if (##eq? el* el)
            (scan (##cdr cur) (##fx+ idx 1))
            (let ((rest* (let lp ((r (##cdr cur)) (acc '()))
                           (cond
                            ((##pair? r)
                             (lp (##cdr r)
                                 (##cons (compile-e-fast self (##car r) frame) acc)))
                            ((##null? r) (reverse acc))
                            (else
                             (let ((e (compile-ast-e* r)))
                               (if (##pair? e)
                                 (lp (##cdr e)
                                     (##cons (compile-e-fast self (##car e) frame) acc))
                                 (reverse acc))))))))
              (let copy ((p tail) (i 0) (racc '()))
                (if (##fx< i idx)
                  (let ((pe (if (##pair? p) p (compile-ast-e* p))))
                    (copy (##cdr pe) (##fx+ i 1) (##cons (##car pe) racc)))
                  (values (foldl ##cons (##cons el* rest*) racc) #t)))))))
       ((##null? cur)
        (values tail #f))
       (else
        (let ((e (compile-ast-e* cur)))
          (if (##pair? e)
            (scan e idx)
            (values tail #f))))))))

;; Direct zero-closure frame-threaded map for codegen passes whose children
;; always transform from AST nodes to fresh S-expressions. Hoists sealed frame
;; validation and tag-cache extraction once outside the loop and unwraps AST
;; children pair-first.
(def (compile-e-map/frame self tail frame)
  (declare (not safe))
  (if (and frame
           (not __DEBUG-COMPILE)
           (##vector-ref frame 2)
           (##eq? (##structure-type self) (##vector-ref frame 0))
           (##fx>= (##vector-length frame) 6))
    (let ((tc (##vector-ref frame 5)))
      (let lp ((r tail) (acc '()))
        (cond
         ((##pair? r)
          (let* ((el (##car r))
                 (el-pair? (##pair? el))
                 (fast-ast? (and (not el-pair?)
                                 (##structure? el)
                                 (let ((tid (##type-id (##structure-type el))))
                                   (or (##eq? tid 'gerbil#AST::t)
                                       (##eq? tid 'gx#syntax-quote::t)))))
                 (e (cond
                     (el-pair? el)
                     (fast-ast? (&AST-e el))
                     (else (stx-e el))))
                 (tag (compile-ast-head-e (##car e))))
            (lp (##cdr r)
                (##cons (compile-e-dispatch-tc! self el e tag fast-ast? frame tc) acc))))
         ((##null? r) (reverse acc))
         (else
          (let ((e (compile-ast-e* r)))
            (if (##pair? e)
              (lp e acc)
              (reverse acc)))))))
    (let lp ((r tail) (acc '()))
      (cond
       ((##pair? r)
        (lp (##cdr r)
            (##cons (compile-e-fast self (##car r) frame) acc)))
       ((##null? r) (reverse acc))
       (else
        (let ((e (compile-ast-e* r)))
          (if (##pair? e)
            (lp (##cdr e)
                (##cons (compile-e-fast self (##car e) frame) acc))
            (reverse acc))))))))

;;; Common definitions for compile methods
;;; applicative methods: the method is applied to the AST to extract a value,
;;; possibly by side effect.
(def (apply-begin/frame self _stx e frame)
  (compile-e-each/frame self (##cdr e) frame))

(def (apply-begin% self stx)
  (apply-begin/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (apply-last-begin% self stx)
  (let ((frame (current-compile-pass-frame))
        (e (compile-ast-e* stx)))
    (compile-e-fast self (compile-ast-last (##cdr e)) frame)))

(def (apply-begin-syntax% self stx)
  (with-compile-expander-phi (fx1+ (compile-expander-phi-ref))
    (apply-begin% self stx)))

(def (apply-module% self stx)
  (let* ((e (compile-ast-e* stx))
         (tail (compile-ast-e* (##cdr e)))
         (id (##car tail))
         (ctx (syntax-local-e id))
         (ctx-stx (module-context-code ctx))
         (frame (current-compile-pass-frame))
         (has-cid? (and frame (##fx>= (##vector-length frame) 7)))
         (saved-cid (and has-cid? (##vector-ref frame 6))))
    (when has-cid?
      (##vector-set! frame 6 (expander-context-id ctx)))
    (unwind-protect
      (parameterize ((current-expander-context ctx))
        (compile-e-fast self ctx-stx frame))
      (when has-cid?
        (##vector-set! frame 6 saved-cid)))))

(def (apply-begin-annotation/frame self _stx e frame)
  (let ((tail (compile-ast-e* (##cdr e))))
    (compile-e-fast self (##car (compile-ast-e* (##cdr tail))) frame)))

(def (apply-begin-annotation% self stx)
  (apply-begin-annotation/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (apply-define-values/frame self _stx e frame)
  (let ((tail (compile-ast-e* (##cdr e))))
    (compile-e-fast self (##car (compile-ast-e* (##cdr tail))) frame)))

(def (apply-define-values% self stx)
  (apply-define-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (apply-define-syntax% self stx)
  (let* ((e (compile-ast-e* stx))
         (tail (compile-ast-e* (##cdr e)))
         (expr (##car (compile-ast-e* (##cdr tail))))
         (frame (current-compile-pass-frame)))
    (with-compile-expander-phi (fx1+ (compile-expander-phi-ref))
      (compile-e-fast self expr frame))))

(def (apply-body-lambda/frame self _stx e frame)
  (let ((tail (compile-ast-e* (##cdr e))))
    (compile-e-fast self (##car (compile-ast-e* (##cdr tail))) frame)))

(def (apply-body-lambda% self stx)
  (apply-body-lambda/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (apply-body-case-lambda/frame self _stx e frame)
  (let lp ((rest (##cdr e)))
    (cond
     ((##pair? rest)
      (let ((ce (compile-ast-e* (##car rest))))
        (compile-e-fast self (##car (compile-ast-e* (##cdr ce))) frame))
      (lp (##cdr rest)))
     ((##null? rest) (void))
     (else
      (let ((re (compile-ast-e* rest)))
        (when (##pair? re) (lp re)))))))

(def (apply-body-case-lambda% self stx)
  (apply-body-case-lambda/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (apply-body-let-values/frame self _stx e frame)
  (let* ((tail (compile-ast-e* (##cdr e)))
         (binds (##car tail))
         (body (##car (compile-ast-e* (##cdr tail)))))
    (let lp ((rest binds))
      (cond
       ((##pair? rest)
        (let ((be (compile-ast-e* (##car rest))))
          (compile-e-fast self (##car (compile-ast-e* (##cdr be))) frame))
        (lp (##cdr rest)))
       ((##null? rest) (void))
       (else
        (let ((re (compile-ast-e* rest)))
          (when (##pair? re) (lp re))))))
    (compile-e-fast self body frame)))

(def (apply-body-let-values% self stx)
  (apply-body-let-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (apply-body-last-let-values% self stx)
  (let* ((frame (current-compile-pass-frame))
         (e (compile-ast-e* stx))
         (tail (compile-ast-e* (##cdr e))))
    (compile-e-fast self (compile-ast-last (##cdr tail)) frame)))

(def (apply-body-setq/frame self _stx e frame)
  (let ((tail (compile-ast-e* (##cdr e))))
    (compile-e-fast self (##car (compile-ast-e* (##cdr tail))) frame)))

(def (apply-body-setq% self stx)
  (apply-body-setq/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (apply-operands/frame self _stx e frame)
  (compile-e-each/frame self (##cdr e) frame))

(def (apply-operands self stx)
  (apply-operands/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

;; source to source transforms
(def (xform-wrap-source stx src-stx)
  (stx-wrap-source stx (compile-ast-source src-stx)))

(def (xform-wrap-apply stx src-stx ctx)
  (compile-e ctx (xform-wrap-source stx src-stx)))

(def (xform-begin/frame self stx e frame)
  (let-values (((forms changed?) (compile-e-map/share self (##cdr e) frame)))
    (if changed?
      (xform-wrap-source (cons '%#begin forms) stx)
      stx)))

(def (xform-begin% self stx)
  (xform-begin/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (xform-begin-syntax% self stx)
  (let ((e (compile-ast-e* stx))
        (frame (current-compile-pass-frame)))
    (with-compile-expander-phi (fx1+ (compile-expander-phi-ref))
      (let-values (((forms changed?) (compile-e-map/share self (##cdr e) frame)))
        (if changed?
          (xform-wrap-source (cons '%#begin-syntax forms) stx)
          stx)))))

(def (xform-module% self stx)
  (let* ((e (compile-ast-e* stx))
         (tail (compile-ast-e* (##cdr e)))
         (id (##car tail))
         (ctx (syntax-local-e id))
         (code (module-context-code ctx))
         (frame (current-compile-pass-frame))
         (has-cid? (and frame (##fx>= (##vector-length frame) 7)))
         (saved-cid (and has-cid? (##vector-ref frame 6)))
         (code* (begin
                  (when has-cid?
                    (##vector-set! frame 6 (expander-context-id ctx)))
                  (unwind-protect
                    (parameterize ((current-expander-context ctx))
                      (compile-e-fast self code frame))
                    (when has-cid?
                      (##vector-set! frame 6 saved-cid))))))
    (set! (module-context-code ctx) code*)
    (xform-wrap-source ['%#module id code*] stx)))

(def (xform-define-values/frame self stx e frame)
  (let* ((tail (compile-ast-e* (##cdr e)))
         (hd (##car tail))
         (expr (##car (compile-ast-e* (##cdr tail))))
         (expr* (compile-e-fast self expr frame)))
    (if (##eq? expr* expr)
      stx
      (xform-wrap-source ['%#define-values hd expr*] stx))))

(def (xform-define-values% self stx)
  (xform-define-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (xform-define-syntax% self stx)
  (let* ((e (compile-ast-e* stx))
         (tail (compile-ast-e* (##cdr e)))
         (id (##car tail))
         (expr (##car (compile-ast-e* (##cdr tail))))
         (frame (current-compile-pass-frame)))
    (with-compile-expander-phi (fx1+ (compile-expander-phi-ref))
      (let ((expr* (compile-e-fast self expr frame)))
        (if (##eq? expr* expr)
          stx
          (xform-wrap-source ['%#define-syntax id expr*] stx))))))

(def (xform-begin-annotation/frame self stx e frame)
  (let* ((tail (compile-ast-e* (##cdr e)))
         (ann (##car tail))
         (expr (##car (compile-ast-e* (##cdr tail))))
         (expr* (compile-e-fast self expr frame)))
    (if (##eq? expr* expr)
      stx
      (xform-wrap-source ['%#begin-annotation ann expr*] stx))))

(def (xform-begin-annotation% self stx)
  (xform-begin-annotation/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (xform-lambda/frame self stx e frame)
  (let* ((tail (compile-ast-e* (##cdr e)))
         (hd (##car tail))
         (body (##cdr tail))
         (stk (and frame (##vector-ref frame 4)))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env))))
    (with-compile-local-env/stk stk (xform-let-locals-push!/stk hd cur-le stk)
      (let-values (((body* changed?) (compile-e-map/share self body frame)))
        (if changed?
          (xform-wrap-source (cons* '%#lambda hd body*) stx)
          stx)))))

(def (xform-lambda% self stx)
  (xform-lambda/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (xform-case-lambda/frame self stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env)))
         (clauses (##cdr e)))
    (let lp ((rest clauses) (acc '()) (changed? #f))
      (cond
       ((##pair? rest)
        (let* ((cl (##car rest))
               (ce (compile-ast-e* cl))
               (hd (##car ce))
               (body (##cdr ce)))
          (let-values (((body* c?)
                        (with-compile-local-env/stk stk (xform-let-locals-push!/stk hd cur-le stk)
                          (compile-e-map/share self body frame))))
            (lp (##cdr rest)
                (cons (if c? (cons hd body*) cl) acc)
                (or changed? c?)))))
       ((##null? rest)
        (if changed?
          (xform-wrap-source (cons '%#case-lambda (reverse acc)) stx)
          stx))
       (else
        (let ((re (compile-ast-e* rest)))
          (if (##pair? re)
            (lp re acc changed?)
            (if changed?
              (xform-wrap-source (cons '%#case-lambda (reverse acc)) stx)
              stx))))))))

(def (xform-case-lambda% self stx)
  (xform-case-lambda/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (xform-let-binds/share self binds frame)
  (declare (not safe))
  (let scan ((cur binds) (idx 0))
    (cond
     ((##pair? cur)
      (let* ((b (##car cur))
             (be (compile-ast-e* b))
             (hd (##car be))
             (expr (##car (compile-ast-e* (##cdr be))))
             (expr* (compile-e-fast self expr frame)))
        (if (##eq? expr* expr)
          (scan (##cdr cur) (##fx+ idx 1))
          (let ((first-b* (list hd expr*))
                (rest* (let lp ((r (##cdr cur)) (acc '()))
                         (cond
                          ((##pair? r)
                           (let* ((rb (##car r))
                                  (rbe (compile-ast-e* rb))
                                  (rhd (##car rbe))
                                  (rexpr (##car (compile-ast-e* (##cdr rbe))))
                                  (rexpr* (compile-e-fast self rexpr frame)))
                             (lp (##cdr r)
                                 (##cons (if (##eq? rexpr* rexpr) rb (list rhd rexpr*)) acc))))
                          ((##null? r) (reverse acc))
                          (else
                           (let ((re (compile-ast-e* r)))
                             (if (##pair? re) (lp re acc) (reverse acc))))))))
            (let copy ((p binds) (i 0) (racc '()))
              (if (##fx< i idx)
                (let ((pe (if (##pair? p) p (compile-ast-e* p))))
                  (copy (##cdr pe) (##fx+ i 1) (##cons (##car pe) racc)))
                (values (foldl ##cons (##cons first-b* rest*) racc) #t)))))))
     ((##null? cur)
      (values binds #f))
     (else
      (let ((e (compile-ast-e* cur)))
        (if (##pair? e)
          (scan e idx)
          (values binds #f)))))))

(def (xform-let-values/frame self stx e frame)
  (let* ((form (##car e))
         (tail (compile-ast-e* (##cdr e)))
         (binds (##car tail))
         (body (##cdr tail))
         (stk (and frame (##vector-ref frame 4)))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env))))
    (let-values (((binds* binds-changed?) (xform-let-binds/share self binds frame)))
      (with-compile-local-env/stk stk (xform-let-locals-binds/stk binds cur-le stk)
        (let-values (((body* body-changed?) (compile-e-map/share self body frame)))
          (if (or binds-changed? body-changed?)
            (let ((b-out (if (or (##pair? binds*) (##null? binds*)) binds* (compile-ast-e* binds*)))
                  (bd-out (if (or (##pair? body*) (##null? body*)) body* (compile-ast-e* body*))))
              (xform-wrap-source (cons* form b-out bd-out) stx))
            stx))))))

(def (xform-let-values% self stx)
  (xform-let-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (xform-letrec-values/frame self stx e frame)
  (let* ((form (##car e))
         (tail (compile-ast-e* (##cdr e)))
         (binds (##car tail))
         (body (##cdr tail))
         (stk (and frame (##vector-ref frame 4)))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env))))
    (with-compile-local-env/stk stk (xform-let-locals-binds/stk binds cur-le stk)
      (let-values (((binds* binds-changed?) (xform-let-binds/share self binds frame)))
        (let-values (((body* body-changed?) (compile-e-map/share self body frame)))
          (if (or binds-changed? body-changed?)
            (let ((b-out (if (or (##pair? binds*) (##null? binds*)) binds* (compile-ast-e* binds*)))
                  (bd-out (if (or (##pair? body*) (##null? body*)) body* (compile-ast-e* body*))))
              (xform-wrap-source (cons* form b-out bd-out) stx))
            stx))))))

(def (xform-letrec-values% self stx)
  (xform-letrec-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (xform-let-locals-push!/stk node locals stk)
  (declare (not safe))
  (cond
   ((##symbol? node)
    (cons (identifier-symbol/stk node stk) locals))
   ((##pair? node)
    (let lp ((rest node) (acc locals))
      (cond
       ((##pair? rest)
        (lp (##cdr rest) (xform-let-locals-push!/stk (##car rest) acc stk)))
       ((##null? rest) acc)
       (else
        (xform-let-locals-push!/stk rest acc stk)))))
   ((##structure? node)
    (let ((tid (##type-id (##structure-type node))))
      (cond
       ((or (##eq? tid 'gx#syntax-quote::t)
            (##eq? tid 'gerbil#AST::t))
        (let ((inner (&AST-e node)))
          (cond
           ((##symbol? inner)
            (cons (identifier-symbol/stk node stk) locals))
           ((##pair? inner)
            (xform-let-locals-push!/stk inner locals stk))
           (else locals))))
       ((identifier? node)
        (cons (identifier-symbol/stk node stk) locals))
       ((stx-pair? node)
        (xform-let-locals-push!/stk (stx-e node) locals stk))
       (else locals))))
   (else locals)))

(def (xform-let-locals-binds/stk binds locals stk)
  (declare (not safe))
  (let lp ((rest binds) (acc locals))
    (cond
     ((##pair? rest)
      (let ((be (compile-ast-e* (##car rest))))
        (lp (##cdr rest)
            (if (##pair? be)
              (xform-let-locals-push!/stk (##car be) acc stk)
              acc))))
     ((##null? rest) acc)
     (else
      (let ((e (compile-ast-e* rest)))
        (if (##pair? e) (lp e acc) acc))))))

(def (xform-let-locals-push! node locals)
  (xform-let-locals-push!/stk node locals (current-compile-context-stack)))

(def (xform-let-locals bindings)
  (let* ((stk (current-compile-context-stack))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env))))
    (xform-let-locals-push!/stk bindings cur-le stk)))

(def (xform-operands/frame self stx e frame)
  (let-values (((rands* changed?) (compile-e-map/share self (##cdr e) frame)))
    (if changed?
      (xform-wrap-source (cons (##car e) rands*) stx)
      stx)))

(def (xform-operands self stx)
  (xform-operands/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def xform-call% xform-operands)

(def (xform-setq/frame self stx e frame)
  (let* ((tail (compile-ast-e* (##cdr e)))
         (id (##car tail))
         (expr (##car (compile-ast-e* (##cdr tail))))
         (expr* (compile-e-fast self expr frame)))
    (if (##eq? expr* expr)
      stx
      (xform-wrap-source ['%#set! id expr*] stx))))

(def (xform-setq% self stx)
  (xform-setq/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

;; Register built-in 4-arg `(self stx e frame)` handlers in lock-free CAS registry.
(register-compile-frame-handler! apply-operands apply-operands/frame)
(register-compile-frame-handler! apply-begin-annotation% apply-begin-annotation/frame)
(register-compile-frame-handler! xform-operands xform-operands/frame)
(register-compile-frame-handler! xform-begin-annotation% xform-begin-annotation/frame)
(register-compile-frame-handler! xform-let-values% xform-let-values/frame)
(register-compile-frame-handler! apply-begin% apply-begin/frame)
(register-compile-frame-handler! xform-begin% xform-begin/frame)
(register-compile-frame-handler! apply-body-lambda% apply-body-lambda/frame)
(register-compile-frame-handler! apply-body-case-lambda% apply-body-case-lambda/frame)
(register-compile-frame-handler! apply-body-let-values% apply-body-let-values/frame)
(register-compile-frame-handler! apply-define-values% apply-define-values/frame)
(register-compile-frame-handler! apply-body-setq% apply-body-setq/frame)
(register-compile-frame-handler! xform-lambda% xform-lambda/frame)
(register-compile-frame-handler! xform-case-lambda% xform-case-lambda/frame)
(register-compile-frame-handler! xform-letrec-values% xform-letrec-values/frame)
(register-compile-frame-handler! xform-define-values% xform-define-values/frame)
(register-compile-frame-handler! xform-setq% xform-setq/frame)
