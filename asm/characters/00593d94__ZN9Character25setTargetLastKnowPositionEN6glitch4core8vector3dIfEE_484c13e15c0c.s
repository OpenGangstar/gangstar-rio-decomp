/* _ZN9Character25setTargetLastKnowPositionEN6glitch4core8vector3dIfEE
 * Character::setTargetLastKnowPosition(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3095
 * Address: 0x00593d94  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 3095
 * Status: analysis listing
 */

00593d94 <_ZN9Character25setTargetLastKnowPositionEN6glitch4core8vector3dIfEE>:
  593d94:	edd17a00 	flds	s15, [r1]
  593d98:	ee173a90 	fmrs	r3, s15
  593d9c:	e580368c 	str	r3, [r0, #1676]
  593da0:	edd17a01 	flds	s15, [r1, #4]
  593da4:	ee173a90 	fmrs	r3, s15
  593da8:	e5803690 	str	r3, [r0, #1680]
  593dac:	e3a03001 	mov	r3, #1	; 0x1
  593db0:	edd17a02 	flds	s15, [r1, #8]
  593db4:	e5c03688 	strb	r3, [r0, #1672]
  593db8:	ee173a90 	fmrs	r3, s15
  593dbc:	e5803694 	str	r3, [r0, #1684]
  593dc0:	e12fff1e 	bx	lr
