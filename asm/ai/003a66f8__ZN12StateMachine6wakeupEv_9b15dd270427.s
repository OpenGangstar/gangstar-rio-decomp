/* _ZN12StateMachine6wakeupEv
 * StateMachine::wakeup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17884
 * Address: 0x003a66f8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17884
 * Status: analysis listing
 */

003a66f8 <_ZN12StateMachine6wakeupEv>:
  3a66f8:	e92d4070 	push	{r4, r5, r6, lr}
  3a66fc:	e1a05000 	mov	r5, r0
  3a6700:	e5904010 	ldr	r4, [r0, #16]
  3a6704:	ea000004 	b	3a671c <_ZN12StateMachine6wakeupEv+0x24>
  3a6708:	e4943004 	ldr	r3, [r4], #4
  3a670c:	e1a00003 	mov	r0, r3
  3a6710:	e5933000 	ldr	r3, [r3]
  3a6714:	e1a0e00f 	mov	lr, pc
  3a6718:	e593f02c 	ldr	pc, [r3, #44]
  3a671c:	e5953014 	ldr	r3, [r5, #20]
  3a6720:	e1a01005 	mov	r1, r5
  3a6724:	e1530004 	cmp	r3, r4
  3a6728:	1afffff6 	bne	3a6708 <_ZN12StateMachine6wakeupEv+0x10>
  3a672c:	e8bd8070 	pop	{r4, r5, r6, pc}
