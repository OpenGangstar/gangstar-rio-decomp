/* _ZNK13WeaponManager16hasWeaponOfClassEP9Characteri
 * WeaponManager::hasWeaponOfClass(Character*, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3302
 * Address: 0x0044d6fc  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 3302
 * Status: analysis listing
 */

0044d6fc <_ZNK13WeaponManager16hasWeaponOfClassEP9Characteri>:
  44d6fc:	e5913700 	ldr	r3, [r1, #1792]
  44d700:	e282202c 	add	r2, r2, #44	; 0x2c
  44d704:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  44d708:	e2500000 	subs	r0, r0, #0	; 0x0
  44d70c:	13a00001 	movne	r0, #1	; 0x1
  44d710:	e12fff1e 	bx	lr
