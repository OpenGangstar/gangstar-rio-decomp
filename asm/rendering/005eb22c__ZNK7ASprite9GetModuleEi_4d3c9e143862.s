/* _ZNK7ASprite9GetModuleEi
 * ASprite::GetModule(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14644
 * Address: 0x005eb22c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 14644
 * Status: analysis listing
 */

005eb22c <_ZNK7ASprite9GetModuleEi>:
  5eb22c:	e5903004 	ldr	r3, [r0, #4]
  5eb230:	e0811101 	add	r1, r1, r1, lsl #2
  5eb234:	e5932020 	ldr	r2, [r3, #32]
  5eb238:	e0833002 	add	r3, r3, r2
  5eb23c:	e0830081 	add	r0, r3, r1, lsl #1
  5eb240:	e12fff1e 	bx	lr
