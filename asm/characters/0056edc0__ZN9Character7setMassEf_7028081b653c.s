/* _ZN9Character7setMassEf
 * Character::setMass(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11158
 * Address: 0x0056edc0  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 11158
 * Status: analysis listing
 */

0056edc0 <_ZN9Character7setMassEf>:
  56edc0:	e3a03001 	mov	r3, #1	; 0x1
  56edc4:	e5801634 	str	r1, [r0, #1588]
  56edc8:	e5c03630 	strb	r3, [r0, #1584]
  56edcc:	e12fff1e 	bx	lr
