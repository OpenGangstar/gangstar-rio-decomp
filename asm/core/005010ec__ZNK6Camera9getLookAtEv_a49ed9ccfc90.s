/* _ZNK6Camera9getLookAtEv
 * Camera::getLookAt() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28250
 * Address: 0x005010ec  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 28250
 * Status: analysis listing
 */

005010ec <_ZNK6Camera9getLookAtEv>:
  5010ec:	edd17a05 	flds	s15, [r1, #20]
  5010f0:	edc07a00 	fsts	s15, [r0]
  5010f4:	edd17a06 	flds	s15, [r1, #24]
  5010f8:	edc07a01 	fsts	s15, [r0, #4]
  5010fc:	edd17a07 	flds	s15, [r1, #28]
  501100:	edc07a02 	fsts	s15, [r0, #8]
  501104:	e12fff1e 	bx	lr
