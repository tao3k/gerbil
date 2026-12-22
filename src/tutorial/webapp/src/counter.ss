;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; <todo-counter>: the smallest element, a button that counts its clicks.
(import "element")
(export)

(def (render self)
  (let* ((state (element-state self))
         (count (hash-ref state 'count 0)))
    `(button on-click: ,(lambda (event)
                          (hash-put! state 'count (+ count 1))
                          (element-update! self))
             "clicked " ,count " times")))

(define-element "todo-counter" render: render)
