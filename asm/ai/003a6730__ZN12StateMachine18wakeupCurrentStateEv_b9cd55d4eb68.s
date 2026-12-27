/* _ZN12StateMachine18wakeupCurrentStateEv
 * StateMachine::wakeupCurrentState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26902
 * Address: 0x003a6730  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26902
 * Status: analysis listing
 */

003a6730 <_ZN12StateMachine18wakeupCurrentStateEv>:
  3a6730:	e92d4010 	push	{r4, lr}
  3a6734:	e5903014 	ldr	r3, [r0, #20]
  3a6738:	e5902010 	ldr	r2, [r0, #16]
  3a673c:	e1a01000 	mov	r1, r0
  3a6740:	e0622003 	rsb	r2, r2, r3
  3a6744:	e1b02122 	lsrs	r2, r2, #2
  3a6748:	08bd8010 	popeq	{r4, pc}
  3a674c:	e5133004 	ldr	r3, [r3, #-4]
  3a6750:	e3530000 	cmp	r3, #0	; 0x0
  3a6754:	08bd8010 	popeq	{r4, pc}
  3a6758:	e1a00003 	mov	r0, r3
  3a675c:	e5933000 	ldr	r3, [r3]
  3a6760:	e1a0e00f 	mov	lr, pc
  3a6764:	e593f02c 	ldr	pc, [r3, #44]
  3a6768:	e8bd8010 	pop	{r4, pc}
