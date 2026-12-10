(import :std/error :std/list/list :std/string/misc :std/text/markup/sxml/print)
(export
  html->sxml
  default-html->sxml-plist
  html-strip
  make-html-parser

  sxml->html
  html-escape
  html-character-escapes)

(declare (inlining-limit 150))

(def (integer->utf8-string n)
  (if (and (exact-integer? n)
           (>= n 0)
           (<= n #x10ffff)
           (not (and (>= n #xd800) (<= n #xdfff))))
    (string (integer->char n))
    "\xfffd;"))

(def (print-sxml sxml (out (current-output-port)))
  (sxml-display-as-html sxml out))

(def (sxml->html sxml (port #f))
  (if port (print-sxml sxml port) (%sxml->html sxml)))
(def (html-escape str (port #f) escapes: (esc #f))
  (unless esc (set! esc html-character-escapes))
  (if port (html-display-escaped-string str port esc) (%html-escape str esc)))

(def (%default-html-start tag attrs seed virtual?) '())
(def (%default-html-end tag attrs parent-seed seed virtual?)
  `((,tag ,@(if (pair? attrs)
              `((@ ,@attrs) ,@(reverse seed))
              (reverse seed)))
    ,@parent-seed))
(def (%default-html-decl tag attrs seed) `((*DECL* ,tag ,@attrs) ,@seed))
(def (%default-html-process attrs seed) `((*PI* ,@attrs) ,@seed))
(def (%default-html-comment text seed) `((*COMMENT* ,text) ,@seed))
(def (%default-html-text text seed) (cons text seed))

(def default-html->sxml-plist
  [start:   %default-html-start
   end:     %default-html-end
   decl:    %default-html-decl
   process: %default-html-process
   comment: %default-html-comment
   text:    %default-html-text])

(include "html-parser.scm")

(def +default-html->sxml-parser+
  (%make-html-parser-direct
   %default-html-start %default-html-end %default-html-text
   %default-html-comment %default-html-decl %default-html-process
   #f *default-entities* *tag-levels* *unnestables*
   +default-html-void-tags+ +default-html-raw-tags+ *terminators*))

(def (make-html-parser
      start: (start #f) end: (end #f) text: (text #f) comment: (comment #f)
      decl: (decl #f) process: (process #f) entity: (entity #f)
      entities: (entities *default-entities*)
      tag-levels: (tag-levels *tag-levels*)
      unnestables: (unnestables *unnestables*)
      bodyless: (bodyless (current-html-void-tags))
      literals: (literals (current-html-raw-tags))
      terminators: (terminators *terminators*))
  (%make-html-parser-direct
   start end text comment decl process entity entities tag-levels
   unnestables bodyless literals terminators))

(def (html->sxml
      port-or-string
      start: (start %default-html-start)
      end: (end %default-html-end)
      decl: (decl %default-html-decl)
      process: (process %default-html-process)
      comment: (comment %default-html-comment)
      text: (text %default-html-text)
      entity: (entity #f) entities: (entities *default-entities*)
      tag-levels: (tag-levels *tag-levels*)
      unnestables: (unnestables *unnestables*)
      bodyless: (bodyless (current-html-void-tags))
      literals: (literals (current-html-raw-tags))
      terminators: (terminators *terminators*))
  (let ((parse
         (if (and (eq? start %default-html-start)
                  (eq? end %default-html-end)
                  (eq? decl %default-html-decl)
                  (eq? process %default-html-process)
                  (eq? comment %default-html-comment)
                  (eq? text %default-html-text)
                  (not entity)
                  (eq? entities *default-entities*)
                  (eq? tag-levels *tag-levels*)
                  (eq? unnestables *unnestables*)
                  (eq? bodyless +default-html-void-tags+)
                  (eq? literals +default-html-raw-tags+)
                  (eq? terminators *terminators*))
           +default-html->sxml-parser+
           (%make-html-parser-direct
            start end text comment decl process entity entities tag-levels
            unnestables bodyless literals terminators))))
    (cons '*TOP* (reverse (parse '() port-or-string)))))
