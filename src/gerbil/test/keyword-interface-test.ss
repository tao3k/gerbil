;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Tests for compact keyword-dispatch tables, shared empty keyword table,
;;; outlined cold error raisers, bounded eval inlining, and outlined std/interface dispatch.
(import :std/test
        :std/error
        :std/interface
        :std/string/misc
        :std/sync/barrier
        :gerbil/compiler)
(export keyword-interface-test)

(interface BaseOp
  (step x))

(interface (SubOp BaseOp)
  (tag))

(defstruct counter-box (n) final: #t)
(defmethod {step counter-box}
  (lambda (self x) (fx+ (counter-box-n self) x)))
(defmethod {tag counter-box}
  (lambda (_self) 'counter))

(defstruct other-box (n) final: #t)

(defcall-interface-method BaseOp step (call-step obj x))
(defcall-interface-method BaseOp step (call-step/typed obj x) : :fixnum)
(defcall-interface-method/fallback BaseOp step (call-step/fb obj x)
  (lambda (recv x) (cons recv x)))

(def (kw-many x
       k01: (k01 0) k02: (k02 0) k03: (k03 0) k04: (k04 0) k05: (k05 0)
       k06: (k06 0) k07: (k07 0) k08: (k08 0) k09: (k09 0) k10: (k10 0)
       k11: (k11 0) k12: (k12 0) k13: (k13 0) k14: (k14 0) k15: (k15 0)
       k16: (k16 0) k17: (k17 0) k18: (k18 0) k19: (k19 0) k20: (k20 0))
  (fx+ x k01 k05 k10 k15 k20))

(def (kw-req a: a b: (b 10))
  (fx+ a b))

(def (kw-open #!key kw a: (a 1))
  (cons kw a))

(def keyword-interface-test
  (test-suite "test compact keyword-dispatch, outlined errors, and std/interface resolvers"
    (test-case "keyword-dispatch membership, legacy sparse holes, fail-closed checks, and lazy empty table"
      ;; Empty table rejects any keyword without div-by-zero
      (check-exception (keyword-dispatch '#() list 'a: 1) Error?)
      ;; Fail-closed argument validation
      (check-exception (keyword-dispatch 'not-a-vec list) Error?)
      (check-exception (keyword-dispatch '#(a:) 'not-a-proc) Error?)
      ;; Legacy sparse vector with #f holes works identically and ignores #f
      (check (keyword-dispatch '#(#f a: #f b: #f)
                               (lambda (kht x)
                                 (list (symbolic-table-ref kht 'a: #f)
                                       (symbolic-table-ref kht 'b: #f)
                                       x))
                               'b: 2 99 'a: 1)
             => '(1 2 99))
      (check-exception (keyword-dispatch '#(#f a: #f) list 'c: 1) Error?)
      ;; Duplicate keyword rejection
      (check-exception (keyword-dispatch '#(a: b:) list 'a: 1 'a: 2) Error?)
      ;; #!key escape and #!rest termination
      (check (keyword-dispatch '#(a:) (lambda (kht . rest) rest) '#!key 'a: '#!rest 'b: 2)
             => '(a: b: 2))
      ;; Strict 0-keyword dispatch reuses shared immutable empty table
      (let* ((t1 (keyword-dispatch '#(a: b:) (lambda (kht) kht)))
             (t2 (keyword-dispatch '#(c:) (lambda (kht) kht))))
        (check (eq? t1 t2) => #t)
        ;; Strict >=1 keyword dispatch allocates a fresh table, leaving shared table empty
        (let ((t3 (keyword-dispatch '#(a:) (lambda (kht) kht) 'a: 42)))
          (check (eq? t1 t3) => #f)
          (check (symbolic-table-ref t1 'a: 'absent) => 'absent)
          (check (symbolic-table-ref t3 'a: 'absent) => 42))
        ;; Non-strict (#f kwt / #!key) always gets a fresh table distinct from shared empty
        (let* ((open1 (car (kw-open)))
               (open2 (car (kw-open))))
          (check (eq? open1 t1) => #f)
          (check (eq? open1 open2) => #f)
          (symbolic-table-set! open1 'x: 7)
          (check (symbolic-table-ref t1 'x: 'absent) => 'absent)))
      ;; Dense 20-keyword dynamic dispatch
      (let ((f (vector-ref (vector kw-many) 0)))
        (check (f 1) => 1)
        (check (f 1 k01: 2 k05: 3 k10: 4 k15: 5 k20: 6) => 21)
        (check-exception (f 1 bogus: 9) Error?)))

    (test-case "outlined missing-keyword and match error helpers preserve Error semantics"
      (let ((freq (vector-ref (vector kw-req) 0)))
        (check (freq a: 5) => 15)
        (check (with-catch
                 (lambda (e) (and (Error? e)
                                  (equal? (error-message e) "Missing required keyword argument")
                                  (equal? (error-irritants e) '(a:))))
                 (lambda () (freq) #f))
               => #t))
      (check (with-catch
               (lambda (e) (and (Error? e)
                                (equal? (error-message e) "No clause matching")
                                (eqv? (car (error-irritants e)) 99)))
               (lambda () (match 99 (1 'one) (2 'two)) #f))
             => #t)
      ;; Compiled module emits dense length-8 vector for 8 keywords and outlined helpers
      (let* ((tmp (string-append "/tmp/gerbil-kw-compact-" (number->string (##os-getpid))))
             (libdir (path-expand "lib" tmp))
             (srcdir (path-expand "src" tmp))
             (pkg-ss (path-expand "gerbil.pkg" srcdir))
             (mod-ss (path-expand "sample.ss" srcdir)))
        (create-directory* libdir)
        (create-directory* srcdir)
        (unwind-protect
          (begin
            (call-with-output-file pkg-ss
              (lambda (p) (write '(package: kw-sample) p) (newline p)))
            (call-with-output-file mod-ss
              (lambda (p)
                (write '(export f8 fm) p) (newline p)
                (write '(def (f8 k1: k1 k2: (k2 0) k3: (k3 0) k4: (k4 0)
                                 k5: (k5 0) k6: (k6 0) k7: (k7 0) k8: (k8 0))
                          (fx+ k1 k2 k3 k4 k5 k6 k7 k8)) p) (newline p)
                (write '(def (fm x) (match x (1 'a) (2 'b))) p) (newline p)))
            (compile-module mod-ss [output-dir: libdir invoke-gsc: #f optimize: #t])
            (let* ((scm-path (path-expand "kw-sample/sample~0.scm" libdir))
                   (txt (call-with-input-file scm-path (lambda (p) (read-line p #f)))))
              (check (not (string-contains txt "Missing required keyword argument")) => #t)
              (check (not (string-contains txt "No clause matching")) => #t)
              (check (and (string-contains txt "__raise-missing-keyword-argument") #t) => #t)
              (check (and (string-contains txt "__raise-match-error") #t) => #t)
              (check (and (string-contains txt "'#(k1: k2: k3: k4: k5: k6: k7: k8:)") #t) => #t)))
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))

    (test-case "outlined std/interface resolvers, direct fast path, fallback receiver, and eval letrec*"
      (let* ((raw (make-counter-box 10))
             (casted (BaseOp raw))
             (sub (SubOp raw))
             (other (make-other-box 3))
             (evals 0))
        ;; Direct-instance fast path, raw struct slow path, wrapped sub-interface slow path
        (check (call-step casted 5) => 15)
        (check (call-step/typed casted 6) => 16)
        (check (call-step raw 7) => 17)
        (check (call-step sub 8) => 18)
        ;; @call-interface-method evaluates obj expression strictly once
        (check (@call-interface-method BaseOp step (begin (set! evals (fx1+ evals)) raw) 4) => 14)
        (check evals => 1)
        ;; Missing prototype raises interface CastError
        (check-exception (call-step other 1) interface-cast-error?)
        (check-exception (call-step 42 1) interface-cast-error?)
        ;; Fallback receives unwrapped object on miss
        (check (call-step/fb casted 2) => 12)
        (check (call-step/fb raw 3) => 13)
        (check (call-step/fb other 9) => (cons other 9))
        (check (call-step/fb 42 9) => '(42 . 9)))
      ;; Bounded eval inlining preserves let-values / letrec-values / letrec*-values
      (check (eval '(let-values (((a b) (values 3 4)))
                      (letrec-values (((c) (fx+ a b)))
                        (letrec*-values (((d e) (values c (fx* a b)))
                                         ((f) (fx+ d e)))
                          f))))
             => 19)
      (check-exception (eval '(letrec*-values (((a b) (values 1))) a)) Error?))

    (test-case "12-thread concurrent keyword-dispatch and interface dispatch"
      (let* ((nt 12)
             (bar (make-barrier (fx1+ nt)))
             (f (vector-ref (vector kw-many) 0))
             (raw (make-counter-box 20))
             (casted (BaseOp raw))
             (ths (let lp ((i 0) (acc '()))
                    (if (fx= i nt) acc
                      (lp (fx1+ i)
                          (cons (spawn
                                  (lambda ()
                                    (barrier-post! bar)
                                    (barrier-wait! bar)
                                    (let k ((j 0))
                                      (when (fx< j 200)
                                        (unless (fx= (f j) j) (error "zero-kw mismatch"))
                                        (unless (fx= (f j k01: 1 k10: 2 k20: 3) (fx+ j 6))
                                          (error "kw mismatch"))
                                        (unless (fx= (call-step casted j) (fx+ 20 j))
                                          (error "direct iface mismatch"))
                                        (unless (fx= (call-step raw j) (fx+ 20 j))
                                          (error "raw iface mismatch"))
                                        (k (fx1+ j))))
                                    'ok))
                                acc))))))
        (barrier-post! bar)
        (barrier-wait! bar)
        (for-each (lambda (t) (check (thread-join! t 15.0) => 'ok)) ths)))))
