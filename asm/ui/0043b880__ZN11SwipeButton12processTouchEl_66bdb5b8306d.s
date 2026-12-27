/* _ZN11SwipeButton12processTouchEl
 * SwipeButton::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26403
 * Address: 0x0043b880  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26403
 * Status: analysis listing
 */

0043b880 <_ZN11SwipeButton12processTouchEl>:
  43b880:	e92d4070 	push	{r4, r5, r6, lr}
  43b884:	e5903024 	ldr	r3, [r0, #36]
  43b888:	e1a04000 	mov	r4, r0
  43b88c:	e1a06001 	mov	r6, r1
  43b890:	e3130001 	tst	r3, #1	; 0x1
  43b894:	08bd8070 	popeq	{r4, r5, r6, pc}
  43b898:	e59f3034 	ldr	r3, [pc, #52]	; 43b8d4 <_ZN11SwipeButton12processTouchEl+0x54>
  43b89c:	e79f3003 	ldr	r3, [pc, r3]
  43b8a0:	e5935000 	ldr	r5, [r3]
  43b8a4:	e1a00005 	mov	r0, r5
  43b8a8:	e5953000 	ldr	r3, [r5]
  43b8ac:	e1a0e00f 	mov	lr, pc
  43b8b0:	e593f050 	ldr	pc, [r3, #80]
  43b8b4:	e3500000 	cmp	r0, #0	; 0x0
  43b8b8:	05840068 	streq	r0, [r4, #104]
  43b8bc:	08bd8070 	popeq	{r4, r5, r6, pc}
  43b8c0:	e5840068 	str	r0, [r4, #104]
  43b8c4:	e1a01006 	mov	r1, r6
  43b8c8:	e1a00005 	mov	r0, r5
  43b8cc:	e8bd4070 	pop	{r4, r5, r6, lr}
  43b8d0:	ea03cf3a 	b	52f5c0 <_ZN15TouchScreenBase15clearTouchPointEl>
  43b8d4:	00a4a25c 	.word	0x00a4a25c
