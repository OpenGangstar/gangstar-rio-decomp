/* _ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onMeleeHitAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30213
 * Address: 0x0057c450  Size: 0x4d4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30213
 * Status: analysis listing
 */

0057c450 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE>:
  57c450:	e24dd010 	sub	sp, sp, #16	; 0x10
  57c454:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  57c458:	e24dd00c 	sub	sp, sp, #12	; 0xc
  57c45c:	e28dc02c 	add	ip, sp, #44	; 0x2c
  57c460:	e1a04000 	mov	r4, r0
  57c464:	e59f5490 	ldr	r5, [pc, #1168]	; 57c8fc <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4ac>
  57c468:	e88c000e 	stm	ip, {r1, r2, r3}
  57c46c:	ebffba24 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57c470:	e08f5005 	add	r5, pc, r5
  57c474:	e3500000 	cmp	r0, #0	; 0x0
  57c478:	0a000004 	beq	57c490 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x40>
  57c47c:	e59f347c 	ldr	r3, [pc, #1148]	; 57c900 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4b0>
  57c480:	e7956003 	ldr	r6, [r5, r3]
  57c484:	e5d63000 	ldrb	r3, [r6]
  57c488:	e3530000 	cmp	r3, #0	; 0x0
  57c48c:	1a00007d 	bne	57c688 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x238>
  57c490:	e59435f0 	ldr	r3, [r4, #1520]
  57c494:	e3530000 	cmp	r3, #0	; 0x0
  57c498:	1a00000f 	bne	57c4dc <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x8c>
  57c49c:	e59f2460 	ldr	r2, [pc, #1120]	; 57c904 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4b4>
  57c4a0:	e3073abc 	movw	r3, #31420	; 0x7abc
  57c4a4:	e3403001 	movt	r3, #1	; 0x1
  57c4a8:	e7952002 	ldr	r2, [r5, r2]
  57c4ac:	e5922000 	ldr	r2, [r2]
  57c4b0:	e7923003 	ldr	r3, [r2, r3]
  57c4b4:	e593301c 	ldr	r3, [r3, #28]
  57c4b8:	e1a00003 	mov	r0, r3
  57c4bc:	e5933000 	ldr	r3, [r3]
  57c4c0:	e1a0e00f 	mov	lr, pc
  57c4c4:	e593f010 	ldr	pc, [r3, #16]
  57c4c8:	e59439c4 	ldr	r3, [r4, #2500]
  57c4cc:	e0633000 	rsb	r3, r3, r0
  57c4d0:	e3530f4b 	cmp	r3, #300	; 0x12c
  57c4d4:	33a08001 	movcc	r8, #1	; 0x1
  57c4d8:	3a00003b 	bcc	57c5cc <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x17c>
  57c4dc:	e1a00004 	mov	r0, r4
  57c4e0:	ebffa87b 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  57c4e4:	e5943000 	ldr	r3, [r4]
  57c4e8:	e1a00004 	mov	r0, r4
  57c4ec:	e1a0e00f 	mov	lr, pc
  57c4f0:	e593f164 	ldr	pc, [r3, #356]
  57c4f4:	e2506000 	subs	r6, r0, #0	; 0x0
  57c4f8:	0a000002 	beq	57c508 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0xb8>
  57c4fc:	e5963050 	ldr	r3, [r6, #80]
  57c500:	e3530050 	cmp	r3, #80	; 0x50
  57c504:	0a0000a4 	beq	57c79c <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x34c>
  57c508:	e5943960 	ldr	r3, [r4, #2400]
  57c50c:	e3530000 	cmp	r3, #0	; 0x0
  57c510:	0a00003a 	beq	57c600 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x1b0>
  57c514:	e593204c 	ldr	r2, [r3, #76]
  57c518:	e3a06002 	mov	r6, #2	; 0x2
  57c51c:	e3a07000 	mov	r7, #0	; 0x0
  57c520:	e1c281d8 	ldrd	r8, [r2, #24]
  57c524:	e0080006 	and	r0, r8, r6
  57c528:	e0091007 	and	r1, r9, r7
  57c52c:	e1901001 	orrs	r1, r0, r1
  57c530:	0a00002a 	beq	57c5e0 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x190>
  57c534:	e5d3277c 	ldrb	r2, [r3, #1916]
  57c538:	e3520000 	cmp	r2, #0	; 0x0
  57c53c:	0a00008c 	beq	57c774 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x324>
  57c540:	e3a07000 	mov	r7, #0	; 0x0
  57c544:	e5c475ec 	strb	r7, [r4, #1516]
  57c548:	ebfc9d43 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57c54c:	e2846070 	add	r6, r4, #112	; 0x70
  57c550:	e594c5f4 	ldr	ip, [r4, #1524]
  57c554:	e3a02077 	mov	r2, #119	; 0x77
  57c558:	e1a03006 	mov	r3, r6
  57c55c:	e1a01006 	mov	r1, r6
  57c560:	e28cc081 	add	ip, ip, #129	; 0x81
  57c564:	e58dc000 	str	ip, [sp]
  57c568:	eb01a568 	bl	5e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  57c56c:	ebfc9d3a 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57c570:	e1a01006 	mov	r1, r6
  57c574:	e3a02077 	mov	r2, #119	; 0x77
  57c578:	eb01aa35 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57c57c:	e1500007 	cmp	r0, r7
  57c580:	da0000ab 	ble	57c834 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x3e4>
  57c584:	e59fc37c 	ldr	ip, [pc, #892]	; 57c908 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4b8>
  57c588:	e3a01077 	mov	r1, #119	; 0x77
  57c58c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57c590:	e1a00004 	mov	r0, r4
  57c594:	e3a03001 	mov	r3, #1	; 0x1
  57c598:	e58d7004 	str	r7, [sp, #4]
  57c59c:	e795c00c 	ldr	ip, [r5, ip]
  57c5a0:	e58dc000 	str	ip, [sp]
  57c5a4:	ebffeb35 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57c5a8:	e1a02007 	mov	r2, r7
  57c5ac:	e3a01077 	mov	r1, #119	; 0x77
  57c5b0:	e1a08000 	mov	r8, r0
  57c5b4:	e1a00004 	mov	r0, r4
  57c5b8:	ebffa840 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  57c5bc:	e1a00004 	mov	r0, r4
  57c5c0:	ebffb9cf 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57c5c4:	e3500000 	cmp	r0, #0	; 0x0
  57c5c8:	1a0000a6 	bne	57c868 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x418>
  57c5cc:	e1a00008 	mov	r0, r8
  57c5d0:	e28dd00c 	add	sp, sp, #12	; 0xc
  57c5d4:	e8bd43f0 	pop	{r4, r5, r6, r7, r8, r9, lr}
  57c5d8:	e28dd010 	add	sp, sp, #16	; 0x10
  57c5dc:	e12fff1e 	bx	lr
  57c5e0:	e593c000 	ldr	ip, [r3]
  57c5e4:	e1a00003 	mov	r0, r3
  57c5e8:	e3a0200e 	mov	r2, #14	; 0xe
  57c5ec:	e3e03000 	mvn	r3, #0	; 0x0
  57c5f0:	e58d3000 	str	r3, [sp]
  57c5f4:	e1a03001 	mov	r3, r1
  57c5f8:	e1a0e00f 	mov	lr, pc
  57c5fc:	e59cf0d0 	ldr	pc, [ip, #208]
  57c600:	e59435f0 	ldr	r3, [r4, #1520]
  57c604:	e3530000 	cmp	r3, #0	; 0x0
  57c608:	da00002c 	ble	57c6c0 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x270>
  57c60c:	e5d425ec 	ldrb	r2, [r4, #1516]
  57c610:	e3520000 	cmp	r2, #0	; 0x0
  57c614:	0a000029 	beq	57c6c0 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x270>
  57c618:	e59425f4 	ldr	r2, [r4, #1524]
  57c61c:	e2822001 	add	r2, r2, #1	; 0x1
  57c620:	e58425f4 	str	r2, [r4, #1524]
  57c624:	e3520002 	cmp	r2, #2	; 0x2
  57c628:	d3a08000 	movle	r8, #0	; 0x0
  57c62c:	ca00005e 	bgt	57c7ac <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x35c>
  57c630:	e59f22cc 	ldr	r2, [pc, #716]	; 57c904 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4b4>
  57c634:	e2433001 	sub	r3, r3, #1	; 0x1
  57c638:	e58435f0 	str	r3, [r4, #1520]
  57c63c:	e3073abc 	movw	r3, #31420	; 0x7abc
  57c640:	e3403001 	movt	r3, #1	; 0x1
  57c644:	e7952002 	ldr	r2, [r5, r2]
  57c648:	e5922000 	ldr	r2, [r2]
  57c64c:	e7923003 	ldr	r3, [r2, r3]
  57c650:	e593301c 	ldr	r3, [r3, #28]
  57c654:	e1a00003 	mov	r0, r3
  57c658:	e5933000 	ldr	r3, [r3]
  57c65c:	e1a0e00f 	mov	lr, pc
  57c660:	e593f010 	ldr	pc, [r3, #16]
  57c664:	e58409c4 	str	r0, [r4, #2500]
  57c668:	e1a00004 	mov	r0, r4
  57c66c:	ebffb9a4 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57c670:	e3500000 	cmp	r0, #0	; 0x0
  57c674:	159f3290 	ldrne	r3, [pc, #656]	; 57c90c <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4bc>
  57c678:	17953003 	ldrne	r3, [r5, r3]
  57c67c:	15d33000 	ldrbne	r3, [r3]
  57c680:	15c438e0 	strbne	r3, [r4, #2272]
  57c684:	eaffffd0 	b	57c5cc <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x17c>
  57c688:	e5943000 	ldr	r3, [r4]
  57c68c:	e1a00004 	mov	r0, r4
  57c690:	e5937120 	ldr	r7, [r3, #288]
  57c694:	e1a0e00f 	mov	lr, pc
  57c698:	e593f164 	ldr	pc, [r3, #356]
  57c69c:	ebfb359e 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  57c6a0:	e1a01000 	mov	r1, r0
  57c6a4:	e1a00004 	mov	r0, r4
  57c6a8:	e12fff37 	blx	r7
  57c6ac:	e1a00004 	mov	r0, r4
  57c6b0:	ebfff6d9 	bl	57a21c <_ZN9Character11leaveCombatEv>
  57c6b4:	e3a03000 	mov	r3, #0	; 0x0
  57c6b8:	e5c63000 	strb	r3, [r6]
  57c6bc:	eaffff73 	b	57c490 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x40>
  57c6c0:	e594c5f4 	ldr	ip, [r4, #1524]
  57c6c4:	e35c0000 	cmp	ip, #0	; 0x0
  57c6c8:	ba00004c 	blt	57c800 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x3b0>
  57c6cc:	e59f723c 	ldr	r7, [pc, #572]	; 57c910 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4c0>
  57c6d0:	e3a03000 	mov	r3, #0	; 0x0
  57c6d4:	e5c435ec 	strb	r3, [r4, #1516]
  57c6d8:	e7956007 	ldr	r6, [r5, r7]
  57c6dc:	e5960000 	ldr	r0, [r6]
  57c6e0:	e1500003 	cmp	r0, r3
  57c6e4:	0a000069 	beq	57c890 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x440>
  57c6e8:	e2846070 	add	r6, r4, #112	; 0x70
  57c6ec:	e3a02077 	mov	r2, #119	; 0x77
  57c6f0:	e1a01006 	mov	r1, r6
  57c6f4:	e1a03006 	mov	r3, r6
  57c6f8:	e28cc081 	add	ip, ip, #129	; 0x81
  57c6fc:	e58dc000 	str	ip, [sp]
  57c700:	eb01a502 	bl	5e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  57c704:	e7957007 	ldr	r7, [r5, r7]
  57c708:	e5970000 	ldr	r0, [r7]
  57c70c:	e3500000 	cmp	r0, #0	; 0x0
  57c710:	0a00006c 	beq	57c8c8 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x478>
  57c714:	e1a01006 	mov	r1, r6
  57c718:	e3a02077 	mov	r2, #119	; 0x77
  57c71c:	eb01a9cc 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57c720:	e3500000 	cmp	r0, #0	; 0x0
  57c724:	d3e03000 	mvnle	r3, #0	; 0x0
  57c728:	d3a08000 	movle	r8, #0	; 0x0
  57c72c:	d58435f4 	strle	r3, [r4, #1524]
  57c730:	daffffcc 	ble	57c668 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x218>
  57c734:	e59fc1cc 	ldr	ip, [pc, #460]	; 57c908 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4b8>
  57c738:	e1a00004 	mov	r0, r4
  57c73c:	e3a01077 	mov	r1, #119	; 0x77
  57c740:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57c744:	e3a03001 	mov	r3, #1	; 0x1
  57c748:	e3a06000 	mov	r6, #0	; 0x0
  57c74c:	e795c00c 	ldr	ip, [r5, ip]
  57c750:	e58d6004 	str	r6, [sp, #4]
  57c754:	e58dc000 	str	ip, [sp]
  57c758:	ebffeac8 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57c75c:	e1a02006 	mov	r2, r6
  57c760:	e3a01077 	mov	r1, #119	; 0x77
  57c764:	e1a08000 	mov	r8, r0
  57c768:	e1a00004 	mov	r0, r4
  57c76c:	ebffa7d3 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  57c770:	eaffffbc 	b	57c668 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x218>
  57c774:	e5d3277d 	ldrb	r2, [r3, #1917]
  57c778:	e3520000 	cmp	r2, #0	; 0x0
  57c77c:	1affff6f 	bne	57c540 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0xf0>
  57c780:	e1a00003 	mov	r0, r3
  57c784:	e5933000 	ldr	r3, [r3]
  57c788:	e1a0e00f 	mov	lr, pc
  57c78c:	e593f094 	ldr	pc, [r3, #148]
  57c790:	e3500000 	cmp	r0, #0	; 0x0
  57c794:	caffff99 	bgt	57c600 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x1b0>
  57c798:	eaffff68 	b	57c540 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0xf0>
  57c79c:	ebfb396f 	bl	44ad60 <_ZN6Weapon26stopChainsawSmokeParticlesEv>
  57c7a0:	e1a00006 	mov	r0, r6
  57c7a4:	ebfb38da 	bl	44ab14 <_ZN6Weapon26stopChainsawBloodParticlesEv>
  57c7a8:	eaffff56 	b	57c508 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0xb8>
  57c7ac:	e3a03000 	mov	r3, #0	; 0x0
  57c7b0:	e1a00004 	mov	r0, r4
  57c7b4:	e5c435ec 	strb	r3, [r4, #1516]
  57c7b8:	ebffb951 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57c7bc:	e3500000 	cmp	r0, #0	; 0x0
  57c7c0:	1a00002d 	bne	57c87c <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x42c>
  57c7c4:	e3e03000 	mvn	r3, #0	; 0x0
  57c7c8:	e58435f4 	str	r3, [r4, #1524]
  57c7cc:	e59f3140 	ldr	r3, [pc, #320]	; 57c914 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4c4>
  57c7d0:	e1a00004 	mov	r0, r4
  57c7d4:	e3a0108e 	mov	r1, #142	; 0x8e
  57c7d8:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57c7dc:	e3a0e000 	mov	lr, #0	; 0x0
  57c7e0:	e58de004 	str	lr, [sp, #4]
  57c7e4:	e795c003 	ldr	ip, [r5, r3]
  57c7e8:	e3a0307d 	mov	r3, #125	; 0x7d
  57c7ec:	e58dc000 	str	ip, [sp]
  57c7f0:	ebffeaa2 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57c7f4:	e59435f0 	ldr	r3, [r4, #1520]
  57c7f8:	e1a08000 	mov	r8, r0
  57c7fc:	eaffff8b 	b	57c630 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x1e0>
  57c800:	e59f310c 	ldr	r3, [pc, #268]	; 57c914 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4c4>
  57c804:	e3a0c000 	mov	ip, #0	; 0x0
  57c808:	e1a00004 	mov	r0, r4
  57c80c:	e5c4c5ec 	strb	ip, [r4, #1516]
  57c810:	e3a0108e 	mov	r1, #142	; 0x8e
  57c814:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57c818:	e795e003 	ldr	lr, [r5, r3]
  57c81c:	e3a0307d 	mov	r3, #125	; 0x7d
  57c820:	e58dc004 	str	ip, [sp, #4]
  57c824:	e58de000 	str	lr, [sp]
  57c828:	ebffea94 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57c82c:	e1a08000 	mov	r8, r0
  57c830:	eaffff8c 	b	57c668 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x218>
  57c834:	e59fc0d8 	ldr	ip, [pc, #216]	; 57c914 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4c4>
  57c838:	e3a0307d 	mov	r3, #125	; 0x7d
  57c83c:	e1a00004 	mov	r0, r4
  57c840:	e3a0108e 	mov	r1, #142	; 0x8e
  57c844:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57c848:	e58d7004 	str	r7, [sp, #4]
  57c84c:	e795c00c 	ldr	ip, [r5, ip]
  57c850:	e58dc000 	str	ip, [sp]
  57c854:	ebffea89 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57c858:	e3e03000 	mvn	r3, #0	; 0x0
  57c85c:	e58435f4 	str	r3, [r4, #1524]
  57c860:	e1a08000 	mov	r8, r0
  57c864:	eaffff54 	b	57c5bc <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x16c>
  57c868:	e59f30a8 	ldr	r3, [pc, #168]	; 57c918 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4c8>
  57c86c:	e7953003 	ldr	r3, [r5, r3]
  57c870:	e5930000 	ldr	r0, [r3]
  57c874:	ebfcf28b 	bl	4b92a8 <_ZN6Player14resetMeleeZoomEv>
  57c878:	eaffff53 	b	57c5cc <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x17c>
  57c87c:	e59f3094 	ldr	r3, [pc, #148]	; 57c918 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4c8>
  57c880:	e7953003 	ldr	r3, [r5, r3]
  57c884:	e5930000 	ldr	r0, [r3]
  57c888:	ebfcf286 	bl	4b92a8 <_ZN6Player14resetMeleeZoomEv>
  57c88c:	eaffffcc 	b	57c7c4 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x374>
  57c890:	e59f1084 	ldr	r1, [pc, #132]	; 57c91c <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4cc>
  57c894:	e3a020c0 	mov	r2, #192	; 0xc0
  57c898:	e3a03001 	mov	r3, #1	; 0x1
  57c89c:	e3a0004c 	mov	r0, #76	; 0x4c
  57c8a0:	e08f1001 	add	r1, pc, r1
  57c8a4:	ebf83e80 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57c8a8:	e1a08000 	mov	r8, r0
  57c8ac:	eb01a401 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57c8b0:	e1a00008 	mov	r0, r8
  57c8b4:	e5868000 	str	r8, [r6]
  57c8b8:	eb01a44f 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57c8bc:	e5960000 	ldr	r0, [r6]
  57c8c0:	e594c5f4 	ldr	ip, [r4, #1524]
  57c8c4:	eaffff87 	b	57c6e8 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x298>
  57c8c8:	e59f1050 	ldr	r1, [pc, #80]	; 57c920 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4d0>
  57c8cc:	e3a020c0 	mov	r2, #192	; 0xc0
  57c8d0:	e3a03001 	mov	r3, #1	; 0x1
  57c8d4:	e3a0004c 	mov	r0, #76	; 0x4c
  57c8d8:	e08f1001 	add	r1, pc, r1
  57c8dc:	ebf83e72 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57c8e0:	e1a08000 	mov	r8, r0
  57c8e4:	eb01a3f3 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57c8e8:	e1a00008 	mov	r0, r8
  57c8ec:	e5878000 	str	r8, [r7]
  57c8f0:	eb01a441 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57c8f4:	e5970000 	ldr	r0, [r7]
  57c8f8:	eaffff85 	b	57c714 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x2c4>
  57c8fc:	00909034 	.word	0x00909034
  57c900:	00003768 	.word	0x00003768
  57c904:	000047e0 	.word	0x000047e0
  57c908:	0000098c 	.word	0x0000098c
  57c90c:	00000edc 	.word	0x00000edc
  57c910:	00004638 	.word	0x00004638
  57c914:	00002340 	.word	0x00002340
  57c918:	00003748 	.word	0x00003748
  57c91c:	007ba158 	.word	0x007ba158
  57c920:	007ba120 	.word	0x007ba120
