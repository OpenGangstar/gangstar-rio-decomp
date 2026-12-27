/* _ZN15GSCarRentalMenu6updateEP12StateMachine
 * GSCarRentalMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25230
 * Address: 0x003ba3e0  Size: 0x3f8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25230
 * Status: analysis listing
 */

003ba3e0 <_ZN15GSCarRentalMenu6updateEP12StateMachine>:
  3ba3e0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  3ba3e4:	e5d07008 	ldrb	r7, [r0, #8]
  3ba3e8:	e59f43c0 	ldr	r4, [pc, #960]	; 3ba7b0 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3d0>
  3ba3ec:	e24dd064 	sub	sp, sp, #100	; 0x64
  3ba3f0:	e3570000 	cmp	r7, #0	; 0x0
  3ba3f4:	e1a05000 	mov	r5, r0
  3ba3f8:	e08f4004 	add	r4, pc, r4
  3ba3fc:	e1a06001 	mov	r6, r1
  3ba400:	0a000065 	beq	3ba59c <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x1bc>
  3ba404:	e59f73a8 	ldr	r7, [pc, #936]	; 3ba7b4 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3d4>
  3ba408:	e3073af0 	movw	r3, #31472	; 0x7af0
  3ba40c:	e3403001 	movt	r3, #1	; 0x1
  3ba410:	e7942007 	ldr	r2, [r4, r7]
  3ba414:	e5922000 	ldr	r2, [r2]
  3ba418:	e7923003 	ldr	r3, [r2, r3]
  3ba41c:	e5933010 	ldr	r3, [r3, #16]
  3ba420:	e5938018 	ldr	r8, [r3, #24]
  3ba424:	e3580000 	cmp	r8, #0	; 0x0
  3ba428:	0a000008 	beq	3ba450 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x70>
  3ba42c:	e5983000 	ldr	r3, [r8]
  3ba430:	e1a00001 	mov	r0, r1
  3ba434:	e593a0c0 	ldr	sl, [r3, #192]
  3ba438:	ebffb014 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3ba43c:	ec410b16 	vmov	d6, r0, r1
  3ba440:	eefd7bc6 	ftosizd	s15, d6
  3ba444:	e1a00008 	mov	r0, r8
  3ba448:	ee171a90 	fmrs	r1, s15
  3ba44c:	e12fff3a 	blx	sl
  3ba450:	ebffb0c5 	bl	3a676c <_ZN7DayTime3GetEv>
  3ba454:	e3a02000 	mov	r2, #0	; 0x0
  3ba458:	e3a0100c 	mov	r1, #12	; 0xc
  3ba45c:	eb086005 	bl	5d2478 <_ZN7DayTime7setTimeEii>
  3ba460:	ebffb0c1 	bl	3a676c <_ZN7DayTime3GetEv>
  3ba464:	e5903000 	ldr	r3, [r0]
  3ba468:	e1a0a000 	mov	sl, r0
  3ba46c:	e5938008 	ldr	r8, [r3, #8]
  3ba470:	ebff5a99 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3ba474:	ebffb005 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3ba478:	e1a02000 	mov	r2, r0
  3ba47c:	e1a03001 	mov	r3, r1
  3ba480:	e1a0000a 	mov	r0, sl
  3ba484:	e12fff38 	blx	r8
  3ba488:	ebff595f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba48c:	e5908028 	ldr	r8, [r0, #40]
  3ba490:	e1a00006 	mov	r0, r6
  3ba494:	e5983000 	ldr	r3, [r8]
  3ba498:	e5936008 	ldr	r6, [r3, #8]
  3ba49c:	ebffaffb 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3ba4a0:	ec410b16 	vmov	d6, r0, r1
  3ba4a4:	eefd7bc6 	ftosizd	s15, d6
  3ba4a8:	e1a00008 	mov	r0, r8
  3ba4ac:	ee171a90 	fmrs	r1, s15
  3ba4b0:	e12fff36 	blx	r6
  3ba4b4:	ebff5954 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba4b8:	e5d030c8 	ldrb	r3, [r0, #200]
  3ba4bc:	e3530000 	cmp	r3, #0	; 0x0
  3ba4c0:	1a00005e 	bne	3ba640 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x260>
  3ba4c4:	ebff5950 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba4c8:	e5d060b6 	ldrb	r6, [r0, #182]
  3ba4cc:	e3560000 	cmp	r6, #0	; 0x0
  3ba4d0:	0a000001 	beq	3ba4dc <_ZN15GSCarRentalMenu6updateEP12StateMachine+0xfc>
  3ba4d4:	e28dd064 	add	sp, sp, #100	; 0x64
  3ba4d8:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  3ba4dc:	ebff594a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba4e0:	e5d080c8 	ldrb	r8, [r0, #200]
  3ba4e4:	e3580000 	cmp	r8, #0	; 0x0
  3ba4e8:	0a00006c 	beq	3ba6a0 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x2c0>
  3ba4ec:	ebff4181 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ba4f0:	eb01a238 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3ba4f4:	ebff417f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ba4f8:	eb01a258 	bl	422e60 <_ZN11CHudManager4lockEv>
  3ba4fc:	ebff417d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ba500:	eb01a89e 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3ba504:	e59f32ac 	ldr	r3, [pc, #684]	; 3ba7b8 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3d8>
  3ba508:	e7943003 	ldr	r3, [r4, r3]
  3ba50c:	e5930000 	ldr	r0, [r3]
  3ba510:	eb05d420 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3ba514:	e59f32a0 	ldr	r3, [pc, #672]	; 3ba7bc <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3dc>
  3ba518:	e1a01006 	mov	r1, r6
  3ba51c:	e7943003 	ldr	r3, [r4, r3]
  3ba520:	e5933000 	ldr	r3, [r3]
  3ba524:	e1a00003 	mov	r0, r3
  3ba528:	e5933000 	ldr	r3, [r3]
  3ba52c:	e1a0e00f 	mov	lr, pc
  3ba530:	e593f0dc 	ldr	pc, [r3, #220]
  3ba534:	e5d53020 	ldrb	r3, [r5, #32]
  3ba538:	e3530000 	cmp	r3, #0	; 0x0
  3ba53c:	1a00006e 	bne	3ba6fc <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x31c>
  3ba540:	e59f6278 	ldr	r6, [pc, #632]	; 3ba7c0 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3e0>
  3ba544:	ebff5a64 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3ba548:	ebffafac 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3ba54c:	e7943006 	ldr	r3, [r4, r6]
  3ba550:	e5d33000 	ldrb	r3, [r3]
  3ba554:	e3530000 	cmp	r3, #0	; 0x0
  3ba558:	0a000002 	beq	3ba568 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x188>
  3ba55c:	ebff592a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba560:	e5900018 	ldr	r0, [r0, #24]
  3ba564:	eb08211f 	bl	5c29e8 <_ZN16InGameMenuLayout9setCameraEv>
  3ba568:	e28d5058 	add	r5, sp, #88	; 0x58
  3ba56c:	e1a00005 	mov	r0, r5
  3ba570:	eb0273e2 	bl	457500 <_ZN8SaveGameC1Ev>
  3ba574:	eb028794 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  3ba578:	e1a01000 	mov	r1, r0
  3ba57c:	e1a00005 	mov	r0, r5
  3ba580:	eb027438 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  3ba584:	e7943006 	ldr	r3, [r4, r6]
  3ba588:	e3a02000 	mov	r2, #0	; 0x0
  3ba58c:	e1a00005 	mov	r0, r5
  3ba590:	e5c32000 	strb	r2, [r3]
  3ba594:	eb0273f4 	bl	45756c <_ZN8SaveGameD1Ev>
  3ba598:	eaffffcd 	b	3ba4d4 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0xf4>
  3ba59c:	ebff591a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba5a0:	e5d030bc 	ldrb	r3, [r0, #188]
  3ba5a4:	e3530000 	cmp	r3, #0	; 0x0
  3ba5a8:	0affffc9 	beq	3ba4d4 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0xf4>
  3ba5ac:	ebff5916 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba5b0:	e59030c0 	ldr	r3, [r0, #192]
  3ba5b4:	e3530002 	cmp	r3, #2	; 0x2
  3ba5b8:	0a000054 	beq	3ba710 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x330>
  3ba5bc:	ebff59db 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3ba5c0:	e59f21fc 	ldr	r2, [pc, #508]	; 3ba7c4 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3e4>
  3ba5c4:	e28d5008 	add	r5, sp, #8	; 0x8
  3ba5c8:	e1a03007 	mov	r3, r7
  3ba5cc:	e08f2002 	add	r2, pc, r2
  3ba5d0:	e1a01000 	mov	r1, r0
  3ba5d4:	e1a00005 	mov	r0, r5
  3ba5d8:	eb017ef0 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3ba5dc:	e1a00005 	mov	r0, r5
  3ba5e0:	eb157884 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3ba5e4:	ebff4143 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ba5e8:	eb01a0f5 	bl	4229c4 <_ZN11CHudManager4showEv>
  3ba5ec:	ebff4141 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ba5f0:	eb01a85e 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  3ba5f4:	ebff413f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ba5f8:	eb01a21b 	bl	422e6c <_ZN11CHudManager6unlockEv>
  3ba5fc:	e59f31b4 	ldr	r3, [pc, #436]	; 3ba7b8 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3d8>
  3ba600:	e7943003 	ldr	r3, [r4, r3]
  3ba604:	e5930000 	ldr	r0, [r3]
  3ba608:	eb05d3e2 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3ba60c:	e59f31a0 	ldr	r3, [pc, #416]	; 3ba7b4 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3d4>
  3ba610:	e3a01001 	mov	r1, #1	; 0x1
  3ba614:	e7943003 	ldr	r3, [r4, r3]
  3ba618:	e5930000 	ldr	r0, [r3]
  3ba61c:	ebff7a4d 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3ba620:	ebff5a2d 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3ba624:	ebffaf75 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3ba628:	ebff58f7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba62c:	e3a03000 	mov	r3, #0	; 0x0
  3ba630:	e5c030f8 	strb	r3, [r0, #248]
  3ba634:	e5c030bc 	strb	r3, [r0, #188]
  3ba638:	e58030c0 	str	r3, [r0, #192]
  3ba63c:	eaffffa4 	b	3ba4d4 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0xf4>
  3ba640:	ebff5976 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3ba644:	e59f117c 	ldr	r1, [pc, #380]	; 3ba7c8 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3e8>
  3ba648:	e3a02000 	mov	r2, #0	; 0x0
  3ba64c:	e08f1001 	add	r1, pc, r1
  3ba650:	eb067037 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3ba654:	e1a06000 	mov	r6, r0
  3ba658:	eb03240b 	bl	48368c <_ZN6Script3runEv>
  3ba65c:	e1a00006 	mov	r0, r6
  3ba660:	e3a01000 	mov	r1, #0	; 0x0
  3ba664:	eb0322f2 	bl	483234 <_ZN6Script6updateEi>
  3ba668:	ebff596c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3ba66c:	e59f1158 	ldr	r1, [pc, #344]	; 3ba7cc <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3ec>
  3ba670:	e3a02000 	mov	r2, #0	; 0x0
  3ba674:	e08f1001 	add	r1, pc, r1
  3ba678:	eb06702d 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3ba67c:	e1a06000 	mov	r6, r0
  3ba680:	eb032401 	bl	48368c <_ZN6Script3runEv>
  3ba684:	e1a00006 	mov	r0, r6
  3ba688:	e3a01000 	mov	r1, #0	; 0x0
  3ba68c:	eb0322e8 	bl	483234 <_ZN6Script6updateEi>
  3ba690:	ebff58dd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba694:	e3a03004 	mov	r3, #4	; 0x4
  3ba698:	e58030e4 	str	r3, [r0, #228]
  3ba69c:	eaffff88 	b	3ba4c4 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0xe4>
  3ba6a0:	ebff4114 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ba6a4:	eb01a0c6 	bl	4229c4 <_ZN11CHudManager4showEv>
  3ba6a8:	ebff4112 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ba6ac:	eb01a82f 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  3ba6b0:	ebff4110 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ba6b4:	eb01a1ec 	bl	422e6c <_ZN11CHudManager6unlockEv>
  3ba6b8:	e59f30f8 	ldr	r3, [pc, #248]	; 3ba7b8 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3d8>
  3ba6bc:	e7943003 	ldr	r3, [r4, r3]
  3ba6c0:	e5930000 	ldr	r0, [r3]
  3ba6c4:	eb05d3b3 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3ba6c8:	e59f30ec 	ldr	r3, [pc, #236]	; 3ba7bc <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3dc>
  3ba6cc:	e1a01008 	mov	r1, r8
  3ba6d0:	e7943003 	ldr	r3, [r4, r3]
  3ba6d4:	e5933000 	ldr	r3, [r3]
  3ba6d8:	e1a00003 	mov	r0, r3
  3ba6dc:	e5933000 	ldr	r3, [r3]
  3ba6e0:	e1a0e00f 	mov	lr, pc
  3ba6e4:	e593f0e0 	ldr	pc, [r3, #224]
  3ba6e8:	e7943007 	ldr	r3, [r4, r7]
  3ba6ec:	e3a01001 	mov	r1, #1	; 0x1
  3ba6f0:	e5930000 	ldr	r0, [r3]
  3ba6f4:	ebff7a17 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3ba6f8:	eaffff8d 	b	3ba534 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x154>
  3ba6fc:	e3a03000 	mov	r3, #0	; 0x0
  3ba700:	e5c53020 	strb	r3, [r5, #32]
  3ba704:	ebff59f4 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3ba708:	ebffaf3c 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3ba70c:	eaffff8b 	b	3ba540 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x160>
  3ba710:	ebff5986 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3ba714:	e59f20b4 	ldr	r2, [pc, #180]	; 3ba7d0 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3f0>
  3ba718:	e28d6030 	add	r6, sp, #48	; 0x30
  3ba71c:	e1a03007 	mov	r3, r7
  3ba720:	e08f2002 	add	r2, pc, r2
  3ba724:	e1a01000 	mov	r1, r0
  3ba728:	e1a00006 	mov	r0, r6
  3ba72c:	eb017e9b 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3ba730:	e1a00006 	mov	r0, r6
  3ba734:	eb15782f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3ba738:	e59f3094 	ldr	r3, [pc, #148]	; 3ba7d4 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3f4>
  3ba73c:	e595100c 	ldr	r1, [r5, #12]
  3ba740:	e7940003 	ldr	r0, [r4, r3]
  3ba744:	eb0296ed 	bl	460300 <_ZN18AchievementManager12recordRepairEi>
  3ba748:	e59f306c 	ldr	r3, [pc, #108]	; 3ba7bc <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x3dc>
  3ba74c:	e595100c 	ldr	r1, [r5, #12]
  3ba750:	e7948003 	ldr	r8, [r4, r3]
  3ba754:	e5980000 	ldr	r0, [r8]
  3ba758:	eb03eab6 	bl	4b5238 <_ZN6Player7subCashEi>
  3ba75c:	e1a01007 	mov	r1, r7
  3ba760:	e5950018 	ldr	r0, [r5, #24]
  3ba764:	eb09bc1b 	bl	6297d8 <_ZN7Vehicle6repairEb>
  3ba768:	eb21d92c 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  3ba76c:	e5983000 	ldr	r3, [r8]
  3ba770:	e5952018 	ldr	r2, [r5, #24]
  3ba774:	e595500c 	ldr	r5, [r5, #12]
  3ba778:	e593767c 	ldr	r7, [r3, #1660]
  3ba77c:	e59283a8 	ldr	r8, [r2, #936]
  3ba780:	e2877001 	add	r7, r7, #1	; 0x1
  3ba784:	e1a06000 	mov	r6, r0
  3ba788:	e1a00003 	mov	r0, r3
  3ba78c:	eb03eae8 	bl	4b5334 <_ZN6Player7getCashEv>
  3ba790:	e1a02008 	mov	r2, r8
  3ba794:	e1a03007 	mov	r3, r7
  3ba798:	e3021337 	movw	r1, #9015	; 0x2337
  3ba79c:	e58d5000 	str	r5, [sp]
  3ba7a0:	e58d0004 	str	r0, [sp, #4]
  3ba7a4:	e1a00006 	mov	r0, r6
  3ba7a8:	eb018ca9 	bl	41da54 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x523c>
  3ba7ac:	eaffff8c 	b	3ba5e4 <_ZN15GSCarRentalMenu6updateEP12StateMachine+0x204>
  3ba7b0:	00acb0ac 	.word	0x00acb0ac
  3ba7b4:	000047e0 	.word	0x000047e0
  3ba7b8:	00000654 	.word	0x00000654
  3ba7bc:	00003748 	.word	0x00003748
  3ba7c0:	00003d30 	.word	0x00003d30
  3ba7c4:	00972d40 	.word	0x00972d40
  3ba7c8:	00972d2c 	.word	0x00972d2c
  3ba7cc:	0097007c 	.word	0x0097007c
  3ba7d0:	00972c6c 	.word	0x00972c6c
  3ba7d4:	00001670 	.word	0x00001670
