/* _ZN10AnimObjectC2Ev
 * AnimObject::AnimObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19524
 * Address: 0x005e7294  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19524
 * Status: analysis listing
 */

005e7294 <_ZN10AnimObjectC2Ev>:
  5e7294:	e59f3034 	ldr	r3, [pc, #52]	; 5e72d0 <_ZN10AnimObjectC2Ev+0x3c>
  5e7298:	e3a01000 	mov	r1, #0	; 0x0
  5e729c:	e59f2030 	ldr	r2, [pc, #48]	; 5e72d4 <_ZN10AnimObjectC2Ev+0x40>
  5e72a0:	e08f3003 	add	r3, pc, r3
  5e72a4:	e92d4010 	push	{r4, lr}
  5e72a8:	e7932002 	ldr	r2, [r3, r2]
  5e72ac:	e5801028 	str	r1, [r0, #40]
  5e72b0:	e1a04000 	mov	r4, r0
  5e72b4:	e2822008 	add	r2, r2, #8	; 0x8
  5e72b8:	e5802000 	str	r2, [r0]
  5e72bc:	eb00001a 	bl	5e732c <_ZN10AnimObject5ResetEv>
  5e72c0:	eef77a08 	fconsts	s15, #120
  5e72c4:	e1a00004 	mov	r0, r4
  5e72c8:	edc47a09 	fsts	s15, [r4, #36]
  5e72cc:	e8bd8010 	pop	{r4, pc}
  5e72d0:	0089e204 	.word	0x0089e204
  5e72d4:	00004624 	.word	0x00004624
