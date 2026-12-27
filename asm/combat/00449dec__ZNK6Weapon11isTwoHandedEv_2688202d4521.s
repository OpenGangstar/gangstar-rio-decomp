/* _ZNK6Weapon11isTwoHandedEv
 * Weapon::isTwoHanded() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17679
 * Address: 0x00449dec  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17679
 * Status: analysis listing
 */

00449dec <_ZNK6Weapon11isTwoHandedEv>:
  449dec:	e59000d4 	ldr	r0, [r0, #212]
  449df0:	e7e00250 	ubfx	r0, r0, #4, #1
  449df4:	e12fff1e 	bx	lr
