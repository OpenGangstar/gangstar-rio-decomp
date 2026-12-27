/* _ZN14ScriptCommands14PlayerSetLevel5setupEv
 * ScriptCommands::PlayerSetLevel::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22052
 * Address: 0x0060c2f0  Size: 0x8c4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22052
 * Status: analysis listing
 */

0060c2f0 <_ZN14ScriptCommands14PlayerSetLevel5setupEv>:
  60c2f0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  60c2f4:	e59f587c 	ldr	r5, [pc, #2172]	; 60cb78 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x888>
  60c2f8:	e1a04000 	mov	r4, r0
  60c2fc:	e59f0878 	ldr	r0, [pc, #2168]	; 60cb7c <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x88c>
  60c300:	e08f5005 	add	r5, pc, r5
  60c304:	e59f6874 	ldr	r6, [pc, #2164]	; 60cb80 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x890>
  60c308:	e24dde4d 	sub	sp, sp, #1232	; 0x4d0
  60c30c:	e3a02001 	mov	r2, #1	; 0x1
  60c310:	e7953000 	ldr	r3, [r5, r0]
  60c314:	e24dd004 	sub	sp, sp, #4	; 0x4
  60c318:	e7957006 	ldr	r7, [r5, r6]
  60c31c:	e58d0008 	str	r0, [sp, #8]
  60c320:	e5933000 	ldr	r3, [r3]
  60c324:	e5941010 	ldr	r1, [r4, #16]
  60c328:	e5970000 	ldr	r0, [r7]
  60c32c:	e58d34cc 	str	r3, [sp, #1228]
  60c330:	ebfaad7d 	bl	4b792c <_ZN6Player8setLevelEib>
  60c334:	e5943010 	ldr	r3, [r4, #16]
  60c338:	e3530000 	cmp	r3, #0	; 0x0
  60c33c:	ba000126 	blt	60c7dc <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x4ec>
  60c340:	e5979000 	ldr	r9, [r7]
  60c344:	e3a01000 	mov	r1, #0	; 0x0
  60c348:	e1a08001 	mov	r8, r1
  60c34c:	e28da0b0 	add	sl, sp, #176	; 0xb0
  60c350:	e1a00009 	mov	r0, r9
  60c354:	e24ab004 	sub	fp, sl, #4	; 0x4
  60c358:	e5893680 	str	r3, [r9, #1664]
  60c35c:	e28da030 	add	sl, sp, #48	; 0x30
  60c360:	ebfaadf0 	bl	4b7b28 <_ZN6Player19setNewLevelProgressEi>
  60c364:	e1a00009 	mov	r0, r9
  60c368:	e1a01008 	mov	r1, r8
  60c36c:	e24aa004 	sub	sl, sl, #4	; 0x4
  60c370:	ebfaadee 	bl	4b7b30 <_ZN6Player19setOldLevelProgressEi>
  60c374:	e59f1808 	ldr	r1, [pc, #2056]	; 60cb84 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x894>
  60c378:	e3a02001 	mov	r2, #1	; 0x1
  60c37c:	e1a0000b 	mov	r0, fp
  60c380:	e08f1001 	add	r1, pc, r1
  60c384:	ebfca7ab 	bl	536238 <_ZN9ResStreamC1EPKci>
  60c388:	e1a02008 	mov	r2, r8
  60c38c:	e1a0100b 	mov	r1, fp
  60c390:	e1a0000a 	mov	r0, sl
  60c394:	ebfca3b4 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  60c398:	e59f37e8 	ldr	r3, [pc, #2024]	; 60cb88 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x898>
  60c39c:	e1a0000a 	mov	r0, sl
  60c3a0:	e3a01008 	mov	r1, #8	; 0x8
  60c3a4:	e58d8020 	str	r8, [sp, #32]
  60c3a8:	e7953003 	ldr	r3, [r5, r3]
  60c3ac:	e58d8024 	str	r8, [sp, #36]
  60c3b0:	e283300c 	add	r3, r3, #12	; 0xc
  60c3b4:	e58d8028 	str	r8, [sp, #40]
  60c3b8:	e58d301c 	str	r3, [sp, #28]
  60c3bc:	e58d3018 	str	r3, [sp, #24]
  60c3c0:	ebfca3dd 	bl	53533c <_ZN10DataStream4SkipEi>
  60c3c4:	e1a0100a 	mov	r1, sl
  60c3c8:	e28d0010 	add	r0, sp, #16	; 0x10
  60c3cc:	ebffb838 	bl	5fa4b4 <_ZN7Structs12SpecialLevel4ReadER10DataStream>
  60c3d0:	ebf952b1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60c3d4:	ebf95d91 	bl	463a20 <_ZN12StoryManager15LockAllShopItemEv>
  60c3d8:	ebf952af 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60c3dc:	ebf95d97 	bl	463a40 <_ZN12StoryManager18UnequipAllShopItemEv>
  60c3e0:	ebf952ad 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60c3e4:	ebf95d9d 	bl	463a60 <_ZN12StoryManager19ThrowOutAllShopItemEv>
  60c3e8:	e5973000 	ldr	r3, [r7]
  60c3ec:	e3e02000 	mvn	r2, #0	; 0x0
  60c3f0:	e5832684 	str	r2, [r3, #1668]
  60c3f4:	e5943010 	ldr	r3, [r4, #16]
  60c3f8:	e1530008 	cmp	r3, r8
  60c3fc:	ba000007 	blt	60c420 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x130>
  60c400:	ebf952a5 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60c404:	e1a01008 	mov	r1, r8
  60c408:	e3a02001 	mov	r2, #1	; 0x1
  60c40c:	e0888002 	add	r8, r8, r2
  60c410:	ebf95cbe 	bl	463710 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib>
  60c414:	e5943010 	ldr	r3, [r4, #16]
  60c418:	e1530008 	cmp	r3, r8
  60c41c:	aafffff7 	bge	60c400 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x110>
  60c420:	e7959006 	ldr	r9, [r5, r6]
  60c424:	e3a01000 	mov	r1, #0	; 0x0
  60c428:	e28d8050 	add	r8, sp, #80	; 0x50
  60c42c:	e28da0a0 	add	sl, sp, #160	; 0xa0
  60c430:	e2482008 	sub	r2, r8, #8	; 0x8
  60c434:	e58d2004 	str	r2, [sp, #4]
  60c438:	e5990000 	ldr	r0, [r9]
  60c43c:	e28d7070 	add	r7, sp, #112	; 0x70
  60c440:	ebfaa348 	bl	4b5168 <_ZN6Player7setCashEi>
  60c444:	e5993000 	ldr	r3, [r9]
  60c448:	e2833eb1 	add	r3, r3, #2832	; 0xb10
  60c44c:	e58d300c 	str	r3, [sp, #12]
  60c450:	e1a00003 	mov	r0, r3
  60c454:	ebfaf450 	bl	4c959c <_ZN6Skills11ResetSkillsEv>
  60c458:	e5999000 	ldr	r9, [r9]
  60c45c:	e59f1728 	ldr	r1, [pc, #1832]	; 60cb8c <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x89c>
  60c460:	e24a2008 	sub	r2, sl, #8	; 0x8
  60c464:	e2899eb1 	add	r9, r9, #2832	; 0xb10
  60c468:	e59d0004 	ldr	r0, [sp, #4]
  60c46c:	e08f1001 	add	r1, pc, r1
  60c470:	ebf7a2f4 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60c474:	e1a00009 	mov	r0, r9
  60c478:	e59d1004 	ldr	r1, [sp, #4]
  60c47c:	ebfaf453 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60c480:	e1a01007 	mov	r1, r7
  60c484:	e1a09000 	mov	r9, r0
  60c488:	e59d0048 	ldr	r0, [sp, #72]
  60c48c:	e240000c 	sub	r0, r0, #12	; 0xc
  60c490:	ebf7e2f2 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60c494:	e59d3020 	ldr	r3, [sp, #32]
  60c498:	e5931000 	ldr	r1, [r3]
  60c49c:	e3510000 	cmp	r1, #0	; 0x0
  60c4a0:	da00001b 	ble	60c514 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x224>
  60c4a4:	e3a03000 	mov	r3, #0	; 0x0
  60c4a8:	e58d8004 	str	r8, [sp, #4]
  60c4ac:	e1a08006 	mov	r8, r6
  60c4b0:	e1a06005 	mov	r6, r5
  60c4b4:	e1a05004 	mov	r5, r4
  60c4b8:	e1a04003 	mov	r4, r3
  60c4bc:	e5993004 	ldr	r3, [r9, #4]
  60c4c0:	e3530000 	cmp	r3, #0	; 0x0
  60c4c4:	da00000b 	ble	60c4f8 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x208>
  60c4c8:	e2433001 	sub	r3, r3, #1	; 0x1
  60c4cc:	e1a00009 	mov	r0, r9
  60c4d0:	e5893004 	str	r3, [r9, #4]
  60c4d4:	e5993000 	ldr	r3, [r9]
  60c4d8:	e1a0e00f 	mov	lr, pc
  60c4dc:	e593f000 	ldr	pc, [r3]
  60c4e0:	e5993000 	ldr	r3, [r9]
  60c4e4:	e1a00009 	mov	r0, r9
  60c4e8:	e1a0e00f 	mov	lr, pc
  60c4ec:	e593f008 	ldr	pc, [r3, #8]
  60c4f0:	e59d3020 	ldr	r3, [sp, #32]
  60c4f4:	e5931000 	ldr	r1, [r3]
  60c4f8:	e2844001 	add	r4, r4, #1	; 0x1
  60c4fc:	e1540001 	cmp	r4, r1
  60c500:	baffffed 	blt	60c4bc <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x1cc>
  60c504:	e1a04005 	mov	r4, r5
  60c508:	e1a05006 	mov	r5, r6
  60c50c:	e1a06008 	mov	r6, r8
  60c510:	e59d8004 	ldr	r8, [sp, #4]
  60c514:	e7953006 	ldr	r3, [r5, r6]
  60c518:	e248900c 	sub	r9, r8, #12	; 0xc
  60c51c:	e59f166c 	ldr	r1, [pc, #1644]	; 60cb90 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x8a0>
  60c520:	e24a200c 	sub	r2, sl, #12	; 0xc
  60c524:	e1a00009 	mov	r0, r9
  60c528:	e5938000 	ldr	r8, [r3]
  60c52c:	e08f1001 	add	r1, pc, r1
  60c530:	ebf7a2c4 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60c534:	e1a01009 	mov	r1, r9
  60c538:	e2888eb1 	add	r8, r8, #2832	; 0xb10
  60c53c:	e1a00008 	mov	r0, r8
  60c540:	ebfaf422 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60c544:	e2471004 	sub	r1, r7, #4	; 0x4
  60c548:	e1a08000 	mov	r8, r0
  60c54c:	e59d0044 	ldr	r0, [sp, #68]
  60c550:	e240000c 	sub	r0, r0, #12	; 0xc
  60c554:	ebf7e2c1 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60c558:	e59d3020 	ldr	r3, [sp, #32]
  60c55c:	e5932004 	ldr	r2, [r3, #4]
  60c560:	e3520000 	cmp	r2, #0	; 0x0
  60c564:	da000012 	ble	60c5b4 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x2c4>
  60c568:	e3a0a000 	mov	sl, #0	; 0x0
  60c56c:	e5983004 	ldr	r3, [r8, #4]
  60c570:	e3530000 	cmp	r3, #0	; 0x0
  60c574:	da00000b 	ble	60c5a8 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x2b8>
  60c578:	e2433001 	sub	r3, r3, #1	; 0x1
  60c57c:	e1a00008 	mov	r0, r8
  60c580:	e5883004 	str	r3, [r8, #4]
  60c584:	e5983000 	ldr	r3, [r8]
  60c588:	e1a0e00f 	mov	lr, pc
  60c58c:	e593f000 	ldr	pc, [r3]
  60c590:	e5983000 	ldr	r3, [r8]
  60c594:	e1a00008 	mov	r0, r8
  60c598:	e1a0e00f 	mov	lr, pc
  60c59c:	e593f008 	ldr	pc, [r3, #8]
  60c5a0:	e59d3020 	ldr	r3, [sp, #32]
  60c5a4:	e5932004 	ldr	r2, [r3, #4]
  60c5a8:	e28aa001 	add	sl, sl, #1	; 0x1
  60c5ac:	e15a0002 	cmp	sl, r2
  60c5b0:	baffffed 	blt	60c56c <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x27c>
  60c5b4:	e7953006 	ldr	r3, [r5, r6]
  60c5b8:	e28d9040 	add	r9, sp, #64	; 0x40
  60c5bc:	e59f15d0 	ldr	r1, [pc, #1488]	; 60cb94 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x8a4>
  60c5c0:	e28d8090 	add	r8, sp, #144	; 0x90
  60c5c4:	e1a02008 	mov	r2, r8
  60c5c8:	e1a00009 	mov	r0, r9
  60c5cc:	e593a000 	ldr	sl, [r3]
  60c5d0:	e08f1001 	add	r1, pc, r1
  60c5d4:	ebf7a29b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60c5d8:	e1a01009 	mov	r1, r9
  60c5dc:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  60c5e0:	e1a0000a 	mov	r0, sl
  60c5e4:	ebfaf3f9 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60c5e8:	e2471008 	sub	r1, r7, #8	; 0x8
  60c5ec:	e1a0a000 	mov	sl, r0
  60c5f0:	e59d0040 	ldr	r0, [sp, #64]
  60c5f4:	e240000c 	sub	r0, r0, #12	; 0xc
  60c5f8:	ebf7e298 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60c5fc:	e59d3020 	ldr	r3, [sp, #32]
  60c600:	e5931008 	ldr	r1, [r3, #8]
  60c604:	e3510000 	cmp	r1, #0	; 0x0
  60c608:	da00001b 	ble	60c67c <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x38c>
  60c60c:	e3a03000 	mov	r3, #0	; 0x0
  60c610:	e58d9004 	str	r9, [sp, #4]
  60c614:	e1a09006 	mov	r9, r6
  60c618:	e1a06005 	mov	r6, r5
  60c61c:	e1a05004 	mov	r5, r4
  60c620:	e1a04003 	mov	r4, r3
  60c624:	e59a3004 	ldr	r3, [sl, #4]
  60c628:	e3530000 	cmp	r3, #0	; 0x0
  60c62c:	da00000b 	ble	60c660 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x370>
  60c630:	e2433001 	sub	r3, r3, #1	; 0x1
  60c634:	e1a0000a 	mov	r0, sl
  60c638:	e58a3004 	str	r3, [sl, #4]
  60c63c:	e59a3000 	ldr	r3, [sl]
  60c640:	e1a0e00f 	mov	lr, pc
  60c644:	e593f000 	ldr	pc, [r3]
  60c648:	e59a3000 	ldr	r3, [sl]
  60c64c:	e1a0000a 	mov	r0, sl
  60c650:	e1a0e00f 	mov	lr, pc
  60c654:	e593f008 	ldr	pc, [r3, #8]
  60c658:	e59d3020 	ldr	r3, [sp, #32]
  60c65c:	e5931008 	ldr	r1, [r3, #8]
  60c660:	e2844001 	add	r4, r4, #1	; 0x1
  60c664:	e1540001 	cmp	r4, r1
  60c668:	baffffed 	blt	60c624 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x334>
  60c66c:	e1a04005 	mov	r4, r5
  60c670:	e1a05006 	mov	r5, r6
  60c674:	e1a06009 	mov	r6, r9
  60c678:	e59d9004 	ldr	r9, [sp, #4]
  60c67c:	e7953006 	ldr	r3, [r5, r6]
  60c680:	e2499004 	sub	r9, r9, #4	; 0x4
  60c684:	e59f150c 	ldr	r1, [pc, #1292]	; 60cb98 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x8a8>
  60c688:	e2482004 	sub	r2, r8, #4	; 0x4
  60c68c:	e1a00009 	mov	r0, r9
  60c690:	e5936000 	ldr	r6, [r3]
  60c694:	e08f1001 	add	r1, pc, r1
  60c698:	ebf7a26a 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60c69c:	e1a01009 	mov	r1, r9
  60c6a0:	e2866eb1 	add	r6, r6, #2832	; 0xb10
  60c6a4:	e1a00006 	mov	r0, r6
  60c6a8:	ebfaf3c8 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60c6ac:	e247100c 	sub	r1, r7, #12	; 0xc
  60c6b0:	e1a06000 	mov	r6, r0
  60c6b4:	e59d003c 	ldr	r0, [sp, #60]
  60c6b8:	e240000c 	sub	r0, r0, #12	; 0xc
  60c6bc:	ebf7e267 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60c6c0:	e59d3020 	ldr	r3, [sp, #32]
  60c6c4:	e593200c 	ldr	r2, [r3, #12]
  60c6c8:	e3520000 	cmp	r2, #0	; 0x0
  60c6cc:	da000012 	ble	60c71c <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x42c>
  60c6d0:	e3a07000 	mov	r7, #0	; 0x0
  60c6d4:	e5963004 	ldr	r3, [r6, #4]
  60c6d8:	e3530000 	cmp	r3, #0	; 0x0
  60c6dc:	da00000b 	ble	60c710 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x420>
  60c6e0:	e2433001 	sub	r3, r3, #1	; 0x1
  60c6e4:	e1a00006 	mov	r0, r6
  60c6e8:	e5863004 	str	r3, [r6, #4]
  60c6ec:	e5963000 	ldr	r3, [r6]
  60c6f0:	e1a0e00f 	mov	lr, pc
  60c6f4:	e593f000 	ldr	pc, [r3]
  60c6f8:	e5963000 	ldr	r3, [r6]
  60c6fc:	e1a00006 	mov	r0, r6
  60c700:	e1a0e00f 	mov	lr, pc
  60c704:	e593f008 	ldr	pc, [r3, #8]
  60c708:	e59d3020 	ldr	r3, [sp, #32]
  60c70c:	e593200c 	ldr	r2, [r3, #12]
  60c710:	e2877001 	add	r7, r7, #1	; 0x1
  60c714:	e1570002 	cmp	r7, r2
  60c718:	baffffed 	blt	60c6d4 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x3e4>
  60c71c:	e59d000c 	ldr	r0, [sp, #12]
  60c720:	ebfaf5f4 	bl	4c9ef8 <_ZN6Skills7LevelUpEv>
  60c724:	ebf951dc 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60c728:	e59d1018 	ldr	r1, [sp, #24]
  60c72c:	ebf95d81 	bl	463d38 <_ZNK12StoryManager13LockSafeHouseEPKc>
  60c730:	ebf951d9 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60c734:	e59d101c 	ldr	r1, [sp, #28]
  60c738:	ebf95d7e 	bl	463d38 <_ZNK12StoryManager13LockSafeHouseEPKc>
  60c73c:	e5943010 	ldr	r3, [r4, #16]
  60c740:	e3530000 	cmp	r3, #0	; 0x0
  60c744:	ba000007 	blt	60c768 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x478>
  60c748:	e3a06000 	mov	r6, #0	; 0x0
  60c74c:	ebf951d2 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60c750:	e1a01006 	mov	r1, r6
  60c754:	ebf95cc9 	bl	463a80 <_ZNK12StoryManager28UnlockAllSafeHousesWithLevelEi>
  60c758:	e5943010 	ldr	r3, [r4, #16]
  60c75c:	e2866001 	add	r6, r6, #1	; 0x1
  60c760:	e1530006 	cmp	r3, r6
  60c764:	aafffff8 	bge	60c74c <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x45c>
  60c768:	e59d0020 	ldr	r0, [sp, #32]
  60c76c:	e3500000 	cmp	r0, #0	; 0x0
  60c770:	0a000001 	beq	60c77c <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x48c>
  60c774:	e3a01000 	mov	r1, #0	; 0x0
  60c778:	ebf5ff00 	bl	38c380 <_Z10CustomFreePvi>
  60c77c:	e59d001c 	ldr	r0, [sp, #28]
  60c780:	e28d4060 	add	r4, sp, #96	; 0x60
  60c784:	e1a01004 	mov	r1, r4
  60c788:	e240000c 	sub	r0, r0, #12	; 0xc
  60c78c:	ebf7e233 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60c790:	e2441004 	sub	r1, r4, #4	; 0x4
  60c794:	e59d0018 	ldr	r0, [sp, #24]
  60c798:	e240000c 	sub	r0, r0, #12	; 0xc
  60c79c:	ebf7e22f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60c7a0:	e59f33f4 	ldr	r3, [pc, #1012]	; 60cb9c <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x8ac>
  60c7a4:	e1a0000b 	mov	r0, fp
  60c7a8:	e7953003 	ldr	r3, [r5, r3]
  60c7ac:	e2833008 	add	r3, r3, #8	; 0x8
  60c7b0:	e58d302c 	str	r3, [sp, #44]
  60c7b4:	ebfca6d2 	bl	536304 <_ZN9ResStreamD1Ev>
  60c7b8:	e59d0008 	ldr	r0, [sp, #8]
  60c7bc:	e59d24cc 	ldr	r2, [sp, #1228]
  60c7c0:	e7953000 	ldr	r3, [r5, r0]
  60c7c4:	e5933000 	ldr	r3, [r3]
  60c7c8:	e1520003 	cmp	r2, r3
  60c7cc:	1a0000e8 	bne	60cb74 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x884>
  60c7d0:	e28dd0d4 	add	sp, sp, #212	; 0xd4
  60c7d4:	e28ddb01 	add	sp, sp, #1024	; 0x400
  60c7d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  60c7dc:	e28da0b0 	add	sl, sp, #176	; 0xb0
  60c7e0:	e59f13b8 	ldr	r1, [pc, #952]	; 60cba0 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x8b0>
  60c7e4:	e24ab004 	sub	fp, sl, #4	; 0x4
  60c7e8:	e28d4030 	add	r4, sp, #48	; 0x30
  60c7ec:	e2444004 	sub	r4, r4, #4	; 0x4
  60c7f0:	e3a02001 	mov	r2, #1	; 0x1
  60c7f4:	e08f1001 	add	r1, pc, r1
  60c7f8:	e1a0000b 	mov	r0, fp
  60c7fc:	ebfca68d 	bl	536238 <_ZN9ResStreamC1EPKci>
  60c800:	e3a02000 	mov	r2, #0	; 0x0
  60c804:	e1a0100b 	mov	r1, fp
  60c808:	e1a00004 	mov	r0, r4
  60c80c:	ebfca296 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  60c810:	e59f3370 	ldr	r3, [pc, #880]	; 60cb88 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x898>
  60c814:	e1a00004 	mov	r0, r4
  60c818:	e3a01008 	mov	r1, #8	; 0x8
  60c81c:	e3a08000 	mov	r8, #0	; 0x0
  60c820:	e58d8020 	str	r8, [sp, #32]
  60c824:	e7953003 	ldr	r3, [r5, r3]
  60c828:	e58d8024 	str	r8, [sp, #36]
  60c82c:	e283300c 	add	r3, r3, #12	; 0xc
  60c830:	e58d8028 	str	r8, [sp, #40]
  60c834:	e58d301c 	str	r3, [sp, #28]
  60c838:	e58d3018 	str	r3, [sp, #24]
  60c83c:	ebfca2be 	bl	53533c <_ZN10DataStream4SkipEi>
  60c840:	e1a01004 	mov	r1, r4
  60c844:	e28d0010 	add	r0, sp, #16	; 0x10
  60c848:	ebffb719 	bl	5fa4b4 <_ZN7Structs12SpecialLevel4ReadER10DataStream>
  60c84c:	e5973000 	ldr	r3, [r7]
  60c850:	e59d2010 	ldr	r2, [sp, #16]
  60c854:	e5832684 	str	r2, [r3, #1668]
  60c858:	e59d3010 	ldr	r3, [sp, #16]
  60c85c:	e1530008 	cmp	r3, r8
  60c860:	ba000008 	blt	60c888 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x598>
  60c864:	e1a04008 	mov	r4, r8
  60c868:	ebf9518b 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60c86c:	e1a01004 	mov	r1, r4
  60c870:	e3a02001 	mov	r2, #1	; 0x1
  60c874:	e0844002 	add	r4, r4, r2
  60c878:	ebf95ba4 	bl	463710 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib>
  60c87c:	e59d3010 	ldr	r3, [sp, #16]
  60c880:	e1530004 	cmp	r3, r4
  60c884:	aafffff7 	bge	60c868 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x578>
  60c888:	e7957006 	ldr	r7, [r5, r6]
  60c88c:	e28d9060 	add	r9, sp, #96	; 0x60
  60c890:	e59d1014 	ldr	r1, [sp, #20]
  60c894:	e2494008 	sub	r4, r9, #8	; 0x8
  60c898:	e28d8090 	add	r8, sp, #144	; 0x90
  60c89c:	e5970000 	ldr	r0, [r7]
  60c8a0:	ebfaa230 	bl	4b5168 <_ZN6Player7setCashEi>
  60c8a4:	e5970000 	ldr	r0, [r7]
  60c8a8:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  60c8ac:	ebfaf33a 	bl	4c959c <_ZN6Skills11ResetSkillsEv>
  60c8b0:	e5977000 	ldr	r7, [r7]
  60c8b4:	e59f12e8 	ldr	r1, [pc, #744]	; 60cba4 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x8b4>
  60c8b8:	e24a2008 	sub	r2, sl, #8	; 0x8
  60c8bc:	e1a00004 	mov	r0, r4
  60c8c0:	e2877eb1 	add	r7, r7, #2832	; 0xb10
  60c8c4:	e08f1001 	add	r1, pc, r1
  60c8c8:	ebf7a1de 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60c8cc:	e1a01004 	mov	r1, r4
  60c8d0:	e1a00007 	mov	r0, r7
  60c8d4:	ebfaf33d 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60c8d8:	e2481008 	sub	r1, r8, #8	; 0x8
  60c8dc:	e1a04000 	mov	r4, r0
  60c8e0:	e59d0058 	ldr	r0, [sp, #88]
  60c8e4:	e240000c 	sub	r0, r0, #12	; 0xc
  60c8e8:	ebf7e1dc 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60c8ec:	e59d3020 	ldr	r3, [sp, #32]
  60c8f0:	e5932000 	ldr	r2, [r3]
  60c8f4:	e3520000 	cmp	r2, #0	; 0x0
  60c8f8:	da000012 	ble	60c948 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x658>
  60c8fc:	e3a07000 	mov	r7, #0	; 0x0
  60c900:	e5943004 	ldr	r3, [r4, #4]
  60c904:	e353000e 	cmp	r3, #14	; 0xe
  60c908:	ca00000b 	bgt	60c93c <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x64c>
  60c90c:	e2833001 	add	r3, r3, #1	; 0x1
  60c910:	e1a00004 	mov	r0, r4
  60c914:	e5843004 	str	r3, [r4, #4]
  60c918:	e5943000 	ldr	r3, [r4]
  60c91c:	e1a0e00f 	mov	lr, pc
  60c920:	e593f000 	ldr	pc, [r3]
  60c924:	e5943000 	ldr	r3, [r4]
  60c928:	e1a00004 	mov	r0, r4
  60c92c:	e1a0e00f 	mov	lr, pc
  60c930:	e593f004 	ldr	pc, [r3, #4]
  60c934:	e59d3020 	ldr	r3, [sp, #32]
  60c938:	e5932000 	ldr	r2, [r3]
  60c93c:	e2877001 	add	r7, r7, #1	; 0x1
  60c940:	e1520007 	cmp	r2, r7
  60c944:	caffffed 	bgt	60c900 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x610>
  60c948:	e7953006 	ldr	r3, [r5, r6]
  60c94c:	e249700c 	sub	r7, r9, #12	; 0xc
  60c950:	e59f1250 	ldr	r1, [pc, #592]	; 60cba8 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x8b8>
  60c954:	e24a200c 	sub	r2, sl, #12	; 0xc
  60c958:	e1a00007 	mov	r0, r7
  60c95c:	e5934000 	ldr	r4, [r3]
  60c960:	e08f1001 	add	r1, pc, r1
  60c964:	ebf7a1b7 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60c968:	e1a01007 	mov	r1, r7
  60c96c:	e2844eb1 	add	r4, r4, #2832	; 0xb10
  60c970:	e1a00004 	mov	r0, r4
  60c974:	ebfaf315 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60c978:	e248100c 	sub	r1, r8, #12	; 0xc
  60c97c:	e1a04000 	mov	r4, r0
  60c980:	e59d0054 	ldr	r0, [sp, #84]
  60c984:	e240000c 	sub	r0, r0, #12	; 0xc
  60c988:	ebf7e1b4 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60c98c:	e59d3020 	ldr	r3, [sp, #32]
  60c990:	e5932004 	ldr	r2, [r3, #4]
  60c994:	e3520000 	cmp	r2, #0	; 0x0
  60c998:	da000012 	ble	60c9e8 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x6f8>
  60c99c:	e3a07000 	mov	r7, #0	; 0x0
  60c9a0:	e5943004 	ldr	r3, [r4, #4]
  60c9a4:	e353000e 	cmp	r3, #14	; 0xe
  60c9a8:	ca00000b 	bgt	60c9dc <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x6ec>
  60c9ac:	e2833001 	add	r3, r3, #1	; 0x1
  60c9b0:	e1a00004 	mov	r0, r4
  60c9b4:	e5843004 	str	r3, [r4, #4]
  60c9b8:	e5943000 	ldr	r3, [r4]
  60c9bc:	e1a0e00f 	mov	lr, pc
  60c9c0:	e593f000 	ldr	pc, [r3]
  60c9c4:	e5943000 	ldr	r3, [r4]
  60c9c8:	e1a00004 	mov	r0, r4
  60c9cc:	e1a0e00f 	mov	lr, pc
  60c9d0:	e593f004 	ldr	pc, [r3, #4]
  60c9d4:	e59d3020 	ldr	r3, [sp, #32]
  60c9d8:	e5932004 	ldr	r2, [r3, #4]
  60c9dc:	e2877001 	add	r7, r7, #1	; 0x1
  60c9e0:	e1570002 	cmp	r7, r2
  60c9e4:	baffffed 	blt	60c9a0 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x6b0>
  60c9e8:	e7953006 	ldr	r3, [r5, r6]
  60c9ec:	e28d8050 	add	r8, sp, #80	; 0x50
  60c9f0:	e59f11b4 	ldr	r1, [pc, #436]	; 60cbac <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x8bc>
  60c9f4:	e28da0a0 	add	sl, sp, #160	; 0xa0
  60c9f8:	e1a0200a 	mov	r2, sl
  60c9fc:	e1a00008 	mov	r0, r8
  60ca00:	e5934000 	ldr	r4, [r3]
  60ca04:	e08f1001 	add	r1, pc, r1
  60ca08:	ebf7a18e 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60ca0c:	e1a01008 	mov	r1, r8
  60ca10:	e2844eb1 	add	r4, r4, #2832	; 0xb10
  60ca14:	e28d7080 	add	r7, sp, #128	; 0x80
  60ca18:	e1a00004 	mov	r0, r4
  60ca1c:	ebfaf2eb 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60ca20:	e1a01007 	mov	r1, r7
  60ca24:	e1a04000 	mov	r4, r0
  60ca28:	e59d0050 	ldr	r0, [sp, #80]
  60ca2c:	e240000c 	sub	r0, r0, #12	; 0xc
  60ca30:	ebf7e18a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60ca34:	e59d3020 	ldr	r3, [sp, #32]
  60ca38:	e5932008 	ldr	r2, [r3, #8]
  60ca3c:	e3520000 	cmp	r2, #0	; 0x0
  60ca40:	da000012 	ble	60ca90 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x7a0>
  60ca44:	e3a09000 	mov	r9, #0	; 0x0
  60ca48:	e5943004 	ldr	r3, [r4, #4]
  60ca4c:	e353000e 	cmp	r3, #14	; 0xe
  60ca50:	ca00000b 	bgt	60ca84 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x794>
  60ca54:	e2833001 	add	r3, r3, #1	; 0x1
  60ca58:	e1a00004 	mov	r0, r4
  60ca5c:	e5843004 	str	r3, [r4, #4]
  60ca60:	e5943000 	ldr	r3, [r4]
  60ca64:	e1a0e00f 	mov	lr, pc
  60ca68:	e593f000 	ldr	pc, [r3]
  60ca6c:	e5943000 	ldr	r3, [r4]
  60ca70:	e1a00004 	mov	r0, r4
  60ca74:	e1a0e00f 	mov	lr, pc
  60ca78:	e593f004 	ldr	pc, [r3, #4]
  60ca7c:	e59d3020 	ldr	r3, [sp, #32]
  60ca80:	e5932008 	ldr	r2, [r3, #8]
  60ca84:	e2899001 	add	r9, r9, #1	; 0x1
  60ca88:	e1590002 	cmp	r9, r2
  60ca8c:	baffffed 	blt	60ca48 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x758>
  60ca90:	e7953006 	ldr	r3, [r5, r6]
  60ca94:	e2488004 	sub	r8, r8, #4	; 0x4
  60ca98:	e59f1110 	ldr	r1, [pc, #272]	; 60cbb0 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x8c0>
  60ca9c:	e24a2004 	sub	r2, sl, #4	; 0x4
  60caa0:	e1a00008 	mov	r0, r8
  60caa4:	e5934000 	ldr	r4, [r3]
  60caa8:	e08f1001 	add	r1, pc, r1
  60caac:	ebf7a165 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60cab0:	e1a01008 	mov	r1, r8
  60cab4:	e2844eb1 	add	r4, r4, #2832	; 0xb10
  60cab8:	e1a00004 	mov	r0, r4
  60cabc:	ebfaf2c3 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60cac0:	e2471004 	sub	r1, r7, #4	; 0x4
  60cac4:	e1a04000 	mov	r4, r0
  60cac8:	e59d004c 	ldr	r0, [sp, #76]
  60cacc:	e240000c 	sub	r0, r0, #12	; 0xc
  60cad0:	ebf7e162 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60cad4:	e59d3020 	ldr	r3, [sp, #32]
  60cad8:	e593200c 	ldr	r2, [r3, #12]
  60cadc:	e3520000 	cmp	r2, #0	; 0x0
  60cae0:	da000012 	ble	60cb30 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x840>
  60cae4:	e3a06000 	mov	r6, #0	; 0x0
  60cae8:	e5943004 	ldr	r3, [r4, #4]
  60caec:	e353000e 	cmp	r3, #14	; 0xe
  60caf0:	ca00000b 	bgt	60cb24 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x834>
  60caf4:	e2833001 	add	r3, r3, #1	; 0x1
  60caf8:	e1a00004 	mov	r0, r4
  60cafc:	e5843004 	str	r3, [r4, #4]
  60cb00:	e5943000 	ldr	r3, [r4]
  60cb04:	e1a0e00f 	mov	lr, pc
  60cb08:	e593f000 	ldr	pc, [r3]
  60cb0c:	e5943000 	ldr	r3, [r4]
  60cb10:	e1a00004 	mov	r0, r4
  60cb14:	e1a0e00f 	mov	lr, pc
  60cb18:	e593f004 	ldr	pc, [r3, #4]
  60cb1c:	e59d3020 	ldr	r3, [sp, #32]
  60cb20:	e593200c 	ldr	r2, [r3, #12]
  60cb24:	e2866001 	add	r6, r6, #1	; 0x1
  60cb28:	e1560002 	cmp	r6, r2
  60cb2c:	baffffed 	blt	60cae8 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x7f8>
  60cb30:	ebf950d9 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60cb34:	e59d1018 	ldr	r1, [sp, #24]
  60cb38:	ebf95c62 	bl	463cc8 <_ZNK12StoryManager15UnlockSafeHouseEPKc>
  60cb3c:	ebf950d6 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60cb40:	e59d101c 	ldr	r1, [sp, #28]
  60cb44:	ebf95c5f 	bl	463cc8 <_ZNK12StoryManager15UnlockSafeHouseEPKc>
  60cb48:	e59d0020 	ldr	r0, [sp, #32]
  60cb4c:	e3500000 	cmp	r0, #0	; 0x0
  60cb50:	0a000001 	beq	60cb5c <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x86c>
  60cb54:	e3a01000 	mov	r1, #0	; 0x0
  60cb58:	ebf5fe08 	bl	38c380 <_Z10CustomFreePvi>
  60cb5c:	e59d001c 	ldr	r0, [sp, #28]
  60cb60:	e2471008 	sub	r1, r7, #8	; 0x8
  60cb64:	e240000c 	sub	r0, r0, #12	; 0xc
  60cb68:	ebf7e13c 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60cb6c:	e247100c 	sub	r1, r7, #12	; 0xc
  60cb70:	eaffff07 	b	60c794 <_ZN14ScriptCommands14PlayerSetLevel5setupEv+0x4a4>
  60cb74:	ebf58fac 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  60cb78:	008791a4 	.word	0x008791a4
  60cb7c:	00004038 	.word	0x00004038
  60cb80:	00003748 	.word	0x00003748
  60cb84:	00721364 	.word	0x00721364
  60cb88:	000041b8 	.word	0x000041b8
  60cb8c:	00721284 	.word	0x00721284
  60cb90:	007211cc 	.word	0x007211cc
  60cb94:	00721134 	.word	0x00721134
  60cb98:	00721078 	.word	0x00721078
  60cb9c:	00003058 	.word	0x00003058
  60cba0:	00720ef0 	.word	0x00720ef0
  60cba4:	00720e2c 	.word	0x00720e2c
  60cba8:	00720d98 	.word	0x00720d98
  60cbac:	00720d00 	.word	0x00720d00
  60cbb0:	00720c64 	.word	0x00720c64
