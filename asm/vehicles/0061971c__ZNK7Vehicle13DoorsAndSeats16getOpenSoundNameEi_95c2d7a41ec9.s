/* _ZNK7Vehicle13DoorsAndSeats16getOpenSoundNameEi
 * Vehicle::DoorsAndSeats::getOpenSoundName(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17740
 * Address: 0x0061971c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 17740
 * Status: analysis listing
 */

0061971c <_ZNK7Vehicle13DoorsAndSeats16getOpenSoundNameEi>:
  61971c:	e5903004 	ldr	r3, [r0, #4]
  619720:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  619724:	e593001c 	ldr	r0, [r3, #28]
  619728:	e12fff1e 	bx	lr
