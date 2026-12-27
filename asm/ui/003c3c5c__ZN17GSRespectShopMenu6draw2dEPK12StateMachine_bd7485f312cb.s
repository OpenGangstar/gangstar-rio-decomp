/* _ZN17GSRespectShopMenu6draw2dEPK12StateMachine
 * GSRespectShopMenu::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12859
 * Address: 0x003c3c5c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSRespectShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12859
 * Status: analysis listing
 */

003c3c5c <_ZN17GSRespectShopMenu6draw2dEPK12StateMachine>:
  3c3c5c:	e92d4010 	push	{r4, lr}
  3c3c60:	ebff3369 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3c64:	e590302c 	ldr	r3, [r0, #44]
  3c3c68:	e1a00003 	mov	r0, r3
  3c3c6c:	e5933000 	ldr	r3, [r3]
  3c3c70:	e1a0e00f 	mov	lr, pc
  3c3c74:	e593f00c 	ldr	pc, [r3, #12]
  3c3c78:	e8bd8010 	pop	{r4, pc}
