/* _ZN9Character16debugWeaponClearEv
 * Character::debugWeaponClear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17226
 * Address: 0x00590958  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 17226
 * Status: analysis listing
 */

00590958 <_ZN9Character16debugWeaponClearEv>:
  590958:	e590170c 	ldr	r1, [r0, #1804]
  59095c:	e5902718 	ldr	r2, [r0, #1816]
  590960:	e5903724 	ldr	r3, [r0, #1828]
  590964:	e5801710 	str	r1, [r0, #1808]
  590968:	e580271c 	str	r2, [r0, #1820]
  59096c:	e5803728 	str	r3, [r0, #1832]
  590970:	e12fff1e 	bx	lr
