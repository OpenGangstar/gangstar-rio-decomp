/* _ZN11SideMission6updateEi
 * SideMission::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31371
 * Address: 0x0047c310  Size: 0x504
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31371
 * Status: analysis listing
 */

0047c310 <_ZN11SideMission6updateEi>:
  47c310:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47c314:	ed2d8b02 	vstmdb	sp!, {d8}
  47c318:	e59f54c8 	ldr	r5, [pc, #1224]	; 47c7e8 <_ZN11SideMission6updateEi+0x4d8>
  47c31c:	e59f64c8 	ldr	r6, [pc, #1224]	; 47c7ec <_ZN11SideMission6updateEi+0x4dc>
  47c320:	e24dd084 	sub	sp, sp, #132	; 0x84
  47c324:	e59f24c4 	ldr	r2, [pc, #1220]	; 47c7f0 <_ZN11SideMission6updateEi+0x4e0>
  47c328:	e08f5005 	add	r5, pc, r5
  47c32c:	e1a04000 	mov	r4, r0
  47c330:	e1a07001 	mov	r7, r1
  47c334:	e7953006 	ldr	r3, [r5, r6]
  47c338:	e7952002 	ldr	r2, [r5, r2]
  47c33c:	e5933000 	ldr	r3, [r3]
  47c340:	e5928000 	ldr	r8, [r2]
  47c344:	e58d307c 	str	r3, [sp, #124]
  47c348:	e1a00008 	mov	r0, r8
  47c34c:	e5983000 	ldr	r3, [r8]
  47c350:	e1a0e00f 	mov	lr, pc
  47c354:	e593f140 	ldr	pc, [r3, #320]
  47c358:	e5943018 	ldr	r3, [r4, #24]
  47c35c:	e3530000 	cmp	r3, #0	; 0x0
  47c360:	e1a0a000 	mov	sl, r0
  47c364:	0a000002 	beq	47c374 <_ZN11SideMission6updateEi+0x64>
  47c368:	e5d4301c 	ldrb	r3, [r4, #28]
  47c36c:	e3530000 	cmp	r3, #0	; 0x0
  47c370:	1a000022 	bne	47c400 <_ZN11SideMission6updateEi+0xf0>
  47c374:	e35a0000 	cmp	sl, #0	; 0x0
  47c378:	0a000018 	beq	47c3e0 <_ZN11SideMission6updateEi+0xd0>
  47c37c:	e59a3000 	ldr	r3, [sl]
  47c380:	e1a0100a 	mov	r1, sl
  47c384:	e28d002c 	add	r0, sp, #44	; 0x2c
  47c388:	e1a0e00f 	mov	lr, pc
  47c38c:	e593f06c 	ldr	pc, [r3, #108]
  47c390:	e5943004 	ldr	r3, [r4, #4]
  47c394:	e2433001 	sub	r3, r3, #1	; 0x1
  47c398:	e3530005 	cmp	r3, #5	; 0x5
  47c39c:	908ff103 	addls	pc, pc, r3, lsl #2
  47c3a0:	ea00000e 	b	47c3e0 <_ZN11SideMission6updateEi+0xd0>
  47c3a4:	ea000078 	b	47c58c <_ZN11SideMission6updateEi+0x27c>
  47c3a8:	ea0000b3 	b	47c67c <_ZN11SideMission6updateEi+0x36c>
  47c3ac:	ea0000c4 	b	47c6c4 <_ZN11SideMission6updateEi+0x3b4>
  47c3b0:	ea0000e4 	b	47c748 <_ZN11SideMission6updateEi+0x438>
  47c3b4:	ea0000f6 	b	47c794 <_ZN11SideMission6updateEi+0x484>
  47c3b8:	ea000037 	b	47c49c <_ZN11SideMission6updateEi+0x18c>
  47c3bc:	ebfc39cd 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47c3c0:	e5941024 	ldr	r1, [r4, #36]
  47c3c4:	e3002bb8 	movw	r2, #3000	; 0xbb8
  47c3c8:	ebfea20f 	bl	424c0c <_ZN11CHudManager13setBigMessageEPKci>
  47c3cc:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  47c3d0:	e3a02000 	mov	r2, #0	; 0x0
  47c3d4:	e34f3fff 	movt	r3, #65535	; 0xffff
  47c3d8:	e5842004 	str	r2, [r4, #4]
  47c3dc:	e584300c 	str	r3, [r4, #12]
  47c3e0:	e7953006 	ldr	r3, [r5, r6]
  47c3e4:	e59d207c 	ldr	r2, [sp, #124]
  47c3e8:	e5933000 	ldr	r3, [r3]
  47c3ec:	e1520003 	cmp	r2, r3
  47c3f0:	1a0000f9 	bne	47c7dc <_ZN11SideMission6updateEi+0x4cc>
  47c3f4:	e28dd084 	add	sp, sp, #132	; 0x84
  47c3f8:	ecbd8b02 	vldmia	sp!, {d8}
  47c3fc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47c400:	e28d0050 	add	r0, sp, #80	; 0x50
  47c404:	e1a01008 	mov	r1, r8
  47c408:	e5983000 	ldr	r3, [r8]
  47c40c:	e1a0e00f 	mov	lr, pc
  47c410:	e593f06c 	ldr	pc, [r3, #108]
  47c414:	e5943018 	ldr	r3, [r4, #24]
  47c418:	e28d0044 	add	r0, sp, #68	; 0x44
  47c41c:	e1a01003 	mov	r1, r3
  47c420:	e5933000 	ldr	r3, [r3]
  47c424:	e1a0e00f 	mov	lr, pc
  47c428:	e593f06c 	ldr	pc, [r3, #108]
  47c42c:	ed9d7a15 	flds	s14, [sp, #84]
  47c430:	eddd7a12 	flds	s15, [sp, #72]
  47c434:	ee777a67 	fsubs	s15, s14, s15
  47c438:	eddd6a14 	flds	s13, [sp, #80]
  47c43c:	ed9d7a11 	flds	s14, [sp, #68]
  47c440:	ee677aa7 	fmuls	s15, s15, s15
  47c444:	ee367ac7 	fsubs	s14, s13, s14
  47c448:	eddd6a16 	flds	s13, [sp, #88]
  47c44c:	ee477a07 	fmacs	s15, s14, s14
  47c450:	ed9d7a13 	flds	s14, [sp, #76]
  47c454:	ee367ac7 	fsubs	s14, s13, s14
  47c458:	ee477a07 	fmacs	s15, s14, s14
  47c45c:	ed9f7adf 	flds	s14, [pc, #892]
  47c460:	eef17ae7 	fsqrts	s15, s15
  47c464:	eef47ac7 	fcmpes	s15, s14
  47c468:	eef1fa10 	fmstat
  47c46c:	5affffc0 	bpl	47c374 <_ZN11SideMission6updateEi+0x64>
  47c470:	e28d9038 	add	r9, sp, #56	; 0x38
  47c474:	e594b018 	ldr	fp, [r4, #24]
  47c478:	e1a01008 	mov	r1, r8
  47c47c:	e1a00009 	mov	r0, r9
  47c480:	e5983000 	ldr	r3, [r8]
  47c484:	e1a0e00f 	mov	lr, pc
  47c488:	e593f06c 	ldr	pc, [r3, #108]
  47c48c:	e1a0000b 	mov	r0, fp
  47c490:	e1a01009 	mov	r1, r9
  47c494:	eb03d0ba 	bl	570784 <_ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE>
  47c498:	eaffffb5 	b	47c374 <_ZN11SideMission6updateEi+0x64>
  47c49c:	e59f3350 	ldr	r3, [pc, #848]	; 47c7f4 <_ZN11SideMission6updateEi+0x4e4>
  47c4a0:	e7953003 	ldr	r3, [r5, r3]
  47c4a4:	e5933000 	ldr	r3, [r3]
  47c4a8:	e1540003 	cmp	r4, r3
  47c4ac:	0a0000bb 	beq	47c7a0 <_ZN11SideMission6updateEi+0x490>
  47c4b0:	e59f3340 	ldr	r3, [pc, #832]	; 47c7f8 <_ZN11SideMission6updateEi+0x4e8>
  47c4b4:	e7953003 	ldr	r3, [r5, r3]
  47c4b8:	e5933000 	ldr	r3, [r3]
  47c4bc:	e1540003 	cmp	r4, r3
  47c4c0:	0a0000bb 	beq	47c7b4 <_ZN11SideMission6updateEi+0x4a4>
  47c4c4:	e59f3330 	ldr	r3, [pc, #816]	; 47c7fc <_ZN11SideMission6updateEi+0x4ec>
  47c4c8:	e7953003 	ldr	r3, [r5, r3]
  47c4cc:	e5933000 	ldr	r3, [r3]
  47c4d0:	e1540003 	cmp	r4, r3
  47c4d4:	0a0000bb 	beq	47c7c8 <_ZN11SideMission6updateEi+0x4b8>
  47c4d8:	e5943008 	ldr	r3, [r4, #8]
  47c4dc:	e2833001 	add	r3, r3, #1	; 0x1
  47c4e0:	e5843008 	str	r3, [r4, #8]
  47c4e4:	e353000a 	cmp	r3, #10	; 0xa
  47c4e8:	daffffb3 	ble	47c3bc <_ZN11SideMission6updateEi+0xac>
  47c4ec:	e5943000 	ldr	r3, [r4]
  47c4f0:	e1a00004 	mov	r0, r4
  47c4f4:	ed948a04 	flds	s16, [r4, #16]
  47c4f8:	e1a0e00f 	mov	lr, pc
  47c4fc:	e593f014 	ldr	pc, [r3, #20]
  47c500:	ee070a10 	fmsr	s14, r0
  47c504:	eef87ac7 	fsitos	s15, s14
  47c508:	ee388a27 	fadds	s16, s16, s15
  47c50c:	ed848a04 	fsts	s16, [r4, #16]
  47c510:	ebfc3978 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47c514:	e3002bb8 	movw	r2, #3000	; 0xbb8
  47c518:	e30310d4 	movw	r1, #12500	; 0x30d4
  47c51c:	ebfea178 	bl	424b04 <_ZN11CHudManager13setBigMessageEii>
  47c520:	ebfc3974 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47c524:	e5943000 	ldr	r3, [r4]
  47c528:	e1a07000 	mov	r7, r0
  47c52c:	e1a00004 	mov	r0, r4
  47c530:	e1a0e00f 	mov	lr, pc
  47c534:	e593f020 	ldr	pc, [r3, #32]
  47c538:	e3002bb8 	movw	r2, #3000	; 0xbb8
  47c53c:	e1a01000 	mov	r1, r0
  47c540:	e1a00007 	mov	r0, r7
  47c544:	ebfea1f2 	bl	424d14 <_ZN11CHudManager10setMessageEii>
  47c548:	e3a03001 	mov	r3, #1	; 0x1
  47c54c:	e5843014 	str	r3, [r4, #20]
  47c550:	ebfc51b2 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  47c554:	eb036ab2 	bl	557024 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  47c558:	ebfc512b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47c55c:	e5903004 	ldr	r3, [r0, #4]
  47c560:	e3530000 	cmp	r3, #0	; 0x0
  47c564:	0affff98 	beq	47c3cc <_ZN11SideMission6updateEi+0xbc>
  47c568:	ebfc5127 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47c56c:	e3a0c000 	mov	ip, #0	; 0x0
  47c570:	e1a0100c 	mov	r1, ip
  47c574:	e1a0200c 	mov	r2, ip
  47c578:	e1a0300c 	mov	r3, ip
  47c57c:	e5900004 	ldr	r0, [r0, #4]
  47c580:	e58dc000 	str	ip, [sp]
  47c584:	eb050391 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47c588:	eaffff8f 	b	47c3cc <_ZN11SideMission6updateEi+0xbc>
  47c58c:	e59f126c 	ldr	r1, [pc, #620]	; 47c800 <_ZN11SideMission6updateEi+0x4f0>
  47c590:	e3072ae8 	movw	r2, #31464	; 0x7ae8
  47c594:	e3402001 	movt	r2, #1	; 0x1
  47c598:	e5943000 	ldr	r3, [r4]
  47c59c:	e1a00004 	mov	r0, r4
  47c5a0:	e28d705c 	add	r7, sp, #92	; 0x5c
  47c5a4:	e7951001 	ldr	r1, [r5, r1]
  47c5a8:	e5911000 	ldr	r1, [r1]
  47c5ac:	e7918002 	ldr	r8, [r1, r2]
  47c5b0:	e1a0e00f 	mov	lr, pc
  47c5b4:	e593f018 	ldr	pc, [r3, #24]
  47c5b8:	e1a01000 	mov	r1, r0
  47c5bc:	e1a00008 	mov	r0, r8
  47c5c0:	eb029fe0 	bl	524548 <_ZNK13StringManager9getStringEi>
  47c5c4:	e59f1238 	ldr	r1, [pc, #568]	; 47c804 <_ZN11SideMission6updateEi+0x4f4>
  47c5c8:	e5943008 	ldr	r3, [r4, #8]
  47c5cc:	e3a0c00a 	mov	ip, #10	; 0xa
  47c5d0:	e08f1001 	add	r1, pc, r1
  47c5d4:	e58dc000 	str	ip, [sp]
  47c5d8:	e1a02000 	mov	r2, r0
  47c5dc:	e1a00007 	mov	r0, r7
  47c5e0:	ebfbd309 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  47c5e4:	e1a01007 	mov	r1, r7
  47c5e8:	e2840024 	add	r0, r4, #36	; 0x24
  47c5ec:	ebfde6a1 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  47c5f0:	ebfc3940 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47c5f4:	e5943000 	ldr	r3, [r4]
  47c5f8:	e1a07000 	mov	r7, r0
  47c5fc:	e1a00004 	mov	r0, r4
  47c600:	e1a0e00f 	mov	lr, pc
  47c604:	e593f024 	ldr	pc, [r3, #36]
  47c608:	e3a02efa 	mov	r2, #4000	; 0xfa0
  47c60c:	e1a01000 	mov	r1, r0
  47c610:	e1a00007 	mov	r0, r7
  47c614:	ebfea0f8 	bl	4249fc <_ZN11CHudManager19setMissionObjectiveEii>
  47c618:	edd47a04 	flds	s15, [r4, #16]
  47c61c:	eef57ac0 	fcmpezs	s15
  47c620:	e594c000 	ldr	ip, [r4]
  47c624:	e5942008 	ldr	r2, [r4, #8]
  47c628:	e284e010 	add	lr, r4, #16	; 0x10
  47c62c:	e1a00004 	mov	r0, r4
  47c630:	e28d1020 	add	r1, sp, #32	; 0x20
  47c634:	eef1fa10 	fmstat
  47c638:	cddf7a69 	fldsgt	s15, [pc, #420]
  47c63c:	d3a03000 	movle	r3, #0	; 0x0
  47c640:	cdc47a04 	fstsgt	s15, [r4, #16]
  47c644:	d584300c 	strle	r3, [r4, #12]
  47c648:	e284300c 	add	r3, r4, #12	; 0xc
  47c64c:	e59cc000 	ldr	ip, [ip]
  47c650:	eddd7a0b 	flds	s15, [sp, #44]
  47c654:	e58de000 	str	lr, [sp]
  47c658:	edcd7a08 	fsts	s15, [sp, #32]
  47c65c:	eddd7a0c 	flds	s15, [sp, #48]
  47c660:	edcd7a09 	fsts	s15, [sp, #36]
  47c664:	eddd7a0d 	flds	s15, [sp, #52]
  47c668:	edcd7a0a 	fsts	s15, [sp, #40]
  47c66c:	e12fff3c 	blx	ip
  47c670:	e3a03002 	mov	r3, #2	; 0x2
  47c674:	e5843004 	str	r3, [r4, #4]
  47c678:	eaffff58 	b	47c3e0 <_ZN11SideMission6updateEi+0xd0>
  47c67c:	e1a02004 	mov	r2, r4
  47c680:	e2843010 	add	r3, r4, #16	; 0x10
  47c684:	eddd7a0b 	flds	s15, [sp, #44]
  47c688:	e1a00004 	mov	r0, r4
  47c68c:	e492c00c 	ldr	ip, [r2], #12
  47c690:	e28d1014 	add	r1, sp, #20	; 0x14
  47c694:	e59cc004 	ldr	ip, [ip, #4]
  47c698:	edcd7a05 	fsts	s15, [sp, #20]
  47c69c:	e58d7000 	str	r7, [sp]
  47c6a0:	eddd7a0c 	flds	s15, [sp, #48]
  47c6a4:	edcd7a06 	fsts	s15, [sp, #24]
  47c6a8:	eddd7a0d 	flds	s15, [sp, #52]
  47c6ac:	edcd7a07 	fsts	s15, [sp, #28]
  47c6b0:	e12fff3c 	blx	ip
  47c6b4:	e3500000 	cmp	r0, #0	; 0x0
  47c6b8:	13a03003 	movne	r3, #3	; 0x3
  47c6bc:	15843004 	strne	r3, [r4, #4]
  47c6c0:	eaffff46 	b	47c3e0 <_ZN11SideMission6updateEi+0xd0>
  47c6c4:	ebfc390b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47c6c8:	e5943000 	ldr	r3, [r4]
  47c6cc:	e1a07000 	mov	r7, r0
  47c6d0:	e1a00004 	mov	r0, r4
  47c6d4:	e1a0e00f 	mov	lr, pc
  47c6d8:	e593f028 	ldr	pc, [r3, #40]
  47c6dc:	e3a02efa 	mov	r2, #4000	; 0xfa0
  47c6e0:	e1a01000 	mov	r1, r0
  47c6e4:	e1a00007 	mov	r0, r7
  47c6e8:	ebfea0c3 	bl	4249fc <_ZN11CHudManager19setMissionObjectiveEii>
  47c6ec:	ebfc514b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  47c6f0:	e59f1110 	ldr	r1, [pc, #272]	; 47c808 <_ZN11SideMission6updateEi+0x4f8>
  47c6f4:	e3a02000 	mov	r2, #0	; 0x0
  47c6f8:	e08f1001 	add	r1, pc, r1
  47c6fc:	eb03680c 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  47c700:	e1a07000 	mov	r7, r0
  47c704:	eb001be0 	bl	48368c <_ZN6Script3runEv>
  47c708:	e1a00007 	mov	r0, r7
  47c70c:	e3a01000 	mov	r1, #0	; 0x0
  47c710:	eb001ac7 	bl	483234 <_ZN6Script6updateEi>
  47c714:	ebfc5141 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  47c718:	e59f10ec 	ldr	r1, [pc, #236]	; 47c80c <_ZN11SideMission6updateEi+0x4fc>
  47c71c:	e3a02000 	mov	r2, #0	; 0x0
  47c720:	e08f1001 	add	r1, pc, r1
  47c724:	eb036802 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  47c728:	e1a07000 	mov	r7, r0
  47c72c:	eb001bd6 	bl	48368c <_ZN6Script3runEv>
  47c730:	e1a00007 	mov	r0, r7
  47c734:	e3a01000 	mov	r1, #0	; 0x0
  47c738:	eb001abd 	bl	483234 <_ZN6Script6updateEi>
  47c73c:	e3a03004 	mov	r3, #4	; 0x4
  47c740:	e5843004 	str	r3, [r4, #4]
  47c744:	eaffff25 	b	47c3e0 <_ZN11SideMission6updateEi+0xd0>
  47c748:	e1a00004 	mov	r0, r4
  47c74c:	e1a01007 	mov	r1, r7
  47c750:	eb00003f 	bl	47c854 <_ZN11SideMission11updateTimerEi>
  47c754:	e5943000 	ldr	r3, [r4]
  47c758:	eddd7a0b 	flds	s15, [sp, #44]
  47c75c:	e1a02007 	mov	r2, r7
  47c760:	e1a00004 	mov	r0, r4
  47c764:	e28d1008 	add	r1, sp, #8	; 0x8
  47c768:	e5933008 	ldr	r3, [r3, #8]
  47c76c:	edcd7a02 	fsts	s15, [sp, #8]
  47c770:	eddd7a0c 	flds	s15, [sp, #48]
  47c774:	edcd7a03 	fsts	s15, [sp, #12]
  47c778:	eddd7a0d 	flds	s15, [sp, #52]
  47c77c:	edcd7a04 	fsts	s15, [sp, #16]
  47c780:	e12fff33 	blx	r3
  47c784:	e3500000 	cmp	r0, #0	; 0x0
  47c788:	13a03005 	movne	r3, #5	; 0x5
  47c78c:	15843004 	strne	r3, [r4, #4]
  47c790:	eaffff12 	b	47c3e0 <_ZN11SideMission6updateEi+0xd0>
  47c794:	e3a03006 	mov	r3, #6	; 0x6
  47c798:	e5843004 	str	r3, [r4, #4]
  47c79c:	eaffff0f 	b	47c3e0 <_ZN11SideMission6updateEi+0xd0>
  47c7a0:	e59f3068 	ldr	r3, [pc, #104]	; 47c810 <_ZN11SideMission6updateEi+0x500>
  47c7a4:	e5941008 	ldr	r1, [r4, #8]
  47c7a8:	e7950003 	ldr	r0, [r5, r3]
  47c7ac:	ebff8f4e 	bl	4604ec <_ZN18AchievementManager21recordTaxiSideMissionEi>
  47c7b0:	eaffff48 	b	47c4d8 <_ZN11SideMission6updateEi+0x1c8>
  47c7b4:	e59f3054 	ldr	r3, [pc, #84]	; 47c810 <_ZN11SideMission6updateEi+0x500>
  47c7b8:	e5941008 	ldr	r1, [r4, #8]
  47c7bc:	e7950003 	ldr	r0, [r5, r3]
  47c7c0:	ebff8f4f 	bl	460504 <_ZN18AchievementManager25recordDeliverySideMissionEi>
  47c7c4:	eaffff43 	b	47c4d8 <_ZN11SideMission6updateEi+0x1c8>
  47c7c8:	e59f3040 	ldr	r3, [pc, #64]	; 47c810 <_ZN11SideMission6updateEi+0x500>
  47c7cc:	e5941008 	ldr	r1, [r4, #8]
  47c7d0:	e7950003 	ldr	r0, [r5, r3]
  47c7d4:	ebff8f47 	bl	4604f8 <_ZN18AchievementManager26recordAmbulanceSideMissionEi>
  47c7d8:	eaffff3e 	b	47c4d8 <_ZN11SideMission6updateEi+0x1c8>
  47c7dc:	ebfbd092 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  47c7e0:	459c4000 	.word	0x459c4000
  47c7e4:	00000000 	.word	0x00000000
  47c7e8:	00a0917c 	.word	0x00a0917c
  47c7ec:	00004038 	.word	0x00004038
  47c7f0:	00003748 	.word	0x00003748
  47c7f4:	000007a4 	.word	0x000007a4
  47c7f8:	00003274 	.word	0x00003274
  47c7fc:	00003be8 	.word	0x00003be8
  47c800:	000047e0 	.word	0x000047e0
  47c804:	008bc258 	.word	0x008bc258
  47c808:	008adff8 	.word	0x008adff8
  47c80c:	008adfe0 	.word	0x008adfe0
  47c810:	00001670 	.word	0x00001670
