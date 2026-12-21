;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the characters of Unicode properties, for \p{...} in a regular expression
;;;
;;; Made from what node has, with Unicode 17.0.
(export #t)

;; first, last, and the index in `categories`. Cn isn't there.
(def categories
  '#(Lu Ll Lt Lm Lo Mn Mc Me Nd Nl No Pc Pd Ps Pe Pi Pf Po Sm Sc Sk So Zs Zl Zp Cc Cf Cs Co))
(def category-ranges
  '#(
    #x0 #x1f 25 #x20 #x20 22 #x21 #x23 17 #x24 #x24 19 #x25 #x27 17 #x28 #x28 13 #x29 #x29 14 #x2a
    #x2a 17 #x2b #x2b 18 #x2c #x2c 17 #x2d #x2d 12 #x2e #x2f 17 #x30 #x39 8 #x3a #x3b 17 #x3c #x3e
    18 #x3f #x40 17 #x41 #x5a 0 #x5b #x5b 13 #x5c #x5c 17 #x5d #x5d 14 #x5e #x5e 20 #x5f #x5f 11
    #x60 #x60 20 #x61 #x7a 1 #x7b #x7b 13 #x7c #x7c 18 #x7d #x7d 14 #x7e #x7e 18 #x7f #x9f 25 #xa0
    #xa0 22 #xa1 #xa1 17 #xa2 #xa5 19 #xa6 #xa6 21 #xa7 #xa7 17 #xa8 #xa8 20 #xa9 #xa9 21 #xaa
    #xaa 4 #xab #xab 15 #xac #xac 18 #xad #xad 26 #xae #xae 21 #xaf #xaf 20 #xb0 #xb0 21 #xb1 #xb1
    18 #xb2 #xb3 10 #xb4 #xb4 20 #xb5 #xb5 1 #xb6 #xb7 17 #xb8 #xb8 20 #xb9 #xb9 10 #xba #xba 4
    #xbb #xbb 16 #xbc #xbe 10 #xbf #xbf 17 #xc0 #xd6 0 #xd7 #xd7 18 #xd8 #xde 0 #xdf #xf6 1 #xf7
    #xf7 18 #xf8 #xff 1 #x100 #x100 0 #x101 #x101 1 #x102 #x102 0 #x103 #x103 1 #x104 #x104 0
    #x105 #x105 1 #x106 #x106 0 #x107 #x107 1 #x108 #x108 0 #x109 #x109 1 #x10a #x10a 0 #x10b
    #x10b 1 #x10c #x10c 0 #x10d #x10d 1 #x10e #x10e 0 #x10f #x10f 1 #x110 #x110 0 #x111 #x111 1
    #x112 #x112 0 #x113 #x113 1 #x114 #x114 0 #x115 #x115 1 #x116 #x116 0 #x117 #x117 1 #x118
    #x118 0 #x119 #x119 1 #x11a #x11a 0 #x11b #x11b 1 #x11c #x11c 0 #x11d #x11d 1 #x11e #x11e 0
    #x11f #x11f 1 #x120 #x120 0 #x121 #x121 1 #x122 #x122 0 #x123 #x123 1 #x124 #x124 0 #x125
    #x125 1 #x126 #x126 0 #x127 #x127 1 #x128 #x128 0 #x129 #x129 1 #x12a #x12a 0 #x12b #x12b 1
    #x12c #x12c 0 #x12d #x12d 1 #x12e #x12e 0 #x12f #x12f 1 #x130 #x130 0 #x131 #x131 1 #x132
    #x132 0 #x133 #x133 1 #x134 #x134 0 #x135 #x135 1 #x136 #x136 0 #x137 #x138 1 #x139 #x139 0
    #x13a #x13a 1 #x13b #x13b 0 #x13c #x13c 1 #x13d #x13d 0 #x13e #x13e 1 #x13f #x13f 0 #x140
    #x140 1 #x141 #x141 0 #x142 #x142 1 #x143 #x143 0 #x144 #x144 1 #x145 #x145 0 #x146 #x146 1
    #x147 #x147 0 #x148 #x149 1 #x14a #x14a 0 #x14b #x14b 1 #x14c #x14c 0 #x14d #x14d 1 #x14e
    #x14e 0 #x14f #x14f 1 #x150 #x150 0 #x151 #x151 1 #x152 #x152 0 #x153 #x153 1 #x154 #x154 0
    #x155 #x155 1 #x156 #x156 0 #x157 #x157 1 #x158 #x158 0 #x159 #x159 1 #x15a #x15a 0 #x15b
    #x15b 1 #x15c #x15c 0 #x15d #x15d 1 #x15e #x15e 0 #x15f #x15f 1 #x160 #x160 0 #x161 #x161 1
    #x162 #x162 0 #x163 #x163 1 #x164 #x164 0 #x165 #x165 1 #x166 #x166 0 #x167 #x167 1 #x168
    #x168 0 #x169 #x169 1 #x16a #x16a 0 #x16b #x16b 1 #x16c #x16c 0 #x16d #x16d 1 #x16e #x16e 0
    #x16f #x16f 1 #x170 #x170 0 #x171 #x171 1 #x172 #x172 0 #x173 #x173 1 #x174 #x174 0 #x175
    #x175 1 #x176 #x176 0 #x177 #x177 1 #x178 #x179 0 #x17a #x17a 1 #x17b #x17b 0 #x17c #x17c 1
    #x17d #x17d 0 #x17e #x180 1 #x181 #x182 0 #x183 #x183 1 #x184 #x184 0 #x185 #x185 1 #x186
    #x187 0 #x188 #x188 1 #x189 #x18b 0 #x18c #x18d 1 #x18e #x191 0 #x192 #x192 1 #x193 #x194 0
    #x195 #x195 1 #x196 #x198 0 #x199 #x19b 1 #x19c #x19d 0 #x19e #x19e 1 #x19f #x1a0 0 #x1a1
    #x1a1 1 #x1a2 #x1a2 0 #x1a3 #x1a3 1 #x1a4 #x1a4 0 #x1a5 #x1a5 1 #x1a6 #x1a7 0 #x1a8 #x1a8 1
    #x1a9 #x1a9 0 #x1aa #x1ab 1 #x1ac #x1ac 0 #x1ad #x1ad 1 #x1ae #x1af 0 #x1b0 #x1b0 1 #x1b1
    #x1b3 0 #x1b4 #x1b4 1 #x1b5 #x1b5 0 #x1b6 #x1b6 1 #x1b7 #x1b8 0 #x1b9 #x1ba 1 #x1bb #x1bb 4
    #x1bc #x1bc 0 #x1bd #x1bf 1 #x1c0 #x1c3 4 #x1c4 #x1c4 0 #x1c5 #x1c5 2 #x1c6 #x1c6 1 #x1c7
    #x1c7 0 #x1c8 #x1c8 2 #x1c9 #x1c9 1 #x1ca #x1ca 0 #x1cb #x1cb 2 #x1cc #x1cc 1 #x1cd #x1cd 0
    #x1ce #x1ce 1 #x1cf #x1cf 0 #x1d0 #x1d0 1 #x1d1 #x1d1 0 #x1d2 #x1d2 1 #x1d3 #x1d3 0 #x1d4
    #x1d4 1 #x1d5 #x1d5 0 #x1d6 #x1d6 1 #x1d7 #x1d7 0 #x1d8 #x1d8 1 #x1d9 #x1d9 0 #x1da #x1da 1
    #x1db #x1db 0 #x1dc #x1dd 1 #x1de #x1de 0 #x1df #x1df 1 #x1e0 #x1e0 0 #x1e1 #x1e1 1 #x1e2
    #x1e2 0 #x1e3 #x1e3 1 #x1e4 #x1e4 0 #x1e5 #x1e5 1 #x1e6 #x1e6 0 #x1e7 #x1e7 1 #x1e8 #x1e8 0
    #x1e9 #x1e9 1 #x1ea #x1ea 0 #x1eb #x1eb 1 #x1ec #x1ec 0 #x1ed #x1ed 1 #x1ee #x1ee 0 #x1ef
    #x1f0 1 #x1f1 #x1f1 0 #x1f2 #x1f2 2 #x1f3 #x1f3 1 #x1f4 #x1f4 0 #x1f5 #x1f5 1 #x1f6 #x1f8 0
    #x1f9 #x1f9 1 #x1fa #x1fa 0 #x1fb #x1fb 1 #x1fc #x1fc 0 #x1fd #x1fd 1 #x1fe #x1fe 0 #x1ff
    #x1ff 1 #x200 #x200 0 #x201 #x201 1 #x202 #x202 0 #x203 #x203 1 #x204 #x204 0 #x205 #x205 1
    #x206 #x206 0 #x207 #x207 1 #x208 #x208 0 #x209 #x209 1 #x20a #x20a 0 #x20b #x20b 1 #x20c
    #x20c 0 #x20d #x20d 1 #x20e #x20e 0 #x20f #x20f 1 #x210 #x210 0 #x211 #x211 1 #x212 #x212 0
    #x213 #x213 1 #x214 #x214 0 #x215 #x215 1 #x216 #x216 0 #x217 #x217 1 #x218 #x218 0 #x219
    #x219 1 #x21a #x21a 0 #x21b #x21b 1 #x21c #x21c 0 #x21d #x21d 1 #x21e #x21e 0 #x21f #x21f 1
    #x220 #x220 0 #x221 #x221 1 #x222 #x222 0 #x223 #x223 1 #x224 #x224 0 #x225 #x225 1 #x226
    #x226 0 #x227 #x227 1 #x228 #x228 0 #x229 #x229 1 #x22a #x22a 0 #x22b #x22b 1 #x22c #x22c 0
    #x22d #x22d 1 #x22e #x22e 0 #x22f #x22f 1 #x230 #x230 0 #x231 #x231 1 #x232 #x232 0 #x233
    #x239 1 #x23a #x23b 0 #x23c #x23c 1 #x23d #x23e 0 #x23f #x240 1 #x241 #x241 0 #x242 #x242 1
    #x243 #x246 0 #x247 #x247 1 #x248 #x248 0 #x249 #x249 1 #x24a #x24a 0 #x24b #x24b 1 #x24c
    #x24c 0 #x24d #x24d 1 #x24e #x24e 0 #x24f #x293 1 #x294 #x295 4 #x296 #x2af 1 #x2b0 #x2c1 3
    #x2c2 #x2c5 20 #x2c6 #x2d1 3 #x2d2 #x2df 20 #x2e0 #x2e4 3 #x2e5 #x2eb 20 #x2ec #x2ec 3 #x2ed
    #x2ed 20 #x2ee #x2ee 3 #x2ef #x2ff 20 #x300 #x36f 5 #x370 #x370 0 #x371 #x371 1 #x372 #x372 0
    #x373 #x373 1 #x374 #x374 3 #x375 #x375 20 #x376 #x376 0 #x377 #x377 1 #x37a #x37a 3 #x37b
    #x37d 1 #x37e #x37e 17 #x37f #x37f 0 #x384 #x385 20 #x386 #x386 0 #x387 #x387 17 #x388 #x38a 0
    #x38c #x38c 0 #x38e #x38f 0 #x390 #x390 1 #x391 #x3a1 0 #x3a3 #x3ab 0 #x3ac #x3ce 1 #x3cf
    #x3cf 0 #x3d0 #x3d1 1 #x3d2 #x3d4 0 #x3d5 #x3d7 1 #x3d8 #x3d8 0 #x3d9 #x3d9 1 #x3da #x3da 0
    #x3db #x3db 1 #x3dc #x3dc 0 #x3dd #x3dd 1 #x3de #x3de 0 #x3df #x3df 1 #x3e0 #x3e0 0 #x3e1
    #x3e1 1 #x3e2 #x3e2 0 #x3e3 #x3e3 1 #x3e4 #x3e4 0 #x3e5 #x3e5 1 #x3e6 #x3e6 0 #x3e7 #x3e7 1
    #x3e8 #x3e8 0 #x3e9 #x3e9 1 #x3ea #x3ea 0 #x3eb #x3eb 1 #x3ec #x3ec 0 #x3ed #x3ed 1 #x3ee
    #x3ee 0 #x3ef #x3f3 1 #x3f4 #x3f4 0 #x3f5 #x3f5 1 #x3f6 #x3f6 18 #x3f7 #x3f7 0 #x3f8 #x3f8 1
    #x3f9 #x3fa 0 #x3fb #x3fc 1 #x3fd #x42f 0 #x430 #x45f 1 #x460 #x460 0 #x461 #x461 1 #x462
    #x462 0 #x463 #x463 1 #x464 #x464 0 #x465 #x465 1 #x466 #x466 0 #x467 #x467 1 #x468 #x468 0
    #x469 #x469 1 #x46a #x46a 0 #x46b #x46b 1 #x46c #x46c 0 #x46d #x46d 1 #x46e #x46e 0 #x46f
    #x46f 1 #x470 #x470 0 #x471 #x471 1 #x472 #x472 0 #x473 #x473 1 #x474 #x474 0 #x475 #x475 1
    #x476 #x476 0 #x477 #x477 1 #x478 #x478 0 #x479 #x479 1 #x47a #x47a 0 #x47b #x47b 1 #x47c
    #x47c 0 #x47d #x47d 1 #x47e #x47e 0 #x47f #x47f 1 #x480 #x480 0 #x481 #x481 1 #x482 #x482 21
    #x483 #x487 5 #x488 #x489 7 #x48a #x48a 0 #x48b #x48b 1 #x48c #x48c 0 #x48d #x48d 1 #x48e
    #x48e 0 #x48f #x48f 1 #x490 #x490 0 #x491 #x491 1 #x492 #x492 0 #x493 #x493 1 #x494 #x494 0
    #x495 #x495 1 #x496 #x496 0 #x497 #x497 1 #x498 #x498 0 #x499 #x499 1 #x49a #x49a 0 #x49b
    #x49b 1 #x49c #x49c 0 #x49d #x49d 1 #x49e #x49e 0 #x49f #x49f 1 #x4a0 #x4a0 0 #x4a1 #x4a1 1
    #x4a2 #x4a2 0 #x4a3 #x4a3 1 #x4a4 #x4a4 0 #x4a5 #x4a5 1 #x4a6 #x4a6 0 #x4a7 #x4a7 1 #x4a8
    #x4a8 0 #x4a9 #x4a9 1 #x4aa #x4aa 0 #x4ab #x4ab 1 #x4ac #x4ac 0 #x4ad #x4ad 1 #x4ae #x4ae 0
    #x4af #x4af 1 #x4b0 #x4b0 0 #x4b1 #x4b1 1 #x4b2 #x4b2 0 #x4b3 #x4b3 1 #x4b4 #x4b4 0 #x4b5
    #x4b5 1 #x4b6 #x4b6 0 #x4b7 #x4b7 1 #x4b8 #x4b8 0 #x4b9 #x4b9 1 #x4ba #x4ba 0 #x4bb #x4bb 1
    #x4bc #x4bc 0 #x4bd #x4bd 1 #x4be #x4be 0 #x4bf #x4bf 1 #x4c0 #x4c1 0 #x4c2 #x4c2 1 #x4c3
    #x4c3 0 #x4c4 #x4c4 1 #x4c5 #x4c5 0 #x4c6 #x4c6 1 #x4c7 #x4c7 0 #x4c8 #x4c8 1 #x4c9 #x4c9 0
    #x4ca #x4ca 1 #x4cb #x4cb 0 #x4cc #x4cc 1 #x4cd #x4cd 0 #x4ce #x4cf 1 #x4d0 #x4d0 0 #x4d1
    #x4d1 1 #x4d2 #x4d2 0 #x4d3 #x4d3 1 #x4d4 #x4d4 0 #x4d5 #x4d5 1 #x4d6 #x4d6 0 #x4d7 #x4d7 1
    #x4d8 #x4d8 0 #x4d9 #x4d9 1 #x4da #x4da 0 #x4db #x4db 1 #x4dc #x4dc 0 #x4dd #x4dd 1 #x4de
    #x4de 0 #x4df #x4df 1 #x4e0 #x4e0 0 #x4e1 #x4e1 1 #x4e2 #x4e2 0 #x4e3 #x4e3 1 #x4e4 #x4e4 0
    #x4e5 #x4e5 1 #x4e6 #x4e6 0 #x4e7 #x4e7 1 #x4e8 #x4e8 0 #x4e9 #x4e9 1 #x4ea #x4ea 0 #x4eb
    #x4eb 1 #x4ec #x4ec 0 #x4ed #x4ed 1 #x4ee #x4ee 0 #x4ef #x4ef 1 #x4f0 #x4f0 0 #x4f1 #x4f1 1
    #x4f2 #x4f2 0 #x4f3 #x4f3 1 #x4f4 #x4f4 0 #x4f5 #x4f5 1 #x4f6 #x4f6 0 #x4f7 #x4f7 1 #x4f8
    #x4f8 0 #x4f9 #x4f9 1 #x4fa #x4fa 0 #x4fb #x4fb 1 #x4fc #x4fc 0 #x4fd #x4fd 1 #x4fe #x4fe 0
    #x4ff #x4ff 1 #x500 #x500 0 #x501 #x501 1 #x502 #x502 0 #x503 #x503 1 #x504 #x504 0 #x505
    #x505 1 #x506 #x506 0 #x507 #x507 1 #x508 #x508 0 #x509 #x509 1 #x50a #x50a 0 #x50b #x50b 1
    #x50c #x50c 0 #x50d #x50d 1 #x50e #x50e 0 #x50f #x50f 1 #x510 #x510 0 #x511 #x511 1 #x512
    #x512 0 #x513 #x513 1 #x514 #x514 0 #x515 #x515 1 #x516 #x516 0 #x517 #x517 1 #x518 #x518 0
    #x519 #x519 1 #x51a #x51a 0 #x51b #x51b 1 #x51c #x51c 0 #x51d #x51d 1 #x51e #x51e 0 #x51f
    #x51f 1 #x520 #x520 0 #x521 #x521 1 #x522 #x522 0 #x523 #x523 1 #x524 #x524 0 #x525 #x525 1
    #x526 #x526 0 #x527 #x527 1 #x528 #x528 0 #x529 #x529 1 #x52a #x52a 0 #x52b #x52b 1 #x52c
    #x52c 0 #x52d #x52d 1 #x52e #x52e 0 #x52f #x52f 1 #x531 #x556 0 #x559 #x559 3 #x55a #x55f 17
    #x560 #x588 1 #x589 #x589 17 #x58a #x58a 12 #x58d #x58e 21 #x58f #x58f 19 #x591 #x5bd 5 #x5be
    #x5be 12 #x5bf #x5bf 5 #x5c0 #x5c0 17 #x5c1 #x5c2 5 #x5c3 #x5c3 17 #x5c4 #x5c5 5 #x5c6 #x5c6
    17 #x5c7 #x5c7 5 #x5d0 #x5ea 4 #x5ef #x5f2 4 #x5f3 #x5f4 17 #x600 #x605 26 #x606 #x608 18
    #x609 #x60a 17 #x60b #x60b 19 #x60c #x60d 17 #x60e #x60f 21 #x610 #x61a 5 #x61b #x61b 17 #x61c
    #x61c 26 #x61d #x61f 17 #x620 #x63f 4 #x640 #x640 3 #x641 #x64a 4 #x64b #x65f 5 #x660 #x669 8
    #x66a #x66d 17 #x66e #x66f 4 #x670 #x670 5 #x671 #x6d3 4 #x6d4 #x6d4 17 #x6d5 #x6d5 4 #x6d6
    #x6dc 5 #x6dd #x6dd 26 #x6de #x6de 21 #x6df #x6e4 5 #x6e5 #x6e6 3 #x6e7 #x6e8 5 #x6e9 #x6e9 21
    #x6ea #x6ed 5 #x6ee #x6ef 4 #x6f0 #x6f9 8 #x6fa #x6fc 4 #x6fd #x6fe 21 #x6ff #x6ff 4 #x700
    #x70d 17 #x70f #x70f 26 #x710 #x710 4 #x711 #x711 5 #x712 #x72f 4 #x730 #x74a 5 #x74d #x7a5 4
    #x7a6 #x7b0 5 #x7b1 #x7b1 4 #x7c0 #x7c9 8 #x7ca #x7ea 4 #x7eb #x7f3 5 #x7f4 #x7f5 3 #x7f6
    #x7f6 21 #x7f7 #x7f9 17 #x7fa #x7fa 3 #x7fd #x7fd 5 #x7fe #x7ff 19 #x800 #x815 4 #x816 #x819 5
    #x81a #x81a 3 #x81b #x823 5 #x824 #x824 3 #x825 #x827 5 #x828 #x828 3 #x829 #x82d 5 #x830
    #x83e 17 #x840 #x858 4 #x859 #x85b 5 #x85e #x85e 17 #x860 #x86a 4 #x870 #x887 4 #x888 #x888 20
    #x889 #x88f 4 #x890 #x891 26 #x897 #x89f 5 #x8a0 #x8c8 4 #x8c9 #x8c9 3 #x8ca #x8e1 5 #x8e2
    #x8e2 26 #x8e3 #x902 5 #x903 #x903 6 #x904 #x939 4 #x93a #x93a 5 #x93b #x93b 6 #x93c #x93c 5
    #x93d #x93d 4 #x93e #x940 6 #x941 #x948 5 #x949 #x94c 6 #x94d #x94d 5 #x94e #x94f 6 #x950
    #x950 4 #x951 #x957 5 #x958 #x961 4 #x962 #x963 5 #x964 #x965 17 #x966 #x96f 8 #x970 #x970 17
    #x971 #x971 3 #x972 #x980 4 #x981 #x981 5 #x982 #x983 6 #x985 #x98c 4 #x98f #x990 4 #x993
    #x9a8 4 #x9aa #x9b0 4 #x9b2 #x9b2 4 #x9b6 #x9b9 4 #x9bc #x9bc 5 #x9bd #x9bd 4 #x9be #x9c0 6
    #x9c1 #x9c4 5 #x9c7 #x9c8 6 #x9cb #x9cc 6 #x9cd #x9cd 5 #x9ce #x9ce 4 #x9d7 #x9d7 6 #x9dc
    #x9dd 4 #x9df #x9e1 4 #x9e2 #x9e3 5 #x9e6 #x9ef 8 #x9f0 #x9f1 4 #x9f2 #x9f3 19 #x9f4 #x9f9 10
    #x9fa #x9fa 21 #x9fb #x9fb 19 #x9fc #x9fc 4 #x9fd #x9fd 17 #x9fe #x9fe 5 #xa01 #xa02 5 #xa03
    #xa03 6 #xa05 #xa0a 4 #xa0f #xa10 4 #xa13 #xa28 4 #xa2a #xa30 4 #xa32 #xa33 4 #xa35 #xa36 4
    #xa38 #xa39 4 #xa3c #xa3c 5 #xa3e #xa40 6 #xa41 #xa42 5 #xa47 #xa48 5 #xa4b #xa4d 5 #xa51
    #xa51 5 #xa59 #xa5c 4 #xa5e #xa5e 4 #xa66 #xa6f 8 #xa70 #xa71 5 #xa72 #xa74 4 #xa75 #xa75 5
    #xa76 #xa76 17 #xa81 #xa82 5 #xa83 #xa83 6 #xa85 #xa8d 4 #xa8f #xa91 4 #xa93 #xaa8 4 #xaaa
    #xab0 4 #xab2 #xab3 4 #xab5 #xab9 4 #xabc #xabc 5 #xabd #xabd 4 #xabe #xac0 6 #xac1 #xac5 5
    #xac7 #xac8 5 #xac9 #xac9 6 #xacb #xacc 6 #xacd #xacd 5 #xad0 #xad0 4 #xae0 #xae1 4 #xae2
    #xae3 5 #xae6 #xaef 8 #xaf0 #xaf0 17 #xaf1 #xaf1 19 #xaf9 #xaf9 4 #xafa #xaff 5 #xb01 #xb01 5
    #xb02 #xb03 6 #xb05 #xb0c 4 #xb0f #xb10 4 #xb13 #xb28 4 #xb2a #xb30 4 #xb32 #xb33 4 #xb35
    #xb39 4 #xb3c #xb3c 5 #xb3d #xb3d 4 #xb3e #xb3e 6 #xb3f #xb3f 5 #xb40 #xb40 6 #xb41 #xb44 5
    #xb47 #xb48 6 #xb4b #xb4c 6 #xb4d #xb4d 5 #xb55 #xb56 5 #xb57 #xb57 6 #xb5c #xb5d 4 #xb5f
    #xb61 4 #xb62 #xb63 5 #xb66 #xb6f 8 #xb70 #xb70 21 #xb71 #xb71 4 #xb72 #xb77 10 #xb82 #xb82 5
    #xb83 #xb83 4 #xb85 #xb8a 4 #xb8e #xb90 4 #xb92 #xb95 4 #xb99 #xb9a 4 #xb9c #xb9c 4 #xb9e
    #xb9f 4 #xba3 #xba4 4 #xba8 #xbaa 4 #xbae #xbb9 4 #xbbe #xbbf 6 #xbc0 #xbc0 5 #xbc1 #xbc2 6
    #xbc6 #xbc8 6 #xbca #xbcc 6 #xbcd #xbcd 5 #xbd0 #xbd0 4 #xbd7 #xbd7 6 #xbe6 #xbef 8 #xbf0
    #xbf2 10 #xbf3 #xbf8 21 #xbf9 #xbf9 19 #xbfa #xbfa 21 #xc00 #xc00 5 #xc01 #xc03 6 #xc04 #xc04
    5 #xc05 #xc0c 4 #xc0e #xc10 4 #xc12 #xc28 4 #xc2a #xc39 4 #xc3c #xc3c 5 #xc3d #xc3d 4 #xc3e
    #xc40 5 #xc41 #xc44 6 #xc46 #xc48 5 #xc4a #xc4d 5 #xc55 #xc56 5 #xc58 #xc5a 4 #xc5c #xc5d 4
    #xc60 #xc61 4 #xc62 #xc63 5 #xc66 #xc6f 8 #xc77 #xc77 17 #xc78 #xc7e 10 #xc7f #xc7f 21 #xc80
    #xc80 4 #xc81 #xc81 5 #xc82 #xc83 6 #xc84 #xc84 17 #xc85 #xc8c 4 #xc8e #xc90 4 #xc92 #xca8 4
    #xcaa #xcb3 4 #xcb5 #xcb9 4 #xcbc #xcbc 5 #xcbd #xcbd 4 #xcbe #xcbe 6 #xcbf #xcbf 5 #xcc0
    #xcc4 6 #xcc6 #xcc6 5 #xcc7 #xcc8 6 #xcca #xccb 6 #xccc #xccd 5 #xcd5 #xcd6 6 #xcdc #xcde 4
    #xce0 #xce1 4 #xce2 #xce3 5 #xce6 #xcef 8 #xcf1 #xcf2 4 #xcf3 #xcf3 6 #xd00 #xd01 5 #xd02
    #xd03 6 #xd04 #xd0c 4 #xd0e #xd10 4 #xd12 #xd3a 4 #xd3b #xd3c 5 #xd3d #xd3d 4 #xd3e #xd40 6
    #xd41 #xd44 5 #xd46 #xd48 6 #xd4a #xd4c 6 #xd4d #xd4d 5 #xd4e #xd4e 4 #xd4f #xd4f 21 #xd54
    #xd56 4 #xd57 #xd57 6 #xd58 #xd5e 10 #xd5f #xd61 4 #xd62 #xd63 5 #xd66 #xd6f 8 #xd70 #xd78 10
    #xd79 #xd79 21 #xd7a #xd7f 4 #xd81 #xd81 5 #xd82 #xd83 6 #xd85 #xd96 4 #xd9a #xdb1 4 #xdb3
    #xdbb 4 #xdbd #xdbd 4 #xdc0 #xdc6 4 #xdca #xdca 5 #xdcf #xdd1 6 #xdd2 #xdd4 5 #xdd6 #xdd6 5
    #xdd8 #xddf 6 #xde6 #xdef 8 #xdf2 #xdf3 6 #xdf4 #xdf4 17 #xe01 #xe30 4 #xe31 #xe31 5 #xe32
    #xe33 4 #xe34 #xe3a 5 #xe3f #xe3f 19 #xe40 #xe45 4 #xe46 #xe46 3 #xe47 #xe4e 5 #xe4f #xe4f 17
    #xe50 #xe59 8 #xe5a #xe5b 17 #xe81 #xe82 4 #xe84 #xe84 4 #xe86 #xe8a 4 #xe8c #xea3 4 #xea5
    #xea5 4 #xea7 #xeb0 4 #xeb1 #xeb1 5 #xeb2 #xeb3 4 #xeb4 #xebc 5 #xebd #xebd 4 #xec0 #xec4 4
    #xec6 #xec6 3 #xec8 #xece 5 #xed0 #xed9 8 #xedc #xedf 4 #xf00 #xf00 4 #xf01 #xf03 21 #xf04
    #xf12 17 #xf13 #xf13 21 #xf14 #xf14 17 #xf15 #xf17 21 #xf18 #xf19 5 #xf1a #xf1f 21 #xf20 #xf29
    8 #xf2a #xf33 10 #xf34 #xf34 21 #xf35 #xf35 5 #xf36 #xf36 21 #xf37 #xf37 5 #xf38 #xf38 21
    #xf39 #xf39 5 #xf3a #xf3a 13 #xf3b #xf3b 14 #xf3c #xf3c 13 #xf3d #xf3d 14 #xf3e #xf3f 6 #xf40
    #xf47 4 #xf49 #xf6c 4 #xf71 #xf7e 5 #xf7f #xf7f 6 #xf80 #xf84 5 #xf85 #xf85 17 #xf86 #xf87 5
    #xf88 #xf8c 4 #xf8d #xf97 5 #xf99 #xfbc 5 #xfbe #xfc5 21 #xfc6 #xfc6 5 #xfc7 #xfcc 21 #xfce
    #xfcf 21 #xfd0 #xfd4 17 #xfd5 #xfd8 21 #xfd9 #xfda 17 #x1000 #x102a 4 #x102b #x102c 6 #x102d
    #x1030 5 #x1031 #x1031 6 #x1032 #x1037 5 #x1038 #x1038 6 #x1039 #x103a 5 #x103b #x103c 6
    #x103d #x103e 5 #x103f #x103f 4 #x1040 #x1049 8 #x104a #x104f 17 #x1050 #x1055 4 #x1056 #x1057
    6 #x1058 #x1059 5 #x105a #x105d 4 #x105e #x1060 5 #x1061 #x1061 4 #x1062 #x1064 6 #x1065
    #x1066 4 #x1067 #x106d 6 #x106e #x1070 4 #x1071 #x1074 5 #x1075 #x1081 4 #x1082 #x1082 5
    #x1083 #x1084 6 #x1085 #x1086 5 #x1087 #x108c 6 #x108d #x108d 5 #x108e #x108e 4 #x108f #x108f
    6 #x1090 #x1099 8 #x109a #x109c 6 #x109d #x109d 5 #x109e #x109f 21 #x10a0 #x10c5 0 #x10c7
    #x10c7 0 #x10cd #x10cd 0 #x10d0 #x10fa 1 #x10fb #x10fb 17 #x10fc #x10fc 3 #x10fd #x10ff 1
    #x1100 #x1248 4 #x124a #x124d 4 #x1250 #x1256 4 #x1258 #x1258 4 #x125a #x125d 4 #x1260 #x1288
    4 #x128a #x128d 4 #x1290 #x12b0 4 #x12b2 #x12b5 4 #x12b8 #x12be 4 #x12c0 #x12c0 4 #x12c2
    #x12c5 4 #x12c8 #x12d6 4 #x12d8 #x1310 4 #x1312 #x1315 4 #x1318 #x135a 4 #x135d #x135f 5
    #x1360 #x1368 17 #x1369 #x137c 10 #x1380 #x138f 4 #x1390 #x1399 21 #x13a0 #x13f5 0 #x13f8
    #x13fd 1 #x1400 #x1400 12 #x1401 #x166c 4 #x166d #x166d 21 #x166e #x166e 17 #x166f #x167f 4
    #x1680 #x1680 22 #x1681 #x169a 4 #x169b #x169b 13 #x169c #x169c 14 #x16a0 #x16ea 4 #x16eb
    #x16ed 17 #x16ee #x16f0 9 #x16f1 #x16f8 4 #x1700 #x1711 4 #x1712 #x1714 5 #x1715 #x1715 6
    #x171f #x1731 4 #x1732 #x1733 5 #x1734 #x1734 6 #x1735 #x1736 17 #x1740 #x1751 4 #x1752 #x1753
    5 #x1760 #x176c 4 #x176e #x1770 4 #x1772 #x1773 5 #x1780 #x17b3 4 #x17b4 #x17b5 5 #x17b6
    #x17b6 6 #x17b7 #x17bd 5 #x17be #x17c5 6 #x17c6 #x17c6 5 #x17c7 #x17c8 6 #x17c9 #x17d3 5
    #x17d4 #x17d6 17 #x17d7 #x17d7 3 #x17d8 #x17da 17 #x17db #x17db 19 #x17dc #x17dc 4 #x17dd
    #x17dd 5 #x17e0 #x17e9 8 #x17f0 #x17f9 10 #x1800 #x1805 17 #x1806 #x1806 12 #x1807 #x180a 17
    #x180b #x180d 5 #x180e #x180e 26 #x180f #x180f 5 #x1810 #x1819 8 #x1820 #x1842 4 #x1843 #x1843
    3 #x1844 #x1878 4 #x1880 #x1884 4 #x1885 #x1886 5 #x1887 #x18a8 4 #x18a9 #x18a9 5 #x18aa
    #x18aa 4 #x18b0 #x18f5 4 #x1900 #x191e 4 #x1920 #x1922 5 #x1923 #x1926 6 #x1927 #x1928 5
    #x1929 #x192b 6 #x1930 #x1931 6 #x1932 #x1932 5 #x1933 #x1938 6 #x1939 #x193b 5 #x1940 #x1940
    21 #x1944 #x1945 17 #x1946 #x194f 8 #x1950 #x196d 4 #x1970 #x1974 4 #x1980 #x19ab 4 #x19b0
    #x19c9 4 #x19d0 #x19d9 8 #x19da #x19da 10 #x19de #x19ff 21 #x1a00 #x1a16 4 #x1a17 #x1a18 5
    #x1a19 #x1a1a 6 #x1a1b #x1a1b 5 #x1a1e #x1a1f 17 #x1a20 #x1a54 4 #x1a55 #x1a55 6 #x1a56 #x1a56
    5 #x1a57 #x1a57 6 #x1a58 #x1a5e 5 #x1a60 #x1a60 5 #x1a61 #x1a61 6 #x1a62 #x1a62 5 #x1a63
    #x1a64 6 #x1a65 #x1a6c 5 #x1a6d #x1a72 6 #x1a73 #x1a7c 5 #x1a7f #x1a7f 5 #x1a80 #x1a89 8
    #x1a90 #x1a99 8 #x1aa0 #x1aa6 17 #x1aa7 #x1aa7 3 #x1aa8 #x1aad 17 #x1ab0 #x1abd 5 #x1abe
    #x1abe 7 #x1abf #x1add 5 #x1ae0 #x1aeb 5 #x1b00 #x1b03 5 #x1b04 #x1b04 6 #x1b05 #x1b33 4
    #x1b34 #x1b34 5 #x1b35 #x1b35 6 #x1b36 #x1b3a 5 #x1b3b #x1b3b 6 #x1b3c #x1b3c 5 #x1b3d #x1b41
    6 #x1b42 #x1b42 5 #x1b43 #x1b44 6 #x1b45 #x1b4c 4 #x1b4e #x1b4f 17 #x1b50 #x1b59 8 #x1b5a
    #x1b60 17 #x1b61 #x1b6a 21 #x1b6b #x1b73 5 #x1b74 #x1b7c 21 #x1b7d #x1b7f 17 #x1b80 #x1b81 5
    #x1b82 #x1b82 6 #x1b83 #x1ba0 4 #x1ba1 #x1ba1 6 #x1ba2 #x1ba5 5 #x1ba6 #x1ba7 6 #x1ba8 #x1ba9
    5 #x1baa #x1baa 6 #x1bab #x1bad 5 #x1bae #x1baf 4 #x1bb0 #x1bb9 8 #x1bba #x1be5 4 #x1be6
    #x1be6 5 #x1be7 #x1be7 6 #x1be8 #x1be9 5 #x1bea #x1bec 6 #x1bed #x1bed 5 #x1bee #x1bee 6
    #x1bef #x1bf1 5 #x1bf2 #x1bf3 6 #x1bfc #x1bff 17 #x1c00 #x1c23 4 #x1c24 #x1c2b 6 #x1c2c #x1c33
    5 #x1c34 #x1c35 6 #x1c36 #x1c37 5 #x1c3b #x1c3f 17 #x1c40 #x1c49 8 #x1c4d #x1c4f 4 #x1c50
    #x1c59 8 #x1c5a #x1c77 4 #x1c78 #x1c7d 3 #x1c7e #x1c7f 17 #x1c80 #x1c88 1 #x1c89 #x1c89 0
    #x1c8a #x1c8a 1 #x1c90 #x1cba 0 #x1cbd #x1cbf 0 #x1cc0 #x1cc7 17 #x1cd0 #x1cd2 5 #x1cd3 #x1cd3
    17 #x1cd4 #x1ce0 5 #x1ce1 #x1ce1 6 #x1ce2 #x1ce8 5 #x1ce9 #x1cec 4 #x1ced #x1ced 5 #x1cee
    #x1cf3 4 #x1cf4 #x1cf4 5 #x1cf5 #x1cf6 4 #x1cf7 #x1cf7 6 #x1cf8 #x1cf9 5 #x1cfa #x1cfa 4
    #x1d00 #x1d2b 1 #x1d2c #x1d6a 3 #x1d6b #x1d77 1 #x1d78 #x1d78 3 #x1d79 #x1d9a 1 #x1d9b #x1dbf
    3 #x1dc0 #x1dff 5 #x1e00 #x1e00 0 #x1e01 #x1e01 1 #x1e02 #x1e02 0 #x1e03 #x1e03 1 #x1e04
    #x1e04 0 #x1e05 #x1e05 1 #x1e06 #x1e06 0 #x1e07 #x1e07 1 #x1e08 #x1e08 0 #x1e09 #x1e09 1
    #x1e0a #x1e0a 0 #x1e0b #x1e0b 1 #x1e0c #x1e0c 0 #x1e0d #x1e0d 1 #x1e0e #x1e0e 0 #x1e0f #x1e0f
    1 #x1e10 #x1e10 0 #x1e11 #x1e11 1 #x1e12 #x1e12 0 #x1e13 #x1e13 1 #x1e14 #x1e14 0 #x1e15
    #x1e15 1 #x1e16 #x1e16 0 #x1e17 #x1e17 1 #x1e18 #x1e18 0 #x1e19 #x1e19 1 #x1e1a #x1e1a 0
    #x1e1b #x1e1b 1 #x1e1c #x1e1c 0 #x1e1d #x1e1d 1 #x1e1e #x1e1e 0 #x1e1f #x1e1f 1 #x1e20 #x1e20
    0 #x1e21 #x1e21 1 #x1e22 #x1e22 0 #x1e23 #x1e23 1 #x1e24 #x1e24 0 #x1e25 #x1e25 1 #x1e26
    #x1e26 0 #x1e27 #x1e27 1 #x1e28 #x1e28 0 #x1e29 #x1e29 1 #x1e2a #x1e2a 0 #x1e2b #x1e2b 1
    #x1e2c #x1e2c 0 #x1e2d #x1e2d 1 #x1e2e #x1e2e 0 #x1e2f #x1e2f 1 #x1e30 #x1e30 0 #x1e31 #x1e31
    1 #x1e32 #x1e32 0 #x1e33 #x1e33 1 #x1e34 #x1e34 0 #x1e35 #x1e35 1 #x1e36 #x1e36 0 #x1e37
    #x1e37 1 #x1e38 #x1e38 0 #x1e39 #x1e39 1 #x1e3a #x1e3a 0 #x1e3b #x1e3b 1 #x1e3c #x1e3c 0
    #x1e3d #x1e3d 1 #x1e3e #x1e3e 0 #x1e3f #x1e3f 1 #x1e40 #x1e40 0 #x1e41 #x1e41 1 #x1e42 #x1e42
    0 #x1e43 #x1e43 1 #x1e44 #x1e44 0 #x1e45 #x1e45 1 #x1e46 #x1e46 0 #x1e47 #x1e47 1 #x1e48
    #x1e48 0 #x1e49 #x1e49 1 #x1e4a #x1e4a 0 #x1e4b #x1e4b 1 #x1e4c #x1e4c 0 #x1e4d #x1e4d 1
    #x1e4e #x1e4e 0 #x1e4f #x1e4f 1 #x1e50 #x1e50 0 #x1e51 #x1e51 1 #x1e52 #x1e52 0 #x1e53 #x1e53
    1 #x1e54 #x1e54 0 #x1e55 #x1e55 1 #x1e56 #x1e56 0 #x1e57 #x1e57 1 #x1e58 #x1e58 0 #x1e59
    #x1e59 1 #x1e5a #x1e5a 0 #x1e5b #x1e5b 1 #x1e5c #x1e5c 0 #x1e5d #x1e5d 1 #x1e5e #x1e5e 0
    #x1e5f #x1e5f 1 #x1e60 #x1e60 0 #x1e61 #x1e61 1 #x1e62 #x1e62 0 #x1e63 #x1e63 1 #x1e64 #x1e64
    0 #x1e65 #x1e65 1 #x1e66 #x1e66 0 #x1e67 #x1e67 1 #x1e68 #x1e68 0 #x1e69 #x1e69 1 #x1e6a
    #x1e6a 0 #x1e6b #x1e6b 1 #x1e6c #x1e6c 0 #x1e6d #x1e6d 1 #x1e6e #x1e6e 0 #x1e6f #x1e6f 1
    #x1e70 #x1e70 0 #x1e71 #x1e71 1 #x1e72 #x1e72 0 #x1e73 #x1e73 1 #x1e74 #x1e74 0 #x1e75 #x1e75
    1 #x1e76 #x1e76 0 #x1e77 #x1e77 1 #x1e78 #x1e78 0 #x1e79 #x1e79 1 #x1e7a #x1e7a 0 #x1e7b
    #x1e7b 1 #x1e7c #x1e7c 0 #x1e7d #x1e7d 1 #x1e7e #x1e7e 0 #x1e7f #x1e7f 1 #x1e80 #x1e80 0
    #x1e81 #x1e81 1 #x1e82 #x1e82 0 #x1e83 #x1e83 1 #x1e84 #x1e84 0 #x1e85 #x1e85 1 #x1e86 #x1e86
    0 #x1e87 #x1e87 1 #x1e88 #x1e88 0 #x1e89 #x1e89 1 #x1e8a #x1e8a 0 #x1e8b #x1e8b 1 #x1e8c
    #x1e8c 0 #x1e8d #x1e8d 1 #x1e8e #x1e8e 0 #x1e8f #x1e8f 1 #x1e90 #x1e90 0 #x1e91 #x1e91 1
    #x1e92 #x1e92 0 #x1e93 #x1e93 1 #x1e94 #x1e94 0 #x1e95 #x1e9d 1 #x1e9e #x1e9e 0 #x1e9f #x1e9f
    1 #x1ea0 #x1ea0 0 #x1ea1 #x1ea1 1 #x1ea2 #x1ea2 0 #x1ea3 #x1ea3 1 #x1ea4 #x1ea4 0 #x1ea5
    #x1ea5 1 #x1ea6 #x1ea6 0 #x1ea7 #x1ea7 1 #x1ea8 #x1ea8 0 #x1ea9 #x1ea9 1 #x1eaa #x1eaa 0
    #x1eab #x1eab 1 #x1eac #x1eac 0 #x1ead #x1ead 1 #x1eae #x1eae 0 #x1eaf #x1eaf 1 #x1eb0 #x1eb0
    0 #x1eb1 #x1eb1 1 #x1eb2 #x1eb2 0 #x1eb3 #x1eb3 1 #x1eb4 #x1eb4 0 #x1eb5 #x1eb5 1 #x1eb6
    #x1eb6 0 #x1eb7 #x1eb7 1 #x1eb8 #x1eb8 0 #x1eb9 #x1eb9 1 #x1eba #x1eba 0 #x1ebb #x1ebb 1
    #x1ebc #x1ebc 0 #x1ebd #x1ebd 1 #x1ebe #x1ebe 0 #x1ebf #x1ebf 1 #x1ec0 #x1ec0 0 #x1ec1 #x1ec1
    1 #x1ec2 #x1ec2 0 #x1ec3 #x1ec3 1 #x1ec4 #x1ec4 0 #x1ec5 #x1ec5 1 #x1ec6 #x1ec6 0 #x1ec7
    #x1ec7 1 #x1ec8 #x1ec8 0 #x1ec9 #x1ec9 1 #x1eca #x1eca 0 #x1ecb #x1ecb 1 #x1ecc #x1ecc 0
    #x1ecd #x1ecd 1 #x1ece #x1ece 0 #x1ecf #x1ecf 1 #x1ed0 #x1ed0 0 #x1ed1 #x1ed1 1 #x1ed2 #x1ed2
    0 #x1ed3 #x1ed3 1 #x1ed4 #x1ed4 0 #x1ed5 #x1ed5 1 #x1ed6 #x1ed6 0 #x1ed7 #x1ed7 1 #x1ed8
    #x1ed8 0 #x1ed9 #x1ed9 1 #x1eda #x1eda 0 #x1edb #x1edb 1 #x1edc #x1edc 0 #x1edd #x1edd 1
    #x1ede #x1ede 0 #x1edf #x1edf 1 #x1ee0 #x1ee0 0 #x1ee1 #x1ee1 1 #x1ee2 #x1ee2 0 #x1ee3 #x1ee3
    1 #x1ee4 #x1ee4 0 #x1ee5 #x1ee5 1 #x1ee6 #x1ee6 0 #x1ee7 #x1ee7 1 #x1ee8 #x1ee8 0 #x1ee9
    #x1ee9 1 #x1eea #x1eea 0 #x1eeb #x1eeb 1 #x1eec #x1eec 0 #x1eed #x1eed 1 #x1eee #x1eee 0
    #x1eef #x1eef 1 #x1ef0 #x1ef0 0 #x1ef1 #x1ef1 1 #x1ef2 #x1ef2 0 #x1ef3 #x1ef3 1 #x1ef4 #x1ef4
    0 #x1ef5 #x1ef5 1 #x1ef6 #x1ef6 0 #x1ef7 #x1ef7 1 #x1ef8 #x1ef8 0 #x1ef9 #x1ef9 1 #x1efa
    #x1efa 0 #x1efb #x1efb 1 #x1efc #x1efc 0 #x1efd #x1efd 1 #x1efe #x1efe 0 #x1eff #x1f07 1
    #x1f08 #x1f0f 0 #x1f10 #x1f15 1 #x1f18 #x1f1d 0 #x1f20 #x1f27 1 #x1f28 #x1f2f 0 #x1f30 #x1f37
    1 #x1f38 #x1f3f 0 #x1f40 #x1f45 1 #x1f48 #x1f4d 0 #x1f50 #x1f57 1 #x1f59 #x1f59 0 #x1f5b
    #x1f5b 0 #x1f5d #x1f5d 0 #x1f5f #x1f5f 0 #x1f60 #x1f67 1 #x1f68 #x1f6f 0 #x1f70 #x1f7d 1
    #x1f80 #x1f87 1 #x1f88 #x1f8f 2 #x1f90 #x1f97 1 #x1f98 #x1f9f 2 #x1fa0 #x1fa7 1 #x1fa8 #x1faf
    2 #x1fb0 #x1fb4 1 #x1fb6 #x1fb7 1 #x1fb8 #x1fbb 0 #x1fbc #x1fbc 2 #x1fbd #x1fbd 20 #x1fbe
    #x1fbe 1 #x1fbf #x1fc1 20 #x1fc2 #x1fc4 1 #x1fc6 #x1fc7 1 #x1fc8 #x1fcb 0 #x1fcc #x1fcc 2
    #x1fcd #x1fcf 20 #x1fd0 #x1fd3 1 #x1fd6 #x1fd7 1 #x1fd8 #x1fdb 0 #x1fdd #x1fdf 20 #x1fe0
    #x1fe7 1 #x1fe8 #x1fec 0 #x1fed #x1fef 20 #x1ff2 #x1ff4 1 #x1ff6 #x1ff7 1 #x1ff8 #x1ffb 0
    #x1ffc #x1ffc 2 #x1ffd #x1ffe 20 #x2000 #x200a 22 #x200b #x200f 26 #x2010 #x2015 12 #x2016
    #x2017 17 #x2018 #x2018 15 #x2019 #x2019 16 #x201a #x201a 13 #x201b #x201c 15 #x201d #x201d 16
    #x201e #x201e 13 #x201f #x201f 15 #x2020 #x2027 17 #x2028 #x2028 23 #x2029 #x2029 24 #x202a
    #x202e 26 #x202f #x202f 22 #x2030 #x2038 17 #x2039 #x2039 15 #x203a #x203a 16 #x203b #x203e 17
    #x203f #x2040 11 #x2041 #x2043 17 #x2044 #x2044 18 #x2045 #x2045 13 #x2046 #x2046 14 #x2047
    #x2051 17 #x2052 #x2052 18 #x2053 #x2053 17 #x2054 #x2054 11 #x2055 #x205e 17 #x205f #x205f 22
    #x2060 #x2064 26 #x2066 #x206f 26 #x2070 #x2070 10 #x2071 #x2071 3 #x2074 #x2079 10 #x207a
    #x207c 18 #x207d #x207d 13 #x207e #x207e 14 #x207f #x207f 3 #x2080 #x2089 10 #x208a #x208c 18
    #x208d #x208d 13 #x208e #x208e 14 #x2090 #x209c 3 #x20a0 #x20c1 19 #x20d0 #x20dc 5 #x20dd
    #x20e0 7 #x20e1 #x20e1 5 #x20e2 #x20e4 7 #x20e5 #x20f0 5 #x2100 #x2101 21 #x2102 #x2102 0
    #x2103 #x2106 21 #x2107 #x2107 0 #x2108 #x2109 21 #x210a #x210a 1 #x210b #x210d 0 #x210e
    #x210f 1 #x2110 #x2112 0 #x2113 #x2113 1 #x2114 #x2114 21 #x2115 #x2115 0 #x2116 #x2117 21
    #x2118 #x2118 18 #x2119 #x211d 0 #x211e #x2123 21 #x2124 #x2124 0 #x2125 #x2125 21 #x2126
    #x2126 0 #x2127 #x2127 21 #x2128 #x2128 0 #x2129 #x2129 21 #x212a #x212d 0 #x212e #x212e 21
    #x212f #x212f 1 #x2130 #x2133 0 #x2134 #x2134 1 #x2135 #x2138 4 #x2139 #x2139 1 #x213a #x213b
    21 #x213c #x213d 1 #x213e #x213f 0 #x2140 #x2144 18 #x2145 #x2145 0 #x2146 #x2149 1 #x214a
    #x214a 21 #x214b #x214b 18 #x214c #x214d 21 #x214e #x214e 1 #x214f #x214f 21 #x2150 #x215f 10
    #x2160 #x2182 9 #x2183 #x2183 0 #x2184 #x2184 1 #x2185 #x2188 9 #x2189 #x2189 10 #x218a #x218b
    21 #x2190 #x2194 18 #x2195 #x2199 21 #x219a #x219b 18 #x219c #x219f 21 #x21a0 #x21a0 18 #x21a1
    #x21a2 21 #x21a3 #x21a3 18 #x21a4 #x21a5 21 #x21a6 #x21a6 18 #x21a7 #x21ad 21 #x21ae #x21ae 18
    #x21af #x21cd 21 #x21ce #x21cf 18 #x21d0 #x21d1 21 #x21d2 #x21d2 18 #x21d3 #x21d3 21 #x21d4
    #x21d4 18 #x21d5 #x21f3 21 #x21f4 #x22ff 18 #x2300 #x2307 21 #x2308 #x2308 13 #x2309 #x2309 14
    #x230a #x230a 13 #x230b #x230b 14 #x230c #x231f 21 #x2320 #x2321 18 #x2322 #x2328 21 #x2329
    #x2329 13 #x232a #x232a 14 #x232b #x237b 21 #x237c #x237c 18 #x237d #x239a 21 #x239b #x23b3 18
    #x23b4 #x23db 21 #x23dc #x23e1 18 #x23e2 #x2429 21 #x2440 #x244a 21 #x2460 #x249b 10 #x249c
    #x24e9 21 #x24ea #x24ff 10 #x2500 #x25b6 21 #x25b7 #x25b7 18 #x25b8 #x25c0 21 #x25c1 #x25c1 18
    #x25c2 #x25f7 21 #x25f8 #x25ff 18 #x2600 #x266e 21 #x266f #x266f 18 #x2670 #x2767 21 #x2768
    #x2768 13 #x2769 #x2769 14 #x276a #x276a 13 #x276b #x276b 14 #x276c #x276c 13 #x276d #x276d 14
    #x276e #x276e 13 #x276f #x276f 14 #x2770 #x2770 13 #x2771 #x2771 14 #x2772 #x2772 13 #x2773
    #x2773 14 #x2774 #x2774 13 #x2775 #x2775 14 #x2776 #x2793 10 #x2794 #x27bf 21 #x27c0 #x27c4 18
    #x27c5 #x27c5 13 #x27c6 #x27c6 14 #x27c7 #x27e5 18 #x27e6 #x27e6 13 #x27e7 #x27e7 14 #x27e8
    #x27e8 13 #x27e9 #x27e9 14 #x27ea #x27ea 13 #x27eb #x27eb 14 #x27ec #x27ec 13 #x27ed #x27ed 14
    #x27ee #x27ee 13 #x27ef #x27ef 14 #x27f0 #x27ff 18 #x2800 #x28ff 21 #x2900 #x2982 18 #x2983
    #x2983 13 #x2984 #x2984 14 #x2985 #x2985 13 #x2986 #x2986 14 #x2987 #x2987 13 #x2988 #x2988 14
    #x2989 #x2989 13 #x298a #x298a 14 #x298b #x298b 13 #x298c #x298c 14 #x298d #x298d 13 #x298e
    #x298e 14 #x298f #x298f 13 #x2990 #x2990 14 #x2991 #x2991 13 #x2992 #x2992 14 #x2993 #x2993 13
    #x2994 #x2994 14 #x2995 #x2995 13 #x2996 #x2996 14 #x2997 #x2997 13 #x2998 #x2998 14 #x2999
    #x29d7 18 #x29d8 #x29d8 13 #x29d9 #x29d9 14 #x29da #x29da 13 #x29db #x29db 14 #x29dc #x29fb 18
    #x29fc #x29fc 13 #x29fd #x29fd 14 #x29fe #x2aff 18 #x2b00 #x2b2f 21 #x2b30 #x2b44 18 #x2b45
    #x2b46 21 #x2b47 #x2b4c 18 #x2b4d #x2b73 21 #x2b76 #x2bff 21 #x2c00 #x2c2f 0 #x2c30 #x2c5f 1
    #x2c60 #x2c60 0 #x2c61 #x2c61 1 #x2c62 #x2c64 0 #x2c65 #x2c66 1 #x2c67 #x2c67 0 #x2c68 #x2c68
    1 #x2c69 #x2c69 0 #x2c6a #x2c6a 1 #x2c6b #x2c6b 0 #x2c6c #x2c6c 1 #x2c6d #x2c70 0 #x2c71
    #x2c71 1 #x2c72 #x2c72 0 #x2c73 #x2c74 1 #x2c75 #x2c75 0 #x2c76 #x2c7b 1 #x2c7c #x2c7d 3
    #x2c7e #x2c80 0 #x2c81 #x2c81 1 #x2c82 #x2c82 0 #x2c83 #x2c83 1 #x2c84 #x2c84 0 #x2c85 #x2c85
    1 #x2c86 #x2c86 0 #x2c87 #x2c87 1 #x2c88 #x2c88 0 #x2c89 #x2c89 1 #x2c8a #x2c8a 0 #x2c8b
    #x2c8b 1 #x2c8c #x2c8c 0 #x2c8d #x2c8d 1 #x2c8e #x2c8e 0 #x2c8f #x2c8f 1 #x2c90 #x2c90 0
    #x2c91 #x2c91 1 #x2c92 #x2c92 0 #x2c93 #x2c93 1 #x2c94 #x2c94 0 #x2c95 #x2c95 1 #x2c96 #x2c96
    0 #x2c97 #x2c97 1 #x2c98 #x2c98 0 #x2c99 #x2c99 1 #x2c9a #x2c9a 0 #x2c9b #x2c9b 1 #x2c9c
    #x2c9c 0 #x2c9d #x2c9d 1 #x2c9e #x2c9e 0 #x2c9f #x2c9f 1 #x2ca0 #x2ca0 0 #x2ca1 #x2ca1 1
    #x2ca2 #x2ca2 0 #x2ca3 #x2ca3 1 #x2ca4 #x2ca4 0 #x2ca5 #x2ca5 1 #x2ca6 #x2ca6 0 #x2ca7 #x2ca7
    1 #x2ca8 #x2ca8 0 #x2ca9 #x2ca9 1 #x2caa #x2caa 0 #x2cab #x2cab 1 #x2cac #x2cac 0 #x2cad
    #x2cad 1 #x2cae #x2cae 0 #x2caf #x2caf 1 #x2cb0 #x2cb0 0 #x2cb1 #x2cb1 1 #x2cb2 #x2cb2 0
    #x2cb3 #x2cb3 1 #x2cb4 #x2cb4 0 #x2cb5 #x2cb5 1 #x2cb6 #x2cb6 0 #x2cb7 #x2cb7 1 #x2cb8 #x2cb8
    0 #x2cb9 #x2cb9 1 #x2cba #x2cba 0 #x2cbb #x2cbb 1 #x2cbc #x2cbc 0 #x2cbd #x2cbd 1 #x2cbe
    #x2cbe 0 #x2cbf #x2cbf 1 #x2cc0 #x2cc0 0 #x2cc1 #x2cc1 1 #x2cc2 #x2cc2 0 #x2cc3 #x2cc3 1
    #x2cc4 #x2cc4 0 #x2cc5 #x2cc5 1 #x2cc6 #x2cc6 0 #x2cc7 #x2cc7 1 #x2cc8 #x2cc8 0 #x2cc9 #x2cc9
    1 #x2cca #x2cca 0 #x2ccb #x2ccb 1 #x2ccc #x2ccc 0 #x2ccd #x2ccd 1 #x2cce #x2cce 0 #x2ccf
    #x2ccf 1 #x2cd0 #x2cd0 0 #x2cd1 #x2cd1 1 #x2cd2 #x2cd2 0 #x2cd3 #x2cd3 1 #x2cd4 #x2cd4 0
    #x2cd5 #x2cd5 1 #x2cd6 #x2cd6 0 #x2cd7 #x2cd7 1 #x2cd8 #x2cd8 0 #x2cd9 #x2cd9 1 #x2cda #x2cda
    0 #x2cdb #x2cdb 1 #x2cdc #x2cdc 0 #x2cdd #x2cdd 1 #x2cde #x2cde 0 #x2cdf #x2cdf 1 #x2ce0
    #x2ce0 0 #x2ce1 #x2ce1 1 #x2ce2 #x2ce2 0 #x2ce3 #x2ce4 1 #x2ce5 #x2cea 21 #x2ceb #x2ceb 0
    #x2cec #x2cec 1 #x2ced #x2ced 0 #x2cee #x2cee 1 #x2cef #x2cf1 5 #x2cf2 #x2cf2 0 #x2cf3 #x2cf3
    1 #x2cf9 #x2cfc 17 #x2cfd #x2cfd 10 #x2cfe #x2cff 17 #x2d00 #x2d25 1 #x2d27 #x2d27 1 #x2d2d
    #x2d2d 1 #x2d30 #x2d67 4 #x2d6f #x2d6f 3 #x2d70 #x2d70 17 #x2d7f #x2d7f 5 #x2d80 #x2d96 4
    #x2da0 #x2da6 4 #x2da8 #x2dae 4 #x2db0 #x2db6 4 #x2db8 #x2dbe 4 #x2dc0 #x2dc6 4 #x2dc8 #x2dce
    4 #x2dd0 #x2dd6 4 #x2dd8 #x2dde 4 #x2de0 #x2dff 5 #x2e00 #x2e01 17 #x2e02 #x2e02 15 #x2e03
    #x2e03 16 #x2e04 #x2e04 15 #x2e05 #x2e05 16 #x2e06 #x2e08 17 #x2e09 #x2e09 15 #x2e0a #x2e0a 16
    #x2e0b #x2e0b 17 #x2e0c #x2e0c 15 #x2e0d #x2e0d 16 #x2e0e #x2e16 17 #x2e17 #x2e17 12 #x2e18
    #x2e19 17 #x2e1a #x2e1a 12 #x2e1b #x2e1b 17 #x2e1c #x2e1c 15 #x2e1d #x2e1d 16 #x2e1e #x2e1f 17
    #x2e20 #x2e20 15 #x2e21 #x2e21 16 #x2e22 #x2e22 13 #x2e23 #x2e23 14 #x2e24 #x2e24 13 #x2e25
    #x2e25 14 #x2e26 #x2e26 13 #x2e27 #x2e27 14 #x2e28 #x2e28 13 #x2e29 #x2e29 14 #x2e2a #x2e2e 17
    #x2e2f #x2e2f 3 #x2e30 #x2e39 17 #x2e3a #x2e3b 12 #x2e3c #x2e3f 17 #x2e40 #x2e40 12 #x2e41
    #x2e41 17 #x2e42 #x2e42 13 #x2e43 #x2e4f 17 #x2e50 #x2e51 21 #x2e52 #x2e54 17 #x2e55 #x2e55 13
    #x2e56 #x2e56 14 #x2e57 #x2e57 13 #x2e58 #x2e58 14 #x2e59 #x2e59 13 #x2e5a #x2e5a 14 #x2e5b
    #x2e5b 13 #x2e5c #x2e5c 14 #x2e5d #x2e5d 12 #x2e80 #x2e99 21 #x2e9b #x2ef3 21 #x2f00 #x2fd5 21
    #x2ff0 #x2fff 21 #x3000 #x3000 22 #x3001 #x3003 17 #x3004 #x3004 21 #x3005 #x3005 3 #x3006
    #x3006 4 #x3007 #x3007 9 #x3008 #x3008 13 #x3009 #x3009 14 #x300a #x300a 13 #x300b #x300b 14
    #x300c #x300c 13 #x300d #x300d 14 #x300e #x300e 13 #x300f #x300f 14 #x3010 #x3010 13 #x3011
    #x3011 14 #x3012 #x3013 21 #x3014 #x3014 13 #x3015 #x3015 14 #x3016 #x3016 13 #x3017 #x3017 14
    #x3018 #x3018 13 #x3019 #x3019 14 #x301a #x301a 13 #x301b #x301b 14 #x301c #x301c 12 #x301d
    #x301d 13 #x301e #x301f 14 #x3020 #x3020 21 #x3021 #x3029 9 #x302a #x302d 5 #x302e #x302f 6
    #x3030 #x3030 12 #x3031 #x3035 3 #x3036 #x3037 21 #x3038 #x303a 9 #x303b #x303b 3 #x303c
    #x303c 4 #x303d #x303d 17 #x303e #x303f 21 #x3041 #x3096 4 #x3099 #x309a 5 #x309b #x309c 20
    #x309d #x309e 3 #x309f #x309f 4 #x30a0 #x30a0 12 #x30a1 #x30fa 4 #x30fb #x30fb 17 #x30fc
    #x30fe 3 #x30ff #x30ff 4 #x3105 #x312f 4 #x3131 #x318e 4 #x3190 #x3191 21 #x3192 #x3195 10
    #x3196 #x319f 21 #x31a0 #x31bf 4 #x31c0 #x31e5 21 #x31ef #x31ef 21 #x31f0 #x31ff 4 #x3200
    #x321e 21 #x3220 #x3229 10 #x322a #x3247 21 #x3248 #x324f 10 #x3250 #x3250 21 #x3251 #x325f 10
    #x3260 #x327f 21 #x3280 #x3289 10 #x328a #x32b0 21 #x32b1 #x32bf 10 #x32c0 #x33ff 21 #x3400
    #x4dbf 4 #x4dc0 #x4dff 21 #x4e00 #xa014 4 #xa015 #xa015 3 #xa016 #xa48c 4 #xa490 #xa4c6 21
    #xa4d0 #xa4f7 4 #xa4f8 #xa4fd 3 #xa4fe #xa4ff 17 #xa500 #xa60b 4 #xa60c #xa60c 3 #xa60d #xa60f
    17 #xa610 #xa61f 4 #xa620 #xa629 8 #xa62a #xa62b 4 #xa640 #xa640 0 #xa641 #xa641 1 #xa642
    #xa642 0 #xa643 #xa643 1 #xa644 #xa644 0 #xa645 #xa645 1 #xa646 #xa646 0 #xa647 #xa647 1
    #xa648 #xa648 0 #xa649 #xa649 1 #xa64a #xa64a 0 #xa64b #xa64b 1 #xa64c #xa64c 0 #xa64d #xa64d
    1 #xa64e #xa64e 0 #xa64f #xa64f 1 #xa650 #xa650 0 #xa651 #xa651 1 #xa652 #xa652 0 #xa653
    #xa653 1 #xa654 #xa654 0 #xa655 #xa655 1 #xa656 #xa656 0 #xa657 #xa657 1 #xa658 #xa658 0
    #xa659 #xa659 1 #xa65a #xa65a 0 #xa65b #xa65b 1 #xa65c #xa65c 0 #xa65d #xa65d 1 #xa65e #xa65e
    0 #xa65f #xa65f 1 #xa660 #xa660 0 #xa661 #xa661 1 #xa662 #xa662 0 #xa663 #xa663 1 #xa664
    #xa664 0 #xa665 #xa665 1 #xa666 #xa666 0 #xa667 #xa667 1 #xa668 #xa668 0 #xa669 #xa669 1
    #xa66a #xa66a 0 #xa66b #xa66b 1 #xa66c #xa66c 0 #xa66d #xa66d 1 #xa66e #xa66e 4 #xa66f #xa66f
    5 #xa670 #xa672 7 #xa673 #xa673 17 #xa674 #xa67d 5 #xa67e #xa67e 17 #xa67f #xa67f 3 #xa680
    #xa680 0 #xa681 #xa681 1 #xa682 #xa682 0 #xa683 #xa683 1 #xa684 #xa684 0 #xa685 #xa685 1
    #xa686 #xa686 0 #xa687 #xa687 1 #xa688 #xa688 0 #xa689 #xa689 1 #xa68a #xa68a 0 #xa68b #xa68b
    1 #xa68c #xa68c 0 #xa68d #xa68d 1 #xa68e #xa68e 0 #xa68f #xa68f 1 #xa690 #xa690 0 #xa691
    #xa691 1 #xa692 #xa692 0 #xa693 #xa693 1 #xa694 #xa694 0 #xa695 #xa695 1 #xa696 #xa696 0
    #xa697 #xa697 1 #xa698 #xa698 0 #xa699 #xa699 1 #xa69a #xa69a 0 #xa69b #xa69b 1 #xa69c #xa69d
    3 #xa69e #xa69f 5 #xa6a0 #xa6e5 4 #xa6e6 #xa6ef 9 #xa6f0 #xa6f1 5 #xa6f2 #xa6f7 17 #xa700
    #xa716 20 #xa717 #xa71f 3 #xa720 #xa721 20 #xa722 #xa722 0 #xa723 #xa723 1 #xa724 #xa724 0
    #xa725 #xa725 1 #xa726 #xa726 0 #xa727 #xa727 1 #xa728 #xa728 0 #xa729 #xa729 1 #xa72a #xa72a
    0 #xa72b #xa72b 1 #xa72c #xa72c 0 #xa72d #xa72d 1 #xa72e #xa72e 0 #xa72f #xa731 1 #xa732
    #xa732 0 #xa733 #xa733 1 #xa734 #xa734 0 #xa735 #xa735 1 #xa736 #xa736 0 #xa737 #xa737 1
    #xa738 #xa738 0 #xa739 #xa739 1 #xa73a #xa73a 0 #xa73b #xa73b 1 #xa73c #xa73c 0 #xa73d #xa73d
    1 #xa73e #xa73e 0 #xa73f #xa73f 1 #xa740 #xa740 0 #xa741 #xa741 1 #xa742 #xa742 0 #xa743
    #xa743 1 #xa744 #xa744 0 #xa745 #xa745 1 #xa746 #xa746 0 #xa747 #xa747 1 #xa748 #xa748 0
    #xa749 #xa749 1 #xa74a #xa74a 0 #xa74b #xa74b 1 #xa74c #xa74c 0 #xa74d #xa74d 1 #xa74e #xa74e
    0 #xa74f #xa74f 1 #xa750 #xa750 0 #xa751 #xa751 1 #xa752 #xa752 0 #xa753 #xa753 1 #xa754
    #xa754 0 #xa755 #xa755 1 #xa756 #xa756 0 #xa757 #xa757 1 #xa758 #xa758 0 #xa759 #xa759 1
    #xa75a #xa75a 0 #xa75b #xa75b 1 #xa75c #xa75c 0 #xa75d #xa75d 1 #xa75e #xa75e 0 #xa75f #xa75f
    1 #xa760 #xa760 0 #xa761 #xa761 1 #xa762 #xa762 0 #xa763 #xa763 1 #xa764 #xa764 0 #xa765
    #xa765 1 #xa766 #xa766 0 #xa767 #xa767 1 #xa768 #xa768 0 #xa769 #xa769 1 #xa76a #xa76a 0
    #xa76b #xa76b 1 #xa76c #xa76c 0 #xa76d #xa76d 1 #xa76e #xa76e 0 #xa76f #xa76f 1 #xa770 #xa770
    3 #xa771 #xa778 1 #xa779 #xa779 0 #xa77a #xa77a 1 #xa77b #xa77b 0 #xa77c #xa77c 1 #xa77d
    #xa77e 0 #xa77f #xa77f 1 #xa780 #xa780 0 #xa781 #xa781 1 #xa782 #xa782 0 #xa783 #xa783 1
    #xa784 #xa784 0 #xa785 #xa785 1 #xa786 #xa786 0 #xa787 #xa787 1 #xa788 #xa788 3 #xa789 #xa78a
    20 #xa78b #xa78b 0 #xa78c #xa78c 1 #xa78d #xa78d 0 #xa78e #xa78e 1 #xa78f #xa78f 4 #xa790
    #xa790 0 #xa791 #xa791 1 #xa792 #xa792 0 #xa793 #xa795 1 #xa796 #xa796 0 #xa797 #xa797 1
    #xa798 #xa798 0 #xa799 #xa799 1 #xa79a #xa79a 0 #xa79b #xa79b 1 #xa79c #xa79c 0 #xa79d #xa79d
    1 #xa79e #xa79e 0 #xa79f #xa79f 1 #xa7a0 #xa7a0 0 #xa7a1 #xa7a1 1 #xa7a2 #xa7a2 0 #xa7a3
    #xa7a3 1 #xa7a4 #xa7a4 0 #xa7a5 #xa7a5 1 #xa7a6 #xa7a6 0 #xa7a7 #xa7a7 1 #xa7a8 #xa7a8 0
    #xa7a9 #xa7a9 1 #xa7aa #xa7ae 0 #xa7af #xa7af 1 #xa7b0 #xa7b4 0 #xa7b5 #xa7b5 1 #xa7b6 #xa7b6
    0 #xa7b7 #xa7b7 1 #xa7b8 #xa7b8 0 #xa7b9 #xa7b9 1 #xa7ba #xa7ba 0 #xa7bb #xa7bb 1 #xa7bc
    #xa7bc 0 #xa7bd #xa7bd 1 #xa7be #xa7be 0 #xa7bf #xa7bf 1 #xa7c0 #xa7c0 0 #xa7c1 #xa7c1 1
    #xa7c2 #xa7c2 0 #xa7c3 #xa7c3 1 #xa7c4 #xa7c7 0 #xa7c8 #xa7c8 1 #xa7c9 #xa7c9 0 #xa7ca #xa7ca
    1 #xa7cb #xa7cc 0 #xa7cd #xa7cd 1 #xa7ce #xa7ce 0 #xa7cf #xa7cf 1 #xa7d0 #xa7d0 0 #xa7d1
    #xa7d1 1 #xa7d2 #xa7d2 0 #xa7d3 #xa7d3 1 #xa7d4 #xa7d4 0 #xa7d5 #xa7d5 1 #xa7d6 #xa7d6 0
    #xa7d7 #xa7d7 1 #xa7d8 #xa7d8 0 #xa7d9 #xa7d9 1 #xa7da #xa7da 0 #xa7db #xa7db 1 #xa7dc #xa7dc
    0 #xa7f1 #xa7f4 3 #xa7f5 #xa7f5 0 #xa7f6 #xa7f6 1 #xa7f7 #xa7f7 4 #xa7f8 #xa7f9 3 #xa7fa
    #xa7fa 1 #xa7fb #xa801 4 #xa802 #xa802 5 #xa803 #xa805 4 #xa806 #xa806 5 #xa807 #xa80a 4
    #xa80b #xa80b 5 #xa80c #xa822 4 #xa823 #xa824 6 #xa825 #xa826 5 #xa827 #xa827 6 #xa828 #xa82b
    21 #xa82c #xa82c 5 #xa830 #xa835 10 #xa836 #xa837 21 #xa838 #xa838 19 #xa839 #xa839 21 #xa840
    #xa873 4 #xa874 #xa877 17 #xa880 #xa881 6 #xa882 #xa8b3 4 #xa8b4 #xa8c3 6 #xa8c4 #xa8c5 5
    #xa8ce #xa8cf 17 #xa8d0 #xa8d9 8 #xa8e0 #xa8f1 5 #xa8f2 #xa8f7 4 #xa8f8 #xa8fa 17 #xa8fb
    #xa8fb 4 #xa8fc #xa8fc 17 #xa8fd #xa8fe 4 #xa8ff #xa8ff 5 #xa900 #xa909 8 #xa90a #xa925 4
    #xa926 #xa92d 5 #xa92e #xa92f 17 #xa930 #xa946 4 #xa947 #xa951 5 #xa952 #xa953 6 #xa95f #xa95f
    17 #xa960 #xa97c 4 #xa980 #xa982 5 #xa983 #xa983 6 #xa984 #xa9b2 4 #xa9b3 #xa9b3 5 #xa9b4
    #xa9b5 6 #xa9b6 #xa9b9 5 #xa9ba #xa9bb 6 #xa9bc #xa9bd 5 #xa9be #xa9c0 6 #xa9c1 #xa9cd 17
    #xa9cf #xa9cf 3 #xa9d0 #xa9d9 8 #xa9de #xa9df 17 #xa9e0 #xa9e4 4 #xa9e5 #xa9e5 5 #xa9e6 #xa9e6
    3 #xa9e7 #xa9ef 4 #xa9f0 #xa9f9 8 #xa9fa #xa9fe 4 #xaa00 #xaa28 4 #xaa29 #xaa2e 5 #xaa2f
    #xaa30 6 #xaa31 #xaa32 5 #xaa33 #xaa34 6 #xaa35 #xaa36 5 #xaa40 #xaa42 4 #xaa43 #xaa43 5
    #xaa44 #xaa4b 4 #xaa4c #xaa4c 5 #xaa4d #xaa4d 6 #xaa50 #xaa59 8 #xaa5c #xaa5f 17 #xaa60 #xaa6f
    4 #xaa70 #xaa70 3 #xaa71 #xaa76 4 #xaa77 #xaa79 21 #xaa7a #xaa7a 4 #xaa7b #xaa7b 6 #xaa7c
    #xaa7c 5 #xaa7d #xaa7d 6 #xaa7e #xaaaf 4 #xaab0 #xaab0 5 #xaab1 #xaab1 4 #xaab2 #xaab4 5
    #xaab5 #xaab6 4 #xaab7 #xaab8 5 #xaab9 #xaabd 4 #xaabe #xaabf 5 #xaac0 #xaac0 4 #xaac1 #xaac1
    5 #xaac2 #xaac2 4 #xaadb #xaadc 4 #xaadd #xaadd 3 #xaade #xaadf 17 #xaae0 #xaaea 4 #xaaeb
    #xaaeb 6 #xaaec #xaaed 5 #xaaee #xaaef 6 #xaaf0 #xaaf1 17 #xaaf2 #xaaf2 4 #xaaf3 #xaaf4 3
    #xaaf5 #xaaf5 6 #xaaf6 #xaaf6 5 #xab01 #xab06 4 #xab09 #xab0e 4 #xab11 #xab16 4 #xab20 #xab26
    4 #xab28 #xab2e 4 #xab30 #xab5a 1 #xab5b #xab5b 20 #xab5c #xab5f 3 #xab60 #xab68 1 #xab69
    #xab69 3 #xab6a #xab6b 20 #xab70 #xabbf 1 #xabc0 #xabe2 4 #xabe3 #xabe4 6 #xabe5 #xabe5 5
    #xabe6 #xabe7 6 #xabe8 #xabe8 5 #xabe9 #xabea 6 #xabeb #xabeb 17 #xabec #xabec 6 #xabed #xabed
    5 #xabf0 #xabf9 8 #xac00 #xd7a3 4 #xd7b0 #xd7c6 4 #xd7cb #xd7fb 4 #xd800 #xdfff 27 #xe000
    #xf8ff 28 #xf900 #xfa6d 4 #xfa70 #xfad9 4 #xfb00 #xfb06 1 #xfb13 #xfb17 1 #xfb1d #xfb1d 4
    #xfb1e #xfb1e 5 #xfb1f #xfb28 4 #xfb29 #xfb29 18 #xfb2a #xfb36 4 #xfb38 #xfb3c 4 #xfb3e #xfb3e
    4 #xfb40 #xfb41 4 #xfb43 #xfb44 4 #xfb46 #xfbb1 4 #xfbb2 #xfbc2 20 #xfbc3 #xfbd2 21 #xfbd3
    #xfd3d 4 #xfd3e #xfd3e 14 #xfd3f #xfd3f 13 #xfd40 #xfd4f 21 #xfd50 #xfd8f 4 #xfd90 #xfd91 21
    #xfd92 #xfdc7 4 #xfdc8 #xfdcf 21 #xfdf0 #xfdfb 4 #xfdfc #xfdfc 19 #xfdfd #xfdff 21 #xfe00
    #xfe0f 5 #xfe10 #xfe16 17 #xfe17 #xfe17 13 #xfe18 #xfe18 14 #xfe19 #xfe19 17 #xfe20 #xfe2f 5
    #xfe30 #xfe30 17 #xfe31 #xfe32 12 #xfe33 #xfe34 11 #xfe35 #xfe35 13 #xfe36 #xfe36 14 #xfe37
    #xfe37 13 #xfe38 #xfe38 14 #xfe39 #xfe39 13 #xfe3a #xfe3a 14 #xfe3b #xfe3b 13 #xfe3c #xfe3c 14
    #xfe3d #xfe3d 13 #xfe3e #xfe3e 14 #xfe3f #xfe3f 13 #xfe40 #xfe40 14 #xfe41 #xfe41 13 #xfe42
    #xfe42 14 #xfe43 #xfe43 13 #xfe44 #xfe44 14 #xfe45 #xfe46 17 #xfe47 #xfe47 13 #xfe48 #xfe48 14
    #xfe49 #xfe4c 17 #xfe4d #xfe4f 11 #xfe50 #xfe52 17 #xfe54 #xfe57 17 #xfe58 #xfe58 12 #xfe59
    #xfe59 13 #xfe5a #xfe5a 14 #xfe5b #xfe5b 13 #xfe5c #xfe5c 14 #xfe5d #xfe5d 13 #xfe5e #xfe5e 14
    #xfe5f #xfe61 17 #xfe62 #xfe62 18 #xfe63 #xfe63 12 #xfe64 #xfe66 18 #xfe68 #xfe68 17 #xfe69
    #xfe69 19 #xfe6a #xfe6b 17 #xfe70 #xfe74 4 #xfe76 #xfefc 4 #xfeff #xfeff 26 #xff01 #xff03 17
    #xff04 #xff04 19 #xff05 #xff07 17 #xff08 #xff08 13 #xff09 #xff09 14 #xff0a #xff0a 17 #xff0b
    #xff0b 18 #xff0c #xff0c 17 #xff0d #xff0d 12 #xff0e #xff0f 17 #xff10 #xff19 8 #xff1a #xff1b 17
    #xff1c #xff1e 18 #xff1f #xff20 17 #xff21 #xff3a 0 #xff3b #xff3b 13 #xff3c #xff3c 17 #xff3d
    #xff3d 14 #xff3e #xff3e 20 #xff3f #xff3f 11 #xff40 #xff40 20 #xff41 #xff5a 1 #xff5b #xff5b 13
    #xff5c #xff5c 18 #xff5d #xff5d 14 #xff5e #xff5e 18 #xff5f #xff5f 13 #xff60 #xff60 14 #xff61
    #xff61 17 #xff62 #xff62 13 #xff63 #xff63 14 #xff64 #xff65 17 #xff66 #xff6f 4 #xff70 #xff70 3
    #xff71 #xff9d 4 #xff9e #xff9f 3 #xffa0 #xffbe 4 #xffc2 #xffc7 4 #xffca #xffcf 4 #xffd2 #xffd7
    4 #xffda #xffdc 4 #xffe0 #xffe1 19 #xffe2 #xffe2 18 #xffe3 #xffe3 20 #xffe4 #xffe4 21 #xffe5
    #xffe6 19 #xffe8 #xffe8 21 #xffe9 #xffec 18 #xffed #xffee 21 #xfff9 #xfffb 26 #xfffc #xfffd 21
    #x10000 #x1000b 4 #x1000d #x10026 4 #x10028 #x1003a 4 #x1003c #x1003d 4 #x1003f #x1004d 4
    #x10050 #x1005d 4 #x10080 #x100fa 4 #x10100 #x10102 17 #x10107 #x10133 10 #x10137 #x1013f 21
    #x10140 #x10174 9 #x10175 #x10178 10 #x10179 #x10189 21 #x1018a #x1018b 10 #x1018c #x1018e 21
    #x10190 #x1019c 21 #x101a0 #x101a0 21 #x101d0 #x101fc 21 #x101fd #x101fd 5 #x10280 #x1029c 4
    #x102a0 #x102d0 4 #x102e0 #x102e0 5 #x102e1 #x102fb 10 #x10300 #x1031f 4 #x10320 #x10323 10
    #x1032d #x10340 4 #x10341 #x10341 9 #x10342 #x10349 4 #x1034a #x1034a 9 #x10350 #x10375 4
    #x10376 #x1037a 5 #x10380 #x1039d 4 #x1039f #x1039f 17 #x103a0 #x103c3 4 #x103c8 #x103cf 4
    #x103d0 #x103d0 17 #x103d1 #x103d5 9 #x10400 #x10427 0 #x10428 #x1044f 1 #x10450 #x1049d 4
    #x104a0 #x104a9 8 #x104b0 #x104d3 0 #x104d8 #x104fb 1 #x10500 #x10527 4 #x10530 #x10563 4
    #x1056f #x1056f 17 #x10570 #x1057a 0 #x1057c #x1058a 0 #x1058c #x10592 0 #x10594 #x10595 0
    #x10597 #x105a1 1 #x105a3 #x105b1 1 #x105b3 #x105b9 1 #x105bb #x105bc 1 #x105c0 #x105f3 4
    #x10600 #x10736 4 #x10740 #x10755 4 #x10760 #x10767 4 #x10780 #x10785 3 #x10787 #x107b0 3
    #x107b2 #x107ba 3 #x10800 #x10805 4 #x10808 #x10808 4 #x1080a #x10835 4 #x10837 #x10838 4
    #x1083c #x1083c 4 #x1083f #x10855 4 #x10857 #x10857 17 #x10858 #x1085f 10 #x10860 #x10876 4
    #x10877 #x10878 21 #x10879 #x1087f 10 #x10880 #x1089e 4 #x108a7 #x108af 10 #x108e0 #x108f2 4
    #x108f4 #x108f5 4 #x108fb #x108ff 10 #x10900 #x10915 4 #x10916 #x1091b 10 #x1091f #x1091f 17
    #x10920 #x10939 4 #x1093f #x1093f 17 #x10940 #x10959 4 #x10980 #x109b7 4 #x109bc #x109bd 10
    #x109be #x109bf 4 #x109c0 #x109cf 10 #x109d2 #x109ff 10 #x10a00 #x10a00 4 #x10a01 #x10a03 5
    #x10a05 #x10a06 5 #x10a0c #x10a0f 5 #x10a10 #x10a13 4 #x10a15 #x10a17 4 #x10a19 #x10a35 4
    #x10a38 #x10a3a 5 #x10a3f #x10a3f 5 #x10a40 #x10a48 10 #x10a50 #x10a58 17 #x10a60 #x10a7c 4
    #x10a7d #x10a7e 10 #x10a7f #x10a7f 17 #x10a80 #x10a9c 4 #x10a9d #x10a9f 10 #x10ac0 #x10ac7 4
    #x10ac8 #x10ac8 21 #x10ac9 #x10ae4 4 #x10ae5 #x10ae6 5 #x10aeb #x10aef 10 #x10af0 #x10af6 17
    #x10b00 #x10b35 4 #x10b39 #x10b3f 17 #x10b40 #x10b55 4 #x10b58 #x10b5f 10 #x10b60 #x10b72 4
    #x10b78 #x10b7f 10 #x10b80 #x10b91 4 #x10b99 #x10b9c 17 #x10ba9 #x10baf 10 #x10c00 #x10c48 4
    #x10c80 #x10cb2 0 #x10cc0 #x10cf2 1 #x10cfa #x10cff 10 #x10d00 #x10d23 4 #x10d24 #x10d27 5
    #x10d30 #x10d39 8 #x10d40 #x10d49 8 #x10d4a #x10d4d 4 #x10d4e #x10d4e 3 #x10d4f #x10d4f 4
    #x10d50 #x10d65 0 #x10d69 #x10d6d 5 #x10d6e #x10d6e 12 #x10d6f #x10d6f 3 #x10d70 #x10d85 1
    #x10d8e #x10d8f 18 #x10e60 #x10e7e 10 #x10e80 #x10ea9 4 #x10eab #x10eac 5 #x10ead #x10ead 12
    #x10eb0 #x10eb1 4 #x10ec2 #x10ec4 4 #x10ec5 #x10ec5 3 #x10ec6 #x10ec7 4 #x10ed0 #x10ed0 17
    #x10ed1 #x10ed8 21 #x10efa #x10eff 5 #x10f00 #x10f1c 4 #x10f1d #x10f26 10 #x10f27 #x10f27 4
    #x10f30 #x10f45 4 #x10f46 #x10f50 5 #x10f51 #x10f54 10 #x10f55 #x10f59 17 #x10f70 #x10f81 4
    #x10f82 #x10f85 5 #x10f86 #x10f89 17 #x10fb0 #x10fc4 4 #x10fc5 #x10fcb 10 #x10fe0 #x10ff6 4
    #x11000 #x11000 6 #x11001 #x11001 5 #x11002 #x11002 6 #x11003 #x11037 4 #x11038 #x11046 5
    #x11047 #x1104d 17 #x11052 #x11065 10 #x11066 #x1106f 8 #x11070 #x11070 5 #x11071 #x11072 4
    #x11073 #x11074 5 #x11075 #x11075 4 #x1107f #x11081 5 #x11082 #x11082 6 #x11083 #x110af 4
    #x110b0 #x110b2 6 #x110b3 #x110b6 5 #x110b7 #x110b8 6 #x110b9 #x110ba 5 #x110bb #x110bc 17
    #x110bd #x110bd 26 #x110be #x110c1 17 #x110c2 #x110c2 5 #x110cd #x110cd 26 #x110d0 #x110e8 4
    #x110f0 #x110f9 8 #x11100 #x11102 5 #x11103 #x11126 4 #x11127 #x1112b 5 #x1112c #x1112c 6
    #x1112d #x11134 5 #x11136 #x1113f 8 #x11140 #x11143 17 #x11144 #x11144 4 #x11145 #x11146 6
    #x11147 #x11147 4 #x11150 #x11172 4 #x11173 #x11173 5 #x11174 #x11175 17 #x11176 #x11176 4
    #x11180 #x11181 5 #x11182 #x11182 6 #x11183 #x111b2 4 #x111b3 #x111b5 6 #x111b6 #x111be 5
    #x111bf #x111c0 6 #x111c1 #x111c4 4 #x111c5 #x111c8 17 #x111c9 #x111cc 5 #x111cd #x111cd 17
    #x111ce #x111ce 6 #x111cf #x111cf 5 #x111d0 #x111d9 8 #x111da #x111da 4 #x111db #x111db 17
    #x111dc #x111dc 4 #x111dd #x111df 17 #x111e1 #x111f4 10 #x11200 #x11211 4 #x11213 #x1122b 4
    #x1122c #x1122e 6 #x1122f #x11231 5 #x11232 #x11233 6 #x11234 #x11234 5 #x11235 #x11235 6
    #x11236 #x11237 5 #x11238 #x1123d 17 #x1123e #x1123e 5 #x1123f #x11240 4 #x11241 #x11241 5
    #x11280 #x11286 4 #x11288 #x11288 4 #x1128a #x1128d 4 #x1128f #x1129d 4 #x1129f #x112a8 4
    #x112a9 #x112a9 17 #x112b0 #x112de 4 #x112df #x112df 5 #x112e0 #x112e2 6 #x112e3 #x112ea 5
    #x112f0 #x112f9 8 #x11300 #x11301 5 #x11302 #x11303 6 #x11305 #x1130c 4 #x1130f #x11310 4
    #x11313 #x11328 4 #x1132a #x11330 4 #x11332 #x11333 4 #x11335 #x11339 4 #x1133b #x1133c 5
    #x1133d #x1133d 4 #x1133e #x1133f 6 #x11340 #x11340 5 #x11341 #x11344 6 #x11347 #x11348 6
    #x1134b #x1134d 6 #x11350 #x11350 4 #x11357 #x11357 6 #x1135d #x11361 4 #x11362 #x11363 6
    #x11366 #x1136c 5 #x11370 #x11374 5 #x11380 #x11389 4 #x1138b #x1138b 4 #x1138e #x1138e 4
    #x11390 #x113b5 4 #x113b7 #x113b7 4 #x113b8 #x113ba 6 #x113bb #x113c0 5 #x113c2 #x113c2 6
    #x113c5 #x113c5 6 #x113c7 #x113ca 6 #x113cc #x113cd 6 #x113ce #x113ce 5 #x113cf #x113cf 6
    #x113d0 #x113d0 5 #x113d1 #x113d1 4 #x113d2 #x113d2 5 #x113d3 #x113d3 4 #x113d4 #x113d5 17
    #x113d7 #x113d8 17 #x113e1 #x113e2 5 #x11400 #x11434 4 #x11435 #x11437 6 #x11438 #x1143f 5
    #x11440 #x11441 6 #x11442 #x11444 5 #x11445 #x11445 6 #x11446 #x11446 5 #x11447 #x1144a 4
    #x1144b #x1144f 17 #x11450 #x11459 8 #x1145a #x1145b 17 #x1145d #x1145d 17 #x1145e #x1145e 5
    #x1145f #x11461 4 #x11480 #x114af 4 #x114b0 #x114b2 6 #x114b3 #x114b8 5 #x114b9 #x114b9 6
    #x114ba #x114ba 5 #x114bb #x114be 6 #x114bf #x114c0 5 #x114c1 #x114c1 6 #x114c2 #x114c3 5
    #x114c4 #x114c5 4 #x114c6 #x114c6 17 #x114c7 #x114c7 4 #x114d0 #x114d9 8 #x11580 #x115ae 4
    #x115af #x115b1 6 #x115b2 #x115b5 5 #x115b8 #x115bb 6 #x115bc #x115bd 5 #x115be #x115be 6
    #x115bf #x115c0 5 #x115c1 #x115d7 17 #x115d8 #x115db 4 #x115dc #x115dd 5 #x11600 #x1162f 4
    #x11630 #x11632 6 #x11633 #x1163a 5 #x1163b #x1163c 6 #x1163d #x1163d 5 #x1163e #x1163e 6
    #x1163f #x11640 5 #x11641 #x11643 17 #x11644 #x11644 4 #x11650 #x11659 8 #x11660 #x1166c 17
    #x11680 #x116aa 4 #x116ab #x116ab 5 #x116ac #x116ac 6 #x116ad #x116ad 5 #x116ae #x116af 6
    #x116b0 #x116b5 5 #x116b6 #x116b6 6 #x116b7 #x116b7 5 #x116b8 #x116b8 4 #x116b9 #x116b9 17
    #x116c0 #x116c9 8 #x116d0 #x116e3 8 #x11700 #x1171a 4 #x1171d #x1171d 5 #x1171e #x1171e 6
    #x1171f #x1171f 5 #x11720 #x11721 6 #x11722 #x11725 5 #x11726 #x11726 6 #x11727 #x1172b 5
    #x11730 #x11739 8 #x1173a #x1173b 10 #x1173c #x1173e 17 #x1173f #x1173f 21 #x11740 #x11746 4
    #x11800 #x1182b 4 #x1182c #x1182e 6 #x1182f #x11837 5 #x11838 #x11838 6 #x11839 #x1183a 5
    #x1183b #x1183b 17 #x118a0 #x118bf 0 #x118c0 #x118df 1 #x118e0 #x118e9 8 #x118ea #x118f2 10
    #x118ff #x11906 4 #x11909 #x11909 4 #x1190c #x11913 4 #x11915 #x11916 4 #x11918 #x1192f 4
    #x11930 #x11935 6 #x11937 #x11938 6 #x1193b #x1193c 5 #x1193d #x1193d 6 #x1193e #x1193e 5
    #x1193f #x1193f 4 #x11940 #x11940 6 #x11941 #x11941 4 #x11942 #x11942 6 #x11943 #x11943 5
    #x11944 #x11946 17 #x11950 #x11959 8 #x119a0 #x119a7 4 #x119aa #x119d0 4 #x119d1 #x119d3 6
    #x119d4 #x119d7 5 #x119da #x119db 5 #x119dc #x119df 6 #x119e0 #x119e0 5 #x119e1 #x119e1 4
    #x119e2 #x119e2 17 #x119e3 #x119e3 4 #x119e4 #x119e4 6 #x11a00 #x11a00 4 #x11a01 #x11a0a 5
    #x11a0b #x11a32 4 #x11a33 #x11a38 5 #x11a39 #x11a39 6 #x11a3a #x11a3a 4 #x11a3b #x11a3e 5
    #x11a3f #x11a46 17 #x11a47 #x11a47 5 #x11a50 #x11a50 4 #x11a51 #x11a56 5 #x11a57 #x11a58 6
    #x11a59 #x11a5b 5 #x11a5c #x11a89 4 #x11a8a #x11a96 5 #x11a97 #x11a97 6 #x11a98 #x11a99 5
    #x11a9a #x11a9c 17 #x11a9d #x11a9d 4 #x11a9e #x11aa2 17 #x11ab0 #x11af8 4 #x11b00 #x11b09 17
    #x11b60 #x11b60 5 #x11b61 #x11b61 6 #x11b62 #x11b64 5 #x11b65 #x11b65 6 #x11b66 #x11b66 5
    #x11b67 #x11b67 6 #x11bc0 #x11be0 4 #x11be1 #x11be1 17 #x11bf0 #x11bf9 8 #x11c00 #x11c08 4
    #x11c0a #x11c2e 4 #x11c2f #x11c2f 6 #x11c30 #x11c36 5 #x11c38 #x11c3d 5 #x11c3e #x11c3e 6
    #x11c3f #x11c3f 5 #x11c40 #x11c40 4 #x11c41 #x11c45 17 #x11c50 #x11c59 8 #x11c5a #x11c6c 10
    #x11c70 #x11c71 17 #x11c72 #x11c8f 4 #x11c92 #x11ca7 5 #x11ca9 #x11ca9 6 #x11caa #x11cb0 5
    #x11cb1 #x11cb1 6 #x11cb2 #x11cb3 5 #x11cb4 #x11cb4 6 #x11cb5 #x11cb6 5 #x11d00 #x11d06 4
    #x11d08 #x11d09 4 #x11d0b #x11d30 4 #x11d31 #x11d36 5 #x11d3a #x11d3a 5 #x11d3c #x11d3d 5
    #x11d3f #x11d45 5 #x11d46 #x11d46 4 #x11d47 #x11d47 5 #x11d50 #x11d59 8 #x11d60 #x11d65 4
    #x11d67 #x11d68 4 #x11d6a #x11d89 4 #x11d8a #x11d8e 6 #x11d90 #x11d91 5 #x11d93 #x11d94 6
    #x11d95 #x11d95 5 #x11d96 #x11d96 6 #x11d97 #x11d97 5 #x11d98 #x11d98 4 #x11da0 #x11da9 8
    #x11db0 #x11dd8 4 #x11dd9 #x11dd9 3 #x11dda #x11ddb 4 #x11de0 #x11de9 8 #x11ee0 #x11ef2 4
    #x11ef3 #x11ef4 5 #x11ef5 #x11ef6 6 #x11ef7 #x11ef8 17 #x11f00 #x11f01 5 #x11f02 #x11f02 4
    #x11f03 #x11f03 6 #x11f04 #x11f10 4 #x11f12 #x11f33 4 #x11f34 #x11f35 6 #x11f36 #x11f3a 5
    #x11f3e #x11f3f 6 #x11f40 #x11f40 5 #x11f41 #x11f41 6 #x11f42 #x11f42 5 #x11f43 #x11f4f 17
    #x11f50 #x11f59 8 #x11f5a #x11f5a 5 #x11fb0 #x11fb0 4 #x11fc0 #x11fd4 10 #x11fd5 #x11fdc 21
    #x11fdd #x11fe0 19 #x11fe1 #x11ff1 21 #x11fff #x11fff 17 #x12000 #x12399 4 #x12400 #x1246e 9
    #x12470 #x12474 17 #x12480 #x12543 4 #x12f90 #x12ff0 4 #x12ff1 #x12ff2 17 #x13000 #x1342f 4
    #x13430 #x1343f 26 #x13440 #x13440 5 #x13441 #x13446 4 #x13447 #x13455 5 #x13460 #x143fa 4
    #x14400 #x14646 4 #x16100 #x1611d 4 #x1611e #x16129 5 #x1612a #x1612c 6 #x1612d #x1612f 5
    #x16130 #x16139 8 #x16800 #x16a38 4 #x16a40 #x16a5e 4 #x16a60 #x16a69 8 #x16a6e #x16a6f 17
    #x16a70 #x16abe 4 #x16ac0 #x16ac9 8 #x16ad0 #x16aed 4 #x16af0 #x16af4 5 #x16af5 #x16af5 17
    #x16b00 #x16b2f 4 #x16b30 #x16b36 5 #x16b37 #x16b3b 17 #x16b3c #x16b3f 21 #x16b40 #x16b43 3
    #x16b44 #x16b44 17 #x16b45 #x16b45 21 #x16b50 #x16b59 8 #x16b5b #x16b61 10 #x16b63 #x16b77 4
    #x16b7d #x16b8f 4 #x16d40 #x16d42 3 #x16d43 #x16d6a 4 #x16d6b #x16d6c 3 #x16d6d #x16d6f 17
    #x16d70 #x16d79 8 #x16e40 #x16e5f 0 #x16e60 #x16e7f 1 #x16e80 #x16e96 10 #x16e97 #x16e9a 17
    #x16ea0 #x16eb8 0 #x16ebb #x16ed3 1 #x16f00 #x16f4a 4 #x16f4f #x16f4f 5 #x16f50 #x16f50 4
    #x16f51 #x16f87 6 #x16f8f #x16f92 5 #x16f93 #x16f9f 3 #x16fe0 #x16fe1 3 #x16fe2 #x16fe2 17
    #x16fe3 #x16fe3 3 #x16fe4 #x16fe4 5 #x16ff0 #x16ff1 6 #x16ff2 #x16ff3 3 #x16ff4 #x16ff6 9
    #x17000 #x18cd5 4 #x18cff #x18d1e 4 #x18d80 #x18df2 4 #x1aff0 #x1aff3 3 #x1aff5 #x1affb 3
    #x1affd #x1affe 3 #x1b000 #x1b122 4 #x1b132 #x1b132 4 #x1b150 #x1b152 4 #x1b155 #x1b155 4
    #x1b164 #x1b167 4 #x1b170 #x1b2fb 4 #x1bc00 #x1bc6a 4 #x1bc70 #x1bc7c 4 #x1bc80 #x1bc88 4
    #x1bc90 #x1bc99 4 #x1bc9c #x1bc9c 21 #x1bc9d #x1bc9e 5 #x1bc9f #x1bc9f 17 #x1bca0 #x1bca3 26
    #x1cc00 #x1ccef 21 #x1ccf0 #x1ccf9 8 #x1ccfa #x1ccfc 21 #x1cd00 #x1ceb3 21 #x1ceba #x1ced0 21
    #x1cee0 #x1ceef 21 #x1cef0 #x1cef0 18 #x1cf00 #x1cf2d 5 #x1cf30 #x1cf46 5 #x1cf50 #x1cfc3 21
    #x1d000 #x1d0f5 21 #x1d100 #x1d126 21 #x1d129 #x1d164 21 #x1d165 #x1d166 6 #x1d167 #x1d169 5
    #x1d16a #x1d16c 21 #x1d16d #x1d172 6 #x1d173 #x1d17a 26 #x1d17b #x1d182 5 #x1d183 #x1d184 21
    #x1d185 #x1d18b 5 #x1d18c #x1d1a9 21 #x1d1aa #x1d1ad 5 #x1d1ae #x1d1ea 21 #x1d200 #x1d241 21
    #x1d242 #x1d244 5 #x1d245 #x1d245 21 #x1d2c0 #x1d2d3 10 #x1d2e0 #x1d2f3 10 #x1d300 #x1d356 21
    #x1d360 #x1d378 10 #x1d400 #x1d419 0 #x1d41a #x1d433 1 #x1d434 #x1d44d 0 #x1d44e #x1d454 1
    #x1d456 #x1d467 1 #x1d468 #x1d481 0 #x1d482 #x1d49b 1 #x1d49c #x1d49c 0 #x1d49e #x1d49f 0
    #x1d4a2 #x1d4a2 0 #x1d4a5 #x1d4a6 0 #x1d4a9 #x1d4ac 0 #x1d4ae #x1d4b5 0 #x1d4b6 #x1d4b9 1
    #x1d4bb #x1d4bb 1 #x1d4bd #x1d4c3 1 #x1d4c5 #x1d4cf 1 #x1d4d0 #x1d4e9 0 #x1d4ea #x1d503 1
    #x1d504 #x1d505 0 #x1d507 #x1d50a 0 #x1d50d #x1d514 0 #x1d516 #x1d51c 0 #x1d51e #x1d537 1
    #x1d538 #x1d539 0 #x1d53b #x1d53e 0 #x1d540 #x1d544 0 #x1d546 #x1d546 0 #x1d54a #x1d550 0
    #x1d552 #x1d56b 1 #x1d56c #x1d585 0 #x1d586 #x1d59f 1 #x1d5a0 #x1d5b9 0 #x1d5ba #x1d5d3 1
    #x1d5d4 #x1d5ed 0 #x1d5ee #x1d607 1 #x1d608 #x1d621 0 #x1d622 #x1d63b 1 #x1d63c #x1d655 0
    #x1d656 #x1d66f 1 #x1d670 #x1d689 0 #x1d68a #x1d6a5 1 #x1d6a8 #x1d6c0 0 #x1d6c1 #x1d6c1 18
    #x1d6c2 #x1d6da 1 #x1d6db #x1d6db 18 #x1d6dc #x1d6e1 1 #x1d6e2 #x1d6fa 0 #x1d6fb #x1d6fb 18
    #x1d6fc #x1d714 1 #x1d715 #x1d715 18 #x1d716 #x1d71b 1 #x1d71c #x1d734 0 #x1d735 #x1d735 18
    #x1d736 #x1d74e 1 #x1d74f #x1d74f 18 #x1d750 #x1d755 1 #x1d756 #x1d76e 0 #x1d76f #x1d76f 18
    #x1d770 #x1d788 1 #x1d789 #x1d789 18 #x1d78a #x1d78f 1 #x1d790 #x1d7a8 0 #x1d7a9 #x1d7a9 18
    #x1d7aa #x1d7c2 1 #x1d7c3 #x1d7c3 18 #x1d7c4 #x1d7c9 1 #x1d7ca #x1d7ca 0 #x1d7cb #x1d7cb 1
    #x1d7ce #x1d7ff 8 #x1d800 #x1d9ff 21 #x1da00 #x1da36 5 #x1da37 #x1da3a 21 #x1da3b #x1da6c 5
    #x1da6d #x1da74 21 #x1da75 #x1da75 5 #x1da76 #x1da83 21 #x1da84 #x1da84 5 #x1da85 #x1da86 21
    #x1da87 #x1da8b 17 #x1da9b #x1da9f 5 #x1daa1 #x1daaf 5 #x1df00 #x1df09 1 #x1df0a #x1df0a 4
    #x1df0b #x1df1e 1 #x1df25 #x1df2a 1 #x1e000 #x1e006 5 #x1e008 #x1e018 5 #x1e01b #x1e021 5
    #x1e023 #x1e024 5 #x1e026 #x1e02a 5 #x1e030 #x1e06d 3 #x1e08f #x1e08f 5 #x1e100 #x1e12c 4
    #x1e130 #x1e136 5 #x1e137 #x1e13d 3 #x1e140 #x1e149 8 #x1e14e #x1e14e 4 #x1e14f #x1e14f 21
    #x1e290 #x1e2ad 4 #x1e2ae #x1e2ae 5 #x1e2c0 #x1e2eb 4 #x1e2ec #x1e2ef 5 #x1e2f0 #x1e2f9 8
    #x1e2ff #x1e2ff 19 #x1e4d0 #x1e4ea 4 #x1e4eb #x1e4eb 3 #x1e4ec #x1e4ef 5 #x1e4f0 #x1e4f9 8
    #x1e5d0 #x1e5ed 4 #x1e5ee #x1e5ef 5 #x1e5f0 #x1e5f0 4 #x1e5f1 #x1e5fa 8 #x1e5ff #x1e5ff 17
    #x1e6c0 #x1e6de 4 #x1e6e0 #x1e6e2 4 #x1e6e3 #x1e6e3 5 #x1e6e4 #x1e6e5 4 #x1e6e6 #x1e6e6 5
    #x1e6e7 #x1e6ed 4 #x1e6ee #x1e6ef 5 #x1e6f0 #x1e6f4 4 #x1e6f5 #x1e6f5 5 #x1e6fe #x1e6fe 4
    #x1e6ff #x1e6ff 3 #x1e7e0 #x1e7e6 4 #x1e7e8 #x1e7eb 4 #x1e7ed #x1e7ee 4 #x1e7f0 #x1e7fe 4
    #x1e800 #x1e8c4 4 #x1e8c7 #x1e8cf 10 #x1e8d0 #x1e8d6 5 #x1e900 #x1e921 0 #x1e922 #x1e943 1
    #x1e944 #x1e94a 5 #x1e94b #x1e94b 3 #x1e950 #x1e959 8 #x1e95e #x1e95f 17 #x1ec71 #x1ecab 10
    #x1ecac #x1ecac 21 #x1ecad #x1ecaf 10 #x1ecb0 #x1ecb0 19 #x1ecb1 #x1ecb4 10 #x1ed01 #x1ed2d 10
    #x1ed2e #x1ed2e 21 #x1ed2f #x1ed3d 10 #x1ee00 #x1ee03 4 #x1ee05 #x1ee1f 4 #x1ee21 #x1ee22 4
    #x1ee24 #x1ee24 4 #x1ee27 #x1ee27 4 #x1ee29 #x1ee32 4 #x1ee34 #x1ee37 4 #x1ee39 #x1ee39 4
    #x1ee3b #x1ee3b 4 #x1ee42 #x1ee42 4 #x1ee47 #x1ee47 4 #x1ee49 #x1ee49 4 #x1ee4b #x1ee4b 4
    #x1ee4d #x1ee4f 4 #x1ee51 #x1ee52 4 #x1ee54 #x1ee54 4 #x1ee57 #x1ee57 4 #x1ee59 #x1ee59 4
    #x1ee5b #x1ee5b 4 #x1ee5d #x1ee5d 4 #x1ee5f #x1ee5f 4 #x1ee61 #x1ee62 4 #x1ee64 #x1ee64 4
    #x1ee67 #x1ee6a 4 #x1ee6c #x1ee72 4 #x1ee74 #x1ee77 4 #x1ee79 #x1ee7c 4 #x1ee7e #x1ee7e 4
    #x1ee80 #x1ee89 4 #x1ee8b #x1ee9b 4 #x1eea1 #x1eea3 4 #x1eea5 #x1eea9 4 #x1eeab #x1eebb 4
    #x1eef0 #x1eef1 18 #x1f000 #x1f02b 21 #x1f030 #x1f093 21 #x1f0a0 #x1f0ae 21 #x1f0b1 #x1f0bf 21
    #x1f0c1 #x1f0cf 21 #x1f0d1 #x1f0f5 21 #x1f100 #x1f10c 10 #x1f10d #x1f1ad 21 #x1f1e6 #x1f202 21
    #x1f210 #x1f23b 21 #x1f240 #x1f248 21 #x1f250 #x1f251 21 #x1f260 #x1f265 21 #x1f300 #x1f3fa 21
    #x1f3fb #x1f3ff 20 #x1f400 #x1f6d8 21 #x1f6dc #x1f6ec 21 #x1f6f0 #x1f6fc 21 #x1f700 #x1f7d9 21
    #x1f7e0 #x1f7eb 21 #x1f7f0 #x1f7f0 21 #x1f800 #x1f80b 21 #x1f810 #x1f847 21 #x1f850 #x1f859 21
    #x1f860 #x1f887 21 #x1f890 #x1f8ad 21 #x1f8b0 #x1f8bb 21 #x1f8c0 #x1f8c1 21 #x1f8d0 #x1f8d8 18
    #x1f900 #x1fa57 21 #x1fa60 #x1fa6d 21 #x1fa70 #x1fa7c 21 #x1fa80 #x1fa8a 21 #x1fa8e #x1fac6 21
    #x1fac8 #x1fac8 21 #x1facd #x1fadc 21 #x1fadf #x1faea 21 #x1faef #x1faf8 21 #x1fb00 #x1fb92 21
    #x1fb94 #x1fbef 21 #x1fbf0 #x1fbf9 8 #x1fbfa #x1fbfa 21 #x20000 #x2a6df 4 #x2a700 #x2b81d 4
    #x2b820 #x2cead 4 #x2ceb0 #x2ebe0 4 #x2ebf0 #x2ee5d 4 #x2f800 #x2fa1d 4 #x30000 #x3134a 4
    #x31350 #x33479 4 #xe0001 #xe0001 26 #xe0020 #xe007f 26 #xe0100 #xe01ef 5 #xf0000 #xffffd 28
    #x100000 #x10fffd 28))

;; the same for `script-names`
(def script-names
  '#(
    Adlam Aghb Ahom Anatolian_Hieroglyphs Arab Armenian Armi Avestan Bali Bamu Bass Batak Beng
    Berf Bhaiksuki Bopo Brah Brai Bugi Buhd Cakm Canadian_Aboriginal Cari Cham Cher Chorasmian
    Common Copt Cpmn Cprt Cuneiform Cyrillic Deseret Deva Diak Dogr Dupl Egyp Elba Elym Ethi Gara
    Geor Glag Gong Gonm Goth Gran Greek Gujarati Gukh Gurmukhi Han Hang Hanifi_Rohingya Hano Hatr
    Hebr Hira Hmng Hmnp Hung Inherited Inscriptional_Pahlavi Inscriptional_Parthian Ital Java
    Kaithi Kali Kana Kannada Kawi Khar Khitan_Small_Script Khmer Khoj Khudawadi Kirat_Rai Lana Lao
    Latin Lepc Limb Lina Linb Lisu Lyci Lydi Mahajani Maka Malayalam Mand Mani Marc Medefaidrin
    Meetei_Mayek Mend Merc Mero Miao Modi Mong Mro Mult Myanmar Nabataean Nag_Mundari Nand Narb
    New_Tai_Lue Newa Nko Nshu Ogam Ol_Chiki Ol_Onal Old_Permic Old_Persian Old_Sogdian
    Old_South_Arabian Old_Turkic Old_Uyghur Oriya Osage Osma Palm Pau_Cin_Hau Phag Phlp Phnx
    Rejang Runic Samaritan Saur Sgnw Sharada Shavian Sidd Sidetic Sinh Sogd Sora Soyo Sund Sunu
    Sylo Syrc Tagalog Tagb Tai_Le Tai_Viet Tai_Yo Takr Tamil Tang Tangsa Telu Tfng Thaa Thai
    Tibetan Tirh Todhri Tolong_Siki Toto Tulu_Tigalari Ugar Unknown Vai Vith Wancho Wara Yezi Yi
    Zanabazar_Square))
(def script-aliases
  '(
    (Adlm . Adlam) (Arabic . Arab) (Armn . Armenian) (Avst . Avestan) (Balinese . Bali)
    (Bamum . Bamu) (Bassa_Vah . Bass) (Batk . Batak) (Bengali . Beng) (Beria_Erfe . Berf)
    (Bhks . Bhaiksuki) (Bopomofo . Bopo) (Brahmi . Brah) (Braille . Brai) (Buginese . Bugi)
    (Buhid . Buhd) (Cans . Canadian_Aboriginal) (Carian . Cari) (Caucasian_Albanian . Aghb)
    (Chakma . Cakm) (Cherokee . Cher) (Chrs . Chorasmian) (Coptic . Copt) (Cypriot . Cprt)
    (Cypro_Minoan . Cpmn) (Cyrl . Cyrillic) (Devanagari . Deva) (Dives_Akuru . Diak)
    (Dogra . Dogr) (Dsrt . Deseret) (Duployan . Dupl) (Egyptian_Hieroglyphs . Egyp)
    (Elbasan . Elba) (Elymaic . Elym) (Ethiopic . Ethi) (Garay . Gara) (Georgian . Geor)
    (Glagolitic . Glag) (Gothic . Goth) (Grantha . Gran) (Grek . Greek) (Gujr . Gujarati)
    (Gunjala_Gondi . Gong) (Guru . Gurmukhi) (Gurung_Khema . Gukh) (Hangul . Hang) (Hani . Han)
    (Hanunoo . Hano) (Hatran . Hatr) (Hebrew . Hebr) (Hiragana . Hira)
    (Hluw . Anatolian_Hieroglyphs) (Imperial_Aramaic . Armi) (Javanese . Java) (Katakana . Kana)
    (Kayah_Li . Kali) (Kharoshthi . Khar) (Khmr . Khmer) (Khojki . Khoj)
    (Kits . Khitan_Small_Script) (Knda . Kannada) (Krai . Kirat_Rai) (Kthi . Kaithi) (Laoo . Lao)
    (Latn . Latin) (Lepcha . Lepc) (Limbu . Limb) (Linear_A . Lina) (Linear_B . Linb)
    (Lycian . Lyci) (Lydian . Lydi) (Mahj . Mahajani) (Makasar . Maka) (Mandaic . Mand)
    (Manichaean . Mani) (Marchen . Marc) (Masaram_Gondi . Gonm) (Medf . Medefaidrin)
    (Mende_Kikakui . Mend) (Meroitic_Cursive . Merc) (Meroitic_Hieroglyphs . Mero)
    (Mlym . Malayalam) (Mongolian . Mong) (Mroo . Mro) (Mtei . Meetei_Mayek) (Multani . Mult)
    (Mymr . Myanmar) (Nagm . Nag_Mundari) (Nandinagari . Nand) (Nbat . Nabataean) (Nkoo . Nko)
    (Nushu . Nshu) (Nyiakeng_Puachue_Hmong . Hmnp) (Ogham . Ogam) (Olck . Ol_Chiki)
    (Old_Hungarian . Hung) (Old_Italic . Ital) (Old_North_Arabian . Narb) (Onao . Ol_Onal)
    (Orkh . Old_Turkic) (Orya . Oriya) (Osge . Osage) (Osmanya . Osma) (Ougr . Old_Uyghur)
    (Pahawh_Hmong . Hmng) (Palmyrene . Palm) (Pauc . Pau_Cin_Hau) (Perm . Old_Permic)
    (Phags_Pa . Phag) (Phli . Inscriptional_Pahlavi) (Phoenician . Phnx) (Plrd . Miao)
    (Prti . Inscriptional_Parthian) (Psalter_Pahlavi . Phlp) (Qaac . Copt) (Qaai . Inherited)
    (Rjng . Rejang) (Rohg . Hanifi_Rohingya) (Runr . Runic) (Samr . Samaritan)
    (Sarb . Old_South_Arabian) (Saurashtra . Saur) (Shaw . Shavian) (Shrd . Sharada)
    (Siddham . Sidd) (Sidt . Sidetic) (SignWriting . Sgnw) (Sind . Khudawadi) (Sinhala . Sinh)
    (Sogdian . Sogd) (Sogo . Old_Sogdian) (Sora_Sompeng . Sora) (Soyombo . Soyo)
    (Sundanese . Sund) (Sunuwar . Sunu) (Syloti_Nagri . Sylo) (Syriac . Syrc) (Tagbanwa . Tagb)
    (Tai_Tham . Lana) (Takri . Takr) (Tale . Tai_Le) (Talu . New_Tai_Lue) (Taml . Tamil)
    (Tangut . Tang) (Tavt . Tai_Viet) (Tayo . Tai_Yo) (Telugu . Telu) (Tglg . Tagalog)
    (Thaana . Thaa) (Tibt . Tibetan) (Tifinagh . Tfng) (Tirhuta . Tirh) (Tnsa . Tangsa)
    (Todr . Todhri) (Tols . Tolong_Siki) (Tutg . Tulu_Tigalari) (Ugaritic . Ugar) (Vaii . Vai)
    (Vithkuqi . Vith) (Warang_Citi . Wara) (Wcho . Wancho) (Xpeo . Old_Persian) (Xsux . Cuneiform)
    (Yezidi . Yezi) (Yiii . Yi) (Zanb . Zanabazar_Square) (Zinh . Inherited) (Zyyy . Common)
    (Zzzz . Unknown)))
(def script-ranges
  '#(
    #x0 #x40 26 #x41 #x5a 80 #x5b #x60 26 #x61 #x7a 80 #x7b #xa9 26 #xaa #xaa 80 #xab #xb9 26 #xba
    #xba 80 #xbb #xbf 26 #xc0 #xd6 80 #xd7 #xd7 26 #xd8 #xf6 80 #xf7 #xf7 26 #xf8 #x2b8 80 #x2b9
    #x2df 26 #x2e0 #x2e4 80 #x2e5 #x2e9 26 #x2ea #x2eb 15 #x2ec #x2ff 26 #x300 #x36f 62 #x370
    #x373 48 #x374 #x374 26 #x375 #x377 48 #x378 #x379 167 #x37a #x37d 48 #x37e #x37e 26 #x37f
    #x37f 48 #x380 #x383 167 #x384 #x384 48 #x385 #x385 26 #x386 #x386 48 #x387 #x387 26 #x388
    #x38a 48 #x38b #x38b 167 #x38c #x38c 48 #x38d #x38d 167 #x38e #x3a1 48 #x3a2 #x3a2 167 #x3a3
    #x3e1 48 #x3e2 #x3ef 27 #x3f0 #x3ff 48 #x400 #x484 31 #x485 #x486 62 #x487 #x52f 31 #x530
    #x530 167 #x531 #x556 5 #x557 #x558 167 #x559 #x58a 5 #x58b #x58c 167 #x58d #x58f 5 #x590
    #x590 167 #x591 #x5c7 57 #x5c8 #x5cf 167 #x5d0 #x5ea 57 #x5eb #x5ee 167 #x5ef #x5f4 57 #x5f5
    #x5ff 167 #x600 #x604 4 #x605 #x605 26 #x606 #x60b 4 #x60c #x60c 26 #x60d #x61a 4 #x61b #x61b
    26 #x61c #x61e 4 #x61f #x61f 26 #x620 #x63f 4 #x640 #x640 26 #x641 #x64a 4 #x64b #x655 62
    #x656 #x66f 4 #x670 #x670 62 #x671 #x6dc 4 #x6dd #x6dd 26 #x6de #x6ff 4 #x700 #x70d 146 #x70e
    #x70e 167 #x70f #x74a 146 #x74b #x74c 167 #x74d #x74f 146 #x750 #x77f 4 #x780 #x7b1 158 #x7b2
    #x7bf 167 #x7c0 #x7fa 111 #x7fb #x7fc 167 #x7fd #x7ff 111 #x800 #x82d 132 #x82e #x82f 167
    #x830 #x83e 132 #x83f #x83f 167 #x840 #x85b 91 #x85c #x85d 167 #x85e #x85e 91 #x85f #x85f 167
    #x860 #x86a 146 #x86b #x86f 167 #x870 #x891 4 #x892 #x896 167 #x897 #x8e1 4 #x8e2 #x8e2 26
    #x8e3 #x8ff 4 #x900 #x950 33 #x951 #x954 62 #x955 #x963 33 #x964 #x965 26 #x966 #x97f 33 #x980
    #x983 12 #x984 #x984 167 #x985 #x98c 12 #x98d #x98e 167 #x98f #x990 12 #x991 #x992 167 #x993
    #x9a8 12 #x9a9 #x9a9 167 #x9aa #x9b0 12 #x9b1 #x9b1 167 #x9b2 #x9b2 12 #x9b3 #x9b5 167 #x9b6
    #x9b9 12 #x9ba #x9bb 167 #x9bc #x9c4 12 #x9c5 #x9c6 167 #x9c7 #x9c8 12 #x9c9 #x9ca 167 #x9cb
    #x9ce 12 #x9cf #x9d6 167 #x9d7 #x9d7 12 #x9d8 #x9db 167 #x9dc #x9dd 12 #x9de #x9de 167 #x9df
    #x9e3 12 #x9e4 #x9e5 167 #x9e6 #x9fe 12 #x9ff #xa00 167 #xa01 #xa03 51 #xa04 #xa04 167 #xa05
    #xa0a 51 #xa0b #xa0e 167 #xa0f #xa10 51 #xa11 #xa12 167 #xa13 #xa28 51 #xa29 #xa29 167 #xa2a
    #xa30 51 #xa31 #xa31 167 #xa32 #xa33 51 #xa34 #xa34 167 #xa35 #xa36 51 #xa37 #xa37 167 #xa38
    #xa39 51 #xa3a #xa3b 167 #xa3c #xa3c 51 #xa3d #xa3d 167 #xa3e #xa42 51 #xa43 #xa46 167 #xa47
    #xa48 51 #xa49 #xa4a 167 #xa4b #xa4d 51 #xa4e #xa50 167 #xa51 #xa51 51 #xa52 #xa58 167 #xa59
    #xa5c 51 #xa5d #xa5d 167 #xa5e #xa5e 51 #xa5f #xa65 167 #xa66 #xa76 51 #xa77 #xa80 167 #xa81
    #xa83 49 #xa84 #xa84 167 #xa85 #xa8d 49 #xa8e #xa8e 167 #xa8f #xa91 49 #xa92 #xa92 167 #xa93
    #xaa8 49 #xaa9 #xaa9 167 #xaaa #xab0 49 #xab1 #xab1 167 #xab2 #xab3 49 #xab4 #xab4 167 #xab5
    #xab9 49 #xaba #xabb 167 #xabc #xac5 49 #xac6 #xac6 167 #xac7 #xac9 49 #xaca #xaca 167 #xacb
    #xacd 49 #xace #xacf 167 #xad0 #xad0 49 #xad1 #xadf 167 #xae0 #xae3 49 #xae4 #xae5 167 #xae6
    #xaf1 49 #xaf2 #xaf8 167 #xaf9 #xaff 49 #xb00 #xb00 167 #xb01 #xb03 122 #xb04 #xb04 167 #xb05
    #xb0c 122 #xb0d #xb0e 167 #xb0f #xb10 122 #xb11 #xb12 167 #xb13 #xb28 122 #xb29 #xb29 167
    #xb2a #xb30 122 #xb31 #xb31 167 #xb32 #xb33 122 #xb34 #xb34 167 #xb35 #xb39 122 #xb3a #xb3b
    167 #xb3c #xb44 122 #xb45 #xb46 167 #xb47 #xb48 122 #xb49 #xb4a 167 #xb4b #xb4d 122 #xb4e
    #xb54 167 #xb55 #xb57 122 #xb58 #xb5b 167 #xb5c #xb5d 122 #xb5e #xb5e 167 #xb5f #xb63 122
    #xb64 #xb65 167 #xb66 #xb77 122 #xb78 #xb81 167 #xb82 #xb83 153 #xb84 #xb84 167 #xb85 #xb8a
    153 #xb8b #xb8d 167 #xb8e #xb90 153 #xb91 #xb91 167 #xb92 #xb95 153 #xb96 #xb98 167 #xb99
    #xb9a 153 #xb9b #xb9b 167 #xb9c #xb9c 153 #xb9d #xb9d 167 #xb9e #xb9f 153 #xba0 #xba2 167
    #xba3 #xba4 153 #xba5 #xba7 167 #xba8 #xbaa 153 #xbab #xbad 167 #xbae #xbb9 153 #xbba #xbbd
    167 #xbbe #xbc2 153 #xbc3 #xbc5 167 #xbc6 #xbc8 153 #xbc9 #xbc9 167 #xbca #xbcd 153 #xbce
    #xbcf 167 #xbd0 #xbd0 153 #xbd1 #xbd6 167 #xbd7 #xbd7 153 #xbd8 #xbe5 167 #xbe6 #xbfa 153
    #xbfb #xbff 167 #xc00 #xc0c 156 #xc0d #xc0d 167 #xc0e #xc10 156 #xc11 #xc11 167 #xc12 #xc28
    156 #xc29 #xc29 167 #xc2a #xc39 156 #xc3a #xc3b 167 #xc3c #xc44 156 #xc45 #xc45 167 #xc46
    #xc48 156 #xc49 #xc49 167 #xc4a #xc4d 156 #xc4e #xc54 167 #xc55 #xc56 156 #xc57 #xc57 167
    #xc58 #xc5a 156 #xc5b #xc5b 167 #xc5c #xc5d 156 #xc5e #xc5f 167 #xc60 #xc63 156 #xc64 #xc65
    167 #xc66 #xc6f 156 #xc70 #xc76 167 #xc77 #xc7f 156 #xc80 #xc8c 70 #xc8d #xc8d 167 #xc8e #xc90
    70 #xc91 #xc91 167 #xc92 #xca8 70 #xca9 #xca9 167 #xcaa #xcb3 70 #xcb4 #xcb4 167 #xcb5 #xcb9
    70 #xcba #xcbb 167 #xcbc #xcc4 70 #xcc5 #xcc5 167 #xcc6 #xcc8 70 #xcc9 #xcc9 167 #xcca #xccd
    70 #xcce #xcd4 167 #xcd5 #xcd6 70 #xcd7 #xcdb 167 #xcdc #xcde 70 #xcdf #xcdf 167 #xce0 #xce3
    70 #xce4 #xce5 167 #xce6 #xcef 70 #xcf0 #xcf0 167 #xcf1 #xcf3 70 #xcf4 #xcff 167 #xd00 #xd0c
    90 #xd0d #xd0d 167 #xd0e #xd10 90 #xd11 #xd11 167 #xd12 #xd44 90 #xd45 #xd45 167 #xd46 #xd48
    90 #xd49 #xd49 167 #xd4a #xd4f 90 #xd50 #xd53 167 #xd54 #xd63 90 #xd64 #xd65 167 #xd66 #xd7f
    90 #xd80 #xd80 167 #xd81 #xd83 139 #xd84 #xd84 167 #xd85 #xd96 139 #xd97 #xd99 167 #xd9a #xdb1
    139 #xdb2 #xdb2 167 #xdb3 #xdbb 139 #xdbc #xdbc 167 #xdbd #xdbd 139 #xdbe #xdbf 167 #xdc0
    #xdc6 139 #xdc7 #xdc9 167 #xdca #xdca 139 #xdcb #xdce 167 #xdcf #xdd4 139 #xdd5 #xdd5 167
    #xdd6 #xdd6 139 #xdd7 #xdd7 167 #xdd8 #xddf 139 #xde0 #xde5 167 #xde6 #xdef 139 #xdf0 #xdf1
    167 #xdf2 #xdf4 139 #xdf5 #xe00 167 #xe01 #xe3a 159 #xe3b #xe3e 167 #xe3f #xe3f 26 #xe40 #xe5b
    159 #xe5c #xe80 167 #xe81 #xe82 79 #xe83 #xe83 167 #xe84 #xe84 79 #xe85 #xe85 167 #xe86 #xe8a
    79 #xe8b #xe8b 167 #xe8c #xea3 79 #xea4 #xea4 167 #xea5 #xea5 79 #xea6 #xea6 167 #xea7 #xebd
    79 #xebe #xebf 167 #xec0 #xec4 79 #xec5 #xec5 167 #xec6 #xec6 79 #xec7 #xec7 167 #xec8 #xece
    79 #xecf #xecf 167 #xed0 #xed9 79 #xeda #xedb 167 #xedc #xedf 79 #xee0 #xeff 167 #xf00 #xf47
    160 #xf48 #xf48 167 #xf49 #xf6c 160 #xf6d #xf70 167 #xf71 #xf97 160 #xf98 #xf98 167 #xf99
    #xfbc 160 #xfbd #xfbd 167 #xfbe #xfcc 160 #xfcd #xfcd 167 #xfce #xfd4 160 #xfd5 #xfd8 26 #xfd9
    #xfda 160 #xfdb #xfff 167 #x1000 #x109f 104 #x10a0 #x10c5 42 #x10c6 #x10c6 167 #x10c7 #x10c7
    42 #x10c8 #x10cc 167 #x10cd #x10cd 42 #x10ce #x10cf 167 #x10d0 #x10fa 42 #x10fb #x10fb 26
    #x10fc #x10ff 42 #x1100 #x11ff 53 #x1200 #x1248 40 #x1249 #x1249 167 #x124a #x124d 40 #x124e
    #x124f 167 #x1250 #x1256 40 #x1257 #x1257 167 #x1258 #x1258 40 #x1259 #x1259 167 #x125a #x125d
    40 #x125e #x125f 167 #x1260 #x1288 40 #x1289 #x1289 167 #x128a #x128d 40 #x128e #x128f 167
    #x1290 #x12b0 40 #x12b1 #x12b1 167 #x12b2 #x12b5 40 #x12b6 #x12b7 167 #x12b8 #x12be 40 #x12bf
    #x12bf 167 #x12c0 #x12c0 40 #x12c1 #x12c1 167 #x12c2 #x12c5 40 #x12c6 #x12c7 167 #x12c8 #x12d6
    40 #x12d7 #x12d7 167 #x12d8 #x1310 40 #x1311 #x1311 167 #x1312 #x1315 40 #x1316 #x1317 167
    #x1318 #x135a 40 #x135b #x135c 167 #x135d #x137c 40 #x137d #x137f 167 #x1380 #x1399 40 #x139a
    #x139f 167 #x13a0 #x13f5 24 #x13f6 #x13f7 167 #x13f8 #x13fd 24 #x13fe #x13ff 167 #x1400 #x167f
    21 #x1680 #x169c 113 #x169d #x169f 167 #x16a0 #x16ea 131 #x16eb #x16ed 26 #x16ee #x16f8 131
    #x16f9 #x16ff 167 #x1700 #x1715 147 #x1716 #x171e 167 #x171f #x171f 147 #x1720 #x1734 55
    #x1735 #x1736 26 #x1737 #x173f 167 #x1740 #x1753 19 #x1754 #x175f 167 #x1760 #x176c 148 #x176d
    #x176d 167 #x176e #x1770 148 #x1771 #x1771 167 #x1772 #x1773 148 #x1774 #x177f 167 #x1780
    #x17dd 74 #x17de #x17df 167 #x17e0 #x17e9 74 #x17ea #x17ef 167 #x17f0 #x17f9 74 #x17fa #x17ff
    167 #x1800 #x1801 101 #x1802 #x1803 26 #x1804 #x1804 101 #x1805 #x1805 26 #x1806 #x1819 101
    #x181a #x181f 167 #x1820 #x1878 101 #x1879 #x187f 167 #x1880 #x18aa 101 #x18ab #x18af 167
    #x18b0 #x18f5 21 #x18f6 #x18ff 167 #x1900 #x191e 82 #x191f #x191f 167 #x1920 #x192b 82 #x192c
    #x192f 167 #x1930 #x193b 82 #x193c #x193f 167 #x1940 #x1940 82 #x1941 #x1943 167 #x1944 #x194f
    82 #x1950 #x196d 149 #x196e #x196f 167 #x1970 #x1974 149 #x1975 #x197f 167 #x1980 #x19ab 109
    #x19ac #x19af 167 #x19b0 #x19c9 109 #x19ca #x19cf 167 #x19d0 #x19da 109 #x19db #x19dd 167
    #x19de #x19df 109 #x19e0 #x19ff 74 #x1a00 #x1a1b 18 #x1a1c #x1a1d 167 #x1a1e #x1a1f 18 #x1a20
    #x1a5e 78 #x1a5f #x1a5f 167 #x1a60 #x1a7c 78 #x1a7d #x1a7e 167 #x1a7f #x1a89 78 #x1a8a #x1a8f
    167 #x1a90 #x1a99 78 #x1a9a #x1a9f 167 #x1aa0 #x1aad 78 #x1aae #x1aaf 167 #x1ab0 #x1add 62
    #x1ade #x1adf 167 #x1ae0 #x1aeb 62 #x1aec #x1aff 167 #x1b00 #x1b4c 8 #x1b4d #x1b4d 167 #x1b4e
    #x1b7f 8 #x1b80 #x1bbf 143 #x1bc0 #x1bf3 11 #x1bf4 #x1bfb 167 #x1bfc #x1bff 11 #x1c00 #x1c37
    81 #x1c38 #x1c3a 167 #x1c3b #x1c49 81 #x1c4a #x1c4c 167 #x1c4d #x1c4f 81 #x1c50 #x1c7f 114
    #x1c80 #x1c8a 31 #x1c8b #x1c8f 167 #x1c90 #x1cba 42 #x1cbb #x1cbc 167 #x1cbd #x1cbf 42 #x1cc0
    #x1cc7 143 #x1cc8 #x1ccf 167 #x1cd0 #x1cd2 62 #x1cd3 #x1cd3 26 #x1cd4 #x1ce0 62 #x1ce1 #x1ce1
    26 #x1ce2 #x1ce8 62 #x1ce9 #x1cec 26 #x1ced #x1ced 62 #x1cee #x1cf3 26 #x1cf4 #x1cf4 62 #x1cf5
    #x1cf7 26 #x1cf8 #x1cf9 62 #x1cfa #x1cfa 26 #x1cfb #x1cff 167 #x1d00 #x1d25 80 #x1d26 #x1d2a
    48 #x1d2b #x1d2b 31 #x1d2c #x1d5c 80 #x1d5d #x1d61 48 #x1d62 #x1d65 80 #x1d66 #x1d6a 48 #x1d6b
    #x1d77 80 #x1d78 #x1d78 31 #x1d79 #x1dbe 80 #x1dbf #x1dbf 48 #x1dc0 #x1dff 62 #x1e00 #x1eff 80
    #x1f00 #x1f15 48 #x1f16 #x1f17 167 #x1f18 #x1f1d 48 #x1f1e #x1f1f 167 #x1f20 #x1f45 48 #x1f46
    #x1f47 167 #x1f48 #x1f4d 48 #x1f4e #x1f4f 167 #x1f50 #x1f57 48 #x1f58 #x1f58 167 #x1f59 #x1f59
    48 #x1f5a #x1f5a 167 #x1f5b #x1f5b 48 #x1f5c #x1f5c 167 #x1f5d #x1f5d 48 #x1f5e #x1f5e 167
    #x1f5f #x1f7d 48 #x1f7e #x1f7f 167 #x1f80 #x1fb4 48 #x1fb5 #x1fb5 167 #x1fb6 #x1fc4 48 #x1fc5
    #x1fc5 167 #x1fc6 #x1fd3 48 #x1fd4 #x1fd5 167 #x1fd6 #x1fdb 48 #x1fdc #x1fdc 167 #x1fdd #x1fef
    48 #x1ff0 #x1ff1 167 #x1ff2 #x1ff4 48 #x1ff5 #x1ff5 167 #x1ff6 #x1ffe 48 #x1fff #x1fff 167
    #x2000 #x200b 26 #x200c #x200d 62 #x200e #x2064 26 #x2065 #x2065 167 #x2066 #x2070 26 #x2071
    #x2071 80 #x2072 #x2073 167 #x2074 #x207e 26 #x207f #x207f 80 #x2080 #x208e 26 #x208f #x208f
    167 #x2090 #x209c 80 #x209d #x209f 167 #x20a0 #x20c1 26 #x20c2 #x20cf 167 #x20d0 #x20f0 62
    #x20f1 #x20ff 167 #x2100 #x2125 26 #x2126 #x2126 48 #x2127 #x2129 26 #x212a #x212b 80 #x212c
    #x2131 26 #x2132 #x2132 80 #x2133 #x214d 26 #x214e #x214e 80 #x214f #x215f 26 #x2160 #x2188 80
    #x2189 #x218b 26 #x218c #x218f 167 #x2190 #x2429 26 #x242a #x243f 167 #x2440 #x244a 26 #x244b
    #x245f 167 #x2460 #x27ff 26 #x2800 #x28ff 17 #x2900 #x2b73 26 #x2b74 #x2b75 167 #x2b76 #x2bff
    26 #x2c00 #x2c5f 43 #x2c60 #x2c7f 80 #x2c80 #x2cf3 27 #x2cf4 #x2cf8 167 #x2cf9 #x2cff 27
    #x2d00 #x2d25 42 #x2d26 #x2d26 167 #x2d27 #x2d27 42 #x2d28 #x2d2c 167 #x2d2d #x2d2d 42 #x2d2e
    #x2d2f 167 #x2d30 #x2d67 157 #x2d68 #x2d6e 167 #x2d6f #x2d70 157 #x2d71 #x2d7e 167 #x2d7f
    #x2d7f 157 #x2d80 #x2d96 40 #x2d97 #x2d9f 167 #x2da0 #x2da6 40 #x2da7 #x2da7 167 #x2da8 #x2dae
    40 #x2daf #x2daf 167 #x2db0 #x2db6 40 #x2db7 #x2db7 167 #x2db8 #x2dbe 40 #x2dbf #x2dbf 167
    #x2dc0 #x2dc6 40 #x2dc7 #x2dc7 167 #x2dc8 #x2dce 40 #x2dcf #x2dcf 167 #x2dd0 #x2dd6 40 #x2dd7
    #x2dd7 167 #x2dd8 #x2dde 40 #x2ddf #x2ddf 167 #x2de0 #x2dff 31 #x2e00 #x2e5d 26 #x2e5e #x2e7f
    167 #x2e80 #x2e99 52 #x2e9a #x2e9a 167 #x2e9b #x2ef3 52 #x2ef4 #x2eff 167 #x2f00 #x2fd5 52
    #x2fd6 #x2fef 167 #x2ff0 #x3004 26 #x3005 #x3005 52 #x3006 #x3006 26 #x3007 #x3007 52 #x3008
    #x3020 26 #x3021 #x3029 52 #x302a #x302d 62 #x302e #x302f 53 #x3030 #x3037 26 #x3038 #x303b 52
    #x303c #x303f 26 #x3040 #x3040 167 #x3041 #x3096 58 #x3097 #x3098 167 #x3099 #x309a 62 #x309b
    #x309c 26 #x309d #x309f 58 #x30a0 #x30a0 26 #x30a1 #x30fa 69 #x30fb #x30fc 26 #x30fd #x30ff 69
    #x3100 #x3104 167 #x3105 #x312f 15 #x3130 #x3130 167 #x3131 #x318e 53 #x318f #x318f 167 #x3190
    #x319f 26 #x31a0 #x31bf 15 #x31c0 #x31e5 26 #x31e6 #x31ee 167 #x31ef #x31ef 26 #x31f0 #x31ff
    69 #x3200 #x321e 53 #x321f #x321f 167 #x3220 #x325f 26 #x3260 #x327e 53 #x327f #x32cf 26
    #x32d0 #x32fe 69 #x32ff #x32ff 26 #x3300 #x3357 69 #x3358 #x33ff 26 #x3400 #x4dbf 52 #x4dc0
    #x4dff 26 #x4e00 #x9fff 52 #xa000 #xa48c 173 #xa48d #xa48f 167 #xa490 #xa4c6 173 #xa4c7 #xa4cf
    167 #xa4d0 #xa4ff 85 #xa500 #xa62b 168 #xa62c #xa63f 167 #xa640 #xa69f 31 #xa6a0 #xa6f7 9
    #xa6f8 #xa6ff 167 #xa700 #xa721 26 #xa722 #xa787 80 #xa788 #xa78a 26 #xa78b #xa7dc 80 #xa7dd
    #xa7f0 167 #xa7f1 #xa7ff 80 #xa800 #xa82c 145 #xa82d #xa82f 167 #xa830 #xa839 26 #xa83a #xa83f
    167 #xa840 #xa877 127 #xa878 #xa87f 167 #xa880 #xa8c5 133 #xa8c6 #xa8cd 167 #xa8ce #xa8d9 133
    #xa8da #xa8df 167 #xa8e0 #xa8ff 33 #xa900 #xa92d 68 #xa92e #xa92e 26 #xa92f #xa92f 68 #xa930
    #xa953 130 #xa954 #xa95e 167 #xa95f #xa95f 130 #xa960 #xa97c 53 #xa97d #xa97f 167 #xa980
    #xa9cd 66 #xa9ce #xa9ce 167 #xa9cf #xa9cf 26 #xa9d0 #xa9d9 66 #xa9da #xa9dd 167 #xa9de #xa9df
    66 #xa9e0 #xa9fe 104 #xa9ff #xa9ff 167 #xaa00 #xaa36 23 #xaa37 #xaa3f 167 #xaa40 #xaa4d 23
    #xaa4e #xaa4f 167 #xaa50 #xaa59 23 #xaa5a #xaa5b 167 #xaa5c #xaa5f 23 #xaa60 #xaa7f 104 #xaa80
    #xaac2 150 #xaac3 #xaada 167 #xaadb #xaadf 150 #xaae0 #xaaf6 95 #xaaf7 #xab00 167 #xab01
    #xab06 40 #xab07 #xab08 167 #xab09 #xab0e 40 #xab0f #xab10 167 #xab11 #xab16 40 #xab17 #xab1f
    167 #xab20 #xab26 40 #xab27 #xab27 167 #xab28 #xab2e 40 #xab2f #xab2f 167 #xab30 #xab5a 80
    #xab5b #xab5b 26 #xab5c #xab64 80 #xab65 #xab65 48 #xab66 #xab69 80 #xab6a #xab6b 26 #xab6c
    #xab6f 167 #xab70 #xabbf 24 #xabc0 #xabed 95 #xabee #xabef 167 #xabf0 #xabf9 95 #xabfa #xabff
    167 #xac00 #xd7a3 53 #xd7a4 #xd7af 167 #xd7b0 #xd7c6 53 #xd7c7 #xd7ca 167 #xd7cb #xd7fb 53
    #xd7fc #xf8ff 167 #xf900 #xfa6d 52 #xfa6e #xfa6f 167 #xfa70 #xfad9 52 #xfada #xfaff 167 #xfb00
    #xfb06 80 #xfb07 #xfb12 167 #xfb13 #xfb17 5 #xfb18 #xfb1c 167 #xfb1d #xfb36 57 #xfb37 #xfb37
    167 #xfb38 #xfb3c 57 #xfb3d #xfb3d 167 #xfb3e #xfb3e 57 #xfb3f #xfb3f 167 #xfb40 #xfb41 57
    #xfb42 #xfb42 167 #xfb43 #xfb44 57 #xfb45 #xfb45 167 #xfb46 #xfb4f 57 #xfb50 #xfd3d 4 #xfd3e
    #xfd3f 26 #xfd40 #xfdcf 4 #xfdd0 #xfdef 167 #xfdf0 #xfdff 4 #xfe00 #xfe0f 62 #xfe10 #xfe19 26
    #xfe1a #xfe1f 167 #xfe20 #xfe2d 62 #xfe2e #xfe2f 31 #xfe30 #xfe52 26 #xfe53 #xfe53 167 #xfe54
    #xfe66 26 #xfe67 #xfe67 167 #xfe68 #xfe6b 26 #xfe6c #xfe6f 167 #xfe70 #xfe74 4 #xfe75 #xfe75
    167 #xfe76 #xfefc 4 #xfefd #xfefe 167 #xfeff #xfeff 26 #xff00 #xff00 167 #xff01 #xff20 26
    #xff21 #xff3a 80 #xff3b #xff40 26 #xff41 #xff5a 80 #xff5b #xff65 26 #xff66 #xff6f 69 #xff70
    #xff70 26 #xff71 #xff9d 69 #xff9e #xff9f 26 #xffa0 #xffbe 53 #xffbf #xffc1 167 #xffc2 #xffc7
    53 #xffc8 #xffc9 167 #xffca #xffcf 53 #xffd0 #xffd1 167 #xffd2 #xffd7 53 #xffd8 #xffd9 167
    #xffda #xffdc 53 #xffdd #xffdf 167 #xffe0 #xffe6 26 #xffe7 #xffe7 167 #xffe8 #xffee 26 #xffef
    #xfff8 167 #xfff9 #xfffd 26 #xfffe #xffff 167 #x10000 #x1000b 84 #x1000c #x1000c 167 #x1000d
    #x10026 84 #x10027 #x10027 167 #x10028 #x1003a 84 #x1003b #x1003b 167 #x1003c #x1003d 84
    #x1003e #x1003e 167 #x1003f #x1004d 84 #x1004e #x1004f 167 #x10050 #x1005d 84 #x1005e #x1007f
    167 #x10080 #x100fa 84 #x100fb #x100ff 167 #x10100 #x10102 26 #x10103 #x10106 167 #x10107
    #x10133 26 #x10134 #x10136 167 #x10137 #x1013f 26 #x10140 #x1018e 48 #x1018f #x1018f 167
    #x10190 #x1019c 26 #x1019d #x1019f 167 #x101a0 #x101a0 48 #x101a1 #x101cf 167 #x101d0 #x101fc
    26 #x101fd #x101fd 62 #x101fe #x1027f 167 #x10280 #x1029c 86 #x1029d #x1029f 167 #x102a0
    #x102d0 22 #x102d1 #x102df 167 #x102e0 #x102e0 62 #x102e1 #x102fb 26 #x102fc #x102ff 167
    #x10300 #x10323 65 #x10324 #x1032c 167 #x1032d #x1032f 65 #x10330 #x1034a 46 #x1034b #x1034f
    167 #x10350 #x1037a 116 #x1037b #x1037f 167 #x10380 #x1039d 166 #x1039e #x1039e 167 #x1039f
    #x1039f 166 #x103a0 #x103c3 117 #x103c4 #x103c7 167 #x103c8 #x103d5 117 #x103d6 #x103ff 167
    #x10400 #x1044f 32 #x10450 #x1047f 136 #x10480 #x1049d 124 #x1049e #x1049f 167 #x104a0 #x104a9
    124 #x104aa #x104af 167 #x104b0 #x104d3 123 #x104d4 #x104d7 167 #x104d8 #x104fb 123 #x104fc
    #x104ff 167 #x10500 #x10527 38 #x10528 #x1052f 167 #x10530 #x10563 1 #x10564 #x1056e 167
    #x1056f #x1056f 1 #x10570 #x1057a 169 #x1057b #x1057b 167 #x1057c #x1058a 169 #x1058b #x1058b
    167 #x1058c #x10592 169 #x10593 #x10593 167 #x10594 #x10595 169 #x10596 #x10596 167 #x10597
    #x105a1 169 #x105a2 #x105a2 167 #x105a3 #x105b1 169 #x105b2 #x105b2 167 #x105b3 #x105b9 169
    #x105ba #x105ba 167 #x105bb #x105bc 169 #x105bd #x105bf 167 #x105c0 #x105f3 162 #x105f4
    #x105ff 167 #x10600 #x10736 83 #x10737 #x1073f 167 #x10740 #x10755 83 #x10756 #x1075f 167
    #x10760 #x10767 83 #x10768 #x1077f 167 #x10780 #x10785 80 #x10786 #x10786 167 #x10787 #x107b0
    80 #x107b1 #x107b1 167 #x107b2 #x107ba 80 #x107bb #x107ff 167 #x10800 #x10805 29 #x10806
    #x10807 167 #x10808 #x10808 29 #x10809 #x10809 167 #x1080a #x10835 29 #x10836 #x10836 167
    #x10837 #x10838 29 #x10839 #x1083b 167 #x1083c #x1083c 29 #x1083d #x1083e 167 #x1083f #x1083f
    29 #x10840 #x10855 6 #x10856 #x10856 167 #x10857 #x1085f 6 #x10860 #x1087f 125 #x10880 #x1089e
    105 #x1089f #x108a6 167 #x108a7 #x108af 105 #x108b0 #x108df 167 #x108e0 #x108f2 56 #x108f3
    #x108f3 167 #x108f4 #x108f5 56 #x108f6 #x108fa 167 #x108fb #x108ff 56 #x10900 #x1091b 129
    #x1091c #x1091e 167 #x1091f #x1091f 129 #x10920 #x10939 87 #x1093a #x1093e 167 #x1093f #x1093f
    87 #x10940 #x10959 138 #x1095a #x1097f 167 #x10980 #x1099f 98 #x109a0 #x109b7 97 #x109b8
    #x109bb 167 #x109bc #x109cf 97 #x109d0 #x109d1 167 #x109d2 #x109ff 97 #x10a00 #x10a03 72
    #x10a04 #x10a04 167 #x10a05 #x10a06 72 #x10a07 #x10a0b 167 #x10a0c #x10a13 72 #x10a14 #x10a14
    167 #x10a15 #x10a17 72 #x10a18 #x10a18 167 #x10a19 #x10a35 72 #x10a36 #x10a37 167 #x10a38
    #x10a3a 72 #x10a3b #x10a3e 167 #x10a3f #x10a48 72 #x10a49 #x10a4f 167 #x10a50 #x10a58 72
    #x10a59 #x10a5f 167 #x10a60 #x10a7f 119 #x10a80 #x10a9f 108 #x10aa0 #x10abf 167 #x10ac0
    #x10ae6 92 #x10ae7 #x10aea 167 #x10aeb #x10af6 92 #x10af7 #x10aff 167 #x10b00 #x10b35 7
    #x10b36 #x10b38 167 #x10b39 #x10b3f 7 #x10b40 #x10b55 64 #x10b56 #x10b57 167 #x10b58 #x10b5f
    64 #x10b60 #x10b72 63 #x10b73 #x10b77 167 #x10b78 #x10b7f 63 #x10b80 #x10b91 128 #x10b92
    #x10b98 167 #x10b99 #x10b9c 128 #x10b9d #x10ba8 167 #x10ba9 #x10baf 128 #x10bb0 #x10bff 167
    #x10c00 #x10c48 120 #x10c49 #x10c7f 167 #x10c80 #x10cb2 61 #x10cb3 #x10cbf 167 #x10cc0 #x10cf2
    61 #x10cf3 #x10cf9 167 #x10cfa #x10cff 61 #x10d00 #x10d27 54 #x10d28 #x10d2f 167 #x10d30
    #x10d39 54 #x10d3a #x10d3f 167 #x10d40 #x10d65 41 #x10d66 #x10d68 167 #x10d69 #x10d85 41
    #x10d86 #x10d8d 167 #x10d8e #x10d8f 41 #x10d90 #x10e5f 167 #x10e60 #x10e7e 4 #x10e7f #x10e7f
    167 #x10e80 #x10ea9 172 #x10eaa #x10eaa 167 #x10eab #x10ead 172 #x10eae #x10eaf 167 #x10eb0
    #x10eb1 172 #x10eb2 #x10ec1 167 #x10ec2 #x10ec7 4 #x10ec8 #x10ecf 167 #x10ed0 #x10ed8 4
    #x10ed9 #x10ef9 167 #x10efa #x10eff 4 #x10f00 #x10f27 118 #x10f28 #x10f2f 167 #x10f30 #x10f59
    140 #x10f5a #x10f6f 167 #x10f70 #x10f89 121 #x10f8a #x10faf 167 #x10fb0 #x10fcb 25 #x10fcc
    #x10fdf 167 #x10fe0 #x10ff6 39 #x10ff7 #x10fff 167 #x11000 #x1104d 16 #x1104e #x11051 167
    #x11052 #x11075 16 #x11076 #x1107e 167 #x1107f #x1107f 16 #x11080 #x110c2 67 #x110c3 #x110cc
    167 #x110cd #x110cd 67 #x110ce #x110cf 167 #x110d0 #x110e8 141 #x110e9 #x110ef 167 #x110f0
    #x110f9 141 #x110fa #x110ff 167 #x11100 #x11134 20 #x11135 #x11135 167 #x11136 #x11147 20
    #x11148 #x1114f 167 #x11150 #x11176 88 #x11177 #x1117f 167 #x11180 #x111df 135 #x111e0 #x111e0
    167 #x111e1 #x111f4 139 #x111f5 #x111ff 167 #x11200 #x11211 75 #x11212 #x11212 167 #x11213
    #x11241 75 #x11242 #x1127f 167 #x11280 #x11286 103 #x11287 #x11287 167 #x11288 #x11288 103
    #x11289 #x11289 167 #x1128a #x1128d 103 #x1128e #x1128e 167 #x1128f #x1129d 103 #x1129e
    #x1129e 167 #x1129f #x112a9 103 #x112aa #x112af 167 #x112b0 #x112ea 76 #x112eb #x112ef 167
    #x112f0 #x112f9 76 #x112fa #x112ff 167 #x11300 #x11303 47 #x11304 #x11304 167 #x11305 #x1130c
    47 #x1130d #x1130e 167 #x1130f #x11310 47 #x11311 #x11312 167 #x11313 #x11328 47 #x11329
    #x11329 167 #x1132a #x11330 47 #x11331 #x11331 167 #x11332 #x11333 47 #x11334 #x11334 167
    #x11335 #x11339 47 #x1133a #x1133a 167 #x1133b #x1133b 62 #x1133c #x11344 47 #x11345 #x11346
    167 #x11347 #x11348 47 #x11349 #x1134a 167 #x1134b #x1134d 47 #x1134e #x1134f 167 #x11350
    #x11350 47 #x11351 #x11356 167 #x11357 #x11357 47 #x11358 #x1135c 167 #x1135d #x11363 47
    #x11364 #x11365 167 #x11366 #x1136c 47 #x1136d #x1136f 167 #x11370 #x11374 47 #x11375 #x1137f
    167 #x11380 #x11389 165 #x1138a #x1138a 167 #x1138b #x1138b 165 #x1138c #x1138d 167 #x1138e
    #x1138e 165 #x1138f #x1138f 167 #x11390 #x113b5 165 #x113b6 #x113b6 167 #x113b7 #x113c0 165
    #x113c1 #x113c1 167 #x113c2 #x113c2 165 #x113c3 #x113c4 167 #x113c5 #x113c5 165 #x113c6
    #x113c6 167 #x113c7 #x113ca 165 #x113cb #x113cb 167 #x113cc #x113d5 165 #x113d6 #x113d6 167
    #x113d7 #x113d8 165 #x113d9 #x113e0 167 #x113e1 #x113e2 165 #x113e3 #x113ff 167 #x11400
    #x1145b 110 #x1145c #x1145c 167 #x1145d #x11461 110 #x11462 #x1147f 167 #x11480 #x114c7 161
    #x114c8 #x114cf 167 #x114d0 #x114d9 161 #x114da #x1157f 167 #x11580 #x115b5 137 #x115b6
    #x115b7 167 #x115b8 #x115dd 137 #x115de #x115ff 167 #x11600 #x11644 100 #x11645 #x1164f 167
    #x11650 #x11659 100 #x1165a #x1165f 167 #x11660 #x1166c 101 #x1166d #x1167f 167 #x11680
    #x116b9 152 #x116ba #x116bf 167 #x116c0 #x116c9 152 #x116ca #x116cf 167 #x116d0 #x116e3 104
    #x116e4 #x116ff 167 #x11700 #x1171a 2 #x1171b #x1171c 167 #x1171d #x1172b 2 #x1172c #x1172f
    167 #x11730 #x11746 2 #x11747 #x117ff 167 #x11800 #x1183b 35 #x1183c #x1189f 167 #x118a0
    #x118f2 171 #x118f3 #x118fe 167 #x118ff #x118ff 171 #x11900 #x11906 34 #x11907 #x11908 167
    #x11909 #x11909 34 #x1190a #x1190b 167 #x1190c #x11913 34 #x11914 #x11914 167 #x11915 #x11916
    34 #x11917 #x11917 167 #x11918 #x11935 34 #x11936 #x11936 167 #x11937 #x11938 34 #x11939
    #x1193a 167 #x1193b #x11946 34 #x11947 #x1194f 167 #x11950 #x11959 34 #x1195a #x1199f 167
    #x119a0 #x119a7 107 #x119a8 #x119a9 167 #x119aa #x119d7 107 #x119d8 #x119d9 167 #x119da
    #x119e4 107 #x119e5 #x119ff 167 #x11a00 #x11a47 174 #x11a48 #x11a4f 167 #x11a50 #x11aa2 142
    #x11aa3 #x11aaf 167 #x11ab0 #x11abf 21 #x11ac0 #x11af8 126 #x11af9 #x11aff 167 #x11b00 #x11b09
    33 #x11b0a #x11b5f 167 #x11b60 #x11b67 135 #x11b68 #x11bbf 167 #x11bc0 #x11be1 144 #x11be2
    #x11bef 167 #x11bf0 #x11bf9 144 #x11bfa #x11bff 167 #x11c00 #x11c08 14 #x11c09 #x11c09 167
    #x11c0a #x11c36 14 #x11c37 #x11c37 167 #x11c38 #x11c45 14 #x11c46 #x11c4f 167 #x11c50 #x11c6c
    14 #x11c6d #x11c6f 167 #x11c70 #x11c8f 93 #x11c90 #x11c91 167 #x11c92 #x11ca7 93 #x11ca8
    #x11ca8 167 #x11ca9 #x11cb6 93 #x11cb7 #x11cff 167 #x11d00 #x11d06 45 #x11d07 #x11d07 167
    #x11d08 #x11d09 45 #x11d0a #x11d0a 167 #x11d0b #x11d36 45 #x11d37 #x11d39 167 #x11d3a #x11d3a
    45 #x11d3b #x11d3b 167 #x11d3c #x11d3d 45 #x11d3e #x11d3e 167 #x11d3f #x11d47 45 #x11d48
    #x11d4f 167 #x11d50 #x11d59 45 #x11d5a #x11d5f 167 #x11d60 #x11d65 44 #x11d66 #x11d66 167
    #x11d67 #x11d68 44 #x11d69 #x11d69 167 #x11d6a #x11d8e 44 #x11d8f #x11d8f 167 #x11d90 #x11d91
    44 #x11d92 #x11d92 167 #x11d93 #x11d98 44 #x11d99 #x11d9f 167 #x11da0 #x11da9 44 #x11daa
    #x11daf 167 #x11db0 #x11ddb 163 #x11ddc #x11ddf 167 #x11de0 #x11de9 163 #x11dea #x11edf 167
    #x11ee0 #x11ef8 89 #x11ef9 #x11eff 167 #x11f00 #x11f10 71 #x11f11 #x11f11 167 #x11f12 #x11f3a
    71 #x11f3b #x11f3d 167 #x11f3e #x11f5a 71 #x11f5b #x11faf 167 #x11fb0 #x11fb0 85 #x11fb1
    #x11fbf 167 #x11fc0 #x11ff1 153 #x11ff2 #x11ffe 167 #x11fff #x11fff 153 #x12000 #x12399 30
    #x1239a #x123ff 167 #x12400 #x1246e 30 #x1246f #x1246f 167 #x12470 #x12474 30 #x12475 #x1247f
    167 #x12480 #x12543 30 #x12544 #x12f8f 167 #x12f90 #x12ff2 28 #x12ff3 #x12fff 167 #x13000
    #x13455 37 #x13456 #x1345f 167 #x13460 #x143fa 37 #x143fb #x143ff 167 #x14400 #x14646 3
    #x14647 #x160ff 167 #x16100 #x16139 50 #x1613a #x167ff 167 #x16800 #x16a38 9 #x16a39 #x16a3f
    167 #x16a40 #x16a5e 102 #x16a5f #x16a5f 167 #x16a60 #x16a69 102 #x16a6a #x16a6d 167 #x16a6e
    #x16a6f 102 #x16a70 #x16abe 155 #x16abf #x16abf 167 #x16ac0 #x16ac9 155 #x16aca #x16acf 167
    #x16ad0 #x16aed 10 #x16aee #x16aef 167 #x16af0 #x16af5 10 #x16af6 #x16aff 167 #x16b00 #x16b45
    59 #x16b46 #x16b4f 167 #x16b50 #x16b59 59 #x16b5a #x16b5a 167 #x16b5b #x16b61 59 #x16b62
    #x16b62 167 #x16b63 #x16b77 59 #x16b78 #x16b7c 167 #x16b7d #x16b8f 59 #x16b90 #x16d3f 167
    #x16d40 #x16d79 77 #x16d7a #x16e3f 167 #x16e40 #x16e9a 94 #x16e9b #x16e9f 167 #x16ea0 #x16eb8
    13 #x16eb9 #x16eba 167 #x16ebb #x16ed3 13 #x16ed4 #x16eff 167 #x16f00 #x16f4a 99 #x16f4b
    #x16f4e 167 #x16f4f #x16f87 99 #x16f88 #x16f8e 167 #x16f8f #x16f9f 99 #x16fa0 #x16fdf 167
    #x16fe0 #x16fe0 154 #x16fe1 #x16fe1 112 #x16fe2 #x16fe3 52 #x16fe4 #x16fe4 73 #x16fe5 #x16fef
    167 #x16ff0 #x16ff6 52 #x16ff7 #x16fff 167 #x17000 #x18aff 154 #x18b00 #x18cd5 73 #x18cd6
    #x18cfe 167 #x18cff #x18cff 73 #x18d00 #x18d1e 154 #x18d1f #x18d7f 167 #x18d80 #x18df2 154
    #x18df3 #x1afef 167 #x1aff0 #x1aff3 69 #x1aff4 #x1aff4 167 #x1aff5 #x1affb 69 #x1affc #x1affc
    167 #x1affd #x1affe 69 #x1afff #x1afff 167 #x1b000 #x1b000 69 #x1b001 #x1b11f 58 #x1b120
    #x1b122 69 #x1b123 #x1b131 167 #x1b132 #x1b132 58 #x1b133 #x1b14f 167 #x1b150 #x1b152 58
    #x1b153 #x1b154 167 #x1b155 #x1b155 69 #x1b156 #x1b163 167 #x1b164 #x1b167 69 #x1b168 #x1b16f
    167 #x1b170 #x1b2fb 112 #x1b2fc #x1bbff 167 #x1bc00 #x1bc6a 36 #x1bc6b #x1bc6f 167 #x1bc70
    #x1bc7c 36 #x1bc7d #x1bc7f 167 #x1bc80 #x1bc88 36 #x1bc89 #x1bc8f 167 #x1bc90 #x1bc99 36
    #x1bc9a #x1bc9b 167 #x1bc9c #x1bc9f 36 #x1bca0 #x1bca3 26 #x1bca4 #x1cbff 167 #x1cc00 #x1ccfc
    26 #x1ccfd #x1ccff 167 #x1cd00 #x1ceb3 26 #x1ceb4 #x1ceb9 167 #x1ceba #x1ced0 26 #x1ced1
    #x1cedf 167 #x1cee0 #x1cef0 26 #x1cef1 #x1ceff 167 #x1cf00 #x1cf2d 62 #x1cf2e #x1cf2f 167
    #x1cf30 #x1cf46 62 #x1cf47 #x1cf4f 167 #x1cf50 #x1cfc3 26 #x1cfc4 #x1cfff 167 #x1d000 #x1d0f5
    26 #x1d0f6 #x1d0ff 167 #x1d100 #x1d126 26 #x1d127 #x1d128 167 #x1d129 #x1d166 26 #x1d167
    #x1d169 62 #x1d16a #x1d17a 26 #x1d17b #x1d182 62 #x1d183 #x1d184 26 #x1d185 #x1d18b 62 #x1d18c
    #x1d1a9 26 #x1d1aa #x1d1ad 62 #x1d1ae #x1d1ea 26 #x1d1eb #x1d1ff 167 #x1d200 #x1d245 48
    #x1d246 #x1d2bf 167 #x1d2c0 #x1d2d3 26 #x1d2d4 #x1d2df 167 #x1d2e0 #x1d2f3 26 #x1d2f4 #x1d2ff
    167 #x1d300 #x1d356 26 #x1d357 #x1d35f 167 #x1d360 #x1d378 26 #x1d379 #x1d3ff 167 #x1d400
    #x1d454 26 #x1d455 #x1d455 167 #x1d456 #x1d49c 26 #x1d49d #x1d49d 167 #x1d49e #x1d49f 26
    #x1d4a0 #x1d4a1 167 #x1d4a2 #x1d4a2 26 #x1d4a3 #x1d4a4 167 #x1d4a5 #x1d4a6 26 #x1d4a7 #x1d4a8
    167 #x1d4a9 #x1d4ac 26 #x1d4ad #x1d4ad 167 #x1d4ae #x1d4b9 26 #x1d4ba #x1d4ba 167 #x1d4bb
    #x1d4bb 26 #x1d4bc #x1d4bc 167 #x1d4bd #x1d4c3 26 #x1d4c4 #x1d4c4 167 #x1d4c5 #x1d505 26
    #x1d506 #x1d506 167 #x1d507 #x1d50a 26 #x1d50b #x1d50c 167 #x1d50d #x1d514 26 #x1d515 #x1d515
    167 #x1d516 #x1d51c 26 #x1d51d #x1d51d 167 #x1d51e #x1d539 26 #x1d53a #x1d53a 167 #x1d53b
    #x1d53e 26 #x1d53f #x1d53f 167 #x1d540 #x1d544 26 #x1d545 #x1d545 167 #x1d546 #x1d546 26
    #x1d547 #x1d549 167 #x1d54a #x1d550 26 #x1d551 #x1d551 167 #x1d552 #x1d6a5 26 #x1d6a6 #x1d6a7
    167 #x1d6a8 #x1d7cb 26 #x1d7cc #x1d7cd 167 #x1d7ce #x1d7ff 26 #x1d800 #x1da8b 134 #x1da8c
    #x1da9a 167 #x1da9b #x1da9f 134 #x1daa0 #x1daa0 167 #x1daa1 #x1daaf 134 #x1dab0 #x1deff 167
    #x1df00 #x1df1e 80 #x1df1f #x1df24 167 #x1df25 #x1df2a 80 #x1df2b #x1dfff 167 #x1e000 #x1e006
    43 #x1e007 #x1e007 167 #x1e008 #x1e018 43 #x1e019 #x1e01a 167 #x1e01b #x1e021 43 #x1e022
    #x1e022 167 #x1e023 #x1e024 43 #x1e025 #x1e025 167 #x1e026 #x1e02a 43 #x1e02b #x1e02f 167
    #x1e030 #x1e06d 31 #x1e06e #x1e08e 167 #x1e08f #x1e08f 31 #x1e090 #x1e0ff 167 #x1e100 #x1e12c
    60 #x1e12d #x1e12f 167 #x1e130 #x1e13d 60 #x1e13e #x1e13f 167 #x1e140 #x1e149 60 #x1e14a
    #x1e14d 167 #x1e14e #x1e14f 60 #x1e150 #x1e28f 167 #x1e290 #x1e2ae 164 #x1e2af #x1e2bf 167
    #x1e2c0 #x1e2f9 170 #x1e2fa #x1e2fe 167 #x1e2ff #x1e2ff 170 #x1e300 #x1e4cf 167 #x1e4d0
    #x1e4f9 106 #x1e4fa #x1e5cf 167 #x1e5d0 #x1e5fa 115 #x1e5fb #x1e5fe 167 #x1e5ff #x1e5ff 115
    #x1e600 #x1e6bf 167 #x1e6c0 #x1e6de 151 #x1e6df #x1e6df 167 #x1e6e0 #x1e6f5 151 #x1e6f6
    #x1e6fd 167 #x1e6fe #x1e6ff 151 #x1e700 #x1e7df 167 #x1e7e0 #x1e7e6 40 #x1e7e7 #x1e7e7 167
    #x1e7e8 #x1e7eb 40 #x1e7ec #x1e7ec 167 #x1e7ed #x1e7ee 40 #x1e7ef #x1e7ef 167 #x1e7f0 #x1e7fe
    40 #x1e7ff #x1e7ff 167 #x1e800 #x1e8c4 96 #x1e8c5 #x1e8c6 167 #x1e8c7 #x1e8d6 96 #x1e8d7
    #x1e8ff 167 #x1e900 #x1e94b 0 #x1e94c #x1e94f 167 #x1e950 #x1e959 0 #x1e95a #x1e95d 167
    #x1e95e #x1e95f 0 #x1e960 #x1ec70 167 #x1ec71 #x1ecb4 26 #x1ecb5 #x1ed00 167 #x1ed01 #x1ed3d
    26 #x1ed3e #x1edff 167 #x1ee00 #x1ee03 4 #x1ee04 #x1ee04 167 #x1ee05 #x1ee1f 4 #x1ee20 #x1ee20
    167 #x1ee21 #x1ee22 4 #x1ee23 #x1ee23 167 #x1ee24 #x1ee24 4 #x1ee25 #x1ee26 167 #x1ee27
    #x1ee27 4 #x1ee28 #x1ee28 167 #x1ee29 #x1ee32 4 #x1ee33 #x1ee33 167 #x1ee34 #x1ee37 4 #x1ee38
    #x1ee38 167 #x1ee39 #x1ee39 4 #x1ee3a #x1ee3a 167 #x1ee3b #x1ee3b 4 #x1ee3c #x1ee41 167
    #x1ee42 #x1ee42 4 #x1ee43 #x1ee46 167 #x1ee47 #x1ee47 4 #x1ee48 #x1ee48 167 #x1ee49 #x1ee49 4
    #x1ee4a #x1ee4a 167 #x1ee4b #x1ee4b 4 #x1ee4c #x1ee4c 167 #x1ee4d #x1ee4f 4 #x1ee50 #x1ee50
    167 #x1ee51 #x1ee52 4 #x1ee53 #x1ee53 167 #x1ee54 #x1ee54 4 #x1ee55 #x1ee56 167 #x1ee57
    #x1ee57 4 #x1ee58 #x1ee58 167 #x1ee59 #x1ee59 4 #x1ee5a #x1ee5a 167 #x1ee5b #x1ee5b 4 #x1ee5c
    #x1ee5c 167 #x1ee5d #x1ee5d 4 #x1ee5e #x1ee5e 167 #x1ee5f #x1ee5f 4 #x1ee60 #x1ee60 167
    #x1ee61 #x1ee62 4 #x1ee63 #x1ee63 167 #x1ee64 #x1ee64 4 #x1ee65 #x1ee66 167 #x1ee67 #x1ee6a 4
    #x1ee6b #x1ee6b 167 #x1ee6c #x1ee72 4 #x1ee73 #x1ee73 167 #x1ee74 #x1ee77 4 #x1ee78 #x1ee78
    167 #x1ee79 #x1ee7c 4 #x1ee7d #x1ee7d 167 #x1ee7e #x1ee7e 4 #x1ee7f #x1ee7f 167 #x1ee80
    #x1ee89 4 #x1ee8a #x1ee8a 167 #x1ee8b #x1ee9b 4 #x1ee9c #x1eea0 167 #x1eea1 #x1eea3 4 #x1eea4
    #x1eea4 167 #x1eea5 #x1eea9 4 #x1eeaa #x1eeaa 167 #x1eeab #x1eebb 4 #x1eebc #x1eeef 167
    #x1eef0 #x1eef1 4 #x1eef2 #x1efff 167 #x1f000 #x1f02b 26 #x1f02c #x1f02f 167 #x1f030 #x1f093
    26 #x1f094 #x1f09f 167 #x1f0a0 #x1f0ae 26 #x1f0af #x1f0b0 167 #x1f0b1 #x1f0bf 26 #x1f0c0
    #x1f0c0 167 #x1f0c1 #x1f0cf 26 #x1f0d0 #x1f0d0 167 #x1f0d1 #x1f0f5 26 #x1f0f6 #x1f0ff 167
    #x1f100 #x1f1ad 26 #x1f1ae #x1f1e5 167 #x1f1e6 #x1f1ff 26 #x1f200 #x1f200 58 #x1f201 #x1f202
    26 #x1f203 #x1f20f 167 #x1f210 #x1f23b 26 #x1f23c #x1f23f 167 #x1f240 #x1f248 26 #x1f249
    #x1f24f 167 #x1f250 #x1f251 26 #x1f252 #x1f25f 167 #x1f260 #x1f265 26 #x1f266 #x1f2ff 167
    #x1f300 #x1f6d8 26 #x1f6d9 #x1f6db 167 #x1f6dc #x1f6ec 26 #x1f6ed #x1f6ef 167 #x1f6f0 #x1f6fc
    26 #x1f6fd #x1f6ff 167 #x1f700 #x1f7d9 26 #x1f7da #x1f7df 167 #x1f7e0 #x1f7eb 26 #x1f7ec
    #x1f7ef 167 #x1f7f0 #x1f7f0 26 #x1f7f1 #x1f7ff 167 #x1f800 #x1f80b 26 #x1f80c #x1f80f 167
    #x1f810 #x1f847 26 #x1f848 #x1f84f 167 #x1f850 #x1f859 26 #x1f85a #x1f85f 167 #x1f860 #x1f887
    26 #x1f888 #x1f88f 167 #x1f890 #x1f8ad 26 #x1f8ae #x1f8af 167 #x1f8b0 #x1f8bb 26 #x1f8bc
    #x1f8bf 167 #x1f8c0 #x1f8c1 26 #x1f8c2 #x1f8cf 167 #x1f8d0 #x1f8d8 26 #x1f8d9 #x1f8ff 167
    #x1f900 #x1fa57 26 #x1fa58 #x1fa5f 167 #x1fa60 #x1fa6d 26 #x1fa6e #x1fa6f 167 #x1fa70 #x1fa7c
    26 #x1fa7d #x1fa7f 167 #x1fa80 #x1fa8a 26 #x1fa8b #x1fa8d 167 #x1fa8e #x1fac6 26 #x1fac7
    #x1fac7 167 #x1fac8 #x1fac8 26 #x1fac9 #x1facc 167 #x1facd #x1fadc 26 #x1fadd #x1fade 167
    #x1fadf #x1faea 26 #x1faeb #x1faee 167 #x1faef #x1faf8 26 #x1faf9 #x1faff 167 #x1fb00 #x1fb92
    26 #x1fb93 #x1fb93 167 #x1fb94 #x1fbfa 26 #x1fbfb #x1ffff 167 #x20000 #x2a6df 52 #x2a6e0
    #x2a6ff 167 #x2a700 #x2b81d 52 #x2b81e #x2b81f 167 #x2b820 #x2cead 52 #x2ceae #x2ceaf 167
    #x2ceb0 #x2ebe0 52 #x2ebe1 #x2ebef 167 #x2ebf0 #x2ee5d 52 #x2ee5e #x2f7ff 167 #x2f800 #x2fa1d
    52 #x2fa1e #x2ffff 167 #x30000 #x3134a 52 #x3134b #x3134f 167 #x31350 #x33479 52 #x3347a
    #xe0000 167 #xe0001 #xe0001 26 #xe0002 #xe001f 167 #xe0020 #xe007f 26 #xe0080 #xe00ff 167
    #xe0100 #xe01ef 62 #xe01f0 #x10ffff 167))

;; Script_Extensions: the characters that a script has in addition, and those whose own script isn't
;; one of them, as first and last
(def script-extensions
  '(
    (Adlam .
     #(
    #x61f #x61f #x640 #x640 #x204f #x204f #x2e41 #x2e41))
    (Aghb .
     #(
    #x304 #x304 #x331 #x331 #x35e #x35e))
    (Arab .
     #(
    #x60c #x60c #x61b #x61b #x61f #x61f #x640 #x640 #x64b #x655 #x670 #x670 #x204f #x204f #x2e41
    #x2e41 #xfd3e #xfd3f #x102e0 #x102fb))
    (Armenian .
     #(
    #x308 #x308))
    (Avestan .
     #(
    #xb7 #xb7 #x2e30 #x2e31))
    (Beng .
     #(
    #x2bc #x2bc #x951 #x952 #x964 #x965 #x1cd0 #x1cd0 #x1cd2 #x1cd2 #x1cd5 #x1cd6 #x1cd8 #x1cd8
    #x1ce1 #x1ce1 #x1cea #x1cea #x1ced #x1ced #x1cf2 #x1cf2 #x1cf5 #x1cf7 #xa8f1 #xa8f1))
    (Bopo .
     #(
    #x2c7 #x2c7 #x2c9 #x2cb #x2d9 #x2d9 #x3001 #x3003 #x3008 #x3011 #x3013 #x301f #x302a #x302d
    #x3030 #x3030 #x3037 #x3037 #x30fb #x30fb #xfe45 #xfe46 #xff61 #xff65))
    (Bugi .
     #(
    #xa9cf #xa9cf))
    (Buhd .
     #(
    #x1735 #x1736))
    (Cakm .
     #(
    #x9e6 #x9ef #x1040 #x1049))
    (Cari .
     #(
    #xb7 #xb7 #x205a #x205a #x205d #x205d #x2e31 #x2e31))
    (Cher .
     #(
    #x300 #x302 #x304 #x304 #x30b #x30c #x323 #x324 #x330 #x331))
    (Copt .
     #(
    #xb7 #xb7 #x300 #x300 #x304 #x305 #x307 #x307 #x374 #x375 #x2e17 #x2e17 #x102e0 #x102fb))
    (Cpmn .
     #(
    #x10100 #x10101))
    (Cprt .
     #(
    #x10100 #x10102 #x10107 #x10133 #x10137 #x1013f))
    (Cyrillic .
     #(
    #x2bc #x2bc #x300 #x302 #x304 #x304 #x306 #x306 #x308 #x308 #x30b #x30b #x311 #x311 #x485
    #x486 #x1df8 #x1df8 #x2e43 #x2e43))
    (Deva .
     #(
    #x2bc #x2bc #x951 #x952 #x964 #x965 #x1cd0 #x1cf6 #x1cf8 #x1cf9 #x20f0 #x20f0 #xa830 #xa839))
    (Dogr .
     #(
    #x964 #x96f #xa830 #xa839))
    (Dupl .
     #(
    #xb7 #xb7 #x307 #x308 #x30a #x30a #x323 #x324 #x2e3c #x2e3c #x1bca0 #x1bca3))
    (Elba .
     #(
    #xb7 #xb7 #x305 #x305))
    (Ethi .
     #(
    #x30e #x30e))
    (Gara .
     #(
    #x60c #x60c #x61b #x61b #x61f #x61f))
    (Geor .
     #(
    #xb7 #xb7 #x589 #x589 #x10fb #x10fb #x205a #x205a #x2e31 #x2e31))
    (Glag .
     #(
    #xb7 #xb7 #x303 #x303 #x305 #x305 #x484 #x484 #x487 #x487 #x589 #x589 #x10fb #x10fb #x205a
    #x205a #x2e43 #x2e43 #xa66f #xa66f))
    (Gong .
     #(
    #xb7 #xb7 #x964 #x965))
    (Gonm .
     #(
    #x964 #x965))
    (Goth .
     #(
    #xb7 #xb7 #x304 #x305 #x308 #x308 #x331 #x331))
    (Gran .
     #(
    #x951 #x952 #x964 #x965 #xbe6 #xbf3 #x1cd0 #x1cd0 #x1cd2 #x1cd3 #x1cf2 #x1cf4 #x1cf8 #x1cf9
    #x20f0 #x20f0 #x1133b #x1133b #x11fd0 #x11fd1 #x11fd3 #x11fd3))
    (Greek .
     #(
    #xb7 #xb7 #x300 #x301 #x304 #x304 #x306 #x306 #x308 #x308 #x313 #x313 #x342 #x342 #x345 #x345
    #x374 #x374 #x1dc0 #x1dc1 #x205d #x205d))
    (Gujarati .
     #(
    #x951 #x952 #x964 #x965 #xa830 #xa839))
    (Gukh .
     #(
    #x965 #x965))
    (Gurmukhi .
     #(
    #x951 #x952 #x964 #x965 #xa830 #xa839))
    (Han .
     #(
    #xb7 #xb7 #x2ff0 #x2fff #x3001 #x3003 #x3006 #x3006 #x3008 #x3011 #x3013 #x301f #x302a #x302d
    #x3030 #x3030 #x3037 #x3037 #x303c #x303f #x30fb #x30fb #x3190 #x319f #x31c0 #x31e5 #x31ef
    #x31ef #x3220 #x3247 #x3280 #x32b0 #x32c0 #x32cb #x32ff #x32ff #x3358 #x3370 #x337b #x337f
    #x33e0 #x33fe #xa700 #xa707 #xfe45 #xfe46 #xff61 #xff65 #x1d360 #x1d371 #x1f250 #x1f251))
    (Hang .
     #(
    #x3001 #x3003 #x3008 #x3011 #x3013 #x301f #x3030 #x3030 #x3037 #x3037 #x30fb #x30fb #xfe45
    #xfe46 #xff61 #xff65))
    (Hanifi_Rohingya .
     #(
    #x60c #x60c #x61b #x61b #x61f #x61f #x640 #x640 #x6d4 #x6d4))
    (Hano .
     #(
    #x1735 #x1736))
    (Hebr .
     #(
    #x307 #x308))
    (Hira .
     #(
    #x3001 #x3003 #x3008 #x3011 #x3013 #x301f #x3030 #x3035 #x3037 #x3037 #x303c #x303d #x3099
    #x309c #x30a0 #x30a0 #x30fb #x30fc #xfe45 #xfe46 #xff61 #xff65 #xff70 #xff70 #xff9e #xff9f))
    (Hung .
     #(
    #x205a #x205a #x205d #x205d #x2e31 #x2e31 #x2e41 #x2e41))
    (Java .
     #(
    #xa9cf #xa9cf))
    (Kaithi .
     #(
    #x966 #x96f #x2e31 #x2e31 #xa830 #xa839))
    (Kali .
     #(
    #xa92e #xa92e))
    (Kana .
     #(
    #x305 #x305 #x323 #x323 #x3001 #x3003 #x3008 #x3011 #x3013 #x301f #x3030 #x3035 #x3037 #x3037
    #x303c #x303d #x3099 #x309c #x30a0 #x30a0 #x30fb #x30fc #xfe45 #xfe46 #xff61 #xff65 #xff70
    #xff70 #xff9e #xff9f))
    (Kannada .
     #(
    #x951 #x952 #x964 #x965 #x1cd0 #x1cd0 #x1cd2 #x1cd3 #x1cda #x1cda #x1cf2 #x1cf2 #x1cf4 #x1cf4
    #xa830 #xa835))
    (Khoj .
     #(
    #xae6 #xaef #xa830 #xa839))
    (Khudawadi .
     #(
    #x964 #x965 #xa830 #xa839))
    (Latin .
     #(
    #xb7 #xb7 #x2bc #x2bc #x2c7 #x2c7 #x2c9 #x2cb #x2cd #x2cd #x2d7 #x2d7 #x2d9 #x2d9 #x300 #x30e
    #x310 #x311 #x313 #x313 #x323 #x325 #x32d #x32e #x330 #x331 #x358 #x358 #x35e #x35e #x363
    #x36f #x485 #x486 #x951 #x952 #x10fb #x10fb #x1df8 #x1df8 #x202f #x202f #x20f0 #x20f0 #x2e17
    #x2e17 #xa700 #xa707 #xa92e #xa92e))
    (Limb .
     #(
    #x965 #x965))
    (Lina .
     #(
    #x10107 #x10133))
    (Linb .
     #(
    #x10100 #x10102 #x10107 #x10133 #x10137 #x1013f))
    (Lisu .
     #(
    #x2bc #x2bc #x2cd #x2cd #x300a #x300b))
    (Lyci .
     #(
    #x205a #x205a))
    (Lydi .
     #(
    #xb7 #xb7 #x2e31 #x2e31))
    (Mahajani .
     #(
    #xb7 #xb7 #x964 #x96f #xa830 #xa839))
    (Malayalam .
     #(
    #x951 #x952 #x964 #x965 #x1cda #x1cda #x1cf2 #x1cf2 #xa830 #xa832))
    (Mand .
     #(
    #x640 #x640))
    (Mani .
     #(
    #x640 #x640))
    (Mero .
     #(
    #x205d #x205d))
    (Modi .
     #(
    #xa830 #xa839))
    (Mong .
     #(
    #x1802 #x1803 #x1805 #x1805 #x202f #x202f #x3001 #x3002 #x3008 #x300b))
    (Mult .
     #(
    #xa66 #xa6f))
    (Myanmar .
     #(
    #xa92e #xa92e))
    (Nand .
     #(
    #x951 #x951 #x964 #x965 #xce6 #xcef #x1ce9 #x1ce9 #x1cf2 #x1cf2 #x1cfa #x1cfa #xa830 #xa835))
    (Newa .
     #(
    #x951 #x952 #x1cd5 #x1cd5 #x1cd7 #x1cd8 #x1ce2 #x1ce2 #x1ce9 #x1ce9 #x1ceb #x1ceb #x1ced
    #x1ced))
    (Nko .
     #(
    #x60c #x60c #x61b #x61b #x61f #x61f #xfd3e #xfd3f))
    (Ol_Onal .
     #(
    #x964 #x965))
    (Old_Permic .
     #(
    #xb7 #xb7 #x300 #x300 #x306 #x308 #x313 #x313 #x483 #x483))
    (Old_Turkic .
     #(
    #x205a #x205a #x2e30 #x2e30))
    (Old_Uyghur .
     #(
    #x640 #x640 #x10af2 #x10af2))
    (Oriya .
     #(
    #x951 #x952 #x964 #x965 #x1cda #x1cda #x1cf2 #x1cf2))
    (Osage .
     #(
    #x301 #x301 #x304 #x304 #x30b #x30b #x358 #x358))
    (Phag .
     #(
    #x1802 #x1803 #x1805 #x1805 #x202f #x202f #x3002 #x3002))
    (Phlp .
     #(
    #x640 #x640))
    (Runic .
     #(
    #x16eb #x16ed))
    (Samaritan .
     #(
    #x2e31 #x2e31))
    (Sharada .
     #(
    #x951 #x951 #x1cd7 #x1cd7 #x1cd9 #x1cd9 #x1cdc #x1cdd #x1ce0 #x1ce0 #x1cea #x1cea #x1ced
    #x1ced #xa830 #xa835 #xa838 #xa838))
    (Shavian .
     #(
    #xb7 #xb7))
    (Sinh .
     #(
    #x964 #x965 #x1cf2 #x1cf2))
    (Sogd .
     #(
    #x640 #x640))
    (Sunu .
     #(
    #x300 #x301 #x303 #x303 #x30d #x30d #x310 #x310 #x32d #x32d #x331 #x331))
    (Sylo .
     #(
    #x964 #x965 #x9e6 #x9ef))
    (Syrc .
     #(
    #x303 #x304 #x307 #x308 #x30a #x30a #x323 #x325 #x32d #x32e #x330 #x331 #x60c #x60c #x61b
    #x61c #x61f #x61f #x640 #x640 #x64b #x655 #x670 #x670 #x1df8 #x1df8 #x1dfa #x1dfa))
    (Tagalog .
     #(
    #x1735 #x1736))
    (Tagb .
     #(
    #x1735 #x1736))
    (Tai_Le .
     #(
    #x300 #x301 #x307 #x308 #x30c #x30c #x1040 #x1049))
    (Takr .
     #(
    #x964 #x965 #xa830 #xa839))
    (Tamil .
     #(
    #x951 #x952 #x964 #x965 #x1cda #x1cda #xa8f3 #xa8f3 #x11301 #x11301 #x11303 #x11303 #x1133b
    #x1133c))
    (Tang .
     #(
    #x2ff0 #x2fff #x31ef #x31ef))
    (Telu .
     #(
    #x951 #x952 #x964 #x965 #x1cd5 #x1cd6 #x1cd8 #x1cd8 #x1cda #x1cda #x1cf2 #x1cf2))
    (Tfng .
     #(
    #x302 #x302 #x304 #x304 #x306 #x309 #x323 #x323))
    (Thaa .
     #(
    #x60c #x60c #x61b #x61c #x61f #x61f #x660 #x669 #xfdf2 #xfdf2 #xfdfd #xfdfd))
    (Thai .
     #(
    #x2bc #x2bc #x2d7 #x2d7 #x303 #x303 #x331 #x331))
    (Tibetan .
     #(
    #x3008 #x300b))
    (Tirh .
     #(
    #x951 #x952 #x964 #x965 #x1cd5 #x1cd5 #x1ce2 #x1ce2 #x1cf2 #x1cf2 #xa830 #xa839))
    (Todhri .
     #(
    #x301 #x301 #x304 #x304 #x307 #x307 #x311 #x311 #x313 #x313 #x35e #x35e))
    (Toto .
     #(
    #x2bc #x2bc))
    (Tulu_Tigalari .
     #(
    #xce6 #xcef #x1cf2 #x1cf2 #x1cf4 #x1cf4 #xa830 #xa835 #xa8f1 #xa8f1))
    (Yezi .
     #(
    #x60c #x60c #x61b #x61b #x61f #x61f #x660 #x669))
    (Yi .
     #(
    #x3001 #x3002 #x3008 #x3011 #x3014 #x301b #x30fb #x30fb #xff61 #xff65))))
(def script-exceptions
  '#(
    #xb7 #xb7 #x2bc #x2bc #x2c7 #x2c7 #x2c9 #x2cb #x2cd #x2cd #x2d7 #x2d7 #x2d9 #x2d9 #x300 #x30e
    #x310 #x311 #x313 #x313 #x323 #x325 #x32d #x32e #x330 #x331 #x342 #x342 #x345 #x345 #x358
    #x358 #x35e #x35e #x363 #x36f #x374 #x374 #x485 #x486 #x60c #x60c #x61b #x61b #x61f #x61f
    #x640 #x640 #x64b #x655 #x670 #x670 #x951 #x952 #x964 #x965 #x10fb #x10fb #x16eb #x16ed #x1735
    #x1736 #x1802 #x1803 #x1805 #x1805 #x1cd0 #x1cd2 #x1cd3 #x1cd3 #x1cd4 #x1ce0 #x1ce1 #x1ce1
    #x1ce2 #x1ce8 #x1ce9 #x1cec #x1ced #x1ced #x1cee #x1cf3 #x1cf4 #x1cf4 #x1cf5 #x1cf7 #x1cf8
    #x1cf9 #x1cfa #x1cfa #x1dc0 #x1dc1 #x1df8 #x1df8 #x1dfa #x1dfa #x202f #x202f #x204f #x204f
    #x205a #x205a #x205d #x205d #x20f0 #x20f0 #x2e17 #x2e17 #x2e30 #x2e31 #x2e3c #x2e3c #x2e41
    #x2e41 #x2e43 #x2e43 #x2ff0 #x2fff #x3001 #x3003 #x3006 #x3006 #x3008 #x3011 #x3013 #x301f
    #x302a #x302d #x3030 #x3035 #x3037 #x3037 #x303c #x303f #x3099 #x309a #x309b #x309c #x30a0
    #x30a0 #x30fb #x30fc #x3190 #x319f #x31c0 #x31e5 #x31ef #x31ef #x3220 #x3247 #x3280 #x32b0
    #x32c0 #x32cb #x32ff #x32ff #x3358 #x3370 #x337b #x337f #x33e0 #x33fe #xa700 #xa707 #xa830
    #xa839 #xa92e #xa92e #xa9cf #xa9cf #xfd3e #xfd3f #xfe45 #xfe46 #xff61 #xff65 #xff70 #xff70
    #xff9e #xff9f #x10100 #x10102 #x10107 #x10133 #x10137 #x1013f #x102e0 #x102e0 #x102e1 #x102fb
    #x1133b #x1133b #x1bca0 #x1bca3 #x1d360 #x1d371 #x1f250 #x1f251))

;; first and last
(def binary-ranges
  '(
    (Alphabetic .
     #(
    #x41 #x5a #x61 #x7a #xaa #xaa #xb5 #xb5 #xba #xba #xc0 #xd6 #xd8 #xf6 #xf8 #x2c1 #x2c6 #x2d1
    #x2e0 #x2e4 #x2ec #x2ec #x2ee #x2ee #x345 #x345 #x363 #x374 #x376 #x377 #x37a #x37d #x37f
    #x37f #x386 #x386 #x388 #x38a #x38c #x38c #x38e #x3a1 #x3a3 #x3f5 #x3f7 #x481 #x48a #x52f
    #x531 #x556 #x559 #x559 #x560 #x588 #x5b0 #x5bd #x5bf #x5bf #x5c1 #x5c2 #x5c4 #x5c5 #x5c7
    #x5c7 #x5d0 #x5ea #x5ef #x5f2 #x610 #x61a #x620 #x657 #x659 #x65f #x66e #x6d3 #x6d5 #x6dc
    #x6e1 #x6e8 #x6ed #x6ef #x6fa #x6fc #x6ff #x6ff #x710 #x73f #x74d #x7b1 #x7ca #x7ea #x7f4
    #x7f5 #x7fa #x7fa #x800 #x817 #x81a #x82c #x840 #x858 #x860 #x86a #x870 #x887 #x889 #x88f
    #x897 #x897 #x8a0 #x8c9 #x8d4 #x8df #x8e3 #x8e9 #x8f0 #x93b #x93d #x94c #x94e #x950 #x955
    #x963 #x971 #x983 #x985 #x98c #x98f #x990 #x993 #x9a8 #x9aa #x9b0 #x9b2 #x9b2 #x9b6 #x9b9
    #x9bd #x9c4 #x9c7 #x9c8 #x9cb #x9cc #x9ce #x9ce #x9d7 #x9d7 #x9dc #x9dd #x9df #x9e3 #x9f0
    #x9f1 #x9fc #x9fc #xa01 #xa03 #xa05 #xa0a #xa0f #xa10 #xa13 #xa28 #xa2a #xa30 #xa32 #xa33
    #xa35 #xa36 #xa38 #xa39 #xa3e #xa42 #xa47 #xa48 #xa4b #xa4c #xa51 #xa51 #xa59 #xa5c #xa5e
    #xa5e #xa70 #xa75 #xa81 #xa83 #xa85 #xa8d #xa8f #xa91 #xa93 #xaa8 #xaaa #xab0 #xab2 #xab3
    #xab5 #xab9 #xabd #xac5 #xac7 #xac9 #xacb #xacc #xad0 #xad0 #xae0 #xae3 #xaf9 #xafc #xb01
    #xb03 #xb05 #xb0c #xb0f #xb10 #xb13 #xb28 #xb2a #xb30 #xb32 #xb33 #xb35 #xb39 #xb3d #xb44
    #xb47 #xb48 #xb4b #xb4c #xb56 #xb57 #xb5c #xb5d #xb5f #xb63 #xb71 #xb71 #xb82 #xb83 #xb85
    #xb8a #xb8e #xb90 #xb92 #xb95 #xb99 #xb9a #xb9c #xb9c #xb9e #xb9f #xba3 #xba4 #xba8 #xbaa
    #xbae #xbb9 #xbbe #xbc2 #xbc6 #xbc8 #xbca #xbcc #xbd0 #xbd0 #xbd7 #xbd7 #xc00 #xc0c #xc0e
    #xc10 #xc12 #xc28 #xc2a #xc39 #xc3d #xc44 #xc46 #xc48 #xc4a #xc4c #xc55 #xc56 #xc58 #xc5a
    #xc5c #xc5d #xc60 #xc63 #xc80 #xc83 #xc85 #xc8c #xc8e #xc90 #xc92 #xca8 #xcaa #xcb3 #xcb5
    #xcb9 #xcbd #xcc4 #xcc6 #xcc8 #xcca #xccc #xcd5 #xcd6 #xcdc #xcde #xce0 #xce3 #xcf1 #xcf3
    #xd00 #xd0c #xd0e #xd10 #xd12 #xd3a #xd3d #xd44 #xd46 #xd48 #xd4a #xd4c #xd4e #xd4e #xd54
    #xd57 #xd5f #xd63 #xd7a #xd7f #xd81 #xd83 #xd85 #xd96 #xd9a #xdb1 #xdb3 #xdbb #xdbd #xdbd
    #xdc0 #xdc6 #xdcf #xdd4 #xdd6 #xdd6 #xdd8 #xddf #xdf2 #xdf3 #xe01 #xe3a #xe40 #xe46 #xe4d
    #xe4d #xe81 #xe82 #xe84 #xe84 #xe86 #xe8a #xe8c #xea3 #xea5 #xea5 #xea7 #xeb9 #xebb #xebd
    #xec0 #xec4 #xec6 #xec6 #xecd #xecd #xedc #xedf #xf00 #xf00 #xf40 #xf47 #xf49 #xf6c #xf71
    #xf83 #xf88 #xf97 #xf99 #xfbc #x1000 #x1036 #x1038 #x1038 #x103b #x103f #x1050 #x108f #x109a
    #x109d #x10a0 #x10c5 #x10c7 #x10c7 #x10cd #x10cd #x10d0 #x10fa #x10fc #x1248 #x124a #x124d
    #x1250 #x1256 #x1258 #x1258 #x125a #x125d #x1260 #x1288 #x128a #x128d #x1290 #x12b0 #x12b2
    #x12b5 #x12b8 #x12be #x12c0 #x12c0 #x12c2 #x12c5 #x12c8 #x12d6 #x12d8 #x1310 #x1312 #x1315
    #x1318 #x135a #x1380 #x138f #x13a0 #x13f5 #x13f8 #x13fd #x1401 #x166c #x166f #x167f #x1681
    #x169a #x16a0 #x16ea #x16ee #x16f8 #x1700 #x1713 #x171f #x1733 #x1740 #x1753 #x1760 #x176c
    #x176e #x1770 #x1772 #x1773 #x1780 #x17b3 #x17b6 #x17c8 #x17d7 #x17d7 #x17dc #x17dc #x1820
    #x1878 #x1880 #x18aa #x18b0 #x18f5 #x1900 #x191e #x1920 #x192b #x1930 #x1938 #x1950 #x196d
    #x1970 #x1974 #x1980 #x19ab #x19b0 #x19c9 #x1a00 #x1a1b #x1a20 #x1a5e #x1a61 #x1a74 #x1aa7
    #x1aa7 #x1abf #x1ac0 #x1acc #x1ace #x1b00 #x1b33 #x1b35 #x1b43 #x1b45 #x1b4c #x1b80 #x1ba9
    #x1bac #x1baf #x1bba #x1be5 #x1be7 #x1bf1 #x1c00 #x1c36 #x1c4d #x1c4f #x1c5a #x1c7d #x1c80
    #x1c8a #x1c90 #x1cba #x1cbd #x1cbf #x1ce9 #x1cec #x1cee #x1cf3 #x1cf5 #x1cf6 #x1cfa #x1cfa
    #x1d00 #x1dbf #x1dd3 #x1df4 #x1e00 #x1f15 #x1f18 #x1f1d #x1f20 #x1f45 #x1f48 #x1f4d #x1f50
    #x1f57 #x1f59 #x1f59 #x1f5b #x1f5b #x1f5d #x1f5d #x1f5f #x1f7d #x1f80 #x1fb4 #x1fb6 #x1fbc
    #x1fbe #x1fbe #x1fc2 #x1fc4 #x1fc6 #x1fcc #x1fd0 #x1fd3 #x1fd6 #x1fdb #x1fe0 #x1fec #x1ff2
    #x1ff4 #x1ff6 #x1ffc #x2071 #x2071 #x207f #x207f #x2090 #x209c #x2102 #x2102 #x2107 #x2107
    #x210a #x2113 #x2115 #x2115 #x2119 #x211d #x2124 #x2124 #x2126 #x2126 #x2128 #x2128 #x212a
    #x212d #x212f #x2139 #x213c #x213f #x2145 #x2149 #x214e #x214e #x2160 #x2188 #x24b6 #x24e9
    #x2c00 #x2ce4 #x2ceb #x2cee #x2cf2 #x2cf3 #x2d00 #x2d25 #x2d27 #x2d27 #x2d2d #x2d2d #x2d30
    #x2d67 #x2d6f #x2d6f #x2d80 #x2d96 #x2da0 #x2da6 #x2da8 #x2dae #x2db0 #x2db6 #x2db8 #x2dbe
    #x2dc0 #x2dc6 #x2dc8 #x2dce #x2dd0 #x2dd6 #x2dd8 #x2dde #x2de0 #x2dff #x2e2f #x2e2f #x3005
    #x3007 #x3021 #x3029 #x3031 #x3035 #x3038 #x303c #x3041 #x3096 #x309d #x309f #x30a1 #x30fa
    #x30fc #x30ff #x3105 #x312f #x3131 #x318e #x31a0 #x31bf #x31f0 #x31ff #x3400 #x4dbf #x4e00
    #xa48c #xa4d0 #xa4fd #xa500 #xa60c #xa610 #xa61f #xa62a #xa62b #xa640 #xa66e #xa674 #xa67b
    #xa67f #xa6ef #xa717 #xa71f #xa722 #xa788 #xa78b #xa7dc #xa7f1 #xa805 #xa807 #xa827 #xa840
    #xa873 #xa880 #xa8c3 #xa8c5 #xa8c5 #xa8f2 #xa8f7 #xa8fb #xa8fb #xa8fd #xa8ff #xa90a #xa92a
    #xa930 #xa952 #xa960 #xa97c #xa980 #xa9b2 #xa9b4 #xa9bf #xa9cf #xa9cf #xa9e0 #xa9ef #xa9fa
    #xa9fe #xaa00 #xaa36 #xaa40 #xaa4d #xaa60 #xaa76 #xaa7a #xaabe #xaac0 #xaac0 #xaac2 #xaac2
    #xaadb #xaadd #xaae0 #xaaef #xaaf2 #xaaf5 #xab01 #xab06 #xab09 #xab0e #xab11 #xab16 #xab20
    #xab26 #xab28 #xab2e #xab30 #xab5a #xab5c #xab69 #xab70 #xabea #xac00 #xd7a3 #xd7b0 #xd7c6
    #xd7cb #xd7fb #xf900 #xfa6d #xfa70 #xfad9 #xfb00 #xfb06 #xfb13 #xfb17 #xfb1d #xfb28 #xfb2a
    #xfb36 #xfb38 #xfb3c #xfb3e #xfb3e #xfb40 #xfb41 #xfb43 #xfb44 #xfb46 #xfbb1 #xfbd3 #xfd3d
    #xfd50 #xfd8f #xfd92 #xfdc7 #xfdf0 #xfdfb #xfe70 #xfe74 #xfe76 #xfefc #xff21 #xff3a #xff41
    #xff5a #xff66 #xffbe #xffc2 #xffc7 #xffca #xffcf #xffd2 #xffd7 #xffda #xffdc #x10000 #x1000b
    #x1000d #x10026 #x10028 #x1003a #x1003c #x1003d #x1003f #x1004d #x10050 #x1005d #x10080
    #x100fa #x10140 #x10174 #x10280 #x1029c #x102a0 #x102d0 #x10300 #x1031f #x1032d #x1034a
    #x10350 #x1037a #x10380 #x1039d #x103a0 #x103c3 #x103c8 #x103cf #x103d1 #x103d5 #x10400
    #x1049d #x104b0 #x104d3 #x104d8 #x104fb #x10500 #x10527 #x10530 #x10563 #x10570 #x1057a
    #x1057c #x1058a #x1058c #x10592 #x10594 #x10595 #x10597 #x105a1 #x105a3 #x105b1 #x105b3
    #x105b9 #x105bb #x105bc #x105c0 #x105f3 #x10600 #x10736 #x10740 #x10755 #x10760 #x10767
    #x10780 #x10785 #x10787 #x107b0 #x107b2 #x107ba #x10800 #x10805 #x10808 #x10808 #x1080a
    #x10835 #x10837 #x10838 #x1083c #x1083c #x1083f #x10855 #x10860 #x10876 #x10880 #x1089e
    #x108e0 #x108f2 #x108f4 #x108f5 #x10900 #x10915 #x10920 #x10939 #x10940 #x10959 #x10980
    #x109b7 #x109be #x109bf #x10a00 #x10a03 #x10a05 #x10a06 #x10a0c #x10a13 #x10a15 #x10a17
    #x10a19 #x10a35 #x10a60 #x10a7c #x10a80 #x10a9c #x10ac0 #x10ac7 #x10ac9 #x10ae4 #x10b00
    #x10b35 #x10b40 #x10b55 #x10b60 #x10b72 #x10b80 #x10b91 #x10c00 #x10c48 #x10c80 #x10cb2
    #x10cc0 #x10cf2 #x10d00 #x10d27 #x10d4a #x10d65 #x10d69 #x10d69 #x10d6f #x10d85 #x10e80
    #x10ea9 #x10eab #x10eac #x10eb0 #x10eb1 #x10ec2 #x10ec7 #x10efa #x10efc #x10f00 #x10f1c
    #x10f27 #x10f27 #x10f30 #x10f45 #x10f70 #x10f81 #x10fb0 #x10fc4 #x10fe0 #x10ff6 #x11000
    #x11045 #x11071 #x11075 #x11080 #x110b8 #x110c2 #x110c2 #x110d0 #x110e8 #x11100 #x11132
    #x11144 #x11147 #x11150 #x11172 #x11176 #x11176 #x11180 #x111bf #x111c1 #x111c4 #x111ce
    #x111cf #x111da #x111da #x111dc #x111dc #x11200 #x11211 #x11213 #x11234 #x11237 #x11237
    #x1123e #x11241 #x11280 #x11286 #x11288 #x11288 #x1128a #x1128d #x1128f #x1129d #x1129f
    #x112a8 #x112b0 #x112e8 #x11300 #x11303 #x11305 #x1130c #x1130f #x11310 #x11313 #x11328
    #x1132a #x11330 #x11332 #x11333 #x11335 #x11339 #x1133d #x11344 #x11347 #x11348 #x1134b
    #x1134c #x11350 #x11350 #x11357 #x11357 #x1135d #x11363 #x11380 #x11389 #x1138b #x1138b
    #x1138e #x1138e #x11390 #x113b5 #x113b7 #x113c0 #x113c2 #x113c2 #x113c5 #x113c5 #x113c7
    #x113ca #x113cc #x113cd #x113d1 #x113d1 #x113d3 #x113d3 #x11400 #x11441 #x11443 #x11445
    #x11447 #x1144a #x1145f #x11461 #x11480 #x114c1 #x114c4 #x114c5 #x114c7 #x114c7 #x11580
    #x115b5 #x115b8 #x115be #x115d8 #x115dd #x11600 #x1163e #x11640 #x11640 #x11644 #x11644
    #x11680 #x116b5 #x116b8 #x116b8 #x11700 #x1171a #x1171d #x1172a #x11740 #x11746 #x11800
    #x11838 #x118a0 #x118df #x118ff #x11906 #x11909 #x11909 #x1190c #x11913 #x11915 #x11916
    #x11918 #x11935 #x11937 #x11938 #x1193b #x1193c #x1193f #x11942 #x119a0 #x119a7 #x119aa
    #x119d7 #x119da #x119df #x119e1 #x119e1 #x119e3 #x119e4 #x11a00 #x11a32 #x11a35 #x11a3e
    #x11a50 #x11a97 #x11a9d #x11a9d #x11ab0 #x11af8 #x11b60 #x11b67 #x11bc0 #x11be0 #x11c00
    #x11c08 #x11c0a #x11c36 #x11c38 #x11c3e #x11c40 #x11c40 #x11c72 #x11c8f #x11c92 #x11ca7
    #x11ca9 #x11cb6 #x11d00 #x11d06 #x11d08 #x11d09 #x11d0b #x11d36 #x11d3a #x11d3a #x11d3c
    #x11d3d #x11d3f #x11d41 #x11d43 #x11d43 #x11d46 #x11d47 #x11d60 #x11d65 #x11d67 #x11d68
    #x11d6a #x11d8e #x11d90 #x11d91 #x11d93 #x11d96 #x11d98 #x11d98 #x11db0 #x11ddb #x11ee0
    #x11ef6 #x11f00 #x11f10 #x11f12 #x11f3a #x11f3e #x11f40 #x11fb0 #x11fb0 #x12000 #x12399
    #x12400 #x1246e #x12480 #x12543 #x12f90 #x12ff0 #x13000 #x1342f #x13441 #x13446 #x13460
    #x143fa #x14400 #x14646 #x16100 #x1612e #x16800 #x16a38 #x16a40 #x16a5e #x16a70 #x16abe
    #x16ad0 #x16aed #x16b00 #x16b2f #x16b40 #x16b43 #x16b63 #x16b77 #x16b7d #x16b8f #x16d40
    #x16d6c #x16e40 #x16e7f #x16ea0 #x16eb8 #x16ebb #x16ed3 #x16f00 #x16f4a #x16f4f #x16f87
    #x16f8f #x16f9f #x16fe0 #x16fe1 #x16fe3 #x16fe3 #x16ff0 #x16ff6 #x17000 #x18cd5 #x18cff
    #x18d1e #x18d80 #x18df2 #x1aff0 #x1aff3 #x1aff5 #x1affb #x1affd #x1affe #x1b000 #x1b122
    #x1b132 #x1b132 #x1b150 #x1b152 #x1b155 #x1b155 #x1b164 #x1b167 #x1b170 #x1b2fb #x1bc00
    #x1bc6a #x1bc70 #x1bc7c #x1bc80 #x1bc88 #x1bc90 #x1bc99 #x1bc9e #x1bc9e #x1d400 #x1d454
    #x1d456 #x1d49c #x1d49e #x1d49f #x1d4a2 #x1d4a2 #x1d4a5 #x1d4a6 #x1d4a9 #x1d4ac #x1d4ae
    #x1d4b9 #x1d4bb #x1d4bb #x1d4bd #x1d4c3 #x1d4c5 #x1d505 #x1d507 #x1d50a #x1d50d #x1d514
    #x1d516 #x1d51c #x1d51e #x1d539 #x1d53b #x1d53e #x1d540 #x1d544 #x1d546 #x1d546 #x1d54a
    #x1d550 #x1d552 #x1d6a5 #x1d6a8 #x1d6c0 #x1d6c2 #x1d6da #x1d6dc #x1d6fa #x1d6fc #x1d714
    #x1d716 #x1d734 #x1d736 #x1d74e #x1d750 #x1d76e #x1d770 #x1d788 #x1d78a #x1d7a8 #x1d7aa
    #x1d7c2 #x1d7c4 #x1d7cb #x1df00 #x1df1e #x1df25 #x1df2a #x1e000 #x1e006 #x1e008 #x1e018
    #x1e01b #x1e021 #x1e023 #x1e024 #x1e026 #x1e02a #x1e030 #x1e06d #x1e08f #x1e08f #x1e100
    #x1e12c #x1e137 #x1e13d #x1e14e #x1e14e #x1e290 #x1e2ad #x1e2c0 #x1e2eb #x1e4d0 #x1e4eb
    #x1e5d0 #x1e5ed #x1e5f0 #x1e5f0 #x1e6c0 #x1e6de #x1e6e0 #x1e6f5 #x1e6fe #x1e6ff #x1e7e0
    #x1e7e6 #x1e7e8 #x1e7eb #x1e7ed #x1e7ee #x1e7f0 #x1e7fe #x1e800 #x1e8c4 #x1e900 #x1e943
    #x1e947 #x1e947 #x1e94b #x1e94b #x1ee00 #x1ee03 #x1ee05 #x1ee1f #x1ee21 #x1ee22 #x1ee24
    #x1ee24 #x1ee27 #x1ee27 #x1ee29 #x1ee32 #x1ee34 #x1ee37 #x1ee39 #x1ee39 #x1ee3b #x1ee3b
    #x1ee42 #x1ee42 #x1ee47 #x1ee47 #x1ee49 #x1ee49 #x1ee4b #x1ee4b #x1ee4d #x1ee4f #x1ee51
    #x1ee52 #x1ee54 #x1ee54 #x1ee57 #x1ee57 #x1ee59 #x1ee59 #x1ee5b #x1ee5b #x1ee5d #x1ee5d
    #x1ee5f #x1ee5f #x1ee61 #x1ee62 #x1ee64 #x1ee64 #x1ee67 #x1ee6a #x1ee6c #x1ee72 #x1ee74
    #x1ee77 #x1ee79 #x1ee7c #x1ee7e #x1ee7e #x1ee80 #x1ee89 #x1ee8b #x1ee9b #x1eea1 #x1eea3
    #x1eea5 #x1eea9 #x1eeab #x1eebb #x1f130 #x1f149 #x1f150 #x1f169 #x1f170 #x1f189 #x20000
    #x2a6df #x2a700 #x2b81d #x2b820 #x2cead #x2ceb0 #x2ebe0 #x2ebf0 #x2ee5d #x2f800 #x2fa1d
    #x30000 #x3134a #x31350 #x33479))
    (Uppercase .
     #(
    #x41 #x5a #xc0 #xd6 #xd8 #xde #x100 #x100 #x102 #x102 #x104 #x104 #x106 #x106 #x108 #x108
    #x10a #x10a #x10c #x10c #x10e #x10e #x110 #x110 #x112 #x112 #x114 #x114 #x116 #x116 #x118
    #x118 #x11a #x11a #x11c #x11c #x11e #x11e #x120 #x120 #x122 #x122 #x124 #x124 #x126 #x126
    #x128 #x128 #x12a #x12a #x12c #x12c #x12e #x12e #x130 #x130 #x132 #x132 #x134 #x134 #x136
    #x136 #x139 #x139 #x13b #x13b #x13d #x13d #x13f #x13f #x141 #x141 #x143 #x143 #x145 #x145
    #x147 #x147 #x14a #x14a #x14c #x14c #x14e #x14e #x150 #x150 #x152 #x152 #x154 #x154 #x156
    #x156 #x158 #x158 #x15a #x15a #x15c #x15c #x15e #x15e #x160 #x160 #x162 #x162 #x164 #x164
    #x166 #x166 #x168 #x168 #x16a #x16a #x16c #x16c #x16e #x16e #x170 #x170 #x172 #x172 #x174
    #x174 #x176 #x176 #x178 #x179 #x17b #x17b #x17d #x17d #x181 #x182 #x184 #x184 #x186 #x187
    #x189 #x18b #x18e #x191 #x193 #x194 #x196 #x198 #x19c #x19d #x19f #x1a0 #x1a2 #x1a2 #x1a4
    #x1a4 #x1a6 #x1a7 #x1a9 #x1a9 #x1ac #x1ac #x1ae #x1af #x1b1 #x1b3 #x1b5 #x1b5 #x1b7 #x1b8
    #x1bc #x1bc #x1c4 #x1c4 #x1c7 #x1c7 #x1ca #x1ca #x1cd #x1cd #x1cf #x1cf #x1d1 #x1d1 #x1d3
    #x1d3 #x1d5 #x1d5 #x1d7 #x1d7 #x1d9 #x1d9 #x1db #x1db #x1de #x1de #x1e0 #x1e0 #x1e2 #x1e2
    #x1e4 #x1e4 #x1e6 #x1e6 #x1e8 #x1e8 #x1ea #x1ea #x1ec #x1ec #x1ee #x1ee #x1f1 #x1f1 #x1f4
    #x1f4 #x1f6 #x1f8 #x1fa #x1fa #x1fc #x1fc #x1fe #x1fe #x200 #x200 #x202 #x202 #x204 #x204
    #x206 #x206 #x208 #x208 #x20a #x20a #x20c #x20c #x20e #x20e #x210 #x210 #x212 #x212 #x214
    #x214 #x216 #x216 #x218 #x218 #x21a #x21a #x21c #x21c #x21e #x21e #x220 #x220 #x222 #x222
    #x224 #x224 #x226 #x226 #x228 #x228 #x22a #x22a #x22c #x22c #x22e #x22e #x230 #x230 #x232
    #x232 #x23a #x23b #x23d #x23e #x241 #x241 #x243 #x246 #x248 #x248 #x24a #x24a #x24c #x24c
    #x24e #x24e #x370 #x370 #x372 #x372 #x376 #x376 #x37f #x37f #x386 #x386 #x388 #x38a #x38c
    #x38c #x38e #x38f #x391 #x3a1 #x3a3 #x3ab #x3cf #x3cf #x3d2 #x3d4 #x3d8 #x3d8 #x3da #x3da
    #x3dc #x3dc #x3de #x3de #x3e0 #x3e0 #x3e2 #x3e2 #x3e4 #x3e4 #x3e6 #x3e6 #x3e8 #x3e8 #x3ea
    #x3ea #x3ec #x3ec #x3ee #x3ee #x3f4 #x3f4 #x3f7 #x3f7 #x3f9 #x3fa #x3fd #x42f #x460 #x460
    #x462 #x462 #x464 #x464 #x466 #x466 #x468 #x468 #x46a #x46a #x46c #x46c #x46e #x46e #x470
    #x470 #x472 #x472 #x474 #x474 #x476 #x476 #x478 #x478 #x47a #x47a #x47c #x47c #x47e #x47e
    #x480 #x480 #x48a #x48a #x48c #x48c #x48e #x48e #x490 #x490 #x492 #x492 #x494 #x494 #x496
    #x496 #x498 #x498 #x49a #x49a #x49c #x49c #x49e #x49e #x4a0 #x4a0 #x4a2 #x4a2 #x4a4 #x4a4
    #x4a6 #x4a6 #x4a8 #x4a8 #x4aa #x4aa #x4ac #x4ac #x4ae #x4ae #x4b0 #x4b0 #x4b2 #x4b2 #x4b4
    #x4b4 #x4b6 #x4b6 #x4b8 #x4b8 #x4ba #x4ba #x4bc #x4bc #x4be #x4be #x4c0 #x4c1 #x4c3 #x4c3
    #x4c5 #x4c5 #x4c7 #x4c7 #x4c9 #x4c9 #x4cb #x4cb #x4cd #x4cd #x4d0 #x4d0 #x4d2 #x4d2 #x4d4
    #x4d4 #x4d6 #x4d6 #x4d8 #x4d8 #x4da #x4da #x4dc #x4dc #x4de #x4de #x4e0 #x4e0 #x4e2 #x4e2
    #x4e4 #x4e4 #x4e6 #x4e6 #x4e8 #x4e8 #x4ea #x4ea #x4ec #x4ec #x4ee #x4ee #x4f0 #x4f0 #x4f2
    #x4f2 #x4f4 #x4f4 #x4f6 #x4f6 #x4f8 #x4f8 #x4fa #x4fa #x4fc #x4fc #x4fe #x4fe #x500 #x500
    #x502 #x502 #x504 #x504 #x506 #x506 #x508 #x508 #x50a #x50a #x50c #x50c #x50e #x50e #x510
    #x510 #x512 #x512 #x514 #x514 #x516 #x516 #x518 #x518 #x51a #x51a #x51c #x51c #x51e #x51e
    #x520 #x520 #x522 #x522 #x524 #x524 #x526 #x526 #x528 #x528 #x52a #x52a #x52c #x52c #x52e
    #x52e #x531 #x556 #x10a0 #x10c5 #x10c7 #x10c7 #x10cd #x10cd #x13a0 #x13f5 #x1c89 #x1c89 #x1c90
    #x1cba #x1cbd #x1cbf #x1e00 #x1e00 #x1e02 #x1e02 #x1e04 #x1e04 #x1e06 #x1e06 #x1e08 #x1e08
    #x1e0a #x1e0a #x1e0c #x1e0c #x1e0e #x1e0e #x1e10 #x1e10 #x1e12 #x1e12 #x1e14 #x1e14 #x1e16
    #x1e16 #x1e18 #x1e18 #x1e1a #x1e1a #x1e1c #x1e1c #x1e1e #x1e1e #x1e20 #x1e20 #x1e22 #x1e22
    #x1e24 #x1e24 #x1e26 #x1e26 #x1e28 #x1e28 #x1e2a #x1e2a #x1e2c #x1e2c #x1e2e #x1e2e #x1e30
    #x1e30 #x1e32 #x1e32 #x1e34 #x1e34 #x1e36 #x1e36 #x1e38 #x1e38 #x1e3a #x1e3a #x1e3c #x1e3c
    #x1e3e #x1e3e #x1e40 #x1e40 #x1e42 #x1e42 #x1e44 #x1e44 #x1e46 #x1e46 #x1e48 #x1e48 #x1e4a
    #x1e4a #x1e4c #x1e4c #x1e4e #x1e4e #x1e50 #x1e50 #x1e52 #x1e52 #x1e54 #x1e54 #x1e56 #x1e56
    #x1e58 #x1e58 #x1e5a #x1e5a #x1e5c #x1e5c #x1e5e #x1e5e #x1e60 #x1e60 #x1e62 #x1e62 #x1e64
    #x1e64 #x1e66 #x1e66 #x1e68 #x1e68 #x1e6a #x1e6a #x1e6c #x1e6c #x1e6e #x1e6e #x1e70 #x1e70
    #x1e72 #x1e72 #x1e74 #x1e74 #x1e76 #x1e76 #x1e78 #x1e78 #x1e7a #x1e7a #x1e7c #x1e7c #x1e7e
    #x1e7e #x1e80 #x1e80 #x1e82 #x1e82 #x1e84 #x1e84 #x1e86 #x1e86 #x1e88 #x1e88 #x1e8a #x1e8a
    #x1e8c #x1e8c #x1e8e #x1e8e #x1e90 #x1e90 #x1e92 #x1e92 #x1e94 #x1e94 #x1e9e #x1e9e #x1ea0
    #x1ea0 #x1ea2 #x1ea2 #x1ea4 #x1ea4 #x1ea6 #x1ea6 #x1ea8 #x1ea8 #x1eaa #x1eaa #x1eac #x1eac
    #x1eae #x1eae #x1eb0 #x1eb0 #x1eb2 #x1eb2 #x1eb4 #x1eb4 #x1eb6 #x1eb6 #x1eb8 #x1eb8 #x1eba
    #x1eba #x1ebc #x1ebc #x1ebe #x1ebe #x1ec0 #x1ec0 #x1ec2 #x1ec2 #x1ec4 #x1ec4 #x1ec6 #x1ec6
    #x1ec8 #x1ec8 #x1eca #x1eca #x1ecc #x1ecc #x1ece #x1ece #x1ed0 #x1ed0 #x1ed2 #x1ed2 #x1ed4
    #x1ed4 #x1ed6 #x1ed6 #x1ed8 #x1ed8 #x1eda #x1eda #x1edc #x1edc #x1ede #x1ede #x1ee0 #x1ee0
    #x1ee2 #x1ee2 #x1ee4 #x1ee4 #x1ee6 #x1ee6 #x1ee8 #x1ee8 #x1eea #x1eea #x1eec #x1eec #x1eee
    #x1eee #x1ef0 #x1ef0 #x1ef2 #x1ef2 #x1ef4 #x1ef4 #x1ef6 #x1ef6 #x1ef8 #x1ef8 #x1efa #x1efa
    #x1efc #x1efc #x1efe #x1efe #x1f08 #x1f0f #x1f18 #x1f1d #x1f28 #x1f2f #x1f38 #x1f3f #x1f48
    #x1f4d #x1f59 #x1f59 #x1f5b #x1f5b #x1f5d #x1f5d #x1f5f #x1f5f #x1f68 #x1f6f #x1fb8 #x1fbb
    #x1fc8 #x1fcb #x1fd8 #x1fdb #x1fe8 #x1fec #x1ff8 #x1ffb #x2102 #x2102 #x2107 #x2107 #x210b
    #x210d #x2110 #x2112 #x2115 #x2115 #x2119 #x211d #x2124 #x2124 #x2126 #x2126 #x2128 #x2128
    #x212a #x212d #x2130 #x2133 #x213e #x213f #x2145 #x2145 #x2160 #x216f #x2183 #x2183 #x24b6
    #x24cf #x2c00 #x2c2f #x2c60 #x2c60 #x2c62 #x2c64 #x2c67 #x2c67 #x2c69 #x2c69 #x2c6b #x2c6b
    #x2c6d #x2c70 #x2c72 #x2c72 #x2c75 #x2c75 #x2c7e #x2c80 #x2c82 #x2c82 #x2c84 #x2c84 #x2c86
    #x2c86 #x2c88 #x2c88 #x2c8a #x2c8a #x2c8c #x2c8c #x2c8e #x2c8e #x2c90 #x2c90 #x2c92 #x2c92
    #x2c94 #x2c94 #x2c96 #x2c96 #x2c98 #x2c98 #x2c9a #x2c9a #x2c9c #x2c9c #x2c9e #x2c9e #x2ca0
    #x2ca0 #x2ca2 #x2ca2 #x2ca4 #x2ca4 #x2ca6 #x2ca6 #x2ca8 #x2ca8 #x2caa #x2caa #x2cac #x2cac
    #x2cae #x2cae #x2cb0 #x2cb0 #x2cb2 #x2cb2 #x2cb4 #x2cb4 #x2cb6 #x2cb6 #x2cb8 #x2cb8 #x2cba
    #x2cba #x2cbc #x2cbc #x2cbe #x2cbe #x2cc0 #x2cc0 #x2cc2 #x2cc2 #x2cc4 #x2cc4 #x2cc6 #x2cc6
    #x2cc8 #x2cc8 #x2cca #x2cca #x2ccc #x2ccc #x2cce #x2cce #x2cd0 #x2cd0 #x2cd2 #x2cd2 #x2cd4
    #x2cd4 #x2cd6 #x2cd6 #x2cd8 #x2cd8 #x2cda #x2cda #x2cdc #x2cdc #x2cde #x2cde #x2ce0 #x2ce0
    #x2ce2 #x2ce2 #x2ceb #x2ceb #x2ced #x2ced #x2cf2 #x2cf2 #xa640 #xa640 #xa642 #xa642 #xa644
    #xa644 #xa646 #xa646 #xa648 #xa648 #xa64a #xa64a #xa64c #xa64c #xa64e #xa64e #xa650 #xa650
    #xa652 #xa652 #xa654 #xa654 #xa656 #xa656 #xa658 #xa658 #xa65a #xa65a #xa65c #xa65c #xa65e
    #xa65e #xa660 #xa660 #xa662 #xa662 #xa664 #xa664 #xa666 #xa666 #xa668 #xa668 #xa66a #xa66a
    #xa66c #xa66c #xa680 #xa680 #xa682 #xa682 #xa684 #xa684 #xa686 #xa686 #xa688 #xa688 #xa68a
    #xa68a #xa68c #xa68c #xa68e #xa68e #xa690 #xa690 #xa692 #xa692 #xa694 #xa694 #xa696 #xa696
    #xa698 #xa698 #xa69a #xa69a #xa722 #xa722 #xa724 #xa724 #xa726 #xa726 #xa728 #xa728 #xa72a
    #xa72a #xa72c #xa72c #xa72e #xa72e #xa732 #xa732 #xa734 #xa734 #xa736 #xa736 #xa738 #xa738
    #xa73a #xa73a #xa73c #xa73c #xa73e #xa73e #xa740 #xa740 #xa742 #xa742 #xa744 #xa744 #xa746
    #xa746 #xa748 #xa748 #xa74a #xa74a #xa74c #xa74c #xa74e #xa74e #xa750 #xa750 #xa752 #xa752
    #xa754 #xa754 #xa756 #xa756 #xa758 #xa758 #xa75a #xa75a #xa75c #xa75c #xa75e #xa75e #xa760
    #xa760 #xa762 #xa762 #xa764 #xa764 #xa766 #xa766 #xa768 #xa768 #xa76a #xa76a #xa76c #xa76c
    #xa76e #xa76e #xa779 #xa779 #xa77b #xa77b #xa77d #xa77e #xa780 #xa780 #xa782 #xa782 #xa784
    #xa784 #xa786 #xa786 #xa78b #xa78b #xa78d #xa78d #xa790 #xa790 #xa792 #xa792 #xa796 #xa796
    #xa798 #xa798 #xa79a #xa79a #xa79c #xa79c #xa79e #xa79e #xa7a0 #xa7a0 #xa7a2 #xa7a2 #xa7a4
    #xa7a4 #xa7a6 #xa7a6 #xa7a8 #xa7a8 #xa7aa #xa7ae #xa7b0 #xa7b4 #xa7b6 #xa7b6 #xa7b8 #xa7b8
    #xa7ba #xa7ba #xa7bc #xa7bc #xa7be #xa7be #xa7c0 #xa7c0 #xa7c2 #xa7c2 #xa7c4 #xa7c7 #xa7c9
    #xa7c9 #xa7cb #xa7cc #xa7ce #xa7ce #xa7d0 #xa7d0 #xa7d2 #xa7d2 #xa7d4 #xa7d4 #xa7d6 #xa7d6
    #xa7d8 #xa7d8 #xa7da #xa7da #xa7dc #xa7dc #xa7f5 #xa7f5 #xff21 #xff3a #x10400 #x10427 #x104b0
    #x104d3 #x10570 #x1057a #x1057c #x1058a #x1058c #x10592 #x10594 #x10595 #x10c80 #x10cb2
    #x10d50 #x10d65 #x118a0 #x118bf #x16e40 #x16e5f #x16ea0 #x16eb8 #x1d400 #x1d419 #x1d434
    #x1d44d #x1d468 #x1d481 #x1d49c #x1d49c #x1d49e #x1d49f #x1d4a2 #x1d4a2 #x1d4a5 #x1d4a6
    #x1d4a9 #x1d4ac #x1d4ae #x1d4b5 #x1d4d0 #x1d4e9 #x1d504 #x1d505 #x1d507 #x1d50a #x1d50d
    #x1d514 #x1d516 #x1d51c #x1d538 #x1d539 #x1d53b #x1d53e #x1d540 #x1d544 #x1d546 #x1d546
    #x1d54a #x1d550 #x1d56c #x1d585 #x1d5a0 #x1d5b9 #x1d5d4 #x1d5ed #x1d608 #x1d621 #x1d63c
    #x1d655 #x1d670 #x1d689 #x1d6a8 #x1d6c0 #x1d6e2 #x1d6fa #x1d71c #x1d734 #x1d756 #x1d76e
    #x1d790 #x1d7a8 #x1d7ca #x1d7ca #x1e900 #x1e921 #x1f130 #x1f149 #x1f150 #x1f169 #x1f170
    #x1f189))
    (Lowercase .
     #(
    #x61 #x7a #xaa #xaa #xb5 #xb5 #xba #xba #xdf #xf6 #xf8 #xff #x101 #x101 #x103 #x103 #x105
    #x105 #x107 #x107 #x109 #x109 #x10b #x10b #x10d #x10d #x10f #x10f #x111 #x111 #x113 #x113
    #x115 #x115 #x117 #x117 #x119 #x119 #x11b #x11b #x11d #x11d #x11f #x11f #x121 #x121 #x123
    #x123 #x125 #x125 #x127 #x127 #x129 #x129 #x12b #x12b #x12d #x12d #x12f #x12f #x131 #x131
    #x133 #x133 #x135 #x135 #x137 #x138 #x13a #x13a #x13c #x13c #x13e #x13e #x140 #x140 #x142
    #x142 #x144 #x144 #x146 #x146 #x148 #x149 #x14b #x14b #x14d #x14d #x14f #x14f #x151 #x151
    #x153 #x153 #x155 #x155 #x157 #x157 #x159 #x159 #x15b #x15b #x15d #x15d #x15f #x15f #x161
    #x161 #x163 #x163 #x165 #x165 #x167 #x167 #x169 #x169 #x16b #x16b #x16d #x16d #x16f #x16f
    #x171 #x171 #x173 #x173 #x175 #x175 #x177 #x177 #x17a #x17a #x17c #x17c #x17e #x180 #x183
    #x183 #x185 #x185 #x188 #x188 #x18c #x18d #x192 #x192 #x195 #x195 #x199 #x19b #x19e #x19e
    #x1a1 #x1a1 #x1a3 #x1a3 #x1a5 #x1a5 #x1a8 #x1a8 #x1aa #x1ab #x1ad #x1ad #x1b0 #x1b0 #x1b4
    #x1b4 #x1b6 #x1b6 #x1b9 #x1ba #x1bd #x1bf #x1c6 #x1c6 #x1c9 #x1c9 #x1cc #x1cc #x1ce #x1ce
    #x1d0 #x1d0 #x1d2 #x1d2 #x1d4 #x1d4 #x1d6 #x1d6 #x1d8 #x1d8 #x1da #x1da #x1dc #x1dd #x1df
    #x1df #x1e1 #x1e1 #x1e3 #x1e3 #x1e5 #x1e5 #x1e7 #x1e7 #x1e9 #x1e9 #x1eb #x1eb #x1ed #x1ed
    #x1ef #x1f0 #x1f3 #x1f3 #x1f5 #x1f5 #x1f9 #x1f9 #x1fb #x1fb #x1fd #x1fd #x1ff #x1ff #x201
    #x201 #x203 #x203 #x205 #x205 #x207 #x207 #x209 #x209 #x20b #x20b #x20d #x20d #x20f #x20f
    #x211 #x211 #x213 #x213 #x215 #x215 #x217 #x217 #x219 #x219 #x21b #x21b #x21d #x21d #x21f
    #x21f #x221 #x221 #x223 #x223 #x225 #x225 #x227 #x227 #x229 #x229 #x22b #x22b #x22d #x22d
    #x22f #x22f #x231 #x231 #x233 #x239 #x23c #x23c #x23f #x240 #x242 #x242 #x247 #x247 #x249
    #x249 #x24b #x24b #x24d #x24d #x24f #x293 #x296 #x2b8 #x2c0 #x2c1 #x2e0 #x2e4 #x345 #x345
    #x371 #x371 #x373 #x373 #x377 #x377 #x37a #x37d #x390 #x390 #x3ac #x3ce #x3d0 #x3d1 #x3d5
    #x3d7 #x3d9 #x3d9 #x3db #x3db #x3dd #x3dd #x3df #x3df #x3e1 #x3e1 #x3e3 #x3e3 #x3e5 #x3e5
    #x3e7 #x3e7 #x3e9 #x3e9 #x3eb #x3eb #x3ed #x3ed #x3ef #x3f3 #x3f5 #x3f5 #x3f8 #x3f8 #x3fb
    #x3fc #x430 #x45f #x461 #x461 #x463 #x463 #x465 #x465 #x467 #x467 #x469 #x469 #x46b #x46b
    #x46d #x46d #x46f #x46f #x471 #x471 #x473 #x473 #x475 #x475 #x477 #x477 #x479 #x479 #x47b
    #x47b #x47d #x47d #x47f #x47f #x481 #x481 #x48b #x48b #x48d #x48d #x48f #x48f #x491 #x491
    #x493 #x493 #x495 #x495 #x497 #x497 #x499 #x499 #x49b #x49b #x49d #x49d #x49f #x49f #x4a1
    #x4a1 #x4a3 #x4a3 #x4a5 #x4a5 #x4a7 #x4a7 #x4a9 #x4a9 #x4ab #x4ab #x4ad #x4ad #x4af #x4af
    #x4b1 #x4b1 #x4b3 #x4b3 #x4b5 #x4b5 #x4b7 #x4b7 #x4b9 #x4b9 #x4bb #x4bb #x4bd #x4bd #x4bf
    #x4bf #x4c2 #x4c2 #x4c4 #x4c4 #x4c6 #x4c6 #x4c8 #x4c8 #x4ca #x4ca #x4cc #x4cc #x4ce #x4cf
    #x4d1 #x4d1 #x4d3 #x4d3 #x4d5 #x4d5 #x4d7 #x4d7 #x4d9 #x4d9 #x4db #x4db #x4dd #x4dd #x4df
    #x4df #x4e1 #x4e1 #x4e3 #x4e3 #x4e5 #x4e5 #x4e7 #x4e7 #x4e9 #x4e9 #x4eb #x4eb #x4ed #x4ed
    #x4ef #x4ef #x4f1 #x4f1 #x4f3 #x4f3 #x4f5 #x4f5 #x4f7 #x4f7 #x4f9 #x4f9 #x4fb #x4fb #x4fd
    #x4fd #x4ff #x4ff #x501 #x501 #x503 #x503 #x505 #x505 #x507 #x507 #x509 #x509 #x50b #x50b
    #x50d #x50d #x50f #x50f #x511 #x511 #x513 #x513 #x515 #x515 #x517 #x517 #x519 #x519 #x51b
    #x51b #x51d #x51d #x51f #x51f #x521 #x521 #x523 #x523 #x525 #x525 #x527 #x527 #x529 #x529
    #x52b #x52b #x52d #x52d #x52f #x52f #x560 #x588 #x10d0 #x10fa #x10fc #x10ff #x13f8 #x13fd
    #x1c80 #x1c88 #x1c8a #x1c8a #x1d00 #x1dbf #x1e01 #x1e01 #x1e03 #x1e03 #x1e05 #x1e05 #x1e07
    #x1e07 #x1e09 #x1e09 #x1e0b #x1e0b #x1e0d #x1e0d #x1e0f #x1e0f #x1e11 #x1e11 #x1e13 #x1e13
    #x1e15 #x1e15 #x1e17 #x1e17 #x1e19 #x1e19 #x1e1b #x1e1b #x1e1d #x1e1d #x1e1f #x1e1f #x1e21
    #x1e21 #x1e23 #x1e23 #x1e25 #x1e25 #x1e27 #x1e27 #x1e29 #x1e29 #x1e2b #x1e2b #x1e2d #x1e2d
    #x1e2f #x1e2f #x1e31 #x1e31 #x1e33 #x1e33 #x1e35 #x1e35 #x1e37 #x1e37 #x1e39 #x1e39 #x1e3b
    #x1e3b #x1e3d #x1e3d #x1e3f #x1e3f #x1e41 #x1e41 #x1e43 #x1e43 #x1e45 #x1e45 #x1e47 #x1e47
    #x1e49 #x1e49 #x1e4b #x1e4b #x1e4d #x1e4d #x1e4f #x1e4f #x1e51 #x1e51 #x1e53 #x1e53 #x1e55
    #x1e55 #x1e57 #x1e57 #x1e59 #x1e59 #x1e5b #x1e5b #x1e5d #x1e5d #x1e5f #x1e5f #x1e61 #x1e61
    #x1e63 #x1e63 #x1e65 #x1e65 #x1e67 #x1e67 #x1e69 #x1e69 #x1e6b #x1e6b #x1e6d #x1e6d #x1e6f
    #x1e6f #x1e71 #x1e71 #x1e73 #x1e73 #x1e75 #x1e75 #x1e77 #x1e77 #x1e79 #x1e79 #x1e7b #x1e7b
    #x1e7d #x1e7d #x1e7f #x1e7f #x1e81 #x1e81 #x1e83 #x1e83 #x1e85 #x1e85 #x1e87 #x1e87 #x1e89
    #x1e89 #x1e8b #x1e8b #x1e8d #x1e8d #x1e8f #x1e8f #x1e91 #x1e91 #x1e93 #x1e93 #x1e95 #x1e9d
    #x1e9f #x1e9f #x1ea1 #x1ea1 #x1ea3 #x1ea3 #x1ea5 #x1ea5 #x1ea7 #x1ea7 #x1ea9 #x1ea9 #x1eab
    #x1eab #x1ead #x1ead #x1eaf #x1eaf #x1eb1 #x1eb1 #x1eb3 #x1eb3 #x1eb5 #x1eb5 #x1eb7 #x1eb7
    #x1eb9 #x1eb9 #x1ebb #x1ebb #x1ebd #x1ebd #x1ebf #x1ebf #x1ec1 #x1ec1 #x1ec3 #x1ec3 #x1ec5
    #x1ec5 #x1ec7 #x1ec7 #x1ec9 #x1ec9 #x1ecb #x1ecb #x1ecd #x1ecd #x1ecf #x1ecf #x1ed1 #x1ed1
    #x1ed3 #x1ed3 #x1ed5 #x1ed5 #x1ed7 #x1ed7 #x1ed9 #x1ed9 #x1edb #x1edb #x1edd #x1edd #x1edf
    #x1edf #x1ee1 #x1ee1 #x1ee3 #x1ee3 #x1ee5 #x1ee5 #x1ee7 #x1ee7 #x1ee9 #x1ee9 #x1eeb #x1eeb
    #x1eed #x1eed #x1eef #x1eef #x1ef1 #x1ef1 #x1ef3 #x1ef3 #x1ef5 #x1ef5 #x1ef7 #x1ef7 #x1ef9
    #x1ef9 #x1efb #x1efb #x1efd #x1efd #x1eff #x1f07 #x1f10 #x1f15 #x1f20 #x1f27 #x1f30 #x1f37
    #x1f40 #x1f45 #x1f50 #x1f57 #x1f60 #x1f67 #x1f70 #x1f7d #x1f80 #x1f87 #x1f90 #x1f97 #x1fa0
    #x1fa7 #x1fb0 #x1fb4 #x1fb6 #x1fb7 #x1fbe #x1fbe #x1fc2 #x1fc4 #x1fc6 #x1fc7 #x1fd0 #x1fd3
    #x1fd6 #x1fd7 #x1fe0 #x1fe7 #x1ff2 #x1ff4 #x1ff6 #x1ff7 #x2071 #x2071 #x207f #x207f #x2090
    #x209c #x210a #x210a #x210e #x210f #x2113 #x2113 #x212f #x212f #x2134 #x2134 #x2139 #x2139
    #x213c #x213d #x2146 #x2149 #x214e #x214e #x2170 #x217f #x2184 #x2184 #x24d0 #x24e9 #x2c30
    #x2c5f #x2c61 #x2c61 #x2c65 #x2c66 #x2c68 #x2c68 #x2c6a #x2c6a #x2c6c #x2c6c #x2c71 #x2c71
    #x2c73 #x2c74 #x2c76 #x2c7d #x2c81 #x2c81 #x2c83 #x2c83 #x2c85 #x2c85 #x2c87 #x2c87 #x2c89
    #x2c89 #x2c8b #x2c8b #x2c8d #x2c8d #x2c8f #x2c8f #x2c91 #x2c91 #x2c93 #x2c93 #x2c95 #x2c95
    #x2c97 #x2c97 #x2c99 #x2c99 #x2c9b #x2c9b #x2c9d #x2c9d #x2c9f #x2c9f #x2ca1 #x2ca1 #x2ca3
    #x2ca3 #x2ca5 #x2ca5 #x2ca7 #x2ca7 #x2ca9 #x2ca9 #x2cab #x2cab #x2cad #x2cad #x2caf #x2caf
    #x2cb1 #x2cb1 #x2cb3 #x2cb3 #x2cb5 #x2cb5 #x2cb7 #x2cb7 #x2cb9 #x2cb9 #x2cbb #x2cbb #x2cbd
    #x2cbd #x2cbf #x2cbf #x2cc1 #x2cc1 #x2cc3 #x2cc3 #x2cc5 #x2cc5 #x2cc7 #x2cc7 #x2cc9 #x2cc9
    #x2ccb #x2ccb #x2ccd #x2ccd #x2ccf #x2ccf #x2cd1 #x2cd1 #x2cd3 #x2cd3 #x2cd5 #x2cd5 #x2cd7
    #x2cd7 #x2cd9 #x2cd9 #x2cdb #x2cdb #x2cdd #x2cdd #x2cdf #x2cdf #x2ce1 #x2ce1 #x2ce3 #x2ce4
    #x2cec #x2cec #x2cee #x2cee #x2cf3 #x2cf3 #x2d00 #x2d25 #x2d27 #x2d27 #x2d2d #x2d2d #xa641
    #xa641 #xa643 #xa643 #xa645 #xa645 #xa647 #xa647 #xa649 #xa649 #xa64b #xa64b #xa64d #xa64d
    #xa64f #xa64f #xa651 #xa651 #xa653 #xa653 #xa655 #xa655 #xa657 #xa657 #xa659 #xa659 #xa65b
    #xa65b #xa65d #xa65d #xa65f #xa65f #xa661 #xa661 #xa663 #xa663 #xa665 #xa665 #xa667 #xa667
    #xa669 #xa669 #xa66b #xa66b #xa66d #xa66d #xa681 #xa681 #xa683 #xa683 #xa685 #xa685 #xa687
    #xa687 #xa689 #xa689 #xa68b #xa68b #xa68d #xa68d #xa68f #xa68f #xa691 #xa691 #xa693 #xa693
    #xa695 #xa695 #xa697 #xa697 #xa699 #xa699 #xa69b #xa69d #xa723 #xa723 #xa725 #xa725 #xa727
    #xa727 #xa729 #xa729 #xa72b #xa72b #xa72d #xa72d #xa72f #xa731 #xa733 #xa733 #xa735 #xa735
    #xa737 #xa737 #xa739 #xa739 #xa73b #xa73b #xa73d #xa73d #xa73f #xa73f #xa741 #xa741 #xa743
    #xa743 #xa745 #xa745 #xa747 #xa747 #xa749 #xa749 #xa74b #xa74b #xa74d #xa74d #xa74f #xa74f
    #xa751 #xa751 #xa753 #xa753 #xa755 #xa755 #xa757 #xa757 #xa759 #xa759 #xa75b #xa75b #xa75d
    #xa75d #xa75f #xa75f #xa761 #xa761 #xa763 #xa763 #xa765 #xa765 #xa767 #xa767 #xa769 #xa769
    #xa76b #xa76b #xa76d #xa76d #xa76f #xa778 #xa77a #xa77a #xa77c #xa77c #xa77f #xa77f #xa781
    #xa781 #xa783 #xa783 #xa785 #xa785 #xa787 #xa787 #xa78c #xa78c #xa78e #xa78e #xa791 #xa791
    #xa793 #xa795 #xa797 #xa797 #xa799 #xa799 #xa79b #xa79b #xa79d #xa79d #xa79f #xa79f #xa7a1
    #xa7a1 #xa7a3 #xa7a3 #xa7a5 #xa7a5 #xa7a7 #xa7a7 #xa7a9 #xa7a9 #xa7af #xa7af #xa7b5 #xa7b5
    #xa7b7 #xa7b7 #xa7b9 #xa7b9 #xa7bb #xa7bb #xa7bd #xa7bd #xa7bf #xa7bf #xa7c1 #xa7c1 #xa7c3
    #xa7c3 #xa7c8 #xa7c8 #xa7ca #xa7ca #xa7cd #xa7cd #xa7cf #xa7cf #xa7d1 #xa7d1 #xa7d3 #xa7d3
    #xa7d5 #xa7d5 #xa7d7 #xa7d7 #xa7d9 #xa7d9 #xa7db #xa7db #xa7f1 #xa7f4 #xa7f6 #xa7f6 #xa7f8
    #xa7fa #xab30 #xab5a #xab5c #xab69 #xab70 #xabbf #xfb00 #xfb06 #xfb13 #xfb17 #xff41 #xff5a
    #x10428 #x1044f #x104d8 #x104fb #x10597 #x105a1 #x105a3 #x105b1 #x105b3 #x105b9 #x105bb
    #x105bc #x10780 #x10780 #x10783 #x10785 #x10787 #x107b0 #x107b2 #x107ba #x10cc0 #x10cf2
    #x10d70 #x10d85 #x118c0 #x118df #x16e60 #x16e7f #x16ebb #x16ed3 #x1d41a #x1d433 #x1d44e
    #x1d454 #x1d456 #x1d467 #x1d482 #x1d49b #x1d4b6 #x1d4b9 #x1d4bb #x1d4bb #x1d4bd #x1d4c3
    #x1d4c5 #x1d4cf #x1d4ea #x1d503 #x1d51e #x1d537 #x1d552 #x1d56b #x1d586 #x1d59f #x1d5ba
    #x1d5d3 #x1d5ee #x1d607 #x1d622 #x1d63b #x1d656 #x1d66f #x1d68a #x1d6a5 #x1d6c2 #x1d6da
    #x1d6dc #x1d6e1 #x1d6fc #x1d714 #x1d716 #x1d71b #x1d736 #x1d74e #x1d750 #x1d755 #x1d770
    #x1d788 #x1d78a #x1d78f #x1d7aa #x1d7c2 #x1d7c4 #x1d7c9 #x1d7cb #x1d7cb #x1df00 #x1df09
    #x1df0b #x1df1e #x1df25 #x1df2a #x1e030 #x1e06d #x1e922 #x1e943))
    (Emoji .
     #(
    #x23 #x23 #x2a #x2a #x30 #x39 #xa9 #xa9 #xae #xae #x203c #x203c #x2049 #x2049 #x2122 #x2122
    #x2139 #x2139 #x2194 #x2199 #x21a9 #x21aa #x231a #x231b #x2328 #x2328 #x23cf #x23cf #x23e9
    #x23f3 #x23f8 #x23fa #x24c2 #x24c2 #x25aa #x25ab #x25b6 #x25b6 #x25c0 #x25c0 #x25fb #x25fe
    #x2600 #x2604 #x260e #x260e #x2611 #x2611 #x2614 #x2615 #x2618 #x2618 #x261d #x261d #x2620
    #x2620 #x2622 #x2623 #x2626 #x2626 #x262a #x262a #x262e #x262f #x2638 #x263a #x2640 #x2640
    #x2642 #x2642 #x2648 #x2653 #x265f #x2660 #x2663 #x2663 #x2665 #x2666 #x2668 #x2668 #x267b
    #x267b #x267e #x267f #x2692 #x2697 #x2699 #x2699 #x269b #x269c #x26a0 #x26a1 #x26a7 #x26a7
    #x26aa #x26ab #x26b0 #x26b1 #x26bd #x26be #x26c4 #x26c5 #x26c8 #x26c8 #x26ce #x26cf #x26d1
    #x26d1 #x26d3 #x26d4 #x26e9 #x26ea #x26f0 #x26f5 #x26f7 #x26fa #x26fd #x26fd #x2702 #x2702
    #x2705 #x2705 #x2708 #x270d #x270f #x270f #x2712 #x2712 #x2714 #x2714 #x2716 #x2716 #x271d
    #x271d #x2721 #x2721 #x2728 #x2728 #x2733 #x2734 #x2744 #x2744 #x2747 #x2747 #x274c #x274c
    #x274e #x274e #x2753 #x2755 #x2757 #x2757 #x2763 #x2764 #x2795 #x2797 #x27a1 #x27a1 #x27b0
    #x27b0 #x27bf #x27bf #x2934 #x2935 #x2b05 #x2b07 #x2b1b #x2b1c #x2b50 #x2b50 #x2b55 #x2b55
    #x3030 #x3030 #x303d #x303d #x3297 #x3297 #x3299 #x3299 #x1f004 #x1f004 #x1f0cf #x1f0cf
    #x1f170 #x1f171 #x1f17e #x1f17f #x1f18e #x1f18e #x1f191 #x1f19a #x1f1e6 #x1f1ff #x1f201
    #x1f202 #x1f21a #x1f21a #x1f22f #x1f22f #x1f232 #x1f23a #x1f250 #x1f251 #x1f300 #x1f321
    #x1f324 #x1f393 #x1f396 #x1f397 #x1f399 #x1f39b #x1f39e #x1f3f0 #x1f3f3 #x1f3f5 #x1f3f7
    #x1f4fd #x1f4ff #x1f53d #x1f549 #x1f54e #x1f550 #x1f567 #x1f56f #x1f570 #x1f573 #x1f57a
    #x1f587 #x1f587 #x1f58a #x1f58d #x1f590 #x1f590 #x1f595 #x1f596 #x1f5a4 #x1f5a5 #x1f5a8
    #x1f5a8 #x1f5b1 #x1f5b2 #x1f5bc #x1f5bc #x1f5c2 #x1f5c4 #x1f5d1 #x1f5d3 #x1f5dc #x1f5de
    #x1f5e1 #x1f5e1 #x1f5e3 #x1f5e3 #x1f5e8 #x1f5e8 #x1f5ef #x1f5ef #x1f5f3 #x1f5f3 #x1f5fa
    #x1f64f #x1f680 #x1f6c5 #x1f6cb #x1f6d2 #x1f6d5 #x1f6d8 #x1f6dc #x1f6e5 #x1f6e9 #x1f6e9
    #x1f6eb #x1f6ec #x1f6f0 #x1f6f0 #x1f6f3 #x1f6fc #x1f7e0 #x1f7eb #x1f7f0 #x1f7f0 #x1f90c
    #x1f93a #x1f93c #x1f945 #x1f947 #x1f9ff #x1fa70 #x1fa7c #x1fa80 #x1fa8a #x1fa8e #x1fac6
    #x1fac8 #x1fac8 #x1facd #x1fadc #x1fadf #x1faea #x1faef #x1faf8))
    (Emoji_Presentation .
     #(
    #x231a #x231b #x23e9 #x23ec #x23f0 #x23f0 #x23f3 #x23f3 #x25fd #x25fe #x2614 #x2615 #x2648
    #x2653 #x267f #x267f #x2693 #x2693 #x26a1 #x26a1 #x26aa #x26ab #x26bd #x26be #x26c4 #x26c5
    #x26ce #x26ce #x26d4 #x26d4 #x26ea #x26ea #x26f2 #x26f3 #x26f5 #x26f5 #x26fa #x26fa #x26fd
    #x26fd #x2705 #x2705 #x270a #x270b #x2728 #x2728 #x274c #x274c #x274e #x274e #x2753 #x2755
    #x2757 #x2757 #x2795 #x2797 #x27b0 #x27b0 #x27bf #x27bf #x2b1b #x2b1c #x2b50 #x2b50 #x2b55
    #x2b55 #x1f004 #x1f004 #x1f0cf #x1f0cf #x1f18e #x1f18e #x1f191 #x1f19a #x1f1e6 #x1f1ff #x1f201
    #x1f201 #x1f21a #x1f21a #x1f22f #x1f22f #x1f232 #x1f236 #x1f238 #x1f23a #x1f250 #x1f251
    #x1f300 #x1f320 #x1f32d #x1f335 #x1f337 #x1f37c #x1f37e #x1f393 #x1f3a0 #x1f3ca #x1f3cf
    #x1f3d3 #x1f3e0 #x1f3f0 #x1f3f4 #x1f3f4 #x1f3f8 #x1f43e #x1f440 #x1f440 #x1f442 #x1f4fc
    #x1f4ff #x1f53d #x1f54b #x1f54e #x1f550 #x1f567 #x1f57a #x1f57a #x1f595 #x1f596 #x1f5a4
    #x1f5a4 #x1f5fb #x1f64f #x1f680 #x1f6c5 #x1f6cc #x1f6cc #x1f6d0 #x1f6d2 #x1f6d5 #x1f6d8
    #x1f6dc #x1f6df #x1f6eb #x1f6ec #x1f6f4 #x1f6fc #x1f7e0 #x1f7eb #x1f7f0 #x1f7f0 #x1f90c
    #x1f93a #x1f93c #x1f945 #x1f947 #x1f9ff #x1fa70 #x1fa7c #x1fa80 #x1fa8a #x1fa8e #x1fac6
    #x1fac8 #x1fac8 #x1facd #x1fadc #x1fadf #x1faea #x1faef #x1faf8))
    (Emoji_Modifier .
     #(
    #x1f3fb #x1f3ff))
    (Emoji_Modifier_Base .
     #(
    #x261d #x261d #x26f9 #x26f9 #x270a #x270d #x1f385 #x1f385 #x1f3c2 #x1f3c4 #x1f3c7 #x1f3c7
    #x1f3ca #x1f3cc #x1f442 #x1f443 #x1f446 #x1f450 #x1f466 #x1f478 #x1f47c #x1f47c #x1f481
    #x1f483 #x1f485 #x1f487 #x1f48f #x1f48f #x1f491 #x1f491 #x1f4aa #x1f4aa #x1f574 #x1f575
    #x1f57a #x1f57a #x1f590 #x1f590 #x1f595 #x1f596 #x1f645 #x1f647 #x1f64b #x1f64f #x1f6a3
    #x1f6a3 #x1f6b4 #x1f6b6 #x1f6c0 #x1f6c0 #x1f6cc #x1f6cc #x1f90c #x1f90c #x1f90f #x1f90f
    #x1f918 #x1f91f #x1f926 #x1f926 #x1f930 #x1f939 #x1f93c #x1f93e #x1f977 #x1f977 #x1f9b5
    #x1f9b6 #x1f9b8 #x1f9b9 #x1f9bb #x1f9bb #x1f9cd #x1f9cf #x1f9d1 #x1f9dd #x1fac3 #x1fac5
    #x1faf0 #x1faf8))
    (Emoji_Component .
     #(
    #x23 #x23 #x2a #x2a #x30 #x39 #x200d #x200d #x20e3 #x20e3 #xfe0f #xfe0f #x1f1e6 #x1f1ff
    #x1f3fb #x1f3ff #x1f9b0 #x1f9b3 #xe0020 #xe007f))
    (Extended_Pictographic .
     #(
    #xa9 #xa9 #xae #xae #x203c #x203c #x2049 #x2049 #x2122 #x2122 #x2139 #x2139 #x2194 #x2199
    #x21a9 #x21aa #x231a #x231b #x2328 #x2328 #x23cf #x23cf #x23e9 #x23f3 #x23f8 #x23fa #x24c2
    #x24c2 #x25aa #x25ab #x25b6 #x25b6 #x25c0 #x25c0 #x25fb #x25fe #x2600 #x2604 #x260e #x260e
    #x2611 #x2611 #x2614 #x2615 #x2618 #x2618 #x261d #x261d #x2620 #x2620 #x2622 #x2623 #x2626
    #x2626 #x262a #x262a #x262e #x262f #x2638 #x263a #x2640 #x2640 #x2642 #x2642 #x2648 #x2653
    #x265f #x2660 #x2663 #x2663 #x2665 #x2666 #x2668 #x2668 #x267b #x267b #x267e #x267f #x2692
    #x2697 #x2699 #x2699 #x269b #x269c #x26a0 #x26a1 #x26a7 #x26a7 #x26aa #x26ab #x26b0 #x26b1
    #x26bd #x26be #x26c4 #x26c5 #x26c8 #x26c8 #x26ce #x26cf #x26d1 #x26d1 #x26d3 #x26d4 #x26e9
    #x26ea #x26f0 #x26f5 #x26f7 #x26fa #x26fd #x26fd #x2702 #x2702 #x2705 #x2705 #x2708 #x270d
    #x270f #x270f #x2712 #x2712 #x2714 #x2714 #x2716 #x2716 #x271d #x271d #x2721 #x2721 #x2728
    #x2728 #x2733 #x2734 #x2744 #x2744 #x2747 #x2747 #x274c #x274c #x274e #x274e #x2753 #x2755
    #x2757 #x2757 #x2763 #x2764 #x2795 #x2797 #x27a1 #x27a1 #x27b0 #x27b0 #x27bf #x27bf #x2934
    #x2935 #x2b05 #x2b07 #x2b1b #x2b1c #x2b50 #x2b50 #x2b55 #x2b55 #x3030 #x3030 #x303d #x303d
    #x3297 #x3297 #x3299 #x3299 #x1f004 #x1f004 #x1f02c #x1f02f #x1f094 #x1f09f #x1f0af #x1f0b0
    #x1f0c0 #x1f0c0 #x1f0cf #x1f0d0 #x1f0f6 #x1f0ff #x1f170 #x1f171 #x1f17e #x1f17f #x1f18e
    #x1f18e #x1f191 #x1f19a #x1f1ae #x1f1e5 #x1f201 #x1f20f #x1f21a #x1f21a #x1f22f #x1f22f
    #x1f232 #x1f23a #x1f23c #x1f23f #x1f249 #x1f25f #x1f266 #x1f321 #x1f324 #x1f393 #x1f396
    #x1f397 #x1f399 #x1f39b #x1f39e #x1f3f0 #x1f3f3 #x1f3f5 #x1f3f7 #x1f3fa #x1f400 #x1f4fd
    #x1f4ff #x1f53d #x1f549 #x1f54e #x1f550 #x1f567 #x1f56f #x1f570 #x1f573 #x1f57a #x1f587
    #x1f587 #x1f58a #x1f58d #x1f590 #x1f590 #x1f595 #x1f596 #x1f5a4 #x1f5a5 #x1f5a8 #x1f5a8
    #x1f5b1 #x1f5b2 #x1f5bc #x1f5bc #x1f5c2 #x1f5c4 #x1f5d1 #x1f5d3 #x1f5dc #x1f5de #x1f5e1
    #x1f5e1 #x1f5e3 #x1f5e3 #x1f5e8 #x1f5e8 #x1f5ef #x1f5ef #x1f5f3 #x1f5f3 #x1f5fa #x1f64f
    #x1f680 #x1f6c5 #x1f6cb #x1f6d2 #x1f6d5 #x1f6e5 #x1f6e9 #x1f6e9 #x1f6eb #x1f6f0 #x1f6f3
    #x1f6ff #x1f7da #x1f7ff #x1f80c #x1f80f #x1f848 #x1f84f #x1f85a #x1f85f #x1f888 #x1f88f
    #x1f8ae #x1f8af #x1f8bc #x1f8bf #x1f8c2 #x1f8cf #x1f8d9 #x1f8ff #x1f90c #x1f93a #x1f93c
    #x1f945 #x1f947 #x1f9ff #x1fa58 #x1fa5f #x1fa6e #x1faff #x1fc00 #x1fffd))
    (Ideographic .
     #(
    #x3006 #x3007 #x3021 #x3029 #x3038 #x303a #x3400 #x4dbf #x4e00 #x9fff #xf900 #xfa6d #xfa70
    #xfad9 #x16fe4 #x16fe4 #x16ff2 #x16ff6 #x17000 #x18cd5 #x18cff #x18d1e #x18d80 #x18df2 #x1b170
    #x1b2fb #x20000 #x2a6df #x2a700 #x2b81d #x2b820 #x2cead #x2ceb0 #x2ebe0 #x2ebf0 #x2ee5d
    #x2f800 #x2fa1d #x30000 #x3134a #x31350 #x33479))
    (Cased .
     #(
    #x41 #x5a #x61 #x7a #xaa #xaa #xb5 #xb5 #xba #xba #xc0 #xd6 #xd8 #xf6 #xf8 #x1ba #x1bc #x1bf
    #x1c4 #x293 #x296 #x2b8 #x2c0 #x2c1 #x2e0 #x2e4 #x345 #x345 #x370 #x373 #x376 #x377 #x37a
    #x37d #x37f #x37f #x386 #x386 #x388 #x38a #x38c #x38c #x38e #x3a1 #x3a3 #x3f5 #x3f7 #x481
    #x48a #x52f #x531 #x556 #x560 #x588 #x10a0 #x10c5 #x10c7 #x10c7 #x10cd #x10cd #x10d0 #x10fa
    #x10fc #x10ff #x13a0 #x13f5 #x13f8 #x13fd #x1c80 #x1c8a #x1c90 #x1cba #x1cbd #x1cbf #x1d00
    #x1dbf #x1e00 #x1f15 #x1f18 #x1f1d #x1f20 #x1f45 #x1f48 #x1f4d #x1f50 #x1f57 #x1f59 #x1f59
    #x1f5b #x1f5b #x1f5d #x1f5d #x1f5f #x1f7d #x1f80 #x1fb4 #x1fb6 #x1fbc #x1fbe #x1fbe #x1fc2
    #x1fc4 #x1fc6 #x1fcc #x1fd0 #x1fd3 #x1fd6 #x1fdb #x1fe0 #x1fec #x1ff2 #x1ff4 #x1ff6 #x1ffc
    #x2071 #x2071 #x207f #x207f #x2090 #x209c #x2102 #x2102 #x2107 #x2107 #x210a #x2113 #x2115
    #x2115 #x2119 #x211d #x2124 #x2124 #x2126 #x2126 #x2128 #x2128 #x212a #x212d #x212f #x2134
    #x2139 #x2139 #x213c #x213f #x2145 #x2149 #x214e #x214e #x2160 #x217f #x2183 #x2184 #x24b6
    #x24e9 #x2c00 #x2ce4 #x2ceb #x2cee #x2cf2 #x2cf3 #x2d00 #x2d25 #x2d27 #x2d27 #x2d2d #x2d2d
    #xa640 #xa66d #xa680 #xa69d #xa722 #xa787 #xa78b #xa78e #xa790 #xa7dc #xa7f1 #xa7f6 #xa7f8
    #xa7fa #xab30 #xab5a #xab5c #xab69 #xab70 #xabbf #xfb00 #xfb06 #xfb13 #xfb17 #xff21 #xff3a
    #xff41 #xff5a #x10400 #x1044f #x104b0 #x104d3 #x104d8 #x104fb #x10570 #x1057a #x1057c #x1058a
    #x1058c #x10592 #x10594 #x10595 #x10597 #x105a1 #x105a3 #x105b1 #x105b3 #x105b9 #x105bb
    #x105bc #x10780 #x10780 #x10783 #x10785 #x10787 #x107b0 #x107b2 #x107ba #x10c80 #x10cb2
    #x10cc0 #x10cf2 #x10d50 #x10d65 #x10d70 #x10d85 #x118a0 #x118df #x16e40 #x16e7f #x16ea0
    #x16eb8 #x16ebb #x16ed3 #x1d400 #x1d454 #x1d456 #x1d49c #x1d49e #x1d49f #x1d4a2 #x1d4a2
    #x1d4a5 #x1d4a6 #x1d4a9 #x1d4ac #x1d4ae #x1d4b9 #x1d4bb #x1d4bb #x1d4bd #x1d4c3 #x1d4c5
    #x1d505 #x1d507 #x1d50a #x1d50d #x1d514 #x1d516 #x1d51c #x1d51e #x1d539 #x1d53b #x1d53e
    #x1d540 #x1d544 #x1d546 #x1d546 #x1d54a #x1d550 #x1d552 #x1d6a5 #x1d6a8 #x1d6c0 #x1d6c2
    #x1d6da #x1d6dc #x1d6fa #x1d6fc #x1d714 #x1d716 #x1d734 #x1d736 #x1d74e #x1d750 #x1d76e
    #x1d770 #x1d788 #x1d78a #x1d7a8 #x1d7aa #x1d7c2 #x1d7c4 #x1d7cb #x1df00 #x1df09 #x1df0b
    #x1df1e #x1df25 #x1df2a #x1e030 #x1e06d #x1e900 #x1e943 #x1f130 #x1f149 #x1f150 #x1f169
    #x1f170 #x1f189))
    (Math .
     #(
    #x2b #x2b #x3c #x3e #x5e #x5e #x7c #x7c #x7e #x7e #xac #xac #xb1 #xb1 #xd7 #xd7 #xf7 #xf7
    #x3d0 #x3d2 #x3d5 #x3d5 #x3f0 #x3f1 #x3f4 #x3f6 #x606 #x608 #x2016 #x2016 #x2032 #x2034 #x2040
    #x2040 #x2044 #x2044 #x2052 #x2052 #x2061 #x2064 #x207a #x207e #x208a #x208e #x20d0 #x20dc
    #x20e1 #x20e1 #x20e5 #x20e6 #x20eb #x20ef #x2102 #x2102 #x2107 #x2107 #x210a #x2113 #x2115
    #x2115 #x2118 #x211d #x2124 #x2124 #x2128 #x2129 #x212c #x212d #x212f #x2131 #x2133 #x2138
    #x213c #x2149 #x214b #x214b #x2190 #x21a7 #x21a9 #x21ae #x21b0 #x21b1 #x21b6 #x21b7 #x21bc
    #x21db #x21dd #x21dd #x21e4 #x21e5 #x21f4 #x22ff #x2308 #x230b #x2320 #x2321 #x237c #x237c
    #x239b #x23b5 #x23b7 #x23b7 #x23d0 #x23d0 #x23dc #x23e2 #x25a0 #x25a1 #x25ae #x25b7 #x25bc
    #x25c1 #x25c6 #x25c7 #x25ca #x25cb #x25cf #x25d3 #x25e2 #x25e2 #x25e4 #x25e4 #x25e7 #x25ec
    #x25f8 #x25ff #x2605 #x2606 #x2640 #x2640 #x2642 #x2642 #x2660 #x2663 #x266d #x266f #x27c0
    #x27ff #x2900 #x2aff #x2b30 #x2b44 #x2b47 #x2b4c #xfb29 #xfb29 #xfe61 #xfe66 #xfe68 #xfe68
    #xff0b #xff0b #xff1c #xff1e #xff3c #xff3c #xff3e #xff3e #xff5c #xff5c #xff5e #xff5e #xffe2
    #xffe2 #xffe9 #xffec #x10d8e #x10d8f #x1cef0 #x1cef0 #x1d400 #x1d454 #x1d456 #x1d49c #x1d49e
    #x1d49f #x1d4a2 #x1d4a2 #x1d4a5 #x1d4a6 #x1d4a9 #x1d4ac #x1d4ae #x1d4b9 #x1d4bb #x1d4bb
    #x1d4bd #x1d4c3 #x1d4c5 #x1d505 #x1d507 #x1d50a #x1d50d #x1d514 #x1d516 #x1d51c #x1d51e
    #x1d539 #x1d53b #x1d53e #x1d540 #x1d544 #x1d546 #x1d546 #x1d54a #x1d550 #x1d552 #x1d6a5
    #x1d6a8 #x1d7cb #x1d7ce #x1d7ff #x1ee00 #x1ee03 #x1ee05 #x1ee1f #x1ee21 #x1ee22 #x1ee24
    #x1ee24 #x1ee27 #x1ee27 #x1ee29 #x1ee32 #x1ee34 #x1ee37 #x1ee39 #x1ee39 #x1ee3b #x1ee3b
    #x1ee42 #x1ee42 #x1ee47 #x1ee47 #x1ee49 #x1ee49 #x1ee4b #x1ee4b #x1ee4d #x1ee4f #x1ee51
    #x1ee52 #x1ee54 #x1ee54 #x1ee57 #x1ee57 #x1ee59 #x1ee59 #x1ee5b #x1ee5b #x1ee5d #x1ee5d
    #x1ee5f #x1ee5f #x1ee61 #x1ee62 #x1ee64 #x1ee64 #x1ee67 #x1ee6a #x1ee6c #x1ee72 #x1ee74
    #x1ee77 #x1ee79 #x1ee7c #x1ee7e #x1ee7e #x1ee80 #x1ee89 #x1ee8b #x1ee9b #x1eea1 #x1eea3
    #x1eea5 #x1eea9 #x1eeab #x1eebb #x1eef0 #x1eef1 #x1f8d0 #x1f8d8))
    (Dash .
     #(
    #x2d #x2d #x58a #x58a #x5be #x5be #x1400 #x1400 #x1806 #x1806 #x2010 #x2015 #x2053 #x2053
    #x207b #x207b #x208b #x208b #x2212 #x2212 #x2e17 #x2e17 #x2e1a #x2e1a #x2e3a #x2e3b #x2e40
    #x2e40 #x2e5d #x2e5d #x301c #x301c #x3030 #x3030 #x30a0 #x30a0 #xfe31 #xfe32 #xfe58 #xfe58
    #xfe63 #xfe63 #xff0d #xff0d #x10d6e #x10d6e #x10ead #x10ead))
    (Hex_Digit .
     #(
    #x30 #x39 #x41 #x46 #x61 #x66 #xff10 #xff19 #xff21 #xff26 #xff41 #xff46))
    (Diacritic .
     #(
    #x5e #x5e #x60 #x60 #xa8 #xa8 #xaf #xaf #xb4 #xb4 #xb7 #xb8 #x2b0 #x34e #x350 #x357 #x35d
    #x362 #x374 #x375 #x37a #x37a #x384 #x385 #x483 #x487 #x559 #x559 #x591 #x5bd #x5bf #x5bf
    #x5c1 #x5c2 #x5c4 #x5c5 #x5c7 #x5c7 #x64b #x652 #x657 #x658 #x6df #x6e0 #x6e5 #x6e6 #x6ea
    #x6ec #x730 #x74a #x7a6 #x7b0 #x7eb #x7f5 #x818 #x819 #x898 #x89f #x8c9 #x8d2 #x8e3 #x8fe
    #x93c #x93c #x94d #x94d #x951 #x954 #x971 #x971 #x9bc #x9bc #x9cd #x9cd #xa3c #xa3c #xa4d
    #xa4d #xabc #xabc #xacd #xacd #xafd #xaff #xb3c #xb3c #xb4d #xb4d #xb55 #xb55 #xbcd #xbcd
    #xc3c #xc3c #xc4d #xc4d #xcbc #xcbc #xccd #xccd #xd3b #xd3c #xd4d #xd4d #xdca #xdca #xe3a
    #xe3a #xe47 #xe4c #xe4e #xe4e #xeba #xeba #xec8 #xecc #xf18 #xf19 #xf35 #xf35 #xf37 #xf37
    #xf39 #xf39 #xf3e #xf3f #xf82 #xf84 #xf86 #xf87 #xfc6 #xfc6 #x1037 #x1037 #x1039 #x103a #x1063
    #x1064 #x1069 #x106d #x1087 #x108d #x108f #x108f #x109a #x109b #x135d #x135f #x1714 #x1715
    #x1734 #x1734 #x17c9 #x17d3 #x17dd #x17dd #x1939 #x193b #x1a60 #x1a60 #x1a75 #x1a7c #x1a7f
    #x1a7f #x1ab0 #x1abe #x1ac1 #x1acb #x1acf #x1add #x1ae0 #x1aeb #x1b34 #x1b34 #x1b44 #x1b44
    #x1b6b #x1b73 #x1baa #x1bab #x1be6 #x1be6 #x1bf2 #x1bf3 #x1c36 #x1c37 #x1c78 #x1c7d #x1cd0
    #x1ce8 #x1ced #x1ced #x1cf4 #x1cf4 #x1cf7 #x1cf9 #x1d2c #x1d6a #x1d9b #x1dbe #x1dc4 #x1dcf
    #x1df5 #x1dff #x1fbd #x1fbd #x1fbf #x1fc1 #x1fcd #x1fcf #x1fdd #x1fdf #x1fed #x1fef #x1ffd
    #x1ffe #x2cef #x2cf1 #x2e2f #x2e2f #x302a #x302f #x3099 #x309c #x30fc #x30fc #xa66f #xa66f
    #xa67c #xa67d #xa67f #xa67f #xa69c #xa69d #xa6f0 #xa6f1 #xa700 #xa721 #xa788 #xa78a #xa7f1
    #xa7f1 #xa7f8 #xa7f9 #xa806 #xa806 #xa82c #xa82c #xa8c4 #xa8c4 #xa8e0 #xa8f1 #xa92b #xa92e
    #xa953 #xa953 #xa9b3 #xa9b3 #xa9c0 #xa9c0 #xa9e5 #xa9e5 #xaa7b #xaa7d #xaabf #xaac2 #xaaf6
    #xaaf6 #xab5b #xab5f #xab69 #xab6b #xabec #xabed #xfb1e #xfb1e #xfe20 #xfe2f #xff3e #xff3e
    #xff40 #xff40 #xff70 #xff70 #xff9e #xff9f #xffe3 #xffe3 #x102e0 #x102e0 #x10780 #x10785
    #x10787 #x107b0 #x107b2 #x107ba #x10a38 #x10a3a #x10a3f #x10a3f #x10ae5 #x10ae6 #x10d22
    #x10d27 #x10d4e #x10d4e #x10d69 #x10d6d #x10efa #x10efa #x10efd #x10eff #x10f46 #x10f50
    #x10f82 #x10f85 #x11046 #x11046 #x11070 #x11070 #x110b9 #x110ba #x11133 #x11134 #x11173
    #x11173 #x111c0 #x111c0 #x111ca #x111cc #x11235 #x11236 #x112e9 #x112ea #x1133b #x1133c
    #x1134d #x1134d #x11366 #x1136c #x11370 #x11374 #x113ce #x113d0 #x113d2 #x113d3 #x113e1
    #x113e2 #x11442 #x11442 #x11446 #x11446 #x114c2 #x114c3 #x115bf #x115c0 #x1163f #x1163f
    #x116b6 #x116b7 #x1172b #x1172b #x11839 #x1183a #x1193d #x1193e #x11943 #x11943 #x119e0
    #x119e0 #x11a34 #x11a34 #x11a47 #x11a47 #x11a99 #x11a99 #x11c3f #x11c3f #x11d42 #x11d42
    #x11d44 #x11d45 #x11d97 #x11d97 #x11dd9 #x11dd9 #x11f41 #x11f42 #x11f5a #x11f5a #x13447
    #x13455 #x1612f #x1612f #x16af0 #x16af4 #x16b30 #x16b36 #x16d6b #x16d6c #x16f8f #x16f9f
    #x16ff0 #x16ff1 #x1aff0 #x1aff3 #x1aff5 #x1affb #x1affd #x1affe #x1cf00 #x1cf2d #x1cf30
    #x1cf46 #x1d167 #x1d169 #x1d16d #x1d172 #x1d17b #x1d182 #x1d185 #x1d18b #x1d1aa #x1d1ad
    #x1e030 #x1e06d #x1e130 #x1e136 #x1e2ae #x1e2ae #x1e2ec #x1e2ef #x1e5ee #x1e5ef #x1e8d0
    #x1e8d6 #x1e944 #x1e946 #x1e948 #x1e94a))
    (Default_Ignorable_Code_Point .
     #(
    #xad #xad #x34f #x34f #x61c #x61c #x115f #x1160 #x17b4 #x17b5 #x180b #x180f #x200b #x200f
    #x202a #x202e #x2060 #x206f #x3164 #x3164 #xfe00 #xfe0f #xfeff #xfeff #xffa0 #xffa0 #xfff0
    #xfff8 #x1bca0 #x1bca3 #x1d173 #x1d17a #xe0000 #xe0fff))
    (Regional_Indicator .
     #(
    #x1f1e6 #x1f1ff))
    (Variation_Selector .
     #(
    #x180b #x180d #x180f #x180f #xfe00 #xfe0f #xe0100 #xe01ef))
    (Quotation_Mark .
     #(
    #x22 #x22 #x27 #x27 #xab #xab #xbb #xbb #x2018 #x201f #x2039 #x203a #x2e42 #x2e42 #x300c
    #x300f #x301d #x301f #xfe41 #xfe44 #xff02 #xff02 #xff07 #xff07 #xff62 #xff63))
    (Sentence_Terminal .
     #(
    #x21 #x21 #x2e #x2e #x3f #x3f #x589 #x589 #x61d #x61f #x6d4 #x6d4 #x700 #x702 #x7f9 #x7f9
    #x837 #x837 #x839 #x839 #x83d #x83e #x964 #x965 #x104a #x104b #x1362 #x1362 #x1367 #x1368
    #x166e #x166e #x1735 #x1736 #x17d4 #x17d5 #x1803 #x1803 #x1809 #x1809 #x1944 #x1945 #x1aa8
    #x1aab #x1b4e #x1b4f #x1b5a #x1b5b #x1b5e #x1b5f #x1b7d #x1b7f #x1c3b #x1c3c #x1c7e #x1c7f
    #x2024 #x2024 #x203c #x203d #x2047 #x2049 #x2cf9 #x2cfb #x2e2e #x2e2e #x2e3c #x2e3c #x2e53
    #x2e54 #x3002 #x3002 #xa4ff #xa4ff #xa60e #xa60f #xa6f3 #xa6f3 #xa6f7 #xa6f7 #xa876 #xa877
    #xa8ce #xa8cf #xa92f #xa92f #xa9c8 #xa9c9 #xaa5d #xaa5f #xaaf0 #xaaf1 #xabeb #xabeb #xfe12
    #xfe12 #xfe15 #xfe16 #xfe52 #xfe52 #xfe56 #xfe57 #xff01 #xff01 #xff0e #xff0e #xff1f #xff1f
    #xff61 #xff61 #x10a56 #x10a57 #x10f55 #x10f59 #x10f86 #x10f89 #x11047 #x11048 #x110be #x110c1
    #x11141 #x11143 #x111c5 #x111c6 #x111cd #x111cd #x111de #x111df #x11238 #x11239 #x1123b
    #x1123c #x112a9 #x112a9 #x113d4 #x113d5 #x1144b #x1144c #x115c2 #x115c3 #x115c9 #x115d7
    #x11641 #x11642 #x1173c #x1173e #x11944 #x11944 #x11946 #x11946 #x11a42 #x11a43 #x11a9b
    #x11a9c #x11c41 #x11c42 #x11ef7 #x11ef8 #x11f43 #x11f44 #x16a6e #x16a6f #x16af5 #x16af5
    #x16b37 #x16b38 #x16b44 #x16b44 #x16d6e #x16d6f #x16e98 #x16e98 #x1bc9f #x1bc9f #x1da88
    #x1da88))
    (Terminal_Punctuation .
     #(
    #x21 #x21 #x2c #x2c #x2e #x2e #x3a #x3b #x3f #x3f #x37e #x37e #x387 #x387 #x589 #x589 #x5c3
    #x5c3 #x60c #x60c #x61b #x61b #x61d #x61f #x6d4 #x6d4 #x700 #x70a #x70c #x70c #x7f8 #x7f9
    #x830 #x835 #x837 #x83e #x85e #x85e #x964 #x965 #xe5a #xe5b #xf08 #xf08 #xf0d #xf12 #x104a
    #x104b #x1361 #x1368 #x166e #x166e #x16eb #x16ed #x1735 #x1736 #x17d4 #x17d6 #x17da #x17da
    #x1802 #x1805 #x1808 #x1809 #x1944 #x1945 #x1aa8 #x1aab #x1b4e #x1b4f #x1b5a #x1b5b #x1b5d
    #x1b5f #x1b7d #x1b7f #x1c3b #x1c3f #x1c7e #x1c7f #x2024 #x2024 #x203c #x203d #x2047 #x2049
    #x2cf9 #x2cfb #x2e2e #x2e2e #x2e3c #x2e3c #x2e41 #x2e41 #x2e4c #x2e4c #x2e4e #x2e4f #x2e53
    #x2e54 #x3001 #x3002 #xa4fe #xa4ff #xa60d #xa60f #xa6f3 #xa6f7 #xa876 #xa877 #xa8ce #xa8cf
    #xa92f #xa92f #xa9c7 #xa9c9 #xaa5d #xaa5f #xaadf #xaadf #xaaf0 #xaaf1 #xabeb #xabeb #xfe12
    #xfe12 #xfe15 #xfe16 #xfe50 #xfe52 #xfe54 #xfe57 #xff01 #xff01 #xff0c #xff0c #xff0e #xff0e
    #xff1a #xff1b #xff1f #xff1f #xff61 #xff61 #xff64 #xff64 #x1039f #x1039f #x103d0 #x103d0
    #x10857 #x10857 #x1091f #x1091f #x10a56 #x10a57 #x10af0 #x10af5 #x10b3a #x10b3f #x10b99
    #x10b9c #x10f55 #x10f59 #x10f86 #x10f89 #x11047 #x1104d #x110be #x110c1 #x11141 #x11143
    #x111c5 #x111c6 #x111cd #x111cd #x111de #x111df #x11238 #x1123c #x112a9 #x112a9 #x113d4
    #x113d5 #x1144b #x1144d #x1145a #x1145b #x115c2 #x115c5 #x115c9 #x115d7 #x11641 #x11642
    #x1173c #x1173e #x11944 #x11944 #x11946 #x11946 #x11a42 #x11a43 #x11a9b #x11a9c #x11aa1
    #x11aa2 #x11c41 #x11c43 #x11c71 #x11c71 #x11ef7 #x11ef8 #x11f43 #x11f44 #x12470 #x12474
    #x16a6e #x16a6f #x16af5 #x16af5 #x16b37 #x16b39 #x16b44 #x16b44 #x16d6e #x16d6f #x16e97
    #x16e98 #x1bc9f #x1bc9f #x1da87 #x1da8a))
    (Soft_Dotted .
     #(
    #x69 #x6a #x12f #x12f #x249 #x249 #x268 #x268 #x29d #x29d #x2b2 #x2b2 #x3f3 #x3f3 #x456 #x456
    #x458 #x458 #x1d62 #x1d62 #x1d96 #x1d96 #x1da4 #x1da4 #x1da8 #x1da8 #x1e2d #x1e2d #x1ecb
    #x1ecb #x2071 #x2071 #x2148 #x2149 #x2c7c #x2c7c #x1d422 #x1d423 #x1d456 #x1d457 #x1d48a
    #x1d48b #x1d4be #x1d4bf #x1d4f2 #x1d4f3 #x1d526 #x1d527 #x1d55a #x1d55b #x1d58e #x1d58f
    #x1d5c2 #x1d5c3 #x1d5f6 #x1d5f7 #x1d62a #x1d62b #x1d65e #x1d65f #x1d692 #x1d693 #x1df1a
    #x1df1a #x1e04c #x1e04d #x1e068 #x1e068))
    (Logical_Order_Exception .
     #(
    #xe40 #xe44 #xec0 #xec4 #x19b5 #x19b7 #x19ba #x19ba #xaab5 #xaab6 #xaab9 #xaab9 #xaabb #xaabc))
    (Bidi_Control .
     #(
    #x61c #x61c #x200e #x200f #x202a #x202e #x2066 #x2069))
    (Bidi_Mirrored .
     #(
    #x28 #x29 #x3c #x3c #x3e #x3e #x5b #x5b #x5d #x5d #x7b #x7b #x7d #x7d #xab #xab #xbb #xbb
    #xf3a #xf3d #x169b #x169c #x2039 #x203a #x2045 #x2046 #x207d #x207e #x208d #x208e #x2140
    #x2140 #x2201 #x2204 #x2208 #x220d #x2211 #x2211 #x2215 #x2216 #x221a #x221d #x221f #x2222
    #x2224 #x2224 #x2226 #x2226 #x222b #x2233 #x2239 #x2239 #x223b #x224c #x2252 #x2255 #x225f
    #x2260 #x2262 #x2262 #x2264 #x226b #x226d #x228c #x228f #x2292 #x2298 #x2298 #x22a2 #x22a3
    #x22a6 #x22b8 #x22be #x22bf #x22c9 #x22cd #x22d0 #x22d1 #x22d6 #x22ed #x22f0 #x22ff #x2308
    #x230b #x2320 #x2321 #x2329 #x232a #x2768 #x2775 #x27c0 #x27c0 #x27c3 #x27c6 #x27c8 #x27c9
    #x27cb #x27cd #x27d3 #x27d6 #x27dc #x27de #x27e2 #x27ef #x2983 #x2998 #x299b #x29a0 #x29a2
    #x29af #x29b8 #x29b8 #x29c0 #x29c5 #x29c9 #x29c9 #x29ce #x29d2 #x29d4 #x29d5 #x29d8 #x29dc
    #x29e1 #x29e1 #x29e3 #x29e5 #x29e8 #x29e9 #x29f4 #x29f9 #x29fc #x29fd #x2a0a #x2a1c #x2a1e
    #x2a21 #x2a24 #x2a24 #x2a26 #x2a26 #x2a29 #x2a29 #x2a2b #x2a2e #x2a34 #x2a35 #x2a3c #x2a3e
    #x2a57 #x2a58 #x2a64 #x2a65 #x2a6a #x2a6d #x2a6f #x2a70 #x2a73 #x2a74 #x2a79 #x2aa3 #x2aa6
    #x2aad #x2aaf #x2ad6 #x2adc #x2adc #x2ade #x2ade #x2ae2 #x2ae6 #x2aec #x2aee #x2af3 #x2af3
    #x2af7 #x2afb #x2afd #x2afd #x2bfe #x2bfe #x2e02 #x2e05 #x2e09 #x2e0a #x2e0c #x2e0d #x2e1c
    #x2e1d #x2e20 #x2e29 #x2e55 #x2e5c #x3008 #x3011 #x3014 #x301b #xfe59 #xfe5e #xfe64 #xfe65
    #xff08 #xff09 #xff1c #xff1c #xff1e #xff1e #xff3b #xff3b #xff3d #xff3d #xff5b #xff5b #xff5d
    #xff5d #xff5f #xff60 #xff62 #xff63 #x1d6db #x1d6db #x1d715 #x1d715 #x1d74f #x1d74f #x1d789
    #x1d789 #x1d7c3 #x1d7c3))
    (Join_Control .
     #(
    #x200c #x200d))
    (Case_Ignorable .
     #(
    #x27 #x27 #x2e #x2e #x3a #x3a #x5e #x5e #x60 #x60 #xa8 #xa8 #xad #xad #xaf #xaf #xb4 #xb4 #xb7
    #xb8 #x2b0 #x36f #x374 #x375 #x37a #x37a #x384 #x385 #x387 #x387 #x483 #x489 #x559 #x559 #x55f
    #x55f #x591 #x5bd #x5bf #x5bf #x5c1 #x5c2 #x5c4 #x5c5 #x5c7 #x5c7 #x5f4 #x5f4 #x600 #x605
    #x610 #x61a #x61c #x61c #x640 #x640 #x64b #x65f #x670 #x670 #x6d6 #x6dd #x6df #x6e8 #x6ea
    #x6ed #x70f #x70f #x711 #x711 #x730 #x74a #x7a6 #x7b0 #x7eb #x7f5 #x7fa #x7fa #x7fd #x7fd
    #x816 #x82d #x859 #x85b #x888 #x888 #x890 #x891 #x897 #x89f #x8c9 #x902 #x93a #x93a #x93c
    #x93c #x941 #x948 #x94d #x94d #x951 #x957 #x962 #x963 #x971 #x971 #x981 #x981 #x9bc #x9bc
    #x9c1 #x9c4 #x9cd #x9cd #x9e2 #x9e3 #x9fe #x9fe #xa01 #xa02 #xa3c #xa3c #xa41 #xa42 #xa47
    #xa48 #xa4b #xa4d #xa51 #xa51 #xa70 #xa71 #xa75 #xa75 #xa81 #xa82 #xabc #xabc #xac1 #xac5
    #xac7 #xac8 #xacd #xacd #xae2 #xae3 #xafa #xaff #xb01 #xb01 #xb3c #xb3c #xb3f #xb3f #xb41
    #xb44 #xb4d #xb4d #xb55 #xb56 #xb62 #xb63 #xb82 #xb82 #xbc0 #xbc0 #xbcd #xbcd #xc00 #xc00
    #xc04 #xc04 #xc3c #xc3c #xc3e #xc40 #xc46 #xc48 #xc4a #xc4d #xc55 #xc56 #xc62 #xc63 #xc81
    #xc81 #xcbc #xcbc #xcbf #xcbf #xcc6 #xcc6 #xccc #xccd #xce2 #xce3 #xd00 #xd01 #xd3b #xd3c
    #xd41 #xd44 #xd4d #xd4d #xd62 #xd63 #xd81 #xd81 #xdca #xdca #xdd2 #xdd4 #xdd6 #xdd6 #xe31
    #xe31 #xe34 #xe3a #xe46 #xe4e #xeb1 #xeb1 #xeb4 #xebc #xec6 #xec6 #xec8 #xece #xf18 #xf19
    #xf35 #xf35 #xf37 #xf37 #xf39 #xf39 #xf71 #xf7e #xf80 #xf84 #xf86 #xf87 #xf8d #xf97 #xf99
    #xfbc #xfc6 #xfc6 #x102d #x1030 #x1032 #x1037 #x1039 #x103a #x103d #x103e #x1058 #x1059 #x105e
    #x1060 #x1071 #x1074 #x1082 #x1082 #x1085 #x1086 #x108d #x108d #x109d #x109d #x10fc #x10fc
    #x135d #x135f #x1712 #x1714 #x1732 #x1733 #x1752 #x1753 #x1772 #x1773 #x17b4 #x17b5 #x17b7
    #x17bd #x17c6 #x17c6 #x17c9 #x17d3 #x17d7 #x17d7 #x17dd #x17dd #x180b #x180f #x1843 #x1843
    #x1885 #x1886 #x18a9 #x18a9 #x1920 #x1922 #x1927 #x1928 #x1932 #x1932 #x1939 #x193b #x1a17
    #x1a18 #x1a1b #x1a1b #x1a56 #x1a56 #x1a58 #x1a5e #x1a60 #x1a60 #x1a62 #x1a62 #x1a65 #x1a6c
    #x1a73 #x1a7c #x1a7f #x1a7f #x1aa7 #x1aa7 #x1ab0 #x1add #x1ae0 #x1aeb #x1b00 #x1b03 #x1b34
    #x1b34 #x1b36 #x1b3a #x1b3c #x1b3c #x1b42 #x1b42 #x1b6b #x1b73 #x1b80 #x1b81 #x1ba2 #x1ba5
    #x1ba8 #x1ba9 #x1bab #x1bad #x1be6 #x1be6 #x1be8 #x1be9 #x1bed #x1bed #x1bef #x1bf1 #x1c2c
    #x1c33 #x1c36 #x1c37 #x1c78 #x1c7d #x1cd0 #x1cd2 #x1cd4 #x1ce0 #x1ce2 #x1ce8 #x1ced #x1ced
    #x1cf4 #x1cf4 #x1cf8 #x1cf9 #x1d2c #x1d6a #x1d78 #x1d78 #x1d9b #x1dff #x1fbd #x1fbd #x1fbf
    #x1fc1 #x1fcd #x1fcf #x1fdd #x1fdf #x1fed #x1fef #x1ffd #x1ffe #x200b #x200f #x2018 #x2019
    #x2024 #x2024 #x2027 #x2027 #x202a #x202e #x2060 #x2064 #x2066 #x206f #x2071 #x2071 #x207f
    #x207f #x2090 #x209c #x20d0 #x20f0 #x2c7c #x2c7d #x2cef #x2cf1 #x2d6f #x2d6f #x2d7f #x2d7f
    #x2de0 #x2dff #x2e2f #x2e2f #x3005 #x3005 #x302a #x302d #x3031 #x3035 #x303b #x303b #x3099
    #x309e #x30fc #x30fe #xa015 #xa015 #xa4f8 #xa4fd #xa60c #xa60c #xa66f #xa672 #xa674 #xa67d
    #xa67f #xa67f #xa69c #xa69f #xa6f0 #xa6f1 #xa700 #xa721 #xa770 #xa770 #xa788 #xa78a #xa7f1
    #xa7f4 #xa7f8 #xa7f9 #xa802 #xa802 #xa806 #xa806 #xa80b #xa80b #xa825 #xa826 #xa82c #xa82c
    #xa8c4 #xa8c5 #xa8e0 #xa8f1 #xa8ff #xa8ff #xa926 #xa92d #xa947 #xa951 #xa980 #xa982 #xa9b3
    #xa9b3 #xa9b6 #xa9b9 #xa9bc #xa9bd #xa9cf #xa9cf #xa9e5 #xa9e6 #xaa29 #xaa2e #xaa31 #xaa32
    #xaa35 #xaa36 #xaa43 #xaa43 #xaa4c #xaa4c #xaa70 #xaa70 #xaa7c #xaa7c #xaab0 #xaab0 #xaab2
    #xaab4 #xaab7 #xaab8 #xaabe #xaabf #xaac1 #xaac1 #xaadd #xaadd #xaaec #xaaed #xaaf3 #xaaf4
    #xaaf6 #xaaf6 #xab5b #xab5f #xab69 #xab6b #xabe5 #xabe5 #xabe8 #xabe8 #xabed #xabed #xfb1e
    #xfb1e #xfbb2 #xfbc2 #xfe00 #xfe0f #xfe13 #xfe13 #xfe20 #xfe2f #xfe52 #xfe52 #xfe55 #xfe55
    #xfeff #xfeff #xff07 #xff07 #xff0e #xff0e #xff1a #xff1a #xff3e #xff3e #xff40 #xff40 #xff70
    #xff70 #xff9e #xff9f #xffe3 #xffe3 #xfff9 #xfffb #x101fd #x101fd #x102e0 #x102e0 #x10376
    #x1037a #x10780 #x10785 #x10787 #x107b0 #x107b2 #x107ba #x10a01 #x10a03 #x10a05 #x10a06
    #x10a0c #x10a0f #x10a38 #x10a3a #x10a3f #x10a3f #x10ae5 #x10ae6 #x10d24 #x10d27 #x10d4e
    #x10d4e #x10d69 #x10d6d #x10d6f #x10d6f #x10eab #x10eac #x10ec5 #x10ec5 #x10efa #x10eff
    #x10f46 #x10f50 #x10f82 #x10f85 #x11001 #x11001 #x11038 #x11046 #x11070 #x11070 #x11073
    #x11074 #x1107f #x11081 #x110b3 #x110b6 #x110b9 #x110ba #x110bd #x110bd #x110c2 #x110c2
    #x110cd #x110cd #x11100 #x11102 #x11127 #x1112b #x1112d #x11134 #x11173 #x11173 #x11180
    #x11181 #x111b6 #x111be #x111c9 #x111cc #x111cf #x111cf #x1122f #x11231 #x11234 #x11234
    #x11236 #x11237 #x1123e #x1123e #x11241 #x11241 #x112df #x112df #x112e3 #x112ea #x11300
    #x11301 #x1133b #x1133c #x11340 #x11340 #x11366 #x1136c #x11370 #x11374 #x113bb #x113c0
    #x113ce #x113ce #x113d0 #x113d0 #x113d2 #x113d2 #x113e1 #x113e2 #x11438 #x1143f #x11442
    #x11444 #x11446 #x11446 #x1145e #x1145e #x114b3 #x114b8 #x114ba #x114ba #x114bf #x114c0
    #x114c2 #x114c3 #x115b2 #x115b5 #x115bc #x115bd #x115bf #x115c0 #x115dc #x115dd #x11633
    #x1163a #x1163d #x1163d #x1163f #x11640 #x116ab #x116ab #x116ad #x116ad #x116b0 #x116b5
    #x116b7 #x116b7 #x1171d #x1171d #x1171f #x1171f #x11722 #x11725 #x11727 #x1172b #x1182f
    #x11837 #x11839 #x1183a #x1193b #x1193c #x1193e #x1193e #x11943 #x11943 #x119d4 #x119d7
    #x119da #x119db #x119e0 #x119e0 #x11a01 #x11a0a #x11a33 #x11a38 #x11a3b #x11a3e #x11a47
    #x11a47 #x11a51 #x11a56 #x11a59 #x11a5b #x11a8a #x11a96 #x11a98 #x11a99 #x11b60 #x11b60
    #x11b62 #x11b64 #x11b66 #x11b66 #x11c30 #x11c36 #x11c38 #x11c3d #x11c3f #x11c3f #x11c92
    #x11ca7 #x11caa #x11cb0 #x11cb2 #x11cb3 #x11cb5 #x11cb6 #x11d31 #x11d36 #x11d3a #x11d3a
    #x11d3c #x11d3d #x11d3f #x11d45 #x11d47 #x11d47 #x11d90 #x11d91 #x11d95 #x11d95 #x11d97
    #x11d97 #x11dd9 #x11dd9 #x11ef3 #x11ef4 #x11f00 #x11f01 #x11f36 #x11f3a #x11f40 #x11f40
    #x11f42 #x11f42 #x11f5a #x11f5a #x13430 #x13440 #x13447 #x13455 #x1611e #x16129 #x1612d
    #x1612f #x16af0 #x16af4 #x16b30 #x16b36 #x16b40 #x16b43 #x16d40 #x16d42 #x16d6b #x16d6c
    #x16f4f #x16f4f #x16f8f #x16f9f #x16fe0 #x16fe1 #x16fe3 #x16fe4 #x16ff2 #x16ff3 #x1aff0
    #x1aff3 #x1aff5 #x1affb #x1affd #x1affe #x1bc9d #x1bc9e #x1bca0 #x1bca3 #x1cf00 #x1cf2d
    #x1cf30 #x1cf46 #x1d167 #x1d169 #x1d173 #x1d182 #x1d185 #x1d18b #x1d1aa #x1d1ad #x1d242
    #x1d244 #x1da00 #x1da36 #x1da3b #x1da6c #x1da75 #x1da75 #x1da84 #x1da84 #x1da9b #x1da9f
    #x1daa1 #x1daaf #x1e000 #x1e006 #x1e008 #x1e018 #x1e01b #x1e021 #x1e023 #x1e024 #x1e026
    #x1e02a #x1e030 #x1e06d #x1e08f #x1e08f #x1e130 #x1e13d #x1e2ae #x1e2ae #x1e2ec #x1e2ef
    #x1e4eb #x1e4ef #x1e5ee #x1e5ef #x1e6e3 #x1e6e3 #x1e6e6 #x1e6e6 #x1e6ee #x1e6ef #x1e6f5
    #x1e6f5 #x1e6ff #x1e6ff #x1e8d0 #x1e8d6 #x1e944 #x1e94b #x1f3fb #x1f3ff #xe0001 #xe0001
    #xe0020 #xe007f #xe0100 #xe01ef))
    (Deprecated .
     #(
    #x149 #x149 #x673 #x673 #xf77 #xf77 #xf79 #xf79 #x17a3 #x17a4 #x206a #x206f #x2329 #x232a
    #xe0001 #xe0001))
    (Extender .
     #(
    #xb7 #xb7 #x2d0 #x2d1 #x640 #x640 #x7fa #x7fa #xa71 #xa71 #xafb #xafb #xb55 #xb55 #xe46 #xe46
    #xec6 #xec6 #x180a #x180a #x1843 #x1843 #x1aa7 #x1aa7 #x1c36 #x1c36 #x1c7b #x1c7b #x3005
    #x3005 #x3031 #x3035 #x309d #x309e #x30fc #x30fe #xa015 #xa015 #xa60c #xa60c #xa9cf #xa9cf
    #xa9e6 #xa9e6 #xaa70 #xaa70 #xaadd #xaadd #xaaf3 #xaaf4 #xff70 #xff70 #x10781 #x10782 #x10d4e
    #x10d4e #x10d6a #x10d6a #x10d6f #x10d6f #x11237 #x11237 #x1135d #x1135d #x113d2 #x113d3
    #x115c6 #x115c8 #x11a98 #x11a98 #x11dd9 #x11dd9 #x16b42 #x16b43 #x16fe0 #x16fe1 #x16fe3
    #x16fe3 #x16ff2 #x16ff3 #x1e13c #x1e13d #x1e5ef #x1e5ef #x1e944 #x1e946))
    (Grapheme_Base .
     #(
    #x20 #x7e #xa0 #xac #xae #x2ff #x370 #x377 #x37a #x37f #x384 #x38a #x38c #x38c #x38e #x3a1
    #x3a3 #x482 #x48a #x52f #x531 #x556 #x559 #x58a #x58d #x58f #x5be #x5be #x5c0 #x5c0 #x5c3
    #x5c3 #x5c6 #x5c6 #x5d0 #x5ea #x5ef #x5f4 #x606 #x60f #x61b #x61b #x61d #x64a #x660 #x66f
    #x671 #x6d5 #x6de #x6de #x6e5 #x6e6 #x6e9 #x6e9 #x6ee #x70d #x710 #x710 #x712 #x72f #x74d
    #x7a5 #x7b1 #x7b1 #x7c0 #x7ea #x7f4 #x7fa #x7fe #x815 #x81a #x81a #x824 #x824 #x828 #x828
    #x830 #x83e #x840 #x858 #x85e #x85e #x860 #x86a #x870 #x88f #x8a0 #x8c9 #x903 #x939 #x93b
    #x93b #x93d #x940 #x949 #x94c #x94e #x950 #x958 #x961 #x964 #x980 #x982 #x983 #x985 #x98c
    #x98f #x990 #x993 #x9a8 #x9aa #x9b0 #x9b2 #x9b2 #x9b6 #x9b9 #x9bd #x9bd #x9bf #x9c0 #x9c7
    #x9c8 #x9cb #x9cc #x9ce #x9ce #x9dc #x9dd #x9df #x9e1 #x9e6 #x9fd #xa03 #xa03 #xa05 #xa0a
    #xa0f #xa10 #xa13 #xa28 #xa2a #xa30 #xa32 #xa33 #xa35 #xa36 #xa38 #xa39 #xa3e #xa40 #xa59
    #xa5c #xa5e #xa5e #xa66 #xa6f #xa72 #xa74 #xa76 #xa76 #xa83 #xa83 #xa85 #xa8d #xa8f #xa91
    #xa93 #xaa8 #xaaa #xab0 #xab2 #xab3 #xab5 #xab9 #xabd #xac0 #xac9 #xac9 #xacb #xacc #xad0
    #xad0 #xae0 #xae1 #xae6 #xaf1 #xaf9 #xaf9 #xb02 #xb03 #xb05 #xb0c #xb0f #xb10 #xb13 #xb28
    #xb2a #xb30 #xb32 #xb33 #xb35 #xb39 #xb3d #xb3d #xb40 #xb40 #xb47 #xb48 #xb4b #xb4c #xb5c
    #xb5d #xb5f #xb61 #xb66 #xb77 #xb83 #xb83 #xb85 #xb8a #xb8e #xb90 #xb92 #xb95 #xb99 #xb9a
    #xb9c #xb9c #xb9e #xb9f #xba3 #xba4 #xba8 #xbaa #xbae #xbb9 #xbbf #xbbf #xbc1 #xbc2 #xbc6
    #xbc8 #xbca #xbcc #xbd0 #xbd0 #xbe6 #xbfa #xc01 #xc03 #xc05 #xc0c #xc0e #xc10 #xc12 #xc28
    #xc2a #xc39 #xc3d #xc3d #xc41 #xc44 #xc58 #xc5a #xc5c #xc5d #xc60 #xc61 #xc66 #xc6f #xc77
    #xc80 #xc82 #xc8c #xc8e #xc90 #xc92 #xca8 #xcaa #xcb3 #xcb5 #xcb9 #xcbd #xcbe #xcc1 #xcc1
    #xcc3 #xcc4 #xcdc #xcde #xce0 #xce1 #xce6 #xcef #xcf1 #xcf3 #xd02 #xd0c #xd0e #xd10 #xd12
    #xd3a #xd3d #xd3d #xd3f #xd40 #xd46 #xd48 #xd4a #xd4c #xd4e #xd4f #xd54 #xd56 #xd58 #xd61
    #xd66 #xd7f #xd82 #xd83 #xd85 #xd96 #xd9a #xdb1 #xdb3 #xdbb #xdbd #xdbd #xdc0 #xdc6 #xdd0
    #xdd1 #xdd8 #xdde #xde6 #xdef #xdf2 #xdf4 #xe01 #xe30 #xe32 #xe33 #xe3f #xe46 #xe4f #xe5b
    #xe81 #xe82 #xe84 #xe84 #xe86 #xe8a #xe8c #xea3 #xea5 #xea5 #xea7 #xeb0 #xeb2 #xeb3 #xebd
    #xebd #xec0 #xec4 #xec6 #xec6 #xed0 #xed9 #xedc #xedf #xf00 #xf17 #xf1a #xf34 #xf36 #xf36
    #xf38 #xf38 #xf3a #xf47 #xf49 #xf6c #xf7f #xf7f #xf85 #xf85 #xf88 #xf8c #xfbe #xfc5 #xfc7
    #xfcc #xfce #xfda #x1000 #x102c #x1031 #x1031 #x1038 #x1038 #x103b #x103c #x103f #x1057 #x105a
    #x105d #x1061 #x1070 #x1075 #x1081 #x1083 #x1084 #x1087 #x108c #x108e #x109c #x109e #x10c5
    #x10c7 #x10c7 #x10cd #x10cd #x10d0 #x1248 #x124a #x124d #x1250 #x1256 #x1258 #x1258 #x125a
    #x125d #x1260 #x1288 #x128a #x128d #x1290 #x12b0 #x12b2 #x12b5 #x12b8 #x12be #x12c0 #x12c0
    #x12c2 #x12c5 #x12c8 #x12d6 #x12d8 #x1310 #x1312 #x1315 #x1318 #x135a #x1360 #x137c #x1380
    #x1399 #x13a0 #x13f5 #x13f8 #x13fd #x1400 #x169c #x16a0 #x16f8 #x1700 #x1711 #x171f #x1731
    #x1735 #x1736 #x1740 #x1751 #x1760 #x176c #x176e #x1770 #x1780 #x17b3 #x17b6 #x17b6 #x17be
    #x17c5 #x17c7 #x17c8 #x17d4 #x17dc #x17e0 #x17e9 #x17f0 #x17f9 #x1800 #x180a #x1810 #x1819
    #x1820 #x1878 #x1880 #x1884 #x1887 #x18a8 #x18aa #x18aa #x18b0 #x18f5 #x1900 #x191e #x1923
    #x1926 #x1929 #x192b #x1930 #x1931 #x1933 #x1938 #x1940 #x1940 #x1944 #x196d #x1970 #x1974
    #x1980 #x19ab #x19b0 #x19c9 #x19d0 #x19da #x19de #x1a16 #x1a19 #x1a1a #x1a1e #x1a55 #x1a57
    #x1a57 #x1a61 #x1a61 #x1a63 #x1a64 #x1a6d #x1a72 #x1a80 #x1a89 #x1a90 #x1a99 #x1aa0 #x1aad
    #x1b04 #x1b33 #x1b3e #x1b41 #x1b45 #x1b4c #x1b4e #x1b6a #x1b74 #x1b7f #x1b82 #x1ba1 #x1ba6
    #x1ba7 #x1bae #x1be5 #x1be7 #x1be7 #x1bea #x1bec #x1bee #x1bee #x1bfc #x1c2b #x1c34 #x1c35
    #x1c3b #x1c49 #x1c4d #x1c8a #x1c90 #x1cba #x1cbd #x1cc7 #x1cd3 #x1cd3 #x1ce1 #x1ce1 #x1ce9
    #x1cec #x1cee #x1cf3 #x1cf5 #x1cf7 #x1cfa #x1cfa #x1d00 #x1dbf #x1e00 #x1f15 #x1f18 #x1f1d
    #x1f20 #x1f45 #x1f48 #x1f4d #x1f50 #x1f57 #x1f59 #x1f59 #x1f5b #x1f5b #x1f5d #x1f5d #x1f5f
    #x1f7d #x1f80 #x1fb4 #x1fb6 #x1fc4 #x1fc6 #x1fd3 #x1fd6 #x1fdb #x1fdd #x1fef #x1ff2 #x1ff4
    #x1ff6 #x1ffe #x2000 #x200a #x2010 #x2027 #x202f #x205f #x2070 #x2071 #x2074 #x208e #x2090
    #x209c #x20a0 #x20c1 #x2100 #x218b #x2190 #x2429 #x2440 #x244a #x2460 #x2b73 #x2b76 #x2cee
    #x2cf2 #x2cf3 #x2cf9 #x2d25 #x2d27 #x2d27 #x2d2d #x2d2d #x2d30 #x2d67 #x2d6f #x2d70 #x2d80
    #x2d96 #x2da0 #x2da6 #x2da8 #x2dae #x2db0 #x2db6 #x2db8 #x2dbe #x2dc0 #x2dc6 #x2dc8 #x2dce
    #x2dd0 #x2dd6 #x2dd8 #x2dde #x2e00 #x2e5d #x2e80 #x2e99 #x2e9b #x2ef3 #x2f00 #x2fd5 #x2ff0
    #x3029 #x3030 #x303f #x3041 #x3096 #x309b #x30ff #x3105 #x312f #x3131 #x318e #x3190 #x31e5
    #x31ef #x321e #x3220 #xa48c #xa490 #xa4c6 #xa4d0 #xa62b #xa640 #xa66e #xa673 #xa673 #xa67e
    #xa69d #xa6a0 #xa6ef #xa6f2 #xa6f7 #xa700 #xa7dc #xa7f1 #xa801 #xa803 #xa805 #xa807 #xa80a
    #xa80c #xa824 #xa827 #xa82b #xa830 #xa839 #xa840 #xa877 #xa880 #xa8c3 #xa8ce #xa8d9 #xa8f2
    #xa8fe #xa900 #xa925 #xa92e #xa946 #xa952 #xa952 #xa95f #xa97c #xa983 #xa9b2 #xa9b4 #xa9b5
    #xa9ba #xa9bb #xa9be #xa9bf #xa9c1 #xa9cd #xa9cf #xa9d9 #xa9de #xa9e4 #xa9e6 #xa9fe #xaa00
    #xaa28 #xaa2f #xaa30 #xaa33 #xaa34 #xaa40 #xaa42 #xaa44 #xaa4b #xaa4d #xaa4d #xaa50 #xaa59
    #xaa5c #xaa7b #xaa7d #xaaaf #xaab1 #xaab1 #xaab5 #xaab6 #xaab9 #xaabd #xaac0 #xaac0 #xaac2
    #xaac2 #xaadb #xaaeb #xaaee #xaaf5 #xab01 #xab06 #xab09 #xab0e #xab11 #xab16 #xab20 #xab26
    #xab28 #xab2e #xab30 #xab6b #xab70 #xabe4 #xabe6 #xabe7 #xabe9 #xabec #xabf0 #xabf9 #xac00
    #xd7a3 #xd7b0 #xd7c6 #xd7cb #xd7fb #xf900 #xfa6d #xfa70 #xfad9 #xfb00 #xfb06 #xfb13 #xfb17
    #xfb1d #xfb1d #xfb1f #xfb36 #xfb38 #xfb3c #xfb3e #xfb3e #xfb40 #xfb41 #xfb43 #xfb44 #xfb46
    #xfdcf #xfdf0 #xfdff #xfe10 #xfe19 #xfe30 #xfe52 #xfe54 #xfe66 #xfe68 #xfe6b #xfe70 #xfe74
    #xfe76 #xfefc #xff01 #xff9d #xffa0 #xffbe #xffc2 #xffc7 #xffca #xffcf #xffd2 #xffd7 #xffda
    #xffdc #xffe0 #xffe6 #xffe8 #xffee #xfffc #xfffd #x10000 #x1000b #x1000d #x10026 #x10028
    #x1003a #x1003c #x1003d #x1003f #x1004d #x10050 #x1005d #x10080 #x100fa #x10100 #x10102
    #x10107 #x10133 #x10137 #x1018e #x10190 #x1019c #x101a0 #x101a0 #x101d0 #x101fc #x10280
    #x1029c #x102a0 #x102d0 #x102e1 #x102fb #x10300 #x10323 #x1032d #x1034a #x10350 #x10375
    #x10380 #x1039d #x1039f #x103c3 #x103c8 #x103d5 #x10400 #x1049d #x104a0 #x104a9 #x104b0
    #x104d3 #x104d8 #x104fb #x10500 #x10527 #x10530 #x10563 #x1056f #x1057a #x1057c #x1058a
    #x1058c #x10592 #x10594 #x10595 #x10597 #x105a1 #x105a3 #x105b1 #x105b3 #x105b9 #x105bb
    #x105bc #x105c0 #x105f3 #x10600 #x10736 #x10740 #x10755 #x10760 #x10767 #x10780 #x10785
    #x10787 #x107b0 #x107b2 #x107ba #x10800 #x10805 #x10808 #x10808 #x1080a #x10835 #x10837
    #x10838 #x1083c #x1083c #x1083f #x10855 #x10857 #x1089e #x108a7 #x108af #x108e0 #x108f2
    #x108f4 #x108f5 #x108fb #x1091b #x1091f #x10939 #x1093f #x10959 #x10980 #x109b7 #x109bc
    #x109cf #x109d2 #x10a00 #x10a10 #x10a13 #x10a15 #x10a17 #x10a19 #x10a35 #x10a40 #x10a48
    #x10a50 #x10a58 #x10a60 #x10a9f #x10ac0 #x10ae4 #x10aeb #x10af6 #x10b00 #x10b35 #x10b39
    #x10b55 #x10b58 #x10b72 #x10b78 #x10b91 #x10b99 #x10b9c #x10ba9 #x10baf #x10c00 #x10c48
    #x10c80 #x10cb2 #x10cc0 #x10cf2 #x10cfa #x10d23 #x10d30 #x10d39 #x10d40 #x10d65 #x10d6e
    #x10d85 #x10d8e #x10d8f #x10e60 #x10e7e #x10e80 #x10ea9 #x10ead #x10ead #x10eb0 #x10eb1
    #x10ec2 #x10ec7 #x10ed0 #x10ed8 #x10f00 #x10f27 #x10f30 #x10f45 #x10f51 #x10f59 #x10f70
    #x10f81 #x10f86 #x10f89 #x10fb0 #x10fcb #x10fe0 #x10ff6 #x11000 #x11000 #x11002 #x11037
    #x11047 #x1104d #x11052 #x1106f #x11071 #x11072 #x11075 #x11075 #x11082 #x110b2 #x110b7
    #x110b8 #x110bb #x110bc #x110be #x110c1 #x110d0 #x110e8 #x110f0 #x110f9 #x11103 #x11126
    #x1112c #x1112c #x11136 #x11147 #x11150 #x11172 #x11174 #x11176 #x11182 #x111b5 #x111bf
    #x111bf #x111c1 #x111c8 #x111cd #x111ce #x111d0 #x111df #x111e1 #x111f4 #x11200 #x11211
    #x11213 #x1122e #x11232 #x11233 #x11238 #x1123d #x1123f #x11240 #x11280 #x11286 #x11288
    #x11288 #x1128a #x1128d #x1128f #x1129d #x1129f #x112a9 #x112b0 #x112de #x112e0 #x112e2
    #x112f0 #x112f9 #x11302 #x11303 #x11305 #x1130c #x1130f #x11310 #x11313 #x11328 #x1132a
    #x11330 #x11332 #x11333 #x11335 #x11339 #x1133d #x1133d #x1133f #x1133f #x11341 #x11344
    #x11347 #x11348 #x1134b #x1134c #x11350 #x11350 #x1135d #x11363 #x11380 #x11389 #x1138b
    #x1138b #x1138e #x1138e #x11390 #x113b5 #x113b7 #x113b7 #x113b9 #x113ba #x113ca #x113ca
    #x113cc #x113cd #x113d1 #x113d1 #x113d3 #x113d5 #x113d7 #x113d8 #x11400 #x11437 #x11440
    #x11441 #x11445 #x11445 #x11447 #x1145b #x1145d #x1145d #x1145f #x11461 #x11480 #x114af
    #x114b1 #x114b2 #x114b9 #x114b9 #x114bb #x114bc #x114be #x114be #x114c1 #x114c1 #x114c4
    #x114c7 #x114d0 #x114d9 #x11580 #x115ae #x115b0 #x115b1 #x115b8 #x115bb #x115be #x115be
    #x115c1 #x115db #x11600 #x11632 #x1163b #x1163c #x1163e #x1163e #x11641 #x11644 #x11650
    #x11659 #x11660 #x1166c #x11680 #x116aa #x116ac #x116ac #x116ae #x116af #x116b8 #x116b9
    #x116c0 #x116c9 #x116d0 #x116e3 #x11700 #x1171a #x1171e #x1171e #x11720 #x11721 #x11726
    #x11726 #x11730 #x11746 #x11800 #x1182e #x11838 #x11838 #x1183b #x1183b #x118a0 #x118f2
    #x118ff #x11906 #x11909 #x11909 #x1190c #x11913 #x11915 #x11916 #x11918 #x1192f #x11931
    #x11935 #x11937 #x11938 #x1193f #x11942 #x11944 #x11946 #x11950 #x11959 #x119a0 #x119a7
    #x119aa #x119d3 #x119dc #x119df #x119e1 #x119e4 #x11a00 #x11a00 #x11a0b #x11a32 #x11a39
    #x11a3a #x11a3f #x11a46 #x11a50 #x11a50 #x11a57 #x11a58 #x11a5c #x11a89 #x11a97 #x11a97
    #x11a9a #x11aa2 #x11ab0 #x11af8 #x11b00 #x11b09 #x11b61 #x11b61 #x11b65 #x11b65 #x11b67
    #x11b67 #x11bc0 #x11be1 #x11bf0 #x11bf9 #x11c00 #x11c08 #x11c0a #x11c2f #x11c3e #x11c3e
    #x11c40 #x11c45 #x11c50 #x11c6c #x11c70 #x11c8f #x11ca9 #x11ca9 #x11cb1 #x11cb1 #x11cb4
    #x11cb4 #x11d00 #x11d06 #x11d08 #x11d09 #x11d0b #x11d30 #x11d46 #x11d46 #x11d50 #x11d59
    #x11d60 #x11d65 #x11d67 #x11d68 #x11d6a #x11d8e #x11d93 #x11d94 #x11d96 #x11d96 #x11d98
    #x11d98 #x11da0 #x11da9 #x11db0 #x11ddb #x11de0 #x11de9 #x11ee0 #x11ef2 #x11ef5 #x11ef8
    #x11f02 #x11f10 #x11f12 #x11f35 #x11f3e #x11f3f #x11f43 #x11f59 #x11fb0 #x11fb0 #x11fc0
    #x11ff1 #x11fff #x12399 #x12400 #x1246e #x12470 #x12474 #x12480 #x12543 #x12f90 #x12ff2
    #x13000 #x1342f #x13441 #x13446 #x13460 #x143fa #x14400 #x14646 #x16100 #x1611d #x1612a
    #x1612c #x16130 #x16139 #x16800 #x16a38 #x16a40 #x16a5e #x16a60 #x16a69 #x16a6e #x16abe
    #x16ac0 #x16ac9 #x16ad0 #x16aed #x16af5 #x16af5 #x16b00 #x16b2f #x16b37 #x16b45 #x16b50
    #x16b59 #x16b5b #x16b61 #x16b63 #x16b77 #x16b7d #x16b8f #x16d40 #x16d79 #x16e40 #x16e9a
    #x16ea0 #x16eb8 #x16ebb #x16ed3 #x16f00 #x16f4a #x16f50 #x16f87 #x16f93 #x16f9f #x16fe0
    #x16fe3 #x16ff2 #x16ff6 #x17000 #x18cd5 #x18cff #x18d1e #x18d80 #x18df2 #x1aff0 #x1aff3
    #x1aff5 #x1affb #x1affd #x1affe #x1b000 #x1b122 #x1b132 #x1b132 #x1b150 #x1b152 #x1b155
    #x1b155 #x1b164 #x1b167 #x1b170 #x1b2fb #x1bc00 #x1bc6a #x1bc70 #x1bc7c #x1bc80 #x1bc88
    #x1bc90 #x1bc99 #x1bc9c #x1bc9c #x1bc9f #x1bc9f #x1cc00 #x1ccfc #x1cd00 #x1ceb3 #x1ceba
    #x1ced0 #x1cee0 #x1cef0 #x1cf50 #x1cfc3 #x1d000 #x1d0f5 #x1d100 #x1d126 #x1d129 #x1d164
    #x1d16a #x1d16c #x1d183 #x1d184 #x1d18c #x1d1a9 #x1d1ae #x1d1ea #x1d200 #x1d241 #x1d245
    #x1d245 #x1d2c0 #x1d2d3 #x1d2e0 #x1d2f3 #x1d300 #x1d356 #x1d360 #x1d378 #x1d400 #x1d454
    #x1d456 #x1d49c #x1d49e #x1d49f #x1d4a2 #x1d4a2 #x1d4a5 #x1d4a6 #x1d4a9 #x1d4ac #x1d4ae
    #x1d4b9 #x1d4bb #x1d4bb #x1d4bd #x1d4c3 #x1d4c5 #x1d505 #x1d507 #x1d50a #x1d50d #x1d514
    #x1d516 #x1d51c #x1d51e #x1d539 #x1d53b #x1d53e #x1d540 #x1d544 #x1d546 #x1d546 #x1d54a
    #x1d550 #x1d552 #x1d6a5 #x1d6a8 #x1d7cb #x1d7ce #x1d9ff #x1da37 #x1da3a #x1da6d #x1da74
    #x1da76 #x1da83 #x1da85 #x1da8b #x1df00 #x1df1e #x1df25 #x1df2a #x1e030 #x1e06d #x1e100
    #x1e12c #x1e137 #x1e13d #x1e140 #x1e149 #x1e14e #x1e14f #x1e290 #x1e2ad #x1e2c0 #x1e2eb
    #x1e2f0 #x1e2f9 #x1e2ff #x1e2ff #x1e4d0 #x1e4eb #x1e4f0 #x1e4f9 #x1e5d0 #x1e5ed #x1e5f0
    #x1e5fa #x1e5ff #x1e5ff #x1e6c0 #x1e6de #x1e6e0 #x1e6e2 #x1e6e4 #x1e6e5 #x1e6e7 #x1e6ed
    #x1e6f0 #x1e6f4 #x1e6fe #x1e6ff #x1e7e0 #x1e7e6 #x1e7e8 #x1e7eb #x1e7ed #x1e7ee #x1e7f0
    #x1e7fe #x1e800 #x1e8c4 #x1e8c7 #x1e8cf #x1e900 #x1e943 #x1e94b #x1e94b #x1e950 #x1e959
    #x1e95e #x1e95f #x1ec71 #x1ecb4 #x1ed01 #x1ed3d #x1ee00 #x1ee03 #x1ee05 #x1ee1f #x1ee21
    #x1ee22 #x1ee24 #x1ee24 #x1ee27 #x1ee27 #x1ee29 #x1ee32 #x1ee34 #x1ee37 #x1ee39 #x1ee39
    #x1ee3b #x1ee3b #x1ee42 #x1ee42 #x1ee47 #x1ee47 #x1ee49 #x1ee49 #x1ee4b #x1ee4b #x1ee4d
    #x1ee4f #x1ee51 #x1ee52 #x1ee54 #x1ee54 #x1ee57 #x1ee57 #x1ee59 #x1ee59 #x1ee5b #x1ee5b
    #x1ee5d #x1ee5d #x1ee5f #x1ee5f #x1ee61 #x1ee62 #x1ee64 #x1ee64 #x1ee67 #x1ee6a #x1ee6c
    #x1ee72 #x1ee74 #x1ee77 #x1ee79 #x1ee7c #x1ee7e #x1ee7e #x1ee80 #x1ee89 #x1ee8b #x1ee9b
    #x1eea1 #x1eea3 #x1eea5 #x1eea9 #x1eeab #x1eebb #x1eef0 #x1eef1 #x1f000 #x1f02b #x1f030
    #x1f093 #x1f0a0 #x1f0ae #x1f0b1 #x1f0bf #x1f0c1 #x1f0cf #x1f0d1 #x1f0f5 #x1f100 #x1f1ad
    #x1f1e6 #x1f202 #x1f210 #x1f23b #x1f240 #x1f248 #x1f250 #x1f251 #x1f260 #x1f265 #x1f300
    #x1f6d8 #x1f6dc #x1f6ec #x1f6f0 #x1f6fc #x1f700 #x1f7d9 #x1f7e0 #x1f7eb #x1f7f0 #x1f7f0
    #x1f800 #x1f80b #x1f810 #x1f847 #x1f850 #x1f859 #x1f860 #x1f887 #x1f890 #x1f8ad #x1f8b0
    #x1f8bb #x1f8c0 #x1f8c1 #x1f8d0 #x1f8d8 #x1f900 #x1fa57 #x1fa60 #x1fa6d #x1fa70 #x1fa7c
    #x1fa80 #x1fa8a #x1fa8e #x1fac6 #x1fac8 #x1fac8 #x1facd #x1fadc #x1fadf #x1faea #x1faef
    #x1faf8 #x1fb00 #x1fb92 #x1fb94 #x1fbfa #x20000 #x2a6df #x2a700 #x2b81d #x2b820 #x2cead
    #x2ceb0 #x2ebe0 #x2ebf0 #x2ee5d #x2f800 #x2fa1d #x30000 #x3134a #x31350 #x33479))
    (Grapheme_Extend .
     #(
    #x300 #x36f #x483 #x489 #x591 #x5bd #x5bf #x5bf #x5c1 #x5c2 #x5c4 #x5c5 #x5c7 #x5c7 #x610
    #x61a #x64b #x65f #x670 #x670 #x6d6 #x6dc #x6df #x6e4 #x6e7 #x6e8 #x6ea #x6ed #x711 #x711
    #x730 #x74a #x7a6 #x7b0 #x7eb #x7f3 #x7fd #x7fd #x816 #x819 #x81b #x823 #x825 #x827 #x829
    #x82d #x859 #x85b #x897 #x89f #x8ca #x8e1 #x8e3 #x902 #x93a #x93a #x93c #x93c #x941 #x948
    #x94d #x94d #x951 #x957 #x962 #x963 #x981 #x981 #x9bc #x9bc #x9be #x9be #x9c1 #x9c4 #x9cd
    #x9cd #x9d7 #x9d7 #x9e2 #x9e3 #x9fe #x9fe #xa01 #xa02 #xa3c #xa3c #xa41 #xa42 #xa47 #xa48
    #xa4b #xa4d #xa51 #xa51 #xa70 #xa71 #xa75 #xa75 #xa81 #xa82 #xabc #xabc #xac1 #xac5 #xac7
    #xac8 #xacd #xacd #xae2 #xae3 #xafa #xaff #xb01 #xb01 #xb3c #xb3c #xb3e #xb3f #xb41 #xb44
    #xb4d #xb4d #xb55 #xb57 #xb62 #xb63 #xb82 #xb82 #xbbe #xbbe #xbc0 #xbc0 #xbcd #xbcd #xbd7
    #xbd7 #xc00 #xc00 #xc04 #xc04 #xc3c #xc3c #xc3e #xc40 #xc46 #xc48 #xc4a #xc4d #xc55 #xc56
    #xc62 #xc63 #xc81 #xc81 #xcbc #xcbc #xcbf #xcc0 #xcc2 #xcc2 #xcc6 #xcc8 #xcca #xccd #xcd5
    #xcd6 #xce2 #xce3 #xd00 #xd01 #xd3b #xd3c #xd3e #xd3e #xd41 #xd44 #xd4d #xd4d #xd57 #xd57
    #xd62 #xd63 #xd81 #xd81 #xdca #xdca #xdcf #xdcf #xdd2 #xdd4 #xdd6 #xdd6 #xddf #xddf #xe31
    #xe31 #xe34 #xe3a #xe47 #xe4e #xeb1 #xeb1 #xeb4 #xebc #xec8 #xece #xf18 #xf19 #xf35 #xf35
    #xf37 #xf37 #xf39 #xf39 #xf71 #xf7e #xf80 #xf84 #xf86 #xf87 #xf8d #xf97 #xf99 #xfbc #xfc6
    #xfc6 #x102d #x1030 #x1032 #x1037 #x1039 #x103a #x103d #x103e #x1058 #x1059 #x105e #x1060
    #x1071 #x1074 #x1082 #x1082 #x1085 #x1086 #x108d #x108d #x109d #x109d #x135d #x135f #x1712
    #x1715 #x1732 #x1734 #x1752 #x1753 #x1772 #x1773 #x17b4 #x17b5 #x17b7 #x17bd #x17c6 #x17c6
    #x17c9 #x17d3 #x17dd #x17dd #x180b #x180d #x180f #x180f #x1885 #x1886 #x18a9 #x18a9 #x1920
    #x1922 #x1927 #x1928 #x1932 #x1932 #x1939 #x193b #x1a17 #x1a18 #x1a1b #x1a1b #x1a56 #x1a56
    #x1a58 #x1a5e #x1a60 #x1a60 #x1a62 #x1a62 #x1a65 #x1a6c #x1a73 #x1a7c #x1a7f #x1a7f #x1ab0
    #x1add #x1ae0 #x1aeb #x1b00 #x1b03 #x1b34 #x1b3d #x1b42 #x1b44 #x1b6b #x1b73 #x1b80 #x1b81
    #x1ba2 #x1ba5 #x1ba8 #x1bad #x1be6 #x1be6 #x1be8 #x1be9 #x1bed #x1bed #x1bef #x1bf3 #x1c2c
    #x1c33 #x1c36 #x1c37 #x1cd0 #x1cd2 #x1cd4 #x1ce0 #x1ce2 #x1ce8 #x1ced #x1ced #x1cf4 #x1cf4
    #x1cf8 #x1cf9 #x1dc0 #x1dff #x200c #x200c #x20d0 #x20f0 #x2cef #x2cf1 #x2d7f #x2d7f #x2de0
    #x2dff #x302a #x302f #x3099 #x309a #xa66f #xa672 #xa674 #xa67d #xa69e #xa69f #xa6f0 #xa6f1
    #xa802 #xa802 #xa806 #xa806 #xa80b #xa80b #xa825 #xa826 #xa82c #xa82c #xa8c4 #xa8c5 #xa8e0
    #xa8f1 #xa8ff #xa8ff #xa926 #xa92d #xa947 #xa951 #xa953 #xa953 #xa980 #xa982 #xa9b3 #xa9b3
    #xa9b6 #xa9b9 #xa9bc #xa9bd #xa9c0 #xa9c0 #xa9e5 #xa9e5 #xaa29 #xaa2e #xaa31 #xaa32 #xaa35
    #xaa36 #xaa43 #xaa43 #xaa4c #xaa4c #xaa7c #xaa7c #xaab0 #xaab0 #xaab2 #xaab4 #xaab7 #xaab8
    #xaabe #xaabf #xaac1 #xaac1 #xaaec #xaaed #xaaf6 #xaaf6 #xabe5 #xabe5 #xabe8 #xabe8 #xabed
    #xabed #xfb1e #xfb1e #xfe00 #xfe0f #xfe20 #xfe2f #xff9e #xff9f #x101fd #x101fd #x102e0 #x102e0
    #x10376 #x1037a #x10a01 #x10a03 #x10a05 #x10a06 #x10a0c #x10a0f #x10a38 #x10a3a #x10a3f
    #x10a3f #x10ae5 #x10ae6 #x10d24 #x10d27 #x10d69 #x10d6d #x10eab #x10eac #x10efa #x10eff
    #x10f46 #x10f50 #x10f82 #x10f85 #x11001 #x11001 #x11038 #x11046 #x11070 #x11070 #x11073
    #x11074 #x1107f #x11081 #x110b3 #x110b6 #x110b9 #x110ba #x110c2 #x110c2 #x11100 #x11102
    #x11127 #x1112b #x1112d #x11134 #x11173 #x11173 #x11180 #x11181 #x111b6 #x111be #x111c0
    #x111c0 #x111c9 #x111cc #x111cf #x111cf #x1122f #x11231 #x11234 #x11237 #x1123e #x1123e
    #x11241 #x11241 #x112df #x112df #x112e3 #x112ea #x11300 #x11301 #x1133b #x1133c #x1133e
    #x1133e #x11340 #x11340 #x1134d #x1134d #x11357 #x11357 #x11366 #x1136c #x11370 #x11374
    #x113b8 #x113b8 #x113bb #x113c0 #x113c2 #x113c2 #x113c5 #x113c5 #x113c7 #x113c9 #x113ce
    #x113d0 #x113d2 #x113d2 #x113e1 #x113e2 #x11438 #x1143f #x11442 #x11444 #x11446 #x11446
    #x1145e #x1145e #x114b0 #x114b0 #x114b3 #x114b8 #x114ba #x114ba #x114bd #x114bd #x114bf
    #x114c0 #x114c2 #x114c3 #x115af #x115af #x115b2 #x115b5 #x115bc #x115bd #x115bf #x115c0
    #x115dc #x115dd #x11633 #x1163a #x1163d #x1163d #x1163f #x11640 #x116ab #x116ab #x116ad
    #x116ad #x116b0 #x116b7 #x1171d #x1171d #x1171f #x1171f #x11722 #x11725 #x11727 #x1172b
    #x1182f #x11837 #x11839 #x1183a #x11930 #x11930 #x1193b #x1193e #x11943 #x11943 #x119d4
    #x119d7 #x119da #x119db #x119e0 #x119e0 #x11a01 #x11a0a #x11a33 #x11a38 #x11a3b #x11a3e
    #x11a47 #x11a47 #x11a51 #x11a56 #x11a59 #x11a5b #x11a8a #x11a96 #x11a98 #x11a99 #x11b60
    #x11b60 #x11b62 #x11b64 #x11b66 #x11b66 #x11c30 #x11c36 #x11c38 #x11c3d #x11c3f #x11c3f
    #x11c92 #x11ca7 #x11caa #x11cb0 #x11cb2 #x11cb3 #x11cb5 #x11cb6 #x11d31 #x11d36 #x11d3a
    #x11d3a #x11d3c #x11d3d #x11d3f #x11d45 #x11d47 #x11d47 #x11d90 #x11d91 #x11d95 #x11d95
    #x11d97 #x11d97 #x11ef3 #x11ef4 #x11f00 #x11f01 #x11f36 #x11f3a #x11f40 #x11f42 #x11f5a
    #x11f5a #x13440 #x13440 #x13447 #x13455 #x1611e #x16129 #x1612d #x1612f #x16af0 #x16af4
    #x16b30 #x16b36 #x16f4f #x16f4f #x16f8f #x16f92 #x16fe4 #x16fe4 #x16ff0 #x16ff1 #x1bc9d
    #x1bc9e #x1cf00 #x1cf2d #x1cf30 #x1cf46 #x1d165 #x1d169 #x1d16d #x1d172 #x1d17b #x1d182
    #x1d185 #x1d18b #x1d1aa #x1d1ad #x1d242 #x1d244 #x1da00 #x1da36 #x1da3b #x1da6c #x1da75
    #x1da75 #x1da84 #x1da84 #x1da9b #x1da9f #x1daa1 #x1daaf #x1e000 #x1e006 #x1e008 #x1e018
    #x1e01b #x1e021 #x1e023 #x1e024 #x1e026 #x1e02a #x1e08f #x1e08f #x1e130 #x1e136 #x1e2ae
    #x1e2ae #x1e2ec #x1e2ef #x1e4ec #x1e4ef #x1e5ee #x1e5ef #x1e6e3 #x1e6e3 #x1e6e6 #x1e6e6
    #x1e6ee #x1e6ef #x1e6f5 #x1e6f5 #x1e8d0 #x1e8d6 #x1e944 #x1e94a #xe0020 #xe007f #xe0100
    #xe01ef))
    (IDS_Binary_Operator .
     #(
    #x2ff0 #x2ff1 #x2ff4 #x2ffd #x31ef #x31ef))
    (IDS_Trinary_Operator .
     #(
    #x2ff2 #x2ff3))
    (Noncharacter_Code_Point .
     #(
    #xfdd0 #xfdef #xfffe #xffff #x1fffe #x1ffff #x2fffe #x2ffff #x3fffe #x3ffff #x4fffe #x4ffff
    #x5fffe #x5ffff #x6fffe #x6ffff #x7fffe #x7ffff #x8fffe #x8ffff #x9fffe #x9ffff #xafffe
    #xaffff #xbfffe #xbffff #xcfffe #xcffff #xdfffe #xdffff #xefffe #xeffff #xffffe #xfffff
    #x10fffe #x10ffff))
    (Pattern_Syntax .
     #(
    #x21 #x2f #x3a #x40 #x5b #x5e #x60 #x60 #x7b #x7e #xa1 #xa7 #xa9 #xa9 #xab #xac #xae #xae #xb0
    #xb1 #xb6 #xb6 #xbb #xbb #xbf #xbf #xd7 #xd7 #xf7 #xf7 #x2010 #x2027 #x2030 #x203e #x2041
    #x2053 #x2055 #x205e #x2190 #x245f #x2500 #x2775 #x2794 #x2bff #x2e00 #x2e7f #x3001 #x3003
    #x3008 #x3020 #x3030 #x3030 #xfd3e #xfd3f #xfe45 #xfe46))
    (Pattern_White_Space .
     #(
    #x9 #xd #x20 #x20 #x85 #x85 #x200e #x200f #x2028 #x2029))
    (Radical .
     #(
    #x2e80 #x2e99 #x2e9b #x2ef3 #x2f00 #x2fd5))
    (Unified_Ideograph .
     #(
    #x3400 #x4dbf #x4e00 #x9fff #xfa0e #xfa0f #xfa11 #xfa11 #xfa13 #xfa14 #xfa1f #xfa1f #xfa21
    #xfa21 #xfa23 #xfa24 #xfa27 #xfa29 #x20000 #x2a6df #x2a700 #x2b81d #x2b820 #x2cead #x2ceb0
    #x2ebe0 #x2ebf0 #x2ee5d #x30000 #x3134a #x31350 #x33479))
    (XID_Start .
     #(
    #x41 #x5a #x61 #x7a #xaa #xaa #xb5 #xb5 #xba #xba #xc0 #xd6 #xd8 #xf6 #xf8 #x2c1 #x2c6 #x2d1
    #x2e0 #x2e4 #x2ec #x2ec #x2ee #x2ee #x370 #x374 #x376 #x377 #x37b #x37d #x37f #x37f #x386
    #x386 #x388 #x38a #x38c #x38c #x38e #x3a1 #x3a3 #x3f5 #x3f7 #x481 #x48a #x52f #x531 #x556
    #x559 #x559 #x560 #x588 #x5d0 #x5ea #x5ef #x5f2 #x620 #x64a #x66e #x66f #x671 #x6d3 #x6d5
    #x6d5 #x6e5 #x6e6 #x6ee #x6ef #x6fa #x6fc #x6ff #x6ff #x710 #x710 #x712 #x72f #x74d #x7a5
    #x7b1 #x7b1 #x7ca #x7ea #x7f4 #x7f5 #x7fa #x7fa #x800 #x815 #x81a #x81a #x824 #x824 #x828
    #x828 #x840 #x858 #x860 #x86a #x870 #x887 #x889 #x88f #x8a0 #x8c9 #x904 #x939 #x93d #x93d
    #x950 #x950 #x958 #x961 #x971 #x980 #x985 #x98c #x98f #x990 #x993 #x9a8 #x9aa #x9b0 #x9b2
    #x9b2 #x9b6 #x9b9 #x9bd #x9bd #x9ce #x9ce #x9dc #x9dd #x9df #x9e1 #x9f0 #x9f1 #x9fc #x9fc
    #xa05 #xa0a #xa0f #xa10 #xa13 #xa28 #xa2a #xa30 #xa32 #xa33 #xa35 #xa36 #xa38 #xa39 #xa59
    #xa5c #xa5e #xa5e #xa72 #xa74 #xa85 #xa8d #xa8f #xa91 #xa93 #xaa8 #xaaa #xab0 #xab2 #xab3
    #xab5 #xab9 #xabd #xabd #xad0 #xad0 #xae0 #xae1 #xaf9 #xaf9 #xb05 #xb0c #xb0f #xb10 #xb13
    #xb28 #xb2a #xb30 #xb32 #xb33 #xb35 #xb39 #xb3d #xb3d #xb5c #xb5d #xb5f #xb61 #xb71 #xb71
    #xb83 #xb83 #xb85 #xb8a #xb8e #xb90 #xb92 #xb95 #xb99 #xb9a #xb9c #xb9c #xb9e #xb9f #xba3
    #xba4 #xba8 #xbaa #xbae #xbb9 #xbd0 #xbd0 #xc05 #xc0c #xc0e #xc10 #xc12 #xc28 #xc2a #xc39
    #xc3d #xc3d #xc58 #xc5a #xc5c #xc5d #xc60 #xc61 #xc80 #xc80 #xc85 #xc8c #xc8e #xc90 #xc92
    #xca8 #xcaa #xcb3 #xcb5 #xcb9 #xcbd #xcbd #xcdc #xcde #xce0 #xce1 #xcf1 #xcf2 #xd04 #xd0c
    #xd0e #xd10 #xd12 #xd3a #xd3d #xd3d #xd4e #xd4e #xd54 #xd56 #xd5f #xd61 #xd7a #xd7f #xd85
    #xd96 #xd9a #xdb1 #xdb3 #xdbb #xdbd #xdbd #xdc0 #xdc6 #xe01 #xe30 #xe32 #xe32 #xe40 #xe46
    #xe81 #xe82 #xe84 #xe84 #xe86 #xe8a #xe8c #xea3 #xea5 #xea5 #xea7 #xeb0 #xeb2 #xeb2 #xebd
    #xebd #xec0 #xec4 #xec6 #xec6 #xedc #xedf #xf00 #xf00 #xf40 #xf47 #xf49 #xf6c #xf88 #xf8c
    #x1000 #x102a #x103f #x103f #x1050 #x1055 #x105a #x105d #x1061 #x1061 #x1065 #x1066 #x106e
    #x1070 #x1075 #x1081 #x108e #x108e #x10a0 #x10c5 #x10c7 #x10c7 #x10cd #x10cd #x10d0 #x10fa
    #x10fc #x1248 #x124a #x124d #x1250 #x1256 #x1258 #x1258 #x125a #x125d #x1260 #x1288 #x128a
    #x128d #x1290 #x12b0 #x12b2 #x12b5 #x12b8 #x12be #x12c0 #x12c0 #x12c2 #x12c5 #x12c8 #x12d6
    #x12d8 #x1310 #x1312 #x1315 #x1318 #x135a #x1380 #x138f #x13a0 #x13f5 #x13f8 #x13fd #x1401
    #x166c #x166f #x167f #x1681 #x169a #x16a0 #x16ea #x16ee #x16f8 #x1700 #x1711 #x171f #x1731
    #x1740 #x1751 #x1760 #x176c #x176e #x1770 #x1780 #x17b3 #x17d7 #x17d7 #x17dc #x17dc #x1820
    #x1878 #x1880 #x18a8 #x18aa #x18aa #x18b0 #x18f5 #x1900 #x191e #x1950 #x196d #x1970 #x1974
    #x1980 #x19ab #x19b0 #x19c9 #x1a00 #x1a16 #x1a20 #x1a54 #x1aa7 #x1aa7 #x1b05 #x1b33 #x1b45
    #x1b4c #x1b83 #x1ba0 #x1bae #x1baf #x1bba #x1be5 #x1c00 #x1c23 #x1c4d #x1c4f #x1c5a #x1c7d
    #x1c80 #x1c8a #x1c90 #x1cba #x1cbd #x1cbf #x1ce9 #x1cec #x1cee #x1cf3 #x1cf5 #x1cf6 #x1cfa
    #x1cfa #x1d00 #x1dbf #x1e00 #x1f15 #x1f18 #x1f1d #x1f20 #x1f45 #x1f48 #x1f4d #x1f50 #x1f57
    #x1f59 #x1f59 #x1f5b #x1f5b #x1f5d #x1f5d #x1f5f #x1f7d #x1f80 #x1fb4 #x1fb6 #x1fbc #x1fbe
    #x1fbe #x1fc2 #x1fc4 #x1fc6 #x1fcc #x1fd0 #x1fd3 #x1fd6 #x1fdb #x1fe0 #x1fec #x1ff2 #x1ff4
    #x1ff6 #x1ffc #x2071 #x2071 #x207f #x207f #x2090 #x209c #x2102 #x2102 #x2107 #x2107 #x210a
    #x2113 #x2115 #x2115 #x2118 #x211d #x2124 #x2124 #x2126 #x2126 #x2128 #x2128 #x212a #x2139
    #x213c #x213f #x2145 #x2149 #x214e #x214e #x2160 #x2188 #x2c00 #x2ce4 #x2ceb #x2cee #x2cf2
    #x2cf3 #x2d00 #x2d25 #x2d27 #x2d27 #x2d2d #x2d2d #x2d30 #x2d67 #x2d6f #x2d6f #x2d80 #x2d96
    #x2da0 #x2da6 #x2da8 #x2dae #x2db0 #x2db6 #x2db8 #x2dbe #x2dc0 #x2dc6 #x2dc8 #x2dce #x2dd0
    #x2dd6 #x2dd8 #x2dde #x3005 #x3007 #x3021 #x3029 #x3031 #x3035 #x3038 #x303c #x3041 #x3096
    #x309d #x309f #x30a1 #x30fa #x30fc #x30ff #x3105 #x312f #x3131 #x318e #x31a0 #x31bf #x31f0
    #x31ff #x3400 #x4dbf #x4e00 #xa48c #xa4d0 #xa4fd #xa500 #xa60c #xa610 #xa61f #xa62a #xa62b
    #xa640 #xa66e #xa67f #xa69d #xa6a0 #xa6ef #xa717 #xa71f #xa722 #xa788 #xa78b #xa7dc #xa7f1
    #xa801 #xa803 #xa805 #xa807 #xa80a #xa80c #xa822 #xa840 #xa873 #xa882 #xa8b3 #xa8f2 #xa8f7
    #xa8fb #xa8fb #xa8fd #xa8fe #xa90a #xa925 #xa930 #xa946 #xa960 #xa97c #xa984 #xa9b2 #xa9cf
    #xa9cf #xa9e0 #xa9e4 #xa9e6 #xa9ef #xa9fa #xa9fe #xaa00 #xaa28 #xaa40 #xaa42 #xaa44 #xaa4b
    #xaa60 #xaa76 #xaa7a #xaa7a #xaa7e #xaaaf #xaab1 #xaab1 #xaab5 #xaab6 #xaab9 #xaabd #xaac0
    #xaac0 #xaac2 #xaac2 #xaadb #xaadd #xaae0 #xaaea #xaaf2 #xaaf4 #xab01 #xab06 #xab09 #xab0e
    #xab11 #xab16 #xab20 #xab26 #xab28 #xab2e #xab30 #xab5a #xab5c #xab69 #xab70 #xabe2 #xac00
    #xd7a3 #xd7b0 #xd7c6 #xd7cb #xd7fb #xf900 #xfa6d #xfa70 #xfad9 #xfb00 #xfb06 #xfb13 #xfb17
    #xfb1d #xfb1d #xfb1f #xfb28 #xfb2a #xfb36 #xfb38 #xfb3c #xfb3e #xfb3e #xfb40 #xfb41 #xfb43
    #xfb44 #xfb46 #xfbb1 #xfbd3 #xfc5d #xfc64 #xfd3d #xfd50 #xfd8f #xfd92 #xfdc7 #xfdf0 #xfdf9
    #xfe71 #xfe71 #xfe73 #xfe73 #xfe77 #xfe77 #xfe79 #xfe79 #xfe7b #xfe7b #xfe7d #xfe7d #xfe7f
    #xfefc #xff21 #xff3a #xff41 #xff5a #xff66 #xff9d #xffa0 #xffbe #xffc2 #xffc7 #xffca #xffcf
    #xffd2 #xffd7 #xffda #xffdc #x10000 #x1000b #x1000d #x10026 #x10028 #x1003a #x1003c #x1003d
    #x1003f #x1004d #x10050 #x1005d #x10080 #x100fa #x10140 #x10174 #x10280 #x1029c #x102a0
    #x102d0 #x10300 #x1031f #x1032d #x1034a #x10350 #x10375 #x10380 #x1039d #x103a0 #x103c3
    #x103c8 #x103cf #x103d1 #x103d5 #x10400 #x1049d #x104b0 #x104d3 #x104d8 #x104fb #x10500
    #x10527 #x10530 #x10563 #x10570 #x1057a #x1057c #x1058a #x1058c #x10592 #x10594 #x10595
    #x10597 #x105a1 #x105a3 #x105b1 #x105b3 #x105b9 #x105bb #x105bc #x105c0 #x105f3 #x10600
    #x10736 #x10740 #x10755 #x10760 #x10767 #x10780 #x10785 #x10787 #x107b0 #x107b2 #x107ba
    #x10800 #x10805 #x10808 #x10808 #x1080a #x10835 #x10837 #x10838 #x1083c #x1083c #x1083f
    #x10855 #x10860 #x10876 #x10880 #x1089e #x108e0 #x108f2 #x108f4 #x108f5 #x10900 #x10915
    #x10920 #x10939 #x10940 #x10959 #x10980 #x109b7 #x109be #x109bf #x10a00 #x10a00 #x10a10
    #x10a13 #x10a15 #x10a17 #x10a19 #x10a35 #x10a60 #x10a7c #x10a80 #x10a9c #x10ac0 #x10ac7
    #x10ac9 #x10ae4 #x10b00 #x10b35 #x10b40 #x10b55 #x10b60 #x10b72 #x10b80 #x10b91 #x10c00
    #x10c48 #x10c80 #x10cb2 #x10cc0 #x10cf2 #x10d00 #x10d23 #x10d4a #x10d65 #x10d6f #x10d85
    #x10e80 #x10ea9 #x10eb0 #x10eb1 #x10ec2 #x10ec7 #x10f00 #x10f1c #x10f27 #x10f27 #x10f30
    #x10f45 #x10f70 #x10f81 #x10fb0 #x10fc4 #x10fe0 #x10ff6 #x11003 #x11037 #x11071 #x11072
    #x11075 #x11075 #x11083 #x110af #x110d0 #x110e8 #x11103 #x11126 #x11144 #x11144 #x11147
    #x11147 #x11150 #x11172 #x11176 #x11176 #x11183 #x111b2 #x111c1 #x111c4 #x111da #x111da
    #x111dc #x111dc #x11200 #x11211 #x11213 #x1122b #x1123f #x11240 #x11280 #x11286 #x11288
    #x11288 #x1128a #x1128d #x1128f #x1129d #x1129f #x112a8 #x112b0 #x112de #x11305 #x1130c
    #x1130f #x11310 #x11313 #x11328 #x1132a #x11330 #x11332 #x11333 #x11335 #x11339 #x1133d
    #x1133d #x11350 #x11350 #x1135d #x11361 #x11380 #x11389 #x1138b #x1138b #x1138e #x1138e
    #x11390 #x113b5 #x113b7 #x113b7 #x113d1 #x113d1 #x113d3 #x113d3 #x11400 #x11434 #x11447
    #x1144a #x1145f #x11461 #x11480 #x114af #x114c4 #x114c5 #x114c7 #x114c7 #x11580 #x115ae
    #x115d8 #x115db #x11600 #x1162f #x11644 #x11644 #x11680 #x116aa #x116b8 #x116b8 #x11700
    #x1171a #x11740 #x11746 #x11800 #x1182b #x118a0 #x118df #x118ff #x11906 #x11909 #x11909
    #x1190c #x11913 #x11915 #x11916 #x11918 #x1192f #x1193f #x1193f #x11941 #x11941 #x119a0
    #x119a7 #x119aa #x119d0 #x119e1 #x119e1 #x119e3 #x119e3 #x11a00 #x11a00 #x11a0b #x11a32
    #x11a3a #x11a3a #x11a50 #x11a50 #x11a5c #x11a89 #x11a9d #x11a9d #x11ab0 #x11af8 #x11bc0
    #x11be0 #x11c00 #x11c08 #x11c0a #x11c2e #x11c40 #x11c40 #x11c72 #x11c8f #x11d00 #x11d06
    #x11d08 #x11d09 #x11d0b #x11d30 #x11d46 #x11d46 #x11d60 #x11d65 #x11d67 #x11d68 #x11d6a
    #x11d89 #x11d98 #x11d98 #x11db0 #x11ddb #x11ee0 #x11ef2 #x11f02 #x11f02 #x11f04 #x11f10
    #x11f12 #x11f33 #x11fb0 #x11fb0 #x12000 #x12399 #x12400 #x1246e #x12480 #x12543 #x12f90
    #x12ff0 #x13000 #x1342f #x13441 #x13446 #x13460 #x143fa #x14400 #x14646 #x16100 #x1611d
    #x16800 #x16a38 #x16a40 #x16a5e #x16a70 #x16abe #x16ad0 #x16aed #x16b00 #x16b2f #x16b40
    #x16b43 #x16b63 #x16b77 #x16b7d #x16b8f #x16d40 #x16d6c #x16e40 #x16e7f #x16ea0 #x16eb8
    #x16ebb #x16ed3 #x16f00 #x16f4a #x16f50 #x16f50 #x16f93 #x16f9f #x16fe0 #x16fe1 #x16fe3
    #x16fe3 #x16ff2 #x16ff6 #x17000 #x18cd5 #x18cff #x18d1e #x18d80 #x18df2 #x1aff0 #x1aff3
    #x1aff5 #x1affb #x1affd #x1affe #x1b000 #x1b122 #x1b132 #x1b132 #x1b150 #x1b152 #x1b155
    #x1b155 #x1b164 #x1b167 #x1b170 #x1b2fb #x1bc00 #x1bc6a #x1bc70 #x1bc7c #x1bc80 #x1bc88
    #x1bc90 #x1bc99 #x1d400 #x1d454 #x1d456 #x1d49c #x1d49e #x1d49f #x1d4a2 #x1d4a2 #x1d4a5
    #x1d4a6 #x1d4a9 #x1d4ac #x1d4ae #x1d4b9 #x1d4bb #x1d4bb #x1d4bd #x1d4c3 #x1d4c5 #x1d505
    #x1d507 #x1d50a #x1d50d #x1d514 #x1d516 #x1d51c #x1d51e #x1d539 #x1d53b #x1d53e #x1d540
    #x1d544 #x1d546 #x1d546 #x1d54a #x1d550 #x1d552 #x1d6a5 #x1d6a8 #x1d6c0 #x1d6c2 #x1d6da
    #x1d6dc #x1d6fa #x1d6fc #x1d714 #x1d716 #x1d734 #x1d736 #x1d74e #x1d750 #x1d76e #x1d770
    #x1d788 #x1d78a #x1d7a8 #x1d7aa #x1d7c2 #x1d7c4 #x1d7cb #x1df00 #x1df1e #x1df25 #x1df2a
    #x1e030 #x1e06d #x1e100 #x1e12c #x1e137 #x1e13d #x1e14e #x1e14e #x1e290 #x1e2ad #x1e2c0
    #x1e2eb #x1e4d0 #x1e4eb #x1e5d0 #x1e5ed #x1e5f0 #x1e5f0 #x1e6c0 #x1e6de #x1e6e0 #x1e6e2
    #x1e6e4 #x1e6e5 #x1e6e7 #x1e6ed #x1e6f0 #x1e6f4 #x1e6fe #x1e6ff #x1e7e0 #x1e7e6 #x1e7e8
    #x1e7eb #x1e7ed #x1e7ee #x1e7f0 #x1e7fe #x1e800 #x1e8c4 #x1e900 #x1e943 #x1e94b #x1e94b
    #x1ee00 #x1ee03 #x1ee05 #x1ee1f #x1ee21 #x1ee22 #x1ee24 #x1ee24 #x1ee27 #x1ee27 #x1ee29
    #x1ee32 #x1ee34 #x1ee37 #x1ee39 #x1ee39 #x1ee3b #x1ee3b #x1ee42 #x1ee42 #x1ee47 #x1ee47
    #x1ee49 #x1ee49 #x1ee4b #x1ee4b #x1ee4d #x1ee4f #x1ee51 #x1ee52 #x1ee54 #x1ee54 #x1ee57
    #x1ee57 #x1ee59 #x1ee59 #x1ee5b #x1ee5b #x1ee5d #x1ee5d #x1ee5f #x1ee5f #x1ee61 #x1ee62
    #x1ee64 #x1ee64 #x1ee67 #x1ee6a #x1ee6c #x1ee72 #x1ee74 #x1ee77 #x1ee79 #x1ee7c #x1ee7e
    #x1ee7e #x1ee80 #x1ee89 #x1ee8b #x1ee9b #x1eea1 #x1eea3 #x1eea5 #x1eea9 #x1eeab #x1eebb
    #x20000 #x2a6df #x2a700 #x2b81d #x2b820 #x2cead #x2ceb0 #x2ebe0 #x2ebf0 #x2ee5d #x2f800
    #x2fa1d #x30000 #x3134a #x31350 #x33479))
    (XID_Continue .
     #(
    #x30 #x39 #x41 #x5a #x5f #x5f #x61 #x7a #xaa #xaa #xb5 #xb5 #xb7 #xb7 #xba #xba #xc0 #xd6 #xd8
    #xf6 #xf8 #x2c1 #x2c6 #x2d1 #x2e0 #x2e4 #x2ec #x2ec #x2ee #x2ee #x300 #x374 #x376 #x377 #x37b
    #x37d #x37f #x37f #x386 #x38a #x38c #x38c #x38e #x3a1 #x3a3 #x3f5 #x3f7 #x481 #x483 #x487
    #x48a #x52f #x531 #x556 #x559 #x559 #x560 #x588 #x591 #x5bd #x5bf #x5bf #x5c1 #x5c2 #x5c4
    #x5c5 #x5c7 #x5c7 #x5d0 #x5ea #x5ef #x5f2 #x610 #x61a #x620 #x669 #x66e #x6d3 #x6d5 #x6dc
    #x6df #x6e8 #x6ea #x6fc #x6ff #x6ff #x710 #x74a #x74d #x7b1 #x7c0 #x7f5 #x7fa #x7fa #x7fd
    #x7fd #x800 #x82d #x840 #x85b #x860 #x86a #x870 #x887 #x889 #x88f #x897 #x8e1 #x8e3 #x963
    #x966 #x96f #x971 #x983 #x985 #x98c #x98f #x990 #x993 #x9a8 #x9aa #x9b0 #x9b2 #x9b2 #x9b6
    #x9b9 #x9bc #x9c4 #x9c7 #x9c8 #x9cb #x9ce #x9d7 #x9d7 #x9dc #x9dd #x9df #x9e3 #x9e6 #x9f1
    #x9fc #x9fc #x9fe #x9fe #xa01 #xa03 #xa05 #xa0a #xa0f #xa10 #xa13 #xa28 #xa2a #xa30 #xa32
    #xa33 #xa35 #xa36 #xa38 #xa39 #xa3c #xa3c #xa3e #xa42 #xa47 #xa48 #xa4b #xa4d #xa51 #xa51
    #xa59 #xa5c #xa5e #xa5e #xa66 #xa75 #xa81 #xa83 #xa85 #xa8d #xa8f #xa91 #xa93 #xaa8 #xaaa
    #xab0 #xab2 #xab3 #xab5 #xab9 #xabc #xac5 #xac7 #xac9 #xacb #xacd #xad0 #xad0 #xae0 #xae3
    #xae6 #xaef #xaf9 #xaff #xb01 #xb03 #xb05 #xb0c #xb0f #xb10 #xb13 #xb28 #xb2a #xb30 #xb32
    #xb33 #xb35 #xb39 #xb3c #xb44 #xb47 #xb48 #xb4b #xb4d #xb55 #xb57 #xb5c #xb5d #xb5f #xb63
    #xb66 #xb6f #xb71 #xb71 #xb82 #xb83 #xb85 #xb8a #xb8e #xb90 #xb92 #xb95 #xb99 #xb9a #xb9c
    #xb9c #xb9e #xb9f #xba3 #xba4 #xba8 #xbaa #xbae #xbb9 #xbbe #xbc2 #xbc6 #xbc8 #xbca #xbcd
    #xbd0 #xbd0 #xbd7 #xbd7 #xbe6 #xbef #xc00 #xc0c #xc0e #xc10 #xc12 #xc28 #xc2a #xc39 #xc3c
    #xc44 #xc46 #xc48 #xc4a #xc4d #xc55 #xc56 #xc58 #xc5a #xc5c #xc5d #xc60 #xc63 #xc66 #xc6f
    #xc80 #xc83 #xc85 #xc8c #xc8e #xc90 #xc92 #xca8 #xcaa #xcb3 #xcb5 #xcb9 #xcbc #xcc4 #xcc6
    #xcc8 #xcca #xccd #xcd5 #xcd6 #xcdc #xcde #xce0 #xce3 #xce6 #xcef #xcf1 #xcf3 #xd00 #xd0c
    #xd0e #xd10 #xd12 #xd44 #xd46 #xd48 #xd4a #xd4e #xd54 #xd57 #xd5f #xd63 #xd66 #xd6f #xd7a
    #xd7f #xd81 #xd83 #xd85 #xd96 #xd9a #xdb1 #xdb3 #xdbb #xdbd #xdbd #xdc0 #xdc6 #xdca #xdca
    #xdcf #xdd4 #xdd6 #xdd6 #xdd8 #xddf #xde6 #xdef #xdf2 #xdf3 #xe01 #xe3a #xe40 #xe4e #xe50
    #xe59 #xe81 #xe82 #xe84 #xe84 #xe86 #xe8a #xe8c #xea3 #xea5 #xea5 #xea7 #xebd #xec0 #xec4
    #xec6 #xec6 #xec8 #xece #xed0 #xed9 #xedc #xedf #xf00 #xf00 #xf18 #xf19 #xf20 #xf29 #xf35
    #xf35 #xf37 #xf37 #xf39 #xf39 #xf3e #xf47 #xf49 #xf6c #xf71 #xf84 #xf86 #xf97 #xf99 #xfbc
    #xfc6 #xfc6 #x1000 #x1049 #x1050 #x109d #x10a0 #x10c5 #x10c7 #x10c7 #x10cd #x10cd #x10d0
    #x10fa #x10fc #x1248 #x124a #x124d #x1250 #x1256 #x1258 #x1258 #x125a #x125d #x1260 #x1288
    #x128a #x128d #x1290 #x12b0 #x12b2 #x12b5 #x12b8 #x12be #x12c0 #x12c0 #x12c2 #x12c5 #x12c8
    #x12d6 #x12d8 #x1310 #x1312 #x1315 #x1318 #x135a #x135d #x135f #x1369 #x1371 #x1380 #x138f
    #x13a0 #x13f5 #x13f8 #x13fd #x1401 #x166c #x166f #x167f #x1681 #x169a #x16a0 #x16ea #x16ee
    #x16f8 #x1700 #x1715 #x171f #x1734 #x1740 #x1753 #x1760 #x176c #x176e #x1770 #x1772 #x1773
    #x1780 #x17d3 #x17d7 #x17d7 #x17dc #x17dd #x17e0 #x17e9 #x180b #x180d #x180f #x1819 #x1820
    #x1878 #x1880 #x18aa #x18b0 #x18f5 #x1900 #x191e #x1920 #x192b #x1930 #x193b #x1946 #x196d
    #x1970 #x1974 #x1980 #x19ab #x19b0 #x19c9 #x19d0 #x19da #x1a00 #x1a1b #x1a20 #x1a5e #x1a60
    #x1a7c #x1a7f #x1a89 #x1a90 #x1a99 #x1aa7 #x1aa7 #x1ab0 #x1abd #x1abf #x1add #x1ae0 #x1aeb
    #x1b00 #x1b4c #x1b50 #x1b59 #x1b6b #x1b73 #x1b80 #x1bf3 #x1c00 #x1c37 #x1c40 #x1c49 #x1c4d
    #x1c7d #x1c80 #x1c8a #x1c90 #x1cba #x1cbd #x1cbf #x1cd0 #x1cd2 #x1cd4 #x1cfa #x1d00 #x1f15
    #x1f18 #x1f1d #x1f20 #x1f45 #x1f48 #x1f4d #x1f50 #x1f57 #x1f59 #x1f59 #x1f5b #x1f5b #x1f5d
    #x1f5d #x1f5f #x1f7d #x1f80 #x1fb4 #x1fb6 #x1fbc #x1fbe #x1fbe #x1fc2 #x1fc4 #x1fc6 #x1fcc
    #x1fd0 #x1fd3 #x1fd6 #x1fdb #x1fe0 #x1fec #x1ff2 #x1ff4 #x1ff6 #x1ffc #x200c #x200d #x203f
    #x2040 #x2054 #x2054 #x2071 #x2071 #x207f #x207f #x2090 #x209c #x20d0 #x20dc #x20e1 #x20e1
    #x20e5 #x20f0 #x2102 #x2102 #x2107 #x2107 #x210a #x2113 #x2115 #x2115 #x2118 #x211d #x2124
    #x2124 #x2126 #x2126 #x2128 #x2128 #x212a #x2139 #x213c #x213f #x2145 #x2149 #x214e #x214e
    #x2160 #x2188 #x2c00 #x2ce4 #x2ceb #x2cf3 #x2d00 #x2d25 #x2d27 #x2d27 #x2d2d #x2d2d #x2d30
    #x2d67 #x2d6f #x2d6f #x2d7f #x2d96 #x2da0 #x2da6 #x2da8 #x2dae #x2db0 #x2db6 #x2db8 #x2dbe
    #x2dc0 #x2dc6 #x2dc8 #x2dce #x2dd0 #x2dd6 #x2dd8 #x2dde #x2de0 #x2dff #x3005 #x3007 #x3021
    #x302f #x3031 #x3035 #x3038 #x303c #x3041 #x3096 #x3099 #x309a #x309d #x309f #x30a1 #x30ff
    #x3105 #x312f #x3131 #x318e #x31a0 #x31bf #x31f0 #x31ff #x3400 #x4dbf #x4e00 #xa48c #xa4d0
    #xa4fd #xa500 #xa60c #xa610 #xa62b #xa640 #xa66f #xa674 #xa67d #xa67f #xa6f1 #xa717 #xa71f
    #xa722 #xa788 #xa78b #xa7dc #xa7f1 #xa827 #xa82c #xa82c #xa840 #xa873 #xa880 #xa8c5 #xa8d0
    #xa8d9 #xa8e0 #xa8f7 #xa8fb #xa8fb #xa8fd #xa92d #xa930 #xa953 #xa960 #xa97c #xa980 #xa9c0
    #xa9cf #xa9d9 #xa9e0 #xa9fe #xaa00 #xaa36 #xaa40 #xaa4d #xaa50 #xaa59 #xaa60 #xaa76 #xaa7a
    #xaac2 #xaadb #xaadd #xaae0 #xaaef #xaaf2 #xaaf6 #xab01 #xab06 #xab09 #xab0e #xab11 #xab16
    #xab20 #xab26 #xab28 #xab2e #xab30 #xab5a #xab5c #xab69 #xab70 #xabea #xabec #xabed #xabf0
    #xabf9 #xac00 #xd7a3 #xd7b0 #xd7c6 #xd7cb #xd7fb #xf900 #xfa6d #xfa70 #xfad9 #xfb00 #xfb06
    #xfb13 #xfb17 #xfb1d #xfb28 #xfb2a #xfb36 #xfb38 #xfb3c #xfb3e #xfb3e #xfb40 #xfb41 #xfb43
    #xfb44 #xfb46 #xfbb1 #xfbd3 #xfc5d #xfc64 #xfd3d #xfd50 #xfd8f #xfd92 #xfdc7 #xfdf0 #xfdf9
    #xfe00 #xfe0f #xfe20 #xfe2f #xfe33 #xfe34 #xfe4d #xfe4f #xfe71 #xfe71 #xfe73 #xfe73 #xfe77
    #xfe77 #xfe79 #xfe79 #xfe7b #xfe7b #xfe7d #xfe7d #xfe7f #xfefc #xff10 #xff19 #xff21 #xff3a
    #xff3f #xff3f #xff41 #xff5a #xff65 #xffbe #xffc2 #xffc7 #xffca #xffcf #xffd2 #xffd7 #xffda
    #xffdc #x10000 #x1000b #x1000d #x10026 #x10028 #x1003a #x1003c #x1003d #x1003f #x1004d #x10050
    #x1005d #x10080 #x100fa #x10140 #x10174 #x101fd #x101fd #x10280 #x1029c #x102a0 #x102d0
    #x102e0 #x102e0 #x10300 #x1031f #x1032d #x1034a #x10350 #x1037a #x10380 #x1039d #x103a0
    #x103c3 #x103c8 #x103cf #x103d1 #x103d5 #x10400 #x1049d #x104a0 #x104a9 #x104b0 #x104d3
    #x104d8 #x104fb #x10500 #x10527 #x10530 #x10563 #x10570 #x1057a #x1057c #x1058a #x1058c
    #x10592 #x10594 #x10595 #x10597 #x105a1 #x105a3 #x105b1 #x105b3 #x105b9 #x105bb #x105bc
    #x105c0 #x105f3 #x10600 #x10736 #x10740 #x10755 #x10760 #x10767 #x10780 #x10785 #x10787
    #x107b0 #x107b2 #x107ba #x10800 #x10805 #x10808 #x10808 #x1080a #x10835 #x10837 #x10838
    #x1083c #x1083c #x1083f #x10855 #x10860 #x10876 #x10880 #x1089e #x108e0 #x108f2 #x108f4
    #x108f5 #x10900 #x10915 #x10920 #x10939 #x10940 #x10959 #x10980 #x109b7 #x109be #x109bf
    #x10a00 #x10a03 #x10a05 #x10a06 #x10a0c #x10a13 #x10a15 #x10a17 #x10a19 #x10a35 #x10a38
    #x10a3a #x10a3f #x10a3f #x10a60 #x10a7c #x10a80 #x10a9c #x10ac0 #x10ac7 #x10ac9 #x10ae6
    #x10b00 #x10b35 #x10b40 #x10b55 #x10b60 #x10b72 #x10b80 #x10b91 #x10c00 #x10c48 #x10c80
    #x10cb2 #x10cc0 #x10cf2 #x10d00 #x10d27 #x10d30 #x10d39 #x10d40 #x10d65 #x10d69 #x10d6d
    #x10d6f #x10d85 #x10e80 #x10ea9 #x10eab #x10eac #x10eb0 #x10eb1 #x10ec2 #x10ec7 #x10efa
    #x10f1c #x10f27 #x10f27 #x10f30 #x10f50 #x10f70 #x10f85 #x10fb0 #x10fc4 #x10fe0 #x10ff6
    #x11000 #x11046 #x11066 #x11075 #x1107f #x110ba #x110c2 #x110c2 #x110d0 #x110e8 #x110f0
    #x110f9 #x11100 #x11134 #x11136 #x1113f #x11144 #x11147 #x11150 #x11173 #x11176 #x11176
    #x11180 #x111c4 #x111c9 #x111cc #x111ce #x111da #x111dc #x111dc #x11200 #x11211 #x11213
    #x11237 #x1123e #x11241 #x11280 #x11286 #x11288 #x11288 #x1128a #x1128d #x1128f #x1129d
    #x1129f #x112a8 #x112b0 #x112ea #x112f0 #x112f9 #x11300 #x11303 #x11305 #x1130c #x1130f
    #x11310 #x11313 #x11328 #x1132a #x11330 #x11332 #x11333 #x11335 #x11339 #x1133b #x11344
    #x11347 #x11348 #x1134b #x1134d #x11350 #x11350 #x11357 #x11357 #x1135d #x11363 #x11366
    #x1136c #x11370 #x11374 #x11380 #x11389 #x1138b #x1138b #x1138e #x1138e #x11390 #x113b5
    #x113b7 #x113c0 #x113c2 #x113c2 #x113c5 #x113c5 #x113c7 #x113ca #x113cc #x113d3 #x113e1
    #x113e2 #x11400 #x1144a #x11450 #x11459 #x1145e #x11461 #x11480 #x114c5 #x114c7 #x114c7
    #x114d0 #x114d9 #x11580 #x115b5 #x115b8 #x115c0 #x115d8 #x115dd #x11600 #x11640 #x11644
    #x11644 #x11650 #x11659 #x11680 #x116b8 #x116c0 #x116c9 #x116d0 #x116e3 #x11700 #x1171a
    #x1171d #x1172b #x11730 #x11739 #x11740 #x11746 #x11800 #x1183a #x118a0 #x118e9 #x118ff
    #x11906 #x11909 #x11909 #x1190c #x11913 #x11915 #x11916 #x11918 #x11935 #x11937 #x11938
    #x1193b #x11943 #x11950 #x11959 #x119a0 #x119a7 #x119aa #x119d7 #x119da #x119e1 #x119e3
    #x119e4 #x11a00 #x11a3e #x11a47 #x11a47 #x11a50 #x11a99 #x11a9d #x11a9d #x11ab0 #x11af8
    #x11b60 #x11b67 #x11bc0 #x11be0 #x11bf0 #x11bf9 #x11c00 #x11c08 #x11c0a #x11c36 #x11c38
    #x11c40 #x11c50 #x11c59 #x11c72 #x11c8f #x11c92 #x11ca7 #x11ca9 #x11cb6 #x11d00 #x11d06
    #x11d08 #x11d09 #x11d0b #x11d36 #x11d3a #x11d3a #x11d3c #x11d3d #x11d3f #x11d47 #x11d50
    #x11d59 #x11d60 #x11d65 #x11d67 #x11d68 #x11d6a #x11d8e #x11d90 #x11d91 #x11d93 #x11d98
    #x11da0 #x11da9 #x11db0 #x11ddb #x11de0 #x11de9 #x11ee0 #x11ef6 #x11f00 #x11f10 #x11f12
    #x11f3a #x11f3e #x11f42 #x11f50 #x11f5a #x11fb0 #x11fb0 #x12000 #x12399 #x12400 #x1246e
    #x12480 #x12543 #x12f90 #x12ff0 #x13000 #x1342f #x13440 #x13455 #x13460 #x143fa #x14400
    #x14646 #x16100 #x16139 #x16800 #x16a38 #x16a40 #x16a5e #x16a60 #x16a69 #x16a70 #x16abe
    #x16ac0 #x16ac9 #x16ad0 #x16aed #x16af0 #x16af4 #x16b00 #x16b36 #x16b40 #x16b43 #x16b50
    #x16b59 #x16b63 #x16b77 #x16b7d #x16b8f #x16d40 #x16d6c #x16d70 #x16d79 #x16e40 #x16e7f
    #x16ea0 #x16eb8 #x16ebb #x16ed3 #x16f00 #x16f4a #x16f4f #x16f87 #x16f8f #x16f9f #x16fe0
    #x16fe1 #x16fe3 #x16fe4 #x16ff0 #x16ff6 #x17000 #x18cd5 #x18cff #x18d1e #x18d80 #x18df2
    #x1aff0 #x1aff3 #x1aff5 #x1affb #x1affd #x1affe #x1b000 #x1b122 #x1b132 #x1b132 #x1b150
    #x1b152 #x1b155 #x1b155 #x1b164 #x1b167 #x1b170 #x1b2fb #x1bc00 #x1bc6a #x1bc70 #x1bc7c
    #x1bc80 #x1bc88 #x1bc90 #x1bc99 #x1bc9d #x1bc9e #x1ccf0 #x1ccf9 #x1cf00 #x1cf2d #x1cf30
    #x1cf46 #x1d165 #x1d169 #x1d16d #x1d172 #x1d17b #x1d182 #x1d185 #x1d18b #x1d1aa #x1d1ad
    #x1d242 #x1d244 #x1d400 #x1d454 #x1d456 #x1d49c #x1d49e #x1d49f #x1d4a2 #x1d4a2 #x1d4a5
    #x1d4a6 #x1d4a9 #x1d4ac #x1d4ae #x1d4b9 #x1d4bb #x1d4bb #x1d4bd #x1d4c3 #x1d4c5 #x1d505
    #x1d507 #x1d50a #x1d50d #x1d514 #x1d516 #x1d51c #x1d51e #x1d539 #x1d53b #x1d53e #x1d540
    #x1d544 #x1d546 #x1d546 #x1d54a #x1d550 #x1d552 #x1d6a5 #x1d6a8 #x1d6c0 #x1d6c2 #x1d6da
    #x1d6dc #x1d6fa #x1d6fc #x1d714 #x1d716 #x1d734 #x1d736 #x1d74e #x1d750 #x1d76e #x1d770
    #x1d788 #x1d78a #x1d7a8 #x1d7aa #x1d7c2 #x1d7c4 #x1d7cb #x1d7ce #x1d7ff #x1da00 #x1da36
    #x1da3b #x1da6c #x1da75 #x1da75 #x1da84 #x1da84 #x1da9b #x1da9f #x1daa1 #x1daaf #x1df00
    #x1df1e #x1df25 #x1df2a #x1e000 #x1e006 #x1e008 #x1e018 #x1e01b #x1e021 #x1e023 #x1e024
    #x1e026 #x1e02a #x1e030 #x1e06d #x1e08f #x1e08f #x1e100 #x1e12c #x1e130 #x1e13d #x1e140
    #x1e149 #x1e14e #x1e14e #x1e290 #x1e2ae #x1e2c0 #x1e2f9 #x1e4d0 #x1e4f9 #x1e5d0 #x1e5fa
    #x1e6c0 #x1e6de #x1e6e0 #x1e6f5 #x1e6fe #x1e6ff #x1e7e0 #x1e7e6 #x1e7e8 #x1e7eb #x1e7ed
    #x1e7ee #x1e7f0 #x1e7fe #x1e800 #x1e8c4 #x1e8d0 #x1e8d6 #x1e900 #x1e94b #x1e950 #x1e959
    #x1ee00 #x1ee03 #x1ee05 #x1ee1f #x1ee21 #x1ee22 #x1ee24 #x1ee24 #x1ee27 #x1ee27 #x1ee29
    #x1ee32 #x1ee34 #x1ee37 #x1ee39 #x1ee39 #x1ee3b #x1ee3b #x1ee42 #x1ee42 #x1ee47 #x1ee47
    #x1ee49 #x1ee49 #x1ee4b #x1ee4b #x1ee4d #x1ee4f #x1ee51 #x1ee52 #x1ee54 #x1ee54 #x1ee57
    #x1ee57 #x1ee59 #x1ee59 #x1ee5b #x1ee5b #x1ee5d #x1ee5d #x1ee5f #x1ee5f #x1ee61 #x1ee62
    #x1ee64 #x1ee64 #x1ee67 #x1ee6a #x1ee6c #x1ee72 #x1ee74 #x1ee77 #x1ee79 #x1ee7c #x1ee7e
    #x1ee7e #x1ee80 #x1ee89 #x1ee8b #x1ee9b #x1eea1 #x1eea3 #x1eea5 #x1eea9 #x1eeab #x1eebb
    #x1fbf0 #x1fbf9 #x20000 #x2a6df #x2a700 #x2b81d #x2b820 #x2cead #x2ceb0 #x2ebe0 #x2ebf0
    #x2ee5d #x2f800 #x2fa1d #x30000 #x3134a #x31350 #x33479 #xe0100 #xe01ef))))
