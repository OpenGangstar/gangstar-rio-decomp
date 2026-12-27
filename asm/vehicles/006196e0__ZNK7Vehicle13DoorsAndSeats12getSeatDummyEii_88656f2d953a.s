/* _ZNK7Vehicle13DoorsAndSeats12getSeatDummyEii
 * Vehicle::DoorsAndSeats::getSeatDummy(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8391
 * Address: 0x006196e0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 8391
 * Status: analysis listing
 */

006196e0 <_ZNK7Vehicle13DoorsAndSeats12getSeatDummyEii>:
  6196e0:	e5903004 	ldr	r3, [r0, #4]
  6196e4:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  6196e8:	e593303c 	ldr	r3, [r3, #60]
  6196ec:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  6196f0:	e12fff1e 	bx	lr
