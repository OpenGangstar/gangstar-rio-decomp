/* _ZN17GameObjectManager9MakeAliasEPKcP11LevelObject
 * GameObjectManager::MakeAlias(char const*, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33251
 * Address: 0x005de52c  Size: 0x400
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 33251
 * Status: analysis listing
 */

005de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>:
  5de52c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5de530:	e1a06001 	mov	r6, r1
  5de534:	e59f13d4 	ldr	r1, [pc, #980]	; 5de910 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x3e4>
  5de538:	e24dd054 	sub	sp, sp, #84	; 0x54
  5de53c:	e59f83d0 	ldr	r8, [pc, #976]	; 5de914 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x3e8>
  5de540:	e3a05000 	mov	r5, #0	; 0x0
  5de544:	e59f33cc 	ldr	r3, [pc, #972]	; 5de918 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x3ec>
  5de548:	e1a04000 	mov	r4, r0
  5de54c:	e08f8008 	add	r8, pc, r8
  5de550:	e280009c 	add	r0, r0, #156	; 0x9c
  5de554:	e08f3003 	add	r3, pc, r3
  5de558:	e58d2014 	str	r2, [sp, #20]
  5de55c:	e58d3010 	str	r3, [sp, #16]
  5de560:	e28d2044 	add	r2, sp, #68	; 0x44
  5de564:	e58d0018 	str	r0, [sp, #24]
  5de568:	e28d3030 	add	r3, sp, #48	; 0x30
  5de56c:	e28d0048 	add	r0, sp, #72	; 0x48
  5de570:	e58d100c 	str	r1, [sp, #12]
  5de574:	e58d2020 	str	r2, [sp, #32]
  5de578:	e58d301c 	str	r3, [sp, #28]
  5de57c:	e58d0024 	str	r0, [sp, #36]
  5de580:	e594009c 	ldr	r0, [r4, #156]
  5de584:	e59430a0 	ldr	r3, [r4, #160]
  5de588:	e0603003 	rsb	r3, r0, r3
  5de58c:	e15501c3 	cmp	r5, r3, asr #3
  5de590:	2a000035 	bcs	5de66c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x140>
  5de594:	e1a0a185 	lsl	sl, r5, #3
  5de598:	e1a01006 	mov	r1, r6
  5de59c:	e080000a 	add	r0, r0, sl
  5de5a0:	eb1a4038 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  5de5a4:	e2509000 	subs	r9, r0, #0	; 0x0
  5de5a8:	12855001 	addne	r5, r5, #1	; 0x1
  5de5ac:	1afffff3 	bne	5de580 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x54>
  5de5b0:	e594309c 	ldr	r3, [r4, #156]
  5de5b4:	e59470a0 	ldr	r7, [r4, #160]
  5de5b8:	e083a00a 	add	sl, r3, sl
  5de5bc:	e0637007 	rsb	r7, r3, r7
  5de5c0:	e1a0000a 	mov	r0, sl
  5de5c4:	e3c77007 	bic	r7, r7, #7	; 0x7
  5de5c8:	e2477008 	sub	r7, r7, #8	; 0x8
  5de5cc:	e0837007 	add	r7, r3, r7
  5de5d0:	e1a01007 	mov	r1, r7
  5de5d4:	eb1a4428 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  5de5d8:	e5973004 	ldr	r3, [r7, #4]
  5de5dc:	e59d100c 	ldr	r1, [sp, #12]
  5de5e0:	e58a3004 	str	r3, [sl, #4]
  5de5e4:	e7987001 	ldr	r7, [r8, r1]
  5de5e8:	e594a0a0 	ldr	sl, [r4, #160]
  5de5ec:	e594309c 	ldr	r3, [r4, #156]
  5de5f0:	e287200c 	add	r2, r7, #12	; 0xc
  5de5f4:	e58d2030 	str	r2, [sp, #48]
  5de5f8:	e063200a 	rsb	r2, r3, sl
  5de5fc:	e58d9034 	str	r9, [sp, #52]
  5de600:	e1a021c2 	asr	r2, r2, #3
  5de604:	e2521001 	subs	r1, r2, #1	; 0x1
  5de608:	3a000045 	bcc	5de724 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x1f8>
  5de60c:	e0833181 	add	r3, r3, r1, lsl #3
  5de610:	e153000a 	cmp	r3, sl
  5de614:	0a000007 	beq	5de638 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x10c>
  5de618:	e1a09003 	mov	r9, r3
  5de61c:	e599b000 	ldr	fp, [r9]
  5de620:	e2899008 	add	r9, r9, #8	; 0x8
  5de624:	e24bb00c 	sub	fp, fp, #12	; 0xc
  5de628:	e15b0007 	cmp	fp, r7
  5de62c:	1a00009d 	bne	5de8a8 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x37c>
  5de630:	e159000a 	cmp	r9, sl
  5de634:	1afffff8 	bne	5de61c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0xf0>
  5de638:	e58430a0 	str	r3, [r4, #160]
  5de63c:	e59da030 	ldr	sl, [sp, #48]
  5de640:	e24aa00c 	sub	sl, sl, #12	; 0xc
  5de644:	e15a0007 	cmp	sl, r7
  5de648:	1a0000a7 	bne	5de8ec <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x3c0>
  5de64c:	e59d0010 	ldr	r0, [sp, #16]
  5de650:	e1a01006 	mov	r1, r6
  5de654:	eb0c9a2b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5de658:	e594009c 	ldr	r0, [r4, #156]
  5de65c:	e59430a0 	ldr	r3, [r4, #160]
  5de660:	e0603003 	rsb	r3, r0, r3
  5de664:	e15501c3 	cmp	r5, r3, asr #3
  5de668:	3affffc9 	bcc	5de594 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x68>
  5de66c:	e28d7038 	add	r7, sp, #56	; 0x38
  5de670:	e28d204c 	add	r2, sp, #76	; 0x4c
  5de674:	e1a01006 	mov	r1, r6
  5de678:	e1a00007 	mov	r0, r7
  5de67c:	e28d5028 	add	r5, sp, #40	; 0x28
  5de680:	eb1a40a5 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5de684:	e1a01007 	mov	r1, r7
  5de688:	e1a00005 	mov	r0, r5
  5de68c:	eb1a43ca 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  5de690:	e59d2014 	ldr	r2, [sp, #20]
  5de694:	e59d0038 	ldr	r0, [sp, #56]
  5de698:	e28d1040 	add	r1, sp, #64	; 0x40
  5de69c:	e240000c 	sub	r0, r0, #12	; 0xc
  5de6a0:	e58d202c 	str	r2, [sp, #44]
  5de6a4:	eb1a3e33 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5de6a8:	e59f326c 	ldr	r3, [pc, #620]	; 5de91c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x3f0>
  5de6ac:	e7983003 	ldr	r3, [r8, r3]
  5de6b0:	e5d33000 	ldrb	r3, [r3]
  5de6b4:	e3530000 	cmp	r3, #0	; 0x0
  5de6b8:	1a00001f 	bne	5de73c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x210>
  5de6bc:	e59470a0 	ldr	r7, [r4, #160]
  5de6c0:	e59430a4 	ldr	r3, [r4, #164]
  5de6c4:	e1570003 	cmp	r7, r3
  5de6c8:	0a00002c 	beq	5de780 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x254>
  5de6cc:	e3570000 	cmp	r7, #0	; 0x0
  5de6d0:	0a000005 	beq	5de6ec <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x1c0>
  5de6d4:	e1a00007 	mov	r0, r7
  5de6d8:	e1a01005 	mov	r1, r5
  5de6dc:	eb1a43b6 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  5de6e0:	e59d302c 	ldr	r3, [sp, #44]
  5de6e4:	e5873004 	str	r3, [r7, #4]
  5de6e8:	e59470a0 	ldr	r7, [r4, #160]
  5de6ec:	e2877008 	add	r7, r7, #8	; 0x8
  5de6f0:	e58470a0 	str	r7, [r4, #160]
  5de6f4:	e59d1014 	ldr	r1, [sp, #20]
  5de6f8:	e59f3220 	ldr	r3, [pc, #544]	; 5de920 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x3f4>
  5de6fc:	e5912030 	ldr	r2, [r1, #48]
  5de700:	e08f3003 	add	r3, pc, r3
  5de704:	e1520003 	cmp	r2, r3
  5de708:	0a000062 	beq	5de898 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x36c>
  5de70c:	e59d0028 	ldr	r0, [sp, #40]
  5de710:	e28d103c 	add	r1, sp, #60	; 0x3c
  5de714:	e240000c 	sub	r0, r0, #12	; 0xc
  5de718:	eb1a3e16 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5de71c:	e28dd054 	add	sp, sp, #84	; 0x54
  5de720:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5de724:	e0622001 	rsb	r2, r2, r1
  5de728:	e59d0018 	ldr	r0, [sp, #24]
  5de72c:	e1a0100a 	mov	r1, sl
  5de730:	e59d301c 	ldr	r3, [sp, #28]
  5de734:	eb000b22 	bl	5e13c4 <_ZNSt6vectorIN17GameObjectManager5AliasE13GameAllocatorIS1_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS1_S4_EEjRKS1_>
  5de738:	eaffffbf 	b	5de63c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x110>
  5de73c:	e59d0014 	ldr	r0, [sp, #20]
  5de740:	e1a01006 	mov	r1, r6
  5de744:	e594c010 	ldr	ip, [r4, #16]
  5de748:	e3a02000 	mov	r2, #0	; 0x0
  5de74c:	e5903050 	ldr	r3, [r0, #80]
  5de750:	e5907030 	ldr	r7, [r0, #48]
  5de754:	e59f01c8 	ldr	r0, [pc, #456]	; 5de924 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x3f8>
  5de758:	e1a0e303 	lsl	lr, r3, #6
  5de75c:	e08f0000 	add	r0, pc, r0
  5de760:	e04e3183 	sub	r3, lr, r3, lsl #3
  5de764:	e79c3003 	ldr	r3, [ip, r3]
  5de768:	e58d7000 	str	r7, [sp]
  5de76c:	eb0c99e5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5de770:	e59470a0 	ldr	r7, [r4, #160]
  5de774:	e59430a4 	ldr	r3, [r4, #164]
  5de778:	e1570003 	cmp	r7, r3
  5de77c:	1affffd2 	bne	5de6cc <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x1a0>
  5de780:	e59f21a0 	ldr	r2, [pc, #416]	; 5de928 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x3fc>
  5de784:	e3a01001 	mov	r1, #1	; 0x1
  5de788:	e59d0018 	ldr	r0, [sp, #24]
  5de78c:	e08f2002 	add	r2, pc, r2
  5de790:	eb000bee 	bl	5e1750 <_ZNKSt6vectorIN17GameObjectManager5AliasE13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  5de794:	e594909c 	ldr	r9, [r4, #156]
  5de798:	e0699007 	rsb	r9, r9, r7
  5de79c:	e1a091c9 	asr	r9, r9, #3
  5de7a0:	e3500000 	cmp	r0, #0	; 0x0
  5de7a4:	01a08000 	moveq	r8, r0
  5de7a8:	01a0a008 	moveq	sl, r8
  5de7ac:	1a000049 	bne	5de8d8 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x3ac>
  5de7b0:	e0989189 	adds	r9, r8, r9, lsl #3
  5de7b4:	0a000004 	beq	5de7cc <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x2a0>
  5de7b8:	e1a01005 	mov	r1, r5
  5de7bc:	e1a00009 	mov	r0, r9
  5de7c0:	eb1a437d 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  5de7c4:	e59d302c 	ldr	r3, [sp, #44]
  5de7c8:	e5893004 	str	r3, [r9, #4]
  5de7cc:	e594909c 	ldr	r9, [r4, #156]
  5de7d0:	e1570009 	cmp	r7, r9
  5de7d4:	01a05008 	moveq	r5, r8
  5de7d8:	0a00000b 	beq	5de80c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x2e0>
  5de7dc:	e1a05008 	mov	r5, r8
  5de7e0:	e3550000 	cmp	r5, #0	; 0x0
  5de7e4:	e1a00005 	mov	r0, r5
  5de7e8:	e1a01009 	mov	r1, r9
  5de7ec:	0a000002 	beq	5de7fc <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x2d0>
  5de7f0:	eb1a4371 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  5de7f4:	e5993004 	ldr	r3, [r9, #4]
  5de7f8:	e5853004 	str	r3, [r5, #4]
  5de7fc:	e2899008 	add	r9, r9, #8	; 0x8
  5de800:	e2855008 	add	r5, r5, #8	; 0x8
  5de804:	e1590007 	cmp	r9, r7
  5de808:	1afffff4 	bne	5de7e0 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x2b4>
  5de80c:	e59490a0 	ldr	r9, [r4, #160]
  5de810:	e2855008 	add	r5, r5, #8	; 0x8
  5de814:	e1570009 	cmp	r7, r9
  5de818:	0a00000b 	beq	5de84c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x320>
  5de81c:	e3550000 	cmp	r5, #0	; 0x0
  5de820:	e1a00005 	mov	r0, r5
  5de824:	e1a01007 	mov	r1, r7
  5de828:	0a000002 	beq	5de838 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x30c>
  5de82c:	eb1a4362 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  5de830:	e5973004 	ldr	r3, [r7, #4]
  5de834:	e5853004 	str	r3, [r5, #4]
  5de838:	e2877008 	add	r7, r7, #8	; 0x8
  5de83c:	e2855008 	add	r5, r5, #8	; 0x8
  5de840:	e1590007 	cmp	r9, r7
  5de844:	1afffff4 	bne	5de81c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x2f0>
  5de848:	e59490a0 	ldr	r9, [r4, #160]
  5de84c:	e594009c 	ldr	r0, [r4, #156]
  5de850:	e1500009 	cmp	r0, r9
  5de854:	e1a07000 	mov	r7, r0
  5de858:	0a000005 	beq	5de874 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x348>
  5de85c:	e1a00007 	mov	r0, r7
  5de860:	e2877008 	add	r7, r7, #8	; 0x8
  5de864:	eb1a4102 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  5de868:	e1590007 	cmp	r9, r7
  5de86c:	1afffffa 	bne	5de85c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x330>
  5de870:	e594009c 	ldr	r0, [r4, #156]
  5de874:	e3500000 	cmp	r0, #0	; 0x0
  5de878:	0a000001 	beq	5de884 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x358>
  5de87c:	e3a01000 	mov	r1, #0	; 0x0
  5de880:	ebf6b6be 	bl	38c380 <_Z10CustomFreePvi>
  5de884:	e088a00a 	add	sl, r8, sl
  5de888:	e58450a0 	str	r5, [r4, #160]
  5de88c:	e584a0a4 	str	sl, [r4, #164]
  5de890:	e584809c 	str	r8, [r4, #156]
  5de894:	eaffff96 	b	5de6f4 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x1c8>
  5de898:	e1a00001 	mov	r0, r1
  5de89c:	e1a01006 	mov	r1, r6
  5de8a0:	ebf7bc23 	bl	3cd934 <_ZN11LevelObject7SetNameEPKc>
  5de8a4:	eaffff98 	b	5de70c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x1e0>
  5de8a8:	e3e01000 	mvn	r1, #0	; 0x0
  5de8ac:	e28b0008 	add	r0, fp, #8	; 0x8
  5de8b0:	e58d3008 	str	r3, [sp, #8]
  5de8b4:	eb1a9589 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5de8b8:	e59d3008 	ldr	r3, [sp, #8]
  5de8bc:	e3500000 	cmp	r0, #0	; 0x0
  5de8c0:	caffff5a 	bgt	5de630 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x104>
  5de8c4:	e1a0000b 	mov	r0, fp
  5de8c8:	e59d1024 	ldr	r1, [sp, #36]
  5de8cc:	eb1a3da8 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5de8d0:	e59d3008 	ldr	r3, [sp, #8]
  5de8d4:	eaffff55 	b	5de630 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x104>
  5de8d8:	e1a0a180 	lsl	sl, r0, #3
  5de8dc:	e1a0000a 	mov	r0, sl
  5de8e0:	ebf6b6a0 	bl	38c368 <_Z11CustomAllocj>
  5de8e4:	e1a08000 	mov	r8, r0
  5de8e8:	eaffffb0 	b	5de7b0 <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x284>
  5de8ec:	e28a0008 	add	r0, sl, #8	; 0x8
  5de8f0:	e3e01000 	mvn	r1, #0	; 0x0
  5de8f4:	eb1a9579 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5de8f8:	e3500000 	cmp	r0, #0	; 0x0
  5de8fc:	caffff52 	bgt	5de64c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x120>
  5de900:	e1a0000a 	mov	r0, sl
  5de904:	e59d1020 	ldr	r1, [sp, #32]
  5de908:	eb1a3d99 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5de90c:	eaffff4e 	b	5de64c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject+0x120>
  5de910:	00004b4c 	.word	0x00004b4c
  5de914:	008a6f58 	.word	0x008a6f58
  5de918:	0077470c 	.word	0x0077470c
  5de91c:	00003adc 	.word	0x00003adc
  5de920:	00795de4 	.word	0x00795de4
  5de924:	00774528 	.word	0x00774528
  5de928:	0074b710 	.word	0x0074b710
