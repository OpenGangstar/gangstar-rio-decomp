/* _ZN14GSCashShopMenu6draw2dEPK12StateMachine
 * GSCashShopMenu::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24967
 * Address: 0x003bec7c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCashShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24967
 * Status: analysis listing
 */

003bec7c <_ZN14GSCashShopMenu6draw2dEPK12StateMachine>:
  3bec7c:	e92d4010 	push	{r4, lr}
  3bec80:	ebff4761 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bec84:	e5903030 	ldr	r3, [r0, #48]
  3bec88:	e1a00003 	mov	r0, r3
  3bec8c:	e5933000 	ldr	r3, [r3]
  3bec90:	e1a0e00f 	mov	lr, pc
  3bec94:	e593f00c 	ldr	pc, [r3, #12]
  3bec98:	e8bd8010 	pop	{r4, pc}
