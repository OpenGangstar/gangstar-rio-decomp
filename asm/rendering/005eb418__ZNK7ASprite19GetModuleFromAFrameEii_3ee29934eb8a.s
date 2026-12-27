/* _ZNK7ASprite19GetModuleFromAFrameEii
 * ASprite::GetModuleFromAFrame(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29085
 * Address: 0x005eb418  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 29085
 * Status: analysis listing
 */

005eb418 <_ZNK7ASprite19GetModuleFromAFrameEii>:
  5eb418:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5eb41c:	e5903004 	ldr	r3, [r0, #4]
  5eb420:	e1a00101 	lsl	r0, r1, #2
  5eb424:	e0600281 	rsb	r0, r0, r1, lsl #5
  5eb428:	e5934028 	ldr	r4, [r3, #40]
  5eb42c:	e0830000 	add	r0, r3, r0
  5eb430:	e593c02c 	ldr	ip, [r3, #44]
  5eb434:	e0800004 	add	r0, r0, r4
  5eb438:	e5d04015 	ldrb	r4, [r0, #21]
  5eb43c:	e5d01014 	ldrb	r1, [r0, #20]
  5eb440:	e1811404 	orr	r1, r1, r4, lsl #8
  5eb444:	e6b21071 	sxtah	r1, r2, r1
  5eb448:	e0833181 	add	r3, r3, r1, lsl #3
  5eb44c:	e083200c 	add	r2, r3, ip
  5eb450:	e7d3300c 	ldrb	r3, [r3, ip]
  5eb454:	e5d20001 	ldrb	r0, [r2, #1]
  5eb458:	e1830400 	orr	r0, r3, r0, lsl #8
  5eb45c:	e8bd0010 	pop	{r4}
  5eb460:	e12fff1e 	bx	lr
