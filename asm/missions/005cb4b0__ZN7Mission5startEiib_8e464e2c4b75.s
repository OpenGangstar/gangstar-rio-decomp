/* _ZN7Mission5startEiib
 * Mission::start(int, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30128
 * Address: 0x005cb4b0  Size: 0x340
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 30128
 * Status: analysis listing
 */

005cb4b0 <_ZN7Mission5startEiib>:
  5cb4b0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5cb4b4:	eddf7ac0 	flds	s15, [pc, #768]
  5cb4b8:	e59f5300 	ldr	r5, [pc, #768]	; 5cb7c0 <_ZN7Mission5startEiib+0x310>
  5cb4bc:	edc07a30 	fsts	s15, [r0, #192]
  5cb4c0:	e2516000 	subs	r6, r1, #0	; 0x0
  5cb4c4:	e1a0a003 	mov	sl, r3
  5cb4c8:	e08f5005 	add	r5, pc, r5
  5cb4cc:	e3a03000 	mov	r3, #0	; 0x0
  5cb4d0:	e24dd024 	sub	sp, sp, #36	; 0x24
  5cb4d4:	e1a04000 	mov	r4, r0
  5cb4d8:	e1a08002 	mov	r8, r2
  5cb4dc:	edc07a2f 	fsts	s15, [r0, #188]
  5cb4e0:	e58030b8 	str	r3, [r0, #184]
  5cb4e4:	ba000002 	blt	5cb4f4 <_ZN7Mission5startEiib+0x44>
  5cb4e8:	e5903078 	ldr	r3, [r0, #120]
  5cb4ec:	e1560003 	cmp	r6, r3
  5cb4f0:	ba000002 	blt	5cb500 <_ZN7Mission5startEiib+0x50>
  5cb4f4:	e3a00000 	mov	r0, #0	; 0x0
  5cb4f8:	e28dd024 	add	sp, sp, #36	; 0x24
  5cb4fc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5cb500:	e28d7018 	add	r7, sp, #24	; 0x18
  5cb504:	e1a00007 	mov	r0, r7
  5cb508:	ebfa2ffc 	bl	457500 <_ZN8SaveGameC1Ev>
  5cb50c:	ebfa43ae 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  5cb510:	e1a01000 	mov	r1, r0
  5cb514:	e1a00007 	mov	r0, r7
  5cb518:	ebfa3052 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  5cb51c:	ebfa43ae 	bl	45c3dc <_ZN8SaveGame25GetDefaultScriptsFilenameEv>
  5cb520:	e1a01000 	mov	r1, r0
  5cb524:	e1a00007 	mov	r0, r7
  5cb528:	ebfa3632 	bl	458df8 <_ZN8SaveGame20SampleAndSaveScriptsEPKc>
  5cb52c:	e59f2290 	ldr	r2, [pc, #656]	; 5cb7c4 <_ZN7Mission5startEiib+0x314>
  5cb530:	e3e03000 	mvn	r3, #0	; 0x0
  5cb534:	e5846014 	str	r6, [r4, #20]
  5cb538:	e5843028 	str	r3, [r4, #40]
  5cb53c:	e7959002 	ldr	r9, [r5, r2]
  5cb540:	e58430a8 	str	r3, [r4, #168]
  5cb544:	e5993000 	ldr	r3, [r9]
  5cb548:	e3130001 	tst	r3, #1	; 0x1
  5cb54c:	0a00001c 	beq	5cb5c4 <_ZN7Mission5startEiib+0x114>
  5cb550:	e59f6270 	ldr	r6, [pc, #624]	; 5cb7c8 <_ZN7Mission5startEiib+0x318>
  5cb554:	e7950006 	ldr	r0, [r5, r6]
  5cb558:	ebf95cd4 	bl	4228b0 <_ZN11CHudManager12hideMinisaveEv>
  5cb55c:	e35a0000 	cmp	sl, #0	; 0x0
  5cb560:	0a00004f 	beq	5cb6a4 <_ZN7Mission5startEiib+0x1f4>
  5cb564:	e3a03064 	mov	r3, #100	; 0x64
  5cb568:	e584301c 	str	r3, [r4, #28]
  5cb56c:	e5843018 	str	r3, [r4, #24]
  5cb570:	e3a03000 	mov	r3, #0	; 0x0
  5cb574:	e5c430b1 	strb	r3, [r4, #177]
  5cb578:	e3a03002 	mov	r3, #2	; 0x2
  5cb57c:	e584303c 	str	r3, [r4, #60]
  5cb580:	e3a00000 	mov	r0, #0	; 0x0
  5cb584:	ebfac5c6 	bl	47cca4 <_ZN18SideMissionManager4stopEb>
  5cb588:	e59f323c 	ldr	r3, [pc, #572]	; 5cb7cc <_ZN7Mission5startEiib+0x31c>
  5cb58c:	e7956003 	ldr	r6, [r5, r3]
  5cb590:	e5968000 	ldr	r8, [r6]
  5cb594:	e3580000 	cmp	r8, #0	; 0x0
  5cb598:	0a00006e 	beq	5cb758 <_ZN7Mission5startEiib+0x2a8>
  5cb59c:	e1a00008 	mov	r0, r8
  5cb5a0:	ebfa1806 	bl	4515c0 <_ZN18WantedLevelManager16resetWantedLevelEv>
  5cb5a4:	e1a00004 	mov	r0, r4
  5cb5a8:	eb000683 	bl	5ccfbc <_ZNK7Mission26getCurrentTrackMissionTypeEv>
  5cb5ac:	e2508000 	subs	r8, r0, #0	; 0x0
  5cb5b0:	1a000014 	bne	5cb608 <_ZN7Mission5startEiib+0x158>
  5cb5b4:	e1a00007 	mov	r0, r7
  5cb5b8:	ebfa2feb 	bl	45756c <_ZN8SaveGameD1Ev>
  5cb5bc:	e3a00001 	mov	r0, #1	; 0x1
  5cb5c0:	eaffffcc 	b	5cb4f8 <_ZN7Mission5startEiib+0x48>
  5cb5c4:	e1a00009 	mov	r0, r9
  5cb5c8:	ebf6963a 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5cb5cc:	e3500000 	cmp	r0, #0	; 0x0
  5cb5d0:	0affffde 	beq	5cb550 <_ZN7Mission5startEiib+0xa0>
  5cb5d4:	e59f61ec 	ldr	r6, [pc, #492]	; 5cb7c8 <_ZN7Mission5startEiib+0x318>
  5cb5d8:	e795b006 	ldr	fp, [r5, r6]
  5cb5dc:	e1a0000b 	mov	r0, fp
  5cb5e0:	ebf95344 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  5cb5e4:	e1a00009 	mov	r0, r9
  5cb5e8:	ebf696e0 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5cb5ec:	e59f31dc 	ldr	r3, [pc, #476]	; 5cb7d0 <_ZN7Mission5startEiib+0x320>
  5cb5f0:	e1a0000b 	mov	r0, fp
  5cb5f4:	e7951003 	ldr	r1, [r5, r3]
  5cb5f8:	e59f31d4 	ldr	r3, [pc, #468]	; 5cb7d4 <_ZN7Mission5startEiib+0x324>
  5cb5fc:	e7952003 	ldr	r2, [r5, r3]
  5cb600:	ebf69506 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5cb604:	eaffffd2 	b	5cb554 <_ZN7Mission5startEiib+0xa4>
  5cb608:	e59f21c8 	ldr	r2, [pc, #456]	; 5cb7d8 <_ZN7Mission5startEiib+0x328>
  5cb60c:	e3073abc 	movw	r3, #31420	; 0x7abc
  5cb610:	e3403001 	movt	r3, #1	; 0x1
  5cb614:	e7952002 	ldr	r2, [r5, r2]
  5cb618:	e5922000 	ldr	r2, [r2]
  5cb61c:	e7923003 	ldr	r3, [r2, r3]
  5cb620:	e593301c 	ldr	r3, [r3, #28]
  5cb624:	e1a00003 	mov	r0, r3
  5cb628:	e5933000 	ldr	r3, [r3]
  5cb62c:	e1a0e00f 	mov	lr, pc
  5cb630:	e593f010 	ldr	pc, [r3, #16]
  5cb634:	e59f31a0 	ldr	r3, [pc, #416]	; 5cb7dc <_ZN7Mission5startEiib+0x32c>
  5cb638:	e7953003 	ldr	r3, [r5, r3]
  5cb63c:	e5830000 	str	r0, [r3]
  5cb640:	eb199576 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5cb644:	e59f3194 	ldr	r3, [pc, #404]	; 5cb7e0 <_ZN7Mission5startEiib+0x330>
  5cb648:	e5941014 	ldr	r1, [r4, #20]
  5cb64c:	e5942070 	ldr	r2, [r4, #112]
  5cb650:	e7953003 	ldr	r3, [r5, r3]
  5cb654:	e7922101 	ldr	r2, [r2, r1, lsl #2]
  5cb658:	e5933000 	ldr	r3, [r3]
  5cb65c:	e5925034 	ldr	r5, [r2, #52]
  5cb660:	e593467c 	ldr	r4, [r3, #1660]
  5cb664:	e2844001 	add	r4, r4, #1	; 0x1
  5cb668:	e1a06000 	mov	r6, r0
  5cb66c:	e1a00003 	mov	r0, r3
  5cb670:	ebfba72f 	bl	4b5334 <_ZN6Player7getCashEv>
  5cb674:	e1a01008 	mov	r1, r8
  5cb678:	e1a02005 	mov	r2, r5
  5cb67c:	e302332d 	movw	r3, #9005	; 0x232d
  5cb680:	e3a0c000 	mov	ip, #0	; 0x0
  5cb684:	e58d4004 	str	r4, [sp, #4]
  5cb688:	e58dc00c 	str	ip, [sp, #12]
  5cb68c:	e58dc000 	str	ip, [sp]
  5cb690:	e58dc008 	str	ip, [sp, #8]
  5cb694:	e58d0010 	str	r0, [sp, #16]
  5cb698:	e1a00006 	mov	r0, r6
  5cb69c:	eb00067e 	bl	5cd09c <_ZNK7Mission17getMissionChapterEi+0x84>
  5cb6a0:	eaffffc3 	b	5cb5b4 <_ZN7Mission5startEiib+0x104>
  5cb6a4:	e3a06001 	mov	r6, #1	; 0x1
  5cb6a8:	e584603c 	str	r6, [r4, #60]
  5cb6ac:	ebf6fd11 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5cb6b0:	ebf96432 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  5cb6b4:	e3780001 	cmn	r8, #1	; 0x1
  5cb6b8:	e5848018 	str	r8, [r4, #24]
  5cb6bc:	e584801c 	str	r8, [r4, #28]
  5cb6c0:	0a000031 	beq	5cb78c <_ZN7Mission5startEiib+0x2dc>
  5cb6c4:	e5943070 	ldr	r3, [r4, #112]
  5cb6c8:	e1a00004 	mov	r0, r4
  5cb6cc:	e5942014 	ldr	r2, [r4, #20]
  5cb6d0:	e7936102 	ldr	r6, [r3, r2, lsl #2]
  5cb6d4:	e5961004 	ldr	r1, [r6, #4]
  5cb6d8:	e5962024 	ldr	r2, [r6, #36]
  5cb6dc:	eb000050 	bl	5cb824 <_ZNK7Mission14getMissionMaskEii>
  5cb6e0:	ebf715fd 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5cb6e4:	e59f10f8 	ldr	r1, [pc, #248]	; 5cb7e4 <_ZN7Mission5startEiib+0x334>
  5cb6e8:	e3a0205f 	mov	r2, #95	; 0x5f
  5cb6ec:	e3a03001 	mov	r3, #1	; 0x1
  5cb6f0:	e08f1001 	add	r1, pc, r1
  5cb6f4:	e1a08000 	mov	r8, r0
  5cb6f8:	e3a0000c 	mov	r0, #12	; 0xc
  5cb6fc:	ebf702ea 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5cb700:	e1a0a000 	mov	sl, r0
  5cb704:	ebf7dfb2 	bl	3c35d4 <_ZN14GSMissionIntroC1Ev>
  5cb708:	e1a00008 	mov	r0, r8
  5cb70c:	e1a0100a 	mov	r1, sl
  5cb710:	ebf76abb 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5cb714:	e5961030 	ldr	r1, [r6, #48]
  5cb718:	e1a0000a 	mov	r0, sl
  5cb71c:	ebf7e070 	bl	3c38e4 <_ZN14GSMissionIntro8setTitleEi>
  5cb720:	ebf6fcf4 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5cb724:	ebf95dcd 	bl	422e60 <_ZN11CHudManager4lockEv>
  5cb728:	ebf6fcf2 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5cb72c:	ebf95dc4 	bl	422e44 <_ZNK11CHudManager9isVisibleEv>
  5cb730:	e3500000 	cmp	r0, #0	; 0x0
  5cb734:	e5c400b0 	strb	r0, [r4, #176]
  5cb738:	1a000010 	bne	5cb780 <_ZN7Mission5startEiib+0x2d0>
  5cb73c:	e596301c 	ldr	r3, [r6, #28]
  5cb740:	e3530002 	cmp	r3, #2	; 0x2
  5cb744:	059f309c 	ldreq	r3, [pc, #156]	; 5cb7e8 <_ZN7Mission5startEiib+0x338>
  5cb748:	03a02001 	moveq	r2, #1	; 0x1
  5cb74c:	07953003 	ldreq	r3, [r5, r3]
  5cb750:	05c32000 	strbeq	r2, [r3]
  5cb754:	eaffff89 	b	5cb580 <_ZN7Mission5startEiib+0xd0>
  5cb758:	e59f108c 	ldr	r1, [pc, #140]	; 5cb7ec <_ZN7Mission5startEiib+0x33c>
  5cb75c:	e3a02085 	mov	r2, #133	; 0x85
  5cb760:	e3a03001 	mov	r3, #1	; 0x1
  5cb764:	e3a00080 	mov	r0, #128	; 0x80
  5cb768:	e08f1001 	add	r1, pc, r1
  5cb76c:	ebf702ce 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5cb770:	e1a08000 	mov	r8, r0
  5cb774:	ebfa15c5 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  5cb778:	e5868000 	str	r8, [r6]
  5cb77c:	eaffff86 	b	5cb59c <_ZN7Mission5startEiib+0xec>
  5cb780:	ebf6fcdc 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5cb784:	ebf95d93 	bl	422dd8 <_ZN11CHudManager4hideEv>
  5cb788:	eaffffeb 	b	5cb73c <_ZN7Mission5startEiib+0x28c>
  5cb78c:	e5d430b1 	ldrb	r3, [r4, #177]
  5cb790:	e3530000 	cmp	r3, #0	; 0x0
  5cb794:	05846020 	streq	r6, [r4, #32]
  5cb798:	03a03064 	moveq	r3, #100	; 0x64
  5cb79c:	13a03064 	movne	r3, #100	; 0x64
  5cb7a0:	13a02002 	movne	r2, #2	; 0x2
  5cb7a4:	0584301c 	streq	r3, [r4, #28]
  5cb7a8:	15c4a0b1 	strbne	sl, [r4, #177]
  5cb7ac:	1584301c 	strne	r3, [r4, #28]
  5cb7b0:	1584203c 	strne	r2, [r4, #60]
  5cb7b4:	e5843018 	str	r3, [r4, #24]
  5cb7b8:	eaffffc1 	b	5cb6c4 <_ZN7Mission5startEiib+0x214>
  5cb7bc:	00000000 	.word	0x00000000
  5cb7c0:	008b9fdc 	.word	0x008b9fdc
  5cb7c4:	00002200 	.word	0x00002200
  5cb7c8:	00002558 	.word	0x00002558
  5cb7cc:	00002c54 	.word	0x00002c54
  5cb7d0:	00002714 	.word	0x00002714
  5cb7d4:	00001838 	.word	0x00001838
  5cb7d8:	000047e0 	.word	0x000047e0
  5cb7dc:	000010a4 	.word	0x000010a4
  5cb7e0:	00003748 	.word	0x00003748
  5cb7e4:	0075ed60 	.word	0x0075ed60
  5cb7e8:	00000700 	.word	0x00000700
  5cb7ec:	0075e7fc 	.word	0x0075e7fc
