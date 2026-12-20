(import :std/interface
        :std/test
        :gerbil/runtime/mop)
(defclass Foo (a b c))
(defclass (Bar Foo) (d last))
(defclass (Other Foo) (last))

(defmethod {last-result Foo}
  (lambda (self)
    (and (Bar? self) (Bar-last self))))

(defmethod {reset-last! Foo}
  (lambda (self)
    (when (Bar? self) (Bar-last-set! self #f))))

(defmethod {method-a Foo}
  (lambda (self)
    {self.method-b (Foo-a self) (Foo-b self)}))

(defmethod {method-b Bar}
  (lambda (self a b)
    (let (result (+ (* a (@ self c)) (* b (@ self d))))
      (set! (Bar-last self) result)
      result)))

(interface Baz
  (method-a))

(defmethod {method-a Foo} Foo::method-a interface: Baz)

(def (main)
  (check (find-method Foo::t #f 'method-a) => Foo::method-a)
  (check (find-method Bar::t #f 'method-b) => Bar::method-b)
  (check (__lookup-method-specializer Foo::method-a)
         ? procedure?)
  (check (__lookup-method-specializer Bar::method-b)
         ? procedure?)

  ;; Both a missing slot and a same-named slot on a sibling use the original method.
  (for-each
    (lambda (klass)
      (let (methods (specialize-class klass))
        (check (eq? (symbolic-table-ref methods 'last-result #f) Foo::last-result) => #t)
        (check (eq? (symbolic-table-ref methods 'reset-last! #f) Foo::reset-last!) => #t)))
    [Foo::t Other::t])

  (let (methods (specialize-class Bar::t))
    (check (eq? (symbolic-table-ref methods 'last-result #f) Foo::last-result) => #f)
    (check (eq? (symbolic-table-ref methods 'reset-last! #f) Foo::reset-last!) => #f))

  ;; Bar specializes both the inherited reader and its own method that writes last.
  (let* ((obj (Bar a: 1 b: 2 c: 3 d: 4))
         (methods (specialize-class Bar::t))
         (method-a (symbolic-table-ref methods 'method-a #f))
         (method-b (symbolic-table-ref methods 'method-b #f)))
    (check (eq? method-a Foo::method-a) => #f)
    (check (eq? method-b Bar::method-b) => #f)
    (check (method-a obj) => 11)
    (check (Bar-last obj) => 11)
    (check (Baz-method-a (Baz obj))
           => 11)
    (check ((symbolic-table-ref methods 'last-result #f) obj) => 11)
    ((symbolic-table-ref methods 'reset-last! #f) obj)
    (check (Bar-last obj) => #f)))
