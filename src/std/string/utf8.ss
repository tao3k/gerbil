;;; -*- Gerbil -*-
;;; © vyzo
;;; string utf8 utilities
(export #t)

(def (string-utf8-length (str   :  :string)
                         (start :~ (in-range-inclusive? 0 (string-length str))
                                :- :fixnum := 0)
                         (end   :~ (in-range-inclusive? start (string-length str))
                                :- :fixnum := (string-length str)))
  => (:- :fixnum)
  (if (< start end)
    (##string->utf8-length str start end)
    0))

(def (utf8-char-length (char : :char))
  => :fixnum
  (let (c (char->integer char))
    (cond
     ((<= c #x7f)   1)
     ((<= c #x7ff)  2)
     ((<= c #xffff) 3)
     (else 4))))
