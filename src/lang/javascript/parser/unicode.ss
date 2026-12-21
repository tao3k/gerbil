;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; what ECMAScript needs of Unicode: the characters of identifiers, and names of properties
;;;
;;; ECMA-262, 17th edition, 12.7 Names and Keywords:
;;;
;;;   UnicodeIDStart ::
;;;     any Unicode code point with the Unicode property “ID_Start”
;;;   UnicodeIDContinue ::
;;;     any Unicode code point with the Unicode property “ID_Continue”
;;;
;;; The tables are of Unicode 17.0, from \p{ID_Start} and \p{ID_Continue} of Node.js.
(import (only-in :gerbil/runtime/hash HashTable))
(export id-start-char?
        id-part-char?
        general-categories
        scripts
        binary-properties
        properties-of-strings)

;; IdentifierStartChar :: UnicodeIDStart | `$` | `_`
(def (id-start-char? (c : :char))
  => :boolean
  (let (n (char->integer c))
    (if (fx< n 128)
      (or (fx<= 97 n 122) (fx<= 65 n 90) (fx= n 36) (fx= n 95))
      (in-ranges? n id-start))))

;; IdentifierPartChar :: UnicodeIDContinue | `$`
(def (id-part-char? (c : :char))
  => :boolean
  (let (n (char->integer c))
    (if (fx< n 128)
      (or (fx<= 97 n 122) (fx<= 65 n 90) (fx<= 48 n 57) (fx= n 95) (fx= n 36))
      (or (in-ranges? n id-start)
          (in-ranges? n id-continue)))))

;; Is `n` in one of the ranges? These are in order, each with its first and last one.
(def (in-ranges? (n : :fixnum) (ranges : :vector))
  => :boolean
  (let loop ((low 0) (high (fxquotient (vector-length ranges) 2)))
    (and (fx< low high)
         (let* ((middle (fxquotient (fx+ low high) 2))
                (i (fx* middle 2)))
           (cond
            ((fx< n (vector-ref ranges i))         (loop low middle))
            ((fx> n (vector-ref ranges (fx1+ i)))  (loop (fx1+ middle) high))
            (else #t))))))

;; ID_Start, without ASCII
(def id-start
  '#(
    #xaa #xaa #xb5 #xb5 #xba #xba #xc0 #xd6 #xd8 #xf6 #xf8 #x2c1 #x2c6 #x2d1 #x2e0 #x2e4
    #x2ec #x2ec #x2ee #x2ee #x370 #x374 #x376 #x377 #x37a #x37d #x37f #x37f #x386 #x386
    #x388 #x38a #x38c #x38c #x38e #x3a1 #x3a3 #x3f5 #x3f7 #x481 #x48a #x52f #x531 #x556
    #x559 #x559 #x560 #x588 #x5d0 #x5ea #x5ef #x5f2 #x620 #x64a #x66e #x66f #x671 #x6d3
    #x6d5 #x6d5 #x6e5 #x6e6 #x6ee #x6ef #x6fa #x6fc #x6ff #x6ff #x710 #x710 #x712 #x72f
    #x74d #x7a5 #x7b1 #x7b1 #x7ca #x7ea #x7f4 #x7f5 #x7fa #x7fa #x800 #x815 #x81a #x81a
    #x824 #x824 #x828 #x828 #x840 #x858 #x860 #x86a #x870 #x887 #x889 #x88f #x8a0 #x8c9
    #x904 #x939 #x93d #x93d #x950 #x950 #x958 #x961 #x971 #x980 #x985 #x98c #x98f #x990
    #x993 #x9a8 #x9aa #x9b0 #x9b2 #x9b2 #x9b6 #x9b9 #x9bd #x9bd #x9ce #x9ce #x9dc #x9dd
    #x9df #x9e1 #x9f0 #x9f1 #x9fc #x9fc #xa05 #xa0a #xa0f #xa10 #xa13 #xa28 #xa2a #xa30
    #xa32 #xa33 #xa35 #xa36 #xa38 #xa39 #xa59 #xa5c #xa5e #xa5e #xa72 #xa74 #xa85 #xa8d
    #xa8f #xa91 #xa93 #xaa8 #xaaa #xab0 #xab2 #xab3 #xab5 #xab9 #xabd #xabd #xad0 #xad0
    #xae0 #xae1 #xaf9 #xaf9 #xb05 #xb0c #xb0f #xb10 #xb13 #xb28 #xb2a #xb30 #xb32 #xb33
    #xb35 #xb39 #xb3d #xb3d #xb5c #xb5d #xb5f #xb61 #xb71 #xb71 #xb83 #xb83 #xb85 #xb8a
    #xb8e #xb90 #xb92 #xb95 #xb99 #xb9a #xb9c #xb9c #xb9e #xb9f #xba3 #xba4 #xba8 #xbaa
    #xbae #xbb9 #xbd0 #xbd0 #xc05 #xc0c #xc0e #xc10 #xc12 #xc28 #xc2a #xc39 #xc3d #xc3d
    #xc58 #xc5a #xc5c #xc5d #xc60 #xc61 #xc80 #xc80 #xc85 #xc8c #xc8e #xc90 #xc92 #xca8
    #xcaa #xcb3 #xcb5 #xcb9 #xcbd #xcbd #xcdc #xcde #xce0 #xce1 #xcf1 #xcf2 #xd04 #xd0c
    #xd0e #xd10 #xd12 #xd3a #xd3d #xd3d #xd4e #xd4e #xd54 #xd56 #xd5f #xd61 #xd7a #xd7f
    #xd85 #xd96 #xd9a #xdb1 #xdb3 #xdbb #xdbd #xdbd #xdc0 #xdc6 #xe01 #xe30 #xe32 #xe33
    #xe40 #xe46 #xe81 #xe82 #xe84 #xe84 #xe86 #xe8a #xe8c #xea3 #xea5 #xea5 #xea7 #xeb0
    #xeb2 #xeb3 #xebd #xebd #xec0 #xec4 #xec6 #xec6 #xedc #xedf #xf00 #xf00 #xf40 #xf47
    #xf49 #xf6c #xf88 #xf8c #x1000 #x102a #x103f #x103f #x1050 #x1055 #x105a #x105d
    #x1061 #x1061 #x1065 #x1066 #x106e #x1070 #x1075 #x1081 #x108e #x108e #x10a0 #x10c5
    #x10c7 #x10c7 #x10cd #x10cd #x10d0 #x10fa #x10fc #x1248 #x124a #x124d #x1250 #x1256
    #x1258 #x1258 #x125a #x125d #x1260 #x1288 #x128a #x128d #x1290 #x12b0 #x12b2 #x12b5
    #x12b8 #x12be #x12c0 #x12c0 #x12c2 #x12c5 #x12c8 #x12d6 #x12d8 #x1310 #x1312 #x1315
    #x1318 #x135a #x1380 #x138f #x13a0 #x13f5 #x13f8 #x13fd #x1401 #x166c #x166f #x167f
    #x1681 #x169a #x16a0 #x16ea #x16ee #x16f8 #x1700 #x1711 #x171f #x1731 #x1740 #x1751
    #x1760 #x176c #x176e #x1770 #x1780 #x17b3 #x17d7 #x17d7 #x17dc #x17dc #x1820 #x1878
    #x1880 #x18a8 #x18aa #x18aa #x18b0 #x18f5 #x1900 #x191e #x1950 #x196d #x1970 #x1974
    #x1980 #x19ab #x19b0 #x19c9 #x1a00 #x1a16 #x1a20 #x1a54 #x1aa7 #x1aa7 #x1b05 #x1b33
    #x1b45 #x1b4c #x1b83 #x1ba0 #x1bae #x1baf #x1bba #x1be5 #x1c00 #x1c23 #x1c4d #x1c4f
    #x1c5a #x1c7d #x1c80 #x1c8a #x1c90 #x1cba #x1cbd #x1cbf #x1ce9 #x1cec #x1cee #x1cf3
    #x1cf5 #x1cf6 #x1cfa #x1cfa #x1d00 #x1dbf #x1e00 #x1f15 #x1f18 #x1f1d #x1f20 #x1f45
    #x1f48 #x1f4d #x1f50 #x1f57 #x1f59 #x1f59 #x1f5b #x1f5b #x1f5d #x1f5d #x1f5f #x1f7d
    #x1f80 #x1fb4 #x1fb6 #x1fbc #x1fbe #x1fbe #x1fc2 #x1fc4 #x1fc6 #x1fcc #x1fd0 #x1fd3
    #x1fd6 #x1fdb #x1fe0 #x1fec #x1ff2 #x1ff4 #x1ff6 #x1ffc #x2071 #x2071 #x207f #x207f
    #x2090 #x209c #x2102 #x2102 #x2107 #x2107 #x210a #x2113 #x2115 #x2115 #x2118 #x211d
    #x2124 #x2124 #x2126 #x2126 #x2128 #x2128 #x212a #x2139 #x213c #x213f #x2145 #x2149
    #x214e #x214e #x2160 #x2188 #x2c00 #x2ce4 #x2ceb #x2cee #x2cf2 #x2cf3 #x2d00 #x2d25
    #x2d27 #x2d27 #x2d2d #x2d2d #x2d30 #x2d67 #x2d6f #x2d6f #x2d80 #x2d96 #x2da0 #x2da6
    #x2da8 #x2dae #x2db0 #x2db6 #x2db8 #x2dbe #x2dc0 #x2dc6 #x2dc8 #x2dce #x2dd0 #x2dd6
    #x2dd8 #x2dde #x3005 #x3007 #x3021 #x3029 #x3031 #x3035 #x3038 #x303c #x3041 #x3096
    #x309b #x309f #x30a1 #x30fa #x30fc #x30ff #x3105 #x312f #x3131 #x318e #x31a0 #x31bf
    #x31f0 #x31ff #x3400 #x4dbf #x4e00 #xa48c #xa4d0 #xa4fd #xa500 #xa60c #xa610 #xa61f
    #xa62a #xa62b #xa640 #xa66e #xa67f #xa69d #xa6a0 #xa6ef #xa717 #xa71f #xa722 #xa788
    #xa78b #xa7dc #xa7f1 #xa801 #xa803 #xa805 #xa807 #xa80a #xa80c #xa822 #xa840 #xa873
    #xa882 #xa8b3 #xa8f2 #xa8f7 #xa8fb #xa8fb #xa8fd #xa8fe #xa90a #xa925 #xa930 #xa946
    #xa960 #xa97c #xa984 #xa9b2 #xa9cf #xa9cf #xa9e0 #xa9e4 #xa9e6 #xa9ef #xa9fa #xa9fe
    #xaa00 #xaa28 #xaa40 #xaa42 #xaa44 #xaa4b #xaa60 #xaa76 #xaa7a #xaa7a #xaa7e #xaaaf
    #xaab1 #xaab1 #xaab5 #xaab6 #xaab9 #xaabd #xaac0 #xaac0 #xaac2 #xaac2 #xaadb #xaadd
    #xaae0 #xaaea #xaaf2 #xaaf4 #xab01 #xab06 #xab09 #xab0e #xab11 #xab16 #xab20 #xab26
    #xab28 #xab2e #xab30 #xab5a #xab5c #xab69 #xab70 #xabe2 #xac00 #xd7a3 #xd7b0 #xd7c6
    #xd7cb #xd7fb #xf900 #xfa6d #xfa70 #xfad9 #xfb00 #xfb06 #xfb13 #xfb17 #xfb1d #xfb1d
    #xfb1f #xfb28 #xfb2a #xfb36 #xfb38 #xfb3c #xfb3e #xfb3e #xfb40 #xfb41 #xfb43 #xfb44
    #xfb46 #xfbb1 #xfbd3 #xfd3d #xfd50 #xfd8f #xfd92 #xfdc7 #xfdf0 #xfdfb #xfe70 #xfe74
    #xfe76 #xfefc #xff21 #xff3a #xff41 #xff5a #xff66 #xffbe #xffc2 #xffc7 #xffca #xffcf
    #xffd2 #xffd7 #xffda #xffdc #x10000 #x1000b #x1000d #x10026 #x10028 #x1003a #x1003c
    #x1003d #x1003f #x1004d #x10050 #x1005d #x10080 #x100fa #x10140 #x10174 #x10280
    #x1029c #x102a0 #x102d0 #x10300 #x1031f #x1032d #x1034a #x10350 #x10375 #x10380
    #x1039d #x103a0 #x103c3 #x103c8 #x103cf #x103d1 #x103d5 #x10400 #x1049d #x104b0
    #x104d3 #x104d8 #x104fb #x10500 #x10527 #x10530 #x10563 #x10570 #x1057a #x1057c
    #x1058a #x1058c #x10592 #x10594 #x10595 #x10597 #x105a1 #x105a3 #x105b1 #x105b3
    #x105b9 #x105bb #x105bc #x105c0 #x105f3 #x10600 #x10736 #x10740 #x10755 #x10760
    #x10767 #x10780 #x10785 #x10787 #x107b0 #x107b2 #x107ba #x10800 #x10805 #x10808
    #x10808 #x1080a #x10835 #x10837 #x10838 #x1083c #x1083c #x1083f #x10855 #x10860
    #x10876 #x10880 #x1089e #x108e0 #x108f2 #x108f4 #x108f5 #x10900 #x10915 #x10920
    #x10939 #x10940 #x10959 #x10980 #x109b7 #x109be #x109bf #x10a00 #x10a00 #x10a10
    #x10a13 #x10a15 #x10a17 #x10a19 #x10a35 #x10a60 #x10a7c #x10a80 #x10a9c #x10ac0
    #x10ac7 #x10ac9 #x10ae4 #x10b00 #x10b35 #x10b40 #x10b55 #x10b60 #x10b72 #x10b80
    #x10b91 #x10c00 #x10c48 #x10c80 #x10cb2 #x10cc0 #x10cf2 #x10d00 #x10d23 #x10d4a
    #x10d65 #x10d6f #x10d85 #x10e80 #x10ea9 #x10eb0 #x10eb1 #x10ec2 #x10ec7 #x10f00
    #x10f1c #x10f27 #x10f27 #x10f30 #x10f45 #x10f70 #x10f81 #x10fb0 #x10fc4 #x10fe0
    #x10ff6 #x11003 #x11037 #x11071 #x11072 #x11075 #x11075 #x11083 #x110af #x110d0
    #x110e8 #x11103 #x11126 #x11144 #x11144 #x11147 #x11147 #x11150 #x11172 #x11176
    #x11176 #x11183 #x111b2 #x111c1 #x111c4 #x111da #x111da #x111dc #x111dc #x11200
    #x11211 #x11213 #x1122b #x1123f #x11240 #x11280 #x11286 #x11288 #x11288 #x1128a
    #x1128d #x1128f #x1129d #x1129f #x112a8 #x112b0 #x112de #x11305 #x1130c #x1130f
    #x11310 #x11313 #x11328 #x1132a #x11330 #x11332 #x11333 #x11335 #x11339 #x1133d
    #x1133d #x11350 #x11350 #x1135d #x11361 #x11380 #x11389 #x1138b #x1138b #x1138e
    #x1138e #x11390 #x113b5 #x113b7 #x113b7 #x113d1 #x113d1 #x113d3 #x113d3 #x11400
    #x11434 #x11447 #x1144a #x1145f #x11461 #x11480 #x114af #x114c4 #x114c5 #x114c7
    #x114c7 #x11580 #x115ae #x115d8 #x115db #x11600 #x1162f #x11644 #x11644 #x11680
    #x116aa #x116b8 #x116b8 #x11700 #x1171a #x11740 #x11746 #x11800 #x1182b #x118a0
    #x118df #x118ff #x11906 #x11909 #x11909 #x1190c #x11913 #x11915 #x11916 #x11918
    #x1192f #x1193f #x1193f #x11941 #x11941 #x119a0 #x119a7 #x119aa #x119d0 #x119e1
    #x119e1 #x119e3 #x119e3 #x11a00 #x11a00 #x11a0b #x11a32 #x11a3a #x11a3a #x11a50
    #x11a50 #x11a5c #x11a89 #x11a9d #x11a9d #x11ab0 #x11af8 #x11bc0 #x11be0 #x11c00
    #x11c08 #x11c0a #x11c2e #x11c40 #x11c40 #x11c72 #x11c8f #x11d00 #x11d06 #x11d08
    #x11d09 #x11d0b #x11d30 #x11d46 #x11d46 #x11d60 #x11d65 #x11d67 #x11d68 #x11d6a
    #x11d89 #x11d98 #x11d98 #x11db0 #x11ddb #x11ee0 #x11ef2 #x11f02 #x11f02 #x11f04
    #x11f10 #x11f12 #x11f33 #x11fb0 #x11fb0 #x12000 #x12399 #x12400 #x1246e #x12480
    #x12543 #x12f90 #x12ff0 #x13000 #x1342f #x13441 #x13446 #x13460 #x143fa #x14400
    #x14646 #x16100 #x1611d #x16800 #x16a38 #x16a40 #x16a5e #x16a70 #x16abe #x16ad0
    #x16aed #x16b00 #x16b2f #x16b40 #x16b43 #x16b63 #x16b77 #x16b7d #x16b8f #x16d40
    #x16d6c #x16e40 #x16e7f #x16ea0 #x16eb8 #x16ebb #x16ed3 #x16f00 #x16f4a #x16f50
    #x16f50 #x16f93 #x16f9f #x16fe0 #x16fe1 #x16fe3 #x16fe3 #x16ff2 #x16ff6 #x17000
    #x18cd5 #x18cff #x18d1e #x18d80 #x18df2 #x1aff0 #x1aff3 #x1aff5 #x1affb #x1affd
    #x1affe #x1b000 #x1b122 #x1b132 #x1b132 #x1b150 #x1b152 #x1b155 #x1b155 #x1b164
    #x1b167 #x1b170 #x1b2fb #x1bc00 #x1bc6a #x1bc70 #x1bc7c #x1bc80 #x1bc88 #x1bc90
    #x1bc99 #x1d400 #x1d454 #x1d456 #x1d49c #x1d49e #x1d49f #x1d4a2 #x1d4a2 #x1d4a5
    #x1d4a6 #x1d4a9 #x1d4ac #x1d4ae #x1d4b9 #x1d4bb #x1d4bb #x1d4bd #x1d4c3 #x1d4c5
    #x1d505 #x1d507 #x1d50a #x1d50d #x1d514 #x1d516 #x1d51c #x1d51e #x1d539 #x1d53b
    #x1d53e #x1d540 #x1d544 #x1d546 #x1d546 #x1d54a #x1d550 #x1d552 #x1d6a5 #x1d6a8
    #x1d6c0 #x1d6c2 #x1d6da #x1d6dc #x1d6fa #x1d6fc #x1d714 #x1d716 #x1d734 #x1d736
    #x1d74e #x1d750 #x1d76e #x1d770 #x1d788 #x1d78a #x1d7a8 #x1d7aa #x1d7c2 #x1d7c4
    #x1d7cb #x1df00 #x1df1e #x1df25 #x1df2a #x1e030 #x1e06d #x1e100 #x1e12c #x1e137
    #x1e13d #x1e14e #x1e14e #x1e290 #x1e2ad #x1e2c0 #x1e2eb #x1e4d0 #x1e4eb #x1e5d0
    #x1e5ed #x1e5f0 #x1e5f0 #x1e6c0 #x1e6de #x1e6e0 #x1e6e2 #x1e6e4 #x1e6e5 #x1e6e7
    #x1e6ed #x1e6f0 #x1e6f4 #x1e6fe #x1e6ff #x1e7e0 #x1e7e6 #x1e7e8 #x1e7eb #x1e7ed
    #x1e7ee #x1e7f0 #x1e7fe #x1e800 #x1e8c4 #x1e900 #x1e943 #x1e94b #x1e94b #x1ee00
    #x1ee03 #x1ee05 #x1ee1f #x1ee21 #x1ee22 #x1ee24 #x1ee24 #x1ee27 #x1ee27 #x1ee29
    #x1ee32 #x1ee34 #x1ee37 #x1ee39 #x1ee39 #x1ee3b #x1ee3b #x1ee42 #x1ee42 #x1ee47
    #x1ee47 #x1ee49 #x1ee49 #x1ee4b #x1ee4b #x1ee4d #x1ee4f #x1ee51 #x1ee52 #x1ee54
    #x1ee54 #x1ee57 #x1ee57 #x1ee59 #x1ee59 #x1ee5b #x1ee5b #x1ee5d #x1ee5d #x1ee5f
    #x1ee5f #x1ee61 #x1ee62 #x1ee64 #x1ee64 #x1ee67 #x1ee6a #x1ee6c #x1ee72 #x1ee74
    #x1ee77 #x1ee79 #x1ee7c #x1ee7e #x1ee7e #x1ee80 #x1ee89 #x1ee8b #x1ee9b #x1eea1
    #x1eea3 #x1eea5 #x1eea9 #x1eeab #x1eebb #x20000 #x2a6df #x2a700 #x2b81d #x2b820
    #x2cead #x2ceb0 #x2ebe0 #x2ebf0 #x2ee5d #x2f800 #x2fa1d #x30000 #x3134a #x31350
    #x33479))

;; ID_Continue, without ID_Start and ASCII
(def id-continue
  '#(
    #xb7 #xb7 #x300 #x36f #x387 #x387 #x483 #x487 #x591 #x5bd #x5bf #x5bf #x5c1 #x5c2
    #x5c4 #x5c5 #x5c7 #x5c7 #x610 #x61a #x64b #x669 #x670 #x670 #x6d6 #x6dc #x6df #x6e4
    #x6e7 #x6e8 #x6ea #x6ed #x6f0 #x6f9 #x711 #x711 #x730 #x74a #x7a6 #x7b0 #x7c0 #x7c9
    #x7eb #x7f3 #x7fd #x7fd #x816 #x819 #x81b #x823 #x825 #x827 #x829 #x82d #x859 #x85b
    #x897 #x89f #x8ca #x8e1 #x8e3 #x903 #x93a #x93c #x93e #x94f #x951 #x957 #x962 #x963
    #x966 #x96f #x981 #x983 #x9bc #x9bc #x9be #x9c4 #x9c7 #x9c8 #x9cb #x9cd #x9d7 #x9d7
    #x9e2 #x9e3 #x9e6 #x9ef #x9fe #x9fe #xa01 #xa03 #xa3c #xa3c #xa3e #xa42 #xa47 #xa48
    #xa4b #xa4d #xa51 #xa51 #xa66 #xa71 #xa75 #xa75 #xa81 #xa83 #xabc #xabc #xabe #xac5
    #xac7 #xac9 #xacb #xacd #xae2 #xae3 #xae6 #xaef #xafa #xaff #xb01 #xb03 #xb3c #xb3c
    #xb3e #xb44 #xb47 #xb48 #xb4b #xb4d #xb55 #xb57 #xb62 #xb63 #xb66 #xb6f #xb82 #xb82
    #xbbe #xbc2 #xbc6 #xbc8 #xbca #xbcd #xbd7 #xbd7 #xbe6 #xbef #xc00 #xc04 #xc3c #xc3c
    #xc3e #xc44 #xc46 #xc48 #xc4a #xc4d #xc55 #xc56 #xc62 #xc63 #xc66 #xc6f #xc81 #xc83
    #xcbc #xcbc #xcbe #xcc4 #xcc6 #xcc8 #xcca #xccd #xcd5 #xcd6 #xce2 #xce3 #xce6 #xcef
    #xcf3 #xcf3 #xd00 #xd03 #xd3b #xd3c #xd3e #xd44 #xd46 #xd48 #xd4a #xd4d #xd57 #xd57
    #xd62 #xd63 #xd66 #xd6f #xd81 #xd83 #xdca #xdca #xdcf #xdd4 #xdd6 #xdd6 #xdd8 #xddf
    #xde6 #xdef #xdf2 #xdf3 #xe31 #xe31 #xe34 #xe3a #xe47 #xe4e #xe50 #xe59 #xeb1 #xeb1
    #xeb4 #xebc #xec8 #xece #xed0 #xed9 #xf18 #xf19 #xf20 #xf29 #xf35 #xf35 #xf37 #xf37
    #xf39 #xf39 #xf3e #xf3f #xf71 #xf84 #xf86 #xf87 #xf8d #xf97 #xf99 #xfbc #xfc6 #xfc6
    #x102b #x103e #x1040 #x1049 #x1056 #x1059 #x105e #x1060 #x1062 #x1064 #x1067 #x106d
    #x1071 #x1074 #x1082 #x108d #x108f #x109d #x135d #x135f #x1369 #x1371 #x1712 #x1715
    #x1732 #x1734 #x1752 #x1753 #x1772 #x1773 #x17b4 #x17d3 #x17dd #x17dd #x17e0 #x17e9
    #x180b #x180d #x180f #x1819 #x18a9 #x18a9 #x1920 #x192b #x1930 #x193b #x1946 #x194f
    #x19d0 #x19da #x1a17 #x1a1b #x1a55 #x1a5e #x1a60 #x1a7c #x1a7f #x1a89 #x1a90 #x1a99
    #x1ab0 #x1abd #x1abf #x1add #x1ae0 #x1aeb #x1b00 #x1b04 #x1b34 #x1b44 #x1b50 #x1b59
    #x1b6b #x1b73 #x1b80 #x1b82 #x1ba1 #x1bad #x1bb0 #x1bb9 #x1be6 #x1bf3 #x1c24 #x1c37
    #x1c40 #x1c49 #x1c50 #x1c59 #x1cd0 #x1cd2 #x1cd4 #x1ce8 #x1ced #x1ced #x1cf4 #x1cf4
    #x1cf7 #x1cf9 #x1dc0 #x1dff #x200c #x200d #x203f #x2040 #x2054 #x2054 #x20d0 #x20dc
    #x20e1 #x20e1 #x20e5 #x20f0 #x2cef #x2cf1 #x2d7f #x2d7f #x2de0 #x2dff #x302a #x302f
    #x3099 #x309a #x30fb #x30fb #xa620 #xa629 #xa66f #xa66f #xa674 #xa67d #xa69e #xa69f
    #xa6f0 #xa6f1 #xa802 #xa802 #xa806 #xa806 #xa80b #xa80b #xa823 #xa827 #xa82c #xa82c
    #xa880 #xa881 #xa8b4 #xa8c5 #xa8d0 #xa8d9 #xa8e0 #xa8f1 #xa8ff #xa909 #xa926 #xa92d
    #xa947 #xa953 #xa980 #xa983 #xa9b3 #xa9c0 #xa9d0 #xa9d9 #xa9e5 #xa9e5 #xa9f0 #xa9f9
    #xaa29 #xaa36 #xaa43 #xaa43 #xaa4c #xaa4d #xaa50 #xaa59 #xaa7b #xaa7d #xaab0 #xaab0
    #xaab2 #xaab4 #xaab7 #xaab8 #xaabe #xaabf #xaac1 #xaac1 #xaaeb #xaaef #xaaf5 #xaaf6
    #xabe3 #xabea #xabec #xabed #xabf0 #xabf9 #xfb1e #xfb1e #xfe00 #xfe0f #xfe20 #xfe2f
    #xfe33 #xfe34 #xfe4d #xfe4f #xff10 #xff19 #xff3f #xff3f #xff65 #xff65 #x101fd
    #x101fd #x102e0 #x102e0 #x10376 #x1037a #x104a0 #x104a9 #x10a01 #x10a03 #x10a05
    #x10a06 #x10a0c #x10a0f #x10a38 #x10a3a #x10a3f #x10a3f #x10ae5 #x10ae6 #x10d24
    #x10d27 #x10d30 #x10d39 #x10d40 #x10d49 #x10d69 #x10d6d #x10eab #x10eac #x10efa
    #x10eff #x10f46 #x10f50 #x10f82 #x10f85 #x11000 #x11002 #x11038 #x11046 #x11066
    #x11070 #x11073 #x11074 #x1107f #x11082 #x110b0 #x110ba #x110c2 #x110c2 #x110f0
    #x110f9 #x11100 #x11102 #x11127 #x11134 #x11136 #x1113f #x11145 #x11146 #x11173
    #x11173 #x11180 #x11182 #x111b3 #x111c0 #x111c9 #x111cc #x111ce #x111d9 #x1122c
    #x11237 #x1123e #x1123e #x11241 #x11241 #x112df #x112ea #x112f0 #x112f9 #x11300
    #x11303 #x1133b #x1133c #x1133e #x11344 #x11347 #x11348 #x1134b #x1134d #x11357
    #x11357 #x11362 #x11363 #x11366 #x1136c #x11370 #x11374 #x113b8 #x113c0 #x113c2
    #x113c2 #x113c5 #x113c5 #x113c7 #x113ca #x113cc #x113d0 #x113d2 #x113d2 #x113e1
    #x113e2 #x11435 #x11446 #x11450 #x11459 #x1145e #x1145e #x114b0 #x114c3 #x114d0
    #x114d9 #x115af #x115b5 #x115b8 #x115c0 #x115dc #x115dd #x11630 #x11640 #x11650
    #x11659 #x116ab #x116b7 #x116c0 #x116c9 #x116d0 #x116e3 #x1171d #x1172b #x11730
    #x11739 #x1182c #x1183a #x118e0 #x118e9 #x11930 #x11935 #x11937 #x11938 #x1193b
    #x1193e #x11940 #x11940 #x11942 #x11943 #x11950 #x11959 #x119d1 #x119d7 #x119da
    #x119e0 #x119e4 #x119e4 #x11a01 #x11a0a #x11a33 #x11a39 #x11a3b #x11a3e #x11a47
    #x11a47 #x11a51 #x11a5b #x11a8a #x11a99 #x11b60 #x11b67 #x11bf0 #x11bf9 #x11c2f
    #x11c36 #x11c38 #x11c3f #x11c50 #x11c59 #x11c92 #x11ca7 #x11ca9 #x11cb6 #x11d31
    #x11d36 #x11d3a #x11d3a #x11d3c #x11d3d #x11d3f #x11d45 #x11d47 #x11d47 #x11d50
    #x11d59 #x11d8a #x11d8e #x11d90 #x11d91 #x11d93 #x11d97 #x11da0 #x11da9 #x11de0
    #x11de9 #x11ef3 #x11ef6 #x11f00 #x11f01 #x11f03 #x11f03 #x11f34 #x11f3a #x11f3e
    #x11f42 #x11f50 #x11f5a #x13440 #x13440 #x13447 #x13455 #x1611e #x16139 #x16a60
    #x16a69 #x16ac0 #x16ac9 #x16af0 #x16af4 #x16b30 #x16b36 #x16b50 #x16b59 #x16d70
    #x16d79 #x16f4f #x16f4f #x16f51 #x16f87 #x16f8f #x16f92 #x16fe4 #x16fe4 #x16ff0
    #x16ff1 #x1bc9d #x1bc9e #x1ccf0 #x1ccf9 #x1cf00 #x1cf2d #x1cf30 #x1cf46 #x1d165
    #x1d169 #x1d16d #x1d172 #x1d17b #x1d182 #x1d185 #x1d18b #x1d1aa #x1d1ad #x1d242
    #x1d244 #x1d7ce #x1d7ff #x1da00 #x1da36 #x1da3b #x1da6c #x1da75 #x1da75 #x1da84
    #x1da84 #x1da9b #x1da9f #x1daa1 #x1daaf #x1e000 #x1e006 #x1e008 #x1e018 #x1e01b
    #x1e021 #x1e023 #x1e024 #x1e026 #x1e02a #x1e08f #x1e08f #x1e130 #x1e136 #x1e140
    #x1e149 #x1e2ae #x1e2ae #x1e2ec #x1e2f9 #x1e4ec #x1e4f9 #x1e5ee #x1e5ef #x1e5f1
    #x1e5fa #x1e6e3 #x1e6e3 #x1e6e6 #x1e6e6 #x1e6ee #x1e6ef #x1e6f5 #x1e6f5 #x1e8d0
    #x1e8d6 #x1e944 #x1e94a #x1e950 #x1e959 #x1fbf0 #x1fbf9 #xe0100 #xe01ef))


;;; the names of Unicode properties, for \p{...} in a regular expression. Also of
;;; Unicode 17.0.

(def (symbol-set (symbols : :list))
  => HashTable
  (list->hash-table-eq (map (cut cons <> #t) symbols)))

;; the values of General_Category, and their aliases
(def general-categories
  (symbol-set
   '(C Cased_Letter Cc Cf Close_Punctuation Cn Co Combining_Mark Connector_Punctuation
     Control Cs Currency_Symbol Dash_Punctuation Decimal_Number Enclosing_Mark
     Final_Punctuation Format Initial_Punctuation L LC Letter Letter_Number
     Line_Separator Ll Lm Lo Lowercase_Letter Lt Lu M Mark Math_Symbol Mc Me Mn
     Modifier_Letter Modifier_Symbol N Nd Nl No Nonspacing_Mark Number Open_Punctuation
     Other Other_Letter Other_Number Other_Punctuation Other_Symbol P Paragraph_Separator
     Pc Pd Pe Pf Pi Po Private_Use Ps Punctuation S Sc Separator Sk Sm So Space_Separator
     Spacing_Mark Surrogate Symbol Titlecase_Letter Unassigned Uppercase_Letter Z Zl Zp
     Zs cntrl digit punct)))

;; the values of Script and Script_Extensions, and their aliases
(def scripts
  (symbol-set
   '(Adlam Adlm Aghb Ahom Anatolian_Hieroglyphs Arab Arabic Armenian Armi Armn Avestan
     Avst Bali Balinese Bamu Bamum Bass Bassa_Vah Batak Batk Beng Bengali Berf Beria_Erfe
     Bhaiksuki Bhks Bopo Bopomofo Brah Brahmi Brai Braille Bugi Buginese Buhd Buhid Cakm
     Canadian_Aboriginal Cans Cari Carian Caucasian_Albanian Chakma Cham Cher Cherokee
     Chorasmian Chrs Common Copt Coptic Cpmn Cprt Cuneiform Cypriot Cypro_Minoan Cyrillic
     Cyrl Deseret Deva Devanagari Diak Dives_Akuru Dogr Dogra Dsrt Dupl Duployan Egyp
     Egyptian_Hieroglyphs Elba Elbasan Elym Elymaic Ethi Ethiopic Gara Garay Geor
     Georgian Glag Glagolitic Gong Gonm Goth Gothic Gran Grantha Greek Grek Gujarati Gujr
     Gukh Gunjala_Gondi Gurmukhi Guru Gurung_Khema Han Hang Hangul Hani Hanifi_Rohingya
     Hano Hanunoo Hatr Hatran Hebr Hebrew Hira Hiragana Hluw Hmng Hmnp Hung
     Imperial_Aramaic Inherited Inscriptional_Pahlavi Inscriptional_Parthian Ital Java
     Javanese Kaithi Kali Kana Kannada Katakana Kawi Kayah_Li Khar Kharoshthi
     Khitan_Small_Script Khmer Khmr Khoj Khojki Khudawadi Kirat_Rai Kits Knda Krai Kthi
     Lana Lao Laoo Latin Latn Lepc Lepcha Limb Limbu Lina Linb Linear_A Linear_B Lisu
     Lyci Lycian Lydi Lydian Mahajani Mahj Maka Makasar Malayalam Mand Mandaic Mani
     Manichaean Marc Marchen Masaram_Gondi Medefaidrin Medf Meetei_Mayek Mend
     Mende_Kikakui Merc Mero Meroitic_Cursive Meroitic_Hieroglyphs Miao Mlym Modi Mong
     Mongolian Mro Mroo Mtei Mult Multani Myanmar Mymr Nabataean Nag_Mundari Nagm Nand
     Nandinagari Narb Nbat New_Tai_Lue Newa Nko Nkoo Nshu Nushu Nyiakeng_Puachue_Hmong
     Ogam Ogham Ol_Chiki Ol_Onal Olck Old_Hungarian Old_Italic Old_North_Arabian
     Old_Permic Old_Persian Old_Sogdian Old_South_Arabian Old_Turkic Old_Uyghur Onao
     Oriya Orkh Orya Osage Osge Osma Osmanya Ougr Pahawh_Hmong Palm Palmyrene Pau_Cin_Hau
     Pauc Perm Phag Phags_Pa Phli Phlp Phnx Phoenician Plrd Prti Psalter_Pahlavi Qaac
     Qaai Rejang Rjng Rohg Runic Runr Samaritan Samr Sarb Saur Saurashtra Sgnw Sharada
     Shavian Shaw Shrd Sidd Siddham Sidetic Sidt SignWriting Sind Sinh Sinhala Sogd
     Sogdian Sogo Sora Sora_Sompeng Soyo Soyombo Sund Sundanese Sunu Sunuwar Sylo
     Syloti_Nagri Syrc Syriac Tagalog Tagb Tagbanwa Tai_Le Tai_Tham Tai_Viet Tai_Yo Takr
     Takri Tale Talu Tamil Taml Tang Tangsa Tangut Tavt Tayo Telu Telugu Tfng Tglg Thaa
     Thaana Thai Tibetan Tibt Tifinagh Tirh Tirhuta Tnsa Todhri Todr Tolong_Siki Tols
     Toto Tulu_Tigalari Tutg Ugar Ugaritic Unknown Vai Vaii Vith Vithkuqi Wancho Wara
     Warang_Citi Wcho Xpeo Xsux Yezi Yezidi Yi Yiii Zanabazar_Square Zanb Zinh Zyyy Zzzz)))

;; “binary property or binary property alias”
(def binary-properties
  (symbol-set
   '(AHex ASCII ASCII_Hex_Digit Alpha Alphabetic Any Assigned Bidi_C Bidi_Control Bidi_M
     Bidi_Mirrored CI CWCF CWCM CWKCF CWL CWT CWU Case_Ignorable Cased
     Changes_When_Casefolded Changes_When_Casemapped Changes_When_Lowercased
     Changes_When_NFKC_Casefolded Changes_When_Titlecased Changes_When_Uppercased DI Dash
     Default_Ignorable_Code_Point Dep Deprecated Dia Diacritic EBase EComp EMod EPres
     Emoji Emoji_Component Emoji_Modifier Emoji_Modifier_Base Emoji_Presentation Ext
     ExtPict Extended_Pictographic Extender Gr_Base Gr_Ext Grapheme_Base Grapheme_Extend
     Hex Hex_Digit IDC IDS IDSB IDST IDS_Binary_Operator IDS_Trinary_Operator ID_Continue
     ID_Start Ideo Ideographic Join_C Join_Control LOE Logical_Order_Exception Lower
     Lowercase Math NChar Noncharacter_Code_Point Pat_Syn Pat_WS Pattern_Syntax
     Pattern_White_Space QMark Quotation_Mark RI Radical Regional_Indicator SD STerm
     Sentence_Terminal Soft_Dotted Term Terminal_Punctuation UIdeo Unified_Ideograph
     Upper Uppercase VS Variation_Selector White_Space XIDC XIDS XID_Continue XID_Start
     space)))

;; “binary property of strings”
(def properties-of-strings
  (symbol-set
   '(Basic_Emoji Emoji_Keycap_Sequence RGI_Emoji RGI_Emoji_Flag_Sequence
     RGI_Emoji_Modifier_Sequence RGI_Emoji_Tag_Sequence RGI_Emoji_ZWJ_Sequence)))
