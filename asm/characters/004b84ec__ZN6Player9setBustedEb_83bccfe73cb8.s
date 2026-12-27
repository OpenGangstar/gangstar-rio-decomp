/* _ZN6Player9setBustedEb
 * Player::setBusted(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29462
 * Address: 0x004b84ec  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 29462
 * Status: analysis listing
 */

004b84ec <_ZN6Player9setBustedEb>:
  4b84ec:	e5d03c0d 	ldrb	r3, [r0, #3085]
  4b84f0:	e92d4010 	push	{r4, lr}
  4b84f4:	e3530000 	cmp	r3, #0	; 0x0
  4b84f8:	13a03000 	movne	r3, #0	; 0x0
  4b84fc:	e24dd008 	sub	sp, sp, #8	; 0x8
  4b8500:	e1a04000 	mov	r4, r0
  4b8504:	15c03af0 	strbne	r3, [r0, #2800]
  4b8508:	1a000002 	bne	4b8518 <_ZN6Player9setBustedEb+0x2c>
  4b850c:	e3510000 	cmp	r1, #0	; 0x0
  4b8510:	1a000002 	bne	4b8520 <_ZN6Player9setBustedEb+0x34>
  4b8514:	e5c41af0 	strb	r1, [r4, #2800]
  4b8518:	e28dd008 	add	sp, sp, #8	; 0x8
  4b851c:	e8bd8010 	pop	{r4, pc}
  4b8520:	e58d1004 	str	r1, [sp, #4]
  4b8524:	ebffdd77 	bl	4afb08 <_ZN6Player12delockTargetEv>
  4b8528:	e59d1004 	ldr	r1, [sp, #4]
  4b852c:	eafffff8 	b	4b8514 <_ZN6Player9setBustedEb+0x28>
