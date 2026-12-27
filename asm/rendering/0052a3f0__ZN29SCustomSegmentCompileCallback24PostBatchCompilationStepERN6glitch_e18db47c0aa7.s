/* _ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE
 * SCustomSegmentCompileCallback::PostBatchCompilationStep(glitch::scene::CBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27388
 * Address: 0x0052a3f0  Size: 0x3fc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SCustomSegmentCompileCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27388
 * Status: analysis listing
 */

0052a3f0 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE>:
  52a3f0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  52a3f4:	e59f73c0 	ldr	r7, [pc, #960]	; 52a7bc <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3cc>
  52a3f8:	e24dd054 	sub	sp, sp, #84	; 0x54
  52a3fc:	e1a04001 	mov	r4, r1
  52a400:	e08f7007 	add	r7, pc, r7
  52a404:	e2808018 	add	r8, r0, #24	; 0x18
  52a408:	e58d0004 	str	r0, [sp, #4]
  52a40c:	e5905020 	ldr	r5, [r0, #32]
  52a410:	ea000008 	b	52a438 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x48>
  52a414:	e5951010 	ldr	r1, [r5, #16]
  52a418:	e5943000 	ldr	r3, [r4]
  52a41c:	e5956014 	ldr	r6, [r5, #20]
  52a420:	e1a0e00f 	mov	lr, pc
  52a424:	e593f05c 	ldr	pc, [r3, #92]
  52a428:	e5806000 	str	r6, [r0]
  52a42c:	e1a00005 	mov	r0, r5
  52a430:	eb1c53a3 	bl	c3f2c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7188>
  52a434:	e1a05000 	mov	r5, r0
  52a438:	e1580005 	cmp	r8, r5
  52a43c:	e1a00004 	mov	r0, r4
  52a440:	1afffff3 	bne	52a414 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x24>
  52a444:	e59f3374 	ldr	r3, [pc, #884]	; 52a7c0 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3d0>
  52a448:	e59fa374 	ldr	sl, [pc, #884]	; 52a7c4 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3d4>
  52a44c:	e59f6374 	ldr	r6, [pc, #884]	; 52a7c8 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3d8>
  52a450:	e7973003 	ldr	r3, [r7, r3]
  52a454:	e08fa00a 	add	sl, pc, sl
  52a458:	e2838004 	add	r8, r3, #4	; 0x4
  52a45c:	e593500c 	ldr	r5, [r3, #12]
  52a460:	ea000002 	b	52a470 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x80>
  52a464:	e1a00005 	mov	r0, r5
  52a468:	eb1c537c 	bl	c3f260 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7124>
  52a46c:	e1a05000 	mov	r5, r0
  52a470:	e1550008 	cmp	r5, r8
  52a474:	0a000027 	beq	52a518 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x128>
  52a478:	e5950014 	ldr	r0, [r5, #20]
  52a47c:	e5959010 	ldr	r9, [r5, #16]
  52a480:	e3500000 	cmp	r0, #0	; 0x0
  52a484:	0afffff6 	beq	52a464 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x74>
  52a488:	e1d930f0 	ldrsh	r3, [r9]
  52a48c:	e3530002 	cmp	r3, #2	; 0x2
  52a490:	1afffff3 	bne	52a464 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x74>
  52a494:	e7973006 	ldr	r3, [r7, r6]
  52a498:	e2831004 	add	r1, r3, #4	; 0x4
  52a49c:	e5933008 	ldr	r3, [r3, #8]
  52a4a0:	ea000004 	b	52a4b8 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0xc8>
  52a4a4:	e5932010 	ldr	r2, [r3, #16]
  52a4a8:	e1500002 	cmp	r0, r2
  52a4ac:	91a01003 	movls	r1, r3
  52a4b0:	8593300c 	ldrhi	r3, [r3, #12]
  52a4b4:	95933008 	ldrls	r3, [r3, #8]
  52a4b8:	e3530000 	cmp	r3, #0	; 0x0
  52a4bc:	1afffff8 	bne	52a4a4 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0xb4>
  52a4c0:	e7972006 	ldr	r2, [r7, r6]
  52a4c4:	e1a03001 	mov	r3, r1
  52a4c8:	e2822004 	add	r2, r2, #4	; 0x4
  52a4cc:	e1510002 	cmp	r1, r2
  52a4d0:	0a000002 	beq	52a4e0 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0xf0>
  52a4d4:	e5911010 	ldr	r1, [r1, #16]
  52a4d8:	e1500001 	cmp	r0, r1
  52a4dc:	31a03002 	movcc	r3, r2
  52a4e0:	e7972006 	ldr	r2, [r7, r6]
  52a4e4:	e2822004 	add	r2, r2, #4	; 0x4
  52a4e8:	e1530002 	cmp	r3, r2
  52a4ec:	0affffdc 	beq	52a464 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x74>
  52a4f0:	e1a0100a 	mov	r1, sl
  52a4f4:	e593b014 	ldr	fp, [r3, #20]
  52a4f8:	ebfffc92 	bl	529748 <_Z13GetParentNodePN6glitch5scene10ISceneNodeEPKc>
  52a4fc:	e2501000 	subs	r1, r0, #0	; 0x0
  52a500:	0affffd7 	beq	52a464 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x74>
  52a504:	e589b014 	str	fp, [r9, #20]
  52a508:	e1a00009 	mov	r0, r9
  52a50c:	e3a02000 	mov	r2, #0	; 0x0
  52a510:	eb000624 	bl	52bda8 <_ZN11SSegmentExt13setCollisionsEPN6glitch5scene10ISceneNodeEb>
  52a514:	eaffffd2 	b	52a464 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x74>
  52a518:	e59f32ac 	ldr	r3, [pc, #684]	; 52a7cc <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3dc>
  52a51c:	e28da018 	add	sl, sp, #24	; 0x18
  52a520:	e7973003 	ldr	r3, [r7, r3]
  52a524:	e2838004 	add	r8, r3, #4	; 0x4
  52a528:	e593500c 	ldr	r5, [r3, #12]
  52a52c:	ea00001d 	b	52a5a8 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x1b8>
  52a530:	eb009184 	bl	54eb48 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x7ac>
  52a534:	e5906000 	ldr	r6, [r0]
  52a538:	e2850014 	add	r0, r5, #20	; 0x14
  52a53c:	eb009181 	bl	54eb48 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x7ac>
  52a540:	e5943000 	ldr	r3, [r4]
  52a544:	e1a01006 	mov	r1, r6
  52a548:	e5909000 	ldr	r9, [r0]
  52a54c:	e1a00004 	mov	r0, r4
  52a550:	e1a0e00f 	mov	lr, pc
  52a554:	e593f05c 	ldr	pc, [r3, #92]
  52a558:	e5943000 	ldr	r3, [r4]
  52a55c:	e1a01009 	mov	r1, r9
  52a560:	e1a06000 	mov	r6, r0
  52a564:	e1a00004 	mov	r0, r4
  52a568:	e1a0e00f 	mov	lr, pc
  52a56c:	e593f05c 	ldr	pc, [r3, #92]
  52a570:	e3a01000 	mov	r1, #0	; 0x0
  52a574:	e596c000 	ldr	ip, [r6]
  52a578:	e1a02009 	mov	r2, r9
  52a57c:	e15c0001 	cmp	ip, r1
  52a580:	e1a03000 	mov	r3, r0
  52a584:	e1a0000a 	mov	r0, sl
  52a588:	0a000003 	beq	52a59c <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x1ac>
  52a58c:	e5933000 	ldr	r3, [r3]
  52a590:	e1530001 	cmp	r3, r1
  52a594:	0a000000 	beq	52a59c <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x1ac>
  52a598:	eb000f86 	bl	52e3b8 <_ZN13SegmentHandleC1EPN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEEj>
  52a59c:	e1a00005 	mov	r0, r5
  52a5a0:	eb1c532e 	bl	c3f260 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7124>
  52a5a4:	e1a05000 	mov	r5, r0
  52a5a8:	e1550008 	cmp	r5, r8
  52a5ac:	e2850010 	add	r0, r5, #16	; 0x10
  52a5b0:	1affffde 	bne	52a530 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x140>
  52a5b4:	e59f3214 	ldr	r3, [pc, #532]	; 52a7d0 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3e0>
  52a5b8:	e7973003 	ldr	r3, [r7, r3]
  52a5bc:	e5d33000 	ldrb	r3, [r3]
  52a5c0:	e3530000 	cmp	r3, #0	; 0x0
  52a5c4:	0a00006b 	beq	52a778 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x388>
  52a5c8:	e5942048 	ldr	r2, [r4, #72]
  52a5cc:	e3061db7 	movw	r1, #28087	; 0x6db7
  52a5d0:	e594804c 	ldr	r8, [r4, #76]
  52a5d4:	e34b16db 	movt	r1, #46811	; 0xb6db
  52a5d8:	e59d3004 	ldr	r3, [sp, #4]
  52a5dc:	e3a06000 	mov	r6, #0	; 0x0
  52a5e0:	e0628008 	rsb	r8, r2, r8
  52a5e4:	e28d9018 	add	r9, sp, #24	; 0x18
  52a5e8:	e3a00007 	mov	r0, #7	; 0x7
  52a5ec:	e1a08148 	asr	r8, r8, #2
  52a5f0:	e593c010 	ldr	ip, [r3, #16]
  52a5f4:	e289300c 	add	r3, r9, #12	; 0xc
  52a5f8:	e58d6018 	str	r6, [sp, #24]
  52a5fc:	e0080891 	mul	r8, r1, r8
  52a600:	e4836004 	str	r6, [r3], #4
  52a604:	e3a01002 	mov	r1, #2	; 0x2
  52a608:	e4836004 	str	r6, [r3], #4
  52a60c:	e58d0024 	str	r0, [sp, #36]
  52a610:	e1580006 	cmp	r8, r6
  52a614:	e4836004 	str	r6, [r3], #4
  52a618:	e58d1020 	str	r1, [sp, #32]
  52a61c:	e4836004 	str	r6, [r3], #4
  52a620:	e58d001c 	str	r0, [sp, #28]
  52a624:	e4836004 	str	r6, [r3], #4
  52a628:	e4836004 	str	r6, [r3], #4
  52a62c:	e4836004 	str	r6, [r3], #4
  52a630:	e4836004 	str	r6, [r3], #4
  52a634:	e5836000 	str	r6, [r3]
  52a638:	e59cb010 	ldr	fp, [ip, #16]
  52a63c:	0a00004d 	beq	52a778 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x388>
  52a640:	e59f318c 	ldr	r3, [pc, #396]	; 52a7d4 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3e4>
  52a644:	e1a07006 	mov	r7, r6
  52a648:	e08f3003 	add	r3, pc, r3
  52a64c:	e58d3004 	str	r3, [sp, #4]
  52a650:	e59f3180 	ldr	r3, [pc, #384]	; 52a7d8 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3e8>
  52a654:	e08f3003 	add	r3, pc, r3
  52a658:	e58d3008 	str	r3, [sp, #8]
  52a65c:	e59f3178 	ldr	r3, [pc, #376]	; 52a7dc <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3ec>
  52a660:	e58d3014 	str	r3, [sp, #20]
  52a664:	e59f3174 	ldr	r3, [pc, #372]	; 52a7e0 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3f0>
  52a668:	e08f3003 	add	r3, pc, r3
  52a66c:	e58d300c 	str	r3, [sp, #12]
  52a670:	e59f316c 	ldr	r3, [pc, #364]	; 52a7e4 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3f4>
  52a674:	e08f3003 	add	r3, pc, r3
  52a678:	e58d3010 	str	r3, [sp, #16]
  52a67c:	ea000004 	b	52a694 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x2a4>
  52a680:	e2877001 	add	r7, r7, #1	; 0x1
  52a684:	e286601c 	add	r6, r6, #28	; 0x1c
  52a688:	e1580007 	cmp	r8, r7
  52a68c:	0a000039 	beq	52a778 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x388>
  52a690:	e5942048 	ldr	r2, [r4, #72]
  52a694:	e0825006 	add	r5, r2, r6
  52a698:	e3083ba3 	movw	r3, #35747	; 0x8ba3
  52a69c:	e34b3a2e 	movt	r3, #47662	; 0xba2e
  52a6a0:	e595c010 	ldr	ip, [r5, #16]
  52a6a4:	e595000c 	ldr	r0, [r5, #12]
  52a6a8:	e1d511b8 	ldrh	r1, [r5, #24]
  52a6ac:	e060000c 	rsb	r0, r0, ip
  52a6b0:	e1a00140 	asr	r0, r0, #2
  52a6b4:	e0030093 	mul	r3, r3, r0
  52a6b8:	e1510003 	cmp	r1, r3
  52a6bc:	1affffef 	bne	52a680 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x290>
  52a6c0:	e792a006 	ldr	sl, [r2, r6]
  52a6c4:	e35a0000 	cmp	sl, #0	; 0x0
  52a6c8:	0a000032 	beq	52a798 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3a8>
  52a6cc:	e59a3008 	ldr	r3, [sl, #8]
  52a6d0:	e3530000 	cmp	r3, #0	; 0x0
  52a6d4:	0a000029 	beq	52a780 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x390>
  52a6d8:	e5933014 	ldr	r3, [r3, #20]
  52a6dc:	e3530000 	cmp	r3, #0	; 0x0
  52a6e0:	0affffe6 	beq	52a680 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x290>
  52a6e4:	e5943048 	ldr	r3, [r4, #72]
  52a6e8:	e0835006 	add	r5, r3, r6
  52a6ec:	e7930006 	ldr	r0, [r3, r6]
  52a6f0:	e3500000 	cmp	r0, #0	; 0x0
  52a6f4:	e58d004c 	str	r0, [sp, #76]
  52a6f8:	0a000002 	beq	52a708 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x318>
  52a6fc:	e2800004 	add	r0, r0, #4	; 0x4
  52a700:	e3a01001 	mov	r1, #1	; 0x1
  52a704:	ebf9714d 	bl	386c40 <__aeabi_uwrite8+0x610>
  52a708:	e28d0048 	add	r0, sp, #72	; 0x48
  52a70c:	e28d104c 	add	r1, sp, #76	; 0x4c
  52a710:	e1a02009 	mov	r2, r9
  52a714:	e1a0300b 	mov	r3, fp
  52a718:	eb04d105 	bl	65eb34 <_ZN6glitch4core21createQuantizedBufferERKN5boost13intrusive_ptrIKNS_5scene11CMeshBufferEEERKNS0_13SQuantizeInfoEPNS_5video12IVideoDriverE>
  52a71c:	e59da048 	ldr	sl, [sp, #72]
  52a720:	e35a0000 	cmp	sl, #0	; 0x0
  52a724:	0a000002 	beq	52a734 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x344>
  52a728:	e28a0004 	add	r0, sl, #4	; 0x4
  52a72c:	e3a01001 	mov	r1, #1	; 0x1
  52a730:	ebf97142 	bl	386c40 <__aeabi_uwrite8+0x610>
  52a734:	e5950000 	ldr	r0, [r5]
  52a738:	e585a000 	str	sl, [r5]
  52a73c:	e3500000 	cmp	r0, #0	; 0x0
  52a740:	0a000000 	beq	52a748 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x358>
  52a744:	ebf97ba4 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52a748:	e59d0048 	ldr	r0, [sp, #72]
  52a74c:	e3500000 	cmp	r0, #0	; 0x0
  52a750:	0a000000 	beq	52a758 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x368>
  52a754:	ebf97ba0 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52a758:	e59d004c 	ldr	r0, [sp, #76]
  52a75c:	e3500000 	cmp	r0, #0	; 0x0
  52a760:	0affffc6 	beq	52a680 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x290>
  52a764:	e2877001 	add	r7, r7, #1	; 0x1
  52a768:	ebf97b9b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52a76c:	e1580007 	cmp	r8, r7
  52a770:	e286601c 	add	r6, r6, #28	; 0x1c
  52a774:	1affffc5 	bne	52a690 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x2a0>
  52a778:	e28dd054 	add	sp, sp, #84	; 0x54
  52a77c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  52a780:	e59d300c 	ldr	r3, [sp, #12]
  52a784:	e3a010a6 	mov	r1, #166	; 0xa6
  52a788:	e99d0005 	ldmib	sp, {r0, r2}
  52a78c:	ebf91afb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52a790:	e59a3008 	ldr	r3, [sl, #8]
  52a794:	eaffffcf 	b	52a6d8 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x2e8>
  52a798:	e59d3014 	ldr	r3, [sp, #20]
  52a79c:	e3a010a6 	mov	r1, #166	; 0xa6
  52a7a0:	e59d0010 	ldr	r0, [sp, #16]
  52a7a4:	e08f2003 	add	r2, pc, r3
  52a7a8:	e59f3038 	ldr	r3, [pc, #56]	; 52a7e8 <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x3f8>
  52a7ac:	e08f3003 	add	r3, pc, r3
  52a7b0:	ebf91af2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52a7b4:	e595a000 	ldr	sl, [r5]
  52a7b8:	eaffffc3 	b	52a6cc <_ZN29SCustomSegmentCompileCallback24PostBatchCompilationStepERN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyEE+0x2dc>
  52a7bc:	0095b0a4 	.word	0x0095b0a4
  52a7c0:	00002e58 	.word	0x00002e58
  52a7c4:	0081ba48 	.word	0x0081ba48
  52a7c8:	00000bd0 	.word	0x00000bd0
  52a7cc:	00001ffc 	.word	0x00001ffc
  52a7d0:	000041c4 	.word	0x000041c4
  52a7d4:	007ff74c 	.word	0x007ff74c
  52a7d8:	0081cea0 	.word	0x0081cea0
  52a7dc:	0081ccf8 	.word	0x0081ccf8
  52a7e0:	007ff768 	.word	0x007ff768
  52a7e4:	007ff720 	.word	0x007ff720
  52a7e8:	007ff624 	.word	0x007ff624
