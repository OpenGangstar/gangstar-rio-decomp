/* _ZN19CarRentalShopLayoutC2Ev
 * CarRentalShopLayout::CarRentalShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28869
 * Address: 0x005c13d0  Size: 0x264
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28869
 * Status: analysis listing
 */

005c13d0 <_ZN19CarRentalShopLayoutC2Ev>:
  5c13d0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5c13d4:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5c13d8:	e24dd028 	sub	sp, sp, #40	; 0x28
  5c13dc:	eddf8a8e 	flds	s17, [pc, #568]
  5c13e0:	e1a05000 	mov	r5, r0
  5c13e4:	ebf73d88 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c13e8:	eb001168 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c13ec:	e59f4230 	ldr	r4, [pc, #560]	; 5c1624 <_ZN19CarRentalShopLayoutC2Ev+0x254>
  5c13f0:	e59f3230 	ldr	r3, [pc, #560]	; 5c1628 <_ZN19CarRentalShopLayoutC2Ev+0x258>
  5c13f4:	e3a06000 	mov	r6, #0	; 0x0
  5c13f8:	e08f4004 	add	r4, pc, r4
  5c13fc:	e5c56008 	strb	r6, [r5, #8]
  5c1400:	eeb39a04 	fconsts	s18, #52
  5c1404:	e7943003 	ldr	r3, [r4, r3]
  5c1408:	e2833008 	add	r3, r3, #8	; 0x8
  5c140c:	e5853000 	str	r3, [r5]
  5c1410:	e5850004 	str	r0, [r5, #4]
  5c1414:	ebf73e01 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5c1418:	e59f120c 	ldr	r1, [pc, #524]	; 5c162c <_ZN19CarRentalShopLayoutC2Ev+0x25c>
  5c141c:	e1a02006 	mov	r2, r6
  5c1420:	e08f1001 	add	r1, pc, r1
  5c1424:	ebfe54c2 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5c1428:	e1a07000 	mov	r7, r0
  5c142c:	ebfb0896 	bl	48368c <_ZN6Script3runEv>
  5c1430:	e1a01006 	mov	r1, r6
  5c1434:	e1a00007 	mov	r0, r7
  5c1438:	ebfb077d 	bl	483234 <_ZN6Script6updateEi>
  5c143c:	ebfd0058 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c1440:	ebfd0adc 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5c1444:	e59f21e4 	ldr	r2, [pc, #484]	; 5c1630 <_ZN19CarRentalShopLayoutC2Ev+0x260>
  5c1448:	e7944002 	ldr	r4, [r4, r2]
  5c144c:	e5948000 	ldr	r8, [r4]
  5c1450:	e5982000 	ldr	r2, [r8]
  5c1454:	e5927154 	ldr	r7, [r2, #340]
  5c1458:	e5903000 	ldr	r3, [r0]
  5c145c:	e1a06000 	mov	r6, r0
  5c1460:	e1a0e00f 	mov	lr, pc
  5c1464:	e593f150 	ldr	pc, [r3, #336]
  5c1468:	e1a01000 	mov	r1, r0
  5c146c:	e1a00008 	mov	r0, r8
  5c1470:	e12fff37 	blx	r7
  5c1474:	e5948000 	ldr	r8, [r4]
  5c1478:	e5963000 	ldr	r3, [r6]
  5c147c:	e1a00006 	mov	r0, r6
  5c1480:	e5982000 	ldr	r2, [r8]
  5c1484:	e5927134 	ldr	r7, [r2, #308]
  5c1488:	e1a0e00f 	mov	lr, pc
  5c148c:	e593f120 	ldr	pc, [r3, #288]
  5c1490:	e1a01000 	mov	r1, r0
  5c1494:	e1a00008 	mov	r0, r8
  5c1498:	e12fff37 	blx	r7
  5c149c:	e5948000 	ldr	r8, [r4]
  5c14a0:	e5963000 	ldr	r3, [r6]
  5c14a4:	e1a00006 	mov	r0, r6
  5c14a8:	e5982000 	ldr	r2, [r8]
  5c14ac:	e592712c 	ldr	r7, [r2, #300]
  5c14b0:	e1a0e00f 	mov	lr, pc
  5c14b4:	e593f118 	ldr	pc, [r3, #280]
  5c14b8:	e1a01000 	mov	r1, r0
  5c14bc:	e1a00008 	mov	r0, r8
  5c14c0:	e12fff37 	blx	r7
  5c14c4:	e5948000 	ldr	r8, [r4]
  5c14c8:	e5963000 	ldr	r3, [r6]
  5c14cc:	e1a00006 	mov	r0, r6
  5c14d0:	e5982000 	ldr	r2, [r8]
  5c14d4:	e5927128 	ldr	r7, [r2, #296]
  5c14d8:	e1a0e00f 	mov	lr, pc
  5c14dc:	e593f114 	ldr	pc, [r3, #276]
  5c14e0:	e1a01000 	mov	r1, r0
  5c14e4:	e1a00008 	mov	r0, r8
  5c14e8:	e12fff37 	blx	r7
  5c14ec:	e5948000 	ldr	r8, [r4]
  5c14f0:	e5963000 	ldr	r3, [r6]
  5c14f4:	e1a00006 	mov	r0, r6
  5c14f8:	e5982000 	ldr	r2, [r8]
  5c14fc:	e5927130 	ldr	r7, [r2, #304]
  5c1500:	e1a0e00f 	mov	lr, pc
  5c1504:	e593f11c 	ldr	pc, [r3, #284]
  5c1508:	e1a01000 	mov	r1, r0
  5c150c:	e1a00008 	mov	r0, r8
  5c1510:	e12fff37 	blx	r7
  5c1514:	eef77a00 	fconsts	s15, #112
  5c1518:	e5943000 	ldr	r3, [r4]
  5c151c:	e28d101c 	add	r1, sp, #28	; 0x1c
  5c1520:	e1a00003 	mov	r0, r3
  5c1524:	e5933000 	ldr	r3, [r3]
  5c1528:	e593310c 	ldr	r3, [r3, #268]
  5c152c:	edcd8a07 	fsts	s17, [sp, #28]
  5c1530:	edcd8a08 	fsts	s17, [sp, #32]
  5c1534:	edcd7a09 	fsts	s15, [sp, #36]
  5c1538:	e12fff33 	blx	r3
  5c153c:	e5963000 	ldr	r3, [r6]
  5c1540:	e1a00006 	mov	r0, r6
  5c1544:	e5947000 	ldr	r7, [r4]
  5c1548:	e1a0e00f 	mov	lr, pc
  5c154c:	e593f050 	ldr	pc, [r3, #80]
  5c1550:	e1a01000 	mov	r1, r0
  5c1554:	e1a00007 	mov	r0, r7
  5c1558:	eb035949 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  5c155c:	e5963000 	ldr	r3, [r6]
  5c1560:	e1a00006 	mov	r0, r6
  5c1564:	e1a0e00f 	mov	lr, pc
  5c1568:	e593f11c 	ldr	pc, [r3, #284]
  5c156c:	eeb77a08 	fconsts	s14, #120
  5c1570:	e5947000 	ldr	r7, [r4]
  5c1574:	e5973000 	ldr	r3, [r7]
  5c1578:	e59360a8 	ldr	r6, [r3, #168]
  5c157c:	ee070a90 	fmsr	s15, r0
  5c1580:	ee377ac7 	fsubs	s14, s15, s14
  5c1584:	eddf7a25 	flds	s15, [pc, #148]
  5c1588:	ee278a27 	fmuls	s16, s14, s15
  5c158c:	ebfd0004 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c1590:	e28d1010 	add	r1, sp, #16	; 0x10
  5c1594:	ee786a09 	fadds	s13, s16, s18
  5c1598:	ed906a15 	flds	s12, [r0, #84]
  5c159c:	edd07a16 	flds	s15, [r0, #88]
  5c15a0:	ed907a14 	flds	s14, [r0, #80]
  5c15a4:	ee388a06 	fadds	s16, s16, s12
  5c15a8:	e1a00007 	mov	r0, r7
  5c15ac:	ee367a87 	fadds	s14, s13, s14
  5c15b0:	ed8d8a05 	fsts	s16, [sp, #20]
  5c15b4:	ee777aa8 	fadds	s15, s15, s17
  5c15b8:	ed8d7a04 	fsts	s14, [sp, #16]
  5c15bc:	edcd7a06 	fsts	s15, [sp, #24]
  5c15c0:	e12fff36 	blx	r6
  5c15c4:	e5947000 	ldr	r7, [r4]
  5c15c8:	e5973000 	ldr	r3, [r7]
  5c15cc:	e5936100 	ldr	r6, [r3, #256]
  5c15d0:	ebfcfff3 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c15d4:	e28d1004 	add	r1, sp, #4	; 0x4
  5c15d8:	edd07a21 	flds	s15, [r0, #132]
  5c15dc:	edd06a22 	flds	s13, [r0, #136]
  5c15e0:	ed907a23 	flds	s14, [r0, #140]
  5c15e4:	ee369a89 	fadds	s18, s13, s18
  5c15e8:	e1a00007 	mov	r0, r7
  5c15ec:	ee377a28 	fadds	s14, s14, s17
  5c15f0:	ed8d9a02 	fsts	s18, [sp, #8]
  5c15f4:	ee778aa8 	fadds	s17, s15, s17
  5c15f8:	ed8d7a03 	fsts	s14, [sp, #12]
  5c15fc:	edcd8a01 	fsts	s17, [sp, #4]
  5c1600:	e12fff36 	blx	r6
  5c1604:	e5940000 	ldr	r0, [r4]
  5c1608:	eb02ffd0 	bl	681550 <_ZN6glitch5scene16CCameraSceneNode19recalculateMatricesEv>
  5c160c:	e1a00005 	mov	r0, r5
  5c1610:	e28dd028 	add	sp, sp, #40	; 0x28
  5c1614:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5c1618:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5c161c:	00000000 	.word	0x00000000
  5c1620:	42480000 	.word	0x42480000
  5c1624:	008c40ac 	.word	0x008c40ac
  5c1628:	0000495c 	.word	0x0000495c
  5c162c:	007907ac 	.word	0x007907ac
  5c1630:	00001f5c 	.word	0x00001f5c
