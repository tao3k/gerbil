;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; :std/text/diff tests
(import :std/test
        :std/string/misc
        ./diff)
(export diff-test)

;; The old text of a diff (kind delete), or the new one (kind insert).
(def (text-of diff kind)
  (string-concatenate
   (map cdr (filter (lambda (edit) (memq (car edit) ['equal kind])) diff))))

(def (random-text alphabet n)
  (list->string
   (map (lambda (_) (string-ref alphabet (random-integer (string-length alphabet)))) (iota n))))

;; Some characters of text replaced, deleted or doubled.
(def (changed text alphabet)
  (string-concatenate
   (map (lambda (c)
          (case (random-integer 12)
            ((0) "")
            ((1) (random-text alphabet 1))
            ((2) (string c c))
            (else (string c))))
        (string->list text))))

(def (cost diff)
  (foldl (lambda (edit sum) (if (eq? (car edit) 'equal) sum (+ sum (string-length (cdr edit)))))
         0 diff))

;; The length of the smallest diff, by dynamic programming.
(def (smallest-cost a b)
  (let loop ((i 0) (row (iota (fx1+ (string-length b)))))
    (if (fx= i (string-length a))
      (last row)
      (loop (fx1+ i)
            (let next ((j 0) (above row) (left (fx1+ i)) (out [(fx1+ i)]))
              (if (fx= j (string-length b))
                (reverse out)
                (let (cell (if (char=? (string-ref a i) (string-ref b j))
                             (car above)
                             (fx1+ (min left (cadr above)))))
                  (next (fx1+ j) (cdr above) cell (cons cell out)))))))))

(def diff-test
  (test-suite "test :std/text/diff"
    (test-case "string-diff"
      (check (string-diff "" "") => [])
      (check (string-diff "abc" "abc") => '((equal . "abc")))
      (check (string-diff "" "abc") => '((insert . "abc")))
      (check (string-diff "abc" "") => '((delete . "abc")))
      (check (string-diff "a" "b") => '((delete . "a") (insert . "b")))
      (check (string-diff "abc" "ab123c") => '((equal . "ab") (insert . "123") (equal . "c")))
      (check (string-diff "a123bc" "abc") => '((equal . "a") (delete . "123") (equal . "bc")))
      (check (string-diff "Apples are a fruit." "Bananas are also fruit.")
             => '((delete . "Apple") (insert . "Banana") (equal . "s are a")
                  (insert . "lso") (equal . " fruit.")))
      (check (string-diff "größe" "grüße")
             => '((equal . "gr") (delete . "ö") (insert . "ü") (equal . "ße"))))

    (test-case "diffs spell both texts, and are smallest without a timeout"
      (for-each
       (lambda (_)
         (let* ((alphabet "ab c\n")
                (old (random-text alphabet (random-integer 40)))
                (new (if (zero? (random-integer 3))
                       (random-text alphabet (random-integer 40))
                       (changed old alphabet)))
                (diff (string-diff old new))
                (check-texts
                 (lambda (diff)
                   (check (text-of diff 'delete) => old)
                   (check (text-of diff 'insert) => new))))
           (check (cost diff) => (smallest-cost old new))
           (for-each check-texts
                     [diff
                      (string-diff old new timeout: 10)
                      (line-diff old new)
                      (diff-cleanup-semantic diff)
                      (diff-cleanup-efficiency diff)])))
       (iota 200)))

    (test-case "large texts"
      (let* ((old (random-text "abcdefgh \n" 3000))
             (new (changed old "abcdefgh \n"))
             (diff (string-diff old new timeout: 10)))
        (check (text-of diff 'delete) => old)
        (check (text-of diff 'insert) => new)
        (check (text-of (diff-cleanup-semantic diff) 'insert) => new))
      ;; No time at all: a diff all the same, only not a small one.
      (let* ((old (random-text "abcdefgh" 3000))
             (new (random-text "abcdefgh" 3000))
             (diff (string-diff old new timeout: 0)))
        (check (text-of diff 'delete) => old)
        (check (text-of diff 'insert) => new)))

    (test-case "a timeout of zero compares only the ends"
      ;; The middle has a half in common, one text inside the other, or lines in common.
      (let (body (make-string 2000 #\a))
        (check (string-diff (string-append "x1" body "2y") (string-append "x3" body "4y") timeout: 0)
               => [(cons 'equal "x")
                   (cons 'delete (string-append "1" body "2"))
                   (cons 'insert (string-append "3" body "4"))
                   (cons 'equal "y")])
        (check (string-diff body (string-append "1" body "2") timeout: 0)
               => [(cons 'delete body) (cons 'insert (string-append "1" body "2"))]))
      (check (string-diff "abc" "abc" timeout: 0) => '((equal . "abc")))
      (check (string-diff "abc" "abxc" timeout: 0) => '((equal . "ab") (insert . "x") (equal . "c")))
      (check (line-diff "a\n1\ns\ns\ns\ns\n2\nz\n" "a\n3\ns\ns\ns\ns\n4\nz\n" timeout: 0)
             => '((equal . "a\n")
                  (delete . "1\n") (delete . "s\n") (delete . "s\n") (delete . "s\n") (delete . "s\n") (delete . "2\n")
                  (insert . "3\n") (insert . "s\n") (insert . "s\n") (insert . "s\n") (insert . "s\n") (insert . "4\n")
                  (equal . "z\n"))))

    (test-case "line-diff"
      (check (line-diff "a\nb\nc\n" "a\nB\nc\n")
             => '((equal . "a\n") (delete . "b\n") (insert . "B\n") (equal . "c\n")))
      (check (line-diff "a\nb" "a\nb\n")
             => '((equal . "a\n") (delete . "b") (insert . "b\n")))
      ;; More distinct lines than there are characters before the surrogates.
      (let* ((lines (map (lambda (i) (string-append (number->string i) "\n")) (iota 60000)))
             (text (string-concatenate lines)))
        (check (length (line-diff text (string-append text "x\n"))) => 60001)
        (check (last (line-diff text (string-append text "x\n"))) => '(insert . "x\n"))))

    (test-case "diff-cleanup-semantic"
      (check (diff-cleanup-semantic []) => [])
      (check (diff-cleanup-semantic
              '((delete . "ab") (insert . "cd") (equal . "12") (delete . "e")))
             => '((delete . "ab") (insert . "cd") (equal . "12") (delete . "e")))
      (check (diff-cleanup-semantic '((delete . "a") (equal . "b") (delete . "c")))
             => '((delete . "abc") (insert . "b")))
      (check (diff-cleanup-semantic
              '((delete . "ab") (equal . "cd") (delete . "e") (equal . "f") (insert . "g")))
             => '((delete . "abcdef") (insert . "cdfg")))
      ;; an edit slides to whole words
      (check (diff-cleanup-semantic
              '((equal . "The c") (insert . "ow and the c") (equal . "at.")))
             => '((equal . "The ") (insert . "cow and the ") (equal . "cat.")))
      ;; the end of what is deleted is the start of what is inserted
      (check (diff-cleanup-semantic '((delete . "abcxxx") (insert . "xxxdef")))
             => '((delete . "abc") (equal . "xxx") (insert . "def")))
      (check (diff-cleanup-semantic '((delete . "xxxabc") (insert . "defxxx")))
             => '((insert . "def") (equal . "xxx") (delete . "abc")))
      (check (diff-cleanup-semantic '((delete . "abcxx") (insert . "xxdef")))
             => '((delete . "abcxx") (insert . "xxdef")))
      (check (diff-cleanup-semantic '((delete . "abcxx") (insert . "xxdef"))
                                    measure: (lambda (s) (* 2 (string-length s))))
             => '((delete . "abc") (equal . "xx") (insert . "def"))))

    (test-case "diff-cleanup-efficiency"
      (check (diff-cleanup-efficiency []) => [])
      (let (diff '((delete . "ab") (insert . "12") (equal . "wxyz") (delete . "cd") (insert . "34")))
        (check (diff-cleanup-efficiency diff) => diff)
        (check (diff-cleanup-efficiency diff edit-cost: 5)
               => '((delete . "abwxyzcd") (insert . "12wxyz34"))))
      (check (diff-cleanup-efficiency
              '((delete . "ab") (insert . "12") (equal . "xyz") (delete . "cd") (insert . "34")))
             => '((delete . "abxyzcd") (insert . "12xyz34")))
      (check (diff-cleanup-efficiency
              '((insert . "12") (equal . "x") (delete . "cd") (insert . "34")))
             => '((delete . "xcd") (insert . "12x34"))))

    (test-case "unified-diff"
      (check (unified-diff "a\n" "a\n") => "")
      (check (unified-diff "a\nb\nc\n" "a\nB\nc\n" old-name: "a/f" new-name: "b/f")
             => "--- a/f\n+++ b/f\n@@ -1,3 +1,3 @@\n a\n-b\n+B\n c\n")
      (check (unified-diff "" "a\n") => "--- old\n+++ new\n@@ -0,0 +1 @@\n+a\n")
      (check (unified-diff "a\n" "") => "--- old\n+++ new\n@@ -1 +0,0 @@\n-a\n")
      (check (unified-diff "a" "a\n")
             => "--- old\n+++ new\n@@ -1 +1 @@\n-a\n\\ No newline at end of file\n+a\n")
      ;; two changes share a hunk when at most twice the context is between them
      (check (unified-diff "1\n2\n3\n4\n" "x\n2\n3\ny\n" context: 1)
             => "--- old\n+++ new\n@@ -1,4 +1,4 @@\n-1\n+x\n 2\n 3\n-4\n+y\n")
      (check (unified-diff "1\n2\n3\n4\n5\n" "x\n2\n3\n4\ny\n" context: 1)
             => "--- old\n+++ new\n@@ -1,2 +1,2 @@\n-1\n+x\n 2\n@@ -4,2 +4,2 @@\n 4\n-5\n+y\n")
      (check (unified-diff "1\n2\n3\n" "1\nx\n2\n3\n" context: 0)
             => "--- old\n+++ new\n@@ -1,0 +2 @@\n+x\n")
      ;; more context than there are lines
      (check (unified-diff "one\ntwo\n" "three\ntwo\n" context: (##greatest-fixnum))
             => "--- old\n+++ new\n@@ -1,2 +1,2 @@\n-one\n+three\n two\n")
      (let* ((lines (map (lambda (i) (string-append (number->string i) "\n")) (iota 50)))
             (old (string-concatenate lines))
             (new (string-append "x\n" old "y\n")))
        (check (unified-diff old new context: (##greatest-fixnum)) => (unified-diff old new context: 50))
        (check (unified-diff old old context: (##greatest-fixnum)) => "")))

    (test-case "unified-diff, with any context, has each change and the lines around it"
      (for-each
       (lambda (_)
         (let* ((alphabet "ab\n\n")
                (old (random-text alphabet 60))
                (new (changed old alphabet))
                (diff (list->vector (line-diff old new)))
                (size (vector-length diff))
                (context (random-integer 6))
                (near-change?
                 (lambda (i)
                   (let loop ((j (max 0 (- i context))))
                     (and (< j (min size (+ i context 1)))
                          (or (not (eq? (car (vector-ref diff j)) 'equal)) (loop (fx1+ j)))))))
                (expected
                 (filter-map
                  (lambda (i)
                    (with ([kind . line] (vector-ref diff i))
                      (and (near-change? i)
                           (string-append (case kind ((delete) "-") ((insert) "+") (else " "))
                                          line
                                          (if (string-suffix? "\n" line) "" "\n\\ No newline at end of file\n")))))
                  (iota size)))
                (patch (unified-diff old new context: context))
                (body (filter (lambda (line) (not (or (string-prefix? "@@" line) (string-prefix? "---" line)
                                                      (string-prefix? "+++" line))))
                              (string-split patch #\newline))))
           (check body => (string-split (string-concatenate expected) #\newline))))
       (iota 100)))))
