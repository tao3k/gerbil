;;; -*- Gerbil -*-
;;; (C) vyzo
;;; std parser location-tracking streams

(import :std/error
        ../base)
(export make-char-stream char-stream?
        char-stream-loc
        char-stream-close
        char-stream-peek
        char-stream-getc
        char-stream-ungetc
        port-location)

;; port: character-input-port we are parsing
;; buf:  lookahead buffer (returned with ungetc)
;; loc:  location of last character read with getc
;; lines: offsets of lines encountered in the stream
(defstruct char-stream (port buf loc lines nlines)
  constructor: :init!
  final: #t)

;; _gambit#.scm
(extern namespace: #f
  macro-character-input-port?
  macro-character-port-rlines
  macro-character-port-rchars
  macro-character-port-rcurline
  macro-character-port-rlo)

(defmethod {:init! char-stream}
  (lambda (self port)
    (unless (macro-character-input-port? port)
      (raise-bad-argument make-char-stream "input source; character-input-port" port))
    (struct-instance-init! self port [] (make-location port 0 0 0 0) [] 0)))

(def (char-stream-close cs)
  (close-input-port (char-stream-port cs)))

(def (take-prefix lst n)
  (let loop ((rest lst) (k n) (acc []))
    (if (or (##fx<= k 0) (null? rest))
      (reverse acc)
      (loop (cdr rest) (##fx- k 1) (cons (car rest) acc)))))

(def (char-stream-getc cs)
  (with ((char-stream port buf loc lines nlines) cs)
    (match buf
      ([char . rest]
       (set! (char-stream-buf cs)
         rest)
       (set! (char-stream-loc cs)
         (location-getc loc char lines))
       char)
      (else
       (let* ((loc (port-location port))
              (char (read-char port)))
         (unless (eof-object? char)
           (set! (char-stream-loc cs) loc)
           (when (eq? #\newline char)
             ;; Keep a generous sliding window of recent line offsets so multi-line
             ;; lexer lookahead/ungetc preserves exact line/column numbers while still
             ;; bounding memory usage on arbitrarily large inputs.
             (let ((next-lines (cons (location-xoff loc) lines))
                   (next-count (##fx+ nlines 1)))
               (if (##fx>= next-count 1024)
                 (begin
                   (set! (char-stream-lines cs) (take-prefix next-lines 512))
                   (set! (char-stream-nlines cs) 512))
                 (begin
                   (set! (char-stream-lines cs) next-lines)
                   (set! (char-stream-nlines cs) next-count))))))
         char)))))

(def (char-stream-ungetc cs char)
  (unless (eof-object? char)
    (with ((char-stream port buf loc lines) cs)
      (set! (char-stream-buf cs)
        (cons char buf))
      (set! (char-stream-loc cs)
        (location-ungetc loc char lines)))))

(def (char-stream-peek cs)
  (with ((char-stream port buf) cs)
    (match buf
      ([char . rest] char)
      (else
       (peek-char port)))))

;; lines is stored in strictly descending order of xoff, so early-exit search is O(1)
;; for current/recent lines.
(def (lines-contains? (lines : :list) (xoff :- :fixnum))
  (let loop ((rest lines))
    (and (pair? rest)
         (let ((v (:- (car rest) :fixnum)))
           (cond
            ((##fx= v xoff) #t)
            ((##fx< v xoff) #f)
            (else (loop (cdr rest))))))))

(def (location-getc loc char lines)
  (with ((location port line col _ xoff) loc)
    (cond
     ((##fx< xoff 0)
      (make-location port 0 0 1 0))
     ((lines-contains? lines xoff)
      (make-location port (##fx+ line 1) 0 1 (##fx+ xoff 1)))
     (else
      (make-location port line (##fx+ col 1) 1 (##fx+ xoff 1))))))

(def (location-ungetc loc char lines)
  (with ((location port line col _ xoff) loc)
    (cond
     ((##fx> col 0)
      (make-location port line (##fx- col 1) 1 (##fx- xoff 1)))
     ((##fx<= xoff 0)
      (make-location port 0 0 1 -1))
     (else
      (let* ((xoff (##fx- xoff 1))
             (base (let loop ((rest lines))
                     (cond
                      ((null? rest) -1)
                      ((##fx< (:- (car rest) :fixnum) xoff) (:- (car rest) :fixnum))
                      (else (loop (cdr rest))))))
             (col (##fxmax 0 (##fx- xoff base 1))))
        (make-location port (##fxmax 0 (##fx- line 1)) col 1 xoff))))))

(def (port-location port)
  (let* ((line (macro-character-port-rlines port))
         (xoff (##fx+ (macro-character-port-rchars port)
                      (macro-character-port-rlo port)))
         (col (##fx- xoff (macro-character-port-rcurline port))))
    (make-location port line col 1 xoff)))
