/* _ZN13AbsorbtionBar12processTouchEl
 * AbsorbtionBar::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20292
 * Address: 0x00427248  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:AbsorbtionBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20292
 * Status: analysis listing
 */

00427248 <_ZN13AbsorbtionBar12processTouchEl>:
  427248:	e92d4010 	push	{r4, lr}
  42724c:	e3a03000 	mov	r3, #0	; 0x0
  427250:	e5803040 	str	r3, [r0, #64]
  427254:	e3a030ff 	mov	r3, #255	; 0xff
  427258:	e5803054 	str	r3, [r0, #84]
  42725c:	e1a04000 	mov	r4, r0
  427260:	e5903000 	ldr	r3, [r0]
  427264:	e1a0e00f 	mov	lr, pc
  427268:	e593f018 	ldr	pc, [r3, #24]
  42726c:	e3500000 	cmp	r0, #0	; 0x0
  427270:	08bd8010 	popeq	{r4, pc}
  427274:	e5943000 	ldr	r3, [r4]
  427278:	e1a00004 	mov	r0, r4
  42727c:	e1a0e00f 	mov	lr, pc
  427280:	e593f020 	ldr	pc, [r3, #32]
  427284:	e3500000 	cmp	r0, #0	; 0x0
  427288:	05943024 	ldreq	r3, [r4, #36]
  42728c:	03833002 	orreq	r3, r3, #2	; 0x2
  427290:	05843024 	streq	r3, [r4, #36]
  427294:	e8bd8010 	pop	{r4, pc}
