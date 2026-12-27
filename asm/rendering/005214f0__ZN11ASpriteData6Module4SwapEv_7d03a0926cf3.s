/* _ZN11ASpriteData6Module4SwapEv
 * ASpriteData::Module::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24185
 * Address: 0x005214f0  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24185
 * Status: analysis listing
 */

005214f0 <_ZN11ASpriteData6Module4SwapEv>:
  5214f0:	e92d4030 	push	{r4, r5, lr}
  5214f4:	e5d03000 	ldrb	r3, [r0]
  5214f8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5214fc:	e1a04000 	mov	r4, r0
  521500:	e3530000 	cmp	r3, #0	; 0x0
  521504:	1a000054 	bne	52165c <_ZN11ASpriteData6Module4SwapEv+0x16c>
  521508:	e3a03001 	mov	r3, #1	; 0x1
  52150c:	e58d3004 	str	r3, [sp, #4]
  521510:	e3530000 	cmp	r3, #0	; 0x0
  521514:	1a000010 	bne	52155c <_ZN11ASpriteData6Module4SwapEv+0x6c>
  521518:	e2803003 	add	r3, r0, #3	; 0x3
  52151c:	e2802002 	add	r2, r0, #2	; 0x2
  521520:	e5d20001 	ldrb	r0, [r2, #1]
  521524:	e1530002 	cmp	r3, r2
  521528:	e5531001 	ldrb	r1, [r3, #-1]
  52152c:	e1a05003 	mov	r5, r3
  521530:	e0201001 	eor	r1, r0, r1
  521534:	e5431001 	strb	r1, [r3, #-1]
  521538:	e5d20001 	ldrb	r0, [r2, #1]
  52153c:	e0211000 	eor	r1, r1, r0
  521540:	e5c21001 	strb	r1, [r2, #1]
  521544:	e5530001 	ldrb	r0, [r3, #-1]
  521548:	e2422001 	sub	r2, r2, #1	; 0x1
  52154c:	e0211000 	eor	r1, r1, r0
  521550:	e5431001 	strb	r1, [r3, #-1]
  521554:	e2833001 	add	r3, r3, #1	; 0x1
  521558:	3afffff0 	bcc	521520 <_ZN11ASpriteData6Module4SwapEv+0x30>
  52155c:	e3a03001 	mov	r3, #1	; 0x1
  521560:	e58d3004 	str	r3, [sp, #4]
  521564:	e3530000 	cmp	r3, #0	; 0x0
  521568:	1a000010 	bne	5215b0 <_ZN11ASpriteData6Module4SwapEv+0xc0>
  52156c:	e2843005 	add	r3, r4, #5	; 0x5
  521570:	e2842004 	add	r2, r4, #4	; 0x4
  521574:	e5d20001 	ldrb	r0, [r2, #1]
  521578:	e1530002 	cmp	r3, r2
  52157c:	e5531001 	ldrb	r1, [r3, #-1]
  521580:	e1a05003 	mov	r5, r3
  521584:	e0201001 	eor	r1, r0, r1
  521588:	e5431001 	strb	r1, [r3, #-1]
  52158c:	e5d20001 	ldrb	r0, [r2, #1]
  521590:	e0211000 	eor	r1, r1, r0
  521594:	e5c21001 	strb	r1, [r2, #1]
  521598:	e5530001 	ldrb	r0, [r3, #-1]
  52159c:	e2422001 	sub	r2, r2, #1	; 0x1
  5215a0:	e0211000 	eor	r1, r1, r0
  5215a4:	e5431001 	strb	r1, [r3, #-1]
  5215a8:	e2833001 	add	r3, r3, #1	; 0x1
  5215ac:	3afffff0 	bcc	521574 <_ZN11ASpriteData6Module4SwapEv+0x84>
  5215b0:	e3a03001 	mov	r3, #1	; 0x1
  5215b4:	e58d3004 	str	r3, [sp, #4]
  5215b8:	e3530000 	cmp	r3, #0	; 0x0
  5215bc:	1a000010 	bne	521604 <_ZN11ASpriteData6Module4SwapEv+0x114>
  5215c0:	e2843007 	add	r3, r4, #7	; 0x7
  5215c4:	e2842006 	add	r2, r4, #6	; 0x6
  5215c8:	e5d20001 	ldrb	r0, [r2, #1]
  5215cc:	e1520003 	cmp	r2, r3
  5215d0:	e5531001 	ldrb	r1, [r3, #-1]
  5215d4:	e1a05002 	mov	r5, r2
  5215d8:	e0201001 	eor	r1, r0, r1
  5215dc:	e5431001 	strb	r1, [r3, #-1]
  5215e0:	e5d20001 	ldrb	r0, [r2, #1]
  5215e4:	e0211000 	eor	r1, r1, r0
  5215e8:	e5c21001 	strb	r1, [r2, #1]
  5215ec:	e5530001 	ldrb	r0, [r3, #-1]
  5215f0:	e2422001 	sub	r2, r2, #1	; 0x1
  5215f4:	e0211000 	eor	r1, r1, r0
  5215f8:	e5431001 	strb	r1, [r3, #-1]
  5215fc:	e2833001 	add	r3, r3, #1	; 0x1
  521600:	8afffff0 	bhi	5215c8 <_ZN11ASpriteData6Module4SwapEv+0xd8>
  521604:	e3a03001 	mov	r3, #1	; 0x1
  521608:	e58d3004 	str	r3, [sp, #4]
  52160c:	e3530000 	cmp	r3, #0	; 0x0
  521610:	1a00000f 	bne	521654 <_ZN11ASpriteData6Module4SwapEv+0x164>
  521614:	e2843008 	add	r3, r4, #8	; 0x8
  521618:	e2844009 	add	r4, r4, #9	; 0x9
  52161c:	e5d31001 	ldrb	r1, [r3, #1]
  521620:	e1530004 	cmp	r3, r4
  521624:	e5542001 	ldrb	r2, [r4, #-1]
  521628:	e0212002 	eor	r2, r1, r2
  52162c:	e5442001 	strb	r2, [r4, #-1]
  521630:	e5d31001 	ldrb	r1, [r3, #1]
  521634:	e0222001 	eor	r2, r2, r1
  521638:	e5c32001 	strb	r2, [r3, #1]
  52163c:	e5541001 	ldrb	r1, [r4, #-1]
  521640:	e2433001 	sub	r3, r3, #1	; 0x1
  521644:	e0222001 	eor	r2, r2, r1
  521648:	e5442001 	strb	r2, [r4, #-1]
  52164c:	e2844001 	add	r4, r4, #1	; 0x1
  521650:	8afffff1 	bhi	52161c <_ZN11ASpriteData6Module4SwapEv+0x12c>
  521654:	e28dd00c 	add	sp, sp, #12	; 0xc
  521658:	e8bd8030 	pop	{r4, r5, pc}
  52165c:	e2800001 	add	r0, r0, #1	; 0x1
  521660:	eb009a58 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  521664:	eaffffd1 	b	5215b0 <_ZN11ASpriteData6Module4SwapEv+0xc0>
