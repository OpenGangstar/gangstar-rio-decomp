/* _ZN5Trail17SetLastAddedPointEN6glitch4core8vector3dIfEE
 * Trail::SetLastAddedPoint(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16013
 * Address: 0x0046520c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 16013
 * Status: analysis listing
 */

0046520c <_ZN5Trail17SetLastAddedPointEN6glitch4core8vector3dIfEE>:
  46520c:	edd17a00 	flds	s15, [r1]
  465210:	edc07a0c 	fsts	s15, [r0, #48]
  465214:	edd17a01 	flds	s15, [r1, #4]
  465218:	edc07a0d 	fsts	s15, [r0, #52]
  46521c:	edd17a02 	flds	s15, [r1, #8]
  465220:	edc07a0e 	fsts	s15, [r0, #56]
  465224:	e12fff1e 	bx	lr
