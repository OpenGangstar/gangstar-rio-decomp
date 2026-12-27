/* _ZN13WeaponManager26getCurrentlyEquippedWeaponEi
 * WeaponManager::getCurrentlyEquippedWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19608
 * Address: 0x0044cf10  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 19608
 * Status: analysis listing
 */

0044cf10 <_ZN13WeaponManager26getCurrentlyEquippedWeaponEi>:
  44cf10:	e59f301c 	ldr	r3, [pc, #28]	; 44cf34 <_ZN13WeaponManager26getCurrentlyEquippedWeaponEi+0x24>
  44cf14:	e79f3003 	ldr	r3, [pc, r3]
  44cf18:	e5933000 	ldr	r3, [r3]
  44cf1c:	e5933700 	ldr	r3, [r3, #1792]
  44cf20:	e5930130 	ldr	r0, [r3, #304]
  44cf24:	e3500000 	cmp	r0, #0	; 0x0
  44cf28:	0281102c 	addeq	r1, r1, #44	; 0x2c
  44cf2c:	07930101 	ldreq	r0, [r3, r1, lsl #2]
  44cf30:	e12fff1e 	bx	lr
  44cf34:	00a3bcd8 	.word	0x00a3bcd8
