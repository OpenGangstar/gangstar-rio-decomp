/* _ZNK12StateMachine11recurseDrawEv
 * StateMachine::recurseDraw() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25396
 * Address: 0x003a6498  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25396
 * Status: analysis listing
 */

003a6498 <_ZNK12StateMachine11recurseDrawEv>:
  3a6498:	e92d4070 	push	{r4, r5, r6, lr}
  3a649c:	e5d0302c 	ldrb	r3, [r0, #44]
  3a64a0:	e1a04000 	mov	r4, r0
  3a64a4:	e3530000 	cmp	r3, #0	; 0x0
  3a64a8:	08bd8070 	popeq	{r4, r5, r6, pc}
  3a64ac:	e5905028 	ldr	r5, [r0, #40]
  3a64b0:	e3750001 	cmn	r5, #1	; 0x1
  3a64b4:	11a00005 	movne	r0, r5
  3a64b8:	0a00000e 	beq	3a64f8 <_ZNK12StateMachine11recurseDrawEv+0x60>
  3a64bc:	e3500000 	cmp	r0, #0	; 0x0
  3a64c0:	1a000001 	bne	3a64cc <_ZNK12StateMachine11recurseDrawEv+0x34>
  3a64c4:	e5845028 	str	r5, [r4, #40]
  3a64c8:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a64cc:	e5943010 	ldr	r3, [r4, #16]
  3a64d0:	e2400001 	sub	r0, r0, #1	; 0x1
  3a64d4:	e5840028 	str	r0, [r4, #40]
  3a64d8:	e1a01004 	mov	r1, r4
  3a64dc:	e7933100 	ldr	r3, [r3, r0, lsl #2]
  3a64e0:	e1a00003 	mov	r0, r3
  3a64e4:	e5933000 	ldr	r3, [r3]
  3a64e8:	e1a0e00f 	mov	lr, pc
  3a64ec:	e593f020 	ldr	pc, [r3, #32]
  3a64f0:	e5845028 	str	r5, [r4, #40]
  3a64f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a64f8:	e2840010 	add	r0, r4, #16	; 0x10
  3a64fc:	eb013e33 	bl	3f5dd0 <_ZNKSt6vectorIP9StateBase13GameAllocatorIS1_EE4sizeEv>
  3a6500:	e2400001 	sub	r0, r0, #1	; 0x1
  3a6504:	e5840028 	str	r0, [r4, #40]
  3a6508:	eaffffeb 	b	3a64bc <_ZNK12StateMachine11recurseDrawEv+0x24>
