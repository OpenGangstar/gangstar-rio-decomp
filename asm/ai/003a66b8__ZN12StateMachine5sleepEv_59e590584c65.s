/* _ZN12StateMachine5sleepEv
 * StateMachine::sleep()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14770
 * Address: 0x003a66b8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14770
 * Status: analysis listing
 */

003a66b8 <_ZN12StateMachine5sleepEv>:
  3a66b8:	e92d4070 	push	{r4, r5, r6, lr}
  3a66bc:	e1a05000 	mov	r5, r0
  3a66c0:	e5904014 	ldr	r4, [r0, #20]
  3a66c4:	ea000004 	b	3a66dc <_ZN12StateMachine5sleepEv+0x24>
  3a66c8:	e5343004 	ldr	r3, [r4, #-4]!
  3a66cc:	e1a00003 	mov	r0, r3
  3a66d0:	e5933000 	ldr	r3, [r3]
  3a66d4:	e1a0e00f 	mov	lr, pc
  3a66d8:	e593f028 	ldr	pc, [r3, #40]
  3a66dc:	e5953010 	ldr	r3, [r5, #16]
  3a66e0:	e1a01005 	mov	r1, r5
  3a66e4:	e1530004 	cmp	r3, r4
  3a66e8:	1afffff6 	bne	3a66c8 <_ZN12StateMachine5sleepEv+0x10>
  3a66ec:	e8bd8070 	pop	{r4, r5, r6, pc}
