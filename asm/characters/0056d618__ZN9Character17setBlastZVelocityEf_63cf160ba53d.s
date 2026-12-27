/* _ZN9Character17setBlastZVelocityEf
 * Character::setBlastZVelocity(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16750
 * Address: 0x0056d618  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16750
 * Status: analysis listing
 */

0056d618 <_ZN9Character17setBlastZVelocityEf>:
  56d618:	e2803d1b 	add	r3, r0, #1728	; 0x6c0
  56d61c:	ee071a10 	fmsr	s14, r1
  56d620:	e2833008 	add	r3, r3, #8	; 0x8
  56d624:	edd37a00 	flds	s15, [r3]
  56d628:	ee777a87 	fadds	s15, s15, s14
  56d62c:	ee173a90 	fmrs	r3, s15
  56d630:	e58036c8 	str	r3, [r0, #1736]
  56d634:	e12fff1e 	bx	lr
