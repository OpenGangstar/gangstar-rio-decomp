/* _ZN6GSMain6draw2dEPK12StateMachine
 * GSMain::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12725
 * Address: 0x003c4354  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12725
 * Status: analysis listing
 */

003c4354 <_ZN6GSMain6draw2dEPK12StateMachine>:
  3c4354:	e92d4010 	push	{r4, lr}
  3c4358:	e5903008 	ldr	r3, [r0, #8]
  3c435c:	e5933010 	ldr	r3, [r3, #16]
  3c4360:	e1a00003 	mov	r0, r3
  3c4364:	e5933000 	ldr	r3, [r3]
  3c4368:	e1a0e00f 	mov	lr, pc
  3c436c:	e593f00c 	ldr	pc, [r3, #12]
  3c4370:	e8bd8010 	pop	{r4, pc}
