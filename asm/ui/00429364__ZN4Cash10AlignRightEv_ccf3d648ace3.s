/* _ZN4Cash10AlignRightEv
 * Cash::AlignRight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17618
 * Address: 0x00429364  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17618
 * Status: analysis listing
 */

00429364 <_ZN4Cash10AlignRightEv>:
  429364:	e92d4010 	push	{r4, lr}
  429368:	e3a03000 	mov	r3, #0	; 0x0
  42936c:	e5c03088 	strb	r3, [r0, #136]
  429370:	e24dd008 	sub	sp, sp, #8	; 0x8
  429374:	e59f302c 	ldr	r3, [pc, #44]	; 4293a8 <_ZN4Cash10AlignRightEv+0x44>
  429378:	e1a04000 	mov	r4, r0
  42937c:	e1a0200d 	mov	r2, sp
  429380:	e28d1004 	add	r1, sp, #4	; 0x4
  429384:	e79f3003 	ldr	r3, [pc, r3]
  429388:	e5930000 	ldr	r0, [r3]
  42938c:	ebfdbeb5 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  429390:	e5943080 	ldr	r3, [r4, #128]
  429394:	e59d2004 	ldr	r2, [sp, #4]
  429398:	e0633002 	rsb	r3, r3, r2
  42939c:	e5843080 	str	r3, [r4, #128]
  4293a0:	e28dd008 	add	sp, sp, #8	; 0x8
  4293a4:	e8bd8010 	pop	{r4, pc}
  4293a8:	00a60900 	.word	0x00a60900
