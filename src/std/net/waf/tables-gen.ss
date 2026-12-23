;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Generates tables.ss, the data of std/net/waf's transformations, from the two releases pinned
;;; below:
;;;   git clone --depth 1 --branch v0.64.0 https://github.com/golang/net /tmp/x-net
;;;   git clone --depth 1 --branch v3.8.1 https://github.com/corazawaf/coraza /tmp/coraza
;;; Then, from the checkout root:
;;;   ./run.sh gxi src/std/net/waf/tables-gen.ss write /tmp/x-net /tmp/coraza src/std/net/waf/tables.ss
;;;   ./run.sh gxi src/std/net/waf/tables-gen.ss check /tmp/x-net /tmp/coraza src/std/net/waf/tables.ss
;;; check regenerates the file in memory and compares it with the one given: it prints "same" and
;;; exits 0, or says where they differ and exits 1. Both refuse input files whose sha256 is not the
;;; pinned one. To update: pin the new releases here, write, run the transform tests, and review the
;;; table's diff.
(import :std/crypto/digest
        :std/encoding/hex
        :std/format
        (only-in :std/misc/ports read-all-as-u8vector read-all-as-string)
        (only-in :std/string/misc string-trim))
(export main)

;;; The pinned inputs: each its release, commit, file and sha256
(def x-net-release "v0.64.0")
(def x-net-commit "65c284c7f939c05cc59a39ffb1ce2d420c74c273")
(def x-net-file "html/entity.go")
(def x-net-sha256 "680a9bb55e7eca9bc0cbee59755591ab9f97abf3fe39490211eb088cc2cd62c2")
(def coraza-release "v3.8.1")
(def coraza-commit "9f8521398d1ff023b958fad0b944cac265763866")
(def coraza-file "internal/transformations/unicode_bestfit.go")
(def coraza-sha256 "9e61c05485beb214fa09e0238f199e2ae2d089c6c5581f467531ec5b461b148d")
;; what those releases hold: a parse that finds other counts is refused
(def entity-count 2138)
(def entity2-count 93)
(def best-fit-count 370)

;; a file of a checkout, checked against its pinned sha256
(def (pinned-input (dir : :string) (name : :string) (pinned : :string))
  => :string
  (let* ((path (path-expand name dir))
         (bytes (call-with-input-file [path: path] read-all-as-u8vector))
         (digest (hex-encode (sha256 bytes))))
    (unless (equal? digest pinned)
      (error "not the pinned input; pin the new release in tables-gen.ss" path digest pinned))
    (utf8->string bytes)))

;; the lines of text after the one starting with `from`, up to the one starting with `to`
(def (section (text : :string) (from : :string) (to : :string))
  => :list
  (let loop ((lines (string-split text #\newline)) (in? #f) (acc []))
    (cond
     ((null? lines) (error "section not found" from))
     ((string-prefix? from (car lines)) (loop (cdr lines) #t acc))
     ((and in? (string-prefix? to (car lines))) (reverse acc))
     (in? (loop (cdr lines) #t (cons (car lines) acc)))
     (else (loop (cdr lines) #f acc)))))

(def (hex-digits? (s : :string))
  => :boolean
  (and (fx> (string-length s) 0)
       (andmap (lambda (c) (or (char-numeric? c) (memv c '(#\A #\B #\C #\D #\E #\F))))
               (string->list s))))

;; a Go rune literal, '\UXXXXXXXX' or '\uXXXX', as its hex digits without leading zeros
(def (rune-hex (lit : :string) (line : :string))
  => :string
  (let (n (string-length lit))
    (unless (and (or (fx= n 12) (fx= n 8))
                 (string-prefix? "'\\" lit) (string-suffix? "'" lit)
                 (char=? (string-ref lit 2) (if (fx= n 12) #\U #\u))
                 (hex-digits? (substring lit 3 (fx- n 1))))
      (error "unexpected rune literal" lit line))
    (let loop ((i 3))
      (if (and (char=? (string-ref lit i) #\0) (fx< i (fx- n 2)))
        (loop (fx1+ i))
        (substring lit i (fx- n 1))))))

;; "NAME": VALUE, as (name . value-text)
(def (go-map-entry (line : :string))
  => :pair
  (let* ((s (string-trim line))
         (end (string-index s #\" 1)))
    (unless (and (string-prefix? "\"" s) end
                 (fx< (fx1+ end) (string-length s))
                 (char=? (string-ref s (fx1+ end)) #\:)
                 (string-suffix? "," s))
      (error "unexpected map line" line))
    (cons (substring s 1 end)
          (string-trim (substring s (fx+ end 2) (fx1- (string-length s)))))))

(def (map-lines (text : :string) (from : :string))
  => :list
  (filter (lambda (line) (string-prefix? "\t\"" line)) (section text from "}")))

;; entity: name -> one rune, as ("name" . #xHEX)
(def (entities (go : :string))
  => :list
  (map (lambda (line)
         (let (e (go-map-entry line))
           (format "(%s . #x%a)" (car e) (rune-hex (cdr e) line))))
       (map-lines go "var entity = map[string]rune{")))

;; entity2: name -> two runes, as ("name" #xHEX . #xHEX)
(def (entities2 (go : :string))
  => :list
  (map (lambda (line)
         (let* ((e (go-map-entry line))
                (v (cdr e)))
           (unless (and (string-prefix? "{" v) (string-suffix? "}" v))
             (error "unexpected entity2 line" line))
           (let* ((pair (substring v 1 (fx1- (string-length v))))
                  (comma (string-index pair #\,)))
             (unless comma (error "unexpected entity2 line" line))
             (format "(%s #x%a . #x%a)" (car e)
                     (rune-hex (string-trim (substring pair 0 comma)) line)
                     (rune-hex (string-trim (substring pair (fx1+ comma) (string-length pair))) line)))))
       (map-lines go "var entity2 = map[string][2]rune{")))

;; the const longestEntityWithoutSemicolon
(def (longest-without-semicolon (go : :string))
  => :string
  (let loop ((lines (string-split go #\newline)))
    (cond
     ((null? lines) (error "no longestEntityWithoutSemicolon"))
     ((string-prefix? "const longestEntityWithoutSemicolon = " (car lines))
      (substring (car lines) 38 (string-length (car lines))))
     (else (loop (cdr lines))))))

;; unicodeBestFitASCII: lines 0xhhhh: 0xhh, // comment, as (#xhhhh . #xhh)
(def (best-fit (go : :string))
  => :list
  (filter-map
   (lambda (line)
     (and (string-prefix? "\t0x" line)
          (let (s (string-trim line))
            (unless (and (fx> (string-length s) 17)
                         (equal? (substring s 6 10) ": 0x")
                         (equal? (substring s 12 17) ", // ")
                         (hex-digits? (string-upcase (substring s 2 6)))
                         (hex-digits? (string-upcase (substring s 10 12))))
              (error "unexpected unicodeBestFitASCII line" line))
            (format "(#x%a . #x%a)" (substring s 2 6) (substring s 10 12)))))
   (section go "var unicodeBestFitASCII = map[rune]byte{" "}")))

;; the file's text
(def (generate (x-net : :string) (coraza : :string))
  => :string
  (let* ((html (pinned-input x-net x-net-file x-net-sha256))
         (fold (pinned-input coraza coraza-file coraza-sha256))
         (singles (entities html))
         (doubles (entities2 html))
         (folds (best-fit fold)))
    (for-each (lambda (what found expected)
                (unless (fx= found expected)
                  (error "another count than the release's" what found expected)))
              ["entity" "entity2" "unicodeBestFitASCII"]
              [(length singles) (length doubles) (length folds)]
              [entity-count entity2-count best-fit-count])
    (call-with-output-string
     (lambda (o)
       (fprintf o ";;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Generated from golang.org/x/net/html (BSD) and OWASP Coraza v3.8.1 (Apache License 2.0): see NOTICE
;;; in this directory.
;;; Data for the firewall's transformations, generated: do not edit by hand.
;;; Made by tables-gen.ss from github.com/golang/net at %a (commit %a),
;;; %a sha256 %a, and from github.com/corazawaf/coraza at %a
;;; (commit %a), %a sha256 %a.
;;; html-entities: HTML5's named character references, as golang.org/x/net/html knows them
;;; (its entity.go, v0.64.0, BSD licence; the same names as Go's own html): a name, with its ; if it has one, and one code point
;;; or two. best-fit-ascii: the ASCII byte for a code point in ModSecurity's unicode.mapping,
;;; codepage 20127, as Coraza's urlDecodeUni folds %%uXXXX (Coraza v3.8.1, Apache 2.0).
(export html-entity html-entity-longest-without-semicolon best-fit-ascii)

(def html-entity-longest-without-semicolon %a)

;; the code point, or a pair of code points, of an entity's name; #f if there's none
(def (html-entity (name : :string))
  (hash-get html-entities name))

;; the byte for a code point, or #f
(def (best-fit-ascii (code : :fixnum))
  => (:- (Maybe :fixnum))
  (hash-get best-fit-table code))

(def html-entities
  (let (table (make-hash-table-string))
    (for-each (lambda (e) (hash-put! table (car e) (cdr e))) html-entity-list)
    table))

(def best-fit-table
  (let (table (make-hash-table-eqv))
    (for-each (lambda (e) (hash-put! table (car e) (cdr e))) best-fit-list)
    table))

(def html-entity-list
  '(
"
                x-net-release x-net-commit x-net-file x-net-sha256
                coraza-release coraza-commit coraza-file coraza-sha256
                (longest-without-semicolon html))
       (for-each (lambda (e) (fprintf o "    %a\n" e)) (append singles doubles))
       (fprintf o "    ))\n\n(def best-fit-list\n  '(\n")
       (for-each (lambda (e) (fprintf o "    %a\n" e)) folds)
       (fprintf o "    ))\n")))))

;; the first line where a and b differ, counted from 1
(def (first-difference (a : :string) (b : :string))
  => :fixnum
  (let loop ((as (string-split a #\newline)) (bs (string-split b #\newline)) (n 1))
    (if (and (pair? as) (pair? bs) (equal? (car as) (car bs)))
      (loop (cdr as) (cdr bs) (fx1+ n))
      n)))

(def (main (command : :string) (x-net : :string) (coraza : :string) (file : :string))
  => :void
  (let (text (generate x-net coraza))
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
            (printf "%a differs from what x/net %a and Coraza %a make, from line %a\n"
                    file x-net-release coraza-release (first-difference have text))
            (exit 1)))))
     (else
      (error "usage: tables-gen.ss write|check <x/net checkout> <coraza checkout> <tables.ss>")))))
