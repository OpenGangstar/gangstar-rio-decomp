/* _ZN16DestructibleInfo14BackupGeometryEv
 * DestructibleInfo::BackupGeometry()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30199
 * Address: 0x003d04c0  Size: 0x9d0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30199
 * Status: analysis listing
 */

003d04c0 <_ZN16DestructibleInfo14BackupGeometryEv>:
  3d04c0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d04c4:	e24dd09c 	sub	sp, sp, #156	; 0x9c
  3d04c8:	e58d0010 	str	r0, [sp, #16]
  3d04cc:	e5903000 	ldr	r3, [r0]
  3d04d0:	e3530000 	cmp	r3, #0	; 0x0
  3d04d4:	0a000023 	beq	3d0568 <_ZN16DestructibleInfo14BackupGeometryEv+0xa8>
  3d04d8:	e3a00000 	mov	r0, #0	; 0x0
  3d04dc:	e1cd08ba 	strh	r0, [sp, #138]
  3d04e0:	e1cd08b8 	strh	r0, [sp, #136]
  3d04e4:	e1cd08bc 	strh	r0, [sp, #140]
  3d04e8:	e5933020 	ldr	r3, [r3, #32]
  3d04ec:	e5934078 	ldr	r4, [r3, #120]
  3d04f0:	e3540000 	cmp	r4, #0	; 0x0
  3d04f4:	0a000006 	beq	3d0514 <_ZN16DestructibleInfo14BackupGeometryEv+0x54>
  3d04f8:	e28d5088 	add	r5, sp, #136	; 0x88
  3d04fc:	e1a00004 	mov	r0, r4
  3d0500:	e1a01005 	mov	r1, r5
  3d0504:	eb166cf9 	bl	96b8f0 <_ZN9b2Fixture13SetFilterDataERK8b2Filter>
  3d0508:	e594401c 	ldr	r4, [r4, #28]
  3d050c:	e3540000 	cmp	r4, #0	; 0x0
  3d0510:	1afffff9 	bne	3d04fc <_ZN16DestructibleInfo14BackupGeometryEv+0x3c>
  3d0514:	e59d1010 	ldr	r1, [sp, #16]
  3d0518:	e5913004 	ldr	r3, [r1, #4]
  3d051c:	e5934020 	ldr	r4, [r3, #32]
  3d0520:	e5943000 	ldr	r3, [r4]
  3d0524:	e3530000 	cmp	r3, #0	; 0x0
  3d0528:	0a00000b 	beq	3d055c <_ZN16DestructibleInfo14BackupGeometryEv+0x9c>
  3d052c:	edd17a03 	flds	s15, [r1, #12]
  3d0530:	ee677aa7 	fmuls	s15, s15, s15
  3d0534:	ed917a02 	flds	s14, [r1, #8]
  3d0538:	ee477a07 	fmacs	s15, s14, s14
  3d053c:	eef57ac0 	fcmpezs	s15
  3d0540:	eef1fa10 	fmstat
  3d0544:	ca00020e 	bgt	3d0d84 <_ZN16DestructibleInfo14BackupGeometryEv+0x8c4>
  3d0548:	e59d2010 	ldr	r2, [sp, #16]
  3d054c:	e2844054 	add	r4, r4, #84	; 0x54
  3d0550:	e2823008 	add	r3, r2, #8	; 0x8
  3d0554:	e8930003 	ldm	r3, {r0, r1}
  3d0558:	e8840003 	stm	r4, {r0, r1}
  3d055c:	e59d0010 	ldr	r0, [sp, #16]
  3d0560:	e3a03000 	mov	r3, #0	; 0x0
  3d0564:	e5803000 	str	r3, [r0]
  3d0568:	e59d2010 	ldr	r2, [sp, #16]
  3d056c:	e28d1094 	add	r1, sp, #148	; 0x94
  3d0570:	e58d1034 	str	r1, [sp, #52]
  3d0574:	e59d0034 	ldr	r0, [sp, #52]
  3d0578:	e5921020 	ldr	r1, [r2, #32]
  3d057c:	eb057801 	bl	52e588 <_ZN15AutoLockSegmentC1EPN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE>
  3d0580:	e59d0010 	ldr	r0, [sp, #16]
  3d0584:	e5903024 	ldr	r3, [r0, #36]
  3d0588:	e3530000 	cmp	r3, #0	; 0x0
  3d058c:	0a0001c4 	beq	3d0ca4 <_ZN16DestructibleInfo14BackupGeometryEv+0x7e4>
  3d0590:	e59f389c 	ldr	r3, [pc, #2204]	; 3d0e34 <_ZN16DestructibleInfo14BackupGeometryEv+0x974>
  3d0594:	e3a01000 	mov	r1, #0	; 0x0
  3d0598:	e28d2080 	add	r2, sp, #128	; 0x80
  3d059c:	e58d0008 	str	r0, [sp, #8]
  3d05a0:	e08f3003 	add	r3, pc, r3
  3d05a4:	e58d3030 	str	r3, [sp, #48]
  3d05a8:	e59f3888 	ldr	r3, [pc, #2184]	; 3d0e38 <_ZN16DestructibleInfo14BackupGeometryEv+0x978>
  3d05ac:	e58d1014 	str	r1, [sp, #20]
  3d05b0:	e08f3003 	add	r3, pc, r3
  3d05b4:	e58d3040 	str	r3, [sp, #64]
  3d05b8:	e59f387c 	ldr	r3, [pc, #2172]	; 3d0e3c <_ZN16DestructibleInfo14BackupGeometryEv+0x97c>
  3d05bc:	e58d2020 	str	r2, [sp, #32]
  3d05c0:	e08f3003 	add	r3, pc, r3
  3d05c4:	e58d3044 	str	r3, [sp, #68]
  3d05c8:	e59f3870 	ldr	r3, [pc, #2160]	; 3d0e40 <_ZN16DestructibleInfo14BackupGeometryEv+0x980>
  3d05cc:	e08f3003 	add	r3, pc, r3
  3d05d0:	e58d3028 	str	r3, [sp, #40]
  3d05d4:	ea000010 	b	3d061c <_ZN16DestructibleInfo14BackupGeometryEv+0x15c>
  3d05d8:	e3540000 	cmp	r4, #0	; 0x0
  3d05dc:	1a000041 	bne	3d06e8 <_ZN16DestructibleInfo14BackupGeometryEv+0x228>
  3d05e0:	e59d000c 	ldr	r0, [sp, #12]
  3d05e4:	e3a01001 	mov	r1, #1	; 0x1
  3d05e8:	ebfed9a2 	bl	386c78 <__aeabi_uwrite8+0x648>
  3d05ec:	e3500000 	cmp	r0, #0	; 0x0
  3d05f0:	0a00016b 	beq	3d0ba4 <_ZN16DestructibleInfo14BackupGeometryEv+0x6e4>
  3d05f4:	e59d2010 	ldr	r2, [sp, #16]
  3d05f8:	e59d0014 	ldr	r0, [sp, #20]
  3d05fc:	e59d1008 	ldr	r1, [sp, #8]
  3d0600:	e5923024 	ldr	r3, [r2, #36]
  3d0604:	e2800001 	add	r0, r0, #1	; 0x1
  3d0608:	e2811028 	add	r1, r1, #40	; 0x28
  3d060c:	e58d0014 	str	r0, [sp, #20]
  3d0610:	e1530000 	cmp	r3, r0
  3d0614:	e58d1008 	str	r1, [sp, #8]
  3d0618:	9a0001a1 	bls	3d0ca4 <_ZN16DestructibleInfo14BackupGeometryEv+0x7e4>
  3d061c:	e3a03000 	mov	r3, #0	; 0x0
  3d0620:	e58d304c 	str	r3, [sp, #76]
  3d0624:	e58d3048 	str	r3, [sp, #72]
  3d0628:	e59d3010 	ldr	r3, [sp, #16]
  3d062c:	e59d0020 	ldr	r0, [sp, #32]
  3d0630:	e5931020 	ldr	r1, [r3, #32]
  3d0634:	e59d3008 	ldr	r3, [sp, #8]
  3d0638:	e5932028 	ldr	r2, [r3, #40]
  3d063c:	eb05775d 	bl	52e3b8 <_ZN13SegmentHandleC1EPN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEEj>
  3d0640:	e59d0010 	ldr	r0, [sp, #16]
  3d0644:	e5909020 	ldr	r9, [r0, #32]
  3d0648:	e3590000 	cmp	r9, #0	; 0x0
  3d064c:	03a01004 	moveq	r1, #4	; 0x4
  3d0650:	058d100c 	streq	r1, [sp, #12]
  3d0654:	0a000004 	beq	3d066c <_ZN16DestructibleInfo14BackupGeometryEv+0x1ac>
  3d0658:	e2892004 	add	r2, r9, #4	; 0x4
  3d065c:	e3a01001 	mov	r1, #1	; 0x1
  3d0660:	e1a00002 	mov	r0, r2
  3d0664:	e58d200c 	str	r2, [sp, #12]
  3d0668:	ebfed974 	bl	386c40 <__aeabi_uwrite8+0x610>
  3d066c:	e59d3008 	ldr	r3, [sp, #8]
  3d0670:	e3590000 	cmp	r9, #0	; 0x0
  3d0674:	e5933028 	ldr	r3, [r3, #40]
  3d0678:	e58d3018 	str	r3, [sp, #24]
  3d067c:	0a00015a 	beq	3d0bec <_ZN16DestructibleInfo14BackupGeometryEv+0x72c>
  3d0680:	e59d000c 	ldr	r0, [sp, #12]
  3d0684:	e3a01001 	mov	r1, #1	; 0x1
  3d0688:	ebfed96c 	bl	386c40 <__aeabi_uwrite8+0x610>
  3d068c:	e3a02000 	mov	r2, #0	; 0x0
  3d0690:	e59d1018 	ldr	r1, [sp, #24]
  3d0694:	e1a03002 	mov	r3, r2
  3d0698:	e599c000 	ldr	ip, [r9]
  3d069c:	e1a00009 	mov	r0, r9
  3d06a0:	e1a0e00f 	mov	lr, pc
  3d06a4:	e59cf068 	ldr	pc, [ip, #104]
  3d06a8:	e3a01001 	mov	r1, #1	; 0x1
  3d06ac:	e1a04000 	mov	r4, r0
  3d06b0:	e59d000c 	ldr	r0, [sp, #12]
  3d06b4:	ebfed96f 	bl	386c78 <__aeabi_uwrite8+0x648>
  3d06b8:	e3500000 	cmp	r0, #0	; 0x0
  3d06bc:	1affffc5 	bne	3d05d8 <_ZN16DestructibleInfo14BackupGeometryEv+0x118>
  3d06c0:	e1a00009 	mov	r0, r9
  3d06c4:	e5993000 	ldr	r3, [r9]
  3d06c8:	e1a0e00f 	mov	lr, pc
  3d06cc:	e593f008 	ldr	pc, [r3, #8]
  3d06d0:	e5993000 	ldr	r3, [r9]
  3d06d4:	e1a00009 	mov	r0, r9
  3d06d8:	e1a0e00f 	mov	lr, pc
  3d06dc:	e593f004 	ldr	pc, [r3, #4]
  3d06e0:	e3540000 	cmp	r4, #0	; 0x0
  3d06e4:	0affffbd 	beq	3d05e0 <_ZN16DestructibleInfo14BackupGeometryEv+0x120>
  3d06e8:	e59d0020 	ldr	r0, [sp, #32]
  3d06ec:	e28d1048 	add	r1, sp, #72	; 0x48
  3d06f0:	eb057774 	bl	52e4c8 <_ZN13SegmentHandle14GetSegmentInfoERN6glitch5scene12SSegmentInfoE>
  3d06f4:	e3500000 	cmp	r0, #0	; 0x0
  3d06f8:	0a00011e 	beq	3d0b78 <_ZN16DestructibleInfo14BackupGeometryEv+0x6b8>
  3d06fc:	e28d0088 	add	r0, sp, #136	; 0x88
  3d0700:	e59d1020 	ldr	r1, [sp, #32]
  3d0704:	eb057782 	bl	52e514 <_ZNK13SegmentHandle13GetMeshBufferEv>
  3d0708:	e59d304c 	ldr	r3, [sp, #76]
  3d070c:	e59d0020 	ldr	r0, [sp, #32]
  3d0710:	edd37a00 	flds	s15, [r3]
  3d0714:	e59d1008 	ldr	r1, [sp, #8]
  3d0718:	edc17a0b 	fsts	s15, [r1, #44]
  3d071c:	edd37a01 	flds	s15, [r3, #4]
  3d0720:	edc17a0c 	fsts	s15, [r1, #48]
  3d0724:	edd37a02 	flds	s15, [r3, #8]
  3d0728:	edc17a0d 	fsts	s15, [r1, #52]
  3d072c:	edd37a03 	flds	s15, [r3, #12]
  3d0730:	edc17a0e 	fsts	s15, [r1, #56]
  3d0734:	edd37a04 	flds	s15, [r3, #16]
  3d0738:	edc17a0f 	fsts	s15, [r1, #60]
  3d073c:	edd37a05 	flds	s15, [r3, #20]
  3d0740:	edc17a10 	fsts	s15, [r1, #64]
  3d0744:	eb057744 	bl	52e45c <_ZNK13SegmentHandle8IsLoadedEv>
  3d0748:	e59d4088 	ldr	r4, [sp, #136]
  3d074c:	e3540000 	cmp	r4, #0	; 0x0
  3d0750:	0a000108 	beq	3d0b78 <_ZN16DestructibleInfo14BackupGeometryEv+0x6b8>
  3d0754:	e59d8064 	ldr	r8, [sp, #100]
  3d0758:	e59d3060 	ldr	r3, [sp, #96]
  3d075c:	e0588003 	subs	r8, r8, r3
  3d0760:	0a0000f7 	beq	3d0b44 <_ZN16DestructibleInfo14BackupGeometryEv+0x684>
  3d0764:	e3053555 	movw	r3, #21845	; 0x5555
  3d0768:	e3413555 	movt	r3, #5461	; 0x1555
  3d076c:	e1580003 	cmp	r8, r3
  3d0770:	8a0001ac 	bhi	3d0e28 <_ZN16DestructibleInfo14BackupGeometryEv+0x968>
  3d0774:	e59d2008 	ldr	r2, [sp, #8]
  3d0778:	e5924044 	ldr	r4, [r2, #68]
  3d077c:	e592304c 	ldr	r3, [r2, #76]
  3d0780:	e0643003 	rsb	r3, r4, r3
  3d0784:	e1a03143 	asr	r3, r3, #2
  3d0788:	e0832103 	add	r2, r3, r3, lsl #2
  3d078c:	e0822202 	add	r2, r2, r2, lsl #4
  3d0790:	e0822402 	add	r2, r2, r2, lsl #8
  3d0794:	e0822802 	add	r2, r2, r2, lsl #16
  3d0798:	e0833082 	add	r3, r3, r2, lsl #1
  3d079c:	e1580003 	cmp	r8, r3
  3d07a0:	8a000143 	bhi	3d0cb4 <_ZN16DestructibleInfo14BackupGeometryEv+0x7f4>
  3d07a4:	e59d3010 	ldr	r3, [sp, #16]
  3d07a8:	e28d7090 	add	r7, sp, #144	; 0x90
  3d07ac:	e59d0014 	ldr	r0, [sp, #20]
  3d07b0:	e59d1008 	ldr	r1, [sp, #8]
  3d07b4:	e5935020 	ldr	r5, [r3, #32]
  3d07b8:	e59d2010 	ldr	r2, [sp, #16]
  3d07bc:	e0804100 	add	r4, r0, r0, lsl #2
  3d07c0:	e5913028 	ldr	r3, [r1, #40]
  3d07c4:	e28d0078 	add	r0, sp, #120	; 0x78
  3d07c8:	e0824184 	add	r4, r2, r4, lsl #3
  3d07cc:	e2851064 	add	r1, r5, #100	; 0x64
  3d07d0:	e1a02007 	mov	r2, r7
  3d07d4:	e2844044 	add	r4, r4, #68	; 0x44
  3d07d8:	e58d3090 	str	r3, [sp, #144]
  3d07dc:	eb00f02d 	bl	40c898 <_ZNK5boost16unordered_detail22hash_table_unique_keysISt4pairIKjPN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEEjNS_4hashIjEESt8equal_toIjENS4_4core10SAllocatorISA_LNS4_6memory13E_MEMORY_HINTE0EEEE4findERS3_>
  3d07e0:	e595207c 	ldr	r2, [r5, #124]
  3d07e4:	e5953078 	ldr	r3, [r5, #120]
  3d07e8:	e59d607c 	ldr	r6, [sp, #124]
  3d07ec:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3d07f0:	e1560003 	cmp	r6, r3
  3d07f4:	0a0000cf 	beq	3d0b38 <_ZN16DestructibleInfo14BackupGeometryEv+0x678>
  3d07f8:	e3560000 	cmp	r6, #0	; 0x0
  3d07fc:	12466008 	subne	r6, r6, #8	; 0x8
  3d0800:	0a00017f 	beq	3d0e04 <_ZN16DestructibleInfo14BackupGeometryEv+0x944>
  3d0804:	e5968004 	ldr	r8, [r6, #4]
  3d0808:	e3580000 	cmp	r8, #0	; 0x0
  3d080c:	0a0000c9 	beq	3d0b38 <_ZN16DestructibleInfo14BackupGeometryEv+0x678>
  3d0810:	e1d832bc 	ldrh	r3, [r8, #44]
  3d0814:	e1a02007 	mov	r2, r7
  3d0818:	e28d0070 	add	r0, sp, #112	; 0x70
  3d081c:	e2851040 	add	r1, r5, #64	; 0x40
  3d0820:	e58d3090 	str	r3, [sp, #144]
  3d0824:	eb00f6fb 	bl	40e418 <_ZNK5boost16unordered_detail22hash_table_unique_keysISt4pairIKjPN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS5_25SProactiveMemoryAllocatorEE6SBatchEEjNS_4hashIjEESt8equal_toIjENS4_4core10SAllocatorISD_LNS4_6memory13E_MEMORY_HINTE0EEEE4findERS3_>
  3d0828:	e5952058 	ldr	r2, [r5, #88]
  3d082c:	e5953054 	ldr	r3, [r5, #84]
  3d0830:	e59d6074 	ldr	r6, [sp, #116]
  3d0834:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3d0838:	e1560003 	cmp	r6, r3
  3d083c:	03a07000 	moveq	r7, #0	; 0x0
  3d0840:	0a000003 	beq	3d0854 <_ZN16DestructibleInfo14BackupGeometryEv+0x394>
  3d0844:	e3560000 	cmp	r6, #0	; 0x0
  3d0848:	12466008 	subne	r6, r6, #8	; 0x8
  3d084c:	0a00014f 	beq	3d0d90 <_ZN16DestructibleInfo14BackupGeometryEv+0x8d0>
  3d0850:	e5967004 	ldr	r7, [r6, #4]
  3d0854:	e5976018 	ldr	r6, [r7, #24]
  3d0858:	e3560000 	cmp	r6, #0	; 0x0
  3d085c:	0a00015e 	beq	3d0ddc <_ZN16DestructibleInfo14BackupGeometryEv+0x91c>
  3d0860:	e5963008 	ldr	r3, [r6, #8]
  3d0864:	e3530000 	cmp	r3, #0	; 0x0
  3d0868:	0a000151 	beq	3d0db4 <_ZN16DestructibleInfo14BackupGeometryEv+0x8f4>
  3d086c:	e5955200 	ldr	r5, [r5, #512]
  3d0870:	e58d502c 	str	r5, [sp, #44]
  3d0874:	e1d352b2 	ldrh	r5, [r3, #34]
  3d0878:	e59d302c 	ldr	r3, [sp, #44]
  3d087c:	e598c018 	ldr	ip, [r8, #24]
  3d0880:	e3530000 	cmp	r3, #0	; 0x0
  3d0884:	0a000004 	beq	3d089c <_ZN16DestructibleInfo14BackupGeometryEv+0x3dc>
  3d0888:	e2830004 	add	r0, r3, #4	; 0x4
  3d088c:	e3a01001 	mov	r1, #1	; 0x1
  3d0890:	e58dc004 	str	ip, [sp, #4]
  3d0894:	ebfed8e9 	bl	386c40 <__aeabi_uwrite8+0x610>
  3d0898:	e59dc004 	ldr	ip, [sp, #4]
  3d089c:	e35c0000 	cmp	ip, #0	; 0x0
  3d08a0:	0a00009f 	beq	3d0b24 <_ZN16DestructibleInfo14BackupGeometryEv+0x664>
  3d08a4:	e58d9038 	str	r9, [sp, #56]
  3d08a8:	e1a0900c 	mov	r9, ip
  3d08ac:	e59dc02c 	ldr	ip, [sp, #44]
  3d08b0:	e59f358c 	ldr	r3, [pc, #1420]	; 3d0e44 <_ZN16DestructibleInfo14BackupGeometryEv+0x984>
  3d08b4:	e08f3003 	add	r3, pc, r3
  3d08b8:	e58d303c 	str	r3, [sp, #60]
  3d08bc:	e1d960b8 	ldrh	r6, [r9, #8]
  3d08c0:	e35c0000 	cmp	ip, #0	; 0x0
  3d08c4:	e1d930ba 	ldrh	r3, [r9, #10]
  3d08c8:	e5998004 	ldr	r8, [r9, #4]
  3d08cc:	e0833006 	add	r3, r3, r6
  3d08d0:	e599a000 	ldr	sl, [r9]
  3d08d4:	e0638008 	rsb	r8, r3, r8
  3d08d8:	0a0000e9 	beq	3d0c84 <_ZN16DestructibleInfo14BackupGeometryEv+0x7c4>
  3d08dc:	e1a0000c 	mov	r0, ip
  3d08e0:	e3a01001 	mov	r1, #1	; 0x1
  3d08e4:	e58dc004 	str	ip, [sp, #4]
  3d08e8:	eb0dc1e8 	bl	741090 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  3d08ec:	e3580000 	cmp	r8, #0	; 0x0
  3d08f0:	e59dc004 	ldr	ip, [sp, #4]
  3d08f4:	0a00007c 	beq	3d0aec <_ZN16DestructibleInfo14BackupGeometryEv+0x62c>
  3d08f8:	e086700a 	add	r7, r6, sl
  3d08fc:	e30a1aab 	movw	r1, #43691	; 0xaaab
  3d0900:	e5946004 	ldr	r6, [r4, #4]
  3d0904:	e3421aaa 	movt	r1, #10922	; 0x2aaa
  3d0908:	e0807007 	add	r7, r0, r7
  3d090c:	e0658008 	rsb	r8, r5, r8
  3d0910:	e58d101c 	str	r1, [sp, #28]
  3d0914:	e58dc024 	str	ip, [sp, #36]
  3d0918:	ea000010 	b	3d0960 <_ZN16DestructibleInfo14BackupGeometryEv+0x4a0>
  3d091c:	e3560000 	cmp	r6, #0	; 0x0
  3d0920:	e0658008 	rsb	r8, r5, r8
  3d0924:	e0883005 	add	r3, r8, r5
  3d0928:	1dd77a00 	fldsne	s15, [r7]
  3d092c:	01a0b006 	moveq	fp, r6
  3d0930:	1dc67a00 	fstsne	s15, [r6]
  3d0934:	1dd77a01 	fldsne	s15, [r7, #4]
  3d0938:	1dc67a01 	fstsne	s15, [r6, #4]
  3d093c:	1dd77a02 	fldsne	s15, [r7, #8]
  3d0940:	1dc67a02 	fstsne	s15, [r6, #8]
  3d0944:	1594b004 	ldrne	fp, [r4, #4]
  3d0948:	e3530000 	cmp	r3, #0	; 0x0
  3d094c:	e28bb00c 	add	fp, fp, #12	; 0xc
  3d0950:	e584b004 	str	fp, [r4, #4]
  3d0954:	0a000063 	beq	3d0ae8 <_ZN16DestructibleInfo14BackupGeometryEv+0x628>
  3d0958:	e0877005 	add	r7, r7, r5
  3d095c:	e1a0600b 	mov	r6, fp
  3d0960:	e594a008 	ldr	sl, [r4, #8]
  3d0964:	e15a0006 	cmp	sl, r6
  3d0968:	1affffeb 	bne	3d091c <_ZN16DestructibleInfo14BackupGeometryEv+0x45c>
  3d096c:	e59d2028 	ldr	r2, [sp, #40]
  3d0970:	e1a00004 	mov	r0, r4
  3d0974:	e3a01001 	mov	r1, #1	; 0x1
  3d0978:	eb00ee58 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  3d097c:	e5943000 	ldr	r3, [r4]
  3d0980:	e0633006 	rsb	r3, r3, r6
  3d0984:	e1a03143 	asr	r3, r3, #2
  3d0988:	e083b103 	add	fp, r3, r3, lsl #2
  3d098c:	e08bb20b 	add	fp, fp, fp, lsl #4
  3d0990:	e08bb40b 	add	fp, fp, fp, lsl #8
  3d0994:	e08bb80b 	add	fp, fp, fp, lsl #16
  3d0998:	e083b08b 	add	fp, r3, fp, lsl #1
  3d099c:	e3500000 	cmp	r0, #0	; 0x0
  3d09a0:	01a02000 	moveq	r2, r0
  3d09a4:	01a03002 	moveq	r3, r2
  3d09a8:	1a0000ed 	bne	3d0d64 <_ZN16DestructibleInfo14BackupGeometryEv+0x8a4>
  3d09ac:	e08bb08b 	add	fp, fp, fp, lsl #1
  3d09b0:	e093110b 	adds	r1, r3, fp, lsl #2
  3d09b4:	0a000006 	beq	3d09d4 <_ZN16DestructibleInfo14BackupGeometryEv+0x514>
  3d09b8:	edd77a00 	flds	s15, [r7]
  3d09bc:	ee170a90 	fmrs	r0, s15
  3d09c0:	e783010b 	str	r0, [r3, fp, lsl #2]
  3d09c4:	edd77a01 	flds	s15, [r7, #4]
  3d09c8:	edc17a01 	fsts	s15, [r1, #4]
  3d09cc:	edd77a02 	flds	s15, [r7, #8]
  3d09d0:	edc17a02 	fsts	s15, [r1, #8]
  3d09d4:	e594c000 	ldr	ip, [r4]
  3d09d8:	e15c0006 	cmp	ip, r6
  3d09dc:	01a0b003 	moveq	fp, r3
  3d09e0:	0a000016 	beq	3d0a40 <_ZN16DestructibleInfo14BackupGeometryEv+0x580>
  3d09e4:	e1a0000c 	mov	r0, ip
  3d09e8:	e1a01003 	mov	r1, r3
  3d09ec:	e3510000 	cmp	r1, #0	; 0x0
  3d09f0:	0a000005 	beq	3d0a0c <_ZN16DestructibleInfo14BackupGeometryEv+0x54c>
  3d09f4:	edd07a00 	flds	s15, [r0]
  3d09f8:	edc17a00 	fsts	s15, [r1]
  3d09fc:	edd07a01 	flds	s15, [r0, #4]
  3d0a00:	edc17a01 	fsts	s15, [r1, #4]
  3d0a04:	edd07a02 	flds	s15, [r0, #8]
  3d0a08:	edc17a02 	fsts	s15, [r1, #8]
  3d0a0c:	e280000c 	add	r0, r0, #12	; 0xc
  3d0a10:	e281100c 	add	r1, r1, #12	; 0xc
  3d0a14:	e15a0000 	cmp	sl, r0
  3d0a18:	1afffff3 	bne	3d09ec <_ZN16DestructibleInfo14BackupGeometryEv+0x52c>
  3d0a1c:	e28cc00c 	add	ip, ip, #12	; 0xc
  3d0a20:	e59d101c 	ldr	r1, [sp, #28]
  3d0a24:	e06cb00a 	rsb	fp, ip, sl
  3d0a28:	e1a0b12b 	lsr	fp, fp, #2
  3d0a2c:	e00b0b91 	mul	fp, r1, fp
  3d0a30:	e3cbb103 	bic	fp, fp, #-1073741824	; 0xc0000000
  3d0a34:	e28bb001 	add	fp, fp, #1	; 0x1
  3d0a38:	e08bb08b 	add	fp, fp, fp, lsl #1
  3d0a3c:	e083b10b 	add	fp, r3, fp, lsl #2
  3d0a40:	e5940004 	ldr	r0, [r4, #4]
  3d0a44:	e28bb00c 	add	fp, fp, #12	; 0xc
  3d0a48:	e1560000 	cmp	r6, r0
  3d0a4c:	0a000016 	beq	3d0aac <_ZN16DestructibleInfo14BackupGeometryEv+0x5ec>
  3d0a50:	e1a0c00a 	mov	ip, sl
  3d0a54:	e1a0100b 	mov	r1, fp
  3d0a58:	e3510000 	cmp	r1, #0	; 0x0
  3d0a5c:	0a000005 	beq	3d0a78 <_ZN16DestructibleInfo14BackupGeometryEv+0x5b8>
  3d0a60:	eddc7a00 	flds	s15, [ip]
  3d0a64:	edc17a00 	fsts	s15, [r1]
  3d0a68:	eddc7a01 	flds	s15, [ip, #4]
  3d0a6c:	edc17a01 	fsts	s15, [r1, #4]
  3d0a70:	eddc7a02 	flds	s15, [ip, #8]
  3d0a74:	edc17a02 	fsts	s15, [r1, #8]
  3d0a78:	e28cc00c 	add	ip, ip, #12	; 0xc
  3d0a7c:	e281100c 	add	r1, r1, #12	; 0xc
  3d0a80:	e150000c 	cmp	r0, ip
  3d0a84:	1afffff3 	bne	3d0a58 <_ZN16DestructibleInfo14BackupGeometryEv+0x598>
  3d0a88:	e28aa00c 	add	sl, sl, #12	; 0xc
  3d0a8c:	e06a1000 	rsb	r1, sl, r0
  3d0a90:	e59d001c 	ldr	r0, [sp, #28]
  3d0a94:	e1a01121 	lsr	r1, r1, #2
  3d0a98:	e0010190 	mul	r1, r0, r1
  3d0a9c:	e3c11103 	bic	r1, r1, #-1073741824	; 0xc0000000
  3d0aa0:	e2811001 	add	r1, r1, #1	; 0x1
  3d0aa4:	e0811081 	add	r1, r1, r1, lsl #1
  3d0aa8:	e08bb101 	add	fp, fp, r1, lsl #2
  3d0aac:	e5940000 	ldr	r0, [r4]
  3d0ab0:	e3500000 	cmp	r0, #0	; 0x0
  3d0ab4:	0a000003 	beq	3d0ac8 <_ZN16DestructibleInfo14BackupGeometryEv+0x608>
  3d0ab8:	e3a01000 	mov	r1, #0	; 0x0
  3d0abc:	e88d000c 	stm	sp, {r2, r3}
  3d0ac0:	ebfeee2e 	bl	38c380 <_Z10CustomFreePvi>
  3d0ac4:	e89d000c 	ldm	sp, {r2, r3}
  3d0ac8:	e0658008 	rsb	r8, r5, r8
  3d0acc:	e0832002 	add	r2, r3, r2
  3d0ad0:	e5843000 	str	r3, [r4]
  3d0ad4:	e0883005 	add	r3, r8, r5
  3d0ad8:	e3530000 	cmp	r3, #0	; 0x0
  3d0adc:	e5842008 	str	r2, [r4, #8]
  3d0ae0:	e584b004 	str	fp, [r4, #4]
  3d0ae4:	1affff9b 	bne	3d0958 <_ZN16DestructibleInfo14BackupGeometryEv+0x498>
  3d0ae8:	e59dc024 	ldr	ip, [sp, #36]
  3d0aec:	e35c0000 	cmp	ip, #0	; 0x0
  3d0af0:	0a000058 	beq	3d0c58 <_ZN16DestructibleInfo14BackupGeometryEv+0x798>
  3d0af4:	e5dc201b 	ldrb	r2, [ip, #27]
  3d0af8:	e202301f 	and	r3, r2, #31	; 0x1f
  3d0afc:	e3530001 	cmp	r3, #1	; 0x1
  3d0b00:	9a000030 	bls	3d0bc8 <_ZN16DestructibleInfo14BackupGeometryEv+0x708>
  3d0b04:	e2433001 	sub	r3, r3, #1	; 0x1
  3d0b08:	e3c2201f 	bic	r2, r2, #31	; 0x1f
  3d0b0c:	e1833002 	orr	r3, r3, r2
  3d0b10:	e5cc301b 	strb	r3, [ip, #27]
  3d0b14:	e599900c 	ldr	r9, [r9, #12]
  3d0b18:	e3590000 	cmp	r9, #0	; 0x0
  3d0b1c:	1affff66 	bne	3d08bc <_ZN16DestructibleInfo14BackupGeometryEv+0x3fc>
  3d0b20:	e59d9038 	ldr	r9, [sp, #56]
  3d0b24:	e59d102c 	ldr	r1, [sp, #44]
  3d0b28:	e3510000 	cmp	r1, #0	; 0x0
  3d0b2c:	0a000001 	beq	3d0b38 <_ZN16DestructibleInfo14BackupGeometryEv+0x678>
  3d0b30:	e1a00001 	mov	r0, r1
  3d0b34:	ebfee2a8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3d0b38:	e59d4088 	ldr	r4, [sp, #136]
  3d0b3c:	e3540000 	cmp	r4, #0	; 0x0
  3d0b40:	0a00000c 	beq	3d0b78 <_ZN16DestructibleInfo14BackupGeometryEv+0x6b8>
  3d0b44:	e2840004 	add	r0, r4, #4	; 0x4
  3d0b48:	e3a01001 	mov	r1, #1	; 0x1
  3d0b4c:	ebfed849 	bl	386c78 <__aeabi_uwrite8+0x648>
  3d0b50:	e3500000 	cmp	r0, #0	; 0x0
  3d0b54:	1a000007 	bne	3d0b78 <_ZN16DestructibleInfo14BackupGeometryEv+0x6b8>
  3d0b58:	e1a00004 	mov	r0, r4
  3d0b5c:	e5943000 	ldr	r3, [r4]
  3d0b60:	e1a0e00f 	mov	lr, pc
  3d0b64:	e593f008 	ldr	pc, [r3, #8]
  3d0b68:	e1a00004 	mov	r0, r4
  3d0b6c:	e5943000 	ldr	r3, [r4]
  3d0b70:	e1a0e00f 	mov	lr, pc
  3d0b74:	e593f004 	ldr	pc, [r3, #4]
  3d0b78:	e59d1018 	ldr	r1, [sp, #24]
  3d0b7c:	e3a02000 	mov	r2, #0	; 0x0
  3d0b80:	e5993000 	ldr	r3, [r9]
  3d0b84:	e1a00009 	mov	r0, r9
  3d0b88:	e1a0e00f 	mov	lr, pc
  3d0b8c:	e593f06c 	ldr	pc, [r3, #108]
  3d0b90:	e59d000c 	ldr	r0, [sp, #12]
  3d0b94:	e3a01001 	mov	r1, #1	; 0x1
  3d0b98:	ebfed836 	bl	386c78 <__aeabi_uwrite8+0x648>
  3d0b9c:	e3500000 	cmp	r0, #0	; 0x0
  3d0ba0:	1afffe93 	bne	3d05f4 <_ZN16DestructibleInfo14BackupGeometryEv+0x134>
  3d0ba4:	e1a00009 	mov	r0, r9
  3d0ba8:	e5993000 	ldr	r3, [r9]
  3d0bac:	e1a0e00f 	mov	lr, pc
  3d0bb0:	e593f008 	ldr	pc, [r3, #8]
  3d0bb4:	e1a00009 	mov	r0, r9
  3d0bb8:	e5993000 	ldr	r3, [r9]
  3d0bbc:	e1a0e00f 	mov	lr, pc
  3d0bc0:	e593f004 	ldr	pc, [r3, #4]
  3d0bc4:	eafffe8a 	b	3d05f4 <_ZN16DestructibleInfo14BackupGeometryEv+0x134>
  3d0bc8:	e5dc301a 	ldrb	r3, [ip, #26]
  3d0bcc:	e3130040 	tst	r3, #64	; 0x40
  3d0bd0:	1a00000d 	bne	3d0c0c <_ZN16DestructibleInfo14BackupGeometryEv+0x74c>
  3d0bd4:	e1a022a2 	lsr	r2, r2, #5
  3d0bd8:	e3520002 	cmp	r2, #2	; 0x2
  3d0bdc:	8a000011 	bhi	3d0c28 <_ZN16DestructibleInfo14BackupGeometryEv+0x768>
  3d0be0:	e3a03000 	mov	r3, #0	; 0x0
  3d0be4:	e5cc301b 	strb	r3, [ip, #27]
  3d0be8:	eaffffc9 	b	3d0b14 <_ZN16DestructibleInfo14BackupGeometryEv+0x654>
  3d0bec:	e59f2254 	ldr	r2, [pc, #596]	; 3d0e48 <_ZN16DestructibleInfo14BackupGeometryEv+0x988>
  3d0bf0:	e3a010a6 	mov	r1, #166	; 0xa6
  3d0bf4:	e59f3250 	ldr	r3, [pc, #592]	; 3d0e4c <_ZN16DestructibleInfo14BackupGeometryEv+0x98c>
  3d0bf8:	e59d0030 	ldr	r0, [sp, #48]
  3d0bfc:	e08f2002 	add	r2, pc, r2
  3d0c00:	e08f3003 	add	r3, pc, r3
  3d0c04:	ebfe81dd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d0c08:	eafffe9f 	b	3d068c <_ZN16DestructibleInfo14BackupGeometryEv+0x1cc>
  3d0c0c:	e59c3000 	ldr	r3, [ip]
  3d0c10:	e1a0000c 	mov	r0, ip
  3d0c14:	e58dc004 	str	ip, [sp, #4]
  3d0c18:	e1a0e00f 	mov	lr, pc
  3d0c1c:	e593f01c 	ldr	pc, [r3, #28]
  3d0c20:	e59dc004 	ldr	ip, [sp, #4]
  3d0c24:	eaffffed 	b	3d0be0 <_ZN16DestructibleInfo14BackupGeometryEv+0x720>
  3d0c28:	e5dc2019 	ldrb	r2, [ip, #25]
  3d0c2c:	e3520004 	cmp	r2, #4	; 0x4
  3d0c30:	0affffea 	beq	3d0be0 <_ZN16DestructibleInfo14BackupGeometryEv+0x720>
  3d0c34:	e59c1008 	ldr	r1, [ip, #8]
  3d0c38:	e3130010 	tst	r3, #16	; 0x10
  3d0c3c:	13a02000 	movne	r2, #0	; 0x0
  3d0c40:	03a02004 	moveq	r2, #4	; 0x4
  3d0c44:	e3510000 	cmp	r1, #0	; 0x0
  3d0c48:	13833002 	orrne	r3, r3, #2	; 0x2
  3d0c4c:	e1823003 	orr	r3, r2, r3
  3d0c50:	e5cc301a 	strb	r3, [ip, #26]
  3d0c54:	eaffffe1 	b	3d0be0 <_ZN16DestructibleInfo14BackupGeometryEv+0x720>
  3d0c58:	e59f01f0 	ldr	r0, [pc, #496]	; 3d0e50 <_ZN16DestructibleInfo14BackupGeometryEv+0x990>
  3d0c5c:	e3a010a6 	mov	r1, #166	; 0xa6
  3d0c60:	e59f21ec 	ldr	r2, [pc, #492]	; 3d0e54 <_ZN16DestructibleInfo14BackupGeometryEv+0x994>
  3d0c64:	e59f31ec 	ldr	r3, [pc, #492]	; 3d0e58 <_ZN16DestructibleInfo14BackupGeometryEv+0x998>
  3d0c68:	e08f0000 	add	r0, pc, r0
  3d0c6c:	e08f2002 	add	r2, pc, r2
  3d0c70:	e58dc004 	str	ip, [sp, #4]
  3d0c74:	e08f3003 	add	r3, pc, r3
  3d0c78:	ebfe81c0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d0c7c:	e59dc004 	ldr	ip, [sp, #4]
  3d0c80:	eaffff9b 	b	3d0af4 <_ZN16DestructibleInfo14BackupGeometryEv+0x634>
  3d0c84:	e59d0040 	ldr	r0, [sp, #64]
  3d0c88:	e3a010a6 	mov	r1, #166	; 0xa6
  3d0c8c:	e59d2044 	ldr	r2, [sp, #68]
  3d0c90:	e59d303c 	ldr	r3, [sp, #60]
  3d0c94:	e58dc004 	str	ip, [sp, #4]
  3d0c98:	ebfe81b8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d0c9c:	e59dc004 	ldr	ip, [sp, #4]
  3d0ca0:	eaffff0d 	b	3d08dc <_ZN16DestructibleInfo14BackupGeometryEv+0x41c>
  3d0ca4:	e59d0034 	ldr	r0, [sp, #52]
  3d0ca8:	eb05763f 	bl	52e5ac <_ZN15AutoLockSegmentD1Ev>
  3d0cac:	e28dd09c 	add	sp, sp, #156	; 0x9c
  3d0cb0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d0cb4:	e59d3008 	ldr	r3, [sp, #8]
  3d0cb8:	e0888088 	add	r8, r8, r8, lsl #1
  3d0cbc:	e1a08108 	lsl	r8, r8, #2
  3d0cc0:	e5935048 	ldr	r5, [r3, #72]
  3d0cc4:	e1a00008 	mov	r0, r8
  3d0cc8:	e0643005 	rsb	r3, r4, r5
  3d0ccc:	e1a03143 	asr	r3, r3, #2
  3d0cd0:	e0837103 	add	r7, r3, r3, lsl #2
  3d0cd4:	e0877207 	add	r7, r7, r7, lsl #4
  3d0cd8:	e0877407 	add	r7, r7, r7, lsl #8
  3d0cdc:	e0877807 	add	r7, r7, r7, lsl #16
  3d0ce0:	e0837087 	add	r7, r3, r7, lsl #1
  3d0ce4:	ebfeed9f 	bl	38c368 <_Z11CustomAllocj>
  3d0ce8:	e1540005 	cmp	r4, r5
  3d0cec:	e1a06000 	mov	r6, r0
  3d0cf0:	0a00000d 	beq	3d0d2c <_ZN16DestructibleInfo14BackupGeometryEv+0x86c>
  3d0cf4:	e1a03000 	mov	r3, r0
  3d0cf8:	ea000000 	b	3d0d00 <_ZN16DestructibleInfo14BackupGeometryEv+0x840>
  3d0cfc:	e283300c 	add	r3, r3, #12	; 0xc
  3d0d00:	e3530000 	cmp	r3, #0	; 0x0
  3d0d04:	0a000005 	beq	3d0d20 <_ZN16DestructibleInfo14BackupGeometryEv+0x860>
  3d0d08:	edd47a00 	flds	s15, [r4]
  3d0d0c:	edc37a00 	fsts	s15, [r3]
  3d0d10:	edd47a01 	flds	s15, [r4, #4]
  3d0d14:	edc37a01 	fsts	s15, [r3, #4]
  3d0d18:	edd47a02 	flds	s15, [r4, #8]
  3d0d1c:	edc37a02 	fsts	s15, [r3, #8]
  3d0d20:	e284400c 	add	r4, r4, #12	; 0xc
  3d0d24:	e1540005 	cmp	r4, r5
  3d0d28:	1afffff3 	bne	3d0cfc <_ZN16DestructibleInfo14BackupGeometryEv+0x83c>
  3d0d2c:	e59d1008 	ldr	r1, [sp, #8]
  3d0d30:	e5910044 	ldr	r0, [r1, #68]
  3d0d34:	e3500000 	cmp	r0, #0	; 0x0
  3d0d38:	0a000001 	beq	3d0d44 <_ZN16DestructibleInfo14BackupGeometryEv+0x884>
  3d0d3c:	e3a01000 	mov	r1, #0	; 0x0
  3d0d40:	ebfeed8e 	bl	38c380 <_Z10CustomFreePvi>
  3d0d44:	e59d2008 	ldr	r2, [sp, #8]
  3d0d48:	e0877087 	add	r7, r7, r7, lsl #1
  3d0d4c:	e0868008 	add	r8, r6, r8
  3d0d50:	e0867107 	add	r7, r6, r7, lsl #2
  3d0d54:	e582804c 	str	r8, [r2, #76]
  3d0d58:	e5827048 	str	r7, [r2, #72]
  3d0d5c:	e5826044 	str	r6, [r2, #68]
  3d0d60:	eafffe8f 	b	3d07a4 <_ZN16DestructibleInfo14BackupGeometryEv+0x2e4>
  3d0d64:	e0800080 	add	r0, r0, r0, lsl #1
  3d0d68:	e1a02100 	lsl	r2, r0, #2
  3d0d6c:	e58d2000 	str	r2, [sp]
  3d0d70:	e1a00002 	mov	r0, r2
  3d0d74:	ebfeed7b 	bl	38c368 <_Z11CustomAllocj>
  3d0d78:	e59d2000 	ldr	r2, [sp]
  3d0d7c:	e1a03000 	mov	r3, r0
  3d0d80:	eaffff09 	b	3d09ac <_ZN16DestructibleInfo14BackupGeometryEv+0x4ec>
  3d0d84:	e1a00004 	mov	r0, r4
  3d0d88:	eb0124fc 	bl	41a180 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1968>
  3d0d8c:	eafffded 	b	3d0548 <_ZN16DestructibleInfo14BackupGeometryEv+0x88>
  3d0d90:	e59f00c4 	ldr	r0, [pc, #196]	; 3d0e5c <_ZN16DestructibleInfo14BackupGeometryEv+0x99c>
  3d0d94:	e3001141 	movw	r1, #321	; 0x141
  3d0d98:	e59f20c0 	ldr	r2, [pc, #192]	; 3d0e60 <_ZN16DestructibleInfo14BackupGeometryEv+0x9a0>
  3d0d9c:	e59f30c0 	ldr	r3, [pc, #192]	; 3d0e64 <_ZN16DestructibleInfo14BackupGeometryEv+0x9a4>
  3d0da0:	e08f0000 	add	r0, pc, r0
  3d0da4:	e08f2002 	add	r2, pc, r2
  3d0da8:	e08f3003 	add	r3, pc, r3
  3d0dac:	ebfe8173 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d0db0:	eafffea6 	b	3d0850 <_ZN16DestructibleInfo14BackupGeometryEv+0x390>
  3d0db4:	e59f00ac 	ldr	r0, [pc, #172]	; 3d0e68 <_ZN16DestructibleInfo14BackupGeometryEv+0x9a8>
  3d0db8:	e3a010a6 	mov	r1, #166	; 0xa6
  3d0dbc:	e59f20a8 	ldr	r2, [pc, #168]	; 3d0e6c <_ZN16DestructibleInfo14BackupGeometryEv+0x9ac>
  3d0dc0:	e59f30a8 	ldr	r3, [pc, #168]	; 3d0e70 <_ZN16DestructibleInfo14BackupGeometryEv+0x9b0>
  3d0dc4:	e08f0000 	add	r0, pc, r0
  3d0dc8:	e08f2002 	add	r2, pc, r2
  3d0dcc:	e08f3003 	add	r3, pc, r3
  3d0dd0:	ebfe816a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d0dd4:	e5963008 	ldr	r3, [r6, #8]
  3d0dd8:	eafffea3 	b	3d086c <_ZN16DestructibleInfo14BackupGeometryEv+0x3ac>
  3d0ddc:	e59f0090 	ldr	r0, [pc, #144]	; 3d0e74 <_ZN16DestructibleInfo14BackupGeometryEv+0x9b4>
  3d0de0:	e3a010a6 	mov	r1, #166	; 0xa6
  3d0de4:	e59f208c 	ldr	r2, [pc, #140]	; 3d0e78 <_ZN16DestructibleInfo14BackupGeometryEv+0x9b8>
  3d0de8:	e59f308c 	ldr	r3, [pc, #140]	; 3d0e7c <_ZN16DestructibleInfo14BackupGeometryEv+0x9bc>
  3d0dec:	e08f0000 	add	r0, pc, r0
  3d0df0:	e08f2002 	add	r2, pc, r2
  3d0df4:	e08f3003 	add	r3, pc, r3
  3d0df8:	ebfe8160 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d0dfc:	e5976018 	ldr	r6, [r7, #24]
  3d0e00:	eafffe96 	b	3d0860 <_ZN16DestructibleInfo14BackupGeometryEv+0x3a0>
  3d0e04:	e59f0074 	ldr	r0, [pc, #116]	; 3d0e80 <_ZN16DestructibleInfo14BackupGeometryEv+0x9c0>
  3d0e08:	e3001141 	movw	r1, #321	; 0x141
  3d0e0c:	e59f2070 	ldr	r2, [pc, #112]	; 3d0e84 <_ZN16DestructibleInfo14BackupGeometryEv+0x9c4>
  3d0e10:	e59f3070 	ldr	r3, [pc, #112]	; 3d0e88 <_ZN16DestructibleInfo14BackupGeometryEv+0x9c8>
  3d0e14:	e08f0000 	add	r0, pc, r0
  3d0e18:	e08f2002 	add	r2, pc, r2
  3d0e1c:	e08f3003 	add	r3, pc, r3
  3d0e20:	ebfe8156 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d0e24:	eafffe76 	b	3d0804 <_ZN16DestructibleInfo14BackupGeometryEv+0x344>
  3d0e28:	e59f005c 	ldr	r0, [pc, #92]	; 3d0e8c <_ZN16DestructibleInfo14BackupGeometryEv+0x9cc>
  3d0e2c:	e08f0000 	add	r0, pc, r0
  3d0e30:	eb21a1be 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3d0e34:	009597f4 	.word	0x009597f4
  3d0e38:	009597e4 	.word	0x009597e4
  3d0e3c:	009659dc 	.word	0x009659dc
  3d0e40:	009598d0 	.word	0x009598d0
  3d0e44:	0095951c 	.word	0x0095951c
  3d0e48:	00961fb8 	.word	0x00961fb8
  3d0e4c:	009591d0 	.word	0x009591d0
  3d0e50:	0095912c 	.word	0x0095912c
  3d0e54:	00965330 	.word	0x00965330
  3d0e58:	0095915c 	.word	0x0095915c
  3d0e5c:	0095cd3c 	.word	0x0095cd3c
  3d0e60:	0095f074 	.word	0x0095f074
  3d0e64:	009bf9fc 	.word	0x009bf9fc
  3d0e68:	00958fd0 	.word	0x00958fd0
  3d0e6c:	0095e2a4 	.word	0x0095e2a4
  3d0e70:	00959004 	.word	0x00959004
  3d0e74:	00958fa8 	.word	0x00958fa8
  3d0e78:	0095e1d0 	.word	0x0095e1d0
  3d0e7c:	00958fdc 	.word	0x00958fdc
  3d0e80:	0095ccc8 	.word	0x0095ccc8
  3d0e84:	0095e51c 	.word	0x0095e51c
  3d0e88:	009bf988 	.word	0x009bf988
  3d0e8c:	0095cca0 	.word	0x0095cca0
