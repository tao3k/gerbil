;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Translated from OWASP Coraza v3.8.1 (Apache License 2.0): see NOTICE in this directory.
;;; SecLang: the rule language of ModSecurity and Coraza, read into data
;;;
;;; A configuration is a list of directives; `read-seclang` returns them in their order, as the
;;; structures below, with the file and line each came from. Nothing here decides what a rule
;;; means: that is the engine's work.
(import :std/error
        :std/misc/ports
        :std/text/glob)
(export read-seclang read-seclang-file
        (struct-out secrule secaction secdefault secmarker secupdate secsetting
                    secvariable secoperator)
        directive-source directive-line)

;; SecRule: what to look at, how to test it, and what to do
(defstruct secrule (variables operator actions source line) final: #t)
;; SecAction: actions alone, as a rule that always matches
(defstruct secaction (actions source line) final: #t)
;; SecDefaultAction: the actions each later rule of its phase starts from
(defstruct secdefault (actions source line) final: #t)
;; SecMarker: a place skipAfter goes to
(defstruct secmarker (name source line) final: #t)
;; SecRuleUpdateTargetById: variables added to (or taken from, with !) rules already read
(defstruct secupdate (ids variables replacement source line) final: #t)
;; any other directive: its name and its arguments, as strings
(defstruct secsetting (name arguments source line) final: #t)

;; XML's key is an XPath, never a regular expression
(def (xpath-key? (text : :string) (start : :fixnum) (colon : :fixnum))
  (string-ci=? (trim (substring text start colon)) "XML"))

;; A variable: `name` (a string, upper case), `key` #f, a string or [regex: pattern],
;; `exclude?` for !NAME:key, `count?` for &NAME
(defstruct secvariable (name key exclude? count?) final: #t)
;; An operator: `name` without its @, its `argument`, and `negated?` for !@
(defstruct secoperator (name argument negated?) final: #t)

(def (directive-source d)
  => (:- :string)
  (cond ((secrule? d) (secrule-source d))
        ((secaction? d) (secaction-source d))
        ((secdefault? d) (secdefault-source d))
        ((secmarker? d) (secmarker-source d))
        ((secupdate? d) (secupdate-source d))
        (else (secsetting-source d))))

(def (directive-line d)
  => (:- :fixnum)
  (cond ((secrule? d) (secrule-line d))
        ((secaction? d) (secaction-line d))
        ((secdefault? d) (secdefault-line d))
        ((secmarker? d) (secmarker-line d))
        ((secupdate? d) (secupdate-line d))
        (else (secsetting-line d))))

(def (syntax-error source line message . irritants)
  (raise (IOError (string-append source ":" (number->string line) ": " message)
                  where: 'read-seclang irritants: irritants)))

;;; Lines
;; The logical lines of a text: [line-number . text], continuations joined, comments and blank
;; lines left out
(def (logical-lines (text : :string))
  (let ((size (string-length text)))
    (let loop ((i 0) (number 1) (start-number 1) (parts []) (out []))
      (def (line-end i)
        (let find ((j i))
          (if (or (fx>= j size) (eqv? (string-ref text j) #\newline)) j (find (fx+ j 1)))))
      (if (fx>= i size)
        (reverse (add-line parts start-number out))
        (let* ((end (line-end i))
               (raw (substring text i end))
               (line (if (and (fx> (string-length raw) 0)
                              (eqv? (string-ref raw (fx- (string-length raw) 1)) #\return))
                       (substring raw 0 (fx- (string-length raw) 1))
                       raw))
               (start (if (null? parts) number start-number))
               (n (string-length line)))
          (if (and (fx> n 0) (eqv? (string-ref line (fx- n 1)) #\\))
            (loop (fx+ end 1) (fx+ number 1) start (cons (substring line 0 (fx- n 1)) parts) out)
            (loop (fx+ end 1) (fx+ number 1) (fx+ number 1) []
                  (add-line (cons line parts) start out))))))))

(def (add-line parts number out)
  (if (null? parts)
    out
    (let* ((text (apply string-append (reverse parts)))
           (trimmed (trim-left text)))
      (if (or (fx= (string-length trimmed) 0) (eqv? (string-ref trimmed 0) #\#))
        out
        (cons (cons number trimmed) out)))))

(def (space? c) (or (eqv? c #\space) (eqv? c #\tab) (eqv? c #\return) (eqv? c #\newline)))

(def (trim-left (s : :string))
  (let loop ((i 0))
    (if (and (fx< i (string-length s)) (space? (string-ref s i)))
      (loop (fx+ i 1))
      (substring s i (string-length s)))))

(def (trim (s : :string))
  (let loop ((end (string-length s)))
    (if (and (fx> end 0) (space? (string-ref s (fx- end 1))))
      (loop (fx- end 1))
      (trim-left (substring s 0 end)))))

;; The words of a directive: bare, or in double quotes where \" is a quote
(def (line-words (text : :string) source line)
  (let ((size (string-length text)))
    (let loop ((i 0) (words []))
      (cond
       ((fx>= i size) (reverse words))
       ((space? (string-ref text i)) (loop (fx+ i 1) words))
       ((eqv? (string-ref text i) #\")
        (let quoted ((j (fx+ i 1)) (chars []))
          (cond
           ((fx>= j size) (syntax-error source line "a closing quote"))
           ((and (eqv? (string-ref text j) #\\) (fx< (fx+ j 1) size)
                 (eqv? (string-ref text (fx+ j 1)) #\"))
            (quoted (fx+ j 2) (cons #\" chars)))
           ((eqv? (string-ref text j) #\")
            (loop (fx+ j 1) (cons (list->string (reverse chars)) words)))
           (else (quoted (fx+ j 1) (cons (string-ref text j) chars))))))
       (else
        (let bare ((j i))
          (if (or (fx>= j size) (space? (string-ref text j)))
            (loop j (cons (substring text i j) words))
            (bare (fx+ j 1)))))))))

;;; Variables: NAME, NAME:key, NAME:/regex/, NAME:'key', !NAME:key, &NAME, joined by |
(def (parse-variables (text : :string) source line)
  (let ((size (string-length text)))
    (let loop ((i 0) (start 0) (in-regex? #f) (in-quote? #f) (out []))
      (cond
       ((fx>= i size)
        (reverse (cons (parse-variable (substring text start i) source line) out)))
       (else
        (let (c (string-ref text i))
          (cond
           ((and (eqv? c #\/) (not in-quote?)
                 (or in-regex?
                     (and (fx> i 0) (eqv? (string-ref text (fx- i 1)) #\:)
                          (not (xpath-key? text start (fx- i 1))))))
            (loop (fx+ i 1) start (not in-regex?) in-quote? out))
           ((and (eqv? c #\\) in-regex?) (loop (fx+ i 2) start in-regex? in-quote? out))
           ((and (eqv? c #\') (not in-regex?)) (loop (fx+ i 1) start in-regex? (not in-quote?) out))
           ((and (eqv? c #\|) (not in-regex?) (not in-quote?))
            (loop (fx+ i 1) (fx+ i 1) #f #f
                  (cons (parse-variable (substring text start i) source line) out)))
           (else (loop (fx+ i 1) start in-regex? in-quote? out)))))))))

(def (parse-variable (text : :string) source line)
  (let* ((text (trim text))
         (exclude? (and (fx> (string-length text) 0) (eqv? (string-ref text 0) #\!)))
         (text (if exclude? (substring text 1 (string-length text)) text))
         (count? (and (fx> (string-length text) 0) (eqv? (string-ref text 0) #\&)))
         (text (if count? (substring text 1 (string-length text)) text))
         (colon (string-find text #\:)))
    (when (fx= (string-length text) 0) (syntax-error source line "a variable"))
    (if colon
      (make-secvariable (string-upcase (substring text 0 colon))
                        (variable-key (substring text (fx+ colon 1) (string-length text)))
                        exclude? count?)
      (make-secvariable (string-upcase text) #f exclude? count?))))

(def (variable-key (key : :string))
  (let (n (string-length key))
    (cond
     ((and (fx>= n 2) (eqv? (string-ref key 0) #\/) (eqv? (string-ref key (fx- n 1)) #\/))
      [regex: (substring key 1 (fx- n 1))])
     ((and (fx>= n 2) (eqv? (string-ref key 0) #\') (eqv? (string-ref key (fx- n 1)) #\'))
      (substring key 1 (fx- n 1)))
     (else key))))

(def (string-find (s : :string) (c : :char) (start 0))
  (let loop ((i start))
    (cond ((fx>= i (string-length s)) #f)
          ((eqv? (string-ref s i) c) i)
          (else (loop (fx+ i 1))))))

;;; Operators: [!]@name argument, or a bare regular expression
(def (parse-operator (text : :string))
  (let* ((negated? (and (fx> (string-length text) 0) (eqv? (string-ref text 0) #\!)))
         (text (if negated? (trim-left (substring text 1 (string-length text))) text)))
    (if (and (fx> (string-length text) 0) (eqv? (string-ref text 0) #\@))
      (let (space (let loop ((i 1))
                    (cond ((fx>= i (string-length text)) #f)
                          ((space? (string-ref text i)) i)
                          (else (loop (fx+ i 1))))))
        (if space
          (make-secoperator (substring text 1 space)
                            (substring text (fx+ space 1) (string-length text))
                            negated?)
          (make-secoperator (substring text 1 (string-length text)) "" negated?)))
      (make-secoperator "rx" text negated?))))

;;; Actions: name or name:value, joined by commas; a value may be in single quotes
(def (parse-actions (text : :string) source line)
  (let ((size (string-length text)))
    (let loop ((i 0) (start 0) (in-quote? #f) (out []))
      (cond
       ((fx>= i size)
        (when in-quote? (syntax-error source line "a closing quote in the actions" text))
        (reverse (add-action (substring text start i) out)))
       ((eqv? (string-ref text i) #\\) (loop (fx+ i 2) start in-quote? out))
       ((eqv? (string-ref text i) #\') (loop (fx+ i 1) start (not in-quote?) out))
       ((and (eqv? (string-ref text i) #\,) (not in-quote?))
        (loop (fx+ i 1) (fx+ i 1) #f (add-action (substring text start i) out)))
       (else (loop (fx+ i 1) start in-quote? out))))))

;; an action is [name . value], the value a string or #f
(def (add-action (text : :string) out)
  (let (text (trim text))
    (if (fx= (string-length text) 0)
      out
      (let (colon (string-find text #\:))
        (if colon
          (cons (cons (trim (substring text 0 colon))
                      (unquote-value (trim (substring text (fx+ colon 1) (string-length text)))))
                out)
          (cons (cons text #f) out))))))

(def (unquote-value (value : :string))
  (let (n (string-length value))
    (if (and (fx>= n 2) (eqv? (string-ref value 0) #\') (eqv? (string-ref value (fx- n 1)) #\'))
      (let loop ((i 1) (chars []))
        (cond
         ((fx>= i (fx- n 1)) (list->string (reverse chars)))
         ((and (eqv? (string-ref value i) #\\) (fx< (fx+ i 1) (fx- n 1))
               (eqv? (string-ref value (fx+ i 1)) #\'))
          (loop (fx+ i 2) (cons #\' chars)))
         (else (loop (fx+ i 1) (cons (string-ref value i) chars)))))
      value)))

;;; Directives
(def (parse-directive words source line)
  (let ((name (car words)) (args (cdr words)))
    (def (arg k)
      (if (fx< k (length args))
        (list-ref args k)
        (syntax-error source line (string-append name " needs more arguments"))))
    (cond
     ((string-ci=? name "SecRule")
      (make-secrule (parse-variables (arg 0) source line)
                    (parse-operator (arg 1))
                    (if (fx> (length args) 2) (parse-actions (arg 2) source line) [])
                    source line))
     ((string-ci=? name "SecAction")
      (make-secaction (parse-actions (arg 0) source line) source line))
     ((string-ci=? name "SecDefaultAction")
      (make-secdefault (parse-actions (arg 0) source line) source line))
     ((string-ci=? name "SecMarker")
      (make-secmarker (arg 0) source line))
     ((string-ci=? name "SecRuleUpdateTargetById")
      (make-secupdate (arg 0) (parse-variables (arg 1) source line)
                      (and (fx> (length args) 2) (arg 2))
                      source line))
     ((member (string-downcase name) refused-directives)
      (syntax-error source line (string-append name " is not supported")))
     ((member (string-downcase name) setting-directives)
      (make-secsetting name args source line))
     (else (syntax-error source line (string-append "unknown directive " name))))))

;; Coraza's directives that change rules in ways the engine doesn't: refused, never ignored
(def refused-directives
  '("secruleupdatetargetbytag" "secruleupdateactionbyid" "secdataset" "secremoterules"))

;; The rest of Coraza's directives, kept as settings by name (compile-waf acts on the
;; SecRuleRemoveBy ones); some only Coraza's logging or its server reads, and some Coraza
;; accepts and ignores (SecArgumentSeparator, SecCookieFormat, SecRuleScript...)
(def setting-directives
  '("secargumentseparator" "secargumentslimit" "secauditengine" "secauditlog"
    "secauditlogdirmode" "secauditlogfilemode" "secauditlogformat" "secauditlogparts"
    "secauditlogrelevantstatus" "secauditlogstoragedir" "secauditlogtype"
    "seccollectiontimeout" "seccomponentsignature" "secconnengine" "secconnreadstatelimit"
    "secconnwritestatelimit" "seccookieformat" "secdatadir" "secdebuglog" "secdebugloglevel"
    "secgsblookupdb" "sechashengine" "sechashkey" "sechashmethodpm" "sechashmethodrx"
    "sechashparam" "sechttpblkey" "secignorerulecompilationerrors" "secpcrematchlimit"
    "secpcrematchlimitrecursion" "secremoterulesfailaction" "secrequestbodyaccess"
    "secrequestbodyinmemorylimit" "secrequestbodyjsondepthlimit" "secrequestbodylimit"
    "secrequestbodylimitaction" "secrequestbodynofileslimit" "secresponsebodyaccess"
    "secresponsebodyjsondepthlimit" "secresponsebodylimit" "secresponsebodylimitaction"
    "secresponsebodymimetype" "secresponsebodymimetypesclear" "secruleengine"
    "secruleperftime" "secruleremovebyid" "secruleremovebymsg" "secruleremovebytag"
    "secrulescript" "secruleupdatetargetbymsg" "secrxprefilter" "secsensorid"
    "secserversignature" "sectmpdir" "secunicodemap" "secuploaddir" "secuploadfilelimit"
    "secuploadfilemode" "secuploadkeepfiles" "secwebappid"))

;; The directives of `text`. An Include calls (include path source line) for the directives of
;; the file it names; by default, Include is refused.
(def (read-seclang (text : :string)
                   source: (source "seclang")
                   include: (include #f))
  => (:- :list)
  (let loop ((lines (logical-lines text)) (out []))
    (if (null? lines)
      (reverse out)
      (let* ((line (caar lines))
             (words (line-words (cdar lines) source line)))
        (if (string-ci=? (car words) "Include")
          (begin
            (unless (and include (pair? (cdr words)))
              (syntax-error source line "an Include with nowhere to read it from"))
            (loop (cdr lines) (append (reverse (include (cadr words) source line)) out)))
          (loop (cdr lines) (cons (parse-directive words source line) out)))))))

;; The directives of a file, with its Includes, relative to the file that has them; a name may
;; have a glob in its last part (rules/*.conf). `include` takes over for the names it knows:
;; it returns their directives, or #f for the file system.
(def (read-seclang-file (path : :string) include: (include #f))
  => (:- :list)
  (def count 0)                         ; the files read, at most 100 as Coraza has it
  (def (read-file path)
    (read-seclang (call-with-input-file path read-all-as-string)
                  source: path
                  include: (lambda (name source line)
                             (set! count (fx+ count 1))
                             (when (fx> count 100)
                               (syntax-error source line "more than 100 files included"))
                             (or (and include (include name source line))
                                 (read-files (path-expand name (path-directory source)))))))
  (def (read-files path)
    (let* ((dir (path-directory path))
           (pattern (path-strip-directory path)))
      (if (string-find pattern #\*)
        (let (names (sort-strings (filter (lambda (f) (glob-match? pattern f))
                                          (directory-files dir))))
          (append-map (lambda (f) (read-file (path-expand f dir))) names))
        (read-file path))))
  (read-files (path-expand path)))

(def (append-map f lst)
  (apply append (map f lst)))

(def (sort-strings strings)
  (def (insert s sorted)
    (cond ((null? sorted) [s])
          ((string<? s (car sorted)) (cons s sorted))
          (else (cons (car sorted) (insert s (cdr sorted))))))
  (let loop ((rest strings) (sorted []))
    (if (null? rest) sorted (loop (cdr rest) (insert (car rest) sorted)))))
