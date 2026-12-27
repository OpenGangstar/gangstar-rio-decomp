/* _ZN16JumpParentMarker13setupChildrenEv
 * JumpParentMarker::setupChildren()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23887
 * Address: 0x004ad3d0  Size: 0xde4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:JumpParentMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23887
 * Status: analysis listing
 */

004ad3d0 <_ZN16JumpParentMarker13setupChildrenEv>:
  4ad3d0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ad3d4:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  4ad3d8:	e5905098 	ldr	r5, [r0, #152]
  4ad3dc:	e3a06000 	mov	r6, #0	; 0x0
  4ad3e0:	e24dd0bc 	sub	sp, sp, #188	; 0xbc
  4ad3e4:	e59f1420 	ldr	r1, [pc, #1056]	; 4ad80c <_ZN16JumpParentMarker13setupChildrenEv+0x43c>
  4ad3e8:	e1550006 	cmp	r5, r6
  4ad3ec:	e1a04000 	mov	r4, r0
  4ad3f0:	e08f1001 	add	r1, pc, r1
  4ad3f4:	e58d1010 	str	r1, [sp, #16]
  4ad3f8:	e5806094 	str	r6, [r0, #148]
  4ad3fc:	da00027c 	ble	4addf4 <_ZN16JumpParentMarker13setupChildrenEv+0xa24>
  4ad400:	e59f1408 	ldr	r1, [pc, #1032]	; 4ad810 <_ZN16JumpParentMarker13setupChildrenEv+0x440>
  4ad404:	e3a02091 	mov	r2, #145	; 0x91
  4ad408:	e3a03002 	mov	r3, #2	; 0x2
  4ad40c:	e1a00285 	lsl	r0, r5, #5
  4ad410:	e08f1001 	add	r1, pc, r1
  4ad414:	ebfb7ba4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ad418:	eeb77a00 	fconsts	s14, #112
  4ad41c:	e1a02006 	mov	r2, r6
  4ad420:	eddf7af8 	flds	s15, [pc, #992]
  4ad424:	e1a03000 	mov	r3, r0
  4ad428:	e2866001 	add	r6, r6, #1	; 0x1
  4ad42c:	e5832000 	str	r2, [r3]
  4ad430:	e1550006 	cmp	r5, r6
  4ad434:	edc37a01 	fsts	s15, [r3, #4]
  4ad438:	edc37a02 	fsts	s15, [r3, #8]
  4ad43c:	edc37a03 	fsts	s15, [r3, #12]
  4ad440:	edc37a04 	fsts	s15, [r3, #16]
  4ad444:	edc37a05 	fsts	s15, [r3, #20]
  4ad448:	edc37a06 	fsts	s15, [r3, #24]
  4ad44c:	ed837a07 	fsts	s14, [r3, #28]
  4ad450:	e2833020 	add	r3, r3, #32	; 0x20
  4ad454:	1afffff3 	bne	4ad428 <_ZN16JumpParentMarker13setupChildrenEv+0x58>
  4ad458:	e5840094 	str	r0, [r4, #148]
  4ad45c:	e59f73b0 	ldr	r7, [pc, #944]	; 4ad814 <_ZN16JumpParentMarker13setupChildrenEv+0x444>
  4ad460:	e59d2010 	ldr	r2, [sp, #16]
  4ad464:	e5949030 	ldr	r9, [r4, #48]
  4ad468:	e7928007 	ldr	r8, [r2, r7]
  4ad46c:	e3590000 	cmp	r9, #0	; 0x0
  4ad470:	e288800c 	add	r8, r8, #12	; 0xc
  4ad474:	e58d80a4 	str	r8, [sp, #164]
  4ad478:	e58d80a0 	str	r8, [sp, #160]
  4ad47c:	0a0002c7 	beq	4adfa0 <_ZN16JumpParentMarker13setupChildrenEv+0xbd0>
  4ad480:	e1a00009 	mov	r0, r9
  4ad484:	ebfb0c36 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  4ad488:	e0890000 	add	r0, r9, r0
  4ad48c:	e1590000 	cmp	r9, r0
  4ad490:	01a06008 	moveq	r6, r8
  4ad494:	0a000023 	beq	4ad528 <_ZN16JumpParentMarker13setupChildrenEv+0x158>
  4ad498:	e0695000 	rsb	r5, r9, r0
  4ad49c:	e3750113 	cmn	r5, #-1073741820	; 0xc0000004
  4ad4a0:	8a00033a 	bhi	4ae190 <_ZN16JumpParentMarker13setupChildrenEv+0xdc0>
  4ad4a4:	e285301d 	add	r3, r5, #29	; 0x1d
  4ad4a8:	e285000d 	add	r0, r5, #13	; 0xd
  4ad4ac:	e3550000 	cmp	r5, #0	; 0x0
  4ad4b0:	13530a01 	cmpne	r3, #4096	; 0x1000
  4ad4b4:	91a06005 	movls	r6, r5
  4ad4b8:	9a000008 	bls	4ad4e0 <_ZN16JumpParentMarker13setupChildrenEv+0x110>
  4ad4bc:	e1a03a03 	lsl	r3, r3, #20
  4ad4c0:	e2852a01 	add	r2, r5, #4096	; 0x1000
  4ad4c4:	e1a03a23 	lsr	r3, r3, #20
  4ad4c8:	e0633002 	rsb	r3, r3, r2
  4ad4cc:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  4ad4d0:	e1530002 	cmp	r3, r2
  4ad4d4:	31a06003 	movcc	r6, r3
  4ad4d8:	21a06002 	movcs	r6, r2
  4ad4dc:	e286000d 	add	r0, r6, #13	; 0xd
  4ad4e0:	e3a01000 	mov	r1, #0	; 0x0
  4ad4e4:	ebfb7bf1 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  4ad4e8:	e3550001 	cmp	r5, #1	; 0x1
  4ad4ec:	e3a03000 	mov	r3, #0	; 0x0
  4ad4f0:	e5806004 	str	r6, [r0, #4]
  4ad4f4:	e1a0a000 	mov	sl, r0
  4ad4f8:	e280600c 	add	r6, r0, #12	; 0xc
  4ad4fc:	e5803008 	str	r3, [r0, #8]
  4ad500:	0a0002a0 	beq	4adf88 <_ZN16JumpParentMarker13setupChildrenEv+0xbb8>
  4ad504:	e1a01009 	mov	r1, r9
  4ad508:	e1a00006 	mov	r0, r6
  4ad50c:	e1a02005 	mov	r2, r5
  4ad510:	ebfb0ea7 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4ad514:	e58a5000 	str	r5, [sl]
  4ad518:	e3a03000 	mov	r3, #0	; 0x0
  4ad51c:	e58a3008 	str	r3, [sl, #8]
  4ad520:	e7c63005 	strb	r3, [r6, r5]
  4ad524:	e5949030 	ldr	r9, [r4, #48]
  4ad528:	e519900c 	ldr	r9, [r9, #-12]
  4ad52c:	e246300c 	sub	r3, r6, #12	; 0xc
  4ad530:	e516a00c 	ldr	sl, [r6, #-12]
  4ad534:	e2499002 	sub	r9, r9, #2	; 0x2
  4ad538:	e159000a 	cmp	r9, sl
  4ad53c:	8a0002eb 	bhi	4ae0f0 <_ZN16JumpParentMarker13setupChildrenEv+0xd20>
  4ad540:	e069a00a 	rsb	sl, r9, sl
  4ad544:	e35a0002 	cmp	sl, #2	; 0x2
  4ad548:	83a0a002 	movhi	sl, #2	; 0x2
  4ad54c:	8a000269 	bhi	4adef8 <_ZN16JumpParentMarker13setupChildrenEv+0xb28>
  4ad550:	e35a0000 	cmp	sl, #0	; 0x0
  4ad554:	028db0a0 	addeq	fp, sp, #160	; 0xa0
  4ad558:	1a000266 	bne	4adef8 <_ZN16JumpParentMarker13setupChildrenEv+0xb28>
  4ad55c:	e59dc010 	ldr	ip, [sp, #16]
  4ad560:	e79c5007 	ldr	r5, [ip, r7]
  4ad564:	e1530005 	cmp	r3, r5
  4ad568:	1a0002e3 	bne	4ae0fc <_ZN16JumpParentMarker13setupChildrenEv+0xd2c>
  4ad56c:	e59d00a0 	ldr	r0, [sp, #160]
  4ad570:	e28d609c 	add	r6, sp, #156	; 0x9c
  4ad574:	ebfb0c87 	bl	370798 <_ZN3glf11GlobalsBaseD1Ev-0xdb0>
  4ad578:	e59f1298 	ldr	r1, [pc, #664]	; 4ad818 <_ZN16JumpParentMarker13setupChildrenEv+0x448>
  4ad57c:	e1a0200b 	mov	r2, fp
  4ad580:	e28d70a4 	add	r7, sp, #164	; 0xa4
  4ad584:	e08f1001 	add	r1, pc, r1
  4ad588:	e58400b4 	str	r0, [r4, #180]
  4ad58c:	e1a00006 	mov	r0, r6
  4ad590:	eb019a57 	bl	513ef4 <_ZStplIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEESbIT_T0_T1_EPKS8_RKSB_>
  4ad594:	e1a01006 	mov	r1, r6
  4ad598:	e1a00007 	mov	r0, r7
  4ad59c:	ebfd1c2a 	bl	3f464c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEaSERKS7_>
  4ad5a0:	e59d609c 	ldr	r6, [sp, #156]
  4ad5a4:	e246600c 	sub	r6, r6, #12	; 0xc
  4ad5a8:	e1560005 	cmp	r6, r5
  4ad5ac:	1a0002bc 	bne	4ae0a4 <_ZN16JumpParentMarker13setupChildrenEv+0xcd4>
  4ad5b0:	e59f1264 	ldr	r1, [pc, #612]	; 4ad81c <_ZN16JumpParentMarker13setupChildrenEv+0x44c>
  4ad5b4:	e3a02000 	mov	r2, #0	; 0x0
  4ad5b8:	e59dc010 	ldr	ip, [sp, #16]
  4ad5bc:	e28da098 	add	sl, sp, #152	; 0x98
  4ad5c0:	e58d1014 	str	r1, [sp, #20]
  4ad5c4:	e59d3014 	ldr	r3, [sp, #20]
  4ad5c8:	e59d10a4 	ldr	r1, [sp, #164]
  4ad5cc:	e5946094 	ldr	r6, [r4, #148]
  4ad5d0:	e79c0003 	ldr	r0, [ip, r3]
  4ad5d4:	eb04c052 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  4ad5d8:	e1a02004 	mov	r2, r4
  4ad5dc:	e1a01000 	mov	r1, r0
  4ad5e0:	e28d0054 	add	r0, sp, #84	; 0x54
  4ad5e4:	ebfff921 	bl	4aba70 <_ZN12ParentMarker12ChildrenInfoC1EP11LevelObjectS2_>
  4ad5e8:	e59d3054 	ldr	r3, [sp, #84]
  4ad5ec:	e59f122c 	ldr	r1, [pc, #556]	; 4ad820 <_ZN16JumpParentMarker13setupChildrenEv+0x450>
  4ad5f0:	e1a0200b 	mov	r2, fp
  4ad5f4:	e1a0000a 	mov	r0, sl
  4ad5f8:	e5863000 	str	r3, [r6]
  4ad5fc:	e08f1001 	add	r1, pc, r1
  4ad600:	eddd7a16 	flds	s15, [sp, #88]
  4ad604:	edc67a01 	fsts	s15, [r6, #4]
  4ad608:	eddd7a17 	flds	s15, [sp, #92]
  4ad60c:	edc67a02 	fsts	s15, [r6, #8]
  4ad610:	eddd7a18 	flds	s15, [sp, #96]
  4ad614:	edc67a03 	fsts	s15, [r6, #12]
  4ad618:	eddd7a19 	flds	s15, [sp, #100]
  4ad61c:	edc67a04 	fsts	s15, [r6, #16]
  4ad620:	eddd7a1a 	flds	s15, [sp, #104]
  4ad624:	edc67a05 	fsts	s15, [r6, #20]
  4ad628:	eddd7a1b 	flds	s15, [sp, #108]
  4ad62c:	edc67a06 	fsts	s15, [r6, #24]
  4ad630:	eddd7a1c 	flds	s15, [sp, #112]
  4ad634:	edc67a07 	fsts	s15, [r6, #28]
  4ad638:	eb019a2d 	bl	513ef4 <_ZStplIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEESbIT_T0_T1_EPKS8_RKSB_>
  4ad63c:	e1a00007 	mov	r0, r7
  4ad640:	e1a0100a 	mov	r1, sl
  4ad644:	ebfd1c00 	bl	3f464c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEaSERKS7_>
  4ad648:	e59d6098 	ldr	r6, [sp, #152]
  4ad64c:	e246600c 	sub	r6, r6, #12	; 0xc
  4ad650:	e1560005 	cmp	r6, r5
  4ad654:	1a00029a 	bne	4ae0c4 <_ZN16JumpParentMarker13setupChildrenEv+0xcf4>
  4ad658:	e59d3014 	ldr	r3, [sp, #20]
  4ad65c:	e3a02000 	mov	r2, #0	; 0x0
  4ad660:	e59dc010 	ldr	ip, [sp, #16]
  4ad664:	e59d10a4 	ldr	r1, [sp, #164]
  4ad668:	e5946094 	ldr	r6, [r4, #148]
  4ad66c:	e79c0003 	ldr	r0, [ip, r3]
  4ad670:	eb04c02b 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  4ad674:	e1a02004 	mov	r2, r4
  4ad678:	e1a01000 	mov	r1, r0
  4ad67c:	e28d0034 	add	r0, sp, #52	; 0x34
  4ad680:	ebfff8fa 	bl	4aba70 <_ZN12ParentMarker12ChildrenInfoC1EP11LevelObjectS2_>
  4ad684:	e59d2034 	ldr	r2, [sp, #52]
  4ad688:	e2863020 	add	r3, r6, #32	; 0x20
  4ad68c:	e5862020 	str	r2, [r6, #32]
  4ad690:	eddd7a0e 	flds	s15, [sp, #56]
  4ad694:	edc37a01 	fsts	s15, [r3, #4]
  4ad698:	eddd7a0f 	flds	s15, [sp, #60]
  4ad69c:	edc37a02 	fsts	s15, [r3, #8]
  4ad6a0:	eddd7a10 	flds	s15, [sp, #64]
  4ad6a4:	edc37a03 	fsts	s15, [r3, #12]
  4ad6a8:	eddd7a11 	flds	s15, [sp, #68]
  4ad6ac:	edc37a04 	fsts	s15, [r3, #16]
  4ad6b0:	eddd7a12 	flds	s15, [sp, #72]
  4ad6b4:	edc37a05 	fsts	s15, [r3, #20]
  4ad6b8:	eddd7a13 	flds	s15, [sp, #76]
  4ad6bc:	edc37a06 	fsts	s15, [r3, #24]
  4ad6c0:	eddd7a14 	flds	s15, [sp, #80]
  4ad6c4:	edc37a07 	fsts	s15, [r3, #28]
  4ad6c8:	e5943098 	ldr	r3, [r4, #152]
  4ad6cc:	e3530002 	cmp	r3, #2	; 0x2
  4ad6d0:	da00019d 	ble	4add4c <_ZN16JumpParentMarker13setupChildrenEv+0x97c>
  4ad6d4:	e59f3148 	ldr	r3, [pc, #328]	; 4ad824 <_ZN16JumpParentMarker13setupChildrenEv+0x454>
  4ad6d8:	e28d60a8 	add	r6, sp, #168	; 0xa8
  4ad6dc:	e59fc144 	ldr	ip, [pc, #324]	; 4ad828 <_ZN16JumpParentMarker13setupChildrenEv+0x458>
  4ad6e0:	e3a01040 	mov	r1, #64	; 0x40
  4ad6e4:	e08f3003 	add	r3, pc, r3
  4ad6e8:	e58d301c 	str	r3, [sp, #28]
  4ad6ec:	e59f3138 	ldr	r3, [pc, #312]	; 4ad82c <_ZN16JumpParentMarker13setupChildrenEv+0x45c>
  4ad6f0:	e3a02000 	mov	r2, #0	; 0x0
  4ad6f4:	e58d1004 	str	r1, [sp, #4]
  4ad6f8:	e08f3003 	add	r3, pc, r3
  4ad6fc:	e58d3024 	str	r3, [sp, #36]
  4ad700:	e59f3128 	ldr	r3, [pc, #296]	; 4ad830 <_ZN16JumpParentMarker13setupChildrenEv+0x460>
  4ad704:	e58d2008 	str	r2, [sp, #8]
  4ad708:	e58dc028 	str	ip, [sp, #40]
  4ad70c:	e58d3018 	str	r3, [sp, #24]
  4ad710:	e59f311c 	ldr	r3, [pc, #284]	; 4ad834 <_ZN16JumpParentMarker13setupChildrenEv+0x464>
  4ad714:	e08f3003 	add	r3, pc, r3
  4ad718:	e58d302c 	str	r3, [sp, #44]
  4ad71c:	e59f3114 	ldr	r3, [pc, #276]	; 4ad838 <_ZN16JumpParentMarker13setupChildrenEv+0x468>
  4ad720:	e08f3003 	add	r3, pc, r3
  4ad724:	e58d3020 	str	r3, [sp, #32]
  4ad728:	e59d2018 	ldr	r2, [sp, #24]
  4ad72c:	e1a00006 	mov	r0, r6
  4ad730:	e08f1002 	add	r1, pc, r2
  4ad734:	e59d2008 	ldr	r2, [sp, #8]
  4ad738:	ebfb0eb3 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4ad73c:	e1a00006 	mov	r0, r6
  4ad740:	ebfb0b87 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  4ad744:	e0860000 	add	r0, r6, r0
  4ad748:	e1500006 	cmp	r0, r6
  4ad74c:	01a0a008 	moveq	sl, r8
  4ad750:	0a000022 	beq	4ad7e0 <_ZN16JumpParentMarker13setupChildrenEv+0x410>
  4ad754:	e0667000 	rsb	r7, r6, r0
  4ad758:	e3770113 	cmn	r7, #-1073741820	; 0xc0000004
  4ad75c:	8a000260 	bhi	4ae0e4 <_ZN16JumpParentMarker13setupChildrenEv+0xd14>
  4ad760:	e287301d 	add	r3, r7, #29	; 0x1d
  4ad764:	e287000d 	add	r0, r7, #13	; 0xd
  4ad768:	e3570000 	cmp	r7, #0	; 0x0
  4ad76c:	13530a01 	cmpne	r3, #4096	; 0x1000
  4ad770:	91a0a007 	movls	sl, r7
  4ad774:	9a000008 	bls	4ad79c <_ZN16JumpParentMarker13setupChildrenEv+0x3cc>
  4ad778:	e1a03a03 	lsl	r3, r3, #20
  4ad77c:	e287aa01 	add	sl, r7, #4096	; 0x1000
  4ad780:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  4ad784:	e1a03a23 	lsr	r3, r3, #20
  4ad788:	e063300a 	rsb	r3, r3, sl
  4ad78c:	e1530002 	cmp	r3, r2
  4ad790:	31a0a003 	movcc	sl, r3
  4ad794:	21a0a002 	movcs	sl, r2
  4ad798:	e28a000d 	add	r0, sl, #13	; 0xd
  4ad79c:	e3a01000 	mov	r1, #0	; 0x0
  4ad7a0:	ebfb7b42 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  4ad7a4:	e3570001 	cmp	r7, #1	; 0x1
  4ad7a8:	e3a03000 	mov	r3, #0	; 0x0
  4ad7ac:	e580a004 	str	sl, [r0, #4]
  4ad7b0:	e1a09000 	mov	r9, r0
  4ad7b4:	e280a00c 	add	sl, r0, #12	; 0xc
  4ad7b8:	e5803008 	str	r3, [r0, #8]
  4ad7bc:	0a0001a2 	beq	4ade4c <_ZN16JumpParentMarker13setupChildrenEv+0xa7c>
  4ad7c0:	e1a0000a 	mov	r0, sl
  4ad7c4:	e1a01006 	mov	r1, r6
  4ad7c8:	e1a02007 	mov	r2, r7
  4ad7cc:	ebfb0df8 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4ad7d0:	e3a03000 	mov	r3, #0	; 0x0
  4ad7d4:	e5897000 	str	r7, [r9]
  4ad7d8:	e5893008 	str	r3, [r9, #8]
  4ad7dc:	e7ca3007 	strb	r3, [sl, r7]
  4ad7e0:	e248b00c 	sub	fp, r8, #12	; 0xc
  4ad7e4:	e58d8094 	str	r8, [sp, #148]
  4ad7e8:	e24a300c 	sub	r3, sl, #12	; 0xc
  4ad7ec:	e51a700c 	ldr	r7, [sl, #-12]
  4ad7f0:	e58d300c 	str	r3, [sp, #12]
  4ad7f4:	e59b3004 	ldr	r3, [fp, #4]
  4ad7f8:	e2877014 	add	r7, r7, #20	; 0x14
  4ad7fc:	e1570003 	cmp	r7, r3
  4ad800:	0a00017e 	beq	4ade00 <_ZN16JumpParentMarker13setupChildrenEv+0xa30>
  4ad804:	ea000015 	b	4ad860 <_ZN16JumpParentMarker13setupChildrenEv+0x490>
  4ad808:	00000000 	.word	0x00000000
  4ad80c:	009d80b4 	.word	0x009d80b4
  4ad810:	0088d91c 	.word	0x0088d91c
  4ad814:	00002a74 	.word	0x00002a74
  4ad818:	0088d7f4 	.word	0x0088d7f4
  4ad81c:	00003600 	.word	0x00003600
  4ad820:	0088d790 	.word	0x0088d790
  4ad824:	0088d6c0 	.word	0x0088d6c0
  4ad828:	0088a888 	.word	0x0088a888
  4ad82c:	0088d6ac 	.word	0x0088d6ac
  4ad830:	008c6350 	.word	0x008c6350
  4ad834:	0088d690 	.word	0x0088d690
  4ad838:	0088aff0 	.word	0x0088aff0
  4ad83c:	000041b8 	.word	0x000041b8
  4ad840:	0088a820 	.word	0x0088a820
  4ad844:	0088035c 	.word	0x0088035c
  4ad848:	008801f4 	.word	0x008801f4
  4ad84c:	0087ecbc 	.word	0x0087ecbc
  4ad850:	0087ec88 	.word	0x0087ec88
  4ad854:	00880148 	.word	0x00880148
  4ad858:	0087ec10 	.word	0x0087ec10
  4ad85c:	00880130 	.word	0x00880130
  4ad860:	e518200c 	ldr	r2, [r8, #-12]
  4ad864:	e1570002 	cmp	r7, r2
  4ad868:	31a07002 	movcc	r7, r2
  4ad86c:	e3770113 	cmn	r7, #-1073741820	; 0xc0000004
  4ad870:	8a00024c 	bhi	4ae1a8 <_ZN16JumpParentMarker13setupChildrenEv+0xdd8>
  4ad874:	e1530007 	cmp	r3, r7
  4ad878:	2a000013 	bcs	4ad8cc <_ZN16JumpParentMarker13setupChildrenEv+0x4fc>
  4ad87c:	e1a02083 	lsl	r2, r3, #1
  4ad880:	e1570002 	cmp	r7, r2
  4ad884:	31a07002 	movcc	r7, r2
  4ad888:	e287201d 	add	r2, r7, #29	; 0x1d
  4ad88c:	e287000d 	add	r0, r7, #13	; 0xd
  4ad890:	e3520a01 	cmp	r2, #4096	; 0x1000
  4ad894:	93a01000 	movls	r1, #0	; 0x0
  4ad898:	83a01001 	movhi	r1, #1	; 0x1
  4ad89c:	e1530007 	cmp	r3, r7
  4ad8a0:	23a01000 	movcs	r1, #0	; 0x0
  4ad8a4:	e3510000 	cmp	r1, #0	; 0x0
  4ad8a8:	0a000008 	beq	4ad8d0 <_ZN16JumpParentMarker13setupChildrenEv+0x500>
  4ad8ac:	e1a02a02 	lsl	r2, r2, #20
  4ad8b0:	e2877a01 	add	r7, r7, #4096	; 0x1000
  4ad8b4:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  4ad8b8:	e1a02a22 	lsr	r2, r2, #20
  4ad8bc:	e0622007 	rsb	r2, r2, r7
  4ad8c0:	e1520003 	cmp	r2, r3
  4ad8c4:	31a07002 	movcc	r7, r2
  4ad8c8:	21a07003 	movcs	r7, r3
  4ad8cc:	e287000d 	add	r0, r7, #13	; 0xd
  4ad8d0:	e3a01000 	mov	r1, #0	; 0x0
  4ad8d4:	ebfb7af5 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  4ad8d8:	e3a03000 	mov	r3, #0	; 0x0
  4ad8dc:	e5807004 	str	r7, [r0, #4]
  4ad8e0:	e1a09000 	mov	r9, r0
  4ad8e4:	e5803008 	str	r3, [r0, #8]
  4ad8e8:	e518200c 	ldr	r2, [r8, #-12]
  4ad8ec:	e1520003 	cmp	r2, r3
  4ad8f0:	0280700c 	addeq	r7, r0, #12	; 0xc
  4ad8f4:	1a000146 	bne	4ade14 <_ZN16JumpParentMarker13setupChildrenEv+0xa44>
  4ad8f8:	e5892000 	str	r2, [r9]
  4ad8fc:	e3a03000 	mov	r3, #0	; 0x0
  4ad900:	e5893008 	str	r3, [r9, #8]
  4ad904:	e7c73002 	strb	r3, [r7, r2]
  4ad908:	e59d9094 	ldr	r9, [sp, #148]
  4ad90c:	e249900c 	sub	r9, r9, #12	; 0xc
  4ad910:	e1550009 	cmp	r5, r9
  4ad914:	1a000205 	bne	4ae130 <_ZN16JumpParentMarker13setupChildrenEv+0xd60>
  4ad918:	e247b00c 	sub	fp, r7, #12	; 0xc
  4ad91c:	e58d7094 	str	r7, [sp, #148]
  4ad920:	e59b0000 	ldr	r0, [fp]
  4ad924:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  4ad928:	e3433fff 	movt	r3, #16383	; 0x3fff
  4ad92c:	e0603003 	rsb	r3, r0, r3
  4ad930:	e3530013 	cmp	r3, #19	; 0x13
  4ad934:	9a000218 	bls	4ae19c <_ZN16JumpParentMarker13setupChildrenEv+0xdcc>
  4ad938:	e59b3004 	ldr	r3, [fp, #4]
  4ad93c:	e2809014 	add	r9, r0, #20	; 0x14
  4ad940:	e1590003 	cmp	r9, r3
  4ad944:	8a000003 	bhi	4ad958 <_ZN16JumpParentMarker13setupChildrenEv+0x588>
  4ad948:	e59b3008 	ldr	r3, [fp, #8]
  4ad94c:	e3530000 	cmp	r3, #0	; 0x0
  4ad950:	d59d102c 	ldrle	r1, [sp, #44]
  4ad954:	da00000d 	ble	4ad990 <_ZN16JumpParentMarker13setupChildrenEv+0x5c0>
  4ad958:	e59dc01c 	ldr	ip, [sp, #28]
  4ad95c:	e157000c 	cmp	r7, ip
  4ad960:	8a00013c 	bhi	4ade58 <_ZN16JumpParentMarker13setupChildrenEv+0xa88>
  4ad964:	e0870000 	add	r0, r7, r0
  4ad968:	e150000c 	cmp	r0, ip
  4ad96c:	3a000139 	bcc	4ade58 <_ZN16JumpParentMarker13setupChildrenEv+0xa88>
  4ad970:	e28d0094 	add	r0, sp, #148	; 0x94
  4ad974:	e1a01009 	mov	r1, r9
  4ad978:	ebfd9428 	bl	412a20 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  4ad97c:	e59d201c 	ldr	r2, [sp, #28]
  4ad980:	e0671002 	rsb	r1, r7, r2
  4ad984:	e59d7094 	ldr	r7, [sp, #148]
  4ad988:	e0871001 	add	r1, r7, r1
  4ad98c:	e517000c 	ldr	r0, [r7, #-12]
  4ad990:	e3a02014 	mov	r2, #20	; 0x14
  4ad994:	e0870000 	add	r0, r7, r0
  4ad998:	ebfb0d85 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4ad99c:	e59d2094 	ldr	r2, [sp, #148]
  4ad9a0:	e3a03000 	mov	r3, #0	; 0x0
  4ad9a4:	e242100c 	sub	r1, r2, #12	; 0xc
  4ad9a8:	e0810009 	add	r0, r1, r9
  4ad9ac:	e5813008 	str	r3, [r1, #8]
  4ad9b0:	e502900c 	str	r9, [r2, #-12]
  4ad9b4:	e5c0300c 	strb	r3, [r0, #12]
  4ad9b8:	e59d100c 	ldr	r1, [sp, #12]
  4ad9bc:	e5919000 	ldr	r9, [r1]
  4ad9c0:	e1590003 	cmp	r9, r3
  4ad9c4:	0a00001b 	beq	4ada38 <_ZN16JumpParentMarker13setupChildrenEv+0x668>
  4ad9c8:	e59d3094 	ldr	r3, [sp, #148]
  4ad9cc:	e243100c 	sub	r1, r3, #12	; 0xc
  4ad9d0:	e513200c 	ldr	r2, [r3, #-12]
  4ad9d4:	e5910004 	ldr	r0, [r1, #4]
  4ad9d8:	e0827009 	add	r7, r2, r9
  4ad9dc:	e1570000 	cmp	r7, r0
  4ad9e0:	8a000002 	bhi	4ad9f0 <_ZN16JumpParentMarker13setupChildrenEv+0x620>
  4ad9e4:	e5911008 	ldr	r1, [r1, #8]
  4ad9e8:	e3510000 	cmp	r1, #0	; 0x0
  4ad9ec:	da000004 	ble	4ada04 <_ZN16JumpParentMarker13setupChildrenEv+0x634>
  4ad9f0:	e28d0094 	add	r0, sp, #148	; 0x94
  4ad9f4:	e1a01007 	mov	r1, r7
  4ad9f8:	ebfd9408 	bl	412a20 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  4ad9fc:	e59d3094 	ldr	r3, [sp, #148]
  4ada00:	e513200c 	ldr	r2, [r3, #-12]
  4ada04:	e3590001 	cmp	r9, #1	; 0x1
  4ada08:	e0830002 	add	r0, r3, r2
  4ada0c:	0a000108 	beq	4ade34 <_ZN16JumpParentMarker13setupChildrenEv+0xa64>
  4ada10:	e1a0100a 	mov	r1, sl
  4ada14:	e1a02009 	mov	r2, r9
  4ada18:	ebfb0d65 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4ada1c:	e59d2094 	ldr	r2, [sp, #148]
  4ada20:	e3a03000 	mov	r3, #0	; 0x0
  4ada24:	e242100c 	sub	r1, r2, #12	; 0xc
  4ada28:	e0810007 	add	r0, r1, r7
  4ada2c:	e5813008 	str	r3, [r1, #8]
  4ada30:	e502700c 	str	r7, [r2, #-12]
  4ada34:	e5c0300c 	strb	r3, [r0, #12]
  4ada38:	e59d7094 	ldr	r7, [sp, #148]
  4ada3c:	e247700c 	sub	r7, r7, #12	; 0xc
  4ada40:	e5973008 	ldr	r3, [r7, #8]
  4ada44:	e3530000 	cmp	r3, #0	; 0x0
  4ada48:	ba000111 	blt	4ade94 <_ZN16JumpParentMarker13setupChildrenEv+0xac4>
  4ada4c:	e1570005 	cmp	r7, r5
  4ada50:	1a000155 	bne	4adfac <_ZN16JumpParentMarker13setupChildrenEv+0xbdc>
  4ada54:	e287700c 	add	r7, r7, #12	; 0xc
  4ada58:	e58d7090 	str	r7, [sp, #144]
  4ada5c:	e247200c 	sub	r2, r7, #12	; 0xc
  4ada60:	e517300c 	ldr	r3, [r7, #-12]
  4ada64:	e3730113 	cmn	r3, #-1073741820	; 0xc0000004
  4ada68:	0a0001ad 	beq	4ae124 <_ZN16JumpParentMarker13setupChildrenEv+0xd54>
  4ada6c:	e5921004 	ldr	r1, [r2, #4]
  4ada70:	e283a001 	add	sl, r3, #1	; 0x1
  4ada74:	e15a0001 	cmp	sl, r1
  4ada78:	8a000002 	bhi	4ada88 <_ZN16JumpParentMarker13setupChildrenEv+0x6b8>
  4ada7c:	e5922008 	ldr	r2, [r2, #8]
  4ada80:	e3520000 	cmp	r2, #0	; 0x0
  4ada84:	da000118 	ble	4adeec <_ZN16JumpParentMarker13setupChildrenEv+0xb1c>
  4ada88:	e59d2020 	ldr	r2, [sp, #32]
  4ada8c:	e1570002 	cmp	r7, r2
  4ada90:	8a0000f7 	bhi	4ade74 <_ZN16JumpParentMarker13setupChildrenEv+0xaa4>
  4ada94:	e0873003 	add	r3, r7, r3
  4ada98:	e1530002 	cmp	r3, r2
  4ada9c:	3a0000f4 	bcc	4ade74 <_ZN16JumpParentMarker13setupChildrenEv+0xaa4>
  4adaa0:	e59d3020 	ldr	r3, [sp, #32]
  4adaa4:	e28d0090 	add	r0, sp, #144	; 0x90
  4adaa8:	e1a0100a 	mov	r1, sl
  4adaac:	e0679003 	rsb	r9, r7, r3
  4adab0:	ebfd93da 	bl	412a20 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  4adab4:	e59d7090 	ldr	r7, [sp, #144]
  4adab8:	e0879009 	add	r9, r7, r9
  4adabc:	e517300c 	ldr	r3, [r7, #-12]
  4adac0:	e5d91000 	ldrb	r1, [r9]
  4adac4:	e3a02000 	mov	r2, #0	; 0x0
  4adac8:	e7c71003 	strb	r1, [r7, r3]
  4adacc:	e59d3090 	ldr	r3, [sp, #144]
  4adad0:	e243100c 	sub	r1, r3, #12	; 0xc
  4adad4:	e081000a 	add	r0, r1, sl
  4adad8:	e5812008 	str	r2, [r1, #8]
  4adadc:	e503a00c 	str	sl, [r3, #-12]
  4adae0:	e5c0200c 	strb	r2, [r0, #12]
  4adae4:	e59da090 	ldr	sl, [sp, #144]
  4adae8:	e24aa00c 	sub	sl, sl, #12	; 0xc
  4adaec:	e59a3008 	ldr	r3, [sl, #8]
  4adaf0:	e1530002 	cmp	r3, r2
  4adaf4:	ba0000ec 	blt	4adeac <_ZN16JumpParentMarker13setupChildrenEv+0xadc>
  4adaf8:	e15a0005 	cmp	sl, r5
  4adafc:	1a00012e 	bne	4adfbc <_ZN16JumpParentMarker13setupChildrenEv+0xbec>
  4adb00:	e28a300c 	add	r3, sl, #12	; 0xc
  4adb04:	e59d10a0 	ldr	r1, [sp, #160]
  4adb08:	e58d308c 	str	r3, [sp, #140]
  4adb0c:	e511a00c 	ldr	sl, [r1, #-12]
  4adb10:	e35a0000 	cmp	sl, #0	; 0x0
  4adb14:	0a00001b 	beq	4adb88 <_ZN16JumpParentMarker13setupChildrenEv+0x7b8>
  4adb18:	e243000c 	sub	r0, r3, #12	; 0xc
  4adb1c:	e513200c 	ldr	r2, [r3, #-12]
  4adb20:	e590c004 	ldr	ip, [r0, #4]
  4adb24:	e082700a 	add	r7, r2, sl
  4adb28:	e157000c 	cmp	r7, ip
  4adb2c:	8a000002 	bhi	4adb3c <_ZN16JumpParentMarker13setupChildrenEv+0x76c>
  4adb30:	e5900008 	ldr	r0, [r0, #8]
  4adb34:	e3500000 	cmp	r0, #0	; 0x0
  4adb38:	da000005 	ble	4adb54 <_ZN16JumpParentMarker13setupChildrenEv+0x784>
  4adb3c:	e1a01007 	mov	r1, r7
  4adb40:	e28d008c 	add	r0, sp, #140	; 0x8c
  4adb44:	ebfd93b5 	bl	412a20 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  4adb48:	e59d308c 	ldr	r3, [sp, #140]
  4adb4c:	e59d10a0 	ldr	r1, [sp, #160]
  4adb50:	e513200c 	ldr	r2, [r3, #-12]
  4adb54:	e35a0001 	cmp	sl, #1	; 0x1
  4adb58:	e0830002 	add	r0, r3, r2
  4adb5c:	0a0000b7 	beq	4ade40 <_ZN16JumpParentMarker13setupChildrenEv+0xa70>
  4adb60:	e1a0200a 	mov	r2, sl
  4adb64:	ebfb0d12 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4adb68:	e59d208c 	ldr	r2, [sp, #140]
  4adb6c:	e3a03000 	mov	r3, #0	; 0x0
  4adb70:	e242100c 	sub	r1, r2, #12	; 0xc
  4adb74:	e0810007 	add	r0, r1, r7
  4adb78:	e5813008 	str	r3, [r1, #8]
  4adb7c:	e502700c 	str	r7, [r2, #-12]
  4adb80:	e5c0300c 	strb	r3, [r0, #12]
  4adb84:	e59d308c 	ldr	r3, [sp, #140]
  4adb88:	e59d70a4 	ldr	r7, [sp, #164]
  4adb8c:	e1570003 	cmp	r7, r3
  4adb90:	0a00000b 	beq	4adbc4 <_ZN16JumpParentMarker13setupChildrenEv+0x7f4>
  4adb94:	e243a00c 	sub	sl, r3, #12	; 0xc
  4adb98:	e59a3008 	ldr	r3, [sl, #8]
  4adb9c:	e3530000 	cmp	r3, #0	; 0x0
  4adba0:	ba0000c6 	blt	4adec0 <_ZN16JumpParentMarker13setupChildrenEv+0xaf0>
  4adba4:	e155000a 	cmp	r5, sl
  4adba8:	1a000107 	bne	4adfcc <_ZN16JumpParentMarker13setupChildrenEv+0xbfc>
  4adbac:	e28aa00c 	add	sl, sl, #12	; 0xc
  4adbb0:	e247700c 	sub	r7, r7, #12	; 0xc
  4adbb4:	e1550007 	cmp	r5, r7
  4adbb8:	1a000110 	bne	4ae000 <_ZN16JumpParentMarker13setupChildrenEv+0xc30>
  4adbbc:	e59d708c 	ldr	r7, [sp, #140]
  4adbc0:	e58da0a4 	str	sl, [sp, #164]
  4adbc4:	e247700c 	sub	r7, r7, #12	; 0xc
  4adbc8:	e1570005 	cmp	r7, r5
  4adbcc:	1a000113 	bne	4ae020 <_ZN16JumpParentMarker13setupChildrenEv+0xc50>
  4adbd0:	e59d7090 	ldr	r7, [sp, #144]
  4adbd4:	e247700c 	sub	r7, r7, #12	; 0xc
  4adbd8:	e1570005 	cmp	r7, r5
  4adbdc:	1a000117 	bne	4ae040 <_ZN16JumpParentMarker13setupChildrenEv+0xc70>
  4adbe0:	e59d7094 	ldr	r7, [sp, #148]
  4adbe4:	e247700c 	sub	r7, r7, #12	; 0xc
  4adbe8:	e1570005 	cmp	r7, r5
  4adbec:	1a00011b 	bne	4ae060 <_ZN16JumpParentMarker13setupChildrenEv+0xc90>
  4adbf0:	e59dc00c 	ldr	ip, [sp, #12]
  4adbf4:	e155000c 	cmp	r5, ip
  4adbf8:	1a0000f8 	bne	4adfe0 <_ZN16JumpParentMarker13setupChildrenEv+0xc10>
  4adbfc:	e59dc010 	ldr	ip, [sp, #16]
  4adc00:	e3a02000 	mov	r2, #0	; 0x0
  4adc04:	e59d3014 	ldr	r3, [sp, #20]
  4adc08:	e59d10a4 	ldr	r1, [sp, #164]
  4adc0c:	e79c0003 	ldr	r0, [ip, r3]
  4adc10:	e59d3008 	ldr	r3, [sp, #8]
  4adc14:	e2833001 	add	r3, r3, #1	; 0x1
  4adc18:	e58d3008 	str	r3, [sp, #8]
  4adc1c:	e5947094 	ldr	r7, [r4, #148]
  4adc20:	eb04bebf 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  4adc24:	e59dc004 	ldr	ip, [sp, #4]
  4adc28:	e087a00c 	add	sl, r7, ip
  4adc2c:	e1a09000 	mov	r9, r0
  4adc30:	e28d0080 	add	r0, sp, #128	; 0x80
  4adc34:	e1a01009 	mov	r1, r9
  4adc38:	e5993000 	ldr	r3, [r9]
  4adc3c:	e1a0e00f 	mov	lr, pc
  4adc40:	e593f06c 	ldr	pc, [r3, #108]
  4adc44:	e1a01004 	mov	r1, r4
  4adc48:	e28d0074 	add	r0, sp, #116	; 0x74
  4adc4c:	e5943000 	ldr	r3, [r4]
  4adc50:	e1a0e00f 	mov	lr, pc
  4adc54:	e593f06c 	ldr	pc, [r3, #108]
  4adc58:	e5943000 	ldr	r3, [r4]
  4adc5c:	e1a00004 	mov	r0, r4
  4adc60:	eddd7a1d 	flds	s15, [sp, #116]
  4adc64:	ed9daa20 	flds	s20, [sp, #128]
  4adc68:	edddaa21 	flds	s21, [sp, #132]
  4adc6c:	ee3aaa67 	fsubs	s20, s20, s15
  4adc70:	ed9dba22 	flds	s22, [sp, #136]
  4adc74:	eddd7a1e 	flds	s15, [sp, #120]
  4adc78:	ee7aaae7 	fsubs	s21, s21, s15
  4adc7c:	eddd7a1f 	flds	s15, [sp, #124]
  4adc80:	ee3bba67 	fsubs	s22, s22, s15
  4adc84:	e1a0e00f 	mov	lr, pc
  4adc88:	e593f070 	ldr	pc, [r3, #112]
  4adc8c:	e5993000 	ldr	r3, [r9]
  4adc90:	e1a02000 	mov	r2, r0
  4adc94:	ed909a00 	flds	s18, [r0]
  4adc98:	edd08a02 	flds	s17, [r0, #8]
  4adc9c:	edd09a01 	flds	s19, [r0, #4]
  4adca0:	e1a00009 	mov	r0, r9
  4adca4:	ed928a03 	flds	s16, [r2, #12]
  4adca8:	e1a0e00f 	mov	lr, pc
  4adcac:	e593f070 	ldr	pc, [r3, #112]
  4adcb0:	eef18a68 	fnegs	s17, s17
  4adcb4:	e59d1004 	ldr	r1, [sp, #4]
  4adcb8:	eef19a69 	fnegs	s19, s19
  4adcbc:	eeb19a49 	fnegs	s18, s18
  4adcc0:	edd05a00 	flds	s11, [r0]
  4adcc4:	ed904a03 	flds	s8, [r0, #12]
  4adcc8:	ee296a25 	fmuls	s12, s18, s11
  4adccc:	ed905a02 	flds	s10, [r0, #8]
  4adcd0:	edd04a01 	flds	s9, [r0, #4]
  4adcd4:	e7879001 	str	r9, [r7, r1]
  4adcd8:	ed8aaa01 	fsts	s20, [sl, #4]
  4adcdc:	edcaaa02 	fsts	s21, [sl, #8]
  4adce0:	ed8aba03 	fsts	s22, [sl, #12]
  4adce4:	e2811020 	add	r1, r1, #32	; 0x20
  4adce8:	e58d1004 	str	r1, [sp, #4]
  4adcec:	ee696a04 	fmuls	s13, s18, s8
  4adcf0:	ee297a84 	fmuls	s14, s19, s8
  4adcf4:	ee687a84 	fmuls	s15, s17, s8
  4adcf8:	ee146a08 	fmscs	s12, s8, s16
  4adcfc:	ee456a88 	fmacs	s13, s11, s16
  4add00:	ee047a88 	fmacs	s14, s9, s16
  4add04:	ee457a08 	fmacs	s15, s10, s16
  4add08:	ee096ae4 	fnmacs	s12, s19, s9
  4add0c:	ee496a85 	fmacs	s13, s19, s10
  4add10:	ee087aa5 	fmacs	s14, s17, s11
  4add14:	ee497a24 	fmacs	s15, s18, s9
  4add18:	ee086ac5 	fnmacs	s12, s17, s10
  4add1c:	ee486ae4 	fnmacs	s13, s17, s9
  4add20:	ed8a6a07 	fsts	s12, [sl, #28]
  4add24:	ee097a45 	fnmacs	s14, s18, s10
  4add28:	edca6a04 	fsts	s13, [sl, #16]
  4add2c:	ee497ae5 	fnmacs	s15, s19, s11
  4add30:	ed8a7a05 	fsts	s14, [sl, #20]
  4add34:	edca7a06 	fsts	s15, [sl, #24]
  4add38:	e5943098 	ldr	r3, [r4, #152]
  4add3c:	e59dc008 	ldr	ip, [sp, #8]
  4add40:	e2432002 	sub	r2, r3, #2	; 0x2
  4add44:	e152000c 	cmp	r2, ip
  4add48:	cafffe76 	bgt	4ad728 <_ZN16JumpParentMarker13setupChildrenEv+0x358>
  4add4c:	e3530000 	cmp	r3, #0	; 0x0
  4add50:	da000010 	ble	4add98 <_ZN16JumpParentMarker13setupChildrenEv+0x9c8>
  4add54:	e59d2010 	ldr	r2, [sp, #16]
  4add58:	e3a06000 	mov	r6, #0	; 0x0
  4add5c:	e59d1014 	ldr	r1, [sp, #20]
  4add60:	e7927001 	ldr	r7, [r2, r1]
  4add64:	e5943094 	ldr	r3, [r4, #148]
  4add68:	e1a00007 	mov	r0, r7
  4add6c:	e7931286 	ldr	r1, [r3, r6, lsl #5]
  4add70:	eb04be25 	bl	5dd60c <_ZN17GameObjectManager6RemoveEP11LevelObject>
  4add74:	e5943094 	ldr	r3, [r4, #148]
  4add78:	e1a00007 	mov	r0, r7
  4add7c:	e3a02002 	mov	r2, #2	; 0x2
  4add80:	e7931286 	ldr	r1, [r3, r6, lsl #5]
  4add84:	e2866001 	add	r6, r6, #1	; 0x1
  4add88:	eb04bfb2 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4add8c:	e5943098 	ldr	r3, [r4, #152]
  4add90:	e1530006 	cmp	r3, r6
  4add94:	cafffff2 	bgt	4add64 <_ZN16JumpParentMarker13setupChildrenEv+0x994>
  4add98:	e5949088 	ldr	r9, [r4, #136]
  4add9c:	e594808c 	ldr	r8, [r4, #140]
  4adda0:	e1590008 	cmp	r9, r8
  4adda4:	0a000009 	beq	4addd0 <_ZN16JumpParentMarker13setupChildrenEv+0xa00>
  4adda8:	e51f3574 	ldr	r3, [pc, #-1396]	; 4ad83c <_ZN16JumpParentMarker13setupChildrenEv+0x46c>
  4addac:	e1a06009 	mov	r6, r9
  4addb0:	e59dc010 	ldr	ip, [sp, #16]
  4addb4:	e79ca003 	ldr	sl, [ip, r3]
  4addb8:	e4967004 	ldr	r7, [r6], #4
  4addbc:	e247700c 	sub	r7, r7, #12	; 0xc
  4addc0:	e157000a 	cmp	r7, sl
  4addc4:	1a0000ad 	bne	4ae080 <_ZN16JumpParentMarker13setupChildrenEv+0xcb0>
  4addc8:	e1580006 	cmp	r8, r6
  4addcc:	1afffff9 	bne	4addb8 <_ZN16JumpParentMarker13setupChildrenEv+0x9e8>
  4addd0:	e59d30a0 	ldr	r3, [sp, #160]
  4addd4:	e584908c 	str	r9, [r4, #140]
  4addd8:	e243400c 	sub	r4, r3, #12	; 0xc
  4adddc:	e1540005 	cmp	r4, r5
  4adde0:	1a0000da 	bne	4ae150 <_ZN16JumpParentMarker13setupChildrenEv+0xd80>
  4adde4:	e59d40a4 	ldr	r4, [sp, #164]
  4adde8:	e244400c 	sub	r4, r4, #12	; 0xc
  4addec:	e1540005 	cmp	r4, r5
  4addf0:	1a0000de 	bne	4ae170 <_ZN16JumpParentMarker13setupChildrenEv+0xda0>
  4addf4:	e28dd0bc 	add	sp, sp, #188	; 0xbc
  4addf8:	ecbd8b08 	vldmia	sp!, {d8-d11}
  4addfc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ade00:	e59b2008 	ldr	r2, [fp, #8]
  4ade04:	e3520000 	cmp	r2, #0	; 0x0
  4ade08:	d1a07008 	movle	r7, r8
  4ade0c:	cafffe93 	bgt	4ad860 <_ZN16JumpParentMarker13setupChildrenEv+0x490>
  4ade10:	eafffec2 	b	4ad920 <_ZN16JumpParentMarker13setupChildrenEv+0x550>
  4ade14:	e3520001 	cmp	r2, #1	; 0x1
  4ade18:	e280700c 	add	r7, r0, #12	; 0xc
  4ade1c:	e28b100c 	add	r1, fp, #12	; 0xc
  4ade20:	0a00002d 	beq	4adedc <_ZN16JumpParentMarker13setupChildrenEv+0xb0c>
  4ade24:	e1a00007 	mov	r0, r7
  4ade28:	ebfb0c61 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4ade2c:	e518200c 	ldr	r2, [r8, #-12]
  4ade30:	eafffeb0 	b	4ad8f8 <_ZN16JumpParentMarker13setupChildrenEv+0x528>
  4ade34:	e5da1000 	ldrb	r1, [sl]
  4ade38:	e7c31002 	strb	r1, [r3, r2]
  4ade3c:	eafffef6 	b	4ada1c <_ZN16JumpParentMarker13setupChildrenEv+0x64c>
  4ade40:	e5d11000 	ldrb	r1, [r1]
  4ade44:	e7c31002 	strb	r1, [r3, r2]
  4ade48:	eaffff46 	b	4adb68 <_ZN16JumpParentMarker13setupChildrenEv+0x798>
  4ade4c:	e5dd30a8 	ldrb	r3, [sp, #168]
  4ade50:	e5c0300c 	strb	r3, [r0, #12]
  4ade54:	eafffe5d 	b	4ad7d0 <_ZN16JumpParentMarker13setupChildrenEv+0x400>
  4ade58:	e28d0094 	add	r0, sp, #148	; 0x94
  4ade5c:	e1a01009 	mov	r1, r9
  4ade60:	ebfd92ee 	bl	412a20 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  4ade64:	e59d7094 	ldr	r7, [sp, #148]
  4ade68:	e59d1024 	ldr	r1, [sp, #36]
  4ade6c:	e517000c 	ldr	r0, [r7, #-12]
  4ade70:	eafffec6 	b	4ad990 <_ZN16JumpParentMarker13setupChildrenEv+0x5c0>
  4ade74:	e28d0090 	add	r0, sp, #144	; 0x90
  4ade78:	e1a0100a 	mov	r1, sl
  4ade7c:	ebfd92e7 	bl	412a20 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  4ade80:	e59d7090 	ldr	r7, [sp, #144]
  4ade84:	e59d3028 	ldr	r3, [sp, #40]
  4ade88:	e08f9003 	add	r9, pc, r3
  4ade8c:	e517300c 	ldr	r3, [r7, #-12]
  4ade90:	eaffff0a 	b	4adac0 <_ZN16JumpParentMarker13setupChildrenEv+0x6f0>
  4ade94:	e1a00007 	mov	r0, r7
  4ade98:	e28d10b4 	add	r1, sp, #180	; 0xb4
  4ade9c:	e3a02000 	mov	r2, #0	; 0x0
  4adea0:	eb01aaa3 	bl	518934 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep8_M_cloneERKS6_j>
  4adea4:	e1a07000 	mov	r7, r0
  4adea8:	eafffeea 	b	4ada58 <_ZN16JumpParentMarker13setupChildrenEv+0x688>
  4adeac:	e1a0000a 	mov	r0, sl
  4adeb0:	e28d10b0 	add	r1, sp, #176	; 0xb0
  4adeb4:	eb01aa9e 	bl	518934 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep8_M_cloneERKS6_j>
  4adeb8:	e1a03000 	mov	r3, r0
  4adebc:	eaffff10 	b	4adb04 <_ZN16JumpParentMarker13setupChildrenEv+0x734>
  4adec0:	e1a0000a 	mov	r0, sl
  4adec4:	e28d10ac 	add	r1, sp, #172	; 0xac
  4adec8:	e3a02000 	mov	r2, #0	; 0x0
  4adecc:	eb01aa98 	bl	518934 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep8_M_cloneERKS6_j>
  4aded0:	e59d70a4 	ldr	r7, [sp, #164]
  4aded4:	e1a0a000 	mov	sl, r0
  4aded8:	eaffff34 	b	4adbb0 <_ZN16JumpParentMarker13setupChildrenEv+0x7e0>
  4adedc:	e5db300c 	ldrb	r3, [fp, #12]
  4adee0:	e5c0300c 	strb	r3, [r0, #12]
  4adee4:	e518200c 	ldr	r2, [r8, #-12]
  4adee8:	eafffe82 	b	4ad8f8 <_ZN16JumpParentMarker13setupChildrenEv+0x528>
  4adeec:	e51f96b4 	ldr	r9, [pc, #-1716]	; 4ad840 <_ZN16JumpParentMarker13setupChildrenEv+0x470>
  4adef0:	e08f9009 	add	r9, pc, r9
  4adef4:	eafffef1 	b	4adac0 <_ZN16JumpParentMarker13setupChildrenEv+0x6f0>
  4adef8:	e59d20a0 	ldr	r2, [sp, #160]
  4adefc:	e242100c 	sub	r1, r2, #12	; 0xc
  4adf00:	e512c00c 	ldr	ip, [r2, #-12]
  4adf04:	e5910004 	ldr	r0, [r1, #4]
  4adf08:	e08a500c 	add	r5, sl, ip
  4adf0c:	e1550000 	cmp	r5, r0
  4adf10:	9a000017 	bls	4adf74 <_ZN16JumpParentMarker13setupChildrenEv+0xba4>
  4adf14:	e28db0a0 	add	fp, sp, #160	; 0xa0
  4adf18:	e1a01005 	mov	r1, r5
  4adf1c:	e1a0000b 	mov	r0, fp
  4adf20:	e58d3000 	str	r3, [sp]
  4adf24:	ebfd92bd 	bl	412a20 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  4adf28:	e59d20a0 	ldr	r2, [sp, #160]
  4adf2c:	e59d3000 	ldr	r3, [sp]
  4adf30:	e512c00c 	ldr	ip, [r2, #-12]
  4adf34:	e35a0001 	cmp	sl, #1	; 0x1
  4adf38:	e082000c 	add	r0, r2, ip
  4adf3c:	e0861009 	add	r1, r6, r9
  4adf40:	0a000013 	beq	4adf94 <_ZN16JumpParentMarker13setupChildrenEv+0xbc4>
  4adf44:	e3a02002 	mov	r2, #2	; 0x2
  4adf48:	e58d3000 	str	r3, [sp]
  4adf4c:	ebfb0c18 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4adf50:	e59d3000 	ldr	r3, [sp]
  4adf54:	e59d10a0 	ldr	r1, [sp, #160]
  4adf58:	e3a02000 	mov	r2, #0	; 0x0
  4adf5c:	e241000c 	sub	r0, r1, #12	; 0xc
  4adf60:	e080c005 	add	ip, r0, r5
  4adf64:	e5802008 	str	r2, [r0, #8]
  4adf68:	e501500c 	str	r5, [r1, #-12]
  4adf6c:	e5cc200c 	strb	r2, [ip, #12]
  4adf70:	eafffd79 	b	4ad55c <_ZN16JumpParentMarker13setupChildrenEv+0x18c>
  4adf74:	e5911008 	ldr	r1, [r1, #8]
  4adf78:	e3510000 	cmp	r1, #0	; 0x0
  4adf7c:	d28db0a0 	addle	fp, sp, #160	; 0xa0
  4adf80:	caffffe3 	bgt	4adf14 <_ZN16JumpParentMarker13setupChildrenEv+0xb44>
  4adf84:	eaffffea 	b	4adf34 <_ZN16JumpParentMarker13setupChildrenEv+0xb64>
  4adf88:	e5d93000 	ldrb	r3, [r9]
  4adf8c:	e5c0300c 	strb	r3, [r0, #12]
  4adf90:	eafffd5f 	b	4ad514 <_ZN16JumpParentMarker13setupChildrenEv+0x144>
  4adf94:	e7d61009 	ldrb	r1, [r6, r9]
  4adf98:	e7c2100c 	strb	r1, [r2, ip]
  4adf9c:	eaffffec 	b	4adf54 <_ZN16JumpParentMarker13setupChildrenEv+0xb84>
  4adfa0:	e51f0764 	ldr	r0, [pc, #-1892]	; 4ad844 <_ZN16JumpParentMarker13setupChildrenEv+0x474>
  4adfa4:	e08f0000 	add	r0, pc, r0
  4adfa8:	eb1e2df9 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  4adfac:	e2870008 	add	r0, r7, #8	; 0x8
  4adfb0:	e3a01001 	mov	r1, #1	; 0x1
  4adfb4:	eb1f5812 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4adfb8:	eafffea5 	b	4ada54 <_ZN16JumpParentMarker13setupChildrenEv+0x684>
  4adfbc:	e28a0008 	add	r0, sl, #8	; 0x8
  4adfc0:	e3a01001 	mov	r1, #1	; 0x1
  4adfc4:	eb1f580e 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4adfc8:	eafffecc 	b	4adb00 <_ZN16JumpParentMarker13setupChildrenEv+0x730>
  4adfcc:	e28a0008 	add	r0, sl, #8	; 0x8
  4adfd0:	e3a01001 	mov	r1, #1	; 0x1
  4adfd4:	eb1f580a 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4adfd8:	e59d70a4 	ldr	r7, [sp, #164]
  4adfdc:	eafffef2 	b	4adbac <_ZN16JumpParentMarker13setupChildrenEv+0x7dc>
  4adfe0:	e28c0008 	add	r0, ip, #8	; 0x8
  4adfe4:	e3e01000 	mvn	r1, #0	; 0x0
  4adfe8:	eb1f57bc 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4adfec:	e3500000 	cmp	r0, #0	; 0x0
  4adff0:	caffff01 	bgt	4adbfc <_ZN16JumpParentMarker13setupChildrenEv+0x82c>
  4adff4:	e59d000c 	ldr	r0, [sp, #12]
  4adff8:	ebfb793f 	bl	38c4fc <_Z10GlitchFreePv>
  4adffc:	eafffefe 	b	4adbfc <_ZN16JumpParentMarker13setupChildrenEv+0x82c>
  4ae000:	e2870008 	add	r0, r7, #8	; 0x8
  4ae004:	e3e01000 	mvn	r1, #0	; 0x0
  4ae008:	eb1f57b4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ae00c:	e3500000 	cmp	r0, #0	; 0x0
  4ae010:	cafffee9 	bgt	4adbbc <_ZN16JumpParentMarker13setupChildrenEv+0x7ec>
  4ae014:	e1a00007 	mov	r0, r7
  4ae018:	ebfb7937 	bl	38c4fc <_Z10GlitchFreePv>
  4ae01c:	eafffee6 	b	4adbbc <_ZN16JumpParentMarker13setupChildrenEv+0x7ec>
  4ae020:	e2870008 	add	r0, r7, #8	; 0x8
  4ae024:	e3e01000 	mvn	r1, #0	; 0x0
  4ae028:	eb1f57ac 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ae02c:	e3500000 	cmp	r0, #0	; 0x0
  4ae030:	cafffee6 	bgt	4adbd0 <_ZN16JumpParentMarker13setupChildrenEv+0x800>
  4ae034:	e1a00007 	mov	r0, r7
  4ae038:	ebfb792f 	bl	38c4fc <_Z10GlitchFreePv>
  4ae03c:	eafffee3 	b	4adbd0 <_ZN16JumpParentMarker13setupChildrenEv+0x800>
  4ae040:	e2870008 	add	r0, r7, #8	; 0x8
  4ae044:	e3e01000 	mvn	r1, #0	; 0x0
  4ae048:	eb1f57a4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ae04c:	e3500000 	cmp	r0, #0	; 0x0
  4ae050:	cafffee2 	bgt	4adbe0 <_ZN16JumpParentMarker13setupChildrenEv+0x810>
  4ae054:	e1a00007 	mov	r0, r7
  4ae058:	ebfb7927 	bl	38c4fc <_Z10GlitchFreePv>
  4ae05c:	eafffedf 	b	4adbe0 <_ZN16JumpParentMarker13setupChildrenEv+0x810>
  4ae060:	e2870008 	add	r0, r7, #8	; 0x8
  4ae064:	e3e01000 	mvn	r1, #0	; 0x0
  4ae068:	eb1f579c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ae06c:	e3500000 	cmp	r0, #0	; 0x0
  4ae070:	cafffede 	bgt	4adbf0 <_ZN16JumpParentMarker13setupChildrenEv+0x820>
  4ae074:	e1a00007 	mov	r0, r7
  4ae078:	ebfb791f 	bl	38c4fc <_Z10GlitchFreePv>
  4ae07c:	eafffedb 	b	4adbf0 <_ZN16JumpParentMarker13setupChildrenEv+0x820>
  4ae080:	e2870008 	add	r0, r7, #8	; 0x8
  4ae084:	e3e01000 	mvn	r1, #0	; 0x0
  4ae088:	eb1f5794 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ae08c:	e3500000 	cmp	r0, #0	; 0x0
  4ae090:	caffff4c 	bgt	4addc8 <_ZN16JumpParentMarker13setupChildrenEv+0x9f8>
  4ae094:	e1a00007 	mov	r0, r7
  4ae098:	e3a01000 	mov	r1, #0	; 0x0
  4ae09c:	ebfb78b7 	bl	38c380 <_Z10CustomFreePvi>
  4ae0a0:	eaffff48 	b	4addc8 <_ZN16JumpParentMarker13setupChildrenEv+0x9f8>
  4ae0a4:	e2860008 	add	r0, r6, #8	; 0x8
  4ae0a8:	e3e01000 	mvn	r1, #0	; 0x0
  4ae0ac:	eb1f578b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ae0b0:	e3500000 	cmp	r0, #0	; 0x0
  4ae0b4:	cafffd3d 	bgt	4ad5b0 <_ZN16JumpParentMarker13setupChildrenEv+0x1e0>
  4ae0b8:	e1a00006 	mov	r0, r6
  4ae0bc:	ebfb790e 	bl	38c4fc <_Z10GlitchFreePv>
  4ae0c0:	eafffd3a 	b	4ad5b0 <_ZN16JumpParentMarker13setupChildrenEv+0x1e0>
  4ae0c4:	e2860008 	add	r0, r6, #8	; 0x8
  4ae0c8:	e3e01000 	mvn	r1, #0	; 0x0
  4ae0cc:	eb1f5783 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ae0d0:	e3500000 	cmp	r0, #0	; 0x0
  4ae0d4:	cafffd5f 	bgt	4ad658 <_ZN16JumpParentMarker13setupChildrenEv+0x288>
  4ae0d8:	e1a00006 	mov	r0, r6
  4ae0dc:	ebfb7906 	bl	38c4fc <_Z10GlitchFreePv>
  4ae0e0:	eafffd5c 	b	4ad658 <_ZN16JumpParentMarker13setupChildrenEv+0x288>
  4ae0e4:	e51f08a4 	ldr	r0, [pc, #-2212]	; 4ad848 <_ZN16JumpParentMarker13setupChildrenEv+0x478>
  4ae0e8:	e08f0000 	add	r0, pc, r0
  4ae0ec:	eb1e2d0f 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4ae0f0:	e51f08ac 	ldr	r0, [pc, #-2220]	; 4ad84c <_ZN16JumpParentMarker13setupChildrenEv+0x47c>
  4ae0f4:	e08f0000 	add	r0, pc, r0
  4ae0f8:	eb1e2dd8 	bl	c39860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1724>
  4ae0fc:	e2830008 	add	r0, r3, #8	; 0x8
  4ae100:	e3e01000 	mvn	r1, #0	; 0x0
  4ae104:	e58d3000 	str	r3, [sp]
  4ae108:	eb1f5774 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ae10c:	e59d3000 	ldr	r3, [sp]
  4ae110:	e3500000 	cmp	r0, #0	; 0x0
  4ae114:	cafffd14 	bgt	4ad56c <_ZN16JumpParentMarker13setupChildrenEv+0x19c>
  4ae118:	e1a00003 	mov	r0, r3
  4ae11c:	ebfb78f6 	bl	38c4fc <_Z10GlitchFreePv>
  4ae120:	eafffd11 	b	4ad56c <_ZN16JumpParentMarker13setupChildrenEv+0x19c>
  4ae124:	e51f08dc 	ldr	r0, [pc, #-2268]	; 4ad850 <_ZN16JumpParentMarker13setupChildrenEv+0x480>
  4ae128:	e08f0000 	add	r0, pc, r0
  4ae12c:	eb1e2cff 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4ae130:	e2890008 	add	r0, r9, #8	; 0x8
  4ae134:	e3e01000 	mvn	r1, #0	; 0x0
  4ae138:	eb1f5768 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ae13c:	e3500000 	cmp	r0, #0	; 0x0
  4ae140:	cafffdf4 	bgt	4ad918 <_ZN16JumpParentMarker13setupChildrenEv+0x548>
  4ae144:	e1a00009 	mov	r0, r9
  4ae148:	ebfb78eb 	bl	38c4fc <_Z10GlitchFreePv>
  4ae14c:	eafffdf1 	b	4ad918 <_ZN16JumpParentMarker13setupChildrenEv+0x548>
  4ae150:	e2840008 	add	r0, r4, #8	; 0x8
  4ae154:	e3e01000 	mvn	r1, #0	; 0x0
  4ae158:	eb1f5760 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ae15c:	e3500000 	cmp	r0, #0	; 0x0
  4ae160:	caffff1f 	bgt	4adde4 <_ZN16JumpParentMarker13setupChildrenEv+0xa14>
  4ae164:	e1a00004 	mov	r0, r4
  4ae168:	ebfb78e3 	bl	38c4fc <_Z10GlitchFreePv>
  4ae16c:	eaffff1c 	b	4adde4 <_ZN16JumpParentMarker13setupChildrenEv+0xa14>
  4ae170:	e2840008 	add	r0, r4, #8	; 0x8
  4ae174:	e3e01000 	mvn	r1, #0	; 0x0
  4ae178:	eb1f5758 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ae17c:	e3500000 	cmp	r0, #0	; 0x0
  4ae180:	caffff1b 	bgt	4addf4 <_ZN16JumpParentMarker13setupChildrenEv+0xa24>
  4ae184:	e1a00004 	mov	r0, r4
  4ae188:	ebfb78db 	bl	38c4fc <_Z10GlitchFreePv>
  4ae18c:	eaffff18 	b	4addf4 <_ZN16JumpParentMarker13setupChildrenEv+0xa24>
  4ae190:	e51f0944 	ldr	r0, [pc, #-2372]	; 4ad854 <_ZN16JumpParentMarker13setupChildrenEv+0x484>
  4ae194:	e08f0000 	add	r0, pc, r0
  4ae198:	eb1e2ce4 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4ae19c:	e51f094c 	ldr	r0, [pc, #-2380]	; 4ad858 <_ZN16JumpParentMarker13setupChildrenEv+0x488>
  4ae1a0:	e08f0000 	add	r0, pc, r0
  4ae1a4:	eb1e2ce1 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4ae1a8:	e51f0954 	ldr	r0, [pc, #-2388]	; 4ad85c <_ZN16JumpParentMarker13setupChildrenEv+0x48c>
  4ae1ac:	e08f0000 	add	r0, pc, r0
  4ae1b0:	eb1e2cde 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
