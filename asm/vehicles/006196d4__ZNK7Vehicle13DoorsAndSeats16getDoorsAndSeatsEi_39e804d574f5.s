/* _ZNK7Vehicle13DoorsAndSeats16getDoorsAndSeatsEi
 * Vehicle::DoorsAndSeats::getDoorsAndSeats(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23573
 * Address: 0x006196d4  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 23573
 * Status: analysis listing
 */

006196d4 <_ZNK7Vehicle13DoorsAndSeats16getDoorsAndSeatsEi>:
  6196d4:	e5903004 	ldr	r3, [r0, #4]
  6196d8:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  6196dc:	e12fff1e 	bx	lr
