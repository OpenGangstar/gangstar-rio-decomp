/* _ZN16GSCustomShopMenu6draw2dEPK12StateMachine
 * GSCustomShopMenu::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21881
 * Address: 0x003bf6e4  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21881
 * Status: analysis listing
 */

003bf6e4 <_ZN16GSCustomShopMenu6draw2dEPK12StateMachine>:
  3bf6e4:	e92d4010 	push	{r4, lr}
  3bf6e8:	ebff44c7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf6ec:	e5903014 	ldr	r3, [r0, #20]
  3bf6f0:	e1a00003 	mov	r0, r3
  3bf6f4:	e5933000 	ldr	r3, [r3]
  3bf6f8:	e1a0e00f 	mov	lr, pc
  3bf6fc:	e593f00c 	ldr	pc, [r3, #12]
  3bf700:	e8bd8010 	pop	{r4, pc}
