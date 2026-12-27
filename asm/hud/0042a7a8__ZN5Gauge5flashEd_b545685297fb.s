/* _ZN5Gauge5flashEd
 * Gauge::flash(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25853
 * Address: 0x0042a7a8  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25853
 * Status: analysis listing
 */

0042a7a8 <_ZN5Gauge5flashEd>:
  42a7a8:	ed907b26 	vldr	d7, [r0, #152]
  42a7ac:	ec432b16 	vmov	d6, r2, r3
  42a7b0:	e59030a4 	ldr	r3, [r0, #164]
  42a7b4:	e3a010ff 	mov	r1, #255	; 0xff
  42a7b8:	e5801054 	str	r1, [r0, #84]
  42a7bc:	e3a02000 	mov	r2, #0	; 0x0
  42a7c0:	ee367b07 	faddd	d7, d6, d7
  42a7c4:	e5802040 	str	r2, [r0, #64]
  42a7c8:	e1a01083 	lsl	r1, r3, #1
  42a7cc:	ee061a10 	fmsr	s12, r1
  42a7d0:	eeb86bc6 	fsitod	d6, s12
  42a7d4:	ed807b26 	vstr	d7, [r0, #152]
  42a7d8:	eeb47bc6 	fcmped	d7, d6
  42a7dc:	eef1fa10 	fmstat
  42a7e0:	aa000006 	bge	42a800 <_ZN5Gauge5flashEd+0x58>
  42a7e4:	ee053a90 	fmsr	s11, r3
  42a7e8:	eeb86be5 	fsitod	d6, s11
  42a7ec:	eeb47bc6 	fcmped	d7, d6
  42a7f0:	eef1fa10 	fmstat
  42a7f4:	a3a03001 	movge	r3, #1	; 0x1
  42a7f8:	a5c030a0 	strbge	r3, [r0, #160]
  42a7fc:	e12fff1e 	bx	lr
  42a800:	ed9f7b02 	vldr	d7, [pc, #8]	; 42a810 <_ZN5Gauge5flashEd+0x68>
  42a804:	e5c020a0 	strb	r2, [r0, #160]
  42a808:	ed807b26 	vstr	d7, [r0, #152]
  42a80c:	e12fff1e 	bx	lr
  42a810:	00000000 	.word	0x00000000
  42a814:	00000000 	.word	0x00000000
