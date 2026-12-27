/* _ZN10AnimObject5ResetEv
 * AnimObject::Reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19545
 * Address: 0x005e732c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19545
 * Status: analysis listing
 */

005e732c <_ZN10AnimObject5ResetEv>:
  5e732c:	eddf7a0b 	flds	s15, [pc, #44]
  5e7330:	edc07a05 	fsts	s15, [r0, #20]
  5e7334:	edc07a01 	fsts	s15, [r0, #4]
  5e7338:	edc07a02 	fsts	s15, [r0, #8]
  5e733c:	edc07a03 	fsts	s15, [r0, #12]
  5e7340:	eef77a00 	fconsts	s15, #112
  5e7344:	e3a03000 	mov	r3, #0	; 0x0
  5e7348:	e3e02000 	mvn	r2, #0	; 0x0
  5e734c:	e5c03020 	strb	r3, [r0, #32]
  5e7350:	e5802010 	str	r2, [r0, #16]
  5e7354:	e5803018 	str	r3, [r0, #24]
  5e7358:	edc07a07 	fsts	s15, [r0, #28]
  5e735c:	e12fff1e 	bx	lr
  5e7360:	00000000 	.word	0x00000000
