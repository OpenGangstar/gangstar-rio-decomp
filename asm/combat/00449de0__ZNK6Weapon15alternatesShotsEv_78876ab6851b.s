/* _ZNK6Weapon15alternatesShotsEv
 * Weapon::alternatesShots() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 862
 * Address: 0x00449de0  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 862
 * Status: analysis listing
 */

00449de0 <_ZNK6Weapon15alternatesShotsEv>:
  449de0:	e59000d4 	ldr	r0, [r0, #212]
  449de4:	e7e004d0 	ubfx	r0, r0, #9, #1
  449de8:	e12fff1e 	bx	lr
