/* _ZN9WorldPart16updateBillboardsEv
 * WorldPart::updateBillboards()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14929
 * Address: 0x003ec410  Size: 0xa98
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldPart
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14929
 * Status: analysis listing
 */

003ec410 <_ZN9WorldPart16updateBillboardsEv>:
  3ec410:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3ec414:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  3ec418:	e59f6460 	ldr	r6, [pc, #1120]	; 3ec880 <_ZN9WorldPart16updateBillboardsEv+0x470>
  3ec41c:	e59f2460 	ldr	r2, [pc, #1120]	; 3ec884 <_ZN9WorldPart16updateBillboardsEv+0x474>
  3ec420:	e3073abc 	movw	r3, #31420	; 0x7abc
  3ec424:	e08f6006 	add	r6, pc, r6
  3ec428:	e3403001 	movt	r3, #1	; 0x1
  3ec42c:	e24ddf41 	sub	sp, sp, #260	; 0x104
  3ec430:	e1a07000 	mov	r7, r0
  3ec434:	e7962002 	ldr	r2, [r6, r2]
  3ec438:	e5922000 	ldr	r2, [r2]
  3ec43c:	e7923003 	ldr	r3, [r2, r3]
  3ec440:	e5934018 	ldr	r4, [r3, #24]
  3ec444:	e59410d8 	ldr	r1, [r4, #216]
  3ec448:	e3510000 	cmp	r1, #0	; 0x0
  3ec44c:	0a000002 	beq	3ec45c <_ZN9WorldPart16updateBillboardsEv+0x4c>
  3ec450:	e5903070 	ldr	r3, [r0, #112]
  3ec454:	e3530000 	cmp	r3, #0	; 0x0
  3ec458:	1a000002 	bne	3ec468 <_ZN9WorldPart16updateBillboardsEv+0x58>
  3ec45c:	e28ddf41 	add	sp, sp, #260	; 0x104
  3ec460:	ecbd8b10 	vldmia	sp!, {d8-d15}
  3ec464:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3ec468:	e28d00e4 	add	r0, sp, #228	; 0xe4
  3ec46c:	eb0ab11b 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  3ec470:	e59430d8 	ldr	r3, [r4, #216]
  3ec474:	e3530000 	cmp	r3, #0	; 0x0
  3ec478:	0a000269 	beq	3ece24 <_ZN9WorldPart16updateBillboardsEv+0xa14>
  3ec47c:	e1a00003 	mov	r0, r3
  3ec480:	e5933000 	ldr	r3, [r3]
  3ec484:	e1a0e00f 	mov	lr, pc
  3ec488:	e593f104 	ldr	pc, [r3, #260]
  3ec48c:	eddd7a39 	flds	s15, [sp, #228]
  3ec490:	ed9f8af8 	flds	s16, [pc, #992]
  3ec494:	edd06a01 	flds	s13, [r0, #4]
  3ec498:	ed907a00 	flds	s14, [r0]
  3ec49c:	ee377a67 	fsubs	s14, s14, s15
  3ec4a0:	eddd7a3a 	flds	s15, [sp, #232]
  3ec4a4:	e28d00d8 	add	r0, sp, #216	; 0xd8
  3ec4a8:	ed8d8a38 	fsts	s16, [sp, #224]
  3ec4ac:	ee767ae7 	fsubs	s15, s13, s15
  3ec4b0:	ed8d7a36 	fsts	s14, [sp, #216]
  3ec4b4:	edcd7a37 	fsts	s15, [sp, #220]
  3ec4b8:	eb0020c6 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3ec4bc:	e59f33c4 	ldr	r3, [pc, #964]	; 3ec888 <_ZN9WorldPart16updateBillboardsEv+0x478>
  3ec4c0:	e7965003 	ldr	r5, [r6, r3]
  3ec4c4:	e5953000 	ldr	r3, [r5]
  3ec4c8:	e3130001 	tst	r3, #1	; 0x1
  3ec4cc:	0a0000dc 	beq	3ec844 <_ZN9WorldPart16updateBillboardsEv+0x434>
  3ec4d0:	e59f83b4 	ldr	r8, [pc, #948]	; 3ec88c <_ZN9WorldPart16updateBillboardsEv+0x47c>
  3ec4d4:	e7963008 	ldr	r3, [r6, r8]
  3ec4d8:	ed9d7a37 	flds	s14, [sp, #220]
  3ec4dc:	edd37a01 	flds	s15, [r3, #4]
  3ec4e0:	ee677a27 	fmuls	s15, s14, s15
  3ec4e4:	ed935a00 	flds	s10, [r3]
  3ec4e8:	eddd6a36 	flds	s13, [sp, #216]
  3ec4ec:	edd35a02 	flds	s11, [r3, #8]
  3ec4f0:	ed9d6a38 	flds	s12, [sp, #224]
  3ec4f4:	ee467a85 	fmacs	s15, s13, s10
  3ec4f8:	ee467a25 	fmacs	s15, s12, s11
  3ec4fc:	eddf5ade 	flds	s11, [pc, #888]
  3ec500:	eef07ae7 	fabss	s15, s15
  3ec504:	eef47ae5 	fcmpes	s15, s11
  3ec508:	eef1fa10 	fmstat
  3ec50c:	83a02000 	movhi	r2, #0	; 0x0
  3ec510:	93a02001 	movls	r2, #1	; 0x1
  3ec514:	9d836a02 	fstsls	s12, [r3, #8]
  3ec518:	9dc36a00 	fstsls	s13, [r3]
  3ec51c:	9d837a01 	fstsls	s14, [r3, #4]
  3ec520:	e58d2004 	str	r2, [sp, #4]
  3ec524:	e59430d8 	ldr	r3, [r4, #216]
  3ec528:	e3530000 	cmp	r3, #0	; 0x0
  3ec52c:	0a00021e 	beq	3ecdac <_ZN9WorldPart16updateBillboardsEv+0x99c>
  3ec530:	e1a00003 	mov	r0, r3
  3ec534:	e5933000 	ldr	r3, [r3]
  3ec538:	e1a0e00f 	mov	lr, pc
  3ec53c:	e593f118 	ldr	pc, [r3, #280]
  3ec540:	eef77a08 	fconsts	s15, #120
  3ec544:	e5973020 	ldr	r3, [r7, #32]
  3ec548:	e3530000 	cmp	r3, #0	; 0x0
  3ec54c:	ee070a10 	fmsr	s14, r0
  3ec550:	ee677a27 	fmuls	s15, s14, s15
  3ec554:	ee27fa87 	fmuls	s30, s15, s14
  3ec558:	0a00021d 	beq	3ecdd4 <_ZN9WorldPart16updateBillboardsEv+0x9c4>
  3ec55c:	e2830f83 	add	r0, r3, #524	; 0x20c
  3ec560:	e2878060 	add	r8, r7, #96	; 0x60
  3ec564:	eb143b36 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3ec568:	e59f2320 	ldr	r2, [pc, #800]	; 3ec890 <_ZN9WorldPart16updateBillboardsEv+0x480>
  3ec56c:	e3a03000 	mov	r3, #0	; 0x0
  3ec570:	e58d3080 	str	r3, [sp, #128]
  3ec574:	e08f2002 	add	r2, pc, r2
  3ec578:	e58d307c 	str	r3, [sp, #124]
  3ec57c:	e58d2020 	str	r2, [sp, #32]
  3ec580:	e59f330c 	ldr	r3, [pc, #780]	; 3ec894 <_ZN9WorldPart16updateBillboardsEv+0x484>
  3ec584:	e59f230c 	ldr	r2, [pc, #780]	; 3ec898 <_ZN9WorldPart16updateBillboardsEv+0x488>
  3ec588:	e08f3003 	add	r3, pc, r3
  3ec58c:	e58d3028 	str	r3, [sp, #40]
  3ec590:	e08f2002 	add	r2, pc, r2
  3ec594:	e58d2024 	str	r2, [sp, #36]
  3ec598:	e2872020 	add	r2, r7, #32	; 0x20
  3ec59c:	e5975068 	ldr	r5, [r7, #104]
  3ec5a0:	e58d2014 	str	r2, [sp, #20]
  3ec5a4:	e58d7010 	str	r7, [sp, #16]
  3ec5a8:	e58d6008 	str	r6, [sp, #8]
  3ec5ac:	ea000002 	b	3ec5bc <_ZN9WorldPart16updateBillboardsEv+0x1ac>
  3ec5b0:	e1a00005 	mov	r0, r5
  3ec5b4:	eb214b42 	bl	c3f2c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7188>
  3ec5b8:	e1a05000 	mov	r5, r0
  3ec5bc:	e1580005 	cmp	r8, r5
  3ec5c0:	0a000098 	beq	3ec828 <_ZN9WorldPart16updateBillboardsEv+0x418>
  3ec5c4:	e59d3004 	ldr	r3, [sp, #4]
  3ec5c8:	e5954010 	ldr	r4, [r5, #16]
  3ec5cc:	e3530000 	cmp	r3, #0	; 0x0
  3ec5d0:	1a000009 	bne	3ec5fc <_ZN9WorldPart16updateBillboardsEv+0x1ec>
  3ec5d4:	e1d430f2 	ldrsh	r3, [r4, #2]
  3ec5d8:	e3130c01 	tst	r3, #256	; 0x100
  3ec5dc:	1a000006 	bne	3ec5fc <_ZN9WorldPart16updateBillboardsEv+0x1ec>
  3ec5e0:	e59f32b4 	ldr	r3, [pc, #692]	; 3ec89c <_ZN9WorldPart16updateBillboardsEv+0x48c>
  3ec5e4:	e59db008 	ldr	fp, [sp, #8]
  3ec5e8:	e79b3003 	ldr	r3, [fp, r3]
  3ec5ec:	e5933000 	ldr	r3, [r3]
  3ec5f0:	e5d33108 	ldrb	r3, [r3, #264]
  3ec5f4:	e3530000 	cmp	r3, #0	; 0x0
  3ec5f8:	1affffec 	bne	3ec5b0 <_ZN9WorldPart16updateBillboardsEv+0x1a0>
  3ec5fc:	e2840010 	add	r0, r4, #16	; 0x10
  3ec600:	e28d107c 	add	r1, sp, #124	; 0x7c
  3ec604:	eb0507af 	bl	52e4c8 <_ZN13SegmentHandle14GetSegmentInfoERN6glitch5scene12SSegmentInfoE>
  3ec608:	e3500000 	cmp	r0, #0	; 0x0
  3ec60c:	0affffe7 	beq	3ec5b0 <_ZN9WorldPart16updateBillboardsEv+0x1a0>
  3ec610:	e1d430b2 	ldrh	r3, [r4, #2]
  3ec614:	eef67a00 	fconsts	s15, #96
  3ec618:	e3c33c01 	bic	r3, r3, #256	; 0x100
  3ec61c:	e1c430b2 	strh	r3, [r4, #2]
  3ec620:	e59d3080 	ldr	r3, [sp, #128]
  3ec624:	edd35a01 	flds	s11, [r3, #4]
  3ec628:	ed936a04 	flds	s12, [r3, #16]
  3ec62c:	edd36a00 	flds	s13, [r3]
  3ec630:	ed937a03 	flds	s14, [r3, #12]
  3ec634:	edd3ba05 	flds	s23, [r3, #20]
  3ec638:	edd39a02 	flds	s19, [r3, #8]
  3ec63c:	ee356a86 	fadds	s12, s11, s12
  3ec640:	ee269a27 	fmuls	s18, s12, s15
  3ec644:	ee367a87 	fadds	s14, s13, s14
  3ec648:	eddd6a3a 	flds	s13, [sp, #232]
  3ec64c:	ee278a27 	fmuls	s16, s14, s15
  3ec650:	ed9d7a39 	flds	s14, [sp, #228]
  3ec654:	ee796a66 	fsubs	s13, s18, s13
  3ec658:	ee667aa6 	fmuls	s15, s13, s13
  3ec65c:	ee387a47 	fsubs	s14, s16, s14
  3ec660:	ee477a07 	fmacs	s15, s14, s14
  3ec664:	eeb4fae7 	fcmpes	s30, s15
  3ec668:	eef1fa10 	fmstat
  3ec66c:	9affffcf 	bls	3ec5b0 <_ZN9WorldPart16updateBillboardsEv+0x1a0>
  3ec670:	eddd7a37 	flds	s15, [sp, #220]
  3ec674:	ee667aa7 	fmuls	s15, s13, s15
  3ec678:	eddd6a36 	flds	s13, [sp, #216]
  3ec67c:	ee477a26 	fmacs	s15, s14, s13
  3ec680:	eef57ac0 	fcmpezs	s15
  3ec684:	eef1fa10 	fmstat
  3ec688:	4affffc8 	bmi	3ec5b0 <_ZN9WorldPart16updateBillboardsEv+0x1a0>
  3ec68c:	e59d0014 	ldr	r0, [sp, #20]
  3ec690:	e28d60fc 	add	r6, sp, #252	; 0xfc
  3ec694:	eb005c05 	bl	4036b0 <_ZNK5boost13intrusive_ptrIN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS2_25SProactiveMemoryAllocatorEEEEptEv>
  3ec698:	e5942014 	ldr	r2, [r4, #20]
  3ec69c:	e1a01000 	mov	r1, r0
  3ec6a0:	e5903000 	ldr	r3, [r0]
  3ec6a4:	e1a00006 	mov	r0, r6
  3ec6a8:	e1a0e00f 	mov	lr, pc
  3ec6ac:	e593f04c 	ldr	pc, [r3, #76]
  3ec6b0:	e1a00006 	mov	r0, r6
  3ec6b4:	eb00215d 	bl	3f4c30 <_ZNK5boost13intrusive_ptrIN6glitch5scene11CMeshBufferEEptEv>
  3ec6b8:	e5900008 	ldr	r0, [r0, #8]
  3ec6bc:	e3500000 	cmp	r0, #0	; 0x0
  3ec6c0:	e58d00f8 	str	r0, [sp, #248]
  3ec6c4:	0a000000 	beq	3ec6cc <_ZN9WorldPart16updateBillboardsEv+0x2bc>
  3ec6c8:	ebfe73ba 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  3ec6cc:	e59d0014 	ldr	r0, [sp, #20]
  3ec6d0:	eb005bf6 	bl	4036b0 <_ZNK5boost13intrusive_ptrIN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS2_25SProactiveMemoryAllocatorEEEEptEv>
  3ec6d4:	e5941014 	ldr	r1, [r4, #20]
  3ec6d8:	eb004541 	bl	3fdbe4 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE10getSegmentEj>
  3ec6dc:	e2507000 	subs	r7, r0, #0	; 0x0
  3ec6e0:	0a000184 	beq	3eccf8 <_ZN9WorldPart16updateBillboardsEv+0x8e8>
  3ec6e4:	e1a00006 	mov	r0, r6
  3ec6e8:	e28de0f4 	add	lr, sp, #244	; 0xf4
  3ec6ec:	e58de034 	str	lr, [sp, #52]
  3ec6f0:	eb00214e 	bl	3f4c30 <_ZNK5boost13intrusive_ptrIN6glitch5scene11CMeshBufferEEptEv>
  3ec6f4:	e2800008 	add	r0, r0, #8	; 0x8
  3ec6f8:	eb002115 	bl	3f4b54 <_ZNK5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEEptEv>
  3ec6fc:	e1d062b2 	ldrh	r6, [r0, #34]
  3ec700:	e59d0014 	ldr	r0, [sp, #20]
  3ec704:	eb005be9 	bl	4036b0 <_ZNK5boost13intrusive_ptrIN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS2_25SProactiveMemoryAllocatorEEEEptEv>
  3ec708:	e1a01000 	mov	r1, r0
  3ec70c:	e59d0034 	ldr	r0, [sp, #52]
  3ec710:	eb00459a 	bl	3fdd80 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE15getVertexBufferEv>
  3ec714:	e59d0034 	ldr	r0, [sp, #52]
  3ec718:	eb002064 	bl	3f48b0 <_ZNK5boost13intrusive_ptrIN6glitch5video7IBufferEEptEv>
  3ec71c:	e3a01001 	mov	r1, #1	; 0x1
  3ec720:	eb0d525a 	bl	741090 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  3ec724:	e5972018 	ldr	r2, [r7, #24]
  3ec728:	eddf7a52 	flds	s15, [pc, #328]
  3ec72c:	edcd7a1e 	fsts	s15, [sp, #120]
  3ec730:	e3520000 	cmp	r2, #0	; 0x0
  3ec734:	edcd7a13 	fsts	s15, [sp, #76]
  3ec738:	edcd7a14 	fsts	s15, [sp, #80]
  3ec73c:	edcd7a15 	fsts	s15, [sp, #84]
  3ec740:	edcd7a16 	fsts	s15, [sp, #88]
  3ec744:	edcd7a17 	fsts	s15, [sp, #92]
  3ec748:	edcd7a18 	fsts	s15, [sp, #96]
  3ec74c:	edcd7a19 	fsts	s15, [sp, #100]
  3ec750:	edcd7a1a 	fsts	s15, [sp, #104]
  3ec754:	edcd7a1b 	fsts	s15, [sp, #108]
  3ec758:	edcd7a1c 	fsts	s15, [sp, #112]
  3ec75c:	edcd7a1d 	fsts	s15, [sp, #116]
  3ec760:	028d904c 	addeq	r9, sp, #76	; 0x4c
  3ec764:	0a000060 	beq	3ec8ec <_ZN9WorldPart16updateBillboardsEv+0x4dc>
  3ec768:	e3a01004 	mov	r1, #4	; 0x4
  3ec76c:	e28d904c 	add	r9, sp, #76	; 0x4c
  3ec770:	e1d230b8 	ldrh	r3, [r2, #8]
  3ec774:	e1d270ba 	ldrh	r7, [r2, #10]
  3ec778:	e592c004 	ldr	ip, [r2, #4]
  3ec77c:	e0877003 	add	r7, r7, r3
  3ec780:	e592a000 	ldr	sl, [r2]
  3ec784:	e05c7007 	subs	r7, ip, r7
  3ec788:	01a03001 	moveq	r3, r1
  3ec78c:	0a00001f 	beq	3ec810 <_ZN9WorldPart16updateBillboardsEv+0x400>
  3ec790:	e261e004 	rsb	lr, r1, #4	; 0x4
  3ec794:	e083a00a 	add	sl, r3, sl
  3ec798:	e2513001 	subs	r3, r1, #1	; 0x1
  3ec79c:	e28dbc01 	add	fp, sp, #256	; 0x100
  3ec7a0:	e08ee08e 	add	lr, lr, lr, lsl #1
  3ec7a4:	e080c00a 	add	ip, r0, sl
  3ec7a8:	eddc7a00 	flds	s15, [ip]
  3ec7ac:	e08ba10e 	add	sl, fp, lr, lsl #2
  3ec7b0:	ed4a7a2d 	fsts	s15, [sl, #-180]
  3ec7b4:	eddc7a01 	flds	s15, [ip, #4]
  3ec7b8:	ed4a7a2c 	fsts	s15, [sl, #-176]
  3ec7bc:	eddc7a02 	flds	s15, [ip, #8]
  3ec7c0:	ed4a7a2b 	fsts	s15, [sl, #-172]
  3ec7c4:	0a000048 	beq	3ec8ec <_ZN9WorldPart16updateBillboardsEv+0x4dc>
  3ec7c8:	e3e0e00b 	mvn	lr, #11	; 0xb
  3ec7cc:	e08cc006 	add	ip, ip, r6
  3ec7d0:	e0667007 	rsb	r7, r6, r7
  3ec7d4:	e021919e 	mla	r1, lr, r1, r9
  3ec7d8:	ea000009 	b	3ec804 <_ZN9WorldPart16updateBillboardsEv+0x3f4>
  3ec7dc:	e2533001 	subs	r3, r3, #1	; 0x1
  3ec7e0:	eddc7a00 	flds	s15, [ip]
  3ec7e4:	edc17a0f 	fsts	s15, [r1, #60]
  3ec7e8:	eddc7a01 	flds	s15, [ip, #4]
  3ec7ec:	edc17a10 	fsts	s15, [r1, #64]
  3ec7f0:	eddc7a02 	flds	s15, [ip, #8]
  3ec7f4:	e08cc006 	add	ip, ip, r6
  3ec7f8:	edc17a11 	fsts	s15, [r1, #68]
  3ec7fc:	e281100c 	add	r1, r1, #12	; 0xc
  3ec800:	0a000039 	beq	3ec8ec <_ZN9WorldPart16updateBillboardsEv+0x4dc>
  3ec804:	e3570000 	cmp	r7, #0	; 0x0
  3ec808:	e0667007 	rsb	r7, r6, r7
  3ec80c:	1afffff2 	bne	3ec7dc <_ZN9WorldPart16updateBillboardsEv+0x3cc>
  3ec810:	e592200c 	ldr	r2, [r2, #12]
  3ec814:	e3520000 	cmp	r2, #0	; 0x0
  3ec818:	13530000 	cmpne	r3, #0	; 0x0
  3ec81c:	da000032 	ble	3ec8ec <_ZN9WorldPart16updateBillboardsEv+0x4dc>
  3ec820:	e1a01003 	mov	r1, r3
  3ec824:	eaffffd1 	b	3ec770 <_ZN9WorldPart16updateBillboardsEv+0x360>
  3ec828:	e59d7010 	ldr	r7, [sp, #16]
  3ec82c:	e5970020 	ldr	r0, [r7, #32]
  3ec830:	e3500000 	cmp	r0, #0	; 0x0
  3ec834:	0a000170 	beq	3ecdfc <_ZN9WorldPart16updateBillboardsEv+0x9ec>
  3ec838:	e2800f83 	add	r0, r0, #524	; 0x20c
  3ec83c:	eb143a88 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3ec840:	eaffff05 	b	3ec45c <_ZN9WorldPart16updateBillboardsEv+0x4c>
  3ec844:	e1a00005 	mov	r0, r5
  3ec848:	ebfe119a 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  3ec84c:	e3500000 	cmp	r0, #0	; 0x0
  3ec850:	0affff1e 	beq	3ec4d0 <_ZN9WorldPart16updateBillboardsEv+0xc0>
  3ec854:	eef77a00 	fconsts	s15, #112
  3ec858:	e59f802c 	ldr	r8, [pc, #44]	; 3ec88c <_ZN9WorldPart16updateBillboardsEv+0x47c>
  3ec85c:	e1a00005 	mov	r0, r5
  3ec860:	e7963008 	ldr	r3, [r6, r8]
  3ec864:	ed838a02 	fsts	s16, [r3, #8]
  3ec868:	ed838a01 	fsts	s16, [r3, #4]
  3ec86c:	edc37a00 	fsts	s15, [r3]
  3ec870:	ebfe123e 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  3ec874:	eaffff16 	b	3ec4d4 <_ZN9WorldPart16updateBillboardsEv+0xc4>
  3ec878:	00000000 	.word	0x00000000
  3ec87c:	3f7f069e 	.word	0x3f7f069e
  3ec880:	00a99080 	.word	0x00a99080
  3ec884:	000047e0 	.word	0x000047e0
  3ec888:	00003aac 	.word	0x00003aac
  3ec88c:	00000de0 	.word	0x00000de0
  3ec890:	0093d820 	.word	0x0093d820
  3ec894:	0093d848 	.word	0x0093d848
  3ec898:	00942a88 	.word	0x00942a88
  3ec89c:	000019f8 	.word	0x000019f8
  3ec8a0:	0093cfd8 	.word	0x0093cfd8
  3ec8a4:	00945ee4 	.word	0x00945ee4
  3ec8a8:	0093d00c 	.word	0x0093d00c
  3ec8ac:	0093cfb0 	.word	0x0093cfb0
  3ec8b0:	00945dcc 	.word	0x00945dcc
  3ec8b4:	0093cfe4 	.word	0x0093cfe4
  3ec8b8:	0093cf88 	.word	0x0093cf88
  3ec8bc:	00945da4 	.word	0x00945da4
  3ec8c0:	0093cfbc 	.word	0x0093cfbc
  3ec8c4:	0093cf60 	.word	0x0093cf60
  3ec8c8:	00945e6c 	.word	0x00945e6c
  3ec8cc:	0093cf94 	.word	0x0093cf94
  3ec8d0:	3c23d70a 	.word	0x3c23d70a
  3ec8d4:	00000000 	.word	0x00000000
  3ec8d8:	80000000 	.word	0x80000000
  3ec8dc:	c37f0000 	.word	0xc37f0000
  3ec8e0:	43000000 	.word	0x43000000
  3ec8e4:	c77fff00 	.word	0xc77fff00
  3ec8e8:	47000000 	.word	0x47000000
  3ec8ec:	e59d0034 	ldr	r0, [sp, #52]
  3ec8f0:	e28da0cc 	add	sl, sp, #204	; 0xcc
  3ec8f4:	eb001fed 	bl	3f48b0 <_ZNK5boost13intrusive_ptrIN6glitch5video7IBufferEEptEv>
  3ec8f8:	e28d70c0 	add	r7, sp, #192	; 0xc0
  3ec8fc:	ebfe7346 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  3ec900:	e1a0000a 	mov	r0, sl
  3ec904:	e289100c 	add	r1, r9, #12	; 0xc
  3ec908:	e1a02009 	mov	r2, r9
  3ec90c:	eb001fd7 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3ec910:	e28d60b4 	add	r6, sp, #180	; 0xb4
  3ec914:	e1a02009 	mov	r2, r9
  3ec918:	e1a00007 	mov	r0, r7
  3ec91c:	e2891018 	add	r1, r9, #24	; 0x18
  3ec920:	eb001fd2 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3ec924:	e1a01007 	mov	r1, r7
  3ec928:	e1a0200a 	mov	r2, sl
  3ec92c:	e1a00006 	mov	r0, r6
  3ec930:	eb001f88 	bl	3f4758 <_ZNK6glitch4core8vector3dIfE12crossProductERKS2_>
  3ec934:	e1a00006 	mov	r0, r6
  3ec938:	ed5f7a1b 	flds	s15, [pc, #-108]
  3ec93c:	edcd7a2f 	fsts	s15, [sp, #188]
  3ec940:	eb001fa4 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3ec944:	eddd5a37 	flds	s11, [sp, #220]
  3ec948:	ed9d6a2e 	flds	s12, [sp, #184]
  3ec94c:	ee657a86 	fmuls	s15, s11, s12
  3ec950:	eddd6a36 	flds	s13, [sp, #216]
  3ec954:	ed9d5a2d 	flds	s10, [sp, #180]
  3ec958:	eddd4a2f 	flds	s9, [sp, #188]
  3ec95c:	ed9d7a38 	flds	s14, [sp, #224]
  3ec960:	ee467a85 	fmacs	s15, s13, s10
  3ec964:	ee477a24 	fmacs	s15, s14, s9
  3ec968:	eef74a00 	fconsts	s9, #112
  3ec96c:	eef47ae4 	fcmpes	s15, s9
  3ec970:	eef1fa10 	fmstat
  3ec974:	ca0000dd 	bgt	3eccf0 <_ZN9WorldPart16updateBillboardsEv+0x8e0>
  3ec978:	eeff4a00 	fconsts	s9, #240
  3ec97c:	eef47ae4 	fcmpes	s15, s9
  3ec980:	eef1fa10 	fmstat
  3ec984:	4a000137 	bmi	3ece68 <_ZN9WorldPart16updateBillboardsEv+0xa58>
  3ec988:	ee170a90 	fmrs	r0, s15
  3ec98c:	ebfe1050 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  3ec990:	ed5f7a32 	flds	s15, [pc, #-200]
  3ec994:	ee0a0a10 	fmsr	s20, r0
  3ec998:	eeb07aca 	fabss	s14, s20
  3ec99c:	eeb47ae7 	fcmpes	s14, s15
  3ec9a0:	eef1fa10 	fmstat
  3ec9a4:	4a0000d1 	bmi	3eccf0 <_ZN9WorldPart16updateBillboardsEv+0x8e0>
  3ec9a8:	ed9d6a2e 	flds	s12, [sp, #184]
  3ec9ac:	ed9d5a2d 	flds	s10, [sp, #180]
  3ec9b0:	eddd6a36 	flds	s13, [sp, #216]
  3ec9b4:	eddd5a37 	flds	s11, [sp, #220]
  3ec9b8:	ed9d7a38 	flds	s14, [sp, #224]
  3ec9bc:	ee657a25 	fmuls	s15, s10, s11
  3ec9c0:	e28d20f8 	add	r2, sp, #248	; 0xf8
  3ec9c4:	e58d2038 	str	r2, [sp, #56]
  3ec9c8:	ee467a66 	fnmacs	s15, s12, s13
  3ec9cc:	ed5f6a40 	flds	s13, [pc, #-256]
  3ec9d0:	ee477a26 	fmacs	s15, s14, s13
  3ec9d4:	eef47ae6 	fcmpes	s15, s13
  3ec9d8:	eef1fa10 	fmstat
  3ec9dc:	4eb1aa4a 	fnegsmi	s20, s20
  3ec9e0:	ee1a0a10 	fmrs	r0, s20
  3ec9e4:	ee799aab 	fadds	s19, s19, s23
  3ec9e8:	ebfe1129 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  3ec9ec:	eef0aa49 	fcpys	s21, s18
  3ec9f0:	ee080a90 	fmsr	s17, r0
  3ec9f4:	ee1a0a10 	fmrs	r0, s20
  3ec9f8:	ebfe1212 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  3ec9fc:	eef67a00 	fconsts	s15, #96
  3eca00:	ee297aa7 	fmuls	s14, s19, s15
  3eca04:	ed5f7a4d 	flds	s15, [pc, #-308]
  3eca08:	ee27aa27 	fmuls	s20, s14, s15
  3eca0c:	ee0b0a10 	fmsr	s22, r0
  3eca10:	e59d0038 	ldr	r0, [sp, #56]
  3eca14:	eb00204e 	bl	3f4b54 <_ZNK5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEEptEv>
  3eca18:	ee4baa48 	fnmacs	s21, s22, s16
  3eca1c:	ee088ac8 	fnmacs	s16, s17, s16
  3eca20:	e1a06000 	mov	r6, r0
  3eca24:	e59d0038 	ldr	r0, [sp, #56]
  3eca28:	eb002049 	bl	3f4b54 <_ZNK5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEEptEv>
  3eca2c:	ee48aac9 	fnmacs	s21, s17, s18
  3eca30:	ee0b8a09 	fmacs	s16, s22, s18
  3eca34:	e5903004 	ldr	r3, [r0, #4]
  3eca38:	e3130802 	tst	r3, #131072	; 0x20000
  3eca3c:	03a070ff 	moveq	r7, #255	; 0xff
  3eca40:	030f6fff 	movweq	r6, #65535	; 0xffff
  3eca44:	ee7aaa2a 	fadds	s21, s20, s21
  3eca48:	eef19a4b 	fnegs	s19, s22
  3eca4c:	ee38aa0a 	fadds	s20, s16, s20
  3eca50:	1a000106 	bne	3ece70 <_ZN9WorldPart16updateBillboardsEv+0xa60>
  3eca54:	e59d0014 	ldr	r0, [sp, #20]
  3eca58:	ed9dea2d 	flds	s28, [sp, #180]
  3eca5c:	edddea2e 	flds	s29, [sp, #184]
  3eca60:	edddca2f 	flds	s25, [sp, #188]
  3eca64:	eb005b11 	bl	4036b0 <_ZNK5boost13intrusive_ptrIN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS2_25SProactiveMemoryAllocatorEEEEptEv>
  3eca68:	e5944014 	ldr	r4, [r4, #20]
  3eca6c:	e1a01004 	mov	r1, r4
  3eca70:	e58d401c 	str	r4, [sp, #28]
  3eca74:	e1a0a000 	mov	sl, r0
  3eca78:	eb004459 	bl	3fdbe4 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE10getSegmentEj>
  3eca7c:	e2509000 	subs	r9, r0, #0	; 0x0
  3eca80:	0a000091 	beq	3ecccc <_ZN9WorldPart16updateBillboardsEv+0x8bc>
  3eca84:	e1d912bc 	ldrh	r1, [r9, #44]
  3eca88:	e1a0000a 	mov	r0, sl
  3eca8c:	eb0043dd 	bl	3fda08 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE8getBatchEj>
  3eca90:	e28d30f0 	add	r3, sp, #240	; 0xf0
  3eca94:	e58d303c 	str	r3, [sp, #60]
  3eca98:	eb0058eb 	bl	402e4c <_ZNK6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE6SBatch15getVertexStrideEv>
  3eca9c:	e5993018 	ldr	r3, [r9, #24]
  3ecaa0:	e28a1c02 	add	r1, sl, #512	; 0x200
  3ecaa4:	e58d3000 	str	r3, [sp]
  3ecaa8:	e1a04000 	mov	r4, r0
  3ecaac:	e59d003c 	ldr	r0, [sp, #60]
  3ecab0:	eb001fa7 	bl	3f4954 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEC1ERKS4_>
  3ecab4:	e59d3000 	ldr	r3, [sp]
  3ecab8:	e3530000 	cmp	r3, #0	; 0x0
  3ecabc:	0a000080 	beq	3eccc4 <_ZN9WorldPart16updateBillboardsEv+0x8b4>
  3ecac0:	e58d5040 	str	r5, [sp, #64]
  3ecac4:	e28a9fa2 	add	r9, sl, #648	; 0x288
  3ecac8:	e1a05003 	mov	r5, r3
  3ecacc:	e28abe26 	add	fp, sl, #608	; 0x260
  3ecad0:	e28de0a4 	add	lr, sp, #164	; 0xa4
  3ecad4:	e58db02c 	str	fp, [sp, #44]
  3ecad8:	e58de030 	str	lr, [sp, #48]
  3ecadc:	ed1fda82 	flds	s26, [pc, #-520]
  3ecae0:	ed5fda82 	flds	s27, [pc, #-520]
  3ecae4:	e58d8044 	str	r8, [sp, #68]
  3ecae8:	e59d30f0 	ldr	r3, [sp, #240]
  3ecaec:	e1d520b8 	ldrh	r2, [r5, #8]
  3ecaf0:	e1d510ba 	ldrh	r1, [r5, #10]
  3ecaf4:	e3530000 	cmp	r3, #0	; 0x0
  3ecaf8:	e595a000 	ldr	sl, [r5]
  3ecafc:	e5958004 	ldr	r8, [r5, #4]
  3ecb00:	e0811002 	add	r1, r1, r2
  3ecb04:	e082a00a 	add	sl, r2, sl
  3ecb08:	e0618008 	rsb	r8, r1, r8
  3ecb0c:	0a0000ce 	beq	3ece4c <_ZN9WorldPart16updateBillboardsEv+0xa3c>
  3ecb10:	e59d201c 	ldr	r2, [sp, #28]
  3ecb14:	e1a00009 	mov	r0, r9
  3ecb18:	e5933008 	ldr	r3, [r3, #8]
  3ecb1c:	e58da0a8 	str	sl, [sp, #168]
  3ecb20:	e58d20a4 	str	r2, [sp, #164]
  3ecb24:	e083a00a 	add	sl, r3, sl
  3ecb28:	e58d80ac 	str	r8, [sp, #172]
  3ecb2c:	e58da0b0 	str	sl, [sp, #176]
  3ecb30:	eb1439d9 	bl	8fb29c <_ZN3glf8SpinLock4LockEv>
  3ecb34:	e59d002c 	ldr	r0, [sp, #44]
  3ecb38:	e59d1030 	ldr	r1, [sp, #48]
  3ecb3c:	eb007eef 	bl	40c700 <_ZNSt5dequeIN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEE11SSubDataJobESaIS7_EE9push_backERKS7_>
  3ecb40:	e1a00009 	mov	r0, r9
  3ecb44:	eb1439ee 	bl	8fb304 <_ZN3glf8SpinLock6UnlockEv>
  3ecb48:	e3580000 	cmp	r8, #0	; 0x0
  3ecb4c:	0a000057 	beq	3eccb0 <_ZN9WorldPart16updateBillboardsEv+0x8a0>
  3ecb50:	eeb17a6e 	fnegs	s14, s29
  3ecb54:	e2863002 	add	r3, r6, #2	; 0x2
  3ecb58:	e08a3003 	add	r3, sl, r3
  3ecb5c:	e58d5018 	str	r5, [sp, #24]
  3ecb60:	e0648008 	rsb	r8, r4, r8
  3ecb64:	e08ab006 	add	fp, sl, r6
  3ecb68:	e30f2fff 	movw	r2, #65535	; 0xffff
  3ecb6c:	ed5fbaa4 	flds	s23, [pc, #-656]
  3ecb70:	eeb79a00 	fconsts	s18, #112
  3ecb74:	ed1fcaa5 	flds	s24, [pc, #-660]
  3ecb78:	ed8d7a03 	fsts	s14, [sp, #12]
  3ecb7c:	e1a05003 	mov	r5, r3
  3ecb80:	eeb68a00 	fconsts	s16, #96
  3ecb84:	eef1fa4e 	fnegs	s31, s28
  3ecb88:	ea00002b 	b	3ecc3c <_ZN9WorldPart16updateBillboardsEv+0x82c>
  3ecb8c:	ee7e7a09 	fadds	s15, s28, s18
  3ecb90:	e58d2000 	str	r2, [sp]
  3ecb94:	ee677a88 	fmuls	s15, s15, s16
  3ecb98:	eeb07a48 	fcpys	s14, s16
  3ecb9c:	ee077a8d 	fmacs	s14, s15, s26
  3ecba0:	ee777a6d 	fsubs	s15, s14, s27
  3ecba4:	ee170a90 	fmrs	r0, s15
  3ecba8:	ebfe120f 	bl	3713ec <_ZN3glf11GlobalsBaseD1Ev-0x15c>
  3ecbac:	ee7e7a89 	fadds	s15, s29, s18
  3ecbb0:	ee677a88 	fmuls	s15, s15, s16
  3ecbb4:	eeb07a48 	fcpys	s14, s16
  3ecbb8:	ee077a8d 	fmacs	s14, s15, s26
  3ecbbc:	eef07a47 	fcpys	s15, s14
  3ecbc0:	ee070a10 	fmsr	s14, r0
  3ecbc4:	ee777aed 	fsubs	s15, s15, s27
  3ecbc8:	eebd7ac7 	ftosizs	s14, s14
  3ecbcc:	ee170a10 	fmrs	r0, s14
  3ecbd0:	e5cb0000 	strb	r0, [fp]
  3ecbd4:	ee170a90 	fmrs	r0, s15
  3ecbd8:	ebfe1203 	bl	3713ec <_ZN3glf11GlobalsBaseD1Ev-0x15c>
  3ecbdc:	ee7c7a89 	fadds	s15, s25, s18
  3ecbe0:	ee677a88 	fmuls	s15, s15, s16
  3ecbe4:	eeb07a48 	fcpys	s14, s16
  3ecbe8:	ee077a8d 	fmacs	s14, s15, s26
  3ecbec:	eef07a47 	fcpys	s15, s14
  3ecbf0:	ee070a10 	fmsr	s14, r0
  3ecbf4:	ee777aed 	fsubs	s15, s15, s27
  3ecbf8:	eebd7ac7 	ftosizs	s14, s14
  3ecbfc:	ee170a10 	fmrs	r0, s14
  3ecc00:	e5cb0001 	strb	r0, [fp, #1]
  3ecc04:	ee170a90 	fmrs	r0, s15
  3ecc08:	ebfe11f7 	bl	3713ec <_ZN3glf11GlobalsBaseD1Ev-0x15c>
  3ecc0c:	ee070a90 	fmsr	s15, r0
  3ecc10:	eefd7ae7 	ftosizs	s15, s15
  3ecc14:	ee170a90 	fmrs	r0, s15
  3ecc18:	e5c50000 	strb	r0, [r5]
  3ecc1c:	e59d2000 	ldr	r2, [sp]
  3ecc20:	e0648008 	rsb	r8, r4, r8
  3ecc24:	e08aa004 	add	sl, sl, r4
  3ecc28:	e0883004 	add	r3, r8, r4
  3ecc2c:	e08bb004 	add	fp, fp, r4
  3ecc30:	e3530000 	cmp	r3, #0	; 0x0
  3ecc34:	e0855004 	add	r5, r5, r4
  3ecc38:	0a00001b 	beq	3eccac <_ZN9WorldPart16updateBillboardsEv+0x89c>
  3ecc3c:	edda7a01 	flds	s15, [sl, #4]
  3ecc40:	ee287aa7 	fmuls	s14, s17, s15
  3ecc44:	edda6a00 	flds	s13, [sl]
  3ecc48:	e1560002 	cmp	r6, r2
  3ecc4c:	ee697aa7 	fmuls	s15, s19, s15
  3ecc50:	ee0b7a26 	fmacs	s14, s22, s13
  3ecc54:	ee487aa6 	fmacs	s15, s17, s13
  3ecc58:	ee3a7a87 	fadds	s14, s21, s14
  3ecc5c:	ee7a7a27 	fadds	s15, s20, s15
  3ecc60:	ed8a7a01 	fsts	s14, [sl, #4]
  3ecc64:	edca7a00 	fsts	s15, [sl]
  3ecc68:	0affffec 	beq	3ecc20 <_ZN9WorldPart16updateBillboardsEv+0x810>
  3ecc6c:	e3570000 	cmp	r7, #0	; 0x0
  3ecc70:	0affffc5 	beq	3ecb8c <_ZN9WorldPart16updateBillboardsEv+0x77c>
  3ecc74:	e3570002 	cmp	r7, #2	; 0x2
  3ecc78:	0a000025 	beq	3ecd14 <_ZN9WorldPart16updateBillboardsEv+0x904>
  3ecc7c:	eef17a6c 	fnegs	s15, s25
  3ecc80:	e0648008 	rsb	r8, r4, r8
  3ecc84:	e0883004 	add	r3, r8, r4
  3ecc88:	edcbfa00 	fsts	s31, [fp]
  3ecc8c:	e3530000 	cmp	r3, #0	; 0x0
  3ecc90:	ed9d7a03 	flds	s14, [sp, #12]
  3ecc94:	e08aa004 	add	sl, sl, r4
  3ecc98:	ed8b7a01 	fsts	s14, [fp, #4]
  3ecc9c:	edcb7a02 	fsts	s15, [fp, #8]
  3ecca0:	e0855004 	add	r5, r5, r4
  3ecca4:	e08bb004 	add	fp, fp, r4
  3ecca8:	1affffe3 	bne	3ecc3c <_ZN9WorldPart16updateBillboardsEv+0x82c>
  3eccac:	e59d5018 	ldr	r5, [sp, #24]
  3eccb0:	e595500c 	ldr	r5, [r5, #12]
  3eccb4:	e3550000 	cmp	r5, #0	; 0x0
  3eccb8:	1affff8a 	bne	3ecae8 <_ZN9WorldPart16updateBillboardsEv+0x6d8>
  3eccbc:	e59d5040 	ldr	r5, [sp, #64]
  3eccc0:	e59d8044 	ldr	r8, [sp, #68]
  3eccc4:	e59d003c 	ldr	r0, [sp, #60]
  3eccc8:	eb001f0a 	bl	3f48f8 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEED1Ev>
  3ecccc:	e59d0034 	ldr	r0, [sp, #52]
  3eccd0:	eb001f08 	bl	3f48f8 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEED1Ev>
  3eccd4:	e59d0038 	ldr	r0, [sp, #56]
  3eccd8:	eb001f79 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  3eccdc:	e59d00fc 	ldr	r0, [sp, #252]
  3ecce0:	e3500000 	cmp	r0, #0	; 0x0
  3ecce4:	0afffe31 	beq	3ec5b0 <_ZN9WorldPart16updateBillboardsEv+0x1a0>
  3ecce8:	ebfe723b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eccec:	eafffe2f 	b	3ec5b0 <_ZN9WorldPart16updateBillboardsEv+0x1a0>
  3eccf0:	e59d0034 	ldr	r0, [sp, #52]
  3eccf4:	eb001eff 	bl	3f48f8 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEED1Ev>
  3eccf8:	e28d00f8 	add	r0, sp, #248	; 0xf8
  3eccfc:	eb001f70 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  3ecd00:	e59d00fc 	ldr	r0, [sp, #252]
  3ecd04:	e3500000 	cmp	r0, #0	; 0x0
  3ecd08:	0afffe28 	beq	3ec5b0 <_ZN9WorldPart16updateBillboardsEv+0x1a0>
  3ecd0c:	ebfe7232 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3ecd10:	eafffe26 	b	3ec5b0 <_ZN9WorldPart16updateBillboardsEv+0x1a0>
  3ecd14:	ee7e7a09 	fadds	s15, s28, s18
  3ecd18:	e58d2000 	str	r2, [sp]
  3ecd1c:	ee677a88 	fmuls	s15, s15, s16
  3ecd20:	eeb07a48 	fcpys	s14, s16
  3ecd24:	ee077aab 	fmacs	s14, s15, s23
  3ecd28:	ee777a4c 	fsubs	s15, s14, s24
  3ecd2c:	ee170a90 	fmrs	r0, s15
  3ecd30:	ebfe11ad 	bl	3713ec <_ZN3glf11GlobalsBaseD1Ev-0x15c>
  3ecd34:	ee7e7a89 	fadds	s15, s29, s18
  3ecd38:	ee677a88 	fmuls	s15, s15, s16
  3ecd3c:	eeb07a48 	fcpys	s14, s16
  3ecd40:	ee077aab 	fmacs	s14, s15, s23
  3ecd44:	eef07a47 	fcpys	s15, s14
  3ecd48:	ee070a10 	fmsr	s14, r0
  3ecd4c:	ee777acc 	fsubs	s15, s15, s24
  3ecd50:	eebd7ac7 	ftosizs	s14, s14
  3ecd54:	ee170a10 	fmrs	r0, s14
  3ecd58:	e1cb00b0 	strh	r0, [fp]
  3ecd5c:	ee170a90 	fmrs	r0, s15
  3ecd60:	ebfe11a1 	bl	3713ec <_ZN3glf11GlobalsBaseD1Ev-0x15c>
  3ecd64:	ee7c7a89 	fadds	s15, s25, s18
  3ecd68:	ee677a88 	fmuls	s15, s15, s16
  3ecd6c:	eeb07a48 	fcpys	s14, s16
  3ecd70:	ee077aab 	fmacs	s14, s15, s23
  3ecd74:	eef07a47 	fcpys	s15, s14
  3ecd78:	ee070a10 	fmsr	s14, r0
  3ecd7c:	ee777acc 	fsubs	s15, s15, s24
  3ecd80:	eebd7ac7 	ftosizs	s14, s14
  3ecd84:	ee170a10 	fmrs	r0, s14
  3ecd88:	e1c500b0 	strh	r0, [r5]
  3ecd8c:	ee170a90 	fmrs	r0, s15
  3ecd90:	ebfe1195 	bl	3713ec <_ZN3glf11GlobalsBaseD1Ev-0x15c>
  3ecd94:	ee070a90 	fmsr	s15, r0
  3ecd98:	eefd7ae7 	ftosizs	s15, s15
  3ecd9c:	ee170a90 	fmrs	r0, s15
  3ecda0:	e1cb00b4 	strh	r0, [fp, #4]
  3ecda4:	e59d2000 	ldr	r2, [sp]
  3ecda8:	eaffff9c 	b	3ecc20 <_ZN9WorldPart16updateBillboardsEv+0x810>
  3ecdac:	e51f0514 	ldr	r0, [pc, #-1300]	; 3ec8a0 <_ZN9WorldPart16updateBillboardsEv+0x490>
  3ecdb0:	e3a010a6 	mov	r1, #166	; 0xa6
  3ecdb4:	e51f2518 	ldr	r2, [pc, #-1304]	; 3ec8a4 <_ZN9WorldPart16updateBillboardsEv+0x494>
  3ecdb8:	e51f3518 	ldr	r3, [pc, #-1304]	; 3ec8a8 <_ZN9WorldPart16updateBillboardsEv+0x498>
  3ecdbc:	e08f0000 	add	r0, pc, r0
  3ecdc0:	e08f2002 	add	r2, pc, r2
  3ecdc4:	e08f3003 	add	r3, pc, r3
  3ecdc8:	ebfe116c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ecdcc:	e59430d8 	ldr	r3, [r4, #216]
  3ecdd0:	eafffdd6 	b	3ec530 <_ZN9WorldPart16updateBillboardsEv+0x120>
  3ecdd4:	e51f0530 	ldr	r0, [pc, #-1328]	; 3ec8ac <_ZN9WorldPart16updateBillboardsEv+0x49c>
  3ecdd8:	e3a010a6 	mov	r1, #166	; 0xa6
  3ecddc:	e51f2534 	ldr	r2, [pc, #-1332]	; 3ec8b0 <_ZN9WorldPart16updateBillboardsEv+0x4a0>
  3ecde0:	e51f3534 	ldr	r3, [pc, #-1332]	; 3ec8b4 <_ZN9WorldPart16updateBillboardsEv+0x4a4>
  3ecde4:	e08f0000 	add	r0, pc, r0
  3ecde8:	e08f2002 	add	r2, pc, r2
  3ecdec:	e08f3003 	add	r3, pc, r3
  3ecdf0:	ebfe1162 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ecdf4:	e5973020 	ldr	r3, [r7, #32]
  3ecdf8:	eafffdd7 	b	3ec55c <_ZN9WorldPart16updateBillboardsEv+0x14c>
  3ecdfc:	e51f054c 	ldr	r0, [pc, #-1356]	; 3ec8b8 <_ZN9WorldPart16updateBillboardsEv+0x4a8>
  3ece00:	e3a010a6 	mov	r1, #166	; 0xa6
  3ece04:	e51f2550 	ldr	r2, [pc, #-1360]	; 3ec8bc <_ZN9WorldPart16updateBillboardsEv+0x4ac>
  3ece08:	e51f3550 	ldr	r3, [pc, #-1360]	; 3ec8c0 <_ZN9WorldPart16updateBillboardsEv+0x4b0>
  3ece0c:	e08f0000 	add	r0, pc, r0
  3ece10:	e08f2002 	add	r2, pc, r2
  3ece14:	e08f3003 	add	r3, pc, r3
  3ece18:	ebfe1158 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ece1c:	e5970020 	ldr	r0, [r7, #32]
  3ece20:	eafffe84 	b	3ec838 <_ZN9WorldPart16updateBillboardsEv+0x428>
  3ece24:	e51f0568 	ldr	r0, [pc, #-1384]	; 3ec8c4 <_ZN9WorldPart16updateBillboardsEv+0x4b4>
  3ece28:	e3a010a6 	mov	r1, #166	; 0xa6
  3ece2c:	e51f256c 	ldr	r2, [pc, #-1388]	; 3ec8c8 <_ZN9WorldPart16updateBillboardsEv+0x4b8>
  3ece30:	e51f356c 	ldr	r3, [pc, #-1388]	; 3ec8cc <_ZN9WorldPart16updateBillboardsEv+0x4bc>
  3ece34:	e08f0000 	add	r0, pc, r0
  3ece38:	e08f2002 	add	r2, pc, r2
  3ece3c:	e08f3003 	add	r3, pc, r3
  3ece40:	ebfe114e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ece44:	e59430d8 	ldr	r3, [r4, #216]
  3ece48:	eafffd8b 	b	3ec47c <_ZN9WorldPart16updateBillboardsEv+0x6c>
  3ece4c:	e59d3028 	ldr	r3, [sp, #40]
  3ece50:	e3a010a6 	mov	r1, #166	; 0xa6
  3ece54:	e59d0020 	ldr	r0, [sp, #32]
  3ece58:	e59d2024 	ldr	r2, [sp, #36]
  3ece5c:	ebfe1147 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ece60:	e59d30f0 	ldr	r3, [sp, #240]
  3ece64:	eaffff29 	b	3ecb10 <_ZN9WorldPart16updateBillboardsEv+0x700>
  3ece68:	ed9faa0d 	flds	s20, [pc, #52]
  3ece6c:	eafffed2 	b	3ec9bc <_ZN9WorldPart16updateBillboardsEv+0x5ac>
  3ece70:	e59d0038 	ldr	r0, [sp, #56]
  3ece74:	eb001f36 	bl	3f4b54 <_ZNK5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEEptEv>
  3ece78:	e5963018 	ldr	r3, [r6, #24]
  3ece7c:	e5d0100c 	ldrb	r1, [r0, #12]
  3ece80:	e2802014 	add	r2, r0, #20	; 0x14
  3ece84:	e2811001 	add	r1, r1, #1	; 0x1
  3ece88:	e6ef1071 	uxtb	r1, r1
  3ece8c:	e0822201 	add	r2, r2, r1, lsl #4
  3ece90:	e5921004 	ldr	r1, [r2, #4]
  3ece94:	e1d270ba 	ldrh	r7, [r2, #10]
  3ece98:	e0633001 	rsb	r3, r3, r1
  3ece9c:	e6ff6073 	uxth	r6, r3
  3ecea0:	eafffeeb 	b	3eca54 <_ZN9WorldPart16updateBillboardsEv+0x644>
  3ecea4:	40490fdb 	.word	0x40490fdb
