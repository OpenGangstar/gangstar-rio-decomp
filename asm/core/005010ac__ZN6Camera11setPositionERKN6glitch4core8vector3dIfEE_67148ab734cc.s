/* _ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE
 * Camera::setPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20110
 * Address: 0x005010ac  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 20110
 * Status: analysis listing
 */

005010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>:
  5010ac:	edd17a00 	flds	s15, [r1]
  5010b0:	edc07a02 	fsts	s15, [r0, #8]
  5010b4:	edd17a01 	flds	s15, [r1, #4]
  5010b8:	edc07a03 	fsts	s15, [r0, #12]
  5010bc:	edd17a02 	flds	s15, [r1, #8]
  5010c0:	edc07a04 	fsts	s15, [r0, #16]
  5010c4:	e12fff1e 	bx	lr
