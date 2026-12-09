;;; -*- Gerbil -*-
;;; © vyzo
;;; :std/protobuf unit-tests

(import :std/test
        :std/error
        :std/io
        :std/hash/misc
        ./io
        ./macros)
(export protobuf-test)

(extern (this-source-file this-source-file))

(def (with-equal-hash? a b)
  (if (hash-table? a)
    (equal-hash? a b)
    (equal? a b)))

(def (check-marshal-unmarshal obj bio-read-e bio-write-e (eqf equal?))
  (check (unmarshal-protobuf (marshal-protobuf obj bio-write-e)
                             bio-read-e)
         => obj :: eqf))

(def protobuf-test
  (test-suite "test :std/protobuf"
    (test-case "test basic encodings"
      (defmessage Test1
        optional: (a 1 int32))

      (defmessage Test2
        optional: (b 2 string))

      (defmessage Test3
        optional: (c 3 Test1))

      (defmessage Test4
        packed: (d 4 int32))

      (check (marshal-protobuf (Test1 a: 150) BufferedWriter-write-Test1)
             => '#u8(#x08 #x96 #x01))

      (check (marshal-protobuf (Test2 b: "testing") BufferedWriter-write-Test2)
             => '#u8(#x12 #x07 #x74 #x65 #x73 #x74 #x69 #x6e #x67))

      (check (marshal-protobuf (Test3 c: (Test1 a: 150)) BufferedWriter-write-Test3)
             => '#u8(#x1a #x03 #x08 #x96 #x01))

      (check (marshal-protobuf (Test4 d: [3 270 86942]) BufferedWriter-write-Test4)
             => '#u8(#x22 #x06 #x03 #x8E #x02 #x9E #xA7 #x05)))

    (test-case "test marshal/unmarshal"
      (defmessage Test1
        optional: (a 1 int32))

      (defmessage Test2
        optional: (b 2 string))

      (defmessage Test3
        optional: (c 3 Test1))

      (defmessage Test4
        packed: (d 4 int32))

      (defmessage Test5
        repeated: (e 5 Test1))

      (defmessage Test6
        optional: (a 1 sint32)
        optional: (b 2 sint64)
        optional: (c 3 fixed32)
        optional: (d 4 sfixed32)
        optional: (e 5 fixed64)
        optional: (f 6 sfixed64)
        optional: (g 7 float)
        optional: (h 8 double))

      (defmessage Test7
        required: (a 1 bytes))

      (check-marshal-unmarshal (Test1 a: 150)
                               BufferedReader-read-Test1 BufferedWriter-write-Test1)
      (check-marshal-unmarshal (Test2 b: "testing")
                               BufferedReader-read-Test2 BufferedWriter-write-Test2)
      (check-marshal-unmarshal (Test3 c: (Test1 a: 150))
                               BufferedReader-read-Test3 BufferedWriter-write-Test3)
      (check-marshal-unmarshal (Test4 d: [3 270 86942])
                               BufferedReader-read-Test4 BufferedWriter-write-Test4)
      (check-marshal-unmarshal (Test5 e: [(Test1 a: 150) (Test1 a: 300)])
                               BufferedReader-read-Test5 BufferedWriter-write-Test5)
      (check-marshal-unmarshal (Test6 a: -3 b: -5 c: 10 d: -20 e: 100 f: -100 g: 3.5 h: 7.0)
                               BufferedReader-read-Test6 BufferedWriter-write-Test6)
      (check-marshal-unmarshal (Test7 a: #u8(1 2 3))
                               BufferedReader-read-Test7 BufferedWriter-write-Test7)
      )

    (test-case "test enum"
      (defenum E
        (a 1)
        (b 2)
        (c 3))

      (defmessage A
        optional: (a 1 E))

      (check-marshal-unmarshal (A a: 'a)
                               BufferedReader-read-A BufferedWriter-write-A)
      (check-marshal-unmarshal (A a: 'b)
                               BufferedReader-read-A BufferedWriter-write-A)
      (check-marshal-unmarshal (A a: 'c)
                               BufferedReader-read-A BufferedWriter-write-A))

    (test-case "test oneof"
      (defmessage A
        oneof: (a (s 1 string) (i 2 int32)))

      (check-marshal-unmarshal (A a: (cons s: "abc"))
                               BufferedReader-read-A BufferedWriter-write-A)
      (check-marshal-unmarshal (A a: (cons i: 123))
                               BufferedReader-read-A BufferedWriter-write-A))

    (test-case "test map"
      (defmessage A
        optional: (a 1 string)
        optional: (b 2 int32))

      (defmessage B
        map: (c 1 string A))

      (check-marshal-unmarshal (B c: (hash ("a" (A a: "a" b: 1)) ("b" (A a: "b" b: 2))))
                               BufferedReader-read-B BufferedWriter-write-B
                               (lambda (x y)
                                 (andmap with-equal-hash?
                                         (struct->list x)
                                         (struct->list y)))))

    (test-case "test parser"
      (check (gx#import-module (path-expand "potpourri-test.proto"
                                 (path-directory (this-source-file))))
             ? gx#module-context?))

    (test-case "test import"
      (check (gx#import-module (path-expand "potpourri-test2.proto"
                                 (path-directory (this-source-file))))
             ? gx#module-context?))

    (test-case "M20 uint64 >= 2^63, 10-byte varint cap, boolean varint, truncated float, delimited limits"
      (defmessage U64Msg
        optional: (u 1 uint64)
        optional: (b 2 bool)
        optional: (f 3 float)
        optional: (d 4 double))
      (let ((big-u64 (- (expt 2 64) 1)))
        (check-marshal-unmarshal (U64Msg u: big-u64 b: #t f: 1.5 d: -2.25)
                                 BufferedReader-read-U64Msg BufferedWriter-write-U64Msg))
      ;; 11-byte overlong varint rejected cleanly
      (check-exception
       (unmarshal-protobuf '#u8(#x08 #x80 #x80 #x80 #x80 #x80 #x80 #x80 #x80 #x80 #x80 #x01)
                           BufferedReader-read-U64Msg)
       io-error?)
      ;; Truncated float / double raises PrematureEndOfInput (no silent zero-padding)
      (check-exception
       (unmarshal-protobuf '#u8(#x1d #x01 #x02) BufferedReader-read-U64Msg)
       PrematureEndOfInput?)
      (check-exception
       (unmarshal-protobuf '#u8(#x21 #x01 #x02 #x03 #x04) BufferedReader-read-U64Msg)
       PrematureEndOfInput?)
      ;; Multi-byte varint boolean (0x80 0x01 == 128 => #t)
      (let ((m (unmarshal-protobuf '#u8(#x10 #x80 #x01) BufferedReader-read-U64Msg)))
        (check (U64Msg-b m) => #t))
      ;; M24: wire-type mismatch rejection & int64 range guard in write-varint*
      ;; field 1 (uint64, expects VARINT=0) encoded with wire tag FIXED32=5 (#x0d)
      (check-exception
       (unmarshal-protobuf '#u8(#x0d #x01 #x02 #x03 #x04) BufferedReader-read-U64Msg)
       IOError?)
      (check-exception
       (marshal-protobuf (expt 2 63) BufferedWriter-write-varint*)
       ContractViolation?)
      (check-exception
       (marshal-protobuf (- (- (expt 2 63)) 1) BufferedWriter-write-varint*)
       ContractViolation?)
      ;; M26: truncated packed field, invalid 10th-byte varint skip, field number 0 rejection
      (check-exception
       (let ((r (open-buffered-reader '#u8(5 1 2))))
         (BufferedReader-read-packed r BufferedReader-read-varuint64))
       PrematureEndOfInput?)
      (check-exception
       (let ((r (open-buffered-reader '#u8(#x80 #x80 #x80 #x80 #x80 #x80 #x80 #x80 #x80 #x02))))
         (BufferedReader-skip-varint r))
       IOError?)
      (check-exception
       (let ((r (open-buffered-reader '#u8(0))))
         (BufferedReader-read-field r))
       IOError?))

    (test-case "M28: 32-bit scalar varint codecs enforce int32/uint32/sint32 bounds"
      (defmessage Pb32
        optional: (i 1 int32)
        optional: (u 2 uint32)
        optional: (s 3 sint32))
      (let ((min32 (- (expt 2 31)))
            (max32 (- (expt 2 31) 1))
            (maxu32 (- (expt 2 32) 1)))
        (check-marshal-unmarshal (Pb32 i: min32 u: maxu32 s: min32)
                                 BufferedReader-read-Pb32 BufferedWriter-write-Pb32)
        (check-marshal-unmarshal (Pb32 i: max32 u: 0 s: max32)
                                 BufferedReader-read-Pb32 BufferedWriter-write-Pb32)
        ;; Negative int32 encodes as 10-byte sign-extended two's complement varint (+ 1 tag byte = 11).
        (check (u8vector-length (marshal-protobuf (Pb32 i: -1) BufferedWriter-write-Pb32)) => 11)
        ;; Negative sint32 uses compact 32-bit zigzag (<= 5 bytes + 1 tag byte = 6).
        (check (u8vector-length (marshal-protobuf (Pb32 s: min32) BufferedWriter-write-Pb32)) => 6)
        ;; Out-of-range writes raise ContractViolation.
        (check-exception (marshal-protobuf (Pb32 i: (expt 2 31)) BufferedWriter-write-Pb32) ContractViolation?)
        (check-exception (marshal-protobuf (Pb32 i: (- min32 1)) BufferedWriter-write-Pb32) ContractViolation?)
        (check-exception (marshal-protobuf (Pb32 u: (expt 2 32)) BufferedWriter-write-Pb32) ContractViolation?)
        (check-exception (marshal-protobuf (Pb32 u: -1) BufferedWriter-write-Pb32) ContractViolation?)
        (check-exception (marshal-protobuf (Pb32 s: (expt 2 31)) BufferedWriter-write-Pb32) ContractViolation?)
        (check-exception (marshal-protobuf (Pb32 s: (- min32 1)) BufferedWriter-write-Pb32) ContractViolation?)
        ;; Out-of-range wire varints raise IOError on decode.
        (let ((over-u32 (marshal-protobuf (expt 2 32) BufferedWriter-write-varuint64)))
          (check-exception (unmarshal-protobuf over-u32 BufferedReader-read-varuint32) IOError?)
          (check-exception (unmarshal-protobuf over-u32 BufferedReader-read-varint32) IOError?)
          (check-exception (unmarshal-protobuf over-u32 BufferedReader-read-varint-zigzag32) IOError?))))

    ))
