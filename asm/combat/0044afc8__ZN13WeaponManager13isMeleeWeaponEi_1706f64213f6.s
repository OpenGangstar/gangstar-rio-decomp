/* _ZN13WeaponManager13isMeleeWeaponEi
 * WeaponManager::isMeleeWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14099
 * Address: 0x0044afc8  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 14099
 * Status: analysis listing
 */

0044afc8 <_ZN13WeaponManager13isMeleeWeaponEi>:
  44afc8:	e2403001 	sub	r3, r0, #1	; 0x1
  44afcc:	e3530005 	cmp	r3, #5	; 0x5
  44afd0:	83a00000 	movhi	r0, #0	; 0x0
  44afd4:	812fff1e 	bxhi	lr
  44afd8:	e59f300c 	ldr	r3, [pc, #12]	; 44afec <_ZN13WeaponManager13isMeleeWeaponEi+0x24>
  44afdc:	e08f3003 	add	r3, pc, r3
  44afe0:	e0830000 	add	r0, r3, r0
  44afe4:	e5500001 	ldrb	r0, [r0, #-1]
  44afe8:	e12fff1e 	bx	lr
  44afec:	008ec52c 	.word	0x008ec52c
