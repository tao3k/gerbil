;;; -*- Gerbil -*-
;;; © vyzo
;;; DB query iteration
(import :std/error
        :std/interface
        :std/io/interface
        :std/iter
        :std/sync/atomic
        ./interface)
(export new-query-iterator)

(defstruct query-iterator ((query :- Query) (mx :- :mutex)) final: #t)

(def (new-query-iterator (query : Query))
  => Iterator
  (query.start!)
  (Iterator (query-iterator query (make-mutex 'query-iterator))))

(def (query-iterator-close-locked! (self :- query-iterator))
  (let ((q self.query))
    (when q
      (set! self.query #f)
      (Query-close q))))

(implement Closer query-iterator
  (close
   (lambda (self)
     (using (self :- query-iterator)
       (do-with-lock self.mx
         (query-iterator-close-locked! self)))
     (void))))

(implement Iterator query-iterator
  (next!
   (lambda (self)
     (using (self :- query-iterator)
       (do-with-lock self.mx
         (let ((q self.query))
           (if q
             (try
              (let (result (Query-fetch! q))
                (if (eof-object? result)
                  (begin
                    (query-iterator-close-locked! self)
                    #!eof)
                  (Query-row q)))
              (catch (e)
                (ignore-errors (query-iterator-close-locked! self))
                (raise e)))
             #!eof)))))))
