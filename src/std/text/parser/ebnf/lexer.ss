;;; -*- Gerbil -*-
;;; (C) vyzo
;;; std parser lexer and lexer generator

(import :std/error
        ../base
        ./stream
        ./rlang)

(export lex lex-chars
        token-stream?
        token-stream-close
        token-stream-get
        token-stream-next
        token-stream-unget
        token-stream-peek
        token-stream-loc
        $ $? $$ $$?)

(defstruct token-stream (cs buf Ls Rs $$ dfa)
  final: #t)

(defstruct %dfa-state (id Ls accept-R live? ascii other)
  final: #t)

(defstruct %lexer-dfa (Rs states start next-id failed min-failed-xoff)
  final: #t)

(def (%make-dfa-state dfa Ls)
  (let* ((states (%lexer-dfa-states dfa))
         (existing (hash-get states Ls)))
    (or existing
        (let* ((id (%lexer-dfa-next-id dfa))
               (Rs (%lexer-dfa-Rs dfa))
               (accept-R
                (let lp ((ls Ls) (rs Rs))
                  (and (pair? ls)
                       (if (delta (car ls))
                         (car rs)
                         (lp (cdr ls) (cdr rs))))))
               (live?
                (let lp ((ls Ls))
                  (and (pair? ls)
                       (or (not (@nul? (car ls)))
                           (lp (cdr ls))))))
               (st (make-%dfa-state id Ls accept-R live? (make-vector 128 #f) #f)))
          (set! (%lexer-dfa-next-id dfa) (fx+ id 1))
          (hash-put! states Ls st)
          st))))

(def (%make-lexer-dfa Ls Rs)
  (let* ((dfa (make-%lexer-dfa Rs (make-hash-table) #f 0 (make-hash-table-eqv) #f))
         (start (%make-dfa-state dfa Ls)))
    (set! (%lexer-dfa-start dfa) start)
    dfa))

(def (%dfa-step! dfa st ch)
  (let ((code (char->integer ch)))
    (if (fx< code 128)
      (let* ((vec (%dfa-state-ascii st))
             (cached (vector-ref vec code)))
        (or cached
            (let* ((Ls* (map (lambda (L) (if (@nul? L) @nul (deriv L ch)))
                             (%dfa-state-Ls st)))
                   (nxt (%make-dfa-state dfa Ls*)))
              (vector-set! vec code nxt)
              nxt)))
      (let* ((tab (or (%dfa-state-other st)
                      (let ((t (make-hash-table-eq)))
                        (set! (%dfa-state-other st) t)
                        t)))
             (cached (hash-get tab ch)))
        (or cached
            (let* ((Ls* (map (lambda (L) (if (@nul? L) @nul (deriv L ch)))
                             (%dfa-state-Ls st)))
                   (nxt (%make-dfa-state dfa Ls*)))
              (hash-put! tab ch nxt)
              nxt))))))

(def (%dfa-failed? dfa state-id xoff)
  (let ((s (hash-get (%lexer-dfa-failed dfa) xoff)))
    (and s (hash-get s state-id) #t)))

(def (%dfa-record-failed! dfa pairs)
  (let ((failed (%lexer-dfa-failed dfa))
        (min-x (%lexer-dfa-min-failed-xoff dfa)))
    (for-each
      (lambda (p)
        (let* ((sid (car p))
               (xoff (cdr p))
               (s (or (hash-get failed xoff)
                      (let ((t (make-hash-table-eq)))
                        (hash-put! failed xoff t)
                        t))))
          (hash-put! s sid #t)
          (when (or (not min-x) (fx< xoff min-x))
            (set! min-x xoff))))
      pairs)
    (set! (%lexer-dfa-min-failed-xoff dfa) min-x)))

(def (%dfa-prune-failed! dfa min-xoff)
  (let ((failed (%lexer-dfa-failed dfa))
        (cur (%lexer-dfa-min-failed-xoff dfa)))
    (when (and cur (fx< cur min-xoff))
      (if (fx= (hash-length failed) 0)
        (set! (%lexer-dfa-min-failed-xoff dfa) #f)
        (begin
          (let lp ((x cur))
            (when (fx< x min-xoff)
              (hash-remove! failed x)
              (lp (fx+ x 1))))
          (set! (%lexer-dfa-min-failed-xoff dfa)
            (if (fx= (hash-length failed) 0) #f min-xoff)))))))

;; ignored token [eg whitespace, comments]
(def $ (make-token '$ #!void #f))
(def ($? obj)
  (eq? $ obj))

;; end of input -- to signal the parser to stop
(def ($$ loc)
  (make-token '$$ #!eof loc))

(def ($$? obj)
  (match obj
    ((token '$$) #t)
    ((? eof-object?) #t)
    (else #f)))

;; input: string, character-input-port, or char-stream
;; Ls: list of rlangs for each lexeme [see lex1]
;; Rs: list of reductions for each lexeme [see lex1]
;; => token-stream
(def (lex input Ls Rs)
  (let (cs (lexer-input-stream input))
    (make-token-stream cs [] Ls Rs #f (%make-lexer-dfa Ls Rs))))

;; simples possible lexer: produces character tokens for every char in the stream
(def (lex-chars input)
  (lex input [@dot] [(lambda (str loc) (make-token 'Char (string-ref str 0) loc))]))

(def (token-stream-close ts)
  (char-stream-close
   (token-stream-cs ts)))

(def (token-stream-get ts)
  (with ((token-stream cs buf Ls Rs _ dfa) ts)
    (match buf
      ([tok . rest]
       (set! (token-stream-buf ts)
         rest)
       tok)
      (else
       (let lp ()
         (let (next (lex1 cs dfa))
           (if ($? next)
             (lp)
             next)))))))

;; get the next token, mapping eof to $$
(def (token-stream-next ts)
  (let (next (token-stream-get ts))
    (if (eof-object? next)
      (cond
       ((token-stream-$$ ts))
       (else
        (let (eof ($$ (char-stream-loc (token-stream-cs ts))))
          (set! (token-stream-$$ ts)
            eof)
          eof)))
      next)))

(def (token-stream-unget ts tok)
  (unless (eof-object? tok)
    (with ((token-stream _ buf) ts)
      (set! (token-stream-buf ts)
        (cons tok buf)))))

(def (token-stream-peek ts)
  (with ((token-stream _ buf) ts)
    (match buf
      ([tok . rest]
       tok)
      (else
       (let (next (token-stream-get ts))
         (unless (eof-object? next)
           (set! (token-stream-buf ts)
             [next]))
         next)))))

(def (token-stream-loc ts)
  (with ((token-stream cs buf) ts)
    (match buf
      ([tok . rest]
       (token-loc tok))
      (else
       (char-stream-loc cs)))))

(def (lexer-input-stream inp)
  (cond
   ((input-port? inp)
    (make-char-stream inp))
   ((string? inp)
    (make-char-stream (open-input-string inp)))
   ((char-stream? inp) inp)
   (else
    (raise-bad-argument lexer "input source; input-port, string or char-stream" inp))))

;; cs: char-stream
;; dfa: stream-local lazy Brzozowski DFA with Reps (1998) O(N) failed-state memoization
(def (lex1 cs dfa)
  (def (chars->string chars)
    (list->string (reverse chars)))

  (def (token-e t e start end)
    (let (loc (location-delta start end))
      (make-token t e loc)))

  (def (raise-e chars start end)
    (let (tok (token-e 'ERROR (chars->string chars) start end))
      (raise-parse-error lex "No lexeme matching input" tok)))

  (def (unget-excess! chars excess)
    (let lp ((rest chars) (n excess))
      (if (##fx> n 0)
        (begin
          (char-stream-ungetc cs (car rest))
          (lp (cdr rest) (##fx- n 1)))
        rest)))

  (def (finish chars len start best-R best-len best-end suffix-pairs)
    (when (pair? suffix-pairs)
      (%dfa-record-failed! dfa suffix-pairs))
    (cond
     (best-R
      (let ((matched-chars (unget-excess! chars (##fx- len best-len))))
        (best-R (chars->string matched-chars) (location-delta start best-end))))
     ((null? chars)
      #!eof)
     (else
      (let (end (char-stream-loc cs))
        (raise-e chars start end)))))

  (let* ((first (char-stream-getc cs)) ; get the right starting location!
         (start (char-stream-loc cs))
         (_ (char-stream-ungetc cs first))
         (start-state (%lexer-dfa-start dfa)))
    (%dfa-prune-failed! dfa (location-xoff start))
    (let loop ((st start-state)
               (chars [])
               (len 0)
               (best-R #f)
               (best-len 0)
               (best-end start)
               (suffix-pairs []))
      (let (next (char-stream-getc cs))
        (if (eof-object? next)
          (finish chars len start best-R best-len best-end suffix-pairs)
          (let* ((chars (cons next chars))
                 (len (##fx+ len 1))
                 (nxt (%dfa-step! dfa st next))
                 (xoff (location-xoff (char-stream-loc cs))))
            (cond
             ((%dfa-state-accept-R nxt)
              => (lambda (R)
                   (if (or (not (%dfa-state-live? nxt))
                           (%dfa-failed? dfa (%dfa-state-id nxt) xoff))
                     (finish chars len start R len (char-stream-loc cs) [])
                     (loop nxt chars len R len (char-stream-loc cs) []))))
             ((or (not (%dfa-state-live? nxt))
                  (%dfa-failed? dfa (%dfa-state-id nxt) xoff))
              (finish chars len start best-R best-len best-end suffix-pairs))
             (else
              (loop nxt chars len best-R best-len best-end
                    (cons (cons (%dfa-state-id nxt) xoff) suffix-pairs))))))))))
