/* _ZN6Player13setReputationEi
 * Player::setReputation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30835
 * Address: 0x004b76e0  Size: 0x24c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 30835
 * Status: analysis listing
 */

004b76e0 <_ZN6Player13setReputationEi>:
  4b76e0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b76e4:	e590367c 	ldr	r3, [r0, #1660]
  4b76e8:	e59f6228 	ldr	r6, [pc, #552]	; 4b7918 <_ZN6Player13setReputationEi+0x238>
  4b76ec:	e24dd008 	sub	sp, sp, #8	; 0x8
  4b76f0:	e3530000 	cmp	r3, #0	; 0x0
  4b76f4:	e1a05000 	mov	r5, r0
  4b76f8:	e08f6006 	add	r6, pc, r6
  4b76fc:	e1a04001 	mov	r4, r1
  4b7700:	ba000073 	blt	4b78d4 <_ZN6Player13setReputationEi+0x1f4>
  4b7704:	ebfff732 	bl	4b53d4 <_ZN6Player6decodeEv>
  4b7708:	e5854c18 	str	r4, [r5, #3096]
  4b770c:	e1a00005 	mov	r0, r5
  4b7710:	ebfff70c 	bl	4b5348 <_ZN6Player6encodeEv>
  4b7714:	ebfea5e0 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7718:	e1a01004 	mov	r1, r4
  4b771c:	ebfeae22 	bl	462fac <_ZNK12StoryManager8getLevelEi>
  4b7720:	e595467c 	ldr	r4, [r5, #1660]
  4b7724:	e1500004 	cmp	r0, r4
  4b7728:	e1a0a000 	mov	sl, r0
  4b772c:	0a000063 	beq	4b78c0 <_ZN6Player13setReputationEi+0x1e0>
  4b7730:	e0647000 	rsb	r7, r4, r0
  4b7734:	e3570000 	cmp	r7, #0	; 0x0
  4b7738:	da000060 	ble	4b78c0 <_ZN6Player13setReputationEi+0x1e0>
  4b773c:	ebfea5d6 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7740:	e2844001 	add	r4, r4, #1	; 0x1
  4b7744:	ebfeae48 	bl	46306c <_ZNK12StoryManager15getMaximumLevelEv>
  4b7748:	e1540000 	cmp	r4, r0
  4b774c:	0a000001 	beq	4b7758 <_ZN6Player13setReputationEi+0x78>
  4b7750:	e1a00005 	mov	r0, r5
  4b7754:	ebfffeff 	bl	4b7358 <_ZN6Player22triggerLvlupAnimationsEv>
  4b7758:	e3a03001 	mov	r3, #1	; 0x1
  4b775c:	e3a04000 	mov	r4, #0	; 0x0
  4b7760:	e5c53bb0 	strb	r3, [r5, #2992]
  4b7764:	ea000003 	b	4b7778 <_ZN6Player13setReputationEi+0x98>
  4b7768:	ebfea5cb 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b776c:	e1a01004 	mov	r1, r4
  4b7770:	ebfeb04a 	bl	4638a0 <_ZN12StoryManager24LockAllShopItemWithLevelEi>
  4b7774:	e2844001 	add	r4, r4, #1	; 0x1
  4b7778:	ebfea5c7 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b777c:	ebfeae3a 	bl	46306c <_ZNK12StoryManager15getMaximumLevelEv>
  4b7780:	e1540000 	cmp	r4, r0
  4b7784:	bafffff7 	blt	4b7768 <_ZN6Player13setReputationEi+0x88>
  4b7788:	ebfea5c3 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b778c:	e59f8188 	ldr	r8, [pc, #392]	; 4b791c <_ZN6Player13setReputationEi+0x23c>
  4b7790:	ebfeb193 	bl	463de4 <_ZNK12StoryManager17LockAllSafeHousesEv>
  4b7794:	e3a04000 	mov	r4, #0	; 0x0
  4b7798:	eb1de520 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  4b779c:	e595167c 	ldr	r1, [r5, #1660]
  4b77a0:	e2811002 	add	r1, r1, #2	; 0x2
  4b77a4:	e0811004 	add	r1, r1, r4
  4b77a8:	eb019de7 	bl	51ef4c <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x4090>
  4b77ac:	ebfea5ba 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b77b0:	e595167c 	ldr	r1, [r5, #1660]
  4b77b4:	e2811002 	add	r1, r1, #2	; 0x2
  4b77b8:	e0811004 	add	r1, r1, r4
  4b77bc:	ebfeb207 	bl	463fe0 <_ZN12StoryManager23TrackItemUnlockForLevelEi>
  4b77c0:	e7963008 	ldr	r3, [r6, r8]
  4b77c4:	e5930000 	ldr	r0, [r3]
  4b77c8:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  4b77cc:	eb0049c9 	bl	4c9ef8 <_ZN6Skills7LevelUpEv>
  4b77d0:	ebfea5b1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b77d4:	e1a01004 	mov	r1, r4
  4b77d8:	e3a02000 	mov	r2, #0	; 0x0
  4b77dc:	ebfeafcb 	bl	463710 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib>
  4b77e0:	ebfea5ad 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b77e4:	e1a01004 	mov	r1, r4
  4b77e8:	e2844001 	add	r4, r4, #1	; 0x1
  4b77ec:	ebfeb0a3 	bl	463a80 <_ZNK12StoryManager28UnlockAllSafeHousesWithLevelEi>
  4b77f0:	e1540007 	cmp	r4, r7
  4b77f4:	1affffe7 	bne	4b7798 <_ZN6Player13setReputationEi+0xb8>
  4b77f8:	e3069667 	movw	r9, #26215	; 0x6667
  4b77fc:	e3a04001 	mov	r4, #1	; 0x1
  4b7800:	e3469666 	movt	r9, #26214	; 0x6666
  4b7804:	ea000001 	b	4b7810 <_ZN6Player13setReputationEi+0x130>
  4b7808:	e1570004 	cmp	r7, r4
  4b780c:	ba00000f 	blt	4b7850 <_ZN6Player13setReputationEi+0x170>
  4b7810:	e595367c 	ldr	r3, [r5, #1660]
  4b7814:	e0843003 	add	r3, r4, r3
  4b7818:	e2844001 	add	r4, r4, #1	; 0x1
  4b781c:	e0c12399 	smull	r2, r1, r9, r3
  4b7820:	e1a02fc3 	asr	r2, r3, #31
  4b7824:	e06220c1 	rsb	r2, r2, r1, asr #1
  4b7828:	e0822102 	add	r2, r2, r2, lsl #2
  4b782c:	e0623003 	rsb	r3, r2, r3
  4b7830:	e3530004 	cmp	r3, #4	; 0x4
  4b7834:	1afffff3 	bne	4b7808 <_ZN6Player13setReputationEi+0x128>
  4b7838:	e7963008 	ldr	r3, [r6, r8]
  4b783c:	e5930000 	ldr	r0, [r3]
  4b7840:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  4b7844:	eb0049ab 	bl	4c9ef8 <_ZN6Skills7LevelUpEv>
  4b7848:	e1570004 	cmp	r7, r4
  4b784c:	aaffffef 	bge	4b7810 <_ZN6Player13setReputationEi+0x130>
  4b7850:	e5953000 	ldr	r3, [r5]
  4b7854:	e1a00005 	mov	r0, r5
  4b7858:	e1a0e00f 	mov	lr, pc
  4b785c:	e593f090 	ldr	pc, [r3, #144]
  4b7860:	e1a01000 	mov	r1, r0
  4b7864:	e1a00005 	mov	r0, r5
  4b7868:	eb0371de 	bl	593fe8 <_ZN9Character9setHealthEi>
  4b786c:	ebfea58a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7870:	e3a02001 	mov	r2, #1	; 0x1
  4b7874:	e1a0100a 	mov	r1, sl
  4b7878:	ebfeafa4 	bl	463710 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib>
  4b787c:	ebfea586 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7880:	e1a0100a 	mov	r1, sl
  4b7884:	ebfeb07d 	bl	463a80 <_ZNK12StoryManager28UnlockAllSafeHousesWithLevelEi>
  4b7888:	e1a00005 	mov	r0, r5
  4b788c:	eb0000ef 	bl	4b7c50 <_ZN6Player15updateFollowersEv>
  4b7890:	e1a0100a 	mov	r1, sl
  4b7894:	e3a02001 	mov	r2, #1	; 0x1
  4b7898:	e1a00005 	mov	r0, r5
  4b789c:	eb000022 	bl	4b792c <_ZN6Player8setLevelEib>
  4b78a0:	ebfea57d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b78a4:	ebfea871 	bl	461a70 <_ZNK12StoryManager11isInMissionEv>
  4b78a8:	e3500000 	cmp	r0, #0	; 0x0
  4b78ac:	0a00000f 	beq	4b78f0 <_ZN6Player13setReputationEi+0x210>
  4b78b0:	e59f3068 	ldr	r3, [pc, #104]	; 4b7920 <_ZN6Player13setReputationEi+0x240>
  4b78b4:	e595167c 	ldr	r1, [r5, #1660]
  4b78b8:	e7960003 	ldr	r0, [r6, r3]
  4b78bc:	ebfea31f 	bl	460540 <_ZN18AchievementManager21recordReputationLevelEi>
  4b78c0:	e59f305c 	ldr	r3, [pc, #92]	; 4b7924 <_ZN6Player13setReputationEi+0x244>
  4b78c4:	e7963003 	ldr	r3, [r6, r3]
  4b78c8:	e5d33000 	ldrb	r3, [r3]
  4b78cc:	e3530000 	cmp	r3, #0	; 0x0
  4b78d0:	1a000001 	bne	4b78dc <_ZN6Player13setReputationEi+0x1fc>
  4b78d4:	e28dd008 	add	sp, sp, #8	; 0x8
  4b78d8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b78dc:	e59f0044 	ldr	r0, [pc, #68]	; 4b7928 <_ZN6Player13setReputationEi+0x248>
  4b78e0:	e5951c18 	ldr	r1, [r5, #3096]
  4b78e4:	e08f0000 	add	r0, pc, r0
  4b78e8:	eb113586 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b78ec:	eafffff8 	b	4b78d4 <_ZN6Player13setReputationEi+0x1f4>
  4b78f0:	e1a0000d 	mov	r0, sp
  4b78f4:	e1a0400d 	mov	r4, sp
  4b78f8:	ebfe7f00 	bl	457500 <_ZN8SaveGameC1Ev>
  4b78fc:	ebfe92b2 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  4b7900:	e1a01000 	mov	r1, r0
  4b7904:	e1a0000d 	mov	r0, sp
  4b7908:	ebfe7f56 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  4b790c:	e1a0000d 	mov	r0, sp
  4b7910:	ebfe7f15 	bl	45756c <_ZN8SaveGameD1Ev>
  4b7914:	eaffffe5 	b	4b78b0 <_ZN6Player13setReputationEi+0x1d0>
  4b7918:	009cddac 	.word	0x009cddac
  4b791c:	00003748 	.word	0x00003748
  4b7920:	00001670 	.word	0x00001670
  4b7924:	000048ac 	.word	0x000048ac
  4b7928:	00883688 	.word	0x00883688
