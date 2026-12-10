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
;; Exact `##type-id` symbol dispatch avoids Gambit SMP `___binding_glo_load` calls
;; on hot syntax checks while preserving exact descriptor semantics (`inv_TypeIdExactDispatchMatchesDescriptor`).
(def (identifier? stx)
  (cond
   ((symbol? stx) #t)
   ((##structure? stx)
    (let lp ((e stx))
      (let ((tid (##type-id (##structure-type e))))
        (cond
         ((##eq? tid 'gerbil#AST::t)
          (symbol? (&AST-e e)))
         ((##eq? tid 'gx#syntax-wrap::t)
          (let ((inner (&AST-e e)))
            (cond
             ((symbol? inner) #t)
             ((##structure? inner) (lp inner))
             (else #f))))
         ((or (##eq? tid 'gx#identifier-wrap::t)
              (##eq? tid 'gx#syntax-quote::t))
          (symbol? (&AST-e e)))
         (else
          (and (AST? e) (symbol? (&AST-e e))))))))
   (else #f)))

(def (identifier-quote? stx)
  (and (##structure? stx)
       (##eq? (##type-id (##structure-type stx)) 'gx#syntax-quote::t)
       (symbol? (&AST-e stx))))

(def (sealed-syntax? stx)
  (let lp ((e stx))
    (and (##structure? e)
         (let ((tid (##type-id (##structure-type e))))
           (cond
            ((##eq? tid 'gx#syntax-quote::t) #t)
            ((##eq? tid 'gx#syntax-wrap::t) (lp (&AST-e e)))
            (else #f))))))

(def (sealed-syntax-unwrap stx)
  (let lp ((e stx))
    (and (##structure? e)
         (let ((tid (##type-id (##structure-type e))))
           (cond
            ((##eq? tid 'gx#syntax-quote::t) e)
            ((##eq? tid 'gx#syntax-wrap::t) (lp (&AST-e e)))
            (else #f))))))

(def +stx-not-pair+ (##vector 'stx-not-pair))

;; Single-traversal fused `stx-pair?` + `syntax-e`: returns a raw pair `(hd . tl)`
;; with marks pushed down identically to `syntax-e` iff `stx` is a syntax pair,
;; or `#f` otherwise (`#f` is never a pair, avoiding sentinel checks). Peels one
;; plain `AST::t` wrapper inside `syntax-wrap::t` without allocating mark lists
;; while preserving `syntax-quote` mark sealing.
(def (stx-pair-e stx)
  (cond
   ((pair? stx) stx)
   ((##structure? stx)
    (let ((tid (##type-id (##structure-type stx))))
      (cond
       ((##eq? tid 'gx#syntax-wrap::t)
        (let* ((raw (&AST-e stx))
               (e (if (and (##structure? raw)
                           (##eq? (##type-id (##structure-type raw)) 'gerbil#AST::t))
                    (&AST-e raw)
                    raw))
               (wm (&syntax-wrap-mark stx)))
          (cond
           ((pair? e)
            (if (pair? wm)
              (cons (stx-wrap-outer-list (car e) wm)
                    (stx-wrap-outer-list (cdr e) wm))
              (cons (stx-apply-mark (car e) wm)
                    (stx-apply-mark (cdr e) wm))))
           ((##structure? e)
            (let lp ((e e)
                     (marks (if (pair? wm) (apply-marks-outer wm '()) [wm])))
              (cond
               ((pair? e)
                (if (null? marks)
                  e
                  (let ((owm (marks-inner->outer marks)))
                    (if (pair? owm)
                      (cons (stx-wrap-outer-list (car e) owm)
                            (stx-wrap-outer-list (cdr e) owm))
                      (cons (stx-apply-mark (car e) owm)
                            (stx-apply-mark (cdr e) owm))))))
               ((##structure? e)
                (let ((etid (##type-id (##structure-type e))))
                  (cond
                   ((##eq? etid 'gx#syntax-wrap::t)
                    (let ((iwm (&syntax-wrap-mark e)))
                      (lp (&AST-e e)
                          (if (pair? iwm)
                            (apply-marks-outer iwm marks)
                            (apply-mark iwm marks)))))
                   ((##eq? etid 'gx#syntax-quote::t)
                    (let ((inner (&AST-e e)))
                      (and (pair? inner) inner)))
                   ((##eq? etid 'gx#identifier-wrap::t)
                    #f)
                   ((##eq? etid 'gerbil#AST::t)
                    (lp (&AST-e e) marks))
                   (else
                    (and (AST? e) (lp (&AST-e e) marks))))))
               (else #f))))
           (else #f))))
       ((or (##eq? tid 'gerbil#AST::t) (##eq? tid 'gx#syntax-quote::t))
        (let ((e (&AST-e stx)))
          (and (pair? e) e)))
       ((##eq? tid 'gx#identifier-wrap::t)
        #f)
       (else
        (and (AST? stx)
             (let ((e (&AST-e stx)))
               (and (pair? e) e)))))))
   (else #f)))

;; Extract the car of a syntax pair without allocating a cons cell or wrapping
;; the discarded cdr. Returns `default` when `stx` is not a syntax pair, using a
;; private sentinel so `(#f ...)` is never misclassified as a non-pair, and
;; preserves `syntax-quote` mark sealing inside `syntax-wrap`s.
(def (stx-pair-car stx (default +stx-not-pair+))
  (cond
   ((pair? stx)
    (car stx))
   ((##structure? stx)
    (let ((tid (##type-id (##structure-type stx))))
      (cond
       ((or (##eq? tid 'gerbil#AST::t) (##eq? tid 'gx#syntax-quote::t))
        (let ((e (&AST-e stx)))
          (if (pair? e) (car e) default)))
       ((##eq? tid 'gx#syntax-wrap::t)
        (let* ((raw (&AST-e stx))
               (e (if (and (##structure? raw)
                           (##eq? (##type-id (##structure-type raw)) 'gerbil#AST::t))
                    (&AST-e raw)
                    raw))
               (wm (&syntax-wrap-mark stx)))
          (if (pair? e)
            (if (pair? wm)
              (stx-wrap-outer-list (car e) wm)
              (stx-apply-mark (car e) wm))
            (let lp ((e e)
                     (marks (if (pair? wm) (apply-marks-outer wm '()) [wm])))
              (cond
               ((pair? e)
                (if (null? marks)
                  (car e)
                  (stx-wrap (car e) marks)))
               ((##structure? e)
                (let ((etid (##type-id (##structure-type e))))
                  (cond
                   ((##eq? etid 'gx#syntax-wrap::t)
                    (let ((iwm (&syntax-wrap-mark e)))
                      (lp (&AST-e e)
                          (if (pair? iwm)
                            (apply-marks-outer iwm marks)
                            (apply-mark iwm marks)))))
                   ((##eq? etid 'gx#syntax-quote::t)
                    (let ((inner (&AST-e e)))
                      (if (pair? inner) (car inner) default)))
                   ((##eq? etid 'gx#identifier-wrap::t)
                    default)
                   ((##eq? etid 'gerbil#AST::t)
                    (lp (&AST-e e) marks))
                   (else
                    (if (AST? e) (lp (&AST-e e) marks) default)))))
               (else default))))))
       ((##eq? tid 'gx#identifier-wrap::t)
        default)
       (else
        (if (AST? stx)
          (let ((e (&AST-e stx)))
            (if (pair? e) (car e) default))
          default)))))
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
    (let ((tid (##type-id (##structure-type stx))))
      (cond
       ((or (##eq? tid 'gerbil#AST::t) (##eq? tid 'gx#syntax-quote::t))
        (let ((e (&AST-e stx)))
          (if (pair? e) (cdr e) default)))
       ((##eq? tid 'gx#syntax-wrap::t)
        (let* ((raw (&AST-e stx))
               (e (if (and (##structure? raw)
                           (##eq? (##type-id (##structure-type raw)) 'gerbil#AST::t))
                    (&AST-e raw)
                    raw))
               (wm (&syntax-wrap-mark stx)))
          (if (pair? e)
            (if (pair? wm)
              (stx-wrap-outer-list (cdr e) wm)
              (stx-apply-mark (cdr e) wm))
            (let lp ((e e)
                     (marks (if (pair? wm) (apply-marks-outer wm '()) [wm])))
              (cond
               ((pair? e)
                (if (null? marks)
                  (cdr e)
                  (stx-wrap (cdr e) marks)))
               ((##structure? e)
                (let ((etid (##type-id (##structure-type e))))
                  (cond
                   ((##eq? etid 'gx#syntax-wrap::t)
                    (let ((iwm (&syntax-wrap-mark e)))
                      (lp (&AST-e e)
                          (if (pair? iwm)
                            (apply-marks-outer iwm marks)
                            (apply-mark iwm marks)))))
                   ((##eq? etid 'gx#syntax-quote::t)
                    (let ((inner (&AST-e e)))
                      (if (pair? inner) (cdr inner) default)))
                   ((##eq? etid 'gx#identifier-wrap::t)
                    default)
                   ((##eq? etid 'gerbil#AST::t)
                    (lp (&AST-e e) marks))
                   (else
                    (if (AST? e) (lp (&AST-e e) marks) default)))))
               (else default))))))
       ((##eq? tid 'gx#identifier-wrap::t)
        default)
       (else
        (if (AST? stx)
          (let ((e (&AST-e stx)))
            (if (pair? e) (cdr e) default))
          default)))))
   (else default)))

(def (syntax-e stx)
  (if (##structure? stx)
    (let ((tid (##type-id (##structure-type stx))))
      (cond
       ((##eq? tid 'gx#syntax-wrap::t)
        (let* ((raw (&AST-e stx))
               (e (if (and (##structure? raw)
                           (##eq? (##type-id (##structure-type raw)) 'gerbil#AST::t))
                    (&AST-e raw)
                    raw))
               (wm (&syntax-wrap-mark stx)))
          (cond
           ((pair? e)
            (if (pair? wm)
              (cons (stx-wrap-outer-list (car e) wm)
                    (stx-wrap-outer-list (cdr e) wm))
              (cons (stx-apply-mark (car e) wm)
                    (stx-apply-mark (cdr e) wm))))
           ((##structure? e)
            (let lp ((e e)
                     (marks (if (pair? wm) (apply-marks-outer wm '()) [wm])))
              (cond
               ((##structure? e)
                (let ((etid (##type-id (##structure-type e))))
                  (cond
                   ((##eq? etid 'gx#syntax-wrap::t)
                    (let ((iwm (&syntax-wrap-mark e)))
                      (lp (&AST-e e)
                          (if (pair? iwm)
                            (apply-marks-outer iwm marks)
                            (apply-mark iwm marks)))))
                   ((or (##eq? etid 'gx#syntax-quote::t) (##eq? etid 'gx#identifier-wrap::t))
                    (&AST-e e))
                   ((##eq? etid 'gerbil#AST::t)
                    (lp (&AST-e e) marks))
                   (else
                    (if (AST? e) (lp (&AST-e e) marks) e)))))
               ((null? marks) e)
               ((pair? e)
                (let ((owm (marks-inner->outer marks)))
                  (if (pair? owm)
                    (cons (stx-wrap-outer-list (car e) owm)
                          (stx-wrap-outer-list (cdr e) owm))
                    (cons (stx-apply-mark (car e) owm)
                          (stx-apply-mark (cdr e) owm)))))
               ((vector? e)
                (let ((owm (marks-inner->outer marks)))
                  (if (pair? owm)
                    (vector-map (lambda (x) (stx-wrap-outer-list x owm)) e)
                    (vector-map (lambda (x) (stx-apply-mark x owm)) e))))
               ((box? e)
                (box (stx-wrap-outer (unbox e) (marks-inner->outer marks))))
               (else e))))
           ((vector? e)
            (if (pair? wm)
              (vector-map (lambda (x) (stx-wrap-outer-list x wm)) e)
              (vector-map (lambda (x) (stx-apply-mark x wm)) e)))
           ((box? e)
            (box (stx-wrap-outer (unbox e) wm)))
           (else e))))
       ((or (##eq? tid 'gerbil#AST::t)
            (##eq? tid 'gx#identifier-wrap::t)
            (##eq? tid 'gx#syntax-quote::t))
        (&AST-e stx))
       (else
        (if (AST? stx) (&AST-e stx) stx))))
    stx))

(def (syntax->datum stx)
  (cond
   ((##structure? stx)
    (let ((tid (##type-id (##structure-type stx))))
      (if (or (##eq? tid 'gerbil#AST::t)
              (##eq? tid 'gx#syntax-wrap::t)
              (##eq? tid 'gx#identifier-wrap::t)
              (##eq? tid 'gx#syntax-quote::t)
              (AST? stx))
        (syntax->datum (&AST-e stx))
        stx)))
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

;; Compose canonical outermost-first mark list `outer-ms` onto an `identifier-wrap`
;; mark list `inner-ms` (which may be empty `'()`, unlike `syntax-wrap-mark`).
;; (`inv_IdWrapSingleAndMultiMarkFoldExactOracle`).
(def (compose-outer-marks-list outer-ms inner-ms)
  (let recur ((rest outer-ms))
    (if (null? rest)
      inner-ms
      (apply-mark (car rest) (recur (cdr rest))))))

;; Apply a canonical multi-mark outermost-first list (length >= 2) to `stx`.
(def (stx-wrap-outer-list stx outer-wm)
  (if (##structure? stx)
    (let* ((t (##structure-type stx))
           (tid (##type-id t)))
      (cond
       ((##eq? tid 'gerbil#AST::t)
        (let ((e (&AST-e stx)))
          (if (or (symbol? e) (pair? e))
            (##structure syntax-wrap::t stx (&AST-source stx) outer-wm)
            (if (stx-mark-invariant-datum? e)
              stx
              (##structure syntax-wrap::t stx (&AST-source stx) outer-wm)))))
       ((##eq? tid 'gx#syntax-wrap::t)
        (let ((merged (compose-outer-marks outer-wm (&syntax-wrap-mark stx))))
          (cond
           ((null? merged) (&AST-e stx))
           ((null? (cdr merged))
            (##structure t (&AST-e stx) (&AST-source stx) (car merged)))
           (else
            (##structure t (&AST-e stx) (&AST-source stx) merged)))))
       ((##eq? tid 'gx#syntax-quote::t) stx)
       ((##eq? tid 'gx#identifier-wrap::t)
        (##structure t (&AST-e stx) (&AST-source stx)
                     (compose-outer-marks-list outer-wm (&identifier-wrap-marks stx))))
       (else
        (##structure syntax-wrap::t stx (and (AST? stx) (&AST-source stx)) outer-wm))))
    (cond
     ((or (symbol? stx) (pair? stx))
      (##structure syntax-wrap::t stx #f outer-wm))
     ((stx-mark-invariant-datum? stx)
      stx)
     (else
      (##structure syntax-wrap::t stx #f outer-wm)))))

(def (stx-wrap-outer stx outer-wm)
  (if (pair? outer-wm)
    (stx-wrap-outer-list stx outer-wm)
    (stx-apply-mark stx outer-wm)))

(def (stx-unwrap stx (marks []))
  (if (and (null? marks) (##structure? stx))
    (let ((tid (##type-id (##structure-type stx))))
      (cond
       ((##eq? tid 'gx#identifier-wrap::t) stx)
       ((##eq? tid 'gx#syntax-quote::t) stx)
       ((##eq? tid 'gx#syntax-wrap::t)
        (let* ((raw (&AST-e stx))
               (wm (&syntax-wrap-mark stx))
               (ast? (and (##structure? raw)
                          (##eq? (##type-id (##structure-type raw)) 'gerbil#AST::t)))
               (e (if ast? (&AST-e raw) raw)))
          (cond
           ((symbol? e)
            ;; Preserve inner AST source when peeling a plain AST wrapper.
            (make-identifier-wrap e
                                  (if ast? (&AST-source raw) (&AST-source stx))
                                  (if (pair? wm) wm (cons wm '()))))
           ((pair? e)
            (if (pair? wm)
              (cons (stx-wrap-outer-list (car e) wm)
                    (stx-wrap-outer-list (cdr e) wm))
              (cons (stx-apply-mark (car e) wm)
                    (stx-apply-mark (cdr e) wm))))
           (else
            (stx-unwrap-loop e
                             (if (pair? wm) (apply-marks-outer wm '()) [wm])
                             (if ast? (&AST-source raw) (&AST-source stx)))))))
       (else
        (stx-unwrap-loop stx marks (stx-source stx)))))
    (stx-unwrap-loop stx marks (stx-source stx))))

(def (stx-unwrap-loop stx marks src)
  (let lp ((e stx) (marks marks) (src src))
    (cond
     ((##structure? e)
      (let ((tid (##type-id (##structure-type e))))
        (cond
         ((##eq? tid 'gx#syntax-wrap::t)
          (let ((wm (&syntax-wrap-mark e)))
            (lp (&AST-e e)
                (if (pair? wm)
                  (apply-marks-outer wm marks)
                  (apply-mark wm marks))
                (&AST-source e))))
         ((##eq? tid 'gx#identifier-wrap::t)
          (if (null? marks) e
              (make-identifier-wrap
               (&AST-e e)
               (&AST-source e)
               (foldl apply-mark (&identifier-wrap-marks e) marks))))
         ((##eq? tid 'gx#syntax-quote::t) e)
         ((##eq? tid 'gerbil#AST::t)
          (lp (&AST-e e) marks (&AST-source e)))
         (else
          (if (AST? e)
            (lp (&AST-e e) marks (&AST-source e))
            e)))))
     ((symbol? e)
      (make-identifier-wrap
       e src
       (if (or (null? marks) (null? (cdr marks))) marks (reverse marks))))
     ((null? marks) e)
     ((pair? e)
      (let ((owm (marks-inner->outer marks)))
        (if (pair? owm)
          (cons (stx-wrap-outer-list (car e) owm)
                (stx-wrap-outer-list (cdr e) owm))
          (cons (stx-apply-mark (car e) owm)
                (stx-apply-mark (cdr e) owm)))))
     ((vector? e)
      (let ((owm (marks-inner->outer marks)))
        (if (pair? owm)
          (vector-map (lambda (x) (stx-wrap-outer-list x owm)) e)
          (vector-map (lambda (x) (stx-apply-mark x owm)) e))))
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
         (else (stx-wrap-outer-list stx outer)))))))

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
         (else (stx-wrap-outer-list stx outer)))))))

(def (stx-apply-mark stx mark)
  (if (##structure? stx)
    (let* ((t (##structure-type stx))
           (tid (##type-id t)))
      (cond
       ((##eq? tid 'gerbil#AST::t)
        (let ((e (&AST-e stx)))
          (if (or (symbol? e) (pair? e))
            (##structure syntax-wrap::t stx (&AST-source stx) mark)
            (if (stx-mark-invariant-datum? e)
              stx
              (##structure syntax-wrap::t stx (&AST-source stx) mark)))))
       ((##eq? tid 'gx#syntax-wrap::t)
        (let ((wm (&syntax-wrap-mark stx)))
          (if (pair? wm)
            (if (eq? mark (car wm))
              (let ((rest (cdr wm)))
                (if (null? (cdr rest))
                  (##structure t (&AST-e stx) (&AST-source stx) (car rest))
                  (##structure t (&AST-e stx) (&AST-source stx) rest)))
              (##structure t (&AST-e stx) (&AST-source stx) (cons mark wm)))
            (if (eq? mark wm)
              (&AST-e stx)
              (##structure t (&AST-e stx) (&AST-source stx) (cons mark (cons wm '())))))))
       ((##eq? tid 'gx#syntax-quote::t) stx)
       ((##eq? tid 'gx#identifier-wrap::t)
        (##structure t (&AST-e stx) (&AST-source stx)
                     (apply-mark mark (&identifier-wrap-marks stx))))
       (else
        (##structure syntax-wrap::t stx (and (AST? stx) (&AST-source stx)) mark))))
    (cond
     ((or (symbol? stx) (pair? stx))
      (##structure syntax-wrap::t stx #f mark))
     ((stx-mark-invariant-datum? stx)
      stx)
     (else
      (##structure syntax-wrap::t stx #f mark)))))

(def (apply-mark mark marks)
  (if (and (pair? marks) (eq? mark (car marks)))
    (cdr marks)
    (cons mark marks)))

;; utilities
(def (stx-e stx)
  (let lp ((e stx))
    (if (##structure? e)
      (let ((tid (##type-id (##structure-type e))))
        (cond
         ((##eq? tid 'gerbil#AST::t)
          (&AST-e e))
         ((##eq? tid 'gx#syntax-wrap::t)
          (lp (&AST-e e)))
         ((or (##eq? tid 'gx#identifier-wrap::t) (##eq? tid 'gx#syntax-quote::t))
          (&AST-e e))
         (else
          (if (AST? e) (&AST-e e) e))))
      e)))

(def (stx-source stx)
  (and (##structure? stx)
       (let ((tid (##type-id (##structure-type stx))))
         (if (or (##eq? tid 'gerbil#AST::t)
                 (##eq? tid 'gx#syntax-wrap::t)
                 (##eq? tid 'gx#identifier-wrap::t)
                 (##eq? tid 'gx#syntax-quote::t)
                 (AST? stx))
           (&AST-source stx)
           #f))))

(def (stx-wrap-source stx src)
  (cond
   ((not src) stx)
   ((##structure? stx)
    (let ((tid (##type-id (##structure-type stx))))
      (if (or (##eq? tid 'gerbil#AST::t)
              (##eq? tid 'gx#syntax-wrap::t)
              (##eq? tid 'gx#identifier-wrap::t)
              (##eq? tid 'gx#syntax-quote::t)
              (AST? stx))
        stx
        (make-AST stx src))))
   (else
    (make-AST stx src))))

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

(def (stx-null? stx)
  (cond
   ((null? stx) #t)
   ((##structure? stx)
    (let lp ((e stx))
      (let ((tid (##type-id (##structure-type e))))
        (cond
         ((##eq? tid 'gerbil#AST::t)
          (null? (&AST-e e)))
         ((##eq? tid 'gx#syntax-wrap::t)
          (let ((inner (&AST-e e)))
            (cond
             ((null? inner) #t)
             ((##structure? inner) (lp inner))
             (else #f))))
         ((##eq? tid 'gx#syntax-quote::t)
          (null? (&AST-e e)))
         ((##eq? tid 'gx#identifier-wrap::t)
          #f)
         (else
          (and (AST? e) (null? (&AST-e e))))))))
   (else #f)))

(def (stx-pair? stx)
  (cond
   ((pair? stx) #t)
   ((##structure? stx)
    (let lp ((e stx))
      (let ((tid (##type-id (##structure-type e))))
        (cond
         ((##eq? tid 'gerbil#AST::t)
          (pair? (&AST-e e)))
         ((##eq? tid 'gx#syntax-wrap::t)
          (let ((inner (&AST-e e)))
            (cond
             ((pair? inner) #t)
             ((##structure? inner) (lp inner))
             (else #f))))
         ((##eq? tid 'gx#syntax-quote::t)
          (pair? (&AST-e e)))
         ((##eq? tid 'gx#identifier-wrap::t)
          #f)
         (else
          (and (AST? e) (pair? (&AST-e e))))))))
   (else #f)))

(def (stx-list? e)
  (let lp ((e e))
    (cond
     ((pair? e) (lp (cdr e)))
     ((null? e) #t)
     ((##structure? e)
      (let ((v (stx-e e)))
        (if (pair? v) (lp (cdr v)) (null? v))))
     (else #f))))

(def (stx-pair/null? stx)
  (cond
   ((pair? stx) #t)
   ((null? stx) #t)
   ((##structure? stx)
    (let ((e (stx-e stx)))
      (or (pair? e)
          (null? e))))
   (else #f)))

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
           (##eq? (##structure-type rest) syntax-wrap::t))
      (let* ((raw (&AST-e rest))
             (cur (if (and (##structure? raw) (##eq? (##structure-type raw) AST::t))
                    (&AST-e raw)
                    raw)))
        (if (pair? cur)
          (let ((wm (&syntax-wrap-mark rest)))
            (if (pair? wm)
              (let spine ((cur cur))
                (cond
                 ((pair? cur)
                  (f (stx-wrap-outer-list (car cur) wm))
                  (spine (cdr cur)))
                 ((null? cur) #!void)
                 (else (lp (stx-wrap-outer-list cur wm)))))
              (let spine ((cur cur))
                (cond
                 ((pair? cur)
                  (f (stx-apply-mark (car cur) wm))
                  (spine (cdr cur)))
                 ((null? cur) #!void)
                 (else (lp (stx-apply-mark cur wm)))))))
          (match (syntax-e rest)
            ([hd . rest]
             (f hd)
             (lp rest))
            ([] #!void)
            (else (f rest))))))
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
           (##eq? (##structure-type rest) syntax-wrap::t))
      ;; Mark-peeled spine fast path with single-hop AST peel:
      ;; peel `wm` once and walk raw pairs without dead intermediate cons/wrap cells.
      (let* ((raw (&AST-e rest))
             (cur (if (and (##structure? raw) (##eq? (##structure-type raw) AST::t))
                    (&AST-e raw)
                    raw)))
        (if (pair? cur)
          (let ((wm (&syntax-wrap-mark rest)))
            (if (pair? wm)
              (let spine ((cur cur))
                (cond
                 ((pair? cur)
                  (let ((hd (f (stx-wrap-outer-list (car cur) wm))))
                    (cons hd (spine (cdr cur)))))
                 ((null? cur) [])
                 (else (recur (stx-wrap-outer-list cur wm)))))
              (let spine ((cur cur))
                (cond
                 ((pair? cur)
                  (let ((hd (f (stx-apply-mark (car cur) wm))))
                    (cons hd (spine (cdr cur)))))
                 ((null? cur) [])
                 (else (recur (stx-apply-mark cur wm)))))))
          (match (syntax-e rest)
            ([hd . rest]
             (cons (f hd)
                   (recur rest)))
            ([] [])
            (else (f rest))))))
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
           (##eq? (##structure-type rest) syntax-wrap::t))
      (let* ((raw (&AST-e rest))
             (cur (if (and (##structure? raw) (##eq? (##structure-type raw) AST::t))
                    (&AST-e raw)
                    raw)))
        (if (pair? cur)
          (let ((wm (&syntax-wrap-mark rest)))
            (if (pair? wm)
              (let spine ((cur cur))
                (cond
                 ((pair? cur)
                  (and (f (stx-wrap-outer-list (car cur) wm))
                       (spine (cdr cur))))
                 ((null? cur) #t)
                 (else (lp (stx-wrap-outer-list cur wm)))))
              (let spine ((cur cur))
                (cond
                 ((pair? cur)
                  (and (f (stx-apply-mark (car cur) wm))
                       (spine (cdr cur))))
                 ((null? cur) #t)
                 (else (lp (stx-apply-mark cur wm)))))))
          (match (syntax-e rest)
            ([hd . rest]
             (and (f hd)
                  (lp rest)))
            ([] #t)
            (else (f rest))))))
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
           (##eq? (##structure-type rest) syntax-wrap::t))
      (let* ((raw (&AST-e rest))
             (cur (if (and (##structure? raw) (##eq? (##structure-type raw) AST::t))
                    (&AST-e raw)
                    raw)))
        (if (pair? cur)
          (let ((wm (&syntax-wrap-mark rest)))
            (if (pair? wm)
              (let spine ((cur cur))
                (cond
                 ((pair? cur)
                  (or (f (stx-wrap-outer-list (car cur) wm))
                      (spine (cdr cur))))
                 ((null? cur) #f)
                 (else (lp (stx-wrap-outer-list cur wm)))))
              (let spine ((cur cur))
                (cond
                 ((pair? cur)
                  (or (f (stx-apply-mark (car cur) wm))
                      (spine (cdr cur))))
                 ((null? cur) #f)
                 (else (lp (stx-apply-mark cur wm)))))))
          (match (syntax-e rest)
            ([hd . rest]
             (or (f hd)
                 (lp rest)))
            ([] #f)
            (else (f rest))))))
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
           (##eq? (##structure-type rest) syntax-wrap::t))
      (let* ((raw (&AST-e rest))
             (cur (if (and (##structure? raw) (##eq? (##structure-type raw) AST::t))
                    (&AST-e raw)
                    raw)))
        (if (pair? cur)
          (let ((wm (&syntax-wrap-mark rest)))
            (if (pair? wm)
              (let spine ((r r) (cur cur))
                (cond
                 ((pair? cur)
                  (spine (f (stx-wrap-outer-list (car cur) wm) r) (cdr cur)))
                 ((null? cur) r)
                 (else (lp r (stx-wrap-outer-list cur wm)))))
              (let spine ((r r) (cur cur))
                (cond
                 ((pair? cur)
                  (spine (f (stx-apply-mark (car cur) wm) r) (cdr cur)))
                 ((null? cur) r)
                 (else (lp r (stx-apply-mark cur wm)))))))
          (match (syntax-e rest)
            ([hd . rest]
             (lp (f hd r) rest))
            ([] r)
            (else (f rest r))))))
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
           (##eq? (##structure-type rest) syntax-wrap::t))
      (let* ((raw (&AST-e rest))
             (cur (if (and (##structure? raw) (##eq? (##structure-type raw) AST::t))
                    (&AST-e raw)
                    raw)))
        (if (pair? cur)
          (let ((wm (&syntax-wrap-mark rest)))
            (if (pair? wm)
              (let spine ((cur cur))
                (cond
                 ((pair? cur)
                  (f (stx-wrap-outer-list (car cur) wm) (spine (cdr cur))))
                 ((null? cur) iv)
                 (else (recur (stx-wrap-outer-list cur wm)))))
              (let spine ((cur cur))
                (cond
                 ((pair? cur)
                  (f (stx-apply-mark (car cur) wm) (spine (cdr cur))))
                 ((null? cur) iv)
                 (else (recur (stx-apply-mark cur wm)))))))
          (match (syntax-e rest)
            ([hd . rest]
             (f hd (recur rest)))
            ([] iv)
            (else (f rest iv))))))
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
           (##eq? (##structure-type rest) syntax-wrap::t))
      (let* ((raw (&AST-e rest))
             (cur (if (and (##structure? raw) (##eq? (##structure-type raw) AST::t))
                    (&AST-e raw)
                    raw)))
        (if (pair? cur)
          (let ((wm (&syntax-wrap-mark rest)))
            (let spine ((cur cur))
              (let ((tl (cdr cur)))
                (cond
                 ((pair? tl) (spine tl))
                 ((null? tl) (stx-wrap-outer (car cur) wm))
                 ((stx-null? tl) (stx-wrap-outer (car cur) wm))
                 (else (lp (stx-wrap-outer tl wm)))))))
          (match (syntax-e rest)
            ([hd . rest]
             (if (stx-null? rest) hd
                 (lp rest)))
            (else rest)))))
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
             (##eq? (##structure-type rest) syntax-wrap::t))
        (let* ((raw (&AST-e rest))
               (cur (if (and (##structure? raw) (##eq? (##structure-type raw) AST::t))
                      (&AST-e raw)
                      raw)))
          (if (pair? cur)
            (let ((wm (&syntax-wrap-mark rest)))
              (let spine ((cur cur) (k k))
                (cond
                 ((fxzero? k) (stx-wrap-outer cur wm))
                 ((pair? cur) (spine (cdr cur) (fx1- k)))
                 (else (lp (stx-wrap-outer cur wm) k)))))
            (match (syntax-e rest)
              ([_ . rest]
               (lp rest (fx1- k)))))))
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
           (##eq? (##structure-type rest) syntax-wrap::t))
      (let* ((raw (&AST-e rest))
             (cur (if (and (##structure? raw) (##eq? (##structure-type raw) AST::t))
                    (&AST-e raw)
                    raw)))
        (if (pair? cur)
          (let ((wm (&syntax-wrap-mark rest)))
            (let spine ((cur cur))
              (cond
               ((and (pair? cur) (pair? (cdr cur)))
                (if (key=? (stx-wrap-outer (car cur) wm) key)
                  (stx-wrap-outer (cadr cur) wm)
                  (spine (cddr cur))))
               ((null? cur) #f)
               (else (lp (stx-wrap-outer cur wm))))))
          (match (syntax-e rest)
            ([hd . rest]
             (match (syntax-e rest)
               ([val . rest]
                (if (key=? hd key) val
                    (lp rest)))))
            (else #f)))))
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
           (##eq? (##structure-type rest) syntax-wrap::t))
      (let* ((raw (&AST-e rest))
             (cur (if (and (##structure? raw) (##eq? (##structure-type raw) AST::t))
                    (&AST-e raw)
                    raw)))
        (if (pair? cur)
          (let ((wm (&syntax-wrap-mark rest)))
            (let spine ((cur cur))
              (cond
               ((and (pair? cur) (pair? (cdr cur)))
                (let ((hd (stx-wrap-outer (car cur) wm)))
                  (if (key=? hd key)
                    (cons hd (stx-wrap-outer (cadr cur) wm))
                    (spine (cddr cur)))))
               ((null? cur) #f)
               (else (lp (stx-wrap-outer cur wm))))))
          (match (syntax-e rest)
            ([hd . rest]
             (match (syntax-e rest)
               ([val . rest]
                (if (key=? hd key) [hd . val]
                    (lp rest)))))
            (else #f)))))
     (else
      (match (syntax-e rest)
        ([hd . rest]
         (match (syntax-e rest)
           ([val . rest]
            (if (key=? hd key) [hd . val]
                (lp rest)))))
        (else #f))))))
