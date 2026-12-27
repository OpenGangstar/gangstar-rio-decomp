/* _ZNK7ASprite24GetAnimFrameBoundingRectEii
 * ASprite::GetAnimFrameBoundingRect(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17104
 * Address: 0x005eb4a8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 17104
 * Status: analysis listing
 */

005eb4a8 <_ZNK7ASprite24GetAnimFrameBoundingRectEii>:
  5eb4a8:	e92d4010 	push	{r4, lr}
  5eb4ac:	e1a04000 	mov	r4, r0
  5eb4b0:	ebffffeb 	bl	5eb464 <_ZNK7ASprite18GetFrameFromAFrameEii>
  5eb4b4:	e1a01000 	mov	r1, r0
  5eb4b8:	e1a00004 	mov	r0, r4
  5eb4bc:	e8bd4010 	pop	{r4, lr}
  5eb4c0:	eaffffff 	b	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
