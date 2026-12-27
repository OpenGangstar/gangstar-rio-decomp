/* _ZN7ASprite15GetAnimDurationEi
 * ASprite::GetAnimDuration(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7111
 * Address: 0x005eb58c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 7111
 * Status: analysis listing
 */

005eb58c <_ZN7ASprite15GetAnimDurationEi>:
  5eb58c:	e92d0030 	push	{r4, r5}
  5eb590:	e5903004 	ldr	r3, [r0, #4]
  5eb594:	e0811081 	add	r1, r1, r1, lsl #1
  5eb598:	e5932030 	ldr	r2, [r3, #48]
  5eb59c:	e0832002 	add	r2, r3, r2
  5eb5a0:	e082c101 	add	ip, r2, r1, lsl #2
  5eb5a4:	e7d22101 	ldrb	r2, [r2, r1, lsl #2]
  5eb5a8:	e5dc4001 	ldrb	r4, [ip, #1]
  5eb5ac:	e1824404 	orr	r4, r2, r4, lsl #8
  5eb5b0:	e6bf4074 	sxth	r4, r4
  5eb5b4:	e3540000 	cmp	r4, #0	; 0x0
  5eb5b8:	d3a00000 	movle	r0, #0	; 0x0
  5eb5bc:	da000011 	ble	5eb608 <_ZN7ASprite15GetAnimDurationEi+0x7c>
  5eb5c0:	e5dc5003 	ldrb	r5, [ip, #3]
  5eb5c4:	e3a00000 	mov	r0, #0	; 0x0
  5eb5c8:	e5dc2002 	ldrb	r2, [ip, #2]
  5eb5cc:	e5931034 	ldr	r1, [r3, #52]
  5eb5d0:	e1822405 	orr	r2, r2, r5, lsl #8
  5eb5d4:	e0833001 	add	r3, r3, r1
  5eb5d8:	e6bf2072 	sxth	r2, r2
  5eb5dc:	e0824004 	add	r4, r2, r4
  5eb5e0:	e0822182 	add	r2, r2, r2, lsl #3
  5eb5e4:	e0844184 	add	r4, r4, r4, lsl #3
  5eb5e8:	e0831002 	add	r1, r3, r2
  5eb5ec:	e2822009 	add	r2, r2, #9	; 0x9
  5eb5f0:	e1520004 	cmp	r2, r4
  5eb5f4:	e5d1c003 	ldrb	ip, [r1, #3]
  5eb5f8:	e5d11002 	ldrb	r1, [r1, #2]
  5eb5fc:	e181140c 	orr	r1, r1, ip, lsl #8
  5eb600:	e0800001 	add	r0, r0, r1
  5eb604:	1afffff7 	bne	5eb5e8 <_ZN7ASprite15GetAnimDurationEi+0x5c>
  5eb608:	e8bd0030 	pop	{r4, r5}
  5eb60c:	e12fff1e 	bx	lr
