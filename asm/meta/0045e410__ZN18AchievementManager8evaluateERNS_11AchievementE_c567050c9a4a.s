/* _ZN18AchievementManager8evaluateERNS_11AchievementE
 * AchievementManager::evaluate(AchievementManager::Achievement&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20870
 * Address: 0x0045e410  Size: 0x2bc
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20870
 * Status: analysis listing
 */

0045e410 <_ZN18AchievementManager8evaluateERNS_11AchievementE>:
  45e410:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  45e414:	e5913008 	ldr	r3, [r1, #8]
  45e418:	e591200c 	ldr	r2, [r1, #12]
  45e41c:	e1a08001 	mov	r8, r1
  45e420:	e59f5288 	ldr	r5, [pc, #648]	; 45e6b0 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x2a0>
  45e424:	e1a07000 	mov	r7, r0
  45e428:	e0632002 	rsb	r2, r3, r2
  45e42c:	e1b02122 	lsrs	r2, r2, #2
  45e430:	e08f5005 	add	r5, pc, r5
  45e434:	03a04001 	moveq	r4, #1	; 0x1
  45e438:	0a000018 	beq	45e4a0 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x90>
  45e43c:	e59f1270 	ldr	r1, [pc, #624]	; 45e6b4 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x2a4>
  45e440:	e3a02000 	mov	r2, #0	; 0x0
  45e444:	e1a06002 	mov	r6, r2
  45e448:	e3a04001 	mov	r4, #1	; 0x1
  45e44c:	e795a001 	ldr	sl, [r5, r1]
  45e450:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  45e454:	e1a00007 	mov	r0, r7
  45e458:	e59a1000 	ldr	r1, [sl]
  45e45c:	e2866001 	add	r6, r6, #1	; 0x1
  45e460:	e1a02283 	lsl	r2, r3, #5
  45e464:	e0423103 	sub	r3, r2, r3, lsl #2
  45e468:	e0811003 	add	r1, r1, r3
  45e46c:	eb000096 	bl	45e6cc <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE>
  45e470:	e5983008 	ldr	r3, [r8, #8]
  45e474:	e598100c 	ldr	r1, [r8, #12]
  45e478:	e1a02006 	mov	r2, r6
  45e47c:	e0631001 	rsb	r1, r3, r1
  45e480:	e3500000 	cmp	r0, #0	; 0x0
  45e484:	03a04000 	moveq	r4, #0	; 0x0
  45e488:	e1560141 	cmp	r6, r1, asr #2
  45e48c:	3affffef 	bcc	45e450 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x40>
  45e490:	e3540000 	cmp	r4, #0	; 0x0
  45e494:	1a000001 	bne	45e4a0 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x90>
  45e498:	e1a00004 	mov	r0, r4
  45e49c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  45e4a0:	e59f2210 	ldr	r2, [pc, #528]	; 45e6b8 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x2a8>
  45e4a4:	e3073aec 	movw	r3, #31468	; 0x7aec
  45e4a8:	e3403001 	movt	r3, #1	; 0x1
  45e4ac:	e7952002 	ldr	r2, [r5, r2]
  45e4b0:	e5922000 	ldr	r2, [r2]
  45e4b4:	e792a003 	ldr	sl, [r2, r3]
  45e4b8:	ebfcc9d8 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  45e4bc:	e5983008 	ldr	r3, [r8, #8]
  45e4c0:	e5986024 	ldr	r6, [r8, #36]
  45e4c4:	e5933000 	ldr	r3, [r3]
  45e4c8:	e2266002 	eor	r6, r6, #2	; 0x2
  45e4cc:	e7e060d6 	ubfx	r6, r6, #1, #1
  45e4d0:	e2433009 	sub	r3, r3, #9	; 0x9
  45e4d4:	e1a07000 	mov	r7, r0
  45e4d8:	e3530015 	cmp	r3, #21	; 0x15
  45e4dc:	908ff103 	addls	pc, pc, r3, lsl #2
  45e4e0:	eaffffec 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e4e4:	ea000069 	b	45e690 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x280>
  45e4e8:	ea000060 	b	45e670 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x260>
  45e4ec:	ea00004f 	b	45e630 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x220>
  45e4f0:	eaffffe8 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e4f4:	eaffffe7 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e4f8:	eaffffe6 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e4fc:	eaffffe5 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e500:	eaffffe4 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e504:	eaffffe3 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e508:	eaffffe2 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e50c:	eaffffe1 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e510:	eaffffe0 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e514:	eaffffdf 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e518:	eaffffde 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e51c:	eaffffdd 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e520:	eaffffdc 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e524:	eaffffdb 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e528:	eaffffda 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e52c:	eaffffd9 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e530:	ea000022 	b	45e5c0 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x1b0>
  45e534:	ea000009 	b	45e560 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x150>
  45e538:	eaffffff 	b	45e53c <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x12c>
  45e53c:	e3560000 	cmp	r6, #0	; 0x0
  45e540:	0affffd4 	beq	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e544:	e59f1170 	ldr	r1, [pc, #368]	; 45e6bc <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x2ac>
  45e548:	e3a02000 	mov	r2, #0	; 0x0
  45e54c:	e08f1001 	add	r1, pc, r1
  45e550:	eb03e077 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  45e554:	e2505000 	subs	r5, r0, #0	; 0x0
  45e558:	1a00002f 	bne	45e61c <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x20c>
  45e55c:	eaffffcd 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e560:	e303108c 	movw	r1, #12428	; 0x308c
  45e564:	e3a02001 	mov	r2, #1	; 0x1
  45e568:	e3a03000 	mov	r3, #0	; 0x0
  45e56c:	e1a0000a 	mov	r0, sl
  45e570:	ebfe2a88 	bl	3e8f98 <_ZN15ShopItemManager12UnlockByNameEibP6Player>
  45e574:	eb1f49a9 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  45e578:	e59f1140 	ldr	r1, [pc, #320]	; 45e6c0 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x2b0>
  45e57c:	e302234b 	movw	r2, #9035	; 0x234b
  45e580:	e3023332 	movw	r3, #9010	; 0x2332
  45e584:	e7951001 	ldr	r1, [r5, r1]
  45e588:	e5911000 	ldr	r1, [r1]
  45e58c:	e591167c 	ldr	r1, [r1, #1660]
  45e590:	e2811001 	add	r1, r1, #1	; 0x1
  45e594:	eb010268 	bl	49ef3c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x149c>
  45e598:	e3560000 	cmp	r6, #0	; 0x0
  45e59c:	0affffbd 	beq	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e5a0:	e59f111c 	ldr	r1, [pc, #284]	; 45e6c4 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x2b4>
  45e5a4:	e1a00007 	mov	r0, r7
  45e5a8:	e3a02000 	mov	r2, #0	; 0x0
  45e5ac:	e08f1001 	add	r1, pc, r1
  45e5b0:	eb03e05f 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  45e5b4:	e2505000 	subs	r5, r0, #0	; 0x0
  45e5b8:	1a000017 	bne	45e61c <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x20c>
  45e5bc:	eaffffb5 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e5c0:	e3031052 	movw	r1, #12370	; 0x3052
  45e5c4:	e3a02001 	mov	r2, #1	; 0x1
  45e5c8:	e3a03000 	mov	r3, #0	; 0x0
  45e5cc:	e1a0000a 	mov	r0, sl
  45e5d0:	ebfe2a70 	bl	3e8f98 <_ZN15ShopItemManager12UnlockByNameEibP6Player>
  45e5d4:	eb1f4991 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  45e5d8:	e59f10e0 	ldr	r1, [pc, #224]	; 45e6c0 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x2b0>
  45e5dc:	e302238a 	movw	r2, #9098	; 0x238a
  45e5e0:	e3023336 	movw	r3, #9014	; 0x2336
  45e5e4:	e7951001 	ldr	r1, [r5, r1]
  45e5e8:	e5911000 	ldr	r1, [r1]
  45e5ec:	e591167c 	ldr	r1, [r1, #1660]
  45e5f0:	e2811001 	add	r1, r1, #1	; 0x1
  45e5f4:	eb010250 	bl	49ef3c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x149c>
  45e5f8:	e3560000 	cmp	r6, #0	; 0x0
  45e5fc:	0affffa5 	beq	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e600:	e59f10c0 	ldr	r1, [pc, #192]	; 45e6c8 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x2b8>
  45e604:	e1a00007 	mov	r0, r7
  45e608:	e3a02000 	mov	r2, #0	; 0x0
  45e60c:	e08f1001 	add	r1, pc, r1
  45e610:	eb03e047 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  45e614:	e2505000 	subs	r5, r0, #0	; 0x0
  45e618:	0affff9e 	beq	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e61c:	eb00941a 	bl	48368c <_ZN6Script3runEv>
  45e620:	e1a00005 	mov	r0, r5
  45e624:	e3a01000 	mov	r1, #0	; 0x0
  45e628:	eb009301 	bl	483234 <_ZN6Script6updateEi>
  45e62c:	eaffff99 	b	45e498 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x88>
  45e630:	e3a02001 	mov	r2, #1	; 0x1
  45e634:	e1a0000a 	mov	r0, sl
  45e638:	e3031044 	movw	r1, #12356	; 0x3044
  45e63c:	e3a03000 	mov	r3, #0	; 0x0
  45e640:	ebfe2a54 	bl	3e8f98 <_ZN15ShopItemManager12UnlockByNameEibP6Player>
  45e644:	eb1f4975 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  45e648:	e302237b 	movw	r2, #9083	; 0x237b
  45e64c:	e59f106c 	ldr	r1, [pc, #108]	; 45e6c0 <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x2b0>
  45e650:	e3023336 	movw	r3, #9014	; 0x2336
  45e654:	e7951001 	ldr	r1, [r5, r1]
  45e658:	e5911000 	ldr	r1, [r1]
  45e65c:	e591167c 	ldr	r1, [r1, #1660]
  45e660:	e2811001 	add	r1, r1, #1	; 0x1
  45e664:	eb010234 	bl	49ef3c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x149c>
  45e668:	e1a00004 	mov	r0, r4
  45e66c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  45e670:	e3a02001 	mov	r2, #1	; 0x1
  45e674:	e1a0000a 	mov	r0, sl
  45e678:	e3031036 	movw	r1, #12342	; 0x3036
  45e67c:	e3a03000 	mov	r3, #0	; 0x0
  45e680:	ebfe2a44 	bl	3e8f98 <_ZN15ShopItemManager12UnlockByNameEibP6Player>
  45e684:	eb1f4965 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  45e688:	e3022378 	movw	r2, #9080	; 0x2378
  45e68c:	eaffffee 	b	45e64c <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x23c>
  45e690:	e3a02001 	mov	r2, #1	; 0x1
  45e694:	e1a0000a 	mov	r0, sl
  45e698:	e3031039 	movw	r1, #12345	; 0x3039
  45e69c:	e3a03000 	mov	r3, #0	; 0x0
  45e6a0:	ebfe2a3c 	bl	3e8f98 <_ZN15ShopItemManager12UnlockByNameEibP6Player>
  45e6a4:	eb1f495d 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  45e6a8:	e3022379 	movw	r2, #9081	; 0x2379
  45e6ac:	eaffffe6 	b	45e64c <_ZN18AchievementManager8evaluateERNS_11AchievementE+0x23c>
  45e6b0:	00a27074 	.word	0x00a27074
  45e6b4:	00002620 	.word	0x00002620
  45e6b8:	000047e0 	.word	0x000047e0
  45e6bc:	008d94b0 	.word	0x008d94b0
  45e6c0:	00003748 	.word	0x00003748
  45e6c4:	008d9438 	.word	0x008d9438
  45e6c8:	008d93c0 	.word	0x008d93c0
