;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The dialects of Markdown: CommonMark, and which extensions are on top of it.
(export (struct-out md-dialect)
        new-md-dialect
        commonmark
        gfm
        vuepress
        pandoc
        markdown-extra
        obsidian
        gerbil-docs)

;;; Each slot is an extension of CommonMark, on when it's true. heading-ids is how the
;;; ids of headings are made: 'github, 'pandoc or #f for none.
(defstruct md-dialect
  ((tables?             : :boolean)   ; | a | b |, of GitHub
   (task-lists?         : :boolean)   ; - [x] done
   (strikethrough?      : :boolean)   ; ~~gone~~
   (autolinks?          : :boolean)   ; https://cons.io and www.cons.io, without < >
   (footnotes?          : :boolean)   ; [^note] and [^note]: text
   (containers?         : :boolean)   ; ::: tip Title ... :::, of VuePress and Pandoc
   (front-matter?       : :boolean)   ; YAML between --- lines at the start
   (raw-html?           : :boolean)   ; HTML blocks and tags, as they are
   (heading-attributes? : :boolean)   ; # Title {#id .class}
   (definition-lists?   : :boolean)   ; Term, then : definition
   (math?               : :boolean)   ; $x$ and $$x$$
   (superscript?        : :boolean)   ; x^2^
   (subscript?          : :boolean)   ; H~2~O
   (mark?               : :boolean)   ; ==marked==
   (wiki-links?         : :boolean)   ; [[Page]] and [[Page|text]]
   (smart-punctuation?  : :boolean)   ; "quotes", -- and ---, ...
   (sections?           : :boolean)   ; a section for each heading and what follows it
   (heading-ids         :? :symbol))
  final: #t)

;;; A dialect that is base, but for the extensions given. Without base, that is CommonMark.
(def (new-md-dialect base: (base #f)
                     tables?: (tables? (void))
                     task-lists?: (task-lists? (void))
                     strikethrough?: (strikethrough? (void))
                     autolinks?: (autolinks? (void))
                     footnotes?: (footnotes? (void))
                     containers?: (containers? (void))
                     front-matter?: (front-matter? (void))
                     raw-html?: (raw-html? (void))
                     heading-attributes?: (heading-attributes? (void))
                     definition-lists?: (definition-lists? (void))
                     math?: (math? (void))
                     superscript?: (superscript? (void))
                     subscript?: (subscript? (void))
                     mark?: (mark? (void))
                     wiki-links?: (wiki-links? (void))
                     smart-punctuation?: (smart-punctuation? (void))
                     sections?: (sections? (void))
                     heading-ids: (heading-ids (void)))
  (let (base (or base commonmark))
    (def (pick value default) (if (void? value) default value))
    (make-md-dialect
     (pick tables? (md-dialect-tables? base))
     (pick task-lists? (md-dialect-task-lists? base))
     (pick strikethrough? (md-dialect-strikethrough? base))
     (pick autolinks? (md-dialect-autolinks? base))
     (pick footnotes? (md-dialect-footnotes? base))
     (pick containers? (md-dialect-containers? base))
     (pick front-matter? (md-dialect-front-matter? base))
     (pick raw-html? (md-dialect-raw-html? base))
     (pick heading-attributes? (md-dialect-heading-attributes? base))
     (pick definition-lists? (md-dialect-definition-lists? base))
     (pick math? (md-dialect-math? base))
     (pick superscript? (md-dialect-superscript? base))
     (pick subscript? (md-dialect-subscript? base))
     (pick mark? (md-dialect-mark? base))
     (pick wiki-links? (md-dialect-wiki-links? base))
     (pick smart-punctuation? (md-dialect-smart-punctuation? base))
     (pick sections? (md-dialect-sections? base))
     (pick heading-ids (md-dialect-heading-ids base)))))

;;; https://spec.commonmark.org: no extensions, and raw HTML.
(def commonmark
  (make-md-dialect #f #f #f #f #f #f #f #t #f #f #f #f #f #f #f #f #f #f))

;;; GitHub Flavored Markdown, https://github.github.com/gfm/, with the footnotes and math
;;; that github.com has as well.
(def gfm
  (new-md-dialect base: commonmark tables?: #t task-lists?: #t strikethrough?: #t
              autolinks?: #t footnotes?: #t math?: #t heading-ids: 'github))

;;; VuePress, which the documentation of Gerbil was written for: containers and front matter.
(def vuepress
  (new-md-dialect base: gfm containers?: #t front-matter?: #t))

;;; The extensions of Pandoc's markdown that are syntax.
(def pandoc
  (new-md-dialect base: commonmark tables?: #t task-lists?: #t strikethrough?: #t
              footnotes?: #t containers?: #t front-matter?: #t heading-attributes?: #t
              definition-lists?: #t math?: #t superscript?: #t subscript?: #t
              smart-punctuation?: #t heading-ids: 'pandoc))

;;; PHP Markdown Extra.
(def markdown-extra
  (new-md-dialect base: commonmark tables?: #t footnotes?: #t heading-attributes?: #t
              definition-lists?: #t heading-ids: 'github))

;;; Obsidian.
(def obsidian
  (new-md-dialect base: gfm front-matter?: #t mark?: #t wiki-links?: #t))

;;; The documentation in the Gerbil tree: VuePress, with sections for the pages.
(def gerbil-docs
  (new-md-dialect base: vuepress heading-attributes?: #t sections?: #t))
