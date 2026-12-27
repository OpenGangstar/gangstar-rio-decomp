/* _ZNK7ASprite18GetFrameFromAFrameEii
 * ASprite::GetFrameFromAFrame(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32199
 * Address: 0x005eb464  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 32199
 * Status: analysis listing
 */

005eb464 <_ZNK7ASprite18GetFrameFromAFrameEii>:
  5eb464:	e5903004 	ldr	r3, [r0, #4]
  5eb468:	e0811081 	add	r1, r1, r1, lsl #1
  5eb46c:	e0831101 	add	r1, r3, r1, lsl #2
  5eb470:	e593c030 	ldr	ip, [r3, #48]
  5eb474:	e5930034 	ldr	r0, [r3, #52]
  5eb478:	e081100c 	add	r1, r1, ip
  5eb47c:	e5d1c003 	ldrb	ip, [r1, #3]
  5eb480:	e5d11002 	ldrb	r1, [r1, #2]
  5eb484:	e181140c 	orr	r1, r1, ip, lsl #8
  5eb488:	e6b21071 	sxtah	r1, r2, r1
  5eb48c:	e0811181 	add	r1, r1, r1, lsl #3
  5eb490:	e0833001 	add	r3, r3, r1
  5eb494:	e0832000 	add	r2, r3, r0
  5eb498:	e7d33000 	ldrb	r3, [r3, r0]
  5eb49c:	e5d20001 	ldrb	r0, [r2, #1]
  5eb4a0:	e1830400 	orr	r0, r3, r0, lsl #8
  5eb4a4:	e12fff1e 	bx	lr
