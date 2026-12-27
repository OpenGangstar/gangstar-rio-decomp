/* _ZN6Player12ForceLevelUpEi
 * Player::ForceLevelUp(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23066
 * Address: 0x004b7460  Size: 0x26c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 23066
 * Status: analysis listing
 */

004b7460 <_ZN6Player12ForceLevelUpEi>:
  4b7460:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b7464:	e2516000 	subs	r6, r1, #0	; 0x0
  4b7468:	e59f7250 	ldr	r7, [pc, #592]	; 4b76c0 <_ZN6Player12ForceLevelUpEi+0x260>
  4b746c:	e24dd008 	sub	sp, sp, #8	; 0x8
  4b7470:	e1a05000 	mov	r5, r0
  4b7474:	e08f7007 	add	r7, pc, r7
  4b7478:	da000074 	ble	4b7650 <_ZN6Player12ForceLevelUpEi+0x1f0>
  4b747c:	e590467c 	ldr	r4, [r0, #1660]
  4b7480:	ebfea685 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7484:	ebfeaef8 	bl	46306c <_ZNK12StoryManager15getMaximumLevelEv>
  4b7488:	e0864004 	add	r4, r6, r4
  4b748c:	e1540000 	cmp	r4, r0
  4b7490:	ca000070 	bgt	4b7658 <_ZN6Player12ForceLevelUpEi+0x1f8>
  4b7494:	e595467c 	ldr	r4, [r5, #1660]
  4b7498:	ebfea67f 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b749c:	ebfeaef2 	bl	46306c <_ZNK12StoryManager15getMaximumLevelEv>
  4b74a0:	e2844001 	add	r4, r4, #1	; 0x1
  4b74a4:	e1540000 	cmp	r4, r0
  4b74a8:	0a000001 	beq	4b74b4 <_ZN6Player12ForceLevelUpEi+0x54>
  4b74ac:	e1a00005 	mov	r0, r5
  4b74b0:	ebffffa8 	bl	4b7358 <_ZN6Player22triggerLvlupAnimationsEv>
  4b74b4:	e3a03001 	mov	r3, #1	; 0x1
  4b74b8:	e5c53bb0 	strb	r3, [r5, #2992]
  4b74bc:	ebfea676 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b74c0:	e595167c 	ldr	r1, [r5, #1660]
  4b74c4:	e0861001 	add	r1, r6, r1
  4b74c8:	ebfeaecd 	bl	463004 <_ZNK12StoryManager13getReputationEi>
  4b74cc:	e1a0a000 	mov	sl, r0
  4b74d0:	ebfea671 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b74d4:	ebfeb151 	bl	463a20 <_ZN12StoryManager15LockAllShopItemEv>
  4b74d8:	ebfea66f 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b74dc:	ebfeb240 	bl	463de4 <_ZNK12StoryManager17LockAllSafeHousesEv>
  4b74e0:	e3560000 	cmp	r6, #0	; 0x0
  4b74e4:	da000073 	ble	4b76b8 <_ZN6Player12ForceLevelUpEi+0x258>
  4b74e8:	e59f81d4 	ldr	r8, [pc, #468]	; 4b76c4 <_ZN6Player12ForceLevelUpEi+0x264>
  4b74ec:	e3a04000 	mov	r4, #0	; 0x0
  4b74f0:	eb1de5ca 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  4b74f4:	e595167c 	ldr	r1, [r5, #1660]
  4b74f8:	e2811002 	add	r1, r1, #2	; 0x2
  4b74fc:	e0811004 	add	r1, r1, r4
  4b7500:	e2844001 	add	r4, r4, #1	; 0x1
  4b7504:	eb019e90 	bl	51ef4c <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x4090>
  4b7508:	e7973008 	ldr	r3, [r7, r8]
  4b750c:	e5930000 	ldr	r0, [r3]
  4b7510:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  4b7514:	eb004a77 	bl	4c9ef8 <_ZN6Skills7LevelUpEv>
  4b7518:	e1540006 	cmp	r4, r6
  4b751c:	1afffff3 	bne	4b74f0 <_ZN6Player12ForceLevelUpEi+0x90>
  4b7520:	e595367c 	ldr	r3, [r5, #1660]
  4b7524:	e1760003 	cmn	r6, r3
  4b7528:	4a00000c 	bmi	4b7560 <_ZN6Player12ForceLevelUpEi+0x100>
  4b752c:	e3a04000 	mov	r4, #0	; 0x0
  4b7530:	ebfea659 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7534:	e1a01004 	mov	r1, r4
  4b7538:	e3a02001 	mov	r2, #1	; 0x1
  4b753c:	ebfeb073 	bl	463710 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib>
  4b7540:	ebfea655 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7544:	e1a01004 	mov	r1, r4
  4b7548:	ebfeb14c 	bl	463a80 <_ZNK12StoryManager28UnlockAllSafeHousesWithLevelEi>
  4b754c:	e595367c 	ldr	r3, [r5, #1660]
  4b7550:	e2844001 	add	r4, r4, #1	; 0x1
  4b7554:	e0863003 	add	r3, r6, r3
  4b7558:	e1530004 	cmp	r3, r4
  4b755c:	aafffff3 	bge	4b7530 <_ZN6Player12ForceLevelUpEi+0xd0>
  4b7560:	ebfea64d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7564:	e595167c 	ldr	r1, [r5, #1660]
  4b7568:	e0861001 	add	r1, r6, r1
  4b756c:	ebfeb29b 	bl	463fe0 <_ZN12StoryManager23TrackItemUnlockForLevelEi>
  4b7570:	e3560000 	cmp	r6, #0	; 0x0
  4b7574:	da000015 	ble	4b75d0 <_ZN6Player12ForceLevelUpEi+0x170>
  4b7578:	e3069667 	movw	r9, #26215	; 0x6667
  4b757c:	e3a04001 	mov	r4, #1	; 0x1
  4b7580:	e3469666 	movt	r9, #26214	; 0x6666
  4b7584:	ea000001 	b	4b7590 <_ZN6Player12ForceLevelUpEi+0x130>
  4b7588:	e1560004 	cmp	r6, r4
  4b758c:	ba00000f 	blt	4b75d0 <_ZN6Player12ForceLevelUpEi+0x170>
  4b7590:	e595367c 	ldr	r3, [r5, #1660]
  4b7594:	e0843003 	add	r3, r4, r3
  4b7598:	e2844001 	add	r4, r4, #1	; 0x1
  4b759c:	e0c12399 	smull	r2, r1, r9, r3
  4b75a0:	e1a02fc3 	asr	r2, r3, #31
  4b75a4:	e06220c1 	rsb	r2, r2, r1, asr #1
  4b75a8:	e0822102 	add	r2, r2, r2, lsl #2
  4b75ac:	e0623003 	rsb	r3, r2, r3
  4b75b0:	e3530004 	cmp	r3, #4	; 0x4
  4b75b4:	1afffff3 	bne	4b7588 <_ZN6Player12ForceLevelUpEi+0x128>
  4b75b8:	e7973008 	ldr	r3, [r7, r8]
  4b75bc:	e5930000 	ldr	r0, [r3]
  4b75c0:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  4b75c4:	eb004a4b 	bl	4c9ef8 <_ZN6Skills7LevelUpEv>
  4b75c8:	e1560004 	cmp	r6, r4
  4b75cc:	aaffffef 	bge	4b7590 <_ZN6Player12ForceLevelUpEi+0x130>
  4b75d0:	e7973008 	ldr	r3, [r7, r8]
  4b75d4:	e5934000 	ldr	r4, [r3]
  4b75d8:	e1a00004 	mov	r0, r4
  4b75dc:	e5943000 	ldr	r3, [r4]
  4b75e0:	e1a0e00f 	mov	lr, pc
  4b75e4:	e593f090 	ldr	pc, [r3, #144]
  4b75e8:	e1a01000 	mov	r1, r0
  4b75ec:	e1a00004 	mov	r0, r4
  4b75f0:	eb03727c 	bl	593fe8 <_ZN9Character9setHealthEi>
  4b75f4:	ebfea628 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b75f8:	e1a0100a 	mov	r1, sl
  4b75fc:	ebfeae6a 	bl	462fac <_ZNK12StoryManager8getLevelEi>
  4b7600:	e1a04000 	mov	r4, r0
  4b7604:	e1a00005 	mov	r0, r5
  4b7608:	ebfff771 	bl	4b53d4 <_ZN6Player6decodeEv>
  4b760c:	e1a00005 	mov	r0, r5
  4b7610:	e585ac18 	str	sl, [r5, #3096]
  4b7614:	ebfff74b 	bl	4b5348 <_ZN6Player6encodeEv>
  4b7618:	e1a01004 	mov	r1, r4
  4b761c:	e3a02001 	mov	r2, #1	; 0x1
  4b7620:	e1a00005 	mov	r0, r5
  4b7624:	eb0000c0 	bl	4b792c <_ZN6Player8setLevelEib>
  4b7628:	e1a00005 	mov	r0, r5
  4b762c:	eb000187 	bl	4b7c50 <_ZN6Player15updateFollowersEv>
  4b7630:	ebfea619 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7634:	ebfea90d 	bl	461a70 <_ZNK12StoryManager11isInMissionEv>
  4b7638:	e3500000 	cmp	r0, #0	; 0x0
  4b763c:	0a00000f 	beq	4b7680 <_ZN6Player12ForceLevelUpEi+0x220>
  4b7640:	e59f3080 	ldr	r3, [pc, #128]	; 4b76c8 <_ZN6Player12ForceLevelUpEi+0x268>
  4b7644:	e595167c 	ldr	r1, [r5, #1660]
  4b7648:	e7970003 	ldr	r0, [r7, r3]
  4b764c:	ebfea3bb 	bl	460540 <_ZN18AchievementManager21recordReputationLevelEi>
  4b7650:	e28dd008 	add	sp, sp, #8	; 0x8
  4b7654:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b7658:	ebfea60f 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b765c:	ebfeae82 	bl	46306c <_ZNK12StoryManager15getMaximumLevelEv>
  4b7660:	e595467c 	ldr	r4, [r5, #1660]
  4b7664:	e2844001 	add	r4, r4, #1	; 0x1
  4b7668:	e1a06000 	mov	r6, r0
  4b766c:	ebfea60a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7670:	ebfeae7d 	bl	46306c <_ZNK12StoryManager15getMaximumLevelEv>
  4b7674:	e1540000 	cmp	r4, r0
  4b7678:	1affff8b 	bne	4b74ac <_ZN6Player12ForceLevelUpEi+0x4c>
  4b767c:	eaffff8c 	b	4b74b4 <_ZN6Player12ForceLevelUpEi+0x54>
  4b7680:	e1a0000d 	mov	r0, sp
  4b7684:	e1a0400d 	mov	r4, sp
  4b7688:	ebfe7f9c 	bl	457500 <_ZN8SaveGameC1Ev>
  4b768c:	ebfe934e 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  4b7690:	e1a01000 	mov	r1, r0
  4b7694:	e1a0000d 	mov	r0, sp
  4b7698:	ebfe7ff2 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  4b769c:	e1a0000d 	mov	r0, sp
  4b76a0:	ebfe7fb1 	bl	45756c <_ZN8SaveGameD1Ev>
  4b76a4:	e59f301c 	ldr	r3, [pc, #28]	; 4b76c8 <_ZN6Player12ForceLevelUpEi+0x268>
  4b76a8:	e595167c 	ldr	r1, [r5, #1660]
  4b76ac:	e7970003 	ldr	r0, [r7, r3]
  4b76b0:	ebfea3a2 	bl	460540 <_ZN18AchievementManager21recordReputationLevelEi>
  4b76b4:	eaffffe5 	b	4b7650 <_ZN6Player12ForceLevelUpEi+0x1f0>
  4b76b8:	e59f8004 	ldr	r8, [pc, #4]	; 4b76c4 <_ZN6Player12ForceLevelUpEi+0x264>
  4b76bc:	eaffff97 	b	4b7520 <_ZN6Player12ForceLevelUpEi+0xc0>
  4b76c0:	009ce030 	.word	0x009ce030
  4b76c4:	00003748 	.word	0x00003748
  4b76c8:	00001670 	.word	0x00001670
