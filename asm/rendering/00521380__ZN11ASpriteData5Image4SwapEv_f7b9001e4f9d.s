/* _ZN11ASpriteData5Image4SwapEv
 * ASpriteData::Image::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18782
 * Address: 0x00521380  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18782
 * Status: analysis listing
 */

00521380 <_ZN11ASpriteData5Image4SwapEv>:
  521380:	e3a03001 	mov	r3, #1	; 0x1
  521384:	e92d0030 	push	{r4, r5}
  521388:	e3530000 	cmp	r3, #0	; 0x0
  52138c:	e24dd008 	sub	sp, sp, #8	; 0x8
  521390:	e58d3004 	str	r3, [sp, #4]
  521394:	1a000011 	bne	5213e0 <_ZN11ASpriteData5Image4SwapEv+0x60>
  521398:	e0803003 	add	r3, r0, r3
  52139c:	e2802002 	add	r2, r0, #2	; 0x2
  5213a0:	e5d2c001 	ldrb	ip, [r2, #1]
  5213a4:	e1530002 	cmp	r3, r2
  5213a8:	e5531001 	ldrb	r1, [r3, #-1]
  5213ac:	e1a05003 	mov	r5, r3
  5213b0:	e1a04002 	mov	r4, r2
  5213b4:	e02c1001 	eor	r1, ip, r1
  5213b8:	e5431001 	strb	r1, [r3, #-1]
  5213bc:	e5d2c001 	ldrb	ip, [r2, #1]
  5213c0:	e021100c 	eor	r1, r1, ip
  5213c4:	e5c21001 	strb	r1, [r2, #1]
  5213c8:	e553c001 	ldrb	ip, [r3, #-1]
  5213cc:	e2422001 	sub	r2, r2, #1	; 0x1
  5213d0:	e021100c 	eor	r1, r1, ip
  5213d4:	e5431001 	strb	r1, [r3, #-1]
  5213d8:	e2833001 	add	r3, r3, #1	; 0x1
  5213dc:	3affffef 	bcc	5213a0 <_ZN11ASpriteData5Image4SwapEv+0x20>
  5213e0:	e3a03001 	mov	r3, #1	; 0x1
  5213e4:	e58d3004 	str	r3, [sp, #4]
  5213e8:	e3530000 	cmp	r3, #0	; 0x0
  5213ec:	1a000011 	bne	521438 <_ZN11ASpriteData5Image4SwapEv+0xb8>
  5213f0:	e2803005 	add	r3, r0, #5	; 0x5
  5213f4:	e2802006 	add	r2, r0, #6	; 0x6
  5213f8:	e5d2c001 	ldrb	ip, [r2, #1]
  5213fc:	e1530002 	cmp	r3, r2
  521400:	e5531001 	ldrb	r1, [r3, #-1]
  521404:	e1a05003 	mov	r5, r3
  521408:	e1a04002 	mov	r4, r2
  52140c:	e02c1001 	eor	r1, ip, r1
  521410:	e5431001 	strb	r1, [r3, #-1]
  521414:	e5d2c001 	ldrb	ip, [r2, #1]
  521418:	e021100c 	eor	r1, r1, ip
  52141c:	e5c21001 	strb	r1, [r2, #1]
  521420:	e553c001 	ldrb	ip, [r3, #-1]
  521424:	e2422001 	sub	r2, r2, #1	; 0x1
  521428:	e021100c 	eor	r1, r1, ip
  52142c:	e5431001 	strb	r1, [r3, #-1]
  521430:	e2833001 	add	r3, r3, #1	; 0x1
  521434:	3affffef 	bcc	5213f8 <_ZN11ASpriteData5Image4SwapEv+0x78>
  521438:	e3a03001 	mov	r3, #1	; 0x1
  52143c:	e58d3004 	str	r3, [sp, #4]
  521440:	e3530000 	cmp	r3, #0	; 0x0
  521444:	1a000011 	bne	521490 <_ZN11ASpriteData5Image4SwapEv+0x110>
  521448:	e2803009 	add	r3, r0, #9	; 0x9
  52144c:	e280200a 	add	r2, r0, #10	; 0xa
  521450:	e5d2c001 	ldrb	ip, [r2, #1]
  521454:	e1530002 	cmp	r3, r2
  521458:	e5531001 	ldrb	r1, [r3, #-1]
  52145c:	e1a05003 	mov	r5, r3
  521460:	e1a04002 	mov	r4, r2
  521464:	e02c1001 	eor	r1, ip, r1
  521468:	e5431001 	strb	r1, [r3, #-1]
  52146c:	e5d2c001 	ldrb	ip, [r2, #1]
  521470:	e021100c 	eor	r1, r1, ip
  521474:	e5c21001 	strb	r1, [r2, #1]
  521478:	e553c001 	ldrb	ip, [r3, #-1]
  52147c:	e2422001 	sub	r2, r2, #1	; 0x1
  521480:	e021100c 	eor	r1, r1, ip
  521484:	e5431001 	strb	r1, [r3, #-1]
  521488:	e2833001 	add	r3, r3, #1	; 0x1
  52148c:	3affffef 	bcc	521450 <_ZN11ASpriteData5Image4SwapEv+0xd0>
  521490:	e3a03001 	mov	r3, #1	; 0x1
  521494:	e58d3004 	str	r3, [sp, #4]
  521498:	e3530000 	cmp	r3, #0	; 0x0
  52149c:	1a000010 	bne	5214e4 <_ZN11ASpriteData5Image4SwapEv+0x164>
  5214a0:	e280300e 	add	r3, r0, #14	; 0xe
  5214a4:	e280000d 	add	r0, r0, #13	; 0xd
  5214a8:	e5d31001 	ldrb	r1, [r3, #1]
  5214ac:	e1530000 	cmp	r3, r0
  5214b0:	e5502001 	ldrb	r2, [r0, #-1]
  5214b4:	e1a04003 	mov	r4, r3
  5214b8:	e0212002 	eor	r2, r1, r2
  5214bc:	e5402001 	strb	r2, [r0, #-1]
  5214c0:	e5d31001 	ldrb	r1, [r3, #1]
  5214c4:	e0222001 	eor	r2, r2, r1
  5214c8:	e5c32001 	strb	r2, [r3, #1]
  5214cc:	e5501001 	ldrb	r1, [r0, #-1]
  5214d0:	e2433001 	sub	r3, r3, #1	; 0x1
  5214d4:	e0222001 	eor	r2, r2, r1
  5214d8:	e5402001 	strb	r2, [r0, #-1]
  5214dc:	e2800001 	add	r0, r0, #1	; 0x1
  5214e0:	8afffff0 	bhi	5214a8 <_ZN11ASpriteData5Image4SwapEv+0x128>
  5214e4:	e28dd008 	add	sp, sp, #8	; 0x8
  5214e8:	e8bd0030 	pop	{r4, r5}
  5214ec:	e12fff1e 	bx	lr
