/* _ZN13WeaponManager13notNearWeaponEv
 * WeaponManager::notNearWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30627
 * Address: 0x0044d01c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 30627
 * Status: analysis listing
 */

0044d01c <_ZN13WeaponManager13notNearWeaponEv>:
  44d01c:	e59f3010 	ldr	r3, [pc, #16]	; 44d034 <_ZN13WeaponManager13notNearWeaponEv+0x18>
  44d020:	e3a02000 	mov	r2, #0	; 0x0
  44d024:	e79f3003 	ldr	r3, [pc, r3]
  44d028:	e5933000 	ldr	r3, [r3]
  44d02c:	e5832b94 	str	r2, [r3, #2964]
  44d030:	e12fff1e 	bx	lr
  44d034:	00a3bbc8 	.word	0x00a3bbc8
