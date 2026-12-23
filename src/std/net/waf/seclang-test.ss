;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; std/net/waf/seclang tests
(import :std/test
        :std/net/waf/seclang)
(export seclang-test)

(def (variables rule)
  (map (lambda (v) [(secvariable-name v) (secvariable-key v)
                    (secvariable-exclude? v) (secvariable-count? v)])
       (secrule-variables rule)))

(def (operator rule)
  (let (op (secrule-operator rule))
    [(secoperator-name op) (secoperator-argument op) (secoperator-negated? op)]))

(def seclang-test
  (test-suite "test :std/net/waf/seclang"
    (test-case "a rule over lines, with comments"
      (def ds (read-seclang (string-append "# a comment\n" "\n" "SecRule ARGS|!ARGS:id|&TX:x|REQUEST_HEADERS:'User-Agent' \"@rx a\\\"b\" \\\n" "    \"id:1,phase:2,\\\n" "    t:none,t:lowercase,msg:'one, two: three',\\\n" "    setvar:'tx.score=+%{tx.critical_anomaly_score}'\"\n")
                            source: "test.conf"))
      (check (length ds) => 1)
      (def rule (car ds))
      (check (secrule-line rule) => 3)
      (check (secrule-source rule) => "test.conf")
      (check (variables rule)
             => [["ARGS" #f #f #f] ["ARGS" "id" #t #f] ["TX" "x" #f #t]
                 ["REQUEST_HEADERS" "User-Agent" #f #f]])
      (check (operator rule) => ["rx" "a\"b" #f])
      (check (secrule-actions rule)
             => [["id" . "1"] ["phase" . "2"] ["t" . "none"] ["t" . "lowercase"]
                 ["msg" . "one, two: three"]
                 ["setvar" . "tx.score=+%{tx.critical_anomaly_score}"]]))

    (test-case "keys that are regular expressions or XPaths"
      (def rule (car (read-seclang "SecRule ARGS:/^(a|b)$/|XML:/*|XML://@* \"x\" \"id:2\"")))
      (check (variables rule)
             => [["ARGS" [regex: "^(a|b)$"] #f #f] ["XML" "/*" #f #f] ["XML" "//@*" #f #f]]))

    (test-case "operators"
      (def (op text) (operator (car (read-seclang (string-append "SecRule ARGS " text)))))
      (check (op "\"^a+$\"") => ["rx" "^a+$" #f])
      (check (op "\"!@eq 0\"") => ["eq" "0" #t])
      (check (op "\"@unconditionalMatch\"") => ["unconditionalMatch" "" #f])
      (check (op "\"@pm a b c\"") => ["pm" "a b c" #f])
      (check (op "@detectSQLi") => ["detectSQLi" "" #f]))

    (test-case "the other directives"
      (def ds (read-seclang (string-append "SecRuleEngine DetectionOnly\n" "SecAction \"id:900000,phase:1,pass,nolog,setvar:tx.paranoia=1\"\n" "SecDefaultAction \"phase:2,log,auditlog,pass\"\n" "SecMarker \"END-HOST-CHECK\"\n" "SecRuleUpdateTargetById 942100 \"!ARGS:password\"\n" "SecResponseBodyMimeType text/plain text/html\n")
                            ))
      (check (map secsetting? ds) => [#t #f #f #f #f #t])
      (check (secsetting-arguments (car ds)) => ["DetectionOnly"])
      (check (secaction-actions (cadr ds))
             => [["id" . "900000"] ["phase" . "1"] ["pass" . #f] ["nolog" . #f]
                 ["setvar" . "tx.paranoia=1"]])
      (check (secdefault-actions (caddr ds))
             => [["phase" . "2"] ["log" . #f] ["auditlog" . #f] ["pass" . #f]])
      (check (secmarker-name (list-ref ds 3)) => "END-HOST-CHECK")
      (check (secupdate-ids (list-ref ds 4)) => "942100")
      (check (map secvariable-exclude? (secupdate-variables (list-ref ds 4))) => [#t])
      (check (secsetting-arguments (list-ref ds 5)) => ["text/plain" "text/html"]))

    (test-case "Include reads through the caller"
      (def (include name source line)
        (read-seclang "SecMarker inner" source: name))
      (def ds (read-seclang "SecMarker a\nInclude other.conf\nSecMarker b" include: include))
      (check (map secmarker-name ds) => ["a" "inner" "b"])
      (check (map directive-source ds) => ["seclang" "other.conf" "seclang"])
      (check (with-catch (lambda (e) 'refused) (lambda () (read-seclang "Include x.conf")))
             => 'refused))

    (test-case "a directive Coraza doesn't know, or that changes rules as this engine can't, is refused"
      (def (refusal text)
        (with-catch (lambda (e) (error-message e)) (lambda () (read-seclang text source: "x.conf"))))
      (check (refusal "SecRuleEngine On\nSecNonesuch On") => "x.conf:2: unknown directive SecNonesuch")
      (check (refusal "SecRuleUpdateActionById 1 \"deny\"")
             => "x.conf:1: SecRuleUpdateActionById is not supported")
      (check (map secsetting-name (read-seclang "SecAuditEngine Off\nSecRuleRemoveById 1"))
             => ["SecAuditEngine" "SecRuleRemoveById"]))))
