/* _ZN12StateMachine8getStateEv
 * StateMachine::getState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29041
 * Address: 0x00390ec4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29041
 * Status: analysis listing
 */

00390ec4 <_ZN12StateMachine8getStateEv>:
  390ec4:	e5903014 	ldr	r3, [r0, #20]
  390ec8:	e5902010 	ldr	r2, [r0, #16]
  390ecc:	e0620003 	rsb	r0, r2, r3
  390ed0:	e1b00140 	asrs	r0, r0, #2
  390ed4:	15130004 	ldrne	r0, [r3, #-4]
  390ed8:	e12fff1e 	bx	lr
