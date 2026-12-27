/* _ZN15GSCarRentalMenu6draw2dEPK12StateMachine
 * GSCarRentalMenu::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28660
 * Address: 0x003ba7d8  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28660
 * Status: analysis listing
 */

003ba7d8 <_ZN15GSCarRentalMenu6draw2dEPK12StateMachine>:
  3ba7d8:	e92d4010 	push	{r4, lr}
  3ba7dc:	e5d03008 	ldrb	r3, [r0, #8]
  3ba7e0:	e3530000 	cmp	r3, #0	; 0x0
  3ba7e4:	08bd8010 	popeq	{r4, pc}
  3ba7e8:	ebff5887 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba7ec:	e5903028 	ldr	r3, [r0, #40]
  3ba7f0:	e1a00003 	mov	r0, r3
  3ba7f4:	e5933000 	ldr	r3, [r3]
  3ba7f8:	e1a0e00f 	mov	lr, pc
  3ba7fc:	e593f00c 	ldr	pc, [r3, #12]
  3ba800:	e8bd8010 	pop	{r4, pc}
