/* _ZNK7Vehicle12turningRightEv
 * Vehicle::turningRight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12491
 * Address: 0x004a4dfc  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 12491
 * Status: analysis listing
 */

004a4dfc <_ZNK7Vehicle12turningRightEv>:
  4a4dfc:	e5d0050c 	ldrb	r0, [r0, #1292]
  4a4e00:	ee070a90 	fmsr	s15, r0
  4a4e04:	eef87a67 	fuitos	s15, s15
  4a4e08:	ee170a90 	fmrs	r0, s15
  4a4e0c:	e12fff1e 	bx	lr
