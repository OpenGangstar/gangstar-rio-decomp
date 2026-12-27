/* _ZN9EngineCar9MoveTrainEf
 * EngineCar::MoveTrain(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26014
 * Address: 0x004fc2c0  Size: 0x478
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26014
 * Status: analysis listing
 */

004fc2c0 <_ZN9EngineCar9MoveTrainEf>:
  4fc2c0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4fc2c4:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  4fc2c8:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  4fc2cc:	e1a05000 	mov	r5, r0
  4fc2d0:	e1a08001 	mov	r8, r1
  4fc2d4:	ebffff6f 	bl	4fc098 <_ZN9EngineCar15getCurrentSpeedEf>
  4fc2d8:	e5d53168 	ldrb	r3, [r5, #360]
  4fc2dc:	e3530000 	cmp	r3, #0	; 0x0
  4fc2e0:	ee070a90 	fmsr	s15, r0
  4fc2e4:	e5850180 	str	r0, [r5, #384]
  4fc2e8:	1a00010f 	bne	4fc72c <_ZN9EngineCar9MoveTrainEf+0x46c>
  4fc2ec:	e5d53169 	ldrb	r3, [r5, #361]
  4fc2f0:	e3530000 	cmp	r3, #0	; 0x0
  4fc2f4:	1a00010c 	bne	4fc72c <_ZN9EngineCar9MoveTrainEf+0x46c>
  4fc2f8:	ed9f7af7 	flds	s14, [pc, #988]
  4fc2fc:	ee068a90 	fmsr	s13, r8
  4fc300:	eef78a00 	fconsts	s17, #112
  4fc304:	e5d5315c 	ldrb	r3, [r5, #348]
  4fc308:	e3530000 	cmp	r3, #0	; 0x0
  4fc30c:	eef46ac7 	fcmpes	s13, s14
  4fc310:	eeff6a00 	fconsts	s13, #240
  4fc314:	0ef08a66 	fcpyseq	s17, s13
  4fc318:	eef1fa10 	fmstat
  4fc31c:	5e078a10 	fmsrpl	s14, r8
  4fc320:	e3530000 	cmp	r3, #0	; 0x0
  4fc324:	ee278a87 	fmuls	s16, s15, s14
  4fc328:	1a000006 	bne	4fc348 <_ZN9EngineCar9MoveTrainEf+0x88>
  4fc32c:	e5951170 	ldr	r1, [r5, #368]
  4fc330:	e5952174 	ldr	r2, [r5, #372]
  4fc334:	e1510002 	cmp	r1, r2
  4fc338:	0a000002 	beq	4fc348 <_ZN9EngineCar9MoveTrainEf+0x88>
  4fc33c:	e2850e17 	add	r0, r5, #368	; 0x170
  4fc340:	eb0062e2 	bl	514ed0 <_ZNKSt6vectorIP8TrainCar13GameAllocatorIS1_EE4sizeEv>
  4fc344:	e5d5315c 	ldrb	r3, [r5, #348]
  4fc348:	ee289a28 	fmuls	s18, s16, s17
  4fc34c:	edd57a54 	flds	s15, [r5, #336]
  4fc350:	e3530000 	cmp	r3, #0	; 0x0
  4fc354:	e3a03000 	mov	r3, #0	; 0x0
  4fc358:	e5cd3077 	strb	r3, [sp, #119]
  4fc35c:	ed957a46 	flds	s14, [r5, #280]
  4fc360:	ee398a27 	fadds	s16, s18, s15
  4fc364:	eef66a00 	fconsts	s13, #96
  4fc368:	ee078a26 	fmacs	s16, s14, s13
  4fc36c:	1a0000df 	bne	4fc6f0 <_ZN9EngineCar9MoveTrainEf+0x430>
  4fc370:	e1a00005 	mov	r0, r5
  4fc374:	eb000286 	bl	4fcd94 <_ZN9EngineCar14getTrainLengthEv>
  4fc378:	ee070a90 	fmsr	s15, r0
  4fc37c:	eef47ac8 	fcmpes	s15, s16
  4fc380:	eef1fa10 	fmstat
  4fc384:	ca0000e4 	bgt	4fc71c <_ZN9EngineCar9MoveTrainEf+0x45c>
  4fc388:	e5951158 	ldr	r1, [r5, #344]
  4fc38c:	edd57a54 	flds	s15, [r5, #336]
  4fc390:	ed957a46 	flds	s14, [r5, #280]
  4fc394:	eddf6ad1 	flds	s13, [pc, #836]
  4fc398:	ee678a26 	fmuls	s17, s14, s13
  4fc39c:	ed9f8ad0 	flds	s16, [pc, #832]
  4fc3a0:	e28d0040 	add	r0, sp, #64	; 0x40
  4fc3a4:	ed8d8a19 	fsts	s16, [sp, #100]
  4fc3a8:	ed8d8a1a 	fsts	s16, [sp, #104]
  4fc3ac:	ed8d8a1b 	fsts	s16, [sp, #108]
  4fc3b0:	ed8d8a16 	fsts	s16, [sp, #88]
  4fc3b4:	ed8d8a17 	fsts	s16, [sp, #92]
  4fc3b8:	ed8d8a18 	fsts	s16, [sp, #96]
  4fc3bc:	ed8d8a13 	fsts	s16, [sp, #76]
  4fc3c0:	ed8d8a14 	fsts	s16, [sp, #80]
  4fc3c4:	ed8d8a15 	fsts	s16, [sp, #84]
  4fc3c8:	e2853f53 	add	r3, r5, #332	; 0x14c
  4fc3cc:	e28d7077 	add	r7, sp, #119	; 0x77
  4fc3d0:	e28d204c 	add	r2, sp, #76	; 0x4c
  4fc3d4:	e58d7000 	str	r7, [sp]
  4fc3d8:	e28db064 	add	fp, sp, #100	; 0x64
  4fc3dc:	e58d200c 	str	r2, [sp, #12]
  4fc3e0:	e28d9070 	add	r9, sp, #112	; 0x70
  4fc3e4:	e28da058 	add	sl, sp, #88	; 0x58
  4fc3e8:	ee399a27 	fadds	s18, s18, s15
  4fc3ec:	ee796a68 	fsubs	s13, s18, s17
  4fc3f0:	ed859a54 	fsts	s18, [r5, #336]
  4fc3f4:	ee162a90 	fmrs	r2, s13
  4fc3f8:	ebfecb09 	bl	4af024 <_ZN4Path16getPointAtLengthEfRjRb>
  4fc3fc:	ee787aa8 	fadds	s15, s17, s17
  4fc400:	e595214c 	ldr	r2, [r5, #332]
  4fc404:	e1a0300b 	mov	r3, fp
  4fc408:	e3a01001 	mov	r1, #1	; 0x1
  4fc40c:	e1a00005 	mov	r0, r5
  4fc410:	ed9d9a10 	flds	s18, [sp, #64]
  4fc414:	ed9daa11 	flds	s20, [sp, #68]
  4fc418:	e58d2070 	str	r2, [sp, #112]
  4fc41c:	eddd9a12 	flds	s19, [sp, #72]
  4fc420:	ed8d9a19 	fsts	s18, [sp, #100]
  4fc424:	ed8daa1a 	fsts	s20, [sp, #104]
  4fc428:	edcd9a1b 	fsts	s19, [sp, #108]
  4fc42c:	e58d9000 	str	r9, [sp]
  4fc430:	e58d7004 	str	r7, [sp, #4]
  4fc434:	ee172a90 	fmrs	r2, s15
  4fc438:	ebfffdfb 	bl	4fbc2c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb>
  4fc43c:	eddd7a19 	flds	s15, [sp, #100]
  4fc440:	ee777ac9 	fsubs	s15, s15, s18
  4fc444:	ed9d7a1a 	flds	s14, [sp, #104]
  4fc448:	e1a0000a 	mov	r0, sl
  4fc44c:	ee377a4a 	fsubs	s14, s14, s20
  4fc450:	edcd7a16 	fsts	s15, [sp, #88]
  4fc454:	eddd7a1b 	flds	s15, [sp, #108]
  4fc458:	ee777ae9 	fsubs	s15, s15, s19
  4fc45c:	ed8d7a17 	fsts	s14, [sp, #92]
  4fc460:	edcd7a18 	fsts	s15, [sp, #96]
  4fc464:	ebfbe0db 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4fc468:	eddd7a16 	flds	s15, [sp, #88]
  4fc46c:	ee089aa7 	fmacs	s18, s17, s15
  4fc470:	eddd7a18 	flds	s15, [sp, #96]
  4fc474:	e1a00005 	mov	r0, r5
  4fc478:	e59d100c 	ldr	r1, [sp, #12]
  4fc47c:	ee489aa7 	fmacs	s19, s17, s15
  4fc480:	eddd7a17 	flds	s15, [sp, #92]
  4fc484:	ed8d9a13 	fsts	s18, [sp, #76]
  4fc488:	ee08aaa7 	fmacs	s20, s17, s15
  4fc48c:	edcd9a15 	fsts	s19, [sp, #84]
  4fc490:	ed8daa14 	fsts	s20, [sp, #80]
  4fc494:	ebfff6aa 	bl	4f9f44 <_ZN8TrainCar11SetPositionERKN6glitch4core8vector3dIfEE>
  4fc498:	e5953000 	ldr	r3, [r5]
  4fc49c:	e1a00005 	mov	r0, r5
  4fc4a0:	e1a0100a 	mov	r1, sl
  4fc4a4:	e1a0e00f 	mov	lr, pc
  4fc4a8:	e593f080 	ldr	pc, [r3, #128]
  4fc4ac:	e1a02008 	mov	r2, r8
  4fc4b0:	e1a00005 	mov	r0, r5
  4fc4b4:	e1a01005 	mov	r1, r5
  4fc4b8:	eb0000e2 	bl	4fc848 <_ZN9EngineCar10spinWheelsEP8TrainCarf>
  4fc4bc:	eef77a00 	fconsts	s15, #112
  4fc4c0:	ed957a5b 	flds	s14, [r5, #364]
  4fc4c4:	e1a00005 	mov	r0, r5
  4fc4c8:	eeb47ae7 	fcmpes	s14, s15
  4fc4cc:	eef1fa10 	fmstat
  4fc4d0:	5d957a60 	fldspl	s14, [r5, #384]
  4fc4d4:	5ddf7a83 	fldspl	s15, [pc, #524]
  4fc4d8:	5e878a27 	fdivspl	s16, s14, s15
  4fc4dc:	ee181a10 	fmrs	r1, s16
  4fc4e0:	ebfffa06 	bl	4fad00 <_ZN8TrainCar14setSoundVolumeEf>
  4fc4e4:	e5953000 	ldr	r3, [r5]
  4fc4e8:	e28d0034 	add	r0, sp, #52	; 0x34
  4fc4ec:	e1a01005 	mov	r1, r5
  4fc4f0:	e1a0e00f 	mov	lr, pc
  4fc4f4:	e593f06c 	ldr	pc, [r3, #108]
  4fc4f8:	e5d5317c 	ldrb	r3, [r5, #380]
  4fc4fc:	e3530000 	cmp	r3, #0	; 0x0
  4fc500:	0a000089 	beq	4fc72c <_ZN9EngineCar9MoveTrainEf+0x46c>
  4fc504:	eef6aa00 	fconsts	s21, #96
  4fc508:	e28d2028 	add	r2, sp, #40	; 0x28
  4fc50c:	edd57a46 	flds	s15, [r5, #280]
  4fc510:	e5956170 	ldr	r6, [r5, #368]
  4fc514:	e28d301c 	add	r3, sp, #28	; 0x1c
  4fc518:	e58d2010 	str	r2, [sp, #16]
  4fc51c:	eddfba6f 	flds	s23, [pc, #444]
  4fc520:	ed9fca71 	flds	s24, [pc, #452]
  4fc524:	e58d3014 	str	r3, [sp, #20]
  4fc528:	eddfca6e 	flds	s25, [pc, #440]
  4fc52c:	e1a00002 	mov	r0, r2
  4fc530:	ee27aaaa 	fmuls	s20, s15, s21
  4fc534:	eeb7ba00 	fconsts	s22, #112
  4fc538:	ea00001f 	b	4fc5bc <_ZN9EngineCar9MoveTrainEf+0x2fc>
  4fc53c:	ee488a06 	fmacs	s17, s16, s12
  4fc540:	e1a00004 	mov	r0, r4
  4fc544:	e59d100c 	ldr	r1, [sp, #12]
  4fc548:	ee089a26 	fmacs	s18, s16, s13
  4fc54c:	edcd8a15 	fsts	s17, [sp, #84]
  4fc550:	ee489a07 	fmacs	s19, s16, s14
  4fc554:	ed8d9a13 	fsts	s18, [sp, #76]
  4fc558:	edcd9a14 	fsts	s19, [sp, #80]
  4fc55c:	e5943000 	ldr	r3, [r4]
  4fc560:	e1a0e00f 	mov	lr, pc
  4fc564:	e593f07c 	ldr	pc, [r3, #124]
  4fc568:	e5943000 	ldr	r3, [r4]
  4fc56c:	e1a00004 	mov	r0, r4
  4fc570:	e1a0100a 	mov	r1, sl
  4fc574:	e1a0e00f 	mov	lr, pc
  4fc578:	e593f080 	ldr	pc, [r3, #128]
  4fc57c:	e1a00005 	mov	r0, r5
  4fc580:	e1a01004 	mov	r1, r4
  4fc584:	e1a02008 	mov	r2, r8
  4fc588:	eb0000ae 	bl	4fc848 <_ZN9EngineCar10spinWheelsEP8TrainCarf>
  4fc58c:	edd57a5b 	flds	s15, [r5, #364]
  4fc590:	eef47acb 	fcmpes	s15, s22
  4fc594:	eddf7a52 	flds	s15, [pc, #328]
  4fc598:	e1a00004 	mov	r0, r4
  4fc59c:	eef1fa10 	fmstat
  4fc5a0:	5dd57a60 	fldspl	s15, [r5, #384]
  4fc5a4:	5ec77aac 	fdivspl	s15, s15, s25
  4fc5a8:	ee171a90 	fmrs	r1, s15
  4fc5ac:	ebfff9d3 	bl	4fad00 <_ZN8TrainCar14setSoundVolumeEf>
  4fc5b0:	edd47a46 	flds	s15, [r4, #280]
  4fc5b4:	ee07aaaa 	fmacs	s20, s15, s21
  4fc5b8:	e59d0010 	ldr	r0, [sp, #16]
  4fc5bc:	e5953174 	ldr	r3, [r5, #372]
  4fc5c0:	e1560003 	cmp	r6, r3
  4fc5c4:	0a000058 	beq	4fc72c <_ZN9EngineCar9MoveTrainEf+0x46c>
  4fc5c8:	e4964004 	ldr	r4, [r6], #4
  4fc5cc:	e1a01004 	mov	r1, r4
  4fc5d0:	e5943000 	ldr	r3, [r4]
  4fc5d4:	e1a0e00f 	mov	lr, pc
  4fc5d8:	e593f06c 	ldr	pc, [r3, #108]
  4fc5dc:	eef06a4c 	fcpys	s13, s24
  4fc5e0:	ed947a46 	flds	s14, [r4, #280]
  4fc5e4:	edd57a54 	flds	s15, [r5, #336]
  4fc5e8:	e59d0014 	ldr	r0, [sp, #20]
  4fc5ec:	e2843f53 	add	r3, r4, #332	; 0x14c
  4fc5f0:	ee476a2a 	fmacs	s13, s14, s21
  4fc5f4:	ee36aa8a 	fadds	s20, s13, s20
  4fc5f8:	ee278a2b 	fmuls	s16, s14, s23
  4fc5fc:	ee777aca 	fsubs	s15, s15, s20
  4fc600:	edc47a54 	fsts	s15, [r4, #336]
  4fc604:	ee777ac8 	fsubs	s15, s15, s16
  4fc608:	e5951158 	ldr	r1, [r5, #344]
  4fc60c:	e58d7000 	str	r7, [sp]
  4fc610:	ee172a90 	fmrs	r2, s15
  4fc614:	ebfeca82 	bl	4af024 <_ZN4Path16getPointAtLengthEfRjRb>
  4fc618:	ee786a08 	fadds	s13, s16, s16
  4fc61c:	ed9d9a07 	flds	s18, [sp, #28]
  4fc620:	eddd9a08 	flds	s19, [sp, #32]
  4fc624:	eddd8a09 	flds	s17, [sp, #36]
  4fc628:	ed8d9a19 	fsts	s18, [sp, #100]
  4fc62c:	edcd9a1a 	fsts	s19, [sp, #104]
  4fc630:	edcd8a1b 	fsts	s17, [sp, #108]
  4fc634:	e594c14c 	ldr	ip, [r4, #332]
  4fc638:	e1a0300b 	mov	r3, fp
  4fc63c:	e1a00005 	mov	r0, r5
  4fc640:	e3a01001 	mov	r1, #1	; 0x1
  4fc644:	e58d9000 	str	r9, [sp]
  4fc648:	e58d7004 	str	r7, [sp, #4]
  4fc64c:	e58dc070 	str	ip, [sp, #112]
  4fc650:	ee162a90 	fmrs	r2, s13
  4fc654:	ebfffd74 	bl	4fbc2c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb>
  4fc658:	ed9d7a1a 	flds	s14, [sp, #104]
  4fc65c:	ee377a69 	fsubs	s14, s14, s19
  4fc660:	eddd6a19 	flds	s13, [sp, #100]
  4fc664:	ed9d6a1b 	flds	s12, [sp, #108]
  4fc668:	ee677a07 	fmuls	s15, s14, s14
  4fc66c:	ed8d7a17 	fsts	s14, [sp, #92]
  4fc670:	ee766ac9 	fsubs	s13, s13, s18
  4fc674:	ee467aa6 	fmacs	s15, s13, s13
  4fc678:	edcd6a16 	fsts	s13, [sp, #88]
  4fc67c:	ee366a68 	fsubs	s12, s12, s17
  4fc680:	ee467a06 	fmacs	s15, s12, s12
  4fc684:	ed8d6a18 	fsts	s12, [sp, #96]
  4fc688:	eef57a40 	fcmpzs	s15
  4fc68c:	eef1fa10 	fmstat
  4fc690:	0affffa9 	beq	4fc53c <_ZN9EngineCar9MoveTrainEf+0x27c>
  4fc694:	eeb17ae7 	fsqrts	s14, s15
  4fc698:	ee170a90 	fmrs	r0, s15
  4fc69c:	eeb47a47 	fcmps	s14, s14
  4fc6a0:	eef1fa10 	fmstat
  4fc6a4:	0a000001 	beq	4fc6b0 <_ZN9EngineCar9MoveTrainEf+0x3f0>
  4fc6a8:	ebf9d05e 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4fc6ac:	ee070a10 	fmsr	s14, r0
  4fc6b0:	eecb7a07 	fdivs	s15, s22, s14
  4fc6b4:	ed9d7a18 	flds	s14, [sp, #96]
  4fc6b8:	ee276a87 	fmuls	s12, s15, s14
  4fc6bc:	ed9d7a16 	flds	s14, [sp, #88]
  4fc6c0:	ee676a87 	fmuls	s13, s15, s14
  4fc6c4:	ed9d7a17 	flds	s14, [sp, #92]
  4fc6c8:	ed8d6a18 	fsts	s12, [sp, #96]
  4fc6cc:	ee277a87 	fmuls	s14, s15, s14
  4fc6d0:	edcd6a16 	fsts	s13, [sp, #88]
  4fc6d4:	ed8d7a17 	fsts	s14, [sp, #92]
  4fc6d8:	eaffff97 	b	4fc53c <_ZN9EngineCar9MoveTrainEf+0x27c>
  4fc6dc:	3ba3d70a 	.word	0x3ba3d70a
  4fc6e0:	3ecccccd 	.word	0x3ecccccd
  4fc6e4:	00000000 	.word	0x00000000
  4fc6e8:	44bb8000 	.word	0x44bb8000
  4fc6ec:	42700000 	.word	0x42700000
  4fc6f0:	e5951158 	ldr	r1, [r5, #344]
  4fc6f4:	e59130b0 	ldr	r3, [r1, #176]
  4fc6f8:	e59120b4 	ldr	r2, [r1, #180]
  4fc6fc:	e0632002 	rsb	r2, r3, r2
  4fc700:	e1a02142 	asr	r2, r2, #2
  4fc704:	e2422001 	sub	r2, r2, #1	; 0x1
  4fc708:	e0832102 	add	r2, r3, r2, lsl #2
  4fc70c:	edd26a00 	flds	s13, [r2]
  4fc710:	eeb48ae6 	fcmpes	s16, s13
  4fc714:	eef1fa10 	fmstat
  4fc718:	daffff1d 	ble	4fc394 <_ZN9EngineCar9MoveTrainEf+0xd4>
  4fc71c:	e1a00005 	mov	r0, r5
  4fc720:	ebfffc7f 	bl	4fb924 <_ZN9EngineCar15ChangeDirectionEv>
  4fc724:	e3a03001 	mov	r3, #1	; 0x1
  4fc728:	e5c53169 	strb	r3, [r5, #361]
  4fc72c:	e28dd07c 	add	sp, sp, #124	; 0x7c
  4fc730:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  4fc734:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
