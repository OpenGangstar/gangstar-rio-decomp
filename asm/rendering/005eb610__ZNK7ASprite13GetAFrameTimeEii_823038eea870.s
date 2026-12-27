/* _ZNK7ASprite13GetAFrameTimeEii
 * ASprite::GetAFrameTime(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17808
 * Address: 0x005eb610  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 17808
 * Status: analysis listing
 */

005eb610 <_ZNK7ASprite13GetAFrameTimeEii>:
  5eb610:	e5903004 	ldr	r3, [r0, #4]
  5eb614:	e0811081 	add	r1, r1, r1, lsl #1
  5eb618:	e0831101 	add	r1, r3, r1, lsl #2
  5eb61c:	e593c030 	ldr	ip, [r3, #48]
  5eb620:	e5930034 	ldr	r0, [r3, #52]
  5eb624:	e081100c 	add	r1, r1, ip
  5eb628:	e5d1c003 	ldrb	ip, [r1, #3]
  5eb62c:	e5d11002 	ldrb	r1, [r1, #2]
  5eb630:	e181140c 	orr	r1, r1, ip, lsl #8
  5eb634:	e6b21071 	sxtah	r1, r2, r1
  5eb638:	e0811181 	add	r1, r1, r1, lsl #3
  5eb63c:	e0833001 	add	r3, r3, r1
  5eb640:	e0833000 	add	r3, r3, r0
  5eb644:	e5d30003 	ldrb	r0, [r3, #3]
  5eb648:	e5d33002 	ldrb	r3, [r3, #2]
  5eb64c:	e1830400 	orr	r0, r3, r0, lsl #8
  5eb650:	e12fff1e 	bx	lr
