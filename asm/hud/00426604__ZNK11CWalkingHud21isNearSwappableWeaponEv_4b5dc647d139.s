/* _ZNK11CWalkingHud21isNearSwappableWeaponEv
 * CWalkingHud::isNearSwappableWeapon() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10241
 * Address: 0x00426604  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10241
 * Status: analysis listing
 */

00426604 <_ZNK11CWalkingHud21isNearSwappableWeaponEv>:
  426604:	e92d4010 	push	{r4, lr}
  426608:	e5903010 	ldr	r3, [r0, #16]
  42660c:	e5933098 	ldr	r3, [r3, #152]
  426610:	e1a00003 	mov	r0, r3
  426614:	e5933000 	ldr	r3, [r3]
  426618:	e1a0e00f 	mov	lr, pc
  42661c:	e593f018 	ldr	pc, [r3, #24]
  426620:	e8bd8010 	pop	{r4, pc}
