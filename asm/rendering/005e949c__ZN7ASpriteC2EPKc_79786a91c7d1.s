/* _ZN7ASpriteC2EPKc
 * ASprite::ASprite(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14187
 * Address: 0x005e949c  Size: 0xc18
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 14187
 * Status: analysis listing
 */

005e949c <_ZN7ASpriteC2EPKc>:
  5e949c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5e94a0:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  5e94a4:	e59f776c 	ldr	r7, [pc, #1900]	; 5e9c18 <_ZN7ASpriteC2EPKc+0x77c>
  5e94a8:	e59f976c 	ldr	r9, [pc, #1900]	; 5e9c1c <_ZN7ASpriteC2EPKc+0x780>
  5e94ac:	e1a05000 	mov	r5, r0
  5e94b0:	e08f7007 	add	r7, pc, r7
  5e94b4:	e59f3764 	ldr	r3, [pc, #1892]	; 5e9c20 <_ZN7ASpriteC2EPKc+0x784>
  5e94b8:	e1a04001 	mov	r4, r1
  5e94bc:	e59f1760 	ldr	r1, [pc, #1888]	; 5e9c24 <_ZN7ASpriteC2EPKc+0x788>
  5e94c0:	e797e009 	ldr	lr, [r7, r9]
  5e94c4:	e24ddf65 	sub	sp, sp, #404	; 0x194
  5e94c8:	e7973003 	ldr	r3, [r7, r3]
  5e94cc:	e3a06000 	mov	r6, #0	; 0x0
  5e94d0:	e3a0c001 	mov	ip, #1	; 0x1
  5e94d4:	e3e02000 	mvn	r2, #0	; 0x0
  5e94d8:	e59ee000 	ldr	lr, [lr]
  5e94dc:	e2833008 	add	r3, r3, #8	; 0x8
  5e94e0:	e5c5c025 	strb	ip, [r5, #37]
  5e94e4:	e08f1001 	add	r1, pc, r1
  5e94e8:	e5853000 	str	r3, [r5]
  5e94ec:	e1a00004 	mov	r0, r4
  5e94f0:	e5852034 	str	r2, [r5, #52]
  5e94f4:	e5856004 	str	r6, [r5, #4]
  5e94f8:	e5c5c00c 	strb	ip, [r5, #12]
  5e94fc:	e5856010 	str	r6, [r5, #16]
  5e9500:	e5c56024 	strb	r6, [r5, #36]
  5e9504:	e5856028 	str	r6, [r5, #40]
  5e9508:	e585602c 	str	r6, [r5, #44]
  5e950c:	e5852030 	str	r2, [r5, #48]
  5e9510:	e58de18c 	str	lr, [sp, #396]
  5e9514:	ebf61f78 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  5e9518:	e3500000 	cmp	r0, #0	; 0x0
  5e951c:	0a00000f 	beq	5e9560 <_ZN7ASpriteC2EPKc+0xc4>
  5e9520:	e064a000 	rsb	sl, r4, r0
  5e9524:	e28d803c 	add	r8, sp, #60	; 0x3c
  5e9528:	e1a0200a 	mov	r2, sl
  5e952c:	e1a01004 	mov	r1, r4
  5e9530:	e1a00008 	mov	r0, r8
  5e9534:	ebf61bfe 	bl	370534 <_ZN3glf11GlobalsBaseD1Ev-0x1014>
  5e9538:	e28d0e19 	add	r0, sp, #400	; 0x190
  5e953c:	e080a00a 	add	sl, r0, sl
  5e9540:	e1a00008 	mov	r0, r8
  5e9544:	e54a6154 	strb	r6, [sl, #-340]
  5e9548:	ebf61c05 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5e954c:	e59f16d4 	ldr	r1, [pc, #1748]	; 5e9c28 <_ZN7ASpriteC2EPKc+0x78c>
  5e9550:	e3a0200b 	mov	r2, #11	; 0xb
  5e9554:	e08f1001 	add	r1, pc, r1
  5e9558:	e0880000 	add	r0, r8, r0
  5e955c:	ebf61e94 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5e9560:	e59f66c4 	ldr	r6, [pc, #1732]	; 5e9c2c <_ZN7ASpriteC2EPKc+0x790>
  5e9564:	e3073abc 	movw	r3, #31420	; 0x7abc
  5e9568:	e3403001 	movt	r3, #1	; 0x1
  5e956c:	e28d0038 	add	r0, sp, #56	; 0x38
  5e9570:	e1a02004 	mov	r2, r4
  5e9574:	e7971006 	ldr	r1, [r7, r6]
  5e9578:	e5918000 	ldr	r8, [r1]
  5e957c:	e7983003 	ldr	r3, [r8, r3]
  5e9580:	e593302c 	ldr	r3, [r3, #44]
  5e9584:	e1a01003 	mov	r1, r3
  5e9588:	e5933000 	ldr	r3, [r3]
  5e958c:	e1a0e00f 	mov	lr, pc
  5e9590:	e593f00c 	ldr	pc, [r3, #12]
  5e9594:	e59d3038 	ldr	r3, [sp, #56]
  5e9598:	e3530000 	cmp	r3, #0	; 0x0
  5e959c:	0a00024a 	beq	5e9ecc <_ZN7ASpriteC2EPKc+0xa30>
  5e95a0:	e1a00003 	mov	r0, r3
  5e95a4:	e5933000 	ldr	r3, [r3]
  5e95a8:	e1a0e00f 	mov	lr, pc
  5e95ac:	e593f020 	ldr	pc, [r3, #32]
  5e95b0:	e3500000 	cmp	r0, #0	; 0x0
  5e95b4:	0a000166 	beq	5e9b54 <_ZN7ASpriteC2EPKc+0x6b8>
  5e95b8:	e59d3038 	ldr	r3, [sp, #56]
  5e95bc:	e3530000 	cmp	r3, #0	; 0x0
  5e95c0:	0a0000c8 	beq	5e98e8 <_ZN7ASpriteC2EPKc+0x44c>
  5e95c4:	e1a00003 	mov	r0, r3
  5e95c8:	e5933000 	ldr	r3, [r3]
  5e95cc:	e1a0e00f 	mov	lr, pc
  5e95d0:	e593f020 	ldr	pc, [r3, #32]
  5e95d4:	e59f1654 	ldr	r1, [pc, #1620]	; 5e9c30 <_ZN7ASpriteC2EPKc+0x794>
  5e95d8:	e3002136 	movw	r2, #310	; 0x136
  5e95dc:	e3a03002 	mov	r3, #2	; 0x2
  5e95e0:	e08f1001 	add	r1, pc, r1
  5e95e4:	ebf68b30 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5e95e8:	e59db038 	ldr	fp, [sp, #56]
  5e95ec:	e35b0000 	cmp	fp, #0	; 0x0
  5e95f0:	e1a06000 	mov	r6, r0
  5e95f4:	0a00022a 	beq	5e9ea4 <_ZN7ASpriteC2EPKc+0xa08>
  5e95f8:	e59b3000 	ldr	r3, [fp]
  5e95fc:	e1a0000b 	mov	r0, fp
  5e9600:	e593a00c 	ldr	sl, [r3, #12]
  5e9604:	e1a0e00f 	mov	lr, pc
  5e9608:	e593f020 	ldr	pc, [r3, #32]
  5e960c:	e1a01006 	mov	r1, r6
  5e9610:	e1a02000 	mov	r2, r0
  5e9614:	e1a0000b 	mov	r0, fp
  5e9618:	e12fff3a 	blx	sl
  5e961c:	e59da038 	ldr	sl, [sp, #56]
  5e9620:	e3a03000 	mov	r3, #0	; 0x0
  5e9624:	e58d3038 	str	r3, [sp, #56]
  5e9628:	e15a0003 	cmp	sl, r3
  5e962c:	0a000004 	beq	5e9644 <_ZN7ASpriteC2EPKc+0x1a8>
  5e9630:	e28a0004 	add	r0, sl, #4	; 0x4
  5e9634:	e3a01001 	mov	r1, #1	; 0x1
  5e9638:	ebf6758e 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e963c:	e3500000 	cmp	r0, #0	; 0x0
  5e9640:	0a0001f1 	beq	5e9e0c <_ZN7ASpriteC2EPKc+0x970>
  5e9644:	e1a01006 	mov	r1, r6
  5e9648:	e1a00005 	mov	r0, r5
  5e964c:	eb0006d3 	bl	5eb1a0 <_ZN7ASprite7_setPtrEPh>
  5e9650:	e5953010 	ldr	r3, [r5, #16]
  5e9654:	e3530000 	cmp	r3, #0	; 0x0
  5e9658:	0a000014 	beq	5e96b0 <_ZN7ASpriteC2EPKc+0x214>
  5e965c:	e3073abc 	movw	r3, #31420	; 0x7abc
  5e9660:	e2851010 	add	r1, r5, #16	; 0x10
  5e9664:	e3403001 	movt	r3, #1	; 0x1
  5e9668:	e7983003 	ldr	r3, [r8, r3]
  5e966c:	e5933008 	ldr	r3, [r3, #8]
  5e9670:	e59300c8 	ldr	r0, [r3, #200]
  5e9674:	eb05cb73 	bl	75c448 <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  5e9678:	e5956010 	ldr	r6, [r5, #16]
  5e967c:	e3a03000 	mov	r3, #0	; 0x0
  5e9680:	e5853010 	str	r3, [r5, #16]
  5e9684:	e1560003 	cmp	r6, r3
  5e9688:	0a000008 	beq	5e96b0 <_ZN7ASpriteC2EPKc+0x214>
  5e968c:	e2860004 	add	r0, r6, #4	; 0x4
  5e9690:	e3a01001 	mov	r1, #1	; 0x1
  5e9694:	ebf67577 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e9698:	e3500000 	cmp	r0, #0	; 0x0
  5e969c:	1a0001e9 	bne	5e9e48 <_ZN7ASpriteC2EPKc+0x9ac>
  5e96a0:	e1a00006 	mov	r0, r6
  5e96a4:	e5963000 	ldr	r3, [r6]
  5e96a8:	e1a0e00f 	mov	lr, pc
  5e96ac:	e593f004 	ldr	pc, [r3, #4]
  5e96b0:	e59f157c 	ldr	r1, [pc, #1404]	; 5e9c34 <_ZN7ASpriteC2EPKc+0x798>
  5e96b4:	e2840001 	add	r0, r4, #1	; 0x1
  5e96b8:	e08f1001 	add	r1, pc, r1
  5e96bc:	ebf61e27 	bl	370f60 <_ZN3glf11GlobalsBaseD1Ev-0x5e8>
  5e96c0:	e290c001 	adds	ip, r0, #1	; 0x1
  5e96c4:	428d6f4f 	addmi	r6, sp, #316	; 0x13c
  5e96c8:	4a000025 	bmi	5e9764 <_ZN7ASpriteC2EPKc+0x2c8>
  5e96cc:	e28d6f4f 	add	r6, sp, #316	; 0x13c
  5e96d0:	e3140003 	tst	r4, #3	; 0x3
  5e96d4:	e2863004 	add	r3, r6, #4	; 0x4
  5e96d8:	e2841004 	add	r1, r4, #4	; 0x4
  5e96dc:	13a02000 	movne	r2, #0	; 0x0
  5e96e0:	03a02001 	moveq	r2, #1	; 0x1
  5e96e4:	e280a002 	add	sl, r0, #2	; 0x2
  5e96e8:	e1540003 	cmp	r4, r3
  5e96ec:	91560001 	cmpls	r6, r1
  5e96f0:	93a03000 	movls	r3, #0	; 0x0
  5e96f4:	83a03001 	movhi	r3, #1	; 0x1
  5e96f8:	e35a0003 	cmp	sl, #3	; 0x3
  5e96fc:	93a02000 	movls	r2, #0	; 0x0
  5e9700:	82022001 	andhi	r2, r2, #1	; 0x1
  5e9704:	e0123003 	ands	r3, r2, r3
  5e9708:	0a0000c0 	beq	5e9a10 <_ZN7ASpriteC2EPKc+0x574>
  5e970c:	e1a0e12a 	lsr	lr, sl, #2
  5e9710:	e1b0010e 	lsls	r0, lr, #2
  5e9714:	0a000009 	beq	5e9740 <_ZN7ASpriteC2EPKc+0x2a4>
  5e9718:	e3a03000 	mov	r3, #0	; 0x0
  5e971c:	e1a02003 	mov	r2, r3
  5e9720:	e7941003 	ldr	r1, [r4, r3]
  5e9724:	e2822001 	add	r2, r2, #1	; 0x1
  5e9728:	e15e0002 	cmp	lr, r2
  5e972c:	e7861003 	str	r1, [r6, r3]
  5e9730:	e2833004 	add	r3, r3, #4	; 0x4
  5e9734:	8afffff9 	bhi	5e9720 <_ZN7ASpriteC2EPKc+0x284>
  5e9738:	e15a0000 	cmp	sl, r0
  5e973c:	0a000008 	beq	5e9764 <_ZN7ASpriteC2EPKc+0x2c8>
  5e9740:	e3a03000 	mov	r3, #0	; 0x0
  5e9744:	e084e000 	add	lr, r4, r0
  5e9748:	e0861000 	add	r1, r6, r0
  5e974c:	e7de2003 	ldrb	r2, [lr, r3]
  5e9750:	e7c12003 	strb	r2, [r1, r3]
  5e9754:	e2833001 	add	r3, r3, #1	; 0x1
  5e9758:	e0802003 	add	r2, r0, r3
  5e975c:	e15c0002 	cmp	ip, r2
  5e9760:	aafffff9 	bge	5e974c <_ZN7ASpriteC2EPKc+0x2b0>
  5e9764:	e28c0001 	add	r0, ip, #1	; 0x1
  5e9768:	e28dee19 	add	lr, sp, #400	; 0x190
  5e976c:	e28c1002 	add	r1, ip, #2	; 0x2
  5e9770:	e08ee000 	add	lr, lr, r0
  5e9774:	e28d0e19 	add	r0, sp, #400	; 0x190
  5e9778:	e58de010 	str	lr, [sp, #16]
  5e977c:	e28c3004 	add	r3, ip, #4	; 0x4
  5e9780:	e0800001 	add	r0, r0, r1
  5e9784:	e28dee19 	add	lr, sp, #400	; 0x190
  5e9788:	e58d000c 	str	r0, [sp, #12]
  5e978c:	e08ee003 	add	lr, lr, r3
  5e9790:	e59d0010 	ldr	r0, [sp, #16]
  5e9794:	e58de004 	str	lr, [sp, #4]
  5e9798:	e28cc003 	add	ip, ip, #3	; 0x3
  5e979c:	e59de00c 	ldr	lr, [sp, #12]
  5e97a0:	e28d1e19 	add	r1, sp, #400	; 0x190
  5e97a4:	e081100c 	add	r1, r1, ip
  5e97a8:	e58d1008 	str	r1, [sp, #8]
  5e97ac:	e3a03062 	mov	r3, #98	; 0x62
  5e97b0:	e3072abc 	movw	r2, #31420	; 0x7abc
  5e97b4:	e5403054 	strb	r3, [r0, #-84]
  5e97b8:	e3a0306d 	mov	r3, #109	; 0x6d
  5e97bc:	e59d0008 	ldr	r0, [sp, #8]
  5e97c0:	e3402001 	movt	r2, #1	; 0x1
  5e97c4:	e54e3054 	strb	r3, [lr, #-84]
  5e97c8:	e3a01000 	mov	r1, #0	; 0x0
  5e97cc:	e59de004 	ldr	lr, [sp, #4]
  5e97d0:	e3a03070 	mov	r3, #112	; 0x70
  5e97d4:	e5403054 	strb	r3, [r0, #-84]
  5e97d8:	e1a03001 	mov	r3, r1
  5e97dc:	e28d0030 	add	r0, sp, #48	; 0x30
  5e97e0:	e54e1054 	strb	r1, [lr, #-84]
  5e97e4:	e7981002 	ldr	r1, [r8, r2]
  5e97e8:	e1a02006 	mov	r2, r6
  5e97ec:	e5911008 	ldr	r1, [r1, #8]
  5e97f0:	e59110c8 	ldr	r1, [r1, #200]
  5e97f4:	eb05bab2 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  5e97f8:	e59db030 	ldr	fp, [sp, #48]
  5e97fc:	e35b0000 	cmp	fp, #0	; 0x0
  5e9800:	0a000002 	beq	5e9810 <_ZN7ASpriteC2EPKc+0x374>
  5e9804:	e28b0004 	add	r0, fp, #4	; 0x4
  5e9808:	e3a01001 	mov	r1, #1	; 0x1
  5e980c:	ebf6750b 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e9810:	e595a010 	ldr	sl, [r5, #16]
  5e9814:	e585b010 	str	fp, [r5, #16]
  5e9818:	e35a0000 	cmp	sl, #0	; 0x0
  5e981c:	0a000008 	beq	5e9844 <_ZN7ASpriteC2EPKc+0x3a8>
  5e9820:	e28a0004 	add	r0, sl, #4	; 0x4
  5e9824:	e3a01001 	mov	r1, #1	; 0x1
  5e9828:	ebf67512 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e982c:	e3500000 	cmp	r0, #0	; 0x0
  5e9830:	1a000159 	bne	5e9d9c <_ZN7ASpriteC2EPKc+0x900>
  5e9834:	e1a0000a 	mov	r0, sl
  5e9838:	e59a3000 	ldr	r3, [sl]
  5e983c:	e1a0e00f 	mov	lr, pc
  5e9840:	e593f004 	ldr	pc, [r3, #4]
  5e9844:	e59da030 	ldr	sl, [sp, #48]
  5e9848:	e35a0000 	cmp	sl, #0	; 0x0
  5e984c:	0a000008 	beq	5e9874 <_ZN7ASpriteC2EPKc+0x3d8>
  5e9850:	e28a0004 	add	r0, sl, #4	; 0x4
  5e9854:	e3a01001 	mov	r1, #1	; 0x1
  5e9858:	ebf67506 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e985c:	e3500000 	cmp	r0, #0	; 0x0
  5e9860:	1a00015b 	bne	5e9dd4 <_ZN7ASpriteC2EPKc+0x938>
  5e9864:	e1a0000a 	mov	r0, sl
  5e9868:	e59a3000 	ldr	r3, [sl]
  5e986c:	e1a0e00f 	mov	lr, pc
  5e9870:	e593f004 	ldr	pc, [r3, #4]
  5e9874:	e5953010 	ldr	r3, [r5, #16]
  5e9878:	e3530000 	cmp	r3, #0	; 0x0
  5e987c:	0a00019c 	beq	5e9ef4 <_ZN7ASpriteC2EPKc+0xa58>
  5e9880:	e1a00005 	mov	r0, r5
  5e9884:	e3a01000 	mov	r1, #0	; 0x0
  5e9888:	eb000649 	bl	5eb1b4 <_ZNK7ASprite8GetImageEi>
  5e988c:	eeb77a00 	fconsts	s14, #112
  5e9890:	e59f33a0 	ldr	r3, [pc, #928]	; 5e9c38 <_ZN7ASpriteC2EPKc+0x79c>
  5e9894:	e7973003 	ldr	r3, [r7, r3]
  5e9898:	e5932000 	ldr	r2, [r3]
  5e989c:	edd27a1c 	flds	s15, [r2, #112]
  5e98a0:	edc57a02 	fsts	s15, [r5, #8]
  5e98a4:	e5933000 	ldr	r3, [r3]
  5e98a8:	edd36a1c 	flds	s13, [r3, #112]
  5e98ac:	eef46a47 	fcmps	s13, s14
  5e98b0:	eef1fa10 	fmstat
  5e98b4:	e1a06000 	mov	r6, r0
  5e98b8:	0a0001e1 	beq	5ea044 <_ZN7ASpriteC2EPKc+0xba8>
  5e98bc:	e59f3378 	ldr	r3, [pc, #888]	; 5e9c3c <_ZN7ASpriteC2EPKc+0x7a0>
  5e98c0:	e7973003 	ldr	r3, [r7, r3]
  5e98c4:	e5d33000 	ldrb	r3, [r3]
  5e98c8:	e3530000 	cmp	r3, #0	; 0x0
  5e98cc:	159f336c 	ldrne	r3, [pc, #876]	; 5e9c40 <_ZN7ASpriteC2EPKc+0x7a4>
  5e98d0:	17973003 	ldrne	r3, [r7, r3]
  5e98d4:	1dd37a00 	fldsne	s15, [r3]
  5e98d8:	1dc57a02 	fstsne	s15, [r5, #8]
  5e98dc:	ee171a90 	fmrs	r1, s15
  5e98e0:	e5950004 	ldr	r0, [r5, #4]
  5e98e4:	ebfcda6f 	bl	5202a8 <_ZN11ASpriteData5ScaleEf>
  5e98e8:	e28d1020 	add	r1, sp, #32	; 0x20
  5e98ec:	e1a00008 	mov	r0, r8
  5e98f0:	e28d201c 	add	r2, sp, #28	; 0x1c
  5e98f4:	ebf6bd5b 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  5e98f8:	e59d301c 	ldr	r3, [sp, #28]
  5e98fc:	e59d2020 	ldr	r2, [sp, #32]
  5e9900:	ed9f7ac2 	flds	s14, [pc, #776]
  5e9904:	e1a00004 	mov	r0, r4
  5e9908:	e1520003 	cmp	r2, r3
  5e990c:	b58d3020 	strlt	r3, [sp, #32]
  5e9910:	b58d201c 	strlt	r2, [sp, #28]
  5e9914:	edd57a02 	flds	s15, [r5, #8]
  5e9918:	ee278a87 	fmuls	s16, s15, s14
  5e991c:	ed9f7abc 	flds	s14, [pc, #752]
  5e9920:	a1a01002 	movge	r1, r2
  5e9924:	a1a02003 	movge	r2, r3
  5e9928:	ee062a10 	fmsr	s12, r2
  5e992c:	ee678a87 	fmuls	s17, s15, s14
  5e9930:	eef89ac6 	fsitos	s19, s12
  5e9934:	a1a03001 	movge	r3, r1
  5e9938:	e59f1304 	ldr	r1, [pc, #772]	; 5e9c44 <_ZN7ASpriteC2EPKc+0x7a8>
  5e993c:	ee073a90 	fmsr	s15, r3
  5e9940:	e08f1001 	add	r1, pc, r1
  5e9944:	eeb8aae7 	fsitos	s20, s15
  5e9948:	ebf61e6b 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  5e994c:	e5953004 	ldr	r3, [r5, #4]
  5e9950:	e5933010 	ldr	r3, [r3, #16]
  5e9954:	e3530000 	cmp	r3, #0	; 0x0
  5e9958:	ee799ae8 	fsubs	s19, s19, s17
  5e995c:	ee3aaa48 	fsubs	s20, s20, s16
  5e9960:	0a000019 	beq	5e99cc <_ZN7ASpriteC2EPKc+0x530>
  5e9964:	e3500000 	cmp	r0, #0	; 0x0
  5e9968:	13a04000 	movne	r4, #0	; 0x0
  5e996c:	1eb69a00 	fconstsne	s18, #96
  5e9970:	0a0000a3 	beq	5e9c04 <_ZN7ASpriteC2EPKc+0x768>
  5e9974:	e1a01004 	mov	r1, r4
  5e9978:	e1a00005 	mov	r0, r5
  5e997c:	eb000625 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  5e9980:	e1a01004 	mov	r1, r4
  5e9984:	e59d2020 	ldr	r2, [sp, #32]
  5e9988:	e59d301c 	ldr	r3, [sp, #28]
  5e998c:	e1a06000 	mov	r6, r0
  5e9990:	e1a00005 	mov	r0, r5
  5e9994:	ebfffde7 	bl	5e9138 <_ZN7ASprite13FixSightFrameEiii>
  5e9998:	e3500000 	cmp	r0, #0	; 0x0
  5e999c:	1a000061 	bne	5e9b28 <_ZN7ASpriteC2EPKc+0x68c>
  5e99a0:	e5953004 	ldr	r3, [r5, #4]
  5e99a4:	e5d60001 	ldrb	r0, [r6, #1]
  5e99a8:	e5d61000 	ldrb	r1, [r6]
  5e99ac:	e5932004 	ldr	r2, [r3, #4]
  5e99b0:	e1811400 	orr	r1, r1, r0, lsl #8
  5e99b4:	e1510002 	cmp	r1, r2
  5e99b8:	ba00001f 	blt	5e9a3c <_ZN7ASpriteC2EPKc+0x5a0>
  5e99bc:	e5933010 	ldr	r3, [r3, #16]
  5e99c0:	e2844001 	add	r4, r4, #1	; 0x1
  5e99c4:	e1530004 	cmp	r3, r4
  5e99c8:	8affffe9 	bhi	5e9974 <_ZN7ASpriteC2EPKc+0x4d8>
  5e99cc:	e59d4038 	ldr	r4, [sp, #56]
  5e99d0:	e3540000 	cmp	r4, #0	; 0x0
  5e99d4:	0a000004 	beq	5e99ec <_ZN7ASpriteC2EPKc+0x550>
  5e99d8:	e2840004 	add	r0, r4, #4	; 0x4
  5e99dc:	e3a01001 	mov	r1, #1	; 0x1
  5e99e0:	ebf674a4 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e99e4:	e3500000 	cmp	r0, #0	; 0x0
  5e99e8:	0a000050 	beq	5e9b30 <_ZN7ASpriteC2EPKc+0x694>
  5e99ec:	e7973009 	ldr	r3, [r7, r9]
  5e99f0:	e1a00005 	mov	r0, r5
  5e99f4:	e59d218c 	ldr	r2, [sp, #396]
  5e99f8:	e5933000 	ldr	r3, [r3]
  5e99fc:	e1520003 	cmp	r2, r3
  5e9a00:	1a0001aa 	bne	5ea0b0 <_ZN7ASpriteC2EPKc+0xc14>
  5e9a04:	e28ddf65 	add	sp, sp, #404	; 0x194
  5e9a08:	ecbd8b06 	vldmia	sp!, {d8-d10}
  5e9a0c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5e9a10:	e7d42003 	ldrb	r2, [r4, r3]
  5e9a14:	e7c62003 	strb	r2, [r6, r3]
  5e9a18:	e2833001 	add	r3, r3, #1	; 0x1
  5e9a1c:	e15c0003 	cmp	ip, r3
  5e9a20:	baffff4f 	blt	5e9764 <_ZN7ASpriteC2EPKc+0x2c8>
  5e9a24:	e7d42003 	ldrb	r2, [r4, r3]
  5e9a28:	e7c62003 	strb	r2, [r6, r3]
  5e9a2c:	e2833001 	add	r3, r3, #1	; 0x1
  5e9a30:	e15c0003 	cmp	ip, r3
  5e9a34:	aafffff5 	bge	5e9a10 <_ZN7ASpriteC2EPKc+0x574>
  5e9a38:	eaffff49 	b	5e9764 <_ZN7ASpriteC2EPKc+0x2c8>
  5e9a3c:	e1a00005 	mov	r0, r5
  5e9a40:	eb0005f9 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  5e9a44:	e5d61003 	ldrb	r1, [r6, #3]
  5e9a48:	e5d63002 	ldrb	r3, [r6, #2]
  5e9a4c:	e1831401 	orr	r1, r3, r1, lsl #8
  5e9a50:	e6bf1071 	sxth	r1, r1
  5e9a54:	ee071a90 	fmsr	s15, r1
  5e9a58:	eef87ae7 	fsitos	s15, s15
  5e9a5c:	eeb07a67 	fcpys	s14, s15
  5e9a60:	ee187a09 	fmscs	s14, s16, s18
  5e9a64:	e5d02007 	ldrb	r2, [r0, #7]
  5e9a68:	e5d03006 	ldrb	r3, [r0, #6]
  5e9a6c:	e1833402 	orr	r3, r3, r2, lsl #8
  5e9a70:	e6bf3073 	sxth	r3, r3
  5e9a74:	ee063a10 	fmsr	s12, r3
  5e9a78:	eef86ac6 	fsitos	s13, s12
  5e9a7c:	e0832fa3 	add	r2, r3, r3, lsr #31
  5e9a80:	e1a020c2 	asr	r2, r2, #1
  5e9a84:	e2822001 	add	r2, r2, #1	; 0x1
  5e9a88:	ee367ac7 	fsubs	s14, s13, s14
  5e9a8c:	eebd7ac7 	ftosizs	s14, s14
  5e9a90:	ee171a10 	fmrs	r1, s14
  5e9a94:	e1510002 	cmp	r1, r2
  5e9a98:	da000006 	ble	5e9ab8 <_ZN7ASpriteC2EPKc+0x61c>
  5e9a9c:	ee7a7a27 	fadds	s15, s20, s15
  5e9aa0:	eefd7ae7 	ftosizs	s15, s15
  5e9aa4:	ee173a90 	fmrs	r3, s15
  5e9aa8:	e6ff3073 	uxth	r3, r3
  5e9aac:	e5c63002 	strb	r3, [r6, #2]
  5e9ab0:	e1a03423 	lsr	r3, r3, #8
  5e9ab4:	e5c63003 	strb	r3, [r6, #3]
  5e9ab8:	e5d61005 	ldrb	r1, [r6, #5]
  5e9abc:	e5d63004 	ldrb	r3, [r6, #4]
  5e9ac0:	e5d02009 	ldrb	r2, [r0, #9]
  5e9ac4:	e1831401 	orr	r1, r3, r1, lsl #8
  5e9ac8:	e5d03008 	ldrb	r3, [r0, #8]
  5e9acc:	e6bf1071 	sxth	r1, r1
  5e9ad0:	ee071a90 	fmsr	s15, r1
  5e9ad4:	eef87ae7 	fsitos	s15, s15
  5e9ad8:	e1833402 	orr	r3, r3, r2, lsl #8
  5e9adc:	e6bf3073 	sxth	r3, r3
  5e9ae0:	ee063a10 	fmsr	s12, r3
  5e9ae4:	e0832fa3 	add	r2, r3, r3, lsr #31
  5e9ae8:	e1a020c2 	asr	r2, r2, #1
  5e9aec:	eeb07a67 	fcpys	s14, s15
  5e9af0:	e2822001 	add	r2, r2, #1	; 0x1
  5e9af4:	ee187a89 	fmscs	s14, s17, s18
  5e9af8:	eef86ac6 	fsitos	s13, s12
  5e9afc:	ee367ac7 	fsubs	s14, s13, s14
  5e9b00:	eebd7ac7 	ftosizs	s14, s14
  5e9b04:	ee170a10 	fmrs	r0, s14
  5e9b08:	e1500002 	cmp	r0, r2
  5e9b0c:	ce797aa7 	faddsgt	s15, s19, s15
  5e9b10:	cefd7ae7 	ftosizsgt	s15, s15
  5e9b14:	ce173a90 	fmrsgt	r3, s15
  5e9b18:	c6ff3073 	uxthgt	r3, r3
  5e9b1c:	c5c63004 	strbgt	r3, [r6, #4]
  5e9b20:	c1a03423 	lsrgt	r3, r3, #8
  5e9b24:	c5c63005 	strbgt	r3, [r6, #5]
  5e9b28:	e5953004 	ldr	r3, [r5, #4]
  5e9b2c:	eaffffa2 	b	5e99bc <_ZN7ASpriteC2EPKc+0x520>
  5e9b30:	e1a00004 	mov	r0, r4
  5e9b34:	e5943000 	ldr	r3, [r4]
  5e9b38:	e1a0e00f 	mov	lr, pc
  5e9b3c:	e593f008 	ldr	pc, [r3, #8]
  5e9b40:	e1a00004 	mov	r0, r4
  5e9b44:	e5943000 	ldr	r3, [r4]
  5e9b48:	e1a0e00f 	mov	lr, pc
  5e9b4c:	e593f004 	ldr	pc, [r3, #4]
  5e9b50:	eaffffa5 	b	5e99ec <_ZN7ASpriteC2EPKc+0x550>
  5e9b54:	e7971006 	ldr	r1, [r7, r6]
  5e9b58:	e3073abc 	movw	r3, #31420	; 0x7abc
  5e9b5c:	e3403001 	movt	r3, #1	; 0x1
  5e9b60:	e28d0034 	add	r0, sp, #52	; 0x34
  5e9b64:	e28d203c 	add	r2, sp, #60	; 0x3c
  5e9b68:	e5911000 	ldr	r1, [r1]
  5e9b6c:	e7913003 	ldr	r3, [r1, r3]
  5e9b70:	e593302c 	ldr	r3, [r3, #44]
  5e9b74:	e1a01003 	mov	r1, r3
  5e9b78:	e5933000 	ldr	r3, [r3]
  5e9b7c:	e1a0e00f 	mov	lr, pc
  5e9b80:	e593f00c 	ldr	pc, [r3, #12]
  5e9b84:	e59d6034 	ldr	r6, [sp, #52]
  5e9b88:	e3560000 	cmp	r6, #0	; 0x0
  5e9b8c:	0a000002 	beq	5e9b9c <_ZN7ASpriteC2EPKc+0x700>
  5e9b90:	e2860004 	add	r0, r6, #4	; 0x4
  5e9b94:	e3a01001 	mov	r1, #1	; 0x1
  5e9b98:	ebf67428 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e9b9c:	e59da038 	ldr	sl, [sp, #56]
  5e9ba0:	e58d6038 	str	r6, [sp, #56]
  5e9ba4:	e35a0000 	cmp	sl, #0	; 0x0
  5e9ba8:	0a000004 	beq	5e9bc0 <_ZN7ASpriteC2EPKc+0x724>
  5e9bac:	e28a0004 	add	r0, sl, #4	; 0x4
  5e9bb0:	e3a01001 	mov	r1, #1	; 0x1
  5e9bb4:	ebf6742f 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e9bb8:	e3500000 	cmp	r0, #0	; 0x0
  5e9bbc:	0a0000af 	beq	5e9e80 <_ZN7ASpriteC2EPKc+0x9e4>
  5e9bc0:	e59d6034 	ldr	r6, [sp, #52]
  5e9bc4:	e3560000 	cmp	r6, #0	; 0x0
  5e9bc8:	0afffe7a 	beq	5e95b8 <_ZN7ASpriteC2EPKc+0x11c>
  5e9bcc:	e2860004 	add	r0, r6, #4	; 0x4
  5e9bd0:	e3a01001 	mov	r1, #1	; 0x1
  5e9bd4:	ebf67427 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e9bd8:	e3500000 	cmp	r0, #0	; 0x0
  5e9bdc:	1afffe75 	bne	5e95b8 <_ZN7ASpriteC2EPKc+0x11c>
  5e9be0:	e1a00006 	mov	r0, r6
  5e9be4:	e5963000 	ldr	r3, [r6]
  5e9be8:	e1a0e00f 	mov	lr, pc
  5e9bec:	e593f008 	ldr	pc, [r3, #8]
  5e9bf0:	e1a00006 	mov	r0, r6
  5e9bf4:	e5963000 	ldr	r3, [r6]
  5e9bf8:	e1a0e00f 	mov	lr, pc
  5e9bfc:	e593f004 	ldr	pc, [r3, #4]
  5e9c00:	eafffe6c 	b	5e95b8 <_ZN7ASpriteC2EPKc+0x11c>
  5e9c04:	eeb69a00 	fconsts	s18, #96
  5e9c08:	e1a04000 	mov	r4, r0
  5e9c0c:	ea00001a 	b	5e9c7c <_ZN7ASpriteC2EPKc+0x7e0>
  5e9c10:	44700000 	.word	0x44700000
  5e9c14:	44200000 	.word	0x44200000
  5e9c18:	0089bff4 	.word	0x0089bff4
  5e9c1c:	00004038 	.word	0x00004038
  5e9c20:	00000e44 	.word	0x00000e44
  5e9c24:	00769be8 	.word	0x00769be8
  5e9c28:	00769b68 	.word	0x00769b68
  5e9c2c:	000047e0 	.word	0x000047e0
  5e9c30:	00769aa0 	.word	0x00769aa0
  5e9c34:	0077b610 	.word	0x0077b610
  5e9c38:	000019f8 	.word	0x000019f8
  5e9c3c:	000037e0 	.word	0x000037e0
  5e9c40:	000010bc 	.word	0x000010bc
  5e9c44:	00769788 	.word	0x00769788
  5e9c48:	0073fee0 	.word	0x0073fee0
  5e9c4c:	007692dc 	.word	0x007692dc
  5e9c50:	0073ff14 	.word	0x0073ff14
  5e9c54:	0073feb8 	.word	0x0073feb8
  5e9c58:	007692b4 	.word	0x007692b4
  5e9c5c:	0073feec 	.word	0x0073feec
  5e9c60:	0073fcfc 	.word	0x0073fcfc
  5e9c64:	00769148 	.word	0x00769148
  5e9c68:	0073fd30 	.word	0x0073fd30
  5e9c6c:	e5933010 	ldr	r3, [r3, #16]
  5e9c70:	e2844001 	add	r4, r4, #1	; 0x1
  5e9c74:	e1540003 	cmp	r4, r3
  5e9c78:	2affff53 	bcs	5e99cc <_ZN7ASpriteC2EPKc+0x530>
  5e9c7c:	e1a01004 	mov	r1, r4
  5e9c80:	e1a00005 	mov	r0, r5
  5e9c84:	eb000563 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  5e9c88:	e5953004 	ldr	r3, [r5, #4]
  5e9c8c:	e5932004 	ldr	r2, [r3, #4]
  5e9c90:	e1a06000 	mov	r6, r0
  5e9c94:	e5d00001 	ldrb	r0, [r0, #1]
  5e9c98:	e5d61000 	ldrb	r1, [r6]
  5e9c9c:	e1811400 	orr	r1, r1, r0, lsl #8
  5e9ca0:	e1520001 	cmp	r2, r1
  5e9ca4:	dafffff0 	ble	5e9c6c <_ZN7ASpriteC2EPKc+0x7d0>
  5e9ca8:	e1a00005 	mov	r0, r5
  5e9cac:	eb00055e 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  5e9cb0:	e5d61003 	ldrb	r1, [r6, #3]
  5e9cb4:	e5d63002 	ldrb	r3, [r6, #2]
  5e9cb8:	e1831401 	orr	r1, r3, r1, lsl #8
  5e9cbc:	e6bf1071 	sxth	r1, r1
  5e9cc0:	ee071a90 	fmsr	s15, r1
  5e9cc4:	eef87ae7 	fsitos	s15, s15
  5e9cc8:	eeb07a67 	fcpys	s14, s15
  5e9ccc:	ee187a09 	fmscs	s14, s16, s18
  5e9cd0:	e5d02007 	ldrb	r2, [r0, #7]
  5e9cd4:	e5d03006 	ldrb	r3, [r0, #6]
  5e9cd8:	e1833402 	orr	r3, r3, r2, lsl #8
  5e9cdc:	e6bf3073 	sxth	r3, r3
  5e9ce0:	ee063a10 	fmsr	s12, r3
  5e9ce4:	eef86ac6 	fsitos	s13, s12
  5e9ce8:	e0832fa3 	add	r2, r3, r3, lsr #31
  5e9cec:	e1a020c2 	asr	r2, r2, #1
  5e9cf0:	e2822001 	add	r2, r2, #1	; 0x1
  5e9cf4:	ee367ac7 	fsubs	s14, s13, s14
  5e9cf8:	eebd7ac7 	ftosizs	s14, s14
  5e9cfc:	ee171a10 	fmrs	r1, s14
  5e9d00:	e1510002 	cmp	r1, r2
  5e9d04:	da000006 	ble	5e9d24 <_ZN7ASpriteC2EPKc+0x888>
  5e9d08:	ee7a7a27 	fadds	s15, s20, s15
  5e9d0c:	eefd7ae7 	ftosizs	s15, s15
  5e9d10:	ee173a90 	fmrs	r3, s15
  5e9d14:	e6ff3073 	uxth	r3, r3
  5e9d18:	e5c63002 	strb	r3, [r6, #2]
  5e9d1c:	e1a03423 	lsr	r3, r3, #8
  5e9d20:	e5c63003 	strb	r3, [r6, #3]
  5e9d24:	e5d61005 	ldrb	r1, [r6, #5]
  5e9d28:	e5d63004 	ldrb	r3, [r6, #4]
  5e9d2c:	e5d02009 	ldrb	r2, [r0, #9]
  5e9d30:	e1831401 	orr	r1, r3, r1, lsl #8
  5e9d34:	e5d03008 	ldrb	r3, [r0, #8]
  5e9d38:	e6bf1071 	sxth	r1, r1
  5e9d3c:	ee071a90 	fmsr	s15, r1
  5e9d40:	eef87ae7 	fsitos	s15, s15
  5e9d44:	e1833402 	orr	r3, r3, r2, lsl #8
  5e9d48:	e6bf3073 	sxth	r3, r3
  5e9d4c:	ee063a10 	fmsr	s12, r3
  5e9d50:	e0832fa3 	add	r2, r3, r3, lsr #31
  5e9d54:	e1a020c2 	asr	r2, r2, #1
  5e9d58:	eeb07a67 	fcpys	s14, s15
  5e9d5c:	e2822001 	add	r2, r2, #1	; 0x1
  5e9d60:	ee187a89 	fmscs	s14, s17, s18
  5e9d64:	eef86ac6 	fsitos	s13, s12
  5e9d68:	ee367ac7 	fsubs	s14, s13, s14
  5e9d6c:	eebd7ac7 	ftosizs	s14, s14
  5e9d70:	ee170a10 	fmrs	r0, s14
  5e9d74:	e1500002 	cmp	r0, r2
  5e9d78:	ce797aa7 	faddsgt	s15, s19, s15
  5e9d7c:	cefd7ae7 	ftosizsgt	s15, s15
  5e9d80:	ce173a90 	fmrsgt	r3, s15
  5e9d84:	c6ff3073 	uxthgt	r3, r3
  5e9d88:	c5c63004 	strbgt	r3, [r6, #4]
  5e9d8c:	c1a03423 	lsrgt	r3, r3, #8
  5e9d90:	c5c63005 	strbgt	r3, [r6, #5]
  5e9d94:	e5953004 	ldr	r3, [r5, #4]
  5e9d98:	eaffffb3 	b	5e9c6c <_ZN7ASpriteC2EPKc+0x7d0>
  5e9d9c:	e59a1004 	ldr	r1, [sl, #4]
  5e9da0:	e3510001 	cmp	r1, #1	; 0x1
  5e9da4:	1afffea6 	bne	5e9844 <_ZN7ASpriteC2EPKc+0x3a8>
  5e9da8:	e59a0050 	ldr	r0, [sl, #80]
  5e9dac:	e3500000 	cmp	r0, #0	; 0x0
  5e9db0:	e58d0018 	str	r0, [sp, #24]
  5e9db4:	0a000001 	beq	5e9dc0 <_ZN7ASpriteC2EPKc+0x924>
  5e9db8:	e2800004 	add	r0, r0, #4	; 0x4
  5e9dbc:	ebf6739f 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e9dc0:	e1a0000a 	mov	r0, sl
  5e9dc4:	eb05d6dd 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5e9dc8:	e28d0018 	add	r0, sp, #24	; 0x18
  5e9dcc:	ebf82af6 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5e9dd0:	eafffe9b 	b	5e9844 <_ZN7ASpriteC2EPKc+0x3a8>
  5e9dd4:	e59a1004 	ldr	r1, [sl, #4]
  5e9dd8:	e3510001 	cmp	r1, #1	; 0x1
  5e9ddc:	1afffea4 	bne	5e9874 <_ZN7ASpriteC2EPKc+0x3d8>
  5e9de0:	e59a0050 	ldr	r0, [sl, #80]
  5e9de4:	e3500000 	cmp	r0, #0	; 0x0
  5e9de8:	e58d0018 	str	r0, [sp, #24]
  5e9dec:	0a000001 	beq	5e9df8 <_ZN7ASpriteC2EPKc+0x95c>
  5e9df0:	e2800004 	add	r0, r0, #4	; 0x4
  5e9df4:	ebf67391 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e9df8:	e1a0000a 	mov	r0, sl
  5e9dfc:	eb05d6cf 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5e9e00:	e28d0018 	add	r0, sp, #24	; 0x18
  5e9e04:	ebf82ae8 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5e9e08:	eafffe99 	b	5e9874 <_ZN7ASpriteC2EPKc+0x3d8>
  5e9e0c:	e1a0000a 	mov	r0, sl
  5e9e10:	e59a3000 	ldr	r3, [sl]
  5e9e14:	e1a0e00f 	mov	lr, pc
  5e9e18:	e593f008 	ldr	pc, [r3, #8]
  5e9e1c:	e59a3000 	ldr	r3, [sl]
  5e9e20:	e1a0000a 	mov	r0, sl
  5e9e24:	e1a0e00f 	mov	lr, pc
  5e9e28:	e593f004 	ldr	pc, [r3, #4]
  5e9e2c:	e1a01006 	mov	r1, r6
  5e9e30:	e1a00005 	mov	r0, r5
  5e9e34:	eb0004d9 	bl	5eb1a0 <_ZN7ASprite7_setPtrEPh>
  5e9e38:	e5953010 	ldr	r3, [r5, #16]
  5e9e3c:	e3530000 	cmp	r3, #0	; 0x0
  5e9e40:	1afffe05 	bne	5e965c <_ZN7ASpriteC2EPKc+0x1c0>
  5e9e44:	eafffe19 	b	5e96b0 <_ZN7ASpriteC2EPKc+0x214>
  5e9e48:	e5961004 	ldr	r1, [r6, #4]
  5e9e4c:	e3510001 	cmp	r1, #1	; 0x1
  5e9e50:	1afffe16 	bne	5e96b0 <_ZN7ASpriteC2EPKc+0x214>
  5e9e54:	e5960050 	ldr	r0, [r6, #80]
  5e9e58:	e3500000 	cmp	r0, #0	; 0x0
  5e9e5c:	e58d0018 	str	r0, [sp, #24]
  5e9e60:	0a000001 	beq	5e9e6c <_ZN7ASpriteC2EPKc+0x9d0>
  5e9e64:	e2800004 	add	r0, r0, #4	; 0x4
  5e9e68:	ebf67374 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e9e6c:	e1a00006 	mov	r0, r6
  5e9e70:	eb05d6b2 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5e9e74:	e28d0018 	add	r0, sp, #24	; 0x18
  5e9e78:	ebf82acb 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5e9e7c:	eafffe0b 	b	5e96b0 <_ZN7ASpriteC2EPKc+0x214>
  5e9e80:	e1a0000a 	mov	r0, sl
  5e9e84:	e59a3000 	ldr	r3, [sl]
  5e9e88:	e1a0e00f 	mov	lr, pc
  5e9e8c:	e593f008 	ldr	pc, [r3, #8]
  5e9e90:	e1a0000a 	mov	r0, sl
  5e9e94:	e59a3000 	ldr	r3, [sl]
  5e9e98:	e1a0e00f 	mov	lr, pc
  5e9e9c:	e593f004 	ldr	pc, [r3, #4]
  5e9ea0:	eaffff46 	b	5e9bc0 <_ZN7ASpriteC2EPKc+0x724>
  5e9ea4:	e51f0264 	ldr	r0, [pc, #-612]	; 5e9c48 <_ZN7ASpriteC2EPKc+0x7ac>
  5e9ea8:	e3a010a6 	mov	r1, #166	; 0xa6
  5e9eac:	e51f2268 	ldr	r2, [pc, #-616]	; 5e9c4c <_ZN7ASpriteC2EPKc+0x7b0>
  5e9eb0:	e51f3268 	ldr	r3, [pc, #-616]	; 5e9c50 <_ZN7ASpriteC2EPKc+0x7b4>
  5e9eb4:	e08f0000 	add	r0, pc, r0
  5e9eb8:	e08f2002 	add	r2, pc, r2
  5e9ebc:	e08f3003 	add	r3, pc, r3
  5e9ec0:	ebf61d2e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e9ec4:	e59db038 	ldr	fp, [sp, #56]
  5e9ec8:	eafffdca 	b	5e95f8 <_ZN7ASpriteC2EPKc+0x15c>
  5e9ecc:	e51f0280 	ldr	r0, [pc, #-640]	; 5e9c54 <_ZN7ASpriteC2EPKc+0x7b8>
  5e9ed0:	e3a010a6 	mov	r1, #166	; 0xa6
  5e9ed4:	e51f2284 	ldr	r2, [pc, #-644]	; 5e9c58 <_ZN7ASpriteC2EPKc+0x7bc>
  5e9ed8:	e51f3284 	ldr	r3, [pc, #-644]	; 5e9c5c <_ZN7ASpriteC2EPKc+0x7c0>
  5e9edc:	e08f0000 	add	r0, pc, r0
  5e9ee0:	e08f2002 	add	r2, pc, r2
  5e9ee4:	e08f3003 	add	r3, pc, r3
  5e9ee8:	ebf61d24 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e9eec:	e59d3038 	ldr	r3, [sp, #56]
  5e9ef0:	eafffdaa 	b	5e95a0 <_ZN7ASpriteC2EPKc+0x104>
  5e9ef4:	e59d1010 	ldr	r1, [sp, #16]
  5e9ef8:	e3a00070 	mov	r0, #112	; 0x70
  5e9efc:	e59de00c 	ldr	lr, [sp, #12]
  5e9f00:	e307aabc 	movw	sl, #31420	; 0x7abc
  5e9f04:	e340a001 	movt	sl, #1	; 0x1
  5e9f08:	e3a0c067 	mov	ip, #103	; 0x67
  5e9f0c:	e5410054 	strb	r0, [r1, #-84]
  5e9f10:	e3a0206e 	mov	r2, #110	; 0x6e
  5e9f14:	e59d0008 	ldr	r0, [sp, #8]
  5e9f18:	e28db02c 	add	fp, sp, #44	; 0x2c
  5e9f1c:	e59d1004 	ldr	r1, [sp, #4]
  5e9f20:	e54e2054 	strb	r2, [lr, #-84]
  5e9f24:	e285e010 	add	lr, r5, #16	; 0x10
  5e9f28:	e540c054 	strb	ip, [r0, #-84]
  5e9f2c:	e1a02006 	mov	r2, r6
  5e9f30:	e5413054 	strb	r3, [r1, #-84]
  5e9f34:	e1a0000b 	mov	r0, fp
  5e9f38:	e798100a 	ldr	r1, [r8, sl]
  5e9f3c:	e58de014 	str	lr, [sp, #20]
  5e9f40:	e5911008 	ldr	r1, [r1, #8]
  5e9f44:	e59110c8 	ldr	r1, [r1, #200]
  5e9f48:	e58dc000 	str	ip, [sp]
  5e9f4c:	eb05b8dc 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  5e9f50:	e1a0100b 	mov	r1, fp
  5e9f54:	e59d0014 	ldr	r0, [sp, #20]
  5e9f58:	ebfa8917 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  5e9f5c:	e1a0000b 	mov	r0, fp
  5e9f60:	ebf82a91 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5e9f64:	e5953010 	ldr	r3, [r5, #16]
  5e9f68:	e59dc000 	ldr	ip, [sp]
  5e9f6c:	e3530000 	cmp	r3, #0	; 0x0
  5e9f70:	1afffe42 	bne	5e9880 <_ZN7ASpriteC2EPKc+0x3e4>
  5e9f74:	e59d0010 	ldr	r0, [sp, #16]
  5e9f78:	e3a02074 	mov	r2, #116	; 0x74
  5e9f7c:	e59de008 	ldr	lr, [sp, #8]
  5e9f80:	e28db028 	add	fp, sp, #40	; 0x28
  5e9f84:	e59d100c 	ldr	r1, [sp, #12]
  5e9f88:	e5402054 	strb	r2, [r0, #-84]
  5e9f8c:	e3a02061 	mov	r2, #97	; 0x61
  5e9f90:	e59d0004 	ldr	r0, [sp, #4]
  5e9f94:	e541c054 	strb	ip, [r1, #-84]
  5e9f98:	e54e2054 	strb	r2, [lr, #-84]
  5e9f9c:	e1a02006 	mov	r2, r6
  5e9fa0:	e5403054 	strb	r3, [r0, #-84]
  5e9fa4:	e1a0000b 	mov	r0, fp
  5e9fa8:	e798100a 	ldr	r1, [r8, sl]
  5e9fac:	e5911008 	ldr	r1, [r1, #8]
  5e9fb0:	e59110c8 	ldr	r1, [r1, #200]
  5e9fb4:	eb05b8c2 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  5e9fb8:	e1a0100b 	mov	r1, fp
  5e9fbc:	e59d0014 	ldr	r0, [sp, #20]
  5e9fc0:	ebfa88fd 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  5e9fc4:	e1a0000b 	mov	r0, fp
  5e9fc8:	ebf82a77 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5e9fcc:	e5953010 	ldr	r3, [r5, #16]
  5e9fd0:	e3530000 	cmp	r3, #0	; 0x0
  5e9fd4:	1afffe29 	bne	5e9880 <_ZN7ASpriteC2EPKc+0x3e4>
  5e9fd8:	e59d2010 	ldr	r2, [sp, #16]
  5e9fdc:	e3a01070 	mov	r1, #112	; 0x70
  5e9fe0:	e59de00c 	ldr	lr, [sp, #12]
  5e9fe4:	e28db024 	add	fp, sp, #36	; 0x24
  5e9fe8:	e59d0008 	ldr	r0, [sp, #8]
  5e9fec:	e5421054 	strb	r1, [r2, #-84]
  5e9ff0:	e3a02073 	mov	r2, #115	; 0x73
  5e9ff4:	e59d1004 	ldr	r1, [sp, #4]
  5e9ff8:	e54e2054 	strb	r2, [lr, #-84]
  5e9ffc:	e3a02064 	mov	r2, #100	; 0x64
  5ea000:	e5402054 	strb	r2, [r0, #-84]
  5ea004:	e1a02006 	mov	r2, r6
  5ea008:	e5413054 	strb	r3, [r1, #-84]
  5ea00c:	e1a0000b 	mov	r0, fp
  5ea010:	e798100a 	ldr	r1, [r8, sl]
  5ea014:	e5911008 	ldr	r1, [r1, #8]
  5ea018:	e59110c8 	ldr	r1, [r1, #200]
  5ea01c:	eb05b8a8 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  5ea020:	e1a0100b 	mov	r1, fp
  5ea024:	e59d0014 	ldr	r0, [sp, #20]
  5ea028:	ebfa88e3 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  5ea02c:	e1a0000b 	mov	r0, fp
  5ea030:	ebf82a5d 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ea034:	e5953010 	ldr	r3, [r5, #16]
  5ea038:	e3530000 	cmp	r3, #0	; 0x0
  5ea03c:	0afffe29 	beq	5e98e8 <_ZN7ASpriteC2EPKc+0x44c>
  5ea040:	eafffe0e 	b	5e9880 <_ZN7ASpriteC2EPKc+0x3e4>
  5ea044:	e5953010 	ldr	r3, [r5, #16]
  5ea048:	e3530000 	cmp	r3, #0	; 0x0
  5ea04c:	0a00000d 	beq	5ea088 <_ZN7ASpriteC2EPKc+0xbec>
  5ea050:	e5d6c001 	ldrb	ip, [r6, #1]
  5ea054:	ed937a06 	flds	s14, [r3, #24]
  5ea058:	e5d61000 	ldrb	r1, [r6]
  5ea05c:	eeb87ac7 	fsitos	s14, s14
  5ea060:	e5d60002 	ldrb	r0, [r6, #2]
  5ea064:	e5d62003 	ldrb	r2, [r6, #3]
  5ea068:	e181140c 	orr	r1, r1, ip, lsl #8
  5ea06c:	e1813800 	orr	r3, r1, r0, lsl #16
  5ea070:	e1832c02 	orr	r2, r3, r2, lsl #24
  5ea074:	ee072a90 	fmsr	s15, r2
  5ea078:	eef87a67 	fuitos	s15, s15
  5ea07c:	eec77a27 	fdivs	s15, s14, s15
  5ea080:	edc57a02 	fsts	s15, [r5, #8]
  5ea084:	eafffe0c 	b	5e98bc <_ZN7ASpriteC2EPKc+0x420>
  5ea088:	e51f0430 	ldr	r0, [pc, #-1072]	; 5e9c60 <_ZN7ASpriteC2EPKc+0x7c4>
  5ea08c:	e3a010a6 	mov	r1, #166	; 0xa6
  5ea090:	e51f2434 	ldr	r2, [pc, #-1076]	; 5e9c64 <_ZN7ASpriteC2EPKc+0x7c8>
  5ea094:	e51f3434 	ldr	r3, [pc, #-1076]	; 5e9c68 <_ZN7ASpriteC2EPKc+0x7cc>
  5ea098:	e08f0000 	add	r0, pc, r0
  5ea09c:	e08f2002 	add	r2, pc, r2
  5ea0a0:	e08f3003 	add	r3, pc, r3
  5ea0a4:	ebf61cb5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5ea0a8:	e5953010 	ldr	r3, [r5, #16]
  5ea0ac:	eaffffe7 	b	5ea050 <_ZN7ASpriteC2EPKc+0xbb4>
  5ea0b0:	ebf61a5d 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
