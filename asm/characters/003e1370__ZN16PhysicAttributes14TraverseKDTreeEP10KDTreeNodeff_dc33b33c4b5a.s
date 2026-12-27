/* _ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff
 * PhysicAttributes::TraverseKDTree(KDTreeNode*, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7541
 * Address: 0x003e1370  Size: 0x44c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 7541
 * Status: analysis listing
 */

003e1370 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff>:
  3e1370:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e1374:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  3e1378:	e1a06001 	mov	r6, r1
  3e137c:	ee082a90 	fmsr	s17, r2
  3e1380:	e5d11000 	ldrb	r1, [r1]
  3e1384:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  3e1388:	e59f43fc 	ldr	r4, [pc, #1020]	; 3e178c <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x41c>
  3e138c:	e1a07000 	mov	r7, r0
  3e1390:	e2115001 	ands	r5, r1, #1	; 0x1
  3e1394:	ee093a10 	fmsr	s18, r3
  3e1398:	e08f4004 	add	r4, pc, r4
  3e139c:	0a000020 	beq	3e1424 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0xb4>
  3e13a0:	e59fc3e8 	ldr	ip, [pc, #1000]	; 3e1790 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x420>
  3e13a4:	e1a010a1 	lsr	r1, r1, #1
  3e13a8:	edd66a01 	flds	s13, [r6, #4]
  3e13ac:	e794e00c 	ldr	lr, [r4, ip]
  3e13b0:	e59fc3dc 	ldr	ip, [pc, #988]	; 3e1794 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x424>
  3e13b4:	e08ee101 	add	lr, lr, r1, lsl #2
  3e13b8:	ed9e7a00 	flds	s14, [lr]
  3e13bc:	eeb06a47 	fcpys	s12, s14
  3e13c0:	e794c00c 	ldr	ip, [r4, ip]
  3e13c4:	e08cc101 	add	ip, ip, r1, lsl #2
  3e13c8:	eddc7a00 	flds	s15, [ip]
  3e13cc:	ee076aa8 	fmacs	s12, s15, s17
  3e13d0:	eeb46ae6 	fcmpes	s12, s13
  3e13d4:	eef08a46 	fcpys	s17, s12
  3e13d8:	eef1fa10 	fmstat
  3e13dc:	da0000a7 	ble	3e1680 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x310>
  3e13e0:	eeb06a47 	fcpys	s12, s14
  3e13e4:	ee076a89 	fmacs	s12, s15, s18
  3e13e8:	eef46ac6 	fcmpes	s13, s12
  3e13ec:	eef1fa10 	fmstat
  3e13f0:	4a0000d3 	bmi	3e1744 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x3d4>
  3e13f4:	ee367ac7 	fsubs	s14, s13, s14
  3e13f8:	e596100c 	ldr	r1, [r6, #12]
  3e13fc:	ee878a27 	fdivs	s16, s14, s15
  3e1400:	ee183a10 	fmrs	r3, s16
  3e1404:	ebffffd9 	bl	3e1370 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff>
  3e1408:	e3500000 	cmp	r0, #0	; 0x0
  3e140c:	0a0000d6 	beq	3e176c <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x3fc>
  3e1410:	e3a00001 	mov	r0, #1	; 0x1
  3e1414:	e58d000c 	str	r0, [sp, #12]
  3e1418:	e28dd06c 	add	sp, sp, #108	; 0x6c
  3e141c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  3e1420:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e1424:	e59f336c 	ldr	r3, [pc, #876]	; 3e1798 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x428>
  3e1428:	e1d680bc 	ldrh	r8, [r6, #12]
  3e142c:	e5967008 	ldr	r7, [r6, #8]
  3e1430:	e7943003 	ldr	r3, [r4, r3]
  3e1434:	e3580000 	cmp	r8, #0	; 0x0
  3e1438:	01a00008 	moveq	r0, r8
  3e143c:	058d800c 	streq	r8, [sp, #12]
  3e1440:	e5933000 	ldr	r3, [r3]
  3e1444:	e0837107 	add	r7, r3, r7, lsl #2
  3e1448:	0afffff2 	beq	3e1418 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0xa8>
  3e144c:	e59f333c 	ldr	r3, [pc, #828]	; 3e1790 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x420>
  3e1450:	e28d0030 	add	r0, sp, #48	; 0x30
  3e1454:	e59fc338 	ldr	ip, [pc, #824]	; 3e1794 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x424>
  3e1458:	e280200c 	add	r2, r0, #12	; 0xc
  3e145c:	e58d0008 	str	r0, [sp, #8]
  3e1460:	e58d2014 	str	r2, [sp, #20]
  3e1464:	e58d3018 	str	r3, [sp, #24]
  3e1468:	e58dc01c 	str	ip, [sp, #28]
  3e146c:	e59f0328 	ldr	r0, [pc, #808]	; 3e179c <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x42c>
  3e1470:	e59f2328 	ldr	r2, [pc, #808]	; 3e17a0 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x430>
  3e1474:	e59f3328 	ldr	r3, [pc, #808]	; 3e17a4 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x434>
  3e1478:	e59fc328 	ldr	ip, [pc, #808]	; 3e17a8 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x438>
  3e147c:	e59fa328 	ldr	sl, [pc, #808]	; 3e17ac <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x43c>
  3e1480:	e59f9328 	ldr	r9, [pc, #808]	; 3e17b0 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x440>
  3e1484:	e59fb328 	ldr	fp, [pc, #808]	; 3e17b4 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x444>
  3e1488:	e58d500c 	str	r5, [sp, #12]
  3e148c:	e58d0020 	str	r0, [sp, #32]
  3e1490:	e58d2024 	str	r2, [sp, #36]
  3e1494:	e58d3028 	str	r3, [sp, #40]
  3e1498:	e58dc02c 	str	ip, [sp, #44]
  3e149c:	e794300a 	ldr	r3, [r4, sl]
  3e14a0:	e7972105 	ldr	r2, [r7, r5, lsl #2]
  3e14a4:	e5d33000 	ldrb	r3, [r3]
  3e14a8:	e58d2064 	str	r2, [sp, #100]
  3e14ac:	e3530000 	cmp	r3, #0	; 0x0
  3e14b0:	0a000085 	beq	3e16cc <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x35c>
  3e14b4:	e1dd66b6 	ldrh	r6, [sp, #102]
  3e14b8:	e7942009 	ldr	r2, [r4, r9]
  3e14bc:	e5dd3066 	ldrb	r3, [sp, #102]
  3e14c0:	e1a061a6 	lsr	r6, r6, #3
  3e14c4:	e1dd16b4 	ldrh	r1, [sp, #100]
  3e14c8:	e592c00c 	ldr	ip, [r2, #12]
  3e14cc:	e2033007 	and	r3, r3, #7	; 0x7
  3e14d0:	e0866186 	add	r6, r6, r6, lsl #3
  3e14d4:	e592202c 	ldr	r2, [r2, #44]
  3e14d8:	e1a00283 	lsl	r0, r3, #5
  3e14dc:	e1a010a1 	lsr	r1, r1, #1
  3e14e0:	e08cc106 	add	ip, ip, r6, lsl #2
  3e14e4:	e0403103 	sub	r3, r0, r3, lsl #2
  3e14e8:	e59c0008 	ldr	r0, [ip, #8]
  3e14ec:	e7903003 	ldr	r3, [r0, r3]
  3e14f0:	e0831281 	add	r1, r3, r1, lsl #5
  3e14f4:	e5913014 	ldr	r3, [r1, #20]
  3e14f8:	e0822083 	add	r2, r2, r3, lsl #1
  3e14fc:	e794300b 	ldr	r3, [r4, fp]
  3e1500:	e1d210b0 	ldrh	r1, [r2]
  3e1504:	e1d330b0 	ldrh	r3, [r3]
  3e1508:	e1a06321 	lsr	r6, r1, #6
  3e150c:	e1560003 	cmp	r6, r3
  3e1510:	0a000055 	beq	3e166c <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x2fc>
  3e1514:	e7cf1313 	bfi	r1, r3, #6, #10
  3e1518:	e28d0064 	add	r0, sp, #100	; 0x64
  3e151c:	e58d0010 	str	r0, [sp, #16]
  3e1520:	ed9f8a98 	flds	s16, [pc, #608]
  3e1524:	e1c210b0 	strh	r1, [r2]
  3e1528:	ed8d8a0c 	fsts	s16, [sp, #48]
  3e152c:	e59d1008 	ldr	r1, [sp, #8]
  3e1530:	ed8d8a0d 	fsts	s16, [sp, #52]
  3e1534:	e59d0010 	ldr	r0, [sp, #16]
  3e1538:	ed8d8a0e 	fsts	s16, [sp, #56]
  3e153c:	e2813018 	add	r3, r1, #24	; 0x18
  3e1540:	e59d2014 	ldr	r2, [sp, #20]
  3e1544:	ed8d8a0f 	fsts	s16, [sp, #60]
  3e1548:	ed8d8a10 	fsts	s16, [sp, #64]
  3e154c:	ed8d8a11 	fsts	s16, [sp, #68]
  3e1550:	ed8d8a12 	fsts	s16, [sp, #72]
  3e1554:	ed8d8a13 	fsts	s16, [sp, #76]
  3e1558:	ed8d8a14 	fsts	s16, [sp, #80]
  3e155c:	ebfefa95 	bl	39ffb8 <_ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_>
  3e1560:	eef77a00 	fconsts	s15, #112
  3e1564:	e59d2018 	ldr	r2, [sp, #24]
  3e1568:	e28dc054 	add	ip, sp, #84	; 0x54
  3e156c:	e59d301c 	ldr	r3, [sp, #28]
  3e1570:	ed8d8a17 	fsts	s16, [sp, #92]
  3e1574:	ed8d8a15 	fsts	s16, [sp, #84]
  3e1578:	e58dc000 	str	ip, [sp]
  3e157c:	e7940002 	ldr	r0, [r4, r2]
  3e1580:	ed8d8a16 	fsts	s16, [sp, #88]
  3e1584:	e7941003 	ldr	r1, [r4, r3]
  3e1588:	e28d3060 	add	r3, sp, #96	; 0x60
  3e158c:	e59d2008 	ldr	r2, [sp, #8]
  3e1590:	edcd7a18 	fsts	s15, [sp, #96]
  3e1594:	eb000cf9 	bl	3e4980 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_>
  3e1598:	e3500000 	cmp	r0, #0	; 0x0
  3e159c:	0a000032 	beq	3e166c <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x2fc>
  3e15a0:	eddd7a18 	flds	s15, [sp, #96]
  3e15a4:	eef47ac8 	fcmpes	s15, s16
  3e15a8:	eef1fa10 	fmstat
  3e15ac:	da00002e 	ble	3e166c <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x2fc>
  3e15b0:	e59dc020 	ldr	ip, [sp, #32]
  3e15b4:	e794300c 	ldr	r3, [r4, ip]
  3e15b8:	ed937a00 	flds	s14, [r3]
  3e15bc:	eef47ac7 	fcmpes	s15, s14
  3e15c0:	eef1fa10 	fmstat
  3e15c4:	5a000028 	bpl	3e166c <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x2fc>
  3e15c8:	eef48ae7 	fcmpes	s17, s15
  3e15cc:	eef1fa10 	fmstat
  3e15d0:	5a00005f 	bpl	3e1754 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x3e4>
  3e15d4:	eeb49ae7 	fcmpes	s18, s15
  3e15d8:	eef1fa10 	fmstat
  3e15dc:	da00005c 	ble	3e1754 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x3e4>
  3e15e0:	e59d2024 	ldr	r2, [sp, #36]
  3e15e4:	edc37a00 	fsts	s15, [r3]
  3e15e8:	eddd7a0c 	flds	s15, [sp, #48]
  3e15ec:	e59dc028 	ldr	ip, [sp, #40]
  3e15f0:	e3a03001 	mov	r3, #1	; 0x1
  3e15f4:	e58d300c 	str	r3, [sp, #12]
  3e15f8:	e7940002 	ldr	r0, [r4, r2]
  3e15fc:	edc07a00 	fsts	s15, [r0]
  3e1600:	eddd7a0d 	flds	s15, [sp, #52]
  3e1604:	edc07a01 	fsts	s15, [r0, #4]
  3e1608:	eddd7a0e 	flds	s15, [sp, #56]
  3e160c:	edc07a02 	fsts	s15, [r0, #8]
  3e1610:	eddd7a0f 	flds	s15, [sp, #60]
  3e1614:	e794100c 	ldr	r1, [r4, ip]
  3e1618:	e59dc02c 	ldr	ip, [sp, #44]
  3e161c:	edc17a00 	fsts	s15, [r1]
  3e1620:	eddd7a10 	flds	s15, [sp, #64]
  3e1624:	edc17a01 	fsts	s15, [r1, #4]
  3e1628:	eddd7a11 	flds	s15, [sp, #68]
  3e162c:	e59f3184 	ldr	r3, [pc, #388]	; 3e17b8 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x448>
  3e1630:	edc17a02 	fsts	s15, [r1, #8]
  3e1634:	e794200c 	ldr	r2, [r4, ip]
  3e1638:	eddd7a12 	flds	s15, [sp, #72]
  3e163c:	edc27a00 	fsts	s15, [r2]
  3e1640:	eddd7a13 	flds	s15, [sp, #76]
  3e1644:	edc27a01 	fsts	s15, [r2, #4]
  3e1648:	eddd7a14 	flds	s15, [sp, #80]
  3e164c:	e7943003 	ldr	r3, [r4, r3]
  3e1650:	edc27a02 	fsts	s15, [r2, #8]
  3e1654:	eddd7a15 	flds	s15, [sp, #84]
  3e1658:	edc37a00 	fsts	s15, [r3]
  3e165c:	eddd7a16 	flds	s15, [sp, #88]
  3e1660:	edc37a01 	fsts	s15, [r3, #4]
  3e1664:	eddd7a17 	flds	s15, [sp, #92]
  3e1668:	edc37a02 	fsts	s15, [r3, #8]
  3e166c:	e2855001 	add	r5, r5, #1	; 0x1
  3e1670:	e1580005 	cmp	r8, r5
  3e1674:	8affff88 	bhi	3e149c <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x12c>
  3e1678:	e59d000c 	ldr	r0, [sp, #12]
  3e167c:	eaffff65 	b	3e1418 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0xa8>
  3e1680:	eeb06a47 	fcpys	s12, s14
  3e1684:	ee076a89 	fmacs	s12, s15, s18
  3e1688:	eef46ac6 	fcmpes	s13, s12
  3e168c:	eef1fa10 	fmstat
  3e1690:	aa000027 	bge	3e1734 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x3c4>
  3e1694:	ee367ac7 	fsubs	s14, s13, s14
  3e1698:	e5961008 	ldr	r1, [r6, #8]
  3e169c:	ee878a27 	fdivs	s16, s14, s15
  3e16a0:	ee183a10 	fmrs	r3, s16
  3e16a4:	ebffff31 	bl	3e1370 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff>
  3e16a8:	e3500000 	cmp	r0, #0	; 0x0
  3e16ac:	1affff57 	bne	3e1410 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0xa0>
  3e16b0:	e1a00007 	mov	r0, r7
  3e16b4:	e596100c 	ldr	r1, [r6, #12]
  3e16b8:	ee182a10 	fmrs	r2, s16
  3e16bc:	ee193a10 	fmrs	r3, s18
  3e16c0:	ebffff2a 	bl	3e1370 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff>
  3e16c4:	e58d000c 	str	r0, [sp, #12]
  3e16c8:	eaffff52 	b	3e1418 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0xa8>
  3e16cc:	e1dd66b6 	ldrh	r6, [sp, #102]
  3e16d0:	e7943009 	ldr	r3, [r4, r9]
  3e16d4:	e5dd2066 	ldrb	r2, [sp, #102]
  3e16d8:	e1a061a6 	lsr	r6, r6, #3
  3e16dc:	e1dd16b4 	ldrh	r1, [sp, #100]
  3e16e0:	e593c00c 	ldr	ip, [r3, #12]
  3e16e4:	e2022007 	and	r2, r2, #7	; 0x7
  3e16e8:	e0866186 	add	r6, r6, r6, lsl #3
  3e16ec:	e593302c 	ldr	r3, [r3, #44]
  3e16f0:	e1a00282 	lsl	r0, r2, #5
  3e16f4:	e1a010a1 	lsr	r1, r1, #1
  3e16f8:	e08cc106 	add	ip, ip, r6, lsl #2
  3e16fc:	e0402102 	sub	r2, r0, r2, lsl #2
  3e1700:	e59c0008 	ldr	r0, [ip, #8]
  3e1704:	e7902002 	ldr	r2, [r0, r2]
  3e1708:	e0821281 	add	r1, r2, r1, lsl #5
  3e170c:	e5912014 	ldr	r2, [r1, #20]
  3e1710:	e7d31082 	ldrb	r1, [r3, r2, lsl #1]
  3e1714:	e0832082 	add	r2, r3, r2, lsl #1
  3e1718:	e2011006 	and	r1, r1, #6	; 0x6
  3e171c:	e3510002 	cmp	r1, #2	; 0x2
  3e1720:	0affff75 	beq	3e14fc <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x18c>
  3e1724:	e2855001 	add	r5, r5, #1	; 0x1
  3e1728:	e1580005 	cmp	r8, r5
  3e172c:	8affff5a 	bhi	3e149c <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x12c>
  3e1730:	eaffffd0 	b	3e1678 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x308>
  3e1734:	e5961008 	ldr	r1, [r6, #8]
  3e1738:	ebffff0c 	bl	3e1370 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff>
  3e173c:	e58d000c 	str	r0, [sp, #12]
  3e1740:	eaffff34 	b	3e1418 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0xa8>
  3e1744:	e596100c 	ldr	r1, [r6, #12]
  3e1748:	ebffff08 	bl	3e1370 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff>
  3e174c:	e58d000c 	str	r0, [sp, #12]
  3e1750:	eaffff30 	b	3e1418 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0xa8>
  3e1754:	e59d0010 	ldr	r0, [sp, #16]
  3e1758:	ebfef9d6 	bl	39feb8 <_ZNK11TriangleUID16getNeighborsFlagEv>
  3e175c:	e1d030b0 	ldrh	r3, [r0]
  3e1760:	e7cf3316 	bfi	r3, r6, #6, #10
  3e1764:	e1c030b0 	strh	r3, [r0]
  3e1768:	eaffffbf 	b	3e166c <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0x2fc>
  3e176c:	e1a00007 	mov	r0, r7
  3e1770:	e5961008 	ldr	r1, [r6, #8]
  3e1774:	ee182a10 	fmrs	r2, s16
  3e1778:	ee193a10 	fmrs	r3, s18
  3e177c:	ebfffefb 	bl	3e1370 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff>
  3e1780:	e58d000c 	str	r0, [sp, #12]
  3e1784:	eaffff23 	b	3e1418 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff+0xa8>
  3e1788:	00000000 	.word	0x00000000
  3e178c:	00aa410c 	.word	0x00aa410c
  3e1790:	00002334 	.word	0x00002334
  3e1794:	00002b44 	.word	0x00002b44
  3e1798:	000006f0 	.word	0x000006f0
  3e179c:	00000b38 	.word	0x00000b38
  3e17a0:	000026e0 	.word	0x000026e0
  3e17a4:	00001dec 	.word	0x00001dec
  3e17a8:	00001534 	.word	0x00001534
  3e17ac:	00001cb0 	.word	0x00001cb0
  3e17b0:	00004680 	.word	0x00004680
  3e17b4:	000037ec 	.word	0x000037ec
  3e17b8:	000043a4 	.word	0x000043a4
