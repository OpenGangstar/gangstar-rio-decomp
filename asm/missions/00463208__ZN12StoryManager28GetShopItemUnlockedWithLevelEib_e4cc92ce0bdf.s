/* _ZN12StoryManager28GetShopItemUnlockedWithLevelEib
 * StoryManager::GetShopItemUnlockedWithLevel(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22129
 * Address: 0x00463208  Size: 0x508
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 22129
 * Status: analysis listing
 */

00463208 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib>:
  463208:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  46320c:	e2529000 	subs	r9, r2, #0	; 0x0
  463210:	e59f24ec 	ldr	r2, [pc, #1260]	; 463704 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x4fc>
  463214:	e307caec 	movw	ip, #31468	; 0x7aec
  463218:	e1a05001 	mov	r5, r1
  46321c:	e340c001 	movt	ip, #1	; 0x1
  463220:	e79f2002 	ldr	r2, [pc, r2]
  463224:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  463228:	e1a04000 	mov	r4, r0
  46322c:	e5921000 	ldr	r1, [r2]
  463230:	e3a02000 	mov	r2, #0	; 0x0
  463234:	e791700c 	ldr	r7, [r1, ip]
  463238:	e5802008 	str	r2, [r0, #8]
  46323c:	e5802000 	str	r2, [r0]
  463240:	e5802004 	str	r2, [r0, #4]
  463244:	ba000078 	blt	46342c <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x224>
  463248:	e5952048 	ldr	r2, [r5, #72]
  46324c:	e595104c 	ldr	r1, [r5, #76]
  463250:	e0621001 	rsb	r1, r2, r1
  463254:	e1a01141 	asr	r1, r1, #2
  463258:	e0810101 	add	r0, r1, r1, lsl #2
  46325c:	e0800200 	add	r0, r0, r0, lsl #4
  463260:	e0800400 	add	r0, r0, r0, lsl #8
  463264:	e0800800 	add	r0, r0, r0, lsl #16
  463268:	e0811080 	add	r1, r1, r0, lsl #1
  46326c:	e1590001 	cmp	r9, r1
  463270:	2a000017 	bcs	4632d4 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0xcc>
  463274:	e0896089 	add	r6, r9, r9, lsl #1
  463278:	e3530000 	cmp	r3, #0	; 0x0
  46327c:	028da024 	addeq	sl, sp, #36	; 0x24
  463280:	e7928106 	ldr	r8, [r2, r6, lsl #2]
  463284:	e1a06106 	lsl	r6, r6, #2
  463288:	1a0000f0 	bne	463650 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x448>
  46328c:	e0822006 	add	r2, r2, r6
  463290:	e1a00007 	mov	r0, r7
  463294:	e5923004 	ldr	r3, [r2, #4]
  463298:	e1530008 	cmp	r3, r8
  46329c:	0a00000c 	beq	4632d4 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0xcc>
  4632a0:	e4981004 	ldr	r1, [r8], #4
  4632a4:	ebfe13a0 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  4632a8:	e1a0100a 	mov	r1, sl
  4632ac:	e5903014 	ldr	r3, [r0, #20]
  4632b0:	e1a00004 	mov	r0, r4
  4632b4:	e58d3024 	str	r3, [sp, #36]
  4632b8:	ebfe4a4f 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  4632bc:	e5952048 	ldr	r2, [r5, #72]
  4632c0:	e1a00007 	mov	r0, r7
  4632c4:	e0822006 	add	r2, r2, r6
  4632c8:	e5923004 	ldr	r3, [r2, #4]
  4632cc:	e1530008 	cmp	r3, r8
  4632d0:	1afffff2 	bne	4632a0 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x98>
  4632d4:	e595303c 	ldr	r3, [r5, #60]
  4632d8:	e5952040 	ldr	r2, [r5, #64]
  4632dc:	e0632002 	rsb	r2, r3, r2
  4632e0:	e1a02142 	asr	r2, r2, #2
  4632e4:	e0821102 	add	r1, r2, r2, lsl #2
  4632e8:	e0811201 	add	r1, r1, r1, lsl #4
  4632ec:	e0811401 	add	r1, r1, r1, lsl #8
  4632f0:	e0811801 	add	r1, r1, r1, lsl #16
  4632f4:	e0822081 	add	r2, r2, r1, lsl #1
  4632f8:	e1590002 	cmp	r9, r2
  4632fc:	2a00001f 	bcs	463380 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x178>
  463300:	e089a089 	add	sl, r9, r9, lsl #1
  463304:	e28d201c 	add	r2, sp, #28	; 0x1c
  463308:	e58d200c 	str	r2, [sp, #12]
  46330c:	e28d2020 	add	r2, sp, #32	; 0x20
  463310:	e58d2010 	str	r2, [sp, #16]
  463314:	e793610a 	ldr	r6, [r3, sl, lsl #2]
  463318:	e1a0a10a 	lsl	sl, sl, #2
  46331c:	e59f23e4 	ldr	r2, [pc, #996]	; 463708 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x500>
  463320:	e083300a 	add	r3, r3, sl
  463324:	e08f2002 	add	r2, pc, r2
  463328:	e58d2008 	str	r2, [sp, #8]
  46332c:	e5933004 	ldr	r3, [r3, #4]
  463330:	e1530006 	cmp	r3, r6
  463334:	0a000011 	beq	463380 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x178>
  463338:	e1a00007 	mov	r0, r7
  46333c:	e4961004 	ldr	r1, [r6], #4
  463340:	ebfe1379 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  463344:	e5943004 	ldr	r3, [r4, #4]
  463348:	e5942008 	ldr	r2, [r4, #8]
  46334c:	e1530002 	cmp	r3, r2
  463350:	e5908014 	ldr	r8, [r0, #20]
  463354:	0a00007a 	beq	463544 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x33c>
  463358:	e3530000 	cmp	r3, #0	; 0x0
  46335c:	15838000 	strne	r8, [r3]
  463360:	15943004 	ldrne	r3, [r4, #4]
  463364:	e2833004 	add	r3, r3, #4	; 0x4
  463368:	e5843004 	str	r3, [r4, #4]
  46336c:	e595303c 	ldr	r3, [r5, #60]
  463370:	e083300a 	add	r3, r3, sl
  463374:	e5933004 	ldr	r3, [r3, #4]
  463378:	e1530006 	cmp	r3, r6
  46337c:	1affffed 	bne	463338 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x130>
  463380:	e5953054 	ldr	r3, [r5, #84]
  463384:	e5952058 	ldr	r2, [r5, #88]
  463388:	e0632002 	rsb	r2, r3, r2
  46338c:	e1a02142 	asr	r2, r2, #2
  463390:	e0821102 	add	r1, r2, r2, lsl #2
  463394:	e0811201 	add	r1, r1, r1, lsl #4
  463398:	e0811401 	add	r1, r1, r1, lsl #8
  46339c:	e0811801 	add	r1, r1, r1, lsl #16
  4633a0:	e0822081 	add	r2, r2, r1, lsl #1
  4633a4:	e1590002 	cmp	r9, r2
  4633a8:	2a00001f 	bcs	46342c <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x224>
  4633ac:	e0899089 	add	r9, r9, r9, lsl #1
  4633b0:	e28d2018 	add	r2, sp, #24	; 0x18
  4633b4:	e58d200c 	str	r2, [sp, #12]
  4633b8:	e28db01c 	add	fp, sp, #28	; 0x1c
  4633bc:	e1a0a109 	lsl	sl, r9, #2
  4633c0:	e7936109 	ldr	r6, [r3, r9, lsl #2]
  4633c4:	e59f2340 	ldr	r2, [pc, #832]	; 46370c <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x504>
  4633c8:	e083300a 	add	r3, r3, sl
  4633cc:	e1a08007 	mov	r8, r7
  4633d0:	e08f2002 	add	r2, pc, r2
  4633d4:	e58d2008 	str	r2, [sp, #8]
  4633d8:	e5933004 	ldr	r3, [r3, #4]
  4633dc:	e1530006 	cmp	r3, r6
  4633e0:	0a000011 	beq	46342c <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x224>
  4633e4:	e1a00008 	mov	r0, r8
  4633e8:	e4961004 	ldr	r1, [r6], #4
  4633ec:	ebfe134e 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  4633f0:	e5943004 	ldr	r3, [r4, #4]
  4633f4:	e5942008 	ldr	r2, [r4, #8]
  4633f8:	e1530002 	cmp	r3, r2
  4633fc:	e5907014 	ldr	r7, [r0, #20]
  463400:	0a00000c 	beq	463438 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x230>
  463404:	e3530000 	cmp	r3, #0	; 0x0
  463408:	15837000 	strne	r7, [r3]
  46340c:	15943004 	ldrne	r3, [r4, #4]
  463410:	e2833004 	add	r3, r3, #4	; 0x4
  463414:	e5843004 	str	r3, [r4, #4]
  463418:	e5953054 	ldr	r3, [r5, #84]
  46341c:	e083300a 	add	r3, r3, sl
  463420:	e5933004 	ldr	r3, [r3, #4]
  463424:	e1530006 	cmp	r3, r6
  463428:	1affffed 	bne	4633e4 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x1dc>
  46342c:	e1a00004 	mov	r0, r4
  463430:	e28dd02c 	add	sp, sp, #44	; 0x2c
  463434:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  463438:	e3a01001 	mov	r1, #1	; 0x1
  46343c:	e59d2008 	ldr	r2, [sp, #8]
  463440:	e1a00004 	mov	r0, r4
  463444:	e58d301c 	str	r3, [sp, #28]
  463448:	ebfe9c8f 	bl	40a68c <_ZNKSt6vectorIi13GameAllocatorIiEE12_M_check_lenEjPKc>
  46344c:	e5943000 	ldr	r3, [r4]
  463450:	e59d100c 	ldr	r1, [sp, #12]
  463454:	e58d3018 	str	r3, [sp, #24]
  463458:	e1a09000 	mov	r9, r0
  46345c:	e1a0000b 	mov	r0, fp
  463460:	ebfe8b1c 	bl	4060d8 <_ZN9__gnu_cxxmiIPiSt6vectorIi13GameAllocatorIiEEEENS_17__normal_iteratorIT_T0_E15difference_typeERKS9_SC_>
  463464:	e3590000 	cmp	r9, #0	; 0x0
  463468:	058d9010 	streq	r9, [sp, #16]
  46346c:	e1a03000 	mov	r3, r0
  463470:	1a000093 	bne	4636c4 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x4bc>
  463474:	e0892103 	add	r2, r9, r3, lsl #2
  463478:	e3520000 	cmp	r2, #0	; 0x0
  46347c:	17897103 	strne	r7, [r9, r3, lsl #2]
  463480:	e5941000 	ldr	r1, [r4]
  463484:	e59dc01c 	ldr	ip, [sp, #28]
  463488:	e151000c 	cmp	r1, ip
  46348c:	01a03009 	moveq	r3, r9
  463490:	0a00000d 	beq	4634cc <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x2c4>
  463494:	e2812004 	add	r2, r1, #4	; 0x4
  463498:	e3a03000 	mov	r3, #0	; 0x0
  46349c:	e062200c 	rsb	r2, r2, ip
  4634a0:	e3c20003 	bic	r0, r2, #3	; 0x3
  4634a4:	e2800004 	add	r0, r0, #4	; 0x4
  4634a8:	e0892003 	add	r2, r9, r3
  4634ac:	e3520000 	cmp	r2, #0	; 0x0
  4634b0:	17912003 	ldrne	r2, [r1, r3]
  4634b4:	17892003 	strne	r2, [r9, r3]
  4634b8:	e2833004 	add	r3, r3, #4	; 0x4
  4634bc:	e1530000 	cmp	r3, r0
  4634c0:	1afffff8 	bne	4634a8 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x2a0>
  4634c4:	e59dc01c 	ldr	ip, [sp, #28]
  4634c8:	e0893003 	add	r3, r9, r3
  4634cc:	e5940004 	ldr	r0, [r4, #4]
  4634d0:	e2837004 	add	r7, r3, #4	; 0x4
  4634d4:	e15c0000 	cmp	ip, r0
  4634d8:	0a00000d 	beq	463514 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x30c>
  4634dc:	e1a0200c 	mov	r2, ip
  4634e0:	e1a03007 	mov	r3, r7
  4634e4:	e3530000 	cmp	r3, #0	; 0x0
  4634e8:	15921000 	ldrne	r1, [r2]
  4634ec:	e2822004 	add	r2, r2, #4	; 0x4
  4634f0:	15831000 	strne	r1, [r3]
  4634f4:	e1500002 	cmp	r0, r2
  4634f8:	e2833004 	add	r3, r3, #4	; 0x4
  4634fc:	1afffff8 	bne	4634e4 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x2dc>
  463500:	e28cc004 	add	ip, ip, #4	; 0x4
  463504:	e06c3000 	rsb	r3, ip, r0
  463508:	e3c33003 	bic	r3, r3, #3	; 0x3
  46350c:	e2833004 	add	r3, r3, #4	; 0x4
  463510:	e0877003 	add	r7, r7, r3
  463514:	e5940000 	ldr	r0, [r4]
  463518:	e3500000 	cmp	r0, #0	; 0x0
  46351c:	0a000001 	beq	463528 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x320>
  463520:	e3a01000 	mov	r1, #0	; 0x0
  463524:	ebfca395 	bl	38c380 <_Z10CustomFreePvi>
  463528:	e59d2010 	ldr	r2, [sp, #16]
  46352c:	e5847004 	str	r7, [r4, #4]
  463530:	e0893002 	add	r3, r9, r2
  463534:	e5849000 	str	r9, [r4]
  463538:	e5843008 	str	r3, [r4, #8]
  46353c:	e5953054 	ldr	r3, [r5, #84]
  463540:	eaffffb5 	b	46341c <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x214>
  463544:	e3a01001 	mov	r1, #1	; 0x1
  463548:	e59d2008 	ldr	r2, [sp, #8]
  46354c:	e1a00004 	mov	r0, r4
  463550:	e58d301c 	str	r3, [sp, #28]
  463554:	ebfe9c4c 	bl	40a68c <_ZNKSt6vectorIi13GameAllocatorIiEE12_M_check_lenEjPKc>
  463558:	e5943000 	ldr	r3, [r4]
  46355c:	e59d1010 	ldr	r1, [sp, #16]
  463560:	e58d3020 	str	r3, [sp, #32]
  463564:	e1a0b000 	mov	fp, r0
  463568:	e59d000c 	ldr	r0, [sp, #12]
  46356c:	ebfe8ad9 	bl	4060d8 <_ZN9__gnu_cxxmiIPiSt6vectorIi13GameAllocatorIiEEEENS_17__normal_iteratorIT_T0_E15difference_typeERKS9_SC_>
  463570:	e35b0000 	cmp	fp, #0	; 0x0
  463574:	058db014 	streq	fp, [sp, #20]
  463578:	e1a03000 	mov	r3, r0
  46357c:	1a000058 	bne	4636e4 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x4dc>
  463580:	e08b2103 	add	r2, fp, r3, lsl #2
  463584:	e3520000 	cmp	r2, #0	; 0x0
  463588:	178b8103 	strne	r8, [fp, r3, lsl #2]
  46358c:	e5941000 	ldr	r1, [r4]
  463590:	e59dc01c 	ldr	ip, [sp, #28]
  463594:	e151000c 	cmp	r1, ip
  463598:	01a0300b 	moveq	r3, fp
  46359c:	0a00000d 	beq	4635d8 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x3d0>
  4635a0:	e2810004 	add	r0, r1, #4	; 0x4
  4635a4:	e3a03000 	mov	r3, #0	; 0x0
  4635a8:	e060000c 	rsb	r0, r0, ip
  4635ac:	e3c00003 	bic	r0, r0, #3	; 0x3
  4635b0:	e2800004 	add	r0, r0, #4	; 0x4
  4635b4:	e08b2003 	add	r2, fp, r3
  4635b8:	e3520000 	cmp	r2, #0	; 0x0
  4635bc:	17912003 	ldrne	r2, [r1, r3]
  4635c0:	178b2003 	strne	r2, [fp, r3]
  4635c4:	e2833004 	add	r3, r3, #4	; 0x4
  4635c8:	e1530000 	cmp	r3, r0
  4635cc:	1afffff8 	bne	4635b4 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x3ac>
  4635d0:	e59dc01c 	ldr	ip, [sp, #28]
  4635d4:	e08b3003 	add	r3, fp, r3
  4635d8:	e5940004 	ldr	r0, [r4, #4]
  4635dc:	e2838004 	add	r8, r3, #4	; 0x4
  4635e0:	e15c0000 	cmp	ip, r0
  4635e4:	0a00000d 	beq	463620 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x418>
  4635e8:	e1a0200c 	mov	r2, ip
  4635ec:	e1a03008 	mov	r3, r8
  4635f0:	e3530000 	cmp	r3, #0	; 0x0
  4635f4:	15921000 	ldrne	r1, [r2]
  4635f8:	e2822004 	add	r2, r2, #4	; 0x4
  4635fc:	15831000 	strne	r1, [r3]
  463600:	e1500002 	cmp	r0, r2
  463604:	e2833004 	add	r3, r3, #4	; 0x4
  463608:	1afffff8 	bne	4635f0 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x3e8>
  46360c:	e28cc004 	add	ip, ip, #4	; 0x4
  463610:	e06c3000 	rsb	r3, ip, r0
  463614:	e3c33003 	bic	r3, r3, #3	; 0x3
  463618:	e2833004 	add	r3, r3, #4	; 0x4
  46361c:	e0888003 	add	r8, r8, r3
  463620:	e5940000 	ldr	r0, [r4]
  463624:	e3500000 	cmp	r0, #0	; 0x0
  463628:	0a000001 	beq	463634 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x42c>
  46362c:	e3a01000 	mov	r1, #0	; 0x0
  463630:	ebfca352 	bl	38c380 <_Z10CustomFreePvi>
  463634:	e59d2014 	ldr	r2, [sp, #20]
  463638:	e5848004 	str	r8, [r4, #4]
  46363c:	e08b3002 	add	r3, fp, r2
  463640:	e584b000 	str	fp, [r4]
  463644:	e5843008 	str	r3, [r4, #8]
  463648:	e595303c 	ldr	r3, [r5, #60]
  46364c:	eaffff47 	b	463370 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x168>
  463650:	e28db024 	add	fp, sp, #36	; 0x24
  463654:	e1a03002 	mov	r3, r2
  463658:	e0833006 	add	r3, r3, r6
  46365c:	e1a00007 	mov	r0, r7
  463660:	e5933004 	ldr	r3, [r3, #4]
  463664:	e1530008 	cmp	r3, r8
  463668:	0affff19 	beq	4632d4 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0xcc>
  46366c:	e498a004 	ldr	sl, [r8], #4
  463670:	e1a0100a 	mov	r1, sl
  463674:	ebfe1314 	bl	3e82cc <_ZN15ShopItemManager19getWeaponItemByNameEi>
  463678:	e1a0100a 	mov	r1, sl
  46367c:	e3500000 	cmp	r0, #0	; 0x0
  463680:	e1a00007 	mov	r0, r7
  463684:	0a000004 	beq	46369c <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x494>
  463688:	ebfe130f 	bl	3e82cc <_ZN15ShopItemManager19getWeaponItemByNameEi>
  46368c:	e5903038 	ldr	r3, [r0, #56]
  463690:	e3730001 	cmn	r3, #1	; 0x1
  463694:	15953048 	ldrne	r3, [r5, #72]
  463698:	1affffee 	bne	463658 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x450>
  46369c:	e5181004 	ldr	r1, [r8, #-4]
  4636a0:	e1a00007 	mov	r0, r7
  4636a4:	ebfe12a0 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  4636a8:	e1a0100b 	mov	r1, fp
  4636ac:	e5903014 	ldr	r3, [r0, #20]
  4636b0:	e1a00004 	mov	r0, r4
  4636b4:	e58d3024 	str	r3, [sp, #36]
  4636b8:	ebfe494f 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  4636bc:	e5953048 	ldr	r3, [r5, #72]
  4636c0:	eaffffe4 	b	463658 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x450>
  4636c4:	e1a09109 	lsl	r9, r9, #2
  4636c8:	e58d3004 	str	r3, [sp, #4]
  4636cc:	e1a00009 	mov	r0, r9
  4636d0:	e58d9010 	str	r9, [sp, #16]
  4636d4:	ebfca323 	bl	38c368 <_Z11CustomAllocj>
  4636d8:	e59d3004 	ldr	r3, [sp, #4]
  4636dc:	e1a09000 	mov	r9, r0
  4636e0:	eaffff63 	b	463474 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x26c>
  4636e4:	e1a0b10b 	lsl	fp, fp, #2
  4636e8:	e58d3004 	str	r3, [sp, #4]
  4636ec:	e1a0000b 	mov	r0, fp
  4636f0:	e58db014 	str	fp, [sp, #20]
  4636f4:	ebfca31b 	bl	38c368 <_Z11CustomAllocj>
  4636f8:	e59d3004 	ldr	r3, [sp, #4]
  4636fc:	e1a0b000 	mov	fp, r0
  463700:	eaffff9e 	b	463580 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib+0x378>
  463704:	00a26a64 	.word	0x00a26a64
  463708:	008c6b78 	.word	0x008c6b78
  46370c:	008c6acc 	.word	0x008c6acc
