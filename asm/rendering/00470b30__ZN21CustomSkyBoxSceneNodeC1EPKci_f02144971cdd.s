/* _ZN21CustomSkyBoxSceneNodeC1EPKci
 * CustomSkyBoxSceneNode::CustomSkyBoxSceneNode(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15382
 * Address: 0x00470b30  Size: 0x1b40
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 15382
 * Status: analysis listing
 */

00470b30 <_ZN21CustomSkyBoxSceneNodeC1EPKci>:
  470b30:	e59f33cc 	ldr	r3, [pc, #972]	; 470f04 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3d4>
  470b34:	eeb77a00 	fconsts	s14, #112
  470b38:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  470b3c:	ed2d8b02 	vstmdb	sp!, {d8}
  470b40:	e59f83c0 	ldr	r8, [pc, #960]	; 470f08 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3d8>
  470b44:	eddf7aeb 	flds	s15, [pc, #940]
  470b48:	e24ddf61 	sub	sp, sp, #388	; 0x184
  470b4c:	e08f3003 	add	r3, pc, r3
  470b50:	e59fe3b4 	ldr	lr, [pc, #948]	; 470f0c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3dc>
  470b54:	e2807f67 	add	r7, r0, #412	; 0x19c
  470b58:	e58d3020 	str	r3, [sp, #32]
  470b5c:	e3a05000 	mov	r5, #0	; 0x0
  470b60:	e58d803c 	str	r8, [sp, #60]
  470b64:	e1a0b001 	mov	fp, r1
  470b68:	e7936008 	ldr	r6, [r3, r8]
  470b6c:	e1a04000 	mov	r4, r0
  470b70:	e59d8020 	ldr	r8, [sp, #32]
  470b74:	e59f3394 	ldr	r3, [pc, #916]	; 470f10 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3e0>
  470b78:	e5966000 	ldr	r6, [r6]
  470b7c:	e798e00e 	ldr	lr, [r8, lr]
  470b80:	e798c003 	ldr	ip, [r8, r3]
  470b84:	e28d3090 	add	r3, sp, #144	; 0x90
  470b88:	e5875004 	str	r5, [r7, #4]
  470b8c:	e28ee008 	add	lr, lr, #8	; 0x8
  470b90:	e28c1004 	add	r1, ip, #4	; 0x4
  470b94:	e580e19c 	str	lr, [r0, #412]
  470b98:	e59c8018 	ldr	r8, [ip, #24]
  470b9c:	e28d70f8 	add	r7, sp, #248	; 0xf8
  470ba0:	e58d617c 	str	r6, [sp, #380]
  470ba4:	e2806f61 	add	r6, r0, #388	; 0x184
  470ba8:	e59cc01c 	ldr	ip, [ip, #28]
  470bac:	e5808000 	str	r8, [r0]
  470bb0:	e518e00c 	ldr	lr, [r8, #-12]
  470bb4:	ed8d7a23 	fsts	s14, [sp, #140]
  470bb8:	edcd7a1f 	fsts	s15, [sp, #124]
  470bbc:	e780c00e 	str	ip, [r0, lr]
  470bc0:	ed8d7a20 	fsts	s14, [sp, #128]
  470bc4:	ed8d7a21 	fsts	s14, [sp, #132]
  470bc8:	ed8d7a22 	fsts	s14, [sp, #136]
  470bcc:	e28dc074 	add	ip, sp, #116	; 0x74
  470bd0:	edcd7a24 	fsts	s15, [sp, #144]
  470bd4:	e58dc000 	str	ip, [sp]
  470bd8:	edcd7a25 	fsts	s15, [sp, #148]
  470bdc:	e28dc084 	add	ip, sp, #132	; 0x84
  470be0:	edcd7a26 	fsts	s15, [sp, #152]
  470be4:	e58dc004 	str	ip, [sp, #4]
  470be8:	edcd7a1d 	fsts	s15, [sp, #116]
  470bec:	edcd7a1e 	fsts	s15, [sp, #120]
  470bf0:	eb089957 	bl	697154 <_ZN6glitch5scene10ISceneNodeC2EiRKNS_4core8vector3dIfEERKNS2_10quaternionES6_>
  470bf4:	eddf7ac0 	flds	s15, [pc, #768]
  470bf8:	edc47a54 	fsts	s15, [r4, #336]
  470bfc:	edc47a52 	fsts	s15, [r4, #328]
  470c00:	e59f230c 	ldr	r2, [pc, #780]	; 470f14 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3e4>
  470c04:	e59dc020 	ldr	ip, [sp, #32]
  470c08:	edc47a53 	fsts	s15, [r4, #332]
  470c0c:	e59f3304 	ldr	r3, [pc, #772]	; 470f18 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3e8>
  470c10:	eddf7aba 	flds	s15, [pc, #744]
  470c14:	e59f1300 	ldr	r1, [pc, #768]	; 470f1c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3ec>
  470c18:	edc47a57 	fsts	s15, [r4, #348]
  470c1c:	e79c2002 	ldr	r2, [ip, r2]
  470c20:	edc47a55 	fsts	s15, [r4, #340]
  470c24:	e79c3003 	ldr	r3, [ip, r3]
  470c28:	edc47a56 	fsts	s15, [r4, #344]
  470c2c:	e79c1001 	ldr	r1, [ip, r1]
  470c30:	e5845108 	str	r5, [r4, #264]
  470c34:	e2830f49 	add	r0, r3, #292	; 0x124
  470c38:	e584510c 	str	r5, [r4, #268]
  470c3c:	e281100c 	add	r1, r1, #12	; 0xc
  470c40:	e584019c 	str	r0, [r4, #412]
  470c44:	e283301c 	add	r3, r3, #28	; 0x1c
  470c48:	e5841198 	str	r1, [r4, #408]
  470c4c:	e1a00004 	mov	r0, r4
  470c50:	e5843000 	str	r3, [r4]
  470c54:	e3073abc 	movw	r3, #31420	; 0x7abc
  470c58:	e5845130 	str	r5, [r4, #304]
  470c5c:	e3403001 	movt	r3, #1	; 0x1
  470c60:	e5845134 	str	r5, [r4, #308]
  470c64:	e1a01005 	mov	r1, r5
  470c68:	e5845138 	str	r5, [r4, #312]
  470c6c:	e584513c 	str	r5, [r4, #316]
  470c70:	e5845140 	str	r5, [r4, #320]
  470c74:	e5845144 	str	r5, [r4, #324]
  470c78:	e5845160 	str	r5, [r4, #352]
  470c7c:	e5845164 	str	r5, [r4, #356]
  470c80:	e5845168 	str	r5, [r4, #360]
  470c84:	e584516c 	str	r5, [r4, #364]
  470c88:	e5845170 	str	r5, [r4, #368]
  470c8c:	e5845174 	str	r5, [r4, #372]
  470c90:	e5845178 	str	r5, [r4, #376]
  470c94:	e584517c 	str	r5, [r4, #380]
  470c98:	e5845184 	str	r5, [r4, #388]
  470c9c:	e5922000 	ldr	r2, [r2]
  470ca0:	e7923003 	ldr	r3, [r2, r3]
  470ca4:	e5933008 	ldr	r3, [r3, #8]
  470ca8:	e58d301c 	str	r3, [sp, #28]
  470cac:	e5c45194 	strb	r5, [r4, #404]
  470cb0:	eb089f11 	bl	6988fc <_ZN6glitch5scene10ISceneNode19setAutomaticCullingENS0_14E_CULLING_TYPEE>
  470cb4:	e59f1264 	ldr	r1, [pc, #612]	; 470f20 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3f0>
  470cb8:	e1a02005 	mov	r2, r5
  470cbc:	e1a00007 	mov	r0, r7
  470cc0:	e08f1001 	add	r1, pc, r1
  470cc4:	ebfc8187 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  470cc8:	e1a00006 	mov	r0, r6
  470ccc:	e1a01007 	mov	r1, r7
  470cd0:	ebfe163f 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  470cd4:	e59d30f8 	ldr	r3, [sp, #248]
  470cd8:	e1530005 	cmp	r3, r5
  470cdc:	0a000003 	beq	470cf0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1c0>
  470ce0:	e5932000 	ldr	r2, [r3]
  470ce4:	e512000c 	ldr	r0, [r2, #-12]
  470ce8:	e0830000 	add	r0, r3, r0
  470cec:	ebfc623a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  470cf0:	e1a00004 	mov	r0, r4
  470cf4:	e1a01006 	mov	r1, r6
  470cf8:	eb089cd5 	bl	698054 <_ZN6glitch5scene10ISceneNode8addChildERKN5boost13intrusive_ptrIS1_EE>
  470cfc:	e59f3220 	ldr	r3, [pc, #544]	; 470f24 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3f4>
  470d00:	e59d0020 	ldr	r0, [sp, #32]
  470d04:	e7903003 	ldr	r3, [r0, r3]
  470d08:	e5d33000 	ldrb	r3, [r3]
  470d0c:	e3530000 	cmp	r3, #0	; 0x0
  470d10:	1a000380 	bne	471b18 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xfe8>
  470d14:	e5941184 	ldr	r1, [r4, #388]
  470d18:	e3510000 	cmp	r1, #0	; 0x0
  470d1c:	0a0003f9 	beq	471d08 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x11d8>
  470d20:	e59f2200 	ldr	r2, [pc, #512]	; 470f28 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3f8>
  470d24:	e28d00e0 	add	r0, sp, #224	; 0xe0
  470d28:	e08f2002 	add	r2, pc, r2
  470d2c:	eb089f23 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  470d30:	e59d30e0 	ldr	r3, [sp, #224]
  470d34:	e3530000 	cmp	r3, #0	; 0x0
  470d38:	e5843168 	str	r3, [r4, #360]
  470d3c:	0a000003 	beq	470d50 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x220>
  470d40:	e5932000 	ldr	r2, [r3]
  470d44:	e512000c 	ldr	r0, [r2, #-12]
  470d48:	e0830000 	add	r0, r3, r0
  470d4c:	ebfc6222 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  470d50:	e3a01000 	mov	r1, #0	; 0x0
  470d54:	e5940168 	ldr	r0, [r4, #360]
  470d58:	e1a02001 	mov	r2, r1
  470d5c:	e2849f43 	add	r9, r4, #268	; 0x10c
  470d60:	ebfcdf32 	bl	3a8a30 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij>
  470d64:	e3a01000 	mov	r1, #0	; 0x0
  470d68:	e1a00009 	mov	r0, r9
  470d6c:	eb007dcd 	bl	4904a8 <_ZN5boost13intrusive_ptrI11MyBillboardEaSEPS1_>
  470d70:	e5943168 	ldr	r3, [r4, #360]
  470d74:	e28d00dc 	add	r0, sp, #220	; 0xdc
  470d78:	e1a01003 	mov	r1, r3
  470d7c:	e5933000 	ldr	r3, [r3]
  470d80:	e1a0e00f 	mov	lr, pc
  470d84:	e593f0f8 	ldr	pc, [r3, #248]
  470d88:	e59d30dc 	ldr	r3, [sp, #220]
  470d8c:	e3530000 	cmp	r3, #0	; 0x0
  470d90:	0a000487 	beq	471fb4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1484>
  470d94:	e1a01003 	mov	r1, r3
  470d98:	e28d00d8 	add	r0, sp, #216	; 0xd8
  470d9c:	e5933000 	ldr	r3, [r3]
  470da0:	e3a02000 	mov	r2, #0	; 0x0
  470da4:	e1a0e00f 	mov	lr, pc
  470da8:	e593f014 	ldr	pc, [r3, #20]
  470dac:	e59d30d8 	ldr	r3, [sp, #216]
  470db0:	e3530000 	cmp	r3, #0	; 0x0
  470db4:	0a000488 	beq	471fdc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x14ac>
  470db8:	e3a02001 	mov	r2, #1	; 0x1
  470dbc:	e5c32029 	strb	r2, [r3, #41]
  470dc0:	e59d00d8 	ldr	r0, [sp, #216]
  470dc4:	e3500000 	cmp	r0, #0	; 0x0
  470dc8:	0a000000 	beq	470dd0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x2a0>
  470dcc:	ebfc6202 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  470dd0:	e59d00dc 	ldr	r0, [sp, #220]
  470dd4:	e3500000 	cmp	r0, #0	; 0x0
  470dd8:	0a000000 	beq	470de0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x2b0>
  470ddc:	ebfc61fe 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  470de0:	e2845f42 	add	r5, r4, #264	; 0x108
  470de4:	eddf7a43 	flds	s15, [pc, #268]
  470de8:	e1a00005 	mov	r0, r5
  470dec:	edc47a63 	fsts	s15, [r4, #396]
  470df0:	edc47a55 	fsts	s15, [r4, #340]
  470df4:	edc47a56 	fsts	s15, [r4, #344]
  470df8:	edc47a57 	fsts	s15, [r4, #348]
  470dfc:	edc47a52 	fsts	s15, [r4, #328]
  470e00:	edc47a53 	fsts	s15, [r4, #332]
  470e04:	edc47a54 	fsts	s15, [r4, #336]
  470e08:	edc47a64 	fsts	s15, [r4, #400]
  470e0c:	e3a01000 	mov	r1, #0	; 0x0
  470e10:	eb007da4 	bl	4904a8 <_ZN5boost13intrusive_ptrI11MyBillboardEaSEPS1_>
  470e14:	e35b0000 	cmp	fp, #0	; 0x0
  470e18:	0a000005 	beq	470e34 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x304>
  470e1c:	e594316c 	ldr	r3, [r4, #364]
  470e20:	e3530000 	cmp	r3, #0	; 0x0
  470e24:	0a000002 	beq	470e34 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x304>
  470e28:	e1a0100b 	mov	r1, fp
  470e2c:	e1a00004 	mov	r0, r4
  470e30:	eb000776 	bl	472c10 <_ZN21CustomSkyBoxSceneNode6setTexEPKc>
  470e34:	e59f30f0 	ldr	r3, [pc, #240]	; 470f2c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3fc>
  470e38:	e59d1020 	ldr	r1, [sp, #32]
  470e3c:	e7913003 	ldr	r3, [r1, r3]
  470e40:	e5d33000 	ldrb	r3, [r3]
  470e44:	e3530000 	cmp	r3, #0	; 0x0
  470e48:	1a000328 	bne	471af0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xfc0>
  470e4c:	e59f30dc 	ldr	r3, [pc, #220]	; 470f30 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x400>
  470e50:	e59d2020 	ldr	r2, [sp, #32]
  470e54:	e7923003 	ldr	r3, [r2, r3]
  470e58:	e5d33000 	ldrb	r3, [r3]
  470e5c:	e3530000 	cmp	r3, #0	; 0x0
  470e60:	1a000318 	bne	471ac8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xf98>
  470e64:	e5942168 	ldr	r2, [r4, #360]
  470e68:	e3a03000 	mov	r3, #0	; 0x0
  470e6c:	e28d00d4 	add	r0, sp, #212	; 0xd4
  470e70:	e584312c 	str	r3, [r4, #300]
  470e74:	e5843110 	str	r3, [r4, #272]
  470e78:	e1a01002 	mov	r1, r2
  470e7c:	e5843114 	str	r3, [r4, #276]
  470e80:	e5843118 	str	r3, [r4, #280]
  470e84:	e584311c 	str	r3, [r4, #284]
  470e88:	e5843120 	str	r3, [r4, #288]
  470e8c:	e5843124 	str	r3, [r4, #292]
  470e90:	e5843128 	str	r3, [r4, #296]
  470e94:	e5923000 	ldr	r3, [r2]
  470e98:	e1a0e00f 	mov	lr, pc
  470e9c:	e593f0f8 	ldr	pc, [r3, #248]
  470ea0:	e59d30d4 	ldr	r3, [sp, #212]
  470ea4:	e3530000 	cmp	r3, #0	; 0x0
  470ea8:	0a000455 	beq	472004 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x14d4>
  470eac:	e1a01003 	mov	r1, r3
  470eb0:	e28d00d0 	add	r0, sp, #208	; 0xd0
  470eb4:	e5933000 	ldr	r3, [r3]
  470eb8:	e3a02000 	mov	r2, #0	; 0x0
  470ebc:	e1a0e00f 	mov	lr, pc
  470ec0:	e593f014 	ldr	pc, [r3, #20]
  470ec4:	e59d30d0 	ldr	r3, [sp, #208]
  470ec8:	e3530000 	cmp	r3, #0	; 0x0
  470ecc:	0a0003ae 	beq	471d8c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x125c>
  470ed0:	e5930008 	ldr	r0, [r3, #8]
  470ed4:	e3500000 	cmp	r0, #0	; 0x0
  470ed8:	e58d00cc 	str	r0, [sp, #204]
  470edc:	0a000415 	beq	471f38 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1408>
  470ee0:	e3a01001 	mov	r1, #1	; 0x1
  470ee4:	ebfc5755 	bl	386c40 <__aeabi_uwrite8+0x610>
  470ee8:	e59d00cc 	ldr	r0, [sp, #204]
  470eec:	e3500000 	cmp	r0, #0	; 0x0
  470ef0:	0a000410 	beq	471f38 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1408>
  470ef4:	ea000041 	b	471000 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4d0>
  470ef8:	00000000 	.word	0x00000000
  470efc:	7f7fffff 	.word	0x7f7fffff
  470f00:	ff7fffff 	.word	0xff7fffff
  470f04:	00a14958 	.word	0x00a14958
  470f08:	00004038 	.word	0x00004038
  470f0c:	00002b58 	.word	0x00002b58
  470f10:	00001c58 	.word	0x00001c58
  470f14:	000047e0 	.word	0x000047e0
  470f18:	000011dc 	.word	0x000011dc
  470f1c:	000041b8 	.word	0x000041b8
  470f20:	008c74c0 	.word	0x008c74c0
  470f24:	0000304c 	.word	0x0000304c
  470f28:	008c7490 	.word	0x008c7490
  470f2c:	00000ae0 	.word	0x00000ae0
  470f30:	00002880 	.word	0x00002880
  470f34:	008b8d0c 	.word	0x008b8d0c
  470f38:	008c858c 	.word	0x008c858c
  470f3c:	008b8d20 	.word	0x008b8d20
  470f40:	008c6e60 	.word	0x008c6e60
  470f44:	008b88e0 	.word	0x008b88e0
  470f48:	008c8344 	.word	0x008c8344
  470f4c:	008c83e4 	.word	0x008c83e4
  470f50:	008b8904 	.word	0x008b8904
  470f54:	008b88bc 	.word	0x008b88bc
  470f58:	008b8814 	.word	0x008b8814
  470f5c:	008b8704 	.word	0x008b8704
  470f60:	008c7ff0 	.word	0x008c7ff0
  470f64:	008b8738 	.word	0x008b8738
  470f68:	008b85a4 	.word	0x008b85a4
  470f6c:	008c80a4 	.word	0x008c80a4
  470f70:	008b85c0 	.word	0x008b85c0
  470f74:	008c8000 	.word	0x008c8000
  470f78:	008b8578 	.word	0x008b8578
  470f7c:	008b84d0 	.word	0x008b84d0
  470f80:	008b8464 	.word	0x008b8464
  470f84:	008c7d50 	.word	0x008c7d50
  470f88:	008b8498 	.word	0x008b8498
  470f8c:	008c66fc 	.word	0x008c66fc
  470f90:	008c66c4 	.word	0x008c66c4
  470f94:	008c666c 	.word	0x008c666c
  470f98:	008c6640 	.word	0x008c6640
  470f9c:	008b81f4 	.word	0x008b81f4
  470fa0:	008c76d0 	.word	0x008c76d0
  470fa4:	008c7948 	.word	0x008c7948
  470fa8:	008c76cc 	.word	0x008c76cc
  470fac:	008b8200 	.word	0x008b8200
  470fb0:	437f0000 	.word	0x437f0000
  470fb4:	008b807c 	.word	0x008b807c
  470fb8:	008c77e4 	.word	0x008c77e4
  470fbc:	008b80b0 	.word	0x008b80b0
  470fc0:	008b8024 	.word	0x008b8024
  470fc4:	008c7910 	.word	0x008c7910
  470fc8:	008b8058 	.word	0x008b8058
  470fcc:	008b7ff8 	.word	0x008b7ff8
  470fd0:	008c7b04 	.word	0x008c7b04
  470fd4:	008b802c 	.word	0x008b802c
  470fd8:	008b7e4c 	.word	0x008b7e4c
  470fdc:	008c76e0 	.word	0x008c76e0
  470fe0:	008b7e80 	.word	0x008b7e80
  470fe4:	008b7e24 	.word	0x008b7e24
  470fe8:	008c76b8 	.word	0x008c76b8
  470fec:	008b7e58 	.word	0x008b7e58
  470ff0:	008b7dfc 	.word	0x008b7dfc
  470ff4:	008c76e8 	.word	0x008c76e8
  470ff8:	008b7e30 	.word	0x008b7e30
  470ffc:	008b7dd0 	.word	0x008b7dd0
  471000:	e5903010 	ldr	r3, [r0, #16]
  471004:	e3a01012 	mov	r1, #18	; 0x12
  471008:	e2802014 	add	r2, r0, #20	; 0x14
  47100c:	e28d604c 	add	r6, sp, #76	; 0x4c
  471010:	eb0b38e1 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  471014:	e59d00cc 	ldr	r0, [sp, #204]
  471018:	e3a03000 	mov	r3, #0	; 0x0
  47101c:	e58d3060 	str	r3, [sp, #96]
  471020:	e1500003 	cmp	r0, r3
  471024:	e58d3050 	str	r3, [sp, #80]
  471028:	e58d3054 	str	r3, [sp, #84]
  47102c:	e2863004 	add	r3, r6, #4	; 0x4
  471030:	e58d305c 	str	r3, [sp, #92]
  471034:	e58d3058 	str	r3, [sp, #88]
  471038:	0a0003c8 	beq	471f60 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1430>
  47103c:	e3a01000 	mov	r1, #0	; 0x0
  471040:	e2802014 	add	r2, r0, #20	; 0x14
  471044:	e5903010 	ldr	r3, [r0, #16]
  471048:	eb0b38d3 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  47104c:	e58d002c 	str	r0, [sp, #44]
  471050:	e5900000 	ldr	r0, [r0]
  471054:	e3500000 	cmp	r0, #0	; 0x0
  471058:	0a0003ca 	beq	471f88 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1458>
  47105c:	e3a02000 	mov	r2, #0	; 0x0
  471060:	e3e03000 	mvn	r3, #0	; 0x0
  471064:	e3a01005 	mov	r1, #5	; 0x5
  471068:	e3a05000 	mov	r5, #0	; 0x0
  47106c:	eb0b4044 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  471070:	e59d802c 	ldr	r8, [sp, #44]
  471074:	e51f2148 	ldr	r2, [pc, #-328]	; 470f34 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x404>
  471078:	ed1f8a34 	flds	s16, [pc, #-208]
  47107c:	e59d702c 	ldr	r7, [sp, #44]
  471080:	e5983004 	ldr	r3, [r8, #4]
  471084:	e28d8064 	add	r8, sp, #100	; 0x64
  471088:	e08f2002 	add	r2, pc, r2
  47108c:	e288c004 	add	ip, r8, #4	; 0x4
  471090:	e58d201c 	str	r2, [sp, #28]
  471094:	e1a0a008 	mov	sl, r8
  471098:	e51f2168 	ldr	r2, [pc, #-360]	; 470f38 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x408>
  47109c:	e58dc030 	str	ip, [sp, #48]
  4710a0:	e08f2002 	add	r2, pc, r2
  4710a4:	e58d2024 	str	r2, [sp, #36]
  4710a8:	e51f2174 	ldr	r2, [pc, #-372]	; 470f3c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x40c>
  4710ac:	e58d4034 	str	r4, [sp, #52]
  4710b0:	e08f2002 	add	r2, pc, r2
  4710b4:	e58d2028 	str	r2, [sp, #40]
  4710b8:	e0803003 	add	r3, r0, r3
  4710bc:	e58d3038 	str	r3, [sp, #56]
  4710c0:	e1a08003 	mov	r8, r3
  4710c4:	e59d30cc 	ldr	r3, [sp, #204]
  4710c8:	e3530000 	cmp	r3, #0	; 0x0
  4710cc:	0a000056 	beq	47122c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x6fc>
  4710d0:	e5933008 	ldr	r3, [r3, #8]
  4710d4:	e1530005 	cmp	r3, r5
  4710d8:	9a00005c 	bls	471250 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x720>
  4710dc:	e1d730be 	ldrh	r3, [r7, #14]
  4710e0:	e286b004 	add	fp, r6, #4	; 0x4
  4710e4:	e59d2054 	ldr	r2, [sp, #84]
  4710e8:	e0238593 	mla	r3, r3, r5, r8
  4710ec:	edd37a02 	flds	s15, [r3, #8]
  4710f0:	ee677a88 	fmuls	s15, s15, s16
  4710f4:	e3520000 	cmp	r2, #0	; 0x0
  4710f8:	eefc7ae7 	ftouizs	s15, s15
  4710fc:	ee173a90 	fmrs	r3, s15
  471100:	0a000006 	beq	471120 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x5f0>
  471104:	e5921010 	ldr	r1, [r2, #16]
  471108:	e1530001 	cmp	r3, r1
  47110c:	91a0b002 	movls	fp, r2
  471110:	8592200c 	ldrhi	r2, [r2, #12]
  471114:	95922008 	ldrls	r2, [r2, #8]
  471118:	e3520000 	cmp	r2, #0	; 0x0
  47111c:	1afffff8 	bne	471104 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x5d4>
  471120:	e2862004 	add	r2, r6, #4	; 0x4
  471124:	e1a0400b 	mov	r4, fp
  471128:	e15b0002 	cmp	fp, r2
  47112c:	0a000002 	beq	47113c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x60c>
  471130:	e59b2010 	ldr	r2, [fp, #16]
  471134:	e1530002 	cmp	r3, r2
  471138:	2a00002e 	bcs	4711f8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x6c8>
  47113c:	e2862004 	add	r2, r6, #4	; 0x4
  471140:	e3a01000 	mov	r1, #0	; 0x0
  471144:	e15b0002 	cmp	fp, r2
  471148:	e58d3064 	str	r3, [sp, #100]
  47114c:	e58d1068 	str	r1, [sp, #104]
  471150:	e58d1070 	str	r1, [sp, #112]
  471154:	e58d106c 	str	r1, [sp, #108]
  471158:	0a00021c 	beq	4719d0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xea0>
  47115c:	e59b2010 	ldr	r2, [fp, #16]
  471160:	e1530002 	cmp	r3, r2
  471164:	2a000117 	bcs	4715c8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xa98>
  471168:	e59d3058 	ldr	r3, [sp, #88]
  47116c:	e15b0003 	cmp	fp, r3
  471170:	01a0100b 	moveq	r1, fp
  471174:	0a000121 	beq	471600 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xad0>
  471178:	e1a0000b 	mov	r0, fp
  47117c:	eb1f386f 	bl	c3f340 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7204>
  471180:	e59d3064 	ldr	r3, [sp, #100]
  471184:	e5902010 	ldr	r2, [r0, #16]
  471188:	e1520003 	cmp	r2, r3
  47118c:	2a000223 	bcs	471a20 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xef0>
  471190:	e590100c 	ldr	r1, [r0, #12]
  471194:	e3510000 	cmp	r1, #0	; 0x0
  471198:	0a0002e4 	beq	471d30 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1200>
  47119c:	e3a00020 	mov	r0, #32	; 0x20
  4711a0:	ebfc6d2d 	bl	38c65c <_Znwj>
  4711a4:	e3700010 	cmn	r0, #16	; 0x10
  4711a8:	e1a04000 	mov	r4, r0
  4711ac:	0a000004 	beq	4711c4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x694>
  4711b0:	e59d3064 	ldr	r3, [sp, #100]
  4711b4:	e2800014 	add	r0, r0, #20	; 0x14
  4711b8:	e59d1030 	ldr	r1, [sp, #48]
  4711bc:	e5843010 	str	r3, [r4, #16]
  4711c0:	eb008b1c 	bl	493e38 <_ZNSt6vectorIj13GameAllocatorIjEEC1ERKS2_>
  4711c4:	e3a00001 	mov	r0, #1	; 0x1
  4711c8:	e2863004 	add	r3, r6, #4	; 0x4
  4711cc:	e1a0200b 	mov	r2, fp
  4711d0:	e1a01004 	mov	r1, r4
  4711d4:	eb1f3880 	bl	c3f3dc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x72a0>
  4711d8:	e59d0068 	ldr	r0, [sp, #104]
  4711dc:	e59d3060 	ldr	r3, [sp, #96]
  4711e0:	e2833001 	add	r3, r3, #1	; 0x1
  4711e4:	e58d3060 	str	r3, [sp, #96]
  4711e8:	e3500000 	cmp	r0, #0	; 0x0
  4711ec:	0a000001 	beq	4711f8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x6c8>
  4711f0:	e3a01000 	mov	r1, #0	; 0x0
  4711f4:	ebfc6c61 	bl	38c380 <_Z10CustomFreePvi>
  4711f8:	e5943018 	ldr	r3, [r4, #24]
  4711fc:	e594201c 	ldr	r2, [r4, #28]
  471200:	e1530002 	cmp	r3, r2
  471204:	0a0002ea 	beq	471db4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1284>
  471208:	e3530000 	cmp	r3, #0	; 0x0
  47120c:	15835000 	strne	r5, [r3]
  471210:	e2855001 	add	r5, r5, #1	; 0x1
  471214:	15943018 	ldrne	r3, [r4, #24]
  471218:	e2833004 	add	r3, r3, #4	; 0x4
  47121c:	e5843018 	str	r3, [r4, #24]
  471220:	e59d30cc 	ldr	r3, [sp, #204]
  471224:	e3530000 	cmp	r3, #0	; 0x0
  471228:	1affffa8 	bne	4710d0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x5a0>
  47122c:	e59d3028 	ldr	r3, [sp, #40]
  471230:	e3a010a6 	mov	r1, #166	; 0xa6
  471234:	e59d001c 	ldr	r0, [sp, #28]
  471238:	e59d2024 	ldr	r2, [sp, #36]
  47123c:	ebfc004f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  471240:	e59d30cc 	ldr	r3, [sp, #204]
  471244:	e5933008 	ldr	r3, [r3, #8]
  471248:	e1530005 	cmp	r3, r5
  47124c:	8affffa2 	bhi	4710dc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x5ac>
  471250:	e59d5058 	ldr	r5, [sp, #88]
  471254:	e2862004 	add	r2, r6, #4	; 0x4
  471258:	e59d4034 	ldr	r4, [sp, #52]
  47125c:	e3a07000 	mov	r7, #0	; 0x0
  471260:	e58d6028 	str	r6, [sp, #40]
  471264:	e1a06002 	mov	r6, r2
  471268:	e51f3330 	ldr	r3, [pc, #-816]	; 470f40 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x410>
  47126c:	e1550006 	cmp	r5, r6
  471270:	e58d4024 	str	r4, [sp, #36]
  471274:	e1a04009 	mov	r4, r9
  471278:	e08f3003 	add	r3, pc, r3
  47127c:	e58d301c 	str	r3, [sp, #28]
  471280:	0a000035 	beq	47135c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x82c>
  471284:	e3a03001 	mov	r3, #1	; 0x1
  471288:	e3a0000c 	mov	r0, #12	; 0xc
  47128c:	e59d101c 	ldr	r1, [sp, #28]
  471290:	e300213d 	movw	r2, #317	; 0x13d
  471294:	ebfc6c04 	bl	38c2ac <_Z11CustomAllocjPKcii>
  471298:	e2853014 	add	r3, r5, #20	; 0x14
  47129c:	e1500003 	cmp	r0, r3
  4712a0:	e5807000 	str	r7, [r0]
  4712a4:	e5807004 	str	r7, [r0, #4]
  4712a8:	e1a08000 	mov	r8, r0
  4712ac:	e5807008 	str	r7, [r0, #8]
  4712b0:	e5a40004 	str	r0, [r4, #4]!
  4712b4:	0a000023 	beq	471348 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x818>
  4712b8:	e5951018 	ldr	r1, [r5, #24]
  4712bc:	e595b014 	ldr	fp, [r5, #20]
  4712c0:	e5902000 	ldr	r2, [r0]
  4712c4:	e5903008 	ldr	r3, [r0, #8]
  4712c8:	e06ba001 	rsb	sl, fp, r1
  4712cc:	e0623003 	rsb	r3, r2, r3
  4712d0:	e1a0a14a 	asr	sl, sl, #2
  4712d4:	e15a0143 	cmp	sl, r3, asr #2
  4712d8:	9a0000cf 	bls	47161c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xaec>
  4712dc:	e35a0000 	cmp	sl, #0	; 0x0
  4712e0:	01a0a007 	moveq	sl, r7
  4712e4:	01a09007 	moveq	r9, r7
  4712e8:	1a0000d8 	bne	471650 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xb20>
  4712ec:	e151000b 	cmp	r1, fp
  4712f0:	0a00000b 	beq	471324 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x7f4>
  4712f4:	e28b2004 	add	r2, fp, #4	; 0x4
  4712f8:	e3a03000 	mov	r3, #0	; 0x0
  4712fc:	e0621001 	rsb	r1, r2, r1
  471300:	e3c11003 	bic	r1, r1, #3	; 0x3
  471304:	e2811004 	add	r1, r1, #4	; 0x4
  471308:	e0892003 	add	r2, r9, r3
  47130c:	e3520000 	cmp	r2, #0	; 0x0
  471310:	179b2003 	ldrne	r2, [fp, r3]
  471314:	17892003 	strne	r2, [r9, r3]
  471318:	e2833004 	add	r3, r3, #4	; 0x4
  47131c:	e1530001 	cmp	r3, r1
  471320:	1afffff8 	bne	471308 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x7d8>
  471324:	e5980000 	ldr	r0, [r8]
  471328:	e3500000 	cmp	r0, #0	; 0x0
  47132c:	0a000001 	beq	471338 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x808>
  471330:	e3a01000 	mov	r1, #0	; 0x0
  471334:	ebfc6c11 	bl	38c380 <_Z10CustomFreePvi>
  471338:	e089a00a 	add	sl, r9, sl
  47133c:	e5889000 	str	r9, [r8]
  471340:	e588a008 	str	sl, [r8, #8]
  471344:	e588a004 	str	sl, [r8, #4]
  471348:	e1a00005 	mov	r0, r5
  47134c:	eb1f37c3 	bl	c3f260 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7124>
  471350:	e1a05000 	mov	r5, r0
  471354:	e1550006 	cmp	r5, r6
  471358:	1affffc9 	bne	471284 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x754>
  47135c:	e59d4024 	ldr	r4, [sp, #36]
  471360:	e59d6028 	ldr	r6, [sp, #40]
  471364:	e594316c 	ldr	r3, [r4, #364]
  471368:	e3530000 	cmp	r3, #0	; 0x0
  47136c:	0a0000cd 	beq	4716a8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xb78>
  471370:	e1a01003 	mov	r1, r3
  471374:	e28d00c8 	add	r0, sp, #200	; 0xc8
  471378:	e5933000 	ldr	r3, [r3]
  47137c:	e1a0e00f 	mov	lr, pc
  471380:	e593f0f8 	ldr	pc, [r3, #248]
  471384:	e59d50c8 	ldr	r5, [sp, #200]
  471388:	e3550000 	cmp	r5, #0	; 0x0
  47138c:	0a000002 	beq	47139c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x86c>
  471390:	e2850004 	add	r0, r5, #4	; 0x4
  471394:	e3a01001 	mov	r1, #1	; 0x1
  471398:	ebfc5628 	bl	386c40 <__aeabi_uwrite8+0x610>
  47139c:	e59d00d4 	ldr	r0, [sp, #212]
  4713a0:	e58d50d4 	str	r5, [sp, #212]
  4713a4:	e3500000 	cmp	r0, #0	; 0x0
  4713a8:	0a000000 	beq	4713b0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x880>
  4713ac:	ebfc608a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4713b0:	e59d00c8 	ldr	r0, [sp, #200]
  4713b4:	e3500000 	cmp	r0, #0	; 0x0
  4713b8:	0a000000 	beq	4713c0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x890>
  4713bc:	ebfc6086 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4713c0:	e59d30d4 	ldr	r3, [sp, #212]
  4713c4:	e3530000 	cmp	r3, #0	; 0x0
  4713c8:	0a000335 	beq	4720a4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1574>
  4713cc:	e1a01003 	mov	r1, r3
  4713d0:	e28d00c4 	add	r0, sp, #196	; 0xc4
  4713d4:	e5933000 	ldr	r3, [r3]
  4713d8:	e3a02000 	mov	r2, #0	; 0x0
  4713dc:	e1a0e00f 	mov	lr, pc
  4713e0:	e593f014 	ldr	pc, [r3, #20]
  4713e4:	e59d50c4 	ldr	r5, [sp, #196]
  4713e8:	e3550000 	cmp	r5, #0	; 0x0
  4713ec:	0a000002 	beq	4713fc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x8cc>
  4713f0:	e2850004 	add	r0, r5, #4	; 0x4
  4713f4:	e3a01001 	mov	r1, #1	; 0x1
  4713f8:	ebfc5610 	bl	386c40 <__aeabi_uwrite8+0x610>
  4713fc:	e59d00d0 	ldr	r0, [sp, #208]
  471400:	e58d50d0 	str	r5, [sp, #208]
  471404:	e3500000 	cmp	r0, #0	; 0x0
  471408:	0a000000 	beq	471410 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x8e0>
  47140c:	ebfc6072 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  471410:	e59d00c4 	ldr	r0, [sp, #196]
  471414:	e3500000 	cmp	r0, #0	; 0x0
  471418:	0a000000 	beq	471420 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x8f0>
  47141c:	ebfc606e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  471420:	e59d30d0 	ldr	r3, [sp, #208]
  471424:	e3530000 	cmp	r3, #0	; 0x0
  471428:	0a0003b1 	beq	4722f4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x17c4>
  47142c:	e5930008 	ldr	r0, [r3, #8]
  471430:	e3500000 	cmp	r0, #0	; 0x0
  471434:	e58d00b8 	str	r0, [sp, #184]
  471438:	01a02000 	moveq	r2, r0
  47143c:	0a000002 	beq	47144c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x91c>
  471440:	e3a01001 	mov	r1, #1	; 0x1
  471444:	ebfc55fd 	bl	386c40 <__aeabi_uwrite8+0x610>
  471448:	e59d20b8 	ldr	r2, [sp, #184]
  47144c:	e59d30cc 	ldr	r3, [sp, #204]
  471450:	e28d00b8 	add	r0, sp, #184	; 0xb8
  471454:	e58d20cc 	str	r2, [sp, #204]
  471458:	e58d30b8 	str	r3, [sp, #184]
  47145c:	ebfe0d98 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  471460:	e59d00cc 	ldr	r0, [sp, #204]
  471464:	e3500000 	cmp	r0, #0	; 0x0
  471468:	0a00038d 	beq	4722a4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1774>
  47146c:	e3a01001 	mov	r1, #1	; 0x1
  471470:	e2802014 	add	r2, r0, #20	; 0x14
  471474:	e5903010 	ldr	r3, [r0, #16]
  471478:	eb0b37c7 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  47147c:	e1a0a000 	mov	sl, r0
  471480:	e5900000 	ldr	r0, [r0]
  471484:	e3500000 	cmp	r0, #0	; 0x0
  471488:	0a00038f 	beq	4722cc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x179c>
  47148c:	e3e03000 	mvn	r3, #0	; 0x0
  471490:	e3a01005 	mov	r1, #5	; 0x5
  471494:	e3a02000 	mov	r2, #0	; 0x0
  471498:	e3a07000 	mov	r7, #0	; 0x0
  47149c:	eb0b3f38 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  4714a0:	e59a8004 	ldr	r8, [sl, #4]
  4714a4:	e2843e13 	add	r3, r4, #304	; 0x130
  4714a8:	e58d3034 	str	r3, [sp, #52]
  4714ac:	e51f3570 	ldr	r3, [pc, #-1392]	; 470f44 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x414>
  4714b0:	e51f9570 	ldr	r9, [pc, #-1392]	; 470f48 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x418>
  4714b4:	e08f3003 	add	r3, pc, r3
  4714b8:	e58d3024 	str	r3, [sp, #36]
  4714bc:	e51f3578 	ldr	r3, [pc, #-1400]	; 470f4c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x41c>
  4714c0:	e08f3003 	add	r3, pc, r3
  4714c4:	e58d3028 	str	r3, [sp, #40]
  4714c8:	e51f3580 	ldr	r3, [pc, #-1408]	; 470f50 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x420>
  4714cc:	e08f3003 	add	r3, pc, r3
  4714d0:	e58d3030 	str	r3, [sp, #48]
  4714d4:	e51f3588 	ldr	r3, [pc, #-1416]	; 470f54 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x424>
  4714d8:	e08f3003 	add	r3, pc, r3
  4714dc:	e58d301c 	str	r3, [sp, #28]
  4714e0:	e59d30d0 	ldr	r3, [sp, #208]
  4714e4:	e3530000 	cmp	r3, #0	; 0x0
  4714e8:	e0808008 	add	r8, r0, r8
  4714ec:	0a000025 	beq	471588 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xa58>
  4714f0:	e5935008 	ldr	r5, [r3, #8]
  4714f4:	e3550000 	cmp	r5, #0	; 0x0
  4714f8:	0a00002b 	beq	4715ac <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xa7c>
  4714fc:	e1a00005 	mov	r0, r5
  471500:	e3a01001 	mov	r1, #1	; 0x1
  471504:	ebfc55cd 	bl	386c40 <__aeabi_uwrite8+0x610>
  471508:	e1a00005 	mov	r0, r5
  47150c:	e3a01001 	mov	r1, #1	; 0x1
  471510:	e595b008 	ldr	fp, [r5, #8]
  471514:	ebfc55d7 	bl	386c78 <__aeabi_uwrite8+0x648>
  471518:	e3500000 	cmp	r0, #0	; 0x0
  47151c:	1a000003 	bne	471530 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xa00>
  471520:	e1a00005 	mov	r0, r5
  471524:	eb0b36bb 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  471528:	e1a00005 	mov	r0, r5
  47152c:	ebfc6c4c 	bl	38c664 <_ZdlPv>
  471530:	e157000b 	cmp	r7, fp
  471534:	2a00004c 	bcs	47166c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xb3c>
  471538:	e1da30be 	ldrh	r3, [sl, #14]
  47153c:	e5942138 	ldr	r2, [r4, #312]
  471540:	e594b134 	ldr	fp, [r4, #308]
  471544:	e0030793 	mul	r3, r3, r7
  471548:	e15b0002 	cmp	fp, r2
  47154c:	e0882003 	add	r2, r8, r3
  471550:	0a000371 	beq	47231c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x17ec>
  471554:	e35b0000 	cmp	fp, #0	; 0x0
  471558:	0a000004 	beq	471570 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xa40>
  47155c:	edd27a00 	flds	s15, [r2]
  471560:	edcb7a00 	fsts	s15, [fp]
  471564:	edd27a01 	flds	s15, [r2, #4]
  471568:	edcb7a01 	fsts	s15, [fp, #4]
  47156c:	e594b134 	ldr	fp, [r4, #308]
  471570:	e2877001 	add	r7, r7, #1	; 0x1
  471574:	e28bb008 	add	fp, fp, #8	; 0x8
  471578:	e584b134 	str	fp, [r4, #308]
  47157c:	e59d30d0 	ldr	r3, [sp, #208]
  471580:	e3530000 	cmp	r3, #0	; 0x0
  471584:	1affffd9 	bne	4714f0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x9c0>
  471588:	e59d3030 	ldr	r3, [sp, #48]
  47158c:	e3a010a6 	mov	r1, #166	; 0xa6
  471590:	e59d0024 	ldr	r0, [sp, #36]
  471594:	e59d2028 	ldr	r2, [sp, #40]
  471598:	ebfbff78 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47159c:	e59d30d0 	ldr	r3, [sp, #208]
  4715a0:	e5935008 	ldr	r5, [r3, #8]
  4715a4:	e3550000 	cmp	r5, #0	; 0x0
  4715a8:	1affffd3 	bne	4714fc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x9cc>
  4715ac:	e51f365c 	ldr	r3, [pc, #-1628]	; 470f58 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x428>
  4715b0:	e3a010a6 	mov	r1, #166	; 0xa6
  4715b4:	e59d001c 	ldr	r0, [sp, #28]
  4715b8:	e08f2009 	add	r2, pc, r9
  4715bc:	e08f3003 	add	r3, pc, r3
  4715c0:	ebfbff6e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4715c4:	eaffffcf 	b	471508 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x9d8>
  4715c8:	9affff0a 	bls	4711f8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x6c8>
  4715cc:	e59d305c 	ldr	r3, [sp, #92]
  4715d0:	e15b0003 	cmp	fp, r3
  4715d4:	0a000139 	beq	471ac0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xf90>
  4715d8:	e1a0000b 	mov	r0, fp
  4715dc:	eb1f3738 	bl	c3f2c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7188>
  4715e0:	e59d2064 	ldr	r2, [sp, #100]
  4715e4:	e5903010 	ldr	r3, [r0, #16]
  4715e8:	e1520003 	cmp	r2, r3
  4715ec:	2a00012c 	bcs	471aa4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xf74>
  4715f0:	e59b100c 	ldr	r1, [fp, #12]
  4715f4:	e3510000 	cmp	r1, #0	; 0x0
  4715f8:	11a01000 	movne	r1, r0
  4715fc:	0a00012f 	beq	471ac0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xf90>
  471600:	e1a00006 	mov	r0, r6
  471604:	e1a02001 	mov	r2, r1
  471608:	e1a0300a 	mov	r3, sl
  47160c:	eb008e2e 	bl	494ecc <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE10_M_insert_EPKSt18_Rb_tree_node_baseSF_RKS6_>
  471610:	e1a04000 	mov	r4, r0
  471614:	e59d0068 	ldr	r0, [sp, #104]
  471618:	eafffef2 	b	4711e8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x6b8>
  47161c:	e5903004 	ldr	r3, [r0, #4]
  471620:	e0623003 	rsb	r3, r2, r3
  471624:	e1a03143 	asr	r3, r3, #2
  471628:	e15a0003 	cmp	sl, r3
  47162c:	8a000102 	bhi	471a3c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xf0c>
  471630:	e1a0000b 	mov	r0, fp
  471634:	eb008ee1 	bl	4951c0 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIjEEPT_PKS3_S6_S4_>
  471638:	e5983004 	ldr	r3, [r8, #4]
  47163c:	e1530000 	cmp	r3, r0
  471640:	0a0001c3 	beq	471d54 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1224>
  471644:	e5983000 	ldr	r3, [r8]
  471648:	e083a10a 	add	sl, r3, sl, lsl #2
  47164c:	eaffff3c 	b	471344 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x814>
  471650:	e1a0a10a 	lsl	sl, sl, #2
  471654:	e58d1010 	str	r1, [sp, #16]
  471658:	e1a0000a 	mov	r0, sl
  47165c:	ebfc6b41 	bl	38c368 <_Z11CustomAllocj>
  471660:	e59d1010 	ldr	r1, [sp, #16]
  471664:	e1a09000 	mov	r9, r0
  471668:	eaffff1f 	b	4712ec <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x7bc>
  47166c:	e3580000 	cmp	r8, #0	; 0x0
  471670:	0a00000c 	beq	4716a8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xb78>
  471674:	e59a0000 	ldr	r0, [sl]
  471678:	e3500000 	cmp	r0, #0	; 0x0
  47167c:	1a000008 	bne	4716a4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xb74>
  471680:	e51f072c 	ldr	r0, [pc, #-1836]	; 470f5c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x42c>
  471684:	e3a010a6 	mov	r1, #166	; 0xa6
  471688:	e51f2730 	ldr	r2, [pc, #-1840]	; 470f60 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x430>
  47168c:	e51f3730 	ldr	r3, [pc, #-1840]	; 470f64 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x434>
  471690:	e08f0000 	add	r0, pc, r0
  471694:	e08f2002 	add	r2, pc, r2
  471698:	e08f3003 	add	r3, pc, r3
  47169c:	ebfbff37 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4716a0:	e59a0000 	ldr	r0, [sl]
  4716a4:	ebfc5fdc 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  4716a8:	e5943170 	ldr	r3, [r4, #368]
  4716ac:	e3530000 	cmp	r3, #0	; 0x0
  4716b0:	0a0000a4 	beq	471948 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xe18>
  4716b4:	e1a01003 	mov	r1, r3
  4716b8:	e28d00c0 	add	r0, sp, #192	; 0xc0
  4716bc:	e5933000 	ldr	r3, [r3]
  4716c0:	e1a0e00f 	mov	lr, pc
  4716c4:	e593f0f8 	ldr	pc, [r3, #248]
  4716c8:	e59d50c0 	ldr	r5, [sp, #192]
  4716cc:	e3550000 	cmp	r5, #0	; 0x0
  4716d0:	0a000002 	beq	4716e0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xbb0>
  4716d4:	e2850004 	add	r0, r5, #4	; 0x4
  4716d8:	e3a01001 	mov	r1, #1	; 0x1
  4716dc:	ebfc5557 	bl	386c40 <__aeabi_uwrite8+0x610>
  4716e0:	e59d00d4 	ldr	r0, [sp, #212]
  4716e4:	e58d50d4 	str	r5, [sp, #212]
  4716e8:	e3500000 	cmp	r0, #0	; 0x0
  4716ec:	0a000000 	beq	4716f4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xbc4>
  4716f0:	ebfc5fb9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4716f4:	e59d00c0 	ldr	r0, [sp, #192]
  4716f8:	e3500000 	cmp	r0, #0	; 0x0
  4716fc:	0a000000 	beq	471704 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xbd4>
  471700:	ebfc5fb5 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  471704:	e59d30d4 	ldr	r3, [sp, #212]
  471708:	e3530000 	cmp	r3, #0	; 0x0
  47170c:	0a00025a 	beq	47207c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x154c>
  471710:	e1a01003 	mov	r1, r3
  471714:	e28d00bc 	add	r0, sp, #188	; 0xbc
  471718:	e5933000 	ldr	r3, [r3]
  47171c:	e3a02000 	mov	r2, #0	; 0x0
  471720:	e1a0e00f 	mov	lr, pc
  471724:	e593f014 	ldr	pc, [r3, #20]
  471728:	e59d50bc 	ldr	r5, [sp, #188]
  47172c:	e3550000 	cmp	r5, #0	; 0x0
  471730:	0a000002 	beq	471740 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xc10>
  471734:	e2850004 	add	r0, r5, #4	; 0x4
  471738:	e3a01001 	mov	r1, #1	; 0x1
  47173c:	ebfc553f 	bl	386c40 <__aeabi_uwrite8+0x610>
  471740:	e59d00d0 	ldr	r0, [sp, #208]
  471744:	e58d50d0 	str	r5, [sp, #208]
  471748:	e3500000 	cmp	r0, #0	; 0x0
  47174c:	0a000000 	beq	471754 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xc24>
  471750:	ebfc5fa1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  471754:	e59d00bc 	ldr	r0, [sp, #188]
  471758:	e3500000 	cmp	r0, #0	; 0x0
  47175c:	0a000000 	beq	471764 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xc34>
  471760:	ebfc5f9d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  471764:	e59d30d0 	ldr	r3, [sp, #208]
  471768:	e3530000 	cmp	r3, #0	; 0x0
  47176c:	0a00022e 	beq	47202c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x14fc>
  471770:	e5930008 	ldr	r0, [r3, #8]
  471774:	e3500000 	cmp	r0, #0	; 0x0
  471778:	e58d00b4 	str	r0, [sp, #180]
  47177c:	01a02000 	moveq	r2, r0
  471780:	0a000002 	beq	471790 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xc60>
  471784:	e3a01001 	mov	r1, #1	; 0x1
  471788:	ebfc552c 	bl	386c40 <__aeabi_uwrite8+0x610>
  47178c:	e59d20b4 	ldr	r2, [sp, #180]
  471790:	e59d30cc 	ldr	r3, [sp, #204]
  471794:	e28d00b4 	add	r0, sp, #180	; 0xb4
  471798:	e58d20cc 	str	r2, [sp, #204]
  47179c:	e58d30b4 	str	r3, [sp, #180]
  4717a0:	ebfe0cc7 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  4717a4:	e59d00cc 	ldr	r0, [sp, #204]
  4717a8:	e3500000 	cmp	r0, #0	; 0x0
  4717ac:	0a000228 	beq	472054 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1524>
  4717b0:	e3a01001 	mov	r1, #1	; 0x1
  4717b4:	e2802014 	add	r2, r0, #20	; 0x14
  4717b8:	e5903010 	ldr	r3, [r0, #16]
  4717bc:	eb0b36f6 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  4717c0:	e1a0a000 	mov	sl, r0
  4717c4:	e5900000 	ldr	r0, [r0]
  4717c8:	e3500000 	cmp	r0, #0	; 0x0
  4717cc:	0a00023e 	beq	4720cc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x159c>
  4717d0:	e3e03000 	mvn	r3, #0	; 0x0
  4717d4:	e3a01005 	mov	r1, #5	; 0x5
  4717d8:	e3a02000 	mov	r2, #0	; 0x0
  4717dc:	e3a07000 	mov	r7, #0	; 0x0
  4717e0:	eb0b3e67 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  4717e4:	e51f3884 	ldr	r3, [pc, #-2180]	; 470f68 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x438>
  4717e8:	e59a8004 	ldr	r8, [sl, #4]
  4717ec:	e284cf4f 	add	ip, r4, #316	; 0x13c
  4717f0:	e08f3003 	add	r3, pc, r3
  4717f4:	e58d3024 	str	r3, [sp, #36]
  4717f8:	e51f3894 	ldr	r3, [pc, #-2196]	; 470f6c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x43c>
  4717fc:	e58dc034 	str	ip, [sp, #52]
  471800:	e08f3003 	add	r3, pc, r3
  471804:	e58d3028 	str	r3, [sp, #40]
  471808:	e51f38a0 	ldr	r3, [pc, #-2208]	; 470f70 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x440>
  47180c:	e51f98a0 	ldr	r9, [pc, #-2208]	; 470f74 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x444>
  471810:	e08f3003 	add	r3, pc, r3
  471814:	e58d3030 	str	r3, [sp, #48]
  471818:	e51f38a8 	ldr	r3, [pc, #-2216]	; 470f78 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x448>
  47181c:	e08f3003 	add	r3, pc, r3
  471820:	e58d301c 	str	r3, [sp, #28]
  471824:	e59d30d0 	ldr	r3, [sp, #208]
  471828:	e3530000 	cmp	r3, #0	; 0x0
  47182c:	e0808008 	add	r8, r0, r8
  471830:	0a000025 	beq	4718cc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xd9c>
  471834:	e5935008 	ldr	r5, [r3, #8]
  471838:	e3550000 	cmp	r5, #0	; 0x0
  47183c:	0a00002b 	beq	4718f0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xdc0>
  471840:	e1a00005 	mov	r0, r5
  471844:	e3a01001 	mov	r1, #1	; 0x1
  471848:	ebfc54fc 	bl	386c40 <__aeabi_uwrite8+0x610>
  47184c:	e1a00005 	mov	r0, r5
  471850:	e3a01001 	mov	r1, #1	; 0x1
  471854:	e595b008 	ldr	fp, [r5, #8]
  471858:	ebfc5506 	bl	386c78 <__aeabi_uwrite8+0x648>
  47185c:	e3500000 	cmp	r0, #0	; 0x0
  471860:	1a000003 	bne	471874 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xd44>
  471864:	e1a00005 	mov	r0, r5
  471868:	eb0b35ea 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  47186c:	e1a00005 	mov	r0, r5
  471870:	ebfc6b7b 	bl	38c664 <_ZdlPv>
  471874:	e157000b 	cmp	r7, fp
  471878:	2a000023 	bcs	47190c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xddc>
  47187c:	e1da30be 	ldrh	r3, [sl, #14]
  471880:	e5942144 	ldr	r2, [r4, #324]
  471884:	e594b140 	ldr	fp, [r4, #320]
  471888:	e0030793 	mul	r3, r3, r7
  47188c:	e15b0002 	cmp	fp, r2
  471890:	e0882003 	add	r2, r8, r3
  471894:	0a000216 	beq	4720f4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x15c4>
  471898:	e35b0000 	cmp	fp, #0	; 0x0
  47189c:	0a000004 	beq	4718b4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xd84>
  4718a0:	edd27a00 	flds	s15, [r2]
  4718a4:	edcb7a00 	fsts	s15, [fp]
  4718a8:	edd27a01 	flds	s15, [r2, #4]
  4718ac:	edcb7a01 	fsts	s15, [fp, #4]
  4718b0:	e594b140 	ldr	fp, [r4, #320]
  4718b4:	e2877001 	add	r7, r7, #1	; 0x1
  4718b8:	e28bb008 	add	fp, fp, #8	; 0x8
  4718bc:	e584b140 	str	fp, [r4, #320]
  4718c0:	e59d30d0 	ldr	r3, [sp, #208]
  4718c4:	e3530000 	cmp	r3, #0	; 0x0
  4718c8:	1affffd9 	bne	471834 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xd04>
  4718cc:	e59d3030 	ldr	r3, [sp, #48]
  4718d0:	e3a010a6 	mov	r1, #166	; 0xa6
  4718d4:	e59d0024 	ldr	r0, [sp, #36]
  4718d8:	e59d2028 	ldr	r2, [sp, #40]
  4718dc:	ebfbfea7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4718e0:	e59d30d0 	ldr	r3, [sp, #208]
  4718e4:	e5935008 	ldr	r5, [r3, #8]
  4718e8:	e3550000 	cmp	r5, #0	; 0x0
  4718ec:	1affffd3 	bne	471840 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xd10>
  4718f0:	e51f397c 	ldr	r3, [pc, #-2428]	; 470f7c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x44c>
  4718f4:	e3a010a6 	mov	r1, #166	; 0xa6
  4718f8:	e59d001c 	ldr	r0, [sp, #28]
  4718fc:	e08f2009 	add	r2, pc, r9
  471900:	e08f3003 	add	r3, pc, r3
  471904:	ebfbfe9d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  471908:	eaffffcf 	b	47184c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xd1c>
  47190c:	e3580000 	cmp	r8, #0	; 0x0
  471910:	0a00000c 	beq	471948 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xe18>
  471914:	e59a0000 	ldr	r0, [sl]
  471918:	e3500000 	cmp	r0, #0	; 0x0
  47191c:	1a000008 	bne	471944 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xe14>
  471920:	e51f09a8 	ldr	r0, [pc, #-2472]	; 470f80 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x450>
  471924:	e3a010a6 	mov	r1, #166	; 0xa6
  471928:	e51f29ac 	ldr	r2, [pc, #-2476]	; 470f84 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x454>
  47192c:	e51f39ac 	ldr	r3, [pc, #-2476]	; 470f88 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x458>
  471930:	e08f0000 	add	r0, pc, r0
  471934:	e08f2002 	add	r2, pc, r2
  471938:	e08f3003 	add	r3, pc, r3
  47193c:	ebfbfe8f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  471940:	e59a0000 	ldr	r0, [sl]
  471944:	ebfc5f34 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  471948:	e1a00004 	mov	r0, r4
  47194c:	ebfff484 	bl	46eb64 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv>
  471950:	e59d8038 	ldr	r8, [sp, #56]
  471954:	e3580000 	cmp	r8, #0	; 0x0
  471958:	0a000004 	beq	471970 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xe40>
  47195c:	e59dc02c 	ldr	ip, [sp, #44]
  471960:	e59c0000 	ldr	r0, [ip]
  471964:	e3500000 	cmp	r0, #0	; 0x0
  471968:	0a0000fc 	beq	471d60 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1230>
  47196c:	ebfc5f2a 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  471970:	e1a00006 	mov	r0, r6
  471974:	e59d1054 	ldr	r1, [sp, #84]
  471978:	eb0081f8 	bl	492160 <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE8_M_eraseEPSt13_Rb_tree_nodeIS6_E>
  47197c:	e28d00cc 	add	r0, sp, #204	; 0xcc
  471980:	ebfe0c4f 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  471984:	e59d00d0 	ldr	r0, [sp, #208]
  471988:	e3500000 	cmp	r0, #0	; 0x0
  47198c:	0a000000 	beq	471994 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xe64>
  471990:	ebfc5f11 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  471994:	e59d00d4 	ldr	r0, [sp, #212]
  471998:	e3500000 	cmp	r0, #0	; 0x0
  47199c:	0a000000 	beq	4719a4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xe74>
  4719a0:	ebfc5f0d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4719a4:	e59d203c 	ldr	r2, [sp, #60]
  4719a8:	e1a00004 	mov	r0, r4
  4719ac:	e59d8020 	ldr	r8, [sp, #32]
  4719b0:	e7983002 	ldr	r3, [r8, r2]
  4719b4:	e59d217c 	ldr	r2, [sp, #380]
  4719b8:	e5933000 	ldr	r3, [r3]
  4719bc:	e1520003 	cmp	r2, r3
  4719c0:	1a0002f1 	bne	47258c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a5c>
  4719c4:	e28ddf61 	add	sp, sp, #388	; 0x184
  4719c8:	ecbd8b02 	vldmia	sp!, {d8}
  4719cc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4719d0:	e59d2060 	ldr	r2, [sp, #96]
  4719d4:	e1520001 	cmp	r2, r1
  4719d8:	0a000009 	beq	471a04 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xed4>
  4719dc:	e59d205c 	ldr	r2, [sp, #92]
  4719e0:	e5920010 	ldr	r0, [r2, #16]
  4719e4:	e1530000 	cmp	r3, r0
  4719e8:	9a000005 	bls	471a04 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xed4>
  4719ec:	e1a00006 	mov	r0, r6
  4719f0:	e1a0300a 	mov	r3, sl
  4719f4:	eb008d34 	bl	494ecc <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE10_M_insert_EPKSt18_Rb_tree_node_baseSF_RKS6_>
  4719f8:	e1a04000 	mov	r4, r0
  4719fc:	e59d0068 	ldr	r0, [sp, #104]
  471a00:	eafffdf8 	b	4711e8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x6b8>
  471a04:	e28d009c 	add	r0, sp, #156	; 0x9c
  471a08:	e1a01006 	mov	r1, r6
  471a0c:	e1a0200a 	mov	r2, sl
  471a10:	eb008d52 	bl	494f60 <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE16_M_insert_uniqueERKS6_>
  471a14:	e59d409c 	ldr	r4, [sp, #156]
  471a18:	e59d0068 	ldr	r0, [sp, #104]
  471a1c:	eafffdf1 	b	4711e8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x6b8>
  471a20:	e28d00a4 	add	r0, sp, #164	; 0xa4
  471a24:	e1a01006 	mov	r1, r6
  471a28:	e1a0200a 	mov	r2, sl
  471a2c:	eb008d4b 	bl	494f60 <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE16_M_insert_uniqueERKS6_>
  471a30:	e59d40a4 	ldr	r4, [sp, #164]
  471a34:	e59d0068 	ldr	r0, [sp, #104]
  471a38:	eafffdea 	b	4711e8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x6b8>
  471a3c:	e08b1103 	add	r1, fp, r3, lsl #2
  471a40:	e1a0000b 	mov	r0, fp
  471a44:	eb008ddd 	bl	4951c0 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIjEEPT_PKS3_S6_S4_>
  471a48:	e5982004 	ldr	r2, [r8, #4]
  471a4c:	e5983000 	ldr	r3, [r8]
  471a50:	e595c014 	ldr	ip, [r5, #20]
  471a54:	e0630002 	rsb	r0, r3, r2
  471a58:	e5951018 	ldr	r1, [r5, #24]
  471a5c:	e3c00003 	bic	r0, r0, #3	; 0x3
  471a60:	e08c0000 	add	r0, ip, r0
  471a64:	e1500001 	cmp	r0, r1
  471a68:	0afffef6 	beq	471648 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xb18>
  471a6c:	e280c004 	add	ip, r0, #4	; 0x4
  471a70:	e1a03007 	mov	r3, r7
  471a74:	e06cc001 	rsb	ip, ip, r1
  471a78:	e3ccc003 	bic	ip, ip, #3	; 0x3
  471a7c:	e28cc004 	add	ip, ip, #4	; 0x4
  471a80:	e0821003 	add	r1, r2, r3
  471a84:	e3510000 	cmp	r1, #0	; 0x0
  471a88:	17901003 	ldrne	r1, [r0, r3]
  471a8c:	17821003 	strne	r1, [r2, r3]
  471a90:	e2833004 	add	r3, r3, #4	; 0x4
  471a94:	e153000c 	cmp	r3, ip
  471a98:	1afffff8 	bne	471a80 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xf50>
  471a9c:	e5983000 	ldr	r3, [r8]
  471aa0:	eafffee8 	b	471648 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xb18>
  471aa4:	e28d00ac 	add	r0, sp, #172	; 0xac
  471aa8:	e1a01006 	mov	r1, r6
  471aac:	e1a0200a 	mov	r2, sl
  471ab0:	eb008d2a 	bl	494f60 <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE16_M_insert_uniqueERKS6_>
  471ab4:	e59d40ac 	ldr	r4, [sp, #172]
  471ab8:	e59d0068 	ldr	r0, [sp, #104]
  471abc:	eafffdc9 	b	4711e8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x6b8>
  471ac0:	e1a0200b 	mov	r2, fp
  471ac4:	eaffffc8 	b	4719ec <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xebc>
  471ac8:	e51f2b44 	ldr	r2, [pc, #-2884]	; 470f8c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x45c>
  471acc:	e1a01004 	mov	r1, r4
  471ad0:	e59d001c 	ldr	r0, [sp, #28]
  471ad4:	e3a03001 	mov	r3, #1	; 0x1
  471ad8:	e08f2002 	add	r2, pc, r2
  471adc:	ebfff1c6 	bl	46e1fc <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb>
  471ae0:	e1a01000 	mov	r1, r0
  471ae4:	e1a00009 	mov	r0, r9
  471ae8:	eb007a6e 	bl	4904a8 <_ZN5boost13intrusive_ptrI11MyBillboardEaSEPS1_>
  471aec:	eafffcdc 	b	470e64 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x334>
  471af0:	e51f2b68 	ldr	r2, [pc, #-2920]	; 470f90 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x460>
  471af4:	e1a01004 	mov	r1, r4
  471af8:	e59d001c 	ldr	r0, [sp, #28]
  471afc:	e3a03000 	mov	r3, #0	; 0x0
  471b00:	e08f2002 	add	r2, pc, r2
  471b04:	ebfff1bc 	bl	46e1fc <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb>
  471b08:	e1a01000 	mov	r1, r0
  471b0c:	e1a00005 	mov	r0, r5
  471b10:	eb007a64 	bl	4904a8 <_ZN5boost13intrusive_ptrI11MyBillboardEaSEPS1_>
  471b14:	eafffccc 	b	470e4c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x31c>
  471b18:	e5941184 	ldr	r1, [r4, #388]
  471b1c:	e3510000 	cmp	r1, #0	; 0x0
  471b20:	0a000271 	beq	4724ec <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x19bc>
  471b24:	e51f2b98 	ldr	r2, [pc, #-2968]	; 470f94 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x464>
  471b28:	e28d00f4 	add	r0, sp, #244	; 0xf4
  471b2c:	e08f2002 	add	r2, pc, r2
  471b30:	eb089ba2 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  471b34:	e59d30f4 	ldr	r3, [sp, #244]
  471b38:	e3530000 	cmp	r3, #0	; 0x0
  471b3c:	e584316c 	str	r3, [r4, #364]
  471b40:	0a000003 	beq	471b54 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1024>
  471b44:	e5932000 	ldr	r2, [r3]
  471b48:	e512000c 	ldr	r0, [r2, #-12]
  471b4c:	e0830000 	add	r0, r3, r0
  471b50:	ebfc5ea1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  471b54:	e5941184 	ldr	r1, [r4, #388]
  471b58:	e3510000 	cmp	r1, #0	; 0x0
  471b5c:	0a00026c 	beq	472514 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x19e4>
  471b60:	e51f2bd0 	ldr	r2, [pc, #-3024]	; 470f98 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x468>
  471b64:	e28d00f0 	add	r0, sp, #240	; 0xf0
  471b68:	e08f2002 	add	r2, pc, r2
  471b6c:	eb089b93 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  471b70:	e59d30f0 	ldr	r3, [sp, #240]
  471b74:	e3530000 	cmp	r3, #0	; 0x0
  471b78:	e5843170 	str	r3, [r4, #368]
  471b7c:	0a000003 	beq	471b90 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1060>
  471b80:	e5932000 	ldr	r2, [r3]
  471b84:	e512000c 	ldr	r0, [r2, #-12]
  471b88:	e0830000 	add	r0, r3, r0
  471b8c:	ebfc5e92 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  471b90:	e51f2bfc 	ldr	r2, [pc, #-3068]	; 470f9c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x46c>
  471b94:	e3a03000 	mov	r3, #0	; 0x0
  471b98:	e51f7c00 	ldr	r7, [pc, #-3072]	; 470fa0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x470>
  471b9c:	e1a05003 	mov	r5, r3
  471ba0:	e08f2002 	add	r2, pc, r2
  471ba4:	e58d202c 	str	r2, [sp, #44]
  471ba8:	e51f2c0c 	ldr	r2, [pc, #-3084]	; 470fa4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x474>
  471bac:	e08f7007 	add	r7, pc, r7
  471bb0:	e51f9c10 	ldr	r9, [pc, #-3088]	; 470fa8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x478>
  471bb4:	e284af5d 	add	sl, r4, #372	; 0x174
  471bb8:	e08f2002 	add	r2, pc, r2
  471bbc:	e58d2038 	str	r2, [sp, #56]
  471bc0:	e51f2c1c 	ldr	r2, [pc, #-3100]	; 470fac <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x47c>
  471bc4:	e08f9009 	add	r9, pc, r9
  471bc8:	e28d60fc 	add	r6, sp, #252	; 0xfc
  471bcc:	e28d80e8 	add	r8, sp, #232	; 0xe8
  471bd0:	e08f2002 	add	r2, pc, r2
  471bd4:	e58d30ec 	str	r3, [sp, #236]
  471bd8:	e58d2024 	str	r2, [sp, #36]
  471bdc:	ea000006 	b	471bfc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x10cc>
  471be0:	e1a0000a 	mov	r0, sl
  471be4:	e28d10ec 	add	r1, sp, #236	; 0xec
  471be8:	eb0079e1 	bl	490374 <_ZNSt6vectorIPN6glitch7collada14CMeshSceneNodeESaIS3_EE9push_backERKS3_>
  471bec:	e59d30ec 	ldr	r3, [sp, #236]
  471bf0:	e3530000 	cmp	r3, #0	; 0x0
  471bf4:	0a00002a 	beq	471ca4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1174>
  471bf8:	e2855001 	add	r5, r5, #1	; 0x1
  471bfc:	e1a01007 	mov	r1, r7
  471c00:	e1a00006 	mov	r0, r6
  471c04:	e1a02005 	mov	r2, r5
  471c08:	ebfbfd7f 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  471c0c:	e5941184 	ldr	r1, [r4, #388]
  471c10:	e3510000 	cmp	r1, #0	; 0x0
  471c14:	0a000047 	beq	471d38 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1208>
  471c18:	e1a00008 	mov	r0, r8
  471c1c:	e1a02006 	mov	r2, r6
  471c20:	eb089b66 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  471c24:	e59d30e8 	ldr	r3, [sp, #232]
  471c28:	e3530000 	cmp	r3, #0	; 0x0
  471c2c:	e58d30ec 	str	r3, [sp, #236]
  471c30:	0a000004 	beq	471c48 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1118>
  471c34:	e5932000 	ldr	r2, [r3]
  471c38:	e512000c 	ldr	r0, [r2, #-12]
  471c3c:	e0830000 	add	r0, r3, r0
  471c40:	ebfc5e65 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  471c44:	e59d30ec 	ldr	r3, [sp, #236]
  471c48:	e3530000 	cmp	r3, #0	; 0x0
  471c4c:	1affffe3 	bne	471be0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x10b0>
  471c50:	e1a01009 	mov	r1, r9
  471c54:	e1a00006 	mov	r0, r6
  471c58:	e1a02005 	mov	r2, r5
  471c5c:	ebfbfd6a 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  471c60:	e5941184 	ldr	r1, [r4, #388]
  471c64:	e3510000 	cmp	r1, #0	; 0x0
  471c68:	0a000233 	beq	47253c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a0c>
  471c6c:	e28d00e4 	add	r0, sp, #228	; 0xe4
  471c70:	e1a02006 	mov	r2, r6
  471c74:	eb089b51 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  471c78:	e59d30e4 	ldr	r3, [sp, #228]
  471c7c:	e3530000 	cmp	r3, #0	; 0x0
  471c80:	e58d30ec 	str	r3, [sp, #236]
  471c84:	0a000004 	beq	471c9c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x116c>
  471c88:	e5932000 	ldr	r2, [r3]
  471c8c:	e512000c 	ldr	r0, [r2, #-12]
  471c90:	e0830000 	add	r0, r3, r0
  471c94:	ebfc5e50 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  471c98:	e59d30ec 	ldr	r3, [sp, #236]
  471c9c:	e3530000 	cmp	r3, #0	; 0x0
  471ca0:	1affffce 	bne	471be0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x10b0>
  471ca4:	e5940174 	ldr	r0, [r4, #372]
  471ca8:	e5941178 	ldr	r1, [r4, #376]
  471cac:	eb00be37 	bl	4a1590 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3af0>
  471cb0:	e5940184 	ldr	r0, [r4, #388]
  471cb4:	e3500000 	cmp	r0, #0	; 0x0
  471cb8:	0a000229 	beq	472564 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a34>
  471cbc:	eb089a72 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  471cc0:	e3a01000 	mov	r1, #0	; 0x0
  471cc4:	e5903000 	ldr	r3, [r0]
  471cc8:	e5933008 	ldr	r3, [r3, #8]
  471ccc:	e1a00003 	mov	r0, r3
  471cd0:	e5843180 	str	r3, [r4, #384]
  471cd4:	e5933000 	ldr	r3, [r3]
  471cd8:	e1a0e00f 	mov	lr, pc
  471cdc:	e593f034 	ldr	pc, [r3, #52]
  471ce0:	e5943180 	ldr	r3, [r4, #384]
  471ce4:	e1a00003 	mov	r0, r3
  471ce8:	e5933000 	ldr	r3, [r3]
  471cec:	e1a0e00f 	mov	lr, pc
  471cf0:	e593f044 	ldr	pc, [r3, #68]
  471cf4:	e5941184 	ldr	r1, [r4, #388]
  471cf8:	e3510000 	cmp	r1, #0	; 0x0
  471cfc:	e5903000 	ldr	r3, [r0]
  471d00:	e5843188 	str	r3, [r4, #392]
  471d04:	1afffc05 	bne	470d20 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1f0>
  471d08:	e51f0d5c 	ldr	r0, [pc, #-3420]	; 470fb4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x484>
  471d0c:	e28110a6 	add	r1, r1, #166	; 0xa6
  471d10:	e51f2d60 	ldr	r2, [pc, #-3424]	; 470fb8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x488>
  471d14:	e51f3d60 	ldr	r3, [pc, #-3424]	; 470fbc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x48c>
  471d18:	e08f0000 	add	r0, pc, r0
  471d1c:	e08f2002 	add	r2, pc, r2
  471d20:	e08f3003 	add	r3, pc, r3
  471d24:	ebfbfd95 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  471d28:	e5941184 	ldr	r1, [r4, #388]
  471d2c:	eafffbfb 	b	470d20 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1f0>
  471d30:	e1a02000 	mov	r2, r0
  471d34:	eaffff2c 	b	4719ec <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xebc>
  471d38:	e3a010a6 	mov	r1, #166	; 0xa6
  471d3c:	e59d002c 	ldr	r0, [sp, #44]
  471d40:	e59d2038 	ldr	r2, [sp, #56]
  471d44:	e59d3024 	ldr	r3, [sp, #36]
  471d48:	ebfbfd8c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  471d4c:	e5941184 	ldr	r1, [r4, #388]
  471d50:	eaffffb0 	b	471c18 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x10e8>
  471d54:	e5983000 	ldr	r3, [r8]
  471d58:	e083a10a 	add	sl, r3, sl, lsl #2
  471d5c:	eafffd78 	b	471344 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x814>
  471d60:	e51f0da8 	ldr	r0, [pc, #-3496]	; 470fc0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x490>
  471d64:	e3a010a6 	mov	r1, #166	; 0xa6
  471d68:	e51f2dac 	ldr	r2, [pc, #-3500]	; 470fc4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x494>
  471d6c:	e51f3dac 	ldr	r3, [pc, #-3500]	; 470fc8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x498>
  471d70:	e08f0000 	add	r0, pc, r0
  471d74:	e08f2002 	add	r2, pc, r2
  471d78:	e08f3003 	add	r3, pc, r3
  471d7c:	ebfbfd7f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  471d80:	e59d102c 	ldr	r1, [sp, #44]
  471d84:	e5910000 	ldr	r0, [r1]
  471d88:	eafffef7 	b	47196c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xe3c>
  471d8c:	e51f0dc8 	ldr	r0, [pc, #-3528]	; 470fcc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x49c>
  471d90:	e3a010a6 	mov	r1, #166	; 0xa6
  471d94:	e51f2dcc 	ldr	r2, [pc, #-3532]	; 470fd0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4a0>
  471d98:	e51f3dcc 	ldr	r3, [pc, #-3532]	; 470fd4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4a4>
  471d9c:	e08f0000 	add	r0, pc, r0
  471da0:	e08f2002 	add	r2, pc, r2
  471da4:	e08f3003 	add	r3, pc, r3
  471da8:	ebfbfd74 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  471dac:	e59d30d0 	ldr	r3, [sp, #208]
  471db0:	eafffc46 	b	470ed0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3a0>
  471db4:	e284b014 	add	fp, r4, #20	; 0x14
  471db8:	e58d300c 	str	r3, [sp, #12]
  471dbc:	e1a0000b 	mov	r0, fp
  471dc0:	eb0079e3 	bl	490554 <_ZNKSt6vectorIj13GameAllocatorIjEE4sizeEv>
  471dc4:	e59d300c 	ldr	r3, [sp, #12]
  471dc8:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  471dcc:	0a0001f5 	beq	4725a8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a78>
  471dd0:	e1a0000b 	mov	r0, fp
  471dd4:	e58d300c 	str	r3, [sp, #12]
  471dd8:	eb0079dd 	bl	490554 <_ZNKSt6vectorIj13GameAllocatorIjEE4sizeEv>
  471ddc:	e1a02000 	mov	r2, r0
  471de0:	e1a0000b 	mov	r0, fp
  471de4:	e58d2014 	str	r2, [sp, #20]
  471de8:	eb0079d9 	bl	490554 <_ZNKSt6vectorIj13GameAllocatorIjEE4sizeEv>
  471dec:	e59d2014 	ldr	r2, [sp, #20]
  471df0:	e3500000 	cmp	r0, #0	; 0x0
  471df4:	11a01000 	movne	r1, r0
  471df8:	03a01001 	moveq	r1, #1	; 0x1
  471dfc:	e1a0000b 	mov	r0, fp
  471e00:	e081b002 	add	fp, r1, r2
  471e04:	eb0079d2 	bl	490554 <_ZNKSt6vectorIj13GameAllocatorIjEE4sizeEv>
  471e08:	e59d300c 	ldr	r3, [sp, #12]
  471e0c:	e15b0000 	cmp	fp, r0
  471e10:	33e0b103 	mvncc	fp, #-1073741824	; 0xc0000000
  471e14:	3a000002 	bcc	471e24 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x12f4>
  471e18:	e3e02103 	mvn	r2, #-1073741824	; 0xc0000000
  471e1c:	e15b0002 	cmp	fp, r2
  471e20:	21a0b002 	movcs	fp, r2
  471e24:	e5942014 	ldr	r2, [r4, #20]
  471e28:	e35b0000 	cmp	fp, #0	; 0x0
  471e2c:	058db044 	streq	fp, [sp, #68]
  471e30:	e0622003 	rsb	r2, r2, r3
  471e34:	e1a02142 	asr	r2, r2, #2
  471e38:	0a000008 	beq	471e60 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1330>
  471e3c:	e1a0b10b 	lsl	fp, fp, #2
  471e40:	e58d2014 	str	r2, [sp, #20]
  471e44:	e1a0000b 	mov	r0, fp
  471e48:	e58db044 	str	fp, [sp, #68]
  471e4c:	e58d300c 	str	r3, [sp, #12]
  471e50:	ebfc6944 	bl	38c368 <_Z11CustomAllocj>
  471e54:	e59d300c 	ldr	r3, [sp, #12]
  471e58:	e59d2014 	ldr	r2, [sp, #20]
  471e5c:	e1a0b000 	mov	fp, r0
  471e60:	e08b1102 	add	r1, fp, r2, lsl #2
  471e64:	e3510000 	cmp	r1, #0	; 0x0
  471e68:	178b5102 	strne	r5, [fp, r2, lsl #2]
  471e6c:	e5941014 	ldr	r1, [r4, #20]
  471e70:	e1530001 	cmp	r3, r1
  471e74:	01a0200b 	moveq	r2, fp
  471e78:	0a00000d 	beq	471eb4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1384>
  471e7c:	e2810004 	add	r0, r1, #4	; 0x4
  471e80:	e3a02000 	mov	r2, #0	; 0x0
  471e84:	e0600003 	rsb	r0, r0, r3
  471e88:	e3c00003 	bic	r0, r0, #3	; 0x3
  471e8c:	e2800004 	add	r0, r0, #4	; 0x4
  471e90:	e08b3002 	add	r3, fp, r2
  471e94:	e3530000 	cmp	r3, #0	; 0x0
  471e98:	17913002 	ldrne	r3, [r1, r2]
  471e9c:	178b3002 	strne	r3, [fp, r2]
  471ea0:	e2822004 	add	r2, r2, #4	; 0x4
  471ea4:	e1520000 	cmp	r2, r0
  471ea8:	1afffff8 	bne	471e90 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1360>
  471eac:	e0813002 	add	r3, r1, r2
  471eb0:	e08b2002 	add	r2, fp, r2
  471eb4:	e594c018 	ldr	ip, [r4, #24]
  471eb8:	e2822004 	add	r2, r2, #4	; 0x4
  471ebc:	e58d2040 	str	r2, [sp, #64]
  471ec0:	e15c0003 	cmp	ip, r3
  471ec4:	0a00000e 	beq	471f04 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x13d4>
  471ec8:	e1a01003 	mov	r1, r3
  471ecc:	e3520000 	cmp	r2, #0	; 0x0
  471ed0:	15910000 	ldrne	r0, [r1]
  471ed4:	e2811004 	add	r1, r1, #4	; 0x4
  471ed8:	15820000 	strne	r0, [r2]
  471edc:	e15c0001 	cmp	ip, r1
  471ee0:	e2822004 	add	r2, r2, #4	; 0x4
  471ee4:	1afffff8 	bne	471ecc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x139c>
  471ee8:	e2833004 	add	r3, r3, #4	; 0x4
  471eec:	e59d0040 	ldr	r0, [sp, #64]
  471ef0:	e063300c 	rsb	r3, r3, ip
  471ef4:	e3c33003 	bic	r3, r3, #3	; 0x3
  471ef8:	e2833004 	add	r3, r3, #4	; 0x4
  471efc:	e0800003 	add	r0, r0, r3
  471f00:	e58d0040 	str	r0, [sp, #64]
  471f04:	e5940014 	ldr	r0, [r4, #20]
  471f08:	e3500000 	cmp	r0, #0	; 0x0
  471f0c:	0a000001 	beq	471f18 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x13e8>
  471f10:	e3a01000 	mov	r1, #0	; 0x0
  471f14:	ebfc6919 	bl	38c380 <_Z10CustomFreePvi>
  471f18:	e59d1044 	ldr	r1, [sp, #68]
  471f1c:	e2855001 	add	r5, r5, #1	; 0x1
  471f20:	e08b3001 	add	r3, fp, r1
  471f24:	e584301c 	str	r3, [r4, #28]
  471f28:	e59d2040 	ldr	r2, [sp, #64]
  471f2c:	e584b014 	str	fp, [r4, #20]
  471f30:	e5842018 	str	r2, [r4, #24]
  471f34:	eafffcb9 	b	471220 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x6f0>
  471f38:	e51f0f68 	ldr	r0, [pc, #-3944]	; 470fd8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4a8>
  471f3c:	e3a010a6 	mov	r1, #166	; 0xa6
  471f40:	e51f2f6c 	ldr	r2, [pc, #-3948]	; 470fdc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4ac>
  471f44:	e51f3f6c 	ldr	r3, [pc, #-3948]	; 470fe0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4b0>
  471f48:	e08f0000 	add	r0, pc, r0
  471f4c:	e08f2002 	add	r2, pc, r2
  471f50:	e08f3003 	add	r3, pc, r3
  471f54:	ebfbfd09 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  471f58:	e59d00cc 	ldr	r0, [sp, #204]
  471f5c:	eafffc27 	b	471000 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4d0>
  471f60:	e51f0f84 	ldr	r0, [pc, #-3972]	; 470fe4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4b4>
  471f64:	e3a010a6 	mov	r1, #166	; 0xa6
  471f68:	e51f2f88 	ldr	r2, [pc, #-3976]	; 470fe8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4b8>
  471f6c:	e51f3f88 	ldr	r3, [pc, #-3976]	; 470fec <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4bc>
  471f70:	e08f0000 	add	r0, pc, r0
  471f74:	e08f2002 	add	r2, pc, r2
  471f78:	e08f3003 	add	r3, pc, r3
  471f7c:	ebfbfcff 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  471f80:	e59d00cc 	ldr	r0, [sp, #204]
  471f84:	eafffc2c 	b	47103c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x50c>
  471f88:	e51f0fa0 	ldr	r0, [pc, #-4000]	; 470ff0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4c0>
  471f8c:	e3a010a6 	mov	r1, #166	; 0xa6
  471f90:	e51f2fa4 	ldr	r2, [pc, #-4004]	; 470ff4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4c4>
  471f94:	e51f3fa4 	ldr	r3, [pc, #-4004]	; 470ff8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4c8>
  471f98:	e08f0000 	add	r0, pc, r0
  471f9c:	e08f2002 	add	r2, pc, r2
  471fa0:	e08f3003 	add	r3, pc, r3
  471fa4:	ebfbfcf5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  471fa8:	e59d302c 	ldr	r3, [sp, #44]
  471fac:	e5930000 	ldr	r0, [r3]
  471fb0:	eafffc29 	b	47105c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x52c>
  471fb4:	e51f0fc0 	ldr	r0, [pc, #-4032]	; 470ffc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4cc>
  471fb8:	e3a010a6 	mov	r1, #166	; 0xa6
  471fbc:	e59f25f0 	ldr	r2, [pc, #1520]	; 4725b4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a84>
  471fc0:	e59f35f0 	ldr	r3, [pc, #1520]	; 4725b8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a88>
  471fc4:	e08f0000 	add	r0, pc, r0
  471fc8:	e08f2002 	add	r2, pc, r2
  471fcc:	e08f3003 	add	r3, pc, r3
  471fd0:	ebfbfcea 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  471fd4:	e59d30dc 	ldr	r3, [sp, #220]
  471fd8:	eafffb6d 	b	470d94 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x264>
  471fdc:	e59f05d8 	ldr	r0, [pc, #1496]	; 4725bc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a8c>
  471fe0:	e3a010a6 	mov	r1, #166	; 0xa6
  471fe4:	e59f25d4 	ldr	r2, [pc, #1492]	; 4725c0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a90>
  471fe8:	e59f35d4 	ldr	r3, [pc, #1492]	; 4725c4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a94>
  471fec:	e08f0000 	add	r0, pc, r0
  471ff0:	e08f2002 	add	r2, pc, r2
  471ff4:	e08f3003 	add	r3, pc, r3
  471ff8:	ebfbfce0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  471ffc:	e59d30d8 	ldr	r3, [sp, #216]
  472000:	eafffb6c 	b	470db8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x288>
  472004:	e59f05bc 	ldr	r0, [pc, #1468]	; 4725c8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a98>
  472008:	e3a010a6 	mov	r1, #166	; 0xa6
  47200c:	e59f25b8 	ldr	r2, [pc, #1464]	; 4725cc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a9c>
  472010:	e59f35b8 	ldr	r3, [pc, #1464]	; 4725d0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1aa0>
  472014:	e08f0000 	add	r0, pc, r0
  472018:	e08f2002 	add	r2, pc, r2
  47201c:	e08f3003 	add	r3, pc, r3
  472020:	ebfbfcd6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472024:	e59d30d4 	ldr	r3, [sp, #212]
  472028:	eafffb9f 	b	470eac <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x37c>
  47202c:	e59f05a0 	ldr	r0, [pc, #1440]	; 4725d4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1aa4>
  472030:	e3a010a6 	mov	r1, #166	; 0xa6
  472034:	e59f259c 	ldr	r2, [pc, #1436]	; 4725d8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1aa8>
  472038:	e59f359c 	ldr	r3, [pc, #1436]	; 4725dc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1aac>
  47203c:	e08f0000 	add	r0, pc, r0
  472040:	e08f2002 	add	r2, pc, r2
  472044:	e08f3003 	add	r3, pc, r3
  472048:	ebfbfccc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47204c:	e59d30d0 	ldr	r3, [sp, #208]
  472050:	eafffdc6 	b	471770 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xc40>
  472054:	e59f0584 	ldr	r0, [pc, #1412]	; 4725e0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1ab0>
  472058:	e3a010a6 	mov	r1, #166	; 0xa6
  47205c:	e59f2580 	ldr	r2, [pc, #1408]	; 4725e4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1ab4>
  472060:	e59f3580 	ldr	r3, [pc, #1408]	; 4725e8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1ab8>
  472064:	e08f0000 	add	r0, pc, r0
  472068:	e08f2002 	add	r2, pc, r2
  47206c:	e08f3003 	add	r3, pc, r3
  472070:	ebfbfcc2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472074:	e59d00cc 	ldr	r0, [sp, #204]
  472078:	eafffdcc 	b	4717b0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xc80>
  47207c:	e59f0568 	ldr	r0, [pc, #1384]	; 4725ec <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1abc>
  472080:	e3a010a6 	mov	r1, #166	; 0xa6
  472084:	e59f2564 	ldr	r2, [pc, #1380]	; 4725f0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1ac0>
  472088:	e59f3564 	ldr	r3, [pc, #1380]	; 4725f4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1ac4>
  47208c:	e08f0000 	add	r0, pc, r0
  472090:	e08f2002 	add	r2, pc, r2
  472094:	e08f3003 	add	r3, pc, r3
  472098:	ebfbfcb8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47209c:	e59d30d4 	ldr	r3, [sp, #212]
  4720a0:	eafffd9a 	b	471710 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xbe0>
  4720a4:	e59f054c 	ldr	r0, [pc, #1356]	; 4725f8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1ac8>
  4720a8:	e3a010a6 	mov	r1, #166	; 0xa6
  4720ac:	e59f2548 	ldr	r2, [pc, #1352]	; 4725fc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1acc>
  4720b0:	e59f3548 	ldr	r3, [pc, #1352]	; 472600 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1ad0>
  4720b4:	e08f0000 	add	r0, pc, r0
  4720b8:	e08f2002 	add	r2, pc, r2
  4720bc:	e08f3003 	add	r3, pc, r3
  4720c0:	ebfbfcae 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4720c4:	e59d30d4 	ldr	r3, [sp, #212]
  4720c8:	eafffcbf 	b	4713cc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x89c>
  4720cc:	e59f0530 	ldr	r0, [pc, #1328]	; 472604 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1ad4>
  4720d0:	e3a010a6 	mov	r1, #166	; 0xa6
  4720d4:	e59f252c 	ldr	r2, [pc, #1324]	; 472608 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1ad8>
  4720d8:	e59f352c 	ldr	r3, [pc, #1324]	; 47260c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1adc>
  4720dc:	e08f0000 	add	r0, pc, r0
  4720e0:	e08f2002 	add	r2, pc, r2
  4720e4:	e08f3003 	add	r3, pc, r3
  4720e8:	ebfbfca4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4720ec:	e59a0000 	ldr	r0, [sl]
  4720f0:	eafffdb6 	b	4717d0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xca0>
  4720f4:	e59d0034 	ldr	r0, [sp, #52]
  4720f8:	e58d2014 	str	r2, [sp, #20]
  4720fc:	e58d300c 	str	r3, [sp, #12]
  472100:	eb008bc3 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  472104:	e59d2014 	ldr	r2, [sp, #20]
  472108:	e59d300c 	ldr	r3, [sp, #12]
  47210c:	e370021e 	cmn	r0, #-536870911	; 0xe0000001
  472110:	0a000121 	beq	47259c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a6c>
  472114:	e59d0034 	ldr	r0, [sp, #52]
  472118:	e58d2014 	str	r2, [sp, #20]
  47211c:	e58d300c 	str	r3, [sp, #12]
  472120:	eb008bbb 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  472124:	e1a05000 	mov	r5, r0
  472128:	e59d0034 	ldr	r0, [sp, #52]
  47212c:	eb008bb8 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  472130:	e3500000 	cmp	r0, #0	; 0x0
  472134:	11a01000 	movne	r1, r0
  472138:	03a01001 	moveq	r1, #1	; 0x1
  47213c:	e59d0034 	ldr	r0, [sp, #52]
  472140:	e0815005 	add	r5, r1, r5
  472144:	eb008bb2 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  472148:	e59d2014 	ldr	r2, [sp, #20]
  47214c:	e59d300c 	ldr	r3, [sp, #12]
  472150:	e1550000 	cmp	r5, r0
  472154:	33e0520e 	mvncc	r5, #-536870912	; 0xe0000000
  472158:	2a0000df 	bcs	4724dc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x19ac>
  47215c:	e594113c 	ldr	r1, [r4, #316]
  472160:	e3550000 	cmp	r5, #0	; 0x0
  472164:	01a0c005 	moveq	ip, r5
  472168:	e061100b 	rsb	r1, r1, fp
  47216c:	e1a011c1 	asr	r1, r1, #3
  472170:	0a00000b 	beq	4721a4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1674>
  472174:	e1a0c185 	lsl	ip, r5, #3
  472178:	e58d1010 	str	r1, [sp, #16]
  47217c:	e1a0000c 	mov	r0, ip
  472180:	e58d2014 	str	r2, [sp, #20]
  472184:	e58d300c 	str	r3, [sp, #12]
  472188:	e58dc018 	str	ip, [sp, #24]
  47218c:	ebfc6875 	bl	38c368 <_Z11CustomAllocj>
  472190:	e59dc018 	ldr	ip, [sp, #24]
  472194:	e59d300c 	ldr	r3, [sp, #12]
  472198:	e59d2014 	ldr	r2, [sp, #20]
  47219c:	e59d1010 	ldr	r1, [sp, #16]
  4721a0:	e1a05000 	mov	r5, r0
  4721a4:	e0950181 	adds	r0, r5, r1, lsl #3
  4721a8:	0a000005 	beq	4721c4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1694>
  4721ac:	e0833008 	add	r3, r3, r8
  4721b0:	edd37a00 	flds	s15, [r3]
  4721b4:	ee173a90 	fmrs	r3, s15
  4721b8:	e7853181 	str	r3, [r5, r1, lsl #3]
  4721bc:	edd27a01 	flds	s15, [r2, #4]
  4721c0:	edc07a01 	fsts	s15, [r0, #4]
  4721c4:	e594113c 	ldr	r1, [r4, #316]
  4721c8:	e15b0001 	cmp	fp, r1
  4721cc:	01a03005 	moveq	r3, r5
  4721d0:	0a000010 	beq	472218 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x16e8>
  4721d4:	e1a02001 	mov	r2, r1
  4721d8:	e1a03005 	mov	r3, r5
  4721dc:	e3530000 	cmp	r3, #0	; 0x0
  4721e0:	1dd27a00 	fldsne	s15, [r2]
  4721e4:	1dc37a00 	fstsne	s15, [r3]
  4721e8:	1dd27a01 	fldsne	s15, [r2, #4]
  4721ec:	e2822008 	add	r2, r2, #8	; 0x8
  4721f0:	1dc37a01 	fstsne	s15, [r3, #4]
  4721f4:	e15b0002 	cmp	fp, r2
  4721f8:	e2833008 	add	r3, r3, #8	; 0x8
  4721fc:	1afffff6 	bne	4721dc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x16ac>
  472200:	e2813008 	add	r3, r1, #8	; 0x8
  472204:	e063300b 	rsb	r3, r3, fp
  472208:	e3c33007 	bic	r3, r3, #7	; 0x7
  47220c:	e2833008 	add	r3, r3, #8	; 0x8
  472210:	e081b003 	add	fp, r1, r3
  472214:	e0853003 	add	r3, r5, r3
  472218:	e5940140 	ldr	r0, [r4, #320]
  47221c:	e2833008 	add	r3, r3, #8	; 0x8
  472220:	e15b0000 	cmp	fp, r0
  472224:	0a00000f 	beq	472268 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1738>
  472228:	e1a0100b 	mov	r1, fp
  47222c:	e1a02003 	mov	r2, r3
  472230:	e3520000 	cmp	r2, #0	; 0x0
  472234:	1dd17a00 	fldsne	s15, [r1]
  472238:	1dc27a00 	fstsne	s15, [r2]
  47223c:	1dd17a01 	fldsne	s15, [r1, #4]
  472240:	e2811008 	add	r1, r1, #8	; 0x8
  472244:	1dc27a01 	fstsne	s15, [r2, #4]
  472248:	e1500001 	cmp	r0, r1
  47224c:	e2822008 	add	r2, r2, #8	; 0x8
  472250:	1afffff6 	bne	472230 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1700>
  472254:	e28bb008 	add	fp, fp, #8	; 0x8
  472258:	e06b2000 	rsb	r2, fp, r0
  47225c:	e3c22007 	bic	r2, r2, #7	; 0x7
  472260:	e2822008 	add	r2, r2, #8	; 0x8
  472264:	e0833002 	add	r3, r3, r2
  472268:	e594013c 	ldr	r0, [r4, #316]
  47226c:	e3500000 	cmp	r0, #0	; 0x0
  472270:	0a000005 	beq	47228c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x175c>
  472274:	e3a01000 	mov	r1, #0	; 0x0
  472278:	e58d300c 	str	r3, [sp, #12]
  47227c:	e58dc018 	str	ip, [sp, #24]
  472280:	ebfc683e 	bl	38c380 <_Z10CustomFreePvi>
  472284:	e59dc018 	ldr	ip, [sp, #24]
  472288:	e59d300c 	ldr	r3, [sp, #12]
  47228c:	e085c00c 	add	ip, r5, ip
  472290:	e5843140 	str	r3, [r4, #320]
  472294:	e584c144 	str	ip, [r4, #324]
  472298:	e2877001 	add	r7, r7, #1	; 0x1
  47229c:	e584513c 	str	r5, [r4, #316]
  4722a0:	eafffd86 	b	4718c0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xd90>
  4722a4:	e59f0364 	ldr	r0, [pc, #868]	; 472610 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1ae0>
  4722a8:	e3a010a6 	mov	r1, #166	; 0xa6
  4722ac:	e59f2360 	ldr	r2, [pc, #864]	; 472614 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1ae4>
  4722b0:	e59f3360 	ldr	r3, [pc, #864]	; 472618 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1ae8>
  4722b4:	e08f0000 	add	r0, pc, r0
  4722b8:	e08f2002 	add	r2, pc, r2
  4722bc:	e08f3003 	add	r3, pc, r3
  4722c0:	ebfbfc2e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4722c4:	e59d00cc 	ldr	r0, [sp, #204]
  4722c8:	eafffc67 	b	47146c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x93c>
  4722cc:	e59f0348 	ldr	r0, [pc, #840]	; 47261c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1aec>
  4722d0:	e3a010a6 	mov	r1, #166	; 0xa6
  4722d4:	e59f2344 	ldr	r2, [pc, #836]	; 472620 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1af0>
  4722d8:	e59f3344 	ldr	r3, [pc, #836]	; 472624 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1af4>
  4722dc:	e08f0000 	add	r0, pc, r0
  4722e0:	e08f2002 	add	r2, pc, r2
  4722e4:	e08f3003 	add	r3, pc, r3
  4722e8:	ebfbfc24 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4722ec:	e59a0000 	ldr	r0, [sl]
  4722f0:	eafffc65 	b	47148c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x95c>
  4722f4:	e59f032c 	ldr	r0, [pc, #812]	; 472628 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1af8>
  4722f8:	e3a010a6 	mov	r1, #166	; 0xa6
  4722fc:	e59f2328 	ldr	r2, [pc, #808]	; 47262c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1afc>
  472300:	e59f3328 	ldr	r3, [pc, #808]	; 472630 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b00>
  472304:	e08f0000 	add	r0, pc, r0
  472308:	e08f2002 	add	r2, pc, r2
  47230c:	e08f3003 	add	r3, pc, r3
  472310:	ebfbfc1a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472314:	e59d30d0 	ldr	r3, [sp, #208]
  472318:	eafffc43 	b	47142c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x8fc>
  47231c:	e59d0034 	ldr	r0, [sp, #52]
  472320:	e58d2014 	str	r2, [sp, #20]
  472324:	e58d300c 	str	r3, [sp, #12]
  472328:	eb008b39 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  47232c:	e59d2014 	ldr	r2, [sp, #20]
  472330:	e59d300c 	ldr	r3, [sp, #12]
  472334:	e370021e 	cmn	r0, #-536870911	; 0xe0000001
  472338:	0a000094 	beq	472590 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1a60>
  47233c:	e59d0034 	ldr	r0, [sp, #52]
  472340:	e58d2014 	str	r2, [sp, #20]
  472344:	e58d300c 	str	r3, [sp, #12]
  472348:	eb008b31 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  47234c:	e1a05000 	mov	r5, r0
  472350:	e59d0034 	ldr	r0, [sp, #52]
  472354:	eb008b2e 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  472358:	e3500000 	cmp	r0, #0	; 0x0
  47235c:	11a01000 	movne	r1, r0
  472360:	03a01001 	moveq	r1, #1	; 0x1
  472364:	e59d0034 	ldr	r0, [sp, #52]
  472368:	e0815005 	add	r5, r1, r5
  47236c:	eb008b28 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  472370:	e59d2014 	ldr	r2, [sp, #20]
  472374:	e59d300c 	ldr	r3, [sp, #12]
  472378:	e1550000 	cmp	r5, r0
  47237c:	33e0520e 	mvncc	r5, #-536870912	; 0xe0000000
  472380:	2a000051 	bcs	4724cc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x199c>
  472384:	e5941130 	ldr	r1, [r4, #304]
  472388:	e3550000 	cmp	r5, #0	; 0x0
  47238c:	01a0c005 	moveq	ip, r5
  472390:	e061100b 	rsb	r1, r1, fp
  472394:	e1a011c1 	asr	r1, r1, #3
  472398:	0a00000b 	beq	4723cc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x189c>
  47239c:	e1a0c185 	lsl	ip, r5, #3
  4723a0:	e58d1010 	str	r1, [sp, #16]
  4723a4:	e1a0000c 	mov	r0, ip
  4723a8:	e58d2014 	str	r2, [sp, #20]
  4723ac:	e58d300c 	str	r3, [sp, #12]
  4723b0:	e58dc018 	str	ip, [sp, #24]
  4723b4:	ebfc67eb 	bl	38c368 <_Z11CustomAllocj>
  4723b8:	e59dc018 	ldr	ip, [sp, #24]
  4723bc:	e59d300c 	ldr	r3, [sp, #12]
  4723c0:	e59d2014 	ldr	r2, [sp, #20]
  4723c4:	e59d1010 	ldr	r1, [sp, #16]
  4723c8:	e1a05000 	mov	r5, r0
  4723cc:	e0950181 	adds	r0, r5, r1, lsl #3
  4723d0:	0a000005 	beq	4723ec <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x18bc>
  4723d4:	e0833008 	add	r3, r3, r8
  4723d8:	edd37a00 	flds	s15, [r3]
  4723dc:	ee173a90 	fmrs	r3, s15
  4723e0:	e7853181 	str	r3, [r5, r1, lsl #3]
  4723e4:	edd27a01 	flds	s15, [r2, #4]
  4723e8:	edc07a01 	fsts	s15, [r0, #4]
  4723ec:	e5941130 	ldr	r1, [r4, #304]
  4723f0:	e15b0001 	cmp	fp, r1
  4723f4:	01a03005 	moveq	r3, r5
  4723f8:	0a000010 	beq	472440 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1910>
  4723fc:	e1a02001 	mov	r2, r1
  472400:	e1a03005 	mov	r3, r5
  472404:	e3530000 	cmp	r3, #0	; 0x0
  472408:	1dd27a00 	fldsne	s15, [r2]
  47240c:	1dc37a00 	fstsne	s15, [r3]
  472410:	1dd27a01 	fldsne	s15, [r2, #4]
  472414:	e2822008 	add	r2, r2, #8	; 0x8
  472418:	1dc37a01 	fstsne	s15, [r3, #4]
  47241c:	e15b0002 	cmp	fp, r2
  472420:	e2833008 	add	r3, r3, #8	; 0x8
  472424:	1afffff6 	bne	472404 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x18d4>
  472428:	e2813008 	add	r3, r1, #8	; 0x8
  47242c:	e063300b 	rsb	r3, r3, fp
  472430:	e3c33007 	bic	r3, r3, #7	; 0x7
  472434:	e2833008 	add	r3, r3, #8	; 0x8
  472438:	e081b003 	add	fp, r1, r3
  47243c:	e0853003 	add	r3, r5, r3
  472440:	e5940134 	ldr	r0, [r4, #308]
  472444:	e2833008 	add	r3, r3, #8	; 0x8
  472448:	e150000b 	cmp	r0, fp
  47244c:	0a00000f 	beq	472490 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1960>
  472450:	e1a0100b 	mov	r1, fp
  472454:	e1a02003 	mov	r2, r3
  472458:	e3520000 	cmp	r2, #0	; 0x0
  47245c:	1dd17a00 	fldsne	s15, [r1]
  472460:	1dc27a00 	fstsne	s15, [r2]
  472464:	1dd17a01 	fldsne	s15, [r1, #4]
  472468:	e2811008 	add	r1, r1, #8	; 0x8
  47246c:	1dc27a01 	fstsne	s15, [r2, #4]
  472470:	e1500001 	cmp	r0, r1
  472474:	e2822008 	add	r2, r2, #8	; 0x8
  472478:	1afffff6 	bne	472458 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1928>
  47247c:	e28bb008 	add	fp, fp, #8	; 0x8
  472480:	e06b2000 	rsb	r2, fp, r0
  472484:	e3c22007 	bic	r2, r2, #7	; 0x7
  472488:	e2822008 	add	r2, r2, #8	; 0x8
  47248c:	e0833002 	add	r3, r3, r2
  472490:	e5940130 	ldr	r0, [r4, #304]
  472494:	e3500000 	cmp	r0, #0	; 0x0
  472498:	0a000005 	beq	4724b4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1984>
  47249c:	e3a01000 	mov	r1, #0	; 0x0
  4724a0:	e58d300c 	str	r3, [sp, #12]
  4724a4:	e58dc018 	str	ip, [sp, #24]
  4724a8:	ebfc67b4 	bl	38c380 <_Z10CustomFreePvi>
  4724ac:	e59dc018 	ldr	ip, [sp, #24]
  4724b0:	e59d300c 	ldr	r3, [sp, #12]
  4724b4:	e085c00c 	add	ip, r5, ip
  4724b8:	e5843134 	str	r3, [r4, #308]
  4724bc:	e584c138 	str	ip, [r4, #312]
  4724c0:	e2877001 	add	r7, r7, #1	; 0x1
  4724c4:	e5845130 	str	r5, [r4, #304]
  4724c8:	eafffc2b 	b	47157c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xa4c>
  4724cc:	e3e0120e 	mvn	r1, #-536870912	; 0xe0000000
  4724d0:	e1550001 	cmp	r5, r1
  4724d4:	21a05001 	movcs	r5, r1
  4724d8:	eaffffa9 	b	472384 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1854>
  4724dc:	e3e0120e 	mvn	r1, #-536870912	; 0xe0000000
  4724e0:	e1550001 	cmp	r5, r1
  4724e4:	21a05001 	movcs	r5, r1
  4724e8:	eaffff1b 	b	47215c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x162c>
  4724ec:	e59f0140 	ldr	r0, [pc, #320]	; 472634 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b04>
  4724f0:	e28110a6 	add	r1, r1, #166	; 0xa6
  4724f4:	e59f213c 	ldr	r2, [pc, #316]	; 472638 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b08>
  4724f8:	e59f313c 	ldr	r3, [pc, #316]	; 47263c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b0c>
  4724fc:	e08f0000 	add	r0, pc, r0
  472500:	e08f2002 	add	r2, pc, r2
  472504:	e08f3003 	add	r3, pc, r3
  472508:	ebfbfb9c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47250c:	e5941184 	ldr	r1, [r4, #388]
  472510:	eafffd83 	b	471b24 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0xff4>
  472514:	e59f0124 	ldr	r0, [pc, #292]	; 472640 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b10>
  472518:	e28110a6 	add	r1, r1, #166	; 0xa6
  47251c:	e59f2120 	ldr	r2, [pc, #288]	; 472644 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b14>
  472520:	e59f3120 	ldr	r3, [pc, #288]	; 472648 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b18>
  472524:	e08f0000 	add	r0, pc, r0
  472528:	e08f2002 	add	r2, pc, r2
  47252c:	e08f3003 	add	r3, pc, r3
  472530:	ebfbfb92 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472534:	e5941184 	ldr	r1, [r4, #388]
  472538:	eafffd88 	b	471b60 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1030>
  47253c:	e59f0108 	ldr	r0, [pc, #264]	; 47264c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b1c>
  472540:	e28110a6 	add	r1, r1, #166	; 0xa6
  472544:	e59f2104 	ldr	r2, [pc, #260]	; 472650 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b20>
  472548:	e59f3104 	ldr	r3, [pc, #260]	; 472654 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b24>
  47254c:	e08f0000 	add	r0, pc, r0
  472550:	e08f2002 	add	r2, pc, r2
  472554:	e08f3003 	add	r3, pc, r3
  472558:	ebfbfb88 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47255c:	e5941184 	ldr	r1, [r4, #388]
  472560:	eafffdc1 	b	471c6c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x113c>
  472564:	e59f00ec 	ldr	r0, [pc, #236]	; 472658 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b28>
  472568:	e3a010a6 	mov	r1, #166	; 0xa6
  47256c:	e59f20e8 	ldr	r2, [pc, #232]	; 47265c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b2c>
  472570:	e59f30e8 	ldr	r3, [pc, #232]	; 472660 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b30>
  472574:	e08f0000 	add	r0, pc, r0
  472578:	e08f2002 	add	r2, pc, r2
  47257c:	e08f3003 	add	r3, pc, r3
  472580:	ebfbfb7e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472584:	e5940184 	ldr	r0, [r4, #388]
  472588:	eafffdcb 	b	471cbc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x118c>
  47258c:	ebfbf926 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  472590:	e59f00cc 	ldr	r0, [pc, #204]	; 472664 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b34>
  472594:	e08f0000 	add	r0, pc, r0
  472598:	eb1f1be4 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  47259c:	e59f00c4 	ldr	r0, [pc, #196]	; 472668 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b38>
  4725a0:	e08f0000 	add	r0, pc, r0
  4725a4:	eb1f1be1 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4725a8:	e59f00bc 	ldr	r0, [pc, #188]	; 47266c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1b3c>
  4725ac:	e08f0000 	add	r0, pc, r0
  4725b0:	eb1f1bde 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4725b4:	008c788c 	.word	0x008c788c
  4725b8:	008b7e04 	.word	0x008b7e04
  4725bc:	008b7da8 	.word	0x008b7da8
  4725c0:	008c78b4 	.word	0x008c78b4
  4725c4:	008b7ddc 	.word	0x008b7ddc
  4725c8:	008b7d80 	.word	0x008b7d80
  4725cc:	008c783c 	.word	0x008c783c
  4725d0:	008b7db4 	.word	0x008b7db4
  4725d4:	008b7d58 	.word	0x008b7d58
  4725d8:	008c7864 	.word	0x008c7864
  4725dc:	008b7d8c 	.word	0x008b7d8c
  4725e0:	008b7d30 	.word	0x008b7d30
  4725e4:	008c75c4 	.word	0x008c75c4
  4725e8:	008b7d64 	.word	0x008b7d64
  4725ec:	008b7d08 	.word	0x008b7d08
  4725f0:	008c77c4 	.word	0x008c77c4
  4725f4:	008b7d3c 	.word	0x008b7d3c
  4725f8:	008b7ce0 	.word	0x008b7ce0
  4725fc:	008c779c 	.word	0x008c779c
  472600:	008b7d14 	.word	0x008b7d14
  472604:	008b7cb8 	.word	0x008b7cb8
  472608:	008c75a4 	.word	0x008c75a4
  47260c:	008b7cec 	.word	0x008b7cec
  472610:	008b7ae0 	.word	0x008b7ae0
  472614:	008c7374 	.word	0x008c7374
  472618:	008b7b14 	.word	0x008b7b14
  47261c:	008b7ab8 	.word	0x008b7ab8
  472620:	008c73a4 	.word	0x008c73a4
  472624:	008b7aec 	.word	0x008b7aec
  472628:	008b7a90 	.word	0x008b7a90
  47262c:	008c759c 	.word	0x008c759c
  472630:	008b7ac4 	.word	0x008b7ac4
  472634:	008b7898 	.word	0x008b7898
  472638:	008c7000 	.word	0x008c7000
  47263c:	008b78cc 	.word	0x008b78cc
  472640:	008b7870 	.word	0x008b7870
  472644:	008c6fd8 	.word	0x008c6fd8
  472648:	008b78a4 	.word	0x008b78a4
  47264c:	008b7848 	.word	0x008b7848
  472650:	008c6fb0 	.word	0x008c6fb0
  472654:	008b787c 	.word	0x008b787c
  472658:	008b7820 	.word	0x008b7820
  47265c:	008c6f88 	.word	0x008c6f88
  472660:	008b7854 	.word	0x008b7854
  472664:	008b7908 	.word	0x008b7908
  472668:	008b78fc 	.word	0x008b78fc
  47266c:	008b78f0 	.word	0x008b78f0
