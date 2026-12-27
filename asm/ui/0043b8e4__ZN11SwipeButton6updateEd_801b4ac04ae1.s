/* _ZN11SwipeButton6updateEd
 * SwipeButton::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21233
 * Address: 0x0043b8e4  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21233
 * Status: analysis listing
 */

0043b8e4 <_ZN11SwipeButton6updateEd>:
  43b8e4:	e59f30b4 	ldr	r3, [pc, #180]	; 43b9a0 <_ZN11SwipeButton6updateEd+0xbc>
  43b8e8:	eddf7a2b 	flds	s15, [pc, #172]
  43b8ec:	e92d4010 	push	{r4, lr}
  43b8f0:	e79f3003 	ldr	r3, [pc, r3]
  43b8f4:	e24dd018 	sub	sp, sp, #24	; 0x18
  43b8f8:	e1a04000 	mov	r4, r0
  43b8fc:	e28d1014 	add	r1, sp, #20	; 0x14
  43b900:	e5930000 	ldr	r0, [r3]
  43b904:	e28d2010 	add	r2, sp, #16	; 0x10
  43b908:	edcd7a04 	fsts	s15, [sp, #16]
  43b90c:	edcd7a05 	fsts	s15, [sp, #20]
  43b910:	ebfd7447 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  43b914:	e5943024 	ldr	r3, [r4, #36]
  43b918:	e3130001 	tst	r3, #1	; 0x1
  43b91c:	0a00001c 	beq	43b994 <_ZN11SwipeButton6updateEd+0xb0>
  43b920:	edd45a16 	flds	s11, [r4, #88]
  43b924:	edd46a17 	flds	s13, [r4, #92]
  43b928:	ed945a18 	flds	s10, [r4, #96]
  43b92c:	ed946a19 	flds	s12, [r4, #100]
  43b930:	ed9d7a05 	flds	s14, [sp, #20]
  43b934:	eddd7a04 	flds	s15, [sp, #16]
  43b938:	ee275a05 	fmuls	s10, s14, s10
  43b93c:	e59f3060 	ldr	r3, [pc, #96]	; 43b9a4 <_ZN11SwipeButton6updateEd+0xc0>
  43b940:	e1a0100d 	mov	r1, sp
  43b944:	e79f3003 	ldr	r3, [pc, r3]
  43b948:	e5933000 	ldr	r3, [r3]
  43b94c:	e1a00003 	mov	r0, r3
  43b950:	ee276a86 	fmuls	s12, s15, s12
  43b954:	ed8d5a02 	fsts	s10, [sp, #8]
  43b958:	ee277a25 	fmuls	s14, s14, s11
  43b95c:	ed8d6a03 	fsts	s12, [sp, #12]
  43b960:	ee677aa6 	fmuls	s15, s15, s13
  43b964:	ed8d7a00 	fsts	s14, [sp]
  43b968:	edcd7a01 	fsts	s15, [sp, #4]
  43b96c:	e5933000 	ldr	r3, [r3]
  43b970:	e1a0e00f 	mov	lr, pc
  43b974:	e593f034 	ldr	pc, [r3, #52]
  43b978:	e3700001 	cmn	r0, #1	; 0x1
  43b97c:	e1a01000 	mov	r1, r0
  43b980:	0a000003 	beq	43b994 <_ZN11SwipeButton6updateEd+0xb0>
  43b984:	e1a00004 	mov	r0, r4
  43b988:	e5943000 	ldr	r3, [r4]
  43b98c:	e1a0e00f 	mov	lr, pc
  43b990:	e593f030 	ldr	pc, [r3, #48]
  43b994:	e28dd018 	add	sp, sp, #24	; 0x18
  43b998:	e8bd8010 	pop	{r4, pc}
  43b99c:	00000000 	.word	0x00000000
  43b9a0:	00a4e394 	.word	0x00a4e394
  43b9a4:	00a4a1b4 	.word	0x00a4a1b4
