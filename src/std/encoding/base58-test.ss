(export base58-test)
(import
  :std/test
  :std/error
  ./base58)

(def base58-test
  (test-suite "test :std/text/base58"
    (test-case "test base58-decode, base58-encode"
      (for-each (match <> ([str bytes]
                           (check-equal? (base58-decode str) bytes)
                           (check-equal? (base58-encode bytes) str)))
                [["123456789ABCDEFabcdef" #u8(0 163 89 140 109 105 107 241 109 67 181 205 111 52 208)]
                 ["ToastedCheeseSandwich" #u8(3 190 11 230 157 37 194 9 165 223 221 144 36 40 180 106)]
                 ["1Mistake99Prob1ems" #u8(0 4 74 24 171 130 219 235 172 113 26 234 188 126)]
                 ["16Uiu2HAmUXHHL7qEMNmwgynPF3GLGjo8n72TDnMPAgAFYPmnfpv8" #u8(0 37 8 2 18 33 3 235 193 125 55 15 184 96 250 206 87 185 196 180 142 51 120 96 78 195 51 232 148 176 47 140 17 62 124 35 37 197 229)]
                 ["" #u8()]
                 ["1" #u8(0)]
                 ["11" #u8(0 0)]
                 ["3VNr6P" (@bytes "abcd")]
                 ["zZ" (@bytes "\r\n")]]))
    (test-case "base58 validation"
      (for-each
       (lambda (ab)
         (for-each
          (lambda (str) (check (base58-valid? str 0 (string-length str) ab) => #t))
          '("" "1" "11" "123456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz"))
         (for-each
          (lambda (str) (check (base58-valid? str 0 (string-length str) ab) => #f))
          '("0" "O" "I" "l" "abc!" "abc=" "abc " "abc\n" "\x80;")))
       (list base58-btc-alphabet base58-flickr-alphabet))
      (check (base58-valid? "1") => #t)
      (check (base58-valid? "!123?" 1 4) => #t)
      (check (base58-valid? "!123" 1) => #t)
      (check (base58-valid? "!" 1 1) => #t)
      (check (base58-valid? "!123?" 1 5) => #f))
    (test-case "base58 validation bounds"
      (check-exception (base58-valid? "abc" -1) ContractViolation?)
      (check-exception (base58-valid? "abc" 2 1) ContractViolation?)
      (check-exception (base58-valid? "abc" 0 4) ContractViolation?)
      (check-exception (base58-valid? "abc" 4) ContractViolation?)
      (check-exception (base58-valid? "abc" 0 -1) ContractViolation?)
      (check-exception (base58-valid? "abc" 1/2) ContractViolation?)
      (check-exception (base58-valid? "abc" 0 1/2) ContractViolation?))
    (test-case "base58 type contracts, slice decode, and round-trip sweep"
      (check-exception (base58-encode "not-u8vector") ContractViolation?)
      (check-exception (base58-decode #u8(1 2 3)) ContractViolation?)
      (check-equal? (base58-decode "!3VNr6P?" base58-btc-alphabet 1 7) (@bytes "abcd"))
      ;; Sweep lengths 0..68 covering all mod-4 lead sizes, multi-limb carries, and leading zeros
      (let loop ((n 0))
        (when (fx<= n 68)
          (let ((buf (make-u8vector n)))
            (let fill ((i 0))
              (when (fx< i n)
                (u8vector-set! buf i (fxand (fx+ (fx* i 53) n) #xff))
                (fill (fx+ i 1))))
            (let ((enc (base58-encode buf)))
              (check (base58-valid? enc) => #t)
              (check-equal? (base58-decode enc) buf)))
          (loop (fx+ n 1))))
      ;; M26: subquadratic divide-and-conquer path (>128 bytes) with leading zeros & all-zeros
      (for-each
       (lambda (n)
         (let ((buf (make-u8vector n 0)))
           (let fill ((i 5))
             (when (fx< i n)
               (u8vector-set! buf i (fxand (fx+ (fx* i 97) 13) #xff))
               (fill (fx+ i 1))))
           (let ((enc (base58-encode buf)))
             (check (base58-valid? enc) => #t)
             (check-equal? (base58-decode enc) buf))))
       '(129 130 256 1024 4096 70000)))))
