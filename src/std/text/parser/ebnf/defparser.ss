;;; -*- Gerbil -*-
;;; (C) vyzo
;;; std parser generator

(import ../base
        ./rlang
        ./lexer)
(export #t)

(defrules @eq ())  ; token-e equality
(defrules % ())    ; lexeme token
(defrules ! ())    ; cut that the descent (invokes the E continuation)

(def $- (make-token '$ #f #f))

;; rewind a stack of tokens from a token-stream, from xtoks down to toks
(def (parser-rewind ts xtoks toks)
  (let lp ((rest xtoks))
    (unless (eq? rest toks)
      (match rest
        ([tok . rest]
         (token-stream-unget ts tok)
         (lp rest))))))

(def (parser-fail where ts toks)
  (let (last (if (pair? toks) (car toks) #!eof))
    (for-each (cut token-stream-unget ts <>) toks)
    (if (or (eof-object? last) ($$? last))
      (raise-parse-error where "Premature end of input" last)
      (raise-parse-error where "Failed to parse input" last))))

(def (parser-input-stream input lexer)
  (if (token-stream? input)
    input
    (lexer input)))

(def (parser-parse where ts parse-e wrap-e)
  (parse-e ts [] wrap-e
           (lambda (_ tok) tok)
           (lambda (toks) (parser-fail where ts toks))))

;; Shared immutable, wait-free CPS parser combinators to avoid per-production
;; closure duplication and exponential block inlining in generated grammars.
(def (parser-step-eq ts toks K E target =?)
  (let* ((next (token-stream-next ts))
         (toks (cons next toks)))
    (if (=? (token-e next) target)
      (K toks next)
      (E toks))))

(def (parser-match-eq target)
  (lambda (ts toks wrap-e K E)
    (let* ((next (token-stream-next ts))
           (toks (cons next toks)))
      (if (eq? (token-e next) target)
        (K toks next)
        (E toks)))))

(def (parser-match-pred target =?)
  (unless (procedure? =?)
    (error "expected equality predicate" =?))
  (lambda (ts toks wrap-e K E)
    (parser-step-eq ts toks K E target =?)))

(def (parser-step-eq-token ts toks K E rule-id target =?)
  (let* ((next (token-stream-next ts))
         (toks (cons next toks)))
    (if (=? (token-e next) target)
      (K toks (make-token rule-id (token-e next) (token-loc next)))
      (E toks))))

(def (parser-match-eq-token rule-id target =?)
  (unless (procedure? =?)
    (error "expected equality predicate" =?))
  (lambda (ts toks wrap-e K E)
    (parser-step-eq-token ts toks K E rule-id target =?)))

(def (parser-match-eof ts toks wrap-e K E)
  (let* ((next (token-stream-next ts))
         (toks (cons next toks)))
    (if ($$? next)
      (K toks next)
      (E toks))))

(def (parser-cut ts toks wrap-e K E)
  (E toks))

(def (parser-match-terminal rule-id)
  (lambda (ts toks wrap-e K E)
    (let* ((next (token-stream-next ts))
           (toks (cons next toks)))
      (if (eq? (token-t next) rule-id)
        (K toks next)
        (E toks)))))

(def (parser-step-cut ts toks wrap-e K E prod-e)
  (prod-e ts toks wrap-e (lambda (toks . _) (K toks)) E))

(def (parser-step-retag ts toks wrap-e K E rule-id prod-e)
  (prod-e ts toks wrap-e
          (lambda (toks rtok)
            (K toks (make-token rule-id (token-e rtok) (token-loc rtok))))
          E))

(def (parser-step-rep0-0 ts toks wrap-e K prod-e)
  (let lp ((toks toks))
    (prod-e ts toks wrap-e
            (lambda (new-toks _)
              (if (eq? new-toks toks)
                (K new-toks '$)
                (lp new-toks)))
            (lambda (xtoks)
              (parser-rewind ts xtoks toks)
              (K toks '$)))))

(def (parser-step-rep0-1 ts toks wrap-e K prod-e)
  (let lp ((toks toks) (acc []))
    (prod-e ts toks wrap-e
            (lambda (new-toks x)
              (if (eq? new-toks toks)
                (K new-toks (reverse acc))
                (lp new-toks (cons x acc))))
            (lambda (xtoks)
              (parser-rewind ts xtoks toks)
              (K toks (reverse acc))))))

(def (parser-step-rep1-0 ts toks wrap-e K E prod-e)
  (prod-e ts toks wrap-e
          (lambda (toks _)
            (parser-step-rep0-0 ts toks wrap-e K prod-e))
          E))

(def (parser-step-rep1-1 ts toks wrap-e K E prod-e)
  (prod-e ts toks wrap-e
          (lambda (toks x0)
            (let lp ((toks toks) (acc [x0]))
              (prod-e ts toks wrap-e
                      (lambda (new-toks x)
                        (if (eq? new-toks toks)
                          (K new-toks (reverse acc))
                          (lp new-toks (cons x acc))))
                      (lambda (xtoks)
                        (parser-rewind ts xtoks toks)
                        (K toks (reverse acc))))))
          E))

(def (parser-step-maybe-0 ts toks wrap-e K prod-e)
  (prod-e ts toks wrap-e K
          (lambda (xtoks)
            (parser-rewind ts xtoks toks)
            (K toks $-))))

(def (parser-step-maybe-1 ts toks wrap-e K prod-e nil-val)
  (prod-e ts toks wrap-e K
          (lambda (xtoks)
            (parser-rewind ts xtoks toks)
            (K toks nil-val))))

(def (parser-finish-app ts toks start wrap-e K rule-id val-fn)
  (let* ((end (token-stream-loc ts))
         (loc (location-delta* start end)))
    (K toks (make-token rule-id (wrap-e (val-fn loc) loc) loc))))

(def (parser-step-app0 ts toks wrap-e K E rule-id prod-e recv)
  (let (start (token-stream-loc ts))
    (prod-e ts toks wrap-e
            (lambda (toks tok)
              (parser-finish-app ts toks start wrap-e K rule-id
                                 (lambda (loc) (recv loc tok))))
            E)))

(def (parser-step-app1 ts toks wrap-e K E rule-id prod-e recv)
  (let (start (token-stream-loc ts))
    (prod-e ts toks wrap-e
            (lambda (toks x0)
              (parser-finish-app ts toks start wrap-e K rule-id
                                 (lambda (loc) (recv loc (token-e x0)))))
            E)))

(def (parser-step-app2 ts toks wrap-e K E rule-id prod-e recv)
  (let (start (token-stream-loc ts))
    (prod-e ts toks wrap-e
            (lambda (toks x0 x1)
              (parser-finish-app ts toks start wrap-e K rule-id
                                 (lambda (loc) (recv loc (token-e x0) (token-e x1)))))
            E)))

(def (parser-step-app3 ts toks wrap-e K E rule-id prod-e recv)
  (let (start (token-stream-loc ts))
    (prod-e ts toks wrap-e
            (lambda (toks x0 x1 x2)
              (parser-finish-app ts toks start wrap-e K rule-id
                                 (lambda (loc) (recv loc (token-e x0) (token-e x1) (token-e x2)))))
            E)))

(def (parser-step-alt ts toks wrap-e K E prods)
  (let lp ((rest prods))
    (let ((p (car rest))
          (tail (cdr rest)))
      (if (null? tail)
        (p ts toks wrap-e K E)
        (p ts toks wrap-e K
           (lambda (xtoks)
             (parser-rewind ts xtoks toks)
             (lp tail)))))))

(def (parser-step-alt/cut ts toks wrap-e K E pairs)
  (let lp ((rest pairs))
    (let* ((entry (car rest))
           (p (car entry))
           (K* (if (cdr entry) E K))
           (tail (cdr rest)))
      (if (null? tail)
        (p ts toks wrap-e K* E)
        (p ts toks wrap-e K*
           (lambda (xtoks)
             (parser-rewind ts xtoks toks)
             (lp tail)))))))

(defsyntax (defparser stx)
  (def (rule-id? id rule-ids)
    (find (cut bound-identifier=? id <>) rule-ids))

  (def (maybe-rule? stx)
    (syntax-case stx ()
      ((id prod ...)
       (and (identifier? #'id)
            (not (underscore? #'id))))
      (_ #f)))

  (def (parse-body body)
    (let lp ((rest body) (rules []) (xrules []) (lexer #f))
      (syntax-case rest ()
        ((rule . rest)
         (maybe-rule? #'rule)
         (lp #'rest (cons #'rule rules) xrules lexer))
        ((lexer: xlexer . rest)         ; default lexer
         (identifier? #'xlexer)
         (if lexer
           (raise-syntax-error #f "Bad syntax; duplicate lexer specification" stx lexer #'xlexer)
           (lp #'rest rules xrules #'xlexer)))
        ((rules: (xrule ...) . rest)    ; external rule id for parser composition
         (identifier-list? #'(xrule ...))
         (lp #'rest rules (append xrules #'(xrule ...)) lexer))
        ((hd . rest)
         (raise-syntax-error #f "Bad syntax; malformed rule" stx #'hd))
        (_ (values (reverse rules) xrules lexer)))))

  (def (check-prod-e prod rule rule-ids)
    (syntax-case prod (@cat @rep* @rep+ @maybe @eq $$)
      ((@cat prod prods ...)
       (for-each (cut check-prod-e <> rule rule-ids) #'(prod prods ...)))
      ((@rep* prod)
       (check-prod-e #'prod rule rule-ids))
      ((@rep+ prod)
       (check-prod-e #'prod rule rule-ids))
      ((@maybe prod)
       (check-prod-e #'prod rule rule-ids))
      ((@eq expr) (void))
      ((@eq expr =?) (void))
      ((xrule bind-id)
       (and (identifier? #'xrule)
            (identifier? #'bind-id)
            (not (underscore? #'bind-id)))
       (unless (rule-id? #'xrule rule-ids)
         (raise-syntax-error #f "Bad syntax; reference to unknown rule" stx rule #'xrule)))
      ($$ (void))
      (xrule
       (identifier? #'xrule)
       (unless (rule-id? #'xrule rule-ids)
         (raise-syntax-error #f "Bad syntax; reference to unknown rule" stx rule #'xrule)))
      (_ (raise-syntax-error #f "Bad syntax; illegal production" stx rule prod))))

  (def (parse-rule-body body rule rule-ids)
    (let lp ((rest body) (prods []))
      (syntax-case rest (=> ! %)
        ((% . rest)
         (if (and (null? prods) (stx-null? #'rest))
           [#'%]
           (raise-syntax-error #f "Bad syntax; misplaced terminal production" stx rule #'%)))
        ((! . rest)
         (if (and (null? prods) (stx-null? #'rest))
           [#'!]
           (raise-syntax-error #f "Bad syntax; misplaced cut" stx rule #'!)))
        ((prod => ! . rest)
         (lp #'(prod ! . rest) prods))
        ((prod => expr . rest)
         (begin
           (check-prod-e #'prod rule rule-ids)
           (check-duplicate-identifiers (prod-e-var-ids (prod-e-vars #'prod)) rule)
           (lp #'rest (cons #'(prod => expr) prods))))
        ((prod ! . rest)
         (begin
           (check-prod-e #'prod rule rule-ids)
           (check-duplicate-identifiers (prod-e-var-ids (prod-e-vars #'prod)) rule)
           (lp #'rest (cons #'(prod !) prods))))
        ((prod . rest)
         (begin
           (check-prod-e #'prod rule rule-ids)
           (if (null? (prod-e-vars #'prod))
             (lp #'rest (cons #'prod prods))
             (raise-syntax-error #f "Bad syntax; missing production receiver" stx rule #'prod))))
        (_
         (if (null? prods)
           (raise-syntax-error #f "Bad syntax; empty production rule" stx rule)
           (reverse prods))))))

  (def (generate-prod-id base part)
    (stx-identifier base base "::" part))

  (def (wrap-source xstx where)
    (stx-wrap-source xstx (or (stx-source where) (stx-source stx))))

  (def (prod-e-vars prod)
    (syntax-case prod (@cat @rep* @rep+ @maybe @eq)
      ((@cat prod ...)
       (apply append (map prod-e-vars #'(prod ...))))
      ((@rep* prod)
       (map list (prod-e-vars #'prod)))
      ((@rep+ prod)
       (map list (prod-e-vars #'prod)))
      ((@maybe prod)
       (prod-e-vars #'prod))
      ((@eq . _) [])
      ((rule id) [#'id])
      (_ [])))

  (def (prod-e-var-ids vars)
    (map (rec (var-id var)
           (match var
             ([var] (var-id var))
             (id id)))
         vars))

  (def (eq-literal-key expr)
    (def (tag-val v)
      (cond
       ((symbol? v)  (cons 'sym v))
       ((char? v)    (cons 'chr v))
       ((fixnum? v)  (cons 'fx v))
       ((boolean? v) (cons 'bool v))
       ((keyword? v) (cons 'kw v))
       ((null? v)    '(nil))
       (else #f)))
    (syntax-case expr (quote)
      ((quote d) (tag-val (stx-e #'d)))
      (d (let (v (stx-e #'d))
           (if (symbol? v) #f (tag-val v))))))

  (def (std-eq-proc? eq-stx)
    (and (identifier? eq-stx)
         (or (free-identifier=? eq-stx #'eq?)
             (free-identifier=? eq-stx #'eqv?)
             (free-identifier=? eq-stx #'equal?))))

  (def eq-matcher-table (make-hash-table))
  (def eq-matcher-defs [])
  (def eq-matcher-seq 0)

  (def (intern-eq-matcher! base-id expr)
    (let (key (eq-literal-key expr))
      (and key
           (or (hash-get eq-matcher-table key)
               (let ((mid (stx-identifier base-id base-id "::eq::" eq-matcher-seq)))
                 (set! eq-matcher-seq (fx1+ eq-matcher-seq))
                 (hash-put! eq-matcher-table key mid)
                 (set! eq-matcher-defs
                   (cons (with-syntax ((mid mid) (expr expr))
                           #'(def mid (parser-match-eq expr)))
                         eq-matcher-defs))
                 mid)))))

  (def (generate-prod-cat prod-id prod-ids prods defs K)
    (def (generate1 prod-ids prods vars)
      (match prod-ids
        ([prod-id]
         (match prods
           ([prod]
            (let* ((xvars (gentemps (prod-e-vars prod)))
                   (vars (append vars xvars)))
              (with-syntax ((prod-id prod-id)
                            ((rarg ...)
                             (if (null? xvars) ['_] xvars))
                            ((xarg ...)
                             (if (null? vars) ['$] vars)))
                #'(prod-id ts toks wrap-e
                           (lambda (toks rarg ...) (K toks xarg ...))
                           E))))))
        ([prod-id . rest-prod-ids]
         (match prods
           ([prod . rest-prods]
            (let* ((xvars (gentemps (prod-e-vars prod)))
                   (vars (append vars xvars)))
              (with-syntax ((prod-id prod-id)
                            ((rarg ...)
                             (if (null? xvars) ['_] xvars))
                            (body
                             (generate1 rest-prod-ids rest-prods vars)))
                #'(prod-id ts toks wrap-e
                           (lambda (toks rarg ...) body)
                           E))))))))

    (with-syntax ((prod-id prod-id)
                  (body (generate1 prod-ids prods [])))
      (let (defn (wrap-source
                  #'(def (prod-id ts toks wrap-e K E)
                      (declare (not inline))
                      body)
                  #'prod-id))
        (K #'prod-id (cons defn defs)))))

  ;; Passes `(K ref-id defs)` so direct rule refs, EOF, and deduplicated
  ;; literal `@eq` tokens avoid emitting redundant 5-arg wrapper `def`s.
  (def (generate-prod-e prod prod-id defs parser-id K)
    (syntax-case prod (@cat @rep* @rep+ @maybe @eq $$)
      ((@cat prod ...)
       (let ((prod-id-cat (generate-prod-id prod-id 'cat))
             (prods #'(prod ...)))
         (let lp ((rest prods) (k 1) (prod-ids []) (defs defs))
           (match rest
             ([prod . rest]
              (let (prod-e (generate-prod-id prod-id-cat k))
                (generate-prod-e prod prod-e defs parser-id
                  (lambda (ref-id defs)
                    (lp rest (fx1+ k) (cons ref-id prod-ids) defs)))))
             (else
              (generate-prod-cat prod-id (reverse prod-ids) prods defs K))))))
      ((@rep* prod)
       (let (prod-e (generate-prod-id prod-id 'rep*))
         (generate-prod-e #'prod prod-e defs parser-id
           (lambda (ref-id defs)
             (let (pvars (prod-e-vars #'prod))
               (cond
                ((null? pvars)
                 (with-syntax ((prod-id prod-id) (ref-id ref-id))
                   (K #'prod-id
                      (cons (wrap-source
                             #'(def (prod-id ts toks wrap-e K E)
                                 (declare (not inline))
                                 (parser-step-rep0-0 ts toks wrap-e K ref-id))
                             #'prod-id)
                            defs))))
                ((null? (cdr pvars))
                 (with-syntax ((prod-id prod-id) (ref-id ref-id))
                   (K #'prod-id
                      (cons (wrap-source
                             #'(def (prod-id ts toks wrap-e K E)
                                 (declare (not inline))
                                 (parser-step-rep0-1 ts toks wrap-e K ref-id))
                             #'prod-id)
                            defs))))
                (else
                 (let* ((vars (gentemps pvars))
                        (xargs (gentemps vars)))
                   (with-syntax ((prod-id prod-id)
                                 (prod-e ref-id)
                                 ((var ...) vars)
                                 ((xarg ...) xargs)
                                 ((rarg ...) xargs)
                                 ((kval ...) (map (lambda (v) ['reverse v]) vars)))
                     (let (defn (wrap-source
                                 #'(def (prod-id ts toks wrap-e K E)
                                     (declare (not inline))
                                     (let lp ((toks toks) (var []) ...)
                                       (prod-e ts toks wrap-e
                                               (lambda (new-toks rarg ...)
                                                 (if (eq? new-toks toks)
                                                   (K new-toks kval ...)
                                                   (lp new-toks (cons xarg var) ...)))
                                               (lambda (xtoks)
                                                 (parser-rewind ts xtoks toks)
                                                 (K toks kval ...)))))
                                 #'prod-id))
                       (K #'prod-id (cons defn defs))))))))))))
      ((@rep+ prod)
       (let (prod-e (generate-prod-id prod-id 'rep*))
         (generate-prod-e #'prod prod-e defs parser-id
           (lambda (ref-id defs)
             (let (pvars (prod-e-vars #'prod))
               (cond
                ((null? pvars)
                 (with-syntax ((prod-id prod-id) (ref-id ref-id))
                   (K #'prod-id
                      (cons (wrap-source
                             #'(def (prod-id ts toks wrap-e K E)
                                 (declare (not inline))
                                 (parser-step-rep1-0 ts toks wrap-e K E ref-id))
                             #'prod-id)
                            defs))))
                ((null? (cdr pvars))
                 (with-syntax ((prod-id prod-id) (ref-id ref-id))
                   (K #'prod-id
                      (cons (wrap-source
                             #'(def (prod-id ts toks wrap-e K E)
                                 (declare (not inline))
                                 (parser-step-rep1-1 ts toks wrap-e K E ref-id))
                             #'prod-id)
                            defs))))
                (else
                 (let* ((vars (gentemps pvars))
                        (xargs (gentemps vars)))
                   (with-syntax ((prod-id prod-id)
                                 (prod-e ref-id)
                                 ((var ...) vars)
                                 ((xarg ...) xargs)
                                 ((init ...) xargs)
                                 ((rarg ...) xargs)
                                 ((kval ...) (map (lambda (v) ['reverse v]) vars)))
                     (let (defn (wrap-source
                                 #'(def (prod-id ts toks wrap-e K E)
                                     (declare (not inline))
                                     (prod-e ts toks wrap-e
                                             (lambda (toks rarg ...)
                                               (let lp ((toks toks) (var [init]) ...)
                                                 (prod-e ts toks wrap-e
                                                         (lambda (new-toks rarg ...)
                                                           (if (eq? new-toks toks)
                                                             (K new-toks kval ...)
                                                             (lp new-toks (cons xarg var) ...)))
                                                         (lambda (xtoks)
                                                           (parser-rewind ts xtoks toks)
                                                           (K toks kval ...)))))
                                             E))
                                 #'prod-id))
                       (K #'prod-id (cons defn defs))))))))))))
      ((@maybe prod)
       (let (prod-e (generate-prod-id prod-id 'maybe))
         (generate-prod-e #'prod prod-e defs parser-id
           (lambda (ref-id defs)
             (let (vars (prod-e-vars #'prod))
               (def (var-nil var)
                 (match var
                   ([var] ['list (var-nil var)])
                   (_ '$-)))
               (cond
                ((null? vars)
                 (with-syntax ((prod-id prod-id) (ref-id ref-id))
                   (K #'prod-id
                      (cons (wrap-source
                             #'(def (prod-id ts toks wrap-e K E)
                                 (declare (not inline))
                                 (parser-step-maybe-0 ts toks wrap-e K ref-id))
                             #'prod-id)
                            defs))))
                ((null? (cdr vars))
                 (with-syntax ((prod-id prod-id)
                               (ref-id ref-id)
                               (nil-val (var-nil (car vars))))
                   (K #'prod-id
                      (cons (wrap-source
                             #'(def (prod-id ts toks wrap-e K E)
                                 (declare (not inline))
                                 (parser-step-maybe-1 ts toks wrap-e K ref-id nil-val))
                             #'prod-id)
                            defs))))
                (else
                 (with-syntax ((prod-id prod-id)
                               (prod-e ref-id)
                               ((nil ...) (map var-nil vars)))
                   (let (defn (wrap-source
                               #'(def (prod-id ts toks wrap-e K E)
                                   (declare (not inline))
                                   (prod-e ts toks wrap-e K
                                           (lambda (xtoks)
                                             (parser-rewind ts xtoks toks)
                                             (K toks nil ...))))
                               #'prod-id))
                     (K #'prod-id (cons defn defs)))))))))))
      ((@eq expr =?)
       (cond
        ((and (identifier? #'=?) (free-identifier=? #'=? #'eq?)
              (intern-eq-matcher! parser-id #'expr))
         => (lambda (mid) (K mid defs)))
        ((and (eq-literal-key #'expr) (std-eq-proc? #'=?))
         (with-syntax ((prod-id prod-id))
           (K #'prod-id
              (cons (wrap-source #'(def prod-id (parser-match-pred expr =?)) #'prod-id)
                    defs))))
        (else
         (with-syntax ((prod-id prod-id))
           (let (defn (wrap-source
                       #'(def (prod-id ts toks wrap-e K E)
                           (declare (not inline))
                           (parser-step-eq ts toks K E expr =?))
                       #'prod-id))
             (K #'prod-id (cons defn defs)))))))
      ((@eq expr)
       (cond
        ((intern-eq-matcher! parser-id #'expr)
         => (lambda (mid) (K mid defs)))
        (else
         (generate-prod-e #'(@eq expr eq?) prod-id defs parser-id K))))
      ((rule _)
       (K #'rule defs))
      ($$
       (K #'parser-match-eof defs))
      (rule
       (K #'rule defs))))

  (def (generate-prod prod prod-id rule-id defs parser-id K)
    (syntax-case prod (=> ! % $$ @eq @eqv @equal)
      ((prod => expr)
       (let (prod-e (generate-prod-id prod-id 'app))
         (generate-prod-e #'prod prod-e defs parser-id
           (lambda (ref-id defs)
             (let* ((vars (prod-e-vars #'prod))
                    (ids (prod-e-var-ids vars))
                    (loc-id (datum->syntax rule-id '@loc))
                    (simple-vars? (and (not (find (cut bound-identifier=? <> loc-id) ids))
                                       (andmap identifier? vars))))
               (cond
                ((null? vars)
                 (with-syntax ((rule-id rule-id)
                               (prod-id prod-id)
                               (ref-id ref-id)
                               (@loc loc-id)
                               (@@ (datum->syntax rule-id '@@)))
                   (K (cons (wrap-source
                             #'(def (prod-id ts toks wrap-e K E)
                                 (declare (not inline))
                                 (parser-step-app0 ts toks wrap-e K E 'rule-id ref-id
                                                   (lambda (@loc @@) expr)))
                             #'prod-id)
                            defs))))
                ((and simple-vars? (fx<= (length vars) 3))
                 (with-syntax ((rule-id rule-id)
                               (prod-id prod-id)
                               (ref-id ref-id)
                               (@loc loc-id)
                               ((var ...) ids)
                               (helper (case (length vars)
                                         ((1) #'parser-step-app1)
                                         ((2) #'parser-step-app2)
                                         ((3) #'parser-step-app3))))
                   (K (cons (wrap-source
                             #'(def (prod-id ts toks wrap-e K E)
                                 (declare (not inline))
                                 (helper ts toks wrap-e K E 'rule-id ref-id
                                         (lambda (@loc var ...) expr)))
                             #'prod-id)
                            defs))))
                (else
                 (let (xargs (gentemps ids))
                   (with-syntax* ((rule-id rule-id)
                                  (prod-id prod-id)
                                  (prod-e ref-id)
                                  (@loc loc-id)
                                  ((var ...) ids)
                                  ((rarg ...) xargs)
                                  (recv (wrap-source #'(lambda (var ...) expr) #'rule-id))
                                  ((xvar ...)
                                   (map (lambda (var xarg)
                                          (let (app-e
                                                (let recur ((var var))
                                                  (match var
                                                    ([var]
                                                     ['lambda '($x) ['map (recur var) '$x]])
                                                    (_ 'token-e))))
                                            [app-e xarg]))
                                        vars xargs)))
                     (K (cons (wrap-source
                               #'(def (prod-id ts toks wrap-e K E)
                                   (declare (not inline))
                                   (let (start (token-stream-loc ts))
                                     (prod-e ts toks wrap-e
                                             (lambda (toks rarg ...)
                                               (parser-finish-app
                                                ts toks start wrap-e K 'rule-id
                                                (lambda (@loc) (recv xvar ...))))
                                             E)))
                               #'prod-id)
                              defs)))))))))))
      ((prod !)
       (let (prod-e (generate-prod-id prod-id 'app))
         (generate-prod-e #'prod prod-e defs parser-id
           (lambda (ref-id defs)
             (with-syntax ((prod-id prod-id)
                           (ref-id ref-id))
               (K (cons (wrap-source
                         #'(def (prod-id ts toks wrap-e K E)
                             (declare (not inline))
                             (parser-step-cut ts toks wrap-e K E ref-id))
                         #'prod-id)
                        defs)))))))
      ((@eq expr =?)
       (with-syntax ((prod-id prod-id)
                     (rule-id rule-id))
         (let (defn (if (and (eq-literal-key #'expr) (std-eq-proc? #'=?))
                      (wrap-source #'(def prod-id (parser-match-eq-token 'rule-id expr =?)) #'prod-id)
                      (wrap-source
                       #'(def (prod-id ts toks wrap-e K E)
                           (declare (not inline))
                           (parser-step-eq-token ts toks K E 'rule-id expr =?))
                       #'prod-id)))
           (K (cons defn defs)))))
      (!
       (with-syntax ((prod-id prod-id))
         (K (cons (wrap-source #'(def prod-id parser-cut) #'prod-id) defs))))
      (%
       (with-syntax ((prod-id prod-id)
                     (rule-id rule-id))
         (K (cons (wrap-source #'(def prod-id (parser-match-terminal 'rule-id)) #'prod-id) defs))))
      ($$
       (with-syntax ((prod-id prod-id))
         (K (cons (wrap-source #'(def prod-id parser-match-eof) #'prod-id) defs))))
      (prod
       (let (prod-e (generate-prod-id prod-id 'app))
         (generate-prod-e #'prod prod-e defs parser-id
           (lambda (ref-id defs)
             (with-syntax ((rule-id rule-id)
                           (prod-id prod-id)
                           (ref-id ref-id))
               (K (cons (wrap-source
                         #'(def (prod-id ts toks wrap-e K E)
                             (declare (not inline))
                             (parser-step-retag ts toks wrap-e K E 'rule-id ref-id))
                         #'prod-id)
                        defs)))))))))

  (def (generate-rule-def rule-id prod-ids prods defs K)
    (def (prod-cut? prod)
      (syntax-case prod (!)
        ((prod !) #t)
        (else #f)))

    (let ((has-cut? (ormap prod-cut? prods))
          (alts-id (generate-prod-id rule-id 'alts)))
      (with-syntax* ((rule-id rule-id)
                     (alts-id alts-id)
                    (alts-expr
                     (if has-cut?
                       (with-syntax (((entry ...)
                                      (map (lambda (pid p)
                                             (with-syntax ((pid pid) (c? (prod-cut? p)))
                                               #'(cons pid c?)))
                                           prod-ids prods)))
                         #'(list entry ...))
                       (with-syntax (((pid ...) prod-ids))
                         #'(list pid ...))))
                    (body
                     (if has-cut?
                       #'(parser-step-alt/cut ts toks wrap-e K E alts-id)
                       #'(parser-step-alt ts toks wrap-e K E alts-id))))
        (let ((alts-defn (wrap-source #'(def alts-id alts-expr) #'rule-id))
              (defn (wrap-source
                     #'(def (rule-id ts toks wrap-e K E)
                         (declare (not inline))
                         body)
                     #'rule-id)))
          (K (cons defn (cons alts-defn defs)))))))

  (def (generate-rule rule rule-ids defs parser-id K)
    (syntax-case rule ()
      ((rule-id . body)
       (let* (prods (parse-rule-body #'body rule rule-ids))
         (match prods
           ([prod]
            (generate-prod prod #'rule-id #'rule-id defs parser-id K))
           (else
            (let lp ((rest prods) (k 1) (prod-ids []) (defs defs))
              (match rest
                ([prod . rest]
                 (let (prod-e (generate-prod-id #'rule-id k))
                   (generate-prod prod prod-e #'rule-id defs parser-id
                                  (cut lp rest (fx1+ k) (cons prod-e prod-ids) <>))))
                (else
                 (generate-rule-def #'rule-id (reverse prod-ids) prods defs K))))))))))

  (def (generate-rules rules rule-ids parser-id)
    (let lp ((rest rules) (defs []))
      (match rest
        ([rule . rest]
         (generate-rule rule rule-ids defs parser-id (cut lp rest <>)))
        (else
         (append (reverse eq-matcher-defs) (reverse defs))))))

  (syntax-case stx ()
    ((_ id body ...)
     (identifier? #'id)
     (let* (((values rules xrules lexer)
             (parse-body #'(body ...)))
            (rule-ids
             (append (map stx-car rules) xrules)))
       (when (null? rules)
         (raise-syntax-error #f "Bad syntax: empty rule set" stx))
       (check-duplicate-identifiers rule-ids stx)
       (with-syntax* (((defn ...)
                       (generate-rules rules rule-ids #'id))
                      (start-e (stx-car (car rules)))
                      (lexer-arg (if lexer ['$lexer lexer] '$lexer))
                      (parsedef
                       (stx-wrap-source
                        #'(def (id input lexer-arg (wrap-e wrap-ast))
                            (parser-parse 'id (parser-input-stream input $lexer) start-e wrap-e))
                        (stx-source stx))))
         #'(begin parsedef defn ...))))))
