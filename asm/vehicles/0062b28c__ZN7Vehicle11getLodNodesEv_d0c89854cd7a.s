/* _ZN7Vehicle11getLodNodesEv
 * Vehicle::getLodNodes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31999
 * Address: 0x0062b28c  Size: 0x5b4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 31999
 * Status: analysis listing
 */

0062b28c <_ZN7Vehicle11getLodNodesEv>:
  62b28c:	e3a03000 	mov	r3, #0	; 0x0
  62b290:	e2802c07 	add	r2, r0, #1792	; 0x700
  62b294:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  62b298:	e1a01003 	mov	r1, r3
  62b29c:	e24dd034 	sub	sp, sp, #52	; 0x34
  62b2a0:	e1a04000 	mov	r4, r0
  62b2a4:	e282200c 	add	r2, r2, #12	; 0xc
  62b2a8:	e2833001 	add	r3, r3, #1	; 0x1
  62b2ac:	e5a21004 	str	r1, [r2, #4]!
  62b2b0:	e3530020 	cmp	r3, #32	; 0x20
  62b2b4:	1afffffb 	bne	62b2a8 <_ZN7Vehicle11getLodNodesEv+0x1c>
  62b2b8:	e5943024 	ldr	r3, [r4, #36]
  62b2bc:	e3530000 	cmp	r3, #0	; 0x0
  62b2c0:	e58d302c 	str	r3, [sp, #44]
  62b2c4:	0a000005 	beq	62b2e0 <_ZN7Vehicle11getLodNodesEv+0x54>
  62b2c8:	e5932000 	ldr	r2, [r3]
  62b2cc:	e3a01001 	mov	r1, #1	; 0x1
  62b2d0:	e512000c 	ldr	r0, [r2, #-12]
  62b2d4:	e2800004 	add	r0, r0, #4	; 0x4
  62b2d8:	e0830000 	add	r0, r3, r0
  62b2dc:	ebf56e57 	bl	386c40 <__aeabi_uwrite8+0x610>
  62b2e0:	e59f1534 	ldr	r1, [pc, #1332]	; 62b81c <_ZN7Vehicle11getLodNodesEv+0x590>
  62b2e4:	e28d002c 	add	r0, sp, #44	; 0x2c
  62b2e8:	e3e02000 	mvn	r2, #0	; 0x0
  62b2ec:	e08f1001 	add	r1, pc, r1
  62b2f0:	ebffc91a 	bl	61d760 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci>
  62b2f4:	e59d502c 	ldr	r5, [sp, #44]
  62b2f8:	e3550000 	cmp	r5, #0	; 0x0
  62b2fc:	e5840710 	str	r0, [r4, #1808]
  62b300:	0a000007 	beq	62b324 <_ZN7Vehicle11getLodNodesEv+0x98>
  62b304:	e5953000 	ldr	r3, [r5]
  62b308:	e3a01001 	mov	r1, #1	; 0x1
  62b30c:	e513700c 	ldr	r7, [r3, #-12]
  62b310:	e0856007 	add	r6, r5, r7
  62b314:	e2860004 	add	r0, r6, #4	; 0x4
  62b318:	ebf56e56 	bl	386c78 <__aeabi_uwrite8+0x648>
  62b31c:	e3500000 	cmp	r0, #0	; 0x0
  62b320:	0a00012b 	beq	62b7d4 <_ZN7Vehicle11getLodNodesEv+0x548>
  62b324:	e5943024 	ldr	r3, [r4, #36]
  62b328:	e3530000 	cmp	r3, #0	; 0x0
  62b32c:	e58d3028 	str	r3, [sp, #40]
  62b330:	0a000005 	beq	62b34c <_ZN7Vehicle11getLodNodesEv+0xc0>
  62b334:	e5932000 	ldr	r2, [r3]
  62b338:	e3a01001 	mov	r1, #1	; 0x1
  62b33c:	e512000c 	ldr	r0, [r2, #-12]
  62b340:	e2800004 	add	r0, r0, #4	; 0x4
  62b344:	e0830000 	add	r0, r3, r0
  62b348:	ebf56e3c 	bl	386c40 <__aeabi_uwrite8+0x610>
  62b34c:	e59f14cc 	ldr	r1, [pc, #1228]	; 62b820 <_ZN7Vehicle11getLodNodesEv+0x594>
  62b350:	e28d0028 	add	r0, sp, #40	; 0x28
  62b354:	e3e02000 	mvn	r2, #0	; 0x0
  62b358:	e08f1001 	add	r1, pc, r1
  62b35c:	ebffc8ff 	bl	61d760 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci>
  62b360:	e59d5028 	ldr	r5, [sp, #40]
  62b364:	e3550000 	cmp	r5, #0	; 0x0
  62b368:	e5840714 	str	r0, [r4, #1812]
  62b36c:	0a000007 	beq	62b390 <_ZN7Vehicle11getLodNodesEv+0x104>
  62b370:	e5953000 	ldr	r3, [r5]
  62b374:	e3a01001 	mov	r1, #1	; 0x1
  62b378:	e513700c 	ldr	r7, [r3, #-12]
  62b37c:	e0856007 	add	r6, r5, r7
  62b380:	e2860004 	add	r0, r6, #4	; 0x4
  62b384:	ebf56e3b 	bl	386c78 <__aeabi_uwrite8+0x648>
  62b388:	e3500000 	cmp	r0, #0	; 0x0
  62b38c:	0a000107 	beq	62b7b0 <_ZN7Vehicle11getLodNodesEv+0x524>
  62b390:	e2843e71 	add	r3, r4, #1808	; 0x710
  62b394:	e3a02000 	mov	r2, #0	; 0x0
  62b398:	e5842718 	str	r2, [r4, #1816]
  62b39c:	e584271c 	str	r2, [r4, #1820]
  62b3a0:	e5832010 	str	r2, [r3, #16]
  62b3a4:	e5842724 	str	r2, [r4, #1828]
  62b3a8:	e5842728 	str	r2, [r4, #1832]
  62b3ac:	e584272c 	str	r2, [r4, #1836]
  62b3b0:	e5832020 	str	r2, [r3, #32]
  62b3b4:	e5943024 	ldr	r3, [r4, #36]
  62b3b8:	e584273c 	str	r2, [r4, #1852]
  62b3bc:	e1530002 	cmp	r3, r2
  62b3c0:	e5842734 	str	r2, [r4, #1844]
  62b3c4:	e5842738 	str	r2, [r4, #1848]
  62b3c8:	e58d3024 	str	r3, [sp, #36]
  62b3cc:	0a000005 	beq	62b3e8 <_ZN7Vehicle11getLodNodesEv+0x15c>
  62b3d0:	e5932000 	ldr	r2, [r3]
  62b3d4:	e3a01001 	mov	r1, #1	; 0x1
  62b3d8:	e512000c 	ldr	r0, [r2, #-12]
  62b3dc:	e2800004 	add	r0, r0, #4	; 0x4
  62b3e0:	e0830000 	add	r0, r3, r0
  62b3e4:	ebf56e15 	bl	386c40 <__aeabi_uwrite8+0x610>
  62b3e8:	e59f1434 	ldr	r1, [pc, #1076]	; 62b824 <_ZN7Vehicle11getLodNodesEv+0x598>
  62b3ec:	e28d0024 	add	r0, sp, #36	; 0x24
  62b3f0:	e3e02000 	mvn	r2, #0	; 0x0
  62b3f4:	e08f1001 	add	r1, pc, r1
  62b3f8:	ebffc8d8 	bl	61d760 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci>
  62b3fc:	e59d5024 	ldr	r5, [sp, #36]
  62b400:	e3550000 	cmp	r5, #0	; 0x0
  62b404:	e5840718 	str	r0, [r4, #1816]
  62b408:	0a000007 	beq	62b42c <_ZN7Vehicle11getLodNodesEv+0x1a0>
  62b40c:	e5953000 	ldr	r3, [r5]
  62b410:	e3a01001 	mov	r1, #1	; 0x1
  62b414:	e513700c 	ldr	r7, [r3, #-12]
  62b418:	e0856007 	add	r6, r5, r7
  62b41c:	e2860004 	add	r0, r6, #4	; 0x4
  62b420:	ebf56e14 	bl	386c78 <__aeabi_uwrite8+0x648>
  62b424:	e3500000 	cmp	r0, #0	; 0x0
  62b428:	0a0000f2 	beq	62b7f8 <_ZN7Vehicle11getLodNodesEv+0x56c>
  62b42c:	e59f33f4 	ldr	r3, [pc, #1012]	; 62b828 <_ZN7Vehicle11getLodNodesEv+0x59c>
  62b430:	e3a05000 	mov	r5, #0	; 0x0
  62b434:	e3a06001 	mov	r6, #1	; 0x1
  62b438:	e28d7020 	add	r7, sp, #32	; 0x20
  62b43c:	e08f3003 	add	r3, pc, r3
  62b440:	e58d3004 	str	r3, [sp, #4]
  62b444:	e5943024 	ldr	r3, [r4, #36]
  62b448:	e3a01001 	mov	r1, #1	; 0x1
  62b44c:	e3530000 	cmp	r3, #0	; 0x0
  62b450:	e58d3020 	str	r3, [sp, #32]
  62b454:	0a000004 	beq	62b46c <_ZN7Vehicle11getLodNodesEv+0x1e0>
  62b458:	e5932000 	ldr	r2, [r3]
  62b45c:	e512000c 	ldr	r0, [r2, #-12]
  62b460:	e2800004 	add	r0, r0, #4	; 0x4
  62b464:	e0830000 	add	r0, r3, r0
  62b468:	ebf56df4 	bl	386c40 <__aeabi_uwrite8+0x610>
  62b46c:	e1a02005 	mov	r2, r5
  62b470:	e59d1004 	ldr	r1, [sp, #4]
  62b474:	e1a00007 	mov	r0, r7
  62b478:	e2855001 	add	r5, r5, #1	; 0x1
  62b47c:	ebffc8b7 	bl	61d760 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci>
  62b480:	e59d8020 	ldr	r8, [sp, #32]
  62b484:	e3a01001 	mov	r1, #1	; 0x1
  62b488:	e3580000 	cmp	r8, #0	; 0x0
  62b48c:	e1a0a000 	mov	sl, r0
  62b490:	0a00000e 	beq	62b4d0 <_ZN7Vehicle11getLodNodesEv+0x244>
  62b494:	e5983000 	ldr	r3, [r8]
  62b498:	e513b00c 	ldr	fp, [r3, #-12]
  62b49c:	e088900b 	add	r9, r8, fp
  62b4a0:	e2890004 	add	r0, r9, #4	; 0x4
  62b4a4:	ebf56df3 	bl	386c78 <__aeabi_uwrite8+0x648>
  62b4a8:	e3500000 	cmp	r0, #0	; 0x0
  62b4ac:	1a000007 	bne	62b4d0 <_ZN7Vehicle11getLodNodesEv+0x244>
  62b4b0:	e1a00009 	mov	r0, r9
  62b4b4:	e798300b 	ldr	r3, [r8, fp]
  62b4b8:	e1a0e00f 	mov	lr, pc
  62b4bc:	e593f008 	ldr	pc, [r3, #8]
  62b4c0:	e798300b 	ldr	r3, [r8, fp]
  62b4c4:	e1a00009 	mov	r0, r9
  62b4c8:	e1a0e00f 	mov	lr, pc
  62b4cc:	e593f004 	ldr	pc, [r3, #4]
  62b4d0:	e2863f71 	add	r3, r6, #452	; 0x1c4
  62b4d4:	e35a0000 	cmp	sl, #0	; 0x0
  62b4d8:	e2833002 	add	r3, r3, #2	; 0x2
  62b4dc:	12866001 	addne	r6, r6, #1	; 0x1
  62b4e0:	1784a103 	strne	sl, [r4, r3, lsl #2]
  62b4e4:	e355000a 	cmp	r5, #10	; 0xa
  62b4e8:	1affffd5 	bne	62b444 <_ZN7Vehicle11getLodNodesEv+0x1b8>
  62b4ec:	e5943024 	ldr	r3, [r4, #36]
  62b4f0:	e3530000 	cmp	r3, #0	; 0x0
  62b4f4:	e58d301c 	str	r3, [sp, #28]
  62b4f8:	0a000005 	beq	62b514 <_ZN7Vehicle11getLodNodesEv+0x288>
  62b4fc:	e5932000 	ldr	r2, [r3]
  62b500:	e3a01001 	mov	r1, #1	; 0x1
  62b504:	e512000c 	ldr	r0, [r2, #-12]
  62b508:	e2800004 	add	r0, r0, #4	; 0x4
  62b50c:	e0830000 	add	r0, r3, r0
  62b510:	ebf56dca 	bl	386c40 <__aeabi_uwrite8+0x610>
  62b514:	e59f1310 	ldr	r1, [pc, #784]	; 62b82c <_ZN7Vehicle11getLodNodesEv+0x5a0>
  62b518:	e28d001c 	add	r0, sp, #28	; 0x1c
  62b51c:	e3a02001 	mov	r2, #1	; 0x1
  62b520:	e08f1001 	add	r1, pc, r1
  62b524:	ebffc88d 	bl	61d760 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci>
  62b528:	e59d501c 	ldr	r5, [sp, #28]
  62b52c:	e3550000 	cmp	r5, #0	; 0x0
  62b530:	e5840740 	str	r0, [r4, #1856]
  62b534:	0a00000f 	beq	62b578 <_ZN7Vehicle11getLodNodesEv+0x2ec>
  62b538:	e5953000 	ldr	r3, [r5]
  62b53c:	e3a01001 	mov	r1, #1	; 0x1
  62b540:	e513700c 	ldr	r7, [r3, #-12]
  62b544:	e0856007 	add	r6, r5, r7
  62b548:	e2860004 	add	r0, r6, #4	; 0x4
  62b54c:	ebf56dc9 	bl	386c78 <__aeabi_uwrite8+0x648>
  62b550:	e3500000 	cmp	r0, #0	; 0x0
  62b554:	1a000007 	bne	62b578 <_ZN7Vehicle11getLodNodesEv+0x2ec>
  62b558:	e1a00006 	mov	r0, r6
  62b55c:	e7953007 	ldr	r3, [r5, r7]
  62b560:	e1a0e00f 	mov	lr, pc
  62b564:	e593f008 	ldr	pc, [r3, #8]
  62b568:	e7953007 	ldr	r3, [r5, r7]
  62b56c:	e1a00006 	mov	r0, r6
  62b570:	e1a0e00f 	mov	lr, pc
  62b574:	e593f004 	ldr	pc, [r3, #4]
  62b578:	e5943024 	ldr	r3, [r4, #36]
  62b57c:	e3530000 	cmp	r3, #0	; 0x0
  62b580:	e58d3018 	str	r3, [sp, #24]
  62b584:	0a000005 	beq	62b5a0 <_ZN7Vehicle11getLodNodesEv+0x314>
  62b588:	e5932000 	ldr	r2, [r3]
  62b58c:	e3a01001 	mov	r1, #1	; 0x1
  62b590:	e512000c 	ldr	r0, [r2, #-12]
  62b594:	e2800004 	add	r0, r0, #4	; 0x4
  62b598:	e0830000 	add	r0, r3, r0
  62b59c:	ebf56da7 	bl	386c40 <__aeabi_uwrite8+0x610>
  62b5a0:	e59f1288 	ldr	r1, [pc, #648]	; 62b830 <_ZN7Vehicle11getLodNodesEv+0x5a4>
  62b5a4:	e28d0018 	add	r0, sp, #24	; 0x18
  62b5a8:	e3a02002 	mov	r2, #2	; 0x2
  62b5ac:	e08f1001 	add	r1, pc, r1
  62b5b0:	ebffc86a 	bl	61d760 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci>
  62b5b4:	e59d5018 	ldr	r5, [sp, #24]
  62b5b8:	e3550000 	cmp	r5, #0	; 0x0
  62b5bc:	e5840744 	str	r0, [r4, #1860]
  62b5c0:	0a00000f 	beq	62b604 <_ZN7Vehicle11getLodNodesEv+0x378>
  62b5c4:	e5953000 	ldr	r3, [r5]
  62b5c8:	e3a01001 	mov	r1, #1	; 0x1
  62b5cc:	e513700c 	ldr	r7, [r3, #-12]
  62b5d0:	e0856007 	add	r6, r5, r7
  62b5d4:	e2860004 	add	r0, r6, #4	; 0x4
  62b5d8:	ebf56da6 	bl	386c78 <__aeabi_uwrite8+0x648>
  62b5dc:	e3500000 	cmp	r0, #0	; 0x0
  62b5e0:	1a000007 	bne	62b604 <_ZN7Vehicle11getLodNodesEv+0x378>
  62b5e4:	e1a00006 	mov	r0, r6
  62b5e8:	e7953007 	ldr	r3, [r5, r7]
  62b5ec:	e1a0e00f 	mov	lr, pc
  62b5f0:	e593f008 	ldr	pc, [r3, #8]
  62b5f4:	e7953007 	ldr	r3, [r5, r7]
  62b5f8:	e1a00006 	mov	r0, r6
  62b5fc:	e1a0e00f 	mov	lr, pc
  62b600:	e593f004 	ldr	pc, [r3, #4]
  62b604:	e5943024 	ldr	r3, [r4, #36]
  62b608:	e3530000 	cmp	r3, #0	; 0x0
  62b60c:	e58d3014 	str	r3, [sp, #20]
  62b610:	0a000005 	beq	62b62c <_ZN7Vehicle11getLodNodesEv+0x3a0>
  62b614:	e5932000 	ldr	r2, [r3]
  62b618:	e3a01001 	mov	r1, #1	; 0x1
  62b61c:	e512000c 	ldr	r0, [r2, #-12]
  62b620:	e2800004 	add	r0, r0, #4	; 0x4
  62b624:	e0830000 	add	r0, r3, r0
  62b628:	ebf56d84 	bl	386c40 <__aeabi_uwrite8+0x610>
  62b62c:	e59f1200 	ldr	r1, [pc, #512]	; 62b834 <_ZN7Vehicle11getLodNodesEv+0x5a8>
  62b630:	e28d0014 	add	r0, sp, #20	; 0x14
  62b634:	e3a02003 	mov	r2, #3	; 0x3
  62b638:	e08f1001 	add	r1, pc, r1
  62b63c:	ebffc847 	bl	61d760 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci>
  62b640:	e59d5014 	ldr	r5, [sp, #20]
  62b644:	e3550000 	cmp	r5, #0	; 0x0
  62b648:	e5840748 	str	r0, [r4, #1864]
  62b64c:	0a00000f 	beq	62b690 <_ZN7Vehicle11getLodNodesEv+0x404>
  62b650:	e5953000 	ldr	r3, [r5]
  62b654:	e3a01001 	mov	r1, #1	; 0x1
  62b658:	e513700c 	ldr	r7, [r3, #-12]
  62b65c:	e0856007 	add	r6, r5, r7
  62b660:	e2860004 	add	r0, r6, #4	; 0x4
  62b664:	ebf56d83 	bl	386c78 <__aeabi_uwrite8+0x648>
  62b668:	e3500000 	cmp	r0, #0	; 0x0
  62b66c:	1a000007 	bne	62b690 <_ZN7Vehicle11getLodNodesEv+0x404>
  62b670:	e1a00006 	mov	r0, r6
  62b674:	e7953007 	ldr	r3, [r5, r7]
  62b678:	e1a0e00f 	mov	lr, pc
  62b67c:	e593f008 	ldr	pc, [r3, #8]
  62b680:	e7953007 	ldr	r3, [r5, r7]
  62b684:	e1a00006 	mov	r0, r6
  62b688:	e1a0e00f 	mov	lr, pc
  62b68c:	e593f004 	ldr	pc, [r3, #4]
  62b690:	e5943024 	ldr	r3, [r4, #36]
  62b694:	e3530000 	cmp	r3, #0	; 0x0
  62b698:	e58d3010 	str	r3, [sp, #16]
  62b69c:	0a000005 	beq	62b6b8 <_ZN7Vehicle11getLodNodesEv+0x42c>
  62b6a0:	e5932000 	ldr	r2, [r3]
  62b6a4:	e3a01001 	mov	r1, #1	; 0x1
  62b6a8:	e512000c 	ldr	r0, [r2, #-12]
  62b6ac:	e2800004 	add	r0, r0, #4	; 0x4
  62b6b0:	e0830000 	add	r0, r3, r0
  62b6b4:	ebf56d61 	bl	386c40 <__aeabi_uwrite8+0x610>
  62b6b8:	e59f1178 	ldr	r1, [pc, #376]	; 62b838 <_ZN7Vehicle11getLodNodesEv+0x5ac>
  62b6bc:	e28d0010 	add	r0, sp, #16	; 0x10
  62b6c0:	e3e02000 	mvn	r2, #0	; 0x0
  62b6c4:	e08f1001 	add	r1, pc, r1
  62b6c8:	ebffc824 	bl	61d760 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci>
  62b6cc:	e59d5010 	ldr	r5, [sp, #16]
  62b6d0:	e3550000 	cmp	r5, #0	; 0x0
  62b6d4:	e584074c 	str	r0, [r4, #1868]
  62b6d8:	0a00000f 	beq	62b71c <_ZN7Vehicle11getLodNodesEv+0x490>
  62b6dc:	e5953000 	ldr	r3, [r5]
  62b6e0:	e3a01001 	mov	r1, #1	; 0x1
  62b6e4:	e513700c 	ldr	r7, [r3, #-12]
  62b6e8:	e0856007 	add	r6, r5, r7
  62b6ec:	e2860004 	add	r0, r6, #4	; 0x4
  62b6f0:	ebf56d60 	bl	386c78 <__aeabi_uwrite8+0x648>
  62b6f4:	e3500000 	cmp	r0, #0	; 0x0
  62b6f8:	1a000007 	bne	62b71c <_ZN7Vehicle11getLodNodesEv+0x490>
  62b6fc:	e1a00006 	mov	r0, r6
  62b700:	e7953007 	ldr	r3, [r5, r7]
  62b704:	e1a0e00f 	mov	lr, pc
  62b708:	e593f008 	ldr	pc, [r3, #8]
  62b70c:	e7953007 	ldr	r3, [r5, r7]
  62b710:	e1a00006 	mov	r0, r6
  62b714:	e1a0e00f 	mov	lr, pc
  62b718:	e593f004 	ldr	pc, [r3, #4]
  62b71c:	e5943024 	ldr	r3, [r4, #36]
  62b720:	e3530000 	cmp	r3, #0	; 0x0
  62b724:	e58d300c 	str	r3, [sp, #12]
  62b728:	0a000005 	beq	62b744 <_ZN7Vehicle11getLodNodesEv+0x4b8>
  62b72c:	e5932000 	ldr	r2, [r3]
  62b730:	e3a01001 	mov	r1, #1	; 0x1
  62b734:	e512000c 	ldr	r0, [r2, #-12]
  62b738:	e2800004 	add	r0, r0, #4	; 0x4
  62b73c:	e0830000 	add	r0, r3, r0
  62b740:	ebf56d3e 	bl	386c40 <__aeabi_uwrite8+0x610>
  62b744:	e59f10f0 	ldr	r1, [pc, #240]	; 62b83c <_ZN7Vehicle11getLodNodesEv+0x5b0>
  62b748:	e28d000c 	add	r0, sp, #12	; 0xc
  62b74c:	e3e02000 	mvn	r2, #0	; 0x0
  62b750:	e08f1001 	add	r1, pc, r1
  62b754:	ebffc801 	bl	61d760 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci>
  62b758:	e59d500c 	ldr	r5, [sp, #12]
  62b75c:	e3550000 	cmp	r5, #0	; 0x0
  62b760:	e5840750 	str	r0, [r4, #1872]
  62b764:	0a00000f 	beq	62b7a8 <_ZN7Vehicle11getLodNodesEv+0x51c>
  62b768:	e5953000 	ldr	r3, [r5]
  62b76c:	e3a01001 	mov	r1, #1	; 0x1
  62b770:	e513600c 	ldr	r6, [r3, #-12]
  62b774:	e0854006 	add	r4, r5, r6
  62b778:	e2840004 	add	r0, r4, #4	; 0x4
  62b77c:	ebf56d3d 	bl	386c78 <__aeabi_uwrite8+0x648>
  62b780:	e3500000 	cmp	r0, #0	; 0x0
  62b784:	1a000007 	bne	62b7a8 <_ZN7Vehicle11getLodNodesEv+0x51c>
  62b788:	e1a00004 	mov	r0, r4
  62b78c:	e7953006 	ldr	r3, [r5, r6]
  62b790:	e1a0e00f 	mov	lr, pc
  62b794:	e593f008 	ldr	pc, [r3, #8]
  62b798:	e7953006 	ldr	r3, [r5, r6]
  62b79c:	e1a00004 	mov	r0, r4
  62b7a0:	e1a0e00f 	mov	lr, pc
  62b7a4:	e593f004 	ldr	pc, [r3, #4]
  62b7a8:	e28dd034 	add	sp, sp, #52	; 0x34
  62b7ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  62b7b0:	e1a00006 	mov	r0, r6
  62b7b4:	e7953007 	ldr	r3, [r5, r7]
  62b7b8:	e1a0e00f 	mov	lr, pc
  62b7bc:	e593f008 	ldr	pc, [r3, #8]
  62b7c0:	e7953007 	ldr	r3, [r5, r7]
  62b7c4:	e1a00006 	mov	r0, r6
  62b7c8:	e1a0e00f 	mov	lr, pc
  62b7cc:	e593f004 	ldr	pc, [r3, #4]
  62b7d0:	eafffeee 	b	62b390 <_ZN7Vehicle11getLodNodesEv+0x104>
  62b7d4:	e1a00006 	mov	r0, r6
  62b7d8:	e7953007 	ldr	r3, [r5, r7]
  62b7dc:	e1a0e00f 	mov	lr, pc
  62b7e0:	e593f008 	ldr	pc, [r3, #8]
  62b7e4:	e7953007 	ldr	r3, [r5, r7]
  62b7e8:	e1a00006 	mov	r0, r6
  62b7ec:	e1a0e00f 	mov	lr, pc
  62b7f0:	e593f004 	ldr	pc, [r3, #4]
  62b7f4:	eafffeca 	b	62b324 <_ZN7Vehicle11getLodNodesEv+0x98>
  62b7f8:	e1a00006 	mov	r0, r6
  62b7fc:	e7953007 	ldr	r3, [r5, r7]
  62b800:	e1a0e00f 	mov	lr, pc
  62b804:	e593f008 	ldr	pc, [r3, #8]
  62b808:	e7953007 	ldr	r3, [r5, r7]
  62b80c:	e1a00006 	mov	r0, r6
  62b810:	e1a0e00f 	mov	lr, pc
  62b814:	e593f004 	ldr	pc, [r3, #4]
  62b818:	eaffff03 	b	62b42c <_ZN7Vehicle11getLodNodesEv+0x1a0>
  62b81c:	0070cbb0 	.word	0x0070cbb0
  62b820:	0070d394 	.word	0x0070d394
  62b824:	0072a0b8 	.word	0x0072a0b8
  62b828:	0072a070 	.word	0x0072a070
  62b82c:	00729f94 	.word	0x00729f94
  62b830:	00729f14 	.word	0x00729f14
  62b834:	00729e88 	.word	0x00729e88
  62b838:	00729e0c 	.word	0x00729e0c
  62b83c:	00729d8c 	.word	0x00729d8c
