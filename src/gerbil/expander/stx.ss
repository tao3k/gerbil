;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil.expander syntax objects
prelude: "../core"
package: gerbil/expander
namespace: gx

(import "common")
(export #t)

(declare (not safe))

;; ASTs -- syntactic context
(defstruct (identifier-wrap AST) (marks)
  name:  syntax
  final: #t
  print: ())
(defstruct (syntax-wrap AST) (mark)
  name:  syntax
  final: #t
  print: ())
(defstruct (syntax-quote AST) (context marks)
  name:  syntax
  final: #t
  print: ())

;; primitive operations
(def (identifier? stx)
  (symbol? (stx-e stx)))

(def (identifier-quote? stx)
  (and (syntax-quote? stx)
       (symbol? (&AST-e stx))))

(def (sealed-syntax? stx)
  (cond
   ((syntax-quote? stx) #t)
   ((syntax-wrap? stx)
    (sealed-syntax? (&AST-e stx)))
   (else #f)))

(def (sealed-syntax-unwrap stx)
  (cond
   ((syntax-quote? stx) stx)
   ((syntax-wrap? stx)
    (sealed-syntax-unwrap (&AST-e stx)))
   (else #f)))

(def +stx-not-pair+ (##vector 'stx-not-pair))

;; Extract the car of a syntax pair without allocating a cons cell or wrapping
;; the discarded cdr. Returns `default` when `stx` is not a syntax pair, using a
;; private sentinel so `(#f ...)` is never misclassified as a non-pair, and
;; preserves `syntax-quote` mark sealing inside `syntax-wrap`s.
(def (stx-pair-car stx (default +stx-not-pair+))
  (cond
   ((pair? stx)
    (car stx))
   ((##structure? stx)
    (case (##type-id (##structure-type stx))
      ((gerbil#AST::t gx#syntax-quote::t)
       (let ((e (&AST-e stx)))
         (if (pair? e) (car e) default)))
      ((gx#identifier-wrap::t)
       default)
      ((gx#syntax-wrap::t)
       (let ((e (&AST-e stx))
             (wm (&syntax-wrap-mark stx)))
         (if (pair? e)
           (stx-wrap-outer (car e) wm)
           (let lp ((e e)
                    (marks (if (pair? wm) (apply-marks-outer wm '()) [wm])))
             (cond
              ((pair? e)
               (if (null? marks)
                 (car e)
                 (stx-wrap (car e) marks)))
              ((##structure? e)
               (case (##type-id (##structure-type e))
                 ((gx#syntax-wrap::t)
                  (let ((iwm (&syntax-wrap-mark e)))
                    (lp (&AST-e e)
                        (if (pair? iwm)
                          (apply-marks-outer iwm marks)
                          (apply-mark iwm marks)))))
                 ((gx#syntax-quote::t)
                  (let ((inner (&AST-e e)))
                    (if (pair? inner) (car inner) default)))
                 ((gx#identifier-wrap::t)
                  default)
                 ((gerbil#AST::t)
                  (lp (&AST-e e) marks))
                 (else
                  (if (AST? e) (lp (&AST-e e) marks) default))))
              (else default))))))
      (else
       (if (AST? stx)
         (let ((e (&AST-e stx)))
           (if (pair? e) (car e) default))
         default))))
   (else default)))

;; Pure predicate for self-quoting datums and empty lists whose hygiene,
;; `stx-e`, `syntax-e`, `stx-unwrap`, `stx-source`, `sealed-syntax?`, and
;; `identifier?` semantics are strictly invariant under mark application
;; (`inv_MarkInvariantDatumZeroAllocExactOracle`).
(def (stx-mark-invariant-datum? x)
  (or (null? x)
      (boolean? x)
      (number? x)
      (char? x)
      (string? x)
      (keyword? x)
      (u8vector? x)))

;; Extract the cdr of a syntax pair without allocating a cons cell or wrapping
;; the discarded car. Mirrors `stx-pair-car` (`inv_PeeledSpineTraversalMatchesSyntaxEOracle`).
(def (stx-pair-cdr stx (default +stx-not-pair+))
  (cond
   ((pair? stx)
    (cdr stx))
   ((##structure? stx)
    (case (##type-id (##structure-type stx))
      ((gerbil#AST::t gx#syntax-quote::t)
       (let ((e (&AST-e stx)))
         (if (pair? e) (cdr e) default)))
      ((gx#identifier-wrap::t)
       default)
      ((gx#syntax-wrap::t)
       (let ((e (&AST-e stx))
             (wm (&syntax-wrap-mark stx)))
         (if (pair? e)
           (stx-wrap-outer (cdr e) wm)
           (let lp ((e e)
                    (marks (if (pair? wm) (apply-marks-outer wm '()) [wm])))
             (cond
              ((pair? e)
               (if (null? marks)
                 (cdr e)
                 (stx-wrap (cdr e) marks)))
              ((##structure? e)
               (case (##type-id (##structure-type e))
                 ((gx#syntax-wrap::t)
                  (let ((iwm (&syntax-wrap-mark e)))
                    (lp (&AST-e e)
                        (if (pair? iwm)
                          (apply-marks-outer iwm marks)
                          (apply-mark iwm marks)))))
                 ((gx#syntax-quote::t)
                  (let ((inner (&AST-e e)))
                    (if (pair? inner) (cdr inner) default)))
                 ((gx#identifier-wrap::t)
                  default)
                 ((gerbil#AST::t)
                  (lp (&AST-e e) marks))
                 (else
                  (if (AST? e) (lp (&AST-e e) marks) default))))
              (else default))))))
      (else
       (if (AST? stx)
         (let ((e (&AST-e stx)))
           (if (pair? e) (cdr e) default))
         default))))
   (else default)))

(def (syntax-e stx)
  (if (##structure? stx)
    (case (##type-id (##structure-type stx))
      ((gx#syntax-wrap::t)
       (let ((e (&AST-e stx))
             (wm (&syntax-wrap-mark stx)))
         (cond
          ((pair? e)
           (cons (stx-wrap-outer (car e) wm)
                 (stx-wrap-outer (cdr e) wm)))
          ((##structure? e)
           (let lp ((e e)
                    (marks (if (pair? wm) (apply-marks-outer wm '()) [wm])))
             (cond
              ((##structure? e)
               (case (##type-id (##structure-type e))
                 ((gx#syntax-wrap::t)
                  (let ((iwm (&syntax-wrap-mark e)))
                    (lp (&AST-e e)
                        (if (pair? iwm)
                          (apply-marks-outer iwm marks)
                          (apply-mark iwm marks)))))
                 ((gx#syntax-quote::t gx#identifier-wrap::t)
                  (&AST-e e))
                 ((gerbil#AST::t)
                  (lp (&AST-e e) marks))
                 (else
                  (if (AST? e) (lp (&AST-e e) marks) e))))
              ((null? marks) e)
              ((pair? e)
               (let ((owm (marks-inner->outer marks)))
                 (cons (stx-wrap-outer (car e) owm)
                       (stx-wrap-outer (cdr e) owm))))
              ((vector? e)
               (let ((owm (marks-inner->outer marks)))
                 (vector-map (lambda (x) (stx-wrap-outer x owm)) e)))
              ((box? e)
               (box (stx-wrap-outer (unbox e) (marks-inner->outer marks))))
              (else e))))
          ((vector? e)
           (vector-map (lambda (x) (stx-wrap-outer x wm)) e))
          ((box? e)
           (box (stx-wrap-outer (unbox e) wm)))
          (else e))))
      ((gerbil#AST::t gx#identifier-wrap::t gx#syntax-quote::t)
       (&AST-e stx))
      (else
       (if (AST? stx) (&AST-e stx) stx)))
    stx))

(def (syntax->datum stx)
  (cond
   ((##structure? stx)
    (case (##type-id (##structure-type stx))
      ((gerbil#AST::t gx#syntax-wrap::t gx#identifier-wrap::t gx#syntax-quote::t)
       (syntax->datum (&AST-e stx)))
      (else
       (if (AST? stx) (syntax->datum (&AST-e stx)) stx))))
   ((pair? stx)
    (cons
     (syntax->datum (car stx))
     (syntax->datum (cdr stx))))
   ((vector? stx)
    (vector-map syntax->datum stx))
   ((box? stx)
    (box (syntax->datum (unbox stx))))
   (else stx)))

(def (datum->syntax stx datum (src #f) (quote? #t))
  (def (wrap-datum e marks)
    (wrap-inner e (cut make-identifier-wrap <> src marks)))

  (def (wrap-quote e ctx marks)
    (wrap-inner e (cut make-syntax-quote <> src ctx marks)))

  (def (wrap-inner e wrap-e)
    (let recur ((e e))
      (cond
       ((symbol? e)
        (wrap-e e))
       ((pair? e)
        (cons (recur (car e))
              (recur (cdr e))))
       ((vector? e)
        (vector-map recur e))
       ((box? e)
        (box (recur (unbox e))))
       (else e))))

  (def (wrap-outer e)
    (if (AST? e) e
        (make-AST e src)))

  (cond
   ((AST? datum) datum)
   ((not stx)
    (make-AST datum src))
   ((identifier? stx)
    (let (stx (stx-unwrap stx))
      (wrap-outer
       (if (syntax-quote? stx)
         (if quote?
           (wrap-quote datum (&syntax-quote-context stx) (&syntax-quote-marks stx))
           (wrap-datum datum (&syntax-quote-marks stx)))
         (wrap-datum datum (&identifier-wrap-marks stx))))))
   (else
    (error "Bad template syntax; expected identifier" stx))))

;; marks — flattened depth-1 multi-mark `syntax-wrap` algebra
;; (`inv_FlattenedWrapDepthAtMostOne`, `inv_FlattenedMarksEqualOracle`,
;; `inv_NoAdjacentDuplicateMarks`).
;; `syntax-wrap-mark` holds either a single mark `m` or a canonical non-empty
;; outermost-first mark list `(m_outer ... m_inner)` of length >= 2 with no
;; adjacent equal marks.
(def (apply-marks-outer ms acc)
  (let lp ((rest ms) (acc acc))
    (if (pair? rest)
      (lp (cdr rest) (apply-mark (car rest) acc))
      acc)))

(def (marks-inner->outer marks)
  (if (null? (cdr marks))
    (car marks)
    (reverse marks)))

(def (compose-outer-marks outer-ms inner-wm)
  (let ((init (if (pair? inner-wm) inner-wm (cons inner-wm '()))))
    (let recur ((rest outer-ms))
      (if (null? rest)
        init
        (apply-mark (car rest) (recur (cdr rest)))))))

(def (stx-wrap-outer stx outer-wm)
  (if (not (pair? outer-wm))
    (stx-apply-mark stx outer-wm)
    (if (##structure? stx)
      (case (##type-id (##structure-type stx))
        ((gx#syntax-quote::t) stx)
        ((gx#syntax-wrap::t)
         (let ((merged (compose-outer-marks outer-wm (&syntax-wrap-mark stx))))
           (cond
            ((null? merged) (&AST-e stx))
            ((null? (cdr merged))
             (make-syntax-wrap (&AST-e stx) (&AST-source stx) (car merged)))
            (else
             (make-syntax-wrap (&AST-e stx) (&AST-source stx) merged)))))
        ((gerbil#AST::t)
         (if (stx-mark-invariant-datum? (&AST-e stx))
           stx
           (make-syntax-wrap stx (&AST-source stx) outer-wm)))
        ((gx#identifier-wrap::t)
         (make-syntax-wrap stx (&AST-source stx) outer-wm))
        (else
         (make-syntax-wrap stx (and (AST? stx) (&AST-source stx)) outer-wm)))
      (if (stx-mark-invariant-datum? stx)
        stx
        (make-syntax-wrap stx #f outer-wm)))))

(def (stx-unwrap stx (marks []))
  (if (and (null? marks)
           (##structure? stx)
           (eq? (##type-id (##structure-type stx)) 'gx#syntax-wrap::t))
    (let ((e (&AST-e stx))
          (wm (&syntax-wrap-mark stx)))
      (cond
       ((symbol? e)
        (make-identifier-wrap e (&AST-source stx)
                              (if (pair? wm) wm (cons wm '()))))
       ((pair? e)
        (cons (stx-wrap-outer (car e) wm)
              (stx-wrap-outer (cdr e) wm)))
       (else
        (stx-unwrap-loop e
                         (if (pair? wm) (apply-marks-outer wm '()) [wm])
                         (&AST-source stx)))))
    (stx-unwrap-loop stx marks (stx-source stx))))

(def (stx-unwrap-loop stx marks src)
  (let lp ((e stx) (marks marks) (src src))
    (cond
     ((##structure? e)
      (case (##type-id (##structure-type e))
        ((gx#syntax-wrap::t)
         (let ((wm (&syntax-wrap-mark e)))
           (lp (&AST-e e)
               (if (pair? wm)
                 (apply-marks-outer wm marks)
                 (apply-mark wm marks))
               (&AST-source e))))
        ((gx#identifier-wrap::t)
         (if (null? marks) e
             (make-identifier-wrap
              (&AST-e e)
              (&AST-source e)
              (foldl apply-mark (&identifier-wrap-marks e) marks))))
        ((gx#syntax-quote::t) e)
        ((gerbil#AST::t)
         (lp (&AST-e e) marks (&AST-source e)))
        (else
         (if (AST? e)
           (lp (&AST-e e) marks (&AST-source e))
           e))))
     ((symbol? e)
      (make-identifier-wrap
       e src
       (if (or (null? marks) (null? (cdr marks))) marks (reverse marks))))
     ((null? marks) e)
     ((pair? e)
      (let ((owm (marks-inner->outer marks)))
        (cons (stx-wrap-outer (car e) owm)
              (stx-wrap-outer (cdr e) owm))))
     ((vector? e)
      (let ((owm (marks-inner->outer marks)))
        (vector-map (lambda (x) (stx-wrap-outer x owm)) e)))
     ((box? e)
      (box (stx-wrap-outer (unbox e) (marks-inner->outer marks))))
     (else e))))

(def (stx-wrap stx marks)
  (if (null? marks)
    stx
    (if (null? (cdr marks))
      (stx-apply-mark stx (car marks))
      (let ((outer (let lp ((rest marks) (acc '()))
                     (if (pair? rest)
                       (lp (cdr rest) (apply-mark (car rest) acc))
                       acc))))
        (cond
         ((null? outer) stx)
         ((null? (cdr outer)) (stx-apply-mark stx (car outer)))
         (else (stx-wrap-outer stx outer)))))))

(def (stx-rewrap stx marks)
  (if (null? marks)
    stx
    (if (null? (cdr marks))
      (stx-apply-mark stx (car marks))
      (let ((outer (let recur ((rest marks))
                     (if (null? rest)
                       '()
                       (apply-mark (car rest) (recur (cdr rest)))))))
        (cond
         ((null? outer) stx)
         ((null? (cdr outer)) (stx-apply-mark stx (car outer)))
         (else (stx-wrap-outer stx outer)))))))

(def (stx-apply-mark stx mark)
  (if (##structure? stx)
    (case (##type-id (##structure-type stx))
      ((gx#syntax-quote::t) stx)
      ((gx#syntax-wrap::t)
       (let ((wm (&syntax-wrap-mark stx)))
         (if (pair? wm)
           (if (eq? mark (car wm))
             (let ((rest (cdr wm)))
               (if (null? (cdr rest))
                 (make-syntax-wrap (&AST-e stx) (&AST-source stx) (car rest))
                 (make-syntax-wrap (&AST-e stx) (&AST-source stx) rest)))
             (make-syntax-wrap (&AST-e stx) (&AST-source stx) (cons mark wm)))
           (if (eq? mark wm)
             (&AST-e stx)
             (make-syntax-wrap (&AST-e stx) (&AST-source stx) (cons mark (cons wm '())))))))
      ((gerbil#AST::t)
       (if (stx-mark-invariant-datum? (&AST-e stx))
         stx
         (make-syntax-wrap stx (&AST-source stx) mark)))
      ((gx#identifier-wrap::t)
       (make-syntax-wrap stx (&AST-source stx) mark))
      (else
       (make-syntax-wrap stx (and (AST? stx) (&AST-source stx)) mark)))
    (if (stx-mark-invariant-datum? stx)
      stx
      (make-syntax-wrap stx #f mark))))

(def (apply-mark mark marks)
  (if (and (pair? marks) (eq? mark (car marks)))
    (cdr marks)
    (cons mark marks)))

;; utilities
(def (stx-e stx)
  (let lp ((e stx))
    (if (##structure? e)
      (case (##type-id (##structure-type e))
        ((gx#syntax-wrap::t)
         (lp (&AST-e e)))
        ((gerbil#AST::t gx#identifier-wrap::t gx#syntax-quote::t)
         (&AST-e e))
        (else
         (if (AST? e) (&AST-e e) e)))
      e)))

(def (stx-source stx)
  (and (##structure? stx)
       (case (##type-id (##structure-type stx))
         ((gerbil#AST::t gx#syntax-wrap::t gx#identifier-wrap::t gx#syntax-quote::t)
          (&AST-source stx))
         (else
          (and (AST? stx) (&AST-source stx))))))

(def (stx-wrap-source stx src)
  (if (or (AST? stx) (not src)) stx
      (make-AST stx src)))

(def (stx-datum? stx)
  (self-quoting? (stx-e stx)))

(def (self-quoting? x)
  (or (immediate? x)
      (number? x)
      (keyword? x)
      (string? x)
      (vector? x)
      (u8vector? x)))

(def (stx-boolean? e)
  (boolean? (stx-e e)))

(def (stx-keyword? e)
  (keyword? (stx-e e)))

(def (stx-char? e)
  (char? (stx-e e)))

(def (stx-number? e)
  (number? (stx-e e)))

(def (stx-fixnum? e)
  (fixnum? (stx-e e)))

(def (stx-string? e)
  (string? (stx-e e)))

(def (stx-null? e)
  (null? (stx-e e)))

(def (stx-pair? e)
  (pair? (stx-e e)))

(def (stx-list? e)
  (match (stx-e e)
    ([_ . rest] (stx-list? rest))
    (tail (null? tail))))

(def (stx-pair/null? e)
  (let (e (stx-e e))
    (or (pair? e)
        (null? e))))

(def (stx-vector? e)
  (vector? (stx-e e)))

(def (stx-box? e)
  (box? (stx-e e)))

(def (stx-eq? x y)
  (eq? (stx-e x) (stx-e y)))

(def (stx-eqv? x y)
  (eqv? (stx-e x) (stx-e y)))

(def (stx-equal? x y)
  (equal? (stx-e x) (stx-e y)))

(def (stx-false? x)
  (not (stx-e x)))

;; identifier utils
(def (stx-identifier template . args)
  (datum->syntax template (apply make-symbol (syntax->datum args))
                 (stx-source template)))

(def (stx-identifier-marks stx)
  (stx-identifier-marks* (stx-unwrap stx)))

(def (stx-identifier-marks* stx)
  (cond
   ((identifier-wrap? stx)
    (&identifier-wrap-marks stx))
   ((syntax-quote? stx)
    (&syntax-quote-marks stx))
   (else
    (error "Bad wrap; expected unwrapped identifier" stx))))

(def (stx-identifier-context stx)
  (let (stx (stx-unwrap stx))
    (and (identifier-quote? stx)
         (&syntax-quote-context stx))))

(def (identifier-list? stx)
  (match (stx-e stx)
    ([hd . rest]
     (and (identifier? hd)
          (identifier-list? rest)))
    ([] #t)
    (else #f)))

(def (genident (e 'g) (src #f))
  (let* ((base (let (v (stx-e e)) (if (symbol? v) v 'g)))
         (det (core-module-next-gensym-suffix! base)))
    (datum->syntax (and (identifier? src) src)
      (if det
        (make-symbol "$%" det)
        (make-symbol "$%" (gensym base)))
      src)))

(def (gentemps stx-lst)
  (stx-map (lambda (x) (genident x x)) stx-lst))

;; foldings
(def (syntax->list stx)
  (stx-map values stx))

(def (stx-car stx)
  (declare (safe))
  (let ((v (stx-pair-car stx +stx-not-pair+)))
    (if (eq? v +stx-not-pair+)
      (car (syntax-e stx))
      v)))

(def (stx-cdr stx)
  (declare (safe))
  (let ((v (stx-pair-cdr stx +stx-not-pair+)))
    (if (eq? v +stx-not-pair+)
      (cdr (syntax-e stx))
      v)))

(def (stx-length stx)
  (let lp ((rest stx) (n 0))
    (match (stx-e rest)
      ([_ . rest]
       (lp rest (fx1+ n)))
      (else n))))

(def* stx-for-each
  ((f stx)
   (stx-for-each1 f stx))
  ((f xstx ystx)
   (stx-for-each2 f xstx ystx)))

(def (stx-for-each1 f stx)
  (check-procedure f)
  (let lp ((rest stx))
    (cond
     ((pair? rest)
      (f (car rest))
      (lp (cdr rest)))
     ((null? rest) #!void)
     ((and (##structure? rest)
           (eq? (##type-id (##structure-type rest)) 'gx#syntax-wrap::t)
           (pair? (&AST-e rest)))
      (let ((wm (&syntax-wrap-mark rest)))
        (let spine ((cur (&AST-e rest)))
          (cond
           ((pair? cur)
            (f (stx-wrap-outer (car cur) wm))
            (spine (cdr cur)))
           ((null? cur) #!void)
           (else (lp (stx-wrap-outer cur wm)))))))
     (else
      (match (syntax-e rest)
        ([hd . rest]
         (f hd)
         (lp rest))
        ([] #!void)
        (else (f rest)))))))

(def (stx-for-each2 f xstx ystx)
  (check-procedure f)
  (let lp ((xrest xstx) (yrest ystx))
    (match (syntax-e xrest)
      ([xhd . xrest]
       (match (syntax-e yrest)
         ([yhd . yrest]
          (f xhd yhd)
          (lp xrest yrest))))
      ((? (not null?))
       (match yrest
         ((? (not stx-null?))
          (f xrest yrest))))
      (else #!void))))

(def* stx-map
  ((f stx)
   (stx-map1 f stx))
  ((f xstx ystx)
   (stx-map2 f xstx ystx)))

(def (stx-map1 f stx)
  (check-procedure f)
  (let recur ((rest stx))
    (cond
     ((pair? rest)
      (let ((hd (f (car rest))))
        (cons hd (recur (cdr rest)))))
     ((null? rest) [])
     ((and (##structure? rest)
           (eq? (##type-id (##structure-type rest)) 'gx#syntax-wrap::t)
           (pair? (&AST-e rest)))
      ;; Mark-peeled spine fast path (`inv_PeeledSpineTraversalMatchesSyntaxEOracle`):
      ;; peel `wm` once and walk raw pairs without dead intermediate cons/wrap cells.
      (let ((wm (&syntax-wrap-mark rest)))
        (let spine ((cur (&AST-e rest)))
          (cond
           ((pair? cur)
            (let ((hd (f (stx-wrap-outer (car cur) wm))))
              (cons hd (spine (cdr cur)))))
           ((null? cur) [])
           (else (recur (stx-wrap-outer cur wm)))))))
     (else
      (match (syntax-e rest)
        ([hd . rest]
         (cons (f hd)
               (recur rest)))
        ([] [])
        (else (f rest)))))))

(def (stx-map2 f xstx ystx)
  (check-procedure f)
  (let recur ((xrest xstx) (yrest ystx))
    (match (syntax-e xrest)
      ([xhd . xrest]
       (match (syntax-e yrest)
         ([yhd . yrest]
          (cons (f xhd yhd)
                (recur xrest yrest)))))
      ((? (not null?))
       (match yrest
         ((? (not stx-null?))
          (f xrest yrest))))
      (else []))))

(def (stx-andmap f stx)
  (check-procedure f)
  (let lp ((rest stx))
    (cond
     ((pair? rest)
      (and (f (car rest))
           (lp (cdr rest))))
     ((null? rest) #t)
     ((and (##structure? rest)
           (eq? (##type-id (##structure-type rest)) 'gx#syntax-wrap::t)
           (pair? (&AST-e rest)))
      (let ((wm (&syntax-wrap-mark rest)))
        (let spine ((cur (&AST-e rest)))
          (cond
           ((pair? cur)
            (and (f (stx-wrap-outer (car cur) wm))
                 (spine (cdr cur))))
           ((null? cur) #t)
           (else (lp (stx-wrap-outer cur wm)))))))
     (else
      (match (syntax-e rest)
        ([hd . rest]
         (and (f hd)
              (lp rest)))
        ([] #t)
        (else (f rest)))))))

(def (stx-ormap f stx)
  (check-procedure f)
  (let lp ((rest stx))
    (cond
     ((pair? rest)
      (or (f (car rest))
          (lp (cdr rest))))
     ((null? rest) #f)
     ((and (##structure? rest)
           (eq? (##type-id (##structure-type rest)) 'gx#syntax-wrap::t)
           (pair? (&AST-e rest)))
      (let ((wm (&syntax-wrap-mark rest)))
        (let spine ((cur (&AST-e rest)))
          (cond
           ((pair? cur)
            (or (f (stx-wrap-outer (car cur) wm))
                (spine (cdr cur))))
           ((null? cur) #f)
           (else (lp (stx-wrap-outer cur wm)))))))
     (else
      (match (syntax-e rest)
        ([hd . rest]
         (or (f hd)
             (lp rest)))
        ([] #f)
        (else (f rest)))))))

(def (stx-foldl f iv stx)
  (check-procedure f)
  (let lp ((r iv) (rest stx))
    (cond
     ((pair? rest)
      (lp (f (car rest) r) (cdr rest)))
     ((null? rest) r)
     ((and (##structure? rest)
           (eq? (##type-id (##structure-type rest)) 'gx#syntax-wrap::t)
           (pair? (&AST-e rest)))
      (let ((wm (&syntax-wrap-mark rest)))
        (let spine ((r r) (cur (&AST-e rest)))
          (cond
           ((pair? cur)
            (spine (f (stx-wrap-outer (car cur) wm) r) (cdr cur)))
           ((null? cur) r)
           (else (lp r (stx-wrap-outer cur wm)))))))
     (else
      (match (syntax-e rest)
        ([hd . rest]
         (lp (f hd r) rest))
        ([] r)
        (else (f rest r)))))))

(def (stx-foldr f iv stx)
  (check-procedure f)
  (let recur ((rest stx))
    (cond
     ((pair? rest)
      (f (car rest) (recur (cdr rest))))
     ((null? rest) iv)
     ((and (##structure? rest)
           (eq? (##type-id (##structure-type rest)) 'gx#syntax-wrap::t)
           (pair? (&AST-e rest)))
      (let ((wm (&syntax-wrap-mark rest)))
        (let spine ((cur (&AST-e rest)))
          (cond
           ((pair? cur)
            (f (stx-wrap-outer (car cur) wm) (spine (cdr cur))))
           ((null? cur) iv)
           (else (recur (stx-wrap-outer cur wm)))))))
     (else
      (match (syntax-e rest)
        ([hd . rest]
         (f hd (recur rest)))
        ([] iv)
        (else (f rest iv)))))))

(def (stx-reverse stx)
  (stx-foldl cons [] stx))

(def (stx-last stx)
  (let lp ((rest stx))
    (cond
     ((pair? rest)
      (let ((tl (cdr rest)))
        (if (stx-null? tl) (car rest) (lp tl))))
     ((and (##structure? rest)
           (eq? (##type-id (##structure-type rest)) 'gx#syntax-wrap::t)
           (pair? (&AST-e rest)))
      (let ((wm (&syntax-wrap-mark rest)))
        (let spine ((cur (&AST-e rest)))
          (let ((tl (cdr cur)))
            (cond
             ((pair? tl) (spine tl))
             ((null? tl) (stx-wrap-outer (car cur) wm))
             ((stx-null? tl) (stx-wrap-outer (car cur) wm))
             (else (lp (stx-wrap-outer tl wm))))))))
     (else
      (match (syntax-e rest)
        ([hd . rest]
         (if (stx-null? rest) hd
             (lp rest)))
        (else rest))))))

(def (stx-last-pair stx)
  (let lp ((hd stx))
    (match (syntax-e hd)
      ([_ . rest]
       (if (stx-pair? rest)
         (lp rest)
         hd)))))

(def (stx-list-tail stx k)
  (let lp ((rest stx) (k k))
    (if (fxpositive? k)
      (cond
       ((pair? rest)
        (lp (cdr rest) (fx1- k)))
       ((and (##structure? rest)
             (eq? (##type-id (##structure-type rest)) 'gx#syntax-wrap::t)
             (pair? (&AST-e rest)))
        (let ((wm (&syntax-wrap-mark rest)))
          (let spine ((cur (&AST-e rest)) (k k))
            (cond
             ((fxzero? k) (stx-wrap-outer cur wm))
             ((pair? cur) (spine (cdr cur) (fx1- k)))
             (else (lp (stx-wrap-outer cur wm) k))))))
       (else
        (match (syntax-e rest)
          ([_ . rest]
           (lp rest (fx1- k))))))
      rest)))

(def (stx-list-ref stx k)
  (stx-car (stx-list-tail stx k)))

;; plists
(def (stx-plist? stx (key? stx-keyword?))
  (check-procedure key?)
  (let lp ((rest stx))
    (match (stx-e rest)
      ([hd . rest]
       (and (key? hd)
            (match (stx-e rest)
              ([_ . rest] (lp rest))
              (else #f))))
      ([] #t)
      (else #f))))

(def (stx-getq key stx (key=? stx-eq?))
  (check-procedure key=?)
  (let lp ((rest stx))
    (cond
     ((and (pair? rest) (pair? (cdr rest)))
      (if (key=? (car rest) key)
        (cadr rest)
        (lp (cddr rest))))
     ((and (##structure? rest)
           (eq? (##type-id (##structure-type rest)) 'gx#syntax-wrap::t)
           (pair? (&AST-e rest)))
      (let ((wm (&syntax-wrap-mark rest)))
        (let spine ((cur (&AST-e rest)))
          (cond
           ((and (pair? cur) (pair? (cdr cur)))
            (if (key=? (stx-wrap-outer (car cur) wm) key)
              (stx-wrap-outer (cadr cur) wm)
              (spine (cddr cur))))
           ((null? cur) #f)
           (else (lp (stx-wrap-outer cur wm)))))))
     (else
      (match (syntax-e rest)
        ([hd . rest]
         (match (syntax-e rest)
           ([val . rest]
            (if (key=? hd key) val
                (lp rest)))))
        (else #f))))))

(def (stx-plist-assq key stx (key=? stx-eq?))
  (check-procedure key=?)
  (let lp ((rest stx))
    (cond
     ((and (pair? rest) (pair? (cdr rest)))
      (let ((hd (car rest)))
        (if (key=? hd key)
          (cons hd (cadr rest))
          (lp (cddr rest)))))
     ((and (##structure? rest)
           (eq? (##type-id (##structure-type rest)) 'gx#syntax-wrap::t)
           (pair? (&AST-e rest)))
      (let ((wm (&syntax-wrap-mark rest)))
        (let spine ((cur (&AST-e rest)))
          (cond
           ((and (pair? cur) (pair? (cdr cur)))
            (let ((hd (stx-wrap-outer (car cur) wm)))
              (if (key=? hd key)
                (cons hd (stx-wrap-outer (cadr cur) wm))
                (spine (cddr cur)))))
           ((null? cur) #f)
           (else (lp (stx-wrap-outer cur wm)))))))
     (else
      (match (syntax-e rest)
        ([hd . rest]
         (match (syntax-e rest)
           ([val . rest]
            (if (key=? hd key) [hd . val]
                (lp rest)))))
        (else #f))))))
