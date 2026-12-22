;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; <todo-list>: a list to do, kept in localStorage, with a tip that it fetches.
(import :std/js "element")
(export)

;;; JavaScript, in infix syntax (SIX, see :std/js): \x is x of Gerbil

;; The items are a JSON array in localStorage; an array comes back as a vector.
(def (load-items)
  (let (saved \localStorage.getItem("todo-items"))
    (if (string? saved) (vector->list \JSON.parse(\saved)) [])))

(def (save-items! items)
  \(localStorage.setItem("todo-items", JSON.stringify(\items))))

;; A template literal: in backquotes as in JavaScript, and ${…} is JavaScript as in one.
(def (set-title! count)
  \(document.title = `${\count} to do`))

;; A promise is waited for: this returns the vector of the tips.
(def (fetch-tips)
  \(fetch("tips.json").then(r => r.json())))

;;; The element

(def (items self) (hash-ref (element-state self) 'items []))

(def (items-set! self items)
  (hash-put! (element-state self) 'items items)
  (save-items! items)
  (set-title! (length items))
  (element-update! self))

;; A procedure of Gerbil runs later, so it can't stop the form from loading a page: the
;; filter does that, at once, in JavaScript, and gives the procedure the text.
(def submit-filter
  "(event) => {
     event.preventDefault();
     const input = event.target.elements.text, text = input.value.trim();
     input.value = '';
     return text || undefined;
   }")

(def (tip self)
  (let* ((state (element-state self))
         (tips (hash-ref state 'tips #f))
         (index (hash-ref state 'tip 0)))
    (and tips
         `(p class: "tip" ,(vector-ref tips (modulo index (vector-length tips))) " "
             (button on-click: ,(lambda (event)
                                  (hash-put! state 'tip (+ index 1))
                                  (element-update! self))
                     "another")))))

(def (render self)
  `(section
    (form on-submit: ,(on (lambda (text) (items-set! self (append (items self) [text])))
                          submit-filter)
          (input name: "text" placeholder: "Something to do" autocomplete: "off")
          (button "Add"))
    (ul ,(map (lambda (item)
                `(li ,item " "
                     (button on-click: ,(lambda (event)
                                          (items-set! self (filter (lambda (x) (not (equal? x item)))
                                                                   (items self))))
                             "done")))
              (items self)))
    ,(tip self)))

;; connected: runs before the first render. The tips come in a thread of their own, so that
;; the list is there before they are.
(def (connected self)
  (let (state (element-state self))
    (hash-put! state 'items (load-items))
    (set-title! (length (hash-ref state 'items)))
    (spawn (lambda ()
             (hash-put! state 'tips (fetch-tips))
             (element-update! self)))))

(define-element "todo-list" render: render connected: connected)
