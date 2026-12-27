/* _ZNK13WeaponManager16getWeaponOfClassEP9Characteri
 * WeaponManager::getWeaponOfClass(Character*, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1561
 * Address: 0x0044d714  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 1561
 * Status: analysis listing
 */

0044d714 <_ZNK13WeaponManager16getWeaponOfClassEP9Characteri>:
  44d714:	e5913700 	ldr	r3, [r1, #1792]
  44d718:	e282202c 	add	r2, r2, #44	; 0x2c
  44d71c:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  44d720:	e12fff1e 	bx	lr
