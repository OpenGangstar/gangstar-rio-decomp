/* _ZNK6Weapon16isVehicleMountedEv
 * Weapon::isVehicleMounted() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33996
 * Address: 0x00449f30  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33996
 * Status: analysis listing
 */

00449f30 <_ZNK6Weapon16isVehicleMountedEv>:
  449f30:	e59000d4 	ldr	r0, [r0, #212]
  449f34:	e7e00150 	ubfx	r0, r0, #2, #1
  449f38:	e12fff1e 	bx	lr
