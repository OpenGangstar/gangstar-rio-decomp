/* _ZN16GSWeaponShopMenu6draw2dEPK12StateMachine
 * GSWeaponShopMenu::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19662
 * Address: 0x003c8d08  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19662
 * Status: analysis listing
 */

003c8d08 <_ZN16GSWeaponShopMenu6draw2dEPK12StateMachine>:
  3c8d08:	e92d4010 	push	{r4, lr}
  3c8d0c:	ebff1f3e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c8d10:	e590301c 	ldr	r3, [r0, #28]
  3c8d14:	e1a00003 	mov	r0, r3
  3c8d18:	e5933000 	ldr	r3, [r3]
  3c8d1c:	e1a0e00f 	mov	lr, pc
  3c8d20:	e593f00c 	ldr	pc, [r3, #12]
  3c8d24:	e8bd8010 	pop	{r4, pc}
