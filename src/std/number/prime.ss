;;; -*- Gerbil -*-
;;; © fare
;;; Prime numbers

;; 1. The Genuine Sieve of Erathostenes
;; See the paper by Melissa E. O'Neill: https://www.cs.hmc.edu/~oneill/papers/Sieve-JFP.pdf
;; The algorithm will scale up to around 1e8 using a few GiB of memory.
;; NB: Global prime, sieve, and pi tables publish immutable CoW snapshots for SMP-safe reads.

;; 2. Miller-Rabin probabilistic primality test, and deterministic variants for small enough numbers
;; https://en.wikipedia.org/wiki/Miller%E2%80%93Rabin_primality_test

(export #t)

(import
  :gerbil/runtime/thread
  (only-in :gerbil/runtime/util __cow-cell-load __cow-cell-store!)
  :std/iter
  (only-in :std/error raise-bad-argument check-argument)
  (only-in :std/vector/extensible
           ExtensibleVector-ref ExtensibleVector-ref-set!
           ExtensibleVector-push! extend-ExtensibleVector!
           ExtensibleVector-fill-pointer ExtensibleVector-fill-pointer-set!
           list->ExtensibleVector ExtensibleVector->list ExtensibleVector->vector
           make-ExtensibleBitVector ExtensibleBitVector-ref
           ExtensibleBitVector-fill-pointer ExtensibleBitVector-fill-pointer-set!
           ExtensibleBitVector-set? ExtensibleBitVector-set!
           ExtensibleBitVector->u8vector)
  (only-in :std/list/list reduce)
  (only-in :std/list/list-builder with-list-builder)
  (only-in :std/number/misc uint? positive-integer? mult-mod expt-mod pre-increment! half ceiling-align
           factor-out-powers-of-2 least-integer))

;; Serializes growth of global mutable sieve/prime/pi tables under SMP;
;; readers perform wait-free acquire loads from `__prime-cell`.
(def __prime-mx (make-mutex 'prime))
(def __prime-rng-seed-mx (make-mutex 'prime-rng-seed))

(def (%thread-random-integer (bound : :integer)) => :integer
  (let ((gen (thread-local-ref '__gerbil-prime-rng #f)))
    (unless gen
      (let ((new-rs (make-random-source)))
        (do-with-lock __prime-rng-seed-mx
          (random-source-randomize! new-rs))
        (let ((new-gen (random-source-make-integers new-rs)))
          (thread-local-set! '__gerbil-prime-rng new-gen)
          (set! gen new-gen))))
    (:- (gen bound) :integer)))

;; An extensible vector containing the increasing sequence of all small enough primes
;; NB: the initial 0 is so the useful array indices start with 1, keeping with convention.
;; Note that this ExtensibleVector must contain all the primes already in the prime-sieve below.
(def primes (list->ExtensibleVector '(0 2 3 5 7 11 13)))

;; sieve: 1 if the number is prime, 0 if composite. Must be initialized to 1 beyond the fill-pointer.
(def prime-sieve (make-ExtensibleBitVector #u8(#x6E) 8))

;; (pi-function n) is the number of positive prime integers no greater than n
(def pi-cache (list->ExtensibleVector '(0 0 1 2 2 3 3 4 4 4 4)))

;; Immutable CoW snapshot of `primes`, `prime-sieve`, and `pi-cache`.
;; Published backing vectors/u8vectors are never mutated in place.
(defstruct %PrimeSnapshot
  ((primes-vec :- :vector)
   (primes-len :- :fixnum)
   (sieve-bits :- :u8vector)
   (sieve-len  :- :fixnum)
   (pi-vec     :- :vector)
   (pi-len     :- :fixnum))
  final: #t)

(def __prime-cell
  (let ((plen (ExtensibleVector-fill-pointer primes))
        (slen (ExtensibleBitVector-fill-pointer prime-sieve))
        (cplen (ExtensibleVector-fill-pointer pi-cache)))
    (vector (%PrimeSnapshot (ExtensibleVector->vector primes) plen
                            (ExtensibleBitVector->u8vector prime-sieve) slen
                            (ExtensibleVector->vector pi-cache) cplen))))

(defrule (%prime-snapshot)
  (:- (__cow-cell-load __prime-cell) %PrimeSnapshot))

;; Caller holds `__prime-mx`. Copies only fields whose fill-pointer grew.
(def (%publish-prime-snapshot!)
  (let* ((cur (%prime-snapshot))
         (plen (ExtensibleVector-fill-pointer primes))
         (slen (ExtensibleBitVector-fill-pointer prime-sieve))
         (cplen (ExtensibleVector-fill-pointer pi-cache))
         (p-grew? (fx> plen (&%PrimeSnapshot-primes-len cur)))
         (s-grew? (fx> slen (&%PrimeSnapshot-sieve-len cur)))
         (c-grew? (fx> cplen (&%PrimeSnapshot-pi-len cur))))
    (when (or p-grew? s-grew? c-grew?)
      (__cow-cell-store!
        __prime-cell
        (%PrimeSnapshot
          (if p-grew? (ExtensibleVector->vector primes) (&%PrimeSnapshot-primes-vec cur))
          plen
          (if s-grew? (ExtensibleBitVector->u8vector prime-sieve) (&%PrimeSnapshot-sieve-bits cur))
          slen
          (if c-grew? (ExtensibleVector->vector pi-cache) (&%PrimeSnapshot-pi-vec cur))
          cplen)))))

(def (%snap-sieve-bit-set? (bits :- :u8vector) (idx :- :fixnum)) => :boolean
  (bit-set? (fxand idx 7) (##u8vector-ref bits (fxarithmetic-shift idx -3))))

(def (%snap-sieve-prime? (snap :- %PrimeSnapshot) (n :- :integer)) => :boolean
  (if (bit-set? 0 n)
    (%snap-sieve-bit-set? (&%PrimeSnapshot-sieve-bits snap) (:- (half n) :fixnum))
    (= n 2)))

;; Given a list of primes, return a vector the size of which is the product M of those primes,
;; that at index I contains the smallest positive increment J such that I+J is a unit modulo M.
;; This makes it easier to skip over obvious composite numbers when looking for primes.
(def (compute-prime-wheel (prime-list : :list)) => :vector
  (def product (reduce * 1 prime-list))
  (def known-primes (vector->list (&%PrimeSnapshot-primes-vec (%prime-snapshot))))
  (unless (and (fixnum? product)
               (<= 2 product)
               (every (cut member <> known-primes) prime-list))
    (raise-bad-argument compute-prime-wheel "invalid list of primes" prime-list))
  (def rp (list->vector (for/collect (n (in-range product)) (= 1 (gcd n product)))))
  (list->vector (for/collect (n (in-range product))
                  (let/cc return
                    (for (i (in-range 1 product))
                      (when (vector-ref rp (modulo (+ n i) product)) (return i)))))))

;; A wheel for skipping over numbers that are divisible by small primes. See `compute-prime-wheel`.
;; Note that the these numbers MUST already be in `primes`, or else the sieve will fail.
(def wheel (compute-prime-wheel '(2 3 5 7)))

;; Compute the position of a `number` in the `wheel`. See `compute-prime-wheel`.
(def (wheel-position (wheel : :vector) (number : :integer)) => :fixnum
  (modulo number (vector-length wheel)))

;; Given a `number` at given `position` in the `wheel`, return the next `number`
;; that is not divisible by a factor of the wheel size, and its position in the wheel.
(def (wheel-next (wheel : :vector)
                 (number : :integer)
                 (position : :fixnum := (wheel-position wheel number)))
  (let ((increment (vector-ref wheel position)))
    (values (+ number increment)
            (modulo (fx+ position increment) (vector-length wheel)))))

(definline (double (n : :integer)) => :integer
  (+ n n))

;; Internal locked helpers (caller holds __prime-mx).
(def (%sieve-end) => :integer
  (double (ExtensibleBitVector-fill-pointer prime-sieve)))

(def (%sieve-prime? (n :- :integer)) => :boolean
  (unless (< n (%sieve-end))
    (error "sieve not run far enough to test prime"))
  (if (bit-set? 0 n)
    (ExtensibleBitVector-set? prime-sieve (half n))
    (= n 2)))

(def (%largest-sieve-prime) => :integer
  (: (ExtensibleVector-ref primes (1- (ExtensibleVector-fill-pointer primes))) :integer))

(def (%prime?-locked (n :- :integer)) => :boolean
  (cond
   ((negative? n) (%prime?-locked (- n)))
   ((< n (%sieve-end)) (%sieve-prime? n))
   (else (%prime?-lookup n))))

(def (%next-prime-above-locked (n :- :integer)) => :integer
  (let loop ((k n) (wp (wheel-position wheel n)))
    (defvalues (l p) (wheel-next wheel k wp))
    (if (%prime?-locked l) l (loop l p))))

(def (%nth-prime-locked (n :- :fixnum)) => :integer
  (let ((fp (ExtensibleVector-fill-pointer primes)))
    (if (fx< n fp)
      (: (ExtensibleVector-ref primes n) :integer)
      (let loop ((i fp) (prev (: (ExtensibleVector-ref primes (fx1- fp)) :integer)))
        (let ((nxt (%next-prime-above-locked prev)))
          (ExtensibleVector-push! primes nxt)
          (if (fx= i n)
            nxt
            (loop (fx1+ i) nxt)))))))

;; Given an integer `n`, return the `n`th prime number, starting with prime number 2 at index 1
(def (nth-prime (n : :fixnum)) => :integer
  (unless (fx>= n 0)
    (raise-bad-argument nth-prime "non-negative fixnum" n))
  (let ((snap (%prime-snapshot)))
    (if (fx< n (&%PrimeSnapshot-primes-len snap))
      (: (vector-ref (&%PrimeSnapshot-primes-vec snap) n) :integer)
      (do-with-lock __prime-mx :- :integer
        (let ((res (%nth-prime-locked n)))
          (%publish-prime-snapshot!)
          res)))))

;; Return how far we can use the sieve
(def (sieve-end) => :integer
  (double (&%PrimeSnapshot-sieve-len (%prime-snapshot))))

;; return true if the sieve found the number to be prime,
;; false if the number was found to be composite,
;; raise an error if the sieve wasn't run far enough to tell
(def (sieve-prime? (n :~ uint? :- :integer)) => :boolean
  (let ((snap (%prime-snapshot)))
    (unless (< n (double (&%PrimeSnapshot-sieve-len snap)))
      (error "sieve not run far enough to test prime"))
    (%snap-sieve-prime? snap n)))

;; Return the next prime number P such that P > N
(def (next-prime-above (n :~ positive-integer? :- :integer)) => :integer
  (cond
   ((< n 2) 2)
   ((< n 3) 3)
   ((< n 5) 5)
   ((< n 7) 7)
   (else
    (let loop ((k n) (wp (wheel-position wheel n)))
      (defvalues (l p) (wheel-next wheel k wp))
      (if (prime? l) l (loop l p))))))

(def (%erathostenes-sieve-locked! (n :- :integer))
  (def m (1+ (double (ExtensibleBitVector-fill-pointer prime-sieve)))) ; smallest odd number not sieved yet
  (def u (1+ (half n)))
  (def (sieve! p) ;; sieve away multiples of an odd prime number
    (def p2 (* p p))
    (let loop ((q (half (if (>= p2 m) p2
                            (- (ceiling-align (+ m p) (double p)) p))))) ;; next *odd* multiple of p
      (when (< q u)
        (ExtensibleBitVector-set! prime-sieve q 0)
        (loop (+ q p)))))
  (when (>= n m)
    ;; Ensure there is enough space for the sieve
    (ExtensibleBitVector-fill-pointer-set! prime-sieve u 1)
    (let/cc return
      ;; Sieve off multiples of odd primes known so far
      (def r (integer-sqrt n))
      (for (i (in-range 2 (ExtensibleVector-fill-pointer primes)))
        (let (p (%nth-prime-locked i))
          (when (> p r) (return))
          (sieve! p)))
      ;; Collect new primes under sqrt(n) and sieve off their multiples
      (def p (%largest-sieve-prime))
      (let loop ((p p) (wp (wheel-position wheel p)))
        (defvalues (q wq) (wheel-next wheel p wp))
        (when (> q r) (return))
        (when (ExtensibleBitVector-set? prime-sieve (half q))
          (ExtensibleVector-push! primes q)
          (sieve! q))
        (loop q wq)))
    ;; Collect new primes above sqrt(n)
    (let ((p (%largest-sieve-prime)))
      (when (< p n)
        (let loop ((p p) (wp (wheel-position wheel p)))
          (defvalues (q wq) (wheel-next wheel p wp))
          (unless (> q n)
            (when (ExtensibleBitVector-set? prime-sieve (half q))
              (ExtensibleVector-push! primes q))
            (loop q wq)))))))

;; Given a small integer N, is it a prime number?
;; Answer using Erathostenes' sieve.
(def (prime?/sieve (n :~ positive-integer? :- :integer)) => :boolean
  (if (not (bit-set? 0 n))
    (= n 2)
    (let* ((snap (%prime-snapshot))
           (n/2 (half n)))
      (if (< n/2 (&%PrimeSnapshot-sieve-len snap))
        (%snap-sieve-bit-set? (&%PrimeSnapshot-sieve-bits snap) (:- n/2 :fixnum))
        (let* ((pvec (&%PrimeSnapshot-primes-vec snap))
               (plen (&%PrimeSnapshot-primes-len snap)))
          (let loop ((i 2))
            (if (fx< i plen)
              (let ((p (vector-ref pvec i)))
                (cond
                 ((zero? (modulo n p)) #f)
                 ((< n (* p p)) #t)
                 (else (loop (fx1+ i)))))
              (do-with-lock __prime-mx :- :boolean
                (let/cc return
                  (%erathostenes-sieve-locked! (integer-sqrt n)) ;; extend sieve up to sqrt(n)
                  (%publish-prime-snapshot!)
                  (for (j (in-range plen (ExtensibleVector-fill-pointer primes)))
                    (let ((p (ExtensibleVector-ref primes j)))
                      (when (zero? (modulo n p)) (return #f))
                      (when (< n (* p p)) (return #t))))
                  #t)))))))))

;; The largest small prime computed so far
(def (largest-sieve-prime) => :integer
  (let ((snap (%prime-snapshot)))
    (: (vector-ref (&%PrimeSnapshot-primes-vec snap)
                   (fx1- (&%PrimeSnapshot-primes-len snap)))
       :integer)))

;; Run the sieve of Erathostenes up to `n`
(def (erathostenes-sieve (n :~ positive-integer? :- :integer))
  (when (>= n (1+ (double (&%PrimeSnapshot-sieve-len (%prime-snapshot)))))
    (do-with-lock __prime-mx
      (%erathostenes-sieve-locked! n)
      (%publish-prime-snapshot!)))
  (void))

(def (pi-function (n : :fixnum)) => :integer
  (unless (fx>= n 0)
    (raise-bad-argument pi-function "non-negative fixnum" n))
  (let ((snap (%prime-snapshot)))
    (if (fx< n (&%PrimeSnapshot-pi-len snap))
      (: (vector-ref (&%PrimeSnapshot-pi-vec snap) n) :integer)
      (do-with-lock __prime-mx :- :integer
        (let ((fp (ExtensibleVector-fill-pointer pi-cache)))
          (if (fx< n fp)
            (: (ExtensibleVector-ref pi-cache n) :integer)
            (begin
              (%erathostenes-sieve-locked! (1+ n))
              (let loop ((i fp) (cnt (: (ExtensibleVector-ref pi-cache (fx1- fp)) :integer)))
                (let ((next-cnt (if (%sieve-prime? i) (1+ cnt) cnt)))
                  (ExtensibleVector-push! pi-cache next-cnt)
                  (if (fx= i n)
                    (begin
                      (%publish-prime-snapshot!)
                      next-cnt)
                    (loop (fx1+ i) next-cnt)))))))))))

;; Given an integer N, return a non-decreasing list of its prime factors, using the sieve
(def (factor (n :~ positive-integer? :- :integer)) => :list
  (with-list-builder (f)
    (let ((init-snap (%prime-snapshot)))
      (let loop ((i 1) ;; index of the next prime to try
                 (n n) ;; product of remaining factors
                 (max #f) ;; biggest number we have to test before we can be sure n is prime
                 (pvec (&%PrimeSnapshot-primes-vec init-snap))
                 (plen (&%PrimeSnapshot-primes-len init-snap)))
        (when (< 1 n)
          (let* ((hit? (fx< i plen))
                 (p (if hit?
                      (:- (vector-ref pvec i) :integer)
                      (nth-prime i)))
                 (snap (if hit? #f (%prime-snapshot)))
                 (pvec (if snap (&%PrimeSnapshot-primes-vec snap) pvec))
                 (plen (if snap (&%PrimeSnapshot-primes-len snap) plen))
                 (max (or max (integer-sqrt n)))) ;; integer-sqrt is expensive, so recompute the limit lazily
            (if (> p max) (f n)
                (let loop2 ((n n) (max max)) ;; divide by this prime as many times as possible
                  (let-values (((m r) (floor/ n p)))
                    (if (zero? r)
                      (begin (f p) (loop2 m #f))
                      (loop (fx1+ i) n max pvec plen)))))))))))

;; Internal witness test without redundant bignum 2^r*d re-assertion.
(def (%witness-of-compositeness? (a :- :integer)
                                 (n :- :integer)
                                 (n-1 :- :integer)
                                 (r :- :integer)
                                 (d :- :integer)) => :boolean
  (let ((aa (modulo a n)))
    (if (zero? aa)
      #f
      (let ((x (expt-mod aa d n)))
        (if (or (= x 1) (= x n-1))
          #f
          (let loop ((k (1- r)) (x x))
            (if (<= k 0)
              #t
              (let ((x2 (mult-mod x x n)))
                (cond
                 ((= x2 1) #t)
                 ((= x2 n-1) #f)
                 (else (loop (1- k) x2)))))))))))

;; Given integers `a` and `n`, and ancillary data,
;; is `a` a witness of n's compositeness as per the Miller test?
(def (witness-of-compositeness? (a : :integer)
                                (n : :integer)
                                (n-1 : :integer)
                                (r : :integer)
                                (d : :integer)) => :boolean
  (check-argument (and (uint? a) (uint? n) (uint? n-1) (uint? r) (uint? d)) "naturals" [a n n-1 r d])
  (check-argument (= (1- n) n-1) "n - 1 = n-1" [n n-1])
  (check-argument (= n-1 (arithmetic-shift d r)) "n-1 = d*2**r" [n-1 d r])
  (check-argument (odd? d) "odd" d)
  (%witness-of-compositeness? a n n-1 r d))

;; Is integer N a prime number? Use Miller method to check,
;; with a list of candidate witnesses AS,
;; typically the list of the N first prime numbers for N large enough.
(def (prime?/miller (n : :integer) (as : :list))
  (cond
   ((< n 2) #f)
   ((even? n) (= n 2))
   (else
    (let* ((n-1 (- n 1))
           ((values d r) (factor-out-powers-of-2 n-1)))
      (not (ormap (cut %witness-of-compositeness? <> n n-1 r d) as))))))

;; Is integer `n` a prime number? Use Rabin-Miller method to check, which is probabilistic.
(def (prime?/miller-rabin (n : :integer) (extra-checks : :fixnum := 16)) => :boolean
  (cond
   ((< n 2) #f)
   ((<= n 3) #t)
   ((even? n) #f)
   (else
    (let* ((n-1 (- n 1))
           ((values d r) (factor-out-powers-of-2 n-1))
           (rounds (+ extra-checks (ceiling-quotient (integer-length n) 4)))
           (span (- n 3)))
      (let loop ((k rounds))
        (if (<= k 0)
          #t
          (let ((a (+ 2 (%thread-random-integer span))))
            (if (%witness-of-compositeness? a n n-1 r d)
              #f
              (loop (1- k))))))))))

;; Is natural integer `n` a prime number? Find out quickly.
;; https://en.wikipedia.org/wiki/Miller%E2%80%93Rabin_primality_test
;; https://miller-rabin.appspot.com/
(def prime-lookup
  (let (pm (lambda l (cut prime?/miller <> l)))
    (vector
     [341531 :: (pm 9345883071009581737)]
     [1050535501 :: (pm 336781006125 9639812373923155)]
     [350269456337 :: (pm 4230279247111683200 14694767155120705706 16641139526367750375)]
     [55245642489451 :: (pm 2 141889084524735 1199124725622454117 11096072698276303650)]
     [7999252175582851 :: (pm 2 4130806001517 149795463772692060 186635894390467037 3967304179347715805)]
     [585226005592931977 :: (pm 2 123635709730000 9233062284813009 43835965440333360 761179012939631437 1263739024124850375)]
     [(expt 2 64) :: (pm 2 325 9375 28178 450775 9780504 1795265022)]
     [318665857834031151167461 :: (pm 2 3 5 7 11 13 17 19 23 29 31 37)]
     [3317044064679887385961981 :: (pm 2 3 5 7 11 13 17 19 23 29 31 37 41)]
     [+inf.0 :: prime?/miller-rabin])))

(def (%prime?-lookup (n :- :integer)) => :boolean
  (let (i (least-integer (lambda (i) (< n (car (vector-ref prime-lookup i))))
                         0 (1- (vector-length prime-lookup))))
    (:- ((cdr (vector-ref prime-lookup i)) n) :boolean)))

(def (prime? (n : :integer)) => :boolean
  (if (negative? n)
    (prime? (- n))
    (let ((snap (%prime-snapshot)))
      (if (< n (double (&%PrimeSnapshot-sieve-len snap)))
        (%snap-sieve-prime? snap n)
        (%prime?-lookup n)))))
