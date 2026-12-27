/* _ZNK7ASprite20GetFrameBoundingRectEi
 * ASprite::GetFrameBoundingRect(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23374
 * Address: 0x005eb4c4  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 23374
 * Status: analysis listing
 */

005eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>:
  5eb4c4:	e92d4010 	push	{r4, lr}
  5eb4c8:	ebffff4b 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  5eb4cc:	e2800004 	add	r0, r0, #4	; 0x4
  5eb4d0:	e8bd8010 	pop	{r4, pc}
