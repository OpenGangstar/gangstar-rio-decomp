/* _ZN13WeaponManager25getWeaponTypeFromAmmoTypeEi
 * WeaponManager::getWeaponTypeFromAmmoType(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11709
 * Address: 0x0044d4a8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 11709
 * Status: analysis listing
 */

0044d4a8 <_ZN13WeaponManager25getWeaponTypeFromAmmoTypeEi>:
  44d4a8:	e92d4010 	push	{r4, lr}
  44d4ac:	e1a04000 	mov	r4, r0
  44d4b0:	eb000089 	bl	44d6dc <_ZN13WeaponManager23getMetatypeFromAmmoTypeEi>
  44d4b4:	e1a01000 	mov	r1, r0
  44d4b8:	e1a00004 	mov	r0, r4
  44d4bc:	e8bd4010 	pop	{r4, lr}
  44d4c0:	eaffff68 	b	44d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>
