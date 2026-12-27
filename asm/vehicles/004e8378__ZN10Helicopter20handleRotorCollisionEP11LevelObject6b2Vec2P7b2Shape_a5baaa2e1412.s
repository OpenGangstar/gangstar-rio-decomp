/* _ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape
 * Helicopter::handleRotorCollision(LevelObject*, b2Vec2, b2Shape*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16165
 * Address: 0x004e8378  Size: 0x554
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 16165
 * Status: analysis listing
 */

004e8378 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape>:
  4e8378:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4e837c:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  4e8380:	e1a04000 	mov	r4, r0
  4e8384:	e1a05001 	mov	r5, r1
  4e8388:	e24dd0ac 	sub	sp, sp, #172	; 0xac
  4e838c:	e5941838 	ldr	r1, [r4, #2104]
  4e8390:	e28d0008 	add	r0, sp, #8	; 0x8
  4e8394:	e59d60e8 	ldr	r6, [sp, #232]
  4e8398:	e3510000 	cmp	r1, #0	; 0x0
  4e839c:	e880000c 	stm	r0, {r2, r3}
  4e83a0:	eddd8a02 	flds	s17, [sp, #8]
  4e83a4:	ed9d8a03 	flds	s16, [sp, #12]
  4e83a8:	1a000002 	bne	4e83b8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x40>
  4e83ac:	e28dd0ac 	add	sp, sp, #172	; 0xac
  4e83b0:	ecbd8b06 	vldmia	sp!, {d8-d10}
  4e83b4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4e83b8:	e28d0084 	add	r0, sp, #132	; 0x84
  4e83bc:	e5941824 	ldr	r1, [r4, #2084]
  4e83c0:	eb06c146 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e83c4:	eddf7ac6 	flds	s15, [pc, #792]
  4e83c8:	ee288a27 	fmuls	s16, s16, s15
  4e83cc:	e28d0078 	add	r0, sp, #120	; 0x78
  4e83d0:	e1a01004 	mov	r1, r4
  4e83d4:	ee688aa7 	fmuls	s17, s17, s15
  4e83d8:	ebfeed37 	bl	4a38bc <_ZNK11LevelObject5GetUpEv>
  4e83dc:	eddd7a22 	flds	s15, [sp, #136]
  4e83e0:	ed9d7a21 	flds	s14, [sp, #132]
  4e83e4:	eddd6a23 	flds	s13, [sp, #140]
  4e83e8:	e2840e8b 	add	r0, r4, #2224	; 0x8b0
  4e83ec:	e280000c 	add	r0, r0, #12	; 0xc
  4e83f0:	ed906a00 	flds	s12, [r0]
  4e83f4:	ee388a67 	fsubs	s16, s16, s15
  4e83f8:	eddd7a1f 	flds	s15, [sp, #124]
  4e83fc:	ee687a27 	fmuls	s15, s16, s15
  4e8400:	ed8d8a1c 	fsts	s16, [sp, #112]
  4e8404:	ee788ac7 	fsubs	s17, s17, s14
  4e8408:	ed9d7a1e 	flds	s14, [sp, #120]
  4e840c:	ee487a87 	fmacs	s15, s17, s14
  4e8410:	ed9d7a20 	flds	s14, [sp, #128]
  4e8414:	edcd8a1b 	fsts	s17, [sp, #108]
  4e8418:	ee877a87 	fdivs	s14, s15, s14
  4e841c:	ee687a08 	fmuls	s15, s16, s16
  4e8420:	ee487aa8 	fmacs	s15, s17, s17
  4e8424:	ee367ac7 	fsubs	s14, s13, s14
  4e8428:	ee377a66 	fsubs	s14, s14, s13
  4e842c:	ee477a07 	fmacs	s15, s14, s14
  4e8430:	ed8d7a1d 	fsts	s14, [sp, #116]
  4e8434:	eef17ae7 	fsqrts	s15, s15
  4e8438:	eeb46ae7 	fcmpes	s12, s15
  4e843c:	eef1fa10 	fmstat
  4e8440:	4affffd9 	bmi	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e8444:	e28d006c 	add	r0, sp, #108	; 0x6c
  4e8448:	ebfc30e2 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e844c:	ed9d6a21 	flds	s12, [sp, #132]
  4e8450:	eeb05a46 	fcpys	s10, s12
  4e8454:	e2843e8b 	add	r3, r4, #2224	; 0x8b0
  4e8458:	ed9d7a22 	flds	s14, [sp, #136]
  4e845c:	eddd6a23 	flds	s13, [sp, #140]
  4e8460:	e283300c 	add	r3, r3, #12	; 0xc
  4e8464:	eddd5a1b 	flds	s11, [sp, #108]
  4e8468:	edd37a00 	flds	s15, [r3]
  4e846c:	ed8d6a04 	fsts	s12, [sp, #16]
  4e8470:	ee075aa5 	fmacs	s10, s15, s11
  4e8474:	ed9d6a1d 	flds	s12, [sp, #116]
  4e8478:	ed8d7a05 	fsts	s14, [sp, #20]
  4e847c:	edcd6a06 	fsts	s13, [sp, #24]
  4e8480:	e3550000 	cmp	r5, #0	; 0x0
  4e8484:	ee476a86 	fmacs	s13, s15, s12
  4e8488:	ed9d6a1c 	flds	s12, [sp, #112]
  4e848c:	ed8d5a07 	fsts	s10, [sp, #28]
  4e8490:	ee077a86 	fmacs	s14, s15, s12
  4e8494:	edcd6a09 	fsts	s13, [sp, #36]
  4e8498:	ed8d7a08 	fsts	s14, [sp, #32]
  4e849c:	0a0000c7 	beq	4e87c0 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x448>
  4e84a0:	e5953000 	ldr	r3, [r5]
  4e84a4:	e28d0060 	add	r0, sp, #96	; 0x60
  4e84a8:	e1a01005 	mov	r1, r5
  4e84ac:	e3a08002 	mov	r8, #2	; 0x2
  4e84b0:	e1a0e00f 	mov	lr, pc
  4e84b4:	e593f06c 	ldr	pc, [r3, #108]
  4e84b8:	e595104c 	ldr	r1, [r5, #76]
  4e84bc:	e3a09000 	mov	r9, #0	; 0x0
  4e84c0:	e1c1a1d8 	ldrd	sl, [r1, #24]
  4e84c4:	e00a2008 	and	r2, sl, r8
  4e84c8:	e00b3009 	and	r3, fp, r9
  4e84cc:	e1920003 	orrs	r0, r2, r3
  4e84d0:	1a00004b 	bne	4e8604 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28c>
  4e84d4:	e5d13020 	ldrb	r3, [r1, #32]
  4e84d8:	e3530000 	cmp	r3, #0	; 0x0
  4e84dc:	0affffb2 	beq	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e84e0:	e1a00005 	mov	r0, r5
  4e84e4:	eb04ca7c 	bl	61aedc <_ZN7Vehicle7getMeshEv>
  4e84e8:	e5903000 	ldr	r3, [r0]
  4e84ec:	e1a0e00f 	mov	lr, pc
  4e84f0:	e593f044 	ldr	pc, [r3, #68]
  4e84f4:	e5953000 	ldr	r3, [r5]
  4e84f8:	e1a01005 	mov	r1, r5
  4e84fc:	e1a02000 	mov	r2, r0
  4e8500:	e28d0054 	add	r0, sp, #84	; 0x54
  4e8504:	ed928a05 	flds	s16, [r2, #20]
  4e8508:	edd2aa00 	flds	s21, [r2]
  4e850c:	edd29a01 	flds	s19, [r2, #4]
  4e8510:	edd28a02 	flds	s17, [r2, #8]
  4e8514:	ed92aa03 	flds	s20, [r2, #12]
  4e8518:	ed929a04 	flds	s18, [r2, #16]
  4e851c:	e1a0e00f 	mov	lr, pc
  4e8520:	e593f06c 	ldr	pc, [r3, #108]
  4e8524:	ed9d7a17 	flds	s14, [sp, #92]
  4e8528:	ee388a07 	fadds	s16, s16, s14
  4e852c:	eddd7a06 	flds	s15, [sp, #24]
  4e8530:	eddd6a15 	flds	s13, [sp, #84]
  4e8534:	ed9d6a16 	flds	s12, [sp, #88]
  4e8538:	eef47ac8 	fcmpes	s15, s16
  4e853c:	eef1fa10 	fmstat
  4e8540:	da000003 	ble	4e8554 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x1dc>
  4e8544:	eddd5a09 	flds	s11, [sp, #36]
  4e8548:	eef45ac8 	fcmpes	s11, s16
  4e854c:	eef1fa10 	fmstat
  4e8550:	caffff95 	bgt	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e8554:	ee387a87 	fadds	s14, s17, s14
  4e8558:	eef47ac7 	fcmpes	s15, s14
  4e855c:	eef1fa10 	fmstat
  4e8560:	5a000003 	bpl	4e8574 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x1fc>
  4e8564:	eddd5a09 	flds	s11, [sp, #36]
  4e8568:	eef45ac7 	fcmpes	s11, s14
  4e856c:	eef1fa10 	fmstat
  4e8570:	4affff8d 	bmi	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e8574:	eef47ac8 	fcmpes	s15, s16
  4e8578:	eef1fa10 	fmstat
  4e857c:	5a000059 	bpl	4e86e8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x370>
  4e8580:	eddd5a09 	flds	s11, [sp, #36]
  4e8584:	eef45ac8 	fcmpes	s11, s16
  4e8588:	eef1fa10 	fmstat
  4e858c:	5a000055 	bpl	4e86e8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x370>
  4e8590:	eef47ac7 	fcmpes	s15, s14
  4e8594:	eef1fa10 	fmstat
  4e8598:	da000052 	ble	4e86e8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x370>
  4e859c:	eef45ac7 	fcmpes	s11, s14
  4e85a0:	eef1fa10 	fmstat
  4e85a4:	da00004f 	ble	4e86e8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x370>
  4e85a8:	e594c000 	ldr	ip, [r4]
  4e85ac:	e3e03000 	mvn	r3, #0	; 0x0
  4e85b0:	e3a02004 	mov	r2, #4	; 0x4
  4e85b4:	e58d3000 	str	r3, [sp]
  4e85b8:	e1a00004 	mov	r0, r4
  4e85bc:	e3a03000 	mov	r3, #0	; 0x0
  4e85c0:	e3a01001 	mov	r1, #1	; 0x1
  4e85c4:	e1a0e00f 	mov	lr, pc
  4e85c8:	e59cf0d0 	ldr	pc, [ip, #208]
  4e85cc:	e59427d0 	ldr	r2, [r4, #2000]
  4e85d0:	e5953000 	ldr	r3, [r5]
  4e85d4:	e3520000 	cmp	r2, #0	; 0x0
  4e85d8:	e593c0d0 	ldr	ip, [r3, #208]
  4e85dc:	d3a03000 	movle	r3, #0	; 0x0
  4e85e0:	c59437dc 	ldrgt	r3, [r4, #2012]
  4e85e4:	c5933000 	ldrgt	r3, [r3]
  4e85e8:	e3e02000 	mvn	r2, #0	; 0x0
  4e85ec:	e1a00005 	mov	r0, r5
  4e85f0:	e58d2000 	str	r2, [sp]
  4e85f4:	e3a01001 	mov	r1, #1	; 0x1
  4e85f8:	e3a02004 	mov	r2, #4	; 0x4
  4e85fc:	e12fff3c 	blx	ip
  4e8600:	eaffff69 	b	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e8604:	e5953000 	ldr	r3, [r5]
  4e8608:	e1a00005 	mov	r0, r5
  4e860c:	e1a0e00f 	mov	lr, pc
  4e8610:	e593f08c 	ldr	pc, [r3, #140]
  4e8614:	e28d70a4 	add	r7, sp, #164	; 0xa4
  4e8618:	e28d80a0 	add	r8, sp, #160	; 0xa0
  4e861c:	e59030a4 	ldr	r3, [r0, #164]
  4e8620:	e5933000 	ldr	r3, [r3]
  4e8624:	e1a00003 	mov	r0, r3
  4e8628:	e5933000 	ldr	r3, [r3]
  4e862c:	e1a0e00f 	mov	lr, pc
  4e8630:	e593f0bc 	ldr	pc, [r3, #188]
  4e8634:	eddf7a29 	flds	s15, [pc, #164]
  4e8638:	edcd7a29 	fsts	s15, [sp, #164]
  4e863c:	eef77a00 	fconsts	s15, #112
  4e8640:	e59d2010 	ldr	r2, [sp, #16]
  4e8644:	e59d301c 	ldr	r3, [sp, #28]
  4e8648:	edcd7a28 	fsts	s15, [sp, #160]
  4e864c:	e1a06000 	mov	r6, r0
  4e8650:	e5900000 	ldr	r0, [r0]
  4e8654:	e596100c 	ldr	r1, [r6, #12]
  4e8658:	e88d0180 	stm	sp, {r7, r8}
  4e865c:	ebfc970a 	bl	40e28c <_ZN6glitch4core8aabbox3dIfE26intersectsWithLine_impl_1dEffffRfS3_>
  4e8660:	e3500000 	cmp	r0, #0	; 0x0
  4e8664:	0affff50 	beq	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e8668:	e5960004 	ldr	r0, [r6, #4]
  4e866c:	e5961010 	ldr	r1, [r6, #16]
  4e8670:	e59d2014 	ldr	r2, [sp, #20]
  4e8674:	e59d3020 	ldr	r3, [sp, #32]
  4e8678:	e88d0180 	stm	sp, {r7, r8}
  4e867c:	ebfc9702 	bl	40e28c <_ZN6glitch4core8aabbox3dIfE26intersectsWithLine_impl_1dEffffRfS3_>
  4e8680:	e3500000 	cmp	r0, #0	; 0x0
  4e8684:	0affff48 	beq	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e8688:	e5961014 	ldr	r1, [r6, #20]
  4e868c:	e5960008 	ldr	r0, [r6, #8]
  4e8690:	e59d2018 	ldr	r2, [sp, #24]
  4e8694:	e59d3024 	ldr	r3, [sp, #36]
  4e8698:	e88d0180 	stm	sp, {r7, r8}
  4e869c:	ebfc96fa 	bl	40e28c <_ZN6glitch4core8aabbox3dIfE26intersectsWithLine_impl_1dEffffRfS3_>
  4e86a0:	e3500000 	cmp	r0, #0	; 0x0
  4e86a4:	0affff40 	beq	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e86a8:	e59427d0 	ldr	r2, [r4, #2000]
  4e86ac:	e1a00005 	mov	r0, r5
  4e86b0:	e5953000 	ldr	r3, [r5]
  4e86b4:	e3a01000 	mov	r1, #0	; 0x0
  4e86b8:	e3520000 	cmp	r2, #0	; 0x0
  4e86bc:	e3e02000 	mvn	r2, #0	; 0x0
  4e86c0:	e593c0d0 	ldr	ip, [r3, #208]
  4e86c4:	d3a03000 	movle	r3, #0	; 0x0
  4e86c8:	c59437dc 	ldrgt	r3, [r4, #2012]
  4e86cc:	c5933000 	ldrgt	r3, [r3]
  4e86d0:	e58d2000 	str	r2, [sp]
  4e86d4:	e3a0200b 	mov	r2, #11	; 0xb
  4e86d8:	e12fff3c 	blx	ip
  4e86dc:	eaffff32 	b	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e86e0:	00000000 	.word	0x00000000
  4e86e4:	42c80000 	.word	0x42c80000
  4e86e8:	ee399a06 	fadds	s18, s18, s12
  4e86ec:	ed5f7a05 	flds	s15, [pc, #-20]
  4e86f0:	e5963004 	ldr	r3, [r6, #4]
  4e86f4:	edcd7a14 	fsts	s15, [sp, #80]
  4e86f8:	edcd7a0e 	fsts	s15, [sp, #56]
  4e86fc:	edcd7a0f 	fsts	s15, [sp, #60]
  4e8700:	edcd7a0a 	fsts	s15, [sp, #40]
  4e8704:	edcd7a0b 	fsts	s15, [sp, #44]
  4e8708:	edcd7a12 	fsts	s15, [sp, #72]
  4e870c:	edcd7a13 	fsts	s15, [sp, #76]
  4e8710:	e3530000 	cmp	r3, #0	; 0x0
  4e8714:	ee396a86 	fadds	s12, s19, s12
  4e8718:	ee695a27 	fmuls	s11, s18, s15
  4e871c:	ee266a27 	fmuls	s12, s12, s15
  4e8720:	ee3aaa26 	fadds	s20, s20, s13
  4e8724:	ee7a6aa6 	fadds	s13, s21, s13
  4e8728:	ee4a5a27 	fmacs	s11, s20, s15
  4e872c:	ee066aa7 	fmacs	s12, s13, s15
  4e8730:	ee785a25 	fadds	s11, s16, s11
  4e8734:	ee377a06 	fadds	s14, s14, s12
  4e8738:	eef77a00 	fconsts	s15, #112
  4e873c:	eeb17a47 	fnegs	s14, s14
  4e8740:	edcd7a0c 	fsts	s15, [sp, #48]
  4e8744:	edcd7a10 	fsts	s15, [sp, #64]
  4e8748:	eef15a65 	fnegs	s11, s11
  4e874c:	ed8d7a11 	fsts	s14, [sp, #68]
  4e8750:	edcd5a0d 	fsts	s11, [sp, #52]
  4e8754:	1a000023 	bne	4e87e8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x470>
  4e8758:	e28d8010 	add	r8, sp, #16	; 0x10
  4e875c:	e28da048 	add	sl, sp, #72	; 0x48
  4e8760:	e288700c 	add	r7, r8, #12	; 0xc
  4e8764:	e28d0028 	add	r0, sp, #40	; 0x28
  4e8768:	e1a01008 	mov	r1, r8
  4e876c:	e1a02007 	mov	r2, r7
  4e8770:	e1a0300a 	mov	r3, sl
  4e8774:	eb00b0ce 	bl	514ab4 <_ZNK6glitch4core7plane3dIfE30getIntersectionWithLimitedLineERKNS0_8vector3dIfEES6_RS4_>
  4e8778:	e3500000 	cmp	r0, #0	; 0x0
  4e877c:	0a000034 	beq	4e8854 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x4dc>
  4e8780:	ed5f7a29 	flds	s15, [pc, #-164]
  4e8784:	eddd6a13 	flds	s13, [sp, #76]
  4e8788:	ed967a02 	flds	s14, [r6, #8]
  4e878c:	ee277a27 	fmuls	s14, s14, s15
  4e8790:	eddd7a22 	flds	s15, [sp, #136]
  4e8794:	ed9d6a12 	flds	s12, [sp, #72]
  4e8798:	ee767ae7 	fsubs	s15, s13, s15
  4e879c:	eddd6a21 	flds	s13, [sp, #132]
  4e87a0:	ee677aa7 	fmuls	s15, s15, s15
  4e87a4:	ee766a66 	fsubs	s13, s12, s13
  4e87a8:	ee467aa6 	fmacs	s15, s13, s13
  4e87ac:	ee277a07 	fmuls	s14, s14, s14
  4e87b0:	eeb47ae7 	fcmpes	s14, s15
  4e87b4:	eef1fa10 	fmstat
  4e87b8:	caffff7a 	bgt	4e85a8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x230>
  4e87bc:	eafffefa 	b	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e87c0:	e3e02000 	mvn	r2, #0	; 0x0
  4e87c4:	e1a00004 	mov	r0, r4
  4e87c8:	e58d2000 	str	r2, [sp]
  4e87cc:	e1a03005 	mov	r3, r5
  4e87d0:	e594c000 	ldr	ip, [r4]
  4e87d4:	e3a01001 	mov	r1, #1	; 0x1
  4e87d8:	e3a02004 	mov	r2, #4	; 0x4
  4e87dc:	e1a0e00f 	mov	lr, pc
  4e87e0:	e59cf0d0 	ldr	pc, [ip, #208]
  4e87e4:	eafffef0 	b	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e87e8:	e3530001 	cmp	r3, #1	; 0x1
  4e87ec:	1afffeee 	bne	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e87f0:	e28d8010 	add	r8, sp, #16	; 0x10
  4e87f4:	e28da048 	add	sl, sp, #72	; 0x48
  4e87f8:	e288700c 	add	r7, r8, #12	; 0xc
  4e87fc:	e28d0028 	add	r0, sp, #40	; 0x28
  4e8800:	e1a01008 	mov	r1, r8
  4e8804:	e1a02007 	mov	r2, r7
  4e8808:	e1a0300a 	mov	r3, sl
  4e880c:	eb00b0a8 	bl	514ab4 <_ZNK6glitch4core7plane3dIfE30getIntersectionWithLimitedLineERKNS0_8vector3dIfEES6_RS4_>
  4e8810:	e3500000 	cmp	r0, #0	; 0x0
  4e8814:	0a000016 	beq	4e8874 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x4fc>
  4e8818:	ed5f7a4f 	flds	s15, [pc, #-316]
  4e881c:	ed9d7a13 	flds	s14, [sp, #76]
  4e8820:	eddd6a12 	flds	s13, [sp, #72]
  4e8824:	ee877a27 	fdivs	s14, s14, s15
  4e8828:	e5962074 	ldr	r2, [r6, #116]
  4e882c:	e2861014 	add	r1, r6, #20	; 0x14
  4e8830:	e1a00004 	mov	r0, r4
  4e8834:	e28d3098 	add	r3, sp, #152	; 0x98
  4e8838:	eec67aa7 	fdivs	s15, s13, s15
  4e883c:	ed8d7a27 	fsts	s14, [sp, #156]
  4e8840:	edcd7a26 	fsts	s15, [sp, #152]
  4e8844:	eb000020 	bl	4e88cc <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_>
  4e8848:	e3500000 	cmp	r0, #0	; 0x0
  4e884c:	1affff55 	bne	4e85a8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x230>
  4e8850:	eafffed5 	b	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e8854:	e1a01008 	mov	r1, r8
  4e8858:	e1a02007 	mov	r2, r7
  4e885c:	e1a0300a 	mov	r3, sl
  4e8860:	e28d0038 	add	r0, sp, #56	; 0x38
  4e8864:	eb00b092 	bl	514ab4 <_ZNK6glitch4core7plane3dIfE30getIntersectionWithLimitedLineERKNS0_8vector3dIfEES6_RS4_>
  4e8868:	e3500000 	cmp	r0, #0	; 0x0
  4e886c:	0afffece 	beq	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e8870:	eaffffc2 	b	4e8780 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x408>
  4e8874:	e1a01008 	mov	r1, r8
  4e8878:	e1a02007 	mov	r2, r7
  4e887c:	e1a0300a 	mov	r3, sl
  4e8880:	e28d0038 	add	r0, sp, #56	; 0x38
  4e8884:	eb00b08a 	bl	514ab4 <_ZNK6glitch4core7plane3dIfE30getIntersectionWithLimitedLineERKNS0_8vector3dIfEES6_RS4_>
  4e8888:	e3500000 	cmp	r0, #0	; 0x0
  4e888c:	0afffec6 	beq	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
  4e8890:	ed5f7a6d 	flds	s15, [pc, #-436]
  4e8894:	ed9d7a13 	flds	s14, [sp, #76]
  4e8898:	eddd6a12 	flds	s13, [sp, #72]
  4e889c:	ee877a27 	fdivs	s14, s14, s15
  4e88a0:	e5962074 	ldr	r2, [r6, #116]
  4e88a4:	e2861014 	add	r1, r6, #20	; 0x14
  4e88a8:	e1a00004 	mov	r0, r4
  4e88ac:	e28d3090 	add	r3, sp, #144	; 0x90
  4e88b0:	eec67aa7 	fdivs	s15, s13, s15
  4e88b4:	ed8d7a25 	fsts	s14, [sp, #148]
  4e88b8:	edcd7a24 	fsts	s15, [sp, #144]
  4e88bc:	eb000002 	bl	4e88cc <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_>
  4e88c0:	e3500000 	cmp	r0, #0	; 0x0
  4e88c4:	1affff37 	bne	4e85a8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x230>
  4e88c8:	eafffeb7 	b	4e83ac <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x34>
