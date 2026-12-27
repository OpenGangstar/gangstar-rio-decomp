/* _ZN4Boat12startDrivingEv
 * Boat::startDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13924
 * Address: 0x004dcd80  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 13924
 * Status: analysis listing
 */

004dcd80 <_ZN4Boat12startDrivingEv>:
  4dcd80:	e5903824 	ldr	r3, [r0, #2084]
  4dcd84:	e3530000 	cmp	r3, #0	; 0x0
  4dcd88:	13a03001 	movne	r3, #1	; 0x1
  4dcd8c:	15803848 	strne	r3, [r0, #2120]
  4dcd90:	ea050b20 	b	61fa18 <_ZN7Vehicle12startDrivingEv>
