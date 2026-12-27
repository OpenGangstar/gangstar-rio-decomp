/* _Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE
 * createVertexStreams(unsigned int, unsigned int, unsigned int, vertex*, boost::intrusive_ptr<glitch::video::IBuffer>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16786
 * Address: 0x0046e70c  Size: 0x458
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:createVertexStreams
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16786
 * Status: analysis listing
 */

0046e70c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE>:
  46e70c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  46e710:	e1a07000 	mov	r7, r0
  46e714:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  46e718:	e58d3000 	str	r3, [sp]
  46e71c:	e59d8044 	ldr	r8, [sp, #68]
  46e720:	eb0b42ac 	bl	73f1d8 <_ZN6glitch5video14CVertexStreams8allocateEj>
  46e724:	e597a000 	ldr	sl, [r7]
  46e728:	e35a0000 	cmp	sl, #0	; 0x0
  46e72c:	0a0000e1 	beq	46eab8 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x3ac>
  46e730:	e59f33f8 	ldr	r3, [pc, #1016]	; 46eb30 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x424>
  46e734:	e35a0000 	cmp	sl, #0	; 0x0
  46e738:	e3a06000 	mov	r6, #0	; 0x0
  46e73c:	e1a0500a 	mov	r5, sl
  46e740:	e08f3003 	add	r3, pc, r3
  46e744:	e58d3004 	str	r3, [sp, #4]
  46e748:	e59f33e4 	ldr	r3, [pc, #996]	; 46eb34 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x428>
  46e74c:	e1a04006 	mov	r4, r6
  46e750:	e08f3003 	add	r3, pc, r3
  46e754:	e58d3008 	str	r3, [sp, #8]
  46e758:	e59f33d8 	ldr	r3, [pc, #984]	; 46eb38 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x42c>
  46e75c:	e08f3003 	add	r3, pc, r3
  46e760:	e58d300c 	str	r3, [sp, #12]
  46e764:	0a000041 	beq	46e870 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x164>
  46e768:	e5da300d 	ldrb	r3, [sl, #13]
  46e76c:	e1540003 	cmp	r4, r3
  46e770:	2a000046 	bcs	46e890 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x184>
  46e774:	e1d531bc 	ldrh	r3, [r5, #28]
  46e778:	e3530012 	cmp	r3, #18	; 0x12
  46e77c:	908ff103 	addls	pc, pc, r3, lsl #2
  46e780:	ea000035 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e784:	ea0000aa 	b	46ea34 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x328>
  46e788:	ea00008e 	b	46e9c8 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x2bc>
  46e78c:	ea000032 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e790:	ea000031 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e794:	ea000030 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e798:	ea00002f 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e79c:	ea00002e 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e7a0:	ea00002d 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e7a4:	ea00002c 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e7a8:	ea00002b 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e7ac:	ea00002a 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e7b0:	ea000029 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e7b4:	ea000028 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e7b8:	ea000027 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e7bc:	ea000026 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e7c0:	ea000025 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e7c4:	ea000024 	b	46e85c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x150>
  46e7c8:	ea000000 	b	46e7d0 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0xc4>
  46e7cc:	ea000056 	b	46e92c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x220>
  46e7d0:	e598b000 	ldr	fp, [r8]
  46e7d4:	e35b0000 	cmp	fp, #0	; 0x0
  46e7d8:	028a9014 	addeq	r9, sl, #20	; 0x14
  46e7dc:	00899006 	addeq	r9, r9, r6
  46e7e0:	0a000008 	beq	46e808 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0xfc>
  46e7e4:	e28b9004 	add	r9, fp, #4	; 0x4
  46e7e8:	e3a01001 	mov	r1, #1	; 0x1
  46e7ec:	e1a00009 	mov	r0, r9
  46e7f0:	ebfc6112 	bl	386c40 <__aeabi_uwrite8+0x610>
  46e7f4:	e1a00009 	mov	r0, r9
  46e7f8:	e3a01001 	mov	r1, #1	; 0x1
  46e7fc:	e28a9014 	add	r9, sl, #20	; 0x14
  46e800:	e0899006 	add	r9, r9, r6
  46e804:	ebfc610d 	bl	386c40 <__aeabi_uwrite8+0x610>
  46e808:	e5990000 	ldr	r0, [r9]
  46e80c:	e589b000 	str	fp, [r9]
  46e810:	e3500000 	cmp	r0, #0	; 0x0
  46e814:	0a000000 	beq	46e81c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x110>
  46e818:	ebfc6b6f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46e81c:	e3a0200c 	mov	r2, #12	; 0xc
  46e820:	e5892004 	str	r2, [r9, #4]
  46e824:	e3a02003 	mov	r2, #3	; 0x3
  46e828:	e3a03024 	mov	r3, #36	; 0x24
  46e82c:	e1c930be 	strh	r3, [r9, #14]
  46e830:	e3a03006 	mov	r3, #6	; 0x6
  46e834:	e1c930ba 	strh	r3, [r9, #10]
  46e838:	e1c920bc 	strh	r2, [r9, #12]
  46e83c:	e1a0000a 	mov	r0, sl
  46e840:	e3a01000 	mov	r1, #0	; 0x0
  46e844:	eb0b451e 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  46e848:	e35b0000 	cmp	fp, #0	; 0x0
  46e84c:	0a000058 	beq	46e9b4 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x2a8>
  46e850:	e1a0000b 	mov	r0, fp
  46e854:	ebfc6b60 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46e858:	e597a000 	ldr	sl, [r7]
  46e85c:	e2844001 	add	r4, r4, #1	; 0x1
  46e860:	e2866010 	add	r6, r6, #16	; 0x10
  46e864:	e2855010 	add	r5, r5, #16	; 0x10
  46e868:	e35a0000 	cmp	sl, #0	; 0x0
  46e86c:	1affffbd 	bne	46e768 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x5c>
  46e870:	e59d300c 	ldr	r3, [sp, #12]
  46e874:	e3a010a6 	mov	r1, #166	; 0xa6
  46e878:	e99d0005 	ldmib	sp, {r0, r2}
  46e87c:	ebfc0abf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46e880:	e597a000 	ldr	sl, [r7]
  46e884:	e5da300d 	ldrb	r3, [sl, #13]
  46e888:	e1540003 	cmp	r4, r3
  46e88c:	3affffb8 	bcc	46e774 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x68>
  46e890:	e59d3000 	ldr	r3, [sp]
  46e894:	e3a0209e 	mov	r2, #158	; 0x9e
  46e898:	e59f129c 	ldr	r1, [pc, #668]	; 46eb3c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x430>
  46e89c:	e0834183 	add	r4, r3, r3, lsl #3
  46e8a0:	e58a3008 	str	r3, [sl, #8]
  46e8a4:	e08f1001 	add	r1, pc, r1
  46e8a8:	e3a03002 	mov	r3, #2	; 0x2
  46e8ac:	e1a04104 	lsl	r4, r4, #2
  46e8b0:	e1a00004 	mov	r0, r4
  46e8b4:	ebfc767c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  46e8b8:	e598c000 	ldr	ip, [r8]
  46e8bc:	e35c0000 	cmp	ip, #0	; 0x0
  46e8c0:	e1a05000 	mov	r5, r0
  46e8c4:	0a000085 	beq	46eae0 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x3d4>
  46e8c8:	e3a03001 	mov	r3, #1	; 0x1
  46e8cc:	e1a0000c 	mov	r0, ip
  46e8d0:	e1a02005 	mov	r2, r5
  46e8d4:	e59cc000 	ldr	ip, [ip]
  46e8d8:	e1a01004 	mov	r1, r4
  46e8dc:	e28d5010 	add	r5, sp, #16	; 0x10
  46e8e0:	e1a0e00f 	mov	lr, pc
  46e8e4:	e59cf00c 	ldr	pc, [ip, #12]
  46e8e8:	e1a01008 	mov	r1, r8
  46e8ec:	e3a02004 	mov	r2, #4	; 0x4
  46e8f0:	e1a00005 	mov	r0, r5
  46e8f4:	ebff97f8 	bl	4548dc <_ZN6glitch5video15SMapBufferWriteC1ERKN5boost13intrusive_ptrINS0_7IBufferEEENS0_19E_BUFFER_MAP_ACCESSE>
  46e8f8:	e59d1040 	ldr	r1, [sp, #64]
  46e8fc:	e1a02004 	mov	r2, r4
  46e900:	e59d0014 	ldr	r0, [sp, #20]
  46e904:	ebfc09aa 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  46e908:	e1a00005 	mov	r0, r5
  46e90c:	ebff9924 	bl	454da4 <_ZN6glitch5video15SMapBufferWriteD1Ev>
  46e910:	e5980000 	ldr	r0, [r8]
  46e914:	e3500000 	cmp	r0, #0	; 0x0
  46e918:	0a00007a 	beq	46eb08 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x3fc>
  46e91c:	eb00c01f 	bl	49e9a0 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0xf00>
  46e920:	e1a00007 	mov	r0, r7
  46e924:	e28dd01c 	add	sp, sp, #28	; 0x1c
  46e928:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  46e92c:	e598b000 	ldr	fp, [r8]
  46e930:	e35b0000 	cmp	fp, #0	; 0x0
  46e934:	028a9014 	addeq	r9, sl, #20	; 0x14
  46e938:	00899006 	addeq	r9, r9, r6
  46e93c:	0a000008 	beq	46e964 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x258>
  46e940:	e28b9004 	add	r9, fp, #4	; 0x4
  46e944:	e3a01001 	mov	r1, #1	; 0x1
  46e948:	e1a00009 	mov	r0, r9
  46e94c:	ebfc60bb 	bl	386c40 <__aeabi_uwrite8+0x610>
  46e950:	e1a00009 	mov	r0, r9
  46e954:	e3a01001 	mov	r1, #1	; 0x1
  46e958:	e28a9014 	add	r9, sl, #20	; 0x14
  46e95c:	e0899006 	add	r9, r9, r6
  46e960:	ebfc60b6 	bl	386c40 <__aeabi_uwrite8+0x610>
  46e964:	e5990000 	ldr	r0, [r9]
  46e968:	e589b000 	str	fp, [r9]
  46e96c:	e3500000 	cmp	r0, #0	; 0x0
  46e970:	0a000000 	beq	46e978 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x26c>
  46e974:	ebfc6b18 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46e978:	e3a03024 	mov	r3, #36	; 0x24
  46e97c:	e3a02018 	mov	r2, #24	; 0x18
  46e980:	e1c930be 	strh	r3, [r9, #14]
  46e984:	e1a0000a 	mov	r0, sl
  46e988:	e5892004 	str	r2, [r9, #4]
  46e98c:	e3a03001 	mov	r3, #1	; 0x1
  46e990:	e3a02004 	mov	r2, #4	; 0x4
  46e994:	e1c930ba 	strh	r3, [r9, #10]
  46e998:	e1c920bc 	strh	r2, [r9, #12]
  46e99c:	e3a01000 	mov	r1, #0	; 0x0
  46e9a0:	eb0b44c7 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  46e9a4:	e35b0000 	cmp	fp, #0	; 0x0
  46e9a8:	0a000001 	beq	46e9b4 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x2a8>
  46e9ac:	e1a0000b 	mov	r0, fp
  46e9b0:	ebfc6b09 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46e9b4:	e597a000 	ldr	sl, [r7]
  46e9b8:	e2844001 	add	r4, r4, #1	; 0x1
  46e9bc:	e2866010 	add	r6, r6, #16	; 0x10
  46e9c0:	e2855010 	add	r5, r5, #16	; 0x10
  46e9c4:	eaffffa7 	b	46e868 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x15c>
  46e9c8:	e598b000 	ldr	fp, [r8]
  46e9cc:	e35b0000 	cmp	fp, #0	; 0x0
  46e9d0:	028a9014 	addeq	r9, sl, #20	; 0x14
  46e9d4:	00899006 	addeq	r9, r9, r6
  46e9d8:	0a000008 	beq	46ea00 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x2f4>
  46e9dc:	e28b9004 	add	r9, fp, #4	; 0x4
  46e9e0:	e3a01001 	mov	r1, #1	; 0x1
  46e9e4:	e1a00009 	mov	r0, r9
  46e9e8:	ebfc6094 	bl	386c40 <__aeabi_uwrite8+0x610>
  46e9ec:	e1a00009 	mov	r0, r9
  46e9f0:	e3a01001 	mov	r1, #1	; 0x1
  46e9f4:	e28a9014 	add	r9, sl, #20	; 0x14
  46e9f8:	e0899006 	add	r9, r9, r6
  46e9fc:	ebfc608f 	bl	386c40 <__aeabi_uwrite8+0x610>
  46ea00:	e5990000 	ldr	r0, [r9]
  46ea04:	e589b000 	str	fp, [r9]
  46ea08:	e3500000 	cmp	r0, #0	; 0x0
  46ea0c:	0a000000 	beq	46ea14 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x308>
  46ea10:	ebfc6af1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46ea14:	e3a03024 	mov	r3, #36	; 0x24
  46ea18:	e3a0201c 	mov	r2, #28	; 0x1c
  46ea1c:	e1c930be 	strh	r3, [r9, #14]
  46ea20:	e3a03006 	mov	r3, #6	; 0x6
  46ea24:	e5892004 	str	r2, [r9, #4]
  46ea28:	e3a02002 	mov	r2, #2	; 0x2
  46ea2c:	e1c930ba 	strh	r3, [r9, #10]
  46ea30:	eaffff80 	b	46e838 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x12c>
  46ea34:	e598b000 	ldr	fp, [r8]
  46ea38:	e35b0000 	cmp	fp, #0	; 0x0
  46ea3c:	028a9014 	addeq	r9, sl, #20	; 0x14
  46ea40:	00899006 	addeq	r9, r9, r6
  46ea44:	0a000008 	beq	46ea6c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x360>
  46ea48:	e28b9004 	add	r9, fp, #4	; 0x4
  46ea4c:	e3a01001 	mov	r1, #1	; 0x1
  46ea50:	e1a00009 	mov	r0, r9
  46ea54:	ebfc6079 	bl	386c40 <__aeabi_uwrite8+0x610>
  46ea58:	e1a00009 	mov	r0, r9
  46ea5c:	e3a01001 	mov	r1, #1	; 0x1
  46ea60:	e28a9014 	add	r9, sl, #20	; 0x14
  46ea64:	e0899006 	add	r9, r9, r6
  46ea68:	ebfc6074 	bl	386c40 <__aeabi_uwrite8+0x610>
  46ea6c:	e5990000 	ldr	r0, [r9]
  46ea70:	e589b000 	str	fp, [r9]
  46ea74:	e3500000 	cmp	r0, #0	; 0x0
  46ea78:	0a000000 	beq	46ea80 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x374>
  46ea7c:	ebfc6ad6 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46ea80:	e3a01000 	mov	r1, #0	; 0x0
  46ea84:	e3a02024 	mov	r2, #36	; 0x24
  46ea88:	e3a03006 	mov	r3, #6	; 0x6
  46ea8c:	e1c920be 	strh	r2, [r9, #14]
  46ea90:	e5891004 	str	r1, [r9, #4]
  46ea94:	e3a02003 	mov	r2, #3	; 0x3
  46ea98:	e1c930ba 	strh	r3, [r9, #10]
  46ea9c:	e1a0000a 	mov	r0, sl
  46eaa0:	e1c920bc 	strh	r2, [r9, #12]
  46eaa4:	eb0b4486 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  46eaa8:	e35b0000 	cmp	fp, #0	; 0x0
  46eaac:	1affff67 	bne	46e850 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x144>
  46eab0:	e597a000 	ldr	sl, [r7]
  46eab4:	eaffffbf 	b	46e9b8 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x2ac>
  46eab8:	e59f0080 	ldr	r0, [pc, #128]	; 46eb40 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x434>
  46eabc:	e3a010a6 	mov	r1, #166	; 0xa6
  46eac0:	e59f207c 	ldr	r2, [pc, #124]	; 46eb44 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x438>
  46eac4:	e59f307c 	ldr	r3, [pc, #124]	; 46eb48 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x43c>
  46eac8:	e08f0000 	add	r0, pc, r0
  46eacc:	e08f2002 	add	r2, pc, r2
  46ead0:	e08f3003 	add	r3, pc, r3
  46ead4:	ebfc0a29 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46ead8:	e597a000 	ldr	sl, [r7]
  46eadc:	eaffff13 	b	46e730 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x24>
  46eae0:	e59f0064 	ldr	r0, [pc, #100]	; 46eb4c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x440>
  46eae4:	e3a010a6 	mov	r1, #166	; 0xa6
  46eae8:	e59f2060 	ldr	r2, [pc, #96]	; 46eb50 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x444>
  46eaec:	e59f3060 	ldr	r3, [pc, #96]	; 46eb54 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x448>
  46eaf0:	e08f0000 	add	r0, pc, r0
  46eaf4:	e08f2002 	add	r2, pc, r2
  46eaf8:	e08f3003 	add	r3, pc, r3
  46eafc:	ebfc0a1f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46eb00:	e598c000 	ldr	ip, [r8]
  46eb04:	eaffff6f 	b	46e8c8 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x1bc>
  46eb08:	e59f0048 	ldr	r0, [pc, #72]	; 46eb58 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x44c>
  46eb0c:	e3a010a6 	mov	r1, #166	; 0xa6
  46eb10:	e59f2044 	ldr	r2, [pc, #68]	; 46eb5c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x450>
  46eb14:	e59f3044 	ldr	r3, [pc, #68]	; 46eb60 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x454>
  46eb18:	e08f0000 	add	r0, pc, r0
  46eb1c:	e08f2002 	add	r2, pc, r2
  46eb20:	e08f3003 	add	r3, pc, r3
  46eb24:	ebfc0a15 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46eb28:	e5980000 	ldr	r0, [r8]
  46eb2c:	eaffff7a 	b	46e91c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x210>
  46eb30:	008bb654 	.word	0x008bb654
  46eb34:	008caedc 	.word	0x008caedc
  46eb38:	008bb674 	.word	0x008bb674
  46eb3c:	008c9834 	.word	0x008c9834
  46eb40:	008bb2cc 	.word	0x008bb2cc
  46eb44:	008cab60 	.word	0x008cab60
  46eb48:	008bb300 	.word	0x008bb300
  46eb4c:	008bb2a4 	.word	0x008bb2a4
  46eb50:	008cab90 	.word	0x008cab90
  46eb54:	008bb2d8 	.word	0x008bb2d8
  46eb58:	008bb27c 	.word	0x008bb27c
  46eb5c:	008cab68 	.word	0x008cab68
  46eb60:	008bb2b0 	.word	0x008bb2b0
