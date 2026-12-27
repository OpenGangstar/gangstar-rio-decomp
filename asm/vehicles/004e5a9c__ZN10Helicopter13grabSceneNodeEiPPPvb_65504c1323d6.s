/* _ZN10Helicopter13grabSceneNodeEiPPPvb
 * Helicopter::grabSceneNode(int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28664
 * Address: 0x004e5a9c  Size: 0x2b8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 28664
 * Status: analysis listing
 */

004e5a9c <_ZN10Helicopter13grabSceneNodeEiPPPvb>:
  4e5a9c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4e5aa0:	ed2d8b02 	vstmdb	sp!, {d8}
  4e5aa4:	e3510000 	cmp	r1, #0	; 0x0
  4e5aa8:	e24dd050 	sub	sp, sp, #80	; 0x50
  4e5aac:	03a01025 	moveq	r1, #37	; 0x25
  4e5ab0:	e28d2048 	add	r2, sp, #72	; 0x48
  4e5ab4:	e1a04000 	mov	r4, r0
  4e5ab8:	eb04d89d 	bl	61bd34 <_ZN7Vehicle13grabSceneNodeEiPPPvb>
  4e5abc:	e59d2048 	ldr	r2, [sp, #72]
  4e5ac0:	e59432e0 	ldr	r3, [r4, #736]
  4e5ac4:	e28d6044 	add	r6, sp, #68	; 0x44
  4e5ac8:	e59f5270 	ldr	r5, [pc, #624]	; 4e5d40 <_ZN10Helicopter13grabSceneNodeEiPPPvb+0x2a4>
  4e5acc:	e592207c 	ldr	r2, [r2, #124]
  4e5ad0:	e08f5005 	add	r5, pc, r5
  4e5ad4:	e5832000 	str	r2, [r3]
  4e5ad8:	e59d2048 	ldr	r2, [sp, #72]
  4e5adc:	e59432e0 	ldr	r3, [r4, #736]
  4e5ae0:	e5922080 	ldr	r2, [r2, #128]
  4e5ae4:	e5832050 	str	r2, [r3, #80]
  4e5ae8:	e59d2048 	ldr	r2, [sp, #72]
  4e5aec:	e59432e0 	ldr	r3, [r4, #736]
  4e5af0:	e5922084 	ldr	r2, [r2, #132]
  4e5af4:	e58320a0 	str	r2, [r3, #160]
  4e5af8:	e59d2048 	ldr	r2, [sp, #72]
  4e5afc:	e59432e0 	ldr	r3, [r4, #736]
  4e5b00:	e5922088 	ldr	r2, [r2, #136]
  4e5b04:	e58320f0 	str	r2, [r3, #240]
  4e5b08:	e59d3048 	ldr	r3, [sp, #72]
  4e5b0c:	e59422e0 	ldr	r2, [r4, #736]
  4e5b10:	e5931060 	ldr	r1, [r3, #96]
  4e5b14:	e1a07000 	mov	r7, r0
  4e5b18:	e5841824 	str	r1, [r4, #2084]
  4e5b1c:	e593306c 	ldr	r3, [r3, #108]
  4e5b20:	e5843828 	str	r3, [r4, #2088]
  4e5b24:	e5923000 	ldr	r3, [r2]
  4e5b28:	e1a00003 	mov	r0, r3
  4e5b2c:	e5933000 	ldr	r3, [r3]
  4e5b30:	e1a0e00f 	mov	lr, pc
  4e5b34:	e593f044 	ldr	pc, [r3, #68]
  4e5b38:	e59f1204 	ldr	r1, [pc, #516]	; 4e5d44 <_ZN10Helicopter13grabSceneNodeEiPPPvb+0x2a8>
  4e5b3c:	e5948024 	ldr	r8, [r4, #36]
  4e5b40:	e28d204c 	add	r2, sp, #76	; 0x4c
  4e5b44:	e08f1001 	add	r1, pc, r1
  4e5b48:	edd07a01 	flds	s15, [r0, #4]
  4e5b4c:	ed907a04 	flds	s14, [r0, #16]
  4e5b50:	ee377a67 	fsubs	s14, s14, s15
  4e5b54:	e1a00006 	mov	r0, r6
  4e5b58:	eef67a00 	fconsts	s15, #96
  4e5b5c:	ee677a27 	fmuls	s15, s14, s15
  4e5b60:	eefc7ae7 	ftouizs	s15, s15
  4e5b64:	ee173a90 	fmrs	r3, s15
  4e5b68:	e5843488 	str	r3, [r4, #1160]
  4e5b6c:	ebfc3d35 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4e5b70:	e1a01006 	mov	r1, r6
  4e5b74:	e1a00008 	mov	r0, r8
  4e5b78:	e3a02000 	mov	r2, #0	; 0x0
  4e5b7c:	ebfb0ece 	bl	3a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>
  4e5b80:	e59f31c0 	ldr	r3, [pc, #448]	; 4e5d48 <_ZN10Helicopter13grabSceneNodeEiPPPvb+0x2ac>
  4e5b84:	e59d6044 	ldr	r6, [sp, #68]
  4e5b88:	e7953003 	ldr	r3, [r5, r3]
  4e5b8c:	e246600c 	sub	r6, r6, #12	; 0xc
  4e5b90:	e1560003 	cmp	r6, r3
  4e5b94:	1a00005d 	bne	4e5d10 <_ZN10Helicopter13grabSceneNodeEiPPPvb+0x274>
  4e5b98:	e59d3048 	ldr	r3, [sp, #72]
  4e5b9c:	e5932078 	ldr	r2, [r3, #120]
  4e5ba0:	e5842154 	str	r2, [r4, #340]
  4e5ba4:	e593208c 	ldr	r2, [r3, #140]
  4e5ba8:	e5842150 	str	r2, [r4, #336]
  4e5bac:	e5933090 	ldr	r3, [r3, #144]
  4e5bb0:	e3530000 	cmp	r3, #0	; 0x0
  4e5bb4:	e584309c 	str	r3, [r4, #156]
  4e5bb8:	0a00000c 	beq	4e5bf0 <_ZN10Helicopter13grabSceneNodeEiPPPvb+0x154>
  4e5bbc:	e28d6040 	add	r6, sp, #64	; 0x40
  4e5bc0:	e1a01003 	mov	r1, r3
  4e5bc4:	e1a00006 	mov	r0, r6
  4e5bc8:	e5933000 	ldr	r3, [r3]
  4e5bcc:	e1a0e00f 	mov	lr, pc
  4e5bd0:	e593f0f8 	ldr	pc, [r3, #248]
  4e5bd4:	e28400a0 	add	r0, r4, #160	; 0xa0
  4e5bd8:	e1a01006 	mov	r1, r6
  4e5bdc:	ebfbf6a0 	bl	3e3664 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE>
  4e5be0:	e59d0040 	ldr	r0, [sp, #64]
  4e5be4:	e3500000 	cmp	r0, #0	; 0x0
  4e5be8:	0a000000 	beq	4e5bf0 <_ZN10Helicopter13grabSceneNodeEiPPPvb+0x154>
  4e5bec:	ebfa8e7a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5bf0:	e3a01000 	mov	r1, #0	; 0x0
  4e5bf4:	e1a00004 	mov	r0, r4
  4e5bf8:	eb04fd72 	bl	6251c8 <_ZN7Vehicle14enableSkinningEb>
  4e5bfc:	e1a00004 	mov	r0, r4
  4e5c00:	e3a01001 	mov	r1, #1	; 0x1
  4e5c04:	eb04fd73 	bl	6251d8 <_ZN7Vehicle21enableBackfaceCullingEb>
  4e5c08:	e1a00004 	mov	r0, r4
  4e5c0c:	e3a01000 	mov	r1, #0	; 0x0
  4e5c10:	eb04f9fc 	bl	624408 <_ZN7Vehicle14toggleInteriorEb>
  4e5c14:	e5943008 	ldr	r3, [r4, #8]
  4e5c18:	e3130001 	tst	r3, #1	; 0x1
  4e5c1c:	0a000037 	beq	4e5d00 <_ZN10Helicopter13grabSceneNodeEiPPPvb+0x264>
  4e5c20:	e1a00004 	mov	r0, r4
  4e5c24:	e5943000 	ldr	r3, [r4]
  4e5c28:	e1a0e00f 	mov	lr, pc
  4e5c2c:	e593f138 	ldr	pc, [r3, #312]
  4e5c30:	e59f1114 	ldr	r1, [pc, #276]	; 4e5d4c <_ZN10Helicopter13grabSceneNodeEiPPPvb+0x2b0>
  4e5c34:	e59f2114 	ldr	r2, [pc, #276]	; 4e5d50 <_ZN10Helicopter13grabSceneNodeEiPPPvb+0x2b4>
  4e5c38:	e3e03000 	mvn	r3, #0	; 0x0
  4e5c3c:	e1cd32b0 	strh	r3, [sp, #32]
  4e5c40:	ed9f8a3b 	flds	s16, [pc, #236]
  4e5c44:	e594c824 	ldr	ip, [r4, #2084]
  4e5c48:	e3a03000 	mov	r3, #0	; 0x0
  4e5c4c:	e7951001 	ldr	r1, [r5, r1]
  4e5c50:	eddf7a38 	flds	s15, [pc, #224]
  4e5c54:	e7952002 	ldr	r2, [r5, r2]
  4e5c58:	edcd7a04 	fsts	s15, [sp, #16]
  4e5c5c:	e2811008 	add	r1, r1, #8	; 0x8
  4e5c60:	e1a0000c 	mov	r0, ip
  4e5c64:	e58d1004 	str	r1, [sp, #4]
  4e5c68:	e2822008 	add	r2, r2, #8	; 0x8
  4e5c6c:	e58d3028 	str	r3, [sp, #40]
  4e5c70:	ed8d8a05 	fsts	s16, [sp, #20]
  4e5c74:	e58d2024 	str	r2, [sp, #36]
  4e5c78:	ed8d8a06 	fsts	s16, [sp, #24]
  4e5c7c:	e3a02001 	mov	r2, #1	; 0x1
  4e5c80:	e58d3008 	str	r3, [sp, #8]
  4e5c84:	e5cd201c 	strb	r2, [sp, #28]
  4e5c88:	ed8d8a0b 	fsts	s16, [sp, #44]
  4e5c8c:	e1cd21be 	strh	r2, [sp, #30]
  4e5c90:	ed8d8a0c 	fsts	s16, [sp, #48]
  4e5c94:	e58d300c 	str	r3, [sp, #12]
  4e5c98:	ed8d8a0d 	fsts	s16, [sp, #52]
  4e5c9c:	e1cd32b2 	strh	r3, [sp, #34]
  4e5ca0:	eddf8a25 	flds	s17, [pc, #148]
  4e5ca4:	e59c3000 	ldr	r3, [ip]
  4e5ca8:	e1a0e00f 	mov	lr, pc
  4e5cac:	e593f044 	ldr	pc, [r3, #68]
  4e5cb0:	edd07a03 	flds	s15, [r0, #12]
  4e5cb4:	ee173a90 	fmrs	r3, s15
  4e5cb8:	e58438bc 	str	r3, [r4, #2236]
  4e5cbc:	edd07a03 	flds	s15, [r0, #12]
  4e5cc0:	eec77aa8 	fdivs	s15, s15, s17
  4e5cc4:	e5943824 	ldr	r3, [r4, #2084]
  4e5cc8:	e1a00003 	mov	r0, r3
  4e5ccc:	edcd7a0b 	fsts	s15, [sp, #44]
  4e5cd0:	e5933000 	ldr	r3, [r3]
  4e5cd4:	e1a0e00f 	mov	lr, pc
  4e5cd8:	e593f0a4 	ldr	pc, [r3, #164]
  4e5cdc:	e28d1004 	add	r1, sp, #4	; 0x4
  4e5ce0:	e28d3024 	add	r3, sp, #36	; 0x24
  4e5ce4:	edd07a01 	flds	s15, [r0, #4]
  4e5ce8:	eec77aa8 	fdivs	s15, s15, s17
  4e5cec:	e5940184 	ldr	r0, [r4, #388]
  4e5cf0:	ed8d8a0c 	fsts	s16, [sp, #48]
  4e5cf4:	e58d3008 	str	r3, [sp, #8]
  4e5cf8:	edcd7a0d 	fsts	s15, [sp, #52]
  4e5cfc:	eb120ef8 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4e5d00:	e1a00007 	mov	r0, r7
  4e5d04:	e28dd050 	add	sp, sp, #80	; 0x50
  4e5d08:	ecbd8b02 	vldmia	sp!, {d8}
  4e5d0c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4e5d10:	e2860008 	add	r0, r6, #8	; 0x8
  4e5d14:	e3e01000 	mvn	r1, #0	; 0x0
  4e5d18:	eb1e7870 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4e5d1c:	e3500000 	cmp	r0, #0	; 0x0
  4e5d20:	caffff9c 	bgt	4e5b98 <_ZN10Helicopter13grabSceneNodeEiPPPvb+0xfc>
  4e5d24:	e1a00006 	mov	r0, r6
  4e5d28:	e3a01000 	mov	r1, #0	; 0x0
  4e5d2c:	ebfa9993 	bl	38c380 <_Z10CustomFreePvi>
  4e5d30:	eaffff98 	b	4e5b98 <_ZN10Helicopter13grabSceneNodeEiPPPvb+0xfc>
  4e5d34:	00000000 	.word	0x00000000
  4e5d38:	3e4ccccd 	.word	0x3e4ccccd
  4e5d3c:	42c80000 	.word	0x42c80000
  4e5d40:	0099f9d4 	.word	0x0099f9d4
  4e5d44:	0085d8d8 	.word	0x0085d8d8
  4e5d48:	000041b8 	.word	0x000041b8
  4e5d4c:	000026a0 	.word	0x000026a0
  4e5d50:	0000084c 	.word	0x0000084c
