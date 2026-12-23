;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Differences between two texts: by character, by line, and as a unified diff.
;;;
;;; The character diff and its cleanups follow go-diff (https://github.com/sergi/go-diff),
;;; Copyright (c) 2012-2016 The go-diff authors, a port of Google's diff-match-patch,
;;; Copyright (c) 2006 Google Inc. go-diff has this licence:
;;;
;;; Permission is hereby granted, free of charge, to any person obtaining a copy of this
;;; software and associated documentation files (the "Software"), to deal in the Software
;;; without restriction, including without limitation the rights to use, copy, modify, merge,
;;; publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons
;;; to whom the Software is furnished to do so, subject to the following conditions:
;;;
;;; The above copyright notice and this permission notice shall be included in all copies or
;;; substantial portions of the Software.
;;;
;;; THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED,
;;; INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR
;;; PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE
;;; FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR
;;; OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
;;; DEALINGS IN THE SOFTWARE.
(import (only-in :std/list/list append-map take)
        :std/string/misc)
(export string-diff
        line-diff
        diff-cleanup-semantic
        diff-cleanup-efficiency
        unified-diff)

;;; A diff is a list of edits, (equal . text), (delete . text) or (insert . text), in order.
;;; Without its inserts it spells the old text, without its deletes the new one.

(def (string-diff (old : :string)
                  (new : :string)
                  timeout: (timeout :? :real := #f))
  => (AList :symbol :string)
  (edits old new #t (and timeout (+ (now) timeout))))

(def (line-diff (old : :string)
                (new : :string)
                timeout: (timeout :? :real := #f))
  => (AList :symbol :string)
  (let* ((deadline (and timeout (+ (now) timeout)))
         ((values olds news lines) (lines->strings old new)))
    (append-map
     (lambda (edit)
       (map (lambda (c) (cons (car edit) (vector-ref lines (char->index c))))
            (string->list (cdr edit))))
     (edits olds news #f deadline))))

(def (now)
  => :real
  (time->seconds (current-time)))

(def (expired? (deadline :? :real))
  => :boolean
  (and deadline (>= (now) deadline)))

;;; Edits

(def (changed-kind? kind)
  => :boolean
  (not (eq? kind 'equal)))

;; Prepend an edit to a list of them, unless it has no text. (Inside this module the type of a
;; list is declared, not checked: checking it takes a walk over the list.)
(def (cons-edit (kind : :symbol)
                (text : :string)
                (edits :- (AList :symbol :string)))
  => (:- (AList :symbol :string))
  (if (string-empty? text)
    edits
    (cons (cons kind text) edits)))

(def (string-tail (s : :string)
                  (start : :fixnum))
  => :string
  (substring s start (string-length s)))

;; s without its last n characters
(def (string-chop (s : :string)
                  (n : :fixnum))
  => :string
  (substring s 0 (fx- (string-length s) n)))

;; the last n characters of s
(def (string-end (s : :string)
                 (n : :fixnum))
  => :string
  (string-tail s (fx- (string-length s) n)))

;;; The diff

(def (edits (a : :string)
            (b : :string)
            (by-lines? : :boolean)
            (deadline :? :real))
  => (:- (AList :symbol :string))
  (if (string=? a b)
    (cons-edit 'equal a [])
    (let* ((prefix (string-prefix-length a b))
           (start (substring a 0 prefix))
           (a (string-tail a prefix))
           (b (string-tail b prefix))
           (suffix (string-suffix-length a b))
           (end (string-end a suffix)))
      (merge-edits
       (cons-edit 'equal start
                  (append (changed-edits (string-chop a suffix) (string-chop b suffix)
                                         by-lines? deadline)
                          (cons-edit 'equal end [])))))))

;; The edits of two texts that start and end differently.
(def (changed-edits (a : :string)
                    (b : :string)
                    (by-lines? : :boolean)
                    (deadline :? :real))
  => (:- (AList :symbol :string))
  (let* ((a-longer? (fx> (string-length a) (string-length b)))
         (long (if a-longer? a b))
         (short (if a-longer? b a))
         (kind (if a-longer? 'delete 'insert)))
    (cond
     ((string-empty? short)
      (cons-edit kind long []))
     ((expired? deadline)
      [(cons 'delete a) (cons 'insert b)])
     ((string-contains long short)
      => (lambda (i)
           (cons-edit kind (substring long 0 i)
                      (cons (cons 'equal short)
                            (cons-edit kind (string-tail long (fx+ i (string-length short))) [])))))
     ((fx= (string-length short) 1)
      [(cons 'delete a) (cons 'insert b)])
     ;; The shortcut may miss the smallest diff, so take it only when time matters.
     ((and deadline (half-match long short deadline))
      => (lambda (match)
           (with ([long1 long2 short1 short2 common] match)
             (let ((values a1 a2 b1 b2)
                   (if a-longer?
                     (values long1 long2 short1 short2)
                     (values short1 short2 long1 long2)))
               (append (edits a1 b1 by-lines? deadline)
                       (cons (cons 'equal common)
                             (edits a2 b2 by-lines? deadline)))))))
     ;; The search may have used up the time.
     ((expired? deadline)
      [(cons 'delete a) (cons 'insert b)])
     ((and by-lines? (fx> (string-length a) 100) (fx> (string-length b) 100))
      (edits-by-lines a b deadline))
     ((bisect a b deadline)
      => (lambda (split)
           (with ([x . y] split)
             (append (edits (substring a 0 x) (substring b 0 y) #f deadline)
                     (edits (string-tail a x) (string-tail b y) #f deadline)))))
     (else
      [(cons 'delete a) (cons 'insert b)]))))

;; Compare whole lines first, and then the characters of the lines that changed.
(def (edits-by-lines (a : :string)
                     (b : :string)
                     (deadline :? :real))
  => (:- (AList :symbol :string))
  (let ((values as bs lines) (lines->strings a b))
    (def (expand edit)
      (cons (car edit) (strings->lines (cdr edit) lines)))
    (let loop ((rest (diff-cleanup-semantic (map expand (edits as bs #f deadline))))
               (deleted "") (inserted "") (blocks []))
      (def (settled)
        (cons (if (or (string-empty? deleted) (string-empty? inserted))
                (cons-edit 'delete deleted (cons-edit 'insert inserted []))
                (edits deleted inserted #f deadline))
              blocks))
      (match rest
        ([] (concatenate (reverse (settled))))
        ([[kind . text] . rest]
         (case kind
           ((delete) (loop rest (string-append deleted text) inserted blocks))
           ((insert) (loop rest deleted (string-append inserted text) blocks))
           (else (loop rest "" "" (cons [(cons 'equal text)] (settled))))))))))

;; A substring of both that is at least half as long as the longer text:
;; what is before and after it in long, the same in short, and the substring, or #f,
;; also when the time is up.
(def (half-match (long     : :string)
                 (short    : :string)
                 (deadline : :real))
  => (:- (Maybe (List :string)))
  (let (n (string-length long))
    (and (fx>= n 4)
         (fx>= (fx* 2 (string-length short)) n)
         (let ((match1 (half-match-at long short (fxquotient (fx+ n 3) 4) deadline))
               (match2 (half-match-at long short (fxquotient (fx+ n 1) 2) deadline)))
           (if (and match1 match2)
             (if (fx> (string-length (last match1)) (string-length (last match2))) match1 match2)
             (or match1 match2))))))

;; The longest one that holds the quarter of long from i on.
(def (half-match-at (long     : :string)
                    (short    : :string)
                    (i        : :fixnum)
                    (deadline : :real))
  => (:- (Maybe (List :string)))
  (let* ((n (string-length long))
         (seed (substring long i (fx+ i (fxquotient n 4))))
         (before (substring long 0 i))
         (after (string-tail long i)))
    ;; A seed that repeats itself is found almost everywhere, and each place is compared.
    (let loop ((j (string-contains short seed)) (size 0) (best #f))
      (cond
       ((expired? deadline) #f)
       (j
        (let* ((prefix (string-prefix-length after (string-tail short j)))
               (suffix (string-suffix-length before (substring short 0 j)))
               (next (string-contains short seed (fx1+ j)))
               (found (fx+ prefix suffix)))
          (if (fx> found size)
            (loop next found
                  [(string-chop before suffix)
                   (string-tail after prefix)
                   (substring short 0 (fx- j suffix))
                   (string-tail short (fx+ j prefix))
                   (substring short (fx- j suffix) (fx+ j prefix))])
            (loop next size best))))
       (else
        (and (fx>= (fx* 2 size) n) best))))))

;; Myers, "An O(ND) Difference Algorithm and Its Variations" (1986): walk from both ends at once
;; until the paths meet. => (x . y) to split a and b at, or #f if they have nothing in common
;; or the time is up.
;; The path from the end is the path from the start of the reversed texts.
(def (bisect (a : :string)
             (b : :string)
             (deadline :? :real))
  => (Maybe (Pair :fixnum :fixnum))
  (let* ((most (fxquotient (fx+ (string-length a) (string-length b) 1) 2))
         (delta (fx- (string-length a) (string-length b)))
         (ra (string-reverse a))
         (rb (string-reverse b))
         ;; the furthest x on each diagonal k = x - y, at index most + k
         (front (make-vector (fx+ (fx* 2 most) 2) -1))
         (back (make-vector (fx+ (fx* 2 most) 2) -1)))
    (vector-set! front (fx1+ most) 0)
    (vector-set! back (fx1+ most) 0)
    (let loop ((d 0) (low1 0) (high1 0) (low2 0) (high2 0))
      (if (or (fx>= d most)
              (and (fxzero? (fxand d 15)) (expired? deadline)))
        #f
        (let ((values low1 high1 k)
              (advance! a b front back most d low1 high1 (fxodd? delta)))
          (if k
            (let (x (vector-ref front (fx+ most k)))
              (cons x (fx- x k)))
            (let ((values low2 high2 k)
                  (advance! ra rb back front most d low2 high2 (fxeven? delta)))
              (if k
                (let (x (vector-ref front (fx+ most (fx- delta k))))
                  (cons x (fx- x (fx- delta k))))
                (loop (fx1+ d) low1 high1 low2 high2)))))))))

;; Extend the paths of v by one edit, to d of them. low and high are how many diagonals at
;; each side have run off the text. => both again, and the diagonal that met a path of other or #f
(def (advance! (a       : :string)
               (b       : :string)
               (v       : :vector)
               (other   : :vector)
               (most    : :fixnum)
               (d       : :fixnum)
               (low     : :fixnum)
               (high    : :fixnum)
               (check?  : :boolean))
  (let* ((la (string-length a))
         (lb (string-length b))
         (delta (fx- la lb)))
    (let loop ((k (fx- low d)) (low low) (high high))
      (if (fx> k (fx- d high))
        (values low high #f)
        (let* ((i (fx+ most k))
               ;; from the diagonal above or below, whichever got further
               (start (if (or (fx= k (fx- d))
                              (and (not (fx= k d))
                                   (fx< (vector-ref v (fx1- i)) (vector-ref v (fx1+ i)))))
                        (vector-ref v (fx1+ i))
                        (fx1+ (vector-ref v (fx1- i)))))
               (x (let snake ((x start) (y (fx- start k)))
                    (if (and (fx< x la) (fx< y lb) (char=? (string-ref a x) (string-ref b y)))
                      (snake (fx1+ x) (fx1+ y))
                      x)))
               (j (fx+ most (fx- delta k))))
          (vector-set! v i x)
          (cond
           ((fx> x la)
            (loop (fx+ k 2) low (fx+ high 2)))
           ((fx> (fx- x k) lb)
            (loop (fx+ k 2) (fx+ low 2) high))
           ((and check?
                 (fx>= j 0)
                 (fx< j (fx* 2 most))
                 (let (x2 (vector-ref other j))
                   (and (not (fx= x2 -1)) (fx>= (fx+ x x2) la))))
            (values low high k))
           (else
            (loop (fx+ k 2) low high))))))))

;;; Lines as characters: each distinct line of the two texts gets a character of its own,
;;; so that the same algorithm compares lines.

;; => two strings of such characters, and the vector of lines they stand for
(def (lines->strings (a : :string)
                     (b : :string))
  (let ((indexes (make-hash-table-string)) (lines []) (count 0))
    (def (index-of line)
      (or (hash-get indexes line)
          (let (index count)
            (hash-put! indexes line index)
            (set! lines (cons line lines))
            (set! count (fx1+ count))
            index)))
    (def (encode text)
      (list->string (map (lambda (line) (index->char (index-of line))) (split-lines text))))
    (let* ((as (encode a)) (bs (encode b)))
      (values as bs (list->vector (reverse lines))))))

(def (strings->lines (s : :string)
                     (lines : :vector))
  => :string
  (string-concatenate (map (lambda (c) (vector-ref lines (char->index c))) (string->list s))))

;; The surrogates, #xD800 to #xDFFF, aren't characters.
(def (index->char (i : :fixnum))
  => :char
  (let (code (if (fx< i #xD800) i (fx+ i #x800)))
    (if (fx> code #x10FFFF)
      (error "too many distinct lines to compare" i)
      (integer->char code))))

(def (char->index (c : :char))
  => :fixnum
  (let (code (char->integer c))
    (if (fx< code #xD800) code (fx- code #x800))))

;; The lines of a text, each with its newline.
(def (split-lines (text : :string))
  => (:- (List :string))
  (let (n (string-length text))
    (let loop ((start 0) (i 0) (lines []))
      (cond
       ((fx= i n)
        (reverse (if (fx= start n) lines (cons (substring text start n) lines))))
       ((char=? (string-ref text i) #\newline)
        (loop (fx1+ i) (fx1+ i) (cons (substring text start (fx1+ i)) lines)))
       (else
        (loop start (fx1+ i) lines))))))

;;; Cleanups

;; Join neighbours of a kind, put what deletes and inserts between two equal texts have in common
;; into those, and shift an edit over an equal text where that saves one.
(def (merge-edits (diff :- (AList :symbol :string)))
  => (:- (AList :symbol :string))
  (let ((values diff shifted?) (shift-edits (join-edits diff)))
    (if shifted?
      (merge-edits diff)
      diff)))

(def (join-edits (diff :- (AList :symbol :string)))
  => (:- (AList :symbol :string))
  (let loop ((rest diff) (deleted []) (inserted []) (done []))
    (match rest
      ([['delete . text] . rest]
       (loop rest (cons text deleted) inserted done))
      ([['insert . text] . rest]
       (loop rest deleted (cons text inserted) done))
      (else
       (let* ((old (string-concatenate (reverse deleted)))
              (new (string-concatenate (reverse inserted)))
              (prefix (string-prefix-length old new))
              (done (join-equal (substring old 0 prefix) done))
              (old (string-tail old prefix))
              (new (string-tail new prefix))
              (suffix (string-suffix-length old new))
              (end (string-end old suffix))
              (done (cons-edit 'insert (string-chop new suffix)
                               (cons-edit 'delete (string-chop old suffix) done))))
         (match rest
           ([] (reverse (join-equal end done)))
           ([[_ . text] . rest]
            (loop rest [] [] (join-equal (string-append end text) done)))))))))

;; Prepend an equal text to the edits done, or append it to the equal text that is first there.
(def (join-equal (text : :string)
                 (done :- (AList :symbol :string)))
  => (:- (AList :symbol :string))
  (match done
    ([['equal . before] . done]
     (cons (cons 'equal (string-append before text)) done))
    (else
     (cons-edit 'equal text done))))

;; x[yx]z => [xy]xz and x[zy]z => xz[yz], where the edit is alone between equal texts
(def (shift-edits (diff :- (AList :symbol :string)))
  (let loop ((rest diff) (done []) (shifted? #f))
    (match rest
      ([] (values (reverse done) shifted?))
      ([['equal . before] [(? changed-kind? kind) . text] ['equal . after] . rest]
       (cond
        ((string-suffix? before text)
         (loop (cons (cons 'equal (string-append before after)) rest)
               (cons (cons kind (string-append before (string-chop text (string-length before)))) done)
               #t))
        ((string-prefix? after text)
         (loop rest
               (cons* (cons kind (string-append (string-tail text (string-length after)) after))
                      (cons 'equal (string-append before after))
                      done)
               #t))
        (else
         (loop (cons (cons 'equal after) rest)
               (cons* (cons kind text) (cons 'equal before) done)
               shifted?))))
      ([edit . rest]
       (loop rest (cons edit done) shifted?)))))

;; Move edits from done back to rest until done is mark, a tail of it.
(def (rewind (done :- (AList :symbol :string))
             (rest :- (AList :symbol :string))
             (mark :- (AList :symbol :string)))
  => (:- (AList :symbol :string))
  (if (eq? done mark)
    rest
    (rewind (cdr done) (cons (car done) rest) mark)))

;; Make a diff easier to read: a few characters that happen to be the same between two larger
;; changes are deleted and inserted too, and changes begin and end at words where they can.
(def (diff-cleanup-semantic (diff : (AList :symbol :string))
                            measure: (measure :~ procedure? := string-length))
  => (AList :symbol :string)
  (extract-overlaps (align-edits (drop-small-equals diff)) measure))

;; Do away with an equal text that is no longer than the edits on each side of it.
;; equals has the tail of done that begins with it for each equal text there, the last one first.
(def (drop-small-equals (diff :- (AList :symbol :string)))
  => (:- (AList :symbol :string))
  (let loop ((rest diff) (done []) (equals []) (last "")
             (inserted1 0) (deleted1 0) (inserted2 0) (deleted2 0) (changed? #f))
    (match rest
      ([] (if changed? (merge-edits (reverse done)) diff))
      ([[kind . text] . more]
       (if (eq? kind 'equal)
         (let (done (cons (car rest) done))
           (loop more done (cons done equals) text inserted2 deleted2 0 0 changed?))
         (let* ((size (string-length last))
                (n (string-length text))
                (inserted2 (if (eq? kind 'insert) (fx+ inserted2 n) inserted2))
                (deleted2 (if (eq? kind 'delete) (fx+ deleted2 n) deleted2)))
           (if (and (fx> size 0)
                    (fx<= size (fxmax inserted1 deleted1))
                    (fx<= size (fxmax inserted2 deleted2)))
             ;; The equal text before it has other neighbours now, so look at that one again.
             (let* ((before (cdar equals))
                    (equals (if (pair? (cdr equals)) (cddr equals) []))
                    (mark (if (pair? equals) (car equals) []))
                    (rest (cons* (cons 'delete last)
                                 (cons 'insert last)
                                 (cdr (rewind done rest before)))))
               (loop (rewind before rest mark) mark equals "" 0 0 0 0 #t))
             (loop more (cons (car rest) done) equals last
                   inserted1 deleted1 inserted2 deleted2 changed?))))))))

;; Slide each edit that is alone between equal texts to where it reads best.
(def (align-edits (diff :- (AList :symbol :string)))
  => (:- (AList :symbol :string))
  (let loop ((rest diff) (done []))
    (match rest
      ([] (reverse done))
      ([['equal . before] [(? changed-kind? kind) . text] ['equal . after] . rest]
       (let* ((whole (string-append before text after))
              (size (string-length text))
              (start (best-start whole (string-length before) size)))
         (loop (cons-edit 'equal (string-tail whole (fx+ start size)) rest)
               (cons (cons kind (substring whole start (fx+ start size)))
                     (cons-edit 'equal (substring whole 0 start) done)))))
      ([edit . rest]
       (loop rest (cons edit done))))))

;; The size characters of whole from start on are an edit. Of all the places it could be instead,
;; the last one with the best boundaries.
(def (best-start (whole : :string)
                 (start : :fixnum)
                 (size  : :fixnum))
  => :fixnum
  (def (same? i)
    (char=? (string-ref whole i) (string-ref whole (fx+ i size))))
  (let (n (string-length whole))
    (let loop ((i (let left ((i start))
                    (if (and (fx> i 0) (fx> i (fx- start size)) (same? (fx1- i)))
                      (left (fx1- i))
                      i)))
               (best start)
               (best-score -1))
      (let* ((score (fx+ (boundary-score whole i) (boundary-score whole (fx+ i size))))
             (better? (fx>= score best-score))
             (best (if better? i best)))
        (if (and (fx< (fx+ i size) n) (same? i))
          (loop (fx1+ i) best (if better? score best-score))
          (: best :fixnum))))))

;; How well a text reads when it is cut before the character at i.
(def (boundary-score (text : :string)
                     (i    : :fixnum))
  => :fixnum
  (def (char-at? i c)
    (and (fx>= i 0) (fx< i (string-length text)) (char=? (string-ref text i) c)))
  (def (word? c)
    (or (char<=? #\a c #\z) (char<=? #\A c #\Z) (char<=? #\0 c #\9)))
  (def (white? c)
    (memv c '(#\space #\tab #\newline #\return #\page)))
  (def (line-end? c)
    (memv c '(#\newline #\return)))
  ;; a newline that ends an empty line before i, or that one which begins at i ends
  (def (after-blank?)
    (and (char-at? (fx1- i) #\newline)
         (char-at? (if (char-at? (fx- i 2) #\return) (fx- i 3) (fx- i 2)) #\newline)))
  (def (before-blank?)
    (let (j (if (char-at? i #\return) (fx1+ i) i))
      (and (char-at? j #\newline)
           (char-at? (if (char-at? (fx1+ j) #\return) (fx+ j 2) (fx1+ j)) #\newline))))
  (if (or (fxzero? i) (fx= i (string-length text)))
    6
    (let ((before (string-ref text (fx1- i))) (after (string-ref text i)))
      (cond
       ((or (after-blank?) (before-blank?)) 5)
       ((or (line-end? before) (line-end? after)) 4)
       ((and (not (word? before)) (not (white? before)) (white? after)) 3)
       ((or (white? before) (white? after)) 2)
       ((and (word? before) (word? after)) 0)
       (else 1)))))

;; Where the end of what is deleted is the start of what is inserted, or the other way around,
;; keep that part, if it is at least half of either.
(def (extract-overlaps (diff    :- (AList :symbol :string))
                       (measure : :procedure))
  => (:- (AList :symbol :string))
  (def (enough? common old new)
    (>= (* 2 (measure common)) (min (string-length old) (string-length new))))
  (let loop ((rest diff) (done []))
    (match rest
      ([] (reverse done))
      ([['delete . old] ['insert . new] . rest]
       (let* ((n1 (overlap-length old new))
              (n2 (overlap-length new old))
              (common (if (fx>= n1 n2) (substring new 0 n1) (substring old 0 n2))))
         (loop rest
               (cond
                ((or (string-empty? common) (not (enough? common old new)))
                 (cons* (cons 'insert new) (cons 'delete old) done))
                ((fx>= n1 n2)
                 (cons-edit 'insert (string-tail new n1)
                            (cons (cons 'equal common)
                                  (cons-edit 'delete (string-chop old n1) done))))
                (else
                 (cons-edit 'delete (string-tail old n2)
                            (cons (cons 'equal common)
                                  (cons-edit 'insert (string-chop new n2) done))))))))
      ([edit . rest]
       (loop rest (cons edit done))))))

;; The length of the longest end of a that b starts with.
(def (overlap-length (a : :string)
                     (b : :string))
  => :fixnum
  (let* ((n (fxmin (string-length a) (string-length b)))
         (a (string-end a n))
         (b (substring b 0 n)))
    ;; Look for the end of a in b, a longer end each time it is found.
    (let loop ((best 0) (size 1))
      (let (i (and (fx<= size n) (string-contains b (string-end a size))))
        (if i
          (let (size (fx+ i size))
            (if (string=? (string-end a size) (substring b 0 size))
              (loop size (fx1+ size))
              (loop best size)))
          (: best :fixnum))))))

;; Leave fewer edits: a short equal text among enough of them is deleted and inserted too.
(def (diff-cleanup-efficiency (diff : (AList :symbol :string))
                              edit-cost: (edit-cost : :fixnum := 4)
                              measure: (measure :~ procedure? := string-length))
  => (AList :symbol :string)
  (def (count . flags)
    (length (filter identity flags)))
  ;; last is a short equal text; insert1? and delete1? say what is before it, insert2? and
  ;; delete2? what is after it. equals is as above, back to start.
  (let loop ((rest diff) (done []) (start []) (equals []) (last "")
             (insert1? #f) (delete1? #f) (insert2? #f) (delete2? #f) (changed? #f))
    (match rest
      ([] (if changed? (merge-edits (reverse done)) diff))
      ([[kind . text] . more]
       (if (eq? kind 'equal)
         (let (done (cons (car rest) done))
           (if (and (or insert2? delete2?) (< (measure text) edit-cost))
             (loop more done start (cons done equals) text insert2? delete2? #f #f changed?)
             (loop more done done [] "" #f #f #f #f changed?)))
         (let ((insert2? (or insert2? (eq? kind 'insert)))
               (delete2? (or delete2? (eq? kind 'delete))))
           (if (and (not (string-empty? last))
                    (let (sides (count insert1? delete1? insert2? delete2?))
                      (or (fx= sides 4)
                          (and (fx= sides 3) (< (* 2 (measure last)) edit-cost)))))
             (let* ((before (cdar equals))
                    (rest (cdr (rewind done rest before)))
                    (deleted (cons 'delete last))
                    (inserted (cons 'insert last)))
               (if (and insert1? delete1?)
                 ;; Nothing changes for the equal text before it.
                 (loop rest (cons* inserted deleted before) start [] "" #f #f #t #t #t)
                 (let* ((equals (if (pair? (cdr equals)) (cddr equals) []))
                        (mark (if (pair? equals) (car equals) start)))
                   (loop (rewind before (cons* deleted inserted rest) mark)
                         mark start equals "" #f #f #f #f #t))))
             (loop more (cons (car rest) done) start equals last
                   insert1? delete1? insert2? delete2? changed?))))))))

;;; The unified format

(def (unified-diff (old : :string)
                   (new : :string)
                   old-name: (old-name : :string := "old")
                   new-name: (new-name : :string := "new")
                   context: (context :~ fx>=0? :- :fixnum := 3)
                   timeout: (timeout :? :real := #f))
  => :string
  (let* ((lines (line-diff old new timeout: timeout))
         (hunks (diff-hunks lines context)))
    (if (null? hunks)
      ""
      (call-with-output-string
       (lambda (port)
         (for-each (cut display <> port) ["--- " old-name "\n+++ " new-name "\n"])
         (for-each (cut write-hunk <> port) hunks))))))

;; A part of a line diff with changes and the context around them: (old-line new-line . edits)
(deftype Hunk (Pair :fixnum (Pair :fixnum (AList :symbol :string))))

(def (diff-hunks (lines   :- (AList :symbol :string))
                 (context : :fixnum))
  => (:- (List Hunk))
  ;; More context than there are lines is all of them, and twice that is still a fixnum.
  (let (context (fxmin context (length lines)))
    ;; run, a tail of lines, begins with the last n lines that were equal in a row, at most
    ;; context of them; after those comes rest.
    ;; hunk: edits, last one first, or #f outside one; equals: how many of those at its end are equal.
    (let loop ((rest lines) (old-line 1) (new-line 1) (run lines) (n 0) (hunk #f) (equals 0) (hunks []))
      (def (close)
        (let (edits (list-tail (cddr hunk) (fxmax 0 (fx- equals context))))
          (cons (cons* (car hunk) (cadr hunk) (reverse edits)) hunks)))
      (def (open)
        (cons* (fx- old-line n) (fx- new-line n) (reverse (take run n))))
      (match rest
        ([] (reverse (if hunk (close) hunks)))
        ([(and edit [kind . _]) . rest]
         (let ((next-old (if (eq? kind 'insert) old-line (fx1+ old-line)))
               (next-new (if (eq? kind 'delete) new-line (fx1+ new-line))))
           (if (eq? kind 'equal)
             (let* ((full? (fx= n context))
                    (run (if full? (cdr run) run))
                    (n (if full? n (fx1+ n))))
               (cond
                ((not hunk)
                 (loop rest next-old next-new run n #f 0 hunks))
                ((fx= equals (fx* 2 context))
                 ;; too far from the last change
                 (loop rest next-old next-new run n #f 0 (close)))
                (else
                 (loop rest next-old next-new run n
                       (cons* (car hunk) (cadr hunk) edit (cddr hunk)) (fx1+ equals) hunks))))
             (let (hunk (or hunk (open)))
               (loop rest next-old next-new rest 0
                     (cons* (car hunk) (cadr hunk) edit (cddr hunk)) 0 hunks)))))))))

(def (write-hunk (hunk :- Hunk)
                 (port : :port))
  => :void
  (with ([old-line new-line . edits] hunk)
    (def (lines-of kind)
      (length (filter (lambda (edit) (memq (car edit) ['equal kind])) edits)))
    ;; A range of no lines names the line before it.
    (def (range line count)
      (cond
       ((fx= count 1) (number->string line))
       ((fxzero? count) (string-append (number->string (fx1- line)) ",0"))
       (else (string-append (number->string line) "," (number->string count)))))
    (for-each (cut display <> port)
              ["@@ -" (range old-line (lines-of 'delete))
               " +" (range new-line (lines-of 'insert)) " @@\n"])
    (for-each
     (lambda (edit)
       (with ([kind . line] edit)
         (display (case kind ((delete) "-") ((insert) "+") (else " ")) port)
         (display line port)
         (unless (string-suffix? "\n" line)
           (display "\n\\ No newline at end of file\n" port))))
     edits)))
