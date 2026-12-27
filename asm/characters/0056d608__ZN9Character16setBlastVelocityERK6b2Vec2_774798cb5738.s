/* _ZN9Character16setBlastVelocityERK6b2Vec2
 * Character::setBlastVelocity(b2Vec2 const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12305
 * Address: 0x0056d608  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 12305
 * Status: analysis listing
 */

0056d608 <_ZN9Character16setBlastVelocityERK6b2Vec2>:
  56d608:	e2803d1b 	add	r3, r0, #1728	; 0x6c0
  56d60c:	e8910003 	ldm	r1, {r0, r1}
  56d610:	e8830003 	stm	r3, {r0, r1}
  56d614:	e12fff1e 	bx	lr
