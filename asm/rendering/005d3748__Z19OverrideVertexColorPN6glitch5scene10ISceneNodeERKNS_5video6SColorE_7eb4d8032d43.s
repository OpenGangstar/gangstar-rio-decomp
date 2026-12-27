/* _Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE
 * OverrideVertexColor(glitch::scene::ISceneNode*, glitch::video::SColor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27920
 * Address: 0x005d3748  Size: 0x2d8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:OverrideVertexColor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27920
 * Status: analysis listing
 */

005d3748 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE>:
  5d3748:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5d374c:	e5903000 	ldr	r3, [r0]
  5d3750:	e24dd014 	sub	sp, sp, #20	; 0x14
  5d3754:	e1a05000 	mov	r5, r0
  5d3758:	e1a04001 	mov	r4, r1
  5d375c:	e1a0e00f 	mov	lr, pc
  5d3760:	e593f0c4 	ldr	pc, [r3, #196]
  5d3764:	e3062164 	movw	r2, #24932	; 0x6164
  5d3768:	e3063164 	movw	r3, #24932	; 0x6164
  5d376c:	e3462e65 	movt	r2, #28261	; 0x6e65
  5d3770:	e3473265 	movt	r3, #29285	; 0x7265
  5d3774:	e1500003 	cmp	r0, r3
  5d3778:	11500002 	cmpne	r0, r2
  5d377c:	1a000050 	bne	5d38c4 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x17c>
  5d3780:	e3061164 	movw	r1, #24932	; 0x6164
  5d3784:	e1a00005 	mov	r0, r5
  5d3788:	e3461d65 	movt	r1, #28005	; 0x6d65
  5d378c:	e1a0200d 	mov	r2, sp
  5d3790:	e3a03000 	mov	r3, #0	; 0x0
  5d3794:	e58d3008 	str	r3, [sp, #8]
  5d3798:	e58d3000 	str	r3, [sp]
  5d379c:	e58d3004 	str	r3, [sp, #4]
  5d37a0:	eb0314a2 	bl	698a30 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIN5boost13intrusive_ptrIS1_EENS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEE>
  5d37a4:	e89d00c0 	ldm	sp, {r6, r7}
  5d37a8:	e1560007 	cmp	r6, r7
  5d37ac:	1a00001f 	bne	5d3830 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0xe8>
  5d37b0:	e3570000 	cmp	r7, #0	; 0x0
  5d37b4:	0a000001 	beq	5d37c0 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x78>
  5d37b8:	e1a00007 	mov	r0, r7
  5d37bc:	ebf6e34e 	bl	38c4fc <_Z10GlitchFreePv>
  5d37c0:	e28dd014 	add	sp, sp, #20	; 0x14
  5d37c4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5d37c8:	e5953000 	ldr	r3, [r5]
  5d37cc:	e513000c 	ldr	r0, [r3, #-12]
  5d37d0:	e2800004 	add	r0, r0, #4	; 0x4
  5d37d4:	e0850000 	add	r0, r5, r0
  5d37d8:	ebf6cd18 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d37dc:	e1a00005 	mov	r0, r5
  5d37e0:	e1a01004 	mov	r1, r4
  5d37e4:	ebffffd7 	bl	5d3748 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE>
  5d37e8:	e5953000 	ldr	r3, [r5]
  5d37ec:	e3a01001 	mov	r1, #1	; 0x1
  5d37f0:	e513a00c 	ldr	sl, [r3, #-12]
  5d37f4:	e085800a 	add	r8, r5, sl
  5d37f8:	e2880004 	add	r0, r8, #4	; 0x4
  5d37fc:	ebf6cd1d 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d3800:	e3500000 	cmp	r0, #0	; 0x0
  5d3804:	1a000007 	bne	5d3828 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0xe0>
  5d3808:	e1a00008 	mov	r0, r8
  5d380c:	e795300a 	ldr	r3, [r5, sl]
  5d3810:	e1a0e00f 	mov	lr, pc
  5d3814:	e593f008 	ldr	pc, [r3, #8]
  5d3818:	e795300a 	ldr	r3, [r5, sl]
  5d381c:	e1a00008 	mov	r0, r8
  5d3820:	e1a0e00f 	mov	lr, pc
  5d3824:	e593f004 	ldr	pc, [r3, #4]
  5d3828:	e1570006 	cmp	r7, r6
  5d382c:	0a000008 	beq	5d3854 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x10c>
  5d3830:	e4965004 	ldr	r5, [r6], #4
  5d3834:	e3a01001 	mov	r1, #1	; 0x1
  5d3838:	e3550000 	cmp	r5, #0	; 0x0
  5d383c:	1affffe1 	bne	5d37c8 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x80>
  5d3840:	e1a00005 	mov	r0, r5
  5d3844:	e1a01004 	mov	r1, r4
  5d3848:	ebffffbe 	bl	5d3748 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE>
  5d384c:	e1570006 	cmp	r7, r6
  5d3850:	1afffff6 	bne	5d3830 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0xe8>
  5d3854:	e89d00a0 	ldm	sp, {r5, r7}
  5d3858:	e1550007 	cmp	r5, r7
  5d385c:	0affffd3 	beq	5d37b0 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x68>
  5d3860:	e4954004 	ldr	r4, [r5], #4
  5d3864:	e3a01001 	mov	r1, #1	; 0x1
  5d3868:	e3540000 	cmp	r4, #0	; 0x0
  5d386c:	0a00000e 	beq	5d38ac <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x164>
  5d3870:	e5943000 	ldr	r3, [r4]
  5d3874:	e513800c 	ldr	r8, [r3, #-12]
  5d3878:	e0846008 	add	r6, r4, r8
  5d387c:	e2860004 	add	r0, r6, #4	; 0x4
  5d3880:	ebf6ccfc 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d3884:	e3500000 	cmp	r0, #0	; 0x0
  5d3888:	1a000007 	bne	5d38ac <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x164>
  5d388c:	e1a00006 	mov	r0, r6
  5d3890:	e7943008 	ldr	r3, [r4, r8]
  5d3894:	e1a0e00f 	mov	lr, pc
  5d3898:	e593f008 	ldr	pc, [r3, #8]
  5d389c:	e7943008 	ldr	r3, [r4, r8]
  5d38a0:	e1a00006 	mov	r0, r6
  5d38a4:	e1a0e00f 	mov	lr, pc
  5d38a8:	e593f004 	ldr	pc, [r3, #4]
  5d38ac:	e1570005 	cmp	r7, r5
  5d38b0:	1affffea 	bne	5d3860 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x118>
  5d38b4:	e59d7000 	ldr	r7, [sp]
  5d38b8:	e3570000 	cmp	r7, #0	; 0x0
  5d38bc:	1affffbd 	bne	5d37b8 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x70>
  5d38c0:	eaffffbe 	b	5d37c0 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x78>
  5d38c4:	e3062164 	movw	r2, #24932	; 0x6164
  5d38c8:	e3063164 	movw	r3, #24932	; 0x6164
  5d38cc:	e3472365 	movt	r2, #29541	; 0x7365
  5d38d0:	e3463d65 	movt	r3, #28005	; 0x6d65
  5d38d4:	e1500003 	cmp	r0, r3
  5d38d8:	11500002 	cmpne	r0, r2
  5d38dc:	0a000003 	beq	5d38f0 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x1a8>
  5d38e0:	e3063164 	movw	r3, #24932	; 0x6164
  5d38e4:	e3443d65 	movt	r3, #19813	; 0x4d65
  5d38e8:	e1500003 	cmp	r0, r3
  5d38ec:	1affffb3 	bne	5d37c0 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x78>
  5d38f0:	e5953000 	ldr	r3, [r5]
  5d38f4:	e1a01005 	mov	r1, r5
  5d38f8:	e1a0000d 	mov	r0, sp
  5d38fc:	e1a0e00f 	mov	lr, pc
  5d3900:	e593f0f8 	ldr	pc, [r3, #248]
  5d3904:	e59d3000 	ldr	r3, [sp]
  5d3908:	e3530000 	cmp	r3, #0	; 0x0
  5d390c:	0a000036 	beq	5d39ec <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x2a4>
  5d3910:	e1a00003 	mov	r0, r3
  5d3914:	e5933000 	ldr	r3, [r3]
  5d3918:	e1a0e00f 	mov	lr, pc
  5d391c:	e593f010 	ldr	pc, [r3, #16]
  5d3920:	e2506000 	subs	r6, r0, #0	; 0x0
  5d3924:	da00001f 	ble	5d39a8 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x260>
  5d3928:	e3a05000 	mov	r5, #0	; 0x0
  5d392c:	e28d700c 	add	r7, sp, #12	; 0xc
  5d3930:	e59d3000 	ldr	r3, [sp]
  5d3934:	e3a01001 	mov	r1, #1	; 0x1
  5d3938:	e3530000 	cmp	r3, #0	; 0x0
  5d393c:	e2830004 	add	r0, r3, #4	; 0x4
  5d3940:	e58d300c 	str	r3, [sp, #12]
  5d3944:	0a000000 	beq	5d394c <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x204>
  5d3948:	ebf6ccbc 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d394c:	e1a01005 	mov	r1, r5
  5d3950:	e1a00007 	mov	r0, r7
  5d3954:	e1a02004 	mov	r2, r4
  5d3958:	e2855001 	add	r5, r5, #1	; 0x1
  5d395c:	ebfffeac 	bl	5d3414 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE>
  5d3960:	e59d800c 	ldr	r8, [sp, #12]
  5d3964:	e3a01001 	mov	r1, #1	; 0x1
  5d3968:	e3580000 	cmp	r8, #0	; 0x0
  5d396c:	e2880004 	add	r0, r8, #4	; 0x4
  5d3970:	0a00000a 	beq	5d39a0 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x258>
  5d3974:	ebf6ccbf 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d3978:	e3500000 	cmp	r0, #0	; 0x0
  5d397c:	1a000007 	bne	5d39a0 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x258>
  5d3980:	e1a00008 	mov	r0, r8
  5d3984:	e5983000 	ldr	r3, [r8]
  5d3988:	e1a0e00f 	mov	lr, pc
  5d398c:	e593f008 	ldr	pc, [r3, #8]
  5d3990:	e1a00008 	mov	r0, r8
  5d3994:	e5983000 	ldr	r3, [r8]
  5d3998:	e1a0e00f 	mov	lr, pc
  5d399c:	e593f004 	ldr	pc, [r3, #4]
  5d39a0:	e1560005 	cmp	r6, r5
  5d39a4:	1affffe1 	bne	5d3930 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x1e8>
  5d39a8:	e59d4000 	ldr	r4, [sp]
  5d39ac:	e3540000 	cmp	r4, #0	; 0x0
  5d39b0:	0affff82 	beq	5d37c0 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x78>
  5d39b4:	e2840004 	add	r0, r4, #4	; 0x4
  5d39b8:	e3a01001 	mov	r1, #1	; 0x1
  5d39bc:	ebf6ccad 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d39c0:	e3500000 	cmp	r0, #0	; 0x0
  5d39c4:	1affff7d 	bne	5d37c0 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x78>
  5d39c8:	e1a00004 	mov	r0, r4
  5d39cc:	e5943000 	ldr	r3, [r4]
  5d39d0:	e1a0e00f 	mov	lr, pc
  5d39d4:	e593f008 	ldr	pc, [r3, #8]
  5d39d8:	e1a00004 	mov	r0, r4
  5d39dc:	e5943000 	ldr	r3, [r4]
  5d39e0:	e1a0e00f 	mov	lr, pc
  5d39e4:	e593f004 	ldr	pc, [r3, #4]
  5d39e8:	eaffff74 	b	5d37c0 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x78>
  5d39ec:	e59f0020 	ldr	r0, [pc, #32]	; 5d3a14 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x2cc>
  5d39f0:	e3a010a6 	mov	r1, #166	; 0xa6
  5d39f4:	e59f201c 	ldr	r2, [pc, #28]	; 5d3a18 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x2d0>
  5d39f8:	e59f301c 	ldr	r3, [pc, #28]	; 5d3a1c <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x2d4>
  5d39fc:	e08f0000 	add	r0, pc, r0
  5d3a00:	e08f2002 	add	r2, pc, r2
  5d3a04:	e08f3003 	add	r3, pc, r3
  5d3a08:	ebf6765c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d3a0c:	e59d3000 	ldr	r3, [sp]
  5d3a10:	eaffffbe 	b	5d3910 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE+0x1c8>
  5d3a14:	00756398 	.word	0x00756398
  5d3a18:	0077ec34 	.word	0x0077ec34
  5d3a1c:	007563cc 	.word	0x007563cc
