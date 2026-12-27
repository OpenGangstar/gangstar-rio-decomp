/* _ZN10Projectile21updateMissileRotationEv
 * Projectile::updateMissileRotation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2630
 * Address: 0x004442fc  Size: 0x294
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 2630
 * Status: analysis listing
 */

004442fc <_ZN10Projectile21updateMissileRotationEv>:
  4442fc:	e92d4030 	push	{r4, r5, lr}
  444300:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  444304:	e1a04000 	mov	r4, r0
  444308:	e24dd064 	sub	sp, sp, #100	; 0x64
  44430c:	e594306c 	ldr	r3, [r4, #108]
  444310:	e28d0054 	add	r0, sp, #84	; 0x54
  444314:	e1a01003 	mov	r1, r3
  444318:	e5933000 	ldr	r3, [r3]
  44431c:	e1a0e00f 	mov	lr, pc
  444320:	e593f06c 	ldr	pc, [r3, #108]
  444324:	eddf7a96 	flds	s15, [pc, #600]
  444328:	ed9d8a16 	flds	s16, [sp, #88]
  44432c:	ee388a27 	fadds	s16, s16, s15
  444330:	e28d0048 	add	r0, sp, #72	; 0x48
  444334:	e5943000 	ldr	r3, [r4]
  444338:	e1a01004 	mov	r1, r4
  44433c:	ed9f7a91 	flds	s14, [pc, #580]
  444340:	ed9d9a17 	flds	s18, [sp, #92]
  444344:	eddd8a15 	flds	s17, [sp, #84]
  444348:	ee399a07 	fadds	s18, s18, s14
  44434c:	ee788aa7 	fadds	s17, s17, s15
  444350:	e1a0e00f 	mov	lr, pc
  444354:	e593f06c 	ldr	pc, [r3, #108]
  444358:	eddd7a13 	flds	s15, [sp, #76]
  44435c:	ed9d7a12 	flds	s14, [sp, #72]
  444360:	ee388a67 	fsubs	s16, s16, s15
  444364:	ee687a08 	fmuls	s15, s16, s16
  444368:	ee788ac7 	fsubs	s17, s17, s14
  44436c:	ed9d7a14 	flds	s14, [sp, #80]
  444370:	ee487aa8 	fmacs	s15, s17, s17
  444374:	ee399a47 	fsubs	s18, s18, s14
  444378:	ee497a09 	fmacs	s15, s18, s18
  44437c:	eef57a40 	fcmpzs	s15
  444380:	eef1fa10 	fmstat
  444384:	1a000057 	bne	4444e8 <_ZN10Projectile21updateMissileRotationEv+0x1ec>
  444388:	eddf7a7d 	flds	s15, [pc, #500]
  44438c:	e28d0030 	add	r0, sp, #48	; 0x30
  444390:	edcd7a11 	fsts	s15, [sp, #68]
  444394:	edcd7a0f 	fsts	s15, [sp, #60]
  444398:	edcd7a10 	fsts	s15, [sp, #64]
  44439c:	e1a01004 	mov	r1, r4
  4443a0:	e5943000 	ldr	r3, [r4]
  4443a4:	e1a0e00f 	mov	lr, pc
  4443a8:	e593f078 	ldr	pc, [r3, #120]
  4443ac:	eeb77a00 	fconsts	s14, #112
  4443b0:	e59f31d4 	ldr	r3, [pc, #468]	; 44458c <_ZN10Projectile21updateMissileRotationEv+0x290>
  4443b4:	eddd6a0d 	flds	s13, [sp, #52]
  4443b8:	eddd5a0c 	flds	s11, [sp, #48]
  4443bc:	e79f3003 	ldr	r3, [pc, r3]
  4443c0:	ed936a00 	flds	s12, [r3]
  4443c4:	ee377a46 	fsubs	s14, s14, s12
  4443c8:	ee677a08 	fmuls	s15, s14, s16
  4443cc:	ee467a26 	fmacs	s15, s12, s13
  4443d0:	ee676a28 	fmuls	s13, s14, s17
  4443d4:	edcd7a10 	fsts	s15, [sp, #64]
  4443d8:	ee466a25 	fmacs	s13, s12, s11
  4443dc:	eddd5a0e 	flds	s11, [sp, #56]
  4443e0:	ee277a09 	fmuls	s14, s14, s18
  4443e4:	edcd6a0f 	fsts	s13, [sp, #60]
  4443e8:	ee677aa7 	fmuls	s15, s15, s15
  4443ec:	ee067a25 	fmacs	s14, s12, s11
  4443f0:	ee467aa6 	fmacs	s15, s13, s13
  4443f4:	ed8d7a11 	fsts	s14, [sp, #68]
  4443f8:	ee477a07 	fmacs	s15, s14, s14
  4443fc:	eef57a40 	fcmpzs	s15
  444400:	eef1fa10 	fmstat
  444404:	1a000041 	bne	444510 <_ZN10Projectile21updateMissileRotationEv+0x214>
  444408:	eddf7a5d 	flds	s15, [pc, #372]
  44440c:	edcd7a07 	fsts	s15, [sp, #28]
  444410:	edcd7a05 	fsts	s15, [sp, #20]
  444414:	edcd7a06 	fsts	s15, [sp, #24]
  444418:	eef77a00 	fconsts	s15, #112
  44441c:	e28d5024 	add	r5, sp, #36	; 0x24
  444420:	e5943000 	ldr	r3, [r4]
  444424:	e1a00005 	mov	r0, r5
  444428:	e1a01004 	mov	r1, r4
  44442c:	edcd7a08 	fsts	s15, [sp, #32]
  444430:	e1a0e00f 	mov	lr, pc
  444434:	e593f078 	ldr	pc, [r3, #120]
  444438:	e1a01005 	mov	r1, r5
  44443c:	e28d203c 	add	r2, sp, #60	; 0x3c
  444440:	e28d0014 	add	r0, sp, #20	; 0x14
  444444:	ebfd13c0 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  444448:	e5945024 	ldr	r5, [r4, #36]
  44444c:	e1a00005 	mov	r0, r5
  444450:	e5953000 	ldr	r3, [r5]
  444454:	e59340a0 	ldr	r4, [r3, #160]
  444458:	e1a0e00f 	mov	lr, pc
  44445c:	e593f09c 	ldr	pc, [r3, #156]
  444460:	ed9d4a05 	flds	s8, [sp, #20]
  444464:	eddd5a06 	flds	s11, [sp, #24]
  444468:	ed9d3a07 	flds	s6, [sp, #28]
  44446c:	eddd2a08 	flds	s5, [sp, #32]
  444470:	e28d1004 	add	r1, sp, #4	; 0x4
  444474:	ed905a00 	flds	s10, [r0]
  444478:	ed902a03 	flds	s4, [r0, #12]
  44447c:	ee256a04 	fmuls	s12, s10, s8
  444480:	edd03a01 	flds	s7, [r0, #4]
  444484:	edd04a02 	flds	s9, [r0, #8]
  444488:	e1a00005 	mov	r0, r5
  44448c:	ee646a02 	fmuls	s13, s8, s4
  444490:	ee227a25 	fmuls	s14, s4, s11
  444494:	ee627a03 	fmuls	s15, s4, s6
  444498:	ee126a82 	fmscs	s12, s5, s4
  44449c:	ee426a85 	fmacs	s13, s5, s10
  4444a0:	ee027aa3 	fmacs	s14, s5, s7
  4444a4:	ee427aa4 	fmacs	s15, s5, s9
  4444a8:	ee056ae3 	fnmacs	s12, s11, s7
  4444ac:	ee456aa4 	fmacs	s13, s11, s9
  4444b0:	ee057a03 	fmacs	s14, s10, s6
  4444b4:	ee447a23 	fmacs	s15, s8, s7
  4444b8:	ee046ac3 	fnmacs	s12, s9, s6
  4444bc:	ee436a63 	fnmacs	s13, s6, s7
  4444c0:	ed8d6a04 	fsts	s12, [sp, #16]
  4444c4:	ee047a64 	fnmacs	s14, s8, s9
  4444c8:	edcd6a01 	fsts	s13, [sp, #4]
  4444cc:	ee457a65 	fnmacs	s15, s10, s11
  4444d0:	ed8d7a02 	fsts	s14, [sp, #8]
  4444d4:	edcd7a03 	fsts	s15, [sp, #12]
  4444d8:	e12fff34 	blx	r4
  4444dc:	e28dd064 	add	sp, sp, #100	; 0x64
  4444e0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4444e4:	e8bd8030 	pop	{r4, r5, pc}
  4444e8:	eeb17ae7 	fsqrts	s14, s15
  4444ec:	eeb47a47 	fcmps	s14, s14
  4444f0:	eef1fa10 	fmstat
  4444f4:	1a000019 	bne	444560 <_ZN10Projectile21updateMissileRotationEv+0x264>
  4444f8:	eef77a00 	fconsts	s15, #112
  4444fc:	eec77a87 	fdivs	s15, s15, s14
  444500:	ee299a27 	fmuls	s18, s18, s15
  444504:	ee688aa7 	fmuls	s17, s17, s15
  444508:	ee288a27 	fmuls	s16, s16, s15
  44450c:	eaffff9d 	b	444388 <_ZN10Projectile21updateMissileRotationEv+0x8c>
  444510:	eeb17ae7 	fsqrts	s14, s15
  444514:	eeb47a47 	fcmps	s14, s14
  444518:	eef1fa10 	fmstat
  44451c:	1a00000b 	bne	444550 <_ZN10Projectile21updateMissileRotationEv+0x254>
  444520:	eef77a00 	fconsts	s15, #112
  444524:	eec77a87 	fdivs	s15, s15, s14
  444528:	ed9d7a11 	flds	s14, [sp, #68]
  44452c:	ee676a27 	fmuls	s13, s14, s15
  444530:	ed9d7a0f 	flds	s14, [sp, #60]
  444534:	edcd6a11 	fsts	s13, [sp, #68]
  444538:	ee277a27 	fmuls	s14, s14, s15
  44453c:	eddd6a10 	flds	s13, [sp, #64]
  444540:	ee667aa7 	fmuls	s15, s13, s15
  444544:	ed8d7a0f 	fsts	s14, [sp, #60]
  444548:	edcd7a10 	fsts	s15, [sp, #64]
  44454c:	eaffffad 	b	444408 <_ZN10Projectile21updateMissileRotationEv+0x10c>
  444550:	ee170a90 	fmrs	r0, s15
  444554:	ebfcb0b3 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  444558:	ee070a10 	fmsr	s14, r0
  44455c:	eaffffef 	b	444520 <_ZN10Projectile21updateMissileRotationEv+0x224>
  444560:	ee170a90 	fmrs	r0, s15
  444564:	ebfcb0af 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  444568:	eef77a00 	fconsts	s15, #112
  44456c:	ee070a10 	fmsr	s14, r0
  444570:	eec77a87 	fdivs	s15, s15, s14
  444574:	ee299a27 	fmuls	s18, s18, s15
  444578:	ee688aa7 	fmuls	s17, s17, s15
  44457c:	ee288a27 	fmuls	s16, s16, s15
  444580:	eaffff80 	b	444388 <_ZN10Projectile21updateMissileRotationEv+0x8c>
  444584:	00000000 	.word	0x00000000
  444588:	42c80000 	.word	0x42c80000
  44458c:	00a4552c 	.word	0x00a4552c
