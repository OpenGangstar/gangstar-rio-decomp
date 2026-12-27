/* _ZN9HudScreen16setupScreenZonesEv
 * HudScreen::setupScreenZones()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14015
 * Address: 0x00438114  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14015
 * Status: analysis listing
 */

00438114 <_ZN9HudScreen16setupScreenZonesEv>:
  438114:	e59f3110 	ldr	r3, [pc, #272]	; 43822c <_ZN9HudScreen16setupScreenZonesEv+0x118>
  438118:	e92d4010 	push	{r4, lr}
  43811c:	e79f3003 	ldr	r3, [pc, r3]
  438120:	e24dd008 	sub	sp, sp, #8	; 0x8
  438124:	e1a04000 	mov	r4, r0
  438128:	e28d1004 	add	r1, sp, #4	; 0x4
  43812c:	e5930000 	ldr	r0, [r3]
  438130:	e1a0200d 	mov	r2, sp
  438134:	ebfd834b 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  438138:	e59d3000 	ldr	r3, [sp]
  43813c:	e59d2004 	ldr	r2, [sp, #4]
  438140:	e3a01032 	mov	r1, #50	; 0x32
  438144:	ed9f6a36 	flds	s12, [pc, #216]
  438148:	ed9f7a36 	flds	s14, [pc, #216]
  43814c:	e1a030c3 	asr	r3, r3, #1
  438150:	ee033a90 	fmsr	s7, r3
  438154:	eef86ae3 	fsitos	s13, s7
  438158:	e1a020c2 	asr	r2, r2, #1
  43815c:	ee022a10 	fmsr	s4, r2
  438160:	e0000291 	mul	r0, r1, r2
  438164:	ee050a90 	fmsr	s11, r0
  438168:	e0830103 	add	r0, r3, r3, lsl #2
  43816c:	e0010391 	mul	r1, r1, r3
  438170:	ee051a10 	fmsr	s10, r1
  438174:	e0821102 	add	r1, r2, r2, lsl #2
  438178:	e0600200 	rsb	r0, r0, r0, lsl #4
  43817c:	ee040a10 	fmsr	s8, r0
  438180:	eeb85ac5 	fsitos	s10, s10
  438184:	e0811101 	add	r1, r1, r1, lsl #2
  438188:	ee041a90 	fmsr	s9, r1
  43818c:	eef87ac2 	fsitos	s15, s4
  438190:	eeb02a66 	fcpys	s4, s13
  438194:	ee052a06 	fmacs	s4, s10, s12
  438198:	eef84ae4 	fsitos	s9, s9
  43819c:	eeb84ac4 	fsitos	s8, s8
  4381a0:	eef85ae5 	fsitos	s11, s11
  4381a4:	eef03a66 	fcpys	s7, s13
  4381a8:	eeb03a67 	fcpys	s6, s15
  4381ac:	eef02a67 	fcpys	s5, s15
  4381b0:	ee443a06 	fmacs	s7, s8, s12
  4381b4:	ee442a86 	fmacs	s5, s9, s12
  4381b8:	ee053a86 	fmacs	s6, s11, s12
  4381bc:	eeb06a42 	fcpys	s12, s4
  4381c0:	eeb02a66 	fcpys	s4, s13
  4381c4:	ee042a07 	fmacs	s4, s8, s14
  4381c8:	eeb04a42 	fcpys	s8, s4
  4381cc:	eeb02a67 	fcpys	s4, s15
  4381d0:	ee457a87 	fmacs	s15, s11, s14
  4381d4:	ee042a87 	fmacs	s4, s9, s14
  4381d8:	ee456a07 	fmacs	s13, s10, s14
  4381dc:	eefd7ae7 	ftosizs	s15, s15
  4381e0:	eebd7ae2 	ftosizs	s14, s5
  4381e4:	edc47a24 	fsts	s15, [r4, #144]
  4381e8:	eefd4ac2 	ftosizs	s9, s4
  4381ec:	ed847a22 	fsts	s14, [r4, #136]
  4381f0:	eefd6ae6 	ftosizs	s13, s13
  4381f4:	edc44a20 	fsts	s9, [r4, #128]
  4381f8:	eebd6ac6 	ftosizs	s12, s12
  4381fc:	edc46a21 	fsts	s13, [r4, #132]
  438200:	eebd4ac4 	ftosizs	s8, s8
  438204:	ed846a23 	fsts	s12, [r4, #140]
  438208:	eebd7ac3 	ftosizs	s14, s6
  43820c:	ed844a25 	fsts	s8, [r4, #148]
  438210:	eefd7ae3 	ftosizs	s15, s7
  438214:	ed847a26 	fsts	s14, [r4, #152]
  438218:	edc47a27 	fsts	s15, [r4, #156]
  43821c:	e28dd008 	add	sp, sp, #8	; 0x8
  438220:	e8bd8010 	pop	{r4, pc}
  438224:	3c23d70a 	.word	0x3c23d70a
  438228:	bc23d70a 	.word	0xbc23d70a
  43822c:	00a51b68 	.word	0x00a51b68
