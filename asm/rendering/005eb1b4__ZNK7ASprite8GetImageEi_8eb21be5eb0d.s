/* _ZNK7ASprite8GetImageEi
 * ASprite::GetImage(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1166
 * Address: 0x005eb1b4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 1166
 * Status: analysis listing
 */

005eb1b4 <_ZNK7ASprite8GetImageEi>:
  5eb1b4:	e5903004 	ldr	r3, [r0, #4]
  5eb1b8:	e0811101 	add	r1, r1, r1, lsl #2
  5eb1bc:	e593201c 	ldr	r2, [r3, #28]
  5eb1c0:	e0833002 	add	r3, r3, r2
  5eb1c4:	e0830101 	add	r0, r3, r1, lsl #2
  5eb1c8:	e12fff1e 	bx	lr
