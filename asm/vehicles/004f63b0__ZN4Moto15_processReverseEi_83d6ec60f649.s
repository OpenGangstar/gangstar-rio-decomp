/* _ZN4Moto15_processReverseEi
 * Moto::_processReverse(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21788
 * Address: 0x004f63b0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 21788
 * Status: analysis listing
 */

004f63b0 <_ZN4Moto15_processReverseEi>:
  4f63b0:	edd07aba 	flds	s15, [r0, #744]
  4f63b4:	eef17a67 	fnegs	s15, s15
  4f63b8:	ee173a90 	fmrs	r3, s15
  4f63bc:	e5803550 	str	r3, [r0, #1360]
  4f63c0:	e12fff1e 	bx	lr
