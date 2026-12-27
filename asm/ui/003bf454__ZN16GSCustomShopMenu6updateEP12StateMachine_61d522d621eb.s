/* _ZN16GSCustomShopMenu6updateEP12StateMachine
 * GSCustomShopMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11393
 * Address: 0x003bf454  Size: 0x28c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11393
 * Status: analysis listing
 */

003bf454 <_ZN16GSCustomShopMenu6updateEP12StateMachine>:
  3bf454:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3bf458:	e59f4260 	ldr	r4, [pc, #608]	; 3bf6c0 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x26c>
  3bf45c:	e59f3260 	ldr	r3, [pc, #608]	; 3bf6c4 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x270>
  3bf460:	e24dd008 	sub	sp, sp, #8	; 0x8
  3bf464:	e08f4004 	add	r4, pc, r4
  3bf468:	e3a02001 	mov	r2, #1	; 0x1
  3bf46c:	e1a05001 	mov	r5, r1
  3bf470:	e1a07000 	mov	r7, r0
  3bf474:	e7943003 	ldr	r3, [r4, r3]
  3bf478:	e5c32000 	strb	r2, [r3]
  3bf47c:	ebff9cba 	bl	3a676c <_ZN7DayTime3GetEv>
  3bf480:	e3a02000 	mov	r2, #0	; 0x0
  3bf484:	e3a0100c 	mov	r1, #12	; 0xc
  3bf488:	eb084bfa 	bl	5d2478 <_ZN7DayTime7setTimeEii>
  3bf48c:	ebff9cb6 	bl	3a676c <_ZN7DayTime3GetEv>
  3bf490:	e5903000 	ldr	r3, [r0]
  3bf494:	e1a08000 	mov	r8, r0
  3bf498:	e5936008 	ldr	r6, [r3, #8]
  3bf49c:	ebff468e 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3bf4a0:	ebff9bfa 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3bf4a4:	e1a02000 	mov	r2, r0
  3bf4a8:	e1a03001 	mov	r3, r1
  3bf4ac:	e1a00008 	mov	r0, r8
  3bf4b0:	e12fff36 	blx	r6
  3bf4b4:	ebff4554 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf4b8:	e5906014 	ldr	r6, [r0, #20]
  3bf4bc:	e1a00005 	mov	r0, r5
  3bf4c0:	e5963000 	ldr	r3, [r6]
  3bf4c4:	e5935008 	ldr	r5, [r3, #8]
  3bf4c8:	ebff9bf0 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3bf4cc:	ec410b16 	vmov	d6, r0, r1
  3bf4d0:	eefd7bc6 	ftosizd	s15, d6
  3bf4d4:	e1a00006 	mov	r0, r6
  3bf4d8:	ee171a90 	fmrs	r1, s15
  3bf4dc:	e12fff35 	blx	r5
  3bf4e0:	ebff4549 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf4e4:	e5d030c8 	ldrb	r3, [r0, #200]
  3bf4e8:	e3530000 	cmp	r3, #0	; 0x0
  3bf4ec:	1a000032 	bne	3bf5bc <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x168>
  3bf4f0:	ebff4545 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf4f4:	e5d050b6 	ldrb	r5, [r0, #182]
  3bf4f8:	e3550000 	cmp	r5, #0	; 0x0
  3bf4fc:	0a000001 	beq	3bf508 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0xb4>
  3bf500:	e28dd008 	add	sp, sp, #8	; 0x8
  3bf504:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3bf508:	ebff453f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf50c:	e5d060c8 	ldrb	r6, [r0, #200]
  3bf510:	e3560000 	cmp	r6, #0	; 0x0
  3bf514:	0a000040 	beq	3bf61c <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x1c8>
  3bf518:	ebff2d76 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bf51c:	eb018e2d 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3bf520:	ebff2d74 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bf524:	eb018e4d 	bl	422e60 <_ZN11CHudManager4lockEv>
  3bf528:	ebff2d72 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bf52c:	eb019493 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3bf530:	e59f3190 	ldr	r3, [pc, #400]	; 3bf6c8 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x274>
  3bf534:	e7943003 	ldr	r3, [r4, r3]
  3bf538:	e5930000 	ldr	r0, [r3]
  3bf53c:	eb05c015 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3bf540:	e59f3184 	ldr	r3, [pc, #388]	; 3bf6cc <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x278>
  3bf544:	e1a01005 	mov	r1, r5
  3bf548:	e7943003 	ldr	r3, [r4, r3]
  3bf54c:	e5933000 	ldr	r3, [r3]
  3bf550:	e1a00003 	mov	r0, r3
  3bf554:	e5933000 	ldr	r3, [r3]
  3bf558:	e1a0e00f 	mov	lr, pc
  3bf55c:	e593f0dc 	ldr	pc, [r3, #220]
  3bf560:	e5d73051 	ldrb	r3, [r7, #81]
  3bf564:	e3530000 	cmp	r3, #0	; 0x0
  3bf568:	1a000045 	bne	3bf684 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x230>
  3bf56c:	e59f515c 	ldr	r5, [pc, #348]	; 3bf6d0 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x27c>
  3bf570:	ebff4659 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3bf574:	ebff9ba1 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3bf578:	e7943005 	ldr	r3, [r4, r5]
  3bf57c:	e5d33000 	ldrb	r3, [r3]
  3bf580:	e3530000 	cmp	r3, #0	; 0x0
  3bf584:	1a000049 	bne	3bf6b0 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x25c>
  3bf588:	e7943005 	ldr	r3, [r4, r5]
  3bf58c:	e3a02000 	mov	r2, #0	; 0x0
  3bf590:	e1a0000d 	mov	r0, sp
  3bf594:	e1a0400d 	mov	r4, sp
  3bf598:	e5c32000 	strb	r2, [r3]
  3bf59c:	eb025fd7 	bl	457500 <_ZN8SaveGameC1Ev>
  3bf5a0:	eb027389 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  3bf5a4:	e1a01000 	mov	r1, r0
  3bf5a8:	e1a0000d 	mov	r0, sp
  3bf5ac:	eb02602d 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  3bf5b0:	e1a0000d 	mov	r0, sp
  3bf5b4:	eb025fec 	bl	45756c <_ZN8SaveGameD1Ev>
  3bf5b8:	eaffffd0 	b	3bf500 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0xac>
  3bf5bc:	ebff4597 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3bf5c0:	e59f110c 	ldr	r1, [pc, #268]	; 3bf6d4 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x280>
  3bf5c4:	e3a02000 	mov	r2, #0	; 0x0
  3bf5c8:	e08f1001 	add	r1, pc, r1
  3bf5cc:	eb065c58 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3bf5d0:	e1a05000 	mov	r5, r0
  3bf5d4:	eb03102c 	bl	48368c <_ZN6Script3runEv>
  3bf5d8:	e1a00005 	mov	r0, r5
  3bf5dc:	e3a01000 	mov	r1, #0	; 0x0
  3bf5e0:	eb030f13 	bl	483234 <_ZN6Script6updateEi>
  3bf5e4:	ebff458d 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3bf5e8:	e59f10e8 	ldr	r1, [pc, #232]	; 3bf6d8 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x284>
  3bf5ec:	e3a02000 	mov	r2, #0	; 0x0
  3bf5f0:	e08f1001 	add	r1, pc, r1
  3bf5f4:	eb065c4e 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3bf5f8:	e1a05000 	mov	r5, r0
  3bf5fc:	eb031022 	bl	48368c <_ZN6Script3runEv>
  3bf600:	e1a00005 	mov	r0, r5
  3bf604:	e3a01000 	mov	r1, #0	; 0x0
  3bf608:	eb030f09 	bl	483234 <_ZN6Script6updateEi>
  3bf60c:	ebff44fe 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf610:	e3a03004 	mov	r3, #4	; 0x4
  3bf614:	e58030e4 	str	r3, [r0, #228]
  3bf618:	eaffffb4 	b	3bf4f0 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x9c>
  3bf61c:	ebff2d35 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bf620:	eb018ce7 	bl	4229c4 <_ZN11CHudManager4showEv>
  3bf624:	ebff2d33 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bf628:	eb019450 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  3bf62c:	ebff2d31 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bf630:	eb018e0d 	bl	422e6c <_ZN11CHudManager6unlockEv>
  3bf634:	e59f308c 	ldr	r3, [pc, #140]	; 3bf6c8 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x274>
  3bf638:	e7943003 	ldr	r3, [r4, r3]
  3bf63c:	e5930000 	ldr	r0, [r3]
  3bf640:	eb05bfd4 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3bf644:	e59f3080 	ldr	r3, [pc, #128]	; 3bf6cc <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x278>
  3bf648:	e1a01006 	mov	r1, r6
  3bf64c:	e7943003 	ldr	r3, [r4, r3]
  3bf650:	e5933000 	ldr	r3, [r3]
  3bf654:	e1a00003 	mov	r0, r3
  3bf658:	e5933000 	ldr	r3, [r3]
  3bf65c:	e1a0e00f 	mov	lr, pc
  3bf660:	e593f0e0 	ldr	pc, [r3, #224]
  3bf664:	e59f3070 	ldr	r3, [pc, #112]	; 3bf6dc <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x288>
  3bf668:	e3a01001 	mov	r1, #1	; 0x1
  3bf66c:	e7943003 	ldr	r3, [r4, r3]
  3bf670:	e5930000 	ldr	r0, [r3]
  3bf674:	ebff6637 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3bf678:	e5d73051 	ldrb	r3, [r7, #81]
  3bf67c:	e3530000 	cmp	r3, #0	; 0x0
  3bf680:	0affffb9 	beq	3bf56c <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x118>
  3bf684:	e3a03000 	mov	r3, #0	; 0x0
  3bf688:	e59f5040 	ldr	r5, [pc, #64]	; 3bf6d0 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x27c>
  3bf68c:	e5c73051 	strb	r3, [r7, #81]
  3bf690:	ebff4611 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3bf694:	ebff9b59 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3bf698:	ebff460f 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3bf69c:	ebff9b57 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3bf6a0:	e7943005 	ldr	r3, [r4, r5]
  3bf6a4:	e5d33000 	ldrb	r3, [r3]
  3bf6a8:	e3530000 	cmp	r3, #0	; 0x0
  3bf6ac:	0affffb5 	beq	3bf588 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x134>
  3bf6b0:	ebff44d5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf6b4:	e5900018 	ldr	r0, [r0, #24]
  3bf6b8:	eb080cca 	bl	5c29e8 <_ZN16InGameMenuLayout9setCameraEv>
  3bf6bc:	eaffffb1 	b	3bf588 <_ZN16GSCustomShopMenu6updateEP12StateMachine+0x134>
  3bf6c0:	00ac6040 	.word	0x00ac6040
  3bf6c4:	00000814 	.word	0x00000814
  3bf6c8:	00000654 	.word	0x00000654
  3bf6cc:	00003748 	.word	0x00003748
  3bf6d0:	00003d30 	.word	0x00003d30
  3bf6d4:	0096dfd8 	.word	0x0096dfd8
  3bf6d8:	0096b100 	.word	0x0096b100
  3bf6dc:	000047e0 	.word	0x000047e0
