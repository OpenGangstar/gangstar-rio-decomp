/* _ZN3Car12UpdatePhysicEf
 * Car::UpdatePhysic(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15858
 * Address: 0x004e0270  Size: 0x26d4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 15858
 * Status: analysis listing
 */

004e0270 <_ZN3Car12UpdatePhysicEf>:
  4e0270:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4e0274:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  4e0278:	e59fa2b0 	ldr	sl, [pc, #688]	; 4e0530 <_ZN3Car12UpdatePhysicEf+0x2c0>
  4e027c:	ee081a90 	fmsr	s17, r1
  4e0280:	e59f72ac 	ldr	r7, [pc, #684]	; 4e0534 <_ZN3Car12UpdatePhysicEf+0x2c4>
  4e0284:	e1a04000 	mov	r4, r0
  4e0288:	e08fa00a 	add	sl, pc, sl
  4e028c:	e59f02a4 	ldr	r0, [pc, #676]	; 4e0538 <_ZN3Car12UpdatePhysicEf+0x2c8>
  4e0290:	e24ddfa7 	sub	sp, sp, #668	; 0x29c
  4e0294:	e79a2007 	ldr	r2, [sl, r7]
  4e0298:	e79a3000 	ldr	r3, [sl, r0]
  4e029c:	e58d000c 	str	r0, [sp, #12]
  4e02a0:	ed94bac0 	flds	s22, [r4, #768]
  4e02a4:	e5d22000 	ldrb	r2, [r2]
  4e02a8:	e5933000 	ldr	r3, [r3]
  4e02ac:	e3520000 	cmp	r2, #0	; 0x0
  4e02b0:	e59452f0 	ldr	r5, [r4, #752]
  4e02b4:	e58d3294 	str	r3, [sp, #660]
  4e02b8:	0a000010 	beq	4e0300 <_ZN3Car12UpdatePhysicEf+0x90>
  4e02bc:	e59437d0 	ldr	r3, [r4, #2000]
  4e02c0:	e3530000 	cmp	r3, #0	; 0x0
  4e02c4:	da00000d 	ble	4e0300 <_ZN3Car12UpdatePhysicEf+0x90>
  4e02c8:	e59437dc 	ldr	r3, [r4, #2012]
  4e02cc:	e5930000 	ldr	r0, [r3]
  4e02d0:	e3500000 	cmp	r0, #0	; 0x0
  4e02d4:	0a000009 	beq	4e0300 <_ZN3Car12UpdatePhysicEf+0x90>
  4e02d8:	eb022a89 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4e02dc:	e3500000 	cmp	r0, #0	; 0x0
  4e02e0:	0a000006 	beq	4e0300 <_ZN3Car12UpdatePhysicEf+0x90>
  4e02e4:	e59f3250 	ldr	r3, [pc, #592]	; 4e053c <_ZN3Car12UpdatePhysicEf+0x2cc>
  4e02e8:	e79a3003 	ldr	r3, [sl, r3]
  4e02ec:	ed93aa00 	flds	s20, [r3]
  4e02f0:	e59f3248 	ldr	r3, [pc, #584]	; 4e0540 <_ZN3Car12UpdatePhysicEf+0x2d0>
  4e02f4:	e79a3003 	ldr	r3, [sl, r3]
  4e02f8:	ed93ba00 	flds	s22, [r3]
  4e02fc:	ea000001 	b	4e0308 <_ZN3Car12UpdatePhysicEf+0x98>
  4e0300:	ee055a10 	fmsr	s10, r5
  4e0304:	eeb8aa45 	fuitos	s20, s10
  4e0308:	ee181a90 	fmrs	r1, s17
  4e030c:	e59432e0 	ldr	r3, [r4, #736]
  4e0310:	e5841830 	str	r1, [r4, #2096]
  4e0314:	edd37a0b 	flds	s15, [r3, #44]
  4e0318:	eef57ac0 	fcmpezs	s15
  4e031c:	eef1fa10 	fmstat
  4e0320:	53a02000 	movpl	r2, #0	; 0x0
  4e0324:	43a02001 	movmi	r2, #1	; 0x1
  4e0328:	5a000003 	bpl	4e033c <_ZN3Car12UpdatePhysicEf+0xcc>
  4e032c:	ed937a47 	flds	s14, [r3, #284]
  4e0330:	eeb57ac0 	fcmpezs	s14
  4e0334:	eef1fa10 	fmstat
  4e0338:	4a00008f 	bmi	4e057c <_ZN3Car12UpdatePhysicEf+0x30c>
  4e033c:	ed937a1f 	flds	s14, [r3, #124]
  4e0340:	eeb57ac0 	fcmpezs	s14
  4e0344:	eef1fa10 	fmstat
  4e0348:	53a01000 	movpl	r1, #0	; 0x0
  4e034c:	43a01001 	movmi	r1, #1	; 0x1
  4e0350:	5a00000a 	bpl	4e0380 <_ZN3Car12UpdatePhysicEf+0x110>
  4e0354:	edd36a33 	flds	s13, [r3, #204]
  4e0358:	eef56ac0 	fcmpezs	s13
  4e035c:	eef1fa10 	fmstat
  4e0360:	5a000006 	bpl	4e0380 <_ZN3Car12UpdatePhysicEf+0x110>
  4e0364:	eef57ac0 	fcmpezs	s15
  4e0368:	eef1fa10 	fmstat
  4e036c:	da000003 	ble	4e0380 <_ZN3Car12UpdatePhysicEf+0x110>
  4e0370:	edd36a47 	flds	s13, [r3, #284]
  4e0374:	eef56ac0 	fcmpezs	s13
  4e0378:	eef1fa10 	fmstat
  4e037c:	ca000086 	bgt	4e059c <_ZN3Car12UpdatePhysicEf+0x32c>
  4e0380:	e3520000 	cmp	r2, #0	; 0x0
  4e0384:	0a00000a 	beq	4e03b4 <_ZN3Car12UpdatePhysicEf+0x144>
  4e0388:	edd36a33 	flds	s13, [r3, #204]
  4e038c:	eef56ac0 	fcmpezs	s13
  4e0390:	eef1fa10 	fmstat
  4e0394:	5a000006 	bpl	4e03b4 <_ZN3Car12UpdatePhysicEf+0x144>
  4e0398:	edd36a47 	flds	s13, [r3, #284]
  4e039c:	eef56ac0 	fcmpezs	s13
  4e03a0:	eef1fa10 	fmstat
  4e03a4:	da000002 	ble	4e03b4 <_ZN3Car12UpdatePhysicEf+0x144>
  4e03a8:	eeb57ac0 	fcmpezs	s14
  4e03ac:	eef1fa10 	fmstat
  4e03b0:	ca000079 	bgt	4e059c <_ZN3Car12UpdatePhysicEf+0x32c>
  4e03b4:	e3510000 	cmp	r1, #0	; 0x0
  4e03b8:	0a00000a 	beq	4e03e8 <_ZN3Car12UpdatePhysicEf+0x178>
  4e03bc:	ed937a47 	flds	s14, [r3, #284]
  4e03c0:	eeb57ac0 	fcmpezs	s14
  4e03c4:	eef1fa10 	fmstat
  4e03c8:	5a000006 	bpl	4e03e8 <_ZN3Car12UpdatePhysicEf+0x178>
  4e03cc:	ed937a33 	flds	s14, [r3, #204]
  4e03d0:	eeb57ac0 	fcmpezs	s14
  4e03d4:	eef1fa10 	fmstat
  4e03d8:	da000002 	ble	4e03e8 <_ZN3Car12UpdatePhysicEf+0x178>
  4e03dc:	eef57ac0 	fcmpezs	s15
  4e03e0:	eef1fa10 	fmstat
  4e03e4:	ca00006c 	bgt	4e059c <_ZN3Car12UpdatePhysicEf+0x32c>
  4e03e8:	ed947a26 	flds	s14, [r4, #152]
  4e03ec:	eddf7a4d 	flds	s15, [pc, #308]
  4e03f0:	eeb47ae7 	fcmpes	s14, s15
  4e03f4:	eef1fa10 	fmstat
  4e03f8:	da000067 	ble	4e059c <_ZN3Car12UpdatePhysicEf+0x32c>
  4e03fc:	e2842e6d 	add	r2, r4, #1744	; 0x6d0
  4e0400:	e2822004 	add	r2, r2, #4	; 0x4
  4e0404:	edd27a00 	flds	s15, [r2]
  4e0408:	ed9f7a47 	flds	s14, [pc, #284]
  4e040c:	ee487a87 	fmacs	s15, s17, s14
  4e0410:	e59432dc 	ldr	r3, [r4, #732]
  4e0414:	eef57ac0 	fcmpezs	s15
  4e0418:	ee170a90 	fmrs	r0, s15
  4e041c:	e58406d4 	str	r0, [r4, #1748]
  4e0420:	eef1fa10 	fmstat
  4e0424:	4ddf7a50 	fldsmi	s15, [pc, #320]
  4e0428:	4e171a90 	fmrsmi	r1, s15
  4e042c:	458416d4 	strmi	r1, [r4, #1748]
  4e0430:	e3530000 	cmp	r3, #0	; 0x0
  4e0434:	da00005e 	ble	4e05b4 <_ZN3Car12UpdatePhysicEf+0x344>
  4e0438:	e59f8104 	ldr	r8, [pc, #260]	; 4e0544 <_ZN3Car12UpdatePhysicEf+0x2d4>
  4e043c:	e3a05000 	mov	r5, #0	; 0x0
  4e0440:	e59f9100 	ldr	r9, [pc, #256]	; 4e0548 <_ZN3Car12UpdatePhysicEf+0x2d8>
  4e0444:	e1a06005 	mov	r6, r5
  4e0448:	e59fb0fc 	ldr	fp, [pc, #252]	; 4e054c <_ZN3Car12UpdatePhysicEf+0x2dc>
  4e044c:	e08f8008 	add	r8, pc, r8
  4e0450:	e08f9009 	add	r9, pc, r9
  4e0454:	e08fb00b 	add	fp, pc, fp
  4e0458:	ea000028 	b	4e0500 <_ZN3Car12UpdatePhysicEf+0x290>
  4e045c:	e1a00003 	mov	r0, r3
  4e0460:	e5933000 	ldr	r3, [r3]
  4e0464:	e1a0e00f 	mov	lr, pc
  4e0468:	e593f050 	ldr	pc, [r3, #80]
  4e046c:	e59432e0 	ldr	r3, [r4, #736]
  4e0470:	e2866001 	add	r6, r6, #1	; 0x1
  4e0474:	e0833005 	add	r3, r3, r5
  4e0478:	ed936a07 	flds	s12, [r3, #28]
  4e047c:	edd36a06 	flds	s13, [r3, #24]
  4e0480:	ed937a08 	flds	s14, [r3, #32]
  4e0484:	e2855050 	add	r5, r5, #80	; 0x50
  4e0488:	edd07a04 	flds	s15, [r0, #16]
  4e048c:	ee667a27 	fmuls	s15, s12, s15
  4e0490:	edd04a00 	flds	s9, [r0]
  4e0494:	ed905a08 	flds	s10, [r0, #32]
  4e0498:	edd05a0c 	flds	s11, [r0, #48]
  4e049c:	ee467aa4 	fmacs	s15, s13, s9
  4e04a0:	ee477a05 	fmacs	s15, s14, s10
  4e04a4:	ee777aa5 	fadds	s15, s15, s11
  4e04a8:	edc37a03 	fsts	s15, [r3, #12]
  4e04ac:	edd07a05 	flds	s15, [r0, #20]
  4e04b0:	ee667a27 	fmuls	s15, s12, s15
  4e04b4:	edd04a01 	flds	s9, [r0, #4]
  4e04b8:	ed905a09 	flds	s10, [r0, #36]
  4e04bc:	edd05a0d 	flds	s11, [r0, #52]
  4e04c0:	ee467aa4 	fmacs	s15, s13, s9
  4e04c4:	ee477a05 	fmacs	s15, s14, s10
  4e04c8:	ee777aa5 	fadds	s15, s15, s11
  4e04cc:	edc37a04 	fsts	s15, [r3, #16]
  4e04d0:	edd07a06 	flds	s15, [r0, #24]
  4e04d4:	ee667a27 	fmuls	s15, s12, s15
  4e04d8:	ed905a02 	flds	s10, [r0, #8]
  4e04dc:	edd05a0a 	flds	s11, [r0, #40]
  4e04e0:	ed906a0e 	flds	s12, [r0, #56]
  4e04e4:	ee467a85 	fmacs	s15, s13, s10
  4e04e8:	ee477a25 	fmacs	s15, s14, s11
  4e04ec:	ee777a86 	fadds	s15, s15, s12
  4e04f0:	edc37a05 	fsts	s15, [r3, #20]
  4e04f4:	e59432dc 	ldr	r3, [r4, #732]
  4e04f8:	e1530006 	cmp	r3, r6
  4e04fc:	da00002c 	ble	4e05b4 <_ZN3Car12UpdatePhysicEf+0x344>
  4e0500:	e5943024 	ldr	r3, [r4, #36]
  4e0504:	e3530000 	cmp	r3, #0	; 0x0
  4e0508:	1affffd3 	bne	4e045c <_ZN3Car12UpdatePhysicEf+0x1ec>
  4e050c:	e1a0300b 	mov	r3, fp
  4e0510:	e1a00008 	mov	r0, r8
  4e0514:	e3a010a6 	mov	r1, #166	; 0xa6
  4e0518:	e1a02009 	mov	r2, r9
  4e051c:	ebfa4397 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e0520:	e5943024 	ldr	r3, [r4, #36]
  4e0524:	eaffffcc 	b	4e045c <_ZN3Car12UpdatePhysicEf+0x1ec>
  4e0528:	3c23d70a 	.word	0x3c23d70a
  4e052c:	c47a0000 	.word	0xc47a0000
  4e0530:	009a521c 	.word	0x009a521c
  4e0534:	000006ac 	.word	0x000006ac
  4e0538:	00004038 	.word	0x00004038
  4e053c:	00002f9c 	.word	0x00002f9c
  4e0540:	00001ac4 	.word	0x00001ac4
  4e0544:	00849948 	.word	0x00849948
  4e0548:	00864630 	.word	0x00864630
  4e054c:	0084997c 	.word	0x0084997c
  4e0550:	000006cc 	.word	0x000006cc
  4e0554:	00b4dcb8 	.word	0x00b4dcb8
  4e0558:	00b4dc94 	.word	0x00b4dc94
  4e055c:	000047f0 	.word	0x000047f0
  4e0560:	00004b18 	.word	0x00004b18
  4e0564:	42c80000 	.word	0x42c80000
  4e0568:	3e19999a 	.word	0x3e19999a
  4e056c:	00000000 	.word	0x00000000
  4e0570:	3e99999a 	.word	0x3e99999a
  4e0574:	447a0000 	.word	0x447a0000
  4e0578:	466a6000 	.word	0x466a6000
  4e057c:	ed937a1f 	flds	s14, [r3, #124]
  4e0580:	eeb57ac0 	fcmpezs	s14
  4e0584:	eef1fa10 	fmstat
  4e0588:	daffff6c 	ble	4e0340 <_ZN3Car12UpdatePhysicEf+0xd0>
  4e058c:	edd36a33 	flds	s13, [r3, #204]
  4e0590:	eef56ac0 	fcmpezs	s13
  4e0594:	eef1fa10 	fmstat
  4e0598:	daffff68 	ble	4e0340 <_ZN3Car12UpdatePhysicEf+0xd0>
  4e059c:	e2843e6d 	add	r3, r4, #1744	; 0x6d0
  4e05a0:	e2833004 	add	r3, r3, #4	; 0x4
  4e05a4:	edd37a00 	flds	s15, [r3]
  4e05a8:	eef57ac0 	fcmpezs	s15
  4e05ac:	eef1fa10 	fmstat
  4e05b0:	caffff94 	bgt	4e0408 <_ZN3Car12UpdatePhysicEf+0x198>
  4e05b4:	e59437d0 	ldr	r3, [r4, #2000]
  4e05b8:	e3530000 	cmp	r3, #0	; 0x0
  4e05bc:	da0004e2 	ble	4e194c <_ZN3Car12UpdatePhysicEf+0x16dc>
  4e05c0:	e59437dc 	ldr	r3, [r4, #2012]
  4e05c4:	e5933000 	ldr	r3, [r3]
  4e05c8:	e3530000 	cmp	r3, #0	; 0x0
  4e05cc:	0a0004de 	beq	4e194c <_ZN3Car12UpdatePhysicEf+0x16dc>
  4e05d0:	e1a00004 	mov	r0, r4
  4e05d4:	eb0501bf 	bl	620cd8 <_ZN7Vehicle17_handleDriverLeanEv>
  4e05d8:	e59432e0 	ldr	r3, [r4, #736]
  4e05dc:	e28d0f42 	add	r0, sp, #264	; 0x108
  4e05e0:	eeb68a00 	fconsts	s16, #96
  4e05e4:	ed1f9a22 	flds	s18, [pc, #-136]
  4e05e8:	e28d9f5f 	add	r9, sp, #380	; 0x17c
  4e05ec:	e5d350d4 	ldrb	r5, [r3, #212]
  4e05f0:	e5931000 	ldr	r1, [r3]
  4e05f4:	e3550000 	cmp	r5, #0	; 0x0
  4e05f8:	15d35124 	ldrbne	r5, [r3, #292]
  4e05fc:	eb06e0b7 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e0600:	e59432e0 	ldr	r3, [r4, #736]
  4e0604:	e28d00fc 	add	r0, sp, #252	; 0xfc
  4e0608:	eddd9a42 	flds	s19, [sp, #264]
  4e060c:	e5931050 	ldr	r1, [r3, #80]
  4e0610:	eb06e0b2 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e0614:	eddd7a3f 	flds	s15, [sp, #252]
  4e0618:	ee799aa7 	fadds	s19, s19, s15
  4e061c:	e59432e0 	ldr	r3, [r4, #736]
  4e0620:	e28d00f0 	add	r0, sp, #240	; 0xf0
  4e0624:	e5931000 	ldr	r1, [r3]
  4e0628:	ee697a88 	fmuls	s15, s19, s16
  4e062c:	eec79a89 	fdivs	s19, s15, s18
  4e0630:	eb06e0aa 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e0634:	e59432e0 	ldr	r3, [r4, #736]
  4e0638:	e28d00e4 	add	r0, sp, #228	; 0xe4
  4e063c:	edddaa3d 	flds	s21, [sp, #244]
  4e0640:	e5931050 	ldr	r1, [r3, #80]
  4e0644:	eb06e0a5 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e0648:	eddd7a3a 	flds	s15, [sp, #232]
  4e064c:	e1a01005 	mov	r1, r5
  4e0650:	e28d2f63 	add	r2, sp, #396	; 0x18c
  4e0654:	e1a00004 	mov	r0, r4
  4e0658:	ee7aaaa7 	fadds	s21, s21, s15
  4e065c:	edcd9a63 	fsts	s19, [sp, #396]
  4e0660:	ee6a7a88 	fmuls	s15, s21, s16
  4e0664:	eec77a89 	fdivs	s15, s15, s18
  4e0668:	edcd7a64 	fsts	s15, [sp, #400]
  4e066c:	eb0502d7 	bl	6211d0 <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2>
  4e0670:	e5945198 	ldr	r5, [r4, #408]
  4e0674:	e1a00005 	mov	r0, r5
  4e0678:	ebfa4205 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4e067c:	ee090a90 	fmsr	s19, r0
  4e0680:	e1a00005 	mov	r0, r5
  4e0684:	ebfa42ef 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4e0688:	e5943184 	ldr	r3, [r4, #388]
  4e068c:	edd35a07 	flds	s11, [r3, #28]
  4e0690:	edd37a08 	flds	s15, [r3, #32]
  4e0694:	edd36a06 	flds	s13, [r3, #24]
  4e0698:	ed936a05 	flds	s12, [r3, #20]
  4e069c:	e2831014 	add	r1, r3, #20	; 0x14
  4e06a0:	e59422e0 	ldr	r2, [r4, #736]
  4e06a4:	e594c7d0 	ldr	ip, [r4, #2000]
  4e06a8:	e282e0f0 	add	lr, r2, #240	; 0xf0
  4e06ac:	e2826050 	add	r6, r2, #80	; 0x50
  4e06b0:	e28250a0 	add	r5, r2, #160	; 0xa0
  4e06b4:	e35c0000 	cmp	ip, #0	; 0x0
  4e06b8:	ee070a10 	fmsr	s14, r0
  4e06bc:	ee677a27 	fmuls	s15, s14, s15
  4e06c0:	ee277a25 	fmuls	s14, s14, s11
  4e06c4:	ee497aa6 	fmacs	s15, s19, s13
  4e06c8:	ee097a86 	fmacs	s14, s19, s12
  4e06cc:	edcd7a62 	fsts	s15, [sp, #392]
  4e06d0:	ed8d7a61 	fsts	s14, [sp, #388]
  4e06d4:	e8910003 	ldm	r1, {r0, r1}
  4e06d8:	e8890003 	stm	r9, {r0, r1}
  4e06dc:	edde7a03 	flds	s15, [lr, #12]
  4e06e0:	ed964a03 	flds	s8, [r6, #12]
  4e06e4:	ed955a03 	flds	s10, [r5, #12]
  4e06e8:	ed923a03 	flds	s6, [r2, #12]
  4e06ec:	ee355a27 	fadds	s10, s10, s15
  4e06f0:	edd53a04 	flds	s7, [r5, #16]
  4e06f4:	edde4a04 	flds	s9, [lr, #16]
  4e06f8:	edd22a04 	flds	s5, [r2, #16]
  4e06fc:	edd65a04 	flds	s11, [r6, #16]
  4e0700:	edd36a11 	flds	s13, [r3, #68]
  4e0704:	ed936a12 	flds	s12, [r3, #72]
  4e0708:	edd37a17 	flds	s15, [r3, #92]
  4e070c:	ed937a16 	flds	s14, [r3, #88]
  4e0710:	edd39a15 	flds	s19, [r3, #84]
  4e0714:	ee334a04 	fadds	s8, s6, s8
  4e0718:	ee734aa4 	fadds	s9, s7, s9
  4e071c:	ee725aa5 	fadds	s11, s5, s11
  4e0720:	ee255a08 	fmuls	s10, s10, s16
  4e0724:	ee644a88 	fmuls	s9, s9, s16
  4e0728:	ee244a08 	fmuls	s8, s8, s16
  4e072c:	ee655a88 	fmuls	s11, s11, s16
  4e0730:	ee855a09 	fdivs	s10, s10, s18
  4e0734:	ee848a09 	fdivs	s16, s8, s18
  4e0738:	eec4aa89 	fdivs	s21, s9, s18
  4e073c:	eec55a89 	fdivs	s11, s11, s18
  4e0740:	ee7aaac6 	fsubs	s21, s21, s12
  4e0744:	ee359a66 	fsubs	s18, s10, s13
  4e0748:	ee388a66 	fsubs	s16, s16, s13
  4e074c:	ee356ac6 	fsubs	s12, s11, s12
  4e0750:	eef16a67 	fnegs	s13, s15
  4e0754:	eeb05a47 	fcpys	s10, s14
  4e0758:	eef05a69 	fcpys	s11, s19
  4e075c:	ee075a89 	fmacs	s10, s15, s18
  4e0760:	ee465aaa 	fmacs	s11, s13, s21
  4e0764:	ee077a88 	fmacs	s14, s15, s16
  4e0768:	eeb09a45 	fcpys	s18, s10
  4e076c:	eef0aa65 	fcpys	s21, s11
  4e0770:	ee469a26 	fmacs	s19, s12, s13
  4e0774:	eeb08a47 	fcpys	s16, s14
  4e0778:	da000007 	ble	4e079c <_ZN3Car12UpdatePhysicEf+0x52c>
  4e077c:	e59437dc 	ldr	r3, [r4, #2012]
  4e0780:	e5930000 	ldr	r0, [r3]
  4e0784:	e3500000 	cmp	r0, #0	; 0x0
  4e0788:	0a000003 	beq	4e079c <_ZN3Car12UpdatePhysicEf+0x52c>
  4e078c:	eb02295c 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4e0790:	e3500000 	cmp	r0, #0	; 0x0
  4e0794:	1594c7d0 	ldrne	ip, [r4, #2000]
  4e0798:	0a0003d6 	beq	4e16f8 <_ZN3Car12UpdatePhysicEf+0x1488>
  4e079c:	eddd5a62 	flds	s11, [sp, #392]
  4e07a0:	ee287a25 	fmuls	s14, s16, s11
  4e07a4:	ed9d5a60 	flds	s10, [sp, #384]
  4e07a8:	ed9d6a61 	flds	s12, [sp, #388]
  4e07ac:	eddd6a5f 	flds	s13, [sp, #380]
  4e07b0:	ed5f4a94 	flds	s9, [pc, #-592]
  4e07b4:	ee697a05 	fmuls	s15, s18, s10
  4e07b8:	ee067a29 	fmacs	s14, s12, s19
  4e07bc:	ee467aaa 	fmacs	s15, s13, s21
  4e07c0:	eebd4a08 	fconsts	s8, #216
  4e07c4:	ee277a04 	fmuls	s14, s14, s8
  4e07c8:	eebf4a08 	fconsts	s8, #248
  4e07cc:	ee677a84 	fmuls	s15, s15, s8
  4e07d0:	ee277a0a 	fmuls	s14, s14, s20
  4e07d4:	ee677a8a 	fmuls	s15, s15, s20
  4e07d8:	ee677aa4 	fmuls	s15, s15, s9
  4e07dc:	e35c0000 	cmp	ip, #0	; 0x0
  4e07e0:	ee277a24 	fmuls	s14, s14, s9
  4e07e4:	ee255a27 	fmuls	s10, s10, s15
  4e07e8:	ee655a87 	fmuls	s11, s11, s14
  4e07ec:	ed8d5a60 	fsts	s10, [sp, #384]
  4e07f0:	ee277a06 	fmuls	s14, s14, s12
  4e07f4:	edcd5a62 	fsts	s11, [sp, #392]
  4e07f8:	ee677aa6 	fmuls	s15, s15, s13
  4e07fc:	ed8d7a61 	fsts	s14, [sp, #388]
  4e0800:	edcd7a5f 	fsts	s15, [sp, #380]
  4e0804:	da0000ea 	ble	4e0bb4 <_ZN3Car12UpdatePhysicEf+0x944>
  4e0808:	e59437dc 	ldr	r3, [r4, #2012]
  4e080c:	e5930000 	ldr	r0, [r3]
  4e0810:	e3500000 	cmp	r0, #0	; 0x0
  4e0814:	0a0000e6 	beq	4e0bb4 <_ZN3Car12UpdatePhysicEf+0x944>
  4e0818:	eb022939 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4e081c:	e3500000 	cmp	r0, #0	; 0x0
  4e0820:	0a0000e3 	beq	4e0bb4 <_ZN3Car12UpdatePhysicEf+0x944>
  4e0824:	e79a3007 	ldr	r3, [sl, r7]
  4e0828:	e5d33000 	ldrb	r3, [r3]
  4e082c:	e3530000 	cmp	r3, #0	; 0x0
  4e0830:	0d948ac4 	fldseq	s16, [r4, #784]
  4e0834:	151f32ec 	ldrne	r3, [pc, #-748]	; 4e0550 <_ZN3Car12UpdatePhysicEf+0x2e0>
  4e0838:	179a3003 	ldrne	r3, [sl, r3]
  4e083c:	1d938a00 	fldsne	s16, [r3]
  4e0840:	e5943518 	ldr	r3, [r4, #1304]
  4e0844:	e3130002 	tst	r3, #2	; 0x2
  4e0848:	1a0006be 	bne	4e2348 <_ZN3Car12UpdatePhysicEf+0x20d8>
  4e084c:	e51f3300 	ldr	r3, [pc, #-768]	; 4e0554 <_ZN3Car12UpdatePhysicEf+0x2e4>
  4e0850:	e08f3003 	add	r3, pc, r3
  4e0854:	edd37a00 	flds	s15, [r3]
  4e0858:	eef57ac0 	fcmpezs	s15
  4e085c:	ed5f6abe 	flds	s13, [pc, #-760]
  4e0860:	eef1fa10 	fmstat
  4e0864:	deb07a66 	fcpysle	s14, s13
  4e0868:	da000007 	ble	4e088c <_ZN3Car12UpdatePhysicEf+0x61c>
  4e086c:	ee877a88 	fdivs	s14, s15, s16
  4e0870:	e51f3320 	ldr	r3, [pc, #-800]	; 4e0558 <_ZN3Car12UpdatePhysicEf+0x2e8>
  4e0874:	e08f3003 	add	r3, pc, r3
  4e0878:	ee777ae8 	fsubs	s15, s15, s17
  4e087c:	eef57a40 	fcmpzs	s15
  4e0880:	eef1fa10 	fmstat
  4e0884:	4ef07a66 	fcpysmi	s15, s13
  4e0888:	edc37a00 	fsts	s15, [r3]
  4e088c:	eef77a00 	fconsts	s15, #112
  4e0890:	e79a3007 	ldr	r3, [sl, r7]
  4e0894:	ed946ac2 	flds	s12, [r4, #776]
  4e0898:	edd46ac3 	flds	s13, [r4, #780]
  4e089c:	e5d33000 	ldrb	r3, [r3]
  4e08a0:	e3530000 	cmp	r3, #0	; 0x0
  4e08a4:	ee777ac7 	fsubs	s15, s15, s14
  4e08a8:	0e278a86 	fmulseq	s16, s15, s12
  4e08ac:	0e068a87 	fmacseq	s16, s13, s14
  4e08b0:	0a000007 	beq	4e08d4 <_ZN3Car12UpdatePhysicEf+0x664>
  4e08b4:	e51f3360 	ldr	r3, [pc, #-864]	; 4e055c <_ZN3Car12UpdatePhysicEf+0x2ec>
  4e08b8:	e79a3003 	ldr	r3, [sl, r3]
  4e08bc:	edd36a00 	flds	s13, [r3]
  4e08c0:	ee278aa6 	fmuls	s16, s15, s13
  4e08c4:	e51f336c 	ldr	r3, [pc, #-876]	; 4e0560 <_ZN3Car12UpdatePhysicEf+0x2f0>
  4e08c8:	e79a3003 	ldr	r3, [sl, r3]
  4e08cc:	edd37a00 	flds	s15, [r3]
  4e08d0:	ee078a27 	fmacs	s16, s14, s15
  4e08d4:	e5943000 	ldr	r3, [r4]
  4e08d8:	e1a00004 	mov	r0, r4
  4e08dc:	e1a0e00f 	mov	lr, pc
  4e08e0:	e593f148 	ldr	pc, [r3, #328]
  4e08e4:	ed5f7ade 	flds	s15, [pc, #-888]
  4e08e8:	ee876a8a 	fdivs	s12, s15, s20
  4e08ec:	eddd6a60 	flds	s13, [sp, #384]
  4e08f0:	ed9d7a5f 	flds	s14, [sp, #380]
  4e08f4:	ed949a40 	flds	s18, [r4, #256]
  4e08f8:	ee040a90 	fmsr	s9, r0
  4e08fc:	ee667aa6 	fmuls	s15, s13, s13
  4e0900:	ee477a07 	fmacs	s15, s14, s14
  4e0904:	ee667a27 	fmuls	s15, s12, s15
  4e0908:	eeb59ac0 	fcmpezs	s18
  4e090c:	ee265a27 	fmuls	s10, s12, s15
  4e0910:	eef1fa10 	fmstat
  4e0914:	da00048e 	ble	4e1b54 <_ZN3Car12UpdatePhysicEf+0x18e4>
  4e0918:	ee787a89 	fadds	s15, s17, s18
  4e091c:	eeb76a00 	fconsts	s12, #112
  4e0920:	edc47a40 	fsts	s15, [r4, #256]
  4e0924:	eef47ac6 	fcmpes	s15, s12
  4e0928:	eef1fa10 	fmstat
  4e092c:	cd846a40 	fstsgt	s12, [r4, #256]
  4e0930:	cef07a46 	fcpysgt	s15, s12
  4e0934:	ed1f6af3 	flds	s12, [pc, #-972]
  4e0938:	edd43a40 	flds	s7, [r4, #256]
  4e093c:	ee6a5a06 	fmuls	s11, s20, s12
  4e0940:	ed1f6af5 	flds	s12, [pc, #-980]
  4e0944:	ee854a86 	fdivs	s8, s11, s12
  4e0948:	eef75a00 	fconsts	s11, #112
  4e094c:	ee283a04 	fmuls	s6, s16, s8
  4e0950:	ee356ae3 	fsubs	s12, s11, s7
  4e0954:	ee755ae7 	fsubs	s11, s11, s15
  4e0958:	ee036a23 	fmacs	s12, s6, s7
  4e095c:	ee445a27 	fmacs	s11, s8, s15
  4e0960:	ed5f7afc 	flds	s15, [pc, #-1008]
  4e0964:	ee644aa7 	fmuls	s9, s9, s15
  4e0968:	eddd7a62 	flds	s15, [sp, #392]
  4e096c:	ee274aa5 	fmuls	s8, s15, s11
  4e0970:	ee667a86 	fmuls	s15, s13, s12
  4e0974:	eddd6a61 	flds	s13, [sp, #388]
  4e0978:	ed8d4a62 	fsts	s8, [sp, #392]
  4e097c:	ee666aa5 	fmuls	s13, s13, s11
  4e0980:	edcd7a60 	fsts	s15, [sp, #384]
  4e0984:	ee677a06 	fmuls	s15, s14, s12
  4e0988:	edcd6a61 	fsts	s13, [sp, #388]
  4e098c:	eeb45ae4 	fcmpes	s10, s9
  4e0990:	edcd7a5f 	fsts	s15, [sp, #380]
  4e0994:	eef1fa10 	fmstat
  4e0998:	4a0005b2 	bmi	4e2068 <_ZN3Car12UpdatePhysicEf+0x1df8>
  4e099c:	ed947a26 	flds	s14, [r4, #152]
  4e09a0:	edd47abf 	flds	s15, [r4, #764]
  4e09a4:	eeb47ae7 	fcmpes	s14, s15
  4e09a8:	eef1fa10 	fmstat
  4e09ac:	5a000003 	bpl	4e09c0 <_ZN3Car12UpdatePhysicEf+0x750>
  4e09b0:	edd47a40 	flds	s15, [r4, #256]
  4e09b4:	eef57ac0 	fcmpezs	s15
  4e09b8:	eef1fa10 	fmstat
  4e09bc:	ca0005a2 	bgt	4e204c <_ZN3Car12UpdatePhysicEf+0x1ddc>
  4e09c0:	e1a00004 	mov	r0, r4
  4e09c4:	eb0521e9 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4e09c8:	e3500000 	cmp	r0, #0	; 0x0
  4e09cc:	0a00001f 	beq	4e0a50 <_ZN3Car12UpdatePhysicEf+0x7e0>
  4e09d0:	eddf7a1b 	flds	s15, [pc, #108]
  4e09d4:	edc47a40 	fsts	s15, [r4, #256]
  4e09d8:	eddf7a17 	flds	s15, [pc, #92]
  4e09dc:	eeb49ae7 	fcmpes	s18, s15
  4e09e0:	eef1fa10 	fmstat
  4e09e4:	ca0005a2 	bgt	4e2074 <_ZN3Car12UpdatePhysicEf+0x1e04>
  4e09e8:	e59f3038 	ldr	r3, [pc, #56]	; 4e0a28 <_ZN3Car12UpdatePhysicEf+0x7b8>
  4e09ec:	e08f3003 	add	r3, pc, r3
  4e09f0:	edd37a00 	flds	s15, [r3]
  4e09f4:	eef57ac0 	fcmpezs	s15
  4e09f8:	eef1fa10 	fmstat
  4e09fc:	da000018 	ble	4e0a64 <_ZN3Car12UpdatePhysicEf+0x7f4>
  4e0a00:	ee777ae8 	fsubs	s15, s15, s17
  4e0a04:	eef57ac0 	fcmpezs	s15
  4e0a08:	edc37a00 	fsts	s15, [r3]
  4e0a0c:	eef1fa10 	fmstat
  4e0a10:	5a000013 	bpl	4e0a64 <_ZN3Car12UpdatePhysicEf+0x7f4>
  4e0a14:	e59f3010 	ldr	r3, [pc, #16]	; 4e0a2c <_ZN3Car12UpdatePhysicEf+0x7bc>
  4e0a18:	e79a3003 	ldr	r3, [sl, r3]
  4e0a1c:	e5930000 	ldr	r0, [r3]
  4e0a20:	ebff5352 	bl	4b5770 <_ZN6Player13driftFinishedEv>
  4e0a24:	ea00000e 	b	4e0a64 <_ZN3Car12UpdatePhysicEf+0x7f4>
  4e0a28:	00b4db20 	.word	0x00b4db20
  4e0a2c:	00003748 	.word	0x00003748
  4e0a30:	00849314 	.word	0x00849314
  4e0a34:	008641f8 	.word	0x008641f8
  4e0a38:	00849338 	.word	0x00849338
  4e0a3c:	3f19999a 	.word	0x3f19999a
  4e0a40:	3a83126f 	.word	0x3a83126f
  4e0a44:	00000000 	.word	0x00000000
  4e0a48:	3f441893 	.word	0x3f441893
  4e0a4c:	3ed91686 	.word	0x3ed91686
  4e0a50:	ed947a40 	flds	s14, [r4, #256]
  4e0a54:	ed5f7a08 	flds	s15, [pc, #-32]
  4e0a58:	eeb47ae7 	fcmpes	s14, s15
  4e0a5c:	eef1fa10 	fmstat
  4e0a60:	9affffdc 	bls	4e09d8 <_ZN3Car12UpdatePhysicEf+0x768>
  4e0a64:	e59432dc 	ldr	r3, [r4, #732]
  4e0a68:	e3530000 	cmp	r3, #0	; 0x0
  4e0a6c:	da000050 	ble	4e0bb4 <_ZN3Car12UpdatePhysicEf+0x944>
  4e0a70:	eeb68a00 	fconsts	s16, #96
  4e0a74:	e51fb04c 	ldr	fp, [pc, #-76]	; 4e0a30 <_ZN3Car12UpdatePhysicEf+0x7c0>
  4e0a78:	e51f204c 	ldr	r2, [pc, #-76]	; 4e0a34 <_ZN3Car12UpdatePhysicEf+0x7c4>
  4e0a7c:	e3a06000 	mov	r6, #0	; 0x0
  4e0a80:	e08fb00b 	add	fp, pc, fp
  4e0a84:	e1a05006 	mov	r5, r6
  4e0a88:	e08f2002 	add	r2, pc, r2
  4e0a8c:	e1a08006 	mov	r8, r6
  4e0a90:	e58d2010 	str	r2, [sp, #16]
  4e0a94:	e51f2064 	ldr	r2, [pc, #-100]	; 4e0a38 <_ZN3Car12UpdatePhysicEf+0x7c8>
  4e0a98:	e08f2002 	add	r2, pc, r2
  4e0a9c:	e58d2014 	str	r2, [sp, #20]
  4e0aa0:	e3550001 	cmp	r5, #1	; 0x1
  4e0aa4:	9a000407 	bls	4e1ac8 <_ZN3Car12UpdatePhysicEf+0x1858>
  4e0aa8:	e59422e0 	ldr	r2, [r4, #736]
  4e0aac:	e0822006 	add	r2, r2, r6
  4e0ab0:	e5920004 	ldr	r0, [r2, #4]
  4e0ab4:	e3500000 	cmp	r0, #0	; 0x0
  4e0ab8:	0a000039 	beq	4e0ba4 <_ZN3Car12UpdatePhysicEf+0x934>
  4e0abc:	eb06def2 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4e0ac0:	e5907000 	ldr	r7, [r0]
  4e0ac4:	e5973008 	ldr	r3, [r7, #8]
  4e0ac8:	e3530000 	cmp	r3, #0	; 0x0
  4e0acc:	0a000419 	beq	4e1b38 <_ZN3Car12UpdatePhysicEf+0x18c8>
  4e0ad0:	e1a00003 	mov	r0, r3
  4e0ad4:	e5933000 	ldr	r3, [r3]
  4e0ad8:	e1a0e00f 	mov	lr, pc
  4e0adc:	e593f044 	ldr	pc, [r3, #68]
  4e0ae0:	e5907000 	ldr	r7, [r0]
  4e0ae4:	e3570000 	cmp	r7, #0	; 0x0
  4e0ae8:	0a00002c 	beq	4e0ba0 <_ZN3Car12UpdatePhysicEf+0x930>
  4e0aec:	e59432e0 	ldr	r3, [r4, #736]
  4e0af0:	e0833006 	add	r3, r3, r6
  4e0af4:	e5d32008 	ldrb	r2, [r3, #8]
  4e0af8:	e3520000 	cmp	r2, #0	; 0x0
  4e0afc:	1a00000a 	bne	4e0b2c <_ZN3Car12UpdatePhysicEf+0x8bc>
  4e0b00:	e5d32034 	ldrb	r2, [r3, #52]
  4e0b04:	e3520000 	cmp	r2, #0	; 0x0
  4e0b08:	0a000007 	beq	4e0b2c <_ZN3Car12UpdatePhysicEf+0x8bc>
  4e0b0c:	e5d42350 	ldrb	r2, [r4, #848]
  4e0b10:	e3520000 	cmp	r2, #0	; 0x0
  4e0b14:	1a0003c1 	bne	4e1a20 <_ZN3Car12UpdatePhysicEf+0x17b0>
  4e0b18:	ed947a26 	flds	s14, [r4, #152]
  4e0b1c:	edd47ac7 	flds	s15, [r4, #796]
  4e0b20:	eeb47ae7 	fcmpes	s14, s15
  4e0b24:	eef1fa10 	fmstat
  4e0b28:	aa0003bc 	bge	4e1a20 <_ZN3Car12UpdatePhysicEf+0x17b0>
  4e0b2c:	edd47a40 	flds	s15, [r4, #256]
  4e0b30:	eef57a40 	fcmpzs	s15
  4e0b34:	eef1fa10 	fmstat
  4e0b38:	1a0003f2 	bne	4e1b08 <_ZN3Car12UpdatePhysicEf+0x1898>
  4e0b3c:	e5942518 	ldr	r2, [r4, #1304]
  4e0b40:	e3120002 	tst	r2, #2	; 0x2
  4e0b44:	0a000002 	beq	4e0b54 <_ZN3Car12UpdatePhysicEf+0x8e4>
  4e0b48:	e59422c4 	ldr	r2, [r4, #708]
  4e0b4c:	e3520001 	cmp	r2, #1	; 0x1
  4e0b50:	0a0003ec 	beq	4e1b08 <_ZN3Car12UpdatePhysicEf+0x1898>
  4e0b54:	e5933004 	ldr	r3, [r3, #4]
  4e0b58:	e3a01000 	mov	r1, #0	; 0x0
  4e0b5c:	e1a00003 	mov	r0, r3
  4e0b60:	e5933000 	ldr	r3, [r3]
  4e0b64:	e1a0e00f 	mov	lr, pc
  4e0b68:	e593f054 	ldr	pc, [r3, #84]
  4e0b6c:	e1a00007 	mov	r0, r7
  4e0b70:	e5971010 	ldr	r1, [r7, #16]
  4e0b74:	e5973000 	ldr	r3, [r7]
  4e0b78:	e1a0e00f 	mov	lr, pc
  4e0b7c:	e593f010 	ldr	pc, [r3, #16]
  4e0b80:	e5973000 	ldr	r3, [r7]
  4e0b84:	e1a00007 	mov	r0, r7
  4e0b88:	e3a01000 	mov	r1, #0	; 0x0
  4e0b8c:	e1a0e00f 	mov	lr, pc
  4e0b90:	e593f04c 	ldr	pc, [r3, #76]
  4e0b94:	e59432e0 	ldr	r3, [r4, #736]
  4e0b98:	e0833006 	add	r3, r3, r6
  4e0b9c:	e5c38008 	strb	r8, [r3, #8]
  4e0ba0:	e59432dc 	ldr	r3, [r4, #732]
  4e0ba4:	e2855001 	add	r5, r5, #1	; 0x1
  4e0ba8:	e2866050 	add	r6, r6, #80	; 0x50
  4e0bac:	e1550003 	cmp	r5, r3
  4e0bb0:	baffffba 	blt	4e0aa0 <_ZN3Car12UpdatePhysicEf+0x830>
  4e0bb4:	e5d4354e 	ldrb	r3, [r4, #1358]
  4e0bb8:	e3530000 	cmp	r3, #0	; 0x0
  4e0bbc:	0a000004 	beq	4e0bd4 <_ZN3Car12UpdatePhysicEf+0x964>
  4e0bc0:	eef67a00 	fconsts	s15, #96
  4e0bc4:	ed947a26 	flds	s14, [r4, #152]
  4e0bc8:	eeb47ae7 	fcmpes	s14, s15
  4e0bcc:	eef1fa10 	fmstat
  4e0bd0:	ca000307 	bgt	4e17f4 <_ZN3Car12UpdatePhysicEf+0x1584>
  4e0bd4:	ed1f9a66 	flds	s18, [pc, #-408]
  4e0bd8:	eef09a49 	fcpys	s19, s18
  4e0bdc:	e5943184 	ldr	r3, [r4, #388]
  4e0be0:	e2840e55 	add	r0, r4, #1360	; 0x550
  4e0be4:	edd07a00 	flds	s15, [r0]
  4e0be8:	ee777aa7 	fadds	s15, s15, s15
  4e0bec:	ed936a07 	flds	s12, [r3, #28]
  4e0bf0:	edd36a08 	flds	s13, [r3, #32]
  4e0bf4:	e594302c 	ldr	r3, [r4, #44]
  4e0bf8:	ee666ae7 	fnmuls	s13, s13, s15
  4e0bfc:	ee667a67 	fnmuls	s15, s12, s15
  4e0c00:	edc46a58 	fsts	s13, [r4, #352]
  4e0c04:	edc47a57 	fsts	s15, [r4, #348]
  4e0c08:	e5933094 	ldr	r3, [r3, #148]
  4e0c0c:	eeb57a00 	fconsts	s14, #80
  4e0c10:	e2832e4f 	add	r2, r3, #1264	; 0x4f0
  4e0c14:	e2831f9a 	add	r1, r3, #616	; 0x268
  4e0c18:	e282200c 	add	r2, r2, #12	; 0xc
  4e0c1c:	ed916a0b 	flds	s12, [r1, #44]
  4e0c20:	edd27a00 	flds	s15, [r2]
  4e0c24:	e2832e73 	add	r2, r3, #1840	; 0x730
  4e0c28:	e2822008 	add	r2, r2, #8	; 0x8
  4e0c2c:	ed922a0b 	flds	s4, [r2, #44]
  4e0c30:	e2830e4f 	add	r0, r3, #1264	; 0x4f0
  4e0c34:	edd12a0a 	flds	s5, [r1, #40]
  4e0c38:	e2800008 	add	r0, r0, #8	; 0x8
  4e0c3c:	edd06a00 	flds	s13, [r0]
  4e0c40:	e2830d27 	add	r0, r3, #2496	; 0x9c0
  4e0c44:	edd23a0a 	flds	s7, [r2, #40]
  4e0c48:	e280000c 	add	r0, r0, #12	; 0xc
  4e0c4c:	ed903a00 	flds	s6, [r0]
  4e0c50:	e2830d27 	add	r0, r3, #2496	; 0x9c0
  4e0c54:	edd14a0c 	flds	s9, [r1, #48]
  4e0c58:	ee767a27 	fadds	s15, s12, s15
  4e0c5c:	e2800008 	add	r0, r0, #8	; 0x8
  4e0c60:	ed904a00 	flds	s8, [r0]
  4e0c64:	e2830c05 	add	r0, r3, #1280	; 0x500
  4e0c68:	ed906a00 	flds	s12, [r0]
  4e0c6c:	ed925a0c 	flds	s10, [r2, #48]
  4e0c70:	e2833e9d 	add	r3, r3, #2512	; 0x9d0
  4e0c74:	edd35a00 	flds	s11, [r3]
  4e0c78:	ee777a82 	fadds	s15, s15, s4
  4e0c7c:	ee726aa6 	fadds	s13, s5, s13
  4e0c80:	ee777a83 	fadds	s15, s15, s6
  4e0c84:	ee766aa3 	fadds	s13, s13, s7
  4e0c88:	ee677a87 	fmuls	s15, s15, s14
  4e0c8c:	ee766a84 	fadds	s13, s13, s8
  4e0c90:	ee346a86 	fadds	s12, s9, s12
  4e0c94:	ee666a87 	fmuls	s13, s13, s14
  4e0c98:	ee677aa7 	fmuls	s15, s15, s15
  4e0c9c:	ee366a05 	fadds	s12, s12, s10
  4e0ca0:	ee366a25 	fadds	s12, s12, s11
  4e0ca4:	ee467aa6 	fmacs	s15, s13, s13
  4e0ca8:	ee267a07 	fmuls	s14, s12, s14
  4e0cac:	ee477a07 	fmacs	s15, s14, s14
  4e0cb0:	eef57a40 	fcmpzs	s15
  4e0cb4:	eef1fa10 	fmstat
  4e0cb8:	1a00031c 	bne	4e1930 <_ZN3Car12UpdatePhysicEf+0x16c0>
  4e0cbc:	e5d430fc 	ldrb	r3, [r4, #252]
  4e0cc0:	e2133001 	ands	r3, r3, #1	; 0x1
  4e0cc4:	1a000002 	bne	4e0cd4 <_ZN3Car12UpdatePhysicEf+0xa64>
  4e0cc8:	e5942518 	ldr	r2, [r4, #1304]
  4e0ccc:	e3120020 	tst	r2, #32	; 0x20
  4e0cd0:	0a000438 	beq	4e1db8 <_ZN3Car12UpdatePhysicEf+0x1b48>
  4e0cd4:	e3530000 	cmp	r3, #0	; 0x0
  4e0cd8:	0a000049 	beq	4e0e04 <_ZN3Car12UpdatePhysicEf+0xb94>
  4e0cdc:	e594c2dc 	ldr	ip, [r4, #732]
  4e0ce0:	e35c0000 	cmp	ip, #0	; 0x0
  4e0ce4:	d3a00000 	movle	r0, #0	; 0x0
  4e0ce8:	da00000e 	ble	4e0d28 <_ZN3Car12UpdatePhysicEf+0xab8>
  4e0cec:	e3a02000 	mov	r2, #0	; 0x0
  4e0cf0:	e59432e0 	ldr	r3, [r4, #736]
  4e0cf4:	e1a00002 	mov	r0, r2
  4e0cf8:	e5d31034 	ldrb	r1, [r3, #52]
  4e0cfc:	e3510000 	cmp	r1, #0	; 0x0
  4e0d00:	1a000003 	bne	4e0d14 <_ZN3Car12UpdatePhysicEf+0xaa4>
  4e0d04:	edd37a09 	flds	s15, [r3, #36]
  4e0d08:	eef57ac0 	fcmpezs	s15
  4e0d0c:	eef1fa10 	fmstat
  4e0d10:	5a000000 	bpl	4e0d18 <_ZN3Car12UpdatePhysicEf+0xaa8>
  4e0d14:	e2800001 	add	r0, r0, #1	; 0x1
  4e0d18:	e2822001 	add	r2, r2, #1	; 0x1
  4e0d1c:	e2833050 	add	r3, r3, #80	; 0x50
  4e0d20:	e152000c 	cmp	r2, ip
  4e0d24:	1afffff3 	bne	4e0cf8 <_ZN3Car12UpdatePhysicEf+0xa88>
  4e0d28:	eef57a00 	fconsts	s15, #80
  4e0d2c:	ee060a10 	fmsr	s12, r0
  4e0d30:	eeb87ac6 	fsitos	s14, s12
  4e0d34:	ee677a27 	fmuls	s15, s14, s15
  4e0d38:	eeb77a00 	fconsts	s14, #112
  4e0d3c:	ee686aa7 	fmuls	s13, s17, s15
  4e0d40:	eeff7a08 	fconsts	s15, #248
  4e0d44:	eeb05a47 	fcpys	s10, s14
  4e0d48:	ee065aa7 	fmacs	s10, s13, s15
  4e0d4c:	eeb45ac7 	fcmpes	s10, s14
  4e0d50:	eef07a45 	fcpys	s15, s10
  4e0d54:	eef1fa10 	fmstat
  4e0d58:	5ef07a47 	fcpyspl	s15, s14
  4e0d5c:	5ef09a67 	fcpyspl	s19, s15
  4e0d60:	4a0002c5 	bmi	4e187c <_ZN3Car12UpdatePhysicEf+0x160c>
  4e0d64:	e5945184 	ldr	r5, [r4, #388]
  4e0d68:	edd56a16 	flds	s13, [r5, #88]
  4e0d6c:	ed957a15 	flds	s14, [r5, #84]
  4e0d70:	e5953000 	ldr	r3, [r5]
  4e0d74:	e3530000 	cmp	r3, #0	; 0x0
  4e0d78:	0d956a17 	fldseq	s12, [r5, #92]
  4e0d7c:	0a000019 	beq	4e0de8 <_ZN3Car12UpdatePhysicEf+0xb78>
  4e0d80:	ee269aa7 	fmuls	s18, s13, s15
  4e0d84:	ee278a27 	fmuls	s16, s14, s15
  4e0d88:	ee697a09 	fmuls	s15, s18, s18
  4e0d8c:	ee487a08 	fmacs	s15, s16, s16
  4e0d90:	eef57ac0 	fcmpezs	s15
  4e0d94:	eef1fa10 	fmstat
  4e0d98:	ca000576 	bgt	4e2378 <_ZN3Car12UpdatePhysicEf+0x2108>
  4e0d9c:	ed858a15 	fsts	s16, [r5, #84]
  4e0da0:	ed859a16 	fsts	s18, [r5, #88]
  4e0da4:	e5945184 	ldr	r5, [r4, #388]
  4e0da8:	ed956a17 	flds	s12, [r5, #92]
  4e0dac:	e5953000 	ldr	r3, [r5]
  4e0db0:	e3530000 	cmp	r3, #0	; 0x0
  4e0db4:	0dd56a16 	fldseq	s13, [r5, #88]
  4e0db8:	0d957a15 	fldseq	s14, [r5, #84]
  4e0dbc:	0a000009 	beq	4e0de8 <_ZN3Car12UpdatePhysicEf+0xb78>
  4e0dc0:	ee298a86 	fmuls	s16, s19, s12
  4e0dc4:	ee687a08 	fmuls	s15, s16, s16
  4e0dc8:	eef57ac0 	fcmpezs	s15
  4e0dcc:	eef1fa10 	fmstat
  4e0dd0:	ca00056b 	bgt	4e2384 <_ZN3Car12UpdatePhysicEf+0x2114>
  4e0dd4:	ed858a17 	fsts	s16, [r5, #92]
  4e0dd8:	e5945184 	ldr	r5, [r4, #388]
  4e0ddc:	ed956a17 	flds	s12, [r5, #92]
  4e0de0:	ed957a15 	flds	s14, [r5, #84]
  4e0de4:	edd56a16 	flds	s13, [r5, #88]
  4e0de8:	ee667aa6 	fmuls	s15, s13, s13
  4e0dec:	ee477a07 	fmacs	s15, s14, s14
  4e0df0:	ed1f7aee 	flds	s14, [pc, #-952]
  4e0df4:	ee777a86 	fadds	s15, s15, s12
  4e0df8:	eef47ac7 	fcmpes	s15, s14
  4e0dfc:	eef1fa10 	fmstat
  4e0e00:	4a0003e5 	bmi	4e1d9c <_ZN3Car12UpdatePhysicEf+0x1b2c>
  4e0e04:	e3a07000 	mov	r7, #0	; 0x0
  4e0e08:	ed5f9af3 	flds	s19, [pc, #-972]
  4e0e0c:	e59422dc 	ldr	r2, [r4, #732]
  4e0e10:	e3a06f9a 	mov	r6, #616	; 0x268
  4e0e14:	eeb0aa69 	fcpys	s20, s19
  4e0e18:	e1a05007 	mov	r5, r7
  4e0e1c:	e1a08007 	mov	r8, r7
  4e0e20:	ed1f9af8 	flds	s18, [pc, #-992]
  4e0e24:	ed5faaf8 	flds	s21, [pc, #-992]
  4e0e28:	ea000001 	b	4e0e34 <_ZN3Car12UpdatePhysicEf+0xbc4>
  4e0e2c:	e2866f9a 	add	r6, r6, #616	; 0x268
  4e0e30:	e2877050 	add	r7, r7, #80	; 0x50
  4e0e34:	e1550002 	cmp	r5, r2
  4e0e38:	aa000012 	bge	4e0e88 <_ZN3Car12UpdatePhysicEf+0xc18>
  4e0e3c:	e594302c 	ldr	r3, [r4, #44]
  4e0e40:	e2855001 	add	r5, r5, #1	; 0x1
  4e0e44:	e5930094 	ldr	r0, [r3, #148]
  4e0e48:	e0800006 	add	r0, r0, r6
  4e0e4c:	ed908a0c 	flds	s16, [r0, #48]
  4e0e50:	eeb48ac9 	fcmpes	s16, s18
  4e0e54:	eef1fa10 	fmstat
  4e0e58:	5afffff3 	bpl	4e0e2c <_ZN3Car12UpdatePhysicEf+0xbbc>
  4e0e5c:	e59432e0 	ldr	r3, [r4, #736]
  4e0e60:	e0833007 	add	r3, r3, r7
  4e0e64:	e5d33034 	ldrb	r3, [r3, #52]
  4e0e68:	e3530000 	cmp	r3, #0	; 0x0
  4e0e6c:	0affffee 	beq	4e0e2c <_ZN3Car12UpdatePhysicEf+0xbbc>
  4e0e70:	e3a01007 	mov	r1, #7	; 0x7
  4e0e74:	ebfbbb87 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4e0e78:	e2501000 	subs	r1, r0, #0	; 0x0
  4e0e7c:	0a00022d 	beq	4e1738 <_ZN3Car12UpdatePhysicEf+0x14c8>
  4e0e80:	e59422dc 	ldr	r2, [r4, #732]
  4e0e84:	eaffffe8 	b	4e0e2c <_ZN3Car12UpdatePhysicEf+0xbbc>
  4e0e88:	e3580000 	cmp	r8, #0	; 0x0
  4e0e8c:	0a000011 	beq	4e0ed8 <_ZN3Car12UpdatePhysicEf+0xc68>
  4e0e90:	e5945184 	ldr	r5, [r4, #388]
  4e0e94:	edd56a16 	flds	s13, [r5, #88]
  4e0e98:	ed957a15 	flds	s14, [r5, #84]
  4e0e9c:	e5953000 	ldr	r3, [r5]
  4e0ea0:	e3530000 	cmp	r3, #0	; 0x0
  4e0ea4:	0a00000b 	beq	4e0ed8 <_ZN3Car12UpdatePhysicEf+0xc68>
  4e0ea8:	eef67a00 	fconsts	s15, #96
  4e0eac:	ee4a6a27 	fmacs	s13, s20, s15
  4e0eb0:	ee097aa7 	fmacs	s14, s19, s15
  4e0eb4:	ee667aa6 	fmuls	s15, s13, s13
  4e0eb8:	ee477a07 	fmacs	s15, s14, s14
  4e0ebc:	eef57ac0 	fcmpezs	s15
  4e0ec0:	eeb0aa66 	fcpys	s20, s13
  4e0ec4:	eef1fa10 	fmstat
  4e0ec8:	eef09a47 	fcpys	s19, s14
  4e0ecc:	ca000526 	bgt	4e236c <_ZN3Car12UpdatePhysicEf+0x20fc>
  4e0ed0:	edc59a15 	fsts	s19, [r5, #84]
  4e0ed4:	ed85aa16 	fsts	s20, [r5, #88]
  4e0ed8:	e28d00a8 	add	r0, sp, #168	; 0xa8
  4e0edc:	e1a01004 	mov	r1, r4
  4e0ee0:	e5943000 	ldr	r3, [r4]
  4e0ee4:	e1a0e00f 	mov	lr, pc
  4e0ee8:	e593f06c 	ldr	pc, [r3, #108]
  4e0eec:	ed9d8a2a 	flds	s16, [sp, #168]
  4e0ef0:	eeb08ac8 	fabss	s16, s16
  4e0ef4:	eddf7a8c 	flds	s15, [pc, #560]
  4e0ef8:	e5943000 	ldr	r3, [r4]
  4e0efc:	e28d009c 	add	r0, sp, #156	; 0x9c
  4e0f00:	e1a01004 	mov	r1, r4
  4e0f04:	ee388a67 	fsubs	s16, s16, s15
  4e0f08:	e1a0e00f 	mov	lr, pc
  4e0f0c:	e593f06c 	ldr	pc, [r3, #108]
  4e0f10:	ed9d9a28 	flds	s18, [sp, #160]
  4e0f14:	eeb58ac0 	fcmpezs	s16
  4e0f18:	eef1fa10 	fmstat
  4e0f1c:	ca000291 	bgt	4e1968 <_ZN3Car12UpdatePhysicEf+0x16f8>
  4e0f20:	eeb08ac9 	fabss	s16, s18
  4e0f24:	eddf7a80 	flds	s15, [pc, #512]
  4e0f28:	ee388a67 	fsubs	s16, s16, s15
  4e0f2c:	eeb58ac0 	fcmpezs	s16
  4e0f30:	eef1fa10 	fmstat
  4e0f34:	ca00036a 	bgt	4e1ce4 <_ZN3Car12UpdatePhysicEf+0x1a74>
  4e0f38:	e5d430fc 	ldrb	r3, [r4, #252]
  4e0f3c:	e3130001 	tst	r3, #1	; 0x1
  4e0f40:	1a000029 	bne	4e0fec <_ZN3Car12UpdatePhysicEf+0xd7c>
  4e0f44:	e59437d0 	ldr	r3, [r4, #2000]
  4e0f48:	e3530000 	cmp	r3, #0	; 0x0
  4e0f4c:	da000514 	ble	4e23a4 <_ZN3Car12UpdatePhysicEf+0x2134>
  4e0f50:	e59437dc 	ldr	r3, [r4, #2012]
  4e0f54:	e5930000 	ldr	r0, [r3]
  4e0f58:	e3500000 	cmp	r0, #0	; 0x0
  4e0f5c:	0a000510 	beq	4e23a4 <_ZN3Car12UpdatePhysicEf+0x2134>
  4e0f60:	eb022767 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4e0f64:	e3500000 	cmp	r0, #0	; 0x0
  4e0f68:	0a000309 	beq	4e1b94 <_ZN3Car12UpdatePhysicEf+0x1924>
  4e0f6c:	e2840e51 	add	r0, r4, #1296	; 0x510
  4e0f70:	edd07a00 	flds	s15, [r0]
  4e0f74:	eef57a40 	fcmpzs	s15
  4e0f78:	eef1fa10 	fmstat
  4e0f7c:	0a000447 	beq	4e20a0 <_ZN3Car12UpdatePhysicEf+0x1e30>
  4e0f80:	eeb75a00 	fconsts	s10, #112
  4e0f84:	eef47a45 	fcmps	s15, s10
  4e0f88:	eef1fa10 	fmstat
  4e0f8c:	1a000578 	bne	4e2574 <_ZN3Car12UpdatePhysicEf+0x2304>
  4e0f90:	ed947a26 	flds	s14, [r4, #152]
  4e0f94:	edd47a3d 	flds	s15, [r4, #244]
  4e0f98:	eec75a27 	fdivs	s11, s14, s15
  4e0f9c:	eddf7a63 	flds	s15, [pc, #396]
  4e0fa0:	e2840e49 	add	r0, r4, #1168	; 0x490
  4e0fa4:	e5d4350c 	ldrb	r3, [r4, #1292]
  4e0fa8:	e2800004 	add	r0, r0, #4	; 0x4
  4e0fac:	edd06a00 	flds	s13, [r0]
  4e0fb0:	e3530000 	cmp	r3, #0	; 0x0
  4e0fb4:	e2841e49 	add	r1, r4, #1168	; 0x490
  4e0fb8:	e2811008 	add	r1, r1, #8	; 0x8
  4e0fbc:	ed917a00 	flds	s14, [r1]
  4e0fc0:	ee2b6a27 	fmuls	s12, s22, s15
  4e0fc4:	eef77a00 	fconsts	s15, #112
  4e0fc8:	ee256a06 	fmuls	s12, s10, s12
  4e0fcc:	eeb05a67 	fcpys	s10, s15
  4e0fd0:	ee055ae6 	fnmacs	s10, s11, s13
  4e0fd4:	eeff5a00 	fconsts	s11, #240
  4e0fd8:	0ef07a65 	fcpyseq	s15, s11
  4e0fdc:	ee667a27 	fmuls	s15, s12, s15
  4e0fe0:	ee677a85 	fmuls	s15, s15, s10
  4e0fe4:	ee677ac7 	fnmuls	s15, s15, s14
  4e0fe8:	edc47a66 	fsts	s15, [r4, #408]
  4e0fec:	e59432dc 	ldr	r3, [r4, #732]
  4e0ff0:	edd47a4e 	flds	s15, [r4, #312]
  4e0ff4:	edd4aa51 	flds	s21, [r4, #324]
  4e0ff8:	ed94ba52 	flds	s22, [r4, #328]
  4e0ffc:	e3530000 	cmp	r3, #0	; 0x0
  4e1000:	edd4ba53 	flds	s23, [r4, #332]
  4e1004:	ee7aaae7 	fsubs	s21, s21, s15
  4e1008:	ed947a4f 	flds	s14, [r4, #316]
  4e100c:	edd47a50 	flds	s15, [r4, #320]
  4e1010:	ee3bba47 	fsubs	s22, s22, s14
  4e1014:	ee7bbae7 	fsubs	s23, s23, s15
  4e1018:	da00004c 	ble	4e1150 <_ZN3Car12UpdatePhysicEf+0xee0>
  4e101c:	eddf7a47 	flds	s15, [pc, #284]
  4e1020:	e3a07f9a 	mov	r7, #616	; 0x268
  4e1024:	ee28aaa7 	fmuls	s20, s17, s15
  4e1028:	e3a06001 	mov	r6, #1	; 0x1
  4e102c:	e3a05000 	mov	r5, #0	; 0x0
  4e1030:	ed9f8a41 	flds	s16, [pc, #260]
  4e1034:	ed9fca42 	flds	s24, [pc, #264]
  4e1038:	eddfca3d 	flds	s25, [pc, #244]
  4e103c:	ea00000c 	b	4e1074 <_ZN3Car12UpdatePhysicEf+0xe04>
  4e1040:	e59432e0 	ldr	r3, [r4, #736]
  4e1044:	ed9f7a3c 	flds	s14, [pc, #240]
  4e1048:	e0833005 	add	r3, r3, r5
  4e104c:	edd37a0c 	flds	s15, [r3, #48]
  4e1050:	ee799a87 	fadds	s19, s19, s14
  4e1054:	e2855050 	add	r5, r5, #80	; 0x50
  4e1058:	e2866001 	add	r6, r6, #1	; 0x1
  4e105c:	e2877f9a 	add	r7, r7, #616	; 0x268
  4e1060:	ee777aa9 	fadds	s15, s15, s19
  4e1064:	edc37a0c 	fsts	s15, [r3, #48]
  4e1068:	e59432dc 	ldr	r3, [r4, #732]
  4e106c:	e1580003 	cmp	r8, r3
  4e1070:	aa000037 	bge	4e1154 <_ZN3Car12UpdatePhysicEf+0xee4>
  4e1074:	e594002c 	ldr	r0, [r4, #44]
  4e1078:	e3500000 	cmp	r0, #0	; 0x0
  4e107c:	01a08006 	moveq	r8, r6
  4e1080:	0a00000a 	beq	4e10b0 <_ZN3Car12UpdatePhysicEf+0xe40>
  4e1084:	e5903094 	ldr	r3, [r0, #148]
  4e1088:	e1a08006 	mov	r8, r6
  4e108c:	e0833007 	add	r3, r3, r7
  4e1090:	edd37a0b 	flds	s15, [r3, #44]
  4e1094:	ee677acb 	fnmuls	s15, s15, s22
  4e1098:	edd36a0a 	flds	s13, [r3, #40]
  4e109c:	ed937a0c 	flds	s14, [r3, #48]
  4e10a0:	ee467aea 	fnmacs	s15, s13, s21
  4e10a4:	ee477a6b 	fnmacs	s15, s14, s23
  4e10a8:	ee677a8c 	fmuls	s15, s15, s24
  4e10ac:	ee278aa8 	fmuls	s16, s15, s17
  4e10b0:	e59412e0 	ldr	r1, [r4, #736]
  4e10b4:	ee7a9a08 	fadds	s19, s20, s16
  4e10b8:	e0811005 	add	r1, r1, r5
  4e10bc:	ed919a05 	flds	s18, [r1, #20]
  4e10c0:	e281100c 	add	r1, r1, #12	; 0xc
  4e10c4:	ebfbd902 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4e10c8:	ee070a90 	fmsr	s15, r0
  4e10cc:	eeb49ae7 	fcmpes	s18, s15
  4e10d0:	eef1fa10 	fmstat
  4e10d4:	5affffd9 	bpl	4e1040 <_ZN3Car12UpdatePhysicEf+0xdd0>
  4e10d8:	ee399a67 	fsubs	s18, s18, s15
  4e10dc:	e59432e0 	ldr	r3, [r4, #736]
  4e10e0:	ed947ac8 	flds	s14, [r4, #800]
  4e10e4:	e0833005 	add	r3, r3, r5
  4e10e8:	edd37a0c 	flds	s15, [r3, #48]
  4e10ec:	ee696ac9 	fnmuls	s13, s19, s18
  4e10f0:	eeb06ae7 	fabss	s12, s15
  4e10f4:	eeb56ac0 	fcmpezs	s12
  4e10f8:	ee867a87 	fdivs	s14, s13, s14
  4e10fc:	eef1fa10 	fmstat
  4e1100:	daffffd2 	ble	4e1050 <_ZN3Car12UpdatePhysicEf+0xde0>
  4e1104:	ee686aac 	fmuls	s13, s17, s25
  4e1108:	eef57ac0 	fcmpezs	s15
  4e110c:	eef1fa10 	fmstat
  4e1110:	ce777ae6 	fsubsgt	s15, s15, s13
  4e1114:	de777aa6 	faddsle	s15, s15, s13
  4e1118:	edc37a0c 	fsts	s15, [r3, #48]
  4e111c:	e59432e0 	ldr	r3, [r4, #736]
  4e1120:	e0833005 	add	r3, r3, r5
  4e1124:	edd37a0c 	flds	s15, [r3, #48]
  4e1128:	eaffffc8 	b	4e1050 <_ZN3Car12UpdatePhysicEf+0xde0>
  4e112c:	47b79800 	.word	0x47b79800
  4e1130:	3c8efa35 	.word	0x3c8efa35
  4e1134:	44160000 	.word	0x44160000
  4e1138:	00003748 	.word	0x00003748
  4e113c:	00000000 	.word	0x00000000
  4e1140:	c4f52a8f 	.word	0xc4f52a8f
  4e1144:	42c80000 	.word	0x42c80000
  4e1148:	447a0000 	.word	0x447a0000
  4e114c:	411ccccd 	.word	0x411ccccd
  4e1150:	ed1f8a07 	flds	s16, [pc, #-28]
  4e1154:	e59422e0 	ldr	r2, [r4, #736]
  4e1158:	ed927a0a 	flds	s14, [r2, #40]
  4e115c:	eeb57ac0 	fcmpezs	s14
  4e1160:	eef1fa10 	fmstat
  4e1164:	53a00000 	movpl	r0, #0	; 0x0
  4e1168:	43a00001 	movmi	r0, #1	; 0x1
  4e116c:	5a000003 	bpl	4e1180 <_ZN3Car12UpdatePhysicEf+0xf10>
  4e1170:	edd27a46 	flds	s15, [r2, #280]
  4e1174:	eef57ac0 	fcmpezs	s15
  4e1178:	eef1fa10 	fmstat
  4e117c:	4a0001ca 	bmi	4e18ac <_ZN3Car12UpdatePhysicEf+0x163c>
  4e1180:	e2821050 	add	r1, r2, #80	; 0x50
  4e1184:	edd17a0a 	flds	s15, [r1, #40]
  4e1188:	e1a0c001 	mov	ip, r1
  4e118c:	eef57ac0 	fcmpezs	s15
  4e1190:	eef1fa10 	fmstat
  4e1194:	5a000006 	bpl	4e11b4 <_ZN3Car12UpdatePhysicEf+0xf44>
  4e1198:	edd26a32 	flds	s13, [r2, #200]
  4e119c:	eef56ac0 	fcmpezs	s13
  4e11a0:	eef1fa10 	fmstat
  4e11a4:	5a000002 	bpl	4e11b4 <_ZN3Car12UpdatePhysicEf+0xf44>
  4e11a8:	eeb57ac0 	fcmpezs	s14
  4e11ac:	eef1fa10 	fmstat
  4e11b0:	ca0003a0 	bgt	4e2038 <_ZN3Car12UpdatePhysicEf+0x1dc8>
  4e11b4:	e3500000 	cmp	r0, #0	; 0x0
  4e11b8:	0a000010 	beq	4e1200 <_ZN3Car12UpdatePhysicEf+0xf90>
  4e11bc:	ed927a32 	flds	s14, [r2, #200]
  4e11c0:	eeb57ac0 	fcmpezs	s14
  4e11c4:	ed1f7a24 	flds	s14, [pc, #-144]
  4e11c8:	eef1fa10 	fmstat
  4e11cc:	5a00000a 	bpl	4e11fc <_ZN3Car12UpdatePhysicEf+0xf8c>
  4e11d0:	e28230f0 	add	r3, r2, #240	; 0xf0
  4e11d4:	edd36a0a 	flds	s13, [r3, #40]
  4e11d8:	eef56ac0 	fcmpezs	s13
  4e11dc:	eef1fa10 	fmstat
  4e11e0:	da000005 	ble	4e11fc <_ZN3Car12UpdatePhysicEf+0xf8c>
  4e11e4:	eef57ac0 	fcmpezs	s15
  4e11e8:	eef1fa10 	fmstat
  4e11ec:	da000003 	ble	4e1200 <_ZN3Car12UpdatePhysicEf+0xf90>
  4e11f0:	ed8c7a0c 	fsts	s14, [ip, #48]
  4e11f4:	ed837a0c 	fsts	s14, [r3, #48]
  4e11f8:	e59422e0 	ldr	r2, [r4, #736]
  4e11fc:	edd27a1e 	flds	s15, [r2, #120]
  4e1200:	eef57ac0 	fcmpezs	s15
  4e1204:	ed5f7a34 	flds	s15, [pc, #-208]
  4e1208:	eef1fa10 	fmstat
  4e120c:	5a000003 	bpl	4e1220 <_ZN3Car12UpdatePhysicEf+0xfb0>
  4e1210:	ed927a46 	flds	s14, [r2, #280]
  4e1214:	eeb47ae7 	fcmpes	s14, s15
  4e1218:	eef1fa10 	fmstat
  4e121c:	4a000169 	bmi	4e17c8 <_ZN3Car12UpdatePhysicEf+0x1558>
  4e1220:	e28d503c 	add	r5, sp, #60	; 0x3c
  4e1224:	e1a01004 	mov	r1, r4
  4e1228:	e1a00005 	mov	r0, r5
  4e122c:	e5943000 	ldr	r3, [r4]
  4e1230:	e594602c 	ldr	r6, [r4, #44]
  4e1234:	e1a0e00f 	mov	lr, pc
  4e1238:	e593f06c 	ldr	pc, [r3, #108]
  4e123c:	e5943000 	ldr	r3, [r4]
  4e1240:	e1a00004 	mov	r0, r4
  4e1244:	e1a0e00f 	mov	lr, pc
  4e1248:	e593f0bc 	ldr	pc, [r3, #188]
  4e124c:	e1a01005 	mov	r1, r5
  4e1250:	ed5f9a47 	flds	s19, [pc, #-284]
  4e1254:	edd07a02 	flds	s15, [r0, #8]
  4e1258:	e1a03000 	mov	r3, r0
  4e125c:	ed937a05 	flds	s14, [r3, #20]
  4e1260:	ee777a67 	fsubs	s15, s14, s15
  4e1264:	e3a03000 	mov	r3, #0	; 0x0
  4e1268:	e1a00006 	mov	r0, r6
  4e126c:	edcd9a00 	fsts	s19, [sp]
  4e1270:	ee172a90 	fmrs	r2, s15
  4e1274:	ebfbd769 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4e1278:	e59432e0 	ldr	r3, [r4, #736]
  4e127c:	e28d1f45 	add	r1, sp, #276	; 0x114
  4e1280:	e28d2030 	add	r2, sp, #48	; 0x30
  4e1284:	e283c0f0 	add	ip, r3, #240	; 0xf0
  4e1288:	e584019c 	str	r0, [r4, #412]
  4e128c:	edd36a03 	flds	s13, [r3, #12]
  4e1290:	ed937a04 	flds	s14, [r3, #16]
  4e1294:	eddc7a04 	flds	s15, [ip, #16]
  4e1298:	ee377a67 	fsubs	s14, s14, s15
  4e129c:	eddc7a03 	flds	s15, [ip, #12]
  4e12a0:	e1a00004 	mov	r0, r4
  4e12a4:	ee767ae7 	fsubs	s15, s13, s15
  4e12a8:	ed8d7a46 	fsts	s14, [sp, #280]
  4e12ac:	edcd7a45 	fsts	s15, [sp, #276]
  4e12b0:	edd36a03 	flds	s13, [r3, #12]
  4e12b4:	edcd6a0c 	fsts	s13, [sp, #48]
  4e12b8:	ed937a04 	flds	s14, [r3, #16]
  4e12bc:	ed8d7a0d 	fsts	s14, [sp, #52]
  4e12c0:	edd37a05 	flds	s15, [r3, #20]
  4e12c4:	edcd7a0e 	fsts	s15, [sp, #56]
  4e12c8:	ed9c6a03 	flds	s12, [ip, #12]
  4e12cc:	ee766ac6 	fsubs	s13, s13, s12
  4e12d0:	edcd6a0c 	fsts	s13, [sp, #48]
  4e12d4:	eddc6a04 	flds	s13, [ip, #16]
  4e12d8:	ee377a66 	fsubs	s14, s14, s13
  4e12dc:	ed8d7a0d 	fsts	s14, [sp, #52]
  4e12e0:	ed9c7a05 	flds	s14, [ip, #20]
  4e12e4:	ee777ac7 	fsubs	s15, s15, s14
  4e12e8:	edcd7a0e 	fsts	s15, [sp, #56]
  4e12ec:	eb04fffc 	bl	6212e4 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE>
  4e12f0:	e59432dc 	ldr	r3, [r4, #732]
  4e12f4:	e3530000 	cmp	r3, #0	; 0x0
  4e12f8:	da000082 	ble	4e1508 <_ZN3Car12UpdatePhysicEf+0x1298>
  4e12fc:	e3a08000 	mov	r8, #0	; 0x0
  4e1300:	e3a07f9a 	mov	r7, #616	; 0x268
  4e1304:	e1a06008 	mov	r6, r8
  4e1308:	e3a09001 	mov	r9, #1	; 0x1
  4e130c:	ed5fba75 	flds	s23, [pc, #-468]
  4e1310:	ed1fca75 	flds	s24, [pc, #-468]
  4e1314:	ed1faa75 	flds	s20, [pc, #-468]
  4e1318:	ed5faa75 	flds	s21, [pc, #-468]
  4e131c:	e5d43352 	ldrb	r3, [r4, #850]
  4e1320:	e59452e0 	ldr	r5, [r4, #736]
  4e1324:	e3530000 	cmp	r3, #0	; 0x0
  4e1328:	e0855008 	add	r5, r5, r8
  4e132c:	0a00000c 	beq	4e1364 <_ZN3Car12UpdatePhysicEf+0x10f4>
  4e1330:	eeb07a48 	fcpys	s14, s16
  4e1334:	edd57a0c 	flds	s15, [r5, #48]
  4e1338:	e2463002 	sub	r3, r6, #2	; 0x2
  4e133c:	e3530001 	cmp	r3, #1	; 0x1
  4e1340:	ee087aab 	fmacs	s14, s17, s23
  4e1344:	ee777a27 	fadds	s15, s14, s15
  4e1348:	edc57a0c 	fsts	s15, [r5, #48]
  4e134c:	ed947acc 	flds	s14, [r4, #816]
  4e1350:	9e686a87 	fmulsls	s13, s17, s14
  4e1354:	9d947ad3 	fldsls	s14, [r4, #844]
  4e1358:	8e487a87 	fmacshi	s15, s17, s14
  4e135c:	9e467ac7 	fnmacsls	s15, s13, s14
  4e1360:	edc57a0c 	fsts	s15, [r5, #48]
  4e1364:	e594b02c 	ldr	fp, [r4, #44]
  4e1368:	e285100c 	add	r1, r5, #12	; 0xc
  4e136c:	e5943000 	ldr	r3, [r4]
  4e1370:	e1a00004 	mov	r0, r4
  4e1374:	e58d1008 	str	r1, [sp, #8]
  4e1378:	e2866001 	add	r6, r6, #1	; 0x1
  4e137c:	e1a0e00f 	mov	lr, pc
  4e1380:	e593f0bc 	ldr	pc, [r3, #188]
  4e1384:	e59d1008 	ldr	r1, [sp, #8]
  4e1388:	edd07a02 	flds	s15, [r0, #8]
  4e138c:	e1a03000 	mov	r3, r0
  4e1390:	ed937a05 	flds	s14, [r3, #20]
  4e1394:	ee777a67 	fsubs	s15, s14, s15
  4e1398:	e1a03006 	mov	r3, r6
  4e139c:	e1a0000b 	mov	r0, fp
  4e13a0:	edcd9a00 	fsts	s19, [sp]
  4e13a4:	ee172a90 	fmrs	r2, s15
  4e13a8:	ebfbd71c 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4e13ac:	ed959a05 	flds	s18, [r5, #20]
  4e13b0:	e2841e47 	add	r1, r4, #1136	; 0x470
  4e13b4:	e281100c 	add	r1, r1, #12	; 0xc
  4e13b8:	ee070a10 	fmsr	s14, r0
  4e13bc:	ee776a49 	fsubs	s13, s14, s18
  4e13c0:	e5850024 	str	r0, [r5, #36]
  4e13c4:	e2840e47 	add	r0, r4, #1136	; 0x470
  4e13c8:	e594302c 	ldr	r3, [r4, #44]
  4e13cc:	e2800008 	add	r0, r0, #8	; 0x8
  4e13d0:	e5933094 	ldr	r3, [r3, #148]
  4e13d4:	e0833007 	add	r3, r3, r7
  4e13d8:	edd37a0c 	flds	s15, [r3, #48]
  4e13dc:	ee666aa7 	fmuls	s13, s13, s15
  4e13e0:	edc56a0a 	fsts	s13, [r5, #40]
  4e13e4:	edd07a00 	flds	s15, [r0]
  4e13e8:	eef46ae7 	fcmpes	s13, s15
  4e13ec:	ed916a00 	flds	s12, [r1]
  4e13f0:	eef1fa10 	fmstat
  4e13f4:	ca000003 	bgt	4e1408 <_ZN3Car12UpdatePhysicEf+0x1198>
  4e13f8:	eef17a46 	fnegs	s15, s12
  4e13fc:	eef46ae7 	fcmpes	s13, s15
  4e1400:	eef1fa10 	fmstat
  4e1404:	5ef07a66 	fcpyspl	s15, s13
  4e1408:	edd56a0c 	flds	s13, [r5, #48]
  4e140c:	ee089aa6 	fmacs	s18, s17, s13
  4e1410:	e5d53034 	ldrb	r3, [r5, #52]
  4e1414:	edc57a0a 	fsts	s15, [r5, #40]
  4e1418:	e3530000 	cmp	r3, #0	; 0x0
  4e141c:	ed859a05 	fsts	s18, [r5, #20]
  4e1420:	0a000002 	beq	4e1430 <_ZN3Car12UpdatePhysicEf+0x11c0>
  4e1424:	eef56ac0 	fcmpezs	s13
  4e1428:	eef1fa10 	fmstat
  4e142c:	4a0000a2 	bmi	4e16bc <_ZN3Car12UpdatePhysicEf+0x144c>
  4e1430:	e5d43368 	ldrb	r3, [r4, #872]
  4e1434:	e3530000 	cmp	r3, #0	; 0x0
  4e1438:	0a00007a 	beq	4e1628 <_ZN3Car12UpdatePhysicEf+0x13b8>
  4e143c:	e5d53048 	ldrb	r3, [r5, #72]
  4e1440:	e3530000 	cmp	r3, #0	; 0x0
  4e1444:	1dd57a13 	fldsne	s15, [r5, #76]
  4e1448:	0a000076 	beq	4e1628 <_ZN3Car12UpdatePhysicEf+0x13b8>
  4e144c:	ee377a87 	fadds	s14, s15, s14
  4e1450:	eeb49ac7 	fcmpes	s18, s14
  4e1454:	eef1fa10 	fmstat
  4e1458:	9d857a05 	fstsls	s14, [r5, #20]
  4e145c:	95c59034 	strbls	r9, [r5, #52]
  4e1460:	8a000077 	bhi	4e1644 <_ZN3Car12UpdatePhysicEf+0x13d4>
  4e1464:	e2840e47 	add	r0, r4, #1136	; 0x470
  4e1468:	edd05a00 	flds	s11, [r0]
  4e146c:	ee654aca 	fnmuls	s9, s11, s20
  4e1470:	ed957a0f 	flds	s14, [r5, #60]
  4e1474:	edd57a0e 	flds	s15, [r5, #56]
  4e1478:	e2841e47 	add	r1, r4, #1136	; 0x470
  4e147c:	ed956a10 	flds	s12, [r5, #64]
  4e1480:	e2811004 	add	r1, r1, #4	; 0x4
  4e1484:	ed915a00 	flds	s10, [r1]
  4e1488:	edd56a0a 	flds	s13, [r5, #40]
  4e148c:	edd55a0b 	flds	s11, [r5, #44]
  4e1490:	e2842e47 	add	r2, r4, #1136	; 0x470
  4e1494:	e2822008 	add	r2, r2, #8	; 0x8
  4e1498:	e2843e47 	add	r3, r4, #1136	; 0x470
  4e149c:	e283300c 	add	r3, r3, #12	; 0xc
  4e14a0:	ee644a87 	fmuls	s9, s9, s14
  4e14a4:	eec47aa7 	fdivs	s15, s9, s15
  4e14a8:	ee467a45 	fnmacs	s15, s12, s10
  4e14ac:	ee777aea 	fsubs	s15, s15, s21
  4e14b0:	ee086aa7 	fmacs	s12, s17, s15
  4e14b4:	ee087a86 	fmacs	s14, s17, s12
  4e14b8:	ed856a10 	fsts	s12, [r5, #64]
  4e14bc:	ee767ae5 	fsubs	s15, s13, s11
  4e14c0:	ee377a67 	fsubs	s14, s14, s15
  4e14c4:	ed857a0f 	fsts	s14, [r5, #60]
  4e14c8:	edd27a00 	flds	s15, [r2]
  4e14cc:	eeb47ae7 	fcmpes	s14, s15
  4e14d0:	ed936a00 	flds	s12, [r3]
  4e14d4:	eef1fa10 	fmstat
  4e14d8:	ca000003 	bgt	4e14ec <_ZN3Car12UpdatePhysicEf+0x127c>
  4e14dc:	eef17a46 	fnegs	s15, s12
  4e14e0:	eeb47ae7 	fcmpes	s14, s15
  4e14e4:	eef1fa10 	fmstat
  4e14e8:	5ef07a47 	fcpyspl	s15, s14
  4e14ec:	edc56a0b 	fsts	s13, [r5, #44]
  4e14f0:	edc57a0f 	fsts	s15, [r5, #60]
  4e14f4:	e59432dc 	ldr	r3, [r4, #732]
  4e14f8:	e2888050 	add	r8, r8, #80	; 0x50
  4e14fc:	e2877f9a 	add	r7, r7, #616	; 0x268
  4e1500:	e1530006 	cmp	r3, r6
  4e1504:	caffff84 	bgt	4e131c <_ZN3Car12UpdatePhysicEf+0x10ac>
  4e1508:	e1a00004 	mov	r0, r4
  4e150c:	eb051f17 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4e1510:	e3500000 	cmp	r0, #0	; 0x0
  4e1514:	13a03001 	movne	r3, #1	; 0x1
  4e1518:	15c435c9 	strbne	r3, [r4, #1481]
  4e151c:	1a000002 	bne	4e152c <_ZN3Car12UpdatePhysicEf+0x12bc>
  4e1520:	e5d435c9 	ldrb	r3, [r4, #1481]
  4e1524:	e3530000 	cmp	r3, #0	; 0x0
  4e1528:	1a000094 	bne	4e1780 <_ZN3Car12UpdatePhysicEf+0x1510>
  4e152c:	ee181a90 	fmrs	r1, s17
  4e1530:	e1a00004 	mov	r0, r4
  4e1534:	eb04ec03 	bl	61c548 <_ZN7Vehicle12HandleLightsEf>
  4e1538:	e1a00004 	mov	r0, r4
  4e153c:	eb053361 	bl	62e2c8 <_ZNK7Vehicle21shouldLeaveWheelTrailEv>
  4e1540:	e3500000 	cmp	r0, #0	; 0x0
  4e1544:	1a00000e 	bne	4e1584 <_ZN3Car12UpdatePhysicEf+0x1314>
  4e1548:	e59412dc 	ldr	r1, [r4, #732]
  4e154c:	e3510000 	cmp	r1, #0	; 0x0
  4e1550:	da00000b 	ble	4e1584 <_ZN3Car12UpdatePhysicEf+0x1314>
  4e1554:	e3a0c001 	mov	ip, #1	; 0x1
  4e1558:	e1a03000 	mov	r3, r0
  4e155c:	e59422e0 	ldr	r2, [r4, #736]
  4e1560:	e2833001 	add	r3, r3, #1	; 0x1
  4e1564:	e0822000 	add	r2, r2, r0
  4e1568:	e2800050 	add	r0, r0, #80	; 0x50
  4e156c:	e5922044 	ldr	r2, [r2, #68]
  4e1570:	e3520000 	cmp	r2, #0	; 0x0
  4e1574:	15c2c044 	strbne	ip, [r2, #68]
  4e1578:	159412dc 	ldrne	r1, [r4, #732]
  4e157c:	e1530001 	cmp	r3, r1
  4e1580:	bafffff5 	blt	4e155c <_ZN3Car12UpdatePhysicEf+0x12ec>
  4e1584:	e5d43352 	ldrb	r3, [r4, #850]
  4e1588:	e3530000 	cmp	r3, #0	; 0x0
  4e158c:	0a000009 	beq	4e15b8 <_ZN3Car12UpdatePhysicEf+0x1348>
  4e1590:	e59437d0 	ldr	r3, [r4, #2000]
  4e1594:	e3530000 	cmp	r3, #0	; 0x0
  4e1598:	da000006 	ble	4e15b8 <_ZN3Car12UpdatePhysicEf+0x1348>
  4e159c:	e51f546c 	ldr	r5, [pc, #-1132]	; 4e1138 <_ZN3Car12UpdatePhysicEf+0xec8>
  4e15a0:	e59437dc 	ldr	r3, [r4, #2012]
  4e15a4:	e79a2005 	ldr	r2, [sl, r5]
  4e15a8:	e5933000 	ldr	r3, [r3]
  4e15ac:	e5929000 	ldr	r9, [r2]
  4e15b0:	e1530009 	cmp	r3, r9
  4e15b4:	0a0002c9 	beq	4e20e0 <_ZN3Car12UpdatePhysicEf+0x1e70>
  4e15b8:	e2840e52 	add	r0, r4, #1312	; 0x520
  4e15bc:	e2800004 	add	r0, r0, #4	; 0x4
  4e15c0:	edd07a00 	flds	s15, [r0]
  4e15c4:	eef57a40 	fcmpzs	s15
  4e15c8:	eef1fa10 	fmstat
  4e15cc:	1a00000a 	bne	4e15fc <_ZN3Car12UpdatePhysicEf+0x138c>
  4e15d0:	e2841e52 	add	r1, r4, #1312	; 0x520
  4e15d4:	e281100c 	add	r1, r1, #12	; 0xc
  4e15d8:	edd17a00 	flds	s15, [r1]
  4e15dc:	eef57a40 	fcmpzs	s15
  4e15e0:	eef1fa10 	fmstat
  4e15e4:	1a000004 	bne	4e15fc <_ZN3Car12UpdatePhysicEf+0x138c>
  4e15e8:	e2842e51 	add	r2, r4, #1296	; 0x510
  4e15ec:	edd27a00 	flds	s15, [r2]
  4e15f0:	eef57a40 	fcmpzs	s15
  4e15f4:	eef1fa10 	fmstat
  4e15f8:	0a000282 	beq	4e2008 <_ZN3Car12UpdatePhysicEf+0x1d98>
  4e15fc:	e59d000c 	ldr	r0, [sp, #12]
  4e1600:	e3a02000 	mov	r2, #0	; 0x0
  4e1604:	e5c42544 	strb	r2, [r4, #1348]
  4e1608:	e59d2294 	ldr	r2, [sp, #660]
  4e160c:	e79a3000 	ldr	r3, [sl, r0]
  4e1610:	e5933000 	ldr	r3, [r3]
  4e1614:	e1520003 	cmp	r2, r3
  4e1618:	1a0004c8 	bne	4e2940 <_ZN3Car12UpdatePhysicEf+0x26d0>
  4e161c:	e28ddfa7 	add	sp, sp, #668	; 0x29c
  4e1620:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  4e1624:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4e1628:	eef77a00 	fconsts	s15, #112
  4e162c:	ee377a87 	fadds	s14, s15, s14
  4e1630:	eeb49ac7 	fcmpes	s18, s14
  4e1634:	eef1fa10 	fmstat
  4e1638:	9d857a05 	fstsls	s14, [r5, #20]
  4e163c:	95c59034 	strbls	r9, [r5, #52]
  4e1640:	9affff87 	bls	4e1464 <_ZN3Car12UpdatePhysicEf+0x11f4>
  4e1644:	e5943000 	ldr	r3, [r4]
  4e1648:	e1a00004 	mov	r0, r4
  4e164c:	e1a0e00f 	mov	lr, pc
  4e1650:	e593f0bc 	ldr	pc, [r3, #188]
  4e1654:	e594302c 	ldr	r3, [r4, #44]
  4e1658:	e5933094 	ldr	r3, [r3, #148]
  4e165c:	e0833007 	add	r3, r3, r7
  4e1660:	ed93ba95 	flds	s22, [r3, #596]
  4e1664:	edd07a02 	flds	s15, [r0, #8]
  4e1668:	ed907a05 	flds	s14, [r0, #20]
  4e166c:	ee777a67 	fsubs	s15, s14, s15
  4e1670:	ee399a27 	fadds	s18, s18, s15
  4e1674:	eeb49acb 	fcmpes	s18, s22
  4e1678:	eef1fa10 	fmstat
  4e167c:	d3a03000 	movle	r3, #0	; 0x0
  4e1680:	d5c53034 	strble	r3, [r5, #52]
  4e1684:	daffff76 	ble	4e1464 <_ZN3Car12UpdatePhysicEf+0x11f4>
  4e1688:	e5943000 	ldr	r3, [r4]
  4e168c:	e1a00004 	mov	r0, r4
  4e1690:	e1a0e00f 	mov	lr, pc
  4e1694:	e593f0bc 	ldr	pc, [r3, #188]
  4e1698:	e3a02000 	mov	r2, #0	; 0x0
  4e169c:	edd07a02 	flds	s15, [r0, #8]
  4e16a0:	ed907a05 	flds	s14, [r0, #20]
  4e16a4:	ee777a67 	fsubs	s15, s14, s15
  4e16a8:	edc59a0c 	fsts	s19, [r5, #48]
  4e16ac:	e5c52034 	strb	r2, [r5, #52]
  4e16b0:	ee3bba67 	fsubs	s22, s22, s15
  4e16b4:	ed85ba05 	fsts	s22, [r5, #20]
  4e16b8:	eaffff69 	b	4e1464 <_ZN3Car12UpdatePhysicEf+0x11f4>
  4e16bc:	e594302c 	ldr	r3, [r4, #44]
  4e16c0:	edd47a52 	flds	s15, [r4, #328]
  4e16c4:	edd45a51 	flds	s11, [r4, #324]
  4e16c8:	edd46a53 	flds	s13, [r4, #332]
  4e16cc:	e5933094 	ldr	r3, [r3, #148]
  4e16d0:	e0833007 	add	r3, r3, r7
  4e16d4:	ed936a0b 	flds	s12, [r3, #44]
  4e16d8:	ee667a67 	fnmuls	s15, s12, s15
  4e16dc:	ed935a0a 	flds	s10, [r3, #40]
  4e16e0:	ed936a0c 	flds	s12, [r3, #48]
  4e16e4:	ee457a65 	fnmacs	s15, s10, s11
  4e16e8:	ee467a66 	fnmacs	s15, s12, s13
  4e16ec:	ee677a8c 	fmuls	s15, s15, s24
  4e16f0:	edc57a0c 	fsts	s15, [r5, #48]
  4e16f4:	eaffff4d 	b	4e1430 <_ZN3Car12UpdatePhysicEf+0x11c0>
  4e16f8:	eddd5a62 	flds	s11, [sp, #392]
  4e16fc:	ed9d5a60 	flds	s10, [sp, #384]
  4e1700:	ee687a25 	fmuls	s15, s16, s11
  4e1704:	ed9d6a61 	flds	s12, [sp, #388]
  4e1708:	eddd6a5f 	flds	s13, [sp, #380]
  4e170c:	eddf4af3 	flds	s9, [pc, #972]
  4e1710:	e594c7d0 	ldr	ip, [r4, #2000]
  4e1714:	ee297a05 	fmuls	s14, s18, s10
  4e1718:	ee467a29 	fmacs	s15, s12, s19
  4e171c:	ee067aaa 	fmacs	s14, s13, s21
  4e1720:	eebf4a08 	fconsts	s8, #248
  4e1724:	ee673a04 	fmuls	s7, s14, s8
  4e1728:	ee277a84 	fmuls	s14, s15, s8
  4e172c:	ee637a8a 	fmuls	s15, s7, s20
  4e1730:	ee277a0a 	fmuls	s14, s14, s20
  4e1734:	eafffc27 	b	4e07d8 <_ZN3Car12UpdatePhysicEf+0x568>
  4e1738:	e594302c 	ldr	r3, [r4, #44]
  4e173c:	e5930094 	ldr	r0, [r3, #148]
  4e1740:	e0800006 	add	r0, r0, r6
  4e1744:	ebfbb953 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4e1748:	e3500000 	cmp	r0, #0	; 0x0
  4e174c:	1afffdcb 	bne	4e0e80 <_ZN3Car12UpdatePhysicEf+0xc10>
  4e1750:	ee398a48 	fsubs	s16, s18, s16
  4e1754:	e594302c 	ldr	r3, [r4, #44]
  4e1758:	e59422dc 	ldr	r2, [r4, #732]
  4e175c:	e2888001 	add	r8, r8, #1	; 0x1
  4e1760:	e5933094 	ldr	r3, [r3, #148]
  4e1764:	e0833006 	add	r3, r3, r6
  4e1768:	edd36a0b 	flds	s13, [r3, #44]
  4e176c:	ed937a0a 	flds	s14, [r3, #40]
  4e1770:	eec87a2a 	fdivs	s15, s16, s21
  4e1774:	ee07aaa6 	fmacs	s20, s15, s13
  4e1778:	ee479a87 	fmacs	s19, s15, s14
  4e177c:	eafffdaa 	b	4e0e2c <_ZN3Car12UpdatePhysicEf+0xbbc>
  4e1780:	e59437d0 	ldr	r3, [r4, #2000]
  4e1784:	e5c405c9 	strb	r0, [r4, #1481]
  4e1788:	e3530000 	cmp	r3, #0	; 0x0
  4e178c:	daffff66 	ble	4e152c <_ZN3Car12UpdatePhysicEf+0x12bc>
  4e1790:	e59f3354 	ldr	r3, [pc, #852]	; 4e1aec <_ZN3Car12UpdatePhysicEf+0x187c>
  4e1794:	e59427dc 	ldr	r2, [r4, #2012]
  4e1798:	e79a3003 	ldr	r3, [sl, r3]
  4e179c:	e5920000 	ldr	r0, [r2]
  4e17a0:	e5933000 	ldr	r3, [r3]
  4e17a4:	e1500003 	cmp	r0, r3
  4e17a8:	1affff5f 	bne	4e152c <_ZN3Car12UpdatePhysicEf+0x12bc>
  4e17ac:	e59f333c 	ldr	r3, [pc, #828]	; 4e1af0 <_ZN3Car12UpdatePhysicEf+0x1880>
  4e17b0:	e79a3003 	ldr	r3, [sl, r3]
  4e17b4:	e5d33000 	ldrb	r3, [r3]
  4e17b8:	e3530000 	cmp	r3, #0	; 0x0
  4e17bc:	1affff5a 	bne	4e152c <_ZN3Car12UpdatePhysicEf+0x12bc>
  4e17c0:	ebff5075 	bl	4b599c <_ZN6Player12jumpFinishedEv>
  4e17c4:	eaffff58 	b	4e152c <_ZN3Car12UpdatePhysicEf+0x12bc>
  4e17c8:	e28230a0 	add	r3, r2, #160	; 0xa0
  4e17cc:	ed937a0a 	flds	s14, [r3, #40]
  4e17d0:	eeb47ae7 	fcmpes	s14, s15
  4e17d4:	eef1fa10 	fmstat
  4e17d8:	dafffe90 	ble	4e1220 <_ZN3Car12UpdatePhysicEf+0xfb0>
  4e17dc:	ed927a0a 	flds	s14, [r2, #40]
  4e17e0:	eeb47ae7 	fcmpes	s14, s15
  4e17e4:	eef1fa10 	fmstat
  4e17e8:	cdc27a0c 	fstsgt	s15, [r2, #48]
  4e17ec:	cdc37a0c 	fstsgt	s15, [r3, #48]
  4e17f0:	eafffe8a 	b	4e1220 <_ZN3Car12UpdatePhysicEf+0xfb0>
  4e17f4:	e59412e0 	ldr	r1, [r4, #736]
  4e17f8:	eddf6ab9 	flds	s13, [pc, #740]
  4e17fc:	e5943184 	ldr	r3, [r4, #388]
  4e1800:	edd35a11 	flds	s11, [r3, #68]
  4e1804:	e28120f0 	add	r2, r1, #240	; 0xf0
  4e1808:	e28110a0 	add	r1, r1, #160	; 0xa0
  4e180c:	ed927a03 	flds	s14, [r2, #12]
  4e1810:	ed915a03 	flds	s10, [r1, #12]
  4e1814:	ee355a07 	fadds	s10, s10, s14
  4e1818:	ed914a04 	flds	s8, [r1, #16]
  4e181c:	edd24a04 	flds	s9, [r2, #16]
  4e1820:	ed937a17 	flds	s14, [r3, #92]
  4e1824:	edd39a16 	flds	s19, [r3, #88]
  4e1828:	ed936a12 	flds	s12, [r3, #72]
  4e182c:	ed939a15 	flds	s18, [r3, #84]
  4e1830:	ee255a27 	fmuls	s10, s10, s15
  4e1834:	ee744a24 	fadds	s9, s8, s9
  4e1838:	ee855a26 	fdivs	s10, s10, s13
  4e183c:	ee647aa7 	fmuls	s15, s9, s15
  4e1840:	eec77aa6 	fdivs	s15, s15, s13
  4e1844:	ee756a65 	fsubs	s13, s10, s11
  4e1848:	ee479a26 	fmacs	s19, s14, s13
  4e184c:	ee777ac6 	fsubs	s15, s15, s12
  4e1850:	ee079a67 	fnmacs	s18, s14, s15
  4e1854:	ee297aa9 	fmuls	s14, s19, s19
  4e1858:	ee097a09 	fmacs	s14, s18, s18
  4e185c:	eeb17ac7 	fsqrts	s14, s14
  4e1860:	eeb57a40 	fcmpzs	s14
  4e1864:	eef1fa10 	fmstat
  4e1868:	1dd47ac5 	fldsne	s15, [r4, #788]
  4e186c:	1ec77a87 	fdivsne	s15, s15, s14
  4e1870:	1e699aa7 	fmulsne	s19, s19, s15
  4e1874:	1e299a27 	fmulsne	s18, s18, s15
  4e1878:	eafffcd8 	b	4e0be0 <_ZN3Car12UpdatePhysicEf+0x970>
  4e187c:	e5945184 	ldr	r5, [r4, #388]
  4e1880:	eef57ac0 	fcmpezs	s15
  4e1884:	edd56a16 	flds	s13, [r5, #88]
  4e1888:	ed957a15 	flds	s14, [r5, #84]
  4e188c:	e5953000 	ldr	r3, [r5]
  4e1890:	eef1fa10 	fmstat
  4e1894:	4ddf7a98 	fldsmi	s15, [pc, #608]
  4e1898:	e3530000 	cmp	r3, #0	; 0x0
  4e189c:	eef09a67 	fcpys	s19, s15
  4e18a0:	0d956a17 	fldseq	s12, [r5, #92]
  4e18a4:	1afffd35 	bne	4e0d80 <_ZN3Car12UpdatePhysicEf+0xb10>
  4e18a8:	eafffd4e 	b	4e0de8 <_ZN3Car12UpdatePhysicEf+0xb78>
  4e18ac:	e2821050 	add	r1, r2, #80	; 0x50
  4e18b0:	edd17a0a 	flds	s15, [r1, #40]
  4e18b4:	eef57ac0 	fcmpezs	s15
  4e18b8:	e1a0c001 	mov	ip, r1
  4e18bc:	eef1fa10 	fmstat
  4e18c0:	dafffe31 	ble	4e118c <_ZN3Car12UpdatePhysicEf+0xf1c>
  4e18c4:	edd26a32 	flds	s13, [r2, #200]
  4e18c8:	eef56ac0 	fcmpezs	s13
  4e18cc:	eef1fa10 	fmstat
  4e18d0:	dafffe2d 	ble	4e118c <_ZN3Car12UpdatePhysicEf+0xf1c>
  4e18d4:	e3530000 	cmp	r3, #0	; 0x0
  4e18d8:	da0003f8 	ble	4e28c0 <_ZN3Car12UpdatePhysicEf+0x2650>
  4e18dc:	e3a03000 	mov	r3, #0	; 0x0
  4e18e0:	eddf7a85 	flds	s15, [pc, #532]
  4e18e4:	e1a01003 	mov	r1, r3
  4e18e8:	ea000000 	b	4e18f0 <_ZN3Car12UpdatePhysicEf+0x1680>
  4e18ec:	e59422e0 	ldr	r2, [r4, #736]
  4e18f0:	e0822003 	add	r2, r2, r3
  4e18f4:	edc27a0c 	fsts	s15, [r2, #48]
  4e18f8:	e59422dc 	ldr	r2, [r4, #732]
  4e18fc:	e2811001 	add	r1, r1, #1	; 0x1
  4e1900:	e2833050 	add	r3, r3, #80	; 0x50
  4e1904:	e1520001 	cmp	r2, r1
  4e1908:	cafffff7 	bgt	4e18ec <_ZN3Car12UpdatePhysicEf+0x167c>
  4e190c:	e59422e0 	ldr	r2, [r4, #736]
  4e1910:	edd27a0a 	flds	s15, [r2, #40]
  4e1914:	eef57ac0 	fcmpezs	s15
  4e1918:	e282c050 	add	ip, r2, #80	; 0x50
  4e191c:	eddc7a0a 	flds	s15, [ip, #40]
  4e1920:	eef1fa10 	fmstat
  4e1924:	53a00000 	movpl	r0, #0	; 0x0
  4e1928:	43a00001 	movmi	r0, #1	; 0x1
  4e192c:	eafffe20 	b	4e11b4 <_ZN3Car12UpdatePhysicEf+0xf44>
  4e1930:	eeb17ae7 	fsqrts	s14, s15
  4e1934:	eeb47a47 	fcmps	s14, s14
  4e1938:	eef1fa10 	fmstat
  4e193c:	0afffcde 	beq	4e0cbc <_ZN3Car12UpdatePhysicEf+0xa4c>
  4e1940:	ee170a90 	fmrs	r0, s15
  4e1944:	ebfa3bb7 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4e1948:	eafffcdb 	b	4e0cbc <_ZN3Car12UpdatePhysicEf+0xa4c>
  4e194c:	eddf7a6a 	flds	s15, [pc, #424]
  4e1950:	ee172a90 	fmrs	r2, s15
  4e1954:	e5842514 	str	r2, [r4, #1300]
  4e1958:	e5842524 	str	r2, [r4, #1316]
  4e195c:	e5842510 	str	r2, [r4, #1296]
  4e1960:	e584252c 	str	r2, [r4, #1324]
  4e1964:	eafffb1b 	b	4e05d8 <_ZN3Car12UpdatePhysicEf+0x368>
  4e1968:	e5943000 	ldr	r3, [r4]
  4e196c:	e28d0090 	add	r0, sp, #144	; 0x90
  4e1970:	e1a01004 	mov	r1, r4
  4e1974:	e1a0e00f 	mov	lr, pc
  4e1978:	e593f06c 	ldr	pc, [r3, #108]
  4e197c:	ed9d6a24 	flds	s12, [sp, #144]
  4e1980:	eeb06ac6 	fabss	s12, s12
  4e1984:	ed9f7b53 	vldr	d7, [pc, #332]	; 4e1ad8 <_ZN3Car12UpdatePhysicEf+0x1868>
  4e1988:	eeb76ac6 	fcvtds	d6, s12
  4e198c:	ee367b47 	fsubd	d7, d6, d7
  4e1990:	eeb57bc0 	fcmpezd	d7
  4e1994:	eef1fa10 	fmstat
  4e1998:	5afffd60 	bpl	4e0f20 <_ZN3Car12UpdatePhysicEf+0xcb0>
  4e199c:	e1a01004 	mov	r1, r4
  4e19a0:	e28d0084 	add	r0, sp, #132	; 0x84
  4e19a4:	e5943000 	ldr	r3, [r4]
  4e19a8:	e1a0e00f 	mov	lr, pc
  4e19ac:	e593f06c 	ldr	pc, [r3, #108]
  4e19b0:	eddd7a22 	flds	s15, [sp, #136]
  4e19b4:	eef17a67 	fnegs	s15, s15
  4e19b8:	ed9d7a23 	flds	s14, [sp, #140]
  4e19bc:	e28d0060 	add	r0, sp, #96	; 0x60
  4e19c0:	eeb17a47 	fnegs	s14, s14
  4e19c4:	edcd7a19 	fsts	s15, [sp, #100]
  4e19c8:	eddd7a21 	flds	s15, [sp, #132]
  4e19cc:	eef17a67 	fnegs	s15, s15
  4e19d0:	ed8d7a1a 	fsts	s14, [sp, #104]
  4e19d4:	edcd7a18 	fsts	s15, [sp, #96]
  4e19d8:	ebfc4b7e 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e19dc:	eddd6a18 	flds	s13, [sp, #96]
  4e19e0:	ed9d6a19 	flds	s12, [sp, #100]
  4e19e4:	ee685a26 	fmuls	s11, s16, s13
  4e19e8:	eddf7a3e 	flds	s15, [pc, #248]
  4e19ec:	e5940184 	ldr	r0, [r4, #388]
  4e19f0:	ed907a16 	flds	s14, [r0, #88]
  4e19f4:	edd06a15 	flds	s13, [r0, #84]
  4e19f8:	e28d1f49 	add	r1, sp, #292	; 0x124
  4e19fc:	ee286a06 	fmuls	s12, s16, s12
  4e1a00:	ee866a27 	fdivs	s12, s12, s15
  4e1a04:	eec57aa7 	fdivs	s15, s11, s15
  4e1a08:	ee367a07 	fadds	s14, s12, s14
  4e1a0c:	ee777aa6 	fadds	s15, s15, s13
  4e1a10:	ed8d7a4a 	fsts	s14, [sp, #296]
  4e1a14:	edcd7a49 	fsts	s15, [sp, #292]
  4e1a18:	ebfcf557 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4e1a1c:	eafffd45 	b	4e0f38 <_ZN3Car12UpdatePhysicEf+0xcc8>
  4e1a20:	edd47a40 	flds	s15, [r4, #256]
  4e1a24:	eef57a40 	fcmpzs	s15
  4e1a28:	eef1fa10 	fmstat
  4e1a2c:	0a00001c 	beq	4e1aa4 <_ZN3Car12UpdatePhysicEf+0x1834>
  4e1a30:	eeb59a40 	fcmpzs	s18
  4e1a34:	eef1fa10 	fmstat
  4e1a38:	1a000019 	bne	4e1aa4 <_ZN3Car12UpdatePhysicEf+0x1834>
  4e1a3c:	e5933004 	ldr	r3, [r3, #4]
  4e1a40:	e3a01001 	mov	r1, #1	; 0x1
  4e1a44:	e1a00003 	mov	r0, r3
  4e1a48:	e5933000 	ldr	r3, [r3]
  4e1a4c:	e1a0e00f 	mov	lr, pc
  4e1a50:	e593f054 	ldr	pc, [r3, #84]
  4e1a54:	ed977a04 	flds	s14, [r7, #16]
  4e1a58:	edd77a05 	flds	s15, [r7, #20]
  4e1a5c:	ee777a27 	fadds	s15, s14, s15
  4e1a60:	e1a00007 	mov	r0, r7
  4e1a64:	e5973000 	ldr	r3, [r7]
  4e1a68:	ee276a88 	fmuls	s12, s15, s16
  4e1a6c:	ee161a10 	fmrs	r1, s12
  4e1a70:	e1a0e00f 	mov	lr, pc
  4e1a74:	e593f010 	ldr	pc, [r3, #16]
  4e1a78:	e5973000 	ldr	r3, [r7]
  4e1a7c:	e1a00007 	mov	r0, r7
  4e1a80:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4e1a84:	e1a0e00f 	mov	lr, pc
  4e1a88:	e593f04c 	ldr	pc, [r3, #76]
  4e1a8c:	e59432e0 	ldr	r3, [r4, #736]
  4e1a90:	e3a02001 	mov	r2, #1	; 0x1
  4e1a94:	e0833006 	add	r3, r3, r6
  4e1a98:	e5c32008 	strb	r2, [r3, #8]
  4e1a9c:	e59432dc 	ldr	r3, [r4, #732]
  4e1aa0:	eafffc3f 	b	4e0ba4 <_ZN3Car12UpdatePhysicEf+0x934>
  4e1aa4:	e3520000 	cmp	r2, #0	; 0x0
  4e1aa8:	1affffe3 	bne	4e1a3c <_ZN3Car12UpdatePhysicEf+0x17cc>
  4e1aac:	e5942518 	ldr	r2, [r4, #1304]
  4e1ab0:	e3120002 	tst	r2, #2	; 0x2
  4e1ab4:	0afffc1d 	beq	4e0b30 <_ZN3Car12UpdatePhysicEf+0x8c0>
  4e1ab8:	e59422c4 	ldr	r2, [r4, #708]
  4e1abc:	e3520001 	cmp	r2, #1	; 0x1
  4e1ac0:	1afffc1a 	bne	4e0b30 <_ZN3Car12UpdatePhysicEf+0x8c0>
  4e1ac4:	eaffffdc 	b	4e1a3c <_ZN3Car12UpdatePhysicEf+0x17cc>
  4e1ac8:	e5d42350 	ldrb	r2, [r4, #848]
  4e1acc:	e3520000 	cmp	r2, #0	; 0x0
  4e1ad0:	1afffc33 	bne	4e0ba4 <_ZN3Car12UpdatePhysicEf+0x934>
  4e1ad4:	eafffbf3 	b	4e0aa8 <_ZN3Car12UpdatePhysicEf+0x838>
  4e1ad8:	00000000 	.word	0x00000000
  4e1adc:	40f7ed00 	.word	0x40f7ed00
  4e1ae0:	3e19999a 	.word	0x3e19999a
  4e1ae4:	42c80000 	.word	0x42c80000
  4e1ae8:	447a0000 	.word	0x447a0000
  4e1aec:	00003748 	.word	0x00003748
  4e1af0:	00001740 	.word	0x00001740
  4e1af4:	469c4000 	.word	0x469c4000
  4e1af8:	459c4000 	.word	0x459c4000
  4e1afc:	00000000 	.word	0x00000000
  4e1b00:	3c8efa35 	.word	0x3c8efa35
  4e1b04:	bc8efa35 	.word	0xbc8efa35
  4e1b08:	e5d32034 	ldrb	r2, [r3, #52]
  4e1b0c:	e3520000 	cmp	r2, #0	; 0x0
  4e1b10:	0afffc0f 	beq	4e0b54 <_ZN3Car12UpdatePhysicEf+0x8e4>
  4e1b14:	ed947a26 	flds	s14, [r4, #152]
  4e1b18:	edd47ac7 	flds	s15, [r4, #796]
  4e1b1c:	eeb47ae7 	fcmpes	s14, s15
  4e1b20:	eef1fa10 	fmstat
  4e1b24:	5afffc1d 	bpl	4e0ba0 <_ZN3Car12UpdatePhysicEf+0x930>
  4e1b28:	e5d42350 	ldrb	r2, [r4, #848]
  4e1b2c:	e3520000 	cmp	r2, #0	; 0x0
  4e1b30:	0afffc07 	beq	4e0b54 <_ZN3Car12UpdatePhysicEf+0x8e4>
  4e1b34:	eafffc19 	b	4e0ba0 <_ZN3Car12UpdatePhysicEf+0x930>
  4e1b38:	e59d3014 	ldr	r3, [sp, #20]
  4e1b3c:	e1a0000b 	mov	r0, fp
  4e1b40:	e3a010a6 	mov	r1, #166	; 0xa6
  4e1b44:	e59d2010 	ldr	r2, [sp, #16]
  4e1b48:	ebfa3e0c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e1b4c:	e5973008 	ldr	r3, [r7, #8]
  4e1b50:	eafffbde 	b	4e0ad0 <_ZN3Car12UpdatePhysicEf+0x860>
  4e1b54:	ed5f7a1a 	flds	s15, [pc, #-104]
  4e1b58:	ee647aa7 	fmuls	s15, s9, s15
  4e1b5c:	eeb45ae7 	fcmpes	s10, s15
  4e1b60:	eef1fa10 	fmstat
  4e1b64:	ca000147 	bgt	4e2088 <_ZN3Car12UpdatePhysicEf+0x1e18>
  4e1b68:	ed5f7a1e 	flds	s15, [pc, #-120]
  4e1b6c:	ee647aa7 	fmuls	s15, s9, s15
  4e1b70:	eeb45ae7 	fcmpes	s10, s15
  4e1b74:	eef1fa10 	fmstat
  4e1b78:	dafffb87 	ble	4e099c <_ZN3Car12UpdatePhysicEf+0x72c>
  4e1b7c:	e5943518 	ldr	r3, [r4, #1304]
  4e1b80:	e3130002 	tst	r3, #2	; 0x2
  4e1b84:	0afffb84 	beq	4e099c <_ZN3Car12UpdatePhysicEf+0x72c>
  4e1b88:	eef77a00 	fconsts	s15, #112
  4e1b8c:	edc47a40 	fsts	s15, [r4, #256]
  4e1b90:	eafffb81 	b	4e099c <_ZN3Car12UpdatePhysicEf+0x72c>
  4e1b94:	e59437d0 	ldr	r3, [r4, #2000]
  4e1b98:	e3530000 	cmp	r3, #0	; 0x0
  4e1b9c:	c59427dc 	ldrgt	r2, [r4, #2012]
  4e1ba0:	c5920000 	ldrgt	r0, [r2]
  4e1ba4:	e59026d0 	ldr	r2, [r0, #1744]
  4e1ba8:	e3520002 	cmp	r2, #2	; 0x2
  4e1bac:	1afffcee 	bne	4e0f6c <_ZN3Car12UpdatePhysicEf+0xcfc>
  4e1bb0:	e3530000 	cmp	r3, #0	; 0x0
  4e1bb4:	da0001fa 	ble	4e23a4 <_ZN3Car12UpdatePhysicEf+0x2134>
  4e1bb8:	e59437dc 	ldr	r3, [r4, #2012]
  4e1bbc:	e5935000 	ldr	r5, [r3]
  4e1bc0:	e3550000 	cmp	r5, #0	; 0x0
  4e1bc4:	0a0001f6 	beq	4e23a4 <_ZN3Car12UpdatePhysicEf+0x2134>
  4e1bc8:	e1a01004 	mov	r1, r4
  4e1bcc:	e5943000 	ldr	r3, [r4]
  4e1bd0:	e28d0054 	add	r0, sp, #84	; 0x54
  4e1bd4:	e28d6048 	add	r6, sp, #72	; 0x48
  4e1bd8:	e1a0e00f 	mov	lr, pc
  4e1bdc:	e593f06c 	ldr	pc, [r3, #108]
  4e1be0:	e2850e85 	add	r0, r5, #2128	; 0x850
  4e1be4:	eddd6a15 	flds	s13, [sp, #84]
  4e1be8:	e280000c 	add	r0, r0, #12	; 0xc
  4e1bec:	e2855e86 	add	r5, r5, #2144	; 0x860
  4e1bf0:	ed907a00 	flds	s14, [r0]
  4e1bf4:	ed8d7a18 	fsts	s14, [sp, #96]
  4e1bf8:	ee377a66 	fsubs	s14, s14, s13
  4e1bfc:	edd57a00 	flds	s15, [r5]
  4e1c00:	eddd6a16 	flds	s13, [sp, #88]
  4e1c04:	e28d0060 	add	r0, sp, #96	; 0x60
  4e1c08:	ed1f8a45 	flds	s16, [pc, #-276]
  4e1c0c:	ed8d8a1a 	fsts	s16, [sp, #104]
  4e1c10:	ee777ae6 	fsubs	s15, s15, s13
  4e1c14:	ed8d7a18 	fsts	s14, [sp, #96]
  4e1c18:	edcd7a19 	fsts	s15, [sp, #100]
  4e1c1c:	ebfc4aed 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e1c20:	e1a00006 	mov	r0, r6
  4e1c24:	e1a01004 	mov	r1, r4
  4e1c28:	e5943000 	ldr	r3, [r4]
  4e1c2c:	e1a0e00f 	mov	lr, pc
  4e1c30:	e593f078 	ldr	pc, [r3, #120]
  4e1c34:	e1a00006 	mov	r0, r6
  4e1c38:	ed8d8a14 	fsts	s16, [sp, #80]
  4e1c3c:	ebfc4ae5 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e1c40:	eddd6a13 	flds	s13, [sp, #76]
  4e1c44:	eddd7a19 	flds	s15, [sp, #100]
  4e1c48:	ee667aa7 	fmuls	s15, s13, s15
  4e1c4c:	ed9d6a12 	flds	s12, [sp, #72]
  4e1c50:	eddd6a18 	flds	s13, [sp, #96]
  4e1c54:	ee467a26 	fmacs	s15, s12, s13
  4e1c58:	eddd6a1a 	flds	s13, [sp, #104]
  4e1c5c:	ed9d6a14 	flds	s12, [sp, #80]
  4e1c60:	ee467a26 	fmacs	s15, s12, s13
  4e1c64:	eeb77a00 	fconsts	s14, #112
  4e1c68:	eef47ac7 	fcmpes	s15, s14
  4e1c6c:	eef1fa10 	fmstat
  4e1c70:	cef07a47 	fcpysgt	s15, s14
  4e1c74:	ca000003 	bgt	4e1c88 <_ZN3Car12UpdatePhysicEf+0x1a18>
  4e1c78:	eebf7a00 	fconsts	s14, #240
  4e1c7c:	eef47a47 	fcmps	s15, s14
  4e1c80:	eef1fa10 	fmstat
  4e1c84:	4ef07a47 	fcpysmi	s15, s14
  4e1c88:	eeb75ae7 	fcvtds	d5, s15
  4e1c8c:	ec510b15 	vmov	r0, r1, d5
  4e1c90:	ebfa3caf 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  4e1c94:	ed5f7a67 	flds	s15, [pc, #-412]
  4e1c98:	ee6b7a27 	fmuls	s15, s22, s15
  4e1c9c:	ec410b16 	vmov	d6, r0, r1
  4e1ca0:	eeb77bc6 	fcvtsd	s14, d6
  4e1ca4:	eeb47ae7 	fcmpes	s14, s15
  4e1ca8:	eef1fa10 	fmstat
  4e1cac:	ca000004 	bgt	4e1cc4 <_ZN3Car12UpdatePhysicEf+0x1a54>
  4e1cb0:	ed5f7a6d 	flds	s15, [pc, #-436]
  4e1cb4:	ee6b7a27 	fmuls	s15, s22, s15
  4e1cb8:	eeb47ae7 	fcmpes	s14, s15
  4e1cbc:	eef1fa10 	fmstat
  4e1cc0:	5ef07a47 	fcpyspl	s15, s14
  4e1cc4:	eebf7a00 	fconsts	s14, #240
  4e1cc8:	e5d4350c 	ldrb	r3, [r4, #1292]
  4e1ccc:	e3530000 	cmp	r3, #0	; 0x0
  4e1cd0:	eef76a00 	fconsts	s13, #112
  4e1cd4:	1eb07a66 	fcpysne	s14, s13
  4e1cd8:	ee677a67 	fnmuls	s15, s14, s15
  4e1cdc:	edc47a66 	fsts	s15, [r4, #408]
  4e1ce0:	eafffcc1 	b	4e0fec <_ZN3Car12UpdatePhysicEf+0xd7c>
  4e1ce4:	e5943000 	ldr	r3, [r4]
  4e1ce8:	e28d0078 	add	r0, sp, #120	; 0x78
  4e1cec:	e1a01004 	mov	r1, r4
  4e1cf0:	e1a0e00f 	mov	lr, pc
  4e1cf4:	e593f06c 	ldr	pc, [r3, #108]
  4e1cf8:	ed9d6a1f 	flds	s12, [sp, #124]
  4e1cfc:	eeb06ac6 	fabss	s12, s12
  4e1d00:	ed9f7be8 	vldr	d7, [pc, #928]	; 4e20a8 <_ZN3Car12UpdatePhysicEf+0x1e38>
  4e1d04:	eeb76ac6 	fcvtds	d6, s12
  4e1d08:	ee367b47 	fsubd	d7, d6, d7
  4e1d0c:	eeb57bc0 	fcmpezd	d7
  4e1d10:	eef1fa10 	fmstat
  4e1d14:	5afffc87 	bpl	4e0f38 <_ZN3Car12UpdatePhysicEf+0xcc8>
  4e1d18:	e1a01004 	mov	r1, r4
  4e1d1c:	e28d006c 	add	r0, sp, #108	; 0x6c
  4e1d20:	e5943000 	ldr	r3, [r4]
  4e1d24:	e1a0e00f 	mov	lr, pc
  4e1d28:	e593f06c 	ldr	pc, [r3, #108]
  4e1d2c:	eddd7a1c 	flds	s15, [sp, #112]
  4e1d30:	eef17a67 	fnegs	s15, s15
  4e1d34:	ed9d7a1d 	flds	s14, [sp, #116]
  4e1d38:	e28d0060 	add	r0, sp, #96	; 0x60
  4e1d3c:	eeb17a47 	fnegs	s14, s14
  4e1d40:	edcd7a19 	fsts	s15, [sp, #100]
  4e1d44:	eddd7a1b 	flds	s15, [sp, #108]
  4e1d48:	eef17a67 	fnegs	s15, s15
  4e1d4c:	ed8d7a1a 	fsts	s14, [sp, #104]
  4e1d50:	edcd7a18 	fsts	s15, [sp, #96]
  4e1d54:	ebfc4a9f 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e1d58:	eddd6a18 	flds	s13, [sp, #96]
  4e1d5c:	ed9d6a19 	flds	s12, [sp, #100]
  4e1d60:	ee685a26 	fmuls	s11, s16, s13
  4e1d64:	eddf7adb 	flds	s15, [pc, #876]
  4e1d68:	e5940184 	ldr	r0, [r4, #388]
  4e1d6c:	ed907a16 	flds	s14, [r0, #88]
  4e1d70:	edd06a15 	flds	s13, [r0, #84]
  4e1d74:	e28d1f47 	add	r1, sp, #284	; 0x11c
  4e1d78:	ee286a06 	fmuls	s12, s16, s12
  4e1d7c:	ee866a27 	fdivs	s12, s12, s15
  4e1d80:	eec57aa7 	fdivs	s15, s11, s15
  4e1d84:	ee367a07 	fadds	s14, s12, s14
  4e1d88:	ee777aa6 	fadds	s15, s15, s13
  4e1d8c:	ed8d7a48 	fsts	s14, [sp, #288]
  4e1d90:	edcd7a47 	fsts	s15, [sp, #284]
  4e1d94:	ebfcf478 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4e1d98:	eafffc66 	b	4e0f38 <_ZN3Car12UpdatePhysicEf+0xcc8>
  4e1d9c:	e5943000 	ldr	r3, [r4]
  4e1da0:	e1a00004 	mov	r0, r4
  4e1da4:	e1a0e00f 	mov	lr, pc
  4e1da8:	e593f0c4 	ldr	pc, [r3, #196]
  4e1dac:	e3a03000 	mov	r3, #0	; 0x0
  4e1db0:	e5c430fc 	strb	r3, [r4, #252]
  4e1db4:	eafffc12 	b	4e0e04 <_ZN3Car12UpdatePhysicEf+0xb94>
  4e1db8:	e28d5048 	add	r5, sp, #72	; 0x48
  4e1dbc:	e5943000 	ldr	r3, [r4]
  4e1dc0:	e1a00005 	mov	r0, r5
  4e1dc4:	e1a01004 	mov	r1, r4
  4e1dc8:	e1a0e00f 	mov	lr, pc
  4e1dcc:	e593f06c 	ldr	pc, [r3, #108]
  4e1dd0:	e1a01005 	mov	r1, r5
  4e1dd4:	e594002c 	ldr	r0, [r4, #44]
  4e1dd8:	ebfbd5bd 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4e1ddc:	eddd7a14 	flds	s15, [sp, #80]
  4e1de0:	ee080a10 	fmsr	s16, r0
  4e1de4:	eeb48ae7 	fcmpes	s16, s15
  4e1de8:	e1a00004 	mov	r0, r4
  4e1dec:	eef1fa10 	fmstat
  4e1df0:	d3a05000 	movle	r5, #0	; 0x0
  4e1df4:	c3a05001 	movgt	r5, #1	; 0x1
  4e1df8:	eb051d03 	bl	62920c <_ZNK7Vehicle13hasAWheelDownEv>
  4e1dfc:	e3500000 	cmp	r0, #0	; 0x0
  4e1e00:	0a000162 	beq	4e2390 <_ZN3Car12UpdatePhysicEf+0x2120>
  4e1e04:	e59415dc 	ldr	r1, [r4, #1500]
  4e1e08:	ee071a10 	fmsr	s14, r1
  4e1e0c:	e59425d8 	ldr	r2, [r4, #1496]
  4e1e10:	eeb87ac7 	fsitos	s14, s14
  4e1e14:	ee072a90 	fmsr	s15, r2
  4e1e18:	eef87ae7 	fsitos	s15, s15
  4e1e1c:	eec77a27 	fdivs	s15, s14, s15
  4e1e20:	ed9f7aa2 	flds	s14, [pc, #648]
  4e1e24:	eef47ac7 	fcmpes	s15, s14
  4e1e28:	eef1fa10 	fmstat
  4e1e2c:	cd94aa3d 	fldsgt	s20, [r4, #244]
  4e1e30:	da0001b9 	ble	4e251c <_ZN3Car12UpdatePhysicEf+0x22ac>
  4e1e34:	e5943518 	ldr	r3, [r4, #1304]
  4e1e38:	e3130201 	tst	r3, #268435456	; 0x10000000
  4e1e3c:	1a000201 	bne	4e2648 <_ZN3Car12UpdatePhysicEf+0x23d8>
  4e1e40:	e59432e0 	ldr	r3, [r4, #736]
  4e1e44:	eeb67a00 	fconsts	s14, #96
  4e1e48:	eddf7aa1 	flds	s15, [pc, #644]
  4e1e4c:	e594002c 	ldr	r0, [r4, #44]
  4e1e50:	e28320a0 	add	r2, r3, #160	; 0xa0
  4e1e54:	edd25a03 	flds	s11, [r2, #12]
  4e1e58:	ed925a04 	flds	s10, [r2, #16]
  4e1e5c:	e28320f0 	add	r2, r3, #240	; 0xf0
  4e1e60:	edd26a03 	flds	s13, [r2, #12]
  4e1e64:	ed926a04 	flds	s12, [r2, #16]
  4e1e68:	e2832050 	add	r2, r3, #80	; 0x50
  4e1e6c:	e3a01006 	mov	r1, #6	; 0x6
  4e1e70:	ee356a06 	fadds	s12, s10, s12
  4e1e74:	ee756aa6 	fadds	s13, s11, s13
  4e1e78:	ee266a07 	fmuls	s12, s12, s14
  4e1e7c:	ee666a87 	fmuls	s13, s13, s14
  4e1e80:	ee866a27 	fdivs	s12, s12, s15
  4e1e84:	eec66aa7 	fdivs	s13, s13, s15
  4e1e88:	ed8d6a5c 	fsts	s12, [sp, #368]
  4e1e8c:	edcd6a5b 	fsts	s13, [sp, #364]
  4e1e90:	ed936a03 	flds	s12, [r3, #12]
  4e1e94:	edd26a03 	flds	s13, [r2, #12]
  4e1e98:	edd35a04 	flds	s11, [r3, #16]
  4e1e9c:	ee366a26 	fadds	s12, s12, s13
  4e1ea0:	edd26a04 	flds	s13, [r2, #16]
  4e1ea4:	e3a03000 	mov	r3, #0	; 0x0
  4e1ea8:	e5c434f4 	strb	r3, [r4, #1268]
  4e1eac:	ee756aa6 	fadds	s13, s11, s13
  4e1eb0:	ee266a07 	fmuls	s12, s12, s14
  4e1eb4:	ee666a87 	fmuls	s13, s13, s14
  4e1eb8:	ee867a27 	fdivs	s14, s12, s15
  4e1ebc:	eec67aa7 	fdivs	s15, s13, s15
  4e1ec0:	ed8d7a59 	fsts	s14, [sp, #356]
  4e1ec4:	edcd7a5a 	fsts	s15, [sp, #360]
  4e1ec8:	e5900094 	ldr	r0, [r0, #148]
  4e1ecc:	ebfbb771 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4e1ed0:	e3500000 	cmp	r0, #0	; 0x0
  4e1ed4:	1a0001af 	bne	4e2598 <_ZN3Car12UpdatePhysicEf+0x2328>
  4e1ed8:	e5d43350 	ldrb	r3, [r4, #848]
  4e1edc:	e3530000 	cmp	r3, #0	; 0x0
  4e1ee0:	1a000132 	bne	4e23b0 <_ZN3Car12UpdatePhysicEf+0x2140>
  4e1ee4:	e594302c 	ldr	r3, [r4, #44]
  4e1ee8:	e3530000 	cmp	r3, #0	; 0x0
  4e1eec:	0a00021b 	beq	4e2760 <_ZN3Car12UpdatePhysicEf+0x24f0>
  4e1ef0:	e5d3202c 	ldrb	r2, [r3, #44]
  4e1ef4:	e3520000 	cmp	r2, #0	; 0x0
  4e1ef8:	1a000218 	bne	4e2760 <_ZN3Car12UpdatePhysicEf+0x24f0>
  4e1efc:	e59437d0 	ldr	r3, [r4, #2000]
  4e1f00:	e3530000 	cmp	r3, #0	; 0x0
  4e1f04:	da00000c 	ble	4e1f3c <_ZN3Car12UpdatePhysicEf+0x1ccc>
  4e1f08:	e59437dc 	ldr	r3, [r4, #2012]
  4e1f0c:	e5930000 	ldr	r0, [r3]
  4e1f10:	e3500000 	cmp	r0, #0	; 0x0
  4e1f14:	0a000008 	beq	4e1f3c <_ZN3Car12UpdatePhysicEf+0x1ccc>
  4e1f18:	e5903698 	ldr	r3, [r0, #1688]
  4e1f1c:	e3530000 	cmp	r3, #0	; 0x0
  4e1f20:	0a000005 	beq	4e1f3c <_ZN3Car12UpdatePhysicEf+0x1ccc>
  4e1f24:	e59411b8 	ldr	r1, [r4, #440]
  4e1f28:	eb02c513 	bl	59337c <_ZN9Character13updateCatchUpEf>
  4e1f2c:	ee070a90 	fmsr	s15, r0
  4e1f30:	eef57ac0 	fcmpezs	s15
  4e1f34:	eef1fa10 	fmstat
  4e1f38:	aa00027b 	bge	4e292c <_ZN3Car12UpdatePhysicEf+0x26bc>
  4e1f3c:	e5943184 	ldr	r3, [r4, #388]
  4e1f40:	edd37a16 	flds	s15, [r3, #88]
  4e1f44:	ee67aaa7 	fmuls	s21, s15, s15
  4e1f48:	e1a00004 	mov	r0, r4
  4e1f4c:	edd37a15 	flds	s15, [r3, #84]
  4e1f50:	ee47aaa7 	fmacs	s21, s15, s15
  4e1f54:	eb052cb7 	bl	62d238 <_ZNK7Vehicle14getTargetSpeedEv>
  4e1f58:	ee080a10 	fmsr	s16, r0
  4e1f5c:	e1a00004 	mov	r0, r4
  4e1f60:	eb052cb4 	bl	62d238 <_ZNK7Vehicle14getTargetSpeedEv>
  4e1f64:	ee050a90 	fmsr	s11, r0
  4e1f68:	ee687a25 	fmuls	s15, s16, s11
  4e1f6c:	eef47aea 	fcmpes	s15, s21
  4e1f70:	eef1fa10 	fmstat
  4e1f74:	4a00025d 	bmi	4e28f0 <_ZN3Car12UpdatePhysicEf+0x2680>
  4e1f78:	eef47a6a 	fcmps	s15, s21
  4e1f7c:	eef1fa10 	fmstat
  4e1f80:	028d5f5b 	addeq	r5, sp, #364	; 0x16c
  4e1f84:	0a000014 	beq	4e1fdc <_ZN3Car12UpdatePhysicEf+0x1d6c>
  4e1f88:	edd47a26 	flds	s15, [r4, #152]
  4e1f8c:	eef47aca 	fcmpes	s15, s20
  4e1f90:	e5940184 	ldr	r0, [r4, #388]
  4e1f94:	eef1fa10 	fmstat
  4e1f98:	4a000260 	bmi	4e2920 <_ZN3Car12UpdatePhysicEf+0x26b0>
  4e1f9c:	e5943518 	ldr	r3, [r4, #1304]
  4e1fa0:	e3130002 	tst	r3, #2	; 0x2
  4e1fa4:	0a000002 	beq	4e1fb4 <_ZN3Car12UpdatePhysicEf+0x1d44>
  4e1fa8:	e59432c4 	ldr	r3, [r4, #708]
  4e1fac:	e3530001 	cmp	r3, #1	; 0x1
  4e1fb0:	0a00025a 	beq	4e2920 <_ZN3Car12UpdatePhysicEf+0x26b0>
  4e1fb4:	eddf7a43 	flds	s15, [pc, #268]
  4e1fb8:	eeb07a67 	fcpys	s14, s15
  4e1fbc:	ee777ac9 	fsubs	s15, s15, s18
  4e1fc0:	e28d5f5b 	add	r5, sp, #364	; 0x16c
  4e1fc4:	e28d1f4f 	add	r1, sp, #316	; 0x13c
  4e1fc8:	e1a02005 	mov	r2, r5
  4e1fcc:	ee377a69 	fsubs	s14, s14, s19
  4e1fd0:	edcd7a4f 	fsts	s15, [sp, #316]
  4e1fd4:	ed8d7a50 	fsts	s14, [sp, #320]
  4e1fd8:	ebff05e7 	bl	4a377c <_ZN6b2Body10ApplyForceERK6b2Vec2S2_>
  4e1fdc:	e1a01009 	mov	r1, r9
  4e1fe0:	e1a02005 	mov	r2, r5
  4e1fe4:	e5940184 	ldr	r0, [r4, #388]
  4e1fe8:	ebff060a 	bl	4a3818 <_ZN6b2Body18ApplyLinearImpulseERK6b2Vec2S2_>
  4e1fec:	e5940184 	ldr	r0, [r4, #388]
  4e1ff0:	e28d1f61 	add	r1, sp, #388	; 0x184
  4e1ff4:	e28d2f59 	add	r2, sp, #356	; 0x164
  4e1ff8:	ebff0606 	bl	4a3818 <_ZN6b2Body18ApplyLinearImpulseERK6b2Vec2S2_>
  4e1ffc:	e5d430fc 	ldrb	r3, [r4, #252]
  4e2000:	e2033001 	and	r3, r3, #1	; 0x1
  4e2004:	eafffb32 	b	4e0cd4 <_ZN3Car12UpdatePhysicEf+0xa64>
  4e2008:	e5945184 	ldr	r5, [r4, #388]
  4e200c:	e30c3ccd 	movw	r3, #52429	; 0xcccd
  4e2010:	e1a00004 	mov	r0, r4
  4e2014:	e3a02000 	mov	r2, #0	; 0x0
  4e2018:	e3433e4c 	movt	r3, #15948	; 0x3e4c
  4e201c:	e595105c 	ldr	r1, [r5, #92]
  4e2020:	edcd8a00 	fsts	s17, [sp]
  4e2024:	eb0521f1 	bl	62a7f0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  4e2028:	e1a01000 	mov	r1, r0
  4e202c:	e1a00005 	mov	r0, r5
  4e2030:	ebff05b3 	bl	4a3704 <_ZN6b2Body18SetAngularVelocityEf>
  4e2034:	eafffd70 	b	4e15fc <_ZN3Car12UpdatePhysicEf+0x138c>
  4e2038:	ed927a46 	flds	s14, [r2, #280]
  4e203c:	eeb57ac0 	fcmpezs	s14
  4e2040:	eef1fa10 	fmstat
  4e2044:	cafffe22 	bgt	4e18d4 <_ZN3Car12UpdatePhysicEf+0x1664>
  4e2048:	eafffc59 	b	4e11b4 <_ZN3Car12UpdatePhysicEf+0xf44>
  4e204c:	ee777ae8 	fsubs	s15, s15, s17
  4e2050:	ed9f7a1c 	flds	s14, [pc, #112]
  4e2054:	eef57a40 	fcmpzs	s15
  4e2058:	eef1fa10 	fmstat
  4e205c:	4ef07a47 	fcpysmi	s15, s14
  4e2060:	edc47a40 	fsts	s15, [r4, #256]
  4e2064:	eafffa55 	b	4e09c0 <_ZN3Car12UpdatePhysicEf+0x750>
  4e2068:	eddf7a16 	flds	s15, [pc, #88]
  4e206c:	edc47a40 	fsts	s15, [r4, #256]
  4e2070:	eafffa49 	b	4e099c <_ZN3Car12UpdatePhysicEf+0x72c>
  4e2074:	eef67a00 	fconsts	s15, #96
  4e2078:	e59f3034 	ldr	r3, [pc, #52]	; 4e20b4 <_ZN3Car12UpdatePhysicEf+0x1e44>
  4e207c:	e08f3003 	add	r3, pc, r3
  4e2080:	edc37a00 	fsts	s15, [r3]
  4e2084:	eafffa76 	b	4e0a64 <_ZN3Car12UpdatePhysicEf+0x7f4>
  4e2088:	e5943518 	ldr	r3, [r4, #1304]
  4e208c:	e3130002 	tst	r3, #2	; 0x2
  4e2090:	0ef67a00 	fconstseq	s15, #96
  4e2094:	1afffebb 	bne	4e1b88 <_ZN3Car12UpdatePhysicEf+0x1918>
  4e2098:	edc47a40 	fsts	s15, [r4, #256]
  4e209c:	eafffa3e 	b	4e099c <_ZN3Car12UpdatePhysicEf+0x72c>
  4e20a0:	ed9f5a08 	flds	s10, [pc, #32]
  4e20a4:	eafffbb9 	b	4e0f90 <_ZN3Car12UpdatePhysicEf+0xd20>
  4e20a8:	00000000 	.word	0x00000000
  4e20ac:	40f7ed00 	.word	0x40f7ed00
  4e20b0:	3e99999a 	.word	0x3e99999a
  4e20b4:	00b4c490 	.word	0x00b4c490
  4e20b8:	000047e0 	.word	0x000047e0
  4e20bc:	00001670 	.word	0x00001670
  4e20c0:	00b4c1a8 	.word	0x00b4c1a8
  4e20c4:	80000000 	.word	0x80000000
  4e20c8:	00000000 	.word	0x00000000
  4e20cc:	c2b40000 	.word	0xc2b40000
  4e20d0:	42b40000 	.word	0x42b40000
  4e20d4:	42c80000 	.word	0x42c80000
  4e20d8:	447a0000 	.word	0x447a0000
  4e20dc:	459c4000 	.word	0x459c4000
  4e20e0:	e59432e0 	ldr	r3, [r4, #736]
  4e20e4:	e5d320d4 	ldrb	r2, [r3, #212]
  4e20e8:	e3520000 	cmp	r2, #0	; 0x0
  4e20ec:	0a00001a 	beq	4e215c <_ZN3Car12UpdatePhysicEf+0x1eec>
  4e20f0:	e5d32124 	ldrb	r2, [r3, #292]
  4e20f4:	e3520000 	cmp	r2, #0	; 0x0
  4e20f8:	0a000005 	beq	4e2114 <_ZN3Car12UpdatePhysicEf+0x1ea4>
  4e20fc:	e5d32034 	ldrb	r2, [r3, #52]
  4e2100:	e3520000 	cmp	r2, #0	; 0x0
  4e2104:	1a000002 	bne	4e2114 <_ZN3Car12UpdatePhysicEf+0x1ea4>
  4e2108:	e5d32084 	ldrb	r2, [r3, #132]
  4e210c:	e3520000 	cmp	r2, #0	; 0x0
  4e2110:	0a000109 	beq	4e253c <_ZN3Car12UpdatePhysicEf+0x22cc>
  4e2114:	eef27a04 	fconsts	s15, #36
  4e2118:	ed947acf 	flds	s14, [r4, #828]
  4e211c:	eeb47ae7 	fcmpes	s14, s15
  4e2120:	eef1fa10 	fmstat
  4e2124:	ca00002f 	bgt	4e21e8 <_ZN3Car12UpdatePhysicEf+0x1f78>
  4e2128:	ed5f7a1a 	flds	s15, [pc, #-104]
  4e212c:	edc47acf 	fsts	s15, [r4, #828]
  4e2130:	e5d320d4 	ldrb	r2, [r3, #212]
  4e2134:	e3520000 	cmp	r2, #0	; 0x0
  4e2138:	0a000013 	beq	4e218c <_ZN3Car12UpdatePhysicEf+0x1f1c>
  4e213c:	eef27a04 	fconsts	s15, #36
  4e2140:	ed947ad0 	flds	s14, [r4, #832]
  4e2144:	eeb47ae7 	fcmpes	s14, s15
  4e2148:	eef1fa10 	fmstat
  4e214c:	ca000050 	bgt	4e2294 <_ZN3Car12UpdatePhysicEf+0x2024>
  4e2150:	ed5f7a24 	flds	s15, [pc, #-144]
  4e2154:	edc47ad0 	fsts	s15, [r4, #832]
  4e2158:	eafffd16 	b	4e15b8 <_ZN3Car12UpdatePhysicEf+0x1348>
  4e215c:	e5d32124 	ldrb	r2, [r3, #292]
  4e2160:	e3520000 	cmp	r2, #0	; 0x0
  4e2164:	1affffea 	bne	4e2114 <_ZN3Car12UpdatePhysicEf+0x1ea4>
  4e2168:	e5d32034 	ldrb	r2, [r3, #52]
  4e216c:	e3520000 	cmp	r2, #0	; 0x0
  4e2170:	1affffe7 	bne	4e2114 <_ZN3Car12UpdatePhysicEf+0x1ea4>
  4e2174:	e5d32084 	ldrb	r2, [r3, #132]
  4e2178:	e3520000 	cmp	r2, #0	; 0x0
  4e217c:	1affffe4 	bne	4e2114 <_ZN3Car12UpdatePhysicEf+0x1ea4>
  4e2180:	e3520000 	cmp	r2, #0	; 0x0
  4e2184:	0afffd0b 	beq	4e15b8 <_ZN3Car12UpdatePhysicEf+0x1348>
  4e2188:	eaffffeb 	b	4e213c <_ZN3Car12UpdatePhysicEf+0x1ecc>
  4e218c:	e5d32124 	ldrb	r2, [r3, #292]
  4e2190:	e3520000 	cmp	r2, #0	; 0x0
  4e2194:	1affffe8 	bne	4e213c <_ZN3Car12UpdatePhysicEf+0x1ecc>
  4e2198:	e5d32034 	ldrb	r2, [r3, #52]
  4e219c:	e3520000 	cmp	r2, #0	; 0x0
  4e21a0:	05d32084 	ldrbeq	r2, [r3, #132]
  4e21a4:	0afffff5 	beq	4e2180 <_ZN3Car12UpdatePhysicEf+0x1f10>
  4e21a8:	e5d33084 	ldrb	r3, [r3, #132]
  4e21ac:	e3530000 	cmp	r3, #0	; 0x0
  4e21b0:	0affffe1 	beq	4e213c <_ZN3Car12UpdatePhysicEf+0x1ecc>
  4e21b4:	e28d0018 	add	r0, sp, #24	; 0x18
  4e21b8:	ed948ad0 	flds	s16, [r4, #832]
  4e21bc:	edd47a51 	flds	s15, [r4, #324]
  4e21c0:	edcd7a06 	fsts	s15, [sp, #24]
  4e21c4:	edd47a52 	flds	s15, [r4, #328]
  4e21c8:	edcd7a07 	fsts	s15, [sp, #28]
  4e21cc:	edd47a53 	flds	s15, [r4, #332]
  4e21d0:	edcd7a08 	fsts	s15, [sp, #32]
  4e21d4:	ebfc5202 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  4e21d8:	ee050a10 	fmsr	s10, r0
  4e21dc:	ee058a28 	fmacs	s16, s10, s17
  4e21e0:	ed848ad0 	fsts	s16, [r4, #832]
  4e21e4:	eafffcf3 	b	4e15b8 <_ZN3Car12UpdatePhysicEf+0x1348>
  4e21e8:	eebd7ac7 	ftosizs	s14, s14
  4e21ec:	e1a00009 	mov	r0, r9
  4e21f0:	e28d6f65 	add	r6, sp, #404	; 0x194
  4e21f4:	ee178a10 	fmrs	r8, s14
  4e21f8:	e0881088 	add	r1, r8, r8, lsl #1
  4e21fc:	ee071a10 	fmsr	s14, r1
  4e2200:	eeb87ac7 	fsitos	s14, s14
  4e2204:	eec77a27 	fdivs	s15, s14, s15
  4e2208:	eefd7ae7 	ftosizs	s15, s15
  4e220c:	ee177a90 	fmrs	r7, s15
  4e2210:	ebff552d 	bl	4b76cc <_ZN6Player13getReputationEv>
  4e2214:	e0801007 	add	r1, r0, r7
  4e2218:	e1a00009 	mov	r0, r9
  4e221c:	ebff552f 	bl	4b76e0 <_ZN6Player13setReputationEi>
  4e2220:	e51f2170 	ldr	r2, [pc, #-368]	; 4e20b8 <_ZN3Car12UpdatePhysicEf+0x1e48>
  4e2224:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  4e2228:	e3031219 	movw	r1, #12825	; 0x3219
  4e222c:	e3403001 	movt	r3, #1	; 0x1
  4e2230:	e79a2002 	ldr	r2, [sl, r2]
  4e2234:	e5922000 	ldr	r2, [r2]
  4e2238:	e7920003 	ldr	r0, [r2, r3]
  4e223c:	eb0108c1 	bl	524548 <_ZNK13StringManager9getStringEi>
  4e2240:	e1a03007 	mov	r3, r7
  4e2244:	e1a02008 	mov	r2, r8
  4e2248:	e1a01000 	mov	r1, r0
  4e224c:	e1a00006 	mov	r0, r6
  4e2250:	ebfa3bed 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4e2254:	ebfab9ec 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4e2258:	e5903004 	ldr	r3, [r0, #4]
  4e225c:	e3530000 	cmp	r3, #0	; 0x0
  4e2260:	0a000003 	beq	4e2274 <_ZN3Car12UpdatePhysicEf+0x2004>
  4e2264:	ebfab9e8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4e2268:	e1a01006 	mov	r1, r6
  4e226c:	e5900004 	ldr	r0, [r0, #4]
  4e2270:	eb036d14 	bl	5bd6c8 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc>
  4e2274:	edd47acf 	flds	s15, [r4, #828]
  4e2278:	eefd7ae7 	ftosizs	s15, s15
  4e227c:	e51f31c8 	ldr	r3, [pc, #-456]	; 4e20bc <_ZN3Car12UpdatePhysicEf+0x1e4c>
  4e2280:	e79a0003 	ldr	r0, [sl, r3]
  4e2284:	ee171a90 	fmrs	r1, s15
  4e2288:	ebfdf239 	bl	45eb74 <_ZN18AchievementManager13recordWheelieEi>
  4e228c:	e59432e0 	ldr	r3, [r4, #736]
  4e2290:	eaffffa4 	b	4e2128 <_ZN3Car12UpdatePhysicEf+0x1eb8>
  4e2294:	eebd7ac7 	ftosizs	s14, s14
  4e2298:	e79a3005 	ldr	r3, [sl, r5]
  4e229c:	e28d5f65 	add	r5, sp, #404	; 0x194
  4e22a0:	e5938000 	ldr	r8, [r3]
  4e22a4:	e1a00008 	mov	r0, r8
  4e22a8:	ee177a10 	fmrs	r7, s14
  4e22ac:	e0873087 	add	r3, r7, r7, lsl #1
  4e22b0:	e1a03083 	lsl	r3, r3, #1
  4e22b4:	ee073a10 	fmsr	s14, r3
  4e22b8:	eeb87ac7 	fsitos	s14, s14
  4e22bc:	eec77a27 	fdivs	s15, s14, s15
  4e22c0:	eefd7ae7 	ftosizs	s15, s15
  4e22c4:	ee176a90 	fmrs	r6, s15
  4e22c8:	ebff54ff 	bl	4b76cc <_ZN6Player13getReputationEv>
  4e22cc:	e0801006 	add	r1, r0, r6
  4e22d0:	e1a00008 	mov	r0, r8
  4e22d4:	ebff5501 	bl	4b76e0 <_ZN6Player13setReputationEi>
  4e22d8:	e51f2228 	ldr	r2, [pc, #-552]	; 4e20b8 <_ZN3Car12UpdatePhysicEf+0x1e48>
  4e22dc:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  4e22e0:	e303121a 	movw	r1, #12826	; 0x321a
  4e22e4:	e3403001 	movt	r3, #1	; 0x1
  4e22e8:	e79a2002 	ldr	r2, [sl, r2]
  4e22ec:	e5922000 	ldr	r2, [r2]
  4e22f0:	e7920003 	ldr	r0, [r2, r3]
  4e22f4:	eb010893 	bl	524548 <_ZNK13StringManager9getStringEi>
  4e22f8:	e1a03006 	mov	r3, r6
  4e22fc:	e1a02007 	mov	r2, r7
  4e2300:	e1a01000 	mov	r1, r0
  4e2304:	e1a00005 	mov	r0, r5
  4e2308:	ebfa3bbf 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4e230c:	ebfab9be 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4e2310:	e5903004 	ldr	r3, [r0, #4]
  4e2314:	e3530000 	cmp	r3, #0	; 0x0
  4e2318:	0a000003 	beq	4e232c <_ZN3Car12UpdatePhysicEf+0x20bc>
  4e231c:	ebfab9ba 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4e2320:	e1a01005 	mov	r1, r5
  4e2324:	e5900004 	ldr	r0, [r0, #4]
  4e2328:	eb036ce6 	bl	5bd6c8 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc>
  4e232c:	edd47ad0 	flds	s15, [r4, #832]
  4e2330:	eefd7ae7 	ftosizs	s15, s15
  4e2334:	e51f3280 	ldr	r3, [pc, #-640]	; 4e20bc <_ZN3Car12UpdatePhysicEf+0x1e4c>
  4e2338:	e79a0003 	ldr	r0, [sl, r3]
  4e233c:	ee171a90 	fmrs	r1, s15
  4e2340:	ebfdf20e 	bl	45eb80 <_ZN18AchievementManager13recordStoppieEi>
  4e2344:	eaffff81 	b	4e2150 <_ZN3Car12UpdatePhysicEf+0x1ee0>
  4e2348:	e1a00004 	mov	r0, r4
  4e234c:	eb050839 	bl	624438 <_ZN7Vehicle11getVelDirecEv>
  4e2350:	e3500003 	cmp	r0, #3	; 0x3
  4e2354:	0afff93c 	beq	4e084c <_ZN3Car12UpdatePhysicEf+0x5dc>
  4e2358:	e51f32a0 	ldr	r3, [pc, #-672]	; 4e20c0 <_ZN3Car12UpdatePhysicEf+0x1e50>
  4e235c:	eef07a48 	fcpys	s15, s16
  4e2360:	e08f3003 	add	r3, pc, r3
  4e2364:	ed838a00 	fsts	s16, [r3]
  4e2368:	eafff93a 	b	4e0858 <_ZN3Car12UpdatePhysicEf+0x5e8>
  4e236c:	e1a00005 	mov	r0, r5
  4e2370:	eb00eab4 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4e2374:	eafffad5 	b	4e0ed0 <_ZN3Car12UpdatePhysicEf+0xc60>
  4e2378:	e1a00005 	mov	r0, r5
  4e237c:	eb00eab1 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4e2380:	eafffa85 	b	4e0d9c <_ZN3Car12UpdatePhysicEf+0xb2c>
  4e2384:	e1a00005 	mov	r0, r5
  4e2388:	eb00eaae 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4e238c:	eafffa90 	b	4e0dd4 <_ZN3Car12UpdatePhysicEf+0xb64>
  4e2390:	e3550000 	cmp	r5, #0	; 0x0
  4e2394:	1afffe9a 	bne	4e1e04 <_ZN3Car12UpdatePhysicEf+0x1b94>
  4e2398:	e5d430fc 	ldrb	r3, [r4, #252]
  4e239c:	e2033001 	and	r3, r3, #1	; 0x1
  4e23a0:	eafffa4b 	b	4e0cd4 <_ZN3Car12UpdatePhysicEf+0xa64>
  4e23a4:	ed5f7aba 	flds	s15, [pc, #-744]
  4e23a8:	edc47a66 	fsts	s15, [r4, #408]
  4e23ac:	eafffb0e 	b	4e0fec <_ZN3Car12UpdatePhysicEf+0xd7c>
  4e23b0:	e5942184 	ldr	r2, [r4, #388]
  4e23b4:	e2843f57 	add	r3, r4, #348	; 0x15c
  4e23b8:	ed5f7abe 	flds	s15, [pc, #-760]
  4e23bc:	e282201c 	add	r2, r2, #28	; 0x1c
  4e23c0:	e8920003 	ldm	r2, {r0, r1}
  4e23c4:	edcd7a58 	fsts	s15, [sp, #352]
  4e23c8:	e28d2f57 	add	r2, sp, #348	; 0x15c
  4e23cc:	e58d2000 	str	r2, [sp]
  4e23d0:	e8830003 	stm	r3, {r0, r1}
  4e23d4:	e2841e51 	add	r1, r4, #1296	; 0x510
  4e23d8:	e5d4350c 	ldrb	r3, [r4, #1292]
  4e23dc:	ed917a00 	flds	s14, [r1]
  4e23e0:	edd46a58 	flds	s13, [r4, #352]
  4e23e4:	ed946a57 	flds	s12, [r4, #348]
  4e23e8:	e3530000 	cmp	r3, #0	; 0x0
  4e23ec:	ed8d6a18 	fsts	s12, [sp, #96]
  4e23f0:	edcd6a19 	fsts	s13, [sp, #100]
  4e23f4:	ed1f6acc 	flds	s12, [pc, #-816]
  4e23f8:	ed5f6acc 	flds	s13, [pc, #-816]
  4e23fc:	1ef06a46 	fcpysne	s13, s12
  4e2400:	edcd7a57 	fsts	s15, [sp, #348]
  4e2404:	e28d0060 	add	r0, sp, #96	; 0x60
  4e2408:	ee667a87 	fmuls	s15, s13, s14
  4e240c:	eeb75ae7 	fcvtds	d5, s15
  4e2410:	ec532b15 	vmov	r2, r3, d5
  4e2414:	eb00c969 	bl	5149c0 <_ZN6glitch4core8vector2dIfE8rotateByEdRKS2_>
  4e2418:	e5d4354e 	ldrb	r3, [r4, #1358]
  4e241c:	e59422e0 	ldr	r2, [r4, #736]
  4e2420:	eddd7a18 	flds	s15, [sp, #96]
  4e2424:	e3530000 	cmp	r3, #0	; 0x0
  4e2428:	edc47a57 	fsts	s15, [r4, #348]
  4e242c:	e28230f0 	add	r3, r2, #240	; 0xf0
  4e2430:	ed9d7a19 	flds	s14, [sp, #100]
  4e2434:	e28220a0 	add	r2, r2, #160	; 0xa0
  4e2438:	ed847a58 	fsts	s14, [r4, #352]
  4e243c:	ed926a04 	flds	s12, [r2, #16]
  4e2440:	edd36a04 	flds	s13, [r3, #16]
  4e2444:	ed925a03 	flds	s10, [r2, #12]
  4e2448:	edd35a03 	flds	s11, [r3, #12]
  4e244c:	0a0000f9 	beq	4e2838 <_ZN3Car12UpdatePhysicEf+0x25c8>
  4e2450:	eeb67a00 	fconsts	s14, #96
  4e2454:	edd44a26 	flds	s9, [r4, #152]
  4e2458:	eef44ac7 	fcmpes	s9, s14
  4e245c:	eef1fa10 	fmstat
  4e2460:	da0000f4 	ble	4e2838 <_ZN3Car12UpdatePhysicEf+0x25c8>
  4e2464:	ee755a25 	fadds	s11, s10, s11
  4e2468:	ed5f7ae7 	flds	s15, [pc, #-924]
  4e246c:	e5941184 	ldr	r1, [r4, #388]
  4e2470:	e28d0f5d 	add	r0, sp, #372	; 0x174
  4e2474:	e28d2f55 	add	r2, sp, #340	; 0x154
  4e2478:	ee766a26 	fadds	s13, s12, s13
  4e247c:	ee266a87 	fmuls	s12, s13, s14
  4e2480:	ee656a87 	fmuls	s13, s11, s14
  4e2484:	ee867a27 	fdivs	s14, s12, s15
  4e2488:	eec67aa7 	fdivs	s15, s13, s15
  4e248c:	ed8d7a56 	fsts	s14, [sp, #344]
  4e2490:	edcd7a55 	fsts	s15, [sp, #340]
  4e2494:	ebff04aa 	bl	4a3744 <_ZNK6b2Body31GetLinearVelocityFromWorldPointERK6b2Vec2>
  4e2498:	eddd6a5e 	flds	s13, [sp, #376]
  4e249c:	ee667aa6 	fmuls	s15, s13, s13
  4e24a0:	ed9d7a5d 	flds	s14, [sp, #372]
  4e24a4:	ee477a07 	fmacs	s15, s14, s14
  4e24a8:	eef17ae7 	fsqrts	s15, s15
  4e24ac:	eef57a40 	fcmpzs	s15
  4e24b0:	eef1fa10 	fmstat
  4e24b4:	1d1f6af9 	fldsne	s12, [pc, #-996]
  4e24b8:	1e866a27 	fdivsne	s12, s12, s15
  4e24bc:	0dd47a57 	fldseq	s15, [r4, #348]
  4e24c0:	1dd47a57 	fldsne	s15, [r4, #348]
  4e24c4:	1e666a86 	fmulsne	s13, s13, s12
  4e24c8:	1e277a06 	fmulsne	s14, s14, s12
  4e24cc:	ed1f6afe 	flds	s12, [pc, #-1016]
  4e24d0:	ee685a86 	fmuls	s11, s17, s12
  4e24d4:	ed946a58 	flds	s12, [r4, #352]
  4e24d8:	e5940184 	ldr	r0, [r4, #388]
  4e24dc:	e28d1f53 	add	r1, sp, #332	; 0x14c
  4e24e0:	e28d2f5b 	add	r2, sp, #364	; 0x16c
  4e24e4:	ee657aa7 	fmuls	s15, s11, s15
  4e24e8:	ee256a86 	fmuls	s12, s11, s12
  4e24ec:	edc47a57 	fsts	s15, [r4, #348]
  4e24f0:	ee377ac7 	fsubs	s14, s15, s14
  4e24f4:	ed846a58 	fsts	s12, [r4, #352]
  4e24f8:	ee766a66 	fsubs	s13, s12, s13
  4e24fc:	ed8d7a53 	fsts	s14, [sp, #332]
  4e2500:	edcd6a54 	fsts	s13, [sp, #336]
  4e2504:	ebff049c 	bl	4a377c <_ZN6b2Body10ApplyForceERK6b2Vec2S2_>
  4e2508:	eef77a00 	fconsts	s15, #112
  4e250c:	e5d430fc 	ldrb	r3, [r4, #252]
  4e2510:	e2033001 	and	r3, r3, #1	; 0x1
  4e2514:	edc47a40 	fsts	s15, [r4, #256]
  4e2518:	eafff9ed 	b	4e0cd4 <_ZN3Car12UpdatePhysicEf+0xa64>
  4e251c:	ed9f7aed 	flds	s14, [pc, #948]
  4e2520:	eef47ac7 	fcmpes	s15, s14
  4e2524:	eef1fa10 	fmstat
  4e2528:	4dd47a3d 	fldsmi	s15, [r4, #244]
  4e252c:	5d947a3d 	fldspl	s14, [r4, #244]
  4e2530:	ee27aa87 	fmuls	s20, s15, s14
  4e2534:	ee3aaa0a 	fadds	s20, s20, s20
  4e2538:	eafffe3d 	b	4e1e34 <_ZN3Car12UpdatePhysicEf+0x1bc4>
  4e253c:	e28d0024 	add	r0, sp, #36	; 0x24
  4e2540:	ed948acf 	flds	s16, [r4, #828]
  4e2544:	edd47a51 	flds	s15, [r4, #324]
  4e2548:	edcd7a09 	fsts	s15, [sp, #36]
  4e254c:	edd47a52 	flds	s15, [r4, #328]
  4e2550:	edcd7a0a 	fsts	s15, [sp, #40]
  4e2554:	edd47a53 	flds	s15, [r4, #332]
  4e2558:	edcd7a0b 	fsts	s15, [sp, #44]
  4e255c:	ebfc5120 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  4e2560:	e59432e0 	ldr	r3, [r4, #736]
  4e2564:	ee050a10 	fmsr	s10, r0
  4e2568:	ee058a28 	fmacs	s16, s10, s17
  4e256c:	ed848acf 	fsts	s16, [r4, #828]
  4e2570:	eafffeee 	b	4e2130 <_ZN3Car12UpdatePhysicEf+0x1ec0>
  4e2574:	eeb75ae7 	fcvtds	d5, s15
  4e2578:	e30e3377 	movw	r3, #58231	; 0xe377
  4e257c:	e3a0220a 	mov	r2, #-1610612736	; 0xa0000000
  4e2580:	e3433ff9 	movt	r3, #16377	; 0x3ff9
  4e2584:	ec510b15 	vmov	r0, r1, d5
  4e2588:	ebfa3ad4 	bl	3710e0 <_ZN3glf11GlobalsBaseD1Ev-0x468>
  4e258c:	ec410b16 	vmov	d6, r0, r1
  4e2590:	eeb75bc6 	fcvtsd	s10, d6
  4e2594:	eafffa7d 	b	4e0f90 <_ZN3Car12UpdatePhysicEf+0xd20>
  4e2598:	e5943000 	ldr	r3, [r4]
  4e259c:	e28d00b4 	add	r0, sp, #180	; 0xb4
  4e25a0:	e1a01004 	mov	r1, r4
  4e25a4:	e1a0e00f 	mov	lr, pc
  4e25a8:	e593f06c 	ldr	pc, [r3, #108]
  4e25ac:	e3550000 	cmp	r5, #0	; 0x0
  4e25b0:	eddd7a2f 	flds	s15, [sp, #188]
  4e25b4:	0afffe47 	beq	4e1ed8 <_ZN3Car12UpdatePhysicEf+0x1c68>
  4e25b8:	ee378ac8 	fsubs	s16, s15, s16
  4e25bc:	e1a00004 	mov	r0, r4
  4e25c0:	eb051aea 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4e25c4:	eddf7ac4 	flds	s15, [pc, #784]
  4e25c8:	eeb48ae7 	fcmpes	s16, s15
  4e25cc:	eef1fa10 	fmstat
  4e25d0:	4a000002 	bmi	4e25e0 <_ZN3Car12UpdatePhysicEf+0x2370>
  4e25d4:	e3500000 	cmp	r0, #0	; 0x0
  4e25d8:	0e888a27 	fdivseq	s16, s16, s15
  4e25dc:	0a000002 	beq	4e25ec <_ZN3Car12UpdatePhysicEf+0x237c>
  4e25e0:	eeb78a00 	fconsts	s16, #112
  4e25e4:	e3a03001 	mov	r3, #1	; 0x1
  4e25e8:	e5c434f4 	strb	r3, [r4, #1268]
  4e25ec:	e28d0f5d 	add	r0, sp, #372	; 0x174
  4e25f0:	e5941184 	ldr	r1, [r4, #388]
  4e25f4:	e28d2f5b 	add	r2, sp, #364	; 0x16c
  4e25f8:	ebff0451 	bl	4a3744 <_ZNK6b2Body31GetLinearVelocityFromWorldPointERK6b2Vec2>
  4e25fc:	eddd9a5e 	flds	s19, [sp, #376]
  4e2600:	ee697aa9 	fmuls	s15, s19, s19
  4e2604:	ed9d9a5d 	flds	s18, [sp, #372]
  4e2608:	ee497a09 	fmacs	s15, s18, s18
  4e260c:	eef17ae7 	fsqrts	s15, s15
  4e2610:	eef57ac0 	fcmpezs	s15
  4e2614:	eef1fa10 	fmstat
  4e2618:	da000006 	ble	4e2638 <_ZN3Car12UpdatePhysicEf+0x23c8>
  4e261c:	ed947ac5 	flds	s14, [r4, #788]
  4e2620:	ee686a07 	fmuls	s13, s16, s14
  4e2624:	eeb17a04 	fconsts	s14, #20
  4e2628:	ee267a87 	fmuls	s14, s13, s14
  4e262c:	eec77a27 	fdivs	s15, s14, s15
  4e2630:	ee699aa7 	fmuls	s19, s19, s15
  4e2634:	ee299a27 	fmuls	s18, s18, s15
  4e2638:	eef77a00 	fconsts	s15, #112
  4e263c:	ee378ac8 	fsubs	s16, s15, s16
  4e2640:	ee2aaa08 	fmuls	s20, s20, s16
  4e2644:	eafffe23 	b	4e1ed8 <_ZN3Car12UpdatePhysicEf+0x1c68>
  4e2648:	e59f329c 	ldr	r3, [pc, #668]	; 4e28ec <_ZN3Car12UpdatePhysicEf+0x267c>
  4e264c:	e79a6003 	ldr	r6, [sl, r3]
  4e2650:	e5963000 	ldr	r3, [r6]
  4e2654:	e1a00003 	mov	r0, r3
  4e2658:	e5933000 	ldr	r3, [r3]
  4e265c:	e1a0e00f 	mov	lr, pc
  4e2660:	e593f140 	ldr	pc, [r3, #320]
  4e2664:	e3500000 	cmp	r0, #0	; 0x0
  4e2668:	0afffdf4 	beq	4e1e40 <_ZN3Car12UpdatePhysicEf+0x1bd0>
  4e266c:	eeb77b00 	fconstd	d7, #112
  4e2670:	e2843e51 	add	r3, r4, #1296	; 0x510
  4e2674:	ed935a00 	flds	s10, [r3]
  4e2678:	ed9f6b94 	vldr	d6, [pc, #592]	; 4e28d0 <_ZN3Car12UpdatePhysicEf+0x2660>
  4e267c:	e5963000 	ldr	r3, [r6]
  4e2680:	e28d70d8 	add	r7, sp, #216	; 0xd8
  4e2684:	e28d60cc 	add	r6, sp, #204	; 0xcc
  4e2688:	e1a00003 	mov	r0, r3
  4e268c:	e5933000 	ldr	r3, [r3]
  4e2690:	eeb75ac5 	fcvtds	d5, s10
  4e2694:	ee057b06 	fmacd	d7, d5, d6
  4e2698:	eeb7aaca 	fcvtds	d10, s20
  4e269c:	ee2a7b07 	fmuld	d7, d10, d7
  4e26a0:	eef7abc7 	fcvtsd	s21, d7
  4e26a4:	e1a0e00f 	mov	lr, pc
  4e26a8:	e593f140 	ldr	pc, [r3, #320]
  4e26ac:	e1a03000 	mov	r3, r0
  4e26b0:	e1a00007 	mov	r0, r7
  4e26b4:	e1a01003 	mov	r1, r3
  4e26b8:	e5933000 	ldr	r3, [r3]
  4e26bc:	e1a0e00f 	mov	lr, pc
  4e26c0:	e593f06c 	ldr	pc, [r3, #108]
  4e26c4:	e5943000 	ldr	r3, [r4]
  4e26c8:	e1a00006 	mov	r0, r6
  4e26cc:	e1a01004 	mov	r1, r4
  4e26d0:	e1a0e00f 	mov	lr, pc
  4e26d4:	e593f06c 	ldr	pc, [r3, #108]
  4e26d8:	e1a01007 	mov	r1, r7
  4e26dc:	e1a02006 	mov	r2, r6
  4e26e0:	e28d0060 	add	r0, sp, #96	; 0x60
  4e26e4:	ebfc4861 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4e26e8:	e5943000 	ldr	r3, [r4]
  4e26ec:	e28d00c0 	add	r0, sp, #192	; 0xc0
  4e26f0:	e1a01004 	mov	r1, r4
  4e26f4:	e1a0e00f 	mov	lr, pc
  4e26f8:	e593f078 	ldr	pc, [r3, #120]
  4e26fc:	eddd6a31 	flds	s13, [sp, #196]
  4e2700:	eddd7a19 	flds	s15, [sp, #100]
  4e2704:	ee667aa7 	fmuls	s15, s13, s15
  4e2708:	ed9d6a30 	flds	s12, [sp, #192]
  4e270c:	eddd6a18 	flds	s13, [sp, #96]
  4e2710:	ee467a26 	fmacs	s15, s12, s13
  4e2714:	eddd6a1a 	flds	s13, [sp, #104]
  4e2718:	ed9d6a32 	flds	s12, [sp, #200]
  4e271c:	ee467a26 	fmacs	s15, s12, s13
  4e2720:	eddf6a6e 	flds	s13, [pc, #440]
  4e2724:	eec77aa6 	fdivs	s15, s15, s13
  4e2728:	eeb77a00 	fconsts	s14, #112
  4e272c:	eef47ac7 	fcmpes	s15, s14
  4e2730:	eef1fa10 	fmstat
  4e2734:	cef07a47 	fcpysgt	s15, s14
  4e2738:	ca000003 	bgt	4e274c <_ZN3Car12UpdatePhysicEf+0x24dc>
  4e273c:	eebf7a00 	fconsts	s14, #240
  4e2740:	eef47a47 	fcmps	s15, s14
  4e2744:	eef1fa10 	fmstat
  4e2748:	4ef07a47 	fcpysmi	s15, s14
  4e274c:	ee2aaaa7 	fmuls	s20, s21, s15
  4e2750:	eddf7a63 	flds	s15, [pc, #396]
  4e2754:	ee4aaa27 	fmacs	s21, s20, s15
  4e2758:	eeb0aa6a 	fcpys	s20, s21
  4e275c:	eafffdb7 	b	4e1e40 <_ZN3Car12UpdatePhysicEf+0x1bd0>
  4e2760:	e5932094 	ldr	r2, [r3, #148]
  4e2764:	edd27a96 	flds	s15, [r2, #600]
  4e2768:	edcd7a18 	fsts	s15, [sp, #96]
  4e276c:	edd27a97 	flds	s15, [r2, #604]
  4e2770:	edcd7a19 	fsts	s15, [sp, #100]
  4e2774:	edd27a98 	flds	s15, [r2, #608]
  4e2778:	eeb17a67 	fnegs	s14, s15
  4e277c:	edcd7a1a 	fsts	s15, [sp, #104]
  4e2780:	e5933094 	ldr	r3, [r3, #148]
  4e2784:	edd37a0c 	flds	s15, [r3, #48]
  4e2788:	eeb47ae7 	fcmpes	s14, s15
  4e278c:	eef1fa10 	fmstat
  4e2790:	da000005 	ble	4e27ac <_ZN3Car12UpdatePhysicEf+0x253c>
  4e2794:	edd37a0a 	flds	s15, [r3, #40]
  4e2798:	edcd7a18 	fsts	s15, [sp, #96]
  4e279c:	edd37a0b 	flds	s15, [r3, #44]
  4e27a0:	edcd7a19 	fsts	s15, [sp, #100]
  4e27a4:	edd37a0c 	flds	s15, [r3, #48]
  4e27a8:	edcd7a1a 	fsts	s15, [sp, #104]
  4e27ac:	e28d0060 	add	r0, sp, #96	; 0x60
  4e27b0:	e5943184 	ldr	r3, [r4, #388]
  4e27b4:	ed949a57 	flds	s18, [r4, #348]
  4e27b8:	edd49a58 	flds	s19, [r4, #352]
  4e27bc:	ed9f8a49 	flds	s16, [pc, #292]
  4e27c0:	ed93aa16 	flds	s20, [r3, #88]
  4e27c4:	edd3aa15 	flds	s21, [r3, #84]
  4e27c8:	ed8d8a1a 	fsts	s16, [sp, #104]
  4e27cc:	ebfc4801 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e27d0:	ed9d6a19 	flds	s12, [sp, #100]
  4e27d4:	ee697a86 	fmuls	s15, s19, s12
  4e27d8:	eddd6a18 	flds	s13, [sp, #96]
  4e27dc:	ed9d7a1a 	flds	s14, [sp, #104]
  4e27e0:	ee497a26 	fmacs	s15, s18, s13
  4e27e4:	ee277a08 	fmuls	s14, s14, s16
  4e27e8:	ee777a87 	fadds	s15, s15, s14
  4e27ec:	eef47ac8 	fcmpes	s15, s16
  4e27f0:	eef1fa10 	fmstat
  4e27f4:	4a000012 	bmi	4e2844 <_ZN3Car12UpdatePhysicEf+0x25d4>
  4e27f8:	ee6a7a06 	fmuls	s15, s20, s12
  4e27fc:	ee467aaa 	fmacs	s15, s13, s21
  4e2800:	ee777a27 	fadds	s15, s14, s15
  4e2804:	eef47ac8 	fcmpes	s15, s16
  4e2808:	eef1fa10 	fmstat
  4e280c:	4a00000c 	bmi	4e2844 <_ZN3Car12UpdatePhysicEf+0x25d4>
  4e2810:	e5940184 	ldr	r0, [r4, #388]
  4e2814:	e28d1f4b 	add	r1, sp, #300	; 0x12c
  4e2818:	e28d2f5b 	add	r2, sp, #364	; 0x16c
  4e281c:	ed8d9a4b 	fsts	s18, [sp, #300]
  4e2820:	edcd9a4c 	fsts	s19, [sp, #304]
  4e2824:	ebff03d4 	bl	4a377c <_ZN6b2Body10ApplyForceERK6b2Vec2S2_>
  4e2828:	e594302c 	ldr	r3, [r4, #44]
  4e282c:	e3a02000 	mov	r2, #0	; 0x0
  4e2830:	e5c3202c 	strb	r2, [r3, #44]
  4e2834:	eafffed7 	b	4e2398 <_ZN3Car12UpdatePhysicEf+0x2128>
  4e2838:	ed9f7a2a 	flds	s14, [pc, #168]
  4e283c:	eef06a47 	fcpys	s13, s14
  4e2840:	eaffff21 	b	4e24cc <_ZN3Car12UpdatePhysicEf+0x225c>
  4e2844:	e5940184 	ldr	r0, [r4, #388]
  4e2848:	e3a05000 	mov	r5, #0	; 0x0
  4e284c:	e28d1f4d 	add	r1, sp, #308	; 0x134
  4e2850:	e58d5134 	str	r5, [sp, #308]
  4e2854:	e58d5138 	str	r5, [sp, #312]
  4e2858:	ebfcf1c7 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4e285c:	e5940184 	ldr	r0, [r4, #388]
  4e2860:	e1a01005 	mov	r1, r5
  4e2864:	ebff03a6 	bl	4a3704 <_ZN6b2Body18SetAngularVelocityEf>
  4e2868:	e59432dc 	ldr	r3, [r4, #732]
  4e286c:	e3530000 	cmp	r3, #0	; 0x0
  4e2870:	da00000a 	ble	4e28a0 <_ZN3Car12UpdatePhysicEf+0x2630>
  4e2874:	e3a03000 	mov	r3, #0	; 0x0
  4e2878:	ee075a90 	fmsr	s15, r5
  4e287c:	e1a02003 	mov	r2, r3
  4e2880:	e59412e0 	ldr	r1, [r4, #736]
  4e2884:	e2822001 	add	r2, r2, #1	; 0x1
  4e2888:	e0811003 	add	r1, r1, r3
  4e288c:	edc17a0c 	fsts	s15, [r1, #48]
  4e2890:	e59412dc 	ldr	r1, [r4, #732]
  4e2894:	e2833050 	add	r3, r3, #80	; 0x50
  4e2898:	e1510002 	cmp	r1, r2
  4e289c:	cafffff7 	bgt	4e2880 <_ZN3Car12UpdatePhysicEf+0x2610>
  4e28a0:	eddf7a10 	flds	s15, [pc, #64]
  4e28a4:	edc47a50 	fsts	s15, [r4, #320]
  4e28a8:	edc47a51 	fsts	s15, [r4, #324]
  4e28ac:	edc47a52 	fsts	s15, [r4, #328]
  4e28b0:	edc47a53 	fsts	s15, [r4, #332]
  4e28b4:	edc47a4e 	fsts	s15, [r4, #312]
  4e28b8:	edc47a4f 	fsts	s15, [r4, #316]
  4e28bc:	eaffffd9 	b	4e2828 <_ZN3Car12UpdatePhysicEf+0x25b8>
  4e28c0:	e1a0c001 	mov	ip, r1
  4e28c4:	edd17a0a 	flds	s15, [r1, #40]
  4e28c8:	eafffa39 	b	4e11b4 <_ZN3Car12UpdatePhysicEf+0xf44>
  4e28cc:	e320f000 	nop	{0}
  4e28d0:	66666666 	.word	0x66666666
  4e28d4:	bfe66666 	.word	0xbfe66666
  4e28d8:	3e19999a 	.word	0x3e19999a
  4e28dc:	c3160000 	.word	0xc3160000
  4e28e0:	44bb8000 	.word	0x44bb8000
  4e28e4:	3f4ccccd 	.word	0x3f4ccccd
  4e28e8:	00000000 	.word	0x00000000
  4e28ec:	00003748 	.word	0x00003748
  4e28f0:	eec77aaa 	fdivs	s15, s15, s21
  4e28f4:	e5940184 	ldr	r0, [r4, #388]
  4e28f8:	edd06a16 	flds	s13, [r0, #88]
  4e28fc:	ed907a15 	flds	s14, [r0, #84]
  4e2900:	e28d1f51 	add	r1, sp, #324	; 0x144
  4e2904:	e28d5f5b 	add	r5, sp, #364	; 0x16c
  4e2908:	ee277a87 	fmuls	s14, s15, s14
  4e290c:	ee677aa6 	fmuls	s15, s15, s13
  4e2910:	ed8d7a51 	fsts	s14, [sp, #324]
  4e2914:	edcd7a52 	fsts	s15, [sp, #328]
  4e2918:	ebfcf197 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4e291c:	eafffdae 	b	4e1fdc <_ZN3Car12UpdatePhysicEf+0x1d6c>
  4e2920:	ed947a58 	flds	s14, [r4, #352]
  4e2924:	edd47a57 	flds	s15, [r4, #348]
  4e2928:	eafffda3 	b	4e1fbc <_ZN3Car12UpdatePhysicEf+0x1d4c>
  4e292c:	e1a01000 	mov	r1, r0
  4e2930:	e3a02001 	mov	r2, #1	; 0x1
  4e2934:	e1a00004 	mov	r0, r4
  4e2938:	eb052a37 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  4e293c:	eafffd7e 	b	4e1f3c <_ZN3Car12UpdatePhysicEf+0x1ccc>
  4e2940:	ebfa3839 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
