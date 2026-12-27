/* _ZN4Boat11stopDrivingEv
 * Boat::stopDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12807
 * Address: 0x004dcd94  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 12807
 * Status: analysis listing
 */

004dcd94 <_ZN4Boat11stopDrivingEv>:
  4dcd94:	e5903824 	ldr	r3, [r0, #2084]
  4dcd98:	e3530000 	cmp	r3, #0	; 0x0
  4dcd9c:	13a03003 	movne	r3, #3	; 0x3
  4dcda0:	15803848 	strne	r3, [r0, #2120]
  4dcda4:	ea050cef 	b	620168 <_ZN7Vehicle11stopDrivingEv>
