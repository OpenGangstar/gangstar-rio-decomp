/* _ZN9Character21removeRandomAnimationEv
 * Character::removeRandomAnimation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11855
 * Address: 0x00584018  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 11855
 * Status: analysis listing
 */

00584018 <_ZN9Character21removeRandomAnimationEv>:
  584018:	e5903aa0 	ldr	r3, [r0, #2720]
  58401c:	e3730001 	cmn	r3, #1	; 0x1
  584020:	13e03000 	mvnne	r3, #0	; 0x0
  584024:	15803aa0 	strne	r3, [r0, #2720]
  584028:	e12fff1e 	bx	lr
