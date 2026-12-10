;;; -*- Gerbil -*-
;;; © vyzo
;;; detachable readers and writers
(import :std/error
        :std/interface
        :std/sync/atomic
        ./interface
        ./bio/buffer)
(export open-detachable-reader
        open-detachable-writer)

(defstruct detachable-reader ((reader :- :t)) final: #t)
(defstruct detachable-writer ((writer :- :t)) final: #t)

(def (open-detachable-reader (reader : Reader))
  => Reader
  (Reader (detachable-reader reader)))

(def (open-detachable-writer (writer : Writer))
  => Writer
  (Writer (detachable-writer writer)))

(def (detachable-reader-detach! (self : detachable-reader))
  (struct-atomic-swap! detachable-reader self reader #f acquire-release)
  (void))

(def (detachable-writer-detach! (self : detachable-writer))
  (struct-atomic-swap! detachable-writer self writer #f acquire-release)
  (void))

(implement
  (DetachableBuffer
   (detachable-reader
    (detach! __detachable-reader-detach!))
   (detachable-writer
    (detach! __detachable-writer-detach!)))
  (Closer
   (detachable-reader
    (close __detachable-reader-detach!))
   (detachable-writer
    (close __detachable-writer-detach!)))
  (Reader
   (detachable-reader
    (read
     (lambda (self buffer start end need)
       (let ((rd (struct-atomic-ref detachable-reader self reader acquire)))
         (unless rd
           (raise-io-closed detachable-reader-read "reader has been detached"))
         (Reader-read (:- rd Reader) buffer start end need))))))
  (Writer
   (detachable-writer
    (write
     (lambda (self buffer start end)
       (let ((wr (struct-atomic-ref detachable-writer self writer acquire)))
         (unless wr
           (raise-io-closed detachable-writer-write "writer has been detached"))
         (Writer-write (:- wr Writer) buffer start end)))))))
