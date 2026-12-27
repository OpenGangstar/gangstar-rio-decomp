/* _ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet
 * AnimatorTree::createTree(glitch::scene::ISceneNode*, SceneAnimationSet*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17316
 * Address: 0x004ca44c  Size: 0xaf8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 17316
 * Status: analysis listing
 */

004ca44c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet>:
  4ca44c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ca450:	e5906004 	ldr	r6, [r0, #4]
  4ca454:	e59f49e4 	ldr	r4, [pc, #2532]	; 4cae40 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x9f4>
  4ca458:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4ca45c:	e3560000 	cmp	r6, #0	; 0x0
  4ca460:	e1a07000 	mov	r7, r0
  4ca464:	e08f4004 	add	r4, pc, r4
  4ca468:	e1a08001 	mov	r8, r1
  4ca46c:	e1a0a002 	mov	sl, r2
  4ca470:	0a000001 	beq	4ca47c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x30>
  4ca474:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4ca478:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ca47c:	e59fc9c0 	ldr	ip, [pc, #2496]	; 4cae44 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x9f8>
  4ca480:	e3a02026 	mov	r2, #38	; 0x26
  4ca484:	e59f19bc 	ldr	r1, [pc, #2492]	; 4cae48 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x9fc>
  4ca488:	e3a03001 	mov	r3, #1	; 0x1
  4ca48c:	e3a00058 	mov	r0, #88	; 0x58
  4ca490:	e08f1001 	add	r1, pc, r1
  4ca494:	e58dc004 	str	ip, [sp, #4]
  4ca498:	ebfb0783 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ca49c:	e59fc9a8 	ldr	ip, [pc, #2472]	; 4cae4c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa00>
  4ca4a0:	e59fe9a8 	ldr	lr, [pc, #2472]	; 4cae50 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa04>
  4ca4a4:	e1a01008 	mov	r1, r8
  4ca4a8:	e1a0200a 	mov	r2, sl
  4ca4ac:	e3a03002 	mov	r3, #2	; 0x2
  4ca4b0:	e794c00c 	ldr	ip, [r4, ip]
  4ca4b4:	e794e00e 	ldr	lr, [r4, lr]
  4ca4b8:	e28cc008 	add	ip, ip, #8	; 0x8
  4ca4bc:	e1a05000 	mov	r5, r0
  4ca4c0:	e5806004 	str	r6, [r0, #4]
  4ca4c4:	e2800010 	add	r0, r0, #16	; 0x10
  4ca4c8:	e585c000 	str	ip, [r5]
  4ca4cc:	e28ec008 	add	ip, lr, #8	; 0x8
  4ca4d0:	e585600c 	str	r6, [r5, #12]
  4ca4d4:	e585c008 	str	ip, [r5, #8]
  4ca4d8:	eb013c3d 	bl	5195d4 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  4ca4dc:	e59fc970 	ldr	ip, [pc, #2416]	; 4cae54 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa08>
  4ca4e0:	e59fe970 	ldr	lr, [pc, #2416]	; 4cae58 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa0c>
  4ca4e4:	e1a01008 	mov	r1, r8
  4ca4e8:	e585602c 	str	r6, [r5, #44]
  4ca4ec:	e1a0200a 	mov	r2, sl
  4ca4f0:	e794c00c 	ldr	ip, [r4, ip]
  4ca4f4:	e3a03003 	mov	r3, #3	; 0x3
  4ca4f8:	e58de00c 	str	lr, [sp, #12]
  4ca4fc:	e2850030 	add	r0, r5, #48	; 0x30
  4ca500:	e28cc008 	add	ip, ip, #8	; 0x8
  4ca504:	e585c028 	str	ip, [r5, #40]
  4ca508:	eb013c31 	bl	5195d4 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  4ca50c:	e59fc948 	ldr	ip, [pc, #2376]	; 4cae5c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa10>
  4ca510:	e1a01008 	mov	r1, r8
  4ca514:	e1a0200a 	mov	r2, sl
  4ca518:	e3a03003 	mov	r3, #3	; 0x3
  4ca51c:	e2850048 	add	r0, r5, #72	; 0x48
  4ca520:	e58dc008 	str	ip, [sp, #8]
  4ca524:	ebff65b1 	bl	4a3bf0 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  4ca528:	e59f1930 	ldr	r1, [pc, #2352]	; 4cae60 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa14>
  4ca52c:	e3a020a6 	mov	r2, #166	; 0xa6
  4ca530:	e3a03001 	mov	r3, #1	; 0x1
  4ca534:	e3a0005c 	mov	r0, #92	; 0x5c
  4ca538:	e08f1001 	add	r1, pc, r1
  4ca53c:	ebfb075a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ca540:	e59de00c 	ldr	lr, [sp, #12]
  4ca544:	e59d1004 	ldr	r1, [sp, #4]
  4ca548:	e794b00e 	ldr	fp, [r4, lr]
  4ca54c:	e7943001 	ldr	r3, [r4, r1]
  4ca550:	e28b1008 	add	r1, fp, #8	; 0x8
  4ca554:	e2833008 	add	r3, r3, #8	; 0x8
  4ca558:	e1a09000 	mov	r9, r0
  4ca55c:	e5803054 	str	r3, [r0, #84]
  4ca560:	e5806058 	str	r6, [r0, #88]
  4ca564:	eb0ce3c0 	bl	80346c <_ZN6glitch7collada18ISceneNodeAnimatorC2Ev>
  4ca568:	e2890028 	add	r0, r9, #40	; 0x28
  4ca56c:	eb0cbeed 	bl	7fa128 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBaseC2Ev>
  4ca570:	e59d2008 	ldr	r2, [sp, #8]
  4ca574:	e59b0004 	ldr	r0, [fp, #4]
  4ca578:	e3a01001 	mov	r1, #1	; 0x1
  4ca57c:	e59be020 	ldr	lr, [fp, #32]
  4ca580:	e7943002 	ldr	r3, [r4, r2]
  4ca584:	e5890000 	str	r0, [r9]
  4ca588:	e510c00c 	ldr	ip, [r0, #-12]
  4ca58c:	e283200c 	add	r2, r3, #12	; 0xc
  4ca590:	e28300d0 	add	r0, r3, #208	; 0xd0
  4ca594:	e28330ec 	add	r3, r3, #236	; 0xec
  4ca598:	e789e00c 	str	lr, [r9, ip]
  4ca59c:	e5893054 	str	r3, [r9, #84]
  4ca5a0:	e5896050 	str	r6, [r9, #80]
  4ca5a4:	e5890004 	str	r0, [r9, #4]
  4ca5a8:	e5896048 	str	r6, [r9, #72]
  4ca5ac:	e589604c 	str	r6, [r9, #76]
  4ca5b0:	e5892000 	str	r2, [r9]
  4ca5b4:	e512000c 	ldr	r0, [r2, #-12]
  4ca5b8:	e2800004 	add	r0, r0, #4	; 0x4
  4ca5bc:	e0890000 	add	r0, r9, r0
  4ca5c0:	ebfaf19e 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ca5c4:	e595302c 	ldr	r3, [r5, #44]
  4ca5c8:	e585902c 	str	r9, [r5, #44]
  4ca5cc:	e3530000 	cmp	r3, #0	; 0x0
  4ca5d0:	0a000004 	beq	4ca5e8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x19c>
  4ca5d4:	e5932000 	ldr	r2, [r3]
  4ca5d8:	e512000c 	ldr	r0, [r2, #-12]
  4ca5dc:	e0830000 	add	r0, r3, r0
  4ca5e0:	ebfafbfd 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ca5e4:	e595902c 	ldr	r9, [r5, #44]
  4ca5e8:	e3590000 	cmp	r9, #0	; 0x0
  4ca5ec:	0a000169 	beq	4cab98 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x74c>
  4ca5f0:	e5953034 	ldr	r3, [r5, #52]
  4ca5f4:	e5992000 	ldr	r2, [r9]
  4ca5f8:	e3530000 	cmp	r3, #0	; 0x0
  4ca5fc:	e59260b0 	ldr	r6, [r2, #176]
  4ca600:	e58d3010 	str	r3, [sp, #16]
  4ca604:	0a000005 	beq	4ca620 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x1d4>
  4ca608:	e5932000 	ldr	r2, [r3]
  4ca60c:	e3a01001 	mov	r1, #1	; 0x1
  4ca610:	e512000c 	ldr	r0, [r2, #-12]
  4ca614:	e2800004 	add	r0, r0, #4	; 0x4
  4ca618:	e0830000 	add	r0, r3, r0
  4ca61c:	ebfaf187 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ca620:	e1a00009 	mov	r0, r9
  4ca624:	e28d1010 	add	r1, sp, #16	; 0x10
  4ca628:	e12fff36 	blx	r6
  4ca62c:	e59d3010 	ldr	r3, [sp, #16]
  4ca630:	e3530000 	cmp	r3, #0	; 0x0
  4ca634:	0a000003 	beq	4ca648 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x1fc>
  4ca638:	e5932000 	ldr	r2, [r3]
  4ca63c:	e512000c 	ldr	r0, [r2, #-12]
  4ca640:	e0830000 	add	r0, r3, r0
  4ca644:	ebfafbe4 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ca648:	e595602c 	ldr	r6, [r5, #44]
  4ca64c:	e3560000 	cmp	r6, #0	; 0x0
  4ca650:	0a0001f0 	beq	4cae18 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x9cc>
  4ca654:	e595304c 	ldr	r3, [r5, #76]
  4ca658:	e5962000 	ldr	r2, [r6]
  4ca65c:	e3530000 	cmp	r3, #0	; 0x0
  4ca660:	e59290b0 	ldr	r9, [r2, #176]
  4ca664:	e58d3014 	str	r3, [sp, #20]
  4ca668:	0a000005 	beq	4ca684 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x238>
  4ca66c:	e5932000 	ldr	r2, [r3]
  4ca670:	e3a01001 	mov	r1, #1	; 0x1
  4ca674:	e512000c 	ldr	r0, [r2, #-12]
  4ca678:	e2800004 	add	r0, r0, #4	; 0x4
  4ca67c:	e0830000 	add	r0, r3, r0
  4ca680:	ebfaf16e 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ca684:	e1a00006 	mov	r0, r6
  4ca688:	e28d1014 	add	r1, sp, #20	; 0x14
  4ca68c:	e12fff39 	blx	r9
  4ca690:	e59d3014 	ldr	r3, [sp, #20]
  4ca694:	e3530000 	cmp	r3, #0	; 0x0
  4ca698:	0a000003 	beq	4ca6ac <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x260>
  4ca69c:	e5932000 	ldr	r2, [r3]
  4ca6a0:	e512000c 	ldr	r0, [r2, #-12]
  4ca6a4:	e0830000 	add	r0, r3, r0
  4ca6a8:	ebfafbcb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ca6ac:	e595302c 	ldr	r3, [r5, #44]
  4ca6b0:	e3530000 	cmp	r3, #0	; 0x0
  4ca6b4:	0a0001cd 	beq	4cadf0 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x9a4>
  4ca6b8:	e1a00003 	mov	r0, r3
  4ca6bc:	e5933000 	ldr	r3, [r3]
  4ca6c0:	e1a0e00f 	mov	lr, pc
  4ca6c4:	e593f0ac 	ldr	pc, [r3, #172]
  4ca6c8:	e595302c 	ldr	r3, [r5, #44]
  4ca6cc:	e3530000 	cmp	r3, #0	; 0x0
  4ca6d0:	0a0001bc 	beq	4cadc8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x97c>
  4ca6d4:	e5932028 	ldr	r2, [r3, #40]
  4ca6d8:	edd27a00 	flds	s15, [r2]
  4ca6dc:	eef57a40 	fcmpzs	s15
  4ca6e0:	eef67a00 	fconsts	s15, #96
  4ca6e4:	eef1fa10 	fmstat
  4ca6e8:	edc27a00 	fsts	s15, [r2]
  4ca6ec:	05932040 	ldreq	r2, [r3, #64]
  4ca6f0:	02822001 	addeq	r2, r2, #1	; 0x1
  4ca6f4:	05832040 	streq	r2, [r3, #64]
  4ca6f8:	e595302c 	ldr	r3, [r5, #44]
  4ca6fc:	e3530000 	cmp	r3, #0	; 0x0
  4ca700:	0a0001a6 	beq	4cada0 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x954>
  4ca704:	e5932028 	ldr	r2, [r3, #40]
  4ca708:	edd27a01 	flds	s15, [r2, #4]
  4ca70c:	eef57a40 	fcmpzs	s15
  4ca710:	eef67a00 	fconsts	s15, #96
  4ca714:	eef1fa10 	fmstat
  4ca718:	edc27a01 	fsts	s15, [r2, #4]
  4ca71c:	05932040 	ldreq	r2, [r3, #64]
  4ca720:	02822001 	addeq	r2, r2, #1	; 0x1
  4ca724:	05832040 	streq	r2, [r3, #64]
  4ca728:	e595302c 	ldr	r3, [r5, #44]
  4ca72c:	e3530000 	cmp	r3, #0	; 0x0
  4ca730:	0a000190 	beq	4cad78 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x92c>
  4ca734:	e1a00003 	mov	r0, r3
  4ca738:	e1a01008 	mov	r1, r8
  4ca73c:	e5933000 	ldr	r3, [r3]
  4ca740:	e1a0e00f 	mov	lr, pc
  4ca744:	e593f02c 	ldr	pc, [r3, #44]
  4ca748:	e59f1714 	ldr	r1, [pc, #1812]	; 4cae64 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa18>
  4ca74c:	e3a0204f 	mov	r2, #79	; 0x4f
  4ca750:	e3a03001 	mov	r3, #1	; 0x1
  4ca754:	e08f1001 	add	r1, pc, r1
  4ca758:	e3a00064 	mov	r0, #100	; 0x64
  4ca75c:	ebfb06d2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ca760:	e59dc004 	ldr	ip, [sp, #4]
  4ca764:	e59f16fc 	ldr	r1, [pc, #1788]	; 4cae68 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa1c>
  4ca768:	e794300c 	ldr	r3, [r4, ip]
  4ca76c:	e3a0c000 	mov	ip, #0	; 0x0
  4ca770:	e7941001 	ldr	r1, [r4, r1]
  4ca774:	e2833008 	add	r3, r3, #8	; 0x8
  4ca778:	e2811004 	add	r1, r1, #4	; 0x4
  4ca77c:	e280205c 	add	r2, r0, #92	; 0x5c
  4ca780:	e1a06000 	mov	r6, r0
  4ca784:	e582c004 	str	ip, [r2, #4]
  4ca788:	e580305c 	str	r3, [r0, #92]
  4ca78c:	eb0cd4fc 	bl	7ffb84 <_ZN6glitch7collada30CSceneNodeAnimatorTrackBlenderC2Ev>
  4ca790:	e59f36d4 	ldr	r3, [pc, #1748]	; 4cae6c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa20>
  4ca794:	e3a01001 	mov	r1, #1	; 0x1
  4ca798:	e7943003 	ldr	r3, [r4, r3]
  4ca79c:	e283200c 	add	r2, r3, #12	; 0xc
  4ca7a0:	e28300c8 	add	r0, r3, #200	; 0xc8
  4ca7a4:	e5862000 	str	r2, [r6]
  4ca7a8:	e28330e4 	add	r3, r3, #228	; 0xe4
  4ca7ac:	e5860004 	str	r0, [r6, #4]
  4ca7b0:	e586305c 	str	r3, [r6, #92]
  4ca7b4:	e512000c 	ldr	r0, [r2, #-12]
  4ca7b8:	e2800004 	add	r0, r0, #4	; 0x4
  4ca7bc:	e0860000 	add	r0, r6, r0
  4ca7c0:	ebfaf11e 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ca7c4:	e595300c 	ldr	r3, [r5, #12]
  4ca7c8:	e585600c 	str	r6, [r5, #12]
  4ca7cc:	e3530000 	cmp	r3, #0	; 0x0
  4ca7d0:	0a000004 	beq	4ca7e8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x39c>
  4ca7d4:	e5932000 	ldr	r2, [r3]
  4ca7d8:	e512000c 	ldr	r0, [r2, #-12]
  4ca7dc:	e0830000 	add	r0, r3, r0
  4ca7e0:	ebfafb7d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ca7e4:	e595600c 	ldr	r6, [r5, #12]
  4ca7e8:	e3560000 	cmp	r6, #0	; 0x0
  4ca7ec:	0a000157 	beq	4cad50 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x904>
  4ca7f0:	e595302c 	ldr	r3, [r5, #44]
  4ca7f4:	e5962000 	ldr	r2, [r6]
  4ca7f8:	e3530000 	cmp	r3, #0	; 0x0
  4ca7fc:	e59290b0 	ldr	r9, [r2, #176]
  4ca800:	e58d301c 	str	r3, [sp, #28]
  4ca804:	0a000005 	beq	4ca820 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x3d4>
  4ca808:	e5932000 	ldr	r2, [r3]
  4ca80c:	e3a01001 	mov	r1, #1	; 0x1
  4ca810:	e512000c 	ldr	r0, [r2, #-12]
  4ca814:	e2800004 	add	r0, r0, #4	; 0x4
  4ca818:	e0830000 	add	r0, r3, r0
  4ca81c:	ebfaf107 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ca820:	e1a00006 	mov	r0, r6
  4ca824:	e28d101c 	add	r1, sp, #28	; 0x1c
  4ca828:	e12fff39 	blx	r9
  4ca82c:	e59d301c 	ldr	r3, [sp, #28]
  4ca830:	e3530000 	cmp	r3, #0	; 0x0
  4ca834:	0a000003 	beq	4ca848 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x3fc>
  4ca838:	e5932000 	ldr	r2, [r3]
  4ca83c:	e512000c 	ldr	r0, [r2, #-12]
  4ca840:	e0830000 	add	r0, r3, r0
  4ca844:	ebfafb64 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ca848:	e595600c 	ldr	r6, [r5, #12]
  4ca84c:	e3560000 	cmp	r6, #0	; 0x0
  4ca850:	0a000134 	beq	4cad28 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x8dc>
  4ca854:	e5953014 	ldr	r3, [r5, #20]
  4ca858:	e5962000 	ldr	r2, [r6]
  4ca85c:	e3530000 	cmp	r3, #0	; 0x0
  4ca860:	e59290b0 	ldr	r9, [r2, #176]
  4ca864:	e58d3018 	str	r3, [sp, #24]
  4ca868:	0a000005 	beq	4ca884 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x438>
  4ca86c:	e5932000 	ldr	r2, [r3]
  4ca870:	e3a01001 	mov	r1, #1	; 0x1
  4ca874:	e512000c 	ldr	r0, [r2, #-12]
  4ca878:	e2800004 	add	r0, r0, #4	; 0x4
  4ca87c:	e0830000 	add	r0, r3, r0
  4ca880:	ebfaf0ee 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ca884:	e1a00006 	mov	r0, r6
  4ca888:	e28d1018 	add	r1, sp, #24	; 0x18
  4ca88c:	e12fff39 	blx	r9
  4ca890:	e59d3018 	ldr	r3, [sp, #24]
  4ca894:	e3530000 	cmp	r3, #0	; 0x0
  4ca898:	0a000003 	beq	4ca8ac <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x460>
  4ca89c:	e5932000 	ldr	r2, [r3]
  4ca8a0:	e512000c 	ldr	r0, [r2, #-12]
  4ca8a4:	e0830000 	add	r0, r3, r0
  4ca8a8:	ebfafb4b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ca8ac:	e595300c 	ldr	r3, [r5, #12]
  4ca8b0:	e3530000 	cmp	r3, #0	; 0x0
  4ca8b4:	0a000111 	beq	4cad00 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x8b4>
  4ca8b8:	e1a00003 	mov	r0, r3
  4ca8bc:	e5933000 	ldr	r3, [r3]
  4ca8c0:	e1a0e00f 	mov	lr, pc
  4ca8c4:	e593f0ac 	ldr	pc, [r3, #172]
  4ca8c8:	e595300c 	ldr	r3, [r5, #12]
  4ca8cc:	e3530000 	cmp	r3, #0	; 0x0
  4ca8d0:	0a000100 	beq	4cacd8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x88c>
  4ca8d4:	e5932028 	ldr	r2, [r3, #40]
  4ca8d8:	edd27a00 	flds	s15, [r2]
  4ca8dc:	eef57a40 	fcmpzs	s15
  4ca8e0:	eef67a00 	fconsts	s15, #96
  4ca8e4:	eef1fa10 	fmstat
  4ca8e8:	edc27a00 	fsts	s15, [r2]
  4ca8ec:	05932040 	ldreq	r2, [r3, #64]
  4ca8f0:	02822001 	addeq	r2, r2, #1	; 0x1
  4ca8f4:	05832040 	streq	r2, [r3, #64]
  4ca8f8:	e595300c 	ldr	r3, [r5, #12]
  4ca8fc:	e3530000 	cmp	r3, #0	; 0x0
  4ca900:	0a0000ea 	beq	4cacb0 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x864>
  4ca904:	e5932028 	ldr	r2, [r3, #40]
  4ca908:	edd27a01 	flds	s15, [r2, #4]
  4ca90c:	eef57a40 	fcmpzs	s15
  4ca910:	e1a0000a 	mov	r0, sl
  4ca914:	eef67a00 	fconsts	s15, #96
  4ca918:	eef1fa10 	fmstat
  4ca91c:	edc27a01 	fsts	s15, [r2, #4]
  4ca920:	05932040 	ldreq	r2, [r3, #64]
  4ca924:	02822001 	addeq	r2, r2, #1	; 0x1
  4ca928:	05832040 	streq	r2, [r3, #64]
  4ca92c:	e3a02000 	mov	r2, #0	; 0x0
  4ca930:	e59f3538 	ldr	r3, [pc, #1336]	; 4cae70 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa24>
  4ca934:	e5852054 	str	r2, [r5, #84]
  4ca938:	e7943003 	ldr	r3, [r4, r3]
  4ca93c:	e2833008 	add	r3, r3, #8	; 0x8
  4ca940:	e5853050 	str	r3, [r5, #80]
  4ca944:	eb0012cb 	bl	4cf478 <_ZN17SceneAnimationSet31createSceneNodeAnimatorSnapShotEv>
  4ca948:	e2506000 	subs	r6, r0, #0	; 0x0
  4ca94c:	0a000004 	beq	4ca964 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x518>
  4ca950:	e5963000 	ldr	r3, [r6]
  4ca954:	e513000c 	ldr	r0, [r3, #-12]
  4ca958:	e2800004 	add	r0, r0, #4	; 0x4
  4ca95c:	e0860000 	add	r0, r6, r0
  4ca960:	ebfafb14 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  4ca964:	e5953054 	ldr	r3, [r5, #84]
  4ca968:	e5856054 	str	r6, [r5, #84]
  4ca96c:	e3530000 	cmp	r3, #0	; 0x0
  4ca970:	0a000003 	beq	4ca984 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x538>
  4ca974:	e5932000 	ldr	r2, [r3]
  4ca978:	e512000c 	ldr	r0, [r2, #-12]
  4ca97c:	e0830000 	add	r0, r3, r0
  4ca980:	ebfafb15 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ca984:	e59f14e8 	ldr	r1, [pc, #1256]	; 4cae74 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa28>
  4ca988:	e3a020a6 	mov	r2, #166	; 0xa6
  4ca98c:	e3a03001 	mov	r3, #1	; 0x1
  4ca990:	e3a0005c 	mov	r0, #92	; 0x5c
  4ca994:	e08f1001 	add	r1, pc, r1
  4ca998:	e3a06000 	mov	r6, #0	; 0x0
  4ca99c:	ebfb0642 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ca9a0:	e59de00c 	ldr	lr, [sp, #12]
  4ca9a4:	e59d1004 	ldr	r1, [sp, #4]
  4ca9a8:	e794900e 	ldr	r9, [r4, lr]
  4ca9ac:	e7943001 	ldr	r3, [r4, r1]
  4ca9b0:	e2891008 	add	r1, r9, #8	; 0x8
  4ca9b4:	e2833008 	add	r3, r3, #8	; 0x8
  4ca9b8:	e2802054 	add	r2, r0, #84	; 0x54
  4ca9bc:	e1a0a000 	mov	sl, r0
  4ca9c0:	e5826004 	str	r6, [r2, #4]
  4ca9c4:	e5803054 	str	r3, [r0, #84]
  4ca9c8:	eb0ce2a7 	bl	80346c <_ZN6glitch7collada18ISceneNodeAnimatorC2Ev>
  4ca9cc:	e28a0028 	add	r0, sl, #40	; 0x28
  4ca9d0:	eb0cbdd4 	bl	7fa128 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBaseC2Ev>
  4ca9d4:	e59d2008 	ldr	r2, [sp, #8]
  4ca9d8:	e5990004 	ldr	r0, [r9, #4]
  4ca9dc:	e3a01001 	mov	r1, #1	; 0x1
  4ca9e0:	e599e020 	ldr	lr, [r9, #32]
  4ca9e4:	e7943002 	ldr	r3, [r4, r2]
  4ca9e8:	e58a0000 	str	r0, [sl]
  4ca9ec:	e510c00c 	ldr	ip, [r0, #-12]
  4ca9f0:	e283200c 	add	r2, r3, #12	; 0xc
  4ca9f4:	e28300d0 	add	r0, r3, #208	; 0xd0
  4ca9f8:	e28330ec 	add	r3, r3, #236	; 0xec
  4ca9fc:	e78ae00c 	str	lr, [sl, ip]
  4caa00:	e58a3054 	str	r3, [sl, #84]
  4caa04:	e58a6050 	str	r6, [sl, #80]
  4caa08:	e58a0004 	str	r0, [sl, #4]
  4caa0c:	e58a6048 	str	r6, [sl, #72]
  4caa10:	e58a604c 	str	r6, [sl, #76]
  4caa14:	e58a2000 	str	r2, [sl]
  4caa18:	e512000c 	ldr	r0, [r2, #-12]
  4caa1c:	e2800004 	add	r0, r0, #4	; 0x4
  4caa20:	e08a0000 	add	r0, sl, r0
  4caa24:	ebfaf085 	bl	386c40 <__aeabi_uwrite8+0x610>
  4caa28:	e5953004 	ldr	r3, [r5, #4]
  4caa2c:	e585a004 	str	sl, [r5, #4]
  4caa30:	e1530006 	cmp	r3, r6
  4caa34:	0a000004 	beq	4caa4c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x600>
  4caa38:	e5932000 	ldr	r2, [r3]
  4caa3c:	e512000c 	ldr	r0, [r2, #-12]
  4caa40:	e0830000 	add	r0, r3, r0
  4caa44:	ebfafae4 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4caa48:	e595a004 	ldr	sl, [r5, #4]
  4caa4c:	e35a0000 	cmp	sl, #0	; 0x0
  4caa50:	0a00008c 	beq	4cac88 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x83c>
  4caa54:	e595300c 	ldr	r3, [r5, #12]
  4caa58:	e59a2000 	ldr	r2, [sl]
  4caa5c:	e3530000 	cmp	r3, #0	; 0x0
  4caa60:	e59240b0 	ldr	r4, [r2, #176]
  4caa64:	e58d3020 	str	r3, [sp, #32]
  4caa68:	0a000005 	beq	4caa84 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x638>
  4caa6c:	e5932000 	ldr	r2, [r3]
  4caa70:	e3a01001 	mov	r1, #1	; 0x1
  4caa74:	e512000c 	ldr	r0, [r2, #-12]
  4caa78:	e2800004 	add	r0, r0, #4	; 0x4
  4caa7c:	e0830000 	add	r0, r3, r0
  4caa80:	ebfaf06e 	bl	386c40 <__aeabi_uwrite8+0x610>
  4caa84:	e1a0000a 	mov	r0, sl
  4caa88:	e28d1020 	add	r1, sp, #32	; 0x20
  4caa8c:	e12fff34 	blx	r4
  4caa90:	e59d3020 	ldr	r3, [sp, #32]
  4caa94:	e3530000 	cmp	r3, #0	; 0x0
  4caa98:	0a000003 	beq	4caaac <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x660>
  4caa9c:	e5932000 	ldr	r2, [r3]
  4caaa0:	e512000c 	ldr	r0, [r2, #-12]
  4caaa4:	e0830000 	add	r0, r3, r0
  4caaa8:	ebfafacb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4caaac:	e5956004 	ldr	r6, [r5, #4]
  4caab0:	e3560000 	cmp	r6, #0	; 0x0
  4caab4:	0a000069 	beq	4cac60 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x814>
  4caab8:	e5953054 	ldr	r3, [r5, #84]
  4caabc:	e5962000 	ldr	r2, [r6]
  4caac0:	e3530000 	cmp	r3, #0	; 0x0
  4caac4:	e59240b0 	ldr	r4, [r2, #176]
  4caac8:	e58d3024 	str	r3, [sp, #36]
  4caacc:	0a000004 	beq	4caae4 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x698>
  4caad0:	e5932000 	ldr	r2, [r3]
  4caad4:	e512000c 	ldr	r0, [r2, #-12]
  4caad8:	e2800004 	add	r0, r0, #4	; 0x4
  4caadc:	e0830000 	add	r0, r3, r0
  4caae0:	ebfafab4 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  4caae4:	e1a00006 	mov	r0, r6
  4caae8:	e28d1024 	add	r1, sp, #36	; 0x24
  4caaec:	e12fff34 	blx	r4
  4caaf0:	e59d3024 	ldr	r3, [sp, #36]
  4caaf4:	e3530000 	cmp	r3, #0	; 0x0
  4caaf8:	0a000003 	beq	4cab0c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x6c0>
  4caafc:	e5932000 	ldr	r2, [r3]
  4cab00:	e512000c 	ldr	r0, [r2, #-12]
  4cab04:	e0830000 	add	r0, r3, r0
  4cab08:	ebfafab3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4cab0c:	e5953004 	ldr	r3, [r5, #4]
  4cab10:	e3530000 	cmp	r3, #0	; 0x0
  4cab14:	0a000047 	beq	4cac38 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x7ec>
  4cab18:	e1a00003 	mov	r0, r3
  4cab1c:	e5933000 	ldr	r3, [r3]
  4cab20:	e1a0e00f 	mov	lr, pc
  4cab24:	e593f0ac 	ldr	pc, [r3, #172]
  4cab28:	e5950004 	ldr	r0, [r5, #4]
  4cab2c:	e3500000 	cmp	r0, #0	; 0x0
  4cab30:	0a000036 	beq	4cac10 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x7c4>
  4cab34:	e2800028 	add	r0, r0, #40	; 0x28
  4cab38:	e3a01000 	mov	r1, #0	; 0x0
  4cab3c:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  4cab40:	ebff62d6 	bl	4a36a0 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBase9setWeightEif>
  4cab44:	e5950004 	ldr	r0, [r5, #4]
  4cab48:	e3500000 	cmp	r0, #0	; 0x0
  4cab4c:	0a000025 	beq	4cabe8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x79c>
  4cab50:	e2800028 	add	r0, r0, #40	; 0x28
  4cab54:	e3a01001 	mov	r1, #1	; 0x1
  4cab58:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  4cab5c:	ebff62cf 	bl	4a36a0 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBase9setWeightEif>
  4cab60:	e5953004 	ldr	r3, [r5, #4]
  4cab64:	e3530000 	cmp	r3, #0	; 0x0
  4cab68:	0a000014 	beq	4cabc0 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x774>
  4cab6c:	e1a00003 	mov	r0, r3
  4cab70:	e1a01008 	mov	r1, r8
  4cab74:	e5933000 	ldr	r3, [r3]
  4cab78:	e1a0e00f 	mov	lr, pc
  4cab7c:	e593f02c 	ldr	pc, [r3, #44]
  4cab80:	e5875004 	str	r5, [r7, #4]
  4cab84:	e1a00005 	mov	r0, r5
  4cab88:	e5953000 	ldr	r3, [r5]
  4cab8c:	e1a0e00f 	mov	lr, pc
  4cab90:	e593f00c 	ldr	pc, [r3, #12]
  4cab94:	eafffe36 	b	4ca474 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x28>
  4cab98:	e59f02d8 	ldr	r0, [pc, #728]	; 4cae78 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa2c>
  4cab9c:	e3a010a6 	mov	r1, #166	; 0xa6
  4caba0:	e59f22d4 	ldr	r2, [pc, #724]	; 4cae7c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa30>
  4caba4:	e59f32d4 	ldr	r3, [pc, #724]	; 4cae80 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa34>
  4caba8:	e08f0000 	add	r0, pc, r0
  4cabac:	e08f2002 	add	r2, pc, r2
  4cabb0:	e08f3003 	add	r3, pc, r3
  4cabb4:	ebfa99f1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cabb8:	e595902c 	ldr	r9, [r5, #44]
  4cabbc:	eafffe8b 	b	4ca5f0 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x1a4>
  4cabc0:	e59f02bc 	ldr	r0, [pc, #700]	; 4cae84 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa38>
  4cabc4:	e3a010a6 	mov	r1, #166	; 0xa6
  4cabc8:	e59f22b8 	ldr	r2, [pc, #696]	; 4cae88 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa3c>
  4cabcc:	e59f32b8 	ldr	r3, [pc, #696]	; 4cae8c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa40>
  4cabd0:	e08f0000 	add	r0, pc, r0
  4cabd4:	e08f2002 	add	r2, pc, r2
  4cabd8:	e08f3003 	add	r3, pc, r3
  4cabdc:	ebfa99e7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cabe0:	e5953004 	ldr	r3, [r5, #4]
  4cabe4:	eaffffe0 	b	4cab6c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x720>
  4cabe8:	e59f02a0 	ldr	r0, [pc, #672]	; 4cae90 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa44>
  4cabec:	e3a010a6 	mov	r1, #166	; 0xa6
  4cabf0:	e59f229c 	ldr	r2, [pc, #668]	; 4cae94 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa48>
  4cabf4:	e59f329c 	ldr	r3, [pc, #668]	; 4cae98 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa4c>
  4cabf8:	e08f0000 	add	r0, pc, r0
  4cabfc:	e08f2002 	add	r2, pc, r2
  4cac00:	e08f3003 	add	r3, pc, r3
  4cac04:	ebfa99dd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cac08:	e5950004 	ldr	r0, [r5, #4]
  4cac0c:	eaffffcf 	b	4cab50 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x704>
  4cac10:	e59f0284 	ldr	r0, [pc, #644]	; 4cae9c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa50>
  4cac14:	e3a010a6 	mov	r1, #166	; 0xa6
  4cac18:	e59f2280 	ldr	r2, [pc, #640]	; 4caea0 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa54>
  4cac1c:	e59f3280 	ldr	r3, [pc, #640]	; 4caea4 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa58>
  4cac20:	e08f0000 	add	r0, pc, r0
  4cac24:	e08f2002 	add	r2, pc, r2
  4cac28:	e08f3003 	add	r3, pc, r3
  4cac2c:	ebfa99d3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cac30:	e5950004 	ldr	r0, [r5, #4]
  4cac34:	eaffffbe 	b	4cab34 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x6e8>
  4cac38:	e59f0268 	ldr	r0, [pc, #616]	; 4caea8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa5c>
  4cac3c:	e3a010a6 	mov	r1, #166	; 0xa6
  4cac40:	e59f2264 	ldr	r2, [pc, #612]	; 4caeac <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa60>
  4cac44:	e59f3264 	ldr	r3, [pc, #612]	; 4caeb0 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa64>
  4cac48:	e08f0000 	add	r0, pc, r0
  4cac4c:	e08f2002 	add	r2, pc, r2
  4cac50:	e08f3003 	add	r3, pc, r3
  4cac54:	ebfa99c9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cac58:	e5953004 	ldr	r3, [r5, #4]
  4cac5c:	eaffffad 	b	4cab18 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x6cc>
  4cac60:	e59f024c 	ldr	r0, [pc, #588]	; 4caeb4 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa68>
  4cac64:	e3a010a6 	mov	r1, #166	; 0xa6
  4cac68:	e59f2248 	ldr	r2, [pc, #584]	; 4caeb8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa6c>
  4cac6c:	e59f3248 	ldr	r3, [pc, #584]	; 4caebc <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa70>
  4cac70:	e08f0000 	add	r0, pc, r0
  4cac74:	e08f2002 	add	r2, pc, r2
  4cac78:	e08f3003 	add	r3, pc, r3
  4cac7c:	ebfa99bf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cac80:	e5956004 	ldr	r6, [r5, #4]
  4cac84:	eaffff8b 	b	4caab8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x66c>
  4cac88:	e59f0230 	ldr	r0, [pc, #560]	; 4caec0 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa74>
  4cac8c:	e3a010a6 	mov	r1, #166	; 0xa6
  4cac90:	e59f222c 	ldr	r2, [pc, #556]	; 4caec4 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa78>
  4cac94:	e59f322c 	ldr	r3, [pc, #556]	; 4caec8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa7c>
  4cac98:	e08f0000 	add	r0, pc, r0
  4cac9c:	e08f2002 	add	r2, pc, r2
  4caca0:	e08f3003 	add	r3, pc, r3
  4caca4:	ebfa99b5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4caca8:	e595a004 	ldr	sl, [r5, #4]
  4cacac:	eaffff68 	b	4caa54 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x608>
  4cacb0:	e59f0214 	ldr	r0, [pc, #532]	; 4caecc <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa80>
  4cacb4:	e3a010a6 	mov	r1, #166	; 0xa6
  4cacb8:	e59f2210 	ldr	r2, [pc, #528]	; 4caed0 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa84>
  4cacbc:	e59f3210 	ldr	r3, [pc, #528]	; 4caed4 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa88>
  4cacc0:	e08f0000 	add	r0, pc, r0
  4cacc4:	e08f2002 	add	r2, pc, r2
  4cacc8:	e08f3003 	add	r3, pc, r3
  4caccc:	ebfa99ab 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cacd0:	e595300c 	ldr	r3, [r5, #12]
  4cacd4:	eaffff0a 	b	4ca904 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x4b8>
  4cacd8:	e59f01f8 	ldr	r0, [pc, #504]	; 4caed8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa8c>
  4cacdc:	e3a010a6 	mov	r1, #166	; 0xa6
  4cace0:	e59f21f4 	ldr	r2, [pc, #500]	; 4caedc <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa90>
  4cace4:	e59f31f4 	ldr	r3, [pc, #500]	; 4caee0 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa94>
  4cace8:	e08f0000 	add	r0, pc, r0
  4cacec:	e08f2002 	add	r2, pc, r2
  4cacf0:	e08f3003 	add	r3, pc, r3
  4cacf4:	ebfa99a1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cacf8:	e595300c 	ldr	r3, [r5, #12]
  4cacfc:	eafffef4 	b	4ca8d4 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x488>
  4cad00:	e59f01dc 	ldr	r0, [pc, #476]	; 4caee4 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa98>
  4cad04:	e3a010a6 	mov	r1, #166	; 0xa6
  4cad08:	e59f21d8 	ldr	r2, [pc, #472]	; 4caee8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xa9c>
  4cad0c:	e59f31d8 	ldr	r3, [pc, #472]	; 4caeec <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xaa0>
  4cad10:	e08f0000 	add	r0, pc, r0
  4cad14:	e08f2002 	add	r2, pc, r2
  4cad18:	e08f3003 	add	r3, pc, r3
  4cad1c:	ebfa9997 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cad20:	e595300c 	ldr	r3, [r5, #12]
  4cad24:	eafffee3 	b	4ca8b8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x46c>
  4cad28:	e59f01c0 	ldr	r0, [pc, #448]	; 4caef0 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xaa4>
  4cad2c:	e3a010a6 	mov	r1, #166	; 0xa6
  4cad30:	e59f21bc 	ldr	r2, [pc, #444]	; 4caef4 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xaa8>
  4cad34:	e59f31bc 	ldr	r3, [pc, #444]	; 4caef8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xaac>
  4cad38:	e08f0000 	add	r0, pc, r0
  4cad3c:	e08f2002 	add	r2, pc, r2
  4cad40:	e08f3003 	add	r3, pc, r3
  4cad44:	ebfa998d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cad48:	e595600c 	ldr	r6, [r5, #12]
  4cad4c:	eafffec0 	b	4ca854 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x408>
  4cad50:	e59f01a4 	ldr	r0, [pc, #420]	; 4caefc <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xab0>
  4cad54:	e3a010a6 	mov	r1, #166	; 0xa6
  4cad58:	e59f21a0 	ldr	r2, [pc, #416]	; 4caf00 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xab4>
  4cad5c:	e59f31a0 	ldr	r3, [pc, #416]	; 4caf04 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xab8>
  4cad60:	e08f0000 	add	r0, pc, r0
  4cad64:	e08f2002 	add	r2, pc, r2
  4cad68:	e08f3003 	add	r3, pc, r3
  4cad6c:	ebfa9983 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cad70:	e595600c 	ldr	r6, [r5, #12]
  4cad74:	eafffe9d 	b	4ca7f0 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x3a4>
  4cad78:	e59f0188 	ldr	r0, [pc, #392]	; 4caf08 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xabc>
  4cad7c:	e3a010a6 	mov	r1, #166	; 0xa6
  4cad80:	e59f2184 	ldr	r2, [pc, #388]	; 4caf0c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xac0>
  4cad84:	e59f3184 	ldr	r3, [pc, #388]	; 4caf10 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xac4>
  4cad88:	e08f0000 	add	r0, pc, r0
  4cad8c:	e08f2002 	add	r2, pc, r2
  4cad90:	e08f3003 	add	r3, pc, r3
  4cad94:	ebfa9979 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cad98:	e595302c 	ldr	r3, [r5, #44]
  4cad9c:	eafffe64 	b	4ca734 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x2e8>
  4cada0:	e59f016c 	ldr	r0, [pc, #364]	; 4caf14 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xac8>
  4cada4:	e3a010a6 	mov	r1, #166	; 0xa6
  4cada8:	e59f2168 	ldr	r2, [pc, #360]	; 4caf18 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xacc>
  4cadac:	e59f3168 	ldr	r3, [pc, #360]	; 4caf1c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xad0>
  4cadb0:	e08f0000 	add	r0, pc, r0
  4cadb4:	e08f2002 	add	r2, pc, r2
  4cadb8:	e08f3003 	add	r3, pc, r3
  4cadbc:	ebfa996f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cadc0:	e595302c 	ldr	r3, [r5, #44]
  4cadc4:	eafffe4e 	b	4ca704 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x2b8>
  4cadc8:	e59f0150 	ldr	r0, [pc, #336]	; 4caf20 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xad4>
  4cadcc:	e3a010a6 	mov	r1, #166	; 0xa6
  4cadd0:	e59f214c 	ldr	r2, [pc, #332]	; 4caf24 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xad8>
  4cadd4:	e59f314c 	ldr	r3, [pc, #332]	; 4caf28 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xadc>
  4cadd8:	e08f0000 	add	r0, pc, r0
  4caddc:	e08f2002 	add	r2, pc, r2
  4cade0:	e08f3003 	add	r3, pc, r3
  4cade4:	ebfa9965 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cade8:	e595302c 	ldr	r3, [r5, #44]
  4cadec:	eafffe38 	b	4ca6d4 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x288>
  4cadf0:	e59f0134 	ldr	r0, [pc, #308]	; 4caf2c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xae0>
  4cadf4:	e3a010a6 	mov	r1, #166	; 0xa6
  4cadf8:	e59f2130 	ldr	r2, [pc, #304]	; 4caf30 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xae4>
  4cadfc:	e59f3130 	ldr	r3, [pc, #304]	; 4caf34 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xae8>
  4cae00:	e08f0000 	add	r0, pc, r0
  4cae04:	e08f2002 	add	r2, pc, r2
  4cae08:	e08f3003 	add	r3, pc, r3
  4cae0c:	ebfa995b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cae10:	e595302c 	ldr	r3, [r5, #44]
  4cae14:	eafffe27 	b	4ca6b8 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x26c>
  4cae18:	e59f0118 	ldr	r0, [pc, #280]	; 4caf38 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xaec>
  4cae1c:	e3a010a6 	mov	r1, #166	; 0xa6
  4cae20:	e59f2114 	ldr	r2, [pc, #276]	; 4caf3c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xaf0>
  4cae24:	e59f3114 	ldr	r3, [pc, #276]	; 4caf40 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0xaf4>
  4cae28:	e08f0000 	add	r0, pc, r0
  4cae2c:	e08f2002 	add	r2, pc, r2
  4cae30:	e08f3003 	add	r3, pc, r3
  4cae34:	ebfa9951 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cae38:	e595602c 	ldr	r6, [r5, #44]
  4cae3c:	eafffe04 	b	4ca654 <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet+0x208>
  4cae40:	009bb040 	.word	0x009bb040
  4cae44:	00002b58 	.word	0x00002b58
  4cae48:	00870e44 	.word	0x00870e44
  4cae4c:	000046f0 	.word	0x000046f0
  4cae50:	00000f78 	.word	0x00000f78
  4cae54:	0000474c 	.word	0x0000474c
  4cae58:	00004640 	.word	0x00004640
  4cae5c:	00001afc 	.word	0x00001afc
  4cae60:	00870de8 	.word	0x00870de8
  4cae64:	00870bcc 	.word	0x00870bcc
  4cae68:	0000428c 	.word	0x0000428c
  4cae6c:	0000363c 	.word	0x0000363c
  4cae70:	00002ac4 	.word	0x00002ac4
  4cae74:	0087098c 	.word	0x0087098c
  4cae78:	0085f1ec 	.word	0x0085f1ec
  4cae7c:	0087a3bc 	.word	0x0087a3bc
  4cae80:	0085f220 	.word	0x0085f220
  4cae84:	0085f1c4 	.word	0x0085f1c4
  4cae88:	0087a394 	.word	0x0087a394
  4cae8c:	0085f1f8 	.word	0x0085f1f8
  4cae90:	0085f19c 	.word	0x0085f19c
  4cae94:	0087a36c 	.word	0x0087a36c
  4cae98:	0085f1d0 	.word	0x0085f1d0
  4cae9c:	0085f174 	.word	0x0085f174
  4caea0:	0087a344 	.word	0x0087a344
  4caea4:	0085f1a8 	.word	0x0085f1a8
  4caea8:	0085f14c 	.word	0x0085f14c
  4caeac:	0087a31c 	.word	0x0087a31c
  4caeb0:	0085f180 	.word	0x0085f180
  4caeb4:	0085f124 	.word	0x0085f124
  4caeb8:	0087a2f4 	.word	0x0087a2f4
  4caebc:	0085f158 	.word	0x0085f158
  4caec0:	0085f0fc 	.word	0x0085f0fc
  4caec4:	0087a2cc 	.word	0x0087a2cc
  4caec8:	0085f130 	.word	0x0085f130
  4caecc:	0085f0d4 	.word	0x0085f0d4
  4caed0:	0087a1dc 	.word	0x0087a1dc
  4caed4:	0085f108 	.word	0x0085f108
  4caed8:	0085f0ac 	.word	0x0085f0ac
  4caedc:	0087a1b4 	.word	0x0087a1b4
  4caee0:	0085f0e0 	.word	0x0085f0e0
  4caee4:	0085f084 	.word	0x0085f084
  4caee8:	0087a18c 	.word	0x0087a18c
  4caeec:	0085f0b8 	.word	0x0085f0b8
  4caef0:	0085f05c 	.word	0x0085f05c
  4caef4:	0087a164 	.word	0x0087a164
  4caef8:	0085f090 	.word	0x0085f090
  4caefc:	0085f034 	.word	0x0085f034
  4caf00:	0087a13c 	.word	0x0087a13c
  4caf04:	0085f068 	.word	0x0085f068
  4caf08:	0085f00c 	.word	0x0085f00c
  4caf0c:	0087a1dc 	.word	0x0087a1dc
  4caf10:	0085f040 	.word	0x0085f040
  4caf14:	0085efe4 	.word	0x0085efe4
  4caf18:	0087a1b4 	.word	0x0087a1b4
  4caf1c:	0085f018 	.word	0x0085f018
  4caf20:	0085efbc 	.word	0x0085efbc
  4caf24:	0087a18c 	.word	0x0087a18c
  4caf28:	0085eff0 	.word	0x0085eff0
  4caf2c:	0085ef94 	.word	0x0085ef94
  4caf30:	0087a164 	.word	0x0087a164
  4caf34:	0085efc8 	.word	0x0085efc8
  4caf38:	0085ef6c 	.word	0x0085ef6c
  4caf3c:	0087a13c 	.word	0x0087a13c
  4caf40:	0085efa0 	.word	0x0085efa0
