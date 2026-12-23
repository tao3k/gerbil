;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Translated from OWASP Coraza v3.8.1 (Apache License 2.0): see NOTICE in this directory.
;;; Rules: SecLang's directives compiled into a firewall, and evaluated phase by phase over a
;;; transaction, as Coraza v3.8.1 does it
(import :std/error
        :std/text/rx
        ./seclang
        ./transform
        ./collection
        ./transaction
        ./operator)
(export (struct-out waf rule rule-variable match-data)
        compile-waf waf-rule evaluate-phase!
        severity-name)

;;; The firewall
(defstruct waf
  ((rules      :- :list)        ; every top-level rule and marker, in order
   (phases     :- :vector)      ; the rules each phase runs (its own and phase 0's), by phase
   (by-id      :- :t)           ; id -> rule
   (settings   :- :t)           ; directive name, lowered -> its arguments
   (prefix-ids :- :t)           ; "t1+t2..." -> a number, for the transformation cache
   (log        :- :t))          ; #f, or (lambda (tx rule matches)) for each rule that logs
  final: #t)

(defstruct rule
  ((id           :- :fixnum)
   (parent-id    :- :fixnum)
   (phase        :- :fixnum)
   (secmark      :- :t)         ; a marker's name, or #f
   (variables    :- :list)      ; rule-variables
   (operator     :- :t)         ; (lambda (tx value)), or #f for an action or a marker
   (negated?     :- :boolean)
   (transforms   :- :list)      ; the transformation procedures, in order
   (prefix-ids   :- :list)      ; the cache's number for each prefix of the transformations
   (msg          :- :t)         ; a macro, or #f
   (logdata      :- :t)         ; a macro, or #f
   (severity     :- :t)         ; 0 to 7, or #f
   (tags         :- :list)
   (rev          :- :string)
   (ver          :- :string)
   (maturity     :- :fixnum)
   (accuracy     :- :fixnum)
   (status       :- :t)         ; for deny and redirect, or #f
   (capture?     :- :boolean)
   (multi-match? :- :boolean)
   (log?         :- :boolean)
   (audit?       :- :boolean)
   (has-chain?   :- :boolean)
   (actions      :- :list)      ; nondisruptive: (lambda (tx rule))s, in order
   (flow         :- :list)      ; flow and disruptive: (lambda (tx rule))s, in order
   (disruptive   :- :t)         ; the disruptive action's name, or #f
   (chain        :- :t)         ; the next rule of the chain, or #f
   (source       :- :t)
   (line         :- :t)
   (id-text      :- :t))        ; RULE:id, once evaluated
  final: #t)

;; A variable of a rule: its number and name, its key (lowered but for ARGS's), or a regular
;; expression for keys, the keys left out, and & for a count
(defstruct rule-variable
  ((index      :- :fixnum)
   (name       :- :string)
   (key        :- :string)
   (key-rx     :- :t)
   (exceptions :- :list)
   (count?     :- :boolean))
  final: #t)

;; One match: what was matched, in which chain link, and the message and data it gave
(defstruct match-data
  ((variable    :- :string)
   (key         :- :string)
   (value       :- :string)
   (chain-level :- :fixnum)
   (message     :- :t)
   (data        :- :t))
  final: #t)

(def (waf-rule (w : waf) (id : :fixnum))
  => (:- (Maybe rule))
  (hash-get (waf-by-id w) id))

;;; Helpers
(def (string-find (s : :string) (c : :char) (start 0))
  (let loop ((i start))
    (cond ((fx>= i (string-length s)) #f)
          ((eqv? (string-ref s i) c) i)
          (else (loop (fx+ i 1))))))

(def (string-trim (s : :string))
  (let* ((n (string-length s))
         (start (let loop ((i 0))
                  (if (and (fx< i n) (char-whitespace? (string-ref s i))) (loop (fx+ i 1)) i)))
         (end (let loop ((i n))
                (if (and (fx> i start) (char-whitespace? (string-ref s (fx- i 1))))
                  (loop (fx- i 1)) i))))
    (substring s start end)))

(def (split-on (s : :string) (c : :char))
  (let loop ((start 0) (out []))
    (let (i (string-find s c start))
      (if i
        (loop (fx+ i 1) (cons (substring s start i) out))
        (reverse (cons (substring s start (string-length s)) out))))))

(def (atoi-or-fail (s : :string) what)
  (let-values (((n ok?) (go-atoi s)))
    (unless ok? (raise-bad-argument compile-waf what s))
    n))

(def (octets (s : :string)) (string->octets s))

;; ARGS and its kin keep their keys' case
(def (case-sensitive-variable? (name : :string))
  (member name '("ARGS" "ARGS_NAMES" "ARGS_GET" "ARGS_POST" "ARGS_GET_NAMES" "ARGS_POST_NAMES")))

(def severity-names #("emergency" "alert" "critical" "error" "warning" "notice" "info" "debug"))

(def (severity-name (s : (Maybe :fixnum)))
  => (:- :string)
  (if s (vector-ref severity-names s) "unknown"))

(def (parse-severity (s : :string))
  (let-values (((n ok?) (go-atoi s)))
    (if (and ok? (<= 0 n 7))
      n
      (let loop ((i 0))
        (cond ((fx= i 8) (raise-bad-argument compile-waf "a severity" s))
              ((string-ci=? (vector-ref severity-names i) s) i)
              (else (loop (fx+ i 1))))))))

(def (parse-phase (s : :string))
  (cond ((string-ci=? s "request") 2)
        ((string-ci=? s "response") 4)
        ((string-ci=? s "logging") 5)
        (else (let (n (atoi-or-fail s "a phase"))
                (unless (<= 1 n 5) (raise-bad-argument compile-waf "a phase" s))
                n))))

;;; Actions
(def metadata-actions '("id" "phase" "msg" "tag" "rev" "ver" "severity" "maturity" "accuracy"))
(def disruptive-actions '("allow" "block" "deny" "drop" "pass" "redirect"))

(def (action-name a) (string-downcase (car a)))
(def (metadata? a) (member (action-name a) metadata-actions))
(def (disruptive? a) (member (action-name a) disruptive-actions))

;; Coraza's mergeActions: the defaults' nondisruptive actions, then the rule's own; the rule's
;; disruptive action, unless it is block, else the defaults'
(def (merge-actions actions defaults)
  (let* ((default-disruptive (let loop ((ds defaults) (found #f))
                               (cond ((null? ds) found)
                                     ((disruptive? (car ds)) (loop (cdr ds) (car ds)))
                                     (else (loop (cdr ds) found)))))
         (base (filter (lambda (a) (not (or (disruptive? a) (metadata? a)))) defaults))
         (own (filter (lambda (a) (not (and (disruptive? a) (equal? (action-name a) "block"))))
                      actions))
         (has-disruptive? (ormap disruptive? own)))
    (append base own (if (or has-disruptive? (not default-disruptive)) [] [default-disruptive]))))

;;; Variables
(def (regex-key k) (and (pair? k) (eq? (car k) regex:) (cadr k)))

(def (compile-key-rx (pattern : :string) (name : :string))
  (let (pattern (if (case-sensitive-variable? name) pattern (string-downcase pattern)))
    (if (literal-prefix? pattern)
      (substring pattern 1 (string-length pattern))
      (compile-rx pattern))))

;; ^ and then only letters, digits, _ and -: what key-match? reads as a prefix
(def (literal-prefix? (pattern :- :string)) => :boolean
  (and (fx> (string-length pattern) 1)
       (eqv? (string-ref pattern 0) #\^)
       (let loop ((i 1))
         (or (fx= i (string-length pattern))
             (let (c (string-ref pattern i))
               (and (or (char<=? #\a c #\z) (char<=? #\A c #\Z) (char<=? #\0 c #\9)
                        (eqv? c #\_) (eqv? c #\-))
                    (loop (fx+ i 1))))))))

(def (rule-variable-of (v : secvariable))
  (let* ((name (string-upcase (secvariable-name v)))
         (index (or (variable-index name)
                    (raise-bad-argument compile-waf "a known variable" name)))
         (k (secvariable-key v))
         (pattern (regex-key k)))
    (rule-variable index (variable-name index)
                   (cond (pattern "")
                         ((not k) "")
                         ((case-sensitive-variable? name) (octets k))
                         (else (lowercase (octets k))))
                   (and pattern (compile-key-rx pattern name))
                   [] (secvariable-count? v))))

;; an exception: (key . rx), the key "" for every key
(def (exception-of (v : secvariable))
  (let* ((name (string-upcase (secvariable-name v)))
         (k (secvariable-key v))
         (pattern (regex-key k)))
    (cons (if (and k (not pattern)) (lowercase (octets k)) "")
          (and pattern (compile-key-rx pattern name)))))

;; variables added to a rule's list, and exceptions to the variables already there
(def (add-variables! (r : rule) vars)
  (for-each
    (lambda (v)
      (if (secvariable-exclude? v)
        (let ((index (variable-index (secvariable-name v)))
              (ex (exception-of v)))
          (for-each (lambda (rv)
                      (when (fx= (rule-variable-index rv) index)
                        (rule-variable-exceptions-set!
                         rv (append (rule-variable-exceptions rv) [ex]))))
                    (rule-variables r)))
        (rule-variables-set! r (append (rule-variables r) [(rule-variable-of v)]))))
    vars))

;;; Compiling a rule
(def (prefix-id! (w : waf) (key : :string))
  (or (hash-get (waf-prefix-ids w) key)
      (let (n (fx+ 1 (hash-length (waf-prefix-ids w))))
        (hash-put! (waf-prefix-ids w) key n)
        n)))

(def (new-rule source line)
  (rule 0 0 2 #f [] #f #f [] [] #f #f #f [] "" "" 0 0 #f #f #f #f #f #f [] [] #f #f
        source line #f))

(def (set-metadata! (r : rule) a)
  (let ((name (action-name a)) (value (or (cdr a) "")))
    (cond ((equal? name "id") (rule-id-set! r (atoi-or-fail value "a rule id")))
          ((equal? name "phase") (rule-phase-set! r (parse-phase value)))
          ((equal? name "msg") (rule-msg-set! r (compile-macro (octets value))))
          ((equal? name "tag") (rule-tags-set! r (append (rule-tags r) [value])))
          ((equal? name "rev") (rule-rev-set! r value))
          ((equal? name "ver") (rule-ver-set! r value))
          ((equal? name "severity") (rule-severity-set! r (parse-severity value)))
          ((equal? name "maturity") (rule-maturity-set! r (atoi-or-fail value "a maturity")))
          ((equal? name "accuracy") (rule-accuracy-set! r (atoi-or-fail value "an accuracy"))))))

(def (add-action! (r : rule) proc)
  (rule-actions-set! r (append (rule-actions r) [proc])))

(def (add-flow! (r : rule) proc)
  (rule-flow-set! r (append (rule-flow r) [proc])))

(def (rule-or-parent-id (r : rule))
  (if (fx= (rule-id r) 0) (rule-parent-id r) (rule-id r)))

(def (interrupt! (tx : transaction) i)
  (case (transaction-engine tx)
    ((on) (transaction-interruption-set! tx i))
    ((detection-only)
     (unless (transaction-detected tx) (transaction-detected-set! tx i)))))

(def (init-action! (w : waf) (r : rule) a)
  (let ((name (action-name a)) (value (or (cdr a) "")))
    (cond
     ((equal? name "t")
      (if (equal? value "none")
        (begin (rule-transforms-set! r []) (rule-prefix-ids-set! r []))
        (let (t (or (transformation value)
                    (raise-bad-argument compile-waf "a known transformation" value)))
          (rule-transforms-set! r (append (rule-transforms r) [t]))
          (rule-prefix-ids-set!
           r (append (rule-prefix-ids r)
                     [(prefix-id! w (string-append
                                     (number->string
                                      (if (null? (rule-prefix-ids r)) 0
                                          (car (last-pair (rule-prefix-ids r)))))
                                     "+" (string-downcase value)))])))))
     ((equal? name "log") (rule-log?-set! r #t) (rule-audit?-set! r #t))
     ((equal? name "nolog") (rule-log?-set! r #f) (rule-audit?-set! r #f))
     ((equal? name "auditlog") (rule-audit?-set! r #t))
     ((equal? name "noauditlog") (rule-audit?-set! r #f))
     ((equal? name "capture") (rule-capture?-set! r #t))
     ((equal? name "multimatch") (rule-multi-match?-set! r #t))
     ((equal? name "logdata") (rule-logdata-set! r (compile-macro (octets value))))
     ((equal? name "chain") (rule-has-chain?-set! r #t))
     ((equal? name "status") (rule-status-set! r (atoi-or-fail value "a status")))
     ((equal? name "setvar")
      (let (s (compile-setvar (octets value)))
        (add-action! r (lambda (tx r) (run-setvar! tx s)))))
     ((equal? name "ctl") (add-action! r (compile-ctl w value)))
     ((equal? name "skipafter")
      (add-flow! r (lambda (tx r) (transaction-skip-after-set! tx value))))
     ((equal? name "skip")
      (let (n (atoi-or-fail value "a number of rules"))
        (add-flow! r (lambda (tx r) (transaction-skip-set! tx n)))))
     ((equal? name "allow")
      (let (type (cond ((equal? value "phase") 'phase)
                       ((equal? value "request") 'request)
                       ((equal? value "") 'all)
                       (else (raise-bad-argument compile-waf "allow's argument" value))))
        (rule-disruptive-set! r "allow")
        (add-flow! r (lambda (tx r)
                       (when (eq? (transaction-engine tx) 'on)
                         (transaction-allow-set! tx type))))))
     ((equal? name "deny")
      (rule-disruptive-set! r "deny")
      (add-flow! r (lambda (tx r)
                     (interrupt! tx (interruption (rule-or-parent-id r) "deny"
                                                  (or (rule-status r) 403) "")))))
     ((equal? name "drop")
      (rule-disruptive-set! r "drop")
      (add-flow! r (lambda (tx r)
                     (interrupt! tx (interruption (rule-or-parent-id r) "drop"
                                                  (or (rule-status r) 0) "")))))
     ((equal? name "redirect")
      (rule-disruptive-set! r "redirect")
      (add-flow! r (lambda (tx r)
                     (interrupt! tx (interruption (rule-or-parent-id r) "redirect"
                                                  (if (memv (rule-status r) '(301 302 303 307))
                                                    (rule-status r) 302)
                                                  value)))))
     ((member name '("pass" "block")) (rule-disruptive-set! r name))
     ;; actions with nothing to do here
     ((member name '("setenv" "initcol" "expirevar" "exec" "setuid" "setsid" "sanitisematched"
                     "deprecatevar" "append" "prepend")) (void))
     (else (raise-bad-argument compile-waf "a known action" (car a))))))

;; A rule from its variables, operator and actions; `defaults` are the SecDefaultActions by
;; phase. A SecAction or SecMarker has no variables and no operator.
(def (compile-rule (w : waf) secvars op actions defaults source line)
  (let (r (new-rule source line))
    (for-each (lambda (a) (when (metadata? a) (set-metadata! r a))) actions)
    (let* ((phase-defaults (hash-get defaults (rule-phase r)))
           (actions (if phase-defaults (merge-actions actions phase-defaults) actions)))
      (for-each (lambda (a) (unless (metadata? a) (init-action! w r a))) actions))
    (when op
      (add-variables! r secvars)
      (rule-operator-set! r (compile-operator (secoperator-name op)
                                              (secoperator-argument op)
                                              directory: (path-directory source)))
      (rule-negated?-set! r (secoperator-negated? op)))
    r))

;; a rule's msg as it was written, macros and all, as Coraza's Msg.String() gives it
(def (msg-text (r : rule))
  => (Maybe :string)
  (let (m (rule-msg r))
    (cond ((not m) #f)
          ((string? m) m)
          (else
           (apply string-append
                  (map (lambda (part)
                         (if (string? part) part (string-append "%{" (macro-ref-text part) "}")))
                       m))))))

;;; ctl
(def (compile-ctl (w : waf) (data : :string))
  (let* ((eq (or (string-find data #\=) (raise-bad-argument compile-waf "ctl:name=value" data)))
         (name (substring data 0 eq))
         (rest (substring data (fx+ eq 1) (string-length data)))
         (semi (string-find rest #\;))
         (value (if semi (substring rest 0 semi) rest))
         (target (and semi (substring rest (fx+ semi 1) (string-length rest))))
         (colon (and target (string-find target #\:)))
         (target-name (and target (string-upcase
                                   (string-trim (if colon (substring target 0 colon) target)))))
         (target-key (and colon (string-trim (substring target (fx+ colon 1)
                                                        (string-length target)))))
         (pattern (and target-key (fx> (string-length target-key) 1)
                       (eqv? (string-ref target-key 0) #\/)
                       (eqv? (string-ref target-key (fx- (string-length target-key) 1)) #\/)
                       (substring target-key 1 (fx- (string-length target-key) 1))))
         (exception (and target
                         [(variable-index target-name)
                          (if (or pattern (not target-key)) "" (lowercase (octets target-key)))
                          (and pattern (compile-rx pattern))]))
         ;; the rules a test picks, found the first time a request needs them: the rules
         ;; are all loaded by then, and don't change
         (picked (lambda (pred)
                   (let (rules #f)
                     (lambda ()
                       (or rules
                           (let (found (filter (lambda (r) (and (fx> (rule-id r) 0) (pred r)))
                                               (waf-rules w)))
                             (set! rules found)
                             found))))))
         (remove-target! (lambda (tx r)
                           (let (h (transaction-remove-targets tx))
                             (table-set! h (rule-id r)
                                         (append (table-ref h (rule-id r) []) [exception]))))))
    (cond
     ((equal? name "ruleRemoveById")
      (let (dash (string-find value #\- 1))
        (if dash
          (let ((low (atoi-or-fail (substring value 0 dash) "a rule id"))
                (high (atoi-or-fail (substring value (fx+ dash 1) (string-length value))
                                    "a rule id")))
            (lambda (tx r)
              (transaction-remove-ranges-set!
               tx (cons (cons low high) (transaction-remove-ranges tx)))))
          (let (id (atoi-or-fail value "a rule id"))
            (lambda (tx r) (table-set! (transaction-remove-ids tx) id #t))))))
     ((equal? name "ruleRemoveByTag")
      (let (rules (picked (lambda (rr) (member value (rule-tags rr)))))
        (lambda (tx r)
          (for-each (lambda (rr) (table-set! (transaction-remove-ids tx) (rule-id rr) #t))
                    (rules)))))
     ((equal? name "ruleRemoveByMsg")
      (let (rules (picked (lambda (rr) (equal? (msg-text rr) (octets value)))))
        (lambda (tx r)
          (for-each (lambda (rr) (table-set! (transaction-remove-ids tx) (rule-id rr) #t))
                    (rules)))))
     ((equal? name "ruleRemoveTargetById")
      (let* ((dash (string-find value #\- 1))
             (low (atoi-or-fail (if dash (substring value 0 dash) value) "a rule id"))
             (high (if dash (atoi-or-fail (substring value (fx+ dash 1) (string-length value))
                                          "a rule id")
                       low)))
        (let (rules (picked (lambda (rr) (<= low (rule-id rr) high))))
          (lambda (tx r)
            (for-each (lambda (rr) (remove-target! tx rr)) (rules))))))
     ((equal? name "ruleRemoveTargetByTag")
      (let (rules (picked (lambda (rr) (member value (rule-tags rr)))))
        (lambda (tx r)
          (for-each (lambda (rr) (remove-target! tx rr)) (rules)))))
     ((equal? name "ruleRemoveTargetByMsg")
      (let (rules (picked (lambda (rr) (equal? (msg-text rr) (octets value)))))
        (lambda (tx r)
          (for-each (lambda (rr) (remove-target! tx rr)) (rules)))))
     ((equal? name "ruleEngine")
      (let (engine (parse-engine value))
        (lambda (tx r) (transaction-engine-set! tx engine))))
     ((equal? name "requestBodyProcessor")
      (lambda (tx r)
        (when (fx<= (transaction-last-phase tx) 1)
          (tx-single-set! tx "REQBODY_PROCESSOR" (string-upcase value)))))
     ((equal? name "responseBodyProcessor")
      (lambda (tx r)
        (when (fx<= (transaction-last-phase tx) 3)
          (tx-single-set! tx "RES_BODY_PROCESSOR" (string-upcase value)))))
     ((equal? name "forceRequestBodyVariable")
      (let (on? (parse-on-off value))
        (lambda (tx r) (transaction-force-request-body?-set! tx on?))))
     ((equal? name "requestBodyAccess")
      (let (on? (parse-on-off value))
        (lambda (tx r)
          (when (fx<= (transaction-last-phase tx) 1)
            (transaction-request-body-access?-set! tx on?)))))
     ((equal? name "responseBodyAccess")
      (let (on? (parse-on-off value))
        (lambda (tx r)
          (when (fx<= (transaction-last-phase tx) 3)
            (transaction-response-body-access?-set! tx on?)))))
     ((member name '("auditEngine" "auditLogParts" "requestBodyLimit" "responseBodyLimit"
                     "forceResponseBodyVariable" "hashEngine" "hashEnforcement"
                     "debugLogLevel"))
      (lambda (tx r) (void)))
     (else (raise-bad-argument compile-waf "a known ctl" name)))))

(def (parse-on-off (s : :string))
  (cond ((string-ci=? s "on") #t)
        ((string-ci=? s "off") #f)
        (else (raise-bad-argument compile-waf "On or Off" s))))

(def (parse-engine (s : :string))
  (cond ((string-ci=? s "on") 'on)
        ((string-ci=? s "off") 'off)
        ((string-ci=? s "detectiononly") 'detection-only)
        (else (raise-bad-argument compile-waf "On, Off or DetectionOnly" s))))

;;; Compiling a configuration
;; The firewall of SecLang's directives, as read by read-seclang
(def (compile-waf (directives : :list) log: (log #f))
  => waf
  (let ((w (waf [] (make-vector 6 []) (make-hash-table) (make-hash-table) (make-hash-table) log))
        (defaults (make-hash-table))
        (pending #f))                   ; the rule whose chain is still open
    (hash-put! defaults 2 [(cons "log" #f) (cons "auditlog" #f) (cons "pass" #f)])
    (def (add! r)
      (if pending
        (let loop ((last pending))
          (if (rule-chain last)
            (loop (rule-chain last))
            (begin
              (rule-chain-set! last r)
              (rule-parent-id-set! r (rule-id pending))
              (rule-phase-set! r 0)
              (unless (rule-has-chain? r) (set! pending #f)))))
        (begin
          (waf-rules-set! w (cons r (waf-rules w)))
          (when (fx> (rule-id r) 0) (hash-put! (waf-by-id w) (rule-id r) r))
          (when (rule-has-chain? r) (set! pending r)))))
    (for-each
      (lambda (d)
        (at-directive d
          (lambda ()
            (cond
             ((secrule? d)
              (add! (compile-rule w (secrule-variables d) (secrule-operator d) (secrule-actions d)
                                  defaults (secrule-source d) (secrule-line d))))
             ((secaction? d)
              (add! (compile-rule w [] #f (secaction-actions d) defaults
                                  (secaction-source d) (secaction-line d))))
             ((secmarker? d)
              (let (r (new-rule (secmarker-source d) (secmarker-line d)))
                (rule-phase-set! r 0)
                (rule-secmark-set! r (secmarker-name d))
                (add! r)))
             ((secdefault? d)
              (let* ((actions (secdefault-actions d))
                     (phase (let loop ((as actions))
                              (cond ((null? as) (raise-bad-argument compile-waf "a phase" actions))
                                    ((equal? (action-name (car as)) "phase")
                                     (parse-phase (cdar as)))
                                    (else (loop (cdr as)))))))
                (hash-put! defaults phase
                           (filter (lambda (a) (not (equal? (action-name a) "phase"))) actions))))
             ((secupdate? d)
              (for-each (lambda (id)
                          (let (r (hash-get (waf-by-id w) id))
                            (when r (add-variables! r (secupdate-variables d)))))
                        (update-ids (secupdate-ids d))))
             ((secsetting? d)
              (let ((name (string-downcase (secsetting-name d)))
                    (args (secsetting-arguments d)))
                (cond
                 ((equal? name "secruleremovebyid")
                  (let (ranges (id-ranges args))
                    (remove-rules! w (lambda (r)
                                       (ormap (lambda (lh) (<= (car lh) (rule-id r) (cdr lh)))
                                              ranges)))))
                 ((equal? name "secruleremovebytag")
                  (let (tag (octets (join-words args)))
                    (remove-rules! w (lambda (r) (member tag (rule-tags r))))))
                 ((equal? name "secruleremovebymsg")
                  (let (msg (octets (join-words args)))
                    (remove-rules! w (lambda (r) (equal? (msg-text r) msg)))))
                 ((equal? name "secresponsebodymimetypesclear")
                  (hash-remove! (waf-settings w) "secresponsebodymimetype"))
                 (else
                  ;; the switches the engine reads are checked, as Coraza checks them
                  (cond ((equal? name "secruleengine") (parse-engine (join-words args)))
                        ((member name '("secrequestbodyaccess" "secresponsebodyaccess"))
                         (parse-on-off (join-words args))))
                  (hash-put! (waf-settings w) name args)))))))))
      directives)
    (waf-rules-set! w (reverse (waf-rules w)))
    (let (phases (waf-phases w))
      (let loop ((p 1))
        (when (fx<= p 5)
          (vector-set! phases p
                       (list->vector
                        (filter (lambda (r) (or (fx= (rule-phase r) 0) (fx= (rule-phase r) p)))
                                (waf-rules w))))
          (loop (fx+ p 1)))))
    w))

;; Run compile for the directive d: an error says where d is, as read-seclang's do
(def (at-directive d compile)
  (with-exception-catcher
   (lambda (e)
     (if (Error? e)
       (raise (IOError (string-append (directive-source d) ":"
                                      (number->string (directive-line d)) ": " (error-message e))
                       where: 'compile-waf irritants: (error-irritants e)))
       (raise e)))
   compile))

;; SecRuleRemoveBy*'s argument: its words, as one string
(def (join-words (words : :list))
  => (:- :string)
  (if (null? words)
    (raise-bad-argument compile-waf "an argument" words)
    (let loop ((rest (cdr words)) (out (car words)))
      (if (null? rest) out (loop (cdr rest) (string-append out " " (car rest)))))))

;; SecRuleRemoveById's ids: numbers and ranges low-high, as (low . high)s
(def (id-ranges (words : :list))
  => :list
  (when (null? words) (raise-bad-argument compile-waf "a rule id" words))
  (map (lambda (w)
         (let (dash (string-find w #\- 1))
           (if dash
             (let ((low (atoi-or-fail (substring w 0 dash) "a rule id"))
                   (high (atoi-or-fail (substring w (fx+ dash 1) (string-length w)) "a rule id")))
               (when (> low high) (raise-bad-argument compile-waf "a range of rule ids" w))
               (cons low high))
             (let (id (atoi-or-fail w "a rule id")) (cons id id)))))
       (apply append
              (map (lambda (w) (filter (lambda (s) (not (equal? s ""))) (split-on w #\space)))
                   words))))

;; Take the rules read so far that pred picks out of the firewall, as Coraza does
(def (remove-rules! (w :- waf) pred)
  => :void
  (waf-rules-set! w (filter (lambda (r)
                              (if (and (fx> (rule-id r) 0) (pred r))
                                (begin (hash-remove! (waf-by-id w) (rule-id r)) #f)
                                #t))
                            (waf-rules w))))

;; SecRuleUpdateTargetById's ids: numbers and ranges, separated by spaces
(def (update-ids (text : :string))
  (let loop ((words (filter (lambda (s) (not (equal? s ""))) (split-on (string-trim text) #\space)))
             (out []))
    (if (null? words)
      (reverse out)
      (let* ((w (car words)) (dash (string-find w #\- 1)))
        (if dash
          (let ((low (atoi-or-fail (substring w 0 dash) "a rule id"))
                (high (atoi-or-fail (substring w (fx+ dash 1) (string-length w)) "a rule id")))
            (loop (cdr words)
                  (append (reverse (let range ((i low) (ids []))
                                     (if (> i high) (reverse ids) (range (+ i 1) (cons i ids)))))
                          out)))
          (loop (cdr words) (cons (atoi-or-fail w "a rule id") out)))))))

;;; Evaluating
(def TX-name (variable-name TX-var))

;; GetField: the values of a variable, less its exceptions, or their count
(def (get-field (tx :- transaction) (v :- rule-variable) (exceptions :- :list))
  (let* ((c (tx-variable tx v.index))
         (name v.name)
         (found (cond (v.key-rx (collection-find-rx c name v.key-rx))
                      ((fx= (string-length v.key) 0) (collection-all c name))
                      (else (collection-find c name v.key))))
         (kept (if (null? exceptions)
                 found
                 (filter (lambda ((m :- matched))
                           (let (lkey (lowercase m.key))
                             (not (ormap (lambda (ex)
                                           (if (cdr ex)
                                             (key-match? (cdr ex) lkey)
                                             (or (equal? (car ex) "")
                                                 (equal? (car ex) lkey))))
                                         exceptions))))
                         found))))
    (if v.count?
      [(matched name v.key (number->string (length kept)))]
      kept)))

(def (apply-transforms (transforms :- :list) (value :- :string))
  => :string
  (let loop ((ts transforms :- :list) (value value :- :string))
    => :string
    (if (pair? ts) (loop (cdr ts) (:- ((car ts) value) :string)) value)))

;; the value transformed, through the phase's cache but for TX. Transformations are pure:
;; the same string through the same prefix of transformations gives the same result, so the
;; cache is by the value itself, then by the prefix's number.
(def (transform-arg (tx :- transaction) (r :- rule) (m :- matched))
  => :string
  (let ((transforms r.transforms) (value m.value))
    (cond
     ((null? transforms) value)
     ((eq? m.variable TX-name) (apply-transforms transforms value))
     (else
      (let* ((cache tx.cache)
             (entries (table-ref cache value [])))
        ;; the longest prefix done already
        (let find ((ids r.prefix-ids :- :list) (ts transforms :- :list)
                   (todo-ids r.prefix-ids :- :list) (todo-ts transforms :- :list)
                   (start value :- :string))
          => :string
          (if (pair? ids)
            (let (hit (assv (car ids) entries))
              (if hit
                (find (cdr ids) (cdr ts) (cdr ids) (cdr ts) (:- (cdr hit) :string))
                (find (cdr ids) (cdr ts) todo-ids todo-ts start)))
            ;; then the rest, each step kept
            (if (null? todo-ts)
              start
              (let loop ((ids todo-ids :- :list) (ts todo-ts :- :list) (v start :- :string)
                         (entries entries :- :list))
                => :string
                (if (pair? ts)
                  (let (v (:- ((car ts) v) :string))
                    (loop (cdr ids) (cdr ts) v (cons (cons (car ids) v) entries)))
                  (begin (table-set! cache value entries) v)))))))))))

;; multiMatch: the value, then each transformation's result that changed it
(def (transform-multi (r :- rule) (value :- :string))
  (let loop ((ts r.transforms :- :list) (value value :- :string) (out [value] :- :list))
    (if (null? ts)
      (reverse out)
      (let (next (:- ((car ts) value) :string))
        (if (string=? next value)
          (loop (cdr ts) value out)
          (loop (cdr ts) next (cons next out)))))))

(def (match-variable! (tx :- transaction) (index :- :fixnum) (key :- :string) (value :- :string))
  => :void
  (let* ((variable (variable-name index))
         (keyed? (fx> (string-length key) 0))
         (name (if keyed? (string-append variable ":" key) variable))
         (lname (if keyed?
                  (string-append (variable-lname index) ":" (lowercase key))
                  (variable-lname index))))
    (cmap-add-lowered! (:- (tx-variable tx MATCHED_VARS-var) cmap) lname name value)
    (single-value-set! (:- (tx-variable tx MATCHED_VAR-var) single) value)
    (single-value-set! (:- (tx-variable tx MATCHED_VAR_NAME-var) single) name)))

(def (run-actions! (tx :- transaction) (r :- rule))
  => :void
  (let loop ((as r.actions))
    (when (pair? as) ((car as) tx r) (loop (cdr as)))))

(def (expand tx m) (and m (expand-macro tx m)))

;; RULE: the rule being evaluated, made when a rule reads it
(def (rule-cmap (tx :- transaction))
  (let ((m (new-cmap)) (r tx.rule))
    (when r
      (using (r r :- rule)
        (cmap-put1! m "id" "id" (or r.id-text
                                    (let (t (number->string (rule-or-parent-id r)))
                                      (set! r.id-text t)
                                      t)))
        (when r.msg (cmap-put1! m "msg" "msg" (expand tx r.msg)))
        (cmap-put1! m "rev" "rev" r.rev)
        (when r.logdata (cmap-put1! m "logdata" "logdata" (expand tx r.logdata)))
        (cmap-put1! m "severity" "severity" (severity-name r.severity))))
    m))

;; doEvaluate: the matches of a rule, and of its chain when it is the chain's first
(def (evaluate-rule (tx :- transaction) (r :- rule) (chain-level :- :fixnum))
  (set! tx.capture? r.capture?)
  (set! tx.rule r)
  (let* ((top? (fx= r.parent-id 0))
         (matches
          (if (not r.operator)
            (let* ((show? (or (not top?) r.multi-match?))
                   (md (match-data "UNKNOWN" "" "" chain-level
                                   (and show? (expand tx r.msg))
                                   (and show? (expand tx r.logdata)))))
              (match-variable! tx 0 "" "")
              (run-actions! tx r)
              [md])
            (evaluate-operator tx r chain-level top?))))
    (cond
     ((null? matches) [])
     ((not top?) matches)
     (else
      (let chain ((next r.chain) (level chain-level) (matches matches))
        (if next
          (let (more (evaluate-rule tx next (fx+ level 1)))
            (if (null? more)
              []
              (chain (rule-chain next) (fx+ level 1) (append matches more))))
          (begin
            (when (or r.has-chain? (not r.operator))
              (let (first (car matches))
                (when r.msg (match-data-message-set! first (expand tx r.msg)))
                (when r.logdata (match-data-data-set! first (expand tx r.logdata)))))
            (let loop ((fs r.flow))
              (when (pair? fs) ((car fs) tx r) (loop (cdr fs))))
            (when (fx> r.id 0) (match-rule! tx r matches))
            matches)))))))

(def (evaluate-operator (tx :- transaction) (r :- rule) (chain-level :- :fixnum) (top? :- :boolean))
  (let* ((targets tx.remove-targets)
         (by-ctl (if (fx= (table-length targets) 0) []
                     (table-ref targets (rule-or-parent-id r) [])))
         (op r.operator)
         (negated? r.negated?)
         (multi? r.multi-match?)
         (show? (or (not top?) (not r.has-chain?)))
         (out []))
    (let each-variable ((vs r.variables))
      (when (pair? vs)
        (let* ((v (:- (car vs) rule-variable))
               (exceptions (if (null? by-ctl)
                             (rule-variable-exceptions v)
                             (append (rule-variable-exceptions v)
                                     (filter-map (lambda (e)
                                                   (and (eqv? (car e) (rule-variable-index v))
                                                        (cons (cadr e) (caddr e))))
                                                 by-ctl)))))
          (let each-value ((found (get-field tx v exceptions)))
            (when (pair? found)
              (let (m (car found))
                (using (m m :- matched)
                  (let each-arg ((args (if multi?
                                         (transform-multi r m.value)
                                         [(transform-arg tx r m)])))
                    (when (pair? args)
                      (let* ((arg (car args))
                             (hit (op tx arg)))
                        (when (if negated? (not hit) hit)
                          (let (md (match-data m.variable m.key arg chain-level #f #f))
                            (match-variable! tx (rule-variable-index v) m.key arg)
                            (run-actions! tx r)
                            (when show?
                              (match-data-message-set! md (expand tx r.msg))
                              (match-data-data-set! md (expand tx r.logdata)))
                            (set! out (cons md out)))))
                      (each-arg (cdr args))))))
              (each-value (cdr found)))))
        (each-variable (cdr vs))))
    (reverse out)))

(def (filter-map f lst)
  (let loop ((lst lst) (out []))
    (if (null? lst)
      (reverse out)
      (let (x (f (car lst))) (loop (cdr lst) (if x (cons x out) out))))))

;; MatchRule: the audit flag, the highest severity, and the log
(def (match-rule! (tx :- transaction) (r :- rule) (matches :- :list))
  => :void
  (when r.audit? (set! tx.audit? #t))
  (when r.severity
    (let-values (((current ok?) (go-atoi (tx-single tx HIGHEST_SEVERITY-var))))
      (when (< r.severity current)
        (tx-single-set! tx HIGHEST_SEVERITY-var (number->string r.severity)))))
  (set! tx.matched (cons (cons r matches) tx.matched))
  (let (log (waf-log tx.waf))
    (when (and log r.log?) (log tx r matches))))

(def (removed? (tx :- transaction) (r :- rule))
  => :boolean
  (let (id r.id)
    (or (and (fx> (table-length tx.remove-ids) 0) (table-ref tx.remove-ids id #f) #t)
        (and (pair? tx.remove-ranges)
             (ormap (lambda (range) (<= (car range) id (cdr range))) tx.remove-ranges)))))

;; RuleGroup.Eval: the phase's rules, in order, as skips, markers and allows let them
(def (evaluate-phase! (tx : transaction) (phase : :fixnum))
  => :void
  (set! tx.last-phase phase)
  (set! tx.cache (make-table test: eq?))
  (let (c (tx-variable tx RULE-var))
    (unless (computed-proc c) (computed-proc-set! c (lambda () (rule-cmap tx)))))
  (let* ((rules (vector-ref (waf-phases tx.waf) phase))
         (n (vector-length rules))
         (matched-vars (:- (tx-variable tx MATCHED_VARS-var) cmap)))
    (let loop ((i 0))
      (when (and (fx< i n)
                 (not (and tx.interruption (fx< phase 5))))
        (let (r (vector-ref rules i))
          (cond
           ((removed? tx r) (loop (fx+ i 1)))
           (tx.skip-after
            (when (equal? (rule-secmark r) tx.skip-after)
              (set! tx.skip-after #f))
            (loop (fx+ i 1)))
           ((fx> tx.skip 0)
            (set! tx.skip (fx- tx.skip 1))
            (loop (fx+ i 1)))
           ((eq? tx.allow 'phase) (void))
           ((and (eq? tx.allow 'request) (fx= phase 1)) (void))
           ((and (eq? tx.allow 'request) (fx= phase 2)) (set! tx.allow #f))
           ((eq? tx.allow 'all) (void))
           (else
            (cmap-reset! matched-vars)
            (evaluate-rule tx r 0)
            (set! tx.capture? #f)
            (loop (fx+ i 1))))))))
  (when (eq? tx.allow 'phase)
    (set! tx.allow #f))
  ;; skip counts rules within its phase only
  (set! tx.skip 0)
  (void))
