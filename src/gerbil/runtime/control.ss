;;; -*- Gerbil -*-
;;; © vyzo
;;; Gambit control primitives
prelude: "../core"
package: gerbil/runtime
namespace: #f

(import "gambit" "util" "table")
(export #t)

(def {R} (make-promise (thunk : (Fn () R)))
  => (:- (Promise R))
  (##make-delay-promise thunk))

(def {R} (make-atomic-promise (thunk : (Fn () R)))
  => (:- (Promise R))
  (let ((mx (make-mutex 'promise))
        (inner (make-promise thunk)))
    (make-promise
     (lambda ()
       (let (once (vector 0))
         (dynamic-wind
             (lambda ()
               (declare (not interrupts-enabled))
               (unless (##fx= (##vector-cas! once 0 1 0) 0)
                 (error "Cannot reenter atomic block"))
               (mutex-lock! mx))
             (cut ##force-out-of-line inner)
             (cut mutex-unlock! mx)))))))

(def* {R} call-with-parameters
  (((thunk : (Fn () R)))
   => R
   (thunk))
  (((thunk : (Fn () R)) param val)
   => (:- R)
   (##parameterize1 param val thunk))
  (((thunk : (Fn () R)) param val . rest)
   => R
   (call-with-parameters
    (cut apply call-with-parameters thunk rest)
    param val)))

(def {R} (with-unwind-protect (K : (Fn () R))
                              (fini : (Fn () :t)))
  => R
  (let (once (vector 0))
    (dynamic-wind
        (lambda ()
          (declare (not interrupts-enabled))
          (unless (##fx= (##vector-cas! once 0 1 0) 0)
            (error "Cannot re-enter unwind protected block")))
        K fini)))

;; same as unwind-protect but it does not protect against
;; continuation escapes, only raised exceptions.
;; use with care, you must be certain that K does not escape.
;; Cleanup runs at most once; a cleanup exception supersedes a body exception.
(def {R} (with-unwind-protect! (K : (Fn () R))
                               (fini : (Fn () :t)))
  => (:- R)
  (let (unwinding #f)
    (let (E (current-exception-handler))
      ;; The handler forwards to E. If E resumes the body, K still
      ;; supplies the result of the protected extent.
      (with-exception-handler
       (lambda (e)
         ;; Forward under E as well, so its exceptions cannot reenter us.
         (##with-exception-handler E
           (lambda ()
             (unless unwinding
               (set! unwinding #t)
               (fini))
             (E e))))
       (lambda ()
         (let (result (K))
           (unless unwinding
             (set! unwinding #t)
             (fini))
           result))))))

;; kwt: #f or a vector as a perfect hash-table for expected keywords
(def (keyword-dispatch kwt K . all-args)
  (def table (or kwt '#())
    : :vector)
  (unless (procedure? K)
    (error "keyword-dispatch: expected procedure" K))
  (let (keys (make-symbolic-table #f 0))
    (let lp ((rest all-args) (args #f) (tail #f))
      (match rest
        ([hd . hd-rest]
         (cond
          ((keyword? hd)
           (match hd-rest
             ([val . rest]
              (when kwt
                (let (n (vector-length table))
                  (unless (and (positive? n)
                               (let (pos (modulo (keyword-hash hd) n))
                                 (eq? hd (vector-ref table pos))))
                    (error "Unexpected keyword argument" K hd))))
              (unless (eq? (symbolic-table-ref keys hd absent-value)
                           absent-value)
                (error "Duplicate keyword argument" K hd))
              (symbolic-table-set! keys hd val)
              (lp rest args tail))))
          ((eq? hd #!key)               ; keyword escape
           (match hd-rest
             ([val . rest]
              (if args
                (begin
                  (##set-cdr! tail hd-rest)
                  (lp rest args hd-rest))
                (lp rest hd-rest hd-rest)))))
          ((eq? hd #!rest)              ; end keyword processing
           (if args
             (begin
               (##set-cdr! tail hd-rest)
               (##apply K (cons keys args)))
             (##apply K (cons keys hd-rest))))
          (else                         ; plain argument
           (if args
             (begin
               (##set-cdr! tail rest)
               (lp hd-rest args rest))
             (lp hd-rest rest rest)))))
        (else
         (if args
           (begin
             (##set-cdr! tail [])
             (##apply K (cons keys args)))
           (K keys)))))))

(def (keyword-rest kwt . drop)
  (let (rest [])
    (raw-table-for-each
     kwt
     (lambda (k v)
       (unless (memq k drop)
         (set! rest (cons* k v rest)))))
    rest))
