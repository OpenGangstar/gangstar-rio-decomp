/* _ZN12StateMachine12_switchStateEP9StateBase
 * StateMachine::_switchState(StateBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31003
 * Address: 0x003a6180  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31003
 * Status: analysis listing
 */

003a6180 <_ZN12StateMachine12_switchStateEP9StateBase>:
  3a6180:	e92d4070 	push	{r4, r5, r6, lr}
  3a6184:	e5903014 	ldr	r3, [r0, #20]
  3a6188:	e5902010 	ldr	r2, [r0, #16]
  3a618c:	e1a04000 	mov	r4, r0
  3a6190:	e1a05001 	mov	r5, r1
  3a6194:	e0622003 	rsb	r2, r2, r3
  3a6198:	e1b02122 	lsrs	r2, r2, #2
  3a619c:	0a000014 	beq	3a61f4 <_ZN12StateMachine12_switchStateEP9StateBase+0x74>
  3a61a0:	e5133004 	ldr	r3, [r3, #-4]
  3a61a4:	e1a01004 	mov	r1, r4
  3a61a8:	e1a00003 	mov	r0, r3
  3a61ac:	e5933000 	ldr	r3, [r3]
  3a61b0:	e1a0e00f 	mov	lr, pc
  3a61b4:	e593f010 	ldr	pc, [r3, #16]
  3a61b8:	e5942014 	ldr	r2, [r4, #20]
  3a61bc:	e2423004 	sub	r3, r2, #4	; 0x4
  3a61c0:	e5122004 	ldr	r2, [r2, #-4]
  3a61c4:	e2520000 	subs	r0, r2, #0	; 0x0
  3a61c8:	0a000004 	beq	3a61e0 <_ZN12StateMachine12_switchStateEP9StateBase+0x60>
  3a61cc:	e5923000 	ldr	r3, [r2]
  3a61d0:	e1a0e00f 	mov	lr, pc
  3a61d4:	e593f004 	ldr	pc, [r3, #4]
  3a61d8:	e5943014 	ldr	r3, [r4, #20]
  3a61dc:	e2433004 	sub	r3, r3, #4	; 0x4
  3a61e0:	e5942010 	ldr	r2, [r4, #16]
  3a61e4:	e5843014 	str	r3, [r4, #20]
  3a61e8:	e0622003 	rsb	r2, r2, r3
  3a61ec:	e1b02122 	lsrs	r2, r2, #2
  3a61f0:	1affffea 	bne	3a61a0 <_ZN12StateMachine12_switchStateEP9StateBase+0x20>
  3a61f4:	e1a00004 	mov	r0, r4
  3a61f8:	e1a01005 	mov	r1, r5
  3a61fc:	e8bd4070 	pop	{r4, r5, r6, lr}
  3a6200:	eaffffff 	b	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
