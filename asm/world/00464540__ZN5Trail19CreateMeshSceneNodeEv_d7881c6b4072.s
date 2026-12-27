/* _ZN5Trail19CreateMeshSceneNodeEv
 * Trail::CreateMeshSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14200
 * Address: 0x00464540  Size: 0xc38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 14200
 * Status: analysis listing
 */

00464540 <_ZN5Trail19CreateMeshSceneNodeEv>:
  464540:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  464544:	e24dd0b8 	sub	sp, sp, #184	; 0xb8
  464548:	e28da0b4 	add	sl, sp, #180	; 0xb4
  46454c:	e3001003 	movw	r1, #3	; 0x3
  464550:	e3401004 	movt	r1, #4	; 0x4
  464554:	e1a04000 	mov	r4, r0
  464558:	e1a0000a 	mov	r0, sl
  46455c:	e3a07001 	mov	r7, #1	; 0x1
  464560:	eb0b6b1c 	bl	73f1d8 <_ZN6glitch5video14CVertexStreams8allocateEj>
  464564:	e28d60b0 	add	r6, sp, #176	; 0xb0
  464568:	ebfcb416 	bl	3915c8 <_Z14GetVideoDriverv>
  46456c:	e3a0e000 	mov	lr, #0	; 0x0
  464570:	e1a03007 	mov	r3, r7
  464574:	e1a0200e 	mov	r2, lr
  464578:	e284504c 	add	r5, r4, #76	; 0x4c
  46457c:	e590c000 	ldr	ip, [r0]
  464580:	e1a01000 	mov	r1, r0
  464584:	e58de000 	str	lr, [sp]
  464588:	e1a00006 	mov	r0, r6
  46458c:	e58de004 	str	lr, [sp, #4]
  464590:	e58d7008 	str	r7, [sp, #8]
  464594:	e1a0e00f 	mov	lr, pc
  464598:	e59cf058 	ldr	pc, [ip, #88]
  46459c:	e1a00005 	mov	r0, r5
  4645a0:	e1a01006 	mov	r1, r6
  4645a4:	e59f7a18 	ldr	r7, [pc, #2584]	; 464fc4 <_ZN5Trail19CreateMeshSceneNodeEv+0xa84>
  4645a8:	ebfe40da 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  4645ac:	e59d00b0 	ldr	r0, [sp, #176]
  4645b0:	e08f7007 	add	r7, pc, r7
  4645b4:	e3500000 	cmp	r0, #0	; 0x0
  4645b8:	0a000000 	beq	4645c0 <_ZN5Trail19CreateMeshSceneNodeEv+0x80>
  4645bc:	ebfc9406 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4645c0:	e59d80b4 	ldr	r8, [sp, #180]
  4645c4:	e3580000 	cmp	r8, #0	; 0x0
  4645c8:	0a000272 	beq	464f98 <_ZN5Trail19CreateMeshSceneNodeEv+0xa58>
  4645cc:	e594004c 	ldr	r0, [r4, #76]
  4645d0:	e3500000 	cmp	r0, #0	; 0x0
  4645d4:	e58d005c 	str	r0, [sp, #92]
  4645d8:	0a000002 	beq	4645e8 <_ZN5Trail19CreateMeshSceneNodeEv+0xa8>
  4645dc:	e2800004 	add	r0, r0, #4	; 0x4
  4645e0:	e3a01001 	mov	r1, #1	; 0x1
  4645e4:	ebfc8995 	bl	386c40 <__aeabi_uwrite8+0x610>
  4645e8:	e2886014 	add	r6, r8, #20	; 0x14
  4645ec:	e28d105c 	add	r1, sp, #92	; 0x5c
  4645f0:	e1a00006 	mov	r0, r6
  4645f4:	e3a02003 	mov	r2, #3	; 0x3
  4645f8:	e3a09000 	mov	r9, #0	; 0x0
  4645fc:	e1cd26b8 	strh	r2, [sp, #104]
  464600:	e3a03024 	mov	r3, #36	; 0x24
  464604:	e58d9060 	str	r9, [sp, #96]
  464608:	e1cd36ba 	strh	r3, [sp, #106]
  46460c:	e3a03006 	mov	r3, #6	; 0x6
  464610:	e58d3064 	str	r3, [sp, #100]
  464614:	ebfe40bf 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  464618:	e59d3060 	ldr	r3, [sp, #96]
  46461c:	e1a00008 	mov	r0, r8
  464620:	e1a01009 	mov	r1, r9
  464624:	e5863004 	str	r3, [r6, #4]
  464628:	e1dd26b4 	ldrh	r2, [sp, #100]
  46462c:	e1c620ba 	strh	r2, [r6, #10]
  464630:	e1dd36b8 	ldrh	r3, [sp, #104]
  464634:	e1c630bc 	strh	r3, [r6, #12]
  464638:	e1dd26ba 	ldrh	r2, [sp, #106]
  46463c:	e1c620be 	strh	r2, [r6, #14]
  464640:	eb0b6d9f 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  464644:	e59d005c 	ldr	r0, [sp, #92]
  464648:	e1500009 	cmp	r0, r9
  46464c:	0a000000 	beq	464654 <_ZN5Trail19CreateMeshSceneNodeEv+0x114>
  464650:	ebfc93e1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464654:	e59d80b4 	ldr	r8, [sp, #180]
  464658:	e3580000 	cmp	r8, #0	; 0x0
  46465c:	0a000243 	beq	464f70 <_ZN5Trail19CreateMeshSceneNodeEv+0xa30>
  464660:	e594004c 	ldr	r0, [r4, #76]
  464664:	e3500000 	cmp	r0, #0	; 0x0
  464668:	e58d004c 	str	r0, [sp, #76]
  46466c:	0a000002 	beq	46467c <_ZN5Trail19CreateMeshSceneNodeEv+0x13c>
  464670:	e2800004 	add	r0, r0, #4	; 0x4
  464674:	e3a01001 	mov	r1, #1	; 0x1
  464678:	ebfc8970 	bl	386c40 <__aeabi_uwrite8+0x610>
  46467c:	e2886024 	add	r6, r8, #36	; 0x24
  464680:	e28d104c 	add	r1, sp, #76	; 0x4c
  464684:	e1a00006 	mov	r0, r6
  464688:	e3a02024 	mov	r2, #36	; 0x24
  46468c:	e3a03002 	mov	r3, #2	; 0x2
  464690:	e1cd25ba 	strh	r2, [sp, #90]
  464694:	e1cd35b8 	strh	r3, [sp, #88]
  464698:	e3a0301c 	mov	r3, #28	; 0x1c
  46469c:	e58d3050 	str	r3, [sp, #80]
  4646a0:	e3a03006 	mov	r3, #6	; 0x6
  4646a4:	e58d3054 	str	r3, [sp, #84]
  4646a8:	ebfe409a 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  4646ac:	e59d3050 	ldr	r3, [sp, #80]
  4646b0:	e1a00008 	mov	r0, r8
  4646b4:	e3a01000 	mov	r1, #0	; 0x0
  4646b8:	e5863004 	str	r3, [r6, #4]
  4646bc:	e1dd35b4 	ldrh	r3, [sp, #84]
  4646c0:	e1c630ba 	strh	r3, [r6, #10]
  4646c4:	e1dd25b8 	ldrh	r2, [sp, #88]
  4646c8:	e1c620bc 	strh	r2, [r6, #12]
  4646cc:	e1dd35ba 	ldrh	r3, [sp, #90]
  4646d0:	e1c630be 	strh	r3, [r6, #14]
  4646d4:	eb0b6d7a 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  4646d8:	e59d004c 	ldr	r0, [sp, #76]
  4646dc:	e3500000 	cmp	r0, #0	; 0x0
  4646e0:	0a000000 	beq	4646e8 <_ZN5Trail19CreateMeshSceneNodeEv+0x1a8>
  4646e4:	ebfc93bc 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4646e8:	e59d80b4 	ldr	r8, [sp, #180]
  4646ec:	e3580000 	cmp	r8, #0	; 0x0
  4646f0:	0a00020a 	beq	464f20 <_ZN5Trail19CreateMeshSceneNodeEv+0x9e0>
  4646f4:	e594004c 	ldr	r0, [r4, #76]
  4646f8:	e3500000 	cmp	r0, #0	; 0x0
  4646fc:	e58d003c 	str	r0, [sp, #60]
  464700:	0a000002 	beq	464710 <_ZN5Trail19CreateMeshSceneNodeEv+0x1d0>
  464704:	e2800004 	add	r0, r0, #4	; 0x4
  464708:	e3a01001 	mov	r1, #1	; 0x1
  46470c:	ebfc894b 	bl	386c40 <__aeabi_uwrite8+0x610>
  464710:	e2886034 	add	r6, r8, #52	; 0x34
  464714:	e28d103c 	add	r1, sp, #60	; 0x3c
  464718:	e1a00006 	mov	r0, r6
  46471c:	e3a02004 	mov	r2, #4	; 0x4
  464720:	e3a03024 	mov	r3, #36	; 0x24
  464724:	e1cd24b8 	strh	r2, [sp, #72]
  464728:	e1cd34ba 	strh	r3, [sp, #74]
  46472c:	e3a03018 	mov	r3, #24	; 0x18
  464730:	e58d3040 	str	r3, [sp, #64]
  464734:	e3a03001 	mov	r3, #1	; 0x1
  464738:	e58d3044 	str	r3, [sp, #68]
  46473c:	ebfe4075 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  464740:	e59d3040 	ldr	r3, [sp, #64]
  464744:	e1a00008 	mov	r0, r8
  464748:	e3a01000 	mov	r1, #0	; 0x0
  46474c:	e5863004 	str	r3, [r6, #4]
  464750:	e1dd24b4 	ldrh	r2, [sp, #68]
  464754:	e1c620ba 	strh	r2, [r6, #10]
  464758:	e1dd34b8 	ldrh	r3, [sp, #72]
  46475c:	e1c630bc 	strh	r3, [r6, #12]
  464760:	e1dd24ba 	ldrh	r2, [sp, #74]
  464764:	e1c620be 	strh	r2, [r6, #14]
  464768:	eb0b6d55 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  46476c:	e59d003c 	ldr	r0, [sp, #60]
  464770:	e3500000 	cmp	r0, #0	; 0x0
  464774:	0a000000 	beq	46477c <_ZN5Trail19CreateMeshSceneNodeEv+0x23c>
  464778:	ebfc9397 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46477c:	e59d10b4 	ldr	r1, [sp, #180]
  464780:	e3510000 	cmp	r1, #0	; 0x0
  464784:	0a0001ef 	beq	464f48 <_ZN5Trail19CreateMeshSceneNodeEv+0xa08>
  464788:	e594001c 	ldr	r0, [r4, #28]
  46478c:	e3a03002 	mov	r3, #2	; 0x2
  464790:	e3a0206f 	mov	r2, #111	; 0x6f
  464794:	e5810008 	str	r0, [r1, #8]
  464798:	e594001c 	ldr	r0, [r4, #28]
  46479c:	e59f1824 	ldr	r1, [pc, #2084]	; 464fc8 <_ZN5Trail19CreateMeshSceneNodeEv+0xa88>
  4647a0:	e0800180 	add	r0, r0, r0, lsl #3
  4647a4:	e08f1001 	add	r1, pc, r1
  4647a8:	e1a00310 	lsl	r0, r0, r3
  4647ac:	ebfc9ebe 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4647b0:	e594c04c 	ldr	ip, [r4, #76]
  4647b4:	e35c0000 	cmp	ip, #0	; 0x0
  4647b8:	e1a06000 	mov	r6, r0
  4647bc:	0a00023b 	beq	4650b0 <_ZN5Trail19CreateMeshSceneNodeEv+0xb70>
  4647c0:	e594101c 	ldr	r1, [r4, #28]
  4647c4:	e1a0000c 	mov	r0, ip
  4647c8:	e1a02006 	mov	r2, r6
  4647cc:	e59cc000 	ldr	ip, [ip]
  4647d0:	e3a03001 	mov	r3, #1	; 0x1
  4647d4:	e28d608c 	add	r6, sp, #140	; 0x8c
  4647d8:	e0811181 	add	r1, r1, r1, lsl #3
  4647dc:	e1a01101 	lsl	r1, r1, #2
  4647e0:	e1a0e00f 	mov	lr, pc
  4647e4:	e59cf00c 	ldr	pc, [ip, #12]
  4647e8:	e1a01005 	mov	r1, r5
  4647ec:	e3a02004 	mov	r2, #4	; 0x4
  4647f0:	e1a00006 	mov	r0, r6
  4647f4:	ebffc038 	bl	4548dc <_ZN6glitch5video15SMapBufferWriteC1ERKN5boost13intrusive_ptrINS0_7IBufferEEENS0_19E_BUFFER_MAP_ACCESSE>
  4647f8:	e594301c 	ldr	r3, [r4, #28]
  4647fc:	e3a01000 	mov	r1, #0	; 0x0
  464800:	e59d0090 	ldr	r0, [sp, #144]
  464804:	e0833183 	add	r3, r3, r3, lsl #3
  464808:	e1a02103 	lsl	r2, r3, #2
  46480c:	ebfc30d7 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  464810:	e1a00006 	mov	r0, r6
  464814:	ebffc162 	bl	454da4 <_ZN6glitch5video15SMapBufferWriteD1Ev>
  464818:	e594004c 	ldr	r0, [r4, #76]
  46481c:	e3500000 	cmp	r0, #0	; 0x0
  464820:	0a00022c 	beq	4650d8 <_ZN5Trail19CreateMeshSceneNodeEv+0xb98>
  464824:	eb00e85d 	bl	49e9a0 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0xf00>
  464828:	e3a05000 	mov	r5, #0	; 0x0
  46482c:	e3a030ff 	mov	r3, #255	; 0xff
  464830:	e3a02006 	mov	r2, #6	; 0x6
  464834:	e58d5014 	str	r5, [sp, #20]
  464838:	e58d5018 	str	r5, [sp, #24]
  46483c:	e1cd32b8 	strh	r3, [sp, #40]
  464840:	e58d501c 	str	r5, [sp, #28]
  464844:	e1cd22ba 	strh	r2, [sp, #42]
  464848:	e58d5020 	str	r5, [sp, #32]
  46484c:	e58d5024 	str	r5, [sp, #36]
  464850:	ebfcb35c 	bl	3915c8 <_Z14GetVideoDriverv>
  464854:	e3a0e001 	mov	lr, #1	; 0x1
  464858:	e1a0200e 	mov	r2, lr
  46485c:	e1a0300e 	mov	r3, lr
  464860:	e590c000 	ldr	ip, [r0]
  464864:	e1a01000 	mov	r1, r0
  464868:	e58d5004 	str	r5, [sp, #4]
  46486c:	e1a00006 	mov	r0, r6
  464870:	e58d5000 	str	r5, [sp]
  464874:	e58de008 	str	lr, [sp, #8]
  464878:	e1a0e00f 	mov	lr, pc
  46487c:	e59cf058 	ldr	pc, [ip, #88]
  464880:	e5945020 	ldr	r5, [r4, #32]
  464884:	e59f1740 	ldr	r1, [pc, #1856]	; 464fcc <_ZN5Trail19CreateMeshSceneNodeEv+0xa8c>
  464888:	e3a02081 	mov	r2, #129	; 0x81
  46488c:	e3a03002 	mov	r3, #2	; 0x2
  464890:	e1a05085 	lsl	r5, r5, #1
  464894:	e08f1001 	add	r1, pc, r1
  464898:	e1a00005 	mov	r0, r5
  46489c:	ebfc9e82 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4648a0:	e59dc08c 	ldr	ip, [sp, #140]
  4648a4:	e35c0000 	cmp	ip, #0	; 0x0
  4648a8:	e1a08000 	mov	r8, r0
  4648ac:	0a000213 	beq	465100 <_ZN5Trail19CreateMeshSceneNodeEv+0xbc0>
  4648b0:	e1a0000c 	mov	r0, ip
  4648b4:	e1a01005 	mov	r1, r5
  4648b8:	e3a03001 	mov	r3, #1	; 0x1
  4648bc:	e1a02008 	mov	r2, r8
  4648c0:	e59cc000 	ldr	ip, [ip]
  4648c4:	e28d5084 	add	r5, sp, #132	; 0x84
  4648c8:	e1a0e00f 	mov	lr, pc
  4648cc:	e59cf00c 	ldr	pc, [ip, #12]
  4648d0:	e3a02004 	mov	r2, #4	; 0x4
  4648d4:	e1a00005 	mov	r0, r5
  4648d8:	e1a01006 	mov	r1, r6
  4648dc:	ebffbffe 	bl	4548dc <_ZN6glitch5video15SMapBufferWriteC1ERKN5boost13intrusive_ptrINS0_7IBufferEEENS0_19E_BUFFER_MAP_ACCESSE>
  4648e0:	e5942010 	ldr	r2, [r4, #16]
  4648e4:	e59d3088 	ldr	r3, [sp, #136]
  4648e8:	e3520001 	cmp	r2, #1	; 0x1
  4648ec:	9a000012 	bls	46493c <_ZN5Trail19CreateMeshSceneNodeEv+0x3fc>
  4648f0:	e3a02000 	mov	r2, #0	; 0x0
  4648f4:	e3a00001 	mov	r0, #1	; 0x1
  4648f8:	e2821002 	add	r1, r2, #2	; 0x2
  4648fc:	e282c001 	add	ip, r2, #1	; 0x1
  464900:	e1c320b0 	strh	r2, [r3]
  464904:	e2822003 	add	r2, r2, #3	; 0x3
  464908:	e6ff1071 	uxth	r1, r1
  46490c:	e1c320b6 	strh	r2, [r3, #6]
  464910:	e1c310b4 	strh	r1, [r3, #4]
  464914:	e6ff207c 	uxth	r2, ip
  464918:	e1c310b8 	strh	r1, [r3, #8]
  46491c:	e2800001 	add	r0, r0, #1	; 0x1
  464920:	e1c320ba 	strh	r2, [r3, #10]
  464924:	e1c320b2 	strh	r2, [r3, #2]
  464928:	e1a02001 	mov	r2, r1
  46492c:	e5941010 	ldr	r1, [r4, #16]
  464930:	e283300c 	add	r3, r3, #12	; 0xc
  464934:	e1510000 	cmp	r1, r0
  464938:	8affffee 	bhi	4648f8 <_ZN5Trail19CreateMeshSceneNodeEv+0x3b8>
  46493c:	e28d10b8 	add	r1, sp, #184	; 0xb8
  464940:	e1a00005 	mov	r0, r5
  464944:	e3a03000 	mov	r3, #0	; 0x0
  464948:	e521300c 	str	r3, [r1, #-12]!
  46494c:	eb00ecee 	bl	49fd0c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x226c>
  464950:	e59d00ac 	ldr	r0, [sp, #172]
  464954:	e3500000 	cmp	r0, #0	; 0x0
  464958:	0a000000 	beq	464960 <_ZN5Trail19CreateMeshSceneNodeEv+0x420>
  46495c:	ebfc931e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464960:	e59d008c 	ldr	r0, [sp, #140]
  464964:	e3500000 	cmp	r0, #0	; 0x0
  464968:	0a0001ee 	beq	465128 <_ZN5Trail19CreateMeshSceneNodeEv+0xbe8>
  46496c:	eb00e80b 	bl	49e9a0 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0xf00>
  464970:	e1a01006 	mov	r1, r6
  464974:	e28d0014 	add	r0, sp, #20	; 0x14
  464978:	e3a03006 	mov	r3, #6	; 0x6
  46497c:	e1cd32ba 	strh	r3, [sp, #42]
  464980:	ebfe3fe4 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  464984:	e594201c 	ldr	r2, [r4, #28]
  464988:	e1a00005 	mov	r0, r5
  46498c:	e3a03001 	mov	r3, #1	; 0x1
  464990:	e1cd32b8 	strh	r3, [sp, #40]
  464994:	e3a03000 	mov	r3, #0	; 0x0
  464998:	e58d3020 	str	r3, [sp, #32]
  46499c:	e58d2024 	str	r2, [sp, #36]
  4649a0:	e58d301c 	str	r3, [sp, #28]
  4649a4:	ebffc0fe 	bl	454da4 <_ZN6glitch5video15SMapBufferWriteD1Ev>
  4649a8:	e59d008c 	ldr	r0, [sp, #140]
  4649ac:	e3500000 	cmp	r0, #0	; 0x0
  4649b0:	0a000000 	beq	4649b8 <_ZN5Trail19CreateMeshSceneNodeEv+0x478>
  4649b4:	ebfc9308 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4649b8:	ebfcb302 	bl	3915c8 <_Z14GetVideoDriverv>
  4649bc:	e3a02007 	mov	r2, #7	; 0x7
  4649c0:	e3a03000 	mov	r3, #0	; 0x0
  4649c4:	e59010c4 	ldr	r1, [r0, #196]
  4649c8:	e28d00a8 	add	r0, sp, #168	; 0xa8
  4649cc:	eb0bbd3b 	bl	753ec0 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  4649d0:	e59d50a8 	ldr	r5, [sp, #168]
  4649d4:	e3550000 	cmp	r5, #0	; 0x0
  4649d8:	0a000002 	beq	4649e8 <_ZN5Trail19CreateMeshSceneNodeEv+0x4a8>
  4649dc:	e1a00005 	mov	r0, r5
  4649e0:	e3a01001 	mov	r1, #1	; 0x1
  4649e4:	ebfc8895 	bl	386c40 <__aeabi_uwrite8+0x610>
  4649e8:	e5940048 	ldr	r0, [r4, #72]
  4649ec:	e5845048 	str	r5, [r4, #72]
  4649f0:	e3500000 	cmp	r0, #0	; 0x0
  4649f4:	0a000000 	beq	4649fc <_ZN5Trail19CreateMeshSceneNodeEv+0x4bc>
  4649f8:	ebfee8c9 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  4649fc:	e59d00a8 	ldr	r0, [sp, #168]
  464a00:	e3500000 	cmp	r0, #0	; 0x0
  464a04:	0a000000 	beq	464a0c <_ZN5Trail19CreateMeshSceneNodeEv+0x4cc>
  464a08:	ebfee8c5 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  464a0c:	e59f15bc 	ldr	r1, [pc, #1468]	; 464fd0 <_ZN5Trail19CreateMeshSceneNodeEv+0xa90>
  464a10:	e3a0209b 	mov	r2, #155	; 0x9b
  464a14:	e3a03001 	mov	r3, #1	; 0x1
  464a18:	e3a0002c 	mov	r0, #44	; 0x2c
  464a1c:	e08f1001 	add	r1, pc, r1
  464a20:	ebfc9e21 	bl	38c2ac <_Z11CustomAllocjPKcii>
  464a24:	e59f35a8 	ldr	r3, [pc, #1448]	; 464fd4 <_ZN5Trail19CreateMeshSceneNodeEv+0xa94>
  464a28:	e3a02000 	mov	r2, #0	; 0x0
  464a2c:	e7973003 	ldr	r3, [r7, r3]
  464a30:	e2833008 	add	r3, r3, #8	; 0x8
  464a34:	e5802004 	str	r2, [r0, #4]
  464a38:	e1a05000 	mov	r5, r0
  464a3c:	e5803000 	str	r3, [r0]
  464a40:	e59d00b4 	ldr	r0, [sp, #180]
  464a44:	e1500002 	cmp	r0, r2
  464a48:	e5850008 	str	r0, [r5, #8]
  464a4c:	0a000001 	beq	464a58 <_ZN5Trail19CreateMeshSceneNodeEv+0x518>
  464a50:	e3a01001 	mov	r1, #1	; 0x1
  464a54:	ebfc8879 	bl	386c40 <__aeabi_uwrite8+0x610>
  464a58:	e59d0014 	ldr	r0, [sp, #20]
  464a5c:	e3500000 	cmp	r0, #0	; 0x0
  464a60:	e585000c 	str	r0, [r5, #12]
  464a64:	0a000002 	beq	464a74 <_ZN5Trail19CreateMeshSceneNodeEv+0x534>
  464a68:	e2800004 	add	r0, r0, #4	; 0x4
  464a6c:	e3a01001 	mov	r1, #1	; 0x1
  464a70:	ebfc8872 	bl	386c40 <__aeabi_uwrite8+0x610>
  464a74:	e59d2018 	ldr	r2, [sp, #24]
  464a78:	e3a03001 	mov	r3, #1	; 0x1
  464a7c:	e1a01003 	mov	r1, r3
  464a80:	e2850004 	add	r0, r5, #4	; 0x4
  464a84:	e5852010 	str	r2, [r5, #16]
  464a88:	e59d201c 	ldr	r2, [sp, #28]
  464a8c:	e5852014 	str	r2, [r5, #20]
  464a90:	e59d2020 	ldr	r2, [sp, #32]
  464a94:	e5852018 	str	r2, [r5, #24]
  464a98:	e59d2024 	ldr	r2, [sp, #36]
  464a9c:	e585201c 	str	r2, [r5, #28]
  464aa0:	e1dd22b8 	ldrh	r2, [sp, #40]
  464aa4:	e1c522b0 	strh	r2, [r5, #32]
  464aa8:	e1dd22ba 	ldrh	r2, [sp, #42]
  464aac:	e5c53029 	strb	r3, [r5, #41]
  464ab0:	e1c522b2 	strh	r2, [r5, #34]
  464ab4:	e3a02000 	mov	r2, #0	; 0x0
  464ab8:	e5852024 	str	r2, [r5, #36]
  464abc:	ebfc885f 	bl	386c40 <__aeabi_uwrite8+0x610>
  464ac0:	e5940050 	ldr	r0, [r4, #80]
  464ac4:	e5845050 	str	r5, [r4, #80]
  464ac8:	e3500000 	cmp	r0, #0	; 0x0
  464acc:	0a000000 	beq	464ad4 <_ZN5Trail19CreateMeshSceneNodeEv+0x594>
  464ad0:	ebfc92c1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464ad4:	ebfcb2bb 	bl	3915c8 <_Z14GetVideoDriverv>
  464ad8:	e59f24f8 	ldr	r2, [pc, #1272]	; 464fd8 <_ZN5Trail19CreateMeshSceneNodeEv+0xa98>
  464adc:	e28d80a4 	add	r8, sp, #164	; 0xa4
  464ae0:	e3a03000 	mov	r3, #0	; 0x0
  464ae4:	e08f2002 	add	r2, pc, r2
  464ae8:	e59010c8 	ldr	r1, [r0, #200]
  464aec:	e1a00008 	mov	r0, r8
  464af0:	eb0bcdf3 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  464af4:	eb004f8e 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  464af8:	e59030d0 	ldr	r3, [r0, #208]
  464afc:	e3530003 	cmp	r3, #3	; 0x3
  464b00:	0a0000dc 	beq	464e78 <_ZN5Trail19CreateMeshSceneNodeEv+0x938>
  464b04:	e5945048 	ldr	r5, [r4, #72]
  464b08:	e3550000 	cmp	r5, #0	; 0x0
  464b0c:	0a0000ed 	beq	464ec8 <_ZN5Trail19CreateMeshSceneNodeEv+0x988>
  464b10:	e5950004 	ldr	r0, [r5, #4]
  464b14:	e3500000 	cmp	r0, #0	; 0x0
  464b18:	0a0000f6 	beq	464ef8 <_ZN5Trail19CreateMeshSceneNodeEv+0x9b8>
  464b1c:	e3a02000 	mov	r2, #0	; 0x0
  464b20:	e3a01002 	mov	r1, #2	; 0x2
  464b24:	e1a03002 	mov	r3, r2
  464b28:	eb0ba59c 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  464b2c:	e30f3fff 	movw	r3, #65535	; 0xffff
  464b30:	e1500003 	cmp	r0, r3
  464b34:	e1a05000 	mov	r5, r0
  464b38:	0a000006 	beq	464b58 <_ZN5Trail19CreateMeshSceneNodeEv+0x618>
  464b3c:	e5940048 	ldr	r0, [r4, #72]
  464b40:	e3500000 	cmp	r0, #0	; 0x0
  464b44:	0a00009a 	beq	464db4 <_ZN5Trail19CreateMeshSceneNodeEv+0x874>
  464b48:	e1a01005 	mov	r1, r5
  464b4c:	e3a02000 	mov	r2, #0	; 0x0
  464b50:	e1a03008 	mov	r3, r8
  464b54:	eb0c7842 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  464b58:	e59f147c 	ldr	r1, [pc, #1148]	; 464fdc <_ZN5Trail19CreateMeshSceneNodeEv+0xa9c>
  464b5c:	e3a020ae 	mov	r2, #174	; 0xae
  464b60:	e3a03001 	mov	r3, #1	; 0x1
  464b64:	e3a0002c 	mov	r0, #44	; 0x2c
  464b68:	e08f1001 	add	r1, pc, r1
  464b6c:	ebfc9dce 	bl	38c2ac <_Z11CustomAllocjPKcii>
  464b70:	e1a05000 	mov	r5, r0
  464b74:	eb0959a7 	bl	6bb218 <_ZN6glitch5scene5CMeshC1Ev>
  464b78:	e3550000 	cmp	r5, #0	; 0x0
  464b7c:	0a0000b4 	beq	464e54 <_ZN5Trail19CreateMeshSceneNodeEv+0x914>
  464b80:	e2850004 	add	r0, r5, #4	; 0x4
  464b84:	e3a01001 	mov	r1, #1	; 0x1
  464b88:	ebfc882c 	bl	386c40 <__aeabi_uwrite8+0x610>
  464b8c:	e28d30b8 	add	r3, sp, #184	; 0xb8
  464b90:	e3a02000 	mov	r2, #0	; 0x0
  464b94:	e1a00005 	mov	r0, r5
  464b98:	e2841050 	add	r1, r4, #80	; 0x50
  464b9c:	e523201c 	str	r2, [r3, #-28]!
  464ba0:	e2842048 	add	r2, r4, #72	; 0x48
  464ba4:	eb095c11 	bl	6bbbf0 <_ZN6glitch5scene5CMesh13addMeshBufferERKN5boost13intrusive_ptrINS0_11CMeshBufferEEERKNS3_INS_5video9CMaterialEEERKNS3_INS8_27CMaterialVertexAttributeMapEEE>
  464ba8:	e59d609c 	ldr	r6, [sp, #156]
  464bac:	e3560000 	cmp	r6, #0	; 0x0
  464bb0:	0a000004 	beq	464bc8 <_ZN5Trail19CreateMeshSceneNodeEv+0x688>
  464bb4:	e1a00006 	mov	r0, r6
  464bb8:	e3a01001 	mov	r1, #1	; 0x1
  464bbc:	ebfc882d 	bl	386c78 <__aeabi_uwrite8+0x648>
  464bc0:	e3500000 	cmp	r0, #0	; 0x0
  464bc4:	0a000075 	beq	464da0 <_ZN5Trail19CreateMeshSceneNodeEv+0x860>
  464bc8:	e3550000 	cmp	r5, #0	; 0x0
  464bcc:	e58d5098 	str	r5, [sp, #152]
  464bd0:	0a000002 	beq	464be0 <_ZN5Trail19CreateMeshSceneNodeEv+0x6a0>
  464bd4:	e2850004 	add	r0, r5, #4	; 0x4
  464bd8:	e3a01001 	mov	r1, #1	; 0x1
  464bdc:	ebfc8817 	bl	386c40 <__aeabi_uwrite8+0x610>
  464be0:	eeb77a00 	fconsts	s14, #112
  464be4:	e59f13f4 	ldr	r1, [pc, #1012]	; 464fe0 <_ZN5Trail19CreateMeshSceneNodeEv+0xaa0>
  464be8:	e3a020b0 	mov	r2, #176	; 0xb0
  464bec:	e3a03001 	mov	r3, #1	; 0x1
  464bf0:	e08f1001 	add	r1, pc, r1
  464bf4:	e3a00f47 	mov	r0, #284	; 0x11c
  464bf8:	eddf7af0 	flds	s15, [pc, #960]
  464bfc:	edcd7a0d 	fsts	s15, [sp, #52]
  464c00:	edcd7a1e 	fsts	s15, [sp, #120]
  464c04:	edcd7a1f 	fsts	s15, [sp, #124]
  464c08:	edcd7a20 	fsts	s15, [sp, #128]
  464c0c:	edcd7a0b 	fsts	s15, [sp, #44]
  464c10:	edcd7a0c 	fsts	s15, [sp, #48]
  464c14:	ed8d7a1d 	fsts	s14, [sp, #116]
  464c18:	ed8d7a0e 	fsts	s14, [sp, #56]
  464c1c:	ed8d7a1b 	fsts	s14, [sp, #108]
  464c20:	ed8d7a1c 	fsts	s14, [sp, #112]
  464c24:	ebfc9da0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  464c28:	e28d1098 	add	r1, sp, #152	; 0x98
  464c2c:	e3a02000 	mov	r2, #0	; 0x0
  464c30:	e28d3078 	add	r3, sp, #120	; 0x78
  464c34:	e28dc02c 	add	ip, sp, #44	; 0x2c
  464c38:	e58dc000 	str	ip, [sp]
  464c3c:	e28dc06c 	add	ip, sp, #108	; 0x6c
  464c40:	e58dc004 	str	ip, [sp, #4]
  464c44:	e1a06000 	mov	r6, r0
  464c48:	eb087d0b 	bl	68407c <_ZN6glitch5scene14CMeshSceneNodeC1ERKN5boost13intrusive_ptrINS0_5IMeshEEEiRKNS_4core8vector3dIfEERKNS8_10quaternionESC_>
  464c4c:	e3560000 	cmp	r6, #0	; 0x0
  464c50:	0a000005 	beq	464c6c <_ZN5Trail19CreateMeshSceneNodeEv+0x72c>
  464c54:	e5963000 	ldr	r3, [r6]
  464c58:	e3a01001 	mov	r1, #1	; 0x1
  464c5c:	e513000c 	ldr	r0, [r3, #-12]
  464c60:	e2800004 	add	r0, r0, #4	; 0x4
  464c64:	e0860000 	add	r0, r6, r0
  464c68:	ebfc87f4 	bl	386c40 <__aeabi_uwrite8+0x610>
  464c6c:	e5943054 	ldr	r3, [r4, #84]
  464c70:	e5846054 	str	r6, [r4, #84]
  464c74:	e3530000 	cmp	r3, #0	; 0x0
  464c78:	0a000003 	beq	464c8c <_ZN5Trail19CreateMeshSceneNodeEv+0x74c>
  464c7c:	e5932000 	ldr	r2, [r3]
  464c80:	e512000c 	ldr	r0, [r2, #-12]
  464c84:	e0830000 	add	r0, r3, r0
  464c88:	ebfc9253 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464c8c:	e59d0098 	ldr	r0, [sp, #152]
  464c90:	e3500000 	cmp	r0, #0	; 0x0
  464c94:	0a000000 	beq	464c9c <_ZN5Trail19CreateMeshSceneNodeEv+0x75c>
  464c98:	ebfc924f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464c9c:	e5943054 	ldr	r3, [r4, #84]
  464ca0:	e3530000 	cmp	r3, #0	; 0x0
  464ca4:	0a00002f 	beq	464d68 <_ZN5Trail19CreateMeshSceneNodeEv+0x828>
  464ca8:	e59f3334 	ldr	r3, [pc, #820]	; 464fe4 <_ZN5Trail19CreateMeshSceneNodeEv+0xaa4>
  464cac:	e7970003 	ldr	r0, [r7, r3]
  464cb0:	ebfe2550 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  464cb4:	e5943054 	ldr	r3, [r4, #84]
  464cb8:	e3530000 	cmp	r3, #0	; 0x0
  464cbc:	e5902000 	ldr	r2, [r0]
  464cc0:	e1a06000 	mov	r6, r0
  464cc4:	e5927070 	ldr	r7, [r2, #112]
  464cc8:	e58d3094 	str	r3, [sp, #148]
  464ccc:	0a000005 	beq	464ce8 <_ZN5Trail19CreateMeshSceneNodeEv+0x7a8>
  464cd0:	e5932000 	ldr	r2, [r3]
  464cd4:	e3a01001 	mov	r1, #1	; 0x1
  464cd8:	e512000c 	ldr	r0, [r2, #-12]
  464cdc:	e2800004 	add	r0, r0, #4	; 0x4
  464ce0:	e0830000 	add	r0, r3, r0
  464ce4:	ebfc87d5 	bl	386c40 <__aeabi_uwrite8+0x610>
  464ce8:	e1a00006 	mov	r0, r6
  464cec:	e28d1094 	add	r1, sp, #148	; 0x94
  464cf0:	e12fff37 	blx	r7
  464cf4:	e59d3094 	ldr	r3, [sp, #148]
  464cf8:	e3530000 	cmp	r3, #0	; 0x0
  464cfc:	0a000003 	beq	464d10 <_ZN5Trail19CreateMeshSceneNodeEv+0x7d0>
  464d00:	e5932000 	ldr	r2, [r3]
  464d04:	e512000c 	ldr	r0, [r2, #-12]
  464d08:	e0830000 	add	r0, r3, r0
  464d0c:	ebfc9232 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464d10:	e5943054 	ldr	r3, [r4, #84]
  464d14:	e3530000 	cmp	r3, #0	; 0x0
  464d18:	0a00002f 	beq	464ddc <_ZN5Trail19CreateMeshSceneNodeEv+0x89c>
  464d1c:	e59f12c4 	ldr	r1, [pc, #708]	; 464fe8 <_ZN5Trail19CreateMeshSceneNodeEv+0xaa8>
  464d20:	e1a00003 	mov	r0, r3
  464d24:	e5933000 	ldr	r3, [r3]
  464d28:	e08f1001 	add	r1, pc, r1
  464d2c:	e1a0e00f 	mov	lr, pc
  464d30:	e593f03c 	ldr	pc, [r3, #60]
  464d34:	e5940054 	ldr	r0, [r4, #84]
  464d38:	e3500000 	cmp	r0, #0	; 0x0
  464d3c:	0a000030 	beq	464e04 <_ZN5Trail19CreateMeshSceneNodeEv+0x8c4>
  464d40:	e3a01000 	mov	r1, #0	; 0x0
  464d44:	eb08ceec 	bl	6988fc <_ZN6glitch5scene10ISceneNode19setAutomaticCullingENS0_14E_CULLING_TYPEE>
  464d48:	e5943054 	ldr	r3, [r4, #84]
  464d4c:	e3530000 	cmp	r3, #0	; 0x0
  464d50:	0a000035 	beq	464e2c <_ZN5Trail19CreateMeshSceneNodeEv+0x8ec>
  464d54:	e1a00003 	mov	r0, r3
  464d58:	e3a01000 	mov	r1, #0	; 0x0
  464d5c:	e5933000 	ldr	r3, [r3]
  464d60:	e1a0e00f 	mov	lr, pc
  464d64:	e593f054 	ldr	pc, [r3, #84]
  464d68:	e3550000 	cmp	r5, #0	; 0x0
  464d6c:	0a000001 	beq	464d78 <_ZN5Trail19CreateMeshSceneNodeEv+0x838>
  464d70:	e1a00005 	mov	r0, r5
  464d74:	ebfc9218 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464d78:	e1a00008 	mov	r0, r8
  464d7c:	ebfe3f0a 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  464d80:	e59d0014 	ldr	r0, [sp, #20]
  464d84:	e3500000 	cmp	r0, #0	; 0x0
  464d88:	0a000000 	beq	464d90 <_ZN5Trail19CreateMeshSceneNodeEv+0x850>
  464d8c:	ebfc9212 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464d90:	e1a0000a 	mov	r0, sl
  464d94:	ebfe3f4a 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  464d98:	e28dd0b8 	add	sp, sp, #184	; 0xb8
  464d9c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  464da0:	e1a00006 	mov	r0, r6
  464da4:	eb0bc14a 	bl	7552d4 <_ZN6glitch5video27CMaterialVertexAttributeMapD1Ev>
  464da8:	e1a00006 	mov	r0, r6
  464dac:	ebfc9e2c 	bl	38c664 <_ZdlPv>
  464db0:	eaffff84 	b	464bc8 <_ZN5Trail19CreateMeshSceneNodeEv+0x688>
  464db4:	e59f0230 	ldr	r0, [pc, #560]	; 464fec <_ZN5Trail19CreateMeshSceneNodeEv+0xaac>
  464db8:	e3a010a6 	mov	r1, #166	; 0xa6
  464dbc:	e59f222c 	ldr	r2, [pc, #556]	; 464ff0 <_ZN5Trail19CreateMeshSceneNodeEv+0xab0>
  464dc0:	e59f322c 	ldr	r3, [pc, #556]	; 464ff4 <_ZN5Trail19CreateMeshSceneNodeEv+0xab4>
  464dc4:	e08f0000 	add	r0, pc, r0
  464dc8:	e08f2002 	add	r2, pc, r2
  464dcc:	e08f3003 	add	r3, pc, r3
  464dd0:	ebfc316a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  464dd4:	e5940048 	ldr	r0, [r4, #72]
  464dd8:	eaffff5a 	b	464b48 <_ZN5Trail19CreateMeshSceneNodeEv+0x608>
  464ddc:	e59f0214 	ldr	r0, [pc, #532]	; 464ff8 <_ZN5Trail19CreateMeshSceneNodeEv+0xab8>
  464de0:	e3a010a6 	mov	r1, #166	; 0xa6
  464de4:	e59f2210 	ldr	r2, [pc, #528]	; 464ffc <_ZN5Trail19CreateMeshSceneNodeEv+0xabc>
  464de8:	e59f3210 	ldr	r3, [pc, #528]	; 465000 <_ZN5Trail19CreateMeshSceneNodeEv+0xac0>
  464dec:	e08f0000 	add	r0, pc, r0
  464df0:	e08f2002 	add	r2, pc, r2
  464df4:	e08f3003 	add	r3, pc, r3
  464df8:	ebfc3160 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  464dfc:	e5943054 	ldr	r3, [r4, #84]
  464e00:	eaffffc5 	b	464d1c <_ZN5Trail19CreateMeshSceneNodeEv+0x7dc>
  464e04:	e59f01f8 	ldr	r0, [pc, #504]	; 465004 <_ZN5Trail19CreateMeshSceneNodeEv+0xac4>
  464e08:	e3a010a6 	mov	r1, #166	; 0xa6
  464e0c:	e59f21f4 	ldr	r2, [pc, #500]	; 465008 <_ZN5Trail19CreateMeshSceneNodeEv+0xac8>
  464e10:	e59f31f4 	ldr	r3, [pc, #500]	; 46500c <_ZN5Trail19CreateMeshSceneNodeEv+0xacc>
  464e14:	e08f0000 	add	r0, pc, r0
  464e18:	e08f2002 	add	r2, pc, r2
  464e1c:	e08f3003 	add	r3, pc, r3
  464e20:	ebfc3156 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  464e24:	e5940054 	ldr	r0, [r4, #84]
  464e28:	eaffffc4 	b	464d40 <_ZN5Trail19CreateMeshSceneNodeEv+0x800>
  464e2c:	e59f01dc 	ldr	r0, [pc, #476]	; 465010 <_ZN5Trail19CreateMeshSceneNodeEv+0xad0>
  464e30:	e3a010a6 	mov	r1, #166	; 0xa6
  464e34:	e59f21d8 	ldr	r2, [pc, #472]	; 465014 <_ZN5Trail19CreateMeshSceneNodeEv+0xad4>
  464e38:	e59f31d8 	ldr	r3, [pc, #472]	; 465018 <_ZN5Trail19CreateMeshSceneNodeEv+0xad8>
  464e3c:	e08f0000 	add	r0, pc, r0
  464e40:	e08f2002 	add	r2, pc, r2
  464e44:	e08f3003 	add	r3, pc, r3
  464e48:	ebfc314c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  464e4c:	e5943054 	ldr	r3, [r4, #84]
  464e50:	eaffffbf 	b	464d54 <_ZN5Trail19CreateMeshSceneNodeEv+0x814>
  464e54:	e59f01c0 	ldr	r0, [pc, #448]	; 46501c <_ZN5Trail19CreateMeshSceneNodeEv+0xadc>
  464e58:	e3a010a6 	mov	r1, #166	; 0xa6
  464e5c:	e59f21bc 	ldr	r2, [pc, #444]	; 465020 <_ZN5Trail19CreateMeshSceneNodeEv+0xae0>
  464e60:	e59f31bc 	ldr	r3, [pc, #444]	; 465024 <_ZN5Trail19CreateMeshSceneNodeEv+0xae4>
  464e64:	e08f0000 	add	r0, pc, r0
  464e68:	e08f2002 	add	r2, pc, r2
  464e6c:	e08f3003 	add	r3, pc, r3
  464e70:	ebfc3142 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  464e74:	eaffff44 	b	464b8c <_ZN5Trail19CreateMeshSceneNodeEv+0x64c>
  464e78:	e59d60a4 	ldr	r6, [sp, #164]
  464e7c:	e3560000 	cmp	r6, #0	; 0x0
  464e80:	0a0000b2 	beq	465150 <_ZN5Trail19CreateMeshSceneNodeEv+0xc10>
  464e84:	ebfcb1cf 	bl	3915c8 <_Z14GetVideoDriverv>
  464e88:	e59f2198 	ldr	r2, [pc, #408]	; 465028 <_ZN5Trail19CreateMeshSceneNodeEv+0xae8>
  464e8c:	e28d50a0 	add	r5, sp, #160	; 0xa0
  464e90:	e3a03000 	mov	r3, #0	; 0x0
  464e94:	e08f2002 	add	r2, pc, r2
  464e98:	e59010c8 	ldr	r1, [r0, #200]
  464e9c:	e1a00005 	mov	r0, r5
  464ea0:	eb0bcd07 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  464ea4:	e1a01005 	mov	r1, r5
  464ea8:	e3a02000 	mov	r2, #0	; 0x0
  464eac:	e1a00006 	mov	r0, r6
  464eb0:	eb0be5dc 	bl	75e628 <_ZN6glitch5video8ITexture15setAlphaTextureERKN5boost13intrusive_ptrIS1_EEi>
  464eb4:	e1a00005 	mov	r0, r5
  464eb8:	ebfe3ebb 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  464ebc:	e5945048 	ldr	r5, [r4, #72]
  464ec0:	e3550000 	cmp	r5, #0	; 0x0
  464ec4:	1affff11 	bne	464b10 <_ZN5Trail19CreateMeshSceneNodeEv+0x5d0>
  464ec8:	e59f015c 	ldr	r0, [pc, #348]	; 46502c <_ZN5Trail19CreateMeshSceneNodeEv+0xaec>
  464ecc:	e3a010a6 	mov	r1, #166	; 0xa6
  464ed0:	e59f2158 	ldr	r2, [pc, #344]	; 465030 <_ZN5Trail19CreateMeshSceneNodeEv+0xaf0>
  464ed4:	e59f3158 	ldr	r3, [pc, #344]	; 465034 <_ZN5Trail19CreateMeshSceneNodeEv+0xaf4>
  464ed8:	e08f0000 	add	r0, pc, r0
  464edc:	e08f2002 	add	r2, pc, r2
  464ee0:	e08f3003 	add	r3, pc, r3
  464ee4:	ebfc3125 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  464ee8:	e5945048 	ldr	r5, [r4, #72]
  464eec:	e5950004 	ldr	r0, [r5, #4]
  464ef0:	e3500000 	cmp	r0, #0	; 0x0
  464ef4:	1affff08 	bne	464b1c <_ZN5Trail19CreateMeshSceneNodeEv+0x5dc>
  464ef8:	e59f0138 	ldr	r0, [pc, #312]	; 465038 <_ZN5Trail19CreateMeshSceneNodeEv+0xaf8>
  464efc:	e3a010a6 	mov	r1, #166	; 0xa6
  464f00:	e59f2134 	ldr	r2, [pc, #308]	; 46503c <_ZN5Trail19CreateMeshSceneNodeEv+0xafc>
  464f04:	e59f3134 	ldr	r3, [pc, #308]	; 465040 <_ZN5Trail19CreateMeshSceneNodeEv+0xb00>
  464f08:	e08f0000 	add	r0, pc, r0
  464f0c:	e08f2002 	add	r2, pc, r2
  464f10:	e08f3003 	add	r3, pc, r3
  464f14:	ebfc3119 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  464f18:	e5950004 	ldr	r0, [r5, #4]
  464f1c:	eafffefe 	b	464b1c <_ZN5Trail19CreateMeshSceneNodeEv+0x5dc>
  464f20:	e59f011c 	ldr	r0, [pc, #284]	; 465044 <_ZN5Trail19CreateMeshSceneNodeEv+0xb04>
  464f24:	e3a010a6 	mov	r1, #166	; 0xa6
  464f28:	e59f2118 	ldr	r2, [pc, #280]	; 465048 <_ZN5Trail19CreateMeshSceneNodeEv+0xb08>
  464f2c:	e59f3118 	ldr	r3, [pc, #280]	; 46504c <_ZN5Trail19CreateMeshSceneNodeEv+0xb0c>
  464f30:	e08f0000 	add	r0, pc, r0
  464f34:	e08f2002 	add	r2, pc, r2
  464f38:	e08f3003 	add	r3, pc, r3
  464f3c:	ebfc310f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  464f40:	e59d80b4 	ldr	r8, [sp, #180]
  464f44:	eafffdea 	b	4646f4 <_ZN5Trail19CreateMeshSceneNodeEv+0x1b4>
  464f48:	e59f0100 	ldr	r0, [pc, #256]	; 465050 <_ZN5Trail19CreateMeshSceneNodeEv+0xb10>
  464f4c:	e3a010a6 	mov	r1, #166	; 0xa6
  464f50:	e59f20fc 	ldr	r2, [pc, #252]	; 465054 <_ZN5Trail19CreateMeshSceneNodeEv+0xb14>
  464f54:	e59f30fc 	ldr	r3, [pc, #252]	; 465058 <_ZN5Trail19CreateMeshSceneNodeEv+0xb18>
  464f58:	e08f0000 	add	r0, pc, r0
  464f5c:	e08f2002 	add	r2, pc, r2
  464f60:	e08f3003 	add	r3, pc, r3
  464f64:	ebfc3105 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  464f68:	e59d10b4 	ldr	r1, [sp, #180]
  464f6c:	eafffe05 	b	464788 <_ZN5Trail19CreateMeshSceneNodeEv+0x248>
  464f70:	e59f00e4 	ldr	r0, [pc, #228]	; 46505c <_ZN5Trail19CreateMeshSceneNodeEv+0xb1c>
  464f74:	e3a010a6 	mov	r1, #166	; 0xa6
  464f78:	e59f20e0 	ldr	r2, [pc, #224]	; 465060 <_ZN5Trail19CreateMeshSceneNodeEv+0xb20>
  464f7c:	e59f30e0 	ldr	r3, [pc, #224]	; 465064 <_ZN5Trail19CreateMeshSceneNodeEv+0xb24>
  464f80:	e08f0000 	add	r0, pc, r0
  464f84:	e08f2002 	add	r2, pc, r2
  464f88:	e08f3003 	add	r3, pc, r3
  464f8c:	ebfc30fb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  464f90:	e59d80b4 	ldr	r8, [sp, #180]
  464f94:	eafffdb1 	b	464660 <_ZN5Trail19CreateMeshSceneNodeEv+0x120>
  464f98:	e59f00c8 	ldr	r0, [pc, #200]	; 465068 <_ZN5Trail19CreateMeshSceneNodeEv+0xb28>
  464f9c:	e3a010a6 	mov	r1, #166	; 0xa6
  464fa0:	e59f20c4 	ldr	r2, [pc, #196]	; 46506c <_ZN5Trail19CreateMeshSceneNodeEv+0xb2c>
  464fa4:	e59f30c4 	ldr	r3, [pc, #196]	; 465070 <_ZN5Trail19CreateMeshSceneNodeEv+0xb30>
  464fa8:	e08f0000 	add	r0, pc, r0
  464fac:	e08f2002 	add	r2, pc, r2
  464fb0:	e08f3003 	add	r3, pc, r3
  464fb4:	ebfc30f1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  464fb8:	e59d80b4 	ldr	r8, [sp, #180]
  464fbc:	eafffd82 	b	4645cc <_ZN5Trail19CreateMeshSceneNodeEv+0x8c>
  464fc0:	00000000 	.word	0x00000000
  464fc4:	00a20ef4 	.word	0x00a20ef4
  464fc8:	008d335c 	.word	0x008d335c
  464fcc:	008d326c 	.word	0x008d326c
  464fd0:	008d30e4 	.word	0x008d30e4
  464fd4:	00000c24 	.word	0x00000c24
  464fd8:	008d3064 	.word	0x008d3064
  464fdc:	008d2f98 	.word	0x008d2f98
  464fe0:	008d2f10 	.word	0x008d2f10
  464fe4:	000025b4 	.word	0x000025b4
  464fe8:	008d2e40 	.word	0x008d2e40
  464fec:	008c4fd0 	.word	0x008c4fd0
  464ff0:	008d496c 	.word	0x008d496c
  464ff4:	008c5004 	.word	0x008c5004
  464ff8:	008c4fa8 	.word	0x008c4fa8
  464ffc:	008d5c84 	.word	0x008d5c84
  465000:	008c4fdc 	.word	0x008c4fdc
  465004:	008c4f80 	.word	0x008c4f80
  465008:	008d5c5c 	.word	0x008d5c5c
  46500c:	008c4fb4 	.word	0x008c4fb4
  465010:	008c4f58 	.word	0x008c4f58
  465014:	008d5c34 	.word	0x008d5c34
  465018:	008c4f8c 	.word	0x008c4f8c
  46501c:	008c4f30 	.word	0x008c4f30
  465020:	008d5c64 	.word	0x008d5c64
  465024:	008c4f64 	.word	0x008c4f64
  465028:	008d2cc0 	.word	0x008d2cc0
  46502c:	008c4ebc 	.word	0x008c4ebc
  465030:	008d4858 	.word	0x008d4858
  465034:	008c4ef0 	.word	0x008c4ef0
  465038:	008c4e8c 	.word	0x008c4e8c
  46503c:	008d4648 	.word	0x008d4648
  465040:	008c4ec0 	.word	0x008c4ec0
  465044:	008c4e64 	.word	0x008c4e64
  465048:	008d46f8 	.word	0x008d46f8
  46504c:	008c4e98 	.word	0x008c4e98
  465050:	008c4e3c 	.word	0x008c4e3c
  465054:	008d46d0 	.word	0x008d46d0
  465058:	008c4e70 	.word	0x008c4e70
  46505c:	008c4e14 	.word	0x008c4e14
  465060:	008d46a8 	.word	0x008d46a8
  465064:	008c4e48 	.word	0x008c4e48
  465068:	008c4dec 	.word	0x008c4dec
  46506c:	008d4680 	.word	0x008d4680
  465070:	008c4e20 	.word	0x008c4e20
  465074:	008c4cd4 	.word	0x008c4cd4
  465078:	008d45c0 	.word	0x008d45c0
  46507c:	008c4d08 	.word	0x008c4d08
  465080:	008c4cac 	.word	0x008c4cac
  465084:	008d4598 	.word	0x008d4598
  465088:	008c4ce0 	.word	0x008c4ce0
  46508c:	008c4c84 	.word	0x008c4c84
  465090:	008d4570 	.word	0x008d4570
  465094:	008c4cb8 	.word	0x008c4cb8
  465098:	008c4c5c 	.word	0x008c4c5c
  46509c:	008d4548 	.word	0x008d4548
  4650a0:	008c4c90 	.word	0x008c4c90
  4650a4:	008c4c34 	.word	0x008c4c34
  4650a8:	008d469c 	.word	0x008d469c
  4650ac:	008c4c68 	.word	0x008c4c68
  4650b0:	e51f0044 	ldr	r0, [pc, #-68]	; 465074 <_ZN5Trail19CreateMeshSceneNodeEv+0xb34>
  4650b4:	e3a010a6 	mov	r1, #166	; 0xa6
  4650b8:	e51f2048 	ldr	r2, [pc, #-72]	; 465078 <_ZN5Trail19CreateMeshSceneNodeEv+0xb38>
  4650bc:	e51f3048 	ldr	r3, [pc, #-72]	; 46507c <_ZN5Trail19CreateMeshSceneNodeEv+0xb3c>
  4650c0:	e08f0000 	add	r0, pc, r0
  4650c4:	e08f2002 	add	r2, pc, r2
  4650c8:	e08f3003 	add	r3, pc, r3
  4650cc:	ebfc30ab 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4650d0:	e594c04c 	ldr	ip, [r4, #76]
  4650d4:	eafffdb9 	b	4647c0 <_ZN5Trail19CreateMeshSceneNodeEv+0x280>
  4650d8:	e51f0060 	ldr	r0, [pc, #-96]	; 465080 <_ZN5Trail19CreateMeshSceneNodeEv+0xb40>
  4650dc:	e3a010a6 	mov	r1, #166	; 0xa6
  4650e0:	e51f2064 	ldr	r2, [pc, #-100]	; 465084 <_ZN5Trail19CreateMeshSceneNodeEv+0xb44>
  4650e4:	e51f3064 	ldr	r3, [pc, #-100]	; 465088 <_ZN5Trail19CreateMeshSceneNodeEv+0xb48>
  4650e8:	e08f0000 	add	r0, pc, r0
  4650ec:	e08f2002 	add	r2, pc, r2
  4650f0:	e08f3003 	add	r3, pc, r3
  4650f4:	ebfc30a1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4650f8:	e594004c 	ldr	r0, [r4, #76]
  4650fc:	eafffdc8 	b	464824 <_ZN5Trail19CreateMeshSceneNodeEv+0x2e4>
  465100:	e51f007c 	ldr	r0, [pc, #-124]	; 46508c <_ZN5Trail19CreateMeshSceneNodeEv+0xb4c>
  465104:	e3a010a6 	mov	r1, #166	; 0xa6
  465108:	e51f2080 	ldr	r2, [pc, #-128]	; 465090 <_ZN5Trail19CreateMeshSceneNodeEv+0xb50>
  46510c:	e51f3080 	ldr	r3, [pc, #-128]	; 465094 <_ZN5Trail19CreateMeshSceneNodeEv+0xb54>
  465110:	e08f0000 	add	r0, pc, r0
  465114:	e08f2002 	add	r2, pc, r2
  465118:	e08f3003 	add	r3, pc, r3
  46511c:	ebfc3097 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  465120:	e59dc08c 	ldr	ip, [sp, #140]
  465124:	eafffde1 	b	4648b0 <_ZN5Trail19CreateMeshSceneNodeEv+0x370>
  465128:	e51f0098 	ldr	r0, [pc, #-152]	; 465098 <_ZN5Trail19CreateMeshSceneNodeEv+0xb58>
  46512c:	e3a010a6 	mov	r1, #166	; 0xa6
  465130:	e51f209c 	ldr	r2, [pc, #-156]	; 46509c <_ZN5Trail19CreateMeshSceneNodeEv+0xb5c>
  465134:	e51f309c 	ldr	r3, [pc, #-156]	; 4650a0 <_ZN5Trail19CreateMeshSceneNodeEv+0xb60>
  465138:	e08f0000 	add	r0, pc, r0
  46513c:	e08f2002 	add	r2, pc, r2
  465140:	e08f3003 	add	r3, pc, r3
  465144:	ebfc308d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  465148:	e59d008c 	ldr	r0, [sp, #140]
  46514c:	eafffe06 	b	46496c <_ZN5Trail19CreateMeshSceneNodeEv+0x42c>
  465150:	e51f00b4 	ldr	r0, [pc, #-180]	; 4650a4 <_ZN5Trail19CreateMeshSceneNodeEv+0xb64>
  465154:	e3a010a6 	mov	r1, #166	; 0xa6
  465158:	e51f20b8 	ldr	r2, [pc, #-184]	; 4650a8 <_ZN5Trail19CreateMeshSceneNodeEv+0xb68>
  46515c:	e51f30b8 	ldr	r3, [pc, #-184]	; 4650ac <_ZN5Trail19CreateMeshSceneNodeEv+0xb6c>
  465160:	e08f0000 	add	r0, pc, r0
  465164:	e08f2002 	add	r2, pc, r2
  465168:	e08f3003 	add	r3, pc, r3
  46516c:	ebfc3083 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  465170:	e59d60a4 	ldr	r6, [sp, #164]
  465174:	eaffff42 	b	464e84 <_ZN5Trail19CreateMeshSceneNodeEv+0x944>
