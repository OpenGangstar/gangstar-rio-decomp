/* _ZNK7Vehicle13DoorsAndSeats17getCloseSoundNameEi
 * Vehicle::DoorsAndSeats::getCloseSoundName(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28464
 * Address: 0x0061972c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 28464
 * Status: analysis listing
 */

0061972c <_ZNK7Vehicle13DoorsAndSeats17getCloseSoundNameEi>:
  61972c:	e5903004 	ldr	r3, [r0, #4]
  619730:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  619734:	e593000c 	ldr	r0, [r3, #12]
  619738:	e12fff1e 	bx	lr
