;;; -*- Gerbil -*-
;;; Shared binding index for lexical scopes
prelude: "../core"
package: gerbil/expander
namespace: gx

(export current-local-index make-local-index make-local-view
        local-table-view? &local-table-view-index &local-table-view-boundary
        local-table-ref local-table-set! local-name-present? probe-local-binding context-table->list)
(import (only-in "../runtime/table" make-raw-table raw-table-set! raw-table-for-each
                 &raw-table-table &raw-table-seed __table-ref))
(declare (not safe))

;; Each module or top-level submission has one index for its lexical scopes.
;; (id . name) keys hold bindings. A bare name records that some local scope
;; has bound it. Its absence lets resolution jump to the first nonlocal context.
(defstruct local-table-view (index id boundary)
  final: #t
  print: (id))

(def current-local-index (make-parameter #f))

(defrule (local-binding-hash id name)
  (fxxor (fxarithmetic-shift-left (##symbol-hash id) 1) (##symbol-hash name)))

(def (make-local-index)
  (make-raw-table #f
    (lambda (key)
      (if (pair? key)
        (local-binding-hash (car key) (cdr key))
        (##symbol-hash key)))
    (lambda (a b)
      (if (pair? a)
        (and (pair? b) (eq? (car a) (car b)) (eq? (cdr a) (cdr b)))
        (eq? a b)))))

(def (local-name-present? index name)
  (let ((table (&raw-table-table index))
        (seed (&raw-table-seed index)))
    (__table-ref table seed ##symbol-hash eq? name #f)))

(def (probe-local-binding index id name default)
  ;; Compare the two components against the stored key without consing a pair.
  (defrule (hash k) (local-binding-hash id k))
  (defrule (matches? k entry)
    (and (pair? entry) (eq? id (car entry)) (eq? k (cdr entry))))
  (let ((table (&raw-table-table index))
        (seed (&raw-table-seed index)))
    (__table-ref table seed hash matches? name default)))

(def (make-local-view id parent-table super (origin #f))
  (if (local-table-view? parent-table)
    (make-local-table-view (&local-table-view-index parent-table) id
                           (&local-table-view-boundary parent-table))
    (let (index (or (and origin (&local-table-view-index origin))
                    (current-local-index)
                    (make-local-index)))
      (make-local-table-view index id super))))

(def (local-table-ref view key default)
  (probe-local-binding (&local-table-view-index view) (&local-table-view-id view) key default))

(def (local-table-set! view key value)
  (let (index (&local-table-view-index view))
    (unless (local-name-present? index key)
      (raw-table-set! index key #t))
    (raw-table-set! index (cons (&local-table-view-id view) key) value)))

(def (local-table-for-each view visit)
  (let (id (&local-table-view-id view))
    (raw-table-for-each (&local-table-view-index view)
      (lambda (key value)
        (when (and (pair? key) (eq? (car key) id))
          (visit (cdr key) value))))))

(def (context-table->list table)
  (let (entries [])
    (def (collect key value) (set! entries (cons (cons key value) entries)))
    (if (local-table-view? table)
      (local-table-for-each table collect)
      (raw-table-for-each table collect))
    entries))
