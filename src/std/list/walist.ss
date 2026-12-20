;;; -*- Gerbil -*-
;;; © vyzo, fare
;;; wrapped associative lists
(import :std/error
        :std/interface)
(export
  WrappedAList WrappedAList?
  PureAList PureAList?
  MutAList MutAList?
  WAList WAListq WAListv MutWAList MutWAListq MutWAListv
  WAList? WAListq? WAListv? MutWAList? MutWAListq? MutWAListv?
  __walist
  __walistq
  __walistv
  __walist!
  __walistq!
  __walistv!
  walist
  walistq
  walistv
  walist!
  walistq!
  walistv!
  (rename: ConcreteAList-alist walist->list)
  wanull
  wanullq
  wanullv
  wanull!
  wanullq!
  wanullv!
  wanull?
  wacollect
  wacollectq
  wacollectv
  wacollect!
  wacollectq!
  wacollectv!
  wacons
  wacons!
  wassoc
  wakey?
  waref
  waget
  wagetf
  waput
  waput!
  waremove
  waremove!)

(defstruct WrappedAList ()
  transparent: #t)

(defstruct (ConcreteAList WrappedAList)
  ((alist :- (AList :t :t)))
  transparent: #t)

(defstruct (PureAList ConcreteAList) ()
  transparent: #t)
(defstruct (MutAList ConcreteAList) ()
  transparent: #t)

(defstruct (WAList PureAList) ()
  transparent: #t
  final: #t)
(defstruct (WAListq PureAList) ()
  transparent: #t
  final: #t)
(defstruct (WAListv PureAList) ()
  transparent: #t
  final: #t)

(defstruct (MutWAList MutAList) ()
  transparent: #t
  final: #t)
(defstruct (MutWAListq MutAList) ()
  transparent: #t
  final: #t)
(defstruct (MutWAListv MutAList) ()
  transparent: #t
  final: #t)

;; alist ops interface
(interface AListOps
  (wrap) => :procedure
  (test) => :procedure
  (assoc k) => (Maybe :pair)
  (assf (f : :procedure)) => (Maybe :pair)
  )

(interface PureAListOps
  (cons k v) => PureAList)

(interface MutAListOps
  (cons! k v) => :void)

(defcall-interface-method AListOps wrap
  (__wa-wrap obj)
  :- :procedure)

(defcall-interface-method AListOps test
  (__wa-test obj)
  :- :procedure)

(defcall-interface-method AListOps assoc
  (__wa-assoc obj k))

(defcall-interface-method AListOps assf
  (__wa-assf obj proc))

(defcall-interface-method PureAListOps cons
  (__wa-cons obj k v)
  :- PureAList)

(defcall-interface-method MutAListOps cons!
  (__wa-cons! obj k v)
  :- :void)

;; The checked entry validates the spine and entries in a single traversal.
(defrule (deflist proc klass)
  (def (proc (lst : (AList :t :t)))
    => klass
    (klass lst)))

(deflist walist   WAList)
(deflist walistq  WAListq)
(deflist walistv  WAListv)
(deflist walist!  MutWAList)
(deflist walistq! MutWAListq)
(deflist walistv! MutWAListv)

(defrule (defcollect macro wrap)
  (defrule (macro arg (... ...))
    (wrap (collect-alist arg (... ...)))))

(defrules collect-alist ()
  ((_) [])
  ((_ k v . rest)
   (cons (cons k v) (collect-alist . rest)))
  (_ (syntax-error "not a key value list")))

(defcollect wacollect   __walist)
(defcollect wacollectq  __walistq)
(defcollect wacollectv  __walistv)
(defcollect wacollect!  __walist!)
(defcollect wacollectq! __walistq!)
(defcollect wacollectv! __walistv!)

;; null constructors
(def ___wanull  (__walist  []))
(def ___wanullq (__walistq []))
(def ___wanullv (__walistv []))

(def (wanull)  => WAList  ___wanull)
(def (wanullq) => WAListq ___wanullq)
(def (wanullv) => WAListv ___wanullv)

(def (wanull!)  => MutWAList  (__walist!  []))
(def (wanullq!) => MutWAListq (__walistq! []))
(def (wanullv!) => MutWAListv (__walistv! []))

;; predicates
(def (wanull? obj)
  (and (ConcreteAList? obj)
       (null? (ConcreteAList-alist obj))))

;; extension constructors
(defrule (@undefined-method where method)
  (lambda args (raise-unsupported-method where method args: args)))

(def (wacons (wa : PureAList) k v)
  => PureAList
  (__wa-cons wa k v))

(def (wacons! (wa : MutAList) k v)
  => MutAList
  (__wa-cons! wa k v)
  wa)

(def (wassoc (wa : WrappedAList) k)
  => (Maybe :pair)
  (__wa-assoc wa k))

(def (wassf (wa   : WrappedAList)
            (proc : :procedure))
  => (Maybe :pair)
  (__wa-assf wa proc))

(def (wakey? (w : ConcreteAList) k) => :boolean
  (if (wassoc w k) #t #f))

(def (waref (w : ConcreteAList) k default)
  (cond
   ((wassoc w k) => ##cdr)
   (else default)))

(def (waget (w : ConcreteAList) k)
  (waref w k #f))

(def (wagetf (w : ConcreteAList) (proc : :procedure) (default #f))
  (cond
   ((wassf w proc) => ##cdr)
   (else default)))

(def (waput (w : PureAList) k v) => PureAList
  (: (let* ((op-test (__wa-test w))
            (testf
             (lambda ((p :- :pair) k)
               (op-test (car p) k)))
            (wrapf (__wa-wrap w)))
       (wrapf
        (let/cc return
          (let loop ((rest w.alist))
            (match rest
              ([hd . rest]
               (if (testf hd k)
                 (cons (cons k v) rest)
                 (cons hd (loop rest))))
              (else
               (return (cons (cons k v) w.alist))))))))
     PureAList))

(def (waput! (w : MutAList) k v) => MutAList
  (let* ((op-test (__wa-test w))
         (testf
          (lambda ((p :- :pair) k)
            (op-test (car p) k))))
    (let (front w.alist)
      (if (pair? front)
        (if (testf (car front) k)
          (set! (cdr (car front)) v)
          (let loop ((rest (cdr front)) (prev front))
            (match rest
              ([hd . tl]
               (if (testf hd k)
                 (set! (cdr hd) v)
                 (loop tl rest)))
              (else
               (set! w.alist (cons (cons k v) w.alist))))))
        (set! w.alist [(cons k v)])))
    w))

(def (waremove (w : PureAList) k) => PureAList
  (let* ((op-test (__wa-test w))
         (testf
          (lambda ((p :- :pair) k)
            (op-test (car p) k)))
        (wrapf (__wa-wrap w)))
    (let loop ((rest w.alist) (pre []))
      => PureAList
      (match rest
        ([hd . tl]
         (if (testf hd k)
           (:- (wrapf (foldl cons tl pre)) PureAList)
           (loop tl (cons hd pre))))
        (else w)))))

(def (waremove! (w : MutAList) k) => MutAList
  (let* ((op-test (__wa-test w))
         (testf
          (lambda ((p :- :pair) k)
            (op-test (car p) k))))
    (let (front w.alist)
      (when (pair? front)
        (if (testf (car front) k)
          (set! w.alist (cdr front))
          (let loop ((rest (cdr front)) (prev front))
            (match rest
              ([hd . tl]
               (if (testf hd k)
                 (set! (cdr prev) tl)
                 (loop tl rest)))
              (else (void))))))
      w)))

(defmethod {assf ConcreteAList}
  (lambda (self proc)
       (let loop ((rest self.alist))
         (match rest
           ([hd . rest]
            (with ([k . v] hd)
              (if (proc k)
                hd
                (loop rest))))
           (else #f))))
  interface: AListOps)

(implement
  (AListOps
   (WAList
    (wrap
     (lambda (self) make-WAList))
    (test
     (lambda (self) equal?))
    (assoc
     (lambda (self k)
       (assoc k self.alist))))
   (WAListq
    (wrap
     (lambda (self) make-WAListq))
    (test
     (lambda (self) eq?))
    (assoc
     (lambda (self k)
       (assq k self.alist))))
   (WAListv
    (wrap
     (lambda (self) make-WAListv))
    (test
     (lambda (self) eqv?))
    (assoc
     (lambda (self k)
       (assv k self.alist))))
   (MutWAList
    (wrap
     (lambda (self) make-MutWAList))
    (test
     (lambda (self) equal?))
    (assoc
     (lambda (self k)
       (assoc k self.alist))))
   (MutWAListq
    (wrap
     (lambda (self) make-MutWAListq))
    (test
     (lambda (self) eq?))
    (assoc
     (lambda (self k)
       (assq k self.alist))))
   (MutWAListv
    (wrap
     (lambda (self) make-MutWAListv))
    (test
     (lambda (self) eqv?))
    (assoc
     (lambda (self k)
       (assv k self.alist)))))
  (PureAListOps
   (WAList
    (cons  (lambda (self k v) (WAList (cons (cons k v) self.alist)))))
   (WAListq
    (cons  (lambda (self k v) (WAListq (cons (cons k v) self.alist)))))
   (WAListv
    (cons  (lambda (self k v) (WAListv (cons (cons k v) self.alist))))))
  (MutAListOps
   (MutWAList
    (cons!  (lambda (self k v) (set! self.alist (cons (cons k v) self.alist)))))
   (MutWAListq
    (cons!  (lambda (self k v) (set! self.alist (cons (cons k v) self.alist)))))
   (MutWAListv
    (cons!  (lambda (self k v) (set! self.alist (cons (cons k v) self.alist)))))))
