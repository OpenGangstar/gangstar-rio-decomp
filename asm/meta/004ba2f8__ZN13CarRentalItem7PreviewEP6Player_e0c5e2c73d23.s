/* _ZN13CarRentalItem7PreviewEP6Player
 * CarRentalItem::Preview(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31567
 * Address: 0x004ba2f8  Size: 0x378
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31567
 * Status: analysis listing
 */

004ba2f8 <_ZN13CarRentalItem7PreviewEP6Player>:
  4ba2f8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ba2fc:	e59f1348 	ldr	r1, [pc, #840]	; 4ba64c <_ZN13CarRentalItem7PreviewEP6Player+0x354>
  4ba300:	e24dd048 	sub	sp, sp, #72	; 0x48
  4ba304:	e1a08000 	mov	r8, r0
  4ba308:	e28d4040 	add	r4, sp, #64	; 0x40
  4ba30c:	e28d2044 	add	r2, sp, #68	; 0x44
  4ba310:	e08f1001 	add	r1, pc, r1
  4ba314:	e1a00004 	mov	r0, r4
  4ba318:	ebfceb4a 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4ba31c:	e1a00004 	mov	r0, r4
  4ba320:	eb0270aa 	bl	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4ba324:	e59f6324 	ldr	r6, [pc, #804]	; 4ba650 <_ZN13CarRentalItem7PreviewEP6Player+0x358>
  4ba328:	e59f3324 	ldr	r3, [pc, #804]	; 4ba654 <_ZN13CarRentalItem7PreviewEP6Player+0x35c>
  4ba32c:	e08f6006 	add	r6, pc, r6
  4ba330:	e59d4040 	ldr	r4, [sp, #64]
  4ba334:	e7963003 	ldr	r3, [r6, r3]
  4ba338:	e244400c 	sub	r4, r4, #12	; 0xc
  4ba33c:	e1540003 	cmp	r4, r3
  4ba340:	e1a07000 	mov	r7, r0
  4ba344:	1a0000b4 	bne	4ba61c <_ZN13CarRentalItem7PreviewEP6Player+0x324>
  4ba348:	e3570000 	cmp	r7, #0	; 0x0
  4ba34c:	0a00009d 	beq	4ba5c8 <_ZN13CarRentalItem7PreviewEP6Player+0x2d0>
  4ba350:	e5d83028 	ldrb	r3, [r8, #40]
  4ba354:	e598201c 	ldr	r2, [r8, #28]
  4ba358:	e3530000 	cmp	r3, #0	; 0x0
  4ba35c:	e5989024 	ldr	r9, [r8, #36]
  4ba360:	1a00009a 	bne	4ba5d0 <_ZN13CarRentalItem7PreviewEP6Player+0x2d8>
  4ba364:	e1a0a002 	mov	sl, r2
  4ba368:	e59f32e8 	ldr	r3, [pc, #744]	; 4ba658 <_ZN13CarRentalItem7PreviewEP6Player+0x360>
  4ba36c:	e1a0100a 	mov	r1, sl
  4ba370:	e7965003 	ldr	r5, [r6, r3]
  4ba374:	e1a00005 	mov	r0, r5
  4ba378:	eb048c4f 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  4ba37c:	e59fc2d8 	ldr	ip, [pc, #728]	; 4ba65c <_ZN13CarRentalItem7PreviewEP6Player+0x364>
  4ba380:	e3073af0 	movw	r3, #31472	; 0x7af0
  4ba384:	e3a02000 	mov	r2, #0	; 0x0
  4ba388:	e3403001 	movt	r3, #1	; 0x1
  4ba38c:	e796c00c 	ldr	ip, [r6, ip]
  4ba390:	e59cc000 	ldr	ip, [ip]
  4ba394:	e79c3003 	ldr	r3, [ip, r3]
  4ba398:	e1a04000 	mov	r4, r0
  4ba39c:	e1a00005 	mov	r0, r5
  4ba3a0:	e5935010 	ldr	r5, [r3, #16]
  4ba3a4:	e1a01004 	mov	r1, r4
  4ba3a8:	e585801c 	str	r8, [r5, #28]
  4ba3ac:	eb048e29 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4ba3b0:	e1a00004 	mov	r0, r4
  4ba3b4:	e5943000 	ldr	r3, [r4]
  4ba3b8:	e1a0e00f 	mov	lr, pc
  4ba3bc:	e593f040 	ldr	pc, [r3, #64]
  4ba3c0:	e5942000 	ldr	r2, [r4]
  4ba3c4:	e5973000 	ldr	r3, [r7]
  4ba3c8:	e1a01007 	mov	r1, r7
  4ba3cc:	e28d0030 	add	r0, sp, #48	; 0x30
  4ba3d0:	e592807c 	ldr	r8, [r2, #124]
  4ba3d4:	e1a0e00f 	mov	lr, pc
  4ba3d8:	e593f06c 	ldr	pc, [r3, #108]
  4ba3dc:	e1a0100a 	mov	r1, sl
  4ba3e0:	e28d0024 	add	r0, sp, #36	; 0x24
  4ba3e4:	eb00057d 	bl	4bb9e0 <_Z28getShopModelOffsetForUpdate3i>
  4ba3e8:	ed9d7a09 	flds	s14, [sp, #36]
  4ba3ec:	eddd5a0e 	flds	s11, [sp, #56]
  4ba3f0:	eddd6a0c 	flds	s13, [sp, #48]
  4ba3f4:	ed9d6a0d 	flds	s12, [sp, #52]
  4ba3f8:	ee766a87 	fadds	s13, s13, s14
  4ba3fc:	ed9d7a0a 	flds	s14, [sp, #40]
  4ba400:	eddf7a8e 	flds	s15, [pc, #568]
  4ba404:	e28d1018 	add	r1, sp, #24	; 0x18
  4ba408:	e1a00004 	mov	r0, r4
  4ba40c:	ee366a07 	fadds	s12, s12, s14
  4ba410:	ed9d7a0b 	flds	s14, [sp, #44]
  4ba414:	ee357a87 	fadds	s14, s11, s14
  4ba418:	eddf5a89 	flds	s11, [pc, #548]
  4ba41c:	ee366a27 	fadds	s12, s12, s15
  4ba420:	ee377a25 	fadds	s14, s14, s11
  4ba424:	ed8d6a07 	fsts	s12, [sp, #28]
  4ba428:	ee767aa7 	fadds	s15, s13, s15
  4ba42c:	ed8d7a08 	fsts	s14, [sp, #32]
  4ba430:	edcd7a06 	fsts	s15, [sp, #24]
  4ba434:	e12fff38 	blx	r8
  4ba438:	e5942000 	ldr	r2, [r4]
  4ba43c:	e5973000 	ldr	r3, [r7]
  4ba440:	e1a00007 	mov	r0, r7
  4ba444:	e5927084 	ldr	r7, [r2, #132]
  4ba448:	e1a0e00f 	mov	lr, pc
  4ba44c:	e593f070 	ldr	pc, [r3, #112]
  4ba450:	e1a01000 	mov	r1, r0
  4ba454:	e1a00004 	mov	r0, r4
  4ba458:	e12fff37 	blx	r7
  4ba45c:	e1a00004 	mov	r0, r4
  4ba460:	e5943000 	ldr	r3, [r4]
  4ba464:	e3a01000 	mov	r1, #0	; 0x0
  4ba468:	e1a0e00f 	mov	lr, pc
  4ba46c:	e593f0c0 	ldr	pc, [r3, #192]
  4ba470:	e5940024 	ldr	r0, [r4, #36]
  4ba474:	e3500000 	cmp	r0, #0	; 0x0
  4ba478:	0a00000a 	beq	4ba4a8 <_ZN13CarRentalItem7PreviewEP6Player+0x1b0>
  4ba47c:	ee079a90 	fmsr	s15, r9
  4ba480:	eeb87ae7 	fsitos	s14, s15
  4ba484:	eddf7a6f 	flds	s15, [pc, #444]
  4ba488:	e5903000 	ldr	r3, [r0]
  4ba48c:	e28d100c 	add	r1, sp, #12	; 0xc
  4ba490:	e5933098 	ldr	r3, [r3, #152]
  4ba494:	eec77a27 	fdivs	s15, s14, s15
  4ba498:	edcd7a05 	fsts	s15, [sp, #20]
  4ba49c:	edcd7a03 	fsts	s15, [sp, #12]
  4ba4a0:	edcd7a04 	fsts	s15, [sp, #16]
  4ba4a4:	e12fff33 	blx	r3
  4ba4a8:	e5943000 	ldr	r3, [r4]
  4ba4ac:	e1a00004 	mov	r0, r4
  4ba4b0:	e3a0100f 	mov	r1, #15	; 0xf
  4ba4b4:	e1a0e00f 	mov	lr, pc
  4ba4b8:	e593f0c0 	ldr	pc, [r3, #192]
  4ba4bc:	e59f319c 	ldr	r3, [pc, #412]	; 4ba660 <_ZN13CarRentalItem7PreviewEP6Player+0x368>
  4ba4c0:	e5854018 	str	r4, [r5, #24]
  4ba4c4:	e7963003 	ldr	r3, [r6, r3]
  4ba4c8:	e5936000 	ldr	r6, [r3]
  4ba4cc:	e5967004 	ldr	r7, [r6, #4]
  4ba4d0:	e3570000 	cmp	r7, #0	; 0x0
  4ba4d4:	11a03004 	movne	r3, r4
  4ba4d8:	0a000044 	beq	4ba5f0 <_ZN13CarRentalItem7PreviewEP6Player+0x2f8>
  4ba4dc:	e5933024 	ldr	r3, [r3, #36]
  4ba4e0:	e5972000 	ldr	r2, [r7]
  4ba4e4:	e3530000 	cmp	r3, #0	; 0x0
  4ba4e8:	e5925070 	ldr	r5, [r2, #112]
  4ba4ec:	e58d303c 	str	r3, [sp, #60]
  4ba4f0:	0a000005 	beq	4ba50c <_ZN13CarRentalItem7PreviewEP6Player+0x214>
  4ba4f4:	e5932000 	ldr	r2, [r3]
  4ba4f8:	e3a01001 	mov	r1, #1	; 0x1
  4ba4fc:	e512000c 	ldr	r0, [r2, #-12]
  4ba500:	e2800004 	add	r0, r0, #4	; 0x4
  4ba504:	e0830000 	add	r0, r3, r0
  4ba508:	ebfb31cc 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ba50c:	e1a00007 	mov	r0, r7
  4ba510:	e28d103c 	add	r1, sp, #60	; 0x3c
  4ba514:	e12fff35 	blx	r5
  4ba518:	e59d303c 	ldr	r3, [sp, #60]
  4ba51c:	e3530000 	cmp	r3, #0	; 0x0
  4ba520:	0a000003 	beq	4ba534 <_ZN13CarRentalItem7PreviewEP6Player+0x23c>
  4ba524:	e5932000 	ldr	r2, [r3]
  4ba528:	e512000c 	ldr	r0, [r2, #-12]
  4ba52c:	e0830000 	add	r0, r3, r0
  4ba530:	ebfb3c29 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ba534:	e594304c 	ldr	r3, [r4, #76]
  4ba538:	e5d33020 	ldrb	r3, [r3, #32]
  4ba53c:	e3530000 	cmp	r3, #0	; 0x0
  4ba540:	0a000020 	beq	4ba5c8 <_ZN13CarRentalItem7PreviewEP6Player+0x2d0>
  4ba544:	e1a01004 	mov	r1, r4
  4ba548:	e1a0000d 	mov	r0, sp
  4ba54c:	e5943000 	ldr	r3, [r4]
  4ba550:	e1a0500d 	mov	r5, sp
  4ba554:	e1a0e00f 	mov	lr, pc
  4ba558:	e593f06c 	ldr	pc, [r3, #108]
  4ba55c:	e2843c07 	add	r3, r4, #1792	; 0x700
  4ba560:	eddd6a02 	flds	s13, [sp, #8]
  4ba564:	e2833004 	add	r3, r3, #4	; 0x4
  4ba568:	eddf7a34 	flds	s15, [pc, #208]
  4ba56c:	ed937a00 	flds	s14, [r3]
  4ba570:	ee367ac7 	fsubs	s14, s13, s14
  4ba574:	eddd6a01 	flds	s13, [sp, #4]
  4ba578:	e2843c07 	add	r3, r4, #1792	; 0x700
  4ba57c:	e1a00004 	mov	r0, r4
  4ba580:	e2833008 	add	r3, r3, #8	; 0x8
  4ba584:	e1a0100d 	mov	r1, sp
  4ba588:	ee766aa7 	fadds	s13, s13, s15
  4ba58c:	ed8d7a02 	fsts	s14, [sp, #8]
  4ba590:	ed936a00 	flds	s12, [r3]
  4ba594:	edcd6a01 	fsts	s13, [sp, #4]
  4ba598:	ee377a06 	fadds	s14, s14, s12
  4ba59c:	eddd6a00 	flds	s13, [sp]
  4ba5a0:	ee767aa7 	fadds	s15, s13, s15
  4ba5a4:	ed8d7a02 	fsts	s14, [sp, #8]
  4ba5a8:	edcd7a00 	fsts	s15, [sp]
  4ba5ac:	e5943000 	ldr	r3, [r4]
  4ba5b0:	e1a0e00f 	mov	lr, pc
  4ba5b4:	e593f07c 	ldr	pc, [r3, #124]
  4ba5b8:	e1a00004 	mov	r0, r4
  4ba5bc:	e5943000 	ldr	r3, [r4]
  4ba5c0:	e1a0e00f 	mov	lr, pc
  4ba5c4:	e593f1cc 	ldr	pc, [r3, #460]
  4ba5c8:	e28dd048 	add	sp, sp, #72	; 0x48
  4ba5cc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ba5d0:	e5d83011 	ldrb	r3, [r8, #17]
  4ba5d4:	e3530000 	cmp	r3, #0	; 0x0
  4ba5d8:	0affff61 	beq	4ba364 <_ZN13CarRentalItem7PreviewEP6Player+0x6c>
  4ba5dc:	e598a02c 	ldr	sl, [r8, #44]
  4ba5e0:	e37a0001 	cmn	sl, #1	; 0x1
  4ba5e4:	15989030 	ldrne	r9, [r8, #48]
  4ba5e8:	1affff5e 	bne	4ba368 <_ZN13CarRentalItem7PreviewEP6Player+0x70>
  4ba5ec:	eaffff5c 	b	4ba364 <_ZN13CarRentalItem7PreviewEP6Player+0x6c>
  4ba5f0:	e59f006c 	ldr	r0, [pc, #108]	; 4ba664 <_ZN13CarRentalItem7PreviewEP6Player+0x36c>
  4ba5f4:	e3a010a6 	mov	r1, #166	; 0xa6
  4ba5f8:	e59f2068 	ldr	r2, [pc, #104]	; 4ba668 <_ZN13CarRentalItem7PreviewEP6Player+0x370>
  4ba5fc:	e59f3068 	ldr	r3, [pc, #104]	; 4ba66c <_ZN13CarRentalItem7PreviewEP6Player+0x374>
  4ba600:	e08f0000 	add	r0, pc, r0
  4ba604:	e08f2002 	add	r2, pc, r2
  4ba608:	e08f3003 	add	r3, pc, r3
  4ba60c:	ebfadb5b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ba610:	e5953018 	ldr	r3, [r5, #24]
  4ba614:	e5967004 	ldr	r7, [r6, #4]
  4ba618:	eaffffaf 	b	4ba4dc <_ZN13CarRentalItem7PreviewEP6Player+0x1e4>
  4ba61c:	e2840008 	add	r0, r4, #8	; 0x8
  4ba620:	e3e01000 	mvn	r1, #0	; 0x0
  4ba624:	eb1f262d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ba628:	e3500000 	cmp	r0, #0	; 0x0
  4ba62c:	caffff45 	bgt	4ba348 <_ZN13CarRentalItem7PreviewEP6Player+0x50>
  4ba630:	e1a00004 	mov	r0, r4
  4ba634:	e3a01000 	mov	r1, #0	; 0x0
  4ba638:	ebfb4750 	bl	38c380 <_Z10CustomFreePvi>
  4ba63c:	eaffff41 	b	4ba348 <_ZN13CarRentalItem7PreviewEP6Player+0x50>
  4ba640:	00000000 	.word	0x00000000
  4ba644:	42b40000 	.word	0x42b40000
  4ba648:	42c80000 	.word	0x42c80000
  4ba64c:	00880d84 	.word	0x00880d84
  4ba650:	009cb178 	.word	0x009cb178
  4ba654:	000041b8 	.word	0x000041b8
  4ba658:	00003600 	.word	0x00003600
  4ba65c:	000047e0 	.word	0x000047e0
  4ba660:	00000618 	.word	0x00000618
  4ba664:	0086f794 	.word	0x0086f794
  4ba668:	0088a47c 	.word	0x0088a47c
  4ba66c:	0086f7c8 	.word	0x0086f7c8
