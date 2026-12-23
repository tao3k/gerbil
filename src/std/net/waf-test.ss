;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; :std/net/waf unit-tests: rules over transactions, as Coraza v3.8.1 runs them
(import :std/test
        :std/net/waf
        :std/net/waf/seclang
        :std/net/waf/rule
        :std/net/waf/transaction
        :std/net/waf/collection
        :std/net/waf/operator)
(export waf-test)

;; a firewall of SecLang text, On unless the text says otherwise
(def (firewall text)
  (compile-waf (read-seclang (string-append "SecRuleEngine On\nSecRequestBodyAccess On\n" text))))

;; a GET of uri with headers, through phases 1 and 2: the transaction
(def (get w uri (headers []) (body #f))
  (let (tx (waf-transaction w "test"))
    (process-connection! tx "127.0.0.1" 40000 "127.0.0.1" 80)
    (process-uri! tx uri (if body "POST" "GET") "HTTP/1.1")
    (for-each (lambda (h) (add-request-header! tx (car h) (cdr h))) headers)
    (or (process-request-headers! tx)
        (process-request-body! tx (or body "")))
    tx))

(def (matched-ids tx)
  (reverse (map (lambda (m) (rule-id (car m))) (transaction-matched tx))))

(def (tx-var tx name (key #f))
  (if key
    (cmap-get (tx-map tx name) key)
    (tx-single tx name)))

(def waf-test
  (test-suite "std/net/waf"
    (test-case "the request's variables"
      (let (tx (get (firewall "") "/a/b%20c.php?x=1&y=two+words&x=3#frag"
                    '(("Host" . "example.com") ("Cookie" . "a=1; b=2; a=3")
                      ("Content-Type" . "application/x-www-form-urlencoded"))))
        (check (tx-var tx "REQUEST_FILENAME") => "/a/b c.php")
        (check (tx-var tx "REQUEST_BASENAME") => "b c.php")
        (check (tx-var tx "QUERY_STRING") => "x=1&y=two+words&x=3")
        (check (tx-var tx "REQUEST_URI") => "/a/b%20c.php?x=1&y=two+words&x=3")
        (check (tx-var tx "REQUEST_LINE")
               => "GET /a/b%20c.php?x=1&y=two+words&x=3#frag HTTP/1.1")
        (check (tx-var tx "ARGS_GET" "x") => ["1" "3"])
        (check (tx-var tx "ARGS_GET" "Y") => ["two words"])
        (check (tx-var tx "REQUEST_COOKIES" "a") => ["1" "3"])
        (check (tx-var tx "REQBODY_PROCESSOR") => "URLENCODED")
        (check (tx-var tx "REMOTE_ADDR") => "127.0.0.1")))
    (test-case "a URI Go can't parse"
      (let (tx (get (firewall "") "/a%zz?q=1"))
        (check (tx-var tx "URI_PARSE_ERROR") => "1")
        (check (tx-var tx "REQUEST_FILENAME") => "/a%zz")
        (check (tx-var tx "ARGS_GET" "q") => ["1"])))
    (test-case "deny, with its status, stops the request"
      (let (tx (get (firewall "SecRule ARGS:id \"@rx ^\\d+$\" \"id:1,phase:1,pass,nolog\"
SecRule ARGS \"@contains attack\" \"id:2,phase:1,deny,status:406,log\"
SecRule ARGS \"@unconditionalMatch\" \"id:3,phase:1,pass,log\"")
                    "/?id=12&q=an+attack"))
        (check (matched-ids tx) => [1 2])
        (check (interruption-rule-id (transaction-interruption tx)) => 2)
        (check (interruption-status (transaction-interruption tx)) => 406)))
    (test-case "detection only: everything runs, the first interruption kept aside"
      (let (tx (get (firewall "SecRuleEngine DetectionOnly
SecRule ARGS \"@contains a\" \"id:2,phase:1,deny,log\"
SecRule ARGS \"@contains b\" \"id:3,phase:1,drop,log\"")
                    "/?q=ab"))
        (check (matched-ids tx) => [2 3])
        (check (transaction-interruption tx) => #f)
        (check (interruption-rule-id (transaction-detected tx)) => 2)))
    (test-case "setvar, macros and chains"
      (let (tx (get (firewall "SecAction \"id:1,phase:1,pass,nolog,setvar:tx.score=0,setvar:tx.limit=5\"
SecRule ARGS \"@rx (\\w+)=(\\d+)\" \"id:2,phase:1,pass,capture,nolog,setvar:tx.score=+%{tx.2},setvar:'tx.%{tx.1}=seen'\"
SecRule TX:score \"@gt %{tx.limit}\" \"id:3,phase:1,pass,log,chain\"
  SecRule TX:abc \"@streq seen\" \"setvar:tx.chained=1\"
SecRule TX:score \"@lt 0\" \"id:4,phase:1,pass,log,setvar:tx.never=1\"")
                    "/?q=abc%3D7"))
        (check (tx-var tx "TX" "score") => ["7"])
        (check (tx-var tx "TX" "abc") => ["seen"])
        (check (tx-var tx "TX" "chained") => ["1"])
        (check (tx-var tx "TX" "never") => [])
        (check (matched-ids tx) => [1 2 3])))
    (test-case "transformations, multiMatch and t:none"
      (let (tx (get (firewall "SecRule ARGS \"@streq <script>\" \"id:1,phase:1,pass,log,t:urlDecode,t:lowercase\"
SecRule ARGS \"@streq %3CSCRIPT%3E\" \"id:2,phase:1,pass,log,t:lowercase,t:none\"
SecRule ARGS \"@streq <SCRIPT>\" \"id:3,phase:1,pass,log,multiMatch,t:urlDecode,t:lowercase\"
SecRule ARGS \"@streq <SCRIPT>\" \"id:4,phase:1,pass,log,t:urlDecode,t:lowercase\"")
                    "/?q=%253CSCRIPT%253E"))
        (check (matched-ids tx) => [1 2 3])))
    (test-case "exclusions, counts and keys by regular expression"
      (let (tx (get (firewall "SecRule ARGS|!ARGS:safe \"@contains x\" \"id:1,phase:1,pass,log\"
SecRule &ARGS \"@eq 3\" \"id:2,phase:1,pass,log\"
SecRule ARGS_NAMES:/^saf/ \"@streq safe\" \"id:3,phase:1,pass,log\"
SecRule REQUEST_HEADERS:/^x-/ \"@streq yes\" \"id:4,phase:1,pass,log\"
SecRule ARGS:safe \"@contains y\" \"id:5,phase:1,pass,log\"")
                    "/?safe=x&a=b&c=d" '(("X-Thing" . "yes"))))
        (check (matched-ids tx) => [2 3 4])))
    (test-case "skipAfter, markers and ctl:ruleRemoveById"
      (let (tx (get (firewall "SecRule ARGS:a \"@streq 1\" \"id:1,phase:1,pass,nolog,skipAfter:END\"
SecRule ARGS \"@unconditionalMatch\" \"id:2,phase:1,pass,log\"
SecMarker END
SecRule ARGS:b \"@streq 1\" \"id:3,phase:1,pass,nolog,ctl:ruleRemoveById=4\"
SecRule ARGS \"@unconditionalMatch\" \"id:4,phase:1,pass,log\"
SecRule ARGS \"@unconditionalMatch\" \"id:5,phase:1,pass,log\"")
                    "/?a=1&b=1"))
        (check (matched-ids tx) => [1 3 5])))
    (test-case "a urlencoded body"
      (let (tx (get (firewall "SecRule ARGS_POST:name \"@streq drew\" \"id:1,phase:2,pass,log\"
SecRule REQUEST_BODY \"@contains name=\" \"id:2,phase:2,pass,log\"")
                    "/form" '(("Content-Type" . "application/x-www-form-urlencoded"))
                    "name=drew&x=1"))
        (check (matched-ids tx) => [1 2])
        (check (tx-var tx "REQUEST_BODY_LENGTH") => "13")))
    (test-case "operators"
      (let (tx (get (firewall "SecRule REMOTE_ADDR \"@ipMatch 10.0.0.0/8,127.0.0.1\" \"id:1,phase:1,pass,log\"
SecRule ARGS:a \"@pm foo BAR baz\" \"id:2,phase:1,pass,log\"
SecRule ARGS:a \"@validateByteRange 32-126\" \"id:3,phase:1,pass,log\"
SecRule ARGS:b \"@validateUtf8Encoding\" \"id:4,phase:1,pass,log\"
SecRule ARGS:a \"@within xbarbazy\" \"id:5,phase:1,pass,log\"
SecRule ARGS:c \"@detectSQLi\" \"id:6,phase:1,pass,log\"
SecRule ARGS:d \"@detectXSS\" \"id:7,phase:1,pass,log\"
SecRule ARGS:a \"@beginsWith BA\" \"id:8,phase:1,pass,log\"")
                    "/?a=BARBAZ&b=%C0%AF&c=1'+OR+1=1--&d=<script>alert(1)</script>"))
        (check (matched-ids tx) => [1 2 4 6 7 8])))

    (test-case "SecRuleRemoveById, ByTag and ByMsg take out the rules read before them"
      (let (w (firewall "SecRule ARGS \"@contains a\" \"id:1,phase:1,pass,log\"
SecRule ARGS \"@contains a\" \"id:2,phase:1,pass,log,tag:'x'\"
SecRule ARGS \"@contains a\" \"id:3,phase:1,pass,log,msg:'rule three'\"
SecRule ARGS \"@contains a\" \"id:4,phase:1,pass,log\"
SecRule ARGS \"@contains a\" \"id:5,phase:1,pass,log\"
SecRule ARGS \"@contains a\" \"id:7,phase:1,pass,log\"
SecRuleRemoveById 1 4-5
SecRuleRemoveByTag x
SecRuleRemoveByMsg \"rule three\"
SecRule ARGS \"@contains a\" \"id:6,phase:1,pass,log,tag:'x'\""))
        (check (matched-ids (get w "/?q=a")) => [7 6])
        (check (waf-rule w 1) => #f)
        (check (rule-id (waf-rule w 6)) => 6)))

    (test-case "a rule that doesn't compile is refused with its file and line"
      (let (message (with-catch error-message
                                (lambda () (firewall "SecMarker a\nSecRule ARGS \"@nonesuch x\" \"id:1\""))))
        (check (substring message 0 10) => "seclang:4:")))

    (test-case "skip counts rules within its own phase"
      (let (w (firewall "SecRule ARGS \"@contains a\" \"id:1,phase:1,pass,log,skip:3\"
SecRule ARGS \"@contains a\" \"id:2,phase:1,pass,log\"
SecRule ARGS \"@contains a\" \"id:3,phase:2,pass,log\"
SecRule ARGS \"@contains a\" \"id:4,phase:2,pass,log\"
SecRule ARGS \"@contains a\" \"id:5,phase:2,pass,log\""))
        (check (matched-ids (get w "/?q=a")) => [1 3 4 5])))

    (test-case "an operator's argument is matched as its UTF-8, as the request is"
      (let (w (firewall "SecRule ARGS \"@streq \xe9;\" \"id:1,phase:1,pass,log\"
SecRule ARGS \"@contains \xe9;\" \"id:2,phase:1,pass,log\"
SecRule ARGS \"@rx \xe9;\\xff\" \"id:3,phase:1,pass,log\""))
        (check (matched-ids (get w "/?q=%C3%A9")) => [1 2])
        (check (matched-ids (get w "/?q=%C3%A9%FF")) => [2 3])))

    (test-case "SecRuleRemoveByMsg compares the msg as written, macros and all"
      (let (w (firewall "SecRule ARGS \"@contains a\" \"id:1,phase:1,pass,log,msg:'with %{TX.0}'\"
SecRule ARGS \"@contains a\" \"id:2,phase:1,pass,log,msg:'with'\"
SecRuleRemoveByMsg \"with %{TX.0}\""))
        (check (matched-ids (get w "/?q=a")) => [2])))

    (test-case "SecRuleEngine and the body switches are checked"
      (check (with-catch (lambda (e) 'refused) (lambda () (firewall "SecRuleEngine Maybe")))
             => 'refused)
      (check (with-catch (lambda (e) 'refused) (lambda () (firewall "SecResponseBodyAccess Yes")))
             => 'refused))

    (test-case "SecResponseBodyMimeTypesClear"
      (check (waf-setting (firewall "SecResponseBodyMimeType text/html\nSecResponseBodyMimeTypesClear")
                          "SecResponseBodyMimeType")
             => #f))

    (test-case "@rx matches bytes when its \\x escapes are not UTF-8"
      (check (matches-arbitrary-bytes? "a\\xff") => #t)
      (check (matches-arbitrary-bytes? "\\x{ff}b") => #t)
      (check (matches-arbitrary-bytes? "\\xc3\\xa9") => #f)
      (check (matches-arbitrary-bytes? "abc") => #f)
      ;; a short escape at the end is taken as it is, and the rest still checked
      (check (matches-arbitrary-bytes? "abc\\x4") => #f)
      (check (matches-arbitrary-bytes? "\\xffab\\x") => #t))))
