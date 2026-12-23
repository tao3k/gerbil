;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Generates libinjection-data.ss, the tables of std/net/waf/libinjection, from
;;; libinjection-go, the release pinned below:
;;;   git clone --depth 1 --branch v0.3.3 https://github.com/corazawaf/libinjection-go /tmp/libinjection-go
;;; Then, from the checkout root:
;;;   ./run.sh gxi src/std/net/waf/libinjection-gen.ss write /tmp/libinjection-go src/std/net/waf/libinjection-data.ss
;;;   ./run.sh gxi src/std/net/waf/libinjection-gen.ss check /tmp/libinjection-go src/std/net/waf/libinjection-data.ss
;;; check regenerates the file in memory and compares it with the one given: it prints "same" and
;;; exits 0, or says where they differ and exits 1. Both refuse input files whose sha256 is not the
;;; pinned one. To update: pin the new release here, write, run the libinjection tests, and review
;;; the table's diff.
(import :std/crypto/digest
        :std/encoding/hex
        :std/format
        (only-in :std/misc/ports read-all-as-u8vector read-all-as-string)
        (only-in :std/string/misc string-trim))
(export main)

;;; The pinned input
(def release "v0.3.3")
(def release-commit "f6c336efc0ddac2597fd27d3b1b7db9c87613e8d")
(def input-sha256
  '(("sqli_data.go" . "89a21b2975ae341f94304cdf629c6145c29b23c6dd20abc85ceb7ad872a11c3e")
    ("xss_decls.go" . "e8ebb49b0fdeccdb2758f33a6d577a29872fe09709f72075df0f8d68e8efa1b7")))
;; what that release holds: a parse that finds other counts is refused
(def keyword-count 9352)
(def event-count 432)

;; a file of the checkout, checked against its pinned sha256
(def (pinned-input (dir : :string) (name : :string))
  => :string
  (let* ((path (path-expand name dir))
         (bytes (call-with-input-file [path: path] read-all-as-u8vector))
         (digest (hex-encode (sha256 bytes)))
         (pinned (cdr (assoc name input-sha256))))
    (unless (equal? digest pinned)
      (error "not the pinned input; pin the new release in libinjection-gen.ss" path digest pinned))
    (utf8->string bytes)))

;; the lines of text from the one starting with `from` up to the one starting with `to`
(def (section (text : :string) (from : :string) (to : :string))
  => :list
  (let loop ((lines (string-split text #\newline)) (in? #f) (acc []))
    (cond
     ((null? lines) (error "section not found" from))
     ((string-prefix? from (car lines)) (loop (cdr lines) #t acc))
     ((and in? (string-prefix? to (car lines))) (reverse acc))
     (in? (loop (cdr lines) #t (cons (car lines) acc)))
     (else (loop (cdr lines) #f acc)))))

;; sqlKeywords: lines of the form "KEY": 'c', (the keys hold no " or \)
(def (sql-keywords (sqli : :string))
  => :list
  (filter-map
   (lambda (line)
     (let (s (string-trim line))
       (and (string-prefix? "\"" s)
            (let* ((end (string-index s #\" 1))
                   (key (substring s 1 end))
                   (rest (substring s (fx1+ end) (string-length s)))
                   ;; gofmt aligns the values: any spaces after the colon
                   (value (and (string-prefix? ":" rest)
                               (string-trim (substring rest 1 (string-length rest))))))
              (unless (and value
                           (fx= (string-length value) 4)
                           (string-prefix? "'" value)
                           (string-suffix? "'," value)
                           (not (string-index key #\\)))
                (error "unexpected sqlKeywords line" line))
              (cons key (char->integer (string-ref value 1)))))))
   (section sqli "var sqlKeywords = map[string]byte{" "}")))

;; blackEvents: lines of the form {"NAME", attributeTypeBlack},
(def (black-events (xss : :string))
  => :list
  (filter-map
   (lambda (line)
     (let (s (string-trim line))
       (and (string-prefix? "{\"" s)
            (let (end (string-contains s "\", attributeTypeBlack}"))
              (unless end
                (error "unexpected blackEvents line" line))
              (substring s 2 end)))))
   (section xss "var blackEvents" "var blackTags")))

;; LICENSE, each line behind ";;;   ", runs of blank lines made one
(def (licence-lines (dir : :string))
  => :list
  (let loop ((lines (string-split (call-with-input-file [path: (path-expand "LICENSE" dir)]
                                    read-all-as-string)
                                  #\newline))
             (blank? #f) (acc []))
    (cond
     ((null? lines) (reverse (if blank? (cdr acc) acc)))
     ((equal? (string-trim (car lines)) "")
      (loop (cdr lines) #t (if blank? acc (cons ";;;" acc))))
     (else (loop (cdr lines) #f (cons (string-append ";;;   " (car lines)) acc))))))

;; the file's text
(def (generate (dir : :string))
  => :string
  (let ((keywords (sql-keywords (pinned-input dir "sqli_data.go")))
        (events (black-events (pinned-input dir "xss_decls.go"))))
    (unless (fx= (length keywords) keyword-count)
      (error "sqlKeywords: another count than the release's" (length keywords) keyword-count))
    (unless (fx= (length events) event-count)
      (error "blackEvents: another count than the release's" (length events) event-count))
    (call-with-output-string
     (lambda (o)
       (fprintf o ";;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Data for libinjection, generated from libinjection-go %a (BSD licence): do not edit by hand.
;;; Made by libinjection-gen.ss from github.com/corazawaf/libinjection-go at %a
;;; (commit %a): sqli_data.go sha256 %a,
;;; xss_decls.go sha256 %a.
;;; sql-keyword: its sqlKeywords map (sqli_data.go), a word, operator or fingerprint to its type,
;;; as a byte code. black-events: its blackEvents (xss_decls.go), the names of the event
;;; attributes without their ON, every one of them attributeTypeBlack.
;;;
;;; These tables are distributed under Gerbil's licences (LGPL or Apache 2.0), and keep
;;; libinjection-go's notice, as its licence asks:
;;;
"
                release release release-commit
                (cdr (assoc "sqli_data.go" input-sha256))
                (cdr (assoc "xss_decls.go" input-sha256)))
       (for-each (lambda (line) (fprintf o "%a\n" line)) (licence-lines dir))
       (fprintf o ";;;
;;; libinjection-go is itself a translation of libinjection (http://www.client9.com/projects/libinjection/),
;;; and is distributed under libinjection's licence.
(export sql-keyword black-event?)

;; the type of a word, already in upper case, as a byte code; #f if it is no keyword
(def (sql-keyword (key : :string))
  => (:- (Maybe :fixnum))
  (hash-get sql-keywords key))

;; #t for an event's name, upper case and without its ON
(def (black-event? (name : :string))
  => (:- :boolean)
  (hash-get black-events name))

(def sql-keywords
  (let (table (make-hash-table-string size: %a))
    (for-each (lambda (e) (hash-put! table (car e) (cdr e))) sql-keyword-list)
    table))

(def black-events
  (let (table (make-hash-table-string size: %a))
    (for-each (lambda (name) (hash-put! table name #t)) black-event-list)
    table))

(def sql-keyword-list
  '("
                (fx* 2 keyword-count) (fx* 2 event-count))
       (let loop ((ks keywords) (first? #t))
         (unless (null? ks)
           (unless first? (fprintf o "\n    "))
           (fprintf o "(%s . %a)" (caar ks) (cdar ks))
           (loop (cdr ks) #f)))
       (fprintf o "))\n\n(def black-event-list\n  '(")
       (let loop ((es events) (first? #t))
         (unless (null? es)
           (unless first? (fprintf o "\n    "))
           (fprintf o "%s" (car es))
           (loop (cdr es) #f)))
       (fprintf o "))\n")))))

;; the first line where a and b differ, counted from 1
(def (first-difference (a : :string) (b : :string))
  => :fixnum
  (let loop ((as (string-split a #\newline)) (bs (string-split b #\newline)) (n 1))
    (if (and (pair? as) (pair? bs) (equal? (car as) (car bs)))
      (loop (cdr as) (cdr bs) (fx1+ n))
      n)))

(def (main (command : :string) (dir : :string) (file : :string))
  => :void
  (let (text (generate dir))
    (cond
     ((equal? command "write")
      (call-with-output-file [path: file create: 'maybe truncate: #t]
        (lambda (port) (write-string text port)))
      (printf "wrote %a\n" file))
     ((equal? command "check")
      (let (have (call-with-input-file [path: file] read-all-as-string))
        (if (equal? have text)
          (displayln "same")
          (begin
            (printf "%a differs from what libinjection-go %a makes, from line %a\n"
                    file release (first-difference have text))
            (exit 1)))))
     (else
      (error "usage: libinjection-gen.ss write|check <libinjection-go checkout> <libinjection-data.ss>")))))
