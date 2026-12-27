/* _ZN9Character11setClimbingEb
 * Character::setClimbing(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11159
 * Address: 0x0058099c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 11159
 * Status: analysis listing
 */

0058099c <_ZN9Character11setClimbingEb>:
  58099c:	e92d4070 	push	{r4, r5, r6, lr}
  5809a0:	e1a04001 	mov	r4, r1
  5809a4:	e1a05000 	mov	r5, r0
  5809a8:	ebffa8d5 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5809ac:	e3500000 	cmp	r0, #0	; 0x0
  5809b0:	1a000007 	bne	5809d4 <_ZN9Character11setClimbingEb+0x38>
  5809b4:	e5d53624 	ldrb	r3, [r5, #1572]
  5809b8:	e1530004 	cmp	r3, r4
  5809bc:	08bd8070 	popeq	{r4, r5, r6, pc}
  5809c0:	e3540000 	cmp	r4, #0	; 0x0
  5809c4:	e5c54624 	strb	r4, [r5, #1572]
  5809c8:	13a03000 	movne	r3, #0	; 0x0
  5809cc:	15c5397e 	strbne	r3, [r5, #2430]
  5809d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5809d4:	ebfe02f2 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5809d8:	e1a01004 	mov	r1, r4
  5809dc:	ebfe0d9f 	bl	504060 <_ZN13CameraManager15setClimbingModeEb>
  5809e0:	e5d53624 	ldrb	r3, [r5, #1572]
  5809e4:	e1530004 	cmp	r3, r4
  5809e8:	1afffff4 	bne	5809c0 <_ZN9Character11setClimbingEb+0x24>
  5809ec:	e8bd8070 	pop	{r4, r5, r6, pc}
