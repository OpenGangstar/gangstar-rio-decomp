/* _ZNK11SwipeButton6draw2dEv
 * SwipeButton::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14174
 * Address: 0x0043b9b0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14174
 * Status: analysis listing
 */

0043b9b0 <_ZNK11SwipeButton6draw2dEv>:
  43b9b0:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  43b9b4:	e5903024 	ldr	r3, [r0, #36]
  43b9b8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43b9bc:	e3130001 	tst	r3, #1	; 0x1
  43b9c0:	0a000006 	beq	43b9e0 <_ZNK11SwipeButton6draw2dEv+0x30>
  43b9c4:	e3a0c000 	mov	ip, #0	; 0x0
  43b9c8:	e5901030 	ldr	r1, [r0, #48]
  43b9cc:	e1a0200c 	mov	r2, ip
  43b9d0:	e590002c 	ldr	r0, [r0, #44]
  43b9d4:	e1a0300c 	mov	r3, ip
  43b9d8:	e58dc000 	str	ip, [sp]
  43b9dc:	eb06c008 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43b9e0:	e28dd00c 	add	sp, sp, #12	; 0xc
  43b9e4:	e8bd8000 	pop	{pc}
