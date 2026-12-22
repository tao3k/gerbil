;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; <gerbil-home>: the front page of the documentation site.
(import "base")
(export)

(def features
  '((title: "Written in Itself" text: "The Macro is the Compiler.")
    (title: "Actor Language" text: "Concurrent and Distributed to the core.")
    (title: "Objective Language"
     items: ("Integrated MetaObject Protocol"
             "Class-based Object Orientation"
             "Interfaces with Runtime Specialization"
             "Gradual Typing"))
    (title: "Systems Language"
     items: ("Integrated FFI" "Optimizing Native Compiler" "Static Binaries"))
    (title: "Modern Scheme"
     items: ("State of the Art Macro and Module System"
             "Fully exposes itself to the programmer"
             "Supports current R*RS standards and common SRFIs"))
    (title: "It speaks with a LISP" code: "(with-a 'lisp\n  (speak))")))

(def (feature plist)
  (def (get key) (cond ((memq key plist) => cadr) (else #f)))
  `(div
    (h2 class: "mb-2 border-b border-slate-200 pb-1 text-xl font-semibold text-slate-800 dark:border-slate-800 dark:text-slate-100"
        ,(get title:))
    ,(and (get text:) `(p class: "text-slate-600 dark:text-slate-400" ,(get text:)))
    ,(and (get items:)
          `(ul class: "list-disc space-y-0.5 pl-5 text-slate-600 dark:text-slate-400"
               ,(map (lambda (item) `(li ,item)) (get items:))))
    ,(and (get code:)
          `(pre class: "rounded-md bg-slate-100 px-4 py-3 font-mono text-sm text-slate-800 dark:bg-slate-900 dark:text-slate-200"
                (code ,(get code:))))))

(def community
  '(("Source" . "https://git.cons.io/mighty-gerbils/gerbil")
    ("Chat on Matrix" . "https://matrix.to/#/#gerbil-scheme_community:gitter.im")
    ("Community and contributing" . "#/guide/community")))

(def (community-link link)
  `(a href: ,(cdr link) class: "hover:text-amber-700 hover:underline dark:hover:text-amber-400"
      ,(car link)))

(def (render self)
  `(div class: "mx-auto max-w-5xl px-6 py-12"
    (section class: "flex flex-col items-center text-center"
     (div class: "relative"
      (div class: "absolute inset-4 -z-0 rounded-full bg-amber-100 blur-2xl dark:bg-amber-200/20")
      (img src: ,(asset "gerbil.svg") alt: "The Gerbil Scheme gerbil, in a wizard's hat"
           class: "relative h-64 w-auto"))
     (h1 class: "mt-6 text-5xl font-bold tracking-tight text-slate-900 dark:text-slate-50" "Gerbil Scheme")
     (p class: "mt-3 text-2xl text-slate-600 dark:text-slate-400" "A LISP for the 21st Century")
     (div class: "mt-8 flex flex-wrap justify-center gap-3"
      (a href: "#/guide"
         class: "rounded-md bg-amber-700 px-6 py-3 text-lg font-medium text-white shadow hover:bg-amber-800 dark:bg-amber-600 dark:hover:bg-amber-500"
         "Get Started →")
      (button on-click: ,(lambda (event) (element-emit self "gerbil-doc-repl"))
              class: "rounded-md border border-slate-300 px-6 py-3 text-lg font-medium text-slate-700 hover:bg-slate-100 dark:border-slate-700 dark:text-slate-200 dark:hover:bg-slate-800"
              "Try it in the REPL")))
    (section class: "mt-16 grid gap-10 border-t border-slate-200 pt-10 sm:grid-cols-2 lg:grid-cols-3 dark:border-slate-800"
     ,(map feature features))
    (nav aria-label: "community"
         class: "mt-16 flex flex-wrap justify-center gap-x-8 gap-y-2 border-t border-slate-200 pt-6 text-sm text-slate-600 dark:border-slate-800 dark:text-slate-400"
     ,(map community-link community))))

(define-element "gerbil-home"
  render: render
  connected: watch-theme!
  disconnected: unwatch-theme!)
