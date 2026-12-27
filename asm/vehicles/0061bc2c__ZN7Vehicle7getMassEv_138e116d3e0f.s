/* _ZN7Vehicle7getMassEv
 * Vehicle::getMass()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3703
 * Address: 0x0061bc2c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 3703
 * Status: analysis listing
 */

0061bc2c <_ZN7Vehicle7getMassEv>:
  61bc2c:	edd07abc 	flds	s15, [r0, #752]
  61bc30:	eef87a67 	fuitos	s15, s15
  61bc34:	ee170a90 	fmrs	r0, s15
  61bc38:	e12fff1e 	bx	lr
