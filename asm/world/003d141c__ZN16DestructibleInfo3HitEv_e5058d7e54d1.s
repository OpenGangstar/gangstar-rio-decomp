/* _ZN16DestructibleInfo3HitEv
 * DestructibleInfo::Hit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31197
 * Address: 0x003d141c  Size: 0x2a0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31197
 * Status: analysis listing
 */

003d141c <_ZN16DestructibleInfo3HitEv>:
  3d141c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d1420:	e1a05000 	mov	r5, r0
  3d1424:	e590001c 	ldr	r0, [r0, #28]
  3d1428:	e24dd034 	sub	sp, sp, #52	; 0x34
  3d142c:	e3500000 	cmp	r0, #0	; 0x0
  3d1430:	0a00000e 	beq	3d1470 <_ZN16DestructibleInfo3HitEv+0x54>
  3d1434:	eb057272 	bl	52de04 <_ZN11SSegmentExt3HitEv>
  3d1438:	e595301c 	ldr	r3, [r5, #28]
  3d143c:	e3a04000 	mov	r4, #0	; 0x0
  3d1440:	e5835020 	str	r5, [r3, #32]
  3d1444:	e595301c 	ldr	r3, [r5, #28]
  3d1448:	e5854024 	str	r4, [r5, #36]
  3d144c:	e1d320f2 	ldrsh	r2, [r3, #2]
  3d1450:	e3120020 	tst	r2, #32	; 0x20
  3d1454:	1a00000a 	bne	3d1484 <_ZN16DestructibleInfo3HitEv+0x68>
  3d1458:	e5933014 	ldr	r3, [r3, #20]
  3d145c:	e3a02001 	mov	r2, #1	; 0x1
  3d1460:	e5852024 	str	r2, [r5, #36]
  3d1464:	e5853028 	str	r3, [r5, #40]
  3d1468:	e1a00005 	mov	r0, r5
  3d146c:	ebfffc13 	bl	3d04c0 <_ZN16DestructibleInfo14BackupGeometryEv>
  3d1470:	e5950024 	ldr	r0, [r5, #36]
  3d1474:	e2500000 	subs	r0, r0, #0	; 0x0
  3d1478:	13a00001 	movne	r0, #1	; 0x1
  3d147c:	e28dd034 	add	sp, sp, #52	; 0x34
  3d1480:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d1484:	eb0072b9 	bl	3edf70 <_Z26getCurrentLodStreamingAlgov>
  3d1488:	e3500000 	cmp	r0, #0	; 0x0
  3d148c:	e58d0004 	str	r0, [sp, #4]
  3d1490:	0afffff9 	beq	3d147c <_ZN16DestructibleInfo3HitEv+0x60>
  3d1494:	e595301c 	ldr	r3, [r5, #28]
  3d1498:	e28d102c 	add	r1, sp, #44	; 0x2c
  3d149c:	e58d101c 	str	r1, [sp, #28]
  3d14a0:	e1a00001 	mov	r0, r1
  3d14a4:	e5933010 	ldr	r3, [r3, #16]
  3d14a8:	e1a01003 	mov	r1, r3
  3d14ac:	e5853020 	str	r3, [r5, #32]
  3d14b0:	eb057434 	bl	52e588 <_ZN15AutoLockSegmentC1EPN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE>
  3d14b4:	e595301c 	ldr	r3, [r5, #28]
  3d14b8:	e59d2004 	ldr	r2, [sp, #4]
  3d14bc:	e28d0020 	add	r0, sp, #32	; 0x20
  3d14c0:	e5933024 	ldr	r3, [r3, #36]
  3d14c4:	e282102c 	add	r1, r2, #44	; 0x2c
  3d14c8:	e28d2028 	add	r2, sp, #40	; 0x28
  3d14cc:	e58d3028 	str	r3, [sp, #40]
  3d14d0:	eb00d231 	bl	405d9c <_ZN5boost13unordered_mapIjPN6glitch5scene13CLODStreamingINS2_18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS2_25SProactiveMemoryAllocatorEEES5_S5_28GroupExtraDataHandlingPolicy26LodExtraDataHandlingPolicyE9SLODStateENS_4hashIjEESt8equal_toIjENS1_4core10SAllocatorISt4pairIKjSD_ELNS1_6memory13E_MEMORY_HINTE0EEEE4findERSL_>
  3d14d4:	e59d3004 	ldr	r3, [sp, #4]
  3d14d8:	e59d0024 	ldr	r0, [sp, #36]
  3d14dc:	e5932044 	ldr	r2, [r3, #68]
  3d14e0:	e5933040 	ldr	r3, [r3, #64]
  3d14e4:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3d14e8:	e1500003 	cmp	r0, r3
  3d14ec:	0a00005f 	beq	3d1670 <_ZN16DestructibleInfo3HitEv+0x254>
  3d14f0:	eb00fb0b 	bl	410124 <_ZN5boost16unordered_detail27hash_table_data_unique_keysIN6glitch4core10SAllocatorISt4pairIKjPNS2_5scene13CLODStreamingINS7_18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS7_25SProactiveMemoryAllocatorEEESA_SA_28GroupExtraDataHandlingPolicy26LodExtraDataHandlingPolicyE9SLODStateEELNS2_6memory13E_MEMORY_HINTE0EEEE9get_valueEPNSN_6bucketE>
  3d14f4:	e5903004 	ldr	r3, [r0, #4]
  3d14f8:	e293100c 	adds	r1, r3, #12	; 0xc
  3d14fc:	e58d100c 	str	r1, [sp, #12]
  3d1500:	0a00005a 	beq	3d1670 <_ZN16DestructibleInfo3HitEv+0x254>
  3d1504:	e593302c 	ldr	r3, [r3, #44]
  3d1508:	e3530000 	cmp	r3, #0	; 0x0
  3d150c:	0a000057 	beq	3d1670 <_ZN16DestructibleInfo3HitEv+0x254>
  3d1510:	e59f3198 	ldr	r3, [pc, #408]	; 3d16b0 <_ZN16DestructibleInfo3HitEv+0x294>
  3d1514:	e1a07001 	mov	r7, r1
  3d1518:	e58d4008 	str	r4, [sp, #8]
  3d151c:	e08f3003 	add	r3, pc, r3
  3d1520:	e58d3010 	str	r3, [sp, #16]
  3d1524:	e59f3188 	ldr	r3, [pc, #392]	; 3d16b4 <_ZN16DestructibleInfo3HitEv+0x298>
  3d1528:	e08f3003 	add	r3, pc, r3
  3d152c:	e58d3014 	str	r3, [sp, #20]
  3d1530:	e59f3180 	ldr	r3, [pc, #384]	; 3d16b8 <_ZN16DestructibleInfo3HitEv+0x29c>
  3d1534:	e08f3003 	add	r3, pc, r3
  3d1538:	e58d3018 	str	r3, [sp, #24]
  3d153c:	e5972028 	ldr	r2, [r7, #40]
  3d1540:	e3043ec5 	movw	r3, #20165	; 0x4ec5
  3d1544:	e597102c 	ldr	r1, [r7, #44]
  3d1548:	e34c34ec 	movt	r3, #50412	; 0xc4ec
  3d154c:	e0621001 	rsb	r1, r2, r1
  3d1550:	e1a01141 	asr	r1, r1, #2
  3d1554:	e0010193 	mul	r1, r3, r1
  3d1558:	e3510000 	cmp	r1, #0	; 0x0
  3d155c:	13a06000 	movne	r6, #0	; 0x0
  3d1560:	11a08006 	movne	r8, r6
  3d1564:	0a000036 	beq	3d1644 <_ZN16DestructibleInfo3HitEv+0x228>
  3d1568:	e5953020 	ldr	r3, [r5, #32]
  3d156c:	e7921006 	ldr	r1, [r2, r6]
  3d1570:	e1a00003 	mov	r0, r3
  3d1574:	e5933000 	ldr	r3, [r3]
  3d1578:	e1a0e00f 	mov	lr, pc
  3d157c:	e593f048 	ldr	pc, [r3, #72]
  3d1580:	e3500000 	cmp	r0, #0	; 0x0
  3d1584:	0a000023 	beq	3d1618 <_ZN16DestructibleInfo3HitEv+0x1fc>
  3d1588:	e5953024 	ldr	r3, [r5, #36]
  3d158c:	e3530007 	cmp	r3, #7	; 0x7
  3d1590:	8a000005 	bhi	3d15ac <_ZN16DestructibleInfo3HitEv+0x190>
  3d1594:	e5972028 	ldr	r2, [r7, #40]
  3d1598:	e2833001 	add	r3, r3, #1	; 0x1
  3d159c:	e0831103 	add	r1, r3, r3, lsl #2
  3d15a0:	e7922006 	ldr	r2, [r2, r6]
  3d15a4:	e7852181 	str	r2, [r5, r1, lsl #3]
  3d15a8:	e5853024 	str	r3, [r5, #36]
  3d15ac:	e59d2004 	ldr	r2, [sp, #4]
  3d15b0:	e595301c 	ldr	r3, [r5, #28]
  3d15b4:	e592b044 	ldr	fp, [r2, #68]
  3d15b8:	e593a024 	ldr	sl, [r3, #36]
  3d15bc:	e1a0100b 	mov	r1, fp
  3d15c0:	e5929040 	ldr	r9, [r2, #64]
  3d15c4:	e1a0000a 	mov	r0, sl
  3d15c8:	ebfebfd2 	bl	381518 <__aeabi_uidivmod>
  3d15cc:	e7994101 	ldr	r4, [r9, r1, lsl #2]
  3d15d0:	e3540000 	cmp	r4, #0	; 0x0
  3d15d4:	0a000005 	beq	3d15f0 <_ZN16DestructibleInfo3HitEv+0x1d4>
  3d15d8:	e5143008 	ldr	r3, [r4, #-8]
  3d15dc:	e15a0003 	cmp	sl, r3
  3d15e0:	0a00002a 	beq	3d1690 <_ZN16DestructibleInfo3HitEv+0x274>
  3d15e4:	e5944000 	ldr	r4, [r4]
  3d15e8:	e3540000 	cmp	r4, #0	; 0x0
  3d15ec:	1afffff9 	bne	3d15d8 <_ZN16DestructibleInfo3HitEv+0x1bc>
  3d15f0:	e799410b 	ldr	r4, [r9, fp, lsl #2]
  3d15f4:	e1a03004 	mov	r3, r4
  3d15f8:	e1540003 	cmp	r4, r3
  3d15fc:	0a000005 	beq	3d1618 <_ZN16DestructibleInfo3HitEv+0x1fc>
  3d1600:	e3540000 	cmp	r4, #0	; 0x0
  3d1604:	12444008 	subne	r4, r4, #8	; 0x8
  3d1608:	0a000022 	beq	3d1698 <_ZN16DestructibleInfo3HitEv+0x27c>
  3d160c:	e5943004 	ldr	r3, [r4, #4]
  3d1610:	e59d1008 	ldr	r1, [sp, #8]
  3d1614:	e5c310d0 	strb	r1, [r3, #208]
  3d1618:	e5972028 	ldr	r2, [r7, #40]
  3d161c:	e3041ec5 	movw	r1, #20165	; 0x4ec5
  3d1620:	e597302c 	ldr	r3, [r7, #44]
  3d1624:	e34c14ec 	movt	r1, #50412	; 0xc4ec
  3d1628:	e2888001 	add	r8, r8, #1	; 0x1
  3d162c:	e2866034 	add	r6, r6, #52	; 0x34
  3d1630:	e0623003 	rsb	r3, r2, r3
  3d1634:	e1a03143 	asr	r3, r3, #2
  3d1638:	e0030391 	mul	r3, r1, r3
  3d163c:	e1580003 	cmp	r8, r3
  3d1640:	3affffc8 	bcc	3d1568 <_ZN16DestructibleInfo3HitEv+0x14c>
  3d1644:	e5953024 	ldr	r3, [r5, #36]
  3d1648:	e3530000 	cmp	r3, #0	; 0x0
  3d164c:	1a000007 	bne	3d1670 <_ZN16DestructibleInfo3HitEv+0x254>
  3d1650:	e59d200c 	ldr	r2, [sp, #12]
  3d1654:	e2877010 	add	r7, r7, #16	; 0x10
  3d1658:	e59d1008 	ldr	r1, [sp, #8]
  3d165c:	e5923020 	ldr	r3, [r2, #32]
  3d1660:	e2811001 	add	r1, r1, #1	; 0x1
  3d1664:	e58d1008 	str	r1, [sp, #8]
  3d1668:	e1530001 	cmp	r3, r1
  3d166c:	8affffb2 	bhi	3d153c <_ZN16DestructibleInfo3HitEv+0x120>
  3d1670:	e59d001c 	ldr	r0, [sp, #28]
  3d1674:	eb0573cc 	bl	52e5ac <_ZN15AutoLockSegmentD1Ev>
  3d1678:	e5953024 	ldr	r3, [r5, #36]
  3d167c:	e3530000 	cmp	r3, #0	; 0x0
  3d1680:	1affff78 	bne	3d1468 <_ZN16DestructibleInfo3HitEv+0x4c>
  3d1684:	e1a00005 	mov	r0, r5
  3d1688:	ebfffb10 	bl	3d02d0 <_ZN16DestructibleInfo6DeinitEv>
  3d168c:	eaffff77 	b	3d1470 <_ZN16DestructibleInfo3HitEv+0x54>
  3d1690:	e799310b 	ldr	r3, [r9, fp, lsl #2]
  3d1694:	eaffffd7 	b	3d15f8 <_ZN16DestructibleInfo3HitEv+0x1dc>
  3d1698:	e59d0010 	ldr	r0, [sp, #16]
  3d169c:	e3001141 	movw	r1, #321	; 0x141
  3d16a0:	e59d2014 	ldr	r2, [sp, #20]
  3d16a4:	e59d3018 	ldr	r3, [sp, #24]
  3d16a8:	ebfe7f34 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d16ac:	eaffffd6 	b	3d160c <_ZN16DestructibleInfo3HitEv+0x1f0>
  3d16b0:	0095c5c0 	.word	0x0095c5c0
  3d16b4:	00961218 	.word	0x00961218
  3d16b8:	009bf270 	.word	0x009bf270
