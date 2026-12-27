/* _ZN7Vehicle11applyDamageEiiP11LevelObjecti
 * Vehicle::applyDamage(int, int, LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 188
 * Address: 0x00629384  Size: 0x454
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 188
 * Status: analysis listing
 */

00629384 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti>:
  629384:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  629388:	e1a06003 	mov	r6, r3
  62938c:	e24dd014 	sub	sp, sp, #20	; 0x14
  629390:	e5903000 	ldr	r3, [r0]
  629394:	e1a04000 	mov	r4, r0
  629398:	e1a07001 	mov	r7, r1
  62939c:	e1a05002 	mov	r5, r2
  6293a0:	e1a0e00f 	mov	lr, pc
  6293a4:	e593f098 	ldr	pc, [r3, #152]
  6293a8:	e3500000 	cmp	r0, #0	; 0x0
  6293ac:	1a00004c 	bne	6294e4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x160>
  6293b0:	e59437d0 	ldr	r3, [r4, #2000]
  6293b4:	e3530000 	cmp	r3, #0	; 0x0
  6293b8:	da00000d 	ble	6293f4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x70>
  6293bc:	e59437dc 	ldr	r3, [r4, #2012]
  6293c0:	e5933000 	ldr	r3, [r3]
  6293c4:	e3530000 	cmp	r3, #0	; 0x0
  6293c8:	0a000009 	beq	6293f4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x70>
  6293cc:	e3560000 	cmp	r6, #0	; 0x0
  6293d0:	0a000007 	beq	6293f4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x70>
  6293d4:	e596304c 	ldr	r3, [r6, #76]
  6293d8:	e3a01000 	mov	r1, #0	; 0x0
  6293dc:	e3a00002 	mov	r0, #2	; 0x2
  6293e0:	e1c381d8 	ldrd	r8, [r3, #24]
  6293e4:	e0082000 	and	r2, r8, r0
  6293e8:	e0093001 	and	r3, r9, r1
  6293ec:	e1921003 	orrs	r1, r2, r3
  6293f0:	1a00002d 	bne	6294ac <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x128>
  6293f4:	e355000f 	cmp	r5, #15	; 0xf
  6293f8:	0a000039 	beq	6294e4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x160>
  6293fc:	e3570000 	cmp	r7, #0	; 0x0
  629400:	ba000077 	blt	6295e4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x260>
  629404:	e355000e 	cmp	r5, #14	; 0xe
  629408:	0a000038 	beq	6294f0 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x16c>
  62940c:	e3560000 	cmp	r6, #0	; 0x0
  629410:	0355000d 	cmpeq	r5, #13	; 0xd
  629414:	1a000038 	bne	6294fc <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x178>
  629418:	ee077a90 	fmsr	s15, r7
  62941c:	eef86ae7 	fsitos	s13, s15
  629420:	eddf7ad9 	flds	s15, [pc, #868]
  629424:	e59415d8 	ldr	r1, [r4, #1496]
  629428:	ee071a10 	fmsr	s14, r1
  62942c:	eec66aa7 	fdivs	s13, s13, s15
  629430:	eef77a00 	fconsts	s15, #112
  629434:	ee767aa7 	fadds	s15, s13, s15
  629438:	eeb87ac7 	fsitos	s14, s14
  62943c:	ee677a27 	fmuls	s15, s14, s15
  629440:	eefd7ae7 	ftosizs	s15, s15
  629444:	ee173a90 	fmrs	r3, s15
  629448:	e58435dc 	str	r3, [r4, #1500]
  62944c:	e3550001 	cmp	r5, #1	; 0x1
  629450:	0a000058 	beq	6295b8 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x234>
  629454:	e3550005 	cmp	r5, #5	; 0x5
  629458:	0a00004b 	beq	62958c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x208>
  62945c:	e5d437ee 	ldrb	r3, [r4, #2030]
  629460:	e3530000 	cmp	r3, #0	; 0x0
  629464:	0a000046 	beq	629584 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x200>
  629468:	e355000d 	cmp	r5, #13	; 0xd
  62946c:	908ff105 	addls	pc, pc, r5, lsl #2
  629470:	ea000075 	b	62964c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2c8>
  629474:	ea00009d 	b	6296f0 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x36c>
  629478:	ea000099 	b	6296e4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x360>
  62947c:	ea0000a7 	b	629720 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x39c>
  629480:	ea0000a3 	b	629714 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x390>
  629484:	ea00009f 	b	629708 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x384>
  629488:	ea00009b 	b	6296fc <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x378>
  62948c:	ea0000bb 	b	629780 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x3fc>
  629490:	ea0000b7 	b	629774 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x3f0>
  629494:	ea0000b3 	b	629768 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x3e4>
  629498:	ea0000af 	b	62975c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x3d8>
  62949c:	ea0000ab 	b	629750 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x3cc>
  6294a0:	ea0000a7 	b	629744 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x3c0>
  6294a4:	ea0000a3 	b	629738 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x3b4>
  6294a8:	ea00009f 	b	62972c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x3a8>
  6294ac:	e1a00006 	mov	r0, r6
  6294b0:	ebfd060d 	bl	56acec <_ZNK9Character8isPlayerEv>
  6294b4:	e2508000 	subs	r8, r0, #0	; 0x0
  6294b8:	1affffcd 	bne	6293f4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x70>
  6294bc:	ebf59c04 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  6294c0:	e59437d0 	ldr	r3, [r4, #2000]
  6294c4:	e59628d0 	ldr	r2, [r6, #2256]
  6294c8:	e3530000 	cmp	r3, #0	; 0x0
  6294cc:	c59437dc 	ldrgt	r3, [r4, #2012]
  6294d0:	c5938000 	ldrgt	r8, [r3]
  6294d4:	e59818d0 	ldr	r1, [r8, #2256]
  6294d8:	ebf98310 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  6294dc:	e3500000 	cmp	r0, #0	; 0x0
  6294e0:	0affffc3 	beq	6293f4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x70>
  6294e4:	e3a00000 	mov	r0, #0	; 0x0
  6294e8:	e28dd014 	add	sp, sp, #20	; 0x14
  6294ec:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  6294f0:	e59475e0 	ldr	r7, [r4, #1504]
  6294f4:	e3a03000 	mov	r3, #0	; 0x0
  6294f8:	e58435e0 	str	r3, [r4, #1504]
  6294fc:	e59437d0 	ldr	r3, [r4, #2000]
  629500:	e3530000 	cmp	r3, #0	; 0x0
  629504:	da00003b 	ble	6295f8 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x274>
  629508:	e59437dc 	ldr	r3, [r4, #2012]
  62950c:	e3a01001 	mov	r1, #1	; 0x1
  629510:	e1a00004 	mov	r0, r4
  629514:	e5938000 	ldr	r8, [r3]
  629518:	eb000f39 	bl	62d204 <_ZN7Vehicle11setAttackedEb>
  62951c:	e1a00004 	mov	r0, r4
  629520:	e3a01000 	mov	r1, #0	; 0x0
  629524:	e1a02005 	mov	r2, r5
  629528:	e1a03006 	mov	r3, r6
  62952c:	ebffda7c 	bl	61ff24 <_ZN7Vehicle15damageOccupantsEiiP11LevelObject>
  629530:	e3580000 	cmp	r8, #0	; 0x0
  629534:	0a000037 	beq	629618 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x294>
  629538:	e5983008 	ldr	r3, [r8, #8]
  62953c:	e3130004 	tst	r3, #4	; 0x4
  629540:	0a000037 	beq	629624 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2a0>
  629544:	e5d839b1 	ldrb	r3, [r8, #2481]
  629548:	e3530000 	cmp	r3, #0	; 0x0
  62954c:	0a00003a 	beq	62963c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2b8>
  629550:	e59435dc 	ldr	r3, [r4, #1500]
  629554:	e3530000 	cmp	r3, #0	; 0x0
  629558:	caffffbb 	bgt	62944c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0xc8>
  62955c:	e59f322c 	ldr	r3, [pc, #556]	; 629790 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x40c>
  629560:	e79f3003 	ldr	r3, [pc, r3]
  629564:	e5933000 	ldr	r3, [r3]
  629568:	e1530006 	cmp	r3, r6
  62956c:	1affffb6 	bne	62944c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0xc8>
  629570:	e1a00006 	mov	r0, r6
  629574:	e1a01004 	mov	r1, r4
  629578:	e3a02000 	mov	r2, #0	; 0x0
  62957c:	ebfa1fcb 	bl	4b14b0 <_ZN6Player14onObjectKilledEP11LevelObjecti>
  629580:	eaffffb1 	b	62944c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0xc8>
  629584:	e3a00001 	mov	r0, #1	; 0x1
  629588:	eaffffd6 	b	6294e8 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x164>
  62958c:	e5943000 	ldr	r3, [r4]
  629590:	e1a00004 	mov	r0, r4
  629594:	e1a0e00f 	mov	lr, pc
  629598:	e593f098 	ldr	pc, [r3, #152]
  62959c:	e3500000 	cmp	r0, #0	; 0x0
  6295a0:	0affffad 	beq	62945c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0xd8>
  6295a4:	e5d4356d 	ldrb	r3, [r4, #1389]
  6295a8:	e3530000 	cmp	r3, #0	; 0x0
  6295ac:	030134d6 	movweq	r3, #5334	; 0x14d6
  6295b0:	058435ec 	streq	r3, [r4, #1516]
  6295b4:	eaffffa8 	b	62945c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0xd8>
  6295b8:	e5943000 	ldr	r3, [r4]
  6295bc:	e1a00004 	mov	r0, r4
  6295c0:	e1a0e00f 	mov	lr, pc
  6295c4:	e593f098 	ldr	pc, [r3, #152]
  6295c8:	e3500000 	cmp	r0, #0	; 0x0
  6295cc:	0affffa2 	beq	62945c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0xd8>
  6295d0:	e5d4356d 	ldrb	r3, [r4, #1389]
  6295d4:	e3530000 	cmp	r3, #0	; 0x0
  6295d8:	03013770 	movweq	r3, #6000	; 0x1770
  6295dc:	058435ec 	streq	r3, [r4, #1516]
  6295e0:	eaffff9d 	b	62945c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0xd8>
  6295e4:	e59435e0 	ldr	r3, [r4, #1504]
  6295e8:	e2677000 	rsb	r7, r7, #0	; 0x0
  6295ec:	e0833007 	add	r3, r3, r7
  6295f0:	e58435e0 	str	r3, [r4, #1504]
  6295f4:	eaffff84 	b	62940c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x88>
  6295f8:	e1a00004 	mov	r0, r4
  6295fc:	e3a01001 	mov	r1, #1	; 0x1
  629600:	eb000eff 	bl	62d204 <_ZN7Vehicle11setAttackedEb>
  629604:	e1a00004 	mov	r0, r4
  629608:	e3a01000 	mov	r1, #0	; 0x0
  62960c:	e1a02005 	mov	r2, r5
  629610:	e1a03006 	mov	r3, r6
  629614:	ebffda42 	bl	61ff24 <_ZN7Vehicle15damageOccupantsEiiP11LevelObject>
  629618:	e5948008 	ldr	r8, [r4, #8]
  62961c:	e2188004 	ands	r8, r8, #4	; 0x4
  629620:	1a000005 	bne	62963c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2b8>
  629624:	e1a00004 	mov	r0, r4
  629628:	ebffd970 	bl	61fbf0 <_ZNK7Vehicle13isPlayerInCarEv>
  62962c:	e3500000 	cmp	r0, #0	; 0x0
  629630:	0affffc6 	beq	629550 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x1cc>
  629634:	e3580000 	cmp	r8, #0	; 0x0
  629638:	1affffc1 	bne	629544 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x1c0>
  62963c:	e59435dc 	ldr	r3, [r4, #1500]
  629640:	e0673003 	rsb	r3, r7, r3
  629644:	e58435dc 	str	r3, [r4, #1500]
  629648:	eaffffc1 	b	629554 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x1d0>
  62964c:	e59f6140 	ldr	r6, [pc, #320]	; 629794 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x410>
  629650:	e08f6006 	add	r6, pc, r6
  629654:	e1a01004 	mov	r1, r4
  629658:	e28d000c 	add	r0, sp, #12	; 0xc
  62965c:	ebf6916f 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  629660:	e5943000 	ldr	r3, [r4]
  629664:	e1a00004 	mov	r0, r4
  629668:	e59d800c 	ldr	r8, [sp, #12]
  62966c:	e1a0e00f 	mov	lr, pc
  629670:	e593f094 	ldr	pc, [r3, #148]
  629674:	e5943000 	ldr	r3, [r4]
  629678:	e1a05000 	mov	r5, r0
  62967c:	e1a00004 	mov	r0, r4
  629680:	e1a0e00f 	mov	lr, pc
  629684:	e593f090 	ldr	pc, [r3, #144]
  629688:	e1a03006 	mov	r3, r6
  62968c:	e1a01008 	mov	r1, r8
  629690:	e1a02007 	mov	r2, r7
  629694:	e58d5000 	str	r5, [sp]
  629698:	e58d0004 	str	r0, [sp, #4]
  62969c:	e59f00f4 	ldr	r0, [pc, #244]	; 629798 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x414>
  6296a0:	e08f0000 	add	r0, pc, r0
  6296a4:	eb0b6e17 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  6296a8:	e59d400c 	ldr	r4, [sp, #12]
  6296ac:	e59f30e8 	ldr	r3, [pc, #232]	; 62979c <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x418>
  6296b0:	e244400c 	sub	r4, r4, #12	; 0xc
  6296b4:	e79f3003 	ldr	r3, [pc, r3]
  6296b8:	e1540003 	cmp	r4, r3
  6296bc:	0affffb0 	beq	629584 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x200>
  6296c0:	e2840008 	add	r0, r4, #8	; 0x8
  6296c4:	e3e01000 	mvn	r1, #0	; 0x0
  6296c8:	eb196a04 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  6296cc:	e3500000 	cmp	r0, #0	; 0x0
  6296d0:	caffffab 	bgt	629584 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x200>
  6296d4:	e1a00004 	mov	r0, r4
  6296d8:	ebf58b87 	bl	38c4fc <_Z10GlitchFreePv>
  6296dc:	e3a00001 	mov	r0, #1	; 0x1
  6296e0:	eaffff80 	b	6294e8 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x164>
  6296e4:	e59f60b4 	ldr	r6, [pc, #180]	; 6297a0 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x41c>
  6296e8:	e08f6006 	add	r6, pc, r6
  6296ec:	eaffffd8 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  6296f0:	e59f60ac 	ldr	r6, [pc, #172]	; 6297a4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x420>
  6296f4:	e08f6006 	add	r6, pc, r6
  6296f8:	eaffffd5 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  6296fc:	e59f60a4 	ldr	r6, [pc, #164]	; 6297a8 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x424>
  629700:	e08f6006 	add	r6, pc, r6
  629704:	eaffffd2 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  629708:	e59f609c 	ldr	r6, [pc, #156]	; 6297ac <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x428>
  62970c:	e08f6006 	add	r6, pc, r6
  629710:	eaffffcf 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  629714:	e59f6094 	ldr	r6, [pc, #148]	; 6297b0 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x42c>
  629718:	e08f6006 	add	r6, pc, r6
  62971c:	eaffffcc 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  629720:	e59f608c 	ldr	r6, [pc, #140]	; 6297b4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x430>
  629724:	e08f6006 	add	r6, pc, r6
  629728:	eaffffc9 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  62972c:	e59f6084 	ldr	r6, [pc, #132]	; 6297b8 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x434>
  629730:	e08f6006 	add	r6, pc, r6
  629734:	eaffffc6 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  629738:	e59f607c 	ldr	r6, [pc, #124]	; 6297bc <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x438>
  62973c:	e08f6006 	add	r6, pc, r6
  629740:	eaffffc3 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  629744:	e59f6074 	ldr	r6, [pc, #116]	; 6297c0 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x43c>
  629748:	e08f6006 	add	r6, pc, r6
  62974c:	eaffffc0 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  629750:	e59f606c 	ldr	r6, [pc, #108]	; 6297c4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x440>
  629754:	e08f6006 	add	r6, pc, r6
  629758:	eaffffbd 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  62975c:	e59f6064 	ldr	r6, [pc, #100]	; 6297c8 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x444>
  629760:	e08f6006 	add	r6, pc, r6
  629764:	eaffffba 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  629768:	e59f605c 	ldr	r6, [pc, #92]	; 6297cc <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x448>
  62976c:	e08f6006 	add	r6, pc, r6
  629770:	eaffffb7 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  629774:	e59f6054 	ldr	r6, [pc, #84]	; 6297d0 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x44c>
  629778:	e08f6006 	add	r6, pc, r6
  62977c:	eaffffb4 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  629780:	e59f604c 	ldr	r6, [pc, #76]	; 6297d4 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x450>
  629784:	e08f6006 	add	r6, pc, r6
  629788:	eaffffb1 	b	629654 <_ZN7Vehicle11applyDamageEiiP11LevelObjecti+0x2d0>
  62978c:	c2c80000 	.word	0xc2c80000
  629790:	0085f68c 	.word	0x0085f68c
  629794:	0070efb4 	.word	0x0070efb4
  629798:	0072bdb4 	.word	0x0072bdb4
  62979c:	0085e864 	.word	0x0085e864
  6297a0:	00701d6c 	.word	0x00701d6c
  6297a4:	0072bd08 	.word	0x0072bd08
  6297a8:	0072a9d0 	.word	0x0072a9d0
  6297ac:	0072bd24 	.word	0x0072bd24
  6297b0:	0072bd04 	.word	0x0072bd04
  6297b4:	0070d510 	.word	0x0070d510
  6297b8:	007268fc 	.word	0x007268fc
  6297bc:	0072bcec 	.word	0x0072bcec
  6297c0:	0072bcf4 	.word	0x0072bcf4
  6297c4:	0072bcf0 	.word	0x0072bcf0
  6297c8:	0072bca4 	.word	0x0072bca4
  6297cc:	00724c24 	.word	0x00724c24
  6297d0:	0072bc98 	.word	0x0072bc98
  6297d4:	00724614 	.word	0x00724614
