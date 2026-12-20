;;; Nominal declarations cross a compiled module boundary.
(import :std/test :std/io/tempfile)
(export nominal-template-test)

(def nominal-template-test
  (test-suite "nominal templates"
    (test-case "instantiate a compiled template in the client's namespace"
      (call-with-temporary-directory "templates"
        (lambda (dir)
          (def (write-module name forms)
            (call-with-output-file (path-expand name dir)
              (lambda (port)
                (display "package: test\n" port)
                (for-each (lambda (form) (write form port) (newline port)) forms))))
          (def (run program . args)
            (let (process (open-process
                           [path: program arguments: args
                            stdout-redirection: #f stderr-redirection: #f]))
              (unwind-protect
                (unless (zero? (process-status process))
                  (error "template test subprocess failed" program args))
                (close-port process))))
          (write-module "templates.ss"
            '((export Entry Entry::template::t Entry::template? Entry::instance? Named View View::template? Bundle Origin First make-First First? RemoteView RemoteView? RemoteView-next RemoteView-copy
                      Labeled NamedBatch Lookup SymbolLookup entry-value entry-at optional-value optional-echo set-value! set-typed-value! set-count! rename!
                      view-value copy-view new-view echo-view lookup-value typed-echo
                      fresh-entry fresh-view fresh-name DefaultName? Fallback Fallback-choose &Fallback-choose __Fallback-choose
                      Fallback-guarded &Fallback-guarded
                      make-Stamp Stamp::t Stamped::template::t Stamp-mark Stamp-mark-set!
                      SignedStamp make-SignedStamp SignedStamp-mark)
              (def (valid? x) (and (fixnum? x) (positive? x)))
              (defalias typed-as :)
              (deftemplate {T} Entry (struct () ((value : T) (count :~ valid?))))
              (deftemplate {T} Named (class () ((name : T))))
              (deftemplate {T} Bundle
                (struct () ((entry : (Entry T))
                            (optional : (Maybe (Entry T)))
                            (entries : (List (Entry T))))))
              (deftemplate {A} Labeled (struct ((Entry A)) (label)))
              (deftemplate {A} NamedBatch (class ((Named (List A))) (size)))
              (interface Origin (origin) => :symbol (label) => :symbol)
              (interface Fallback
                (choose {D} (value : D)) => D
                (guarded {D} (value :~ valid? : D)) => D)
              (deftemplate {K V} Lookup
                (interface ()
                  (fetch (key : K) (default : V)) => V
                  (fallback {D} (key : K) (default : D)) => (U V D)))
              (deftemplate {A} SymbolLookup
                (interface (Origin (Lookup :symbol A)) (size) => :fixnum))
              (deftemplate {T} View
                (interface (Origin)
                  (get) => T
                  (echo (value typed-as T)) => T
                  (named (value : T)) => T
                  (raw (value : T)) => T
                  (copy) => :t
                  (new) => :t
                  (next (other : (View T))) => (Maybe (View T))))
              (deftemplate {T} Stamped (struct () (mark) constructor: :init!))
              (defmethod {:init! Stamped::template}
                (lambda (self mark) (set! self.mark mark)))
              (definstance Stamp (Stamped :symbol))
              (definstance SignedStamp (Stamped :symbol))
              (definstance First (Entry :symbol))
              (definstance RemoteView (View :symbol))
              (definstance DefaultName (Named :symbol))
              (def {T :> Result : (Named T) := DefaultName}
                (fresh-name (name : T))
                => Result
                (Result name: name))
              (def {T :> Result : (Entry T) := First}
                (fresh-entry (value : T) count: (count 1))
                => Result
                (Result value count))
              (def {:> Result : (View :symbol) := RemoteView}
                (fresh-view source)
                => Result
                (Result source))
              (def {T} (entry-value (entry : (Entry T)))
                => T
                entry.value)
              (def {T} (entry-at (entry : (Entry T))
                                 (index :~ (in-range? 0 entry.count) :- :fixnum))
                => T
                entry.value)
              (def {T} (optional-value (entry :? (Entry T)) (value : T))
                => T value)
              (def {T} (optional-echo (view :? (View T)) (get : (Fn () T)))
                => T (get))
              (def {T} (set-value! (entry : (Entry T)) value) (set! entry.value value))
              (def {T} (set-typed-value! (entry : (Entry T)) (value : T)) (set! entry.value value))
              (def {T} (set-count! (entry : (Entry T)) value) (set! entry.count value))
              (def {T} (rename! (obj : (Named T)) name) (set! obj.name name))
              (def {T} (view-value (view : (View T)))
                => T
                (view.get))
              (def {T} (echo-view (view : (View T)) value)
                => T
                (view.echo value))
              (def {T} (typed-echo (view : (View T)) (value : T))
                => T
                (view.echo value))
              (def {V} (lookup-value (table : (SymbolLookup V)) key default)
                => V
                (table.fetch key default))
              (def {T} (copy-view (view : (View T)))
                => (:- (View T))
                (cast-to view (view.copy)))
              (def {T} (new-view (view : (View T)))
                => (:- (View T))
                (cast-to view (view.new)))))
          (run "gxc" "-O" "-d" dir (path-expand "templates.ss" dir))
          (delete-file (path-expand "templates.ss" dir))
          (write-module "stamp-method.ss"
            '((import :test/templates)
              (export (rename: make-SignedStamp make-signed-stamp))
              (defmethod {:init! SignedStamp}
                (lambda (self) (set! self.mark 'signed)))))
          (run "gxi" "-e" "(import :gerbil/compiler :gerbil/expander)"
               "-e" (object->string `(add-load-path! ,dir))
               "-e" (object->string `(compile-module ,(path-expand "stamp-method.ss" dir)
                                       '(optimize: #t output-dir: ,dir))))
          (delete-file (path-expand "stamp-method.ss" dir))
          (write-module "client.ss"
            '((import :test/stamp-method (rename-in :test/templates (Entry Item) (fresh-name construct-name))
                      (only-in :gerbil/runtime/mop class-precedence-list class-type-initializer)
                      (only-in :gerbil/runtime/error contract-violation-error?))
              (export exercise make-Second dynamic-echo dynamic-fetch generic-echo generic-fetch unchecked-caller
                      make-LabeledCount LabeledCount-value make-Child set-value! set-typed-value! set-count! checked-name)
              (def (valid? _) #f)
              (deftype T :string)
              (definstance Second (Item :symbol))
              (definstance ThunkEntry (Item (Fn () :t)))
              (def (store-thunk! (entry : ThunkEntry) (thunk : (Fn () :t)))
                (set-typed-value! entry thunk))
              (def (store-unknown! (entry : ThunkEntry) value)
                (set-typed-value! entry value))
              (definstance Inbox (Bundle :symbol))
              (definstance Archive (Bundle :symbol))
              (definstance TextName (Named T))
              (def (checked-name value) (:> TextName (construct-name value)))
              (def default-entry fresh-entry
                : (Fn (:symbol count: (optional: :t)) First))
              (definstance LabeledCount (Labeled :fixnum))
              (definstance Strings (NamedBatch T))
              (definstance Counts (SymbolLookup :fixnum))
              (definstance SymbolView (View :symbol))
              (defstruct (Child Second) ())
              (interface Label (label) => :symbol)
              (defmethod {order Second}
                (lambda (self) (cons 'second (call-next-method Second::t self 'order))))
              (defclass Padding (extra))
              (defclass (Padded Padding TextName) ())
              (interface (Extended SymbolView))
              (defstruct Source ())
              (defmethod {fetch Source} (lambda (_ key default) default) interface: Lookup)
              (defmethod {fallback Source} (lambda (_ key default) default) interface: Lookup)
              (defmethod {size Source} (lambda (_) 1) interface: SymbolLookup)
              (def (dynamic-fetch key default) (Counts-fetch (make-Source) key default))
              (defmethod {origin Source} (lambda (_) 'origin) interface: Origin)
              (defmethod {label Source} (lambda (_) 'origin) interface: Origin)
              (defmethod {label Source} (lambda (_) 'family) interface: View)
              (defmethod {echo Source} (lambda (_ x) x) interface: View)
              (def {A} (retain _ (value : A)) => A value)
              (def (checked-choice obj)
                => :symbol
                (Fallback-choose obj 'ok))
              (def (unchecked-choice obj)
                => :fixnum
                (&Fallback-choose obj (fx+ 1 2)))
              (def (direct-choice obj)
                => :string
                (__Fallback-choose obj "ok"))
              (defmethod {choose Source} retain interface: Fallback)
              (defmethod {guarded Source} (lambda (_ value) value) interface: Fallback)
              (defmethod {named Source} retain interface: View)
              (def (raw-retain _ value) value)
              (defmethod {raw Source} (:- raw-retain (Fn {A} (:t A) A)) interface: View)
              (defmethod {echo Source} (lambda (_ (x : :symbol)) 'override) interface: RemoteView)
              (defmethod {get Source} (lambda (_) 'ok) interface: RemoteView)
              (defmethod {copy Source} (lambda (_) (make-Source)) interface: View)
              (defmethod {new Source} (lambda (_) (make-Source)) interface: View)
              (defmethod {next Source} (lambda (_ (x : RemoteView)) x) interface: RemoteView)
              (defmethod {get Source} (lambda (_) 'ok) interface: SymbolView)
              (defmethod {next Source} (lambda (_ (x : SymbolView)) x) interface: SymbolView)
              (def (dynamic-echo value) (SymbolView-echo (make-Source) value))
              (def (generic-echo value) (echo-view (RemoteView (make-Source)) value))
              (def (unchecked-caller value)
                ;; Obtain the public entry as a value, bypassing call-site lifting.
                ((car [typed-echo]) (SymbolView (make-Source)) value))
              (def (generic-fetch key value) (lookup-value (Counts (make-Source)) key value))
              (def (read-symbol (view : SymbolView))
                => :symbol
                (view-value view))
              (def (stamp mark) (make-Stamp mark))
              (def (dynamic-stamp klass mark) (make-instance klass mark))
              (def (exercise optimized?)
                (let* ((e (make-Second 'ok 1))
                       (source (make-Source))
                       (view (SymbolView source))
                       (remote (RemoteView source))
                       (family Entry::template::t))
                  (def child (make-Child 'child 1))
                  (def order (class-precedence-list Child::t))
                  (bind-method! family 'order (lambda (_) '(family)))
                  (seal-class! Child::t)
                  (and (let ((supply (car [optional-value]))
                             (echo (car [optional-echo])))
                         (and (eq? (supply #f 42) 42)
                              (eq? (supply e 'ok) 'ok)
                              (with-catch contract-violation-error? (lambda () (supply e 42) #f))
                              (with-catch contract-violation-error? (lambda () (supply source 42) #f))
                              (eq? (echo #f (lambda () 42)) 42)
                              (eq? (echo view (lambda () 'ok)) 'ok)
                              (with-catch contract-violation-error? (lambda () (echo view (lambda () 42)) #f))
                              (with-catch contract-violation-error? (lambda () (echo source (lambda () 42)) #f))))
                       (eq? (SignedStamp-mark (make-signed-stamp)) 'signed)
                       (eq? (Stamp-mark (stamp 'shared)) 'shared)
                       (eq? (Stamp-mark (dynamic-stamp Stamp::t 'shared)) 'shared)
                       (let ((inherited (class-type-initializer Stamp::t))
                             (parent (lambda (self _) (Stamp-mark-set! self 'parent)))
                             (local (lambda (self _) (Stamp-mark-set! self 'local))))
                         (and (procedure? inherited)
                              (begin
                                (bind-method! Stamped::template::t 'unrelated void)
                                (eq? inherited (class-type-initializer Stamp::t)))
                              (begin
                                (bind-method! Stamped::template::t ':init! parent #t)
                                (and (eq? parent (class-type-initializer Stamped::template::t))
                                     (not (class-type-initializer Stamp::t))
                                     (eq? (Stamp-mark (dynamic-stamp Stamp::t 'shared)) 'parent)))
                              (begin
                                (bind-method! Stamp::t ':init! local)
                                (and (eq? local (class-type-initializer Stamp::t))
                                     (eq? (Stamp-mark (dynamic-stamp Stamp::t 'shared)) 'local)
                                     (or (not optimized?) (eq? (Stamp-mark (stamp 'shared)) 'shared))))))
                       (eq? (car order) Child::t)
                       (eq? (cadr order) Second::t)
                       (eq? (caddr order) family)
                       (equal? {child.order} '(second family))
                       (not (is-Label? child))
                       (begin
                         (bind-method! family 'test/client::Label::label (lambda (_) 'first) #t)
                         (eq? (Label-label child) 'first))
                       (begin
                         (bind-method! family 'test/client::Label::label (lambda (_) 'second) #t)
                         (eq? (Label-label child) 'second))
                       (begin
                         (bind-method! Second::t 'test/client::Label::label (lambda (_) 'concrete) #t)
                         (eq? (Label-label child) 'concrete))
                       (Second? e) (not (First? e))
                       (Entry::template? e) (Entry::instance? child)
                       (View::template? view) (View::template? remote)
                       (not (View::template? source))
                       (let* ((item (:> Inbox::entry (fresh-entry 'mail)))
                              (other (:> Archive::entry (fresh-entry 'archive)))
                              (optional (:> Inbox::optional (fresh-entry 'optional)))
                              (listed (:> Inbox::entries (fresh-entry 'listed)))
                              (inbox (Inbox item #f [listed])))
                         (Inbox-optional-set! inbox optional)
                         (and (Entry::template? other)
                              (eq? (Inbox-entry inbox) item)
                              (eq? (Inbox-optional inbox) optional)
                              (eq? (car (Inbox-entries inbox)) listed)
                              (with-catch contract-violation-error?
                                (lambda () ((car [Inbox-entries-set!]) inbox [other]) #f))
                              (not (Inbox::entry? other))
                              (with-catch contract-violation-error?
                                (lambda () ((car [Inbox-entry-set!]) inbox other) #f))))
                       (Entry::template? (make-First 'ok 1))
                       (Entry::template? (make-Child 'ok 1))
                       (Entry::template? (make-LabeledCount 7 1 'x))
                       (not (First? (make-LabeledCount 7 1 'x)))
                       (eqv? (LabeledCount-value (make-LabeledCount 7 1 'x)) 7)
                       (equal? (Strings-name (Strings name: ["a"] size: 1)) ["a"])
                       (eqv? (dynamic-fetch 'key 42) 42)
                       (eqv? (Counts-size source) 1)
                       (eq? (Counts-origin source) 'origin)
                       (not (Entry::template? 42))
                       (not (View::template? (Extended (make-Source))))
                       (eq? (Second-value e) 'ok)
                       (eq? (entry-value e) 'ok)
                       (eq? (entry-at e 0) 'ok)
                       (with-catch contract-violation-error?
                         (lambda () ((car [entry-at]) e 1) #f))
                       (let (child (make-Child 'before 1))
                         (set-value! child 'after)
                         (eq? (Child-value child) 'after))
                       (let (entry (make-LabeledCount 7 1 'label))
                         (set-value! entry 8)
                         (= (LabeledCount-value entry) 8))
                       (let (obj (Padded name: "before" extra: 'keep))
                         (rename! obj "after")
                         (and (equal? (Padded-name obj) "after") (eq? (Padded-extra obj) 'keep)))
                       (First? (apply default-entry ['default]))
                       (DefaultName? (construct-name 'default))
                       (let (text (:> TextName (construct-name "selected")))
                         (and (TextName? text) (equal? text.name "selected")))
                       (Second? (:> Second (fresh-entry 'selected count: 2)))
                       (RemoteView? (fresh-view source))
                       (SymbolView? (:> SymbolView (fresh-view source)))
                       (eq? (entry-value (make-First 'first 1)) 'first)
                       (eq? (read-symbol view) 'ok)
                       (eq? (echo-view view 'hello) 'hello)
                       (eq? (typed-echo view 'typed) 'typed)
                       (eq? (generic-echo 'hello) 'override)
                       (eqv? (generic-fetch 'key 42) 42)
                       (let (wrapper (Fallback source))
                         (and (eq? (checked-choice source) 'ok)
                              (= (unchecked-choice wrapper) 3)
                              (equal? (direct-choice wrapper) "ok")
                              (= ((car [&Fallback-choose]) wrapper 17) 17)
                              (= (Fallback-guarded wrapper 1) 1)
                              (= (&Fallback-guarded wrapper -1) -1)
                              (with-catch contract-violation-error?
                                (lambda () (Fallback-guarded wrapper -1) #f))))
                       (eq? (source.Fallback::choose 'symbol) 'symbol)
                       (equal? (source.Fallback::choose "text") "text")
                       (equal? (Counts-fallback source 'missing "none") "none")
                       (eq? (Counts-fallback source 'missing #f) #f)
                       (SymbolView? (copy-view view))
                       (RemoteView? (copy-view remote))
                       (RemoteView? (new-view remote))
                       (SymbolView? (new-view view))
                       (equal? (TextName-name (TextName name: "ok")) "ok")
                       (eq? (SymbolView-get view) 'ok)
                       (eq? (SymbolView-origin view) 'origin)
                       (eq? (SymbolView-label view) 'family)
                       (eq? (Extended-label (Extended source)) 'family)
                       (eq? (SymbolView-echo view 'hello) 'hello)
                       (eq? (SymbolView-named view 'named) 'named)
                       (eq? (SymbolView-raw view 'raw) 'raw)
                       (eq? (Extended-echo (Extended source) 'also-inherited) 'also-inherited)
                       (eq? (remote.echo 'hello) 'override)
                       (Source? (SymbolView-copy view))
                       (eq? view (SymbolView-next view view))
                       (eq? remote (RemoteView-next remote remote))
                       (Source? (RemoteView-copy remote)))))))
          (def (reject-method name definition diagnostic optimize?)
            (write-module name
              `((import :test/templates)
                (defstruct Bad ())
                (def (wrong _ x) => :fixnum 42)
                ,definition))
            (run "gxi" "-e" "(import :gerbil/compiler (only-in :gerbil/expander/ast syntax-error? SyntaxError-message))"
                 "-e" (object->string `(add-load-path! ,dir))
                 "-e" (object->string
                       `(unless
                          (with-catch
                           (lambda (e)
                             (if (and (syntax-error? e) (equal? (SyntaxError-message e) ,diagnostic))
                               #t (raise e)))
                           (lambda ()
                             (compile-module ,(path-expand name dir)
                               '(optimize: ,optimize? output-dir: ,dir))
                             #f))
                          (exit 1)))))
          (for-each (lambda (optimize?)
                      (reject-method "nullable-concrete.ss"
                        '(def (bad x) (: x (Maybe (Entry :fixnum))))
                        "cannot verify procedure return type; no type information" optimize?)
                      (reject-method "nullable-witness.ss"
                        '(def (bad (entry :? First) x) => :symbol (optional-value entry x))
                        "cannot verify procedure return type; unspecific type" optimize?)
                      (reject-method "abstract-allocation.ss"
                        '(def (bad) (new-instance Entry::template::t))
                        "cannot instantiate abstract class" optimize?)
                      (reject-method "abstract-construction.ss"
                        '(def (bad) (make-instance Entry::template::t 'x 1))
                        "cannot instantiate abstract class" optimize?)
                      (reject-method "abstract-apply.ss"
                        '(def (bad args) (apply make-instance Entry::template::t args))
                        "cannot instantiate abstract class" optimize?)
                      (reject-method "bad-default.ss"
                        '(def {T :> R : (Entry T) := RemoteView} (make-bad x) => R (R x 1))
                        "Selected instance does not match the template constraint" optimize?)
                      (reject-method "bad-argument.ss"
                        '(begin (definstance Numbers (View :fixnum))
                                (def (bad x) (:> Numbers (fresh-view x))))
                        "Selected instance does not match the template constraint" optimize?)
                      (reject-method "bad-body.ss"
                        '(def {T :> R : (Entry T) := First} (make-bad) => R 42)
                        "procedure return type does not match signature" optimize?)
                      (reject-method "bad-default-signature.ss"
                        '(def wrong-entry fresh-entry : (Fn (:string count: (optional: :t)) First))
                        "Incompatible procedure cast" optimize?)
                      (reject-method "bad-selection.ss" '(def (bad x) (:> RemoteView (fresh-entry x)))
                                     "Selected instance does not match the template constraint" optimize?)
                      (reject-method "bad-inline.ss" '(defmethod {echo Bad} (lambda (_ x) 42) interface: View)
                                     "procedure return type does not match signature" optimize?)
                      (reject-method "bad-procedure.ss" '(defmethod {echo Bad} wrong interface: View)
                                     "Procedure does not satisfy the interface method declaration" optimize?)
                      (reject-method "bad-inherited.ss"
                                     '(defmethod {fetch Bad} (lambda (_ key default) key) interface: SymbolLookup)
                                     "procedure return type does not match signature" optimize?)
                      (reject-method "bad-local-parameter.ss"
                        '(defmethod {fallback Bad} (lambda (_ key default) key) interface: Lookup)
                        "procedure return type does not match signature" optimize?)
                      (reject-method "bad-named-local-parameter.ss"
                        '(defmethod {choose Bad} wrong interface: Fallback)
                        "Procedure does not satisfy the interface method declaration" optimize?))
                    '(#f #t))
          (def (check-generated-code forms optimize?)
            (def (count-calls op expr)
              (if (or (not (pair? expr)) (eq? (car expr) 'quote))
                0
                (+ (if (eq? (car expr) op) 1 0)
                   (count-calls op (car expr)) (count-calls op (cdr expr)))))
            (let (defs (cdr (find (lambda (form) (and (pair? form) (eq? (car form) 'begin))) forms)))
              (def (definition name)
                (find (lambda (form)
                        (and (pair? form) (eq? (car form) 'define) (eq? (cadr form) name)))
                      defs))
              (when optimize?
                (let ((known (definition 'test/client#__store-thunk!))
                      (unknown (definition 'test/client#__store-unknown!)))
                  (check (and known (zero? (count-calls 'method-ref known))) => #t)
                  (check (and unknown (positive? (count-calls 'method-ref unknown))) => #t)))
              (for-each
               (lambda (name)
                 (let (body (definition name))
                   (check (count-calls '##unchecked-structure-ref body) => 2)
                   (check (count-calls 'test/templates#__Fallback-choose body) => 0)))
               '(test/client#checked-choice test/client#unchecked-choice test/client#direct-choice))))
          (for-each
           (lambda (optimize?)
             (run "gxi" "-e" "(import :gerbil/compiler :gerbil/expander)"
                  "-e" (object->string `(add-load-path! ,dir))
                  "-e" (object->string `(compile-module ,(path-expand "client.ss" dir)
                                          '(optimize: ,optimize? output-dir: ,dir keep-scm: #t))))
             (check-generated-code (call-with-input-file (path-expand "test/client~0.scm" dir) read-all) optimize?)
             (run "gxi" "-e" (object->string `(add-load-path! ,dir))
                  "-e" "(import :test/client)"
                  "-e" (object->string `(unless (exercise ,optimize?) (exit 1)))))
           '(#f #t))
          (run "gxi" "-e" (object->string `(add-load-path! ,dir))
               "-e" "(import :test/client (only-in :gerbil/runtime/error contract-violation-error?))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (checked-name 42) #f)) (exit 1))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (set-value! (make-Child 'ok 1) 42) #f)) (exit 1))"
               "-e" "(let (e (make-LabeledCount 7 1 'x)) ((car [set-typed-value!]) e 8) (unless (and (= (LabeledCount-value e) 8) (with-catch contract-violation-error? (lambda () ((car [set-typed-value!]) e 'bad) #f))) (exit 1)))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () ((car [set-typed-value!]) (make-Child 'ok 1) 42) #f)) (exit 1))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (set-count! (make-Child 'ok 1) -1) #f)) (exit 1))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (unchecked-caller 42) #f)) (exit 1))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (generic-echo 42) #f)) (exit 1))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (generic-fetch 42 1) #f)) (exit 1))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (generic-fetch 'key 'bad) #f)) (exit 1))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (dynamic-echo 42) #f)) (exit 1))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (dynamic-fetch 1 42) #f)) (exit 1))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (dynamic-fetch 'key 'bad) #f)) (exit 1))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (make-LabeledCount 'bad 1 'x) #f)) (exit 1))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (make-Second 42 1) #f)) (exit 1))"
               "-e" "(unless (with-catch contract-violation-error? (lambda () (make-Second 'ok -1) #f)) (exit 1))")
          dir)))))
