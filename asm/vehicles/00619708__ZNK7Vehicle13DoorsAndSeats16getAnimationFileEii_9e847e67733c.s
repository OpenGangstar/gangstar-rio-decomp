/* _ZNK7Vehicle13DoorsAndSeats16getAnimationFileEii
 * Vehicle::DoorsAndSeats::getAnimationFile(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25481
 * Address: 0x00619708  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 25481
 * Status: analysis listing
 */

00619708 <_ZNK7Vehicle13DoorsAndSeats16getAnimationFileEii>:
  619708:	e5903004 	ldr	r3, [r0, #4]
  61970c:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  619710:	e5933000 	ldr	r3, [r3]
  619714:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  619718:	e12fff1e 	bx	lr
