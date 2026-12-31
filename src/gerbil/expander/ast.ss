;;; -*- Gerbil -*-
;;; © vyzo
;;; syntax and ASTs
prelude: "../core"
package: gerbil/expander
namespace: #f

(export #t)
(import "../runtime/gambit" "../runtime/util" "../runtime/mop" "../runtime/error" "../runtime/system")

(declare (not safe))

;;; ASTs
(defstruct AST (e source)
  name: syntax
  print: (e))

(define (__AST-e stx)
  (if (AST? stx)
    (&AST-e stx)
    stx))

;; Follow the source chain of generated syntax. Gambit's ##locat? accepts
;; any vector, so only consider vectors reached through a source field.
(define (AST-locat stx)
  (and (AST? stx)
       (__AST-source (&AST-source stx))))

(define (__AST-source stx)
  (let lp ((src stx))
    (cond
     ((AST? src)
      (lp (&AST-source src)))
     ((##locat? src) src)
     (else #f))))

(def (__AST->datum stx)
  (cond
   ((AST? stx)
    (__AST->datum (__AST-e stx)))
   ((pair? stx)
    (cons (__AST->datum (car stx))
          (__AST->datum (cdr stx))))
   ((vector? stx)
    (vector-map __AST->datum stx))
   ((box? stx)
    (box (__AST->datum (unbox stx))))
   (else stx)))

(def (get-readenv port)
  (##make-readenv port
                  (current-readtable)
                  __wrap-syntax
                  __unwrap-syntax
                  #f '() #f))

(def (read-syntax (in (current-input-port)))
  (let (e (##read-datum-or-eof (get-readenv in)))
    (if (eof-object? (__AST-e e))
      (__AST-e e)
      e)))

(def (read-syntax-from-normalized-file path)
  (or (__read-interface-file path)
      (let (r (##read-all-as-a-begin-expr-from-path
                path
                (current-readtable)
                __wrap-syntax
                __unwrap-syntax))
        (if (vector? r)
          (cdr (__AST-e (vector-ref r 1)))
          (error (err-code->string r) path)))))

(def (read-syntax-from-file path)
  (read-syntax-from-normalized-file (path-normalize path)))

;; The compiler writes .ssi files with a small part of the syntax, and loading a library
;; reads megabytes of them. In js, the host can read them much faster than the reader.
;; This returns the same as the reader, but without source locations, or #f to use the reader.
(cond-expand
  (,(compilation-target? C)
   (defrule (__read-interface-file path) #f))
  (,(compilation-target? js)
   (include "js/ast.ss"))
  (else
   (syntax-error "unsupported compilation target")))

(def (__wrap-syntax re e)
  (if (eof-object? e) e
      (make-AST e (##readenv->locat re))))

(def (__unwrap-syntax re e)
  (__AST-e e))

(def (__pp-syntax stx)
  (pp (__AST->datum stx) (current-output-port)))

(def source-location?
  ##locat?)

(def (source-location-path? obj)
  (and (source-location? obj)
       (string? (##locat-container obj))))

(def (source-location-path obj)
  (and (##locat? obj)
       (##container->path (##locat-container obj))))

(defclass (SyntaxError Exception StackTrace)
  (message irritants where context phi marks)
  final: #t)

(defmethod {display-exception SyntaxError}
  (lambda (self port)
    (def (location)
      (def (from-irritants)
        (let lp ((rest self.irritants))
          (match rest
            ([hd . rest]
             (or (__AST-source hd)
                 (lp rest)))
            (else #f))))

      (def (from-context)
        (let lp ((rest self.where))
          (match rest
            ([hd . rest]
             (match hd
               (['@ loc]
                (or (__AST-source loc)
                    (lp rest)))
               (else (lp rest))))
            (else #f))))

      (or (from-irritants) (from-context)))

    (parameterize ((current-output-port port))
      (newline)
      (display        "*** ERROR IN ")
      (cond
       ((location)
        => (lambda (loc)
             (##display-locat loc #t port)))
       (else (display "?")))
      (newline)
      (displayln        "--- Syntax Error: " self.message)
      (cond
       (self.where
        => (lambda (where)
             (displayln "--- Context: ")
             (let lp ((rest where))
               (match rest
                 ([hd . rest]
                  (match hd
                    (['@ ctx]
                     (cond
                      ((__AST-source ctx)
                       => (lambda (loc)
                            (display " at ")
                            (##display-locat loc #t port)
                            (newline)
                            (lp rest)))
                      ((AST? ctx)
                       (display " at ")
                       (__pp-syntax ctx)
                       (lp rest))
                      (else (lp rest))))
                    (else
                     (displayln " at " hd)
                     (lp rest))))
                 (else (void)))))))
      (match self.irritants
        ([stx . rest]
         (display     "... form:   ")
         (__pp-syntax stx)
         (for-each
           (lambda (detail)
             (display "... detail: ")
             (write (__AST->datum detail))
             (cond
              ((__AST-source detail)
               => (lambda (loc)
                    (display " at ")
                    (##display-locat loc #t port))))
             (newline))
           rest))
        (else (void)))
      (when __DEBUG
        (alet (cont self.continuation)
          (display "--- continuation backtrace:")
          (newline)
          (display-continuation-backtrace cont))))))

(seal-class! SyntaxError::t)

;; expander hook
(def (make-syntax-error message irritants where context marks phi)
  (SyntaxError message: message
               irritants: irritants
               where: where
               context: context
               marks: marks
               phi: phi))

(def syntax-error? SyntaxError?)
