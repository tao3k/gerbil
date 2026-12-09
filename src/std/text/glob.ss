;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Whole-string matching with * and ? wildcards.
(export glob-match?)

;; KMP search for literal pattern[pstart..pend) inside str[sstart..slimit).
;; Returns match start index in str, or #f if not found.
(def (%glob-kmp-find (pattern :- :string) (pstart :- :fixnum) (pend :- :fixnum)
                     (str :- :string) (sstart :- :fixnum) (slimit :- :fixnum))
  (declare (not safe))
  (let ((plen (fx- pend pstart)))
    (cond
     ((fx= plen 0) sstart)
     ((fx> (fx+ sstart plen) slimit) #f)
     ((fx= plen 1)
      (let ((c (##string-ref pattern pstart)))
        (let scan ((i sstart))
          (cond
           ((fx>= i slimit) #f)
           ((eq? (##string-ref str i) c) i)
           (else (scan (fx1+ i)))))))
     (else
      ;; Build KMP prefix-function (lps) table in O(plen)
      (let ((lps (make-vector plen 0)))
        (let build ((i 1) (k 0))
          (when (fx< i plen)
            (let ((pi (##string-ref pattern (fx+ pstart i))))
              (let back ((k k))
                (cond
                 ((eq? pi (##string-ref pattern (fx+ pstart k)))
                  (let ((k1 (fx1+ k)))
                    (##vector-set! lps i k1)
                    (build (fx1+ i) k1)))
                 ((fx> k 0)
                  (back (##vector-ref lps (fx1- k))))
                 (else
                  (##vector-set! lps i 0)
                  (build (fx1+ i) 0)))))))
        ;; Match in O(slimit - sstart)
        (let search ((i sstart) (j 0))
          (if (fx>= i slimit)
            #f
            (let ((si (##string-ref str i)))
              (let step ((j j))
                (cond
                 ((eq? si (##string-ref pattern (fx+ pstart j)))
                  (let ((j1 (fx1+ j)))
                    (if (fx= j1 plen)
                      (fx1+ (fx- i plen))
                      (search (fx1+ i) j1))))
                 ((fx> j 0)
                  (step (##vector-ref lps (fx1- j))))
                 (else
                  (search (fx1+ i) 0))))))))))))

;; Match pattern[pstart..pend) (no '*') anchored at str[spos..spos+(pend-pstart)).
(def (%glob-match-anchored? (pattern :- :string) (pstart :- :fixnum) (pend :- :fixnum)
                            (str :- :string) (spos :- :fixnum))
  (declare (not safe))
  (let loop ((p pstart) (i spos))
    (cond
     ((fx>= p pend) #t)
     ((let ((c (##string-ref pattern p)))
        (or (eq? c #\?) (eq? c (##string-ref str i))))
      (loop (fx1+ p) (fx1+ i)))
     (else #f))))

;; Return -1 if pattern[pstart..pend) (no '*') matches str[spos..), or the first
;; mismatching pattern index so callers can cache a last-mismatch witness.
(def (%glob-match-anchored-fail (pattern :- :string) (pstart :- :fixnum) (pend :- :fixnum)
                                (str :- :string) (spos :- :fixnum))
  (declare (not safe))
  (let loop ((p pstart) (i spos))
    (cond
     ((fx>= p pend) -1)
     ((let ((c (##string-ref pattern p)))
        (or (eq? c #\?) (eq? c (##string-ref str i))))
      (loop (fx1+ p) (fx1+ i)))
     (else p))))

;; Find earliest match of pattern[pstart..pend) (contains '?' but no '*') in str[sstart..slimit).
;; Anchors on the longest contiguous literal sub-run via KMP and caches the last mismatching
;; literal position as an O(1) pre-filter so repeating-prefix '?' patterns avoid O(M*N).
(def (%glob-qmark-find (pattern :- :string) (pstart :- :fixnum) (pend :- :fixnum)
                       (str :- :string) (sstart :- :fixnum) (slimit :- :fixnum))
  (declare (not safe))
  (let* ((plen (fx- pend pstart))
         (max-start (fx- slimit plen)))
    (if (fx> sstart max-start)
      #f
      ;; Locate longest contiguous non-'?' sub-run [best-s..best-e) and last literal index
      (let find-run ((p pstart) (cur-s pstart) (best-s pstart) (best-len 0) (last-lit -1))
        (cond
         ((fx>= p pend)
          (let* ((tail-len (fx- p cur-s))
                 (as (if (fx> tail-len best-len) cur-s best-s))
                 (alen (if (fx> tail-len best-len) tail-len best-len)))
            (cond
             ((fx= alen 0)
              ;; All '?' wildcards: earliest position fits immediately
              sstart)
             ((fx= alen 1)
              (let ((off (fx- as pstart))
                    (c (##string-ref pattern as))
                    (w-init (if (fx>= last-lit 0) last-lit as)))
                (let loop ((i sstart)
                           (w-off (fx- w-init pstart))
                           (w-ch (##string-ref pattern w-init)))
                  (cond
                   ((fx> i max-start) #f)
                   ((and (eq? (##string-ref str (fx+ i w-off)) w-ch)
                         (eq? (##string-ref str (fx+ i off)) c))
                    (let ((fp (%glob-match-anchored-fail pattern pstart pend str i)))
                      (if (fx< fp 0)
                        i
                        (loop (fx1+ i) (fx- fp pstart) (##string-ref pattern fp)))))
                   (else (loop (fx1+ i) w-off w-ch))))))
             (else
              ;; Build KMP lps once for anchor pattern[as..as+alen) and stream matches
              (let* ((off (fx- as pstart))
                     (ae (fx+ as alen))
                     (search-end (fx+ max-start off alen))
                     (lps (make-vector alen 0))
                     (w-init (if (fx>= last-lit 0) last-lit as))
                     (w-off (fx- w-init pstart))
                     (w-ch (##string-ref pattern w-init)))
                (let build ((i 1) (k 0))
                  (when (fx< i alen)
                    (let ((pi (##string-ref pattern (fx+ as i))))
                      (let back ((k k))
                        (cond
                         ((eq? pi (##string-ref pattern (fx+ as k)))
                          (let ((k1 (fx1+ k)))
                            (##vector-set! lps i k1)
                            (build (fx1+ i) k1)))
                         ((fx> k 0)
                          (back (##vector-ref lps (fx1- k))))
                         (else
                          (##vector-set! lps i 0)
                          (build (fx1+ i) 0)))))))
                (let search ((i (fx+ sstart off)) (j 0))
                  (if (fx>= i search-end)
                    #f
                    (let ((si (##string-ref str i)))
                      (let step ((j j))
                        (cond
                         ((eq? si (##string-ref pattern (fx+ as j)))
                          (let ((j1 (fx1+ j)))
                            (if (fx= j1 alen)
                              (let ((cand (fx- (fx1+ (fx- i alen)) off)))
                                (if (eq? (##string-ref str (fx+ cand w-off)) w-ch)
                                  (let ((fp1 (%glob-match-anchored-fail pattern pstart as str cand)))
                                    (if (fx< fp1 0)
                                      (let ((fp2 (%glob-match-anchored-fail pattern ae pend str (fx+ cand off alen))))
                                        (if (fx< fp2 0)
                                          cand
                                          (begin
                                            (set! w-off (fx- fp2 pstart))
                                            (set! w-ch (##string-ref pattern fp2))
                                            (search (fx1+ i) (##vector-ref lps (fx1- alen))))))
                                      (begin
                                        (set! w-off (fx- fp1 pstart))
                                        (set! w-ch (##string-ref pattern fp1))
                                        (search (fx1+ i) (##vector-ref lps (fx1- alen))))))
                                  (search (fx1+ i) (##vector-ref lps (fx1- alen)))))
                              (search (fx1+ i) j1))))
                         ((fx> j 0)
                          (step (##vector-ref lps (fx1- j))))
                         (else
                          (search (fx1+ i) 0))))))))))))
         ((eq? (##string-ref pattern p) #\?)
          (let ((rlen (fx- p cur-s)))
            (if (fx> rlen best-len)
              (find-run (fx1+ p) (fx1+ p) cur-s rlen last-lit)
              (find-run (fx1+ p) (fx1+ p) best-s best-len last-lit))))
         (else
          (find-run (fx1+ p) cur-s best-s best-len p)))))))

;; Whether the whole of str matches the glob pattern.
;; Anchored prefix/suffix checks + KMP literal-segment search guarantee O(M + N)
;; worst-case time on literal segments and eliminate quadratic repeating-prefix blowup.
(def (glob-match? (pattern : :string)
                  (str     : :string))
  => :boolean
  (let ((m (string-length pattern))
        (n (string-length str)))
    (declare (not safe))
    ;; Find first '*'
    (let find-first ((p 0))
      (cond
       ((fx= p m)
        ;; No '*': exact length match required
        (and (fx= m n)
             (%glob-match-anchored? pattern 0 m str 0)))
       ((eq? (##string-ref pattern p) #\*)
        ;; Verify leading prefix [0..p) against str[0..p)
        (and (fx<= p n)
             (%glob-match-anchored? pattern 0 p str 0)
             ;; Find last '*' to verify trailing suffix (last..m) first
             (let find-last ((q (fx1- m)))
               (if (eq? (##string-ref pattern q) #\*)
                 (let ((suf-len (fx- m (fx1+ q))))
                   (and (fx<= (fx+ p suf-len) n)
                        (%glob-match-anchored? pattern (fx1+ q) m str (fx- n suf-len))
                        ;; Match each middle segment between first '*' (p) and last '*' (q)
                        (let ((limit (fx- n suf-len)))
                          (let seg-loop ((seg-p (fx1+ p)) (pos p))
                            (cond
                             ((fx>= seg-p q) #t)
                             ((eq? (##string-ref pattern seg-p) #\*)
                              ;; Collapse consecutive '**'
                              (seg-loop (fx1+ seg-p) pos))
                             (else
                              ;; Scan segment end and check if it contains '?'
                              (let scan ((e seg-p) (has-q? #f))
                                (if (or (fx>= e q) (eq? (##string-ref pattern e) #\*))
                                  (let ((found
                                         (if has-q?
                                           (%glob-qmark-find pattern seg-p e str pos limit)
                                           (%glob-kmp-find pattern seg-p e str pos limit))))
                                    (and found
                                         (seg-loop (fx1+ e) (fx+ found (fx- e seg-p)))))
                                  (scan (fx1+ e)
                                        (or has-q? (eq? (##string-ref pattern e) #\?)))))))))))
                 (find-last (fx1- q))))))
       (else
        (find-first (fx1+ p)))))))
