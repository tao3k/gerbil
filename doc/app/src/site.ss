;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; What the documentation app does that isn't drawing: the tree of the pages, the
;;; search, and the input of an example for the REPL. The components call it through
;;; gerbil-loader, so it uses only the core of Gerbil, and takes and gives strings,
;;; vectors and lists (which become arrays).
(export nav-tree load-index! search example-input)

;;; Strings

(def (string-starts? prefix string)
  (let ((n (string-length string)) (k (string-length prefix)))
    (and (>= n k) (string=? (substring string 0 k) prefix))))

;; The index of pattern in string from start, or #f.
(def (string-find pattern string (start 0))
  (let ((n (string-length string)) (k (string-length pattern)))
    (let loop ((i start))
      (cond
       ((> (+ i k) n) #f)
       ((let match ((j 0))
          (or (= j k)
              (and (char=? (string-ref string (+ i j)) (string-ref pattern j))
                   (match (+ j 1)))))
        i)
       (else (loop (+ i 1)))))))

(def (words string)
  (let loop ((chars (string->list string)) (word []) (words []))
    (define (flush) (if (null? word) words (cons (list->string (reverse word)) words)))
    (cond
     ((null? chars) (reverse (flush)))
     ((char-whitespace? (car chars)) (loop (cdr chars) [] (flush)))
     (else (loop (cdr chars) (cons (car chars) word) words)))))

(def (lines string)
  (let loop ((chars (string->list string)) (line []) (lines []))
    (cond
     ((null? chars) (reverse (cons (list->string (reverse line)) lines)))
     ((char=? (car chars) #\newline) (loop (cdr chars) [] (cons (list->string (reverse line)) lines)))
     (else (loop (cdr chars) (cons (car chars) line) lines)))))

;;; The tree

;; The parent of id among the ids: the longest id that is a directory above it.
(def (parent-id id known)
  (let loop ((i (- (string-length id) 1)))
    (cond
     ((<= i 0) #f)
     ((and (char=? (string-ref id i) #\/) (hash-get known (substring id 0 i)))
      (substring id 0 i))
     (else (loop (- i 1))))))

;; A node is [published-id label children path]. Group by navigation path,
;; since a library module may have moved since its URL was published.
(def (nav-tree ids titles sections paths)
  (let ((known (make-hash-table))
        (children (make-hash-table))
        (roots []))
    (vector-for-each
      (lambda (path id title) (hash-put! known path (cons id title)))
      paths ids titles)
    (vector-for-each
      (lambda (path section)
        (let (parent (or (parent-id path known)
                         (and (string? section) (not (equal? path section)) section)))
          (if parent
            (hash-put! children parent (cons path (hash-ref children parent [])))
            (set! roots (cons path roots)))))
      paths sections)
    ;; Below std, show the relative module name and alphabetize each level.
    ;; Other sections use the page titles and reading order from doc/nav.ss.
    (let nodes ((parent #f) (paths roots))
      (let (library? (and parent (or (equal? parent "std") (string-starts? "std/" parent))))
        (map (lambda (path)
               (let* ((entry (hash-ref known path))
                      (label (if library?
                               (substring path (+ 1 (string-length parent)) (string-length path))
                               (cdr entry))))
                 [(car entry) label (nodes path (hash-ref children path [])) path]))
             (if library? (list-sort string<? paths) (reverse paths)))))))

;;; Search

(defstruct entry (id title text title-key text-key))

(def entries [])

;; Keeps the pages to search, from the vectors of their ids, titles and texts.
(def (load-index! ids titles texts)
  (set! entries
    (vector->list
     (vector-map (lambda (id title text)
                   (make-entry id title text (string-downcase title) (string-downcase text)))
                 ids titles texts)))
  (length entries))

;; The text around position in text, on one line.
(def (snippet text position width)
  (let* ((start (max 0 (- position (quotient width 3))))
         (end (min (string-length text) (+ start width)))
         (piece (list->string
                 (map (lambda (c) (if (char-whitespace? c) #\space c))
                      (string->list (substring text start end))))))
    (string-append (if (> start 0) "…" "") piece (if (< end (string-length text)) "…" ""))))

;; The pages that have all the words of query, best first, at most limit of them, as
;; [id title snippet]. A word in the title or the id counts most.
(def (search query (limit 30))
  (let (terms (words (string-downcase query)))
    (if (null? terms) []
        (let* ((scored
                (filter-map
                 (lambda (entry)
                   (let loop ((terms terms) (score 0) (first #f))
                     (if (null? terms)
                       (cons score [(entry-id entry) (entry-title entry)
                                    (if first (snippet (entry-text entry) first 140) "")])
                       (let* ((term (car terms))
                              (in-title (string-find term (entry-title-key entry)))
                              (in-id (string-find term (entry-id entry)))
                              (in-text (string-find term (entry-text-key entry))))
                         (and (or in-title in-id in-text)
                              (loop (cdr terms)
                                    (+ score
                                       (if in-title 10 0)
                                       (if (and in-title (= in-title 0)) 5 0)
                                       (if in-id 6 0)
                                       (if in-text 1 0))
                                    (or first in-text)))))))
                 entries))
               (sorted (list-sort (lambda (a b) (> (car a) (car b))) scored)))
          (let take ((results sorted) (n 0))
            (if (or (null? results) (= n limit)) []
                (cons (cdar results) (take (cdr results) (+ n 1)))))))))

;;; Examples

;; What an example sends to the REPL. In an example with prompts, the lines that start
;; with "> " and those that continue them with two spaces are the input, without the
;; prompt; the others are results. An example without prompts is all input.
(def (example-input code)
  (let (all (lines code))
    (if (not (find (lambda (line) (string-starts? "> " line)) all))
      (let (n (string-length code))
        (if (and (> n 0) (char=? (string-ref code (- n 1)) #\newline))
          code (string-append code "\n")))
      (let loop ((lines all) (input? #f) (out []))
        (cond
         ((null? lines) (apply string-append (reverse out)))
         ((string-starts? "> " (car lines))
          (loop (cdr lines) #t
                (cons (string-append (substring (car lines) 2 (string-length (car lines))) "\n") out)))
         ((and input? (string-starts? "  " (car lines)))
          (loop (cdr lines) #t
                (cons (string-append (substring (car lines) 2 (string-length (car lines))) "\n") out)))
         (else (loop (cdr lines) #f out)))))))
