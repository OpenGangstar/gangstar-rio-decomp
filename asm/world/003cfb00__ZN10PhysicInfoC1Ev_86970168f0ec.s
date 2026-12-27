/* _ZN10PhysicInfoC1Ev
 * PhysicInfo::PhysicInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23771
 * Address: 0x003cfb00  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23771
 * Status: analysis listing
 */

003cfb00 <_ZN10PhysicInfoC1Ev>:
  3cfb00:	e3a03000 	mov	r3, #0	; 0x0
  3cfb04:	eddf7a2a 	flds	s15, [pc, #168]
  3cfb08:	e92d4010 	push	{r4, lr}
  3cfb0c:	edc07a98 	fsts	s15, [r0, #608]
  3cfb10:	e1a04000 	mov	r4, r0
  3cfb14:	edc07a01 	fsts	s15, [r0, #4]
  3cfb18:	e1a01003 	mov	r1, r3
  3cfb1c:	edc07a02 	fsts	s15, [r0, #8]
  3cfb20:	edc07a03 	fsts	s15, [r0, #12]
  3cfb24:	edc07a04 	fsts	s15, [r0, #16]
  3cfb28:	edc07a05 	fsts	s15, [r0, #20]
  3cfb2c:	edc07a06 	fsts	s15, [r0, #24]
  3cfb30:	edc07a07 	fsts	s15, [r0, #28]
  3cfb34:	edc07a08 	fsts	s15, [r0, #32]
  3cfb38:	edc07a09 	fsts	s15, [r0, #36]
  3cfb3c:	edc07a0a 	fsts	s15, [r0, #40]
  3cfb40:	edc07a0b 	fsts	s15, [r0, #44]
  3cfb44:	edc07a0c 	fsts	s15, [r0, #48]
  3cfb48:	edc07a0e 	fsts	s15, [r0, #56]
  3cfb4c:	edc07a0f 	fsts	s15, [r0, #60]
  3cfb50:	edc07a11 	fsts	s15, [r0, #68]
  3cfb54:	edc07a12 	fsts	s15, [r0, #72]
  3cfb58:	edc07a13 	fsts	s15, [r0, #76]
  3cfb5c:	edc07a18 	fsts	s15, [r0, #96]
  3cfb60:	edc07a19 	fsts	s15, [r0, #100]
  3cfb64:	edc07a1a 	fsts	s15, [r0, #104]
  3cfb68:	edc07a96 	fsts	s15, [r0, #600]
  3cfb6c:	edc07a97 	fsts	s15, [r0, #604]
  3cfb70:	e280206c 	add	r2, r0, #108	; 0x6c
  3cfb74:	eddf7a0f 	flds	s15, [pc, #60]
  3cfb78:	e3e00000 	mvn	r0, #0	; 0x0
  3cfb7c:	edc47a99 	fsts	s15, [r4, #612]
  3cfb80:	e584006c 	str	r0, [r4, #108]
  3cfb84:	eddf7a0c 	flds	s15, [pc, #48]
  3cfb88:	e5840000 	str	r0, [r4]
  3cfb8c:	edc47a10 	fsts	s15, [r4, #64]
  3cfb90:	e5840054 	str	r0, [r4, #84]
  3cfb94:	e2833001 	add	r3, r3, #1	; 0x1
  3cfb98:	e5a21004 	str	r1, [r2, #4]!
  3cfb9c:	e3530078 	cmp	r3, #120	; 0x78
  3cfba0:	1afffffb 	bne	3cfb94 <_ZN10PhysicInfoC1Ev+0x94>
  3cfba4:	e1a00004 	mov	r0, r4
  3cfba8:	eb000006 	bl	3cfbc8 <_ZN10PhysicInfo5ResetEP7b2World>
  3cfbac:	e1a00004 	mov	r0, r4
  3cfbb0:	e8bd8010 	pop	{r4, pc}
  3cfbb4:	00000000 	.word	0x00000000
  3cfbb8:	c97423f0 	.word	0xc97423f0
  3cfbbc:	497423f0 	.word	0x497423f0
