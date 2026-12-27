/* _ZN13WeaponManager23getMetatypeFromAmmoTypeEi
 * WeaponManager::getMetatypeFromAmmoType(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28429
 * Address: 0x0044d6dc  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 28429
 * Status: analysis listing
 */

0044d6dc <_ZN13WeaponManager23getMetatypeFromAmmoTypeEi>:
  44d6dc:	e3510016 	cmp	r1, #22	; 0x16
  44d6e0:	83e00000 	mvnhi	r0, #0	; 0x0
  44d6e4:	812fff1e 	bxhi	lr
  44d6e8:	e59f3008 	ldr	r3, [pc, #8]	; 44d6f8 <_ZN13WeaponManager23getMetatypeFromAmmoTypeEi+0x1c>
  44d6ec:	e08f3003 	add	r3, pc, r3
  44d6f0:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  44d6f4:	e12fff1e 	bx	lr
  44d6f8:	008e9e24 	.word	0x008e9e24
