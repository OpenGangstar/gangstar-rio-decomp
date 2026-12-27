/* _ZN9Character10slowToStopEb
 * Character::slowToStop(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15490
 * Address: 0x005762d8  Size: 0x7b8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 15490
 * Status: analysis listing
 */

005762d8 <_ZN9Character10slowToStopEb>:
  5762d8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5762dc:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  5762e0:	e1a05000 	mov	r5, r0
  5762e4:	e24dd098 	sub	sp, sp, #152	; 0x98
  5762e8:	e1a06001 	mov	r6, r1
  5762ec:	e5953884 	ldr	r3, [r5, #2180]
  5762f0:	e28d0074 	add	r0, sp, #116	; 0x74
  5762f4:	e595202c 	ldr	r2, [r5, #44]
  5762f8:	e1a01003 	mov	r1, r3
  5762fc:	e59f8378 	ldr	r8, [pc, #888]	; 57667c <_ZN9Character10slowToStopEb+0x3a4>
  576300:	e5933000 	ldr	r3, [r3]
  576304:	e5924094 	ldr	r4, [r2, #148]
  576308:	e1a0e00f 	mov	lr, pc
  57630c:	e593f06c 	ldr	pc, [r3, #108]
  576310:	e5953884 	ldr	r3, [r5, #2180]
  576314:	e28d0068 	add	r0, sp, #104	; 0x68
  576318:	e08f8008 	add	r8, pc, r8
  57631c:	e1a01003 	mov	r1, r3
  576320:	e5933000 	ldr	r3, [r3]
  576324:	e1a0e00f 	mov	lr, pc
  576328:	e593f078 	ldr	pc, [r3, #120]
  57632c:	e5953000 	ldr	r3, [r5]
  576330:	e1a00005 	mov	r0, r5
  576334:	e1a0e00f 	mov	lr, pc
  576338:	e593f140 	ldr	pc, [r3, #320]
  57633c:	ed9d5a1b 	flds	s10, [sp, #108]
  576340:	eeb67a00 	fconsts	s14, #96
  576344:	eddd7a1e 	flds	s15, [sp, #120]
  576348:	ed9d6a1d 	flds	s12, [sp, #116]
  57634c:	edd48a19 	flds	s17, [r4, #100]
  576350:	ed949a18 	flds	s18, [r4, #96]
  576354:	eddd6a1f 	flds	s13, [sp, #124]
  576358:	edd49a1a 	flds	s19, [r4, #104]
  57635c:	e595202c 	ldr	r2, [r5, #44]
  576360:	e5953884 	ldr	r3, [r5, #2180]
  576364:	ed93aa26 	flds	s20, [r3, #152]
  576368:	e5d22091 	ldrb	r2, [r2, #145]
  57636c:	e3520000 	cmp	r2, #0	; 0x0
  576370:	edd05aca 	flds	s11, [r0, #808]
  576374:	ee255a85 	fmuls	s10, s11, s10
  576378:	ee457a07 	fmacs	s15, s10, s14
  57637c:	ed9d5a1a 	flds	s10, [sp, #104]
  576380:	ee255a85 	fmuls	s10, s11, s10
  576384:	ee056a07 	fmacs	s12, s10, s14
  576388:	ed9d5a1c 	flds	s10, [sp, #112]
  57638c:	ee788ae7 	fsubs	s17, s17, s15
  576390:	ee655a85 	fmuls	s11, s11, s10
  576394:	ee687aa8 	fmuls	s15, s17, s17
  576398:	ee456a87 	fmacs	s13, s11, s14
  57639c:	ee399a46 	fsubs	s18, s18, s12
  5763a0:	ee497a09 	fmacs	s15, s18, s18
  5763a4:	ee799ae6 	fsubs	s19, s19, s13
  5763a8:	eddf6aae 	flds	s13, [pc, #696]
  5763ac:	ee497aa9 	fmacs	s15, s19, s19
  5763b0:	eef17ae7 	fsqrts	s15, s15
  5763b4:	ee878aa6 	fdivs	s16, s15, s13
  5763b8:	0a00002c 	beq	576470 <_ZN9Character10slowToStopEb+0x198>
  5763bc:	eeb4aac7 	fcmpes	s20, s14
  5763c0:	eef1fa10 	fmstat
  5763c4:	ca000002 	bgt	5763d4 <_ZN9Character10slowToStopEb+0xfc>
  5763c8:	eeb48ac7 	fcmpes	s16, s14
  5763cc:	eef1fa10 	fmstat
  5763d0:	da000073 	ble	5765a4 <_ZN9Character10slowToStopEb+0x2cc>
  5763d4:	e1a01003 	mov	r1, r3
  5763d8:	e28d005c 	add	r0, sp, #92	; 0x5c
  5763dc:	e5933000 	ldr	r3, [r3]
  5763e0:	e1a0e00f 	mov	lr, pc
  5763e4:	e593f078 	ldr	pc, [r3, #120]
  5763e8:	eddd7a18 	flds	s15, [sp, #96]
  5763ec:	ee687aa7 	fmuls	s15, s17, s15
  5763f0:	ed9d7a17 	flds	s14, [sp, #92]
  5763f4:	ee497a07 	fmacs	s15, s18, s14
  5763f8:	ed9d7a19 	flds	s14, [sp, #100]
  5763fc:	ee497a87 	fmacs	s15, s19, s14
  576400:	eef57ac0 	fcmpezs	s15
  576404:	eef1fa10 	fmstat
  576408:	da000065 	ble	5765a4 <_ZN9Character10slowToStopEb+0x2cc>
  57640c:	eeb4aac8 	fcmpes	s20, s16
  576410:	eef1fa10 	fmstat
  576414:	ba00010c 	blt	57684c <_ZN9Character10slowToStopEb+0x574>
  576418:	ee3a8a48 	fsubs	s16, s20, s16
  57641c:	e59f3268 	ldr	r3, [pc, #616]	; 57668c <_ZN9Character10slowToStopEb+0x3b4>
  576420:	e5950884 	ldr	r0, [r5, #2180]
  576424:	e7983003 	ldr	r3, [r8, r3]
  576428:	edd37a00 	flds	s15, [r3]
  57642c:	eeb37a0e 	fconsts	s14, #62
  576430:	eefc7ae7 	ftouizs	s15, s15
  576434:	ee287a07 	fmuls	s14, s16, s14
  576438:	eef87a67 	fuitos	s15, s15
  57643c:	eec77a27 	fdivs	s15, s14, s15
  576440:	eeb77a00 	fconsts	s14, #112
  576444:	eef47ac7 	fcmpes	s15, s14
  576448:	eef1fa10 	fmstat
  57644c:	cef07a47 	fcpysgt	s15, s14
  576450:	ca000003 	bgt	576464 <_ZN9Character10slowToStopEb+0x18c>
  576454:	eef57a40 	fcmpzs	s15
  576458:	ed9f7a91 	flds	s14, [pc, #580]
  57645c:	eef1fa10 	fmstat
  576460:	4ef07a47 	fcpysmi	s15, s14
  576464:	ee171a90 	fmrs	r1, s15
  576468:	eb02a9e2 	bl	620bf8 <_ZN7Vehicle5brakeEf>
  57646c:	ea00000d 	b	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  576470:	e3560000 	cmp	r6, #0	; 0x0
  576474:	0a00000e 	beq	5764b4 <_ZN9Character10slowToStopEb+0x1dc>
  576478:	eddf7a7b 	flds	s15, [pc, #492]
  57647c:	eeb4aae7 	fcmpes	s20, s15
  576480:	eef1fa10 	fmstat
  576484:	da00005b 	ble	5765f8 <_ZN9Character10slowToStopEb+0x320>
  576488:	eddf7a78 	flds	s15, [pc, #480]
  57648c:	eeb48ae7 	fcmpes	s16, s15
  576490:	eef1fa10 	fmstat
  576494:	4a000114 	bmi	5768ec <_ZN9Character10slowToStopEb+0x614>
  576498:	eddf7a75 	flds	s15, [pc, #468]
  57649c:	eeb48ae7 	fcmpes	s16, s15
  5764a0:	eef1fa10 	fmstat
  5764a4:	4a000105 	bmi	5768c0 <_ZN9Character10slowToStopEb+0x5e8>
  5764a8:	e28dd098 	add	sp, sp, #152	; 0x98
  5764ac:	ecbd8b06 	vldmia	sp!, {d8-d10}
  5764b0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5764b4:	eeb4aac7 	fcmpes	s20, s14
  5764b8:	eef1fa10 	fmstat
  5764bc:	ca000002 	bgt	5764cc <_ZN9Character10slowToStopEb+0x1f4>
  5764c0:	eeb48ac7 	fcmpes	s16, s14
  5764c4:	eef1fa10 	fmstat
  5764c8:	da000077 	ble	5766ac <_ZN9Character10slowToStopEb+0x3d4>
  5764cc:	e1a01003 	mov	r1, r3
  5764d0:	e28d0050 	add	r0, sp, #80	; 0x50
  5764d4:	e5933000 	ldr	r3, [r3]
  5764d8:	e1a0e00f 	mov	lr, pc
  5764dc:	e593f078 	ldr	pc, [r3, #120]
  5764e0:	eddd7a15 	flds	s15, [sp, #84]
  5764e4:	ee687aa7 	fmuls	s15, s17, s15
  5764e8:	ed9d7a14 	flds	s14, [sp, #80]
  5764ec:	ee497a07 	fmacs	s15, s18, s14
  5764f0:	ed9d7a16 	flds	s14, [sp, #88]
  5764f4:	ee497a87 	fmacs	s15, s19, s14
  5764f8:	eef57ac0 	fcmpezs	s15
  5764fc:	eef1fa10 	fmstat
  576500:	da000069 	ble	5766ac <_ZN9Character10slowToStopEb+0x3d4>
  576504:	eeb4aac8 	fcmpes	s20, s16
  576508:	eef1fa10 	fmstat
  57650c:	ba00003f 	blt	576610 <_ZN9Character10slowToStopEb+0x338>
  576510:	ee7a6a48 	fsubs	s13, s20, s16
  576514:	e59f3170 	ldr	r3, [pc, #368]	; 57668c <_ZN9Character10slowToStopEb+0x3b4>
  576518:	e5950884 	ldr	r0, [r5, #2180]
  57651c:	e7983003 	ldr	r3, [r8, r3]
  576520:	edd37a00 	flds	s15, [r3]
  576524:	eeb37a0e 	fconsts	s14, #62
  576528:	eefc7ae7 	ftouizs	s15, s15
  57652c:	ee267a87 	fmuls	s14, s13, s14
  576530:	eef87a67 	fuitos	s15, s15
  576534:	eec77a27 	fdivs	s15, s14, s15
  576538:	eeb77a00 	fconsts	s14, #112
  57653c:	eef47ac7 	fcmpes	s15, s14
  576540:	eef1fa10 	fmstat
  576544:	cef07a47 	fcpysgt	s15, s14
  576548:	da0000d5 	ble	5768a4 <_ZN9Character10slowToStopEb+0x5cc>
  57654c:	ee171a90 	fmrs	r1, s15
  576550:	eb02a9a8 	bl	620bf8 <_ZN7Vehicle5brakeEf>
  576554:	e59f3138 	ldr	r3, [pc, #312]	; 576694 <_ZN9Character10slowToStopEb+0x3bc>
  576558:	e7983003 	ldr	r3, [r8, r3]
  57655c:	e5d33000 	ldrb	r3, [r3]
  576560:	e3530000 	cmp	r3, #0	; 0x0
  576564:	0affffcf 	beq	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  576568:	e28d4094 	add	r4, sp, #148	; 0x94
  57656c:	e1a01005 	mov	r1, r5
  576570:	e1a00004 	mov	r0, r4
  576574:	eeb78ac8 	fcvtds	d8, s16
  576578:	ebf95da8 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  57657c:	e59f00fc 	ldr	r0, [pc, #252]	; 576680 <_ZN9Character10slowToStopEb+0x3a8>
  576580:	e59d1094 	ldr	r1, [sp, #148]
  576584:	e08f0000 	add	r0, pc, r0
  576588:	eeb77aca 	fcvtds	d7, s20
  57658c:	ed8d8b00 	vstr	d8, [sp]
  576590:	ec532b17 	vmov	r2, r3, d7
  576594:	eb0e3a5b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  576598:	e1a00004 	mov	r0, r4
  57659c:	ebfb707a 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  5765a0:	eaffffc0 	b	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  5765a4:	eddf7a33 	flds	s15, [pc, #204]
  5765a8:	eeb4aae7 	fcmpes	s20, s15
  5765ac:	eef1fa10 	fmstat
  5765b0:	da000003 	ble	5765c4 <_ZN9Character10slowToStopEb+0x2ec>
  5765b4:	e5950884 	ldr	r0, [r5, #2180]
  5765b8:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  5765bc:	eb02a98d 	bl	620bf8 <_ZN7Vehicle5brakeEf>
  5765c0:	eaffffb8 	b	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  5765c4:	e595302c 	ldr	r3, [r5, #44]
  5765c8:	e3a04000 	mov	r4, #0	; 0x0
  5765cc:	e1a00005 	mov	r0, r5
  5765d0:	e1a02004 	mov	r2, r4
  5765d4:	e3a0104c 	mov	r1, #76	; 0x4c
  5765d8:	e5c34091 	strb	r4, [r3, #145]
  5765dc:	e5953000 	ldr	r3, [r5]
  5765e0:	e1a0e00f 	mov	lr, pc
  5765e4:	e593f028 	ldr	pc, [r3, #40]
  5765e8:	e1a00005 	mov	r0, r5
  5765ec:	e1a01004 	mov	r1, r4
  5765f0:	eb0075e5 	bl	593d8c <_ZN9Character14hasDestinationEb>
  5765f4:	eaffffab 	b	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  5765f8:	e1a00005 	mov	r0, r5
  5765fc:	e5953000 	ldr	r3, [r5]
  576600:	e3a0104c 	mov	r1, #76	; 0x4c
  576604:	e1a0e00f 	mov	lr, pc
  576608:	e593f028 	ldr	pc, [r3, #40]
  57660c:	eaffffa5 	b	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  576610:	ee786a4a 	fsubs	s13, s16, s20
  576614:	e59f3070 	ldr	r3, [pc, #112]	; 57668c <_ZN9Character10slowToStopEb+0x3b4>
  576618:	e5950884 	ldr	r0, [r5, #2180]
  57661c:	e7983003 	ldr	r3, [r8, r3]
  576620:	edd37a00 	flds	s15, [r3]
  576624:	eeb37a0e 	fconsts	s14, #62
  576628:	eefc7ae7 	ftouizs	s15, s15
  57662c:	ee267a87 	fmuls	s14, s13, s14
  576630:	eef87a67 	fuitos	s15, s15
  576634:	eec77a27 	fdivs	s15, s14, s15
  576638:	eeb77a00 	fconsts	s14, #112
  57663c:	eef47ac7 	fcmpes	s15, s14
  576640:	eef1fa10 	fmstat
  576644:	cef07a47 	fcpysgt	s15, s14
  576648:	ca000003 	bgt	57665c <_ZN9Character10slowToStopEb+0x384>
  57664c:	eef57a40 	fcmpzs	s15
  576650:	ed9f7a13 	flds	s14, [pc, #76]
  576654:	eef1fa10 	fmstat
  576658:	4ef07a47 	fcpysmi	s15, s14
  57665c:	ee171a90 	fmrs	r1, s15
  576660:	eb02a940 	bl	620b68 <_ZN7Vehicle10accelerateEf>
  576664:	eaffffba 	b	576554 <_ZN9Character10slowToStopEb+0x27c>
  576668:	42c80000 	.word	0x42c80000
  57666c:	42200000 	.word	0x42200000
  576670:	48742400 	.word	0x48742400
  576674:	49f42400 	.word	0x49f42400
  576678:	3dcccccd 	.word	0x3dcccccd
  57667c:	0090f18c 	.word	0x0090f18c
  576680:	007d8254 	.word	0x007d8254
  576684:	00004680 	.word	0x00004680
  576688:	007d8044 	.word	0x007d8044
  57668c:	00004500 	.word	0x00004500
  576690:	007d7eb4 	.word	0x007d7eb4
  576694:	000035d4 	.word	0x000035d4
  576698:	007d7dc8 	.word	0x007d7dc8
  57669c:	48afc800 	.word	0x48afc800
  5766a0:	c9c83200 	.word	0xc9c83200
  5766a4:	00000000 	.word	0x00000000
  5766a8:	43960000 	.word	0x43960000
  5766ac:	e594306c 	ldr	r3, [r4, #108]
  5766b0:	e3730001 	cmn	r3, #1	; 0x1
  5766b4:	0affff7b 	beq	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  5766b8:	e51f303c 	ldr	r3, [pc, #-60]	; 576684 <_ZN9Character10slowToStopEb+0x3ac>
  5766bc:	e1d416be 	ldrh	r1, [r4, #110]
  5766c0:	e5d4206e 	ldrb	r2, [r4, #110]
  5766c4:	e7983003 	ldr	r3, [r8, r3]
  5766c8:	e1a011a1 	lsr	r1, r1, #3
  5766cc:	e2022007 	and	r2, r2, #7	; 0x7
  5766d0:	e1d406bc 	ldrh	r0, [r4, #108]
  5766d4:	e0811181 	add	r1, r1, r1, lsl #3
  5766d8:	e593c00c 	ldr	ip, [r3, #12]
  5766dc:	e1a07282 	lsl	r7, r2, #5
  5766e0:	e08c1101 	add	r1, ip, r1, lsl #2
  5766e4:	e1a000a0 	lsr	r0, r0, #1
  5766e8:	e0472102 	sub	r2, r7, r2, lsl #2
  5766ec:	e5917008 	ldr	r7, [r1, #8]
  5766f0:	e0877002 	add	r7, r7, r2
  5766f4:	e597200c 	ldr	r2, [r7, #12]
  5766f8:	e5971010 	ldr	r1, [r7, #16]
  5766fc:	e1520001 	cmp	r2, r1
  576700:	0affff68 	beq	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  576704:	e593c004 	ldr	ip, [r3, #4]
  576708:	e1a00080 	lsl	r0, r0, #1
  57670c:	e5931000 	ldr	r1, [r3]
  576710:	e19260b0 	ldrh	r6, [r2, r0]
  576714:	e061300c 	rsb	r3, r1, ip
  576718:	e1a031c3 	asr	r3, r3, #3
  57671c:	e0832103 	add	r2, r3, r3, lsl #2
  576720:	e0822202 	add	r2, r2, r2, lsl #4
  576724:	e0822402 	add	r2, r2, r2, lsl #8
  576728:	e0822802 	add	r2, r2, r2, lsl #16
  57672c:	e0833082 	add	r3, r3, r2, lsl #1
  576730:	e1560003 	cmp	r6, r3
  576734:	2affff5b 	bcs	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  576738:	e0866086 	add	r6, r6, r6, lsl #1
  57673c:	e7910186 	ldr	r0, [r1, r6, lsl #3]
  576740:	e0816186 	add	r6, r1, r6, lsl #3
  576744:	e1500006 	cmp	r0, r6
  576748:	0a0000ce 	beq	576a88 <_ZN9Character10slowToStopEb+0x7b0>
  57674c:	e5903008 	ldr	r3, [r0, #8]
  576750:	e1550003 	cmp	r5, r3
  576754:	11a03000 	movne	r3, r0
  576758:	0a0000ca 	beq	576a88 <_ZN9Character10slowToStopEb+0x7b0>
  57675c:	e5933000 	ldr	r3, [r3]
  576760:	e1560003 	cmp	r6, r3
  576764:	0a000053 	beq	5768b8 <_ZN9Character10slowToStopEb+0x5e0>
  576768:	e5932008 	ldr	r2, [r3, #8]
  57676c:	e1550002 	cmp	r5, r2
  576770:	1afffff9 	bne	57675c <_ZN9Character10slowToStopEb+0x484>
  576774:	e1500006 	cmp	r0, r6
  576778:	0a000001 	beq	576784 <_ZN9Character10slowToStopEb+0x4ac>
  57677c:	e1500003 	cmp	r0, r3
  576780:	0a00005d 	beq	5768fc <_ZN9Character10slowToStopEb+0x624>
  576784:	e1560003 	cmp	r6, r3
  576788:	0a000091 	beq	5769d4 <_ZN9Character10slowToStopEb+0x6fc>
  57678c:	e51f3100 	ldr	r3, [pc, #-256]	; 576694 <_ZN9Character10slowToStopEb+0x3bc>
  576790:	e7983003 	ldr	r3, [r8, r3]
  576794:	e5d33000 	ldrb	r3, [r3]
  576798:	e3530000 	cmp	r3, #0	; 0x0
  57679c:	0affff84 	beq	5765b4 <_ZN9Character10slowToStopEb+0x2dc>
  5767a0:	e28d8088 	add	r8, sp, #136	; 0x88
  5767a4:	e1a01005 	mov	r1, r5
  5767a8:	e1a00008 	mov	r0, r8
  5767ac:	e28d6020 	add	r6, sp, #32	; 0x20
  5767b0:	ebf95d1a 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  5767b4:	e1d416bc 	ldrh	r1, [r4, #108]
  5767b8:	e30f3ffe 	movw	r3, #65534	; 0xfffe
  5767bc:	e597200c 	ldr	r2, [r7, #12]
  5767c0:	e3403000 	movt	r3, #0	; 0x0
  5767c4:	e51f0144 	ldr	r0, [pc, #-324]	; 576688 <_ZN9Character10slowToStopEb+0x3b0>
  5767c8:	e0013003 	and	r3, r1, r3
  5767cc:	e59d1088 	ldr	r1, [sp, #136]
  5767d0:	e08f0000 	add	r0, pc, r0
  5767d4:	e28d4008 	add	r4, sp, #8	; 0x8
  5767d8:	e19220b3 	ldrh	r2, [r2, r3]
  5767dc:	eb0e39c9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5767e0:	e1a00008 	mov	r0, r8
  5767e4:	ebfb6fe8 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  5767e8:	e5953884 	ldr	r3, [r5, #2180]
  5767ec:	e1a00006 	mov	r0, r6
  5767f0:	e1a01003 	mov	r1, r3
  5767f4:	e5933000 	ldr	r3, [r3]
  5767f8:	e1a0e00f 	mov	lr, pc
  5767fc:	e593f06c 	ldr	pc, [r3, #108]
  576800:	e1a01006 	mov	r1, r6
  576804:	e1a00004 	mov	r0, r4
  576808:	e28d2014 	add	r2, sp, #20	; 0x14
  57680c:	ed5f7a5c 	flds	s15, [pc, #-368]
  576810:	edcd7a06 	fsts	s15, [sp, #24]
  576814:	edcd7a05 	fsts	s15, [sp, #20]
  576818:	ed5f7a5e 	flds	s15, [pc, #-376]
  57681c:	edcd7a07 	fsts	s15, [sp, #28]
  576820:	ebf9f7dc 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  576824:	e1a00004 	mov	r0, r4
  576828:	e28d1084 	add	r1, sp, #132	; 0x84
  57682c:	e3e03000 	mvn	r3, #0	; 0x0
  576830:	e5cd3087 	strb	r3, [sp, #135]
  576834:	e5cd3084 	strb	r3, [sp, #132]
  576838:	e3a03000 	mov	r3, #0	; 0x0
  57683c:	e5cd3086 	strb	r3, [sp, #134]
  576840:	e5cd3085 	strb	r3, [sp, #133]
  576844:	ebf8db2d 	bl	3ad500 <_ZN9GS3DStuff7drawBoxEN6glitch4core8vector3dIfEERKNS0_5video6SColorE>
  576848:	eaffff59 	b	5765b4 <_ZN9Character10slowToStopEb+0x2dc>
  57684c:	ee388a4a 	fsubs	s16, s16, s20
  576850:	e51f31cc 	ldr	r3, [pc, #-460]	; 57668c <_ZN9Character10slowToStopEb+0x3b4>
  576854:	e5950884 	ldr	r0, [r5, #2180]
  576858:	e7983003 	ldr	r3, [r8, r3]
  57685c:	edd37a00 	flds	s15, [r3]
  576860:	eeb37a0e 	fconsts	s14, #62
  576864:	eefc7ae7 	ftouizs	s15, s15
  576868:	ee287a07 	fmuls	s14, s16, s14
  57686c:	eef87a67 	fuitos	s15, s15
  576870:	eec77a27 	fdivs	s15, s14, s15
  576874:	eeb77a00 	fconsts	s14, #112
  576878:	eef47ac7 	fcmpes	s15, s14
  57687c:	eef1fa10 	fmstat
  576880:	cef07a47 	fcpysgt	s15, s14
  576884:	ca000003 	bgt	576898 <_ZN9Character10slowToStopEb+0x5c0>
  576888:	eef57a40 	fcmpzs	s15
  57688c:	ed1f7a7c 	flds	s14, [pc, #-496]
  576890:	eef1fa10 	fmstat
  576894:	4ef07a47 	fcpysmi	s15, s14
  576898:	ee171a90 	fmrs	r1, s15
  57689c:	eb02a8b1 	bl	620b68 <_ZN7Vehicle10accelerateEf>
  5768a0:	eaffff00 	b	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  5768a4:	eef57a40 	fcmpzs	s15
  5768a8:	ed1f7a83 	flds	s14, [pc, #-524]
  5768ac:	eef1fa10 	fmstat
  5768b0:	4ef07a47 	fcpysmi	s15, s14
  5768b4:	eaffff24 	b	57654c <_ZN9Character10slowToStopEb+0x274>
  5768b8:	e1a03006 	mov	r3, r6
  5768bc:	eaffffac 	b	576774 <_ZN9Character10slowToStopEb+0x49c>
  5768c0:	ed5f7a8b 	flds	s15, [pc, #-556]
  5768c4:	ee388a67 	fsubs	s16, s16, s15
  5768c8:	ed5f7a8c 	flds	s15, [pc, #-560]
  5768cc:	e1a00003 	mov	r0, r3
  5768d0:	eec86a27 	fdivs	s13, s16, s15
  5768d4:	eef77a00 	fconsts	s15, #112
  5768d8:	ee767aa7 	fadds	s15, s13, s15
  5768dc:	ee676a87 	fmuls	s13, s15, s14
  5768e0:	ee161a90 	fmrs	r1, s13
  5768e4:	eb02a8c3 	bl	620bf8 <_ZN7Vehicle5brakeEf>
  5768e8:	eafffeee 	b	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  5768ec:	e1a00003 	mov	r0, r3
  5768f0:	ee171a10 	fmrs	r1, s14
  5768f4:	eb02a8bf 	bl	620bf8 <_ZN7Vehicle5brakeEf>
  5768f8:	eafffeea 	b	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  5768fc:	e51f3270 	ldr	r3, [pc, #-624]	; 576694 <_ZN9Character10slowToStopEb+0x3bc>
  576900:	e7983003 	ldr	r3, [r8, r3]
  576904:	e5d33000 	ldrb	r3, [r3]
  576908:	e3530000 	cmp	r3, #0	; 0x0
  57690c:	0a000029 	beq	5769b8 <_ZN9Character10slowToStopEb+0x6e0>
  576910:	e28d8090 	add	r8, sp, #144	; 0x90
  576914:	e1a01005 	mov	r1, r5
  576918:	e1a00008 	mov	r0, r8
  57691c:	e28d6044 	add	r6, sp, #68	; 0x44
  576920:	ebf95cbe 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  576924:	e1d416bc 	ldrh	r1, [r4, #108]
  576928:	e30f3ffe 	movw	r3, #65534	; 0xfffe
  57692c:	e597200c 	ldr	r2, [r7, #12]
  576930:	e3403000 	movt	r3, #0	; 0x0
  576934:	e51f02ac 	ldr	r0, [pc, #-684]	; 576690 <_ZN9Character10slowToStopEb+0x3b8>
  576938:	e0013003 	and	r3, r1, r3
  57693c:	e59d1090 	ldr	r1, [sp, #144]
  576940:	e08f0000 	add	r0, pc, r0
  576944:	e28d402c 	add	r4, sp, #44	; 0x2c
  576948:	e19220b3 	ldrh	r2, [r2, r3]
  57694c:	eb0e396d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  576950:	e1a00008 	mov	r0, r8
  576954:	ebfb6f8c 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  576958:	e5953884 	ldr	r3, [r5, #2180]
  57695c:	e1a00006 	mov	r0, r6
  576960:	e1a01003 	mov	r1, r3
  576964:	e5933000 	ldr	r3, [r3]
  576968:	e1a0e00f 	mov	lr, pc
  57696c:	e593f06c 	ldr	pc, [r3, #108]
  576970:	e1a01006 	mov	r1, r6
  576974:	e1a00004 	mov	r0, r4
  576978:	e28d2038 	add	r2, sp, #56	; 0x38
  57697c:	ed5f7ab8 	flds	s15, [pc, #-736]
  576980:	edcd7a0f 	fsts	s15, [sp, #60]
  576984:	edcd7a0e 	fsts	s15, [sp, #56]
  576988:	ed5f7aba 	flds	s15, [pc, #-744]
  57698c:	edcd7a10 	fsts	s15, [sp, #64]
  576990:	ebf9f780 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  576994:	e1a00004 	mov	r0, r4
  576998:	e28d108c 	add	r1, sp, #140	; 0x8c
  57699c:	e3a03000 	mov	r3, #0	; 0x0
  5769a0:	e5cd308e 	strb	r3, [sp, #142]
  5769a4:	e5cd308c 	strb	r3, [sp, #140]
  5769a8:	e3e03000 	mvn	r3, #0	; 0x0
  5769ac:	e5cd308f 	strb	r3, [sp, #143]
  5769b0:	e5cd308d 	strb	r3, [sp, #141]
  5769b4:	ebf8dad1 	bl	3ad500 <_ZN9GS3DStuff7drawBoxEN6glitch4core8vector3dIfEERKNS0_5video6SColorE>
  5769b8:	e1a00005 	mov	r0, r5
  5769bc:	e5953000 	ldr	r3, [r5]
  5769c0:	e3a0104c 	mov	r1, #76	; 0x4c
  5769c4:	e3a02000 	mov	r2, #0	; 0x0
  5769c8:	e1a0e00f 	mov	lr, pc
  5769cc:	e593f028 	ldr	pc, [r3, #40]
  5769d0:	eafffeb4 	b	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  5769d4:	e51f3348 	ldr	r3, [pc, #-840]	; 576694 <_ZN9Character10slowToStopEb+0x3bc>
  5769d8:	e7983003 	ldr	r3, [r8, r3]
  5769dc:	e5d33000 	ldrb	r3, [r3]
  5769e0:	e3530000 	cmp	r3, #0	; 0x0
  5769e4:	1a000016 	bne	576a44 <_ZN9Character10slowToStopEb+0x76c>
  5769e8:	e3a0000c 	mov	r0, #12	; 0xc
  5769ec:	ebf8571a 	bl	38c65c <_Znwj>
  5769f0:	e1a01006 	mov	r1, r6
  5769f4:	e3700008 	cmn	r0, #8	; 0x8
  5769f8:	15805008 	strne	r5, [r0, #8]
  5769fc:	eb1b1287 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  576a00:	e595202c 	ldr	r2, [r5, #44]
  576a04:	e30f3ffe 	movw	r3, #65534	; 0xfffe
  576a08:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  576a0c:	e3403000 	movt	r3, #0	; 0x0
  576a10:	e5826088 	str	r6, [r2, #136]
  576a14:	e1d426bc 	ldrh	r2, [r4, #108]
  576a18:	e597000c 	ldr	r0, [r7, #12]
  576a1c:	e0023003 	and	r3, r2, r3
  576a20:	e595202c 	ldr	r2, [r5, #44]
  576a24:	e19030b3 	ldrh	r3, [r0, r3]
  576a28:	e582308c 	str	r3, [r2, #140]
  576a2c:	e3a02001 	mov	r2, #1	; 0x1
  576a30:	e595302c 	ldr	r3, [r5, #44]
  576a34:	e5c32090 	strb	r2, [r3, #144]
  576a38:	e5950884 	ldr	r0, [r5, #2180]
  576a3c:	eb02a86d 	bl	620bf8 <_ZN7Vehicle5brakeEf>
  576a40:	eafffe98 	b	5764a8 <_ZN9Character10slowToStopEb+0x1d0>
  576a44:	e28d8080 	add	r8, sp, #128	; 0x80
  576a48:	e1a01005 	mov	r1, r5
  576a4c:	e1a00008 	mov	r0, r8
  576a50:	ebf95c72 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  576a54:	e1d416bc 	ldrh	r1, [r4, #108]
  576a58:	e30f3ffe 	movw	r3, #65534	; 0xfffe
  576a5c:	e597200c 	ldr	r2, [r7, #12]
  576a60:	e3403000 	movt	r3, #0	; 0x0
  576a64:	e51f03d4 	ldr	r0, [pc, #-980]	; 576698 <_ZN9Character10slowToStopEb+0x3c0>
  576a68:	e0013003 	and	r3, r1, r3
  576a6c:	e59d1080 	ldr	r1, [sp, #128]
  576a70:	e08f0000 	add	r0, pc, r0
  576a74:	e19220b3 	ldrh	r2, [r2, r3]
  576a78:	eb0e3922 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  576a7c:	e1a00008 	mov	r0, r8
  576a80:	ebfb6f41 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  576a84:	eaffffd7 	b	5769e8 <_ZN9Character10slowToStopEb+0x710>
  576a88:	e1a03000 	mov	r3, r0
  576a8c:	eaffff38 	b	576774 <_ZN9Character10slowToStopEb+0x49c>
