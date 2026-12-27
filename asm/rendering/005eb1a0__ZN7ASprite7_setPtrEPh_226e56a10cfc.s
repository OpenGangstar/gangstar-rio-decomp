/* _ZN7ASprite7_setPtrEPh
 * ASprite::_setPtr(unsigned char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27502
 * Address: 0x005eb1a0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 27502
 * Status: analysis listing
 */

005eb1a0 <_ZN7ASprite7_setPtrEPh>:
  5eb1a0:	e3510000 	cmp	r1, #0	; 0x0
  5eb1a4:	e5801004 	str	r1, [r0, #4]
  5eb1a8:	012fff1e 	bxeq	lr
  5eb1ac:	e1a00001 	mov	r0, r1
  5eb1b0:	eafcd57d 	b	5207ac <_ZN11ASpriteData4SwapEv>
