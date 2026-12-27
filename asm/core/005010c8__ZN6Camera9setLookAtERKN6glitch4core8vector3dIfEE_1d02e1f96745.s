/* _ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE
 * Camera::setLookAt(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28297
 * Address: 0x005010c8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 28297
 * Status: analysis listing
 */

005010c8 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>:
  5010c8:	edd17a00 	flds	s15, [r1]
  5010cc:	edc07a05 	fsts	s15, [r0, #20]
  5010d0:	edd17a01 	flds	s15, [r1, #4]
  5010d4:	edc07a06 	fsts	s15, [r0, #24]
  5010d8:	edd17a02 	flds	s15, [r1, #8]
  5010dc:	edc07a07 	fsts	s15, [r0, #28]
  5010e0:	e12fff1e 	bx	lr
