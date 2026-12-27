/* _ZNK7ASprite9GetAFrameEi
 * ASprite::GetAFrame(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15656
 * Address: 0x005eb1e4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 15656
 * Status: analysis listing
 */

005eb1e4 <_ZNK7ASprite9GetAFrameEi>:
  5eb1e4:	e5903004 	ldr	r3, [r0, #4]
  5eb1e8:	e0811181 	add	r1, r1, r1, lsl #3
  5eb1ec:	e5932034 	ldr	r2, [r3, #52]
  5eb1f0:	e0833002 	add	r3, r3, r2
  5eb1f4:	e0830001 	add	r0, r3, r1
  5eb1f8:	e12fff1e 	bx	lr
