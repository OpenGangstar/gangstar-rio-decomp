/* _ZN10AnimObject22GetCurrentBoundingRectEv
 * AnimObject::GetCurrentBoundingRect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32778
 * Address: 0x005e7588  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32778
 * Status: analysis listing
 */

005e7588 <_ZN10AnimObject22GetCurrentBoundingRectEv>:
  5e7588:	e92d4070 	push	{r4, r5, r6, lr}
  5e758c:	e1a05000 	mov	r5, r0
  5e7590:	e5910028 	ldr	r0, [r1, #40]
  5e7594:	e1a04001 	mov	r4, r1
  5e7598:	e3500000 	cmp	r0, #0	; 0x0
  5e759c:	0a00000e 	beq	5e75dc <_ZN10AnimObject22GetCurrentBoundingRectEv+0x54>
  5e75a0:	edd17a05 	flds	s15, [r1, #20]
  5e75a4:	eefd7ae7 	ftosizs	s15, s15
  5e75a8:	e5911010 	ldr	r1, [r1, #16]
  5e75ac:	ee172a90 	fmrs	r2, s15
  5e75b0:	eb000fc7 	bl	5eb4d4 <_ZN7ASprite9GetAFrameEii>
  5e75b4:	e5941010 	ldr	r1, [r4, #16]
  5e75b8:	e1a02000 	mov	r2, r0
  5e75bc:	e5940028 	ldr	r0, [r4, #40]
  5e75c0:	eb000fb8 	bl	5eb4a8 <_ZNK7ASprite24GetAnimFrameBoundingRectEii>
  5e75c4:	e3a02010 	mov	r2, #16	; 0x10
  5e75c8:	e1a01000 	mov	r1, r0
  5e75cc:	e1a00005 	mov	r0, r5
  5e75d0:	ebf62416 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  5e75d4:	e1a00005 	mov	r0, r5
  5e75d8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5e75dc:	e585000c 	str	r0, [r5, #12]
  5e75e0:	e5850000 	str	r0, [r5]
  5e75e4:	e5850004 	str	r0, [r5, #4]
  5e75e8:	e5850008 	str	r0, [r5, #8]
  5e75ec:	e1a00005 	mov	r0, r5
  5e75f0:	e8bd8070 	pop	{r4, r5, r6, pc}
