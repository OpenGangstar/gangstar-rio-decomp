/* _ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi
 * HudElement::calculateFrameRegion(glitch::core::rect<float>&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27859
 * Address: 0x004324d8  Size: 0x1f8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27859
 * Status: analysis listing
 */

004324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>:
  4324d8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4324dc:	e24dd014 	sub	sp, sp, #20	; 0x14
  4324e0:	e1a04000 	mov	r4, r0
  4324e4:	e1e03002 	mvn	r3, r2
  4324e8:	e1a03fa3 	lsr	r3, r3, #31
  4324ec:	e58d100c 	str	r1, [sp, #12]
  4324f0:	e590002c 	ldr	r0, [r0, #44]
  4324f4:	e3500000 	cmp	r0, #0	; 0x0
  4324f8:	03a03000 	moveq	r3, #0	; 0x0
  4324fc:	e3530000 	cmp	r3, #0	; 0x0
  432500:	1a000001 	bne	43250c <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi+0x34>
  432504:	e28dd014 	add	sp, sp, #20	; 0x14
  432508:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  43250c:	e1a01002 	mov	r1, r2
  432510:	eb06e339 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  432514:	e1a07000 	mov	r7, r0
  432518:	e594002c 	ldr	r0, [r4, #44]
  43251c:	e5d75015 	ldrb	r5, [r7, #21]
  432520:	e5d73014 	ldrb	r3, [r7, #20]
  432524:	e1835405 	orr	r5, r3, r5, lsl #8
  432528:	e6bf5075 	sxth	r5, r5
  43252c:	e1a01005 	mov	r1, r5
  432530:	eb06e338 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  432534:	e1a06000 	mov	r6, r0
  432538:	e594002c 	ldr	r0, [r4, #44]
  43253c:	e5d61001 	ldrb	r1, [r6, #1]
  432540:	e5d63000 	ldrb	r3, [r6]
  432544:	e1831401 	orr	r1, r3, r1, lsl #8
  432548:	eb06e337 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  43254c:	e5d72001 	ldrb	r2, [r7, #1]
  432550:	e5d73000 	ldrb	r3, [r7]
  432554:	e5d6c005 	ldrb	ip, [r6, #5]
  432558:	e5d6b003 	ldrb	fp, [r6, #3]
  43255c:	e1833402 	orr	r3, r3, r2, lsl #8
  432560:	e5d68002 	ldrb	r8, [r6, #2]
  432564:	e5d62004 	ldrb	r2, [r6, #4]
  432568:	e6bf3073 	sxth	r3, r3
  43256c:	e188b40b 	orr	fp, r8, fp, lsl #8
  432570:	e3530001 	cmp	r3, #1	; 0x1
  432574:	e182c40c 	orr	ip, r2, ip, lsl #8
  432578:	e6bfb07b 	sxth	fp, fp
  43257c:	e6bfc07c 	sxth	ip, ip
  432580:	e5d01009 	ldrb	r1, [r0, #9]
  432584:	e5d06007 	ldrb	r6, [r0, #7]
  432588:	e5d02006 	ldrb	r2, [r0, #6]
  43258c:	e5d03008 	ldrb	r3, [r0, #8]
  432590:	e1822406 	orr	r2, r2, r6, lsl #8
  432594:	e58dc000 	str	ip, [sp]
  432598:	e1833401 	orr	r3, r3, r1, lsl #8
  43259c:	e6bb2072 	sxtah	r2, fp, r2
  4325a0:	e6bc3073 	sxtah	r3, ip, r3
  4325a4:	e58d2008 	str	r2, [sp, #8]
  4325a8:	e58d3004 	str	r3, [sp, #4]
  4325ac:	da000039 	ble	432698 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi+0x1c0>
  4325b0:	e3a06001 	mov	r6, #1	; 0x1
  4325b4:	e1a09007 	mov	r9, r7
  4325b8:	e2855001 	add	r5, r5, #1	; 0x1
  4325bc:	e594002c 	ldr	r0, [r4, #44]
  4325c0:	e1a01005 	mov	r1, r5
  4325c4:	e2866001 	add	r6, r6, #1	; 0x1
  4325c8:	eb06e312 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  4325cc:	e1a07000 	mov	r7, r0
  4325d0:	e594002c 	ldr	r0, [r4, #44]
  4325d4:	e5d7e003 	ldrb	lr, [r7, #3]
  4325d8:	e5d73002 	ldrb	r3, [r7, #2]
  4325dc:	e5d71005 	ldrb	r1, [r7, #5]
  4325e0:	e5d72004 	ldrb	r2, [r7, #4]
  4325e4:	e183340e 	orr	r3, r3, lr, lsl #8
  4325e8:	e5d7c001 	ldrb	ip, [r7, #1]
  4325ec:	e1822401 	orr	r2, r2, r1, lsl #8
  4325f0:	e6bf3073 	sxth	r3, r3
  4325f4:	e5d71000 	ldrb	r1, [r7]
  4325f8:	e15b0003 	cmp	fp, r3
  4325fc:	a1a0b003 	movge	fp, r3
  432600:	e59d3000 	ldr	r3, [sp]
  432604:	e6bf2072 	sxth	r2, r2
  432608:	e181140c 	orr	r1, r1, ip, lsl #8
  43260c:	e1530002 	cmp	r3, r2
  432610:	a1a03002 	movge	r3, r2
  432614:	e58d3000 	str	r3, [sp]
  432618:	eb06e303 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  43261c:	e5d7c005 	ldrb	ip, [r7, #5]
  432620:	e5d71002 	ldrb	r1, [r7, #2]
  432624:	e5d72004 	ldrb	r2, [r7, #4]
  432628:	e5d9a001 	ldrb	sl, [r9, #1]
  43262c:	e5d98000 	ldrb	r8, [r9]
  432630:	e182240c 	orr	r2, r2, ip, lsl #8
  432634:	e188840a 	orr	r8, r8, sl, lsl #8
  432638:	e6bf2072 	sxth	r2, r2
  43263c:	e6bf8078 	sxth	r8, r8
  432640:	e1a03000 	mov	r3, r0
  432644:	e5d70003 	ldrb	r0, [r7, #3]
  432648:	e5d3c006 	ldrb	ip, [r3, #6]
  43264c:	e1811400 	orr	r1, r1, r0, lsl #8
  432650:	e5d30009 	ldrb	r0, [r3, #9]
  432654:	e5d37007 	ldrb	r7, [r3, #7]
  432658:	e5d33008 	ldrb	r3, [r3, #8]
  43265c:	e6bf1071 	sxth	r1, r1
  432660:	e1830400 	orr	r0, r3, r0, lsl #8
  432664:	e18cc407 	orr	ip, ip, r7, lsl #8
  432668:	e6b20070 	sxtah	r0, r2, r0
  43266c:	e59d3004 	ldr	r3, [sp, #4]
  432670:	e59d2008 	ldr	r2, [sp, #8]
  432674:	e6b1c07c 	sxtah	ip, r1, ip
  432678:	e1530000 	cmp	r3, r0
  43267c:	b1a03000 	movlt	r3, r0
  432680:	e58d3004 	str	r3, [sp, #4]
  432684:	e152000c 	cmp	r2, ip
  432688:	b1a0200c 	movlt	r2, ip
  43268c:	e1580006 	cmp	r8, r6
  432690:	e58d2008 	str	r2, [sp, #8]
  432694:	caffffc7 	bgt	4325b8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi+0xe0>
  432698:	ee06ba90 	fmsr	s13, fp
  43269c:	eeb87ae6 	fsitos	s14, s13
  4326a0:	eddd6a00 	flds	s13, [sp]
  4326a4:	e59d200c 	ldr	r2, [sp, #12]
  4326a8:	eef87ae6 	fsitos	s15, s13
  4326ac:	ed827a00 	fsts	s14, [r2]
  4326b0:	eddd6a02 	flds	s13, [sp, #8]
  4326b4:	edc27a01 	fsts	s15, [r2, #4]
  4326b8:	eeb87ae6 	fsitos	s14, s13
  4326bc:	eddd6a01 	flds	s13, [sp, #4]
  4326c0:	eef87ae6 	fsitos	s15, s13
  4326c4:	ed827a02 	fsts	s14, [r2, #8]
  4326c8:	edc27a03 	fsts	s15, [r2, #12]
  4326cc:	eaffff8c 	b	432504 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi+0x2c>
