;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Shared Host implementation utilities
(import :std/error
        :std/string/utf8)
(export defer-reaction
        with-first-error
        defdelegate
        positive-finite-real?
        check-host-text!)

;; Receive selects a reaction; its caller runs it outside the receive-timeout
;; handler, so a Timeout raised by the reaction remains an operational failure.
(defrule (defer-reaction pattern body ...)
  (pattern (lambda () body ...)))

;; Attempt every cleanup, retaining the first error. The caller chooses when to
;; report it, after publishing any completion state or retiring owned resources.
(defrule (with-first-error (attempt failed? failure) body ...)
  (let ((failed? #f) (failure #f))
    (def (attempt (proc : :procedure))
      => :void
      (with-catch
       (lambda (error)
         (unless failed?
           (set! failed? #t)
           (set! failure error)))
       proc)
      (void))
    body ...))

;; Generate typed forwarding procedures, leaving interface registration and
;; methods that wrap return values explicit at the call site.
(defsyntax (defdelegate stx)
  (syntax-case stx ()
    ((_ (self : klass) receiver prefix (method ((arg type ...) ...) result) ...)
     (with-syntax (((name ...)
                    (map (lambda (method) (stx-identifier #'prefix #'prefix "-" method))
                         (syntax->list #'(method ...))))
                   ((call ...)
                    (map (lambda (method) (stx-identifier #'receiver #'receiver "." method))
                         (syntax->list #'(method ...)))))
       #'(begin
           (def (name (self : klass) (arg type ...) ...)
             => result
             (call arg ...)) ...)))))

(defrule (positive-finite-real? expr)
  (let (value expr)
    (and (real? value) (finite? value) (> value 0))))

;; Return the encoded length for callers enforcing an aggregate byte budget.
(def (check-host-text! (value   : :string)
                       (maximum : :fixnum)
                       (where   : :t)
                       (label   : :string))
  => :fixnum
  (let (size (string-utf8-length value))
    (unless (and (fx> size 0) (fx<= size maximum))
      (raise-bad-argument where label value size maximum))
    size))
