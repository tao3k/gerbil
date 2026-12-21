;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the input of a parser
;;;
;;; A stream is a position in the input, and never changes: `advance` returns the
;;; next one. So to go back, a parser only has to use an older stream.
(import :std/error
        :std/instance
        (only-in :std/text/parser/base token? token-loc location location?))
(export (interface-out Stream)
        @Stream
        open-stream
        input-peek
        input-advance
        input-xoff
        input-location)

(deftype @Stream Stream)
(interface Stream
  ;; the token here, or the eof object
  (peek) => :t
  ;; the stream after this token; at the end, the stream itself
  (advance) => @Stream
  ;; the number of tokens before this one
  (xoff) => :fixnum
  ;; line and col count from 0
  (location) => location)

;; The input for a parser: a cursor in characters, or else a Stream. Casting to a
;; Stream makes a new object, which is too slow to do for every character. So a
;; cursor is used as it is, with the procedures here.
(def (open-stream input)
  (cond
   ((cursor? input)     input)
   ((string? input)     (open-string-cursor input))
   ((input-port? input) (open-port-cursor input))
   ((list? input)       (Stream (make-token-list input 0)))
   ((is-Stream? input)  (Stream input))
   (else
    (raise-bad-argument open-stream "string, input port, list or Stream" input))))

;;; characters

;; A part of the input. The first `size` characters of `text` are known. With a
;; port, more are read when they're needed; `next` is the chunk for what doesn't
;; fit. Nothing points back, so a chunk is garbage as soon as no parser can
;; return to it.
(defstruct chunk ((text : :string)
                  (size : :fixnum)
                  port
                  (next :? chunk))
  final: #t)

(defstruct cursor ((part  : chunk)
                   (index : :fixnum)
                   (line  : :fixnum)
                   (col   : :fixnum)
                   (xoff  : :fixnum))
  final: #t)

(def port-chunk-length 1024)

(def (make-port-chunk port)
  => chunk
  (make-chunk (make-string port-chunk-length) 0 port #f))

;; the string must not change while it's being parsed
(def (open-string-cursor (str : :string))
  => cursor
  (make-cursor (make-chunk str (string-length str) #f #f) 0 0 0 0))

;; Only reads what the parser consumes, so another parser can go on from there.
(def (open-port-cursor (port : :port))
  => cursor
  (make-cursor (make-port-chunk port)
               0
               (fx1- (input-port-line port))
               (fx1- (input-port-column port))
               (input-port-char-position port)))

(def (chunk-next! (ch : chunk))
  => chunk
  (or ch.next
      (let (next (make-port-chunk ch.port))
        (set! ch.next next)
        next)))

(def (cursor-after (self : cursor) (c : :char))
  => cursor
  (using ((ch self.part :- chunk)
          (index (fx1+ self.index) :- :fixnum))
    (let ((full? (and ch.port
                      (fx= index (string-length ch.text))))
          (newline? (eqv? c #\newline)))
      (make-cursor (if full? (chunk-next! ch) ch)
                   (if full? 0 index)
                   (if newline? (fx1+ self.line) self.line)
                   (if newline? 0 (fx1+ self.col))
                   (fx1+ self.xoff)))))

(def (cursor-peek (self : cursor))
  (using (ch self.part :- chunk)
    (cond
     ((fx< self.index ch.size)
      (string-ref ch.text self.index))
     (ch.port => peek-char)
     (else #!eof))))

(def (cursor-advance (self : cursor))
  => cursor
  (using (ch self.part :- chunk)
    (cond
     ((fx< self.index ch.size)
      (cursor-after self (string-ref ch.text self.index)))
     (ch.port
      (let (c (read-char ch.port))
        (if (eof-object? c)
          self
          (begin
            (string-set! ch.text self.index c)
            (set! ch.size (fx1+ self.index))
            (cursor-after self c)))))
     (else self))))

(def (cursor-offset (self : cursor))
  => :fixnum
  self.xoff)

(def (cursor-loc (self : cursor))
  => location
  (location (chunk-port self.part) self.line self.col 0 self.xoff))

(instance Stream (self cursor)
  ((peek)     (cursor-peek self))
  ((advance)  (Stream (cursor-advance self)))
  ((xoff)     (cursor-offset self))
  ((location) (cursor-loc self)))

;;; any other tokens, such as those of a lexer

;; `tokens` is a list, but isn't declared as one: that would check all of the rest for each
;; token, which is quadratic.
(defstruct token-list (tokens
                       (xoff : :fixnum))
  final: #t)

(instance Stream (self token-list)
  ((peek)
   (if (pair? self.tokens) (car self.tokens) #!eof))
  ((advance)
   (Stream
    (if (pair? self.tokens)
      (make-token-list (cdr self.tokens) (fx1+ self.xoff))
      self)))
  ((xoff) self.xoff)
  ((location)
   (let (tok (and (pair? self.tokens) (car self.tokens)))
     (if (and (token? tok) (location? (token-loc tok)))
       (: (token-loc tok) location)
       (location #f 0 self.xoff 0 self.xoff)))))

;;; what the parsers use

(defrule (def-input-method name cursor-method Stream-method)
  (def (name input)
    (if (cursor? input)
      (cursor-method input)
      (Stream-method input))))

(def-input-method input-peek     cursor-peek    &Stream-peek)
(def-input-method input-advance  cursor-advance &Stream-advance)
(def-input-method input-xoff     cursor-offset  &Stream-xoff)
(def-input-method input-location cursor-loc     &Stream-location)
