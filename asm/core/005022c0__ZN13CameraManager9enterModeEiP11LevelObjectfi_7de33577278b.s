/* _ZN13CameraManager9enterModeEiP11LevelObjectfi
 * CameraManager::enterMode(int, LevelObject*, float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11793
 * Address: 0x005022c0  Size: 0x50c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 11793
 * Status: analysis listing
 */

005022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>:
  5022c0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5022c4:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  5022c8:	ee083a10 	fmsr	s16, r3
  5022cc:	e59f3340 	ldr	r3, [pc, #832]	; 502614 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x354>
  5022d0:	e24dd058 	sub	sp, sp, #88	; 0x58
  5022d4:	e1a04000 	mov	r4, r0
  5022d8:	e79f3003 	ldr	r3, [pc, r3]
  5022dc:	e1a05001 	mov	r5, r1
  5022e0:	e1a06002 	mov	r6, r2
  5022e4:	e5d37000 	ldrb	r7, [r3]
  5022e8:	e3570000 	cmp	r7, #0	; 0x0
  5022ec:	0a000002 	beq	5022fc <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x3c>
  5022f0:	e28dd058 	add	sp, sp, #88	; 0x58
  5022f4:	ecbd8b08 	vldmia	sp!, {d8-d11}
  5022f8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5022fc:	ebfa21fd 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  502300:	eddf8ac5 	flds	s17, [pc, #788]
  502304:	e59000bc 	ldr	r0, [r0, #188]
  502308:	ebfcd6d1 	bl	437e54 <_ZN9HudScreen10resetTouchEv>
  50230c:	e594301c 	ldr	r3, [r4, #28]
  502310:	e5c47034 	strb	r7, [r4, #52]
  502314:	edcd8a12 	fsts	s17, [sp, #72]
  502318:	e3550006 	cmp	r5, #6	; 0x6
  50231c:	13530000 	cmpne	r3, #0	; 0x0
  502320:	edcd8a13 	fsts	s17, [sp, #76]
  502324:	edcd8a14 	fsts	s17, [sp, #80]
  502328:	03a07000 	moveq	r7, #0	; 0x0
  50232c:	13a07001 	movne	r7, #1	; 0x1
  502330:	e5948008 	ldr	r8, [r4, #8]
  502334:	0eb09a68 	fcpyseq	s18, s17
  502338:	e5845008 	str	r5, [r4, #8]
  50233c:	0ef09a68 	fcpyseq	s19, s17
  502340:	1a00000a 	bne	502370 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0xb0>
  502344:	e3550007 	cmp	r5, #7	; 0x7
  502348:	908ff105 	addls	pc, pc, r5, lsl #2
  50234c:	ea000079 	b	502538 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x278>
  502350:	ea0000ac 	b	502608 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x348>
  502354:	ea000079 	b	502540 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x280>
  502358:	ea00007b 	b	50254c <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x28c>
  50235c:	ea00007d 	b	502558 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x298>
  502360:	ea00007f 	b	502564 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x2a4>
  502364:	ea000081 	b	502570 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x2b0>
  502368:	ea000083 	b	50257c <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x2bc>
  50236c:	ea00001f 	b	5023f0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x130>
  502370:	e1a00003 	mov	r0, r3
  502374:	e5933000 	ldr	r3, [r3]
  502378:	e1a0e00f 	mov	lr, pc
  50237c:	e593f008 	ldr	pc, [r3, #8]
  502380:	e594201c 	ldr	r2, [r4, #28]
  502384:	e3a07001 	mov	r7, #1	; 0x1
  502388:	e1a01002 	mov	r1, r2
  50238c:	edd07a00 	flds	s15, [r0]
  502390:	e1a03000 	mov	r3, r0
  502394:	edcd7a12 	fsts	s15, [sp, #72]
  502398:	e28d003c 	add	r0, sp, #60	; 0x3c
  50239c:	edd37a01 	flds	s15, [r3, #4]
  5023a0:	edcd7a13 	fsts	s15, [sp, #76]
  5023a4:	edd37a02 	flds	s15, [r3, #8]
  5023a8:	edcd7a14 	fsts	s15, [sp, #80]
  5023ac:	e5923000 	ldr	r3, [r2]
  5023b0:	e1a0e00f 	mov	lr, pc
  5023b4:	e593f00c 	ldr	pc, [r3, #12]
  5023b8:	e594301c 	ldr	r3, [r4, #28]
  5023bc:	eddd8a0f 	flds	s17, [sp, #60]
  5023c0:	ed9d9a10 	flds	s18, [sp, #64]
  5023c4:	e1a00003 	mov	r0, r3
  5023c8:	eddd9a11 	flds	s19, [sp, #68]
  5023cc:	e5933000 	ldr	r3, [r3]
  5023d0:	e1a0e00f 	mov	lr, pc
  5023d4:	e593f020 	ldr	pc, [r3, #32]
  5023d8:	e3001000 	movw	r1, #0	; 0x0
  5023dc:	e1a00004 	mov	r0, r4
  5023e0:	e3441248 	movt	r1, #16968	; 0x4248
  5023e4:	ebfffeb7 	bl	501ec8 <_ZN13CameraManager6setFOVEf>
  5023e8:	e5945008 	ldr	r5, [r4, #8]
  5023ec:	eaffffd4 	b	502344 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x84>
  5023f0:	e5943018 	ldr	r3, [r4, #24]
  5023f4:	e584301c 	str	r3, [r4, #28]
  5023f8:	e1a00003 	mov	r0, r3
  5023fc:	e1a01006 	mov	r1, r6
  502400:	e59d2090 	ldr	r2, [sp, #144]
  502404:	e5933000 	ldr	r3, [r3]
  502408:	e1a0e00f 	mov	lr, pc
  50240c:	e593f014 	ldr	pc, [r3, #20]
  502410:	e3570000 	cmp	r7, #0	; 0x0
  502414:	0a000081 	beq	502620 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x360>
  502418:	eeb58ac0 	fcmpezs	s16
  50241c:	eef1fa10 	fmstat
  502420:	ba00007e 	blt	502620 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x360>
  502424:	eeb58a40 	fcmpzs	s16
  502428:	eef1fa10 	fmstat
  50242c:	128d0048 	addne	r0, sp, #72	; 0x48
  502430:	0a0000df 	beq	5027b4 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x4f4>
  502434:	e594301c 	ldr	r3, [r4, #28]
  502438:	ed90ba02 	flds	s22, [r0, #8]
  50243c:	ed90aa00 	flds	s20, [r0]
  502440:	edd0aa01 	flds	s21, [r0, #4]
  502444:	e1a00003 	mov	r0, r3
  502448:	e5933000 	ldr	r3, [r3]
  50244c:	e1a0e00f 	mov	lr, pc
  502450:	e593f008 	ldr	pc, [r3, #8]
  502454:	eeb58a40 	fcmpzs	s16
  502458:	e3a03001 	mov	r3, #1	; 0x1
  50245c:	eef1fa10 	fmstat
  502460:	edd07a02 	flds	s15, [r0, #8]
  502464:	edd06a00 	flds	s13, [r0]
  502468:	ed907a01 	flds	s14, [r0, #4]
  50246c:	edc47a13 	fsts	s15, [r4, #76]
  502470:	ed84aa14 	fsts	s20, [r4, #80]
  502474:	edc4aa15 	fsts	s21, [r4, #84]
  502478:	ed84ba16 	fsts	s22, [r4, #88]
  50247c:	edc46a11 	fsts	s13, [r4, #68]
  502480:	ed847a12 	fsts	s14, [r4, #72]
  502484:	ed84aa0e 	fsts	s20, [r4, #56]
  502488:	edc4aa0f 	fsts	s21, [r4, #60]
  50248c:	ed84ba10 	fsts	s22, [r4, #64]
  502490:	ed848a1a 	fsts	s16, [r4, #104]
  502494:	e5c43064 	strb	r3, [r4, #100]
  502498:	e5843060 	str	r3, [r4, #96]
  50249c:	eddf7a5e 	flds	s15, [pc, #376]
  5024a0:	edc47a17 	fsts	s15, [r4, #92]
  5024a4:	1dcd8a0c 	fstsne	s17, [sp, #48]
  5024a8:	1d8d9a0d 	fstsne	s18, [sp, #52]
  5024ac:	1dcd9a0e 	fstsne	s19, [sp, #56]
  5024b0:	0a0000b8 	beq	502798 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x4d8>
  5024b4:	e594301c 	ldr	r3, [r4, #28]
  5024b8:	e28d0024 	add	r0, sp, #36	; 0x24
  5024bc:	e1a01003 	mov	r1, r3
  5024c0:	e5933000 	ldr	r3, [r3]
  5024c4:	e1a0e00f 	mov	lr, pc
  5024c8:	e593f00c 	ldr	pc, [r3, #12]
  5024cc:	e5942008 	ldr	r2, [r4, #8]
  5024d0:	ed848a27 	fsts	s16, [r4, #156]
  5024d4:	e3a03001 	mov	r3, #1	; 0x1
  5024d8:	eddf7a4f 	flds	s15, [pc, #316]
  5024dc:	e5c43035 	strb	r3, [r4, #53]
  5024e0:	edc47a24 	fsts	s15, [r4, #144]
  5024e4:	e5843094 	str	r3, [r4, #148]
  5024e8:	e5c43098 	strb	r3, [r4, #152]
  5024ec:	e0528008 	subs	r8, r2, r8
  5024f0:	13a08001 	movne	r8, #1	; 0x1
  5024f4:	e5c48036 	strb	r8, [r4, #54]
  5024f8:	eddd7a0c 	flds	s15, [sp, #48]
  5024fc:	edc47a21 	fsts	s15, [r4, #132]
  502500:	edc47a1b 	fsts	s15, [r4, #108]
  502504:	eddd7a0d 	flds	s15, [sp, #52]
  502508:	edc47a22 	fsts	s15, [r4, #136]
  50250c:	edc47a1c 	fsts	s15, [r4, #112]
  502510:	eddd7a0e 	flds	s15, [sp, #56]
  502514:	edc47a23 	fsts	s15, [r4, #140]
  502518:	edc47a1d 	fsts	s15, [r4, #116]
  50251c:	eddd7a09 	flds	s15, [sp, #36]
  502520:	edc47a1e 	fsts	s15, [r4, #120]
  502524:	eddd7a0a 	flds	s15, [sp, #40]
  502528:	edc47a1f 	fsts	s15, [r4, #124]
  50252c:	eddd7a0b 	flds	s15, [sp, #44]
  502530:	edc47a20 	fsts	s15, [r4, #128]
  502534:	eaffff6d 	b	5022f0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x30>
  502538:	e594301c 	ldr	r3, [r4, #28]
  50253c:	eaffffad 	b	5023f8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x138>
  502540:	e5943010 	ldr	r3, [r4, #16]
  502544:	e584301c 	str	r3, [r4, #28]
  502548:	eaffffaa 	b	5023f8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x138>
  50254c:	e5943014 	ldr	r3, [r4, #20]
  502550:	e584301c 	str	r3, [r4, #28]
  502554:	eaffffa7 	b	5023f8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x138>
  502558:	e5943028 	ldr	r3, [r4, #40]
  50255c:	e584301c 	str	r3, [r4, #28]
  502560:	eaffffa4 	b	5023f8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x138>
  502564:	e5943020 	ldr	r3, [r4, #32]
  502568:	e584301c 	str	r3, [r4, #28]
  50256c:	eaffffa1 	b	5023f8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x138>
  502570:	e5943024 	ldr	r3, [r4, #36]
  502574:	e584301c 	str	r3, [r4, #28]
  502578:	eaffff9e 	b	5023f8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x138>
  50257c:	e594302c 	ldr	r3, [r4, #44]
  502580:	e5933100 	ldr	r3, [r3, #256]
  502584:	e1a00003 	mov	r0, r3
  502588:	e5933000 	ldr	r3, [r3]
  50258c:	e1a0e00f 	mov	lr, pc
  502590:	e593f0a4 	ldr	pc, [r3, #164]
  502594:	e59f107c 	ldr	r1, [pc, #124]	; 502618 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x358>
  502598:	e594302c 	ldr	r3, [r4, #44]
  50259c:	e3072abc 	movw	r2, #31420	; 0x7abc
  5025a0:	e79f1001 	ldr	r1, [pc, r1]
  5025a4:	e3402001 	movt	r2, #1	; 0x1
  5025a8:	e584301c 	str	r3, [r4, #28]
  5025ac:	e5911000 	ldr	r1, [r1]
  5025b0:	e5933100 	ldr	r3, [r3, #256]
  5025b4:	e7912002 	ldr	r2, [r1, r2]
  5025b8:	e3530000 	cmp	r3, #0	; 0x0
  5025bc:	e5924018 	ldr	r4, [r2, #24]
  5025c0:	e58d3054 	str	r3, [sp, #84]
  5025c4:	0a000004 	beq	5025dc <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x31c>
  5025c8:	e5932000 	ldr	r2, [r3]
  5025cc:	e512000c 	ldr	r0, [r2, #-12]
  5025d0:	e2800004 	add	r0, r0, #4	; 0x4
  5025d4:	e0830000 	add	r0, r3, r0
  5025d8:	ebfa1bf6 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  5025dc:	e1a00004 	mov	r0, r4
  5025e0:	e28d1054 	add	r1, sp, #84	; 0x54
  5025e4:	eb05ab02 	bl	66d1f4 <_ZN6glitch5scene13CSceneManager15setActiveCameraERKN5boost13intrusive_ptrINS0_16ICameraSceneNodeEEE>
  5025e8:	e59d3054 	ldr	r3, [sp, #84]
  5025ec:	e3530000 	cmp	r3, #0	; 0x0
  5025f0:	0affff3e 	beq	5022f0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x30>
  5025f4:	e5932000 	ldr	r2, [r3]
  5025f8:	e512000c 	ldr	r0, [r2, #-12]
  5025fc:	e0830000 	add	r0, r3, r0
  502600:	ebfa1bf5 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  502604:	eaffff39 	b	5022f0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x30>
  502608:	e594300c 	ldr	r3, [r4, #12]
  50260c:	e584301c 	str	r3, [r4, #28]
  502610:	eaffff78 	b	5023f8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x138>
  502614:	00986f28 	.word	0x00986f28
  502618:	009876e4 	.word	0x009876e4
  50261c:	00000000 	.word	0x00000000
  502620:	e5948004 	ldr	r8, [r4, #4]
  502624:	e28d6018 	add	r6, sp, #24	; 0x18
  502628:	e594301c 	ldr	r3, [r4, #28]
  50262c:	e3a05001 	mov	r5, #1	; 0x1
  502630:	ed1faa07 	flds	s20, [pc, #-28]
  502634:	e5982000 	ldr	r2, [r8]
  502638:	e1a00003 	mov	r0, r3
  50263c:	e5933000 	ldr	r3, [r3]
  502640:	e59270a8 	ldr	r7, [r2, #168]
  502644:	e1a0e00f 	mov	lr, pc
  502648:	e593f008 	ldr	pc, [r3, #8]
  50264c:	e1a01000 	mov	r1, r0
  502650:	e1a00008 	mov	r0, r8
  502654:	e12fff37 	blx	r7
  502658:	e5947004 	ldr	r7, [r4, #4]
  50265c:	e594301c 	ldr	r3, [r4, #28]
  502660:	e1a00006 	mov	r0, r6
  502664:	e5972000 	ldr	r2, [r7]
  502668:	e1a01003 	mov	r1, r3
  50266c:	e5933000 	ldr	r3, [r3]
  502670:	e5928100 	ldr	r8, [r2, #256]
  502674:	e1a0e00f 	mov	lr, pc
  502678:	e593f00c 	ldr	pc, [r3, #12]
  50267c:	e1a01006 	mov	r1, r6
  502680:	e1a00007 	mov	r0, r7
  502684:	e12fff38 	blx	r8
  502688:	e594301c 	ldr	r3, [r4, #28]
  50268c:	e1a00003 	mov	r0, r3
  502690:	e5933000 	ldr	r3, [r3]
  502694:	e1a0e00f 	mov	lr, pc
  502698:	e593f008 	ldr	pc, [r3, #8]
  50269c:	e594301c 	ldr	r3, [r4, #28]
  5026a0:	edd09a02 	flds	s19, [r0, #8]
  5026a4:	edd08a00 	flds	s17, [r0]
  5026a8:	ed909a01 	flds	s18, [r0, #4]
  5026ac:	e1a00003 	mov	r0, r3
  5026b0:	e5933000 	ldr	r3, [r3]
  5026b4:	e1a0e00f 	mov	lr, pc
  5026b8:	e593f008 	ldr	pc, [r3, #8]
  5026bc:	e594301c 	ldr	r3, [r4, #28]
  5026c0:	e1a01003 	mov	r1, r3
  5026c4:	edd07a02 	flds	s15, [r0, #8]
  5026c8:	edd06a00 	flds	s13, [r0]
  5026cc:	ed907a01 	flds	s14, [r0, #4]
  5026d0:	edc46a11 	fsts	s13, [r4, #68]
  5026d4:	ed847a12 	fsts	s14, [r4, #72]
  5026d8:	edc47a13 	fsts	s15, [r4, #76]
  5026dc:	edc48a14 	fsts	s17, [r4, #80]
  5026e0:	ed849a15 	fsts	s18, [r4, #84]
  5026e4:	edc49a16 	fsts	s19, [r4, #88]
  5026e8:	edc48a0e 	fsts	s17, [r4, #56]
  5026ec:	ed849a0f 	fsts	s18, [r4, #60]
  5026f0:	edc49a10 	fsts	s19, [r4, #64]
  5026f4:	ed84aa17 	fsts	s20, [r4, #92]
  5026f8:	e5845060 	str	r5, [r4, #96]
  5026fc:	ed848a1a 	fsts	s16, [r4, #104]
  502700:	e5c45064 	strb	r5, [r4, #100]
  502704:	e28d000c 	add	r0, sp, #12	; 0xc
  502708:	e5933000 	ldr	r3, [r3]
  50270c:	e1a0e00f 	mov	lr, pc
  502710:	e593f00c 	ldr	pc, [r3, #12]
  502714:	e594301c 	ldr	r3, [r4, #28]
  502718:	e1a0000d 	mov	r0, sp
  50271c:	e1a01003 	mov	r1, r3
  502720:	e5933000 	ldr	r3, [r3]
  502724:	e1a0e00f 	mov	lr, pc
  502728:	e593f00c 	ldr	pc, [r3, #12]
  50272c:	ed84aa24 	fsts	s20, [r4, #144]
  502730:	ed848a27 	fsts	s16, [r4, #156]
  502734:	e5c45098 	strb	r5, [r4, #152]
  502738:	e5845094 	str	r5, [r4, #148]
  50273c:	eddd7a03 	flds	s15, [sp, #12]
  502740:	edc47a21 	fsts	s15, [r4, #132]
  502744:	edc47a1b 	fsts	s15, [r4, #108]
  502748:	e594301c 	ldr	r3, [r4, #28]
  50274c:	eddd7a04 	flds	s15, [sp, #16]
  502750:	edc47a22 	fsts	s15, [r4, #136]
  502754:	edc47a1c 	fsts	s15, [r4, #112]
  502758:	e1a00003 	mov	r0, r3
  50275c:	eddd7a05 	flds	s15, [sp, #20]
  502760:	edc47a23 	fsts	s15, [r4, #140]
  502764:	edc47a1d 	fsts	s15, [r4, #116]
  502768:	eddd7a00 	flds	s15, [sp]
  50276c:	edc47a1e 	fsts	s15, [r4, #120]
  502770:	eddd7a01 	flds	s15, [sp, #4]
  502774:	edc47a1f 	fsts	s15, [r4, #124]
  502778:	eddd7a02 	flds	s15, [sp, #8]
  50277c:	edc47a20 	fsts	s15, [r4, #128]
  502780:	e5933000 	ldr	r3, [r3]
  502784:	e1a0e00f 	mov	lr, pc
  502788:	e593f01c 	ldr	pc, [r3, #28]
  50278c:	e3a03000 	mov	r3, #0	; 0x0
  502790:	e5c43036 	strb	r3, [r4, #54]
  502794:	eafffed5 	b	5022f0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x30>
  502798:	e594301c 	ldr	r3, [r4, #28]
  50279c:	e28d0030 	add	r0, sp, #48	; 0x30
  5027a0:	e1a01003 	mov	r1, r3
  5027a4:	e5933000 	ldr	r3, [r3]
  5027a8:	e1a0e00f 	mov	lr, pc
  5027ac:	e593f00c 	ldr	pc, [r3, #12]
  5027b0:	eaffff3f 	b	5024b4 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x1f4>
  5027b4:	e594301c 	ldr	r3, [r4, #28]
  5027b8:	e1a00003 	mov	r0, r3
  5027bc:	e5933000 	ldr	r3, [r3]
  5027c0:	e1a0e00f 	mov	lr, pc
  5027c4:	e593f008 	ldr	pc, [r3, #8]
  5027c8:	eaffff19 	b	502434 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x174>
