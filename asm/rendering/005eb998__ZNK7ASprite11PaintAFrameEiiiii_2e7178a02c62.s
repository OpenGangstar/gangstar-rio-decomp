/* _ZNK7ASprite11PaintAFrameEiiiii
 * ASprite::PaintAFrame(int, int, int, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18794
 * Address: 0x005eb998  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 18794
 * Status: analysis listing
 */

005eb998 <_ZNK7ASprite11PaintAFrameEiiiii>:
  5eb998:	e92d0070 	push	{r4, r5, r6}
  5eb99c:	e590c004 	ldr	ip, [r0, #4]
  5eb9a0:	e0811081 	add	r1, r1, r1, lsl #1
  5eb9a4:	e59c6030 	ldr	r6, [ip, #48]
  5eb9a8:	e08c4101 	add	r4, ip, r1, lsl #2
  5eb9ac:	e59c5034 	ldr	r5, [ip, #52]
  5eb9b0:	e0844006 	add	r4, r4, r6
  5eb9b4:	e08cc005 	add	ip, ip, r5
  5eb9b8:	e5d45003 	ldrb	r5, [r4, #3]
  5eb9bc:	e5d41002 	ldrb	r1, [r4, #2]
  5eb9c0:	e1811405 	orr	r1, r1, r5, lsl #8
  5eb9c4:	e6b21071 	sxtah	r1, r2, r1
  5eb9c8:	e1a02003 	mov	r2, r3
  5eb9cc:	e59d300c 	ldr	r3, [sp, #12]
  5eb9d0:	e0811181 	add	r1, r1, r1, lsl #3
  5eb9d4:	e08c4001 	add	r4, ip, r1
  5eb9d8:	e7dc1001 	ldrb	r1, [ip, r1]
  5eb9dc:	e5d4c008 	ldrb	ip, [r4, #8]
  5eb9e0:	e5d44001 	ldrb	r4, [r4, #1]
  5eb9e4:	e1a0c20c 	lsl	ip, ip, #4
  5eb9e8:	e1811404 	orr	r1, r1, r4, lsl #8
  5eb9ec:	e59d4010 	ldr	r4, [sp, #16]
  5eb9f0:	e6efc07c 	uxtb	ip, ip
  5eb9f4:	e024c00c 	eor	ip, r4, ip
  5eb9f8:	e58dc00c 	str	ip, [sp, #12]
  5eb9fc:	e8bd0070 	pop	{r4, r5, r6}
  5eba00:	eaffffff 	b	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
