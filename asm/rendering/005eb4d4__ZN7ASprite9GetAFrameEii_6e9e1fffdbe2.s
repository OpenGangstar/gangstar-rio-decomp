/* _ZN7ASprite9GetAFrameEii
 * ASprite::GetAFrame(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3023
 * Address: 0x005eb4d4  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 3023
 * Status: analysis listing
 */

005eb4d4 <_ZN7ASprite9GetAFrameEii>:
  5eb4d4:	e92d00f0 	push	{r4, r5, r6, r7}
  5eb4d8:	e5903004 	ldr	r3, [r0, #4]
  5eb4dc:	e0811081 	add	r1, r1, r1, lsl #1
  5eb4e0:	e593c030 	ldr	ip, [r3, #48]
  5eb4e4:	e083c00c 	add	ip, r3, ip
  5eb4e8:	e08c0101 	add	r0, ip, r1, lsl #2
  5eb4ec:	e7dc1101 	ldrb	r1, [ip, r1, lsl #2]
  5eb4f0:	e5d07001 	ldrb	r7, [r0, #1]
  5eb4f4:	e1817407 	orr	r7, r1, r7, lsl #8
  5eb4f8:	e6bf7077 	sxth	r7, r7
  5eb4fc:	e3570000 	cmp	r7, #0	; 0x0
  5eb500:	da00001e 	ble	5eb580 <_ZN7ASprite9GetAFrameEii+0xac>
  5eb504:	e5d0c003 	ldrb	ip, [r0, #3]
  5eb508:	e5d01002 	ldrb	r1, [r0, #2]
  5eb50c:	e5930034 	ldr	r0, [r3, #52]
  5eb510:	e181140c 	orr	r1, r1, ip, lsl #8
  5eb514:	e0833000 	add	r3, r3, r0
  5eb518:	e6bf1071 	sxth	r1, r1
  5eb51c:	e0810181 	add	r0, r1, r1, lsl #3
  5eb520:	e0830000 	add	r0, r3, r0
  5eb524:	e5d0c003 	ldrb	ip, [r0, #3]
  5eb528:	e5d00002 	ldrb	r0, [r0, #2]
  5eb52c:	e180c40c 	orr	ip, r0, ip, lsl #8
  5eb530:	e152000c 	cmp	r2, ip
  5eb534:	b3a00000 	movlt	r0, #0	; 0x0
  5eb538:	ba000011 	blt	5eb584 <_ZN7ASprite9GetAFrameEii+0xb0>
  5eb53c:	e0876001 	add	r6, r7, r1
  5eb540:	e2811001 	add	r1, r1, #1	; 0x1
  5eb544:	e3a00000 	mov	r0, #0	; 0x0
  5eb548:	e0811181 	add	r1, r1, r1, lsl #3
  5eb54c:	e0866186 	add	r6, r6, r6, lsl #3
  5eb550:	ea000005 	b	5eb56c <_ZN7ASprite9GetAFrameEii+0x98>
  5eb554:	e5d45003 	ldrb	r5, [r4, #3]
  5eb558:	e5d44002 	ldrb	r4, [r4, #2]
  5eb55c:	e1844405 	orr	r4, r4, r5, lsl #8
  5eb560:	e08cc004 	add	ip, ip, r4
  5eb564:	e15c0002 	cmp	ip, r2
  5eb568:	ca000005 	bgt	5eb584 <_ZN7ASprite9GetAFrameEii+0xb0>
  5eb56c:	e1510006 	cmp	r1, r6
  5eb570:	e0834001 	add	r4, r3, r1
  5eb574:	e2800001 	add	r0, r0, #1	; 0x1
  5eb578:	e2811009 	add	r1, r1, #9	; 0x9
  5eb57c:	1afffff4 	bne	5eb554 <_ZN7ASprite9GetAFrameEii+0x80>
  5eb580:	e2470001 	sub	r0, r7, #1	; 0x1
  5eb584:	e8bd00f0 	pop	{r4, r5, r6, r7}
  5eb588:	e12fff1e 	bx	lr
