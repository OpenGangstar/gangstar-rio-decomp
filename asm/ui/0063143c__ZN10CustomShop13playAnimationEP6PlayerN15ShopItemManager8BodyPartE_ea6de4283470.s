/* _ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE
 * CustomShop::playAnimation(Player*, ShopItemManager::BodyPart)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27298
 * Address: 0x0063143c  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27298
 * Status: analysis listing
 */

0063143c <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE>:
  63143c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  631440:	e24dd00c 	sub	sp, sp, #12	; 0xc
  631444:	e1a05000 	mov	r5, r0
  631448:	e1a07001 	mov	r7, r1
  63144c:	e1a08002 	mov	r8, r2
  631450:	ebf50024 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  631454:	e59f418c 	ldr	r4, [pc, #396]	; 6315e8 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x1ac>
  631458:	e3073abc 	movw	r3, #31420	; 0x7abc
  63145c:	e59f6188 	ldr	r6, [pc, #392]	; 6315ec <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x1b0>
  631460:	e3403001 	movt	r3, #1	; 0x1
  631464:	e08f4004 	add	r4, pc, r4
  631468:	e7942006 	ldr	r2, [r4, r6]
  63146c:	e5922000 	ldr	r2, [r2]
  631470:	e7923003 	ldr	r3, [r2, r3]
  631474:	e593301c 	ldr	r3, [r3, #28]
  631478:	e1a0a000 	mov	sl, r0
  63147c:	e1a00003 	mov	r0, r3
  631480:	e5933000 	ldr	r3, [r3]
  631484:	e1a0e00f 	mov	lr, pc
  631488:	e593f010 	ldr	pc, [r3, #16]
  63148c:	e5953030 	ldr	r3, [r5, #48]
  631490:	e1530000 	cmp	r3, r0
  631494:	0a00002a 	beq	631544 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x108>
  631498:	e305c556 	movw	ip, #21846	; 0x5556
  63149c:	e345c555 	movt	ip, #21845	; 0x5555
  6314a0:	e0cc1a9c 	smull	r1, ip, ip, sl
  6314a4:	e04ccfca 	sub	ip, ip, sl, asr #31
  6314a8:	e08cc08c 	add	ip, ip, ip, lsl #1
  6314ac:	e05ac00c 	subs	ip, sl, ip
  6314b0:	1a000023 	bne	631544 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x108>
  6314b4:	e3580001 	cmp	r8, #1	; 0x1
  6314b8:	0a000030 	beq	631580 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x144>
  6314bc:	e3580002 	cmp	r8, #2	; 0x2
  6314c0:	0a000021 	beq	63154c <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x110>
  6314c4:	e3580000 	cmp	r8, #0	; 0x0
  6314c8:	0a000039 	beq	6315b4 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x178>
  6314cc:	e59fa11c 	ldr	sl, [pc, #284]	; 6315f0 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x1b4>
  6314d0:	e794c00a 	ldr	ip, [r4, sl]
  6314d4:	e3a0104f 	mov	r1, #79	; 0x4f
  6314d8:	e1a00007 	mov	r0, r7
  6314dc:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  6314e0:	e3a0307d 	mov	r3, #125	; 0x7d
  6314e4:	e58dc000 	str	ip, [sp]
  6314e8:	ebfd1867 	bl	57768c <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE>
  6314ec:	e7942006 	ldr	r2, [r4, r6]
  6314f0:	e3073abc 	movw	r3, #31420	; 0x7abc
  6314f4:	e3403001 	movt	r3, #1	; 0x1
  6314f8:	e5922000 	ldr	r2, [r2]
  6314fc:	e7923003 	ldr	r3, [r2, r3]
  631500:	e593301c 	ldr	r3, [r3, #28]
  631504:	e1a00003 	mov	r0, r3
  631508:	e5933000 	ldr	r3, [r3]
  63150c:	e1a0e00f 	mov	lr, pc
  631510:	e593f010 	ldr	pc, [r3, #16]
  631514:	e1a04000 	mov	r4, r0
  631518:	ebf4fff2 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  63151c:	e3063667 	movw	r3, #26215	; 0x6667
  631520:	e2844005 	add	r4, r4, #5	; 0x5
  631524:	e3463666 	movt	r3, #26214	; 0x6666
  631528:	e0c31093 	smull	r1, r3, r3, r0
  63152c:	e1a02fc0 	asr	r2, r0, #31
  631530:	e06230c3 	rsb	r3, r2, r3, asr #1
  631534:	e0833103 	add	r3, r3, r3, lsl #2
  631538:	e0630000 	rsb	r0, r3, r0
  63153c:	e0840000 	add	r0, r4, r0
  631540:	e5850030 	str	r0, [r5, #48]
  631544:	e28dd00c 	add	sp, sp, #12	; 0xc
  631548:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  63154c:	e59fa09c 	ldr	sl, [pc, #156]	; 6315f0 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x1b4>
  631550:	e1a00007 	mov	r0, r7
  631554:	e58dc004 	str	ip, [sp, #4]
  631558:	e3a01029 	mov	r1, #41	; 0x29
  63155c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  631560:	e3a0307d 	mov	r3, #125	; 0x7d
  631564:	e794c00a 	ldr	ip, [r4, sl]
  631568:	e58dc000 	str	ip, [sp]
  63156c:	ebfd1743 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  631570:	e59f007c 	ldr	r0, [pc, #124]	; 6315f4 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x1b8>
  631574:	e08f0000 	add	r0, pc, r0
  631578:	eb0b4e62 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  63157c:	eaffffd3 	b	6314d0 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x94>
  631580:	e59fa068 	ldr	sl, [pc, #104]	; 6315f0 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x1b4>
  631584:	e1a00007 	mov	r0, r7
  631588:	e58dc004 	str	ip, [sp, #4]
  63158c:	e3a0102a 	mov	r1, #42	; 0x2a
  631590:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  631594:	e3a0307d 	mov	r3, #125	; 0x7d
  631598:	e794c00a 	ldr	ip, [r4, sl]
  63159c:	e58dc000 	str	ip, [sp]
  6315a0:	ebfd1736 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  6315a4:	e59f004c 	ldr	r0, [pc, #76]	; 6315f8 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x1bc>
  6315a8:	e08f0000 	add	r0, pc, r0
  6315ac:	eb0b4e55 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  6315b0:	eaffffc6 	b	6314d0 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x94>
  6315b4:	e59fa034 	ldr	sl, [pc, #52]	; 6315f0 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x1b4>
  6315b8:	e1a00007 	mov	r0, r7
  6315bc:	e3a01028 	mov	r1, #40	; 0x28
  6315c0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  6315c4:	e3a0307d 	mov	r3, #125	; 0x7d
  6315c8:	e58d8004 	str	r8, [sp, #4]
  6315cc:	e794c00a 	ldr	ip, [r4, sl]
  6315d0:	e58dc000 	str	ip, [sp]
  6315d4:	ebfd1729 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  6315d8:	e59f001c 	ldr	r0, [pc, #28]	; 6315fc <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x1c0>
  6315dc:	e08f0000 	add	r0, pc, r0
  6315e0:	eb0b4e48 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  6315e4:	eaffffb9 	b	6314d0 <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE+0x94>
  6315e8:	00854040 	.word	0x00854040
  6315ec:	000047e0 	.word	0x000047e0
  6315f0:	00002340 	.word	0x00002340
  6315f4:	00724c64 	.word	0x00724c64
  6315f8:	00724c18 	.word	0x00724c18
  6315fc:	00724bcc 	.word	0x00724bcc
