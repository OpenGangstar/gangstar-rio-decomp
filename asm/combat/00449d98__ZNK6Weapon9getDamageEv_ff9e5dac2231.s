/* _ZNK6Weapon9getDamageEv
 * Weapon::getDamage() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34897
 * Address: 0x00449d98  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34897
 * Status: analysis listing
 */

00449d98 <_ZNK6Weapon9getDamageEv>:
  449d98:	e59030c4 	ldr	r3, [r0, #196]
  449d9c:	e59000dc 	ldr	r0, [r0, #220]
  449da0:	e0800003 	add	r0, r0, r3
  449da4:	e12fff1e 	bx	lr
