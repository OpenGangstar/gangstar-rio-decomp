/* _ZNK6Weapon17isUseableInTurretEv
 * Weapon::isUseableInTurret() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14162
 * Address: 0x00449f48  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14162
 * Status: analysis listing
 */

00449f48 <_ZNK6Weapon17isUseableInTurretEv>:
  449f48:	e59000d4 	ldr	r0, [r0, #212]
  449f4c:	e7e003d0 	ubfx	r0, r0, #7, #1
  449f50:	e12fff1e 	bx	lr
