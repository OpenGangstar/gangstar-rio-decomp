/* _ZN10HudElement19processTouchReleaseEv
 * HudElement::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19623
 * Address: 0x0041f0a8  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19623
 * Status: analysis listing
 */

0041f0a8 <_ZN10HudElement19processTouchReleaseEv>:
  41f0a8:	e92d4010 	push	{r4, lr}
  41f0ac:	e5903000 	ldr	r3, [r0]
  41f0b0:	e1a04000 	mov	r4, r0
  41f0b4:	e1a0e00f 	mov	lr, pc
  41f0b8:	e593f018 	ldr	pc, [r3, #24]
  41f0bc:	e3500000 	cmp	r0, #0	; 0x0
  41f0c0:	08bd8010 	popeq	{r4, pc}
  41f0c4:	e5943000 	ldr	r3, [r4]
  41f0c8:	e1a00004 	mov	r0, r4
  41f0cc:	e1a0e00f 	mov	lr, pc
  41f0d0:	e593f020 	ldr	pc, [r3, #32]
  41f0d4:	e3500000 	cmp	r0, #0	; 0x0
  41f0d8:	18bd8010 	popne	{r4, pc}
  41f0dc:	e5943024 	ldr	r3, [r4, #36]
  41f0e0:	e3a020ff 	mov	r2, #255	; 0xff
  41f0e4:	e5840040 	str	r0, [r4, #64]
  41f0e8:	e3c33002 	bic	r3, r3, #2	; 0x2
  41f0ec:	e5842054 	str	r2, [r4, #84]
  41f0f0:	e5843024 	str	r3, [r4, #36]
  41f0f4:	e8bd8010 	pop	{r4, pc}
