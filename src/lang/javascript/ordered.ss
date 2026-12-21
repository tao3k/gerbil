;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; a table that keeps the order in which its keys were added
(import (only-in :gerbil/runtime/hash HashTable))
(export #t)

;; The entries are a list in both directions. One that was removed keeps its `next`, so that
;; somebody who is going through them can go on from there.
(defstruct Entry (key value flags previous next removed?)
  final: #t)

;; `head` is an entry before the first one
(defstruct OrderedTable ((table : HashTable) head last (count : :fixnum))
  final: #t)

(def (new-ordered-table (table : HashTable := (make-hash-table-eq)))
  => OrderedTable
  (let (head (make-Entry #f #f #f #f #f #f))
    (make-OrderedTable table head head 0)))

(defrule (ordered-ref t key)
  (hash-get (&OrderedTable-table t) key))

(def (ordered-put! (t : OrderedTable) key value (flags #f))
  => :void
  (let (e (hash-get t.table key))
    (if e
      (using (e :- Entry)
        (set! e.value value)
        (set! e.flags flags))
      (let (e (make-Entry key value flags t.last #f #f))
        (set! (Entry-next t.last) e)
        (set! t.last e)
        (set! t.count (fx1+ t.count))
        (hash-put! t.table key e)))))

(def (ordered-remove! (t : OrderedTable) key)
  => :boolean
  (let (e (hash-get t.table key))
    (and e
         (using (e :- Entry)
           (let ((previous e.previous) (next e.next))
             (set! (Entry-next previous) next)
             (if next
               (set! (Entry-previous next) previous)
               (set! t.last previous)))
           (set! e.removed? #t)
           (set! t.count (fx1- t.count))
           (hash-remove! t.table key)
           #t))))

(def (ordered-clear! (t : OrderedTable))
  => :void
  (let loop ((e (next-entry t.head)))
    (when e
      (let (next (next-entry e))
        (ordered-remove! t (Entry-key e))
        (loop next)))))

;; The entry after this one, or #f. After a removed one, that's the one after what is now before
;; it, as its own `next` can be removed too.
(def (next-entry (e : Entry))
  (if e.removed?
    (let loop ((previous e.previous))
      (if (Entry-removed? previous)
        (loop (Entry-previous previous))
        (Entry-next previous)))
    e.next))

(def (ordered-keys (t : OrderedTable))
  => :list
  (let loop ((e t.last) (keys []))
    (if (eq? e t.head)
      keys
      (loop (Entry-previous e) [(Entry-key e) . keys]))))
