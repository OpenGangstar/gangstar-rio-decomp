/* _ZN4Boat4stepEv
 * Boat::step()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27105
 * Address: 0x004dc118  Size: 0x7ec
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 27105
 * Status: analysis listing
 */

004dc118 <_ZN4Boat4stepEv>:
  4dc118:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4dc11c:	ed2d8b02 	vstmdb	sp!, {d8}
  4dc120:	e24dd0b4 	sub	sp, sp, #180	; 0xb4
  4dc124:	e1a04000 	mov	r4, r0
  4dc128:	ebfbc031 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4dc12c:	e3500000 	cmp	r0, #0	; 0x0
  4dc130:	1a000002 	bne	4dc140 <_ZN4Boat4stepEv+0x28>
  4dc134:	e28dd0b4 	add	sp, sp, #180	; 0xb4
  4dc138:	ecbd8b02 	vldmia	sp!, {d8}
  4dc13c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4dc140:	e5943000 	ldr	r3, [r4]
  4dc144:	e1a00004 	mov	r0, r4
  4dc148:	e1a0e00f 	mov	lr, pc
  4dc14c:	e593f154 	ldr	pc, [r3, #340]
  4dc150:	e3500000 	cmp	r0, #0	; 0x0
  4dc154:	0a000156 	beq	4dc6b4 <_ZN4Boat4stepEv+0x59c>
  4dc158:	e59437d0 	ldr	r3, [r4, #2000]
  4dc15c:	e3530000 	cmp	r3, #0	; 0x0
  4dc160:	da000006 	ble	4dc180 <_ZN4Boat4stepEv+0x68>
  4dc164:	e59437dc 	ldr	r3, [r4, #2012]
  4dc168:	e5930000 	ldr	r0, [r3]
  4dc16c:	e3500000 	cmp	r0, #0	; 0x0
  4dc170:	0a000002 	beq	4dc180 <_ZN4Boat4stepEv+0x68>
  4dc174:	eb023ae2 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4dc178:	e3500000 	cmp	r0, #0	; 0x0
  4dc17c:	1a00013b 	bne	4dc670 <_ZN4Boat4stepEv+0x558>
  4dc180:	e5943518 	ldr	r3, [r4, #1304]
  4dc184:	edd47a51 	flds	s15, [r4, #324]
  4dc188:	e28d00a4 	add	r0, sp, #164	; 0xa4
  4dc18c:	edc47a4e 	fsts	s15, [r4, #312]
  4dc190:	e3c3300f 	bic	r3, r3, #15	; 0xf
  4dc194:	edd47a52 	flds	s15, [r4, #328]
  4dc198:	e5843518 	str	r3, [r4, #1304]
  4dc19c:	edc47a4f 	fsts	s15, [r4, #316]
  4dc1a0:	e5943184 	ldr	r3, [r4, #388]
  4dc1a4:	edd47a53 	flds	s15, [r4, #332]
  4dc1a8:	e1a01004 	mov	r1, r4
  4dc1ac:	edc47a50 	fsts	s15, [r4, #320]
  4dc1b0:	e3a02000 	mov	r2, #0	; 0x0
  4dc1b4:	ed9f7af3 	flds	s14, [pc, #972]
  4dc1b8:	e5c4250c 	strb	r2, [r4, #1292]
  4dc1bc:	ee172a10 	fmrs	r2, s14
  4dc1c0:	e5842510 	str	r2, [r4, #1296]
  4dc1c4:	edd36a16 	flds	s13, [r3, #88]
  4dc1c8:	ed937a15 	flds	s14, [r3, #84]
  4dc1cc:	edc46a52 	fsts	s13, [r4, #328]
  4dc1d0:	ed847a51 	fsts	s14, [r4, #324]
  4dc1d4:	edc47a53 	fsts	s15, [r4, #332]
  4dc1d8:	e5943000 	ldr	r3, [r4]
  4dc1dc:	e1a0e00f 	mov	lr, pc
  4dc1e0:	e593f06c 	ldr	pc, [r3, #108]
  4dc1e4:	edd47a3d 	flds	s15, [r4, #244]
  4dc1e8:	eeb75ae7 	fcvtds	d5, s15
  4dc1ec:	ed9f6be3 	vldr	d6, [pc, #908]	; 4dc580 <_ZN4Boat4stepEv+0x468>
  4dc1f0:	ed947a26 	flds	s14, [r4, #152]
  4dc1f4:	e594302c 	ldr	r3, [r4, #44]
  4dc1f8:	e3a01006 	mov	r1, #6	; 0x6
  4dc1fc:	e5930094 	ldr	r0, [r3, #148]
  4dc200:	ee256b06 	fmuld	d6, d5, d6
  4dc204:	eef78bc6 	fcvtsd	s17, d6
  4dc208:	ee777ae8 	fsubs	s15, s15, s17
  4dc20c:	ee778a68 	fsubs	s17, s14, s17
  4dc210:	ee888aa7 	fdivs	s16, s17, s15
  4dc214:	ebfbce9f 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4dc218:	e5943828 	ldr	r3, [r4, #2088]
  4dc21c:	e3530000 	cmp	r3, #0	; 0x0
  4dc220:	e1a05000 	mov	r5, r0
  4dc224:	0a00002a 	beq	4dc2d4 <_ZN4Boat4stepEv+0x1bc>
  4dc228:	e5943830 	ldr	r3, [r4, #2096]
  4dc22c:	e3530000 	cmp	r3, #0	; 0x0
  4dc230:	0a000027 	beq	4dc2d4 <_ZN4Boat4stepEv+0x1bc>
  4dc234:	e1a00003 	mov	r0, r3
  4dc238:	e3a01001 	mov	r1, #1	; 0x1
  4dc23c:	e5933000 	ldr	r3, [r3]
  4dc240:	e1a0e00f 	mov	lr, pc
  4dc244:	e593f054 	ldr	pc, [r3, #84]
  4dc248:	e5940830 	ldr	r0, [r4, #2096]
  4dc24c:	eb06f10e 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4dc250:	e5906000 	ldr	r6, [r0]
  4dc254:	e5963008 	ldr	r3, [r6, #8]
  4dc258:	e3530000 	cmp	r3, #0	; 0x0
  4dc25c:	0a000194 	beq	4dc8b4 <_ZN4Boat4stepEv+0x79c>
  4dc260:	e1a00003 	mov	r0, r3
  4dc264:	e5933000 	ldr	r3, [r3]
  4dc268:	e1a0e00f 	mov	lr, pc
  4dc26c:	e593f044 	ldr	pc, [r3, #68]
  4dc270:	e5903000 	ldr	r3, [r0]
  4dc274:	e3530000 	cmp	r3, #0	; 0x0
  4dc278:	0a000015 	beq	4dc2d4 <_ZN4Boat4stepEv+0x1bc>
  4dc27c:	eddd7a2b 	flds	s15, [sp, #172]
  4dc280:	eef57ac0 	fcmpezs	s15
  4dc284:	eef1fa10 	fmstat
  4dc288:	5a000136 	bpl	4dc768 <_ZN4Boat4stepEv+0x650>
  4dc28c:	eef58ac0 	fcmpezs	s17
  4dc290:	eef1fa10 	fmstat
  4dc294:	da000133 	ble	4dc768 <_ZN4Boat4stepEv+0x650>
  4dc298:	e3550000 	cmp	r5, #0	; 0x0
  4dc29c:	0a000131 	beq	4dc768 <_ZN4Boat4stepEv+0x650>
  4dc2a0:	edd37a05 	flds	s15, [r3, #20]
  4dc2a4:	ed937a04 	flds	s14, [r3, #16]
  4dc2a8:	ee377a27 	fadds	s14, s14, s15
  4dc2ac:	e1a00003 	mov	r0, r3
  4dc2b0:	e5933000 	ldr	r3, [r3]
  4dc2b4:	eef67a00 	fconsts	s15, #96
  4dc2b8:	ee677a27 	fmuls	s15, s14, s15
  4dc2bc:	ee677a88 	fmuls	s15, s15, s16
  4dc2c0:	eefd7ae7 	ftosizs	s15, s15
  4dc2c4:	eef87ae7 	fsitos	s15, s15
  4dc2c8:	ee171a90 	fmrs	r1, s15
  4dc2cc:	e1a0e00f 	mov	lr, pc
  4dc2d0:	e593f010 	ldr	pc, [r3, #16]
  4dc2d4:	e594382c 	ldr	r3, [r4, #2092]
  4dc2d8:	e3530000 	cmp	r3, #0	; 0x0
  4dc2dc:	0a00002a 	beq	4dc38c <_ZN4Boat4stepEv+0x274>
  4dc2e0:	e5943834 	ldr	r3, [r4, #2100]
  4dc2e4:	e3530000 	cmp	r3, #0	; 0x0
  4dc2e8:	0a000027 	beq	4dc38c <_ZN4Boat4stepEv+0x274>
  4dc2ec:	e1a00003 	mov	r0, r3
  4dc2f0:	e3a01001 	mov	r1, #1	; 0x1
  4dc2f4:	e5933000 	ldr	r3, [r3]
  4dc2f8:	e1a0e00f 	mov	lr, pc
  4dc2fc:	e593f054 	ldr	pc, [r3, #84]
  4dc300:	e5940834 	ldr	r0, [r4, #2100]
  4dc304:	eb06f0e0 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4dc308:	e5906000 	ldr	r6, [r0]
  4dc30c:	e5963008 	ldr	r3, [r6, #8]
  4dc310:	e3530000 	cmp	r3, #0	; 0x0
  4dc314:	0a00015c 	beq	4dc88c <_ZN4Boat4stepEv+0x774>
  4dc318:	e1a00003 	mov	r0, r3
  4dc31c:	e5933000 	ldr	r3, [r3]
  4dc320:	e1a0e00f 	mov	lr, pc
  4dc324:	e593f044 	ldr	pc, [r3, #68]
  4dc328:	e5903000 	ldr	r3, [r0]
  4dc32c:	e3530000 	cmp	r3, #0	; 0x0
  4dc330:	0a000015 	beq	4dc38c <_ZN4Boat4stepEv+0x274>
  4dc334:	eddd7a2b 	flds	s15, [sp, #172]
  4dc338:	eef57ac0 	fcmpezs	s15
  4dc33c:	eef1fa10 	fmstat
  4dc340:	5a000102 	bpl	4dc750 <_ZN4Boat4stepEv+0x638>
  4dc344:	eef58ac0 	fcmpezs	s17
  4dc348:	eef1fa10 	fmstat
  4dc34c:	da0000ff 	ble	4dc750 <_ZN4Boat4stepEv+0x638>
  4dc350:	e3550000 	cmp	r5, #0	; 0x0
  4dc354:	0a0000fd 	beq	4dc750 <_ZN4Boat4stepEv+0x638>
  4dc358:	edd37a05 	flds	s15, [r3, #20]
  4dc35c:	ed937a04 	flds	s14, [r3, #16]
  4dc360:	ee377a27 	fadds	s14, s14, s15
  4dc364:	e1a00003 	mov	r0, r3
  4dc368:	e5933000 	ldr	r3, [r3]
  4dc36c:	eef67a00 	fconsts	s15, #96
  4dc370:	ee677a27 	fmuls	s15, s14, s15
  4dc374:	ee677a88 	fmuls	s15, s15, s16
  4dc378:	eefd7ae7 	ftosizs	s15, s15
  4dc37c:	eef87ae7 	fsitos	s15, s15
  4dc380:	ee171a90 	fmrs	r1, s15
  4dc384:	e1a0e00f 	mov	lr, pc
  4dc388:	e593f010 	ldr	pc, [r3, #16]
  4dc38c:	e1a00004 	mov	r0, r4
  4dc390:	ebffeffd 	bl	4d838c <_ZN4Boat17_updateWaterSoundEv>
  4dc394:	e5943184 	ldr	r3, [r4, #388]
  4dc398:	eddf7a7b 	flds	s15, [pc, #492]
  4dc39c:	ed937a14 	flds	s14, [r3, #80]
  4dc3a0:	ee677a27 	fmuls	s15, s14, s15
  4dc3a4:	ed9f7a79 	flds	s14, [pc, #484]
  4dc3a8:	e1a00004 	mov	r0, r4
  4dc3ac:	ee676a87 	fmuls	s13, s15, s14
  4dc3b0:	edc47ab4 	fsts	s15, [r4, #720]
  4dc3b4:	ee161a90 	fmrs	r1, s13
  4dc3b8:	eb051fc0 	bl	6242c0 <_ZN7Vehicle7_setYawEf>
  4dc3bc:	e5d4383c 	ldrb	r3, [r4, #2108]
  4dc3c0:	e3530000 	cmp	r3, #0	; 0x0
  4dc3c4:	0a0000f9 	beq	4dc7b0 <_ZN4Boat4stepEv+0x698>
  4dc3c8:	e59432dc 	ldr	r3, [r4, #732]
  4dc3cc:	e3530000 	cmp	r3, #0	; 0x0
  4dc3d0:	da00002f 	ble	4dc494 <_ZN4Boat4stepEv+0x37c>
  4dc3d4:	eef68a00 	fconsts	s17, #96
  4dc3d8:	e3a05000 	mov	r5, #0	; 0x0
  4dc3dc:	e1a06005 	mov	r6, r5
  4dc3e0:	e28d7080 	add	r7, sp, #128	; 0x80
  4dc3e4:	ed9f8a67 	flds	s16, [pc, #412]
  4dc3e8:	e5942488 	ldr	r2, [r4, #1160]
  4dc3ec:	ee072a90 	fmsr	s15, r2
  4dc3f0:	eef87a67 	fuitos	s15, s15
  4dc3f4:	e59402e0 	ldr	r0, [r4, #736]
  4dc3f8:	e2853050 	add	r3, r5, #80	; 0x50
  4dc3fc:	e1a01007 	mov	r1, r7
  4dc400:	e0802005 	add	r2, r0, r5
  4dc404:	e0803003 	add	r3, r0, r3
  4dc408:	edd23a0a 	flds	s7, [r2, #40]
  4dc40c:	ed936a0a 	flds	s12, [r3, #40]
  4dc410:	ed934a08 	flds	s8, [r3, #32]
  4dc414:	edd36a06 	flds	s13, [r3, #24]
  4dc418:	ed937a07 	flds	s14, [r3, #28]
  4dc41c:	edd24a08 	flds	s9, [r2, #32]
  4dc420:	ed925a06 	flds	s10, [r2, #24]
  4dc424:	edd25a07 	flds	s11, [r2, #28]
  4dc428:	ee376a86 	fadds	s12, s15, s12
  4dc42c:	e7903005 	ldr	r3, [r0, r5]
  4dc430:	e2866002 	add	r6, r6, #2	; 0x2
  4dc434:	e28550a0 	add	r5, r5, #160	; 0xa0
  4dc438:	e1a00003 	mov	r0, r3
  4dc43c:	e5933000 	ldr	r3, [r3]
  4dc440:	e59330a8 	ldr	r3, [r3, #168]
  4dc444:	ee777aa3 	fadds	s15, s15, s7
  4dc448:	ee366a04 	fadds	s12, s12, s8
  4dc44c:	ee777aa4 	fadds	s15, s15, s9
  4dc450:	ee355a08 	fadds	s10, s10, s16
  4dc454:	ee755a88 	fadds	s11, s11, s16
  4dc458:	ee766a88 	fadds	s13, s13, s16
  4dc45c:	ee377a08 	fadds	s14, s14, s16
  4dc460:	ee756a26 	fadds	s13, s10, s13
  4dc464:	ee357a87 	fadds	s14, s11, s14
  4dc468:	ee777a86 	fadds	s15, s15, s12
  4dc46c:	ee666aa8 	fmuls	s13, s13, s17
  4dc470:	ee277a28 	fmuls	s14, s14, s17
  4dc474:	edcd6a20 	fsts	s13, [sp, #128]
  4dc478:	ee677aa8 	fmuls	s15, s15, s17
  4dc47c:	ed8d7a21 	fsts	s14, [sp, #132]
  4dc480:	edcd7a22 	fsts	s15, [sp, #136]
  4dc484:	e12fff33 	blx	r3
  4dc488:	e59432dc 	ldr	r3, [r4, #732]
  4dc48c:	e1530006 	cmp	r3, r6
  4dc490:	caffffd4 	bgt	4dc3e8 <_ZN4Boat4stepEv+0x2d0>
  4dc494:	e59420e0 	ldr	r2, [r4, #224]
  4dc498:	e3520000 	cmp	r2, #0	; 0x0
  4dc49c:	0a000057 	beq	4dc600 <_ZN4Boat4stepEv+0x4e8>
  4dc4a0:	e28d5074 	add	r5, sp, #116	; 0x74
  4dc4a4:	e1a01004 	mov	r1, r4
  4dc4a8:	e1a00005 	mov	r0, r5
  4dc4ac:	e5943000 	ldr	r3, [r4]
  4dc4b0:	e1a0e00f 	mov	lr, pc
  4dc4b4:	e593f06c 	ldr	pc, [r3, #108]
  4dc4b8:	eef07a08 	fconsts	s15, #8
  4dc4bc:	ed947a67 	flds	s14, [r4, #412]
  4dc4c0:	e59430e0 	ldr	r3, [r4, #224]
  4dc4c4:	e1a01005 	mov	r1, r5
  4dc4c8:	e1a00003 	mov	r0, r3
  4dc4cc:	ee777a27 	fadds	s15, s14, s15
  4dc4d0:	edcd7a1f 	fsts	s15, [sp, #124]
  4dc4d4:	e5933000 	ldr	r3, [r3]
  4dc4d8:	e1a0e00f 	mov	lr, pc
  4dc4dc:	e593f0a8 	ldr	pc, [r3, #168]
  4dc4e0:	e594302c 	ldr	r3, [r4, #44]
  4dc4e4:	eddf7a27 	flds	s15, [pc, #156]
  4dc4e8:	e5932094 	ldr	r2, [r3, #148]
  4dc4ec:	ed927a0b 	flds	s14, [r2, #44]
  4dc4f0:	ee277a27 	fmuls	s14, s14, s15
  4dc4f4:	edd26a0a 	flds	s13, [r2, #40]
  4dc4f8:	ed926a0c 	flds	s12, [r2, #48]
  4dc4fc:	edcd7a08 	fsts	s15, [sp, #32]
  4dc500:	edcd7a09 	fsts	s15, [sp, #36]
  4dc504:	edcd7a0a 	fsts	s15, [sp, #40]
  4dc508:	edcd7a04 	fsts	s15, [sp, #16]
  4dc50c:	edcd7a05 	fsts	s15, [sp, #20]
  4dc510:	edcd7a06 	fsts	s15, [sp, #24]
  4dc514:	ee067aa7 	fmacs	s14, s13, s15
  4dc518:	eeff6a00 	fconsts	s13, #240
  4dc51c:	ee366a07 	fadds	s12, s12, s14
  4dc520:	eeb77a00 	fconsts	s14, #112
  4dc524:	eeb46ae6 	fcmpes	s12, s13
  4dc528:	ed8d7a0b 	fsts	s14, [sp, #44]
  4dc52c:	ed8d7a07 	fsts	s14, [sp, #28]
  4dc530:	eef1fa10 	fmstat
  4dc534:	9a000054 	bls	4dc68c <_ZN4Boat4stepEv+0x574>
  4dc538:	edcd7a18 	fsts	s15, [sp, #96]
  4dc53c:	ed8d7a19 	fsts	s14, [sp, #100]
  4dc540:	edcd7a17 	fsts	s15, [sp, #92]
  4dc544:	e5932094 	ldr	r2, [r3, #148]
  4dc548:	e28d7010 	add	r7, sp, #16	; 0x10
  4dc54c:	e28d105c 	add	r1, sp, #92	; 0x5c
  4dc550:	e1a00007 	mov	r0, r7
  4dc554:	e2822028 	add	r2, r2, #40	; 0x28
  4dc558:	ebfab37b 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  4dc55c:	ed947ab4 	flds	s14, [r4, #720]
  4dc560:	eddf7a08 	flds	s15, [pc, #32]
  4dc564:	edcd7a15 	fsts	s15, [sp, #84]
  4dc568:	edcd7a14 	fsts	s15, [sp, #80]
  4dc56c:	eddf7a07 	flds	s15, [pc, #28]
  4dc570:	ee676a27 	fmuls	s13, s14, s15
  4dc574:	e28d8020 	add	r8, sp, #32	; 0x20
  4dc578:	e28d2050 	add	r2, sp, #80	; 0x50
  4dc57c:	ea00000e 	b	4dc5bc <_ZN4Boat4stepEv+0x4a4>
  4dc580:	9999999a 	.word	0x9999999a
  4dc584:	3fc99999 	.word	0x3fc99999
  4dc588:	00000000 	.word	0x00000000
  4dc58c:	42652ee0 	.word	0x42652ee0
  4dc590:	3c8efa35 	.word	0x3c8efa35
  4dc594:	0084d4f8 	.word	0x0084d4f8
  4dc598:	008683e0 	.word	0x008683e0
  4dc59c:	0084d52c 	.word	0x0084d52c
  4dc5a0:	0084d4d0 	.word	0x0084d4d0
  4dc5a4:	008683b8 	.word	0x008683b8
  4dc5a8:	0084d504 	.word	0x0084d504
  4dc5ac:	0084d4a8 	.word	0x0084d4a8
  4dc5b0:	00868390 	.word	0x00868390
  4dc5b4:	0084d4dc 	.word	0x0084d4dc
  4dc5b8:	00000000 	.word	0x00000000
  4dc5bc:	e1a00008 	mov	r0, r8
  4dc5c0:	e1a0500d 	mov	r5, sp
  4dc5c4:	eef77a00 	fconsts	s15, #112
  4dc5c8:	ee161a90 	fmrs	r1, s13
  4dc5cc:	edcd7a16 	fsts	s15, [sp, #88]
  4dc5d0:	ebff1ba7 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4dc5d4:	e59460e0 	ldr	r6, [r4, #224]
  4dc5d8:	e1a01007 	mov	r1, r7
  4dc5dc:	e1a02008 	mov	r2, r8
  4dc5e0:	e1a0000d 	mov	r0, sp
  4dc5e4:	e5963000 	ldr	r3, [r6]
  4dc5e8:	e59370a0 	ldr	r7, [r3, #160]
  4dc5ec:	ebff1ac8 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4dc5f0:	e1a00006 	mov	r0, r6
  4dc5f4:	e1a0100d 	mov	r1, sp
  4dc5f8:	e12fff37 	blx	r7
  4dc5fc:	e59432dc 	ldr	r3, [r4, #732]
  4dc600:	e3530000 	cmp	r3, #0	; 0x0
  4dc604:	da00000a 	ble	4dc634 <_ZN4Boat4stepEv+0x51c>
  4dc608:	e3a03000 	mov	r3, #0	; 0x0
  4dc60c:	ed5f7a17 	flds	s15, [pc, #-92]
  4dc610:	e1a02003 	mov	r2, r3
  4dc614:	e59412e0 	ldr	r1, [r4, #736]
  4dc618:	e2822001 	add	r2, r2, #1	; 0x1
  4dc61c:	e0811003 	add	r1, r1, r3
  4dc620:	edc17a09 	fsts	s15, [r1, #36]
  4dc624:	e59412dc 	ldr	r1, [r4, #732]
  4dc628:	e2833050 	add	r3, r3, #80	; 0x50
  4dc62c:	e1510002 	cmp	r1, r2
  4dc630:	cafffff7 	bgt	4dc614 <_ZN4Boat4stepEv+0x4fc>
  4dc634:	e5943024 	ldr	r3, [r4, #36]
  4dc638:	e3530000 	cmp	r3, #0	; 0x0
  4dc63c:	0afffebc 	beq	4dc134 <_ZN4Boat4stepEv+0x1c>
  4dc640:	e594309c 	ldr	r3, [r4, #156]
  4dc644:	e3530000 	cmp	r3, #0	; 0x0
  4dc648:	0afffeb9 	beq	4dc134 <_ZN4Boat4stepEv+0x1c>
  4dc64c:	e594381c 	ldr	r3, [r4, #2076]
  4dc650:	e1a00003 	mov	r0, r3
  4dc654:	e5933000 	ldr	r3, [r3]
  4dc658:	e1a0e00f 	mov	lr, pc
  4dc65c:	e593f050 	ldr	pc, [r3, #80]
  4dc660:	e1a01000 	mov	r1, r0
  4dc664:	e28400a0 	add	r0, r4, #160	; 0xa0
  4dc668:	ebfc1ec8 	bl	3e4190 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE>
  4dc66c:	eafffeb0 	b	4dc134 <_ZN4Boat4stepEv+0x1c>
  4dc670:	e5943000 	ldr	r3, [r4]
  4dc674:	e1a00004 	mov	r0, r4
  4dc678:	e3a01001 	mov	r1, #1	; 0x1
  4dc67c:	e3a020c0 	mov	r2, #192	; 0xc0
  4dc680:	e1a0e00f 	mov	lr, pc
  4dc684:	e593f19c 	ldr	pc, [r3, #412]
  4dc688:	eafffebc 	b	4dc180 <_ZN4Boat4stepEv+0x68>
  4dc68c:	e28d7010 	add	r7, sp, #16	; 0x10
  4dc690:	e3001fdb 	movw	r1, #4059	; 0xfdb
  4dc694:	e34c1049 	movt	r1, #49225	; 0xc049
  4dc698:	e1a00007 	mov	r0, r7
  4dc69c:	e28d2068 	add	r2, sp, #104	; 0x68
  4dc6a0:	edcd7a1b 	fsts	s15, [sp, #108]
  4dc6a4:	ed8d7a1c 	fsts	s14, [sp, #112]
  4dc6a8:	edcd7a1a 	fsts	s15, [sp, #104]
  4dc6ac:	ebff1b70 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4dc6b0:	eaffffa9 	b	4dc55c <_ZN4Boat4stepEv+0x444>
  4dc6b4:	e5943000 	ldr	r3, [r4]
  4dc6b8:	e1a00004 	mov	r0, r4
  4dc6bc:	e1a0e00f 	mov	lr, pc
  4dc6c0:	e593f158 	ldr	pc, [r3, #344]
  4dc6c4:	e3500000 	cmp	r0, #0	; 0x0
  4dc6c8:	1afffea2 	bne	4dc158 <_ZN4Boat4stepEv+0x40>
  4dc6cc:	e59437d0 	ldr	r3, [r4, #2000]
  4dc6d0:	e3530000 	cmp	r3, #0	; 0x0
  4dc6d4:	dafffea9 	ble	4dc180 <_ZN4Boat4stepEv+0x68>
  4dc6d8:	e59427dc 	ldr	r2, [r4, #2012]
  4dc6dc:	e5920000 	ldr	r0, [r2]
  4dc6e0:	e3500000 	cmp	r0, #0	; 0x0
  4dc6e4:	0afffe9c 	beq	4dc15c <_ZN4Boat4stepEv+0x44>
  4dc6e8:	e5902884 	ldr	r2, [r0, #2180]
  4dc6ec:	e3520000 	cmp	r2, #0	; 0x0
  4dc6f0:	0afffe99 	beq	4dc15c <_ZN4Boat4stepEv+0x44>
  4dc6f4:	e30028b8 	movw	r2, #2232	; 0x8b8
  4dc6f8:	e3a08c01 	mov	r8, #256	; 0x100
  4dc6fc:	e3a09000 	mov	r9, #0	; 0x0
  4dc700:	e180a0d2 	ldrd	sl, [r0, r2]
  4dc704:	e00a6008 	and	r6, sl, r8
  4dc708:	e00b7009 	and	r7, fp, r9
  4dc70c:	e3560c01 	cmp	r6, #256	; 0x100
  4dc710:	1afffe91 	bne	4dc15c <_ZN4Boat4stepEv+0x44>
  4dc714:	e3570000 	cmp	r7, #0	; 0x0
  4dc718:	1afffe8f 	bne	4dc15c <_ZN4Boat4stepEv+0x44>
  4dc71c:	e59029c0 	ldr	r2, [r0, #2496]
  4dc720:	e3520000 	cmp	r2, #0	; 0x0
  4dc724:	1afffe8c 	bne	4dc15c <_ZN4Boat4stepEv+0x44>
  4dc728:	e5d4350c 	ldrb	r3, [r4, #1292]
  4dc72c:	e3530000 	cmp	r3, #0	; 0x0
  4dc730:	02842e51 	addeq	r2, r4, #1296	; 0x510
  4dc734:	0dd27a00 	fldseq	s15, [r2]
  4dc738:	0ef17a67 	fnegseq	s15, s15
  4dc73c:	15941510 	ldrne	r1, [r4, #1296]
  4dc740:	e59026ac 	ldr	r2, [r0, #1708]
  4dc744:	0e171a90 	fmrseq	r1, s15
  4dc748:	eb026f0e 	bl	578388 <_ZN9Character4leanEff>
  4dc74c:	eafffe81 	b	4dc158 <_ZN4Boat4stepEv+0x40>
  4dc750:	e1a00003 	mov	r0, r3
  4dc754:	e5933000 	ldr	r3, [r3]
  4dc758:	e5901010 	ldr	r1, [r0, #16]
  4dc75c:	e1a0e00f 	mov	lr, pc
  4dc760:	e593f010 	ldr	pc, [r3, #16]
  4dc764:	eaffff08 	b	4dc38c <_ZN4Boat4stepEv+0x274>
  4dc768:	e1a00003 	mov	r0, r3
  4dc76c:	e5933000 	ldr	r3, [r3]
  4dc770:	e5901010 	ldr	r1, [r0, #16]
  4dc774:	e1a0e00f 	mov	lr, pc
  4dc778:	e593f010 	ldr	pc, [r3, #16]
  4dc77c:	e5940830 	ldr	r0, [r4, #2096]
  4dc780:	eb06efc1 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4dc784:	e5906000 	ldr	r6, [r0]
  4dc788:	e5963008 	ldr	r3, [r6, #8]
  4dc78c:	e3530000 	cmp	r3, #0	; 0x0
  4dc790:	0a000051 	beq	4dc8dc <_ZN4Boat4stepEv+0x7c4>
  4dc794:	e3a01000 	mov	r1, #0	; 0x0
  4dc798:	e1a00003 	mov	r0, r3
  4dc79c:	e1a02001 	mov	r2, r1
  4dc7a0:	e5933000 	ldr	r3, [r3]
  4dc7a4:	e1a0e00f 	mov	lr, pc
  4dc7a8:	e593f014 	ldr	pc, [r3, #20]
  4dc7ac:	eafffec8 	b	4dc2d4 <_ZN4Boat4stepEv+0x1bc>
  4dc7b0:	e5943000 	ldr	r3, [r4]
  4dc7b4:	e1a00004 	mov	r0, r4
  4dc7b8:	e1a0e00f 	mov	lr, pc
  4dc7bc:	e593f098 	ldr	pc, [r3, #152]
  4dc7c0:	e3500000 	cmp	r0, #0	; 0x0
  4dc7c4:	1a000020 	bne	4dc84c <_ZN4Boat4stepEv+0x734>
  4dc7c8:	e59432e0 	ldr	r3, [r4, #736]
  4dc7cc:	edd37a23 	flds	s15, [r3, #140]
  4dc7d0:	edd36a0f 	flds	s13, [r3, #60]
  4dc7d4:	ee766aa7 	fadds	s13, s13, s15
  4dc7d8:	ed937a37 	flds	s14, [r3, #220]
  4dc7dc:	edd37a4b 	flds	s15, [r3, #300]
  4dc7e0:	e594381c 	ldr	r3, [r4, #2076]
  4dc7e4:	e3a07000 	mov	r7, #0	; 0x0
  4dc7e8:	e28d1098 	add	r1, sp, #152	; 0x98
  4dc7ec:	e28d5040 	add	r5, sp, #64	; 0x40
  4dc7f0:	e1a00003 	mov	r0, r3
  4dc7f4:	e5933000 	ldr	r3, [r3]
  4dc7f8:	e59330a8 	ldr	r3, [r3, #168]
  4dc7fc:	e58d7098 	str	r7, [sp, #152]
  4dc800:	ee367a87 	fadds	s14, s13, s14
  4dc804:	e58d709c 	str	r7, [sp, #156]
  4dc808:	ee377a27 	fadds	s14, s14, s15
  4dc80c:	eef57a00 	fconsts	s15, #80
  4dc810:	ee677a27 	fmuls	s15, s14, s15
  4dc814:	edcd7a28 	fsts	s15, [sp, #160]
  4dc818:	e12fff33 	blx	r3
  4dc81c:	e594681c 	ldr	r6, [r4, #2076]
  4dc820:	e59422d8 	ldr	r2, [r4, #728]
  4dc824:	e1a01007 	mov	r1, r7
  4dc828:	e1a00005 	mov	r0, r5
  4dc82c:	e596c000 	ldr	ip, [r6]
  4dc830:	e1a03001 	mov	r3, r1
  4dc834:	e59c70a0 	ldr	r7, [ip, #160]
  4dc838:	ebff1924 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4dc83c:	e1a00006 	mov	r0, r6
  4dc840:	e1a01005 	mov	r1, r5
  4dc844:	e12fff37 	blx	r7
  4dc848:	eafffede 	b	4dc3c8 <_ZN4Boat4stepEv+0x2b0>
  4dc84c:	e594381c 	ldr	r3, [r4, #2076]
  4dc850:	e3a07000 	mov	r7, #0	; 0x0
  4dc854:	e28d108c 	add	r1, sp, #140	; 0x8c
  4dc858:	e28d5030 	add	r5, sp, #48	; 0x30
  4dc85c:	e1a00003 	mov	r0, r3
  4dc860:	e5933000 	ldr	r3, [r3]
  4dc864:	e59330a8 	ldr	r3, [r3, #168]
  4dc868:	e58d708c 	str	r7, [sp, #140]
  4dc86c:	e58d7090 	str	r7, [sp, #144]
  4dc870:	e58d7094 	str	r7, [sp, #148]
  4dc874:	e12fff33 	blx	r3
  4dc878:	e594681c 	ldr	r6, [r4, #2076]
  4dc87c:	e1a01007 	mov	r1, r7
  4dc880:	e1a00005 	mov	r0, r5
  4dc884:	e1a02007 	mov	r2, r7
  4dc888:	eaffffe7 	b	4dc82c <_ZN4Boat4stepEv+0x714>
  4dc88c:	e51f0300 	ldr	r0, [pc, #-768]	; 4dc594 <_ZN4Boat4stepEv+0x47c>
  4dc890:	e3a010a6 	mov	r1, #166	; 0xa6
  4dc894:	e51f2304 	ldr	r2, [pc, #-772]	; 4dc598 <_ZN4Boat4stepEv+0x480>
  4dc898:	e51f3304 	ldr	r3, [pc, #-772]	; 4dc59c <_ZN4Boat4stepEv+0x484>
  4dc89c:	e08f0000 	add	r0, pc, r0
  4dc8a0:	e08f2002 	add	r2, pc, r2
  4dc8a4:	e08f3003 	add	r3, pc, r3
  4dc8a8:	ebfa52b4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dc8ac:	e5963008 	ldr	r3, [r6, #8]
  4dc8b0:	eafffe98 	b	4dc318 <_ZN4Boat4stepEv+0x200>
  4dc8b4:	e51f031c 	ldr	r0, [pc, #-796]	; 4dc5a0 <_ZN4Boat4stepEv+0x488>
  4dc8b8:	e3a010a6 	mov	r1, #166	; 0xa6
  4dc8bc:	e51f2320 	ldr	r2, [pc, #-800]	; 4dc5a4 <_ZN4Boat4stepEv+0x48c>
  4dc8c0:	e51f3320 	ldr	r3, [pc, #-800]	; 4dc5a8 <_ZN4Boat4stepEv+0x490>
  4dc8c4:	e08f0000 	add	r0, pc, r0
  4dc8c8:	e08f2002 	add	r2, pc, r2
  4dc8cc:	e08f3003 	add	r3, pc, r3
  4dc8d0:	ebfa52aa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dc8d4:	e5963008 	ldr	r3, [r6, #8]
  4dc8d8:	eafffe60 	b	4dc260 <_ZN4Boat4stepEv+0x148>
  4dc8dc:	e51f0338 	ldr	r0, [pc, #-824]	; 4dc5ac <_ZN4Boat4stepEv+0x494>
  4dc8e0:	e3a010a6 	mov	r1, #166	; 0xa6
  4dc8e4:	e51f233c 	ldr	r2, [pc, #-828]	; 4dc5b0 <_ZN4Boat4stepEv+0x498>
  4dc8e8:	e51f333c 	ldr	r3, [pc, #-828]	; 4dc5b4 <_ZN4Boat4stepEv+0x49c>
  4dc8ec:	e08f0000 	add	r0, pc, r0
  4dc8f0:	e08f2002 	add	r2, pc, r2
  4dc8f4:	e08f3003 	add	r3, pc, r3
  4dc8f8:	ebfa52a0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dc8fc:	e5963008 	ldr	r3, [r6, #8]
  4dc900:	eaffffa3 	b	4dc794 <_ZN4Boat4stepEv+0x67c>
