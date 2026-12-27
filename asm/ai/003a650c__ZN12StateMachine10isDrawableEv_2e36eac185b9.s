/* _ZN12StateMachine10isDrawableEv
 * StateMachine::isDrawable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26942
 * Address: 0x003a650c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26942
 * Status: analysis listing
 */

003a650c <_ZN12StateMachine10isDrawableEv>:
  3a650c:	e92d4010 	push	{r4, lr}
  3a6510:	e5902010 	ldr	r2, [r0, #16]
  3a6514:	e5903014 	ldr	r3, [r0, #20]
  3a6518:	e0620003 	rsb	r0, r2, r3
  3a651c:	e1b00140 	asrs	r0, r0, #2
  3a6520:	08bd8010 	popeq	{r4, pc}
  3a6524:	e5133004 	ldr	r3, [r3, #-4]
  3a6528:	e1a00003 	mov	r0, r3
  3a652c:	e5933000 	ldr	r3, [r3]
  3a6530:	e1a0e00f 	mov	lr, pc
  3a6534:	e593f030 	ldr	pc, [r3, #48]
  3a6538:	e8bd8010 	pop	{r4, pc}
