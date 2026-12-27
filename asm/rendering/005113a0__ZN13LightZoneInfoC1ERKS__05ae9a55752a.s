/* _ZN13LightZoneInfoC1ERKS_
 * LightZoneInfo::LightZoneInfo(LightZoneInfo const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5939
 * Address: 0x005113a0  Size: 0x45c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5939
 * Status: analysis listing
 */

005113a0 <_ZN13LightZoneInfoC1ERKS_>:
  5113a0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5113a4:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5113a8:	e59f7444 	ldr	r7, [pc, #1092]	; 5117f4 <_ZN13LightZoneInfoC1ERKS_+0x454>
  5113ac:	e58d100c 	str	r1, [sp, #12]
  5113b0:	e58d0008 	str	r0, [sp, #8]
  5113b4:	e08f7007 	add	r7, pc, r7
  5113b8:	e5913000 	ldr	r3, [r1]
  5113bc:	e5803000 	str	r3, [r0]
  5113c0:	e5914004 	ldr	r4, [r1, #4]
  5113c4:	e244400c 	sub	r4, r4, #12	; 0xc
  5113c8:	e5943008 	ldr	r3, [r4, #8]
  5113cc:	e3530000 	cmp	r3, #0	; 0x0
  5113d0:	ba0000f8 	blt	5117b8 <_ZN13LightZoneInfoC1ERKS_+0x418>
  5113d4:	e59f341c 	ldr	r3, [pc, #1052]	; 5117f8 <_ZN13LightZoneInfoC1ERKS_+0x458>
  5113d8:	e7973003 	ldr	r3, [r7, r3]
  5113dc:	e1540003 	cmp	r4, r3
  5113e0:	1a0000f9 	bne	5117cc <_ZN13LightZoneInfoC1ERKS_+0x42c>
  5113e4:	e284000c 	add	r0, r4, #12	; 0xc
  5113e8:	e59d1008 	ldr	r1, [sp, #8]
  5113ec:	e3a03000 	mov	r3, #0	; 0x0
  5113f0:	e5810004 	str	r0, [r1, #4]
  5113f4:	e59db00c 	ldr	fp, [sp, #12]
  5113f8:	e5db2008 	ldrb	r2, [fp, #8]
  5113fc:	e5c12008 	strb	r2, [r1, #8]
  511400:	e59b1010 	ldr	r1, [fp, #16]
  511404:	e59b200c 	ldr	r2, [fp, #12]
  511408:	e59d0008 	ldr	r0, [sp, #8]
  51140c:	e0622001 	rsb	r2, r2, r1
  511410:	e1b05142 	asrs	r5, r2, #2
  511414:	e5803014 	str	r3, [r0, #20]
  511418:	e580300c 	str	r3, [r0, #12]
  51141c:	01a04005 	moveq	r4, r5
  511420:	e5803010 	str	r3, [r0, #16]
  511424:	0a000005 	beq	511440 <_ZN13LightZoneInfoC1ERKS_+0xa0>
  511428:	e3750107 	cmn	r5, #-1073741823	; 0xc0000001
  51142c:	8a0000ef 	bhi	5117f0 <_ZN13LightZoneInfoC1ERKS_+0x450>
  511430:	e1a05105 	lsl	r5, r5, #2
  511434:	e1a00005 	mov	r0, r5
  511438:	ebf9ec87 	bl	38c65c <_Znwj>
  51143c:	e1a04000 	mov	r4, r0
  511440:	e59d1008 	ldr	r1, [sp, #8]
  511444:	e0845005 	add	r5, r4, r5
  511448:	e581400c 	str	r4, [r1, #12]
  51144c:	e5815014 	str	r5, [r1, #20]
  511450:	e5814010 	str	r4, [r1, #16]
  511454:	e59d200c 	ldr	r2, [sp, #12]
  511458:	e592500c 	ldr	r5, [r2, #12]
  51145c:	e5926010 	ldr	r6, [r2, #16]
  511460:	e1550006 	cmp	r5, r6
  511464:	0a000011 	beq	5114b0 <_ZN13LightZoneInfoC1ERKS_+0x110>
  511468:	e59f8388 	ldr	r8, [pc, #904]	; 5117f8 <_ZN13LightZoneInfoC1ERKS_+0x458>
  51146c:	e28d9020 	add	r9, sp, #32	; 0x20
  511470:	e3540000 	cmp	r4, #0	; 0x0
  511474:	0a000009 	beq	5114a0 <_ZN13LightZoneInfoC1ERKS_+0x100>
  511478:	e595a000 	ldr	sl, [r5]
  51147c:	e24aa00c 	sub	sl, sl, #12	; 0xc
  511480:	e59a3008 	ldr	r3, [sl, #8]
  511484:	e3530000 	cmp	r3, #0	; 0x0
  511488:	ba0000c5 	blt	5117a4 <_ZN13LightZoneInfoC1ERKS_+0x404>
  51148c:	e7973008 	ldr	r3, [r7, r8]
  511490:	e15a0003 	cmp	sl, r3
  511494:	1a0000d0 	bne	5117dc <_ZN13LightZoneInfoC1ERKS_+0x43c>
  511498:	e28a000c 	add	r0, sl, #12	; 0xc
  51149c:	e5840000 	str	r0, [r4]
  5114a0:	e2855004 	add	r5, r5, #4	; 0x4
  5114a4:	e2844004 	add	r4, r4, #4	; 0x4
  5114a8:	e1560005 	cmp	r6, r5
  5114ac:	1affffef 	bne	511470 <_ZN13LightZoneInfoC1ERKS_+0xd0>
  5114b0:	e59d3008 	ldr	r3, [sp, #8]
  5114b4:	e3a02000 	mov	r2, #0	; 0x0
  5114b8:	e5834010 	str	r4, [r3, #16]
  5114bc:	e59db00c 	ldr	fp, [sp, #12]
  5114c0:	e59d0008 	ldr	r0, [sp, #8]
  5114c4:	e59b101c 	ldr	r1, [fp, #28]
  5114c8:	e59b3018 	ldr	r3, [fp, #24]
  5114cc:	e5802020 	str	r2, [r0, #32]
  5114d0:	e0633001 	rsb	r3, r3, r1
  5114d4:	e5802018 	str	r2, [r0, #24]
  5114d8:	e580201c 	str	r2, [r0, #28]
  5114dc:	e1a031c3 	asr	r3, r3, #3
  5114e0:	e0832183 	add	r2, r3, r3, lsl #3
  5114e4:	e0833082 	add	r3, r3, r2, lsl #1
  5114e8:	e0633483 	rsb	r3, r3, r3, lsl #9
  5114ec:	e0833903 	add	r3, r3, r3, lsl #18
  5114f0:	e2635000 	rsb	r5, r3, #0	; 0x0
  5114f4:	e3550000 	cmp	r5, #0	; 0x0
  5114f8:	01a04005 	moveq	r4, r5
  5114fc:	0a000008 	beq	511524 <_ZN13LightZoneInfoC1ERKS_+0x184>
  511500:	e306384b 	movw	r3, #26699	; 0x684b
  511504:	e340312f 	movt	r3, #303	; 0x12f
  511508:	e1550003 	cmp	r5, r3
  51150c:	8a0000b7 	bhi	5117f0 <_ZN13LightZoneInfoC1ERKS_+0x450>
  511510:	e3a030d8 	mov	r3, #216	; 0xd8
  511514:	e0050593 	mul	r5, r3, r5
  511518:	e1a00005 	mov	r0, r5
  51151c:	ebf9ec4e 	bl	38c65c <_Znwj>
  511520:	e1a04000 	mov	r4, r0
  511524:	e59d1008 	ldr	r1, [sp, #8]
  511528:	e0845005 	add	r5, r4, r5
  51152c:	e5814018 	str	r4, [r1, #24]
  511530:	e5815020 	str	r5, [r1, #32]
  511534:	e581401c 	str	r4, [r1, #28]
  511538:	e59d200c 	ldr	r2, [sp, #12]
  51153c:	e5925018 	ldr	r5, [r2, #24]
  511540:	e592301c 	ldr	r3, [r2, #28]
  511544:	e1550003 	cmp	r5, r3
  511548:	e58d3010 	str	r3, [sp, #16]
  51154c:	0a00008c 	beq	511784 <_ZN13LightZoneInfoC1ERKS_+0x3e4>
  511550:	e306bdb7 	movw	fp, #28087	; 0x6db7
  511554:	e3060db7 	movw	r0, #28087	; 0x6db7
  511558:	e3091249 	movw	r1, #37449	; 0x9249
  51155c:	e34bb6db 	movt	fp, #46811	; 0xb6db
  511560:	e34306db 	movt	r0, #14043	; 0x36db
  511564:	e3401924 	movt	r1, #2340	; 0x924
  511568:	e58db014 	str	fp, [sp, #20]
  51156c:	e58d0018 	str	r0, [sp, #24]
  511570:	e58d101c 	str	r1, [sp, #28]
  511574:	e3540000 	cmp	r4, #0	; 0x0
  511578:	0a00007c 	beq	511770 <_ZN13LightZoneInfoC1ERKS_+0x3d0>
  51157c:	e5953000 	ldr	r3, [r5]
  511580:	e5843000 	str	r3, [r4]
  511584:	e1c520d8 	ldrd	r2, [r5, #8]
  511588:	e1c420f8 	strd	r2, [r4, #8]
  51158c:	e3a02000 	mov	r2, #0	; 0x0
  511590:	e5953010 	ldr	r3, [r5, #16]
  511594:	e5956014 	ldr	r6, [r5, #20]
  511598:	e5842010 	str	r2, [r4, #16]
  51159c:	e0636006 	rsb	r6, r3, r6
  5115a0:	e5842014 	str	r2, [r4, #20]
  5115a4:	e5842018 	str	r2, [r4, #24]
  5115a8:	e59d3014 	ldr	r3, [sp, #20]
  5115ac:	e1a06146 	asr	r6, r6, #2
  5115b0:	e0060693 	mul	r6, r3, r6
  5115b4:	e1560002 	cmp	r6, r2
  5115b8:	01a06002 	moveq	r6, r2
  5115bc:	01a00006 	moveq	r0, r6
  5115c0:	0a000006 	beq	5115e0 <_ZN13LightZoneInfoC1ERKS_+0x240>
  5115c4:	e59db01c 	ldr	fp, [sp, #28]
  5115c8:	e156000b 	cmp	r6, fp
  5115cc:	8a000087 	bhi	5117f0 <_ZN13LightZoneInfoC1ERKS_+0x450>
  5115d0:	e1a03286 	lsl	r3, r6, #5
  5115d4:	e0436106 	sub	r6, r3, r6, lsl #2
  5115d8:	e1a00006 	mov	r0, r6
  5115dc:	ebf9ec1e 	bl	38c65c <_Znwj>
  5115e0:	e5840010 	str	r0, [r4, #16]
  5115e4:	e0806006 	add	r6, r0, r6
  5115e8:	e5840014 	str	r0, [r4, #20]
  5115ec:	e5846018 	str	r6, [r4, #24]
  5115f0:	e5956010 	ldr	r6, [r5, #16]
  5115f4:	e595c014 	ldr	ip, [r5, #20]
  5115f8:	e156000c 	cmp	r6, ip
  5115fc:	0a00001f 	beq	511680 <_ZN13LightZoneInfoC1ERKS_+0x2e0>
  511600:	e1a02006 	mov	r2, r6
  511604:	e1a03000 	mov	r3, r0
  511608:	e3530000 	cmp	r3, #0	; 0x0
  51160c:	0a00000d 	beq	511648 <_ZN13LightZoneInfoC1ERKS_+0x2a8>
  511610:	e5d21000 	ldrb	r1, [r2]
  511614:	e5c31000 	strb	r1, [r3]
  511618:	e5921004 	ldr	r1, [r2, #4]
  51161c:	e5831004 	str	r1, [r3, #4]
  511620:	e5921008 	ldr	r1, [r2, #8]
  511624:	e5831008 	str	r1, [r3, #8]
  511628:	e592100c 	ldr	r1, [r2, #12]
  51162c:	e583100c 	str	r1, [r3, #12]
  511630:	edd27a04 	flds	s15, [r2, #16]
  511634:	edc37a04 	fsts	s15, [r3, #16]
  511638:	edd27a05 	flds	s15, [r2, #20]
  51163c:	edc37a05 	fsts	s15, [r3, #20]
  511640:	edd27a06 	flds	s15, [r2, #24]
  511644:	edc37a06 	fsts	s15, [r3, #24]
  511648:	e282201c 	add	r2, r2, #28	; 0x1c
  51164c:	e283301c 	add	r3, r3, #28	; 0x1c
  511650:	e15c0002 	cmp	ip, r2
  511654:	1affffeb 	bne	511608 <_ZN13LightZoneInfoC1ERKS_+0x268>
  511658:	e286301c 	add	r3, r6, #28	; 0x1c
  51165c:	e59d1018 	ldr	r1, [sp, #24]
  511660:	e063300c 	rsb	r3, r3, ip
  511664:	e1a03123 	lsr	r3, r3, #2
  511668:	e0030391 	mul	r3, r1, r3
  51166c:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  511670:	e2833001 	add	r3, r3, #1	; 0x1
  511674:	e1a02283 	lsl	r2, r3, #5
  511678:	e0423103 	sub	r3, r2, r3, lsl #2
  51167c:	e0800003 	add	r0, r0, r3
  511680:	e5840014 	str	r0, [r4, #20]
  511684:	e284b024 	add	fp, r4, #36	; 0x24
  511688:	e5d5201c 	ldrb	r2, [r5, #28]
  51168c:	e2853024 	add	r3, r5, #36	; 0x24
  511690:	e58db004 	str	fp, [sp, #4]
  511694:	e285606c 	add	r6, r5, #108	; 0x6c
  511698:	e284c06c 	add	ip, r4, #108	; 0x6c
  51169c:	e28570a4 	add	r7, r5, #164	; 0xa4
  5116a0:	e5c4201c 	strb	r2, [r4, #28]
  5116a4:	e28480a4 	add	r8, r4, #164	; 0xa4
  5116a8:	e5952020 	ldr	r2, [r5, #32]
  5116ac:	e28590b8 	add	r9, r5, #184	; 0xb8
  5116b0:	e284a0b8 	add	sl, r4, #184	; 0xb8
  5116b4:	e5842020 	str	r2, [r4, #32]
  5116b8:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  5116bc:	e88b000f 	stm	fp, {r0, r1, r2, r3}
  5116c0:	edd57a0d 	flds	s15, [r5, #52]
  5116c4:	edc47a0d 	fsts	s15, [r4, #52]
  5116c8:	edd57a0e 	flds	s15, [r5, #56]
  5116cc:	edc47a0e 	fsts	s15, [r4, #56]
  5116d0:	edd57a0f 	flds	s15, [r5, #60]
  5116d4:	edc47a0f 	fsts	s15, [r4, #60]
  5116d8:	edd57a10 	flds	s15, [r5, #64]
  5116dc:	edc47a10 	fsts	s15, [r4, #64]
  5116e0:	edd57a11 	flds	s15, [r5, #68]
  5116e4:	edc47a11 	fsts	s15, [r4, #68]
  5116e8:	edd57a12 	flds	s15, [r5, #72]
  5116ec:	edc47a12 	fsts	s15, [r4, #72]
  5116f0:	edd57a13 	flds	s15, [r5, #76]
  5116f4:	edc47a13 	fsts	s15, [r4, #76]
  5116f8:	edd57a14 	flds	s15, [r5, #80]
  5116fc:	edc47a14 	fsts	s15, [r4, #80]
  511700:	edd57a15 	flds	s15, [r5, #84]
  511704:	edc47a15 	fsts	s15, [r4, #84]
  511708:	edd57a16 	flds	s15, [r5, #88]
  51170c:	edc47a16 	fsts	s15, [r4, #88]
  511710:	edd57a17 	flds	s15, [r5, #92]
  511714:	edc47a17 	fsts	s15, [r4, #92]
  511718:	edd57a18 	flds	s15, [r5, #96]
  51171c:	edc47a18 	fsts	s15, [r4, #96]
  511720:	edd57a19 	flds	s15, [r5, #100]
  511724:	edc47a19 	fsts	s15, [r4, #100]
  511728:	edd57a1a 	flds	s15, [r5, #104]
  51172c:	edc47a1a 	fsts	s15, [r4, #104]
  511730:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  511734:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  511738:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  51173c:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  511740:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  511744:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  511748:	e8960003 	ldm	r6, {r0, r1}
  51174c:	e88c0003 	stm	ip, {r0, r1}
  511750:	e8b7000f 	ldm	r7!, {r0, r1, r2, r3}
  511754:	e8a8000f 	stmia	r8!, {r0, r1, r2, r3}
  511758:	e5973000 	ldr	r3, [r7]
  51175c:	e5883000 	str	r3, [r8]
  511760:	e8b9000f 	ldm	r9!, {r0, r1, r2, r3}
  511764:	e8aa000f 	stmia	sl!, {r0, r1, r2, r3}
  511768:	e8990007 	ldm	r9, {r0, r1, r2}
  51176c:	e88a0007 	stm	sl, {r0, r1, r2}
  511770:	e59d0010 	ldr	r0, [sp, #16]
  511774:	e28550d8 	add	r5, r5, #216	; 0xd8
  511778:	e28440d8 	add	r4, r4, #216	; 0xd8
  51177c:	e1500005 	cmp	r0, r5
  511780:	1affff7b 	bne	511574 <_ZN13LightZoneInfoC1ERKS_+0x1d4>
  511784:	e59d1008 	ldr	r1, [sp, #8]
  511788:	e581401c 	str	r4, [r1, #28]
  51178c:	e59d200c 	ldr	r2, [sp, #12]
  511790:	e59d0008 	ldr	r0, [sp, #8]
  511794:	e5d23024 	ldrb	r3, [r2, #36]
  511798:	e5c13024 	strb	r3, [r1, #36]
  51179c:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5117a0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5117a4:	e1a0000a 	mov	r0, sl
  5117a8:	e1a01009 	mov	r1, r9
  5117ac:	e3a02000 	mov	r2, #0	; 0x0
  5117b0:	ebfbe382 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  5117b4:	eaffff38 	b	51149c <_ZN13LightZoneInfoC1ERKS_+0xfc>
  5117b8:	e1a00004 	mov	r0, r4
  5117bc:	e28d1024 	add	r1, sp, #36	; 0x24
  5117c0:	e3a02000 	mov	r2, #0	; 0x0
  5117c4:	ebfbe37d 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  5117c8:	eaffff06 	b	5113e8 <_ZN13LightZoneInfoC1ERKS_+0x48>
  5117cc:	e2840008 	add	r0, r4, #8	; 0x8
  5117d0:	e3a01001 	mov	r1, #1	; 0x1
  5117d4:	eb1dca0a 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  5117d8:	eaffff01 	b	5113e4 <_ZN13LightZoneInfoC1ERKS_+0x44>
  5117dc:	e28a0008 	add	r0, sl, #8	; 0x8
  5117e0:	e3a01001 	mov	r1, #1	; 0x1
  5117e4:	eb1dca06 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  5117e8:	e28a000c 	add	r0, sl, #12	; 0xc
  5117ec:	eaffff2a 	b	51149c <_ZN13LightZoneInfoC1ERKS_+0xfc>
  5117f0:	eb1c9db2 	bl	c38ec0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0xd84>
  5117f4:	009740f0 	.word	0x009740f0
  5117f8:	000041b8 	.word	0x000041b8
