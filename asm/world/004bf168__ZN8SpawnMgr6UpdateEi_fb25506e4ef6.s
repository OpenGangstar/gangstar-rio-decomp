/* _ZN8SpawnMgr6UpdateEi
 * SpawnMgr::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30586
 * Address: 0x004bf168  Size: 0x6b4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30586
 * Status: analysis listing
 */

004bf168 <_ZN8SpawnMgr6UpdateEi>:
  4bf168:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4bf16c:	ed2d8b02 	vstmdb	sp!, {d8}
  4bf170:	e59f6668 	ldr	r6, [pc, #1640]	; 4bf7e0 <_ZN8SpawnMgr6UpdateEi+0x678>
  4bf174:	e59f3668 	ldr	r3, [pc, #1640]	; 4bf7e4 <_ZN8SpawnMgr6UpdateEi+0x67c>
  4bf178:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  4bf17c:	e08f6006 	add	r6, pc, r6
  4bf180:	e1a08001 	mov	r8, r1
  4bf184:	e1a04000 	mov	r4, r0
  4bf188:	e7963003 	ldr	r3, [r6, r3]
  4bf18c:	e5d33000 	ldrb	r3, [r3]
  4bf190:	e3530000 	cmp	r3, #0	; 0x0
  4bf194:	1a000057 	bne	4bf2f8 <_ZN8SpawnMgr6UpdateEi+0x190>
  4bf198:	e59f3648 	ldr	r3, [pc, #1608]	; 4bf7e8 <_ZN8SpawnMgr6UpdateEi+0x680>
  4bf19c:	e7963003 	ldr	r3, [r6, r3]
  4bf1a0:	e5d33000 	ldrb	r3, [r3]
  4bf1a4:	e3530000 	cmp	r3, #0	; 0x0
  4bf1a8:	1a00005a 	bne	4bf318 <_ZN8SpawnMgr6UpdateEi+0x1b0>
  4bf1ac:	e59f3638 	ldr	r3, [pc, #1592]	; 4bf7ec <_ZN8SpawnMgr6UpdateEi+0x684>
  4bf1b0:	e7963003 	ldr	r3, [r6, r3]
  4bf1b4:	e5d33000 	ldrb	r3, [r3]
  4bf1b8:	e3530000 	cmp	r3, #0	; 0x0
  4bf1bc:	1a00005e 	bne	4bf33c <_ZN8SpawnMgr6UpdateEi+0x1d4>
  4bf1c0:	e30e3121 	movw	r3, #57633	; 0xe121
  4bf1c4:	e7d43003 	ldrb	r3, [r4, r3]
  4bf1c8:	e3530000 	cmp	r3, #0	; 0x0
  4bf1cc:	1a000007 	bne	4bf1f0 <_ZN8SpawnMgr6UpdateEi+0x88>
  4bf1d0:	e59f3618 	ldr	r3, [pc, #1560]	; 4bf7f0 <_ZN8SpawnMgr6UpdateEi+0x688>
  4bf1d4:	e7963003 	ldr	r3, [r6, r3]
  4bf1d8:	e5d33000 	ldrb	r3, [r3]
  4bf1dc:	e3530000 	cmp	r3, #0	; 0x0
  4bf1e0:	1a000041 	bne	4bf2ec <_ZN8SpawnMgr6UpdateEi+0x184>
  4bf1e4:	e5d4309d 	ldrb	r3, [r4, #157]
  4bf1e8:	e3530000 	cmp	r3, #0	; 0x0
  4bf1ec:	1a00003e 	bne	4bf2ec <_ZN8SpawnMgr6UpdateEi+0x184>
  4bf1f0:	e1a00004 	mov	r0, r4
  4bf1f4:	e1a01008 	mov	r1, r8
  4bf1f8:	eb0001ce 	bl	4bf938 <_ZN8SpawnMgr18UpdateSpawnCentersEi>
  4bf1fc:	e59f35f0 	ldr	r3, [pc, #1520]	; 4bf7f4 <_ZN8SpawnMgr6UpdateEi+0x68c>
  4bf200:	e7963003 	ldr	r3, [r6, r3]
  4bf204:	e5d33000 	ldrb	r3, [r3]
  4bf208:	e3530000 	cmp	r3, #0	; 0x0
  4bf20c:	0a000036 	beq	4bf2ec <_ZN8SpawnMgr6UpdateEi+0x184>
  4bf210:	e5d4309c 	ldrb	r3, [r4, #156]
  4bf214:	e3530000 	cmp	r3, #0	; 0x0
  4bf218:	0a000033 	beq	4bf2ec <_ZN8SpawnMgr6UpdateEi+0x184>
  4bf21c:	e59f35d4 	ldr	r3, [pc, #1492]	; 4bf7f8 <_ZN8SpawnMgr6UpdateEi+0x690>
  4bf220:	e7963003 	ldr	r3, [r6, r3]
  4bf224:	e5d33000 	ldrb	r3, [r3]
  4bf228:	e3530000 	cmp	r3, #0	; 0x0
  4bf22c:	1a000047 	bne	4bf350 <_ZN8SpawnMgr6UpdateEi+0x1e8>
  4bf230:	e1a00004 	mov	r0, r4
  4bf234:	e1a01008 	mov	r1, r8
  4bf238:	e30e510c 	movw	r5, #57612	; 0xe10c
  4bf23c:	eb000340 	bl	4bff44 <_ZN8SpawnMgr16UpdateSpawnZonesEi>
  4bf240:	e1a00004 	mov	r0, r4
  4bf244:	e1a01008 	mov	r1, r8
  4bf248:	ebfffbbf 	bl	4be14c <_ZN8SpawnMgr22UpdateGarbageCollectorEi>
  4bf24c:	e7940005 	ldr	r0, [r4, r5]
  4bf250:	e3700001 	cmn	r0, #1	; 0x1
  4bf254:	0a000005 	beq	4bf270 <_ZN8SpawnMgr6UpdateEi+0x108>
  4bf258:	eb0005a9 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  4bf25c:	e5903008 	ldr	r3, [r0, #8]
  4bf260:	e3833080 	orr	r3, r3, #128	; 0x80
  4bf264:	e5803008 	str	r3, [r0, #8]
  4bf268:	e3e03000 	mvn	r3, #0	; 0x0
  4bf26c:	e7843005 	str	r3, [r4, r5]
  4bf270:	e28d3044 	add	r3, sp, #68	; 0x44
  4bf274:	e28d1058 	add	r1, sp, #88	; 0x58
  4bf278:	e3a02000 	mov	r2, #0	; 0x0
  4bf27c:	e1a00004 	mov	r0, r4
  4bf280:	e4832004 	str	r2, [r3], #4
  4bf284:	e5212018 	str	r2, [r1, #-24]!
  4bf288:	e4832004 	str	r2, [r3], #4
  4bf28c:	e4832004 	str	r2, [r3], #4
  4bf290:	e4832004 	str	r2, [r3], #4
  4bf294:	e5832000 	str	r2, [r3]
  4bf298:	ebfffbc3 	bl	4be1ac <_ZN8SpawnMgr5CountER10SpawnStats>
  4bf29c:	e1a00004 	mov	r0, r4
  4bf2a0:	ebfffd53 	bl	4be7f4 <_ZN8SpawnMgr12CheckDelayedEv>
  4bf2a4:	ebfba2fa 	bl	3a7e94 <_ZN9GS3DStuff18IsAllStreamingDoneEv>
  4bf2a8:	e3500000 	cmp	r0, #0	; 0x0
  4bf2ac:	0a00000e 	beq	4bf2ec <_ZN8SpawnMgr6UpdateEi+0x184>
  4bf2b0:	e59f2544 	ldr	r2, [pc, #1348]	; 4bf7fc <_ZN8SpawnMgr6UpdateEi+0x694>
  4bf2b4:	e30e311c 	movw	r3, #57628	; 0xe11c
  4bf2b8:	e59d504c 	ldr	r5, [sp, #76]
  4bf2bc:	e59d0050 	ldr	r0, [sp, #80]
  4bf2c0:	e7967002 	ldr	r7, [r6, r2]
  4bf2c4:	e59d2048 	ldr	r2, [sp, #72]
  4bf2c8:	e7941003 	ldr	r1, [r4, r3]
  4bf2cc:	e0855002 	add	r5, r5, r2
  4bf2d0:	e5972000 	ldr	r2, [r7]
  4bf2d4:	e0855000 	add	r5, r5, r0
  4bf2d8:	e0888001 	add	r8, r8, r1
  4bf2dc:	e592b08c 	ldr	fp, [r2, #140]
  4bf2e0:	e7848003 	str	r8, [r4, r3]
  4bf2e4:	e155000b 	cmp	r5, fp
  4bf2e8:	ba000020 	blt	4bf370 <_ZN8SpawnMgr6UpdateEi+0x208>
  4bf2ec:	e28dd05c 	add	sp, sp, #92	; 0x5c
  4bf2f0:	ecbd8b02 	vldmia	sp!, {d8}
  4bf2f4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4bf2f8:	e3a01002 	mov	r1, #2	; 0x2
  4bf2fc:	e3a02001 	mov	r2, #1	; 0x1
  4bf300:	eb0016e0 	bl	4c4e88 <_ZNK8SpawnMgr15debugSpawnPointEii>
  4bf304:	e59f34dc 	ldr	r3, [pc, #1244]	; 4bf7e8 <_ZN8SpawnMgr6UpdateEi+0x680>
  4bf308:	e7963003 	ldr	r3, [r6, r3]
  4bf30c:	e5d33000 	ldrb	r3, [r3]
  4bf310:	e3530000 	cmp	r3, #0	; 0x0
  4bf314:	0affffa4 	beq	4bf1ac <_ZN8SpawnMgr6UpdateEi+0x44>
  4bf318:	e3a01002 	mov	r1, #2	; 0x2
  4bf31c:	e1a00004 	mov	r0, r4
  4bf320:	e1a02001 	mov	r2, r1
  4bf324:	eb0016d7 	bl	4c4e88 <_ZNK8SpawnMgr15debugSpawnPointEii>
  4bf328:	e59f34bc 	ldr	r3, [pc, #1212]	; 4bf7ec <_ZN8SpawnMgr6UpdateEi+0x684>
  4bf32c:	e7963003 	ldr	r3, [r6, r3]
  4bf330:	e5d33000 	ldrb	r3, [r3]
  4bf334:	e3530000 	cmp	r3, #0	; 0x0
  4bf338:	0affffa0 	beq	4bf1c0 <_ZN8SpawnMgr6UpdateEi+0x58>
  4bf33c:	e1a00004 	mov	r0, r4
  4bf340:	e3a01002 	mov	r1, #2	; 0x2
  4bf344:	e3a02004 	mov	r2, #4	; 0x4
  4bf348:	eb0016ce 	bl	4c4e88 <_ZNK8SpawnMgr15debugSpawnPointEii>
  4bf34c:	eaffff9b 	b	4bf1c0 <_ZN8SpawnMgr6UpdateEi+0x58>
  4bf350:	e59f24a8 	ldr	r2, [pc, #1192]	; 4bf800 <_ZN8SpawnMgr6UpdateEi+0x698>
  4bf354:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4bf358:	e7943003 	ldr	r3, [r4, r3]
  4bf35c:	e7962002 	ldr	r2, [r6, r2]
  4bf360:	e5922000 	ldr	r2, [r2]
  4bf364:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  4bf368:	eb001d8a 	bl	4c6998 <_ZN9SpawnZone5debugEv>
  4bf36c:	eaffffaf 	b	4bf230 <_ZN8SpawnMgr6UpdateEi+0xc8>
  4bf370:	e30e3120 	movw	r3, #57632	; 0xe120
  4bf374:	e3a02001 	mov	r2, #1	; 0x1
  4bf378:	eeb58a00 	fconsts	s16, #80
  4bf37c:	e7c42003 	strb	r2, [r4, r3]
  4bf380:	ebfb46f7 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4bf384:	e59f3478 	ldr	r3, [pc, #1144]	; 4bf804 <_ZN8SpawnMgr6UpdateEi+0x69c>
  4bf388:	e59fc478 	ldr	ip, [pc, #1144]	; 4bf808 <_ZN8SpawnMgr6UpdateEi+0x6a0>
  4bf38c:	e28de028 	add	lr, sp, #40	; 0x28
  4bf390:	e7963003 	ldr	r3, [r6, r3]
  4bf394:	e08fc00c 	add	ip, pc, ip
  4bf398:	e5938000 	ldr	r8, [r3]
  4bf39c:	e590a004 	ldr	sl, [r0, #4]
  4bf3a0:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  4bf3a4:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  4bf3a8:	e89c0003 	ldm	ip, {r0, r1}
  4bf3ac:	e88e0003 	stm	lr, {r0, r1}
  4bf3b0:	e1a00008 	mov	r0, r8
  4bf3b4:	e5983000 	ldr	r3, [r8]
  4bf3b8:	e1a0e00f 	mov	lr, pc
  4bf3bc:	e593f140 	ldr	pc, [r3, #320]
  4bf3c0:	e28d1058 	add	r1, sp, #88	; 0x58
  4bf3c4:	e081210a 	add	r2, r1, sl, lsl #2
  4bf3c8:	e30e10d0 	movw	r1, #57552	; 0xe0d0
  4bf3cc:	e5973000 	ldr	r3, [r7]
  4bf3d0:	eef67a08 	fconsts	s15, #104
  4bf3d4:	e5122030 	ldr	r2, [r2, #-48]
  4bf3d8:	e7949001 	ldr	r9, [r4, r1]
  4bf3dc:	e30e10d4 	movw	r1, #57556	; 0xe0d4
  4bf3e0:	e794a001 	ldr	sl, [r4, r1]
  4bf3e4:	e58d2010 	str	r2, [sp, #16]
  4bf3e8:	e5932094 	ldr	r2, [r3, #148]
  4bf3ec:	e59d1040 	ldr	r1, [sp, #64]
  4bf3f0:	e58d2018 	str	r2, [sp, #24]
  4bf3f4:	e59d2044 	ldr	r2, [sp, #68]
  4bf3f8:	e58d1024 	str	r1, [sp, #36]
  4bf3fc:	e58d2020 	str	r2, [sp, #32]
  4bf400:	e59d2048 	ldr	r2, [sp, #72]
  4bf404:	e5931090 	ldr	r1, [r3, #144]
  4bf408:	e58d2008 	str	r2, [sp, #8]
  4bf40c:	e58d101c 	str	r1, [sp, #28]
  4bf410:	e5933098 	ldr	r3, [r3, #152]
  4bf414:	e59d1050 	ldr	r1, [sp, #80]
  4bf418:	e58d3014 	str	r3, [sp, #20]
  4bf41c:	e59d304c 	ldr	r3, [sp, #76]
  4bf420:	e58d1004 	str	r1, [sp, #4]
  4bf424:	e58d300c 	str	r3, [sp, #12]
  4bf428:	e3500000 	cmp	r0, #0	; 0x0
  4bf42c:	1ef08a48 	fcpysne	s17, s16
  4bf430:	0ef08a67 	fcpyseq	s17, s15
  4bf434:	1eb08a67 	fcpysne	s16, s15
  4bf438:	e159000a 	cmp	r9, sl
  4bf43c:	0a00000e 	beq	4bf47c <_ZN8SpawnMgr6UpdateEi+0x314>
  4bf440:	e2897004 	add	r7, r9, #4	; 0x4
  4bf444:	e15a0007 	cmp	sl, r7
  4bf448:	0a00000b 	beq	4bf47c <_ZN8SpawnMgr6UpdateEi+0x314>
  4bf44c:	e3a08004 	mov	r8, #4	; 0x4
  4bf450:	ebfac824 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4bf454:	e1a01148 	asr	r1, r8, #2
  4bf458:	e2811001 	add	r1, r1, #1	; 0x1
  4bf45c:	e2888004 	add	r8, r8, #4	; 0x4
  4bf460:	ebfb0869 	bl	38160c <__aeabi_idivmod>
  4bf464:	e5973000 	ldr	r3, [r7]
  4bf468:	e7992101 	ldr	r2, [r9, r1, lsl #2]
  4bf46c:	e4872004 	str	r2, [r7], #4
  4bf470:	e15a0007 	cmp	sl, r7
  4bf474:	e7893101 	str	r3, [r9, r1, lsl #2]
  4bf478:	1afffff4 	bne	4bf450 <_ZN8SpawnMgr6UpdateEi+0x2e8>
  4bf47c:	e59f3388 	ldr	r3, [pc, #904]	; 4bf80c <_ZN8SpawnMgr6UpdateEi+0x6a4>
  4bf480:	e7968003 	ldr	r8, [r6, r3]
  4bf484:	e5983000 	ldr	r3, [r8]
  4bf488:	e3130001 	tst	r3, #1	; 0x1
  4bf48c:	0a000072 	beq	4bf65c <_ZN8SpawnMgr6UpdateEi+0x4f4>
  4bf490:	e59f7378 	ldr	r7, [pc, #888]	; 4bf810 <_ZN8SpawnMgr6UpdateEi+0x6a8>
  4bf494:	e7960007 	ldr	r0, [r6, r7]
  4bf498:	e30ea0d4 	movw	sl, #57556	; 0xe0d4
  4bf49c:	eb044fbb 	bl	5d3390 <_ZNK7DayTime5isDayEv>
  4bf4a0:	e30e90d0 	movw	r9, #57552	; 0xe0d0
  4bf4a4:	e794200a 	ldr	r2, [r4, sl]
  4bf4a8:	e7943009 	ldr	r3, [r4, r9]
  4bf4ac:	e0631002 	rsb	r1, r3, r2
  4bf4b0:	e1b01121 	lsrs	r1, r1, #2
  4bf4b4:	e1a08000 	mov	r8, r0
  4bf4b8:	0affff8b 	beq	4bf2ec <_ZN8SpawnMgr6UpdateEi+0x184>
  4bf4bc:	eef67a00 	fconsts	s15, #96
  4bf4c0:	eddd6a04 	flds	s13, [sp, #16]
  4bf4c4:	e59d1008 	ldr	r1, [sp, #8]
  4bf4c8:	e3a07000 	mov	r7, #0	; 0x0
  4bf4cc:	e59d001c 	ldr	r0, [sp, #28]
  4bf4d0:	e1a06005 	mov	r6, r5
  4bf4d4:	e0610000 	rsb	r0, r1, r0
  4bf4d8:	e59d100c 	ldr	r1, [sp, #12]
  4bf4dc:	e58d0008 	str	r0, [sp, #8]
  4bf4e0:	e59d0014 	ldr	r0, [sp, #20]
  4bf4e4:	e0610000 	rsb	r0, r1, r0
  4bf4e8:	e59d1004 	ldr	r1, [sp, #4]
  4bf4ec:	e58d0014 	str	r0, [sp, #20]
  4bf4f0:	eeb87ae6 	fsitos	s14, s13
  4bf4f4:	e59d0018 	ldr	r0, [sp, #24]
  4bf4f8:	e0610000 	rsb	r0, r1, r0
  4bf4fc:	e59d1014 	ldr	r1, [sp, #20]
  4bf500:	e58d000c 	str	r0, [sp, #12]
  4bf504:	e59d0008 	ldr	r0, [sp, #8]
  4bf508:	e1c11fc1 	bic	r1, r1, r1, asr #31
  4bf50c:	e58d1014 	str	r1, [sp, #20]
  4bf510:	e1c00fc0 	bic	r0, r0, r0, asr #31
  4bf514:	e59d1020 	ldr	r1, [sp, #32]
  4bf518:	eef06a67 	fcpys	s13, s15
  4bf51c:	e58d0008 	str	r0, [sp, #8]
  4bf520:	e59d000c 	ldr	r0, [sp, #12]
  4bf524:	e1c00fc0 	bic	r0, r0, r0, asr #31
  4bf528:	e58d000c 	str	r0, [sp, #12]
  4bf52c:	ee476a08 	fmacs	s13, s14, s16
  4bf530:	ee487a87 	fmacs	s15, s17, s14
  4bf534:	eebd8ae6 	ftosizs	s16, s13
  4bf538:	eefd7ae7 	ftosizs	s15, s15
  4bf53c:	ee180a10 	fmrs	r0, s16
  4bf540:	e0610000 	rsb	r0, r1, r0
  4bf544:	e59d1024 	ldr	r1, [sp, #36]
  4bf548:	e1c00fc0 	bic	r0, r0, r0, asr #31
  4bf54c:	e58d0010 	str	r0, [sp, #16]
  4bf550:	ee170a90 	fmrs	r0, s15
  4bf554:	e0610000 	rsb	r0, r1, r0
  4bf558:	e1c00fc0 	bic	r0, r0, r0, asr #31
  4bf55c:	e58d0004 	str	r0, [sp, #4]
  4bf560:	ea000027 	b	4bf604 <_ZN8SpawnMgr6UpdateEi+0x49c>
  4bf564:	e59500d0 	ldr	r0, [r5, #208]
  4bf568:	e1500001 	cmp	r0, r1
  4bf56c:	3a000020 	bcc	4bf5f4 <_ZN8SpawnMgr6UpdateEi+0x48c>
  4bf570:	e15b0006 	cmp	fp, r6
  4bf574:	daffff5c 	ble	4bf2ec <_ZN8SpawnMgr6UpdateEi+0x184>
  4bf578:	e1a00005 	mov	r0, r5
  4bf57c:	eb001120 	bl	4c3a04 <_ZN9SpawnZone19UpdateVisiblePointsEv>
  4bf580:	e5951088 	ldr	r1, [r5, #136]
  4bf584:	e3510000 	cmp	r1, #0	; 0x0
  4bf588:	1a000044 	bne	4bf6a0 <_ZN8SpawnMgr6UpdateEi+0x538>
  4bf58c:	e59d2004 	ldr	r2, [sp, #4]
  4bf590:	e3520000 	cmp	r2, #0	; 0x0
  4bf594:	0a000007 	beq	4bf5b8 <_ZN8SpawnMgr6UpdateEi+0x450>
  4bf598:	e1a00005 	mov	r0, r5
  4bf59c:	e3a02001 	mov	r2, #1	; 0x1
  4bf5a0:	eb001b3c 	bl	4c6298 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb>
  4bf5a4:	e3500000 	cmp	r0, #0	; 0x0
  4bf5a8:	12866001 	addne	r6, r6, #1	; 0x1
  4bf5ac:	159d3004 	ldrne	r3, [sp, #4]
  4bf5b0:	12433001 	subne	r3, r3, #1	; 0x1
  4bf5b4:	158d3004 	strne	r3, [sp, #4]
  4bf5b8:	e59d0008 	ldr	r0, [sp, #8]
  4bf5bc:	e3500000 	cmp	r0, #0	; 0x0
  4bf5c0:	da000022 	ble	4bf650 <_ZN8SpawnMgr6UpdateEi+0x4e8>
  4bf5c4:	e3a01000 	mov	r1, #0	; 0x0
  4bf5c8:	e1a00005 	mov	r0, r5
  4bf5cc:	e1a02001 	mov	r2, r1
  4bf5d0:	eb001b30 	bl	4c6298 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb>
  4bf5d4:	e3500000 	cmp	r0, #0	; 0x0
  4bf5d8:	0a00001c 	beq	4bf650 <_ZN8SpawnMgr6UpdateEi+0x4e8>
  4bf5dc:	e59d1008 	ldr	r1, [sp, #8]
  4bf5e0:	e2866001 	add	r6, r6, #1	; 0x1
  4bf5e4:	e2411001 	sub	r1, r1, #1	; 0x1
  4bf5e8:	e58d1008 	str	r1, [sp, #8]
  4bf5ec:	e794200a 	ldr	r2, [r4, sl]
  4bf5f0:	e7943009 	ldr	r3, [r4, r9]
  4bf5f4:	e0631002 	rsb	r1, r3, r2
  4bf5f8:	e2877001 	add	r7, r7, #1	; 0x1
  4bf5fc:	e1570141 	cmp	r7, r1, asr #2
  4bf600:	2affff39 	bcs	4bf2ec <_ZN8SpawnMgr6UpdateEi+0x184>
  4bf604:	e7935107 	ldr	r5, [r3, r7, lsl #2]
  4bf608:	e5951088 	ldr	r1, [r5, #136]
  4bf60c:	e3510000 	cmp	r1, #0	; 0x0
  4bf610:	059d1048 	ldreq	r1, [sp, #72]
  4bf614:	0a000008 	beq	4bf63c <_ZN8SpawnMgr6UpdateEi+0x4d4>
  4bf618:	e3510002 	cmp	r1, #2	; 0x2
  4bf61c:	059d1050 	ldreq	r1, [sp, #80]
  4bf620:	0a000005 	beq	4bf63c <_ZN8SpawnMgr6UpdateEi+0x4d4>
  4bf624:	e3510001 	cmp	r1, #1	; 0x1
  4bf628:	059d104c 	ldreq	r1, [sp, #76]
  4bf62c:	0a000002 	beq	4bf63c <_ZN8SpawnMgr6UpdateEi+0x4d4>
  4bf630:	e3510005 	cmp	r1, #5	; 0x5
  4bf634:	13a01000 	movne	r1, #0	; 0x0
  4bf638:	059d1040 	ldreq	r1, [sp, #64]
  4bf63c:	e3580000 	cmp	r8, #0	; 0x0
  4bf640:	0affffc7 	beq	4bf564 <_ZN8SpawnMgr6UpdateEi+0x3fc>
  4bf644:	e59530cc 	ldr	r3, [r5, #204]
  4bf648:	e1530001 	cmp	r3, r1
  4bf64c:	2affffc7 	bcs	4bf570 <_ZN8SpawnMgr6UpdateEi+0x408>
  4bf650:	e794200a 	ldr	r2, [r4, sl]
  4bf654:	e7943009 	ldr	r3, [r4, r9]
  4bf658:	eaffffe5 	b	4bf5f4 <_ZN8SpawnMgr6UpdateEi+0x48c>
  4bf65c:	e1a00008 	mov	r0, r8
  4bf660:	ebfac614 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4bf664:	e3500000 	cmp	r0, #0	; 0x0
  4bf668:	0affff88 	beq	4bf490 <_ZN8SpawnMgr6UpdateEi+0x328>
  4bf66c:	e59f719c 	ldr	r7, [pc, #412]	; 4bf810 <_ZN8SpawnMgr6UpdateEi+0x6a8>
  4bf670:	e796a007 	ldr	sl, [r6, r7]
  4bf674:	e1a0000a 	mov	r0, sl
  4bf678:	eb044575 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  4bf67c:	e1a00008 	mov	r0, r8
  4bf680:	ebfac6ba 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4bf684:	e59f3188 	ldr	r3, [pc, #392]	; 4bf814 <_ZN8SpawnMgr6UpdateEi+0x6ac>
  4bf688:	e1a0000a 	mov	r0, sl
  4bf68c:	e7961003 	ldr	r1, [r6, r3]
  4bf690:	e59f3180 	ldr	r3, [pc, #384]	; 4bf818 <_ZN8SpawnMgr6UpdateEi+0x6b0>
  4bf694:	e7962003 	ldr	r2, [r6, r3]
  4bf698:	ebfac4e0 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4bf69c:	eaffff7c 	b	4bf494 <_ZN8SpawnMgr6UpdateEi+0x32c>
  4bf6a0:	e3510005 	cmp	r1, #5	; 0x5
  4bf6a4:	0a000012 	beq	4bf6f4 <_ZN8SpawnMgr6UpdateEi+0x58c>
  4bf6a8:	e3510001 	cmp	r1, #1	; 0x1
  4bf6ac:	0a00001f 	beq	4bf730 <_ZN8SpawnMgr6UpdateEi+0x5c8>
  4bf6b0:	e3510002 	cmp	r1, #2	; 0x2
  4bf6b4:	1affffe5 	bne	4bf650 <_ZN8SpawnMgr6UpdateEi+0x4e8>
  4bf6b8:	e59d000c 	ldr	r0, [sp, #12]
  4bf6bc:	e3500000 	cmp	r0, #0	; 0x0
  4bf6c0:	0affffe2 	beq	4bf650 <_ZN8SpawnMgr6UpdateEi+0x4e8>
  4bf6c4:	e1a00005 	mov	r0, r5
  4bf6c8:	e3a02000 	mov	r2, #0	; 0x0
  4bf6cc:	eb001af1 	bl	4c6298 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb>
  4bf6d0:	e3500000 	cmp	r0, #0	; 0x0
  4bf6d4:	0affffdd 	beq	4bf650 <_ZN8SpawnMgr6UpdateEi+0x4e8>
  4bf6d8:	e59d100c 	ldr	r1, [sp, #12]
  4bf6dc:	e2866001 	add	r6, r6, #1	; 0x1
  4bf6e0:	e794200a 	ldr	r2, [r4, sl]
  4bf6e4:	e2411001 	sub	r1, r1, #1	; 0x1
  4bf6e8:	e58d100c 	str	r1, [sp, #12]
  4bf6ec:	e7943009 	ldr	r3, [r4, r9]
  4bf6f0:	eaffffbf 	b	4bf5f4 <_ZN8SpawnMgr6UpdateEi+0x48c>
  4bf6f4:	e59d2004 	ldr	r2, [sp, #4]
  4bf6f8:	e3520000 	cmp	r2, #0	; 0x0
  4bf6fc:	0affffd3 	beq	4bf650 <_ZN8SpawnMgr6UpdateEi+0x4e8>
  4bf700:	e1a00005 	mov	r0, r5
  4bf704:	e3a02001 	mov	r2, #1	; 0x1
  4bf708:	eb001ae2 	bl	4c6298 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb>
  4bf70c:	e3500000 	cmp	r0, #0	; 0x0
  4bf710:	0affffce 	beq	4bf650 <_ZN8SpawnMgr6UpdateEi+0x4e8>
  4bf714:	e59d3004 	ldr	r3, [sp, #4]
  4bf718:	e2866001 	add	r6, r6, #1	; 0x1
  4bf71c:	e2433001 	sub	r3, r3, #1	; 0x1
  4bf720:	e58d3004 	str	r3, [sp, #4]
  4bf724:	e794200a 	ldr	r2, [r4, sl]
  4bf728:	e7943009 	ldr	r3, [r4, r9]
  4bf72c:	eaffffb0 	b	4bf5f4 <_ZN8SpawnMgr6UpdateEi+0x48c>
  4bf730:	e30e011c 	movw	r0, #57628	; 0xe11c
  4bf734:	e7943000 	ldr	r3, [r4, r0]
  4bf738:	e35300f9 	cmp	r3, #249	; 0xf9
  4bf73c:	daffffc3 	ble	4bf650 <_ZN8SpawnMgr6UpdateEi+0x4e8>
  4bf740:	e59d2010 	ldr	r2, [sp, #16]
  4bf744:	e3520000 	cmp	r2, #0	; 0x0
  4bf748:	0a00000e 	beq	4bf788 <_ZN8SpawnMgr6UpdateEi+0x620>
  4bf74c:	e1a00005 	mov	r0, r5
  4bf750:	e1a02001 	mov	r2, r1
  4bf754:	eb001acf 	bl	4c6298 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb>
  4bf758:	e3500000 	cmp	r0, #0	; 0x0
  4bf75c:	0a000009 	beq	4bf788 <_ZN8SpawnMgr6UpdateEi+0x620>
  4bf760:	e59d3008 	ldr	r3, [sp, #8]
  4bf764:	e30e111c 	movw	r1, #57628	; 0xe11c
  4bf768:	e59d0010 	ldr	r0, [sp, #16]
  4bf76c:	e2866002 	add	r6, r6, #2	; 0x2
  4bf770:	e2433001 	sub	r3, r3, #1	; 0x1
  4bf774:	e3a02000 	mov	r2, #0	; 0x0
  4bf778:	e58d3008 	str	r3, [sp, #8]
  4bf77c:	e2400001 	sub	r0, r0, #1	; 0x1
  4bf780:	e58d0010 	str	r0, [sp, #16]
  4bf784:	e7842001 	str	r2, [r4, r1]
  4bf788:	e59d3014 	ldr	r3, [sp, #20]
  4bf78c:	e3530000 	cmp	r3, #0	; 0x0
  4bf790:	0affffae 	beq	4bf650 <_ZN8SpawnMgr6UpdateEi+0x4e8>
  4bf794:	e1a00005 	mov	r0, r5
  4bf798:	e3a01001 	mov	r1, #1	; 0x1
  4bf79c:	e3a02000 	mov	r2, #0	; 0x0
  4bf7a0:	eb001abc 	bl	4c6298 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb>
  4bf7a4:	e3500000 	cmp	r0, #0	; 0x0
  4bf7a8:	0affffa8 	beq	4bf650 <_ZN8SpawnMgr6UpdateEi+0x4e8>
  4bf7ac:	e59d0008 	ldr	r0, [sp, #8]
  4bf7b0:	e30e211c 	movw	r2, #57628	; 0xe11c
  4bf7b4:	e59d1014 	ldr	r1, [sp, #20]
  4bf7b8:	e3a03000 	mov	r3, #0	; 0x0
  4bf7bc:	e2400001 	sub	r0, r0, #1	; 0x1
  4bf7c0:	e2866002 	add	r6, r6, #2	; 0x2
  4bf7c4:	e58d0008 	str	r0, [sp, #8]
  4bf7c8:	e2411001 	sub	r1, r1, #1	; 0x1
  4bf7cc:	e58d1014 	str	r1, [sp, #20]
  4bf7d0:	e7843002 	str	r3, [r4, r2]
  4bf7d4:	e794200a 	ldr	r2, [r4, sl]
  4bf7d8:	e7943009 	ldr	r3, [r4, r9]
  4bf7dc:	eaffff84 	b	4bf5f4 <_ZN8SpawnMgr6UpdateEi+0x48c>
  4bf7e0:	009c6328 	.word	0x009c6328
  4bf7e4:	0000475c 	.word	0x0000475c
  4bf7e8:	00002758 	.word	0x00002758
  4bf7ec:	00003038 	.word	0x00003038
  4bf7f0:	00003ec8 	.word	0x00003ec8
  4bf7f4:	00003e00 	.word	0x00003e00
  4bf7f8:	00002a90 	.word	0x00002a90
  4bf7fc:	000019f8 	.word	0x000019f8
  4bf800:	00002a38 	.word	0x00002a38
  4bf804:	00003748 	.word	0x00003748
  4bf808:	00885d20 	.word	0x00885d20
  4bf80c:	00002a20 	.word	0x00002a20
  4bf810:	000037d8 	.word	0x000037d8
  4bf814:	00003878 	.word	0x00003878
  4bf818:	00001838 	.word	0x00001838
