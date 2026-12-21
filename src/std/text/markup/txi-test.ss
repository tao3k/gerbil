;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        (only-in :std/string/misc string-concatenate)
        (only-in :std/text/parsec ParsecError?)
        (only-in ./base/ast markup-document? markup-container-children)
        ./txi)
(export txi-test)

(def (html (input : :string) values: (values : :list := [])) => :string
  (txi->html (string->txi input values: values)))

(def (fails? input)
  (with-catch ParsecError? (lambda () (string->txi input) #f)))

(def (find-block node)
  (cond
   ((txi-definition-block? node) node)
   ((markup-container? node) (ormap find-block (markup-container-children node)))
   (else #f)))

(def txi-test
  (test-suite "Texinfo"
    (test-case "inlines"
      (check (html "Call @code{(f @var{x})} with @var{x}, @b{now}.")
             => "<p>Call <code>(f x)</code> with <em>x</em>, <strong>now</strong>.</p>\n")
      (check (html "a@@b @{c@} 1@dots{}") => "<p>a@b {c} 1…</p>\n")
      (check (html "``quoted'' -- and --- isn't") => "<p>“quoted” – and — isn't</p>\n")
      (check (html "@code{--foo ``x''}") => "<p><code>--foo ``x''</code></p>\n")
      (check (html "enchant@'e, @'{e} fa@,{c}ade") => "<p>enchanté, é façade</p>\n")
      (check (html "@r{plain @i{x}}") => "<p>plain <em>x</em></p>\n")
      (check (html "@samp{a\nb}") => "<p><code>a b</code></p>\n"))
    (test-case "links"
      (check (html "@uref{https://gambitscheme.org}")
             => "<p><a href=\"https://gambitscheme.org\">https://gambitscheme.org</a></p>\n")
      (check (html "@uref{https://x.org/a@@1, the @emph{page}}")
             => "<p><a href=\"https://x.org/a@1\">the <em>page</em></a></p>\n")
      (check (html "(@pxref{String ports})") => "<p>(see <a href=\"#string-ports\">String ports</a>)</p>\n")
      (check (html "@ref{x,,@code{(f, @var{y})}}") => "<p><a href=\"#x\"><code>(f, y)</code></a></p>\n")
      (check (html "@anchor{Here}text") => "<p><span id=\"here\"></span>text</p>\n"))
    (test-case "paragraphs, comments and the index"
      (check (html "one\ntwo\n\nthree") => "<p>one\ntwo</p>\n<p>three</p>\n")
      (check (html "one\n@cindex x\n@c a comment\ntwo") => "<p>one\ntwo</p>\n")
      (check (html "@opindex -v\ntext") => "<p>text</p>\n")
      (check (html "a\n@page\n\nb\n@bye\nafter the end") => "<p>a</p>\n<p>b</p>\n"))
    (test-case "headings, with the id of the node"
      (check (html "@node Object ports, Next, , Up\n@section Object-ports\ntext")
             => "<section id=\"object-ports\">\n<h2>Object-ports</h2>\n<p>text</p>\n</section>\n")
      (check (html "@chapter A @code{b}") => "<section id=\"a-b\">\n<h1>A <code>b</code></h1>\n</section>\n"))
    (test-case "examples"
      (check (html "@smallexample\n> @b{(f \"@{\")}\n  #(1 @dots{})\n\nx\n@end smallexample")
             => "<pre><code>&gt; (f \"{\")\n  #(1 …)\n\nx\n</code></pre>\n")
      (check (html "@lisp\n(f)\n@end lisp") => "<pre><code class=\"language-lisp\">(f)\n</code></pre>\n")
      (check (html "@example\n@group\na\n@end group\n@end example") => "<pre><code>a\n</code></pre>\n")
      (check (html "@example\na\n@exdent foo @var{b}\nc\n@end example") => "<pre><code>a\nfoo b\nc\n</code></pre>\n")
      (check (html "@verbatim\n@b{x}\n@end verbatim") => "<pre><code>@b{x}\n</code></pre>\n"))
    (test-case "lists and tables"
      (check (html "@itemize @bullet{}\n@item\na\n\n@item b\n@end itemize")
             => "<ul>\n<li>\n<p>a</p>\n</li>\n<li>\n<p>b</p>\n</li>\n</ul>\n")
      (check (html "@enumerate 3\n@item a\n@end enumerate") => "<ol start=\"3\">\n<li>\n<p>a</p>\n</li>\n</ol>\n")
      (check (html "@table @code\n@item x\n@itemx y\ntext\n@end table")
             => "<dl>\n<dt><code>x</code></dt>\n<dt><code>y</code></dt>\n<dd>\n<p>text</p>\n</dd>\n</dl>\n")
      (check (html "@multitable @columnfractions .5 .5\n@item a   @tab b\n@item @code{c}\n@tab d\n@end multitable")
             => "<table>\n<tr>\n<td>a</td>\n<td>b</td>\n</tr>\n<tr>\n<td><code>c</code></td>\n<td>d</td>\n</tr>\n</table>\n"))
    (test-case "definitions"
      (def text "@deffn procedure f @var{x} @r{[}@var{y}@r{]}\n@deffnx {special form} g@@\n@cindex f\nSee.\n@end deffn")
      (def block (find-block (string->txi text)))
      (def lines (txi-definition-block-lines block))
      (check (map txi-definition-line-name lines) => '("f" "g@"))
      (check (map txi-definition-line-category lines) => '("procedure" "special form"))
      (check (map (lambda (line) (length (txi-definition-line-arguments line))) lines) => '(4 0))
      (check (length (txi-definition-block-body block)) => 1)
      (check (html text)
             => (string-append "<dl>\n<dt id=\"f\"><strong>f</strong> <em>x</em> [<em>y</em>]</dt>\n"
                               "<dt id=\"g@\"><strong>g@</strong></dt>\n<dd>\n<p>See.</p>\n</dd>\n</dl>\n"))
      (check (txi-definition-line-category
              (car (txi-definition-block-lines (find-block (string->txi "@defun f\n@end defun")))))
             => "Function"))
    (test-case "macros and values"
      (check (html "@macro m{a, b}\n@b{\\b\\} \\a\\\n@end macro\n\n@m{x, @code{y}}!")
             => "<p><strong><code>y</code></strong> x!</p>\n" )
      (check (html "@set V 1.0\n@value{V}") => "<p>1.0</p>\n")
      (check (html "@value{V}" values: '(("V" . "2"))) => "<p>2</p>\n"))
    (test-case "conditionals"
      (def text "@ifset feature\nShown\n@end ifset\n@ifclear feature\nHidden\n@end ifclear")
      (check (html (string-append "@set feature enabled\n" text)) => "<p>Shown</p>\n")
      (check (html (string-append "@set feature\n" text)) => "<p>Shown</p>\n")
      (check (html text) => "<p>Hidden</p>\n")
      (check (html text values: '(("feature" . "1"))) => "<p>Shown</p>\n")
      (check (html (string-append "@set feature 1\n@clear feature\n" text)) => "<p>Hidden</p>\n")
      (check (html (string-append "@clear feature\n" text) values: '(("feature" . "1"))) => "<p>Hidden</p>\n")
      (check (fails? "@set V 1\n@clear V\n@value{V}") => #t)
      (check (html "@ifset a\n@ifset b\nx\n@end ifset\ny\n@end ifset\nz") => "<p>z</p>\n")
      (check (html "@set a\n@ifset a\n@ifclear b\nx\n@end ifclear\n@end ifset") => "<p>x</p>\n")
      ;; in a paragraph, a list and an example
      (check (html "a\n@set V 1\n@value{V}") => "<p>a\n1</p>\n")
      (check (html "@itemize\n@set V 1\n@item @value{V}\n@end itemize") => "<ul>\n<li>\n<p>1</p>\n</li>\n</ul>\n")
      (check (html "@set V 1\n@example\n@set V 2\n@value{V}\n@end example") => "<pre><code>2\n</code></pre>\n")
      (check (fails? "@ifcommandnotdefined foo\nx\n@end ifcommandnotdefined") => #t))
    (test-case "more lines and pieces than a call can have arguments"
      (def (repeat n text) (string-concatenate (make-list n text)))
      (def lines (repeat 18000 "line\n"))
      (check (html (string-append "@verbatim\n" lines "@end verbatim"))
             => (string-append "<pre><code>" lines "</code></pre>\n"))
      (check (html (string-append "@example\n" lines "@end example"))
             => (string-append "<pre><code>" lines "</code></pre>\n"))
      (check (html (repeat 18000 "a@@")) => (string-append "<p>" (repeat 18000 "a@") "</p>\n"))
      (check (html (string-append "@macro m{a}\n" (repeat 9000 "\\a\\.") "\n@end macro\n@m{x}"))
             => (string-append "<p>" (repeat 9000 "x.") "</p>\n"))
      (check (txi-definition-line-name
              (car (txi-definition-block-lines
                    (find-block (string->txi (string-append "@defun " (repeat 9000 "f@@") "\n@end defun"))))))
             => (repeat 9000 "f@")))
    (test-case "what is only for print or Info is left out"
      (check (html "\\input texinfo\n@settitle T\n@iftex\n@foo\n@end iftex\n@menu\n* a::\n@end menu\n@ifnottex\nweb\n@end ifnottex")
             => "<p>web</p>\n")
      (check (txi-document-title (string->txi "@settitle A title\n")) => "A title"))
    (test-case "mistakes are errors"
      (check (fails? "@foo{x}") => #t)
      (check (fails? "@code{x") => #t)
      (check (fails? "@itemize\n@item x\n") => #t)
      (check (fails? "@example\nx\n@end examples") => #t)
      (check (fails? "@quotation\nx\n@end quotations") => #t)
      (check (fails? "@example\n@group\nx\n@end groups\n@end example") => #t)
      (check (fails? "@value{none}") => #t)
      (check (fails? "x } y") => #t))))
