/* _ZN9Character17setPreviousWeaponEi
 * Character::setPreviousWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 347
 * Address: 0x0057ff88  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 347
 * Status: analysis listing
 */

0057ff88 <_ZN9Character17setPreviousWeaponEi>:
  57ff88:	e59036ec 	ldr	r3, [r0, #1772]
  57ff8c:	e58016ec 	str	r1, [r0, #1772]
  57ff90:	e3530000 	cmp	r3, #0	; 0x0
  57ff94:	a5803a0c 	strge	r3, [r0, #2572]
  57ff98:	e12fff1e 	bx	lr
