/* _ZN6Player7ReleaseEv
 * Player::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26858
 * Address: 0x004b37a8  Size: 0x198
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 26858
 * Status: analysis listing
 */

004b37a8 <_ZN6Player7ReleaseEv>:
  4b37a8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4b37ac:	e1a04000 	mov	r4, r0
  4b37b0:	e5903000 	ldr	r3, [r0]
  4b37b4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4b37b8:	e1a0e00f 	mov	lr, pc
  4b37bc:	e593f0cc 	ldr	pc, [r3, #204]
  4b37c0:	e1a00004 	mov	r0, r4
  4b37c4:	eb02edb4 	bl	56ee9c <_ZN9Character11cleanPhysicEv>
  4b37c8:	e59f3168 	ldr	r3, [pc, #360]	; 4b3938 <_ZN6Player7ReleaseEv+0x190>
  4b37cc:	e79f0003 	ldr	r0, [pc, r3]
  4b37d0:	ebfcea88 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4b37d4:	e5943c14 	ldr	r3, [r4, #3092]
  4b37d8:	e3530000 	cmp	r3, #0	; 0x0
  4b37dc:	e1a06000 	mov	r6, r0
  4b37e0:	0a00001d 	beq	4b385c <_ZN6Player7ReleaseEv+0xb4>
  4b37e4:	e5943c1c 	ldr	r3, [r4, #3100]
  4b37e8:	e3530000 	cmp	r3, #0	; 0x0
  4b37ec:	0a000003 	beq	4b3800 <_ZN6Player7ReleaseEv+0x58>
  4b37f0:	e1a00003 	mov	r0, r3
  4b37f4:	e5933000 	ldr	r3, [r3]
  4b37f8:	e1a0e00f 	mov	lr, pc
  4b37fc:	e593f07c 	ldr	pc, [r3, #124]
  4b3800:	e5943c2c 	ldr	r3, [r4, #3116]
  4b3804:	e3530000 	cmp	r3, #0	; 0x0
  4b3808:	0a000013 	beq	4b385c <_ZN6Player7ReleaseEv+0xb4>
  4b380c:	e5962000 	ldr	r2, [r6]
  4b3810:	e28d5008 	add	r5, sp, #8	; 0x8
  4b3814:	e3a01001 	mov	r1, #1	; 0x1
  4b3818:	e5927074 	ldr	r7, [r2, #116]
  4b381c:	e5253004 	str	r3, [r5, #-4]!
  4b3820:	e5932000 	ldr	r2, [r3]
  4b3824:	e512000c 	ldr	r0, [r2, #-12]
  4b3828:	e2800004 	add	r0, r0, #4	; 0x4
  4b382c:	e0830000 	add	r0, r3, r0
  4b3830:	ebfb4d02 	bl	386c40 <__aeabi_uwrite8+0x610>
  4b3834:	e1a00006 	mov	r0, r6
  4b3838:	e1a01005 	mov	r1, r5
  4b383c:	e12fff37 	blx	r7
  4b3840:	e59d3004 	ldr	r3, [sp, #4]
  4b3844:	e3530000 	cmp	r3, #0	; 0x0
  4b3848:	0a000003 	beq	4b385c <_ZN6Player7ReleaseEv+0xb4>
  4b384c:	e5932000 	ldr	r2, [r3]
  4b3850:	e512000c 	ldr	r0, [r2, #-12]
  4b3854:	e0830000 	add	r0, r3, r0
  4b3858:	ebfb575f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4b385c:	e594502c 	ldr	r5, [r4, #44]
  4b3860:	e3550000 	cmp	r5, #0	; 0x0
  4b3864:	0a000003 	beq	4b3878 <_ZN6Player7ReleaseEv+0xd0>
  4b3868:	e1a00005 	mov	r0, r5
  4b386c:	ebfc8d7a 	bl	3d6e5c <_ZN16PhysicAttributesD1Ev>
  4b3870:	e1a00005 	mov	r0, r5
  4b3874:	ebfb637a 	bl	38c664 <_ZdlPv>
  4b3878:	e3a03000 	mov	r3, #0	; 0x0
  4b387c:	e584302c 	str	r3, [r4, #44]
  4b3880:	e59f30b4 	ldr	r3, [pc, #180]	; 4b393c <_ZN6Player7ReleaseEv+0x194>
  4b3884:	e2841d22 	add	r1, r4, #2176	; 0x880
  4b3888:	e3a02001 	mov	r2, #1	; 0x1
  4b388c:	e79f3003 	ldr	r3, [pc, r3]
  4b3890:	e5930000 	ldr	r0, [r3]
  4b3894:	ebfc6fd9 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  4b3898:	e5943b54 	ldr	r3, [r4, #2900]
  4b389c:	e3530000 	cmp	r3, #0	; 0x0
  4b38a0:	0a000003 	beq	4b38b4 <_ZN6Player7ReleaseEv+0x10c>
  4b38a4:	e1a00003 	mov	r0, r3
  4b38a8:	e5933000 	ldr	r3, [r3]
  4b38ac:	e1a0e00f 	mov	lr, pc
  4b38b0:	e593f004 	ldr	pc, [r3, #4]
  4b38b4:	e5943b58 	ldr	r3, [r4, #2904]
  4b38b8:	e3a02000 	mov	r2, #0	; 0x0
  4b38bc:	e5842b54 	str	r2, [r4, #2900]
  4b38c0:	e1530002 	cmp	r3, r2
  4b38c4:	0a000003 	beq	4b38d8 <_ZN6Player7ReleaseEv+0x130>
  4b38c8:	e1a00003 	mov	r0, r3
  4b38cc:	e5933000 	ldr	r3, [r3]
  4b38d0:	e1a0e00f 	mov	lr, pc
  4b38d4:	e593f004 	ldr	pc, [r3, #4]
  4b38d8:	e5943b5c 	ldr	r3, [r4, #2908]
  4b38dc:	e3a02000 	mov	r2, #0	; 0x0
  4b38e0:	e5842b58 	str	r2, [r4, #2904]
  4b38e4:	e1530002 	cmp	r3, r2
  4b38e8:	0a000003 	beq	4b38fc <_ZN6Player7ReleaseEv+0x154>
  4b38ec:	e1a00003 	mov	r0, r3
  4b38f0:	e5933000 	ldr	r3, [r3]
  4b38f4:	e1a0e00f 	mov	lr, pc
  4b38f8:	e593f004 	ldr	pc, [r3, #4]
  4b38fc:	e5943b60 	ldr	r3, [r4, #2912]
  4b3900:	e3a02000 	mov	r2, #0	; 0x0
  4b3904:	e5842b5c 	str	r2, [r4, #2908]
  4b3908:	e1530002 	cmp	r3, r2
  4b390c:	0a000003 	beq	4b3920 <_ZN6Player7ReleaseEv+0x178>
  4b3910:	e1a00003 	mov	r0, r3
  4b3914:	e5933000 	ldr	r3, [r3]
  4b3918:	e1a0e00f 	mov	lr, pc
  4b391c:	e593f004 	ldr	pc, [r3, #4]
  4b3920:	e3a03000 	mov	r3, #0	; 0x0
  4b3924:	e1a00004 	mov	r0, r4
  4b3928:	e5843b60 	str	r3, [r4, #2912]
  4b392c:	eb02cb2d 	bl	5665e8 <_ZN9Character7ReleaseEv>
  4b3930:	e28dd00c 	add	sp, sp, #12	; 0xc
  4b3934:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4b3938:	009d428c 	.word	0x009d428c
  4b393c:	009d3544 	.word	0x009d3544
