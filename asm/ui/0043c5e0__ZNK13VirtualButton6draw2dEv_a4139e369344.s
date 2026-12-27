/* _ZNK13VirtualButton6draw2dEv
 * VirtualButton::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21417
 * Address: 0x0043c5e0  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21417
 * Status: analysis listing
 */

0043c5e0 <_ZNK13VirtualButton6draw2dEv>:
  43c5e0:	e92d4010 	push	{r4, lr}
  43c5e4:	e5903024 	ldr	r3, [r0, #36]
  43c5e8:	e1a04000 	mov	r4, r0
  43c5ec:	e3130001 	tst	r3, #1	; 0x1
  43c5f0:	08bd8010 	popeq	{r4, pc}
  43c5f4:	ebffd962 	bl	432b84 <_ZNK10HudElement6draw2dEv>
  43c5f8:	e5943078 	ldr	r3, [r4, #120]
  43c5fc:	e3530000 	cmp	r3, #0	; 0x0
  43c600:	08bd8010 	popeq	{r4, pc}
  43c604:	e1a00004 	mov	r0, r4
  43c608:	e12fff33 	blx	r3
  43c60c:	e8bd8010 	pop	{r4, pc}
