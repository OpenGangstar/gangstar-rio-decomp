/* _ZNK7ASprite7GetAnimEi
 * ASprite::GetAnim(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 263
 * Address: 0x005eb1cc  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 263
 * Status: analysis listing
 */

005eb1cc <_ZNK7ASprite7GetAnimEi>:
  5eb1cc:	e5903004 	ldr	r3, [r0, #4]
  5eb1d0:	e0811081 	add	r1, r1, r1, lsl #1
  5eb1d4:	e5932030 	ldr	r2, [r3, #48]
  5eb1d8:	e0833002 	add	r3, r3, r2
  5eb1dc:	e0830101 	add	r0, r3, r1, lsl #2
  5eb1e0:	e12fff1e 	bx	lr
