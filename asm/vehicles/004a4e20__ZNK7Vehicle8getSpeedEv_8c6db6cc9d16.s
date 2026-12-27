/* _ZNK7Vehicle8getSpeedEv
 * Vehicle::getSpeed() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18495
 * Address: 0x004a4e20  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 18495
 * Status: analysis listing
 */

004a4e20 <_ZNK7Vehicle8getSpeedEv>:
  4a4e20:	ed907a26 	flds	s14, [r0, #152]
  4a4e24:	eddf7a04 	flds	s15, [pc, #16]
  4a4e28:	ee877a27 	fdivs	s14, s14, s15
  4a4e2c:	eddf7a03 	flds	s15, [pc, #12]
  4a4e30:	ee676a27 	fmuls	s13, s14, s15
  4a4e34:	ee160a90 	fmrs	r0, s13
  4a4e38:	e12fff1e 	bx	lr
  4a4e3c:	447a0000 	.word	0x447a0000
  4a4e40:	45610000 	.word	0x45610000
