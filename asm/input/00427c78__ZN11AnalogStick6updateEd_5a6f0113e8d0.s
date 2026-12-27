/* _ZN11AnalogStick6updateEd
 * AnalogStick::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28998
 * Address: 0x00427c78  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28998
 * Status: analysis listing
 */

00427c78 <_ZN11AnalogStick6updateEd>:
  427c78:	e59f30c8 	ldr	r3, [pc, #200]	; 427d48 <_ZN11AnalogStick6updateEd+0xd0>
  427c7c:	eddf7a30 	flds	s15, [pc, #192]
  427c80:	e92d4010 	push	{r4, lr}
  427c84:	e79f3003 	ldr	r3, [pc, r3]
  427c88:	e24dd018 	sub	sp, sp, #24	; 0x18
  427c8c:	e1a04000 	mov	r4, r0
  427c90:	e28d1014 	add	r1, sp, #20	; 0x14
  427c94:	e5930000 	ldr	r0, [r3]
  427c98:	e28d2010 	add	r2, sp, #16	; 0x10
  427c9c:	edcd7a04 	fsts	s15, [sp, #16]
  427ca0:	edcd7a05 	fsts	s15, [sp, #20]
  427ca4:	ebfdc362 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  427ca8:	e5943024 	ldr	r3, [r4, #36]
  427cac:	e3130001 	tst	r3, #1	; 0x1
  427cb0:	0a00001c 	beq	427d28 <_ZN11AnalogStick6updateEd+0xb0>
  427cb4:	edd45a16 	flds	s11, [r4, #88]
  427cb8:	edd46a17 	flds	s13, [r4, #92]
  427cbc:	ed945a18 	flds	s10, [r4, #96]
  427cc0:	ed946a19 	flds	s12, [r4, #100]
  427cc4:	ed9d7a05 	flds	s14, [sp, #20]
  427cc8:	eddd7a04 	flds	s15, [sp, #16]
  427ccc:	ee275a05 	fmuls	s10, s14, s10
  427cd0:	e59f3074 	ldr	r3, [pc, #116]	; 427d4c <_ZN11AnalogStick6updateEd+0xd4>
  427cd4:	e1a0100d 	mov	r1, sp
  427cd8:	e79f3003 	ldr	r3, [pc, r3]
  427cdc:	e5933000 	ldr	r3, [r3]
  427ce0:	e1a00003 	mov	r0, r3
  427ce4:	ee276a86 	fmuls	s12, s15, s12
  427ce8:	ed8d5a02 	fsts	s10, [sp, #8]
  427cec:	ee277a25 	fmuls	s14, s14, s11
  427cf0:	ed8d6a03 	fsts	s12, [sp, #12]
  427cf4:	ee677aa6 	fmuls	s15, s15, s13
  427cf8:	ed8d7a00 	fsts	s14, [sp]
  427cfc:	edcd7a01 	fsts	s15, [sp, #4]
  427d00:	e5933000 	ldr	r3, [r3]
  427d04:	e1a0e00f 	mov	lr, pc
  427d08:	e593f034 	ldr	pc, [r3, #52]
  427d0c:	e3700001 	cmn	r0, #1	; 0x1
  427d10:	e1a01000 	mov	r1, r0
  427d14:	0a000005 	beq	427d30 <_ZN11AnalogStick6updateEd+0xb8>
  427d18:	e1a00004 	mov	r0, r4
  427d1c:	e5943000 	ldr	r3, [r4]
  427d20:	e1a0e00f 	mov	lr, pc
  427d24:	e593f030 	ldr	pc, [r3, #48]
  427d28:	e28dd018 	add	sp, sp, #24	; 0x18
  427d2c:	e8bd8010 	pop	{r4, pc}
  427d30:	e1a00004 	mov	r0, r4
  427d34:	e5943000 	ldr	r3, [r4]
  427d38:	e1a0e00f 	mov	lr, pc
  427d3c:	e593f034 	ldr	pc, [r3, #52]
  427d40:	eafffff8 	b	427d28 <_ZN11AnalogStick6updateEd+0xb0>
  427d44:	00000000 	.word	0x00000000
  427d48:	00a62000 	.word	0x00a62000
  427d4c:	00a5de20 	.word	0x00a5de20
