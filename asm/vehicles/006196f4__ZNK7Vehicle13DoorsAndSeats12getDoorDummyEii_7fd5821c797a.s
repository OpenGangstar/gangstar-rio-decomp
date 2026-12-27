/* _ZNK7Vehicle13DoorsAndSeats12getDoorDummyEii
 * Vehicle::DoorsAndSeats::getDoorDummy(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16519
 * Address: 0x006196f4  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 16519
 * Status: analysis listing
 */

006196f4 <_ZNK7Vehicle13DoorsAndSeats12getDoorDummyEii>:
  6196f4:	e5903004 	ldr	r3, [r0, #4]
  6196f8:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  6196fc:	e5933010 	ldr	r3, [r3, #16]
  619700:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  619704:	e12fff1e 	bx	lr
