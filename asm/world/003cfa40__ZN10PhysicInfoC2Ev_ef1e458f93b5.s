/* _ZN10PhysicInfoC2Ev
 * PhysicInfo::PhysicInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16727
 * Address: 0x003cfa40  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16727
 * Status: analysis listing
 */

003cfa40 <_ZN10PhysicInfoC2Ev>:
  3cfa40:	e3a03000 	mov	r3, #0	; 0x0
  3cfa44:	eddf7a2a 	flds	s15, [pc, #168]
  3cfa48:	e92d4010 	push	{r4, lr}
  3cfa4c:	edc07a98 	fsts	s15, [r0, #608]
  3cfa50:	e1a04000 	mov	r4, r0
  3cfa54:	edc07a01 	fsts	s15, [r0, #4]
  3cfa58:	e1a01003 	mov	r1, r3
  3cfa5c:	edc07a02 	fsts	s15, [r0, #8]
  3cfa60:	edc07a03 	fsts	s15, [r0, #12]
  3cfa64:	edc07a04 	fsts	s15, [r0, #16]
  3cfa68:	edc07a05 	fsts	s15, [r0, #20]
  3cfa6c:	edc07a06 	fsts	s15, [r0, #24]
  3cfa70:	edc07a07 	fsts	s15, [r0, #28]
  3cfa74:	edc07a08 	fsts	s15, [r0, #32]
  3cfa78:	edc07a09 	fsts	s15, [r0, #36]
  3cfa7c:	edc07a0a 	fsts	s15, [r0, #40]
  3cfa80:	edc07a0b 	fsts	s15, [r0, #44]
  3cfa84:	edc07a0c 	fsts	s15, [r0, #48]
  3cfa88:	edc07a0e 	fsts	s15, [r0, #56]
  3cfa8c:	edc07a0f 	fsts	s15, [r0, #60]
  3cfa90:	edc07a11 	fsts	s15, [r0, #68]
  3cfa94:	edc07a12 	fsts	s15, [r0, #72]
  3cfa98:	edc07a13 	fsts	s15, [r0, #76]
  3cfa9c:	edc07a18 	fsts	s15, [r0, #96]
  3cfaa0:	edc07a19 	fsts	s15, [r0, #100]
  3cfaa4:	edc07a1a 	fsts	s15, [r0, #104]
  3cfaa8:	edc07a96 	fsts	s15, [r0, #600]
  3cfaac:	edc07a97 	fsts	s15, [r0, #604]
  3cfab0:	e280206c 	add	r2, r0, #108	; 0x6c
  3cfab4:	eddf7a0f 	flds	s15, [pc, #60]
  3cfab8:	e3e00000 	mvn	r0, #0	; 0x0
  3cfabc:	edc47a99 	fsts	s15, [r4, #612]
  3cfac0:	e584006c 	str	r0, [r4, #108]
  3cfac4:	eddf7a0c 	flds	s15, [pc, #48]
  3cfac8:	e5840000 	str	r0, [r4]
  3cfacc:	edc47a10 	fsts	s15, [r4, #64]
  3cfad0:	e5840054 	str	r0, [r4, #84]
  3cfad4:	e2833001 	add	r3, r3, #1	; 0x1
  3cfad8:	e5a21004 	str	r1, [r2, #4]!
  3cfadc:	e3530078 	cmp	r3, #120	; 0x78
  3cfae0:	1afffffb 	bne	3cfad4 <_ZN10PhysicInfoC2Ev+0x94>
  3cfae4:	e1a00004 	mov	r0, r4
  3cfae8:	eb000036 	bl	3cfbc8 <_ZN10PhysicInfo5ResetEP7b2World>
  3cfaec:	e1a00004 	mov	r0, r4
  3cfaf0:	e8bd8010 	pop	{r4, pc}
  3cfaf4:	00000000 	.word	0x00000000
  3cfaf8:	c97423f0 	.word	0xc97423f0
  3cfafc:	497423f0 	.word	0x497423f0
