/* _ZN10VehicleTabC1EP7VehiclePKcS3_
 * VehicleTab::VehicleTab(Vehicle*, char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28233
 * Address: 0x0062c478  Size: 0x78c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleTab
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28233
 * Status: analysis listing
 */

0062c478 <_ZN10VehicleTabC1EP7VehiclePKcS3_>:
  62c478:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  62c47c:	e59f5690 	ldr	r5, [pc, #1680]	; 62cb14 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x69c>
  62c480:	e59fe690 	ldr	lr, [pc, #1680]	; 62cb18 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6a0>
  62c484:	e1a09002 	mov	r9, r2
  62c488:	e59f268c 	ldr	r2, [pc, #1676]	; 62cb1c <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6a4>
  62c48c:	e08f5005 	add	r5, pc, r5
  62c490:	e1a08003 	mov	r8, r3
  62c494:	e1a0a001 	mov	sl, r1
  62c498:	e795300e 	ldr	r3, [r5, lr]
  62c49c:	e307cabc 	movw	ip, #31420	; 0x7abc
  62c4a0:	e7951002 	ldr	r1, [r5, r2]
  62c4a4:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  62c4a8:	e340c001 	movt	ip, #1	; 0x1
  62c4ac:	e1a04000 	mov	r4, r0
  62c4b0:	e5932000 	ldr	r2, [r3]
  62c4b4:	e28d7044 	add	r7, sp, #68	; 0x44
  62c4b8:	e5913000 	ldr	r3, [r1]
  62c4bc:	e58de010 	str	lr, [sp, #16]
  62c4c0:	e58d2084 	str	r2, [sp, #132]
  62c4c4:	e793600c 	ldr	r6, [r3, ip]
  62c4c8:	eb0b8939 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  62c4cc:	e59f264c 	ldr	r2, [pc, #1612]	; 62cb20 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6a8>
  62c4d0:	e1a0100a 	mov	r1, sl
  62c4d4:	e59f3648 	ldr	r3, [pc, #1608]	; 62cb24 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6ac>
  62c4d8:	e28d0030 	add	r0, sp, #48	; 0x30
  62c4dc:	e5846054 	str	r6, [r4, #84]
  62c4e0:	e7956002 	ldr	r6, [r5, r2]
  62c4e4:	e3a02000 	mov	r2, #0	; 0x0
  62c4e8:	e7953003 	ldr	r3, [r5, r3]
  62c4ec:	e5842060 	str	r2, [r4, #96]
  62c4f0:	e286600c 	add	r6, r6, #12	; 0xc
  62c4f4:	e2833008 	add	r3, r3, #8	; 0x8
  62c4f8:	e584a058 	str	sl, [r4, #88]
  62c4fc:	e5843000 	str	r3, [r4]
  62c500:	e584605c 	str	r6, [r4, #92]
  62c504:	ebf685c5 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  62c508:	e59f1618 	ldr	r1, [pc, #1560]	; 62cb28 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6b0>
  62c50c:	e59d3030 	ldr	r3, [sp, #48]
  62c510:	e1a02009 	mov	r2, r9
  62c514:	e1a00007 	mov	r0, r7
  62c518:	e08f1001 	add	r1, pc, r1
  62c51c:	e58d8000 	str	r8, [sp]
  62c520:	ebf51339 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  62c524:	e59f3600 	ldr	r3, [pc, #1536]	; 62cb2c <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6b4>
  62c528:	e59d8030 	ldr	r8, [sp, #48]
  62c52c:	e7953003 	ldr	r3, [r5, r3]
  62c530:	e248800c 	sub	r8, r8, #12	; 0xc
  62c534:	e1580003 	cmp	r8, r3
  62c538:	1a00015b 	bne	62caac <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x634>
  62c53c:	e1a00007 	mov	r0, r7
  62c540:	e284805c 	add	r8, r4, #92	; 0x5c
  62c544:	ebf51006 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  62c548:	e1a01007 	mov	r1, r7
  62c54c:	e1a02000 	mov	r2, r0
  62c550:	e2840040 	add	r0, r4, #64	; 0x40
  62c554:	eb190e0b 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  62c558:	e59f15d0 	ldr	r1, [pc, #1488]	; 62cb30 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6b8>
  62c55c:	e3a02008 	mov	r2, #8	; 0x8
  62c560:	e1a00008 	mov	r0, r8
  62c564:	e08f1001 	add	r1, pc, r1
  62c568:	eb190e06 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  62c56c:	e5943058 	ldr	r3, [r4, #88]
  62c570:	e5930050 	ldr	r0, [r3, #80]
  62c574:	ebfeb922 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  62c578:	e3500000 	cmp	r0, #0	; 0x0
  62c57c:	1a0000d6 	bne	62c8dc <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x464>
  62c580:	e5942058 	ldr	r2, [r4, #88]
  62c584:	e1a00004 	mov	r0, r4
  62c588:	e59f15a4 	ldr	r1, [pc, #1444]	; 62cb34 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6bc>
  62c58c:	e2843004 	add	r3, r4, #4	; 0x4
  62c590:	e2822e7f 	add	r2, r2, #2032	; 0x7f0
  62c594:	e58d3008 	str	r3, [sp, #8]
  62c598:	e08f1001 	add	r1, pc, r1
  62c59c:	e59f7594 	ldr	r7, [pc, #1428]	; 62cb38 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6c0>
  62c5a0:	ebf57cfb 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c5a4:	e5942058 	ldr	r2, [r4, #88]
  62c5a8:	e59f158c 	ldr	r1, [pc, #1420]	; 62cb3c <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6c4>
  62c5ac:	e1a00004 	mov	r0, r4
  62c5b0:	e2822e7e 	add	r2, r2, #2016	; 0x7e0
  62c5b4:	e08f7007 	add	r7, pc, r7
  62c5b8:	e08f1001 	add	r1, pc, r1
  62c5bc:	e282200d 	add	r2, r2, #13	; 0xd
  62c5c0:	ebf57cf3 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c5c4:	e5942058 	ldr	r2, [r4, #88]
  62c5c8:	e59f1570 	ldr	r1, [pc, #1392]	; 62cb40 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6c8>
  62c5cc:	e1a00004 	mov	r0, r4
  62c5d0:	e2822e7e 	add	r2, r2, #2016	; 0x7e0
  62c5d4:	e284c060 	add	ip, r4, #96	; 0x60
  62c5d8:	e08f1001 	add	r1, pc, r1
  62c5dc:	e282200c 	add	r2, r2, #12	; 0xc
  62c5e0:	e58dc00c 	str	ip, [sp, #12]
  62c5e4:	ebf57cea 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c5e8:	e5942058 	ldr	r2, [r4, #88]
  62c5ec:	e1a00004 	mov	r0, r4
  62c5f0:	e59f154c 	ldr	r1, [pc, #1356]	; 62cb44 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6cc>
  62c5f4:	e28d902c 	add	r9, sp, #44	; 0x2c
  62c5f8:	e2822e7e 	add	r2, r2, #2016	; 0x7e0
  62c5fc:	e28db01c 	add	fp, sp, #28	; 0x1c
  62c600:	e08f1001 	add	r1, pc, r1
  62c604:	e282200e 	add	r2, r2, #14	; 0xe
  62c608:	ebf57ce1 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c60c:	e5942058 	ldr	r2, [r4, #88]
  62c610:	e59f1530 	ldr	r1, [pc, #1328]	; 62cb48 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6d0>
  62c614:	e1a00004 	mov	r0, r4
  62c618:	e2822e7e 	add	r2, r2, #2016	; 0x7e0
  62c61c:	e246a00c 	sub	sl, r6, #12	; 0xc
  62c620:	e08f1001 	add	r1, pc, r1
  62c624:	e282200f 	add	r2, r2, #15	; 0xf
  62c628:	ebf57cd9 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c62c:	e59f1518 	ldr	r1, [pc, #1304]	; 62cb4c <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6d4>
  62c630:	e1a00004 	mov	r0, r4
  62c634:	e1a02008 	mov	r2, r8
  62c638:	e08f1001 	add	r1, pc, r1
  62c63c:	ebf57ca1 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c640:	e59f1508 	ldr	r1, [pc, #1288]	; 62cb50 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6d8>
  62c644:	e1a00004 	mov	r0, r4
  62c648:	e1a02008 	mov	r2, r8
  62c64c:	e08f1001 	add	r1, pc, r1
  62c650:	ebf57c9c 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c654:	e59f14f8 	ldr	r1, [pc, #1272]	; 62cb54 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6dc>
  62c658:	e1a02008 	mov	r2, r8
  62c65c:	e1a00004 	mov	r0, r4
  62c660:	e08f1001 	add	r1, pc, r1
  62c664:	ebf57c97 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c668:	e1a01007 	mov	r1, r7
  62c66c:	e1a00004 	mov	r0, r4
  62c670:	ebf57bc1 	bl	38b57c <_ZN3glf8debugger9Tweakable20RegisterVariableNameEPKc>
  62c674:	e28d2040 	add	r2, sp, #64	; 0x40
  62c678:	e1a01007 	mov	r1, r7
  62c67c:	e1a00009 	mov	r0, r9
  62c680:	eb1908a5 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  62c684:	e59d3008 	ldr	r3, [sp, #8]
  62c688:	e1a01009 	mov	r1, r9
  62c68c:	e1a00003 	mov	r0, r3
  62c690:	ebf722ba 	bl	3f5180 <_ZNSt3mapISsN3glf8debugger9Tweakable7MappingESt4lessISsESaISt4pairIKSsS3_EEEixERS7_>
  62c694:	e59dc00c 	ldr	ip, [sp, #12]
  62c698:	e58d6024 	str	r6, [sp, #36]
  62c69c:	e3a03001 	mov	r3, #1	; 0x1
  62c6a0:	e58d6028 	str	r6, [sp, #40]
  62c6a4:	e28b1008 	add	r1, fp, #8	; 0x8
  62c6a8:	e58dc020 	str	ip, [sp, #32]
  62c6ac:	e58d301c 	str	r3, [sp, #28]
  62c6b0:	e1a07000 	mov	r7, r0
  62c6b4:	e2800008 	add	r0, r0, #8	; 0x8
  62c6b8:	e5873000 	str	r3, [r7]
  62c6bc:	e59d3020 	ldr	r3, [sp, #32]
  62c6c0:	e5873004 	str	r3, [r7, #4]
  62c6c4:	eb190bec 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  62c6c8:	e287000c 	add	r0, r7, #12	; 0xc
  62c6cc:	e28b100c 	add	r1, fp, #12	; 0xc
  62c6d0:	eb190be9 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  62c6d4:	e59d6028 	ldr	r6, [sp, #40]
  62c6d8:	e246600c 	sub	r6, r6, #12	; 0xc
  62c6dc:	e156000a 	cmp	r6, sl
  62c6e0:	1a0000e8 	bne	62ca88 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x610>
  62c6e4:	e59d6024 	ldr	r6, [sp, #36]
  62c6e8:	e246600c 	sub	r6, r6, #12	; 0xc
  62c6ec:	e15a0006 	cmp	sl, r6
  62c6f0:	1a0000fe 	bne	62caf0 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x678>
  62c6f4:	e59d602c 	ldr	r6, [sp, #44]
  62c6f8:	e246600c 	sub	r6, r6, #12	; 0xc
  62c6fc:	e15a0006 	cmp	sl, r6
  62c700:	1a0000f1 	bne	62cacc <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x654>
  62c704:	e59f144c 	ldr	r1, [pc, #1100]	; 62cb58 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6e0>
  62c708:	e1a00004 	mov	r0, r4
  62c70c:	e59f2448 	ldr	r2, [pc, #1096]	; 62cb5c <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6e4>
  62c710:	e08f1001 	add	r1, pc, r1
  62c714:	e08f2002 	add	r2, pc, r2
  62c718:	eb000a50 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62c71c:	e5943058 	ldr	r3, [r4, #88]
  62c720:	e59305cc 	ldr	r0, [r3, #1484]
  62c724:	e3500000 	cmp	r0, #0	; 0x0
  62c728:	0a00001b 	beq	62c79c <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x324>
  62c72c:	ebf902df 	bl	46d2b0 <_ZN16CCarMorphingMesh14getFrontWeightEv>
  62c730:	e59fa428 	ldr	sl, [pc, #1064]	; 62cb60 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6e8>
  62c734:	e1a02004 	mov	r2, r4
  62c738:	e59f6424 	ldr	r6, [pc, #1060]	; 62cb64 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6ec>
  62c73c:	e08fa00a 	add	sl, pc, sl
  62c740:	e59f7420 	ldr	r7, [pc, #1056]	; 62cb68 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6f0>
  62c744:	e08f6006 	add	r6, pc, r6
  62c748:	e1a0100a 	mov	r1, sl
  62c74c:	e08f7007 	add	r7, pc, r7
  62c750:	e5a20068 	str	r0, [r2, #104]!
  62c754:	e1a00004 	mov	r0, r4
  62c758:	ebf57c27 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  62c75c:	e1a0100a 	mov	r1, sl
  62c760:	e1a02006 	mov	r2, r6
  62c764:	e1a00004 	mov	r0, r4
  62c768:	eb000a3c 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62c76c:	e5943058 	ldr	r3, [r4, #88]
  62c770:	e59305cc 	ldr	r0, [r3, #1484]
  62c774:	ebf902d0 	bl	46d2bc <_ZN16CCarMorphingMesh13getBackWeightEv>
  62c778:	e1a02004 	mov	r2, r4
  62c77c:	e1a01007 	mov	r1, r7
  62c780:	e5a2006c 	str	r0, [r2, #108]!
  62c784:	e1a00004 	mov	r0, r4
  62c788:	ebf57c1b 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  62c78c:	e1a00004 	mov	r0, r4
  62c790:	e1a01007 	mov	r1, r7
  62c794:	e1a02006 	mov	r2, r6
  62c798:	eb000a30 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62c79c:	e59f13c8 	ldr	r1, [pc, #968]	; 62cb6c <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6f4>
  62c7a0:	e1a00004 	mov	r0, r4
  62c7a4:	e1a02008 	mov	r2, r8
  62c7a8:	e08f1001 	add	r1, pc, r1
  62c7ac:	ebf57c45 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c7b0:	e59f13b8 	ldr	r1, [pc, #952]	; 62cb70 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6f8>
  62c7b4:	e1a00004 	mov	r0, r4
  62c7b8:	e1a02008 	mov	r2, r8
  62c7bc:	e08f1001 	add	r1, pc, r1
  62c7c0:	ebf57c40 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c7c4:	e1a02004 	mov	r2, r4
  62c7c8:	e59f13a4 	ldr	r1, [pc, #932]	; 62cb74 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x6fc>
  62c7cc:	e3a03000 	mov	r3, #0	; 0x0
  62c7d0:	e1a00004 	mov	r0, r4
  62c7d4:	e5e23064 	strb	r3, [r2, #100]!
  62c7d8:	e08f1001 	add	r1, pc, r1
  62c7dc:	ebf57c6c 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c7e0:	e59f1390 	ldr	r1, [pc, #912]	; 62cb78 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x700>
  62c7e4:	e1a00004 	mov	r0, r4
  62c7e8:	e1a02008 	mov	r2, r8
  62c7ec:	e08f1001 	add	r1, pc, r1
  62c7f0:	ebf57c34 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c7f4:	e59f1380 	ldr	r1, [pc, #896]	; 62cb7c <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x704>
  62c7f8:	e1a00004 	mov	r0, r4
  62c7fc:	e1a02008 	mov	r2, r8
  62c800:	e08f1001 	add	r1, pc, r1
  62c804:	ebf57c2f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c808:	e59f1370 	ldr	r1, [pc, #880]	; 62cb80 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x708>
  62c80c:	e1a00004 	mov	r0, r4
  62c810:	e1a02008 	mov	r2, r8
  62c814:	e08f1001 	add	r1, pc, r1
  62c818:	ebf57c2a 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c81c:	e59f1360 	ldr	r1, [pc, #864]	; 62cb84 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x70c>
  62c820:	e1a00004 	mov	r0, r4
  62c824:	e1a02008 	mov	r2, r8
  62c828:	e08f1001 	add	r1, pc, r1
  62c82c:	ebf57c25 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c830:	e59f1350 	ldr	r1, [pc, #848]	; 62cb88 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x710>
  62c834:	e1a00004 	mov	r0, r4
  62c838:	e1a02008 	mov	r2, r8
  62c83c:	e08f1001 	add	r1, pc, r1
  62c840:	ebf57c20 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c844:	e59f1340 	ldr	r1, [pc, #832]	; 62cb8c <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x714>
  62c848:	e1a00004 	mov	r0, r4
  62c84c:	e1a02008 	mov	r2, r8
  62c850:	e08f1001 	add	r1, pc, r1
  62c854:	ebf57c1b 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c858:	e5943058 	ldr	r3, [r4, #88]
  62c85c:	e1a02004 	mov	r2, r4
  62c860:	e59f1328 	ldr	r1, [pc, #808]	; 62cb90 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x718>
  62c864:	e1a00004 	mov	r0, r4
  62c868:	e5933008 	ldr	r3, [r3, #8]
  62c86c:	e08f1001 	add	r1, pc, r1
  62c870:	e7e033d3 	ubfx	r3, r3, #7, #1
  62c874:	e5e23065 	strb	r3, [r2, #101]!
  62c878:	ebf57c45 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c87c:	e5940058 	ldr	r0, [r4, #88]
  62c880:	ebf67c65 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  62c884:	e3500000 	cmp	r0, #0	; 0x0
  62c888:	1a00000d 	bne	62c8c4 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x44c>
  62c88c:	e59f1300 	ldr	r1, [pc, #768]	; 62cb94 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x71c>
  62c890:	e1a02008 	mov	r2, r8
  62c894:	e1a00004 	mov	r0, r4
  62c898:	e08f1001 	add	r1, pc, r1
  62c89c:	ebf57c09 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c8a0:	e59d1010 	ldr	r1, [sp, #16]
  62c8a4:	e1a00004 	mov	r0, r4
  62c8a8:	e59d2084 	ldr	r2, [sp, #132]
  62c8ac:	e7953001 	ldr	r3, [r5, r1]
  62c8b0:	e5933000 	ldr	r3, [r3]
  62c8b4:	e1520003 	cmp	r2, r3
  62c8b8:	1a000071 	bne	62ca84 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x60c>
  62c8bc:	e28dd08c 	add	sp, sp, #140	; 0x8c
  62c8c0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  62c8c4:	e59f12cc 	ldr	r1, [pc, #716]	; 62cb98 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x720>
  62c8c8:	e1a02008 	mov	r2, r8
  62c8cc:	e1a00004 	mov	r0, r4
  62c8d0:	e08f1001 	add	r1, pc, r1
  62c8d4:	ebf57bfb 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c8d8:	eafffff0 	b	62c8a0 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x428>
  62c8dc:	e59f12b8 	ldr	r1, [pc, #696]	; 62cb9c <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x724>
  62c8e0:	e1a00004 	mov	r0, r4
  62c8e4:	e59fa2b4 	ldr	sl, [pc, #692]	; 62cba0 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x728>
  62c8e8:	e08f1001 	add	r1, pc, r1
  62c8ec:	e59f92b0 	ldr	r9, [pc, #688]	; 62cba4 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x72c>
  62c8f0:	ebf57cca 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  62c8f4:	e59f32ac 	ldr	r3, [pc, #684]	; 62cba8 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x730>
  62c8f8:	e59f12ac 	ldr	r1, [pc, #684]	; 62cbac <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x734>
  62c8fc:	e1a00004 	mov	r0, r4
  62c900:	e08fa00a 	add	sl, pc, sl
  62c904:	e59f72a4 	ldr	r7, [pc, #676]	; 62cbb0 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x738>
  62c908:	e7952003 	ldr	r2, [r5, r3]
  62c90c:	e08f1001 	add	r1, pc, r1
  62c910:	ebf57c1f 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c914:	e59f3298 	ldr	r3, [pc, #664]	; 62cbb4 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x73c>
  62c918:	e59f1298 	ldr	r1, [pc, #664]	; 62cbb8 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x740>
  62c91c:	e1a00004 	mov	r0, r4
  62c920:	e08f9009 	add	r9, pc, r9
  62c924:	e08f7007 	add	r7, pc, r7
  62c928:	e7952003 	ldr	r2, [r5, r3]
  62c92c:	e08f1001 	add	r1, pc, r1
  62c930:	ebf57c17 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c934:	e59f3280 	ldr	r3, [pc, #640]	; 62cbbc <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x744>
  62c938:	e59f1280 	ldr	r1, [pc, #640]	; 62cbc0 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x748>
  62c93c:	e1a00004 	mov	r0, r4
  62c940:	e59fb27c 	ldr	fp, [pc, #636]	; 62cbc4 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x74c>
  62c944:	e7952003 	ldr	r2, [r5, r3]
  62c948:	e08f1001 	add	r1, pc, r1
  62c94c:	ebf57c10 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c950:	e59f1270 	ldr	r1, [pc, #624]	; 62cbc8 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x750>
  62c954:	e59f3270 	ldr	r3, [pc, #624]	; 62cbcc <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x754>
  62c958:	e1a00004 	mov	r0, r4
  62c95c:	e08fb00b 	add	fp, pc, fp
  62c960:	e58d1014 	str	r1, [sp, #20]
  62c964:	e59f1264 	ldr	r1, [pc, #612]	; 62cbd0 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x758>
  62c968:	e7952003 	ldr	r2, [r5, r3]
  62c96c:	e08f1001 	add	r1, pc, r1
  62c970:	ebf57c07 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c974:	e59f3258 	ldr	r3, [pc, #600]	; 62cbd4 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x75c>
  62c978:	e59d2014 	ldr	r2, [sp, #20]
  62c97c:	e1a00004 	mov	r0, r4
  62c980:	e1a0100a 	mov	r1, sl
  62c984:	e08f2002 	add	r2, pc, r2
  62c988:	e58d2014 	str	r2, [sp, #20]
  62c98c:	e7952003 	ldr	r2, [r5, r3]
  62c990:	ebf57b99 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  62c994:	e59f223c 	ldr	r2, [pc, #572]	; 62cbd8 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x760>
  62c998:	e1a0100a 	mov	r1, sl
  62c99c:	e1a00004 	mov	r0, r4
  62c9a0:	e08f2002 	add	r2, pc, r2
  62c9a4:	eb0009ad 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62c9a8:	e59f122c 	ldr	r1, [pc, #556]	; 62cbdc <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x764>
  62c9ac:	e1a00004 	mov	r0, r4
  62c9b0:	e08f1001 	add	r1, pc, r1
  62c9b4:	ebf57c99 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  62c9b8:	e59f3220 	ldr	r3, [pc, #544]	; 62cbe0 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x768>
  62c9bc:	e59f1220 	ldr	r1, [pc, #544]	; 62cbe4 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x76c>
  62c9c0:	e1a00004 	mov	r0, r4
  62c9c4:	e7952003 	ldr	r2, [r5, r3]
  62c9c8:	e08f1001 	add	r1, pc, r1
  62c9cc:	ebf57bf0 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c9d0:	e59f3210 	ldr	r3, [pc, #528]	; 62cbe8 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x770>
  62c9d4:	e59f1210 	ldr	r1, [pc, #528]	; 62cbec <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x774>
  62c9d8:	e1a00004 	mov	r0, r4
  62c9dc:	e7952003 	ldr	r2, [r5, r3]
  62c9e0:	e08f1001 	add	r1, pc, r1
  62c9e4:	ebf57bea 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c9e8:	e59f3200 	ldr	r3, [pc, #512]	; 62cbf0 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x778>
  62c9ec:	e59f1200 	ldr	r1, [pc, #512]	; 62cbf4 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x77c>
  62c9f0:	e1a00004 	mov	r0, r4
  62c9f4:	e7952003 	ldr	r2, [r5, r3]
  62c9f8:	e08f1001 	add	r1, pc, r1
  62c9fc:	ebf57be4 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62ca00:	e59f31f0 	ldr	r3, [pc, #496]	; 62cbf8 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x780>
  62ca04:	e1a00004 	mov	r0, r4
  62ca08:	e1a01009 	mov	r1, r9
  62ca0c:	e7952003 	ldr	r2, [r5, r3]
  62ca10:	ebf57b79 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  62ca14:	e1a01009 	mov	r1, r9
  62ca18:	e1a00004 	mov	r0, r4
  62ca1c:	e1a02007 	mov	r2, r7
  62ca20:	eb00098e 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62ca24:	e59f31d0 	ldr	r3, [pc, #464]	; 62cbfc <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x784>
  62ca28:	e1a00004 	mov	r0, r4
  62ca2c:	e1a0100b 	mov	r1, fp
  62ca30:	e7952003 	ldr	r2, [r5, r3]
  62ca34:	ebf57b70 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  62ca38:	e1a00004 	mov	r0, r4
  62ca3c:	e1a0100b 	mov	r1, fp
  62ca40:	e1a02007 	mov	r2, r7
  62ca44:	eb000985 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62ca48:	e59f31b0 	ldr	r3, [pc, #432]	; 62cc00 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x788>
  62ca4c:	e1a00004 	mov	r0, r4
  62ca50:	e59d1014 	ldr	r1, [sp, #20]
  62ca54:	e7952003 	ldr	r2, [r5, r3]
  62ca58:	ebf57b67 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  62ca5c:	e1a00004 	mov	r0, r4
  62ca60:	e59d1014 	ldr	r1, [sp, #20]
  62ca64:	e1a02007 	mov	r2, r7
  62ca68:	eb00097c 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62ca6c:	e594303c 	ldr	r3, [r4, #60]
  62ca70:	e593301c 	ldr	r3, [r3, #28]
  62ca74:	e584303c 	str	r3, [r4, #60]
  62ca78:	e593301c 	ldr	r3, [r3, #28]
  62ca7c:	e584303c 	str	r3, [r4, #60]
  62ca80:	eafffebe 	b	62c580 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x108>
  62ca84:	ebf50fe8 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  62ca88:	e2860008 	add	r0, r6, #8	; 0x8
  62ca8c:	e3e01000 	mvn	r1, #0	; 0x0
  62ca90:	eb195d12 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  62ca94:	e3500000 	cmp	r0, #0	; 0x0
  62ca98:	caffff11 	bgt	62c6e4 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x26c>
  62ca9c:	e1a00006 	mov	r0, r6
  62caa0:	e28d103c 	add	r1, sp, #60	; 0x3c
  62caa4:	eb190532 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  62caa8:	eaffff0d 	b	62c6e4 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x26c>
  62caac:	e2880008 	add	r0, r8, #8	; 0x8
  62cab0:	e3e01000 	mvn	r1, #0	; 0x0
  62cab4:	eb195d09 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  62cab8:	e3500000 	cmp	r0, #0	; 0x0
  62cabc:	cafffe9e 	bgt	62c53c <_ZN10VehicleTabC1EP7VehiclePKcS3_+0xc4>
  62cac0:	e1a00008 	mov	r0, r8
  62cac4:	ebf57e8c 	bl	38c4fc <_Z10GlitchFreePv>
  62cac8:	eafffe9b 	b	62c53c <_ZN10VehicleTabC1EP7VehiclePKcS3_+0xc4>
  62cacc:	e2860008 	add	r0, r6, #8	; 0x8
  62cad0:	e3e01000 	mvn	r1, #0	; 0x0
  62cad4:	eb195d01 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  62cad8:	e3500000 	cmp	r0, #0	; 0x0
  62cadc:	caffff08 	bgt	62c704 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x28c>
  62cae0:	e1a00006 	mov	r0, r6
  62cae4:	e28d1034 	add	r1, sp, #52	; 0x34
  62cae8:	eb190521 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  62caec:	eaffff04 	b	62c704 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x28c>
  62caf0:	e2860008 	add	r0, r6, #8	; 0x8
  62caf4:	e3e01000 	mvn	r1, #0	; 0x0
  62caf8:	eb195cf8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  62cafc:	e3500000 	cmp	r0, #0	; 0x0
  62cb00:	cafffefb 	bgt	62c6f4 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x27c>
  62cb04:	e1a00006 	mov	r0, r6
  62cb08:	e28d1038 	add	r1, sp, #56	; 0x38
  62cb0c:	eb190518 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  62cb10:	eafffef7 	b	62c6f4 <_ZN10VehicleTabC1EP7VehiclePKcS3_+0x27c>
  62cb14:	00859018 	.word	0x00859018
  62cb18:	00004038 	.word	0x00004038
  62cb1c:	000047e0 	.word	0x000047e0
  62cb20:	00004b4c 	.word	0x00004b4c
  62cb24:	00002ba4 	.word	0x00002ba4
  62cb28:	00737bc4 	.word	0x00737bc4
  62cb2c:	00002a74 	.word	0x00002a74
  62cb30:	007022d4 	.word	0x007022d4
  62cb34:	00729018 	.word	0x00729018
  62cb38:	00729060 	.word	0x00729060
  62cb3c:	00729008 	.word	0x00729008
  62cb40:	00728ff4 	.word	0x00728ff4
  62cb44:	00722448 	.word	0x00722448
  62cb48:	00728fbc 	.word	0x00728fbc
  62cb4c:	00728fb0 	.word	0x00728fb0
  62cb50:	00728fac 	.word	0x00728fac
  62cb54:	00728fa8 	.word	0x00728fa8
  62cb58:	00728f04 	.word	0x00728f04
  62cb5c:	00722228 	.word	0x00722228
  62cb60:	00728ee8 	.word	0x00728ee8
  62cb64:	007226bc 	.word	0x007226bc
  62cb68:	00728ee8 	.word	0x00728ee8
  62cb6c:	00728e98 	.word	0x00728e98
  62cb70:	00728e90 	.word	0x00728e90
  62cb74:	00722474 	.word	0x00722474
  62cb78:	00728e6c 	.word	0x00728e6c
  62cb7c:	00728e6c 	.word	0x00728e6c
  62cb80:	00728e68 	.word	0x00728e68
  62cb84:	00728e68 	.word	0x00728e68
  62cb88:	00728e5c 	.word	0x00728e5c
  62cb8c:	00722270 	.word	0x00722270
  62cb90:	006fef28 	.word	0x006fef28
  62cb94:	00722254 	.word	0x00722254
  62cb98:	0071b48c 	.word	0x0071b48c
  62cb9c:	00728c0c 	.word	0x00728c0c
  62cba0:	00728c48 	.word	0x00728c48
  62cba4:	00728c54 	.word	0x00728c54
  62cba8:	000027b0 	.word	0x000027b0
  62cbac:	00728bf0 	.word	0x00728bf0
  62cbb0:	007227c8 	.word	0x007227c8
  62cbb4:	00003960 	.word	0x00003960
  62cbb8:	00728bdc 	.word	0x00728bdc
  62cbbc:	00002810 	.word	0x00002810
  62cbc0:	00728bd4 	.word	0x00728bd4
  62cbc4:	00728c2c 	.word	0x00728c2c
  62cbc8:	00728c18 	.word	0x00728c18
  62cbcc:	000043c0 	.word	0x000043c0
  62cbd0:	00728bc0 	.word	0x00728bc0
  62cbd4:	000042f8 	.word	0x000042f8
  62cbd8:	00728bb8 	.word	0x00728bb8
  62cbdc:	00728bb8 	.word	0x00728bb8
  62cbe0:	00000fd8 	.word	0x00000fd8
  62cbe4:	007176e0 	.word	0x007176e0
  62cbe8:	00002098 	.word	0x00002098
  62cbec:	00721fbc 	.word	0x00721fbc
  62cbf0:	00003354 	.word	0x00003354
  62cbf4:	00734f04 	.word	0x00734f04
  62cbf8:	00002528 	.word	0x00002528
  62cbfc:	00003680 	.word	0x00003680
  62cc00:	000010e8 	.word	0x000010e8
