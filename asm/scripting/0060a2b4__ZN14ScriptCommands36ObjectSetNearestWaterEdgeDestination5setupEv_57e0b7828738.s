/* _ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv
 * ScriptCommands::ObjectSetNearestWaterEdgeDestination::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18064
 * Address: 0x0060a2b4  Size: 0x478
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18064
 * Status: analysis listing
 */

0060a2b4 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv>:
  60a2b4:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  60a2b8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  60a2bc:	e2801010 	add	r1, r0, #16	; 0x10
  60a2c0:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  60a2c4:	e5900004 	ldr	r0, [r0, #4]
  60a2c8:	ebf9e1eb 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60a2cc:	e590304c 	ldr	r3, [r0, #76]
  60a2d0:	e1a04000 	mov	r4, r0
  60a2d4:	e5933010 	ldr	r3, [r3, #16]
  60a2d8:	e353000a 	cmp	r3, #10	; 0xa
  60a2dc:	0a000002 	beq	60a2ec <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x38>
  60a2e0:	e28dd04c 	add	sp, sp, #76	; 0x4c
  60a2e4:	ecbd8b04 	vldmia	sp!, {d8-d9}
  60a2e8:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  60a2ec:	e28d502c 	add	r5, sp, #44	; 0x2c
  60a2f0:	eddf8aec 	flds	s17, [pc, #944]
  60a2f4:	e1a00005 	mov	r0, r5
  60a2f8:	edcd8a0e 	fsts	s17, [sp, #56]
  60a2fc:	edcd8a0f 	fsts	s17, [sp, #60]
  60a300:	edcd8a10 	fsts	s17, [sp, #64]
  60a304:	e1a01004 	mov	r1, r4
  60a308:	e28d7020 	add	r7, sp, #32	; 0x20
  60a30c:	e28d6044 	add	r6, sp, #68	; 0x44
  60a310:	e3e03000 	mvn	r3, #0	; 0x0
  60a314:	e58d3044 	str	r3, [sp, #68]
  60a318:	e28d8014 	add	r8, sp, #20	; 0x14
  60a31c:	e5943000 	ldr	r3, [r4]
  60a320:	e3a0a001 	mov	sl, #1	; 0x1
  60a324:	e1a0e00f 	mov	lr, pc
  60a328:	e593f06c 	ldr	pc, [r3, #108]
  60a32c:	e1a02006 	mov	r2, r6
  60a330:	e1a03005 	mov	r3, r5
  60a334:	e1a00007 	mov	r0, r7
  60a338:	e3a01000 	mov	r1, #0	; 0x0
  60a33c:	edcd8a00 	fsts	s17, [sp]
  60a340:	edcd8a01 	fsts	s17, [sp, #4]
  60a344:	e58da008 	str	sl, [sp, #8]
  60a348:	ebf75284 	bl	3ded60 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb>
  60a34c:	e1a00008 	mov	r0, r8
  60a350:	e1a01004 	mov	r1, r4
  60a354:	e5943000 	ldr	r3, [r4]
  60a358:	ed9d8a09 	flds	s16, [sp, #36]
  60a35c:	ed9d9a08 	flds	s18, [sp, #32]
  60a360:	eddd9a0a 	flds	s19, [sp, #40]
  60a364:	e1a0e00f 	mov	lr, pc
  60a368:	e593f06c 	ldr	pc, [r3, #108]
  60a36c:	eddd7a06 	flds	s15, [sp, #24]
  60a370:	ee787a67 	fsubs	s15, s16, s15
  60a374:	ed8d8a0f 	fsts	s16, [sp, #60]
  60a378:	ed8d9a0e 	fsts	s18, [sp, #56]
  60a37c:	edcd9a10 	fsts	s19, [sp, #64]
  60a380:	e1a00005 	mov	r0, r5
  60a384:	e1a01004 	mov	r1, r4
  60a388:	e5943000 	ldr	r3, [r4]
  60a38c:	ee278aa7 	fmuls	s16, s15, s15
  60a390:	eddd7a05 	flds	s15, [sp, #20]
  60a394:	ee399a67 	fsubs	s18, s18, s15
  60a398:	eddd7a07 	flds	s15, [sp, #28]
  60a39c:	ee098a09 	fmacs	s16, s18, s18
  60a3a0:	ee799ae7 	fsubs	s19, s19, s15
  60a3a4:	e1a0e00f 	mov	lr, pc
  60a3a8:	e593f06c 	ldr	pc, [r3, #108]
  60a3ac:	e1a0100a 	mov	r1, sl
  60a3b0:	e1a00007 	mov	r0, r7
  60a3b4:	e1a02006 	mov	r2, r6
  60a3b8:	e1a03005 	mov	r3, r5
  60a3bc:	edcd8a01 	fsts	s17, [sp, #4]
  60a3c0:	edcd8a00 	fsts	s17, [sp]
  60a3c4:	e58da008 	str	sl, [sp, #8]
  60a3c8:	ebf75264 	bl	3ded60 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb>
  60a3cc:	e5943000 	ldr	r3, [r4]
  60a3d0:	e1a00008 	mov	r0, r8
  60a3d4:	e1a01004 	mov	r1, r4
  60a3d8:	eddd8a08 	flds	s17, [sp, #32]
  60a3dc:	ed9d9a09 	flds	s18, [sp, #36]
  60a3e0:	ee098aa9 	fmacs	s16, s19, s19
  60a3e4:	eddd9a0a 	flds	s19, [sp, #40]
  60a3e8:	e1a0e00f 	mov	lr, pc
  60a3ec:	e593f06c 	ldr	pc, [r3, #108]
  60a3f0:	eddd7a06 	flds	s15, [sp, #24]
  60a3f4:	ed9d7a05 	flds	s14, [sp, #20]
  60a3f8:	ee797a67 	fsubs	s15, s18, s15
  60a3fc:	ee677aa7 	fmuls	s15, s15, s15
  60a400:	ee387ac7 	fsubs	s14, s17, s14
  60a404:	ee477a07 	fmacs	s15, s14, s14
  60a408:	ed9d7a07 	flds	s14, [sp, #28]
  60a40c:	eeff6a00 	fconsts	s13, #240
  60a410:	ee397ac7 	fsubs	s14, s19, s14
  60a414:	eeb48a66 	fcmps	s16, s13
  60a418:	ee477a07 	fmacs	s15, s14, s14
  60a41c:	eef1fa10 	fmstat
  60a420:	1a0000bd 	bne	60a71c <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x468>
  60a424:	eeb08a67 	fcpys	s16, s15
  60a428:	edcd8a0e 	fsts	s17, [sp, #56]
  60a42c:	ed8d9a0f 	fsts	s18, [sp, #60]
  60a430:	edcd9a10 	fsts	s19, [sp, #64]
  60a434:	e1a00005 	mov	r0, r5
  60a438:	e1a01004 	mov	r1, r4
  60a43c:	e5943000 	ldr	r3, [r4]
  60a440:	e1a0e00f 	mov	lr, pc
  60a444:	e593f06c 	ldr	pc, [r3, #108]
  60a448:	e1a00007 	mov	r0, r7
  60a44c:	e3a01002 	mov	r1, #2	; 0x2
  60a450:	e1a02006 	mov	r2, r6
  60a454:	e1a03005 	mov	r3, r5
  60a458:	eddf7a92 	flds	s15, [pc, #584]
  60a45c:	e3a0c001 	mov	ip, #1	; 0x1
  60a460:	edcd7a01 	fsts	s15, [sp, #4]
  60a464:	edcd7a00 	fsts	s15, [sp]
  60a468:	e58dc008 	str	ip, [sp, #8]
  60a46c:	ebf7523b 	bl	3ded60 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb>
  60a470:	e5943000 	ldr	r3, [r4]
  60a474:	e1a00008 	mov	r0, r8
  60a478:	e1a01004 	mov	r1, r4
  60a47c:	eddd8a08 	flds	s17, [sp, #32]
  60a480:	ed9d9a09 	flds	s18, [sp, #36]
  60a484:	eddd9a0a 	flds	s19, [sp, #40]
  60a488:	e1a0e00f 	mov	lr, pc
  60a48c:	e593f06c 	ldr	pc, [r3, #108]
  60a490:	eddd7a06 	flds	s15, [sp, #24]
  60a494:	ee797a67 	fsubs	s15, s18, s15
  60a498:	ed9d7a05 	flds	s14, [sp, #20]
  60a49c:	ee677aa7 	fmuls	s15, s15, s15
  60a4a0:	ee387ac7 	fsubs	s14, s17, s14
  60a4a4:	ee477a07 	fmacs	s15, s14, s14
  60a4a8:	ed9d7a07 	flds	s14, [sp, #28]
  60a4ac:	eeff6a00 	fconsts	s13, #240
  60a4b0:	ee397ac7 	fsubs	s14, s19, s14
  60a4b4:	eeb48a66 	fcmps	s16, s13
  60a4b8:	ee477a07 	fmacs	s15, s14, s14
  60a4bc:	eef1fa10 	fmstat
  60a4c0:	1a000091 	bne	60a70c <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x458>
  60a4c4:	eeb08a67 	fcpys	s16, s15
  60a4c8:	edcd8a0e 	fsts	s17, [sp, #56]
  60a4cc:	ed8d9a0f 	fsts	s18, [sp, #60]
  60a4d0:	edcd9a10 	fsts	s19, [sp, #64]
  60a4d4:	e1a00005 	mov	r0, r5
  60a4d8:	e1a01004 	mov	r1, r4
  60a4dc:	e5943000 	ldr	r3, [r4]
  60a4e0:	e1a0e00f 	mov	lr, pc
  60a4e4:	e593f06c 	ldr	pc, [r3, #108]
  60a4e8:	e1a00007 	mov	r0, r7
  60a4ec:	e3a01003 	mov	r1, #3	; 0x3
  60a4f0:	e1a02006 	mov	r2, r6
  60a4f4:	e1a03005 	mov	r3, r5
  60a4f8:	eddf7a6a 	flds	s15, [pc, #424]
  60a4fc:	e3a0c001 	mov	ip, #1	; 0x1
  60a500:	edcd7a01 	fsts	s15, [sp, #4]
  60a504:	edcd7a00 	fsts	s15, [sp]
  60a508:	e58dc008 	str	ip, [sp, #8]
  60a50c:	ebf75213 	bl	3ded60 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb>
  60a510:	e5943000 	ldr	r3, [r4]
  60a514:	e1a00008 	mov	r0, r8
  60a518:	e1a01004 	mov	r1, r4
  60a51c:	eddd8a08 	flds	s17, [sp, #32]
  60a520:	ed9d9a09 	flds	s18, [sp, #36]
  60a524:	eddd9a0a 	flds	s19, [sp, #40]
  60a528:	e1a0e00f 	mov	lr, pc
  60a52c:	e593f06c 	ldr	pc, [r3, #108]
  60a530:	eddd7a06 	flds	s15, [sp, #24]
  60a534:	ee797a67 	fsubs	s15, s18, s15
  60a538:	ed9d7a05 	flds	s14, [sp, #20]
  60a53c:	ee677aa7 	fmuls	s15, s15, s15
  60a540:	ee387ac7 	fsubs	s14, s17, s14
  60a544:	ee477a07 	fmacs	s15, s14, s14
  60a548:	ed9d7a07 	flds	s14, [sp, #28]
  60a54c:	eeff6a00 	fconsts	s13, #240
  60a550:	ee397ac7 	fsubs	s14, s19, s14
  60a554:	eeb48a66 	fcmps	s16, s13
  60a558:	ee477a07 	fmacs	s15, s14, s14
  60a55c:	eef1fa10 	fmstat
  60a560:	1a000065 	bne	60a6fc <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x448>
  60a564:	eeb08a67 	fcpys	s16, s15
  60a568:	edcd8a0e 	fsts	s17, [sp, #56]
  60a56c:	ed8d9a0f 	fsts	s18, [sp, #60]
  60a570:	edcd9a10 	fsts	s19, [sp, #64]
  60a574:	e1a00005 	mov	r0, r5
  60a578:	e1a01004 	mov	r1, r4
  60a57c:	e5943000 	ldr	r3, [r4]
  60a580:	e1a0e00f 	mov	lr, pc
  60a584:	e593f06c 	ldr	pc, [r3, #108]
  60a588:	e1a00007 	mov	r0, r7
  60a58c:	e3a01004 	mov	r1, #4	; 0x4
  60a590:	e1a02006 	mov	r2, r6
  60a594:	e1a03005 	mov	r3, r5
  60a598:	eddf7a42 	flds	s15, [pc, #264]
  60a59c:	e3a0c001 	mov	ip, #1	; 0x1
  60a5a0:	edcd7a01 	fsts	s15, [sp, #4]
  60a5a4:	edcd7a00 	fsts	s15, [sp]
  60a5a8:	e58dc008 	str	ip, [sp, #8]
  60a5ac:	ebf751eb 	bl	3ded60 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb>
  60a5b0:	e5943000 	ldr	r3, [r4]
  60a5b4:	e1a00008 	mov	r0, r8
  60a5b8:	e1a01004 	mov	r1, r4
  60a5bc:	eddd8a08 	flds	s17, [sp, #32]
  60a5c0:	ed9d9a09 	flds	s18, [sp, #36]
  60a5c4:	eddd9a0a 	flds	s19, [sp, #40]
  60a5c8:	e1a0e00f 	mov	lr, pc
  60a5cc:	e593f06c 	ldr	pc, [r3, #108]
  60a5d0:	eddd7a06 	flds	s15, [sp, #24]
  60a5d4:	ee797a67 	fsubs	s15, s18, s15
  60a5d8:	ed9d7a05 	flds	s14, [sp, #20]
  60a5dc:	ee677aa7 	fmuls	s15, s15, s15
  60a5e0:	ee387ac7 	fsubs	s14, s17, s14
  60a5e4:	ee477a07 	fmacs	s15, s14, s14
  60a5e8:	ed9d7a07 	flds	s14, [sp, #28]
  60a5ec:	eeff6a00 	fconsts	s13, #240
  60a5f0:	ee397ac7 	fsubs	s14, s19, s14
  60a5f4:	eeb48a66 	fcmps	s16, s13
  60a5f8:	ee477a07 	fmacs	s15, s14, s14
  60a5fc:	eef1fa10 	fmstat
  60a600:	1a000039 	bne	60a6ec <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x438>
  60a604:	eeb08a67 	fcpys	s16, s15
  60a608:	edcd8a0e 	fsts	s17, [sp, #56]
  60a60c:	ed8d9a0f 	fsts	s18, [sp, #60]
  60a610:	edcd9a10 	fsts	s19, [sp, #64]
  60a614:	e1a00005 	mov	r0, r5
  60a618:	e1a01004 	mov	r1, r4
  60a61c:	e5943000 	ldr	r3, [r4]
  60a620:	e1a0e00f 	mov	lr, pc
  60a624:	e593f06c 	ldr	pc, [r3, #108]
  60a628:	e1a00007 	mov	r0, r7
  60a62c:	e1a02006 	mov	r2, r6
  60a630:	e1a03005 	mov	r3, r5
  60a634:	e3a01005 	mov	r1, #5	; 0x5
  60a638:	eddf7a1a 	flds	s15, [pc, #104]
  60a63c:	e3a0c001 	mov	ip, #1	; 0x1
  60a640:	edcd7a01 	fsts	s15, [sp, #4]
  60a644:	edcd7a00 	fsts	s15, [sp]
  60a648:	e58dc008 	str	ip, [sp, #8]
  60a64c:	ebf751c3 	bl	3ded60 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb>
  60a650:	e1a00008 	mov	r0, r8
  60a654:	e5943000 	ldr	r3, [r4]
  60a658:	e1a01004 	mov	r1, r4
  60a65c:	eddd8a08 	flds	s17, [sp, #32]
  60a660:	ed9d9a09 	flds	s18, [sp, #36]
  60a664:	eddd9a0a 	flds	s19, [sp, #40]
  60a668:	e1a0e00f 	mov	lr, pc
  60a66c:	e593f06c 	ldr	pc, [r3, #108]
  60a670:	eddd7a06 	flds	s15, [sp, #24]
  60a674:	ee797a67 	fsubs	s15, s18, s15
  60a678:	ed9d7a05 	flds	s14, [sp, #20]
  60a67c:	ee677aa7 	fmuls	s15, s15, s15
  60a680:	ee387ac7 	fsubs	s14, s17, s14
  60a684:	ee477a07 	fmacs	s15, s14, s14
  60a688:	ed9d7a07 	flds	s14, [sp, #28]
  60a68c:	eeff6a00 	fconsts	s13, #240
  60a690:	ee397ac7 	fsubs	s14, s19, s14
  60a694:	eeb48a66 	fcmps	s16, s13
  60a698:	ee477a07 	fmacs	s15, s14, s14
  60a69c:	eef1fa10 	fmstat
  60a6a0:	1a00000d 	bne	60a6dc <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x428>
  60a6a4:	ea000000 	b	60a6ac <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x3f8>
  60a6a8:	00000000 	.word	0x00000000
  60a6ac:	edcd8a0e 	fsts	s17, [sp, #56]
  60a6b0:	ed8d9a0f 	fsts	s18, [sp, #60]
  60a6b4:	edcd9a10 	fsts	s19, [sp, #64]
  60a6b8:	e1a00004 	mov	r0, r4
  60a6bc:	e28d1038 	add	r1, sp, #56	; 0x38
  60a6c0:	e3a02064 	mov	r2, #100	; 0x64
  60a6c4:	e3a03001 	mov	r3, #1	; 0x1
  60a6c8:	e3a0c000 	mov	ip, #0	; 0x0
  60a6cc:	e58dc004 	str	ip, [sp, #4]
  60a6d0:	e58dc000 	str	ip, [sp]
  60a6d4:	ebfd9b06 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  60a6d8:	eaffff00 	b	60a2e0 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x2c>
  60a6dc:	eef47ac8 	fcmpes	s15, s16
  60a6e0:	eef1fa10 	fmstat
  60a6e4:	5afffff3 	bpl	60a6b8 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x404>
  60a6e8:	eaffffef 	b	60a6ac <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x3f8>
  60a6ec:	eeb48ae7 	fcmpes	s16, s15
  60a6f0:	eef1fa10 	fmstat
  60a6f4:	caffffc2 	bgt	60a604 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x350>
  60a6f8:	eaffffc5 	b	60a614 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x360>
  60a6fc:	eeb48ae7 	fcmpes	s16, s15
  60a700:	eef1fa10 	fmstat
  60a704:	caffff96 	bgt	60a564 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x2b0>
  60a708:	eaffff99 	b	60a574 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x2c0>
  60a70c:	eeb48ae7 	fcmpes	s16, s15
  60a710:	eef1fa10 	fmstat
  60a714:	caffff6a 	bgt	60a4c4 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x210>
  60a718:	eaffff6d 	b	60a4d4 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x220>
  60a71c:	eeb48ae7 	fcmpes	s16, s15
  60a720:	eef1fa10 	fmstat
  60a724:	caffff3e 	bgt	60a424 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x170>
  60a728:	eaffff41 	b	60a434 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x180>
