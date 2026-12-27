/* _ZNK9Character21getClosestVehicleFromEb
 * Character::getClosestVehicleFrom(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 225
 * Address: 0x00581380  Size: 0x370
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 225
 * Status: analysis listing
 */

00581380 <_ZNK9Character21getClosestVehicleFromEb>:
  581380:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  581384:	ed2d8b02 	vstmdb	sp!, {d8}
  581388:	e1a06000 	mov	r6, r0
  58138c:	e24dd074 	sub	sp, sp, #116	; 0x74
  581390:	e1a0b001 	mov	fp, r1
  581394:	e28d8060 	add	r8, sp, #96	; 0x60
  581398:	e1a01006 	mov	r1, r6
  58139c:	e1a00008 	mov	r0, r8
  5813a0:	e5963000 	ldr	r3, [r6]
  5813a4:	e1a0e00f 	mov	lr, pc
  5813a8:	e593f06c 	ldr	pc, [r3, #108]
  5813ac:	e596000c 	ldr	r0, [r6, #12]
  5813b0:	e3a01000 	mov	r1, #0	; 0x0
  5813b4:	e59f7328 	ldr	r7, [pc, #808]	; 5816e4 <_ZNK9Character21getClosestVehicleFromEb+0x364>
  5813b8:	eb017248 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  5813bc:	e08f7007 	add	r7, pc, r7
  5813c0:	e2504000 	subs	r4, r0, #0	; 0x0
  5813c4:	0a0000ba 	beq	5816b4 <_ZNK9Character21getClosestVehicleFromEb+0x334>
  5813c8:	e59f0318 	ldr	r0, [pc, #792]	; 5816e8 <_ZNK9Character21getClosestVehicleFromEb+0x368>
  5813cc:	e3a05000 	mov	r5, #0	; 0x0
  5813d0:	e59fa314 	ldr	sl, [pc, #788]	; 5816ec <_ZNK9Character21getClosestVehicleFromEb+0x36c>
  5813d4:	e28d9054 	add	r9, sp, #84	; 0x54
  5813d8:	e58d002c 	str	r0, [sp, #44]
  5813dc:	ea000002 	b	5813ec <_ZNK9Character21getClosestVehicleFromEb+0x6c>
  5813e0:	e5944014 	ldr	r4, [r4, #20]
  5813e4:	e3540000 	cmp	r4, #0	; 0x0
  5813e8:	0a000061 	beq	581574 <_ZNK9Character21getClosestVehicleFromEb+0x1f4>
  5813ec:	e594304c 	ldr	r3, [r4, #76]
  5813f0:	e5d33020 	ldrb	r3, [r3, #32]
  5813f4:	e3530000 	cmp	r3, #0	; 0x0
  5813f8:	0afffff8 	beq	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  5813fc:	e5943000 	ldr	r3, [r4]
  581400:	e1a00004 	mov	r0, r4
  581404:	e1a0e00f 	mov	lr, pc
  581408:	e593f098 	ldr	pc, [r3, #152]
  58140c:	e3500000 	cmp	r0, #0	; 0x0
  581410:	1afffff2 	bne	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  581414:	e5943184 	ldr	r3, [r4, #388]
  581418:	e3530000 	cmp	r3, #0	; 0x0
  58141c:	0affffef 	beq	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  581420:	e5943000 	ldr	r3, [r4]
  581424:	e1a00004 	mov	r0, r4
  581428:	e1a0e00f 	mov	lr, pc
  58142c:	e593f098 	ldr	pc, [r3, #152]
  581430:	e3500000 	cmp	r0, #0	; 0x0
  581434:	1affffe9 	bne	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  581438:	e1a00004 	mov	r0, r4
  58143c:	ebf92976 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  581440:	e3500000 	cmp	r0, #0	; 0x0
  581444:	0a000002 	beq	581454 <_ZNK9Character21getClosestVehicleFromEb+0xd4>
  581448:	e5963840 	ldr	r3, [r6, #2112]
  58144c:	e1540003 	cmp	r4, r3
  581450:	1affffe2 	bne	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  581454:	e594304c 	ldr	r3, [r4, #76]
  581458:	e5933010 	ldr	r3, [r3, #16]
  58145c:	e3530007 	cmp	r3, #7	; 0x7
  581460:	0affffde 	beq	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  581464:	e3530006 	cmp	r3, #6	; 0x6
  581468:	0affffdc 	beq	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  58146c:	e59427d0 	ldr	r2, [r4, #2000]
  581470:	e3520000 	cmp	r2, #0	; 0x0
  581474:	da000044 	ble	58158c <_ZNK9Character21getClosestVehicleFromEb+0x20c>
  581478:	e59437dc 	ldr	r3, [r4, #2012]
  58147c:	e5933000 	ldr	r3, [r3]
  581480:	e3530000 	cmp	r3, #0	; 0x0
  581484:	0a000040 	beq	58158c <_ZNK9Character21getClosestVehicleFromEb+0x20c>
  581488:	e797300a 	ldr	r3, [r7, sl]
  58148c:	e5933010 	ldr	r3, [r3, #16]
  581490:	e5961050 	ldr	r1, [r6, #80]
  581494:	e1a00301 	lsl	r0, r1, #6
  581498:	e0401181 	sub	r1, r0, r1, lsl #3
  58149c:	e0831001 	add	r1, r3, r1
  5814a0:	e591c028 	ldr	ip, [r1, #40]
  5814a4:	e5911024 	ldr	r1, [r1, #36]
  5814a8:	e151000c 	cmp	r1, ip
  5814ac:	0a000002 	beq	5814bc <_ZNK9Character21getClosestVehicleFromEb+0x13c>
  5814b0:	e5910000 	ldr	r0, [r1]
  5814b4:	e3500000 	cmp	r0, #0	; 0x0
  5814b8:	aaffffc8 	bge	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  5814bc:	e35b0000 	cmp	fp, #0	; 0x0
  5814c0:	1affffc6 	bne	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  5814c4:	e3520000 	cmp	r2, #0	; 0x0
  5814c8:	e59d002c 	ldr	r0, [sp, #44]
  5814cc:	d58db024 	strle	fp, [sp, #36]
  5814d0:	c59427dc 	ldrgt	r2, [r4, #2012]
  5814d4:	c5922000 	ldrgt	r2, [r2]
  5814d8:	c58d2024 	strgt	r2, [sp, #36]
  5814dc:	e7972000 	ldr	r2, [r7, r0]
  5814e0:	e59d0024 	ldr	r0, [sp, #36]
  5814e4:	e5922000 	ldr	r2, [r2]
  5814e8:	e1520000 	cmp	r2, r0
  5814ec:	0affffbb 	beq	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  5814f0:	e15c0001 	cmp	ip, r1
  5814f4:	0a00000d 	beq	581530 <_ZNK9Character21getClosestVehicleFromEb+0x1b0>
  5814f8:	e5912000 	ldr	r2, [r1]
  5814fc:	e3520000 	cmp	r2, #0	; 0x0
  581500:	ba00000a 	blt	581530 <_ZNK9Character21getClosestVehicleFromEb+0x1b0>
  581504:	e5942050 	ldr	r2, [r4, #80]
  581508:	e1a01302 	lsl	r1, r2, #6
  58150c:	e0412182 	sub	r2, r1, r2, lsl #3
  581510:	e0833002 	add	r3, r3, r2
  581514:	e5932028 	ldr	r2, [r3, #40]
  581518:	e5933024 	ldr	r3, [r3, #36]
  58151c:	e1530002 	cmp	r3, r2
  581520:	0affffae 	beq	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  581524:	e5933000 	ldr	r3, [r3]
  581528:	e3530000 	cmp	r3, #0	; 0x0
  58152c:	baffffab 	blt	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  581530:	e5943000 	ldr	r3, [r4]
  581534:	e1a00009 	mov	r0, r9
  581538:	e1a01004 	mov	r1, r4
  58153c:	e1a0e00f 	mov	lr, pc
  581540:	e593f06c 	ldr	pc, [r3, #108]
  581544:	e1a00009 	mov	r0, r9
  581548:	e1a01008 	mov	r1, r8
  58154c:	ebf9ce1f 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  581550:	e3550000 	cmp	r5, #0	; 0x0
  581554:	ee070a90 	fmsr	s15, r0
  581558:	0a000002 	beq	581568 <_ZNK9Character21getClosestVehicleFromEb+0x1e8>
  58155c:	eeb48ae7 	fcmpes	s16, s15
  581560:	eef1fa10 	fmstat
  581564:	daffff9d 	ble	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  581568:	e1a05004 	mov	r5, r4
  58156c:	eeb08a67 	fcpys	s16, s15
  581570:	eaffff9a 	b	5813e0 <_ZNK9Character21getClosestVehicleFromEb+0x60>
  581574:	e3550000 	cmp	r5, #0	; 0x0
  581578:	1a00001a 	bne	5815e8 <_ZNK9Character21getClosestVehicleFromEb+0x268>
  58157c:	e1a00005 	mov	r0, r5
  581580:	e28dd074 	add	sp, sp, #116	; 0x74
  581584:	ecbd8b02 	vldmia	sp!, {d8}
  581588:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  58158c:	e59434e4 	ldr	r3, [r4, #1252]
  581590:	e3530000 	cmp	r3, #0	; 0x0
  581594:	0a000048 	beq	5816bc <_ZNK9Character21getClosestVehicleFromEb+0x33c>
  581598:	e5931050 	ldr	r1, [r3, #80]
  58159c:	e797300a 	ldr	r3, [r7, sl]
  5815a0:	e1a00301 	lsl	r0, r1, #6
  5815a4:	e5933010 	ldr	r3, [r3, #16]
  5815a8:	e0401181 	sub	r1, r0, r1, lsl #3
  5815ac:	e0831001 	add	r1, r3, r1
  5815b0:	e5910028 	ldr	r0, [r1, #40]
  5815b4:	e5911024 	ldr	r1, [r1, #36]
  5815b8:	e1510000 	cmp	r1, r0
  5815bc:	0a000002 	beq	5815cc <_ZNK9Character21getClosestVehicleFromEb+0x24c>
  5815c0:	e5911000 	ldr	r1, [r1]
  5815c4:	e3510000 	cmp	r1, #0	; 0x0
  5815c8:	aaffffb0 	bge	581490 <_ZNK9Character21getClosestVehicleFromEb+0x110>
  5815cc:	e5962050 	ldr	r2, [r6, #80]
  5815d0:	e1a01302 	lsl	r1, r2, #6
  5815d4:	e0412182 	sub	r2, r1, r2, lsl #3
  5815d8:	e0831002 	add	r1, r3, r2
  5815dc:	e591c028 	ldr	ip, [r1, #40]
  5815e0:	e5911024 	ldr	r1, [r1, #36]
  5815e4:	eaffffc1 	b	5814f0 <_ZNK9Character21getClosestVehicleFromEb+0x170>
  5815e8:	e28d7048 	add	r7, sp, #72	; 0x48
  5815ec:	e1a01006 	mov	r1, r6
  5815f0:	e1a00007 	mov	r0, r7
  5815f4:	e5963000 	ldr	r3, [r6]
  5815f8:	e1a0e00f 	mov	lr, pc
  5815fc:	e593f06c 	ldr	pc, [r3, #108]
  581600:	e28d003c 	add	r0, sp, #60	; 0x3c
  581604:	e1a01005 	mov	r1, r5
  581608:	e5953000 	ldr	r3, [r5]
  58160c:	e1a0e00f 	mov	lr, pc
  581610:	e593f06c 	ldr	pc, [r3, #108]
  581614:	eddd6a11 	flds	s13, [sp, #68]
  581618:	eddd7a14 	flds	s15, [sp, #80]
  58161c:	ed9f7a2f 	flds	s14, [pc, #188]
  581620:	ee777a87 	fadds	s15, s15, s14
  581624:	ed9d6a0f 	flds	s12, [sp, #60]
  581628:	eddd5a10 	flds	s11, [sp, #64]
  58162c:	e1a03004 	mov	r3, r4
  581630:	e1a00006 	mov	r0, r6
  581634:	e1a01007 	mov	r1, r7
  581638:	e28d2030 	add	r2, sp, #48	; 0x30
  58163c:	e3a0c001 	mov	ip, #1	; 0x1
  581640:	e58d406c 	str	r4, [sp, #108]
  581644:	e58dc008 	str	ip, [sp, #8]
  581648:	e28dc06c 	add	ip, sp, #108	; 0x6c
  58164c:	e58d4000 	str	r4, [sp]
  581650:	e58dc014 	str	ip, [sp, #20]
  581654:	e58d4004 	str	r4, [sp, #4]
  581658:	e58d400c 	str	r4, [sp, #12]
  58165c:	ee367a87 	fadds	s14, s13, s14
  581660:	edcd7a14 	fsts	s15, [sp, #80]
  581664:	eddd6a12 	flds	s13, [sp, #72]
  581668:	e58d4010 	str	r4, [sp, #16]
  58166c:	e58d4018 	str	r4, [sp, #24]
  581670:	ee366a66 	fsubs	s12, s12, s13
  581674:	eddd6a13 	flds	s13, [sp, #76]
  581678:	ed8d7a11 	fsts	s14, [sp, #68]
  58167c:	ee756ae6 	fsubs	s13, s11, s13
  581680:	ed8d6a0c 	fsts	s12, [sp, #48]
  581684:	ee777a67 	fsubs	s15, s14, s15
  581688:	edcd6a0d 	fsts	s13, [sp, #52]
  58168c:	edcd7a0e 	fsts	s15, [sp, #56]
  581690:	ebf92ccf 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  581694:	e59d306c 	ldr	r3, [sp, #108]
  581698:	e3530000 	cmp	r3, #0	; 0x0
  58169c:	0a000004 	beq	5816b4 <_ZNK9Character21getClosestVehicleFromEb+0x334>
  5816a0:	e5933020 	ldr	r3, [r3, #32]
  5816a4:	e59330a4 	ldr	r3, [r3, #164]
  5816a8:	e5933000 	ldr	r3, [r3]
  5816ac:	e1530005 	cmp	r3, r5
  5816b0:	0affffb1 	beq	58157c <_ZNK9Character21getClosestVehicleFromEb+0x1fc>
  5816b4:	e3a05000 	mov	r5, #0	; 0x0
  5816b8:	eaffffaf 	b	58157c <_ZNK9Character21getClosestVehicleFromEb+0x1fc>
  5816bc:	e5962050 	ldr	r2, [r6, #80]
  5816c0:	e797300a 	ldr	r3, [r7, sl]
  5816c4:	e1a01302 	lsl	r1, r2, #6
  5816c8:	e5933010 	ldr	r3, [r3, #16]
  5816cc:	e0412182 	sub	r2, r1, r2, lsl #3
  5816d0:	e0831002 	add	r1, r3, r2
  5816d4:	e591c028 	ldr	ip, [r1, #40]
  5816d8:	e5911024 	ldr	r1, [r1, #36]
  5816dc:	eaffff83 	b	5814f0 <_ZNK9Character21getClosestVehicleFromEb+0x170>
  5816e0:	42480000 	.word	0x42480000
  5816e4:	009040e8 	.word	0x009040e8
  5816e8:	00003748 	.word	0x00003748
  5816ec:	00003600 	.word	0x00003600
