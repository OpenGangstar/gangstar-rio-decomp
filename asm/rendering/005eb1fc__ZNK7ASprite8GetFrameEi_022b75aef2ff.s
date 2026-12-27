/* _ZNK7ASprite8GetFrameEi
 * ASprite::GetFrame(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1698
 * Address: 0x005eb1fc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 1698
 * Status: analysis listing
 */

005eb1fc <_ZNK7ASprite8GetFrameEi>:
  5eb1fc:	e5903004 	ldr	r3, [r0, #4]
  5eb200:	e1a00101 	lsl	r0, r1, #2
  5eb204:	e0601281 	rsb	r1, r0, r1, lsl #5
  5eb208:	e5932028 	ldr	r2, [r3, #40]
  5eb20c:	e0833002 	add	r3, r3, r2
  5eb210:	e0830001 	add	r0, r3, r1
  5eb214:	e12fff1e 	bx	lr
