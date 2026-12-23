;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; std/net/waf/body tests: each expectation is what Coraza v3.8.1's body processors give
;;; (generated from its own output, Go 1.27)
(import :std/test
        :std/net/waf/body
        :std/net/waf/transaction
        :std/net/waf/collection)
(export body-test)

;; an octet string from strings and bytes
(def (o . parts)
  (apply string-append
         (map (lambda (p) (if (string? p) p (string (integer->char p)))) parts)))

(def (msort lst less?)
  (if (or (null? lst) (null? (cdr lst)))
    lst
    (let split ((a []) (b []) (l lst))
      (if (null? l)
        (let merge ((a (msort (reverse a) less?)) (b (msort (reverse b) less?)))
          (cond ((null? a) b)
                ((null? b) a)
                ((less? (car b) (car a)) (cons (car b) (merge a (cdr b))))
                (else (cons (car a) (merge (cdr a) b)))))
        (split (cons (car l) b) a (cdr l))))))

(def singles
  '(("REQUEST_BODY" . "") ("REQUEST_BODY_LENGTH" . "0") ("ARGUMENTS_LIMIT_REACHED" . "0")
    ("FILES_COMBINED_SIZE" . "0") ("MULTIPART_STRICT_ERROR" . "")
    ("MULTIPART_DUPLICATE_PART_HEADER" . "0") ("MULTIPART_INVALID_QUOTING" . "0")))

(def maps
  '("ARGS_POST" "FILES" "FILES_NAMES" "FILES_SIZES" "MULTIPART_PART_HEADERS" "MULTIPART_NAME"
    "MULTIPART_FILENAME" "MULTIPART_FILENAME_CHARSET" "MULTIPART_FILENAME_LANGUAGE"
    "REQUEST_XML"))

;; a map's (key . value)s: keys grouped and sorted as lowercased, values in their order
;; (the part headers sorted by value: Go gives them in no set order)
(def (map-entries tx v)
  (let ((groups (make-hash-table)) (keys []))
    (for-each (lambda (e)
                (let (lk (lowercase (car e)))
                  (unless (hash-key? groups lk) (set! keys (cons lk keys)))
                  (hash-put! groups lk (cons e (hash-ref groups lk [])))))
              (cmap-entries (tx-map tx v)))
    (let (entries (apply append (map (lambda (k) (reverse (hash-ref groups k)))
                                     (msort keys string<?))))
      (if (equal? v "MULTIPART_PART_HEADERS")
        (msort entries (lambda (a b) (or (string<? (cdr a) (cdr b))
                                         (and (string=? (cdr a) (cdr b))
                                              (string<? (car a) (car b))))))
        entries))))

;; what a body leaves in the transaction: the error, the singles that changed, the maps,
;; and TX:json_request_body
(def (run processor body mime: (mime "") argument-limit: (limit 1000) depth-limit: (depth 1024)
          inbound: (inbound? #f))
  (let (tx (new-transaction #f "test" 'on))
    (when inbound? (tx-single-set! tx "INBOUND_DATA_ERROR" "1"))
    (let (err (process-request-body! tx processor body mime: mime argument-limit: limit
                                     depth-limit: depth))
      (append
       (if err [["ERR" err]] [])
       (filter-map (lambda (s)
                     (let (v (tx-single tx (car s)))
                       (and (not (equal? v (cdr s))) [(car s) v])))
                   singles)
       (apply append
              (map (lambda (v) (map (lambda (e) [v (car e) (cdr e)]) (map-entries tx v))) maps))
       (map (lambda (x) ["TX" x]) (cmap-get (tx-map tx "TX") "json_request_body"))))))

(def body-test
  (test-suite "test :std/net/waf/body"
    (test-case "urlencoded and raw"
      (check (run "urlencoded" "a")
             => [["REQUEST_BODY" "a"]
                 ["REQUEST_BODY_LENGTH" "1"]
                 ["ARGS_POST" "a" ""]])
      (check (run "urlencoded" "=")
             => [["REQUEST_BODY" "="]
                 ["REQUEST_BODY_LENGTH" "1"]
                 ["ARGS_POST" "" ""]])
      (check (run "urlencoded" "a=")
             => [["REQUEST_BODY" "a="]
                 ["REQUEST_BODY_LENGTH" "2"]
                 ["ARGS_POST" "a" ""]])
      (check (run "urlencoded" "=b")
             => [["REQUEST_BODY" "=b"]
                 ["REQUEST_BODY_LENGTH" "2"]
                 ["ARGS_POST" "" "b"]])
      (check (run "urlencoded" "a=1&a=2&b")
             => [["REQUEST_BODY" "a=1&a=2&b"]
                 ["REQUEST_BODY_LENGTH" "9"]
                 ["ARGS_POST" "a" "1"]
                 ["ARGS_POST" "a" "2"]
                 ["ARGS_POST" "b" ""]])
      (check (run "urlencoded" "%41%4")
             => [["REQUEST_BODY" "%41%4"]
                 ["REQUEST_BODY_LENGTH" "5"]
                 ["ARGS_POST" "A%4" ""]])
      (check (run "urlencoded" "%zz=%4g")
             => [["REQUEST_BODY" "%zz=%4g"]
                 ["REQUEST_BODY_LENGTH" "7"]
                 ["ARGS_POST" "%zz" "%4g"]])
      (check (run "urlencoded" "+a+=+b+")
             => [["REQUEST_BODY" "+a+=+b+"]
                 ["REQUEST_BODY_LENGTH" "7"]
                 ["ARGS_POST" " a " " b "]])
      (check (run "urlencoded" "a=b=c")
             => [["REQUEST_BODY" "a=b=c"]
                 ["REQUEST_BODY_LENGTH" "5"]
                 ["ARGS_POST" "a" "b=c"]])
      (check (run "urlencoded" "&&&")
             => [["REQUEST_BODY" "&&&"]
                 ["REQUEST_BODY_LENGTH" "3"]])
      (check (run "urlencoded" "x%2")
             => [["REQUEST_BODY" "x%2"]
                 ["REQUEST_BODY_LENGTH" "3"]
                 ["ARGS_POST" "x%2" ""]])
      (check (run "urlencoded" "%00=%ff")
             => [["REQUEST_BODY" "%00=%ff"]
                 ["REQUEST_BODY_LENGTH" "7"]
                 ["ARGS_POST" (o 0) (o 255)]])
      (check (run "urlencoded" "a=1;b=2")
             => [["REQUEST_BODY" "a=1;b=2"]
                 ["REQUEST_BODY_LENGTH" "7"]
                 ["ARGS_POST" "a" "1;b=2"]])
      (check (run "urlencoded" (o "k" 233 "=v" 255))
             => [["REQUEST_BODY" (o "k" 233 "=v" 255)]
                 ["REQUEST_BODY_LENGTH" "5"]
                 ["ARGS_POST" (o "k" 233) (o "v" 255)]])
      (check (run "urlencoded" "a%3Db=c%26d")
             => [["REQUEST_BODY" "a%3Db=c%26d"]
                 ["REQUEST_BODY_LENGTH" "11"]
                 ["ARGS_POST" "a=b" "c&d"]])
      (check (run "urlencoded" " ")
             => [["REQUEST_BODY" " "]
                 ["REQUEST_BODY_LENGTH" "1"]
                 ["ARGS_POST" " " ""]])
      (check (run "urlencoded" "a=1&&b=2&")
             => [["REQUEST_BODY" "a=1&&b=2&"]
                 ["REQUEST_BODY_LENGTH" "9"]
                 ["ARGS_POST" "a" "1"]
                 ["ARGS_POST" "b" "2"]])
      (check (run "urlencoded" "a=1&b=2&c=3&d=4&e=5" argument-limit: 2)
             => [["REQUEST_BODY" "a=1&b=2&c=3&d=4&e=5"]
                 ["REQUEST_BODY_LENGTH" "19"]
                 ["ARGUMENTS_LIMIT_REACHED" "1"]
                 ["ARGS_POST" "a" "1"]
                 ["ARGS_POST" "b" "2"]])
      (check (run "urlencoded" "a=1&a=2&a=3" argument-limit: 2)
             => [["REQUEST_BODY" "a=1&a=2&a=3"]
                 ["REQUEST_BODY_LENGTH" "11"]
                 ["ARGUMENTS_LIMIT_REACHED" "1"]
                 ["ARGS_POST" "a" "1"]
                 ["ARGS_POST" "a" "2"]])
      (check (run "urlencoded" "a=1&b=2" argument-limit: 0)
             => [["REQUEST_BODY" "a=1&b=2"]
                 ["REQUEST_BODY_LENGTH" "7"]
                 ["ARGS_POST" "a" "1"]
                 ["ARGS_POST" "b" "2"]])
      (check (run "URLENCODED" "x=1")
             => [["REQUEST_BODY" "x=1"]
                 ["REQUEST_BODY_LENGTH" "3"]
                 ["ARGS_POST" "x" "1"]])
      (check (run "raw" (o "anything" 0 255))
             => [["REQUEST_BODY" (o "anything" 0 255)]
                 ["REQUEST_BODY_LENGTH" "10"]])
      (check (run "nonesuch" "x")
             => [["ERR" "invalid body processor"]]))

    (test-case "JSON"
      (check (run "json" (o "{" 34 "a" 34 ":1}"))
             => [["ARGS_POST" "json.a" "1"]
                 ["TX" (o "{" 34 "a" 34 ":1}")]])
      (check (run "json" (o "{" 34 "a" 34 ":{" 34 "b" 34 ":[1,2," 34 "x" 34 "]}," 34 "c" 34 ":null}"))
             => [["ARGS_POST" "json.a.b" "3"]
                 ["ARGS_POST" "json.a.b.0" "1"]
                 ["ARGS_POST" "json.a.b.1" "2"]
                 ["ARGS_POST" "json.a.b.2" "x"]
                 ["ARGS_POST" "json.c" ""]
                 ["TX" (o "{" 34 "a" 34 ":{" 34 "b" 34 ":[1,2," 34 "x" 34 "]}," 34 "c" 34 ":null}")]])
      (check (run "json" "{}")
             => [["TX" "{}"]])
      (check (run "json" "[]")
             => [["TX" "[]"]])
      (check (run "json" "[[],[]]")
             => [["ARGS_POST" "json" "2"]
                 ["TX" "[[],[]]"]])
      (check (run "json" (o "{" 34 "a" 34 ":[]}"))
             => [["TX" (o "{" 34 "a" 34 ":[]}")]])
      (check (run "json" "1")
             => [["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" "1"]
                 ["TX" "1"]])
      (check (run "json" (o 34 "s" 34))
             => [["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" "s"]
                 ["TX" (o 34 "s" 34)]])
      (check (run "json" "true")
             => [["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" "true"]
                 ["TX" "true"]])
      (check (run "json" "null")
             => [["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" ""]
                 ["TX" "null"]])
      (check (run "json" "nan")
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" "nan"]])
      (check (run "json" "tx")
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" "tx"]])
      (check (run "json" "nope")
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" "nope"]])
      (check (run "json" "-1.5e3")
             => [["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" "-1.5e3"]
                 ["TX" "-1.5e3"]])
      (check (run "json" (o "{" 34 "a" 34 ":1,}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "1"]])
      (check (run "json" (o "{" 34 "a" 34 ":1} {" 34 "b" 34 ":2}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "1"]
                 ["ARGS_POST" "json.b" "2"]])
      (check (run "json" (o "{" 34 "a" 34 ":{" 34 "b" 34 ":1}" 34 "c" 34 ":2}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a.b" "1"]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 92 "u00e9" 34 "}"))
             => [["ARGS_POST" "json.a" (o 195 169)]
                 ["TX" (o "{" 34 "a" 34 ":" 34 92 "u00e9" 34 "}")]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 92 "ud83d" 92 "ude00" 34 "}"))
             => [["ARGS_POST" "json.a" (o 240 159 152 128)]
                 ["TX" (o "{" 34 "a" 34 ":" 34 92 "ud83d" 92 "ude00" 34 "}")]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 92 "ud83d" 34 "}"))
             => [["ARGS_POST" "json.a" (o 239 191 189)]
                 ["TX" (o "{" 34 "a" 34 ":" 34 92 "ud83d" 34 "}")]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 92 "ud83dx" 34 "}"))
             => [["ARGS_POST" "json.a" (o 239 191 189 "x")]
                 ["TX" (o "{" 34 "a" 34 ":" 34 92 "ud83dx" 34 "}")]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 92 "uZZZZ" 34 "}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" (o 0)]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 92 "q" 34 "}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" ""]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 "x" 92 34 "y" 34 "}"))
             => [["ARGS_POST" "json.a" (o "x" 34 "y")]
                 ["TX" (o "{" 34 "a" 34 ":" 34 "x" 92 34 "y" 34 "}")]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 "x" 92 92 34 "}"))
             => [["ARGS_POST" "json.a" (o "x" 92)]
                 ["TX" (o "{" 34 "a" 34 ":" 34 "x" 92 92 34 "}")]])
      (check (run "json" (o " {" 34 "a" 34 " : 1 , " 34 "b" 34 " : [ 1 , 2 ] } "))
             => [["ARGS_POST" "json.a" "1"]
                 ["ARGS_POST" "json.b" "2"]
                 ["ARGS_POST" "json.b.0" "1"]
                 ["ARGS_POST" "json.b.1" "2"]
                 ["TX" (o " {" 34 "a" 34 " : 1 , " 34 "b" 34 " : [ 1 , 2 ] } ")]])
      (check (run "json" (o "{" 34 "a" 34 ":(1)}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "1)"]])
      (check (run "json" "[1 2 3]")
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json" "3"]
                 ["ARGS_POST" "json.0" "1"]
                 ["ARGS_POST" "json.1" "2"]
                 ["ARGS_POST" "json.2" "3"]])
      (check (run "json" (o "{" 34 "a" 34 " 1}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "1"]])
      (check (run "json" (o "{" 34 195 169 34 ":" 34 195 169 34 "}"))
             => [["ARGS_POST" (o "json." 195 169) (o 195 169)]
                 ["TX" (o "{" 34 195 169 34 ":" 34 195 169 34 "}")]])
      (check (run "json" "[1,[2,[3,[4]]]]")
             => [["ARGS_POST" "json" "2"]
                 ["ARGS_POST" "json.0" "1"]
                 ["ARGS_POST" "json.1" "2"]
                 ["ARGS_POST" "json.1.0" "2"]
                 ["ARGS_POST" "json.1.1" "2"]
                 ["ARGS_POST" "json.1.1.0" "3"]
                 ["ARGS_POST" "json.1.1.1" "1"]
                 ["ARGS_POST" "json.1.1.1.0" "4"]
                 ["TX" "[1,[2,[3,[4]]]]"]])
      (check (run "json" (o "[{" 34 "a" 34 ":1},{" 34 "a" 34 ":2}]"))
             => [["ARGS_POST" "json" "2"]
                 ["ARGS_POST" "json.0.a" "1"]
                 ["ARGS_POST" "json.1.a" "2"]
                 ["TX" (o "[{" 34 "a" 34 ":1},{" 34 "a" 34 ":2}]")]])
      (check (run "json" (o "{" 34 "a.b" 34 ":{" 34 "c" 34 ":true}}"))
             => [["ARGS_POST" "json.a.b.c" "true"]
                 ["TX" (o "{" 34 "a.b" 34 ":{" 34 "c" 34 ":true}}")]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 "b" 10 "c" 34 "}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" (o "b" 10 "c")]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 "unterminated"))
             => [["ERR" "invalid JSON"]])
      (check (run "json" (o "{" 34 "a" 34 ":"))
             => [["ERR" "invalid JSON"]])
      (check (run "json" (o "{" 34 "a" 34 ":1"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "1"]])
      (check (run "json" "[1,2")
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json" "2"]
                 ["ARGS_POST" "json.0" "1"]
                 ["ARGS_POST" "json.1" "2"]])
      (check (run "json" "   ")
             => [["ERR" "invalid JSON"]])
      (check (run "json" (o "{" 34 "a" 34 ":tru}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "tru"]])
      (check (run "json" (o "{" 34 "a" 34 ":nul}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" ""]])
      (check (run "json" (o "{" 34 "a" 34 ":-}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "-"]])
      (check (run "json" (o "{" 34 "a" 34 ":01}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "01"]])
      (check (run "json" (o "{" 34 "a" 34 ":1.}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "1."]])
      (check (run "json" (o "{" 34 "a" 34 ":.5}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "5"]])
      (check (run "json" (o "{" 34 "a" 34 ":1e}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "1e"]])
      (check (run "json" (o "{" 34 "a" 34 ":1e+}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "1e+"]])
      (check (run "json" (o "{" 34 "a" 34 ":[1,,2]}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "2"]
                 ["ARGS_POST" "json.a.0" "1"]
                 ["ARGS_POST" "json.a.1" "2"]])
      (check (run "json" (o "{," 34 "a" 34 ":1}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "1"]])
      (check (run "json" (o "{" 34 "a" 34 ":1 " 34 "b" 34 ":2}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "1"]
                 ["ARGS_POST" "json.b" "2"]])
      (check (run "json" (o "{" 34 "a" 34 ":{}}"))
             => [["TX" (o "{" 34 "a" 34 ":{}}")]])
      (check (run "json" (o "{" 34 "a" 34 ":[{}]}"))
             => [["ARGS_POST" "json.a" "1"]
                 ["TX" (o "{" 34 "a" 34 ":[{}]}")]])
      (check (run "json" (o "{" 34 34 ":1}"))
             => [["ARGS_POST" "json." "1"]
                 ["TX" (o "{" 34 34 ":1}")]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 92 "u0041" 92 "u00" 34 "}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "A"]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 92 "u12" 34 "}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" ""]])
      (check (run "json" (o 34 92 "u00e9"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" (o 195 169)]])
      (check (run "json" (o 34 "abc"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" "abc"]])
      (check (run "json" "[null,true,false]")
             => [["ARGS_POST" "json" "3"]
                 ["ARGS_POST" "json.0" ""]
                 ["ARGS_POST" "json.1" "true"]
                 ["ARGS_POST" "json.2" "false"]
                 ["TX" "[null,true,false]"]])
      (check (run "json" (o "{" 34 "a" 34 ":Infinity}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "Infinity"]])
      (check (run "json" "[1]x")
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" "1"]])
      (check (run "json" (o "{" 34 "a" 34 ":1}]"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "1"]])
      (check (run "json" (o "{" 34 "a" 92 34 "b" 34 ":1}"))
             => [["ARGS_POST" (o "json.a" 34 "b") "1"]
                 ["TX" (o "{" 34 "a" 92 34 "b" 34 ":1}")]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 92 "/" 34 "}"))
             => [["ARGS_POST" "json.a" "/"]
                 ["TX" (o "{" 34 "a" 34 ":" 34 92 "/" 34 "}")]])
      (check (run "json" (o "{" 34 "a" 34 ":1," 34 "a" 34 ":2}"))
             => [["ARGS_POST" "json.a" "1"]
                 ["ARGS_POST" "json.a" "2"]
                 ["TX" (o "{" 34 "a" 34 ":1," 34 "a" 34 ":2}")]])
      (check (run "json" "[[[[[[1]]]]]]")
             => [["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" "1"]
                 ["ARGS_POST" "json.0.0" "1"]
                 ["ARGS_POST" "json.0.0.0" "1"]
                 ["ARGS_POST" "json.0.0.0.0" "1"]
                 ["ARGS_POST" "json.0.0.0.0.0" "1"]
                 ["ARGS_POST" "json.0.0.0.0.0.0" "1"]
                 ["TX" "[[[[[[1]]]]]]"]])
      (check (run "json" (o "{" 34 "a" 34 ":[1,{" 34 "b" 34 ":[2,{" 34 "c" 34 ":3}]}]}"))
             => [["ARGS_POST" "json.a" "2"]
                 ["ARGS_POST" "json.a.0" "1"]
                 ["ARGS_POST" "json.a.1.b" "2"]
                 ["ARGS_POST" "json.a.1.b.0" "2"]
                 ["ARGS_POST" "json.a.1.b.1.c" "3"]
                 ["TX" (o "{" 34 "a" 34 ":[1,{" 34 "b" 34 ":[2,{" 34 "c" 34 ":3}]}]}")]])
      (check (run "json" (o 9 "{" 34 "a" 34 ":" 13 10 "1}"))
             => [["ARGS_POST" "json.a" "1"]
                 ["TX" (o 9 "{" 34 "a" 34 ":" 13 10 "1}")]])
      (check (run "json" "[ ]")
             => [["TX" "[ ]"]])
      (check (run "json" "[1 ]")
             => [["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" "1"]
                 ["TX" "[1 ]"]])
      (check (run "json" "[1, ]")
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json" "1"]
                 ["ARGS_POST" "json.0" "1"]])
      (check (run "json" (o "{" 34 "a" 34 ":1}garbage"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" "1"]])
      (check (run "json" (o "x{" 34 "a" 34 ":1}"))
             => [["ERR" "invalid JSON"]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 1 34 "}"))
             => [["ERR" "invalid JSON"]
                 ["ARGS_POST" "json.a" (o 1)]])
      (check (run "json" (o "{" 34 "a" 34 ":" 34 92 "b" 92 "f" 92 "n" 92 "r" 92 "t" 34 "}"))
             => [["ARGS_POST" "json.a" (o 8 12 10 13 9)]
                 ["TX" (o "{" 34 "a" 34 ":" 34 92 "b" 92 "f" 92 "n" 92 "r" 92 "t" 34 "}")]])
      (check (run "json" (o "{" 34 "a" 34 ":{" 34 "b" 34 ":{" 34 "c" 34 ":1}}}") depth-limit: 1)
             => [["ERR" "max recursion reached while reading json object"]])
      (check (run "json" "[[1],[2,[3]]]" depth-limit: 1)
             => [["ERR" "max recursion reached while reading json object"]])
      (check (run "json" (o "{" 34 "a" 34 ":{" 34 "b" 34 ":{" 34 "c" 34 ":1}}}") depth-limit: 2)
             => [["ERR" "max recursion reached while reading json object"]])
      (check (run "json" "[[1],[2,[3]]]" depth-limit: 2)
             => [["ERR" "max recursion reached while reading json object"]
                 ["ARGS_POST" "json.0" "1"]
                 ["ARGS_POST" "json.0.0" "1"]
                 ["ARGS_POST" "json.1.0" "2"]])
      (check (run "json" (o "{" 34 "a" 34 ":{" 34 "b" 34 ":{" 34 "c" 34 ":1}}}") depth-limit: 3)
             => [["ARGS_POST" "json.a.b.c" "1"]
                 ["TX" (o "{" 34 "a" 34 ":{" 34 "b" 34 ":{" 34 "c" 34 ":1}}}")]])
      (check (run "json" "[[1],[2,[3]]]" depth-limit: 3)
             => [["ARGS_POST" "json" "2"]
                 ["ARGS_POST" "json.0" "1"]
                 ["ARGS_POST" "json.0.0" "1"]
                 ["ARGS_POST" "json.1" "2"]
                 ["ARGS_POST" "json.1.0" "2"]
                 ["ARGS_POST" "json.1.1" "1"]
                 ["ARGS_POST" "json.1.1.0" "3"]
                 ["TX" "[[1],[2,[3]]]"]])
      (check (run "json" (o "{" 34 "a" 34 ":[1,2,3]," 34 "b" 34 ":[4,5]}") argument-limit: 2)
             => [["ARGUMENTS_LIMIT_REACHED" "1"]
                 ["ARGS_POST" "json.a.0" "1"]
                 ["ARGS_POST" "json.a.1" "2"]
                 ["TX" (o "{" 34 "a" 34 ":[1,2,3]," 34 "b" 34 ":[4,5]}")]])
      (check (run "json" (o "{" 34 "a" 34 ":[1,2,3]," 34 "b" 34 ":[4,5]}") argument-limit: 4)
             => [["ARGUMENTS_LIMIT_REACHED" "1"]
                 ["ARGS_POST" "json.a" "3"]
                 ["ARGS_POST" "json.a.0" "1"]
                 ["ARGS_POST" "json.a.1" "2"]
                 ["ARGS_POST" "json.a.2" "3"]
                 ["ARGS_POST" "json.b.0" "4"]
                 ["TX" (o "{" 34 "a" 34 ":[1,2,3]," 34 "b" 34 ":[4,5]}")]])
      (check (run "json" "[[1,2],[3,4]]" argument-limit: 3)
             => [["ARGUMENTS_LIMIT_REACHED" "1"]
                 ["ARGS_POST" "json.0" "2"]
                 ["ARGS_POST" "json.0.0" "1"]
                 ["ARGS_POST" "json.0.1" "2"]
                 ["ARGS_POST" "json.1.0" "3"]
                 ["TX" "[[1,2],[3,4]]"]])
      (check (run "json" (o "{" 34 "a" 34 ":1}") depth-limit: 0)
             => [["ERR" "max recursion reached while reading json object"]]))

    (test-case "XML"
      (check (run "xml" (o "<a x=" 34 "1" 34 "><b y=" 34 "2" 34 ">hi</b> there </a>"))
             => [["REQUEST_XML" "/*" "hi"]
                 ["REQUEST_XML" "/*" "there"]
                 ["REQUEST_XML" "//@*" "1"]
                 ["REQUEST_XML" "//@*" "2"]])
      (check (run "xml" "<a><![CDATA[ <raw> & ]]></a>")
             => [["REQUEST_XML" "/*" "<raw> &"]])
      (check (run "xml" "<a><!-- c --><?pi data?>t</a>")
             => [["REQUEST_XML" "/*" "t"]])
      (check (run "xml" (o "<?xml version=" 34 "1.0" 34 " encoding=" 34 "ISO-8859-1" 34 "?><a/>"))
             => [["ERR" (o "xml: encoding " 34 "ISO-8859-1" 34 " declared but Decoder.CharsetReader is nil")]])
      (check (run "xml" (o "<?xml version=" 34 "1.1" 34 "?><a/>"))
             => [["ERR" (o "xml: unsupported version " 34 "1.1" 34 "; only version 1.0 is supported")]])
      (check (run "xml" (o "<?xml version=" 34 "1.0" 34 " encoding=" 34 "UTF-8" 34 "?><a>x</a>"))
             => [["REQUEST_XML" "/*" "x"]])
      (check (run "xml" "<?xml version='1.0' encoding='utf-8'?><a>x</a>")
             => [["REQUEST_XML" "/*" "x"]])
      (check (run "xml" (o "<!DOCTYPE a [<!ENTITY e " 34 "x" 34 ">]><a>&e;</a>"))
             => [["REQUEST_XML" "/*" "&e;"]])
      (check (run "xml" "<a>&nbsp;&amp;&#65;&#x41;&lt;&unknown;&#;&#x;</a>")
             => [["REQUEST_XML" "/*" "&AA<&unknown;&#;&#x;"]])
      (check (run "xml" "<a>&#0;</a>")
             => [["ERR" "XML syntax error on line 1: illegal character code U+0000"]])
      (check (run "xml" "<a>&#xD800;</a>")
             => [["REQUEST_XML" "/*" (o 239 191 189)]])
      (check (run "xml" "<a>&#1114112;</a>")
             => [["REQUEST_XML" "/*" "&#1114112;"]])
      (check (run "xml" "<a>&#99999999999999999999999;</a>")
             => [["REQUEST_XML" "/*" "&#99999999999999999999999;"]])
      (check (run "xml" "<p>a<br>b<img src=x>c</p>")
             => [["REQUEST_XML" "/*" "a"]
                 ["REQUEST_XML" "/*" "b"]
                 ["REQUEST_XML" "/*" "c"]
                 ["REQUEST_XML" "//@*" "x"]])
      (check (run "xml" (o "<a b=c d e=" 34 "f" 34 ">t</a>"))
             => [["REQUEST_XML" "/*" "t"]
                 ["REQUEST_XML" "//@*" "c"]
                 ["REQUEST_XML" "//@*" "d"]
                 ["REQUEST_XML" "//@*" "f"]])
      (check (run "xml" "<a><b></a>")
             => [])
      (check (run "xml" "<a></b>")
             => [["ERR" "XML syntax error on line 1: unexpected end element </b>"]])
      (check (run "xml" "</a>")
             => [["ERR" "XML syntax error on line 1: unexpected end element </a>"]])
      (check (run "xml" "<a>unclosed")
             => [["REQUEST_XML" "/*" "unclosed"]])
      (check (run "xml" (o "<a>" 255 "</a>"))
             => [["ERR" "XML syntax error on line 1: invalid UTF-8"]])
      (check (run "xml" (o "<a>" 1 "</a>"))
             => [["ERR" "XML syntax error on line 1: illegal character code U+0001"]])
      (check (run "xml" (o "<x:a x:b=" 34 "1" 34 " xmlns:x=" 34 "u" 34 ">t</x:a>"))
             => [["REQUEST_XML" "/*" "t"]
                 ["REQUEST_XML" "//@*" "1"]
                 ["REQUEST_XML" "//@*" "u"]])
      (check (run "xml" "<a:b:c/>")
             => [["ERR" "XML syntax error on line 1: expected element name after <"]])
      (check (run "xml" "<a>]]></a>")
             => [["ERR" "XML syntax error on line 1: unescaped ]]> not in CDATA section"]])
      (check (run "xml" (o "<a b=" 34 "<" 34 ">t</a>"))
             => [["ERR" "XML syntax error on line 1: unescaped < inside quoted string"]])
      (check (run "xml" "")
             => [])
      (check (run "xml" "just text")
             => [["REQUEST_XML" "/*" "just text"]])
      (check (run "xml" "<a>1</a><b>2</b>")
             => [["REQUEST_XML" "/*" "1"]
                 ["REQUEST_XML" "/*" "2"]])
      (check (run "xml" (o "<a>x" 13 10 "y" 13 "z</a>"))
             => [["REQUEST_XML" "/*" (o "x" 10 "y" 10 "z")]])
      (check (run "xml" "<a>   </a>")
             => [])
      (check (run "xml" "<a b='1' b='2'/>")
             => [["REQUEST_XML" "//@*" "1"]
                 ["REQUEST_XML" "//@*" "2"]])
      (check (run "xml" "<a")
             => [])
      (check (run "xml" (o "<a b=" 34 "1"))
             => [])
      (check (run "xml" "<a b=")
             => [])
      (check (run "xml" "<a/")
             => [])
      (check (run "xml" "<a></a")
             => [])
      (check (run "xml" "<!-- x")
             => [])
      (check (run "xml" "<!-- a -- b -->")
             => [["ERR" (o "XML syntax error on line 1: invalid sequence " 34 "--" 34 " not allowed in comments")]])
      (check (run "xml" "<![CDATA[x")
             => [["ERR" "XML syntax error on line 1: unexpected EOF in CDATA section"]])
      (check (run "xml" "<![CDAT[x]]>")
             => [["ERR" "XML syntax error on line 1: invalid <![ sequence"]])
      (check (run "xml" "<?pi")
             => [])
      (check (run "xml" "<?")
             => [])
      (check (run "xml" "<!")
             => [])
      (check (run "xml" "<!-x")
             => [["ERR" "XML syntax error on line 1: invalid sequence <!- not part of <!--"]])
      (check (run "xml" "<a>&amp</a>")
             => [["REQUEST_XML" "/*" "&amp"]])
      (check (run "xml" "<a>&#65</a>")
             => [["REQUEST_XML" "/*" "&#65"]])
      (check (run "xml" "<a>&am;p</a>")
             => [["REQUEST_XML" "/*" "&am;p"]])
      (check (run "xml" "<1a/>")
             => [["ERR" "XML syntax error on line 1: invalid XML name: 1a"]])
      (check (run "xml" (o "<a 1b=" 34 "x" 34 "/>"))
             => [["ERR" "XML syntax error on line 1: invalid XML name: 1b"]])
      (check (run "xml" (o "<a b=" 34 "x" 34 "c=" 34 "y" 34 "/>"))
             => [["REQUEST_XML" "//@*" "x"]
                 ["REQUEST_XML" "//@*" "y"]])
      (check (run "xml" (o "<a>" 195 169 226 130 172 "</a>"))
             => [["REQUEST_XML" "/*" (o 195 169 226 130 172)]])
      (check (run "xml" (o "<" 195 169 "/>"))
             => [])
      (check (run "xml" (o "<a " 195 169 "=" 34 "1" 34 "/>"))
             => [["REQUEST_XML" "//@*" "1"]])
      (check (run "xml" "<a>&eacute;&euro;&hellip;</a>")
             => [["REQUEST_XML" "/*" (o 195 169 226 130 172 226 128 166)]])
      (check (run "xml" (o "<a b=" 34 "&quot;&apos;" 34 "/>"))
             => [["REQUEST_XML" "//@*" (o 34 "'")]])
      (check (run "xml" (o "<a b=" 34 "x" 10 "y" 34 "/>"))
             => [["REQUEST_XML" "//@*" (o "x" 10 "y")]])
      (check (run "xml" "<x:a></y:a>")
             => [["ERR" "XML syntax error on line 1: element <a> in space x closed by </a> in space y"]])
      (check (run "xml" "<x:a></x:a>")
             => [])
      (check (run "xml" "<a></x:a>")
             => [["ERR" "XML syntax error on line 1: element <a> in space  closed by </a> in space x"]])
      (check (run "xml" "<br>")
             => [])
      (check (run "xml" "<br></br>")
             => [])
      (check (run "xml" "<BR>x")
             => [["REQUEST_XML" "/*" "x"]])
      (check (run "xml" "<input><input>")
             => [])
      (check (run "xml" "<a><br/>t</a>")
             => [["REQUEST_XML" "/*" "t"]])
      (check (run "xml" (o "<!DOCTYPE html PUBLIC " 34 "-//W3C//DTD" 34 " " 34 "x.dtd" 34 "><a/>"))
             => [])
      (check (run "xml" "<!DOCTYPE a <!-- c --> >t")
             => [["REQUEST_XML" "/*" "t"]])
      (check (run "xml" "<!DOCTYPE a [ <!ELEMENT a (#PCDATA)> ]><a/>")
             => [])
      (check (run "xml" "<a>&#x110000;</a>")
             => [["REQUEST_XML" "/*" "&#x110000;"]])
      (check (run "xml" "<a>&#xFFFE;</a>")
             => [["ERR" "XML syntax error on line 1: illegal character code U+FFFE"]])
      (check (run "xml" (o "<a b=" 34 9 34 "/>"))
             => [["REQUEST_XML" "//@*" (o 9)]])
      (check (run "xml" (o "<a" 10 " b=" 34 "1" 34 10 "/>" 10))
             => [["REQUEST_XML" "//@*" "1"]])
      (check (run "xml" "<?xml?><a/>")
             => [])
      (check (run "xml" (o "<?xml version=" 34 "1.0" 34 " encoding=" 34 "ascii" 34 "?><a/>"))
             => [["ERR" (o "xml: encoding " 34 "ascii" 34 " declared but Decoder.CharsetReader is nil")]])
      (check (run "xml" "<a>x</a>tail")
             => [["REQUEST_XML" "/*" "x"]
                 ["REQUEST_XML" "/*" "tail"]])
      (check (run "xml" "  <a/>  ")
             => [])
      (check (run "xml" "<a>&lt;b&gt;</a>")
             => [["REQUEST_XML" "/*" "<b>"]])
      (check (run "xml" (o "<a xmlns=" 34 "u" 34 " xmlns:p=" 34 "v" 34 "><p:b p:c=" 34 "d" 34 "/></a>"))
             => [["REQUEST_XML" "//@*" "u"]
                 ["REQUEST_XML" "//@*" "v"]
                 ["REQUEST_XML" "//@*" "d"]])
      (check (run "xml" "<a b=1/>")
             => [["REQUEST_XML" "//@*" "1"]])
      (check (run "xml" "<a b=/>")
             => [["REQUEST_XML" "//@*" ""]])
      (check (run "xml" "<a b= >")
             => [["REQUEST_XML" "//@*" ""]])
      (check (run "xml" (o "<a b=" 34 "1" 34 "/ >"))
             => [["ERR" "XML syntax error on line 1: expected /> in element"]]))

    (test-case "multipart"
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "6"]
                 ["ARGS_POST" "a" "1"]
                 ["FILES" "" "x.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "x.txt" "5"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34)]
                 ["MULTIPART_PART_HEADERS" "f" "Content-Type: text/plain"]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "x.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["ARGS_POST" "a" "1"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 10 "Content-Disposition: form-data; name=" 34 "a" 34 10 10 "1" 10 "--XB--" 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "a" "1"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "preamble" 13 10 "more" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB--" 13 10 "epilogue") mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "a" "1"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "x" 13 10 "--XBnot" 13 10 "--XB-y" 13 10 "--XB--z" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ERR" (o "multipart: expecting a new Part; got line " 34 "--XB--z" 92 "r" 92 "n" 34)]
                 ["FILES_COMBINED_SIZE" "18"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["ARGS_POST" "a" (o "x" 13 10 "--XBnot" 13 10 "--XB-y")]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ARGS_POST" "a" ""]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 13 10 "noheaders" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "9"]
                 ["ARGS_POST" "" "noheaders"]
                 ["MULTIPART_NAME" "" ""]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition form-data" 13 10 13 10 "x" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ERR" (o "malformed MIME header: missing colon: " 34 "Content-Disposition form-data" 34)]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition form-data" 13 10 13 10 "x" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB" inbound: #t)
             => [["ERR" (o "malformed MIME header: missing colon: " 34 "Content-Disposition form-data" 34)]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data;" 13 10 " name=" 34 "cont" 34 13 10 13 10 "x" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "cont" "x"]
                 ["MULTIPART_PART_HEADERS" "cont" (o "Content-Disposition: form-data; name=" 34 "cont" 34)]
                 ["MULTIPART_NAME" "cont" "cont"]])
      (check (run "multipart" (o "--XB" 13 10 " Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "x" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ERR" (o "malformed MIME header initial line: " 34 " Content-Disposition: form-data; name=" 92 34 "a" 92 34 34)]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 "X-Dup: 1" 13 10 "x-dup: 2" 13 10 13 10 "1" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["MULTIPART_DUPLICATE_PART_HEADER" "1"]
                 ["ARGS_POST" "a" "1"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "a" "X-Dup: 1"]
                 ["MULTIPART_PART_HEADERS" "a" "X-Dup: 2"]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "plain.txt" 34 "; filename*=UTF-8''real%20name.txt" 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["FILES" "" "real name.txt"]
                 ["FILES" "" "plain.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "plain.txt" "1"]
                 ["FILES_SIZES" "real name.txt" "1"]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "plain.txt" 34 "; filename*=UTF-8''real%20name.txt")]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "real name.txt"]
                 ["MULTIPART_FILENAME" "f" "plain.txt"]
                 ["MULTIPART_FILENAME_CHARSET" "f" "UTF-8"]
                 ["MULTIPART_FILENAME_LANGUAGE" "f" ""]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename*=iso-8859-1'en'caf%E9.txt" 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["FILES" "" (o "caf" 233 ".txt")]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" (o "caf" 233 ".txt") "1"]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename*=iso-8859-1'en'caf%E9.txt")]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" (o "caf" 233 ".txt")]
                 ["MULTIPART_FILENAME_CHARSET" "f" "iso-8859-1"]
                 ["MULTIPART_FILENAME_LANGUAGE" "f" "en"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename*=" 34 "utf-8''q.txt" 34 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["MULTIPART_INVALID_QUOTING" "1"]
                 ["FILES" "" "q.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "q.txt" "1"]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename*=" 34 "utf-8''q.txt" 34)]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "q.txt"]
                 ["MULTIPART_FILENAME_CHARSET" "f" "utf-8"]
                 ["MULTIPART_FILENAME_LANGUAGE" "f" ""]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename*0=" 34 "a" 34 "; filename*1=" 34 "b.txt" 34 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["FILES" "" "ab.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "ab.txt" "1"]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename*0=" 34 "a" 34 "; filename*1=" 34 "b.txt" 34)]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "ab.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "p.txt" 34 "; filename*0*=utf-8''a%20; filename*1=b" 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["FILES" "" "p.txt"]
                 ["FILES" "" "a b"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "a b" "1"]
                 ["FILES_SIZES" "p.txt" "1"]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "p.txt" 34 "; filename*0*=utf-8''a%20; filename*1=b")]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "p.txt"]
                 ["MULTIPART_FILENAME" "f" "a b"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "p.txt" 34 "; filename*0*=utf-8''a%20; filename*1=b" 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB" inbound: #t)
             => [["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["FILES" "" "p.txt"]
                 ["FILES" "" "a b"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "a b" "1"]
                 ["FILES_SIZES" "p.txt" "1"]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "p.txt" 34 "; filename*0*=utf-8''a%20; filename*1=b")]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "p.txt"]
                 ["MULTIPART_FILENAME" "f" "a b"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename*=bad" 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["ARGS_POST" "f" "d"]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename*=bad")]
                 ["MULTIPART_NAME" "f" "f"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename*=utf-8''%zz%4" 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["FILES" "" "%zz%4"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "%zz%4" "1"]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename*=utf-8''%zz%4")]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "%zz%4"]
                 ["MULTIPART_FILENAME_CHARSET" "f" "utf-8"]
                 ["MULTIPART_FILENAME_LANGUAGE" "f" ""]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "a" 34 "; filename=" 34 "b" 34 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["MULTIPART_DUPLICATE_PART_HEADER" "1"]
                 ["ARGS_POST" "" "d"]
                 ["MULTIPART_PART_HEADERS" "" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "a" 34 "; filename=" 34 "b" 34)]
                 ["MULTIPART_NAME" "" ""]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "a" 34 "; filename=" 34 "a" 34 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["FILES" "" "a"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "a" "1"]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "a" 34 "; filename=" 34 "a" 34)]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=f; filename=a.txt" 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["FILES" "" "a.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "a.txt" "1"]
                 ["MULTIPART_PART_HEADERS" "f" "Content-Disposition: form-data; name=f; filename=a.txt"]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "a.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a;b" 34 "; filename=" 34 "c" 92 34 "d.txt" 34 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["FILES" "" (o "c" 34 "d.txt")]
                 ["FILES_NAMES" "" "a;b"]
                 ["FILES_SIZES" (o "c" 34 "d.txt") "1"]
                 ["MULTIPART_PART_HEADERS" "a;b" (o "Content-Disposition: form-data; name=" 34 "a;b" 34 "; filename=" 34 "c" 92 34 "d.txt" 34)]
                 ["MULTIPART_NAME" "a;b" "a;b"]
                 ["MULTIPART_FILENAME" "a;b" (o "c" 34 "d.txt")]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: attachment; name=" 34 "a" 34 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "" "d"]
                 ["MULTIPART_PART_HEADERS" "" (o "Content-Disposition: attachment; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "" ""]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data" 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "" "d"]
                 ["MULTIPART_PART_HEADERS" "" "Content-Disposition: form-data"]
                 ["MULTIPART_NAME" "" ""]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data" 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB" inbound: #t)
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "" "d"]
                 ["MULTIPART_PART_HEADERS" "" "Content-Disposition: form-data"]
                 ["MULTIPART_NAME" "" ""]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 34 "; filename=" 34 34 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "" "d"]
                 ["MULTIPART_PART_HEADERS" "" (o "Content-Disposition: form-data; name=" 34 34 "; filename=" 34 34)]
                 ["MULTIPART_NAME" "" ""]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 "; filename=" 34 34 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "a" "d"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34 "; filename=" 34 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data name=" 34 "a" 34 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["ARGS_POST" "" "d"]
                 ["MULTIPART_PART_HEADERS" "" (o "Content-Disposition: form-data name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "" ""]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name*=utf-8''x" 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "" "d"]
                 ["MULTIPART_PART_HEADERS" "" "Content-Disposition: form-data; name*=utf-8''x"]
                 ["MULTIPART_NAME" "" ""]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 "; NAME=" 34 "a" 34 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "a" "d"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34 "; NAME=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 "; name=" 34 "b" 34 13 10 13 10 "d" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["MULTIPART_DUPLICATE_PART_HEADER" "1"]
                 ["ARGS_POST" "" "d"]
                 ["MULTIPART_PART_HEADERS" "" (o "Content-Disposition: form-data; name=" 34 "a" 34 "; name=" 34 "b" 34)]
                 ["MULTIPART_NAME" "" ""]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "q" 34 13 10 "Content-Transfer-Encoding: quoted-printable" 13 10 13 10 "a=3D=41b=" 13 10 "c =" 13 10 "d" 9 " " 13 10 "e=" 13 10 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "10"]
                 ["ARGS_POST" "q" (o "a=Abc d" 13 10 "e")]
                 ["MULTIPART_PART_HEADERS" "q" (o "Content-Disposition: form-data; name=" 34 "q" 34)]
                 ["MULTIPART_NAME" "q" "q"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "q" 34 13 10 "Content-Transfer-Encoding: Quoted-Printable" 13 10 13 10 "a=ZZ" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "4"]
                 ["ARGS_POST" "q" "a=ZZ"]
                 ["MULTIPART_PART_HEADERS" "q" (o "Content-Disposition: form-data; name=" 34 "q" 34)]
                 ["MULTIPART_NAME" "q" "q"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "q" 34 13 10 "Content-Transfer-Encoding: Quoted-Printable" 13 10 13 10 "a=ZZ" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB" inbound: #t)
             => [["FILES_COMBINED_SIZE" "4"]
                 ["ARGS_POST" "q" "a=ZZ"]
                 ["MULTIPART_PART_HEADERS" "q" (o "Content-Disposition: form-data; name=" 34 "q" 34)]
                 ["MULTIPART_NAME" "q" "q"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "q" 34 13 10 "content-transfer-encoding: quoted-printable" 13 10 13 10 "a=" 13 "b" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ERR" "quotedprintable: invalid hex byte 0x0d"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["MULTIPART_PART_HEADERS" "q" (o "Content-Disposition: form-data; name=" 34 "q" 34)]
                 ["MULTIPART_NAME" "q" "q"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "q" 34 13 10 "Content-Transfer-Encoding: quoted-printable" 13 10 13 10 "a" 1 "b" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ERR" "quotedprintable: invalid unescaped byte 0x01 in body"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["MULTIPART_PART_HEADERS" "q" (o "Content-Disposition: form-data; name=" 34 "q" 34)]
                 ["MULTIPART_NAME" "q" "q"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "q" 34 13 10 "Content-Transfer-Encoding: quoted-printable" 13 10 13 10 "a= x" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "4"]
                 ["ARGS_POST" "q" "a= x"]
                 ["MULTIPART_PART_HEADERS" "q" (o "Content-Disposition: form-data; name=" 34 "q" 34)]
                 ["MULTIPART_NAME" "q" "q"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "q" 34 "; filename=" 34 "f.txt" 34 13 10 "Content-Transfer-Encoding: quoted-printable" 13 10 13 10 "=41=4" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "3"]
                 ["FILES" "" "f.txt"]
                 ["FILES_NAMES" "" "q"]
                 ["FILES_SIZES" "f.txt" "3"]
                 ["MULTIPART_PART_HEADERS" "q" (o "Content-Disposition: form-data; name=" 34 "q" 34 "; filename=" 34 "f.txt" 34)]
                 ["MULTIPART_NAME" "q" "q"]
                 ["MULTIPART_FILENAME" "q" "f.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB junk" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ERR" (o "multipart: expecting a new Part; got line " 34 "--XB junk" 92 "r" 92 "n" 34)]
                 ["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["ARGS_POST" "a" "1"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "X" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "b" 34 13 10 13 10 "2" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "5"]
                 ["ARGS_POST" "a" (o "1" 13 10 "X")]
                 ["ARGS_POST" "b" "2"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "b" (o "Content-Disposition: form-data; name=" 34 "b" 34)]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "b" "b"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13) mime: "multipart/form-data; boundary=XB")
             => [["ERR" (o "malformed MIME header: missing colon: " 34 92 "r" 34)]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13) mime: "multipart/form-data; boundary=XB")
             => [["ERR" (o "malformed MIME header line: " 34 "Content-Disposition: form-data; name=" 92 34 "a" 92 34 92 "r" 34)]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13) mime: "multipart/form-data; boundary=XB" inbound: #t)
             => [["ERR" (o "malformed MIME header line: " 34 "Content-Disposition: form-data; name=" 92 34 "a" 92 34 92 "r" 34)]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: for") mime: "multipart/form-data; boundary=XB")
             => [])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 "; filename=" 34 "f.bin" 34 13 10 13 10 "111111111111111111111111111111111111111111") mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "42"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["FILES" "" "f.bin"]
                 ["FILES_NAMES" "" "a"]
                 ["FILES_SIZES" "f.bin" "42"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34 "; filename=" 34 "f.bin" 34)]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_FILENAME" "a" "f.bin"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 "X-Bad: a" 1 "b" 13 10 13 10 "1" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ERR" (o "malformed MIME header line: " 34 "X-Bad: a" 92 "x01b" 34)]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 "X Bad: v" 13 10 13 10 "1" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "a" "1"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "a" "X Bad: v"]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 "Bad" 128 ": v" 13 10 13 10 "1" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ERR" (o "malformed MIME header line: " 34 "Bad" 92 "x80: v" 34)]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 ": v" 13 10 13 10 "1" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ERR" (o "malformed MIME header line: " 34 ": v" 34)]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 "content-disposition: form-data; name=" 34 "b" 34 13 10 13 10 "1" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["MULTIPART_DUPLICATE_PART_HEADER" "1"]
                 ["ARGS_POST" "a" "1"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "b" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 "Content-Disposition : form-data; name=" 34 "b" 34 13 10 13 10 "1" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "a" "1"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition : form-data; name=" 34 "b" 34)]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 "Content-Disposition : form-data; name=" 34 "b" 34 13 10 13 10 "1" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB" inbound: #t)
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "a" "1"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition : form-data; name=" 34 "b" 34)]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 "x-a: " 195 169 255 13 10 13 10 "1" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "a" "1"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "a" (o "X-A: " 195 169 255)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10) mime: "multipart/form-data; boundary=XB")
             => [])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34) mime: "multipart/form-data; boundary=XB")
             => [])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10) mime: "multipart/form-data; boundary=XB")
             => [["MULTIPART_STRICT_ERROR" "1"]
                 ["ARGS_POST" "a" ""]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10) mime: "multipart/form-data; boundary=XB")
             => [])
      (check (run "multipart" "--XB" mime: "multipart/form-data; boundary=XB")
             => [["ERR" "multipart: NextPart: EOF"]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" "--XB--" mime: "multipart/form-data; boundary=XB")
             => [])
      (check (run "multipart" (o "--XB--" 13 10 "--XB" 13 10 13 10 "x" 13 10) mime: "multipart/form-data; boundary=XB")
             => [])
      (check (run "multipart" (o "--XB--" 13 10 "--XB" 13 10 13 10 "x" 13 10) mime: "multipart/form-data; boundary=XB" inbound: #t)
             => [])
      (check (run "multipart" (o 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "v" 13 10 "--XB--") mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "a" "v"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB  " 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "v" 13 10 "--XB--  " 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "a" "v"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "v" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ERR" (o "multipart: expecting a new Part; got line " 34 "--XB--" 92 "r" 92 "n" 34)]
                 ["FILES_COMBINED_SIZE" "2"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["ARGS_POST" "a" (o "v" 13)]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 10 10 "v" 10 "--XB--" 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "9"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["ARGS_POST" "a" (o "v" 10 "--XB--" 10)]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "--XB" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ERR" (o "malformed MIME header: missing colon: " 34 "--XB--" 34)]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["ARGS_POST" "a" ""]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "--XBx" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "5"]
                 ["ARGS_POST" "a" "--XBx"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "--XB-" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "5"]
                 ["ARGS_POST" "a" "--XB-"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "v" 13 10 "--XB" 13 10 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "" ""]
                 ["ARGS_POST" "a" "v"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "" ""]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "v" 13 10 "--XB" 13 10 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB" inbound: #t)
             => [["FILES_COMBINED_SIZE" "1"]
                 ["ARGS_POST" "" ""]
                 ["ARGS_POST" "a" "v"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_NAME" "" ""]
                 ["MULTIPART_NAME" "a" "a"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "v" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "b" 34 13 10 13 10 "w") mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "2"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["ARGS_POST" "a" "v"]
                 ["ARGS_POST" "b" "w"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "b" (o "Content-Disposition: form-data; name=" 34 "b" 34)]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "b" "b"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "v" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "b" 34 13 10 13 10 "w" 13 10 "--X") mime: "multipart/form-data; boundary=XB")
             => [["FILES_COMBINED_SIZE" "2"]
                 ["MULTIPART_STRICT_ERROR" "1"]
                 ["ARGS_POST" "a" "v"]
                 ["ARGS_POST" "b" "w"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "b" (o "Content-Disposition: form-data; name=" 34 "b" 34)]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "b" "b"]])
      (check (run "multipart" (o "--XB" 13 10 "  " 13 10 13 10 "v" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB")
             => [["ERR" (o "malformed MIME header initial line: " 34 "  " 34)]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10))
             => [["ERR" "mime: no media type"]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "text/plain")
             => [["ERR" "not a multipart body"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/form-data")
             => [["ERR" "multipart: boundary is empty"]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=")
             => [["ERR" "mime: invalid media parameter"]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: (o "multipart/form-data; boundary=" 34 "XB" 34))
             => [["FILES_COMBINED_SIZE" "6"]
                 ["ARGS_POST" "a" "1"]
                 ["FILES" "" "x.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "x.txt" "5"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34)]
                 ["MULTIPART_PART_HEADERS" "f" "Content-Type: text/plain"]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "x.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "Multipart/Form-Data; Boundary=XB")
             => [["FILES_COMBINED_SIZE" "6"]
                 ["ARGS_POST" "a" "1"]
                 ["FILES" "" "x.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "x.txt" "5"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34)]
                 ["MULTIPART_PART_HEADERS" "f" "Content-Type: text/plain"]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "x.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB; boundary=XC")
             => [["ERR" "mime: duplicate parameter name"]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB; boundary=XB")
             => [["FILES_COMBINED_SIZE" "6"]
                 ["ARGS_POST" "a" "1"]
                 ["FILES" "" "x.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "x.txt" "5"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34)]
                 ["MULTIPART_PART_HEADERS" "f" "Content-Type: text/plain"]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "x.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/form-data;boundary=XB;")
             => [["FILES_COMBINED_SIZE" "6"]
                 ["ARGS_POST" "a" "1"]
                 ["FILES" "" "x.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "x.txt" "5"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34)]
                 ["MULTIPART_PART_HEADERS" "f" "Content-Type: text/plain"]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "x.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary*=utf-8''XB")
             => [["FILES_COMBINED_SIZE" "6"]
                 ["ARGS_POST" "a" "1"]
                 ["FILES" "" "x.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "x.txt" "5"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34)]
                 ["MULTIPART_PART_HEADERS" "f" "Content-Type: text/plain"]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "x.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary*0=X; boundary*1=B")
             => [["FILES_COMBINED_SIZE" "6"]
                 ["ARGS_POST" "a" "1"]
                 ["FILES" "" "x.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "x.txt" "5"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34)]
                 ["MULTIPART_PART_HEADERS" "f" "Content-Type: text/plain"]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "x.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=X B")
             => [["ERR" "mime: invalid media parameter"]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: (o "multipart/form-data; boundary=" 34 "X" 92 34 "B" 34))
             => [["ERR" "multipart: NextPart: EOF"]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/mixed; boundary=XB")
             => [["FILES_COMBINED_SIZE" "6"]
                 ["ARGS_POST" "a" "1"]
                 ["FILES" "" "x.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "x.txt" "5"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34)]
                 ["MULTIPART_PART_HEADERS" "f" "Content-Type: text/plain"]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "x.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart; boundary=XB")
             => [["ERR" "not a multipart body"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/form-data boundary=XB")
             => [["ERR" "mime: unexpected content after media subtype"]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/form-data; =XB")
             => [["ERR" "mime: invalid media parameter"]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: " multipart/form-data ; boundary = XB ")
             => [["FILES_COMBINED_SIZE" "6"]
                 ["ARGS_POST" "a" "1"]
                 ["FILES" "" "x.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "x.txt" "5"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34)]
                 ["MULTIPART_PART_HEADERS" "f" "Content-Type: text/plain"]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "x.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: "multipart/form-data; boundary=XB; x")
             => [["ERR" "mime: invalid media parameter"]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: (o "multipart/form-data; boundary=" 34 "XB"))
             => [["ERR" "mime: invalid media parameter"]
                 ["MULTIPART_STRICT_ERROR" "1"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: (o "multipart/form-data;" 194 160 "boundary=XB"))
             => [["FILES_COMBINED_SIZE" "6"]
                 ["ARGS_POST" "a" "1"]
                 ["FILES" "" "x.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "x.txt" "5"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34)]
                 ["MULTIPART_PART_HEADERS" "f" "Content-Type: text/plain"]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "x.txt"]])
      (check (run "multipart" (o "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "a" 34 13 10 13 10 "1" 13 10 "--XB" 13 10 "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34 13 10 "Content-Type: text/plain" 13 10 13 10 "hello" 13 10 "--XB--" 13 10) mime: (o 194 133 "multipart/form-data; boundary=XB"))
             => [["FILES_COMBINED_SIZE" "6"]
                 ["ARGS_POST" "a" "1"]
                 ["FILES" "" "x.txt"]
                 ["FILES_NAMES" "" "f"]
                 ["FILES_SIZES" "x.txt" "5"]
                 ["MULTIPART_PART_HEADERS" "a" (o "Content-Disposition: form-data; name=" 34 "a" 34)]
                 ["MULTIPART_PART_HEADERS" "f" (o "Content-Disposition: form-data; name=" 34 "f" 34 "; filename=" 34 "x.txt" 34)]
                 ["MULTIPART_PART_HEADERS" "f" "Content-Type: text/plain"]
                 ["MULTIPART_NAME" "a" "a"]
                 ["MULTIPART_NAME" "f" "f"]
                 ["MULTIPART_FILENAME" "f" "x.txt"]]))))
