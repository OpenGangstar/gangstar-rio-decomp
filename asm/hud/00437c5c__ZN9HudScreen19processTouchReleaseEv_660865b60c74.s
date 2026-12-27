/* _ZN9HudScreen19processTouchReleaseEv
 * HudScreen::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1664
 * Address: 0x00437c5c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1664
 * Status: analysis listing
 */

00437c5c <_ZN9HudScreen19processTouchReleaseEv>:
  437c5c:	e5d03068 	ldrb	r3, [r0, #104]
  437c60:	e92d4010 	push	{r4, lr}
  437c64:	e3530000 	cmp	r3, #0	; 0x0
  437c68:	e1a04000 	mov	r4, r0
  437c6c:	08bd8010 	popeq	{r4, pc}
  437c70:	e5d0306a 	ldrb	r3, [r0, #106]
  437c74:	e3530000 	cmp	r3, #0	; 0x0
  437c78:	1a000005 	bne	437c94 <_ZN9HudScreen19processTouchReleaseEv+0x38>
  437c7c:	e590306c 	ldr	r3, [r0, #108]
  437c80:	e2833001 	add	r3, r3, #1	; 0x1
  437c84:	e580306c 	str	r3, [r0, #108]
  437c88:	e3a03000 	mov	r3, #0	; 0x0
  437c8c:	e5c43069 	strb	r3, [r4, #105]
  437c90:	e8bd8010 	pop	{r4, pc}
  437c94:	eb000572 	bl	439264 <_ZN9HudScreen7endDragEv>
  437c98:	e3a03000 	mov	r3, #0	; 0x0
  437c9c:	e5c4306a 	strb	r3, [r4, #106]
  437ca0:	e3a03000 	mov	r3, #0	; 0x0
  437ca4:	e5c43069 	strb	r3, [r4, #105]
  437ca8:	e8bd8010 	pop	{r4, pc}
