(export hex-test)

(import :std/test
        ./hex)

(def hex-test
  (test-suite "test :std/text/hex"
    (test-case "Hex digit lookup accepts exactly the ASCII digits in either case"
      (let loop ((i 0))
        (when (< i 256)
          (let* ((char (integer->char i))
                 (expected (or (string-index "0123456789ABCDEF" char)
                               (string-index "0123456789abcdef" char))))
            (check (hex-digit-value i) => (or expected 255))
            (check (unhex* char) => expected))
          (loop (1+ i))))
      (check (unhex* (integer->char 256)) => #f))

    (test-case "test hex-decode, hex-encode"
      (check-equal? (hex-decode "1234567890ABCDEF" 1 6) #u8(2 52 86))
      (for-each (match <>
                  ([hex bytes]
                   (check-equal? (hex-decode hex) bytes)
                   (check-equal? (hex-encode bytes) (string-downcase hex))))
                [["1234567890ABCDEF" #u8(18 52 86 120 144 171 205 239)]
                 ["deadbeef" #u8(222 173 190 239)]
                 ["1BADC0DE" #u8(27 173 192 222)]
                 ["" #u8()]
                 ["00" #u8(0)]
                 ["0000" #u8(0 0)]
                 ["61626364" (@bytes "abcd")]
                 ["0d0a" (@bytes "\r\n")]]))))
