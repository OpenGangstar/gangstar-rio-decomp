/* _ZNK6Weapon18isUseableInVehicleEv
 * Weapon::isUseableInVehicle() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32030
 * Address: 0x00449f3c  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32030
 * Status: analysis listing
 */

00449f3c <_ZNK6Weapon18isUseableInVehicleEv>:
  449f3c:	e59000d4 	ldr	r0, [r0, #212]
  449f40:	e7e00350 	ubfx	r0, r0, #6, #1
  449f44:	e12fff1e 	bx	lr
