/* _ZN11SpawnDebugsC1EPN6glitch7IDeviceE
 * SpawnDebugs::SpawnDebugs(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15975
 * Address: 0x003a13d8  Size: 0x1494
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15975
 * Status: analysis listing
 */

003a13d8 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE>:
  3a13d8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3a13dc:	e24ddc09 	sub	sp, sp, #2304	; 0x900
  3a13e0:	e24dd004 	sub	sp, sp, #4	; 0x4
  3a13e4:	e59f5f54 	ldr	r5, [pc, #3924]	; 3a2340 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf68>
  3a13e8:	e1a04000 	mov	r4, r0
  3a13ec:	e1a06001 	mov	r6, r1
  3a13f0:	eb15b56f 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3a13f4:	e59f3f48 	ldr	r3, [pc, #3912]	; 3a2344 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf6c>
  3a13f8:	e08f5005 	add	r5, pc, r5
  3a13fc:	e28dee7a 	add	lr, sp, #1952	; 0x7a0
  3a1400:	e5846054 	str	r6, [r4, #84]
  3a1404:	e3a07001 	mov	r7, #1	; 0x1
  3a1408:	e7953003 	ldr	r3, [r5, r3]
  3a140c:	e3e0c000 	mvn	ip, #0	; 0x0
  3a1410:	e5c47085 	strb	r7, [r4, #133]
  3a1414:	e28ee008 	add	lr, lr, #8	; 0x8
  3a1418:	e584c07c 	str	ip, [r4, #124]
  3a141c:	e2833008 	add	r3, r3, #8	; 0x8
  3a1420:	e584c058 	str	ip, [r4, #88]
  3a1424:	e3a02005 	mov	r2, #5	; 0x5
  3a1428:	e5843000 	str	r3, [r4]
  3a142c:	e3a03000 	mov	r3, #0	; 0x0
  3a1430:	e5c43090 	strb	r3, [r4, #144]
  3a1434:	e2840040 	add	r0, r4, #64	; 0x40
  3a1438:	e58de024 	str	lr, [sp, #36]
  3a143c:	e28dee6e 	add	lr, sp, #1760	; 0x6e0
  3a1440:	e584c05c 	str	ip, [r4, #92]
  3a1444:	e28ee00c 	add	lr, lr, #12	; 0xc
  3a1448:	e58de020 	str	lr, [sp, #32]
  3a144c:	e28dee63 	add	lr, sp, #1584	; 0x630
  3a1450:	e584c060 	str	ip, [r4, #96]
  3a1454:	e58de00c 	str	lr, [sp, #12]
  3a1458:	e28dee57 	add	lr, sp, #1392	; 0x570
  3a145c:	e584c064 	str	ip, [r4, #100]
  3a1460:	e28ee004 	add	lr, lr, #4	; 0x4
  3a1464:	e58de004 	str	lr, [sp, #4]
  3a1468:	e28ded13 	add	lr, sp, #1216	; 0x4c0
  3a146c:	e584c068 	str	ip, [r4, #104]
  3a1470:	e58de038 	str	lr, [sp, #56]
  3a1474:	e24ee008 	sub	lr, lr, #8	; 0x8
  3a1478:	e584c06c 	str	ip, [r4, #108]
  3a147c:	e58de04c 	str	lr, [sp, #76]
  3a1480:	e28deb01 	add	lr, sp, #1024	; 0x400
  3a1484:	e584c070 	str	ip, [r4, #112]
  3a1488:	e58de030 	str	lr, [sp, #48]
  3a148c:	e24ee004 	sub	lr, lr, #4	; 0x4
  3a1490:	e584c074 	str	ip, [r4, #116]
  3a1494:	e58de044 	str	lr, [sp, #68]
  3a1498:	e28dee29 	add	lr, sp, #656	; 0x290
  3a149c:	e584c078 	str	ip, [r4, #120]
  3a14a0:	e28dcd0d 	add	ip, sp, #832	; 0x340
  3a14a4:	e59f1e9c 	ldr	r1, [pc, #3740]	; 3a2348 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf70>
  3a14a8:	e58dc008 	str	ip, [sp, #8]
  3a14ac:	e24ec00c 	sub	ip, lr, #12	; 0xc
  3a14b0:	e5843080 	str	r3, [r4, #128]
  3a14b4:	e08f1001 	add	r1, pc, r1
  3a14b8:	e58de02c 	str	lr, [sp, #44]
  3a14bc:	e28dee1d 	add	lr, sp, #464	; 0x1d0
  3a14c0:	e5c43084 	strb	r3, [r4, #132]
  3a14c4:	e58dc040 	str	ip, [sp, #64]
  3a14c8:	e24ec008 	sub	ip, lr, #8	; 0x8
  3a14cc:	e5c47086 	strb	r7, [r4, #134]
  3a14d0:	e58de034 	str	lr, [sp, #52]
  3a14d4:	e28dee11 	add	lr, sp, #272	; 0x110
  3a14d8:	e5c47087 	strb	r7, [r4, #135]
  3a14dc:	e58dc048 	str	ip, [sp, #72]
  3a14e0:	e24ec004 	sub	ip, lr, #4	; 0x4
  3a14e4:	e5c47088 	strb	r7, [r4, #136]
  3a14e8:	e58de028 	str	lr, [sp, #40]
  3a14ec:	e5c47089 	strb	r7, [r4, #137]
  3a14f0:	e58dc03c 	str	ip, [sp, #60]
  3a14f4:	e5c4308f 	strb	r3, [r4, #143]
  3a14f8:	e5c4708a 	strb	r7, [r4, #138]
  3a14fc:	e5c4708b 	strb	r7, [r4, #139]
  3a1500:	e5c4708c 	strb	r7, [r4, #140]
  3a1504:	e5c4708d 	strb	r7, [r4, #141]
  3a1508:	e5c4708e 	strb	r7, [r4, #142]
  3a150c:	eb233a1d 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3a1510:	e59d0024 	ldr	r0, [sp, #36]
  3a1514:	eb01e3c0 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a1518:	e59d0020 	ldr	r0, [sp, #32]
  3a151c:	eb01e3be 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a1520:	e59d000c 	ldr	r0, [sp, #12]
  3a1524:	eb01e3bc 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a1528:	e59d0004 	ldr	r0, [sp, #4]
  3a152c:	eb01e3ba 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a1530:	e59d004c 	ldr	r0, [sp, #76]
  3a1534:	eb01e3b8 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a1538:	e59d0044 	ldr	r0, [sp, #68]
  3a153c:	eb01e3b6 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a1540:	e59d0008 	ldr	r0, [sp, #8]
  3a1544:	eb01e3b4 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a1548:	e59f6dfc 	ldr	r6, [pc, #3580]	; 3a234c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf74>
  3a154c:	e59d0040 	ldr	r0, [sp, #64]
  3a1550:	eb01e3b1 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a1554:	e59d0048 	ldr	r0, [sp, #72]
  3a1558:	eb01e3af 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a155c:	e59d003c 	ldr	r0, [sp, #60]
  3a1560:	eb01e3ad 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a1564:	e7952006 	ldr	r2, [r5, r6]
  3a1568:	e3063db7 	movw	r3, #28087	; 0x6db7
  3a156c:	e58d78ac 	str	r7, [sp, #2220]
  3a1570:	e34b36db 	movt	r3, #46811	; 0xb6db
  3a1574:	e5921014 	ldr	r1, [r2, #20]
  3a1578:	e5922010 	ldr	r2, [r2, #16]
  3a157c:	e0621001 	rsb	r1, r2, r1
  3a1580:	e1a011c1 	asr	r1, r1, #3
  3a1584:	e0030193 	mul	r3, r3, r1
  3a1588:	e1530007 	cmp	r3, r7
  3a158c:	9a00008f 	bls	3a17d0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x3f8>
  3a1590:	e59f3db8 	ldr	r3, [pc, #3512]	; 3a2350 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf78>
  3a1594:	e1a01007 	mov	r1, r7
  3a1598:	e59f9db4 	ldr	r9, [pc, #3508]	; 3a2354 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf7c>
  3a159c:	e08f8003 	add	r8, pc, r3
  3a15a0:	e59f3db0 	ldr	r3, [pc, #3504]	; 3a2358 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf80>
  3a15a4:	e08fa003 	add	sl, pc, r3
  3a15a8:	e59f3dac 	ldr	r3, [pc, #3500]	; 3a235c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf84>
  3a15ac:	e08fb003 	add	fp, pc, r3
  3a15b0:	e59f3da8 	ldr	r3, [pc, #3496]	; 3a2360 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf88>
  3a15b4:	e08f3003 	add	r3, pc, r3
  3a15b8:	e58d3000 	str	r3, [sp]
  3a15bc:	e1a03307 	lsl	r3, r7, #6
  3a15c0:	e0437187 	sub	r7, r3, r7, lsl #3
  3a15c4:	e0822007 	add	r2, r2, r7
  3a15c8:	e5920010 	ldr	r0, [r2, #16]
  3a15cc:	e2400003 	sub	r0, r0, #3	; 0x3
  3a15d0:	e3500026 	cmp	r0, #38	; 0x26
  3a15d4:	908ff100 	addls	pc, pc, r0, lsl #2
  3a15d8:	ea00042c 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a15dc:	ea000418 	b	3a2644 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x126c>
  3a15e0:	ea0003e7 	b	3a2584 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x11ac>
  3a15e4:	ea0003b6 	b	3a24c4 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10ec>
  3a15e8:	ea000324 	b	3a2280 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xea8>
  3a15ec:	ea0002f3 	b	3a21c0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xde8>
  3a15f0:	ea0002b9 	b	3a20dc <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xd04>
  3a15f4:	ea000425 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a15f8:	ea000032 	b	3a16c8 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x2f0>
  3a15fc:	ea000423 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1600:	ea000422 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1604:	ea000421 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1608:	ea000420 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a160c:	ea00041f 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1610:	ea00041e 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1614:	ea00041d 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1618:	ea00041c 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a161c:	ea00041b 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1620:	ea00041a 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1624:	ea000419 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1628:	ea000418 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a162c:	ea000417 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1630:	ea000010 	b	3a1678 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x2a0>
  3a1634:	ea000415 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1638:	ea000414 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a163c:	ea000413 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1640:	ea000412 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1644:	ea000411 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1648:	ea000410 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a164c:	ea00040f 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1650:	ea00040e 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1654:	ea00040d 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1658:	ea00040c 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a165c:	ea0003f8 	b	3a2644 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x126c>
  3a1660:	ea0003f7 	b	3a2644 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x126c>
  3a1664:	ea0003f6 	b	3a2644 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x126c>
  3a1668:	ea0003f5 	b	3a2644 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x126c>
  3a166c:	ea0003f4 	b	3a2644 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x126c>
  3a1670:	ea000406 	b	3a2690 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x12b8>
  3a1674:	ea0002d1 	b	3a21c0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xde8>
  3a1678:	e59d202c 	ldr	r2, [sp, #44]
  3a167c:	e2420004 	sub	r0, r2, #4	; 0x4
  3a1680:	eb231117 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a1684:	e08f1009 	add	r1, pc, r9
  3a1688:	eb2314f6 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a168c:	e59d38ac 	ldr	r3, [sp, #2220]
  3a1690:	e7952006 	ldr	r2, [r5, r6]
  3a1694:	e1a01303 	lsl	r1, r3, #6
  3a1698:	e5922010 	ldr	r2, [r2, #16]
  3a169c:	e0413183 	sub	r3, r1, r3, lsl #3
  3a16a0:	e7921003 	ldr	r1, [r2, r3]
  3a16a4:	eb2314ef 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a16a8:	e59f1cb4 	ldr	r1, [pc, #3252]	; 3a2364 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf8c>
  3a16ac:	e08f1001 	add	r1, pc, r1
  3a16b0:	eb2314ec 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a16b4:	e5943078 	ldr	r3, [r4, #120]
  3a16b8:	e3730001 	cmn	r3, #1	; 0x1
  3a16bc:	0a000407 	beq	3a26e0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1308>
  3a16c0:	e59d18ac 	ldr	r1, [sp, #2220]
  3a16c4:	ea000034 	b	3a179c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x3c4>
  3a16c8:	e5923028 	ldr	r3, [r2, #40]
  3a16cc:	e5922024 	ldr	r2, [r2, #36]
  3a16d0:	e1520003 	cmp	r2, r3
  3a16d4:	0a000404 	beq	3a26ec <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1314>
  3a16d8:	e5923000 	ldr	r3, [r2]
  3a16dc:	e3530000 	cmp	r3, #0	; 0x0
  3a16e0:	ba000401 	blt	3a26ec <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1314>
  3a16e4:	e59de020 	ldr	lr, [sp, #32]
  3a16e8:	e28d7e8a 	add	r7, sp, #2208	; 0x8a0
  3a16ec:	e2877008 	add	r7, r7, #8	; 0x8
  3a16f0:	e28e0008 	add	r0, lr, #8	; 0x8
  3a16f4:	eb2310fa 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a16f8:	e59f1c68 	ldr	r1, [pc, #3176]	; 3a2368 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf90>
  3a16fc:	e08f1001 	add	r1, pc, r1
  3a1700:	eb2314d8 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a1704:	e59d38ac 	ldr	r3, [sp, #2220]
  3a1708:	e7952006 	ldr	r2, [r5, r6]
  3a170c:	e1a01303 	lsl	r1, r3, #6
  3a1710:	e5922010 	ldr	r2, [r2, #16]
  3a1714:	e0413183 	sub	r3, r1, r3, lsl #3
  3a1718:	e7921003 	ldr	r1, [r2, r3]
  3a171c:	eb2314d1 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a1720:	e59f1c44 	ldr	r1, [pc, #3140]	; 3a236c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf94>
  3a1724:	e08f1001 	add	r1, pc, r1
  3a1728:	eb2314ce 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a172c:	e5943060 	ldr	r3, [r4, #96]
  3a1730:	e28d1e8a 	add	r1, sp, #2208	; 0x8a0
  3a1734:	e3730001 	cmn	r3, #1	; 0x1
  3a1738:	e281100c 	add	r1, r1, #12	; 0xc
  3a173c:	059d38ac 	ldreq	r3, [sp, #2220]
  3a1740:	05843060 	streq	r3, [r4, #96]
  3a1744:	e59f3c24 	ldr	r3, [pc, #3108]	; 3a2370 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf98>
  3a1748:	e7950003 	ldr	r0, [r5, r3]
  3a174c:	eb01512a 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  3a1750:	e59d38ac 	ldr	r3, [sp, #2220]
  3a1754:	e7951006 	ldr	r1, [r5, r6]
  3a1758:	e28d2e8f 	add	r2, sp, #2288	; 0x8f0
  3a175c:	e282200c 	add	r2, r2, #12	; 0xc
  3a1760:	e1a00007 	mov	r0, r7
  3a1764:	e1a0c303 	lsl	ip, r3, #6
  3a1768:	e5911010 	ldr	r1, [r1, #16]
  3a176c:	e04c3183 	sub	r3, ip, r3, lsl #3
  3a1770:	e7911003 	ldr	r1, [r1, r3]
  3a1774:	eb014e33 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3a1778:	e59f3bf4 	ldr	r3, [pc, #3060]	; 3a2374 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xf9c>
  3a177c:	e1a01007 	mov	r1, r7
  3a1780:	e7950003 	ldr	r0, [r5, r3]
  3a1784:	eb0152a5 	bl	3f6220 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE9push_backERKS4_>
  3a1788:	e59d08a8 	ldr	r0, [sp, #2216]
  3a178c:	e28d1e8e 	add	r1, sp, #2272	; 0x8e0
  3a1790:	e240000c 	sub	r0, r0, #12	; 0xc
  3a1794:	eb018e31 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3a1798:	e59d18ac 	ldr	r1, [sp, #2220]
  3a179c:	e7952006 	ldr	r2, [r5, r6]
  3a17a0:	e3063db7 	movw	r3, #28087	; 0x6db7
  3a17a4:	e34b36db 	movt	r3, #46811	; 0xb6db
  3a17a8:	e2811001 	add	r1, r1, #1	; 0x1
  3a17ac:	e1a07001 	mov	r7, r1
  3a17b0:	e58d18ac 	str	r1, [sp, #2220]
  3a17b4:	e5920014 	ldr	r0, [r2, #20]
  3a17b8:	e5922010 	ldr	r2, [r2, #16]
  3a17bc:	e0620000 	rsb	r0, r2, r0
  3a17c0:	e1a001c0 	asr	r0, r0, #3
  3a17c4:	e0030093 	mul	r3, r3, r0
  3a17c8:	e1510003 	cmp	r1, r3
  3a17cc:	3affff7a 	bcc	3a15bc <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1e4>
  3a17d0:	e59f1ba0 	ldr	r1, [pc, #2976]	; 3a2378 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfa0>
  3a17d4:	e1a00004 	mov	r0, r4
  3a17d8:	e28d7050 	add	r7, sp, #80	; 0x50
  3a17dc:	e59f6b98 	ldr	r6, [pc, #2968]	; 3a237c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfa4>
  3a17e0:	e08f1001 	add	r1, pc, r1
  3a17e4:	ebffa90d 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a17e8:	e1a00007 	mov	r0, r7
  3a17ec:	eb01e30a 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a17f0:	e3a01000 	mov	r1, #0	; 0x0
  3a17f4:	e2870008 	add	r0, r7, #8	; 0x8
  3a17f8:	eb2310c6 	bl	c65b18 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9dc>
  3a17fc:	e59f1b7c 	ldr	r1, [pc, #2940]	; 3a2380 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfa8>
  3a1800:	e3a02001 	mov	r2, #1	; 0x1
  3a1804:	e08f1001 	add	r1, pc, r1
  3a1808:	e1a08000 	mov	r8, r0
  3a180c:	eb231371 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a1810:	e7953006 	ldr	r3, [r5, r6]
  3a1814:	e593a000 	ldr	sl, [r3]
  3a1818:	e35a0000 	cmp	sl, #0	; 0x0
  3a181c:	0a0003ea 	beq	3a27cc <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x13f4>
  3a1820:	e1a0000a 	mov	r0, sl
  3a1824:	ebff3b4e 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3a1828:	e1a0100a 	mov	r1, sl
  3a182c:	e1a02000 	mov	r2, r0
  3a1830:	e1a00008 	mov	r0, r8
  3a1834:	eb231367 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a1838:	e59f1b44 	ldr	r1, [pc, #2884]	; 3a2384 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfac>
  3a183c:	e3a02001 	mov	r2, #1	; 0x1
  3a1840:	e1a00008 	mov	r0, r8
  3a1844:	e08f1001 	add	r1, pc, r1
  3a1848:	eb231362 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a184c:	e3a01001 	mov	r1, #1	; 0x1
  3a1850:	e2870008 	add	r0, r7, #8	; 0x8
  3a1854:	eb2310af 	bl	c65b18 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9dc>
  3a1858:	e59f1b28 	ldr	r1, [pc, #2856]	; 3a2388 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfb0>
  3a185c:	e3a02001 	mov	r2, #1	; 0x1
  3a1860:	e08f1001 	add	r1, pc, r1
  3a1864:	e1a08000 	mov	r8, r0
  3a1868:	eb23135a 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a186c:	e7953006 	ldr	r3, [r5, r6]
  3a1870:	e593a034 	ldr	sl, [r3, #52]
  3a1874:	e35a0000 	cmp	sl, #0	; 0x0
  3a1878:	0a0003db 	beq	3a27ec <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1414>
  3a187c:	e1a0000a 	mov	r0, sl
  3a1880:	ebff3b37 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3a1884:	e1a0100a 	mov	r1, sl
  3a1888:	e1a02000 	mov	r2, r0
  3a188c:	e1a00008 	mov	r0, r8
  3a1890:	eb231350 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a1894:	e59f1af0 	ldr	r1, [pc, #2800]	; 3a238c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfb4>
  3a1898:	e3a02001 	mov	r2, #1	; 0x1
  3a189c:	e1a00008 	mov	r0, r8
  3a18a0:	e08f1001 	add	r1, pc, r1
  3a18a4:	eb23134b 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a18a8:	e3a01002 	mov	r1, #2	; 0x2
  3a18ac:	e2870008 	add	r0, r7, #8	; 0x8
  3a18b0:	eb231098 	bl	c65b18 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9dc>
  3a18b4:	e59f1ad4 	ldr	r1, [pc, #2772]	; 3a2390 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfb8>
  3a18b8:	e3a02001 	mov	r2, #1	; 0x1
  3a18bc:	e08f1001 	add	r1, pc, r1
  3a18c0:	e1a08000 	mov	r8, r0
  3a18c4:	eb231343 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a18c8:	e7953006 	ldr	r3, [r5, r6]
  3a18cc:	e593a068 	ldr	sl, [r3, #104]
  3a18d0:	e35a0000 	cmp	sl, #0	; 0x0
  3a18d4:	0a0003cc 	beq	3a280c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1434>
  3a18d8:	e1a0000a 	mov	r0, sl
  3a18dc:	ebff3b20 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3a18e0:	e1a0100a 	mov	r1, sl
  3a18e4:	e1a02000 	mov	r2, r0
  3a18e8:	e1a00008 	mov	r0, r8
  3a18ec:	eb231339 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a18f0:	e59f1a9c 	ldr	r1, [pc, #2716]	; 3a2394 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfbc>
  3a18f4:	e3a02001 	mov	r2, #1	; 0x1
  3a18f8:	e1a00008 	mov	r0, r8
  3a18fc:	e08f1001 	add	r1, pc, r1
  3a1900:	eb231334 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a1904:	e3a01003 	mov	r1, #3	; 0x3
  3a1908:	e2870008 	add	r0, r7, #8	; 0x8
  3a190c:	eb231081 	bl	c65b18 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9dc>
  3a1910:	e59f1a80 	ldr	r1, [pc, #2688]	; 3a2398 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfc0>
  3a1914:	e3a02001 	mov	r2, #1	; 0x1
  3a1918:	e08f1001 	add	r1, pc, r1
  3a191c:	e1a08000 	mov	r8, r0
  3a1920:	eb23132c 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a1924:	e7953006 	ldr	r3, [r5, r6]
  3a1928:	e593a09c 	ldr	sl, [r3, #156]
  3a192c:	e35a0000 	cmp	sl, #0	; 0x0
  3a1930:	0a0003bd 	beq	3a282c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1454>
  3a1934:	e1a0000a 	mov	r0, sl
  3a1938:	ebff3b09 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3a193c:	e1a0100a 	mov	r1, sl
  3a1940:	e1a02000 	mov	r2, r0
  3a1944:	e1a00008 	mov	r0, r8
  3a1948:	eb231322 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a194c:	e59f1a48 	ldr	r1, [pc, #2632]	; 3a239c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfc4>
  3a1950:	e3a02001 	mov	r2, #1	; 0x1
  3a1954:	e1a00008 	mov	r0, r8
  3a1958:	e08f1001 	add	r1, pc, r1
  3a195c:	eb23131d 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a1960:	e3a01004 	mov	r1, #4	; 0x4
  3a1964:	e2870008 	add	r0, r7, #8	; 0x8
  3a1968:	eb23106a 	bl	c65b18 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9dc>
  3a196c:	e59f1a2c 	ldr	r1, [pc, #2604]	; 3a23a0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfc8>
  3a1970:	e3a02001 	mov	r2, #1	; 0x1
  3a1974:	e08f1001 	add	r1, pc, r1
  3a1978:	e1a08000 	mov	r8, r0
  3a197c:	eb231315 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a1980:	e7953006 	ldr	r3, [r5, r6]
  3a1984:	e593a0d0 	ldr	sl, [r3, #208]
  3a1988:	e35a0000 	cmp	sl, #0	; 0x0
  3a198c:	0a0003ae 	beq	3a284c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1474>
  3a1990:	e1a0000a 	mov	r0, sl
  3a1994:	ebff3af2 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3a1998:	e1a0100a 	mov	r1, sl
  3a199c:	e1a02000 	mov	r2, r0
  3a19a0:	e1a00008 	mov	r0, r8
  3a19a4:	eb23130b 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a19a8:	e59f19f4 	ldr	r1, [pc, #2548]	; 3a23a4 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfcc>
  3a19ac:	e3a02001 	mov	r2, #1	; 0x1
  3a19b0:	e1a00008 	mov	r0, r8
  3a19b4:	e08f1001 	add	r1, pc, r1
  3a19b8:	eb231306 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a19bc:	e3a01005 	mov	r1, #5	; 0x5
  3a19c0:	e2870008 	add	r0, r7, #8	; 0x8
  3a19c4:	eb231053 	bl	c65b18 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9dc>
  3a19c8:	e59f19d8 	ldr	r1, [pc, #2520]	; 3a23a8 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfd0>
  3a19cc:	e3a02001 	mov	r2, #1	; 0x1
  3a19d0:	e08f1001 	add	r1, pc, r1
  3a19d4:	e1a08000 	mov	r8, r0
  3a19d8:	eb2312fe 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a19dc:	e7953006 	ldr	r3, [r5, r6]
  3a19e0:	e5936104 	ldr	r6, [r3, #260]
  3a19e4:	e3560000 	cmp	r6, #0	; 0x0
  3a19e8:	0a00036f 	beq	3a27ac <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x13d4>
  3a19ec:	e1a00006 	mov	r0, r6
  3a19f0:	ebff3adb 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3a19f4:	e1a01006 	mov	r1, r6
  3a19f8:	e1a02000 	mov	r2, r0
  3a19fc:	e1a00008 	mov	r0, r8
  3a1a00:	eb2312f4 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a1a04:	e59f19a0 	ldr	r1, [pc, #2464]	; 3a23ac <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfd4>
  3a1a08:	e1a00008 	mov	r0, r8
  3a1a0c:	e3a02001 	mov	r2, #1	; 0x1
  3a1a10:	e59fa998 	ldr	sl, [pc, #2456]	; 3a23b0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfd8>
  3a1a14:	e08f1001 	add	r1, pc, r1
  3a1a18:	e59f6994 	ldr	r6, [pc, #2452]	; 3a23b4 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfdc>
  3a1a1c:	eb2312ed 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a1a20:	e59f2990 	ldr	r2, [pc, #2448]	; 3a23b8 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfe0>
  3a1a24:	e59fc990 	ldr	ip, [pc, #2448]	; 3a23bc <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfe4>
  3a1a28:	e08fa00a 	add	sl, pc, sl
  3a1a2c:	e59f198c 	ldr	r1, [pc, #2444]	; 3a23c0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfe8>
  3a1a30:	e1a00004 	mov	r0, r4
  3a1a34:	e7952002 	ldr	r2, [r5, r2]
  3a1a38:	e08f6006 	add	r6, pc, r6
  3a1a3c:	e08f1001 	add	r1, pc, r1
  3a1a40:	e58dc000 	str	ip, [sp]
  3a1a44:	e2822ce1 	add	r2, r2, #57600	; 0xe100
  3a1a48:	e59f8974 	ldr	r8, [pc, #2420]	; 3a23c4 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xfec>
  3a1a4c:	ebffa7d0 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1a50:	e2842080 	add	r2, r4, #128	; 0x80
  3a1a54:	e1a00004 	mov	r0, r4
  3a1a58:	e1a0100a 	mov	r1, sl
  3a1a5c:	ebffa733 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a1a60:	e28d0d22 	add	r0, sp, #2176	; 0x880
  3a1a64:	e287100c 	add	r1, r7, #12	; 0xc
  3a1a68:	e280000c 	add	r0, r0, #12	; 0xc
  3a1a6c:	eb2325a9 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a1a70:	e59de000 	ldr	lr, [sp]
  3a1a74:	e1a0100a 	mov	r1, sl
  3a1a78:	e1a03006 	mov	r3, r6
  3a1a7c:	e59d288c 	ldr	r2, [sp, #2188]
  3a1a80:	e1a00004 	mov	r0, r4
  3a1a84:	e08fe00e 	add	lr, pc, lr
  3a1a88:	e58de000 	str	lr, [sp]
  3a1a8c:	ebffa826 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a1a90:	e59f2930 	ldr	r2, [pc, #2352]	; 3a23c8 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xff0>
  3a1a94:	e59f3930 	ldr	r3, [pc, #2352]	; 3a23cc <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xff4>
  3a1a98:	e28d1e8d 	add	r1, sp, #2256	; 0x8d0
  3a1a9c:	e59d088c 	ldr	r0, [sp, #2188]
  3a1aa0:	e2811008 	add	r1, r1, #8	; 0x8
  3a1aa4:	e58d2010 	str	r2, [sp, #16]
  3a1aa8:	e08f8008 	add	r8, pc, r8
  3a1aac:	e240000c 	sub	r0, r0, #12	; 0xc
  3a1ab0:	e58d3014 	str	r3, [sp, #20]
  3a1ab4:	eb23312f 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a1ab8:	e59dc010 	ldr	ip, [sp, #16]
  3a1abc:	e1a00004 	mov	r0, r4
  3a1ac0:	e3a01000 	mov	r1, #0	; 0x0
  3a1ac4:	e08fc00c 	add	ip, pc, ip
  3a1ac8:	e58dc010 	str	ip, [sp, #16]
  3a1acc:	eb000366 	bl	3a286c <_ZN11SpawnDebugs17activateSpawnTypeEi>
  3a1ad0:	e1a00007 	mov	r0, r7
  3a1ad4:	eb231f61 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a1ad8:	e594303c 	ldr	r3, [r4, #60]
  3a1adc:	e59de014 	ldr	lr, [sp, #20]
  3a1ae0:	e1a00004 	mov	r0, r4
  3a1ae4:	e59f18e4 	ldr	r1, [pc, #2276]	; 3a23d0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xff8>
  3a1ae8:	e08fe00e 	add	lr, pc, lr
  3a1aec:	e58de014 	str	lr, [sp, #20]
  3a1af0:	e593301c 	ldr	r3, [r3, #28]
  3a1af4:	e08f1001 	add	r1, pc, r1
  3a1af8:	e59fa8d4 	ldr	sl, [pc, #2260]	; 3a23d4 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xffc>
  3a1afc:	e59f98d4 	ldr	r9, [pc, #2260]	; 3a23d8 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1000>
  3a1b00:	e584303c 	str	r3, [r4, #60]
  3a1b04:	e08fa00a 	add	sl, pc, sl
  3a1b08:	ebffa844 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a1b0c:	e59f18c8 	ldr	r1, [pc, #2248]	; 3a23dc <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1004>
  3a1b10:	e1a00004 	mov	r0, r4
  3a1b14:	e2842086 	add	r2, r4, #134	; 0x86
  3a1b18:	e08f1001 	add	r1, pc, r1
  3a1b1c:	e08f9009 	add	r9, pc, r9
  3a1b20:	ebffa79b 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1b24:	e59f38b4 	ldr	r3, [pc, #2228]	; 3a23e0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1008>
  3a1b28:	e59f18b4 	ldr	r1, [pc, #2228]	; 3a23e4 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x100c>
  3a1b2c:	e1a00004 	mov	r0, r4
  3a1b30:	e284208b 	add	r2, r4, #139	; 0x8b
  3a1b34:	e59fb8ac 	ldr	fp, [pc, #2220]	; 3a23e8 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1010>
  3a1b38:	e08f1001 	add	r1, pc, r1
  3a1b3c:	e58d3018 	str	r3, [sp, #24]
  3a1b40:	ebffa793 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1b44:	e59f18a0 	ldr	r1, [pc, #2208]	; 3a23ec <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1014>
  3a1b48:	e59dc018 	ldr	ip, [sp, #24]
  3a1b4c:	e1a00004 	mov	r0, r4
  3a1b50:	e2842084 	add	r2, r4, #132	; 0x84
  3a1b54:	e08f1001 	add	r1, pc, r1
  3a1b58:	e08fc00c 	add	ip, pc, ip
  3a1b5c:	e58dc018 	str	ip, [sp, #24]
  3a1b60:	ebffa78b 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1b64:	e284205c 	add	r2, r4, #92	; 0x5c
  3a1b68:	e1a00004 	mov	r0, r4
  3a1b6c:	e1a01008 	mov	r1, r8
  3a1b70:	ebffa6ee 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a1b74:	e59de024 	ldr	lr, [sp, #36]
  3a1b78:	e59f2870 	ldr	r2, [pc, #2160]	; 3a23f0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1018>
  3a1b7c:	e28d0d22 	add	r0, sp, #2176	; 0x880
  3a1b80:	e28e100c 	add	r1, lr, #12	; 0xc
  3a1b84:	e2800008 	add	r0, r0, #8	; 0x8
  3a1b88:	e08fb00b 	add	fp, pc, fp
  3a1b8c:	e59f7860 	ldr	r7, [pc, #2144]	; 3a23f4 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x101c>
  3a1b90:	e58d201c 	str	r2, [sp, #28]
  3a1b94:	eb23255f 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a1b98:	e59dc01c 	ldr	ip, [sp, #28]
  3a1b9c:	e1a03006 	mov	r3, r6
  3a1ba0:	e59d2888 	ldr	r2, [sp, #2184]
  3a1ba4:	e1a00004 	mov	r0, r4
  3a1ba8:	e1a01008 	mov	r1, r8
  3a1bac:	e08fc00c 	add	ip, pc, ip
  3a1bb0:	e58dc01c 	str	ip, [sp, #28]
  3a1bb4:	ebffa7dc 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a1bb8:	e59d0888 	ldr	r0, [sp, #2184]
  3a1bbc:	e28d1e8d 	add	r1, sp, #2256	; 0x8d0
  3a1bc0:	e2811004 	add	r1, r1, #4	; 0x4
  3a1bc4:	e08f7007 	add	r7, pc, r7
  3a1bc8:	e240000c 	sub	r0, r0, #12	; 0xc
  3a1bcc:	eb2330e9 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a1bd0:	e59f3820 	ldr	r3, [pc, #2080]	; 3a23f8 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1020>
  3a1bd4:	e59f1820 	ldr	r1, [pc, #2080]	; 3a23fc <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1024>
  3a1bd8:	e1a00004 	mov	r0, r4
  3a1bdc:	e7955003 	ldr	r5, [r5, r3]
  3a1be0:	e08f1001 	add	r1, pc, r1
  3a1be4:	e1a02005 	mov	r2, r5
  3a1be8:	ebffa736 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a1bec:	e2842060 	add	r2, r4, #96	; 0x60
  3a1bf0:	e1a00004 	mov	r0, r4
  3a1bf4:	e59d1000 	ldr	r1, [sp]
  3a1bf8:	ebffa6cc 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a1bfc:	e59de020 	ldr	lr, [sp, #32]
  3a1c00:	e28d0d22 	add	r0, sp, #2176	; 0x880
  3a1c04:	e28e100c 	add	r1, lr, #12	; 0xc
  3a1c08:	e2800004 	add	r0, r0, #4	; 0x4
  3a1c0c:	eb232541 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a1c10:	e1a03006 	mov	r3, r6
  3a1c14:	e59d2884 	ldr	r2, [sp, #2180]
  3a1c18:	e1a00004 	mov	r0, r4
  3a1c1c:	e59d1000 	ldr	r1, [sp]
  3a1c20:	ebffa7c1 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a1c24:	e59d0884 	ldr	r0, [sp, #2180]
  3a1c28:	e28d1e8d 	add	r1, sp, #2256	; 0x8d0
  3a1c2c:	e240000c 	sub	r0, r0, #12	; 0xc
  3a1c30:	eb2330d0 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a1c34:	e59f17c4 	ldr	r1, [pc, #1988]	; 3a2400 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1028>
  3a1c38:	e1a02005 	mov	r2, r5
  3a1c3c:	e1a00004 	mov	r0, r4
  3a1c40:	e08f1001 	add	r1, pc, r1
  3a1c44:	ebffa71f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a1c48:	e594303c 	ldr	r3, [r4, #60]
  3a1c4c:	e59f17b0 	ldr	r1, [pc, #1968]	; 3a2404 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x102c>
  3a1c50:	e1a00004 	mov	r0, r4
  3a1c54:	e593301c 	ldr	r3, [r3, #28]
  3a1c58:	e08f1001 	add	r1, pc, r1
  3a1c5c:	e584303c 	str	r3, [r4, #60]
  3a1c60:	ebffa7ee 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a1c64:	e59f179c 	ldr	r1, [pc, #1948]	; 3a2408 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1030>
  3a1c68:	e1a00004 	mov	r0, r4
  3a1c6c:	e2842087 	add	r2, r4, #135	; 0x87
  3a1c70:	e08f1001 	add	r1, pc, r1
  3a1c74:	ebffa746 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1c78:	e59f178c 	ldr	r1, [pc, #1932]	; 3a240c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1034>
  3a1c7c:	e1a00004 	mov	r0, r4
  3a1c80:	e284208c 	add	r2, r4, #140	; 0x8c
  3a1c84:	e08f1001 	add	r1, pc, r1
  3a1c88:	ebffa741 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1c8c:	e59f177c 	ldr	r1, [pc, #1916]	; 3a2410 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1038>
  3a1c90:	e1a00004 	mov	r0, r4
  3a1c94:	e2842090 	add	r2, r4, #144	; 0x90
  3a1c98:	e08f1001 	add	r1, pc, r1
  3a1c9c:	ebffa73c 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1ca0:	e59f176c 	ldr	r1, [pc, #1900]	; 3a2414 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x103c>
  3a1ca4:	e1a00004 	mov	r0, r4
  3a1ca8:	e284208f 	add	r2, r4, #143	; 0x8f
  3a1cac:	e08f1001 	add	r1, pc, r1
  3a1cb0:	ebffa737 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1cb4:	e2842064 	add	r2, r4, #100	; 0x64
  3a1cb8:	e1a00004 	mov	r0, r4
  3a1cbc:	e59d1010 	ldr	r1, [sp, #16]
  3a1cc0:	ebffa69a 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a1cc4:	e59d200c 	ldr	r2, [sp, #12]
  3a1cc8:	e28d0d22 	add	r0, sp, #2176	; 0x880
  3a1ccc:	e282100c 	add	r1, r2, #12	; 0xc
  3a1cd0:	eb232510 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a1cd4:	e1a03006 	mov	r3, r6
  3a1cd8:	e59d2880 	ldr	r2, [sp, #2176]
  3a1cdc:	e1a00004 	mov	r0, r4
  3a1ce0:	e59d1010 	ldr	r1, [sp, #16]
  3a1ce4:	ebffa790 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a1ce8:	e59d0880 	ldr	r0, [sp, #2176]
  3a1cec:	e28d1d23 	add	r1, sp, #2240	; 0x8c0
  3a1cf0:	e281100c 	add	r1, r1, #12	; 0xc
  3a1cf4:	e240000c 	sub	r0, r0, #12	; 0xc
  3a1cf8:	eb23309e 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a1cfc:	e59f1714 	ldr	r1, [pc, #1812]	; 3a2418 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1040>
  3a1d00:	e1a00004 	mov	r0, r4
  3a1d04:	e1a02005 	mov	r2, r5
  3a1d08:	e08f1001 	add	r1, pc, r1
  3a1d0c:	ebffa6ed 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a1d10:	e2842068 	add	r2, r4, #104	; 0x68
  3a1d14:	e1a00004 	mov	r0, r4
  3a1d18:	e59d1014 	ldr	r1, [sp, #20]
  3a1d1c:	ebffa683 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a1d20:	e59d3004 	ldr	r3, [sp, #4]
  3a1d24:	e28d0e87 	add	r0, sp, #2160	; 0x870
  3a1d28:	e283100c 	add	r1, r3, #12	; 0xc
  3a1d2c:	e280000c 	add	r0, r0, #12	; 0xc
  3a1d30:	eb2324f8 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a1d34:	e1a03006 	mov	r3, r6
  3a1d38:	e59d287c 	ldr	r2, [sp, #2172]
  3a1d3c:	e1a00004 	mov	r0, r4
  3a1d40:	e59d1014 	ldr	r1, [sp, #20]
  3a1d44:	ebffa778 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a1d48:	e59d087c 	ldr	r0, [sp, #2172]
  3a1d4c:	e28d1d23 	add	r1, sp, #2240	; 0x8c0
  3a1d50:	e2811008 	add	r1, r1, #8	; 0x8
  3a1d54:	e240000c 	sub	r0, r0, #12	; 0xc
  3a1d58:	eb233086 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a1d5c:	e59f16b8 	ldr	r1, [pc, #1720]	; 3a241c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1044>
  3a1d60:	e1a00004 	mov	r0, r4
  3a1d64:	e1a02005 	mov	r2, r5
  3a1d68:	e08f1001 	add	r1, pc, r1
  3a1d6c:	ebffa6d5 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a1d70:	e284206c 	add	r2, r4, #108	; 0x6c
  3a1d74:	e1a00004 	mov	r0, r4
  3a1d78:	e1a0100a 	mov	r1, sl
  3a1d7c:	ebffa66b 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a1d80:	e59dc038 	ldr	ip, [sp, #56]
  3a1d84:	e28d0e87 	add	r0, sp, #2160	; 0x870
  3a1d88:	e28c1004 	add	r1, ip, #4	; 0x4
  3a1d8c:	e2800008 	add	r0, r0, #8	; 0x8
  3a1d90:	eb2324e0 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a1d94:	e1a03006 	mov	r3, r6
  3a1d98:	e59d2878 	ldr	r2, [sp, #2168]
  3a1d9c:	e1a00004 	mov	r0, r4
  3a1da0:	e1a0100a 	mov	r1, sl
  3a1da4:	ebffa760 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a1da8:	e59d0878 	ldr	r0, [sp, #2168]
  3a1dac:	e28d1d23 	add	r1, sp, #2240	; 0x8c0
  3a1db0:	e2811004 	add	r1, r1, #4	; 0x4
  3a1db4:	e240000c 	sub	r0, r0, #12	; 0xc
  3a1db8:	eb23306e 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a1dbc:	e59f165c 	ldr	r1, [pc, #1628]	; 3a2420 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1048>
  3a1dc0:	e1a00004 	mov	r0, r4
  3a1dc4:	e1a02005 	mov	r2, r5
  3a1dc8:	e08f1001 	add	r1, pc, r1
  3a1dcc:	ebffa6bd 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a1dd0:	e2842070 	add	r2, r4, #112	; 0x70
  3a1dd4:	e1a00004 	mov	r0, r4
  3a1dd8:	e1a01009 	mov	r1, r9
  3a1ddc:	ebffa653 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a1de0:	e59de030 	ldr	lr, [sp, #48]
  3a1de4:	e28d0e87 	add	r0, sp, #2160	; 0x870
  3a1de8:	e28e1008 	add	r1, lr, #8	; 0x8
  3a1dec:	e2800004 	add	r0, r0, #4	; 0x4
  3a1df0:	eb2324c8 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a1df4:	e1a03006 	mov	r3, r6
  3a1df8:	e59d2874 	ldr	r2, [sp, #2164]
  3a1dfc:	e1a00004 	mov	r0, r4
  3a1e00:	e1a01009 	mov	r1, r9
  3a1e04:	ebffa748 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a1e08:	e59d0874 	ldr	r0, [sp, #2164]
  3a1e0c:	e28d1d23 	add	r1, sp, #2240	; 0x8c0
  3a1e10:	e240000c 	sub	r0, r0, #12	; 0xc
  3a1e14:	eb233057 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a1e18:	e59f1604 	ldr	r1, [pc, #1540]	; 3a2424 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x104c>
  3a1e1c:	e1a00004 	mov	r0, r4
  3a1e20:	e1a02005 	mov	r2, r5
  3a1e24:	e08f1001 	add	r1, pc, r1
  3a1e28:	ebffa6a6 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a1e2c:	e2842074 	add	r2, r4, #116	; 0x74
  3a1e30:	e1a00004 	mov	r0, r4
  3a1e34:	e1a0100b 	mov	r1, fp
  3a1e38:	ebffa63c 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a1e3c:	e59d2008 	ldr	r2, [sp, #8]
  3a1e40:	e28d0e87 	add	r0, sp, #2160	; 0x870
  3a1e44:	e282100c 	add	r1, r2, #12	; 0xc
  3a1e48:	eb2324b2 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a1e4c:	e1a03006 	mov	r3, r6
  3a1e50:	e59d2870 	ldr	r2, [sp, #2160]
  3a1e54:	e1a00004 	mov	r0, r4
  3a1e58:	e1a0100b 	mov	r1, fp
  3a1e5c:	ebffa732 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a1e60:	e59d0870 	ldr	r0, [sp, #2160]
  3a1e64:	e28d1e8b 	add	r1, sp, #2224	; 0x8b0
  3a1e68:	e281100c 	add	r1, r1, #12	; 0xc
  3a1e6c:	e240000c 	sub	r0, r0, #12	; 0xc
  3a1e70:	eb233040 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a1e74:	e59f15ac 	ldr	r1, [pc, #1452]	; 3a2428 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1050>
  3a1e78:	e1a02005 	mov	r2, r5
  3a1e7c:	e1a00004 	mov	r0, r4
  3a1e80:	e08f1001 	add	r1, pc, r1
  3a1e84:	ebffa68f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a1e88:	e594303c 	ldr	r3, [r4, #60]
  3a1e8c:	e59f1598 	ldr	r1, [pc, #1432]	; 3a242c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1054>
  3a1e90:	e1a00004 	mov	r0, r4
  3a1e94:	e593301c 	ldr	r3, [r3, #28]
  3a1e98:	e08f1001 	add	r1, pc, r1
  3a1e9c:	e584303c 	str	r3, [r4, #60]
  3a1ea0:	ebffa75e 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a1ea4:	e59f1584 	ldr	r1, [pc, #1412]	; 3a2430 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1058>
  3a1ea8:	e1a00004 	mov	r0, r4
  3a1eac:	e2842088 	add	r2, r4, #136	; 0x88
  3a1eb0:	e08f1001 	add	r1, pc, r1
  3a1eb4:	ebffa6b6 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1eb8:	e59f1574 	ldr	r1, [pc, #1396]	; 3a2434 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x105c>
  3a1ebc:	e1a00004 	mov	r0, r4
  3a1ec0:	e284208d 	add	r2, r4, #141	; 0x8d
  3a1ec4:	e08f1001 	add	r1, pc, r1
  3a1ec8:	ebffa6b1 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1ecc:	e2842078 	add	r2, r4, #120	; 0x78
  3a1ed0:	e1a00004 	mov	r0, r4
  3a1ed4:	e59d1018 	ldr	r1, [sp, #24]
  3a1ed8:	ebffa614 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a1edc:	e28d0e86 	add	r0, sp, #2144	; 0x860
  3a1ee0:	e59d102c 	ldr	r1, [sp, #44]
  3a1ee4:	e280000c 	add	r0, r0, #12	; 0xc
  3a1ee8:	eb23248a 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a1eec:	e1a03006 	mov	r3, r6
  3a1ef0:	e59d286c 	ldr	r2, [sp, #2156]
  3a1ef4:	e1a00004 	mov	r0, r4
  3a1ef8:	e59d1018 	ldr	r1, [sp, #24]
  3a1efc:	ebffa70a 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a1f00:	e59d086c 	ldr	r0, [sp, #2156]
  3a1f04:	e28d1e8b 	add	r1, sp, #2224	; 0x8b0
  3a1f08:	e2811008 	add	r1, r1, #8	; 0x8
  3a1f0c:	e240000c 	sub	r0, r0, #12	; 0xc
  3a1f10:	eb233018 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a1f14:	e59f151c 	ldr	r1, [pc, #1308]	; 3a2438 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1060>
  3a1f18:	e1a02005 	mov	r2, r5
  3a1f1c:	e1a00004 	mov	r0, r4
  3a1f20:	e08f1001 	add	r1, pc, r1
  3a1f24:	ebffa667 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a1f28:	e594303c 	ldr	r3, [r4, #60]
  3a1f2c:	e59f1508 	ldr	r1, [pc, #1288]	; 3a243c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1064>
  3a1f30:	e1a00004 	mov	r0, r4
  3a1f34:	e593301c 	ldr	r3, [r3, #28]
  3a1f38:	e08f1001 	add	r1, pc, r1
  3a1f3c:	e584303c 	str	r3, [r4, #60]
  3a1f40:	ebffa736 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a1f44:	e59f14f4 	ldr	r1, [pc, #1268]	; 3a2440 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1068>
  3a1f48:	e1a00004 	mov	r0, r4
  3a1f4c:	e2842089 	add	r2, r4, #137	; 0x89
  3a1f50:	e08f1001 	add	r1, pc, r1
  3a1f54:	ebffa68e 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1f58:	e59f14e4 	ldr	r1, [pc, #1252]	; 3a2444 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x106c>
  3a1f5c:	e1a00004 	mov	r0, r4
  3a1f60:	e284208e 	add	r2, r4, #142	; 0x8e
  3a1f64:	e08f1001 	add	r1, pc, r1
  3a1f68:	ebffa689 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1f6c:	e284207c 	add	r2, r4, #124	; 0x7c
  3a1f70:	e1a00004 	mov	r0, r4
  3a1f74:	e59d101c 	ldr	r1, [sp, #28]
  3a1f78:	ebffa5ec 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a1f7c:	e59d3034 	ldr	r3, [sp, #52]
  3a1f80:	e28d0e86 	add	r0, sp, #2144	; 0x860
  3a1f84:	e2831004 	add	r1, r3, #4	; 0x4
  3a1f88:	e2800008 	add	r0, r0, #8	; 0x8
  3a1f8c:	eb232461 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a1f90:	e1a03006 	mov	r3, r6
  3a1f94:	e59d2868 	ldr	r2, [sp, #2152]
  3a1f98:	e1a00004 	mov	r0, r4
  3a1f9c:	e59d101c 	ldr	r1, [sp, #28]
  3a1fa0:	ebffa6e1 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a1fa4:	e59d0868 	ldr	r0, [sp, #2152]
  3a1fa8:	e28d1e8b 	add	r1, sp, #2224	; 0x8b0
  3a1fac:	e2811004 	add	r1, r1, #4	; 0x4
  3a1fb0:	e240000c 	sub	r0, r0, #12	; 0xc
  3a1fb4:	eb232fef 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a1fb8:	e59f1488 	ldr	r1, [pc, #1160]	; 3a2448 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1070>
  3a1fbc:	e1a02005 	mov	r2, r5
  3a1fc0:	e1a00004 	mov	r0, r4
  3a1fc4:	e08f1001 	add	r1, pc, r1
  3a1fc8:	ebffa63e 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a1fcc:	e594303c 	ldr	r3, [r4, #60]
  3a1fd0:	e59f1474 	ldr	r1, [pc, #1140]	; 3a244c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1074>
  3a1fd4:	e1a00004 	mov	r0, r4
  3a1fd8:	e593301c 	ldr	r3, [r3, #28]
  3a1fdc:	e08f1001 	add	r1, pc, r1
  3a1fe0:	e584303c 	str	r3, [r4, #60]
  3a1fe4:	ebffa70d 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a1fe8:	e59f1460 	ldr	r1, [pc, #1120]	; 3a2450 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1078>
  3a1fec:	e1a00004 	mov	r0, r4
  3a1ff0:	e2842085 	add	r2, r4, #133	; 0x85
  3a1ff4:	e08f1001 	add	r1, pc, r1
  3a1ff8:	ebffa665 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a1ffc:	e59f1450 	ldr	r1, [pc, #1104]	; 3a2454 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x107c>
  3a2000:	e1a00004 	mov	r0, r4
  3a2004:	e284208a 	add	r2, r4, #138	; 0x8a
  3a2008:	e08f1001 	add	r1, pc, r1
  3a200c:	ebffa660 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a2010:	e2842058 	add	r2, r4, #88	; 0x58
  3a2014:	e1a00004 	mov	r0, r4
  3a2018:	e1a01007 	mov	r1, r7
  3a201c:	ebffa5c3 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a2020:	e59dc028 	ldr	ip, [sp, #40]
  3a2024:	e28d0e86 	add	r0, sp, #2144	; 0x860
  3a2028:	e28c1008 	add	r1, ip, #8	; 0x8
  3a202c:	e2800004 	add	r0, r0, #4	; 0x4
  3a2030:	eb232438 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a2034:	e59f341c 	ldr	r3, [pc, #1052]	; 3a2458 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1080>
  3a2038:	e59d2864 	ldr	r2, [sp, #2148]
  3a203c:	e1a01007 	mov	r1, r7
  3a2040:	e08f3003 	add	r3, pc, r3
  3a2044:	e1a00004 	mov	r0, r4
  3a2048:	ebffa6b7 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a204c:	e59d0864 	ldr	r0, [sp, #2148]
  3a2050:	e28d1e8b 	add	r1, sp, #2224	; 0x8b0
  3a2054:	e240000c 	sub	r0, r0, #12	; 0xc
  3a2058:	eb232fc6 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a205c:	e59f13f8 	ldr	r1, [pc, #1016]	; 3a245c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1084>
  3a2060:	e1a02005 	mov	r2, r5
  3a2064:	e1a00004 	mov	r0, r4
  3a2068:	e08f1001 	add	r1, pc, r1
  3a206c:	ebffa615 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a2070:	e594303c 	ldr	r3, [r4, #60]
  3a2074:	e59d003c 	ldr	r0, [sp, #60]
  3a2078:	e593301c 	ldr	r3, [r3, #28]
  3a207c:	e584303c 	str	r3, [r4, #60]
  3a2080:	eb231df6 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a2084:	e59d0048 	ldr	r0, [sp, #72]
  3a2088:	eb231df4 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a208c:	e59d0040 	ldr	r0, [sp, #64]
  3a2090:	eb231df2 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a2094:	e59d0008 	ldr	r0, [sp, #8]
  3a2098:	eb231df0 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a209c:	e59d0044 	ldr	r0, [sp, #68]
  3a20a0:	eb231dee 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a20a4:	e59d004c 	ldr	r0, [sp, #76]
  3a20a8:	eb231dec 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a20ac:	e59d0004 	ldr	r0, [sp, #4]
  3a20b0:	eb231dea 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a20b4:	e59d000c 	ldr	r0, [sp, #12]
  3a20b8:	eb231de8 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a20bc:	e59d0020 	ldr	r0, [sp, #32]
  3a20c0:	eb231de6 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a20c4:	e59d0024 	ldr	r0, [sp, #36]
  3a20c8:	eb231de4 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a20cc:	e1a00004 	mov	r0, r4
  3a20d0:	e28ddf41 	add	sp, sp, #260	; 0x104
  3a20d4:	e28ddb02 	add	sp, sp, #2048	; 0x800
  3a20d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3a20dc:	e59dc030 	ldr	ip, [sp, #48]
  3a20e0:	e28d7e89 	add	r7, sp, #2192	; 0x890
  3a20e4:	e2877004 	add	r7, r7, #4	; 0x4
  3a20e8:	e28c0004 	add	r0, ip, #4	; 0x4
  3a20ec:	eb230e7c 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a20f0:	e59f1368 	ldr	r1, [pc, #872]	; 3a2460 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1088>
  3a20f4:	e08f1001 	add	r1, pc, r1
  3a20f8:	eb23125a 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a20fc:	e59d38ac 	ldr	r3, [sp, #2220]
  3a2100:	e7952006 	ldr	r2, [r5, r6]
  3a2104:	e1a01303 	lsl	r1, r3, #6
  3a2108:	e5922010 	ldr	r2, [r2, #16]
  3a210c:	e0413183 	sub	r3, r1, r3, lsl #3
  3a2110:	e7921003 	ldr	r1, [r2, r3]
  3a2114:	eb231253 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a2118:	e59f1344 	ldr	r1, [pc, #836]	; 3a2464 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x108c>
  3a211c:	e08f1001 	add	r1, pc, r1
  3a2120:	eb231250 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a2124:	e5943070 	ldr	r3, [r4, #112]
  3a2128:	e28d1e8a 	add	r1, sp, #2208	; 0x8a0
  3a212c:	e3730001 	cmn	r3, #1	; 0x1
  3a2130:	e281100c 	add	r1, r1, #12	; 0xc
  3a2134:	059d38ac 	ldreq	r3, [sp, #2220]
  3a2138:	05843070 	streq	r3, [r4, #112]
  3a213c:	e59f3324 	ldr	r3, [pc, #804]	; 3a2468 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1090>
  3a2140:	e7950003 	ldr	r0, [r5, r3]
  3a2144:	eb014eac 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  3a2148:	e59d38ac 	ldr	r3, [sp, #2220]
  3a214c:	e7951006 	ldr	r1, [r5, r6]
  3a2150:	e28d2e8e 	add	r2, sp, #2272	; 0x8e0
  3a2154:	e2822008 	add	r2, r2, #8	; 0x8
  3a2158:	e1a00007 	mov	r0, r7
  3a215c:	e1a0c303 	lsl	ip, r3, #6
  3a2160:	e5911010 	ldr	r1, [r1, #16]
  3a2164:	e04c3183 	sub	r3, ip, r3, lsl #3
  3a2168:	e7911003 	ldr	r1, [r1, r3]
  3a216c:	eb014bb5 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3a2170:	e59f32f4 	ldr	r3, [pc, #756]	; 3a246c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1094>
  3a2174:	e1a01007 	mov	r1, r7
  3a2178:	e7950003 	ldr	r0, [r5, r3]
  3a217c:	eb015027 	bl	3f6220 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE9push_backERKS4_>
  3a2180:	e59f3328 	ldr	r3, [pc, #808]	; 3a24b0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10d8>
  3a2184:	e59d7894 	ldr	r7, [sp, #2196]
  3a2188:	e7953003 	ldr	r3, [r5, r3]
  3a218c:	e247700c 	sub	r7, r7, #12	; 0xc
  3a2190:	e1570003 	cmp	r7, r3
  3a2194:	0afffd49 	beq	3a16c0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x2e8>
  3a2198:	e2870008 	add	r0, r7, #8	; 0x8
  3a219c:	e3e01000 	mvn	r1, #0	; 0x0
  3a21a0:	eb23874e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a21a4:	e3500000 	cmp	r0, #0	; 0x0
  3a21a8:	cafffd44 	bgt	3a16c0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x2e8>
  3a21ac:	e3a01000 	mov	r1, #0	; 0x0
  3a21b0:	e1a00007 	mov	r0, r7
  3a21b4:	ebffa871 	bl	38c380 <_Z10CustomFreePvi>
  3a21b8:	e59d18ac 	ldr	r1, [sp, #2220]
  3a21bc:	eafffd76 	b	3a179c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x3c4>
  3a21c0:	e59d0038 	ldr	r0, [sp, #56]
  3a21c4:	e28d7e89 	add	r7, sp, #2192	; 0x890
  3a21c8:	eb230e45 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a21cc:	e59f129c 	ldr	r1, [pc, #668]	; 3a2470 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x1098>
  3a21d0:	e2877008 	add	r7, r7, #8	; 0x8
  3a21d4:	e08f1001 	add	r1, pc, r1
  3a21d8:	eb231222 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a21dc:	e59d38ac 	ldr	r3, [sp, #2220]
  3a21e0:	e7952006 	ldr	r2, [r5, r6]
  3a21e4:	e1a01303 	lsl	r1, r3, #6
  3a21e8:	e5922010 	ldr	r2, [r2, #16]
  3a21ec:	e0413183 	sub	r3, r1, r3, lsl #3
  3a21f0:	e7921003 	ldr	r1, [r2, r3]
  3a21f4:	eb23121b 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a21f8:	e59f1274 	ldr	r1, [pc, #628]	; 3a2474 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x109c>
  3a21fc:	e08f1001 	add	r1, pc, r1
  3a2200:	eb231218 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a2204:	e594306c 	ldr	r3, [r4, #108]
  3a2208:	e28d1e8a 	add	r1, sp, #2208	; 0x8a0
  3a220c:	e3730001 	cmn	r3, #1	; 0x1
  3a2210:	e281100c 	add	r1, r1, #12	; 0xc
  3a2214:	059d38ac 	ldreq	r3, [sp, #2220]
  3a2218:	0584306c 	streq	r3, [r4, #108]
  3a221c:	e59f3254 	ldr	r3, [pc, #596]	; 3a2478 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10a0>
  3a2220:	e7950003 	ldr	r0, [r5, r3]
  3a2224:	eb014e74 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  3a2228:	e59d38ac 	ldr	r3, [sp, #2220]
  3a222c:	e7951006 	ldr	r1, [r5, r6]
  3a2230:	e28d2e8e 	add	r2, sp, #2272	; 0x8e0
  3a2234:	e282200c 	add	r2, r2, #12	; 0xc
  3a2238:	e1a00007 	mov	r0, r7
  3a223c:	e1a0c303 	lsl	ip, r3, #6
  3a2240:	e5911010 	ldr	r1, [r1, #16]
  3a2244:	e04c3183 	sub	r3, ip, r3, lsl #3
  3a2248:	e7911003 	ldr	r1, [r1, r3]
  3a224c:	eb014b7d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3a2250:	e59f3224 	ldr	r3, [pc, #548]	; 3a247c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10a4>
  3a2254:	e1a01007 	mov	r1, r7
  3a2258:	e7950003 	ldr	r0, [r5, r3]
  3a225c:	eb014fef 	bl	3f6220 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE9push_backERKS4_>
  3a2260:	e59f3248 	ldr	r3, [pc, #584]	; 3a24b0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10d8>
  3a2264:	e59d7898 	ldr	r7, [sp, #2200]
  3a2268:	e7953003 	ldr	r3, [r5, r3]
  3a226c:	e247700c 	sub	r7, r7, #12	; 0xc
  3a2270:	e1570003 	cmp	r7, r3
  3a2274:	1affffc7 	bne	3a2198 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xdc0>
  3a2278:	e59d18ac 	ldr	r1, [sp, #2220]
  3a227c:	eafffd46 	b	3a179c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x3c4>
  3a2280:	e59d3004 	ldr	r3, [sp, #4]
  3a2284:	e28d7e89 	add	r7, sp, #2192	; 0x890
  3a2288:	e287700c 	add	r7, r7, #12	; 0xc
  3a228c:	e2830008 	add	r0, r3, #8	; 0x8
  3a2290:	eb230e13 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a2294:	e59f11e4 	ldr	r1, [pc, #484]	; 3a2480 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10a8>
  3a2298:	e08f1001 	add	r1, pc, r1
  3a229c:	eb2311f1 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a22a0:	e59d38ac 	ldr	r3, [sp, #2220]
  3a22a4:	e7952006 	ldr	r2, [r5, r6]
  3a22a8:	e1a01303 	lsl	r1, r3, #6
  3a22ac:	e5922010 	ldr	r2, [r2, #16]
  3a22b0:	e0413183 	sub	r3, r1, r3, lsl #3
  3a22b4:	e7921003 	ldr	r1, [r2, r3]
  3a22b8:	eb2311ea 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a22bc:	e59f11c0 	ldr	r1, [pc, #448]	; 3a2484 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10ac>
  3a22c0:	e08f1001 	add	r1, pc, r1
  3a22c4:	eb2311e7 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a22c8:	e5943068 	ldr	r3, [r4, #104]
  3a22cc:	e28d1e8a 	add	r1, sp, #2208	; 0x8a0
  3a22d0:	e3730001 	cmn	r3, #1	; 0x1
  3a22d4:	e281100c 	add	r1, r1, #12	; 0xc
  3a22d8:	059d38ac 	ldreq	r3, [sp, #2220]
  3a22dc:	05843068 	streq	r3, [r4, #104]
  3a22e0:	e59f31a0 	ldr	r3, [pc, #416]	; 3a2488 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10b0>
  3a22e4:	e7950003 	ldr	r0, [r5, r3]
  3a22e8:	eb014e43 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  3a22ec:	e59d38ac 	ldr	r3, [sp, #2220]
  3a22f0:	e7951006 	ldr	r1, [r5, r6]
  3a22f4:	e28d2e8f 	add	r2, sp, #2288	; 0x8f0
  3a22f8:	e1a00007 	mov	r0, r7
  3a22fc:	e1a0c303 	lsl	ip, r3, #6
  3a2300:	e5911010 	ldr	r1, [r1, #16]
  3a2304:	e04c3183 	sub	r3, ip, r3, lsl #3
  3a2308:	e7911003 	ldr	r1, [r1, r3]
  3a230c:	eb014b4d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3a2310:	e59f3174 	ldr	r3, [pc, #372]	; 3a248c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10b4>
  3a2314:	e1a01007 	mov	r1, r7
  3a2318:	e7950003 	ldr	r0, [r5, r3]
  3a231c:	eb014fbf 	bl	3f6220 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE9push_backERKS4_>
  3a2320:	e59f3188 	ldr	r3, [pc, #392]	; 3a24b0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10d8>
  3a2324:	e59d789c 	ldr	r7, [sp, #2204]
  3a2328:	e7953003 	ldr	r3, [r5, r3]
  3a232c:	e247700c 	sub	r7, r7, #12	; 0xc
  3a2330:	e1570003 	cmp	r7, r3
  3a2334:	1affff97 	bne	3a2198 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xdc0>
  3a2338:	e59d18ac 	ldr	r1, [sp, #2220]
  3a233c:	eafffd16 	b	3a179c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x3c4>
  3a2340:	00ae40ac 	.word	0x00ae40ac
  3a2344:	00001ce0 	.word	0x00001ce0
  3a2348:	0098a39c 	.word	0x0098a39c
  3a234c:	00003600 	.word	0x00003600
  3a2350:	00a06460 	.word	0x00a06460
  3a2354:	00a06378 	.word	0x00a06378
  3a2358:	009b034c 	.word	0x009b034c
  3a235c:	00a06450 	.word	0x00a06450
  3a2360:	009b033c 	.word	0x009b033c
  3a2364:	009b0244 	.word	0x009b0244
  3a2368:	00a06300 	.word	0x00a06300
  3a236c:	009b01cc 	.word	0x009b01cc
  3a2370:	00003260 	.word	0x00003260
  3a2374:	000009f8 	.word	0x000009f8
  3a2378:	00989e1c 	.word	0x00989e1c
  3a237c:	000049e8 	.word	0x000049e8
  3a2380:	00a061f8 	.word	0x00a061f8
  3a2384:	009b00ac 	.word	0x009b00ac
  3a2388:	00a0619c 	.word	0x00a0619c
  3a238c:	009b0050 	.word	0x009b0050
  3a2390:	00a06140 	.word	0x00a06140
  3a2394:	009afff4 	.word	0x009afff4
  3a2398:	00a060e4 	.word	0x00a060e4
  3a239c:	009aff98 	.word	0x009aff98
  3a23a0:	00a06088 	.word	0x00a06088
  3a23a4:	009aff3c 	.word	0x009aff3c
  3a23a8:	00a0602c 	.word	0x00a0602c
  3a23ac:	009afedc 	.word	0x009afedc
  3a23b0:	00989bec 	.word	0x00989bec
  3a23b4:	009d2aac 	.word	0x009d2aac
  3a23b8:	000029f4 	.word	0x000029f4
  3a23bc:	00989bd4 	.word	0x00989bd4
  3a23c0:	00989bc8 	.word	0x00989bc8
  3a23c4:	00989ba0 	.word	0x00989ba0
  3a23c8:	00989bf4 	.word	0x00989bf4
  3a23cc:	009abf9c 	.word	0x009abf9c
  3a23d0:	00989898 	.word	0x00989898
  3a23d4:	00989bd4 	.word	0x00989bd4
  3a23d8:	00989bdc 	.word	0x00989bdc
  3a23dc:	00989b08 	.word	0x00989b08
  3a23e0:	009af914 	.word	0x009af914
  3a23e4:	00989af4 	.word	0x00989af4
  3a23e8:	009a630c 	.word	0x009a630c
  3a23ec:	00989ae8 	.word	0x00989ae8
  3a23f0:	00989bc0 	.word	0x00989bc0
  3a23f4:	00989bdc 	.word	0x00989bdc
  3a23f8:	00003e14 	.word	0x00003e14
  3a23fc:	00989a6c 	.word	0x00989a6c
  3a2400:	00989a1c 	.word	0x00989a1c
  3a2404:	0098b1c4 	.word	0x0098b1c4
  3a2408:	009899f8 	.word	0x009899f8
  3a240c:	009899f4 	.word	0x009899f4
  3a2410:	009899f4 	.word	0x009899f4
  3a2414:	009899f4 	.word	0x009899f4
  3a2418:	009899b8 	.word	0x009899b8
  3a241c:	00989964 	.word	0x00989964
  3a2420:	0098991c 	.word	0x0098991c
  3a2424:	009898e0 	.word	0x009898e0
  3a2428:	00989894 	.word	0x00989894
  3a242c:	009af44c 	.word	0x009af44c
  3a2430:	00989870 	.word	0x00989870
  3a2434:	0098986c 	.word	0x0098986c
  3a2438:	00989824 	.word	0x00989824
  3a243c:	0098b934 	.word	0x0098b934
  3a2440:	00989800 	.word	0x00989800
  3a2444:	009897f8 	.word	0x009897f8
  3a2448:	009897b4 	.word	0x009897b4
  3a244c:	009897a8 	.word	0x009897a8
  3a2450:	00989798 	.word	0x00989798
  3a2454:	0098978c 	.word	0x0098978c
  3a2458:	00989768 	.word	0x00989768
  3a245c:	00989770 	.word	0x00989770
  3a2460:	00a05908 	.word	0x00a05908
  3a2464:	009af7d4 	.word	0x009af7d4
  3a2468:	000016a4 	.word	0x000016a4
  3a246c:	00003e10 	.word	0x00003e10
  3a2470:	00a05828 	.word	0x00a05828
  3a2474:	009af6f4 	.word	0x009af6f4
  3a2478:	000025ac 	.word	0x000025ac
  3a247c:	000024c0 	.word	0x000024c0
  3a2480:	00a05764 	.word	0x00a05764
  3a2484:	009af630 	.word	0x009af630
  3a2488:	00001e1c 	.word	0x00001e1c
  3a248c:	00002ff0 	.word	0x00002ff0
  3a2490:	00a05524 	.word	0x00a05524
  3a2494:	009af3f0 	.word	0x009af3f0
  3a2498:	00001720 	.word	0x00001720
  3a249c:	00002364 	.word	0x00002364
  3a24a0:	00a05464 	.word	0x00a05464
  3a24a4:	009af330 	.word	0x009af330
  3a24a8:	000049dc 	.word	0x000049dc
  3a24ac:	00003de4 	.word	0x00003de4
  3a24b0:	000041b8 	.word	0x000041b8
  3a24b4:	00a05300 	.word	0x00a05300
  3a24b8:	009af1cc 	.word	0x009af1cc
  3a24bc:	000033b0 	.word	0x000033b0
  3a24c0:	00003428 	.word	0x00003428
  3a24c4:	e59d200c 	ldr	r2, [sp, #12]
  3a24c8:	e28d7e8a 	add	r7, sp, #2208	; 0x8a0
  3a24cc:	e2820008 	add	r0, r2, #8	; 0x8
  3a24d0:	eb230d83 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a24d4:	e51f104c 	ldr	r1, [pc, #-76]	; 3a2490 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10b8>
  3a24d8:	e08f1001 	add	r1, pc, r1
  3a24dc:	eb231161 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a24e0:	e59d38ac 	ldr	r3, [sp, #2220]
  3a24e4:	e7952006 	ldr	r2, [r5, r6]
  3a24e8:	e1a01303 	lsl	r1, r3, #6
  3a24ec:	e5922010 	ldr	r2, [r2, #16]
  3a24f0:	e0413183 	sub	r3, r1, r3, lsl #3
  3a24f4:	e7921003 	ldr	r1, [r2, r3]
  3a24f8:	eb23115a 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a24fc:	e51f1070 	ldr	r1, [pc, #-112]	; 3a2494 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10bc>
  3a2500:	e08f1001 	add	r1, pc, r1
  3a2504:	eb231157 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a2508:	e5943064 	ldr	r3, [r4, #100]
  3a250c:	e28d1e8a 	add	r1, sp, #2208	; 0x8a0
  3a2510:	e3730001 	cmn	r3, #1	; 0x1
  3a2514:	e281100c 	add	r1, r1, #12	; 0xc
  3a2518:	059d38ac 	ldreq	r3, [sp, #2220]
  3a251c:	05843064 	streq	r3, [r4, #100]
  3a2520:	e51f3090 	ldr	r3, [pc, #-144]	; 3a2498 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10c0>
  3a2524:	e7950003 	ldr	r0, [r5, r3]
  3a2528:	eb014db3 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  3a252c:	e59d38ac 	ldr	r3, [sp, #2220]
  3a2530:	e7951006 	ldr	r1, [r5, r6]
  3a2534:	e28d2e8f 	add	r2, sp, #2288	; 0x8f0
  3a2538:	e2822004 	add	r2, r2, #4	; 0x4
  3a253c:	e1a00007 	mov	r0, r7
  3a2540:	e1a0c303 	lsl	ip, r3, #6
  3a2544:	e5911010 	ldr	r1, [r1, #16]
  3a2548:	e04c3183 	sub	r3, ip, r3, lsl #3
  3a254c:	e7911003 	ldr	r1, [r1, r3]
  3a2550:	eb014abc 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3a2554:	e51f30c0 	ldr	r3, [pc, #-192]	; 3a249c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10c4>
  3a2558:	e1a01007 	mov	r1, r7
  3a255c:	e7950003 	ldr	r0, [r5, r3]
  3a2560:	eb014f2e 	bl	3f6220 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE9push_backERKS4_>
  3a2564:	e51f30bc 	ldr	r3, [pc, #-188]	; 3a24b0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10d8>
  3a2568:	e59d78a0 	ldr	r7, [sp, #2208]
  3a256c:	e7953003 	ldr	r3, [r5, r3]
  3a2570:	e247700c 	sub	r7, r7, #12	; 0xc
  3a2574:	e1570003 	cmp	r7, r3
  3a2578:	1affff06 	bne	3a2198 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xdc0>
  3a257c:	e59d18ac 	ldr	r1, [sp, #2220]
  3a2580:	eafffc85 	b	3a179c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x3c4>
  3a2584:	e59de008 	ldr	lr, [sp, #8]
  3a2588:	e28d7e89 	add	r7, sp, #2192	; 0x890
  3a258c:	e28e0008 	add	r0, lr, #8	; 0x8
  3a2590:	eb230d53 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a2594:	e51f10fc 	ldr	r1, [pc, #-252]	; 3a24a0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10c8>
  3a2598:	e08f1001 	add	r1, pc, r1
  3a259c:	eb231131 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a25a0:	e59d38ac 	ldr	r3, [sp, #2220]
  3a25a4:	e7952006 	ldr	r2, [r5, r6]
  3a25a8:	e1a01303 	lsl	r1, r3, #6
  3a25ac:	e5922010 	ldr	r2, [r2, #16]
  3a25b0:	e0413183 	sub	r3, r1, r3, lsl #3
  3a25b4:	e7921003 	ldr	r1, [r2, r3]
  3a25b8:	eb23112a 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a25bc:	e51f1120 	ldr	r1, [pc, #-288]	; 3a24a4 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10cc>
  3a25c0:	e08f1001 	add	r1, pc, r1
  3a25c4:	eb231127 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a25c8:	e5943074 	ldr	r3, [r4, #116]
  3a25cc:	e28d1e8a 	add	r1, sp, #2208	; 0x8a0
  3a25d0:	e3730001 	cmn	r3, #1	; 0x1
  3a25d4:	e281100c 	add	r1, r1, #12	; 0xc
  3a25d8:	059d38ac 	ldreq	r3, [sp, #2220]
  3a25dc:	05843074 	streq	r3, [r4, #116]
  3a25e0:	e51f3140 	ldr	r3, [pc, #-320]	; 3a24a8 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10d0>
  3a25e4:	e7950003 	ldr	r0, [r5, r3]
  3a25e8:	eb014d83 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  3a25ec:	e59d38ac 	ldr	r3, [sp, #2220]
  3a25f0:	e7951006 	ldr	r1, [r5, r6]
  3a25f4:	e28d2e8e 	add	r2, sp, #2272	; 0x8e0
  3a25f8:	e2822004 	add	r2, r2, #4	; 0x4
  3a25fc:	e1a00007 	mov	r0, r7
  3a2600:	e1a0c303 	lsl	ip, r3, #6
  3a2604:	e5911010 	ldr	r1, [r1, #16]
  3a2608:	e04c3183 	sub	r3, ip, r3, lsl #3
  3a260c:	e7911003 	ldr	r1, [r1, r3]
  3a2610:	eb014a8c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3a2614:	e51f3170 	ldr	r3, [pc, #-368]	; 3a24ac <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10d4>
  3a2618:	e1a01007 	mov	r1, r7
  3a261c:	e7950003 	ldr	r0, [r5, r3]
  3a2620:	eb014efe 	bl	3f6220 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE9push_backERKS4_>
  3a2624:	e51f317c 	ldr	r3, [pc, #-380]	; 3a24b0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10d8>
  3a2628:	e59d7890 	ldr	r7, [sp, #2192]
  3a262c:	e7953003 	ldr	r3, [r5, r3]
  3a2630:	e247700c 	sub	r7, r7, #12	; 0xc
  3a2634:	e1570003 	cmp	r7, r3
  3a2638:	1afffed6 	bne	3a2198 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0xdc0>
  3a263c:	e59d18ac 	ldr	r1, [sp, #2220]
  3a2640:	eafffc55 	b	3a179c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x3c4>
  3a2644:	e59d0034 	ldr	r0, [sp, #52]
  3a2648:	eb230d25 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a264c:	e1a0100b 	mov	r1, fp
  3a2650:	eb231104 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a2654:	e59d38ac 	ldr	r3, [sp, #2220]
  3a2658:	e7952006 	ldr	r2, [r5, r6]
  3a265c:	e1a01303 	lsl	r1, r3, #6
  3a2660:	e5922010 	ldr	r2, [r2, #16]
  3a2664:	e0413183 	sub	r3, r1, r3, lsl #3
  3a2668:	e7921003 	ldr	r1, [r2, r3]
  3a266c:	eb2310fd 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a2670:	e59d1000 	ldr	r1, [sp]
  3a2674:	eb2310fb 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a2678:	e594307c 	ldr	r3, [r4, #124]
  3a267c:	e3730001 	cmn	r3, #1	; 0x1
  3a2680:	1afffc0e 	bne	3a16c0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x2e8>
  3a2684:	e59d18ac 	ldr	r1, [sp, #2220]
  3a2688:	e584107c 	str	r1, [r4, #124]
  3a268c:	eafffc42 	b	3a179c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x3c4>
  3a2690:	e59d3028 	ldr	r3, [sp, #40]
  3a2694:	e2830004 	add	r0, r3, #4	; 0x4
  3a2698:	eb230d11 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a269c:	e1a01008 	mov	r1, r8
  3a26a0:	eb2310f0 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a26a4:	e59d38ac 	ldr	r3, [sp, #2220]
  3a26a8:	e7952006 	ldr	r2, [r5, r6]
  3a26ac:	e1a01303 	lsl	r1, r3, #6
  3a26b0:	e5922010 	ldr	r2, [r2, #16]
  3a26b4:	e0413183 	sub	r3, r1, r3, lsl #3
  3a26b8:	e7921003 	ldr	r1, [r2, r3]
  3a26bc:	eb2310e9 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a26c0:	e1a0100a 	mov	r1, sl
  3a26c4:	eb2310e7 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a26c8:	e5943058 	ldr	r3, [r4, #88]
  3a26cc:	e3730001 	cmn	r3, #1	; 0x1
  3a26d0:	1afffbfa 	bne	3a16c0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x2e8>
  3a26d4:	e59d18ac 	ldr	r1, [sp, #2220]
  3a26d8:	e5841058 	str	r1, [r4, #88]
  3a26dc:	eafffc2e 	b	3a179c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x3c4>
  3a26e0:	e59d18ac 	ldr	r1, [sp, #2220]
  3a26e4:	e5841078 	str	r1, [r4, #120]
  3a26e8:	eafffc2b 	b	3a179c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x3c4>
  3a26ec:	e59de024 	ldr	lr, [sp, #36]
  3a26f0:	e28e0008 	add	r0, lr, #8	; 0x8
  3a26f4:	eb230cfa 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a26f8:	e51f124c 	ldr	r1, [pc, #-588]	; 3a24b4 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10dc>
  3a26fc:	e08f1001 	add	r1, pc, r1
  3a2700:	eb2310d8 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a2704:	e59d38ac 	ldr	r3, [sp, #2220]
  3a2708:	e7952006 	ldr	r2, [r5, r6]
  3a270c:	e1a01303 	lsl	r1, r3, #6
  3a2710:	e5922010 	ldr	r2, [r2, #16]
  3a2714:	e0413183 	sub	r3, r1, r3, lsl #3
  3a2718:	e7921003 	ldr	r1, [r2, r3]
  3a271c:	eb2310d1 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a2720:	e51f1270 	ldr	r1, [pc, #-624]	; 3a24b8 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10e0>
  3a2724:	e08f1001 	add	r1, pc, r1
  3a2728:	eb2310ce 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  3a272c:	e594305c 	ldr	r3, [r4, #92]
  3a2730:	e3730001 	cmn	r3, #1	; 0x1
  3a2734:	059d38ac 	ldreq	r3, [sp, #2220]
  3a2738:	0584305c 	streq	r3, [r4, #92]
  3a273c:	e51f3288 	ldr	r3, [pc, #-648]	; 3a24bc <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10e4>
  3a2740:	e28d1e8a 	add	r1, sp, #2208	; 0x8a0
  3a2744:	e281100c 	add	r1, r1, #12	; 0xc
  3a2748:	e28d7e8a 	add	r7, sp, #2208	; 0x8a0
  3a274c:	e2877004 	add	r7, r7, #4	; 0x4
  3a2750:	e7950003 	ldr	r0, [r5, r3]
  3a2754:	eb014d28 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  3a2758:	e59d38ac 	ldr	r3, [sp, #2220]
  3a275c:	e7951006 	ldr	r1, [r5, r6]
  3a2760:	e28d2e8f 	add	r2, sp, #2288	; 0x8f0
  3a2764:	e2822008 	add	r2, r2, #8	; 0x8
  3a2768:	e1a00007 	mov	r0, r7
  3a276c:	e1a0c303 	lsl	ip, r3, #6
  3a2770:	e5911010 	ldr	r1, [r1, #16]
  3a2774:	e04c3183 	sub	r3, ip, r3, lsl #3
  3a2778:	e7911003 	ldr	r1, [r1, r3]
  3a277c:	eb014a31 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3a2780:	e51f32c8 	ldr	r3, [pc, #-712]	; 3a24c0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x10e8>
  3a2784:	e1a01007 	mov	r1, r7
  3a2788:	e7950003 	ldr	r0, [r5, r3]
  3a278c:	eb014ea3 	bl	3f6220 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE9push_backERKS4_>
  3a2790:	e59d08a4 	ldr	r0, [sp, #2212]
  3a2794:	e28d1e8d 	add	r1, sp, #2256	; 0x8d0
  3a2798:	e281100c 	add	r1, r1, #12	; 0xc
  3a279c:	e240000c 	sub	r0, r0, #12	; 0xc
  3a27a0:	eb018a2e 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3a27a4:	e59d18ac 	ldr	r1, [sp, #2220]
  3a27a8:	eafffbfb 	b	3a179c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x3c4>
  3a27ac:	e5983000 	ldr	r3, [r8]
  3a27b0:	e513300c 	ldr	r3, [r3, #-12]
  3a27b4:	e0883003 	add	r3, r8, r3
  3a27b8:	e1a00003 	mov	r0, r3
  3a27bc:	e5931014 	ldr	r1, [r3, #20]
  3a27c0:	e3811001 	orr	r1, r1, #1	; 0x1
  3a27c4:	eb2297f2 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  3a27c8:	eafffc8d 	b	3a1a04 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x62c>
  3a27cc:	e5983000 	ldr	r3, [r8]
  3a27d0:	e513300c 	ldr	r3, [r3, #-12]
  3a27d4:	e0883003 	add	r3, r8, r3
  3a27d8:	e1a00003 	mov	r0, r3
  3a27dc:	e5931014 	ldr	r1, [r3, #20]
  3a27e0:	e3811001 	orr	r1, r1, #1	; 0x1
  3a27e4:	eb2297ea 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  3a27e8:	eafffc12 	b	3a1838 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x460>
  3a27ec:	e5983000 	ldr	r3, [r8]
  3a27f0:	e513300c 	ldr	r3, [r3, #-12]
  3a27f4:	e0883003 	add	r3, r8, r3
  3a27f8:	e1a00003 	mov	r0, r3
  3a27fc:	e5931014 	ldr	r1, [r3, #20]
  3a2800:	e3811001 	orr	r1, r1, #1	; 0x1
  3a2804:	eb2297e2 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  3a2808:	eafffc21 	b	3a1894 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x4bc>
  3a280c:	e5983000 	ldr	r3, [r8]
  3a2810:	e513300c 	ldr	r3, [r3, #-12]
  3a2814:	e0883003 	add	r3, r8, r3
  3a2818:	e1a00003 	mov	r0, r3
  3a281c:	e5931014 	ldr	r1, [r3, #20]
  3a2820:	e3811001 	orr	r1, r1, #1	; 0x1
  3a2824:	eb2297da 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  3a2828:	eafffc30 	b	3a18f0 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x518>
  3a282c:	e5983000 	ldr	r3, [r8]
  3a2830:	e513300c 	ldr	r3, [r3, #-12]
  3a2834:	e0883003 	add	r3, r8, r3
  3a2838:	e1a00003 	mov	r0, r3
  3a283c:	e5931014 	ldr	r1, [r3, #20]
  3a2840:	e3811001 	orr	r1, r1, #1	; 0x1
  3a2844:	eb2297d2 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  3a2848:	eafffc3f 	b	3a194c <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x574>
  3a284c:	e5983000 	ldr	r3, [r8]
  3a2850:	e513300c 	ldr	r3, [r3, #-12]
  3a2854:	e0883003 	add	r3, r8, r3
  3a2858:	e1a00003 	mov	r0, r3
  3a285c:	e5931014 	ldr	r1, [r3, #20]
  3a2860:	e3811001 	orr	r1, r1, #1	; 0x1
  3a2864:	eb2297ca 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  3a2868:	eafffc4e 	b	3a19a8 <_ZN11SpawnDebugsC1EPN6glitch7IDeviceE+0x5d0>
