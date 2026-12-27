/* _ZN10AnimObjectC1Ev
 * AnimObject::AnimObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12755
 * Address: 0x005e72d8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12755
 * Status: analysis listing
 */

005e72d8 <_ZN10AnimObjectC1Ev>:
  5e72d8:	e59f3034 	ldr	r3, [pc, #52]	; 5e7314 <_ZN10AnimObjectC1Ev+0x3c>
  5e72dc:	e3a01000 	mov	r1, #0	; 0x0
  5e72e0:	e59f2030 	ldr	r2, [pc, #48]	; 5e7318 <_ZN10AnimObjectC1Ev+0x40>
  5e72e4:	e08f3003 	add	r3, pc, r3
  5e72e8:	e92d4010 	push	{r4, lr}
  5e72ec:	e7932002 	ldr	r2, [r3, r2]
  5e72f0:	e5801028 	str	r1, [r0, #40]
  5e72f4:	e1a04000 	mov	r4, r0
  5e72f8:	e2822008 	add	r2, r2, #8	; 0x8
  5e72fc:	e5802000 	str	r2, [r0]
  5e7300:	eb000009 	bl	5e732c <_ZN10AnimObject5ResetEv>
  5e7304:	eef77a08 	fconsts	s15, #120
  5e7308:	e1a00004 	mov	r0, r4
  5e730c:	edc47a09 	fsts	s15, [r4, #36]
  5e7310:	e8bd8010 	pop	{r4, pc}
  5e7314:	0089e1c0 	.word	0x0089e1c0
  5e7318:	00004624 	.word	0x00004624
