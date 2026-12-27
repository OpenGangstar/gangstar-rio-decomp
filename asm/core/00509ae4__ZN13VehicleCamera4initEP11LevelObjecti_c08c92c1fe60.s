/* _ZN13VehicleCamera4initEP11LevelObjecti
 * VehicleCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8864
 * Address: 0x00509ae4  Size: 0x29c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8864
 * Status: analysis listing
 */

00509ae4 <_ZN13VehicleCamera4initEP11LevelObjecti>:
  509ae4:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  509ae8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  509aec:	e1a04000 	mov	r4, r0
  509af0:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  509af4:	e3a02000 	mov	r2, #0	; 0x0
  509af8:	ebffdd45 	bl	501014 <_ZN6Camera4initEP11LevelObjecti>
  509afc:	e5946004 	ldr	r6, [r4, #4]
  509b00:	e3a08000 	mov	r8, #0	; 0x0
  509b04:	e59f5260 	ldr	r5, [pc, #608]	; 509d6c <_ZN13VehicleCamera4initEP11LevelObjecti+0x288>
  509b08:	e1560008 	cmp	r6, r8
  509b0c:	e5c48020 	strb	r8, [r4, #32]
  509b10:	e08f5005 	add	r5, pc, r5
  509b14:	e5c4806c 	strb	r8, [r4, #108]
  509b18:	e5c4806d 	strb	r8, [r4, #109]
  509b1c:	0a000088 	beq	509d44 <_ZN13VehicleCamera4initEP11LevelObjecti+0x260>
  509b20:	e5963024 	ldr	r3, [r6, #36]
  509b24:	e1530008 	cmp	r3, r8
  509b28:	0a000085 	beq	509d44 <_ZN13VehicleCamera4initEP11LevelObjecti+0x260>
  509b2c:	e596069c 	ldr	r0, [r6, #1692]
  509b30:	ee070a90 	fmsr	s15, r0
  509b34:	eef87ae7 	fsitos	s15, s15
  509b38:	e59f3230 	ldr	r3, [pc, #560]	; 509d70 <_ZN13VehicleCamera4initEP11LevelObjecti+0x28c>
  509b3c:	e28da004 	add	sl, sp, #4	; 0x4
  509b40:	e5cd8044 	strb	r8, [sp, #68]
  509b44:	e1a0000a 	mov	r0, sl
  509b48:	e28d7084 	add	r7, sp, #132	; 0x84
  509b4c:	e7953003 	ldr	r3, [r5, r3]
  509b50:	edc37a00 	fsts	s15, [r3]
  509b54:	ebfbac8d 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  509b58:	e5cd8044 	strb	r8, [sp, #68]
  509b5c:	e59636a8 	ldr	r3, [r6, #1704]
  509b60:	e1a0100a 	mov	r1, sl
  509b64:	e2633000 	rsb	r3, r3, #0	; 0x0
  509b68:	ee073a90 	fmsr	s15, r3
  509b6c:	eef87ae7 	fsitos	s15, s15
  509b70:	e59f31fc 	ldr	r3, [pc, #508]	; 509d74 <_ZN13VehicleCamera4initEP11LevelObjecti+0x290>
  509b74:	e7952003 	ldr	r2, [r5, r3]
  509b78:	e59f31f8 	ldr	r3, [pc, #504]	; 509d78 <_ZN13VehicleCamera4initEP11LevelObjecti+0x294>
  509b7c:	edcd7a0e 	fsts	s15, [sp, #56]
  509b80:	eeb17a67 	fnegs	s14, s15
  509b84:	e59606a4 	ldr	r0, [r6, #1700]
  509b88:	ee070a90 	fmsr	s15, r0
  509b8c:	e7953003 	ldr	r3, [r5, r3]
  509b90:	eef87ae7 	fsitos	s15, s15
  509b94:	ed827a00 	fsts	s14, [r2]
  509b98:	edc37a00 	fsts	s15, [r3]
  509b9c:	e5943040 	ldr	r3, [r4, #64]
  509ba0:	edcd7a0f 	fsts	s15, [sp, #60]
  509ba4:	e5930000 	ldr	r0, [r3]
  509ba8:	eb0638a5 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  509bac:	e5968024 	ldr	r8, [r6, #36]
  509bb0:	e5942040 	ldr	r2, [r4, #64]
  509bb4:	e1a00007 	mov	r0, r7
  509bb8:	e5983000 	ldr	r3, [r8]
  509bbc:	e5921000 	ldr	r1, [r2]
  509bc0:	e593a070 	ldr	sl, [r3, #112]
  509bc4:	eb004e8c 	bl	51d5fc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2740>
  509bc8:	e1a00008 	mov	r0, r8
  509bcc:	e1a01007 	mov	r1, r7
  509bd0:	e12fff3a 	blx	sl
  509bd4:	e59d3084 	ldr	r3, [sp, #132]
  509bd8:	e3530000 	cmp	r3, #0	; 0x0
  509bdc:	0a000003 	beq	509bf0 <_ZN13VehicleCamera4initEP11LevelObjecti+0x10c>
  509be0:	e5932000 	ldr	r2, [r3]
  509be4:	e512000c 	ldr	r0, [r2, #-12]
  509be8:	e0830000 	add	r0, r3, r0
  509bec:	ebf9fe7a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  509bf0:	e5943004 	ldr	r3, [r4, #4]
  509bf4:	e3a01001 	mov	r1, #1	; 0x1
  509bf8:	e5930024 	ldr	r0, [r3, #36]
  509bfc:	eb063c3f 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  509c00:	e28d0078 	add	r0, sp, #120	; 0x78
  509c04:	e5941040 	ldr	r1, [r4, #64]
  509c08:	ebfa1a69 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  509c0c:	eddd7a20 	flds	s15, [sp, #128]
  509c10:	edc47a16 	fsts	s15, [r4, #88]
  509c14:	e59636a0 	ldr	r3, [r6, #1696]
  509c18:	ee083a10 	fmsr	s16, r3
  509c1c:	eeb88ac8 	fsitos	s16, s16
  509c20:	e596669c 	ldr	r6, [r6, #1692]
  509c24:	ee076a10 	fmsr	s14, r6
  509c28:	e59f314c 	ldr	r3, [pc, #332]	; 509d7c <_ZN13VehicleCamera4initEP11LevelObjecti+0x298>
  509c2c:	e7953003 	ldr	r3, [r5, r3]
  509c30:	ee687a08 	fmuls	s15, s16, s16
  509c34:	ed838a00 	fsts	s16, [r3]
  509c38:	eeb87ac7 	fsitos	s14, s14
  509c3c:	ee577a07 	fmscs	s15, s14, s14
  509c40:	eeb76ae7 	fcvtds	d6, s15
  509c44:	eeb17bc6 	fsqrtd	d7, d6
  509c48:	eeb47b47 	fcmpd	d7, d7
  509c4c:	eef1fa10 	fmstat
  509c50:	1a000040 	bne	509d58 <_ZN13VehicleCamera4initEP11LevelObjecti+0x274>
  509c54:	eef78bc7 	fcvtsd	s17, d7
  509c58:	e28d506c 	add	r5, sp, #108	; 0x6c
  509c5c:	e5941040 	ldr	r1, [r4, #64]
  509c60:	e1a00005 	mov	r0, r5
  509c64:	ebfe73ea 	bl	4a6c14 <_ZNK6Camera6LookAt8getFrontEv>
  509c68:	e1a00005 	mov	r0, r5
  509c6c:	ed9f9a3d 	flds	s18, [pc, #244]
  509c70:	ed8d9a1d 	fsts	s18, [sp, #116]
  509c74:	ebfbaad7 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  509c78:	ed9d7a1b 	flds	s14, [sp, #108]
  509c7c:	eddd7a1c 	flds	s15, [sp, #112]
  509c80:	e28d0060 	add	r0, sp, #96	; 0x60
  509c84:	e5941040 	ldr	r1, [r4, #64]
  509c88:	eef06a49 	fcpys	s13, s18
  509c8c:	ee486a87 	fmacs	s13, s17, s14
  509c90:	ee089aa7 	fmacs	s18, s17, s15
  509c94:	eeb07a66 	fcpys	s14, s13
  509c98:	eddd6a1d 	flds	s13, [sp, #116]
  509c9c:	ed849a14 	fsts	s18, [r4, #80]
  509ca0:	ee088aa6 	fmacs	s16, s17, s13
  509ca4:	ed847a13 	fsts	s14, [r4, #76]
  509ca8:	ed848a15 	fsts	s16, [r4, #84]
  509cac:	ebfa1a40 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  509cb0:	edd47a13 	flds	s15, [r4, #76]
  509cb4:	eddd6a18 	flds	s13, [sp, #96]
  509cb8:	ee766aa7 	fadds	s13, s13, s15
  509cbc:	ed947a14 	flds	s14, [r4, #80]
  509cc0:	edd47a15 	flds	s15, [r4, #84]
  509cc4:	ed9d6a19 	flds	s12, [sp, #100]
  509cc8:	e28d1054 	add	r1, sp, #84	; 0x54
  509ccc:	e1a00004 	mov	r0, r4
  509cd0:	ee367a07 	fadds	s14, s12, s14
  509cd4:	edcd6a15 	fsts	s13, [sp, #84]
  509cd8:	eddd6a1a 	flds	s13, [sp, #104]
  509cdc:	ee767aa7 	fadds	s15, s13, s15
  509ce0:	ed8d7a16 	fsts	s14, [sp, #88]
  509ce4:	edcd7a17 	fsts	s15, [sp, #92]
  509ce8:	ebffdcef 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  509cec:	e5943000 	ldr	r3, [r4]
  509cf0:	e1a00004 	mov	r0, r4
  509cf4:	e1a0e00f 	mov	lr, pc
  509cf8:	e593f008 	ldr	pc, [r3, #8]
  509cfc:	e5941040 	ldr	r1, [r4, #64]
  509d00:	e1a05000 	mov	r5, r0
  509d04:	e28d0048 	add	r0, sp, #72	; 0x48
  509d08:	ebfa1a29 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  509d0c:	ed9d7a13 	flds	s14, [sp, #76]
  509d10:	edd55a02 	flds	s11, [r5, #8]
  509d14:	eddd7a12 	flds	s15, [sp, #72]
  509d18:	edd56a00 	flds	s13, [r5]
  509d1c:	ed956a01 	flds	s12, [r5, #4]
  509d20:	ee767ae7 	fsubs	s15, s13, s15
  509d24:	e284005c 	add	r0, r4, #92	; 0x5c
  509d28:	ee366a47 	fsubs	s12, s12, s14
  509d2c:	ed9d7a14 	flds	s14, [sp, #80]
  509d30:	edc47a17 	fsts	s15, [r4, #92]
  509d34:	ee357ac7 	fsubs	s14, s11, s14
  509d38:	ed846a18 	fsts	s12, [r4, #96]
  509d3c:	ed847a19 	fsts	s14, [r4, #100]
  509d40:	ebfbaaa4 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  509d44:	eddf7a07 	flds	s15, [pc, #28]
  509d48:	edc47a12 	fsts	s15, [r4, #72]
  509d4c:	e28dd08c 	add	sp, sp, #140	; 0x8c
  509d50:	ecbd8b04 	vldmia	sp!, {d8-d9}
  509d54:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  509d58:	ec510b16 	vmov	r0, r1, d6
  509d5c:	ebf99ae1 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  509d60:	ec410b17 	vmov	d7, r0, r1
  509d64:	eaffffba 	b	509c54 <_ZN13VehicleCamera4initEP11LevelObjecti+0x170>
  509d68:	00000000 	.word	0x00000000
  509d6c:	0097b994 	.word	0x0097b994
  509d70:	00000bb0 	.word	0x00000bb0
  509d74:	0000359c 	.word	0x0000359c
  509d78:	000019bc 	.word	0x000019bc
  509d7c:	00002b4c 	.word	0x00002b4c
