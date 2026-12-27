/* _ZN6Player14resetMeleeZoomEv
 * Player::resetMeleeZoom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30096
 * Address: 0x004b92a8  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 30096
 * Status: analysis listing
 */

004b92a8 <_ZN6Player14resetMeleeZoomEv>:
  4b92a8:	e92d4010 	push	{r4, lr}
  4b92ac:	e5d03b0e 	ldrb	r3, [r0, #2830]
  4b92b0:	e1a04000 	mov	r4, r0
  4b92b4:	e3530000 	cmp	r3, #0	; 0x0
  4b92b8:	08bd8010 	popeq	{r4, pc}
  4b92bc:	eb0120b8 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b92c0:	e309199a 	movw	r1, #39322	; 0x999a
  4b92c4:	e3431e99 	movt	r1, #16025	; 0x3e99
  4b92c8:	eb01234e 	bl	502008 <_ZN13CameraManager9resetZoomEf>
  4b92cc:	e3a03000 	mov	r3, #0	; 0x0
  4b92d0:	e5c43b0e 	strb	r3, [r4, #2830]
  4b92d4:	e8bd8010 	pop	{r4, pc}
