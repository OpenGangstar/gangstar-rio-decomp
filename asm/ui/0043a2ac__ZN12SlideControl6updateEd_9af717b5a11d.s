/* _ZN12SlideControl6updateEd
 * SlideControl::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17068
 * Address: 0x0043a2ac  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17068
 * Status: analysis listing
 */

0043a2ac <_ZN12SlideControl6updateEd>:
  43a2ac:	e59f30c8 	ldr	r3, [pc, #200]	; 43a37c <_ZN12SlideControl6updateEd+0xd0>
  43a2b0:	eddf7a30 	flds	s15, [pc, #192]
  43a2b4:	e92d4010 	push	{r4, lr}
  43a2b8:	e79f3003 	ldr	r3, [pc, r3]
  43a2bc:	e24dd018 	sub	sp, sp, #24	; 0x18
  43a2c0:	e1a04000 	mov	r4, r0
  43a2c4:	e28d1014 	add	r1, sp, #20	; 0x14
  43a2c8:	e5930000 	ldr	r0, [r3]
  43a2cc:	e28d2010 	add	r2, sp, #16	; 0x10
  43a2d0:	edcd7a04 	fsts	s15, [sp, #16]
  43a2d4:	edcd7a05 	fsts	s15, [sp, #20]
  43a2d8:	ebfd79d5 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  43a2dc:	e5943024 	ldr	r3, [r4, #36]
  43a2e0:	e3130001 	tst	r3, #1	; 0x1
  43a2e4:	0a00001c 	beq	43a35c <_ZN12SlideControl6updateEd+0xb0>
  43a2e8:	edd45a16 	flds	s11, [r4, #88]
  43a2ec:	edd46a17 	flds	s13, [r4, #92]
  43a2f0:	ed945a18 	flds	s10, [r4, #96]
  43a2f4:	ed946a19 	flds	s12, [r4, #100]
  43a2f8:	ed9d7a05 	flds	s14, [sp, #20]
  43a2fc:	eddd7a04 	flds	s15, [sp, #16]
  43a300:	ee275a05 	fmuls	s10, s14, s10
  43a304:	e59f3074 	ldr	r3, [pc, #116]	; 43a380 <_ZN12SlideControl6updateEd+0xd4>
  43a308:	e1a0100d 	mov	r1, sp
  43a30c:	e79f3003 	ldr	r3, [pc, r3]
  43a310:	e5933000 	ldr	r3, [r3]
  43a314:	e1a00003 	mov	r0, r3
  43a318:	ee276a86 	fmuls	s12, s15, s12
  43a31c:	ed8d5a02 	fsts	s10, [sp, #8]
  43a320:	ee277a25 	fmuls	s14, s14, s11
  43a324:	ed8d6a03 	fsts	s12, [sp, #12]
  43a328:	ee677aa6 	fmuls	s15, s15, s13
  43a32c:	ed8d7a00 	fsts	s14, [sp]
  43a330:	edcd7a01 	fsts	s15, [sp, #4]
  43a334:	e5933000 	ldr	r3, [r3]
  43a338:	e1a0e00f 	mov	lr, pc
  43a33c:	e593f034 	ldr	pc, [r3, #52]
  43a340:	e3700001 	cmn	r0, #1	; 0x1
  43a344:	e1a01000 	mov	r1, r0
  43a348:	0a000005 	beq	43a364 <_ZN12SlideControl6updateEd+0xb8>
  43a34c:	e1a00004 	mov	r0, r4
  43a350:	e5943000 	ldr	r3, [r4]
  43a354:	e1a0e00f 	mov	lr, pc
  43a358:	e593f030 	ldr	pc, [r3, #48]
  43a35c:	e28dd018 	add	sp, sp, #24	; 0x18
  43a360:	e8bd8010 	pop	{r4, pc}
  43a364:	e1a00004 	mov	r0, r4
  43a368:	e5943000 	ldr	r3, [r4]
  43a36c:	e1a0e00f 	mov	lr, pc
  43a370:	e593f034 	ldr	pc, [r3, #52]
  43a374:	eafffff8 	b	43a35c <_ZN12SlideControl6updateEd+0xb0>
  43a378:	00000000 	.word	0x00000000
  43a37c:	00a4f9cc 	.word	0x00a4f9cc
  43a380:	00a4b7ec 	.word	0x00a4b7ec
