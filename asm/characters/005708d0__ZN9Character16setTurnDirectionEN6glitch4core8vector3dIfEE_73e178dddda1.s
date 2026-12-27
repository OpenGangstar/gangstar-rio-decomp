/* _ZN9Character16setTurnDirectionEN6glitch4core8vector3dIfEE
 * Character::setTurnDirection(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1354
 * Address: 0x005708d0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 1354
 * Status: analysis listing
 */

005708d0 <_ZN9Character16setTurnDirectionEN6glitch4core8vector3dIfEE>:
  5708d0:	edd17a00 	flds	s15, [r1]
  5708d4:	ee173a90 	fmrs	r3, s15
  5708d8:	e580396c 	str	r3, [r0, #2412]
  5708dc:	edd17a01 	flds	s15, [r1, #4]
  5708e0:	ee173a90 	fmrs	r3, s15
  5708e4:	e5803970 	str	r3, [r0, #2416]
  5708e8:	edd17a02 	flds	s15, [r1, #8]
  5708ec:	ee173a90 	fmrs	r3, s15
  5708f0:	e5803974 	str	r3, [r0, #2420]
  5708f4:	e12fff1e 	bx	lr
