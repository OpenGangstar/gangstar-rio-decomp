/* _ZN5Wheel6updateEd
 * Wheel::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23813
 * Address: 0x0043d9ec  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23813
 * Status: analysis listing
 */

0043d9ec <_ZN5Wheel6updateEd>:
  43d9ec:	e59f30c8 	ldr	r3, [pc, #200]	; 43dabc <_ZN5Wheel6updateEd+0xd0>
  43d9f0:	eddf7a30 	flds	s15, [pc, #192]
  43d9f4:	e92d4010 	push	{r4, lr}
  43d9f8:	e79f3003 	ldr	r3, [pc, r3]
  43d9fc:	e24dd018 	sub	sp, sp, #24	; 0x18
  43da00:	e1a04000 	mov	r4, r0
  43da04:	e28d1014 	add	r1, sp, #20	; 0x14
  43da08:	e5930000 	ldr	r0, [r3]
  43da0c:	e28d2010 	add	r2, sp, #16	; 0x10
  43da10:	edcd7a04 	fsts	s15, [sp, #16]
  43da14:	edcd7a05 	fsts	s15, [sp, #20]
  43da18:	ebfd6c05 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  43da1c:	e5943024 	ldr	r3, [r4, #36]
  43da20:	e3130001 	tst	r3, #1	; 0x1
  43da24:	0a00001c 	beq	43da9c <_ZN5Wheel6updateEd+0xb0>
  43da28:	edd45a16 	flds	s11, [r4, #88]
  43da2c:	edd46a17 	flds	s13, [r4, #92]
  43da30:	ed945a18 	flds	s10, [r4, #96]
  43da34:	ed946a19 	flds	s12, [r4, #100]
  43da38:	ed9d7a05 	flds	s14, [sp, #20]
  43da3c:	eddd7a04 	flds	s15, [sp, #16]
  43da40:	ee275a05 	fmuls	s10, s14, s10
  43da44:	e59f3074 	ldr	r3, [pc, #116]	; 43dac0 <_ZN5Wheel6updateEd+0xd4>
  43da48:	e1a0100d 	mov	r1, sp
  43da4c:	e79f3003 	ldr	r3, [pc, r3]
  43da50:	e5933000 	ldr	r3, [r3]
  43da54:	e1a00003 	mov	r0, r3
  43da58:	ee276a86 	fmuls	s12, s15, s12
  43da5c:	ed8d5a02 	fsts	s10, [sp, #8]
  43da60:	ee277a25 	fmuls	s14, s14, s11
  43da64:	ed8d6a03 	fsts	s12, [sp, #12]
  43da68:	ee677aa6 	fmuls	s15, s15, s13
  43da6c:	ed8d7a00 	fsts	s14, [sp]
  43da70:	edcd7a01 	fsts	s15, [sp, #4]
  43da74:	e5933000 	ldr	r3, [r3]
  43da78:	e1a0e00f 	mov	lr, pc
  43da7c:	e593f034 	ldr	pc, [r3, #52]
  43da80:	e3700001 	cmn	r0, #1	; 0x1
  43da84:	e1a01000 	mov	r1, r0
  43da88:	0a000005 	beq	43daa4 <_ZN5Wheel6updateEd+0xb8>
  43da8c:	e1a00004 	mov	r0, r4
  43da90:	e5943000 	ldr	r3, [r4]
  43da94:	e1a0e00f 	mov	lr, pc
  43da98:	e593f030 	ldr	pc, [r3, #48]
  43da9c:	e28dd018 	add	sp, sp, #24	; 0x18
  43daa0:	e8bd8010 	pop	{r4, pc}
  43daa4:	e1a00004 	mov	r0, r4
  43daa8:	e5943000 	ldr	r3, [r4]
  43daac:	e1a0e00f 	mov	lr, pc
  43dab0:	e593f034 	ldr	pc, [r3, #52]
  43dab4:	eafffff8 	b	43da9c <_ZN5Wheel6updateEd+0xb0>
  43dab8:	00000000 	.word	0x00000000
  43dabc:	00a4c28c 	.word	0x00a4c28c
  43dac0:	00a480ac 	.word	0x00a480ac
