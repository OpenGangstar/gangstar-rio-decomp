/* _ZN12StoryManager20loadReputationLevelsEPKc
 * StoryManager::loadReputationLevels(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9919
 * Address: 0x004624a8  Size: 0xb04
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 9919
 * Status: analysis listing
 */

004624a8 <_ZN12StoryManager20loadReputationLevelsEPKc>:
  4624a8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4624ac:	e24dde4a 	sub	sp, sp, #1184	; 0x4a0
  4624b0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4624b4:	e59f2abc 	ldr	r2, [pc, #2748]	; 462f78 <_ZN12StoryManager20loadReputationLevelsEPKc+0xad0>
  4624b8:	e28d3088 	add	r3, sp, #136	; 0x88
  4624bc:	e59fcab8 	ldr	ip, [pc, #2744]	; 462f7c <_ZN12StoryManager20loadReputationLevelsEPKc+0xad4>
  4624c0:	e243e004 	sub	lr, r3, #4	; 0x4
  4624c4:	e08f2002 	add	r2, pc, r2
  4624c8:	e58d2018 	str	r2, [sp, #24]
  4624cc:	e1a04000 	mov	r4, r0
  4624d0:	e58de01c 	str	lr, [sp, #28]
  4624d4:	e1a0000e 	mov	r0, lr
  4624d8:	e59de018 	ldr	lr, [sp, #24]
  4624dc:	e28d5038 	add	r5, sp, #56	; 0x38
  4624e0:	e58d3020 	str	r3, [sp, #32]
  4624e4:	e245500c 	sub	r5, r5, #12	; 0xc
  4624e8:	e3a02001 	mov	r2, #1	; 0x1
  4624ec:	e58dc024 	str	ip, [sp, #36]
  4624f0:	e79e300c 	ldr	r3, [lr, ip]
  4624f4:	e5933000 	ldr	r3, [r3]
  4624f8:	e58d34a4 	str	r3, [sp, #1188]
  4624fc:	eb034f4d 	bl	536238 <_ZN9ResStreamC1EPKci>
  462500:	e59d101c 	ldr	r1, [sp, #28]
  462504:	e3a02000 	mov	r2, #0	; 0x0
  462508:	e1a00005 	mov	r0, r5
  46250c:	eb034b56 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  462510:	e1a00005 	mov	r0, r5
  462514:	eb034bb3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  462518:	e1a00005 	mov	r0, r5
  46251c:	eb034bb1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  462520:	e3500000 	cmp	r0, #0	; 0x0
  462524:	e58d0010 	str	r0, [sp, #16]
  462528:	d28d8078 	addle	r8, sp, #120	; 0x78
  46252c:	da00005c 	ble	4626a4 <_ZN12StoryManager20loadReputationLevelsEPKc+0x1fc>
  462530:	e1a0a000 	mov	sl, r0
  462534:	e59f3a44 	ldr	r3, [pc, #2628]	; 462f80 <_ZN12StoryManager20loadReputationLevelsEPKc+0xad8>
  462538:	e59d0020 	ldr	r0, [sp, #32]
  46253c:	e284b024 	add	fp, r4, #36	; 0x24
  462540:	e08f3003 	add	r3, pc, r3
  462544:	e3a06000 	mov	r6, #0	; 0x0
  462548:	e240000c 	sub	r0, r0, #12	; 0xc
  46254c:	e28d8078 	add	r8, sp, #120	; 0x78
  462550:	e58d3008 	str	r3, [sp, #8]
  462554:	e58d000c 	str	r0, [sp, #12]
  462558:	ea000007 	b	46257c <_ZN12StoryManager20loadReputationLevelsEPKc+0xd4>
  46255c:	e3530000 	cmp	r3, #0	; 0x0
  462560:	15830000 	strne	r0, [r3]
  462564:	15943028 	ldrne	r3, [r4, #40]
  462568:	e2833004 	add	r3, r3, #4	; 0x4
  46256c:	e5843028 	str	r3, [r4, #40]
  462570:	e2866001 	add	r6, r6, #1	; 0x1
  462574:	e156000a 	cmp	r6, sl
  462578:	0a000049 	beq	4626a4 <_ZN12StoryManager20loadReputationLevelsEPKc+0x1fc>
  46257c:	e1a00005 	mov	r0, r5
  462580:	eb034b98 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  462584:	e5943028 	ldr	r3, [r4, #40]
  462588:	e594202c 	ldr	r2, [r4, #44]
  46258c:	e1530002 	cmp	r3, r2
  462590:	e1a07000 	mov	r7, r0
  462594:	1afffff0 	bne	46255c <_ZN12StoryManager20loadReputationLevelsEPKc+0xb4>
  462598:	e59d2008 	ldr	r2, [sp, #8]
  46259c:	e3a01001 	mov	r1, #1	; 0x1
  4625a0:	e1a0000b 	mov	r0, fp
  4625a4:	e58d307c 	str	r3, [sp, #124]
  4625a8:	ebfea037 	bl	40a68c <_ZNKSt6vectorIi13GameAllocatorIiEE12_M_check_lenEjPKc>
  4625ac:	e5943024 	ldr	r3, [r4, #36]
  4625b0:	e1a01008 	mov	r1, r8
  4625b4:	e58d3078 	str	r3, [sp, #120]
  4625b8:	e1a09000 	mov	r9, r0
  4625bc:	e59d000c 	ldr	r0, [sp, #12]
  4625c0:	ebfe8ec4 	bl	4060d8 <_ZN9__gnu_cxxmiIPiSt6vectorIi13GameAllocatorIiEEEENS_17__normal_iteratorIT_T0_E15difference_typeERKS9_SC_>
  4625c4:	e3590000 	cmp	r9, #0	; 0x0
  4625c8:	01a02009 	moveq	r2, r9
  4625cc:	e1a03000 	mov	r3, r0
  4625d0:	1a000238 	bne	462eb8 <_ZN12StoryManager20loadReputationLevelsEPKc+0xa10>
  4625d4:	e0891103 	add	r1, r9, r3, lsl #2
  4625d8:	e3510000 	cmp	r1, #0	; 0x0
  4625dc:	17897103 	strne	r7, [r9, r3, lsl #2]
  4625e0:	e5940024 	ldr	r0, [r4, #36]
  4625e4:	e59de07c 	ldr	lr, [sp, #124]
  4625e8:	e150000e 	cmp	r0, lr
  4625ec:	01a03009 	moveq	r3, r9
  4625f0:	0a00000d 	beq	46262c <_ZN12StoryManager20loadReputationLevelsEPKc+0x184>
  4625f4:	e2801004 	add	r1, r0, #4	; 0x4
  4625f8:	e3a03000 	mov	r3, #0	; 0x0
  4625fc:	e061100e 	rsb	r1, r1, lr
  462600:	e3c1c003 	bic	ip, r1, #3	; 0x3
  462604:	e28cc004 	add	ip, ip, #4	; 0x4
  462608:	e0891003 	add	r1, r9, r3
  46260c:	e3510000 	cmp	r1, #0	; 0x0
  462610:	17901003 	ldrne	r1, [r0, r3]
  462614:	17891003 	strne	r1, [r9, r3]
  462618:	e2833004 	add	r3, r3, #4	; 0x4
  46261c:	e153000c 	cmp	r3, ip
  462620:	1afffff8 	bne	462608 <_ZN12StoryManager20loadReputationLevelsEPKc+0x160>
  462624:	e59de07c 	ldr	lr, [sp, #124]
  462628:	e0893003 	add	r3, r9, r3
  46262c:	e594c028 	ldr	ip, [r4, #40]
  462630:	e2837004 	add	r7, r3, #4	; 0x4
  462634:	e15e000c 	cmp	lr, ip
  462638:	0a00000d 	beq	462674 <_ZN12StoryManager20loadReputationLevelsEPKc+0x1cc>
  46263c:	e1a0100e 	mov	r1, lr
  462640:	e1a03007 	mov	r3, r7
  462644:	e3530000 	cmp	r3, #0	; 0x0
  462648:	15910000 	ldrne	r0, [r1]
  46264c:	e2811004 	add	r1, r1, #4	; 0x4
  462650:	15830000 	strne	r0, [r3]
  462654:	e15c0001 	cmp	ip, r1
  462658:	e2833004 	add	r3, r3, #4	; 0x4
  46265c:	1afffff8 	bne	462644 <_ZN12StoryManager20loadReputationLevelsEPKc+0x19c>
  462660:	e28ee004 	add	lr, lr, #4	; 0x4
  462664:	e06e300c 	rsb	r3, lr, ip
  462668:	e3c33003 	bic	r3, r3, #3	; 0x3
  46266c:	e2833004 	add	r3, r3, #4	; 0x4
  462670:	e0877003 	add	r7, r7, r3
  462674:	e5940024 	ldr	r0, [r4, #36]
  462678:	e3500000 	cmp	r0, #0	; 0x0
  46267c:	0a000003 	beq	462690 <_ZN12StoryManager20loadReputationLevelsEPKc+0x1e8>
  462680:	e3a01000 	mov	r1, #0	; 0x0
  462684:	e58d2000 	str	r2, [sp]
  462688:	ebfca73c 	bl	38c380 <_Z10CustomFreePvi>
  46268c:	e59d2000 	ldr	r2, [sp]
  462690:	e0892002 	add	r2, r9, r2
  462694:	e5847028 	str	r7, [r4, #40]
  462698:	e584202c 	str	r2, [r4, #44]
  46269c:	e5849024 	str	r9, [r4, #36]
  4626a0:	eaffffb2 	b	462570 <_ZN12StoryManager20loadReputationLevelsEPKc+0xc8>
  4626a4:	e1a00005 	mov	r0, r5
  4626a8:	e3a06000 	mov	r6, #0	; 0x0
  4626ac:	eb034b4d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4626b0:	e2840030 	add	r0, r4, #48	; 0x30
  4626b4:	e248200c 	sub	r2, r8, #12	; 0xc
  4626b8:	e59d1010 	ldr	r1, [sp, #16]
  4626bc:	e58d606c 	str	r6, [sp, #108]
  4626c0:	e58d6070 	str	r6, [sp, #112]
  4626c4:	e58d6074 	str	r6, [sp, #116]
  4626c8:	eb00a9d2 	bl	48ce18 <_ZNSt6vectorIS_Ii13GameAllocatorIiEES0_IS2_EE6resizeEjS2_>
  4626cc:	e59d006c 	ldr	r0, [sp, #108]
  4626d0:	e1500006 	cmp	r0, r6
  4626d4:	0a000001 	beq	4626e0 <_ZN12StoryManager20loadReputationLevelsEPKc+0x238>
  4626d8:	e1a01006 	mov	r1, r6
  4626dc:	ebfca727 	bl	38c380 <_Z10CustomFreePvi>
  4626e0:	e59d1010 	ldr	r1, [sp, #16]
  4626e4:	e3510000 	cmp	r1, #0	; 0x0
  4626e8:	da000066 	ble	462888 <_ZN12StoryManager20loadReputationLevelsEPKc+0x3e0>
  4626ec:	e59f3890 	ldr	r3, [pc, #2192]	; 462f84 <_ZN12StoryManager20loadReputationLevelsEPKc+0xadc>
  4626f0:	e1a0a005 	mov	sl, r5
  4626f4:	e3a0b000 	mov	fp, #0	; 0x0
  4626f8:	e58d4008 	str	r4, [sp, #8]
  4626fc:	e08f3003 	add	r3, pc, r3
  462700:	e58db00c 	str	fp, [sp, #12]
  462704:	e58d3014 	str	r3, [sp, #20]
  462708:	e1a0000a 	mov	r0, sl
  46270c:	eb034b35 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  462710:	e2509000 	subs	r9, r0, #0	; 0x0
  462714:	da000052 	ble	462864 <_ZN12StoryManager20loadReputationLevelsEPKc+0x3bc>
  462718:	e3a06000 	mov	r6, #0	; 0x0
  46271c:	ea000007 	b	462740 <_ZN12StoryManager20loadReputationLevelsEPKc+0x298>
  462720:	e3550000 	cmp	r5, #0	; 0x0
  462724:	e2866001 	add	r6, r6, #1	; 0x1
  462728:	15850000 	strne	r0, [r5]
  46272c:	15945004 	ldrne	r5, [r4, #4]
  462730:	e1560009 	cmp	r6, r9
  462734:	e2855004 	add	r5, r5, #4	; 0x4
  462738:	e5845004 	str	r5, [r4, #4]
  46273c:	0a000048 	beq	462864 <_ZN12StoryManager20loadReputationLevelsEPKc+0x3bc>
  462740:	e1a0000a 	mov	r0, sl
  462744:	eb034b27 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  462748:	e59d2008 	ldr	r2, [sp, #8]
  46274c:	e5927030 	ldr	r7, [r2, #48]
  462750:	e087400b 	add	r4, r7, fp
  462754:	e5945004 	ldr	r5, [r4, #4]
  462758:	e5943008 	ldr	r3, [r4, #8]
  46275c:	e1550003 	cmp	r5, r3
  462760:	e1a08000 	mov	r8, r0
  462764:	1affffed 	bne	462720 <_ZN12StoryManager20loadReputationLevelsEPKc+0x278>
  462768:	e59d2014 	ldr	r2, [sp, #20]
  46276c:	e1a00004 	mov	r0, r4
  462770:	e3a01001 	mov	r1, #1	; 0x1
  462774:	ebfe9fc4 	bl	40a68c <_ZNKSt6vectorIi13GameAllocatorIiEE12_M_check_lenEjPKc>
  462778:	e797300b 	ldr	r3, [r7, fp]
  46277c:	e0633005 	rsb	r3, r3, r5
  462780:	e1a03143 	asr	r3, r3, #2
  462784:	e3500000 	cmp	r0, #0	; 0x0
  462788:	01a02000 	moveq	r2, r0
  46278c:	01a07002 	moveq	r7, r2
  462790:	1a0001b7 	bne	462e74 <_ZN12StoryManager20loadReputationLevelsEPKc+0x9cc>
  462794:	e0871103 	add	r1, r7, r3, lsl #2
  462798:	e3510000 	cmp	r1, #0	; 0x0
  46279c:	17878103 	strne	r8, [r7, r3, lsl #2]
  4627a0:	e5940000 	ldr	r0, [r4]
  4627a4:	e1550000 	cmp	r5, r0
  4627a8:	01a03007 	moveq	r3, r7
  4627ac:	0a00000d 	beq	4627e8 <_ZN12StoryManager20loadReputationLevelsEPKc+0x340>
  4627b0:	e2801004 	add	r1, r0, #4	; 0x4
  4627b4:	e3a03000 	mov	r3, #0	; 0x0
  4627b8:	e0611005 	rsb	r1, r1, r5
  4627bc:	e3c1c003 	bic	ip, r1, #3	; 0x3
  4627c0:	e28cc004 	add	ip, ip, #4	; 0x4
  4627c4:	e0871003 	add	r1, r7, r3
  4627c8:	e3510000 	cmp	r1, #0	; 0x0
  4627cc:	17901003 	ldrne	r1, [r0, r3]
  4627d0:	17871003 	strne	r1, [r7, r3]
  4627d4:	e2833004 	add	r3, r3, #4	; 0x4
  4627d8:	e153000c 	cmp	r3, ip
  4627dc:	1afffff8 	bne	4627c4 <_ZN12StoryManager20loadReputationLevelsEPKc+0x31c>
  4627e0:	e0805003 	add	r5, r0, r3
  4627e4:	e0873003 	add	r3, r7, r3
  4627e8:	e594c004 	ldr	ip, [r4, #4]
  4627ec:	e2838004 	add	r8, r3, #4	; 0x4
  4627f0:	e15c0005 	cmp	ip, r5
  4627f4:	0a00000d 	beq	462830 <_ZN12StoryManager20loadReputationLevelsEPKc+0x388>
  4627f8:	e1a01005 	mov	r1, r5
  4627fc:	e1a03008 	mov	r3, r8
  462800:	e3530000 	cmp	r3, #0	; 0x0
  462804:	15910000 	ldrne	r0, [r1]
  462808:	e2811004 	add	r1, r1, #4	; 0x4
  46280c:	15830000 	strne	r0, [r3]
  462810:	e15c0001 	cmp	ip, r1
  462814:	e2833004 	add	r3, r3, #4	; 0x4
  462818:	1afffff8 	bne	462800 <_ZN12StoryManager20loadReputationLevelsEPKc+0x358>
  46281c:	e2855004 	add	r5, r5, #4	; 0x4
  462820:	e065300c 	rsb	r3, r5, ip
  462824:	e3c33003 	bic	r3, r3, #3	; 0x3
  462828:	e2833004 	add	r3, r3, #4	; 0x4
  46282c:	e0888003 	add	r8, r8, r3
  462830:	e5940000 	ldr	r0, [r4]
  462834:	e3500000 	cmp	r0, #0	; 0x0
  462838:	0a000003 	beq	46284c <_ZN12StoryManager20loadReputationLevelsEPKc+0x3a4>
  46283c:	e3a01000 	mov	r1, #0	; 0x0
  462840:	e58d2000 	str	r2, [sp]
  462844:	ebfca6cd 	bl	38c380 <_Z10CustomFreePvi>
  462848:	e59d2000 	ldr	r2, [sp]
  46284c:	e2866001 	add	r6, r6, #1	; 0x1
  462850:	e0872002 	add	r2, r7, r2
  462854:	e1560009 	cmp	r6, r9
  462858:	e5842008 	str	r2, [r4, #8]
  46285c:	e8840180 	stm	r4, {r7, r8}
  462860:	1affffb6 	bne	462740 <_ZN12StoryManager20loadReputationLevelsEPKc+0x298>
  462864:	e59d300c 	ldr	r3, [sp, #12]
  462868:	e28bb00c 	add	fp, fp, #12	; 0xc
  46286c:	e59dc010 	ldr	ip, [sp, #16]
  462870:	e2833001 	add	r3, r3, #1	; 0x1
  462874:	e58d300c 	str	r3, [sp, #12]
  462878:	e153000c 	cmp	r3, ip
  46287c:	1affffa1 	bne	462708 <_ZN12StoryManager20loadReputationLevelsEPKc+0x260>
  462880:	e59d4008 	ldr	r4, [sp, #8]
  462884:	e1a0500a 	mov	r5, sl
  462888:	e1a00005 	mov	r0, r5
  46288c:	e3a06000 	mov	r6, #0	; 0x0
  462890:	eb034ad4 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  462894:	e28d2e4a 	add	r2, sp, #1184	; 0x4a0
  462898:	e2822008 	add	r2, r2, #8	; 0x8
  46289c:	e284003c 	add	r0, r4, #60	; 0x3c
  4628a0:	e59d1010 	ldr	r1, [sp, #16]
  4628a4:	e5226440 	str	r6, [r2, #-1088]!
  4628a8:	e2422008 	sub	r2, r2, #8	; 0x8
  4628ac:	e58d6060 	str	r6, [sp, #96]
  4628b0:	e58d6064 	str	r6, [sp, #100]
  4628b4:	eb00a957 	bl	48ce18 <_ZNSt6vectorIS_Ii13GameAllocatorIiEES0_IS2_EE6resizeEjS2_>
  4628b8:	e59d0060 	ldr	r0, [sp, #96]
  4628bc:	e1500006 	cmp	r0, r6
  4628c0:	0a000001 	beq	4628cc <_ZN12StoryManager20loadReputationLevelsEPKc+0x424>
  4628c4:	e1a01006 	mov	r1, r6
  4628c8:	ebfca6ac 	bl	38c380 <_Z10CustomFreePvi>
  4628cc:	e59de010 	ldr	lr, [sp, #16]
  4628d0:	e35e0000 	cmp	lr, #0	; 0x0
  4628d4:	da000018 	ble	46293c <_ZN12StoryManager20loadReputationLevelsEPKc+0x494>
  4628d8:	e3a06000 	mov	r6, #0	; 0x0
  4628dc:	e1a0a00e 	mov	sl, lr
  4628e0:	e1a08006 	mov	r8, r6
  4628e4:	e1a00005 	mov	r0, r5
  4628e8:	eb034abe 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4628ec:	e1a07000 	mov	r7, r0
  4628f0:	e594003c 	ldr	r0, [r4, #60]
  4628f4:	e1a01007 	mov	r1, r7
  4628f8:	e0800006 	add	r0, r0, r6
  4628fc:	eb00f0e1 	bl	49ec88 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x11e8>
  462900:	e3570000 	cmp	r7, #0	; 0x0
  462904:	da000008 	ble	46292c <_ZN12StoryManager20loadReputationLevelsEPKc+0x484>
  462908:	e3a09000 	mov	r9, #0	; 0x0
  46290c:	e594303c 	ldr	r3, [r4, #60]
  462910:	e1a00005 	mov	r0, r5
  462914:	e793b006 	ldr	fp, [r3, r6]
  462918:	eb034ab2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  46291c:	e78b0109 	str	r0, [fp, r9, lsl #2]
  462920:	e2899001 	add	r9, r9, #1	; 0x1
  462924:	e1590007 	cmp	r9, r7
  462928:	1afffff7 	bne	46290c <_ZN12StoryManager20loadReputationLevelsEPKc+0x464>
  46292c:	e2888001 	add	r8, r8, #1	; 0x1
  462930:	e286600c 	add	r6, r6, #12	; 0xc
  462934:	e158000a 	cmp	r8, sl
  462938:	1affffe9 	bne	4628e4 <_ZN12StoryManager20loadReputationLevelsEPKc+0x43c>
  46293c:	e1a00005 	mov	r0, r5
  462940:	e3a06000 	mov	r6, #0	; 0x0
  462944:	eb034aa7 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  462948:	e28d2058 	add	r2, sp, #88	; 0x58
  46294c:	e2840048 	add	r0, r4, #72	; 0x48
  462950:	e2422004 	sub	r2, r2, #4	; 0x4
  462954:	e59d1010 	ldr	r1, [sp, #16]
  462958:	e58d6054 	str	r6, [sp, #84]
  46295c:	e58d6058 	str	r6, [sp, #88]
  462960:	e58d605c 	str	r6, [sp, #92]
  462964:	eb00a92b 	bl	48ce18 <_ZNSt6vectorIS_Ii13GameAllocatorIiEES0_IS2_EE6resizeEjS2_>
  462968:	e59d0054 	ldr	r0, [sp, #84]
  46296c:	e1500006 	cmp	r0, r6
  462970:	0a000001 	beq	46297c <_ZN12StoryManager20loadReputationLevelsEPKc+0x4d4>
  462974:	e1a01006 	mov	r1, r6
  462978:	ebfca680 	bl	38c380 <_Z10CustomFreePvi>
  46297c:	e59d0010 	ldr	r0, [sp, #16]
  462980:	e3500000 	cmp	r0, #0	; 0x0
  462984:	da000018 	ble	4629ec <_ZN12StoryManager20loadReputationLevelsEPKc+0x544>
  462988:	e3a06000 	mov	r6, #0	; 0x0
  46298c:	e1a0a000 	mov	sl, r0
  462990:	e1a08006 	mov	r8, r6
  462994:	e1a00005 	mov	r0, r5
  462998:	eb034a92 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  46299c:	e1a07000 	mov	r7, r0
  4629a0:	e5940048 	ldr	r0, [r4, #72]
  4629a4:	e1a01007 	mov	r1, r7
  4629a8:	e0800006 	add	r0, r0, r6
  4629ac:	eb00f0b5 	bl	49ec88 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x11e8>
  4629b0:	e3570000 	cmp	r7, #0	; 0x0
  4629b4:	da000008 	ble	4629dc <_ZN12StoryManager20loadReputationLevelsEPKc+0x534>
  4629b8:	e3a09000 	mov	r9, #0	; 0x0
  4629bc:	e5943048 	ldr	r3, [r4, #72]
  4629c0:	e1a00005 	mov	r0, r5
  4629c4:	e793b006 	ldr	fp, [r3, r6]
  4629c8:	eb034a86 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4629cc:	e78b0109 	str	r0, [fp, r9, lsl #2]
  4629d0:	e2899001 	add	r9, r9, #1	; 0x1
  4629d4:	e1590007 	cmp	r9, r7
  4629d8:	1afffff7 	bne	4629bc <_ZN12StoryManager20loadReputationLevelsEPKc+0x514>
  4629dc:	e2888001 	add	r8, r8, #1	; 0x1
  4629e0:	e286600c 	add	r6, r6, #12	; 0xc
  4629e4:	e158000a 	cmp	r8, sl
  4629e8:	1affffe9 	bne	462994 <_ZN12StoryManager20loadReputationLevelsEPKc+0x4ec>
  4629ec:	e1a00005 	mov	r0, r5
  4629f0:	e28d6048 	add	r6, sp, #72	; 0x48
  4629f4:	eb034a7b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4629f8:	e2840054 	add	r0, r4, #84	; 0x54
  4629fc:	e59d1010 	ldr	r1, [sp, #16]
  462a00:	e1a02006 	mov	r2, r6
  462a04:	e3a07000 	mov	r7, #0	; 0x0
  462a08:	e58d7048 	str	r7, [sp, #72]
  462a0c:	e58d704c 	str	r7, [sp, #76]
  462a10:	e58d7050 	str	r7, [sp, #80]
  462a14:	eb00a8ff 	bl	48ce18 <_ZNSt6vectorIS_Ii13GameAllocatorIiEES0_IS2_EE6resizeEjS2_>
  462a18:	e59d0048 	ldr	r0, [sp, #72]
  462a1c:	e1500007 	cmp	r0, r7
  462a20:	0a000001 	beq	462a2c <_ZN12StoryManager20loadReputationLevelsEPKc+0x584>
  462a24:	e1a01007 	mov	r1, r7
  462a28:	ebfca654 	bl	38c380 <_Z10CustomFreePvi>
  462a2c:	e59d1010 	ldr	r1, [sp, #16]
  462a30:	e3510000 	cmp	r1, #0	; 0x0
  462a34:	da00001f 	ble	462ab8 <_ZN12StoryManager20loadReputationLevelsEPKc+0x610>
  462a38:	e3a07000 	mov	r7, #0	; 0x0
  462a3c:	e1a09001 	mov	r9, r1
  462a40:	e1a0a007 	mov	sl, r7
  462a44:	e58d6008 	str	r6, [sp, #8]
  462a48:	e1a00005 	mov	r0, r5
  462a4c:	eb034a65 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  462a50:	e1a08000 	mov	r8, r0
  462a54:	e5940054 	ldr	r0, [r4, #84]
  462a58:	e1a01008 	mov	r1, r8
  462a5c:	e0800007 	add	r0, r0, r7
  462a60:	eb00f088 	bl	49ec88 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x11e8>
  462a64:	e3580000 	cmp	r8, #0	; 0x0
  462a68:	da00000d 	ble	462aa4 <_ZN12StoryManager20loadReputationLevelsEPKc+0x5fc>
  462a6c:	e1a06005 	mov	r6, r5
  462a70:	e3a0b000 	mov	fp, #0	; 0x0
  462a74:	e1a05004 	mov	r5, r4
  462a78:	e1a04008 	mov	r4, r8
  462a7c:	e5953054 	ldr	r3, [r5, #84]
  462a80:	e1a00006 	mov	r0, r6
  462a84:	e7938007 	ldr	r8, [r3, r7]
  462a88:	eb034a56 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  462a8c:	e788010b 	str	r0, [r8, fp, lsl #2]
  462a90:	e28bb001 	add	fp, fp, #1	; 0x1
  462a94:	e15b0004 	cmp	fp, r4
  462a98:	1afffff7 	bne	462a7c <_ZN12StoryManager20loadReputationLevelsEPKc+0x5d4>
  462a9c:	e1a04005 	mov	r4, r5
  462aa0:	e1a05006 	mov	r5, r6
  462aa4:	e28aa001 	add	sl, sl, #1	; 0x1
  462aa8:	e287700c 	add	r7, r7, #12	; 0xc
  462aac:	e15a0009 	cmp	sl, r9
  462ab0:	1affffe4 	bne	462a48 <_ZN12StoryManager20loadReputationLevelsEPKc+0x5a0>
  462ab4:	e59d6008 	ldr	r6, [sp, #8]
  462ab8:	e1a00005 	mov	r0, r5
  462abc:	eb034a49 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  462ac0:	e594b064 	ldr	fp, [r4, #100]
  462ac4:	e5941060 	ldr	r1, [r4, #96]
  462ac8:	e3a02000 	mov	r2, #0	; 0x0
  462acc:	e58d2044 	str	r2, [sp, #68]
  462ad0:	e061300b 	rsb	r3, r1, fp
  462ad4:	e58d203c 	str	r2, [sp, #60]
  462ad8:	e58d2040 	str	r2, [sp, #64]
  462adc:	e1a03143 	asr	r3, r3, #2
  462ae0:	e0832103 	add	r2, r3, r3, lsl #2
  462ae4:	e0822202 	add	r2, r2, r2, lsl #4
  462ae8:	e0822402 	add	r2, r2, r2, lsl #8
  462aec:	e0822802 	add	r2, r2, r2, lsl #16
  462af0:	e0832082 	add	r2, r3, r2, lsl #1
  462af4:	e59d3010 	ldr	r3, [sp, #16]
  462af8:	e1530002 	cmp	r3, r2
  462afc:	2a0000d6 	bcs	462e5c <_ZN12StoryManager20loadReputationLevelsEPKc+0x9b4>
  462b00:	e0833083 	add	r3, r3, r3, lsl #1
  462b04:	e0813103 	add	r3, r1, r3, lsl #2
  462b08:	e58d3008 	str	r3, [sp, #8]
  462b0c:	e153000b 	cmp	r3, fp
  462b10:	0a000018 	beq	462b78 <_ZN12StoryManager20loadReputationLevelsEPKc+0x6d0>
  462b14:	e59fa46c 	ldr	sl, [pc, #1132]	; 462f88 <_ZN12StoryManager20loadReputationLevelsEPKc+0xae0>
  462b18:	e1a09003 	mov	r9, r3
  462b1c:	e59d8018 	ldr	r8, [sp, #24]
  462b20:	e58d400c 	str	r4, [sp, #12]
  462b24:	e58d5014 	str	r5, [sp, #20]
  462b28:	e8990050 	ldm	r9, {r4, r6}
  462b2c:	e1540006 	cmp	r4, r6
  462b30:	0a000006 	beq	462b50 <_ZN12StoryManager20loadReputationLevelsEPKc+0x6a8>
  462b34:	e798700a 	ldr	r7, [r8, sl]
  462b38:	e4945004 	ldr	r5, [r4], #4
  462b3c:	e245500c 	sub	r5, r5, #12	; 0xc
  462b40:	e1550007 	cmp	r5, r7
  462b44:	1a0000e3 	bne	462ed8 <_ZN12StoryManager20loadReputationLevelsEPKc+0xa30>
  462b48:	e1560004 	cmp	r6, r4
  462b4c:	1afffff9 	bne	462b38 <_ZN12StoryManager20loadReputationLevelsEPKc+0x690>
  462b50:	e5990000 	ldr	r0, [r9]
  462b54:	e3500000 	cmp	r0, #0	; 0x0
  462b58:	0a000001 	beq	462b64 <_ZN12StoryManager20loadReputationLevelsEPKc+0x6bc>
  462b5c:	e3a01000 	mov	r1, #0	; 0x0
  462b60:	ebfca606 	bl	38c380 <_Z10CustomFreePvi>
  462b64:	e289900c 	add	r9, r9, #12	; 0xc
  462b68:	e159000b 	cmp	r9, fp
  462b6c:	1affffed 	bne	462b28 <_ZN12StoryManager20loadReputationLevelsEPKc+0x680>
  462b70:	e59d400c 	ldr	r4, [sp, #12]
  462b74:	e59d5014 	ldr	r5, [sp, #20]
  462b78:	e59de008 	ldr	lr, [sp, #8]
  462b7c:	e584e064 	str	lr, [r4, #100]
  462b80:	e59d003c 	ldr	r0, [sp, #60]
  462b84:	e59d8040 	ldr	r8, [sp, #64]
  462b88:	e1500008 	cmp	r0, r8
  462b8c:	0a00000a 	beq	462bbc <_ZN12StoryManager20loadReputationLevelsEPKc+0x714>
  462b90:	e59f33f0 	ldr	r3, [pc, #1008]	; 462f88 <_ZN12StoryManager20loadReputationLevelsEPKc+0xae0>
  462b94:	e1a06000 	mov	r6, r0
  462b98:	e59d1018 	ldr	r1, [sp, #24]
  462b9c:	e791a003 	ldr	sl, [r1, r3]
  462ba0:	e4967004 	ldr	r7, [r6], #4
  462ba4:	e247700c 	sub	r7, r7, #12	; 0xc
  462ba8:	e157000a 	cmp	r7, sl
  462bac:	1a0000e7 	bne	462f50 <_ZN12StoryManager20loadReputationLevelsEPKc+0xaa8>
  462bb0:	e1580006 	cmp	r8, r6
  462bb4:	1afffff9 	bne	462ba0 <_ZN12StoryManager20loadReputationLevelsEPKc+0x6f8>
  462bb8:	e59d003c 	ldr	r0, [sp, #60]
  462bbc:	e3500000 	cmp	r0, #0	; 0x0
  462bc0:	0a000001 	beq	462bcc <_ZN12StoryManager20loadReputationLevelsEPKc+0x724>
  462bc4:	e3a01000 	mov	r1, #0	; 0x0
  462bc8:	ebfca5ec 	bl	38c380 <_Z10CustomFreePvi>
  462bcc:	e59d2010 	ldr	r2, [sp, #16]
  462bd0:	e3520000 	cmp	r2, #0	; 0x0
  462bd4:	da0000ae 	ble	462e94 <_ZN12StoryManager20loadReputationLevelsEPKc+0x9ec>
  462bd8:	e59d3020 	ldr	r3, [sp, #32]
  462bdc:	e3a06000 	mov	r6, #0	; 0x0
  462be0:	e59dc018 	ldr	ip, [sp, #24]
  462be4:	e2433008 	sub	r3, r3, #8	; 0x8
  462be8:	e58d3014 	str	r3, [sp, #20]
  462bec:	e59f3394 	ldr	r3, [pc, #916]	; 462f88 <_ZN12StoryManager20loadReputationLevelsEPKc+0xae0>
  462bf0:	e58d6008 	str	r6, [sp, #8]
  462bf4:	e79c3003 	ldr	r3, [ip, r3]
  462bf8:	e1a08003 	mov	r8, r3
  462bfc:	e283300c 	add	r3, r3, #12	; 0xc
  462c00:	e58d300c 	str	r3, [sp, #12]
  462c04:	e1a00005 	mov	r0, r5
  462c08:	eb0349f6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  462c0c:	e5942060 	ldr	r2, [r4, #96]
  462c10:	e59de00c 	ldr	lr, [sp, #12]
  462c14:	e0823006 	add	r3, r2, r6
  462c18:	e58de080 	str	lr, [sp, #128]
  462c1c:	e7921006 	ldr	r1, [r2, r6]
  462c20:	e593b004 	ldr	fp, [r3, #4]
  462c24:	e061200b 	rsb	r2, r1, fp
  462c28:	e1a02142 	asr	r2, r2, #2
  462c2c:	e1500002 	cmp	r0, r2
  462c30:	e1a07000 	mov	r7, r0
  462c34:	2a000082 	bcs	462e44 <_ZN12StoryManager20loadReputationLevelsEPKc+0x99c>
  462c38:	e0812100 	add	r2, r1, r0, lsl #2
  462c3c:	e152000b 	cmp	r2, fp
  462c40:	0a000006 	beq	462c60 <_ZN12StoryManager20loadReputationLevelsEPKc+0x7b8>
  462c44:	e1a0a002 	mov	sl, r2
  462c48:	e49a9004 	ldr	r9, [sl], #4
  462c4c:	e249900c 	sub	r9, r9, #12	; 0xc
  462c50:	e1590008 	cmp	r9, r8
  462c54:	1a0000a8 	bne	462efc <_ZN12StoryManager20loadReputationLevelsEPKc+0xa54>
  462c58:	e15b000a 	cmp	fp, sl
  462c5c:	1afffff9 	bne	462c48 <_ZN12StoryManager20loadReputationLevelsEPKc+0x7a0>
  462c60:	e5832004 	str	r2, [r3, #4]
  462c64:	e59da080 	ldr	sl, [sp, #128]
  462c68:	e24aa00c 	sub	sl, sl, #12	; 0xc
  462c6c:	e15a0008 	cmp	sl, r8
  462c70:	1a0000ad 	bne	462f2c <_ZN12StoryManager20loadReputationLevelsEPKc+0xa84>
  462c74:	e3570000 	cmp	r7, #0	; 0x0
  462c78:	da000008 	ble	462ca0 <_ZN12StoryManager20loadReputationLevelsEPKc+0x7f8>
  462c7c:	e3a0a000 	mov	sl, #0	; 0x0
  462c80:	e5943060 	ldr	r3, [r4, #96]
  462c84:	e1a00005 	mov	r0, r5
  462c88:	e7931006 	ldr	r1, [r3, r6]
  462c8c:	e081110a 	add	r1, r1, sl, lsl #2
  462c90:	e28aa001 	add	sl, sl, #1	; 0x1
  462c94:	eb034a6e 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  462c98:	e15a0007 	cmp	sl, r7
  462c9c:	1afffff7 	bne	462c80 <_ZN12StoryManager20loadReputationLevelsEPKc+0x7d8>
  462ca0:	e59d0008 	ldr	r0, [sp, #8]
  462ca4:	e286600c 	add	r6, r6, #12	; 0xc
  462ca8:	e59d1010 	ldr	r1, [sp, #16]
  462cac:	e2800001 	add	r0, r0, #1	; 0x1
  462cb0:	e58d0008 	str	r0, [sp, #8]
  462cb4:	e1500001 	cmp	r0, r1
  462cb8:	1affffd1 	bne	462c04 <_ZN12StoryManager20loadReputationLevelsEPKc+0x75c>
  462cbc:	e1a00005 	mov	r0, r5
  462cc0:	e59f82c4 	ldr	r8, [pc, #708]	; 462f8c <_ZN12StoryManager20loadReputationLevelsEPKc+0xae4>
  462cc4:	eb034dbe 	bl	5363c4 <_ZN6Stream5CloseEv>
  462cc8:	e59d001c 	ldr	r0, [sp, #28]
  462ccc:	eb033e9a 	bl	53273c <_ZN12BufferStream5CloseEv>
  462cd0:	e59f22b8 	ldr	r2, [pc, #696]	; 462f90 <_ZN12StoryManager20loadReputationLevelsEPKc+0xae8>
  462cd4:	e59f32b8 	ldr	r3, [pc, #696]	; 462f94 <_ZN12StoryManager20loadReputationLevelsEPKc+0xaec>
  462cd8:	e3a05000 	mov	r5, #0	; 0x0
  462cdc:	e59f02b4 	ldr	r0, [pc, #692]	; 462f98 <_ZN12StoryManager20loadReputationLevelsEPKc+0xaf0>
  462ce0:	e1a07005 	mov	r7, r5
  462ce4:	e59d1010 	ldr	r1, [sp, #16]
  462ce8:	e08f8008 	add	r8, pc, r8
  462cec:	e08f0000 	add	r0, pc, r0
  462cf0:	e58d2008 	str	r2, [sp, #8]
  462cf4:	e58d300c 	str	r3, [sp, #12]
  462cf8:	eb128882 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  462cfc:	e59fa298 	ldr	sl, [pc, #664]	; 462f9c <_ZN12StoryManager20loadReputationLevelsEPKc+0xaf4>
  462d00:	e1a06005 	mov	r6, r5
  462d04:	e59f9294 	ldr	r9, [pc, #660]	; 462fa0 <_ZN12StoryManager20loadReputationLevelsEPKc+0xaf8>
  462d08:	e08fa00a 	add	sl, pc, sl
  462d0c:	e08f9009 	add	r9, pc, r9
  462d10:	e5943024 	ldr	r3, [r4, #36]
  462d14:	e2866001 	add	r6, r6, #1	; 0x1
  462d18:	e59dc008 	ldr	ip, [sp, #8]
  462d1c:	e1a01006 	mov	r1, r6
  462d20:	e7932007 	ldr	r2, [r3, r7]
  462d24:	e08f000c 	add	r0, pc, ip
  462d28:	eb128876 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  462d2c:	e5942030 	ldr	r2, [r4, #48]
  462d30:	e0823005 	add	r3, r2, r5
  462d34:	e7921005 	ldr	r1, [r2, r5]
  462d38:	e593e004 	ldr	lr, [r3, #4]
  462d3c:	e061300e 	rsb	r3, r1, lr
  462d40:	e1b03123 	lsrs	r3, r3, #2
  462d44:	0a00001e 	beq	462dc4 <_ZN12StoryManager20loadReputationLevelsEPKc+0x91c>
  462d48:	e3a00000 	mov	r0, #0	; 0x0
  462d4c:	e1a0b006 	mov	fp, r6
  462d50:	e1a02001 	mov	r2, r1
  462d54:	e1a06004 	mov	r6, r4
  462d58:	e1a04000 	mov	r4, r0
  462d5c:	ea00000f 	b	462da0 <_ZN12StoryManager20loadReputationLevelsEPKc+0x8f8>
  462d60:	e3530002 	cmp	r3, #2	; 0x2
  462d64:	0a000012 	beq	462db4 <_ZN12StoryManager20loadReputationLevelsEPKc+0x90c>
  462d68:	e3530000 	cmp	r3, #0	; 0x0
  462d6c:	01a00009 	moveq	r0, r9
  462d70:	1a000004 	bne	462d88 <_ZN12StoryManager20loadReputationLevelsEPKc+0x8e0>
  462d74:	eb128863 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  462d78:	e5962030 	ldr	r2, [r6, #48]
  462d7c:	e0823005 	add	r3, r2, r5
  462d80:	e7922005 	ldr	r2, [r2, r5]
  462d84:	e593e004 	ldr	lr, [r3, #4]
  462d88:	e062300e 	rsb	r3, r2, lr
  462d8c:	e2844001 	add	r4, r4, #1	; 0x1
  462d90:	e1a00004 	mov	r0, r4
  462d94:	e1a01002 	mov	r1, r2
  462d98:	e1540143 	cmp	r4, r3, asr #2
  462d9c:	2a000006 	bcs	462dbc <_ZN12StoryManager20loadReputationLevelsEPKc+0x914>
  462da0:	e7913100 	ldr	r3, [r1, r0, lsl #2]
  462da4:	e3530001 	cmp	r3, #1	; 0x1
  462da8:	1affffec 	bne	462d60 <_ZN12StoryManager20loadReputationLevelsEPKc+0x8b8>
  462dac:	e1a00008 	mov	r0, r8
  462db0:	eaffffef 	b	462d74 <_ZN12StoryManager20loadReputationLevelsEPKc+0x8cc>
  462db4:	e1a0000a 	mov	r0, sl
  462db8:	eaffffed 	b	462d74 <_ZN12StoryManager20loadReputationLevelsEPKc+0x8cc>
  462dbc:	e1a04006 	mov	r4, r6
  462dc0:	e1a0600b 	mov	r6, fp
  462dc4:	e59de00c 	ldr	lr, [sp, #12]
  462dc8:	e2877004 	add	r7, r7, #4	; 0x4
  462dcc:	e285500c 	add	r5, r5, #12	; 0xc
  462dd0:	e08f000e 	add	r0, pc, lr
  462dd4:	eb12884b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  462dd8:	e59d0010 	ldr	r0, [sp, #16]
  462ddc:	e1560000 	cmp	r6, r0
  462de0:	1affffca 	bne	462d10 <_ZN12StoryManager20loadReputationLevelsEPKc+0x868>
  462de4:	e3a02001 	mov	r2, #1	; 0x1
  462de8:	e3a01000 	mov	r1, #0	; 0x0
  462dec:	e1a00004 	mov	r0, r4
  462df0:	eb000246 	bl	463710 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib>
  462df4:	e1a00004 	mov	r0, r4
  462df8:	e3a01000 	mov	r1, #0	; 0x0
  462dfc:	eb00031f 	bl	463a80 <_ZNK12StoryManager28UnlockAllSafeHousesWithLevelEi>
  462e00:	e59d1018 	ldr	r1, [sp, #24]
  462e04:	e59f3198 	ldr	r3, [pc, #408]	; 462fa4 <_ZN12StoryManager20loadReputationLevelsEPKc+0xafc>
  462e08:	e59d001c 	ldr	r0, [sp, #28]
  462e0c:	e7913003 	ldr	r3, [r1, r3]
  462e10:	e2833008 	add	r3, r3, #8	; 0x8
  462e14:	e58d302c 	str	r3, [sp, #44]
  462e18:	eb034d39 	bl	536304 <_ZN9ResStreamD1Ev>
  462e1c:	e59d2024 	ldr	r2, [sp, #36]
  462e20:	e59dc018 	ldr	ip, [sp, #24]
  462e24:	e79c3002 	ldr	r3, [ip, r2]
  462e28:	e59d24a4 	ldr	r2, [sp, #1188]
  462e2c:	e5933000 	ldr	r3, [r3]
  462e30:	e1520003 	cmp	r2, r3
  462e34:	1a00004e 	bne	462f74 <_ZN12StoryManager20loadReputationLevelsEPKc+0xacc>
  462e38:	e28dd0ac 	add	sp, sp, #172	; 0xac
  462e3c:	e28ddb01 	add	sp, sp, #1024	; 0x400
  462e40:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  462e44:	e1a00003 	mov	r0, r3
  462e48:	e1a0100b 	mov	r1, fp
  462e4c:	e0622007 	rsb	r2, r2, r7
  462e50:	e59d3014 	ldr	r3, [sp, #20]
  462e54:	eb00bdc3 	bl	492568 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS4_S6_EEjRKS4_>
  462e58:	eaffff81 	b	462c64 <_ZN12StoryManager20loadReputationLevelsEPKc+0x7bc>
  462e5c:	e0622003 	rsb	r2, r2, r3
  462e60:	e1a0100b 	mov	r1, fp
  462e64:	e246300c 	sub	r3, r6, #12	; 0xc
  462e68:	e2840060 	add	r0, r4, #96	; 0x60
  462e6c:	eb00c11e 	bl	4932ec <_ZNSt6vectorIS_ISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EES2_IS6_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS6_S8_EEjRKS6_>
  462e70:	eaffff42 	b	462b80 <_ZN12StoryManager20loadReputationLevelsEPKc+0x6d8>
  462e74:	e1a02100 	lsl	r2, r0, #2
  462e78:	e58d3004 	str	r3, [sp, #4]
  462e7c:	e1a00002 	mov	r0, r2
  462e80:	e58d2000 	str	r2, [sp]
  462e84:	ebfca537 	bl	38c368 <_Z11CustomAllocj>
  462e88:	e89d000c 	ldm	sp, {r2, r3}
  462e8c:	e1a07000 	mov	r7, r0
  462e90:	eafffe3f 	b	462794 <_ZN12StoryManager20loadReputationLevelsEPKc+0x2ec>
  462e94:	e1a00005 	mov	r0, r5
  462e98:	eb034d49 	bl	5363c4 <_ZN6Stream5CloseEv>
  462e9c:	e59d001c 	ldr	r0, [sp, #28]
  462ea0:	eb033e25 	bl	53273c <_ZN12BufferStream5CloseEv>
  462ea4:	e59f00fc 	ldr	r0, [pc, #252]	; 462fa8 <_ZN12StoryManager20loadReputationLevelsEPKc+0xb00>
  462ea8:	e59d1010 	ldr	r1, [sp, #16]
  462eac:	e08f0000 	add	r0, pc, r0
  462eb0:	eb128814 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  462eb4:	eaffffca 	b	462de4 <_ZN12StoryManager20loadReputationLevelsEPKc+0x93c>
  462eb8:	e1a02109 	lsl	r2, r9, #2
  462ebc:	e58d3004 	str	r3, [sp, #4]
  462ec0:	e1a00002 	mov	r0, r2
  462ec4:	e58d2000 	str	r2, [sp]
  462ec8:	ebfca526 	bl	38c368 <_Z11CustomAllocj>
  462ecc:	e89d000c 	ldm	sp, {r2, r3}
  462ed0:	e1a09000 	mov	r9, r0
  462ed4:	eafffdbe 	b	4625d4 <_ZN12StoryManager20loadReputationLevelsEPKc+0x12c>
  462ed8:	e2850008 	add	r0, r5, #8	; 0x8
  462edc:	e3e01000 	mvn	r1, #0	; 0x0
  462ee0:	eb2083fe 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  462ee4:	e3500000 	cmp	r0, #0	; 0x0
  462ee8:	caffff16 	bgt	462b48 <_ZN12StoryManager20loadReputationLevelsEPKc+0x6a0>
  462eec:	e1a00005 	mov	r0, r5
  462ef0:	e3a01000 	mov	r1, #0	; 0x0
  462ef4:	ebfca521 	bl	38c380 <_Z10CustomFreePvi>
  462ef8:	eaffff12 	b	462b48 <_ZN12StoryManager20loadReputationLevelsEPKc+0x6a0>
  462efc:	e2890008 	add	r0, r9, #8	; 0x8
  462f00:	e3e01000 	mvn	r1, #0	; 0x0
  462f04:	e88d000c 	stm	sp, {r2, r3}
  462f08:	eb2083f4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  462f0c:	e89d000c 	ldm	sp, {r2, r3}
  462f10:	e3500000 	cmp	r0, #0	; 0x0
  462f14:	caffff4f 	bgt	462c58 <_ZN12StoryManager20loadReputationLevelsEPKc+0x7b0>
  462f18:	e1a00009 	mov	r0, r9
  462f1c:	e3a01000 	mov	r1, #0	; 0x0
  462f20:	ebfca516 	bl	38c380 <_Z10CustomFreePvi>
  462f24:	e89d000c 	ldm	sp, {r2, r3}
  462f28:	eaffff4a 	b	462c58 <_ZN12StoryManager20loadReputationLevelsEPKc+0x7b0>
  462f2c:	e28a0008 	add	r0, sl, #8	; 0x8
  462f30:	e3e01000 	mvn	r1, #0	; 0x0
  462f34:	eb2083e9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  462f38:	e3500000 	cmp	r0, #0	; 0x0
  462f3c:	caffff4c 	bgt	462c74 <_ZN12StoryManager20loadReputationLevelsEPKc+0x7cc>
  462f40:	e1a0000a 	mov	r0, sl
  462f44:	e3a01000 	mov	r1, #0	; 0x0
  462f48:	ebfca50c 	bl	38c380 <_Z10CustomFreePvi>
  462f4c:	eaffff48 	b	462c74 <_ZN12StoryManager20loadReputationLevelsEPKc+0x7cc>
  462f50:	e2870008 	add	r0, r7, #8	; 0x8
  462f54:	e3e01000 	mvn	r1, #0	; 0x0
  462f58:	eb2083e0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  462f5c:	e3500000 	cmp	r0, #0	; 0x0
  462f60:	caffff12 	bgt	462bb0 <_ZN12StoryManager20loadReputationLevelsEPKc+0x708>
  462f64:	e1a00007 	mov	r0, r7
  462f68:	e3a01000 	mov	r1, #0	; 0x0
  462f6c:	ebfca503 	bl	38c380 <_Z10CustomFreePvi>
  462f70:	eaffff0e 	b	462bb0 <_ZN12StoryManager20loadReputationLevelsEPKc+0x708>
  462f74:	ebfc36ac 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  462f78:	00a22fe0 	.word	0x00a22fe0
  462f7c:	00004038 	.word	0x00004038
  462f80:	008c795c 	.word	0x008c795c
  462f84:	008c77a0 	.word	0x008c77a0
  462f88:	000041b8 	.word	0x000041b8
  462f8c:	008d4dfc 	.word	0x008d4dfc
  462f90:	008d4dac 	.word	0x008d4dac
  462f94:	00932f34 	.word	0x00932f34
  462f98:	008d4dcc 	.word	0x008d4dcc
  462f9c:	008d4de4 	.word	0x008d4de4
  462fa0:	008d4dd0 	.word	0x008d4dd0
  462fa4:	00003058 	.word	0x00003058
  462fa8:	008d4c0c 	.word	0x008d4c0c
