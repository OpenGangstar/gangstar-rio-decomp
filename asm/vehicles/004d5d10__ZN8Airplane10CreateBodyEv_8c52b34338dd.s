/* _ZN8Airplane10CreateBodyEv
 * Airplane::CreateBody()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20873
 * Address: 0x004d5d10  Size: 0x1ae4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 20873
 * Status: analysis listing
 */

004d5d10 <_ZN8Airplane10CreateBodyEv>:
  4d5d10:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4d5d14:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  4d5d18:	e59f61c8 	ldr	r6, [pc, #456]	; 4d5ee8 <_ZN8Airplane10CreateBodyEv+0x1d8>
  4d5d1c:	e59f31c8 	ldr	r3, [pc, #456]	; 4d5eec <_ZN8Airplane10CreateBodyEv+0x1dc>
  4d5d20:	e1a04000 	mov	r4, r0
  4d5d24:	e08f6006 	add	r6, pc, r6
  4d5d28:	e5900024 	ldr	r0, [r0, #36]
  4d5d2c:	e24ddd12 	sub	sp, sp, #1152	; 0x480
  4d5d30:	e7963003 	ldr	r3, [r6, r3]
  4d5d34:	e3500000 	cmp	r0, #0	; 0x0
  4d5d38:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4d5d3c:	e5935000 	ldr	r5, [r3]
  4d5d40:	0a000028 	beq	4d5de8 <_ZN8Airplane10CreateBodyEv+0xd8>
  4d5d44:	e5903000 	ldr	r3, [r0]
  4d5d48:	e28d1e45 	add	r1, sp, #1104	; 0x450
  4d5d4c:	eddf7a63 	flds	s15, [pc, #396]
  4d5d50:	e2811004 	add	r1, r1, #4	; 0x4
  4d5d54:	ee172a90 	fmrs	r2, s15
  4d5d58:	e59330a8 	ldr	r3, [r3, #168]
  4d5d5c:	e58d245c 	str	r2, [sp, #1116]
  4d5d60:	e58d2454 	str	r2, [sp, #1108]
  4d5d64:	e58d2458 	str	r2, [sp, #1112]
  4d5d68:	e12fff33 	blx	r3
  4d5d6c:	e5940024 	ldr	r0, [r4, #36]
  4d5d70:	e3500000 	cmp	r0, #0	; 0x0
  4d5d74:	0a000577 	beq	4d7358 <_ZN8Airplane10CreateBodyEv+0x1648>
  4d5d78:	eef77a00 	fconsts	s15, #112
  4d5d7c:	e5903000 	ldr	r3, [r0]
  4d5d80:	e28d1d11 	add	r1, sp, #1088	; 0x440
  4d5d84:	e2811008 	add	r1, r1, #8	; 0x8
  4d5d88:	e5933098 	ldr	r3, [r3, #152]
  4d5d8c:	ee178a90 	fmrs	r8, s15
  4d5d90:	e58d8450 	str	r8, [sp, #1104]
  4d5d94:	e58d8448 	str	r8, [sp, #1096]
  4d5d98:	e58d844c 	str	r8, [sp, #1100]
  4d5d9c:	e12fff33 	blx	r3
  4d5da0:	e5940024 	ldr	r0, [r4, #36]
  4d5da4:	e3500000 	cmp	r0, #0	; 0x0
  4d5da8:	0a000574 	beq	4d7380 <_ZN8Airplane10CreateBodyEv+0x1670>
  4d5dac:	e5903000 	ldr	r3, [r0]
  4d5db0:	eddf7a4a 	flds	s15, [pc, #296]
  4d5db4:	e28d1ff6 	add	r1, sp, #984	; 0x3d8
  4d5db8:	e59330a0 	ldr	r3, [r3, #160]
  4d5dbc:	edcd7af8 	fsts	s15, [sp, #992]
  4d5dc0:	edcd7af6 	fsts	s15, [sp, #984]
  4d5dc4:	edcd7af7 	fsts	s15, [sp, #988]
  4d5dc8:	eef77a00 	fconsts	s15, #112
  4d5dcc:	edcd7af9 	fsts	s15, [sp, #996]
  4d5dd0:	e12fff33 	blx	r3
  4d5dd4:	e5940024 	ldr	r0, [r4, #36]
  4d5dd8:	e3500000 	cmp	r0, #0	; 0x0
  4d5ddc:	0a000553 	beq	4d7330 <_ZN8Airplane10CreateBodyEv+0x1620>
  4d5de0:	e3a01001 	mov	r1, #1	; 0x1
  4d5de4:	eb070bc5 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4d5de8:	e594309c 	ldr	r3, [r4, #156]
  4d5dec:	e3530000 	cmp	r3, #0	; 0x0
  4d5df0:	0a0005bc 	beq	4d74e8 <_ZN8Airplane10CreateBodyEv+0x17d8>
  4d5df4:	e1a00003 	mov	r0, r3
  4d5df8:	e5933000 	ldr	r3, [r3]
  4d5dfc:	e1a0e00f 	mov	lr, pc
  4d5e00:	e593f044 	ldr	pc, [r3, #68]
  4d5e04:	edd08a05 	flds	s17, [r0, #20]
  4d5e08:	ed90aa00 	flds	s20, [r0]
  4d5e0c:	edd0aa01 	flds	s21, [r0, #4]
  4d5e10:	ed90ba02 	flds	s22, [r0, #8]
  4d5e14:	edd09a03 	flds	s19, [r0, #12]
  4d5e18:	ed908a04 	flds	s16, [r0, #16]
  4d5e1c:	ed9f7a30 	flds	s14, [pc, #192]
  4d5e20:	eec88a87 	fdivs	s17, s17, s14
  4d5e24:	eddf7a2d 	flds	s15, [pc, #180]
  4d5e28:	edcd7a89 	fsts	s15, [sp, #548]
  4d5e2c:	edcd7a82 	fsts	s15, [sp, #520]
  4d5e30:	edcd7a83 	fsts	s15, [sp, #524]
  4d5e34:	edcd7a84 	fsts	s15, [sp, #528]
  4d5e38:	edcd7a85 	fsts	s15, [sp, #532]
  4d5e3c:	edcd7a86 	fsts	s15, [sp, #536]
  4d5e40:	edcd7a87 	fsts	s15, [sp, #540]
  4d5e44:	edcd7a88 	fsts	s15, [sp, #544]
  4d5e48:	e1a00005 	mov	r0, r5
  4d5e4c:	e28d1f81 	add	r1, sp, #516	; 0x204
  4d5e50:	e3a07001 	mov	r7, #1	; 0x1
  4d5e54:	e3a08000 	mov	r8, #0	; 0x0
  4d5e58:	e3a03002 	mov	r3, #2	; 0x2
  4d5e5c:	e58d8230 	str	r8, [sp, #560]
  4d5e60:	e58d3204 	str	r3, [sp, #516]
  4d5e64:	e5cd7228 	strb	r7, [sp, #552]
  4d5e68:	e5cd7229 	strb	r7, [sp, #553]
  4d5e6c:	e5cd822a 	strb	r8, [sp, #554]
  4d5e70:	e5cd722c 	strb	r7, [sp, #556]
  4d5e74:	e5cd722b 	strb	r7, [sp, #555]
  4d5e78:	ee8b9a07 	fdivs	s18, s22, s14
  4d5e7c:	edcd8a8f 	fsts	s17, [sp, #572]
  4d5e80:	eef77a00 	fconsts	s15, #112
  4d5e84:	ed8d9a8e 	fsts	s18, [sp, #568]
  4d5e88:	edcd7a8d 	fsts	s15, [sp, #564]
  4d5e8c:	eb12579a 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  4d5e90:	e59f1058 	ldr	r1, [pc, #88]	; 4d5ef0 <_ZN8Airplane10CreateBodyEv+0x1e0>
  4d5e94:	e300274f 	movw	r2, #1871	; 0x74f
  4d5e98:	e1a03007 	mov	r3, r7
  4d5e9c:	e08f1001 	add	r1, pc, r1
  4d5ea0:	e5840184 	str	r0, [r4, #388]
  4d5ea4:	e58080a4 	str	r8, [r0, #164]
  4d5ea8:	e3a000a0 	mov	r0, #160	; 0xa0
  4d5eac:	ebfad8fe 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4d5eb0:	e59412dc 	ldr	r1, [r4, #732]
  4d5eb4:	e1a03007 	mov	r3, r7
  4d5eb8:	e5942184 	ldr	r2, [r4, #388]
  4d5ebc:	e0811007 	add	r1, r1, r7
  4d5ec0:	e1a05000 	mov	r5, r0
  4d5ec4:	ebfc031e 	bl	3d6b44 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  4d5ec8:	e59432dc 	ldr	r3, [r4, #732]
  4d5ecc:	e584502c 	str	r5, [r4, #44]
  4d5ed0:	e1530008 	cmp	r3, r8
  4d5ed4:	da000018 	ble	4d5f3c <_ZN8Airplane10CreateBodyEv+0x22c>
  4d5ed8:	e1a00005 	mov	r0, r5
  4d5edc:	ea00000f 	b	4d5f20 <_ZN8Airplane10CreateBodyEv+0x210>
  4d5ee0:	00000000 	.word	0x00000000
  4d5ee4:	42c80000 	.word	0x42c80000
  4d5ee8:	009af780 	.word	0x009af780
  4d5eec:	0000192c 	.word	0x0000192c
  4d5ef0:	0086d64c 	.word	0x0086d64c
  4d5ef4:	0086d644 	.word	0x0086d644
  4d5ef8:	0086d5e0 	.word	0x0086d5e0
  4d5efc:	0086d578 	.word	0x0086d578
  4d5f00:	0086d510 	.word	0x0086d510
  4d5f04:	0086d494 	.word	0x0086d494
  4d5f08:	0086d430 	.word	0x0086d430
  4d5f0c:	0086d3c8 	.word	0x0086d3c8
  4d5f10:	0086d360 	.word	0x0086d360
  4d5f14:	000026a0 	.word	0x000026a0
  4d5f18:	00001828 	.word	0x00001828
  4d5f1c:	e594002c 	ldr	r0, [r4, #44]
  4d5f20:	e2888001 	add	r8, r8, #1	; 0x1
  4d5f24:	e3a02001 	mov	r2, #1	; 0x1
  4d5f28:	e1a01008 	mov	r1, r8
  4d5f2c:	ebfc2c61 	bl	3e10b8 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  4d5f30:	e59432dc 	ldr	r3, [r4, #732]
  4d5f34:	e1530008 	cmp	r3, r8
  4d5f38:	cafffff7 	bgt	4d5f1c <_ZN8Airplane10CreateBodyEv+0x20c>
  4d5f3c:	ee799aca 	fsubs	s19, s19, s20
  4d5f40:	e5941024 	ldr	r1, [r4, #36]
  4d5f44:	e3a03000 	mov	r3, #0	; 0x0
  4d5f48:	e58d33d4 	str	r3, [sp, #980]
  4d5f4c:	e1510003 	cmp	r1, r3
  4d5f50:	e58d33c8 	str	r3, [sp, #968]
  4d5f54:	e58d33cc 	str	r3, [sp, #972]
  4d5f58:	e58d33d0 	str	r3, [sp, #976]
  4d5f5c:	ee38da6a 	fsubs	s26, s16, s21
  4d5f60:	edc49acb 	fsts	s19, [r4, #812]
  4d5f64:	ed84daca 	fsts	s26, [r4, #808]
  4d5f68:	0a000590 	beq	4d75b0 <_ZN8Airplane10CreateBodyEv+0x18a0>
  4d5f6c:	e51f2080 	ldr	r2, [pc, #-128]	; 4d5ef4 <_ZN8Airplane10CreateBodyEv+0x1e4>
  4d5f70:	e28d0d12 	add	r0, sp, #1152	; 0x480
  4d5f74:	e2800004 	add	r0, r0, #4	; 0x4
  4d5f78:	e08f2002 	add	r2, pc, r2
  4d5f7c:	eb070a8f 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d5f80:	e59d5484 	ldr	r5, [sp, #1156]
  4d5f84:	e3550000 	cmp	r5, #0	; 0x0
  4d5f88:	0a000005 	beq	4d5fa4 <_ZN8Airplane10CreateBodyEv+0x294>
  4d5f8c:	e5953000 	ldr	r3, [r5]
  4d5f90:	e3a01001 	mov	r1, #1	; 0x1
  4d5f94:	e513000c 	ldr	r0, [r3, #-12]
  4d5f98:	e2800004 	add	r0, r0, #4	; 0x4
  4d5f9c:	e0850000 	add	r0, r5, r0
  4d5fa0:	ebfac326 	bl	386c40 <__aeabi_uwrite8+0x610>
  4d5fa4:	e59d33c8 	ldr	r3, [sp, #968]
  4d5fa8:	e58d53c8 	str	r5, [sp, #968]
  4d5fac:	e3530000 	cmp	r3, #0	; 0x0
  4d5fb0:	0a000003 	beq	4d5fc4 <_ZN8Airplane10CreateBodyEv+0x2b4>
  4d5fb4:	e5932000 	ldr	r2, [r3]
  4d5fb8:	e512000c 	ldr	r0, [r2, #-12]
  4d5fbc:	e0830000 	add	r0, r3, r0
  4d5fc0:	ebfacd85 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d5fc4:	e59d3484 	ldr	r3, [sp, #1156]
  4d5fc8:	e3530000 	cmp	r3, #0	; 0x0
  4d5fcc:	0a000003 	beq	4d5fe0 <_ZN8Airplane10CreateBodyEv+0x2d0>
  4d5fd0:	e5932000 	ldr	r2, [r3]
  4d5fd4:	e512000c 	ldr	r0, [r2, #-12]
  4d5fd8:	e0830000 	add	r0, r3, r0
  4d5fdc:	ebfacd7e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d5fe0:	e5941024 	ldr	r1, [r4, #36]
  4d5fe4:	e3510000 	cmp	r1, #0	; 0x0
  4d5fe8:	0a0005b6 	beq	4d76c8 <_ZN8Airplane10CreateBodyEv+0x19b8>
  4d5fec:	e51f20fc 	ldr	r2, [pc, #-252]	; 4d5ef8 <_ZN8Airplane10CreateBodyEv+0x1e8>
  4d5ff0:	e28d0d12 	add	r0, sp, #1152	; 0x480
  4d5ff4:	e08f2002 	add	r2, pc, r2
  4d5ff8:	eb070a70 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d5ffc:	e59d5480 	ldr	r5, [sp, #1152]
  4d6000:	e3550000 	cmp	r5, #0	; 0x0
  4d6004:	0a000005 	beq	4d6020 <_ZN8Airplane10CreateBodyEv+0x310>
  4d6008:	e5953000 	ldr	r3, [r5]
  4d600c:	e3a01001 	mov	r1, #1	; 0x1
  4d6010:	e513000c 	ldr	r0, [r3, #-12]
  4d6014:	e2800004 	add	r0, r0, #4	; 0x4
  4d6018:	e0850000 	add	r0, r5, r0
  4d601c:	ebfac307 	bl	386c40 <__aeabi_uwrite8+0x610>
  4d6020:	e59d33cc 	ldr	r3, [sp, #972]
  4d6024:	e58d53cc 	str	r5, [sp, #972]
  4d6028:	e3530000 	cmp	r3, #0	; 0x0
  4d602c:	0a000003 	beq	4d6040 <_ZN8Airplane10CreateBodyEv+0x330>
  4d6030:	e5932000 	ldr	r2, [r3]
  4d6034:	e512000c 	ldr	r0, [r2, #-12]
  4d6038:	e0830000 	add	r0, r3, r0
  4d603c:	ebfacd66 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d6040:	e59d3480 	ldr	r3, [sp, #1152]
  4d6044:	e3530000 	cmp	r3, #0	; 0x0
  4d6048:	0a000003 	beq	4d605c <_ZN8Airplane10CreateBodyEv+0x34c>
  4d604c:	e5932000 	ldr	r2, [r3]
  4d6050:	e512000c 	ldr	r0, [r2, #-12]
  4d6054:	e0830000 	add	r0, r3, r0
  4d6058:	ebfacd5f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d605c:	e5941024 	ldr	r1, [r4, #36]
  4d6060:	e3510000 	cmp	r1, #0	; 0x0
  4d6064:	0a0005a1 	beq	4d76f0 <_ZN8Airplane10CreateBodyEv+0x19e0>
  4d6068:	e51f2174 	ldr	r2, [pc, #-372]	; 4d5efc <_ZN8Airplane10CreateBodyEv+0x1ec>
  4d606c:	e28d0e47 	add	r0, sp, #1136	; 0x470
  4d6070:	e280000c 	add	r0, r0, #12	; 0xc
  4d6074:	e08f2002 	add	r2, pc, r2
  4d6078:	eb070a50 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d607c:	e59d547c 	ldr	r5, [sp, #1148]
  4d6080:	e3550000 	cmp	r5, #0	; 0x0
  4d6084:	0a000005 	beq	4d60a0 <_ZN8Airplane10CreateBodyEv+0x390>
  4d6088:	e5953000 	ldr	r3, [r5]
  4d608c:	e3a01001 	mov	r1, #1	; 0x1
  4d6090:	e513000c 	ldr	r0, [r3, #-12]
  4d6094:	e2800004 	add	r0, r0, #4	; 0x4
  4d6098:	e0850000 	add	r0, r5, r0
  4d609c:	ebfac2e7 	bl	386c40 <__aeabi_uwrite8+0x610>
  4d60a0:	e59d33d0 	ldr	r3, [sp, #976]
  4d60a4:	e58d53d0 	str	r5, [sp, #976]
  4d60a8:	e3530000 	cmp	r3, #0	; 0x0
  4d60ac:	0a000003 	beq	4d60c0 <_ZN8Airplane10CreateBodyEv+0x3b0>
  4d60b0:	e5932000 	ldr	r2, [r3]
  4d60b4:	e512000c 	ldr	r0, [r2, #-12]
  4d60b8:	e0830000 	add	r0, r3, r0
  4d60bc:	ebfacd46 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d60c0:	e59d347c 	ldr	r3, [sp, #1148]
  4d60c4:	e3530000 	cmp	r3, #0	; 0x0
  4d60c8:	0a000003 	beq	4d60dc <_ZN8Airplane10CreateBodyEv+0x3cc>
  4d60cc:	e5932000 	ldr	r2, [r3]
  4d60d0:	e512000c 	ldr	r0, [r2, #-12]
  4d60d4:	e0830000 	add	r0, r3, r0
  4d60d8:	ebfacd3f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d60dc:	e5941024 	ldr	r1, [r4, #36]
  4d60e0:	e3510000 	cmp	r1, #0	; 0x0
  4d60e4:	0a00054f 	beq	4d7628 <_ZN8Airplane10CreateBodyEv+0x1918>
  4d60e8:	e51f21f0 	ldr	r2, [pc, #-496]	; 4d5f00 <_ZN8Airplane10CreateBodyEv+0x1f0>
  4d60ec:	e28d0e47 	add	r0, sp, #1136	; 0x470
  4d60f0:	e2800008 	add	r0, r0, #8	; 0x8
  4d60f4:	e08f2002 	add	r2, pc, r2
  4d60f8:	eb070a30 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d60fc:	e59d5478 	ldr	r5, [sp, #1144]
  4d6100:	e3550000 	cmp	r5, #0	; 0x0
  4d6104:	0a000005 	beq	4d6120 <_ZN8Airplane10CreateBodyEv+0x410>
  4d6108:	e5953000 	ldr	r3, [r5]
  4d610c:	e3a01001 	mov	r1, #1	; 0x1
  4d6110:	e513000c 	ldr	r0, [r3, #-12]
  4d6114:	e2800004 	add	r0, r0, #4	; 0x4
  4d6118:	e0850000 	add	r0, r5, r0
  4d611c:	ebfac2c7 	bl	386c40 <__aeabi_uwrite8+0x610>
  4d6120:	e59d33d4 	ldr	r3, [sp, #980]
  4d6124:	e58d53d4 	str	r5, [sp, #980]
  4d6128:	e3530000 	cmp	r3, #0	; 0x0
  4d612c:	0a000003 	beq	4d6140 <_ZN8Airplane10CreateBodyEv+0x430>
  4d6130:	e5932000 	ldr	r2, [r3]
  4d6134:	e512000c 	ldr	r0, [r2, #-12]
  4d6138:	e0830000 	add	r0, r3, r0
  4d613c:	ebfacd26 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d6140:	e59d3478 	ldr	r3, [sp, #1144]
  4d6144:	e3530000 	cmp	r3, #0	; 0x0
  4d6148:	0a000003 	beq	4d615c <_ZN8Airplane10CreateBodyEv+0x44c>
  4d614c:	e5932000 	ldr	r2, [r3]
  4d6150:	e512000c 	ldr	r0, [r2, #-12]
  4d6154:	e0830000 	add	r0, r3, r0
  4d6158:	ebfacd1f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d615c:	e5941024 	ldr	r1, [r4, #36]
  4d6160:	e3a03000 	mov	r3, #0	; 0x0
  4d6164:	e58d33c4 	str	r3, [sp, #964]
  4d6168:	e1510003 	cmp	r1, r3
  4d616c:	e58d33b8 	str	r3, [sp, #952]
  4d6170:	e58d33bc 	str	r3, [sp, #956]
  4d6174:	e58d33c0 	str	r3, [sp, #960]
  4d6178:	0a000534 	beq	4d7650 <_ZN8Airplane10CreateBodyEv+0x1940>
  4d617c:	e51f2280 	ldr	r2, [pc, #-640]	; 4d5f04 <_ZN8Airplane10CreateBodyEv+0x1f4>
  4d6180:	e28d0e47 	add	r0, sp, #1136	; 0x470
  4d6184:	e2800004 	add	r0, r0, #4	; 0x4
  4d6188:	e08f2002 	add	r2, pc, r2
  4d618c:	eb070a0b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d6190:	e59d5474 	ldr	r5, [sp, #1140]
  4d6194:	e3550000 	cmp	r5, #0	; 0x0
  4d6198:	0a000005 	beq	4d61b4 <_ZN8Airplane10CreateBodyEv+0x4a4>
  4d619c:	e5953000 	ldr	r3, [r5]
  4d61a0:	e3a01001 	mov	r1, #1	; 0x1
  4d61a4:	e513000c 	ldr	r0, [r3, #-12]
  4d61a8:	e2800004 	add	r0, r0, #4	; 0x4
  4d61ac:	e0850000 	add	r0, r5, r0
  4d61b0:	ebfac2a2 	bl	386c40 <__aeabi_uwrite8+0x610>
  4d61b4:	e59d33b8 	ldr	r3, [sp, #952]
  4d61b8:	e58d53b8 	str	r5, [sp, #952]
  4d61bc:	e3530000 	cmp	r3, #0	; 0x0
  4d61c0:	0a000003 	beq	4d61d4 <_ZN8Airplane10CreateBodyEv+0x4c4>
  4d61c4:	e5932000 	ldr	r2, [r3]
  4d61c8:	e512000c 	ldr	r0, [r2, #-12]
  4d61cc:	e0830000 	add	r0, r3, r0
  4d61d0:	ebfacd01 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d61d4:	e59d3474 	ldr	r3, [sp, #1140]
  4d61d8:	e3530000 	cmp	r3, #0	; 0x0
  4d61dc:	0a000003 	beq	4d61f0 <_ZN8Airplane10CreateBodyEv+0x4e0>
  4d61e0:	e5932000 	ldr	r2, [r3]
  4d61e4:	e512000c 	ldr	r0, [r2, #-12]
  4d61e8:	e0830000 	add	r0, r3, r0
  4d61ec:	ebfaccfa 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d61f0:	e5941024 	ldr	r1, [r4, #36]
  4d61f4:	e3510000 	cmp	r1, #0	; 0x0
  4d61f8:	0a00051e 	beq	4d7678 <_ZN8Airplane10CreateBodyEv+0x1968>
  4d61fc:	e51f22fc 	ldr	r2, [pc, #-764]	; 4d5f08 <_ZN8Airplane10CreateBodyEv+0x1f8>
  4d6200:	e28d0e47 	add	r0, sp, #1136	; 0x470
  4d6204:	e08f2002 	add	r2, pc, r2
  4d6208:	eb0709ec 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d620c:	e59d5470 	ldr	r5, [sp, #1136]
  4d6210:	e3550000 	cmp	r5, #0	; 0x0
  4d6214:	0a000005 	beq	4d6230 <_ZN8Airplane10CreateBodyEv+0x520>
  4d6218:	e5953000 	ldr	r3, [r5]
  4d621c:	e3a01001 	mov	r1, #1	; 0x1
  4d6220:	e513000c 	ldr	r0, [r3, #-12]
  4d6224:	e2800004 	add	r0, r0, #4	; 0x4
  4d6228:	e0850000 	add	r0, r5, r0
  4d622c:	ebfac283 	bl	386c40 <__aeabi_uwrite8+0x610>
  4d6230:	e59d33bc 	ldr	r3, [sp, #956]
  4d6234:	e58d53bc 	str	r5, [sp, #956]
  4d6238:	e3530000 	cmp	r3, #0	; 0x0
  4d623c:	0a000003 	beq	4d6250 <_ZN8Airplane10CreateBodyEv+0x540>
  4d6240:	e5932000 	ldr	r2, [r3]
  4d6244:	e512000c 	ldr	r0, [r2, #-12]
  4d6248:	e0830000 	add	r0, r3, r0
  4d624c:	ebfacce2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d6250:	e59d3470 	ldr	r3, [sp, #1136]
  4d6254:	e3530000 	cmp	r3, #0	; 0x0
  4d6258:	0a000003 	beq	4d626c <_ZN8Airplane10CreateBodyEv+0x55c>
  4d625c:	e5932000 	ldr	r2, [r3]
  4d6260:	e512000c 	ldr	r0, [r2, #-12]
  4d6264:	e0830000 	add	r0, r3, r0
  4d6268:	ebfaccdb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d626c:	e5941024 	ldr	r1, [r4, #36]
  4d6270:	e3510000 	cmp	r1, #0	; 0x0
  4d6274:	0a000509 	beq	4d76a0 <_ZN8Airplane10CreateBodyEv+0x1990>
  4d6278:	e51f2374 	ldr	r2, [pc, #-884]	; 4d5f0c <_ZN8Airplane10CreateBodyEv+0x1fc>
  4d627c:	e28d0e46 	add	r0, sp, #1120	; 0x460
  4d6280:	e280000c 	add	r0, r0, #12	; 0xc
  4d6284:	e08f2002 	add	r2, pc, r2
  4d6288:	eb0709cc 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d628c:	e59d546c 	ldr	r5, [sp, #1132]
  4d6290:	e3550000 	cmp	r5, #0	; 0x0
  4d6294:	0a000005 	beq	4d62b0 <_ZN8Airplane10CreateBodyEv+0x5a0>
  4d6298:	e5953000 	ldr	r3, [r5]
  4d629c:	e3a01001 	mov	r1, #1	; 0x1
  4d62a0:	e513000c 	ldr	r0, [r3, #-12]
  4d62a4:	e2800004 	add	r0, r0, #4	; 0x4
  4d62a8:	e0850000 	add	r0, r5, r0
  4d62ac:	ebfac263 	bl	386c40 <__aeabi_uwrite8+0x610>
  4d62b0:	e59d33c0 	ldr	r3, [sp, #960]
  4d62b4:	e58d53c0 	str	r5, [sp, #960]
  4d62b8:	e3530000 	cmp	r3, #0	; 0x0
  4d62bc:	0a000003 	beq	4d62d0 <_ZN8Airplane10CreateBodyEv+0x5c0>
  4d62c0:	e5932000 	ldr	r2, [r3]
  4d62c4:	e512000c 	ldr	r0, [r2, #-12]
  4d62c8:	e0830000 	add	r0, r3, r0
  4d62cc:	ebfaccc2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d62d0:	e59d346c 	ldr	r3, [sp, #1132]
  4d62d4:	e3530000 	cmp	r3, #0	; 0x0
  4d62d8:	0a000003 	beq	4d62ec <_ZN8Airplane10CreateBodyEv+0x5dc>
  4d62dc:	e5932000 	ldr	r2, [r3]
  4d62e0:	e512000c 	ldr	r0, [r2, #-12]
  4d62e4:	e0830000 	add	r0, r3, r0
  4d62e8:	ebfaccbb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d62ec:	e5941024 	ldr	r1, [r4, #36]
  4d62f0:	e3510000 	cmp	r1, #0	; 0x0
  4d62f4:	0a0004b7 	beq	4d75d8 <_ZN8Airplane10CreateBodyEv+0x18c8>
  4d62f8:	e51f23f0 	ldr	r2, [pc, #-1008]	; 4d5f10 <_ZN8Airplane10CreateBodyEv+0x200>
  4d62fc:	e28d0e46 	add	r0, sp, #1120	; 0x460
  4d6300:	e2800008 	add	r0, r0, #8	; 0x8
  4d6304:	e08f2002 	add	r2, pc, r2
  4d6308:	eb0709ac 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d630c:	e59d5468 	ldr	r5, [sp, #1128]
  4d6310:	e3550000 	cmp	r5, #0	; 0x0
  4d6314:	0a000005 	beq	4d6330 <_ZN8Airplane10CreateBodyEv+0x620>
  4d6318:	e5953000 	ldr	r3, [r5]
  4d631c:	e3a01001 	mov	r1, #1	; 0x1
  4d6320:	e513000c 	ldr	r0, [r3, #-12]
  4d6324:	e2800004 	add	r0, r0, #4	; 0x4
  4d6328:	e0850000 	add	r0, r5, r0
  4d632c:	ebfac243 	bl	386c40 <__aeabi_uwrite8+0x610>
  4d6330:	e59d33c4 	ldr	r3, [sp, #964]
  4d6334:	e58d53c4 	str	r5, [sp, #964]
  4d6338:	e3530000 	cmp	r3, #0	; 0x0
  4d633c:	0a000003 	beq	4d6350 <_ZN8Airplane10CreateBodyEv+0x640>
  4d6340:	e5932000 	ldr	r2, [r3]
  4d6344:	e512000c 	ldr	r0, [r2, #-12]
  4d6348:	e0830000 	add	r0, r3, r0
  4d634c:	ebfacca2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d6350:	e59d3468 	ldr	r3, [sp, #1128]
  4d6354:	e3530000 	cmp	r3, #0	; 0x0
  4d6358:	0a000003 	beq	4d636c <_ZN8Airplane10CreateBodyEv+0x65c>
  4d635c:	e5932000 	ldr	r2, [r3]
  4d6360:	e512000c 	ldr	r0, [r2, #-12]
  4d6364:	e0830000 	add	r0, r3, r0
  4d6368:	ebfacc9b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d636c:	e51f1460 	ldr	r1, [pc, #-1120]	; 4d5f14 <_ZN8Airplane10CreateBodyEv+0x204>
  4d6370:	e30f0ef2 	movw	r0, #65266	; 0xfef2
  4d6374:	e51f2464 	ldr	r2, [pc, #-1124]	; 4d5f18 <_ZN8Airplane10CreateBodyEv+0x208>
  4d6378:	e30feef6 	movw	lr, #65270	; 0xfef6
  4d637c:	e30f5ef4 	movw	r5, #65268	; 0xfef4
  4d6380:	e30fced4 	movw	ip, #65236	; 0xfed4
  4d6384:	e58d100c 	str	r1, [sp, #12]
  4d6388:	e28dbd12 	add	fp, sp, #1152	; 0x480
  4d638c:	e58d2010 	str	r2, [sp, #16]
  4d6390:	e30f1ed2 	movw	r1, #65234	; 0xfed2
  4d6394:	e59d300c 	ldr	r3, [sp, #12]
  4d6398:	e30f2ed6 	movw	r2, #65238	; 0xfed6
  4d639c:	e59d9010 	ldr	r9, [sp, #16]
  4d63a0:	e28bb008 	add	fp, fp, #8	; 0x8
  4d63a4:	e34fefff 	movt	lr, #65535	; 0xffff
  4d63a8:	e34f1fff 	movt	r1, #65535	; 0xffff
  4d63ac:	e7968003 	ldr	r8, [r6, r3]
  4d63b0:	e34f2fff 	movt	r2, #65535	; 0xffff
  4d63b4:	e7967009 	ldr	r7, [r6, r9]
  4d63b8:	e34fcfff 	movt	ip, #65535	; 0xffff
  4d63bc:	e34f0fff 	movt	r0, #65535	; 0xffff
  4d63c0:	e34f5fff 	movt	r5, #65535	; 0xffff
  4d63c4:	e3a03000 	mov	r3, #0	; 0x0
  4d63c8:	eddf7afc 	flds	s15, [pc, #1008]
  4d63cc:	e18b30be 	strh	r3, [fp, lr]
  4d63d0:	e3e0a000 	mvn	sl, #0	; 0x0
  4d63d4:	e18b30b2 	strh	r3, [fp, r2]
  4d63d8:	e288e008 	add	lr, r8, #8	; 0x8
  4d63dc:	e3a02001 	mov	r2, #1	; 0x1
  4d63e0:	e18ba0bc 	strh	sl, [fp, ip]
  4d63e4:	e58d3188 	str	r3, [sp, #392]
  4d63e8:	e287c008 	add	ip, r7, #8	; 0x8
  4d63ec:	eddf6afa 	flds	s13, [pc, #1000]
  4d63f0:	e18b20b1 	strh	r2, [fp, r1]
  4d63f4:	ed9f7af5 	flds	s14, [pc, #980]
  4d63f8:	e1a01003 	mov	r1, r3
  4d63fc:	e5cd3358 	strb	r3, [sp, #856]
  4d6400:	edcd6ad3 	fsts	s13, [sp, #844]
  4d6404:	e58d3364 	str	r3, [sp, #868]
  4d6408:	ed8d7a47 	fsts	s14, [sp, #284]
  4d640c:	e58d3368 	str	r3, [sp, #872]
  4d6410:	edcd6adb 	fsts	s13, [sp, #876]
  4d6414:	e5cd3378 	strb	r3, [sp, #888]
  4d6418:	edcd7adc 	fsts	s15, [sp, #880]
  4d641c:	e58d3344 	str	r3, [sp, #836]
  4d6420:	edcd7add 	fsts	s15, [sp, #884]
  4d6424:	e58d3348 	str	r3, [sp, #840]
  4d6428:	edcd7ad4 	fsts	s15, [sp, #848]
  4d642c:	e18ba0b5 	strh	sl, [fp, r5]
  4d6430:	edcd7ad5 	fsts	s15, [sp, #852]
  4d6434:	e58de340 	str	lr, [sp, #832]
  4d6438:	ed8d7a65 	fsts	s14, [sp, #404]
  4d643c:	e58dc114 	str	ip, [sp, #276]
  4d6440:	e18b20b0 	strh	r2, [fp, r0]
  4d6444:	e58d2118 	str	r2, [sp, #280]
  4d6448:	e58de360 	str	lr, [sp, #864]
  4d644c:	e58dc18c 	str	ip, [sp, #396]
  4d6450:	e58d2190 	str	r2, [sp, #400]
  4d6454:	e58d3200 	str	r3, [sp, #512]
  4d6458:	edcd7a66 	fsts	s15, [sp, #408]
  4d645c:	e59d33c8 	ldr	r3, [sp, #968]
  4d6460:	edcd7a67 	fsts	s15, [sp, #412]
  4d6464:	edcd7a48 	fsts	s15, [sp, #288]
  4d6468:	edcd7a49 	fsts	s15, [sp, #292]
  4d646c:	e3530000 	cmp	r3, #0	; 0x0
  4d6470:	01a01003 	moveq	r1, r3
  4d6474:	0a000002 	beq	4d6484 <_ZN8Airplane10CreateBodyEv+0x774>
  4d6478:	e59d13b8 	ldr	r1, [sp, #952]
  4d647c:	e2511000 	subs	r1, r1, #0	; 0x0
  4d6480:	13a01001 	movne	r1, #1	; 0x1
  4d6484:	e59d23cc 	ldr	r2, [sp, #972]
  4d6488:	e3520000 	cmp	r2, #0	; 0x0
  4d648c:	01a01002 	moveq	r1, r2
  4d6490:	0a000003 	beq	4d64a4 <_ZN8Airplane10CreateBodyEv+0x794>
  4d6494:	e59d23bc 	ldr	r2, [sp, #956]
  4d6498:	e3520000 	cmp	r2, #0	; 0x0
  4d649c:	03a01000 	moveq	r1, #0	; 0x0
  4d64a0:	12011001 	andne	r1, r1, #1	; 0x1
  4d64a4:	e59d23d0 	ldr	r2, [sp, #976]
  4d64a8:	e3520000 	cmp	r2, #0	; 0x0
  4d64ac:	01a01002 	moveq	r1, r2
  4d64b0:	0a000003 	beq	4d64c4 <_ZN8Airplane10CreateBodyEv+0x7b4>
  4d64b4:	e59d23c0 	ldr	r2, [sp, #960]
  4d64b8:	e3520000 	cmp	r2, #0	; 0x0
  4d64bc:	03a01000 	moveq	r1, #0	; 0x0
  4d64c0:	12011001 	andne	r1, r1, #1	; 0x1
  4d64c4:	e59d23d4 	ldr	r2, [sp, #980]
  4d64c8:	e3520000 	cmp	r2, #0	; 0x0
  4d64cc:	0a000433 	beq	4d75a0 <_ZN8Airplane10CreateBodyEv+0x1890>
  4d64d0:	e59d23c4 	ldr	r2, [sp, #964]
  4d64d4:	e3520000 	cmp	r2, #0	; 0x0
  4d64d8:	03a01000 	moveq	r1, #0	; 0x0
  4d64dc:	12011001 	andne	r1, r1, #1	; 0x1
  4d64e0:	e58d1014 	str	r1, [sp, #20]
  4d64e4:	e3510000 	cmp	r1, #0	; 0x0
  4d64e8:	1a000372 	bne	4d72b8 <_ZN8Airplane10CreateBodyEv+0x15a8>
  4d64ec:	ed9f7ab4 	flds	s14, [pc, #720]
  4d64f0:	eddf9ab4 	flds	s19, [pc, #720]
  4d64f4:	eddf7ab9 	flds	s15, [pc, #740]
  4d64f8:	ee88aa27 	fdivs	s20, s16, s15
  4d64fc:	e59d0010 	ldr	r0, [sp, #16]
  4d6500:	e30f5eb4 	movw	r5, #65204	; 0xfeb4
  4d6504:	e59dc00c 	ldr	ip, [sp, #12]
  4d6508:	e28dbd12 	add	fp, sp, #1152	; 0x480
  4d650c:	e28bb008 	add	fp, fp, #8	; 0x8
  4d6510:	e34f5fff 	movt	r5, #65535	; 0xffff
  4d6514:	e7960000 	ldr	r0, [r6, r0]
  4d6518:	e30f7eb2 	movw	r7, #65202	; 0xfeb2
  4d651c:	e30f8eb6 	movw	r8, #65206	; 0xfeb6
  4d6520:	e796e00c 	ldr	lr, [r6, ip]
  4d6524:	e34f7fff 	movt	r7, #65535	; 0xffff
  4d6528:	e34f8fff 	movt	r8, #65535	; 0xffff
  4d652c:	e58d0004 	str	r0, [sp, #4]
  4d6530:	e28da09c 	add	sl, sp, #156	; 0x9c
  4d6534:	e28d2e2e 	add	r2, sp, #736	; 0x2e0
  4d6538:	e3e09000 	mvn	r9, #0	; 0x0
  4d653c:	e58d2018 	str	r2, [sp, #24]
  4d6540:	e28d1c03 	add	r1, sp, #768	; 0x300
  4d6544:	e18b90b5 	strh	r9, [fp, r5]
  4d6548:	e1a0000a 	mov	r0, sl
  4d654c:	e59d9004 	ldr	r9, [sp, #4]
  4d6550:	e3a02004 	mov	r2, #4	; 0x4
  4d6554:	e59d3018 	ldr	r3, [sp, #24]
  4d6558:	e3a0c000 	mov	ip, #0	; 0x0
  4d655c:	ed9f8a97 	flds	s16, [pc, #604]
  4d6560:	e18bc0b8 	strh	ip, [fp, r8]
  4d6564:	e58dc110 	str	ip, [sp, #272]
  4d6568:	e28ee008 	add	lr, lr, #8	; 0x8
  4d656c:	e58dc324 	str	ip, [sp, #804]
  4d6570:	ed8d8acc 	fsts	s16, [sp, #816]
  4d6574:	e5cdc338 	strb	ip, [sp, #824]
  4d6578:	ed8d8acd 	fsts	s16, [sp, #820]
  4d657c:	e58dc328 	str	ip, [sp, #808]
  4d6580:	ed8d8a2a 	fsts	s16, [sp, #168]
  4d6584:	e58d101c 	str	r1, [sp, #28]
  4d6588:	ed8d8a2b 	fsts	s16, [sp, #172]
  4d658c:	e58de320 	str	lr, [sp, #800]
  4d6590:	e289e008 	add	lr, r9, #8	; 0x8
  4d6594:	e58de09c 	str	lr, [sp, #156]
  4d6598:	e3a0e001 	mov	lr, #1	; 0x1
  4d659c:	e18be0b7 	strh	lr, [fp, r7]
  4d65a0:	ed8d7ac6 	fsts	s14, [sp, #792]
  4d65a4:	e58de0a0 	str	lr, [sp, #160]
  4d65a8:	ed8d7ac0 	fsts	s14, [sp, #768]
  4d65ac:	edcd9ac2 	fsts	s19, [sp, #776]
  4d65b0:	edcd9ac4 	fsts	s19, [sp, #784]
  4d65b4:	e3a0b008 	mov	fp, #8	; 0x8
  4d65b8:	eecaaaa7 	fdivs	s21, s21, s15
  4d65bc:	ee3aaa69 	fsubs	s20, s20, s19
  4d65c0:	ee79aaaa 	fadds	s21, s19, s21
  4d65c4:	eef4aaca 	fcmpes	s21, s20
  4d65c8:	eef1fa10 	fmstat
  4d65cc:	cef07a6a 	fcpysgt	s15, s21
  4d65d0:	cef0aa4a 	fcpysgt	s21, s20
  4d65d4:	ceb0aa67 	fcpysgt	s20, s15
  4d65d8:	edcdaac1 	fsts	s21, [sp, #772]
  4d65dc:	eddf7a7e 	flds	s15, [pc, #504]
  4d65e0:	edcdaac3 	fsts	s21, [sp, #780]
  4d65e4:	edcd7acb 	fsts	s15, [sp, #812]
  4d65e8:	eddf7a78 	flds	s15, [pc, #480]
  4d65ec:	edcd7a29 	fsts	s15, [sp, #164]
  4d65f0:	ed8daac5 	fsts	s20, [sp, #788]
  4d65f4:	ed8daac7 	fsts	s20, [sp, #796]
  4d65f8:	edcd8ab8 	fsts	s17, [sp, #736]
  4d65fc:	edcd8ab9 	fsts	s17, [sp, #740]
  4d6600:	edcd8aba 	fsts	s17, [sp, #744]
  4d6604:	edcd8abb 	fsts	s17, [sp, #748]
  4d6608:	ed8d9abc 	fsts	s18, [sp, #752]
  4d660c:	ed8d9abd 	fsts	s18, [sp, #756]
  4d6610:	ed8d9abe 	fsts	s18, [sp, #760]
  4d6614:	ed8d9abf 	fsts	s18, [sp, #764]
  4d6618:	eb124770 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4d661c:	eef77a00 	fconsts	s15, #112
  4d6620:	e594302c 	ldr	r3, [r4, #44]
  4d6624:	e28dcd12 	add	ip, sp, #1152	; 0x480
  4d6628:	e28cc008 	add	ip, ip, #8	; 0x8
  4d662c:	e59d0014 	ldr	r0, [sp, #20]
  4d6630:	e3e0e000 	mvn	lr, #0	; 0x0
  4d6634:	ed8d8acc 	fsts	s16, [sp, #816]
  4d6638:	e18cb0b7 	strh	fp, [ip, r7]
  4d663c:	e3500000 	cmp	r0, #0	; 0x0
  4d6640:	e18ce0b5 	strh	lr, [ip, r5]
  4d6644:	edcd7acd 	fsts	s15, [sp, #820]
  4d6648:	e5933000 	ldr	r3, [r3]
  4d664c:	e58da324 	str	sl, [sp, #804]
  4d6650:	e2833001 	add	r3, r3, #1	; 0x1
  4d6654:	e18c30b8 	strh	r3, [ip, r8]
  4d6658:	0a000101 	beq	4d6a64 <_ZN8Airplane10CreateBodyEv+0xd54>
  4d665c:	e59d13c8 	ldr	r1, [sp, #968]
  4d6660:	e3510000 	cmp	r1, #0	; 0x0
  4d6664:	0a00038b 	beq	4d7498 <_ZN8Airplane10CreateBodyEv+0x1788>
  4d6668:	e28d5e42 	add	r5, sp, #1056	; 0x420
  4d666c:	e2855004 	add	r5, r5, #4	; 0x4
  4d6670:	e1a00005 	mov	r0, r5
  4d6674:	eb070899 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4d6678:	e28d1e42 	add	r1, sp, #1056	; 0x420
  4d667c:	eddf7a53 	flds	s15, [pc, #332]
  4d6680:	e281100c 	add	r1, r1, #12	; 0xc
  4d6684:	ed917a00 	flds	s14, [r1]
  4d6688:	ee277a27 	fmuls	s14, s14, s15
  4d668c:	e28d2e42 	add	r2, sp, #1056	; 0x420
  4d6690:	e28d3e42 	add	r3, sp, #1056	; 0x420
  4d6694:	e2822004 	add	r2, r2, #4	; 0x4
  4d6698:	edd26a00 	flds	s13, [r2]
  4d669c:	e2833008 	add	r3, r3, #8	; 0x8
  4d66a0:	e59d13cc 	ldr	r1, [sp, #972]
  4d66a4:	e3510000 	cmp	r1, #0	; 0x0
  4d66a8:	ee666aa7 	fmuls	s13, s13, s15
  4d66ac:	ed8d7aa8 	fsts	s14, [sp, #672]
  4d66b0:	ed936a00 	flds	s12, [r3]
  4d66b4:	ee667a27 	fmuls	s15, s12, s15
  4d66b8:	edcd6ab0 	fsts	s13, [sp, #704]
  4d66bc:	eddf6a44 	flds	s13, [pc, #272]
  4d66c0:	ee377a66 	fsubs	s14, s14, s13
  4d66c4:	edcd7ab1 	fsts	s15, [sp, #708]
  4d66c8:	ed8d7aac 	fsts	s14, [sp, #688]
  4d66cc:	0a00037b 	beq	4d74c0 <_ZN8Airplane10CreateBodyEv+0x17b0>
  4d66d0:	e1a00005 	mov	r0, r5
  4d66d4:	e28d8e42 	add	r8, sp, #1056	; 0x420
  4d66d8:	eb070880 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4d66dc:	e288800c 	add	r8, r8, #12	; 0xc
  4d66e0:	eddf7a3a 	flds	s15, [pc, #232]
  4d66e4:	ed987a00 	flds	s14, [r8]
  4d66e8:	ee277a27 	fmuls	s14, s14, s15
  4d66ec:	e28d9e42 	add	r9, sp, #1056	; 0x420
  4d66f0:	e2899004 	add	r9, r9, #4	; 0x4
  4d66f4:	edd96a00 	flds	s13, [r9]
  4d66f8:	e28dae42 	add	sl, sp, #1056	; 0x420
  4d66fc:	e59d13d0 	ldr	r1, [sp, #976]
  4d6700:	e28aa008 	add	sl, sl, #8	; 0x8
  4d6704:	e3510000 	cmp	r1, #0	; 0x0
  4d6708:	ee666aa7 	fmuls	s13, s13, s15
  4d670c:	ed8d7aa9 	fsts	s14, [sp, #676]
  4d6710:	ed9a6a00 	flds	s12, [sl]
  4d6714:	ee667a27 	fmuls	s15, s12, s15
  4d6718:	edcd6ab2 	fsts	s13, [sp, #712]
  4d671c:	eddf6a2c 	flds	s13, [pc, #176]
  4d6720:	ee377a66 	fsubs	s14, s14, s13
  4d6724:	edcd7ab3 	fsts	s15, [sp, #716]
  4d6728:	ed8d7aad 	fsts	s14, [sp, #692]
  4d672c:	0a000331 	beq	4d73f8 <_ZN8Airplane10CreateBodyEv+0x16e8>
  4d6730:	e1a00005 	mov	r0, r5
  4d6734:	e28dbe42 	add	fp, sp, #1056	; 0x420
  4d6738:	eb070868 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4d673c:	e28bb00c 	add	fp, fp, #12	; 0xc
  4d6740:	eddf7a22 	flds	s15, [pc, #136]
  4d6744:	ed9b7a00 	flds	s14, [fp]
  4d6748:	ee277a27 	fmuls	s14, s14, s15
  4d674c:	e28dce42 	add	ip, sp, #1056	; 0x420
  4d6750:	e28cc004 	add	ip, ip, #4	; 0x4
  4d6754:	eddc6a00 	flds	s13, [ip]
  4d6758:	e28dee42 	add	lr, sp, #1056	; 0x420
  4d675c:	e59d13d4 	ldr	r1, [sp, #980]
  4d6760:	e28ee008 	add	lr, lr, #8	; 0x8
  4d6764:	e3510000 	cmp	r1, #0	; 0x0
  4d6768:	ee666aa7 	fmuls	s13, s13, s15
  4d676c:	ed8d7aaa 	fsts	s14, [sp, #680]
  4d6770:	ed9e6a00 	flds	s12, [lr]
  4d6774:	ee667a27 	fmuls	s15, s12, s15
  4d6778:	edcd6ab4 	fsts	s13, [sp, #720]
  4d677c:	eddf6a14 	flds	s13, [pc, #80]
  4d6780:	ee377a66 	fsubs	s14, s14, s13
  4d6784:	edcd7ab5 	fsts	s15, [sp, #724]
  4d6788:	ed8d7aae 	fsts	s14, [sp, #696]
  4d678c:	0a000323 	beq	4d7420 <_ZN8Airplane10CreateBodyEv+0x1710>
  4d6790:	e1a00005 	mov	r0, r5
  4d6794:	e28d9e42 	add	r9, sp, #1056	; 0x420
  4d6798:	eb070850 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4d679c:	e28d0e42 	add	r0, sp, #1056	; 0x420
  4d67a0:	eddf7a0a 	flds	s15, [pc, #40]
  4d67a4:	e280000c 	add	r0, r0, #12	; 0xc
  4d67a8:	ed907a00 	flds	s14, [r0]
  4d67ac:	ee277a27 	fmuls	s14, s14, s15
  4d67b0:	e2899008 	add	r9, r9, #8	; 0x8
  4d67b4:	edd96a00 	flds	s13, [r9]
  4d67b8:	e28dae42 	add	sl, sp, #1056	; 0x420
  4d67bc:	ea000008 	b	4d67e4 <_ZN8Airplane10CreateBodyEv+0xad4>
  4d67c0:	00000000 	.word	0x00000000
  4d67c4:	bf99999a 	.word	0xbf99999a
  4d67c8:	3f99999a 	.word	0x3f99999a
  4d67cc:	0000084c 	.word	0x0000084c
  4d67d0:	3c23d70a 	.word	0x3c23d70a
  4d67d4:	3e19999a 	.word	0x3e19999a
  4d67d8:	00000000 	.word	0x00000000
  4d67dc:	3e4ccccd 	.word	0x3e4ccccd
  4d67e0:	42c80000 	.word	0x42c80000
  4d67e4:	e28d5f63 	add	r5, sp, #396	; 0x18c
  4d67e8:	e28aa004 	add	sl, sl, #4	; 0x4
  4d67ec:	e28d7d0b 	add	r7, sp, #704	; 0x2c0
  4d67f0:	e28d8e2a 	add	r8, sp, #672	; 0x2a0
  4d67f4:	e1a01007 	mov	r1, r7
  4d67f8:	e3a02004 	mov	r2, #4	; 0x4
  4d67fc:	e1a03008 	mov	r3, r8
  4d6800:	e1a00005 	mov	r0, r5
  4d6804:	e3a0b008 	mov	fp, #8	; 0x8
  4d6808:	ee666aa7 	fmuls	s13, s13, s15
  4d680c:	ed8d7aab 	fsts	s14, [sp, #684]
  4d6810:	ed9a6a00 	flds	s12, [sl]
  4d6814:	ee667a27 	fmuls	s15, s12, s15
  4d6818:	edcd6ab7 	fsts	s13, [sp, #732]
  4d681c:	ed5f6a14 	flds	s13, [pc, #-80]
  4d6820:	ee377a66 	fsubs	s14, s14, s13
  4d6824:	edcd7ab6 	fsts	s15, [sp, #728]
  4d6828:	ed8d7aaf 	fsts	s14, [sp, #700]
  4d682c:	eb1246eb 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4d6830:	e594102c 	ldr	r1, [r4, #44]
  4d6834:	ed5f7a19 	flds	s15, [pc, #-100]
  4d6838:	edcd7adc 	fsts	s15, [sp, #880]
  4d683c:	eef77a00 	fconsts	s15, #112
  4d6840:	e30f3ef4 	movw	r3, #65268	; 0xfef4
  4d6844:	e28dcd12 	add	ip, sp, #1152	; 0x480
  4d6848:	e28cc008 	add	ip, ip, #8	; 0x8
  4d684c:	e34f3fff 	movt	r3, #65535	; 0xffff
  4d6850:	e30f2ef2 	movw	r2, #65266	; 0xfef2
  4d6854:	e3e0e000 	mvn	lr, #0	; 0x0
  4d6858:	e34f2fff 	movt	r2, #65535	; 0xffff
  4d685c:	e18ce0b3 	strh	lr, [ip, r3]
  4d6860:	e30f3ef6 	movw	r3, #65270	; 0xfef6
  4d6864:	e18cb0b2 	strh	fp, [ip, r2]
  4d6868:	e34f3fff 	movt	r3, #65535	; 0xffff
  4d686c:	edcd7add 	fsts	s15, [sp, #884]
  4d6870:	e5912000 	ldr	r2, [r1]
  4d6874:	e58d5364 	str	r5, [sp, #868]
  4d6878:	e2822001 	add	r2, r2, #1	; 0x1
  4d687c:	e18c20b3 	strh	r2, [ip, r3]
  4d6880:	e59d13b8 	ldr	r1, [sp, #952]
  4d6884:	e3510000 	cmp	r1, #0	; 0x0
  4d6888:	0a0002ee 	beq	4d7448 <_ZN8Airplane10CreateBodyEv+0x1738>
  4d688c:	e28d5e41 	add	r5, sp, #1040	; 0x410
  4d6890:	e2855008 	add	r5, r5, #8	; 0x8
  4d6894:	e1a00005 	mov	r0, r5
  4d6898:	eb070810 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4d689c:	ed5f7a35 	flds	s15, [pc, #-212]
  4d68a0:	e28d0e42 	add	r0, sp, #1056	; 0x420
  4d68a4:	ed907a00 	flds	s14, [r0]
  4d68a8:	ee277a27 	fmuls	s14, s14, s15
  4d68ac:	e28d2e41 	add	r2, sp, #1040	; 0x410
  4d68b0:	e2822008 	add	r2, r2, #8	; 0x8
  4d68b4:	edd26a00 	flds	s13, [r2]
  4d68b8:	e28d3e41 	add	r3, sp, #1040	; 0x410
  4d68bc:	e59d13bc 	ldr	r1, [sp, #956]
  4d68c0:	e283300c 	add	r3, r3, #12	; 0xc
  4d68c4:	e3510000 	cmp	r1, #0	; 0x0
  4d68c8:	ee666aa7 	fmuls	s13, s13, s15
  4d68cc:	ed8d7aa8 	fsts	s14, [sp, #672]
  4d68d0:	ed936a00 	flds	s12, [r3]
  4d68d4:	ee667a27 	fmuls	s15, s12, s15
  4d68d8:	edcd6ab0 	fsts	s13, [sp, #704]
  4d68dc:	ed5f6a44 	flds	s13, [pc, #-272]
  4d68e0:	ee377a66 	fsubs	s14, s14, s13
  4d68e4:	edcd7ab1 	fsts	s15, [sp, #708]
  4d68e8:	ed8d7aac 	fsts	s14, [sp, #688]
  4d68ec:	0a0002df 	beq	4d7470 <_ZN8Airplane10CreateBodyEv+0x1760>
  4d68f0:	e1a00005 	mov	r0, r5
  4d68f4:	e28d9e42 	add	r9, sp, #1056	; 0x420
  4d68f8:	eb0707f8 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4d68fc:	ed997a00 	flds	s14, [r9]
  4d6900:	ed5f7a4e 	flds	s15, [pc, #-312]
  4d6904:	ee277a27 	fmuls	s14, s14, s15
  4d6908:	e28dae41 	add	sl, sp, #1040	; 0x410
  4d690c:	e28dbe41 	add	fp, sp, #1040	; 0x410
  4d6910:	e28aa008 	add	sl, sl, #8	; 0x8
  4d6914:	edda6a00 	flds	s13, [sl]
  4d6918:	e28bb00c 	add	fp, fp, #12	; 0xc
  4d691c:	e59d13c0 	ldr	r1, [sp, #960]
  4d6920:	e3510000 	cmp	r1, #0	; 0x0
  4d6924:	ee666aa7 	fmuls	s13, s13, s15
  4d6928:	ed8d7aa9 	fsts	s14, [sp, #676]
  4d692c:	ed9b6a00 	flds	s12, [fp]
  4d6930:	ee667a27 	fmuls	s15, s12, s15
  4d6934:	edcd6ab2 	fsts	s13, [sp, #712]
  4d6938:	ed5f6a5b 	flds	s13, [pc, #-364]
  4d693c:	ee377a66 	fsubs	s14, s14, s13
  4d6940:	edcd7ab3 	fsts	s15, [sp, #716]
  4d6944:	ed8d7aad 	fsts	s14, [sp, #692]
  4d6948:	0a000296 	beq	4d73a8 <_ZN8Airplane10CreateBodyEv+0x1698>
  4d694c:	e1a00005 	mov	r0, r5
  4d6950:	eb0707e2 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4d6954:	ed5f7a63 	flds	s15, [pc, #-396]
  4d6958:	e28dce42 	add	ip, sp, #1056	; 0x420
  4d695c:	ed9c7a00 	flds	s14, [ip]
  4d6960:	ee277a27 	fmuls	s14, s14, s15
  4d6964:	e28dee41 	add	lr, sp, #1040	; 0x410
  4d6968:	e28ee008 	add	lr, lr, #8	; 0x8
  4d696c:	edde6a00 	flds	s13, [lr]
  4d6970:	e28d0e41 	add	r0, sp, #1040	; 0x410
  4d6974:	e59d13c4 	ldr	r1, [sp, #964]
  4d6978:	e280000c 	add	r0, r0, #12	; 0xc
  4d697c:	e3510000 	cmp	r1, #0	; 0x0
  4d6980:	ee666aa7 	fmuls	s13, s13, s15
  4d6984:	ed8d7aaa 	fsts	s14, [sp, #680]
  4d6988:	ed906a00 	flds	s12, [r0]
  4d698c:	ee667a27 	fmuls	s15, s12, s15
  4d6990:	edcd6ab4 	fsts	s13, [sp, #720]
  4d6994:	ed5f6a72 	flds	s13, [pc, #-456]
  4d6998:	ee377a66 	fsubs	s14, s14, s13
  4d699c:	edcd7ab5 	fsts	s15, [sp, #724]
  4d69a0:	ed8d7aae 	fsts	s14, [sp, #696]
  4d69a4:	0a000289 	beq	4d73d0 <_ZN8Airplane10CreateBodyEv+0x16c0>
  4d69a8:	e1a00005 	mov	r0, r5
  4d69ac:	e28d9e41 	add	r9, sp, #1040	; 0x410
  4d69b0:	eb0707ca 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4d69b4:	ed5f7a7b 	flds	s15, [pc, #-492]
  4d69b8:	e28d1e42 	add	r1, sp, #1056	; 0x420
  4d69bc:	ed917a00 	flds	s14, [r1]
  4d69c0:	ee277a27 	fmuls	s14, s14, s15
  4d69c4:	e1a03008 	mov	r3, r8
  4d69c8:	e28d8e41 	add	r8, sp, #1040	; 0x410
  4d69cc:	e2899008 	add	r9, r9, #8	; 0x8
  4d69d0:	e288800c 	add	r8, r8, #12	; 0xc
  4d69d4:	edd86a00 	flds	s13, [r8]
  4d69d8:	e28d5f45 	add	r5, sp, #276	; 0x114
  4d69dc:	e1a01007 	mov	r1, r7
  4d69e0:	e3a02004 	mov	r2, #4	; 0x4
  4d69e4:	e1a00005 	mov	r0, r5
  4d69e8:	e28dbd12 	add	fp, sp, #1152	; 0x480
  4d69ec:	e3a0a008 	mov	sl, #8	; 0x8
  4d69f0:	e28bb008 	add	fp, fp, #8	; 0x8
  4d69f4:	ee666aa7 	fmuls	s13, s13, s15
  4d69f8:	ed8d7aab 	fsts	s14, [sp, #684]
  4d69fc:	ed996a00 	flds	s12, [r9]
  4d6a00:	ee667a27 	fmuls	s15, s12, s15
  4d6a04:	edcd6ab7 	fsts	s13, [sp, #732]
  4d6a08:	ed5f6a8f 	flds	s13, [pc, #-572]
  4d6a0c:	ee377a66 	fsubs	s14, s14, s13
  4d6a10:	edcd7ab6 	fsts	s15, [sp, #728]
  4d6a14:	ed8d7aaf 	fsts	s14, [sp, #700]
  4d6a18:	eb124670 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4d6a1c:	e594102c 	ldr	r1, [r4, #44]
  4d6a20:	ed5f7a94 	flds	s15, [pc, #-592]
  4d6a24:	edcd7ad4 	fsts	s15, [sp, #848]
  4d6a28:	eef77a00 	fconsts	s15, #112
  4d6a2c:	e30f3ed4 	movw	r3, #65236	; 0xfed4
  4d6a30:	e30f2ed2 	movw	r2, #65234	; 0xfed2
  4d6a34:	e34f3fff 	movt	r3, #65535	; 0xffff
  4d6a38:	e34f2fff 	movt	r2, #65535	; 0xffff
  4d6a3c:	e3e0c000 	mvn	ip, #0	; 0x0
  4d6a40:	e18bc0b3 	strh	ip, [fp, r3]
  4d6a44:	e30f3ed6 	movw	r3, #65238	; 0xfed6
  4d6a48:	e18ba0b2 	strh	sl, [fp, r2]
  4d6a4c:	e34f3fff 	movt	r3, #65535	; 0xffff
  4d6a50:	edcd7ad5 	fsts	s15, [sp, #852]
  4d6a54:	e5912000 	ldr	r2, [r1]
  4d6a58:	e58d5344 	str	r5, [sp, #836]
  4d6a5c:	e2822001 	add	r2, r2, #1	; 0x1
  4d6a60:	e18b20b3 	strh	r2, [fp, r3]
  4d6a64:	ee7ada6a 	fsubs	s27, s20, s21
  4d6a68:	e51fa2a4 	ldr	sl, [pc, #-676]	; 4d67cc <_ZN8Airplane10CreateBodyEv+0xabc>
  4d6a6c:	e28d9d12 	add	r9, sp, #1152	; 0x480
  4d6a70:	e28dbfcf 	add	fp, sp, #828	; 0x33c
  4d6a74:	e2899008 	add	r9, r9, #8	; 0x8
  4d6a78:	e24bb002 	sub	fp, fp, #2	; 0x2
  4d6a7c:	ed1f8aab 	flds	s16, [pc, #-684]
  4d6a80:	e3a05000 	mov	r5, #0	; 0x0
  4d6a84:	e3a07001 	mov	r7, #1	; 0x1
  4d6a88:	ed1fbaad 	flds	s22, [pc, #-692]
  4d6a8c:	ed5fcaad 	flds	s25, [pc, #-692]
  4d6a90:	ee897aad 	fdivs	s14, s19, s27
  4d6a94:	eef67a00 	fconsts	s15, #96
  4d6a98:	ee677a27 	fmuls	s15, s14, s15
  4d6a9c:	eeb76ae7 	fcvtds	d6, s15
  4d6aa0:	ec510b16 	vmov	r0, r1, d6
  4d6aa4:	ebfa684f 	bl	370be8 <_ZN3glf11GlobalsBaseD1Ev-0x960>
  4d6aa8:	e59d200c 	ldr	r2, [sp, #12]
  4d6aac:	e30fee12 	movw	lr, #65042	; 0xfe12
  4d6ab0:	e30f3e16 	movw	r3, #65046	; 0xfe16
  4d6ab4:	e30fce14 	movw	ip, #65044	; 0xfe14
  4d6ab8:	e34fefff 	movt	lr, #65535	; 0xffff
  4d6abc:	e7968002 	ldr	r8, [r6, r2]
  4d6ac0:	e34fcfff 	movt	ip, #65535	; 0xffff
  4d6ac4:	e34f3fff 	movt	r3, #65535	; 0xffff
  4d6ac8:	e796a00a 	ldr	sl, [r6, sl]
  4d6acc:	edddbacd 	flds	s23, [sp, #820]
  4d6ad0:	ed9dcacc 	flds	s24, [sp, #816]
  4d6ad4:	e18950b3 	strh	r5, [r9, r3]
  4d6ad8:	e28aa008 	add	sl, sl, #8	; 0x8
  4d6adc:	e18970be 	strh	r7, [r9, lr]
  4d6ae0:	ed8d8ae9 	fsts	s16, [sp, #932]
  4d6ae4:	e3e0e000 	mvn	lr, #0	; 0x0
  4d6ae8:	e58d5284 	str	r5, [sp, #644]
  4d6aec:	e189e0bc 	strh	lr, [r9, ip]
  4d6af0:	ed8d8aea 	fsts	s16, [sp, #936]
  4d6af4:	e2889008 	add	r9, r8, #8	; 0x8
  4d6af8:	e58d5288 	str	r5, [sp, #648]
  4d6afc:	e58d9280 	str	r9, [sp, #640]
  4d6b00:	ed8d8aeb 	fsts	s16, [sp, #940]
  4d6b04:	e58da39c 	str	sl, [sp, #924]
  4d6b08:	e3a02006 	mov	r2, #6	; 0x6
  4d6b0c:	e58d53a0 	str	r5, [sp, #928]
  4d6b10:	ed8dbaa3 	fsts	s22, [sp, #652]
  4d6b14:	e3a03000 	mov	r3, #0	; 0x0
  4d6b18:	edcdbaa5 	fsts	s23, [sp, #660]
  4d6b1c:	e5cd3298 	strb	r3, [sp, #664]
  4d6b20:	ed8dcaa4 	fsts	s24, [sp, #656]
  4d6b24:	e28d8d12 	add	r8, sp, #1152	; 0x480
  4d6b28:	e2888008 	add	r8, r8, #8	; 0x8
  4d6b2c:	ec410b16 	vmov	d6, r0, r1
  4d6b30:	eef77bc6 	fcvtsd	s15, d6
  4d6b34:	e28d0fa7 	add	r0, sp, #668	; 0x29c
  4d6b38:	e1a0100b 	mov	r1, fp
  4d6b3c:	e2400002 	sub	r0, r0, #2	; 0x2
  4d6b40:	ee173a90 	fmrs	r3, s15
  4d6b44:	e58436fc 	str	r3, [r4, #1788]
  4d6b48:	ebfa6919 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4d6b4c:	e30fedf2 	movw	lr, #65010	; 0xfdf2
  4d6b50:	e30f3df6 	movw	r3, #65014	; 0xfdf6
  4d6b54:	e30fcdf4 	movw	ip, #65012	; 0xfdf4
  4d6b58:	e34fefff 	movt	lr, #65535	; 0xffff
  4d6b5c:	e34f3fff 	movt	r3, #65535	; 0xffff
  4d6b60:	e34fcfff 	movt	ip, #65535	; 0xffff
  4d6b64:	e28d0f9f 	add	r0, sp, #636	; 0x27c
  4d6b68:	e18850b3 	strh	r5, [r8, r3]
  4d6b6c:	e1a0100b 	mov	r1, fp
  4d6b70:	e18870be 	strh	r7, [r8, lr]
  4d6b74:	e3a02006 	mov	r2, #6	; 0x6
  4d6b78:	e3e0b000 	mvn	fp, #0	; 0x0
  4d6b7c:	e2400002 	sub	r0, r0, #2	; 0x2
  4d6b80:	e188b0bc 	strh	fp, [r8, ip]
  4d6b84:	e28d3fe7 	add	r3, sp, #924	; 0x39c
  4d6b88:	e3a0c000 	mov	ip, #0	; 0x0
  4d6b8c:	e58da380 	str	sl, [sp, #896]
  4d6b90:	e58d3284 	str	r3, [sp, #644]
  4d6b94:	ed8d8aea 	fsts	s16, [sp, #936]
  4d6b98:	e58d9260 	str	r9, [sp, #608]
  4d6b9c:	ed8d8ae2 	fsts	s16, [sp, #904]
  4d6ba0:	e58d5264 	str	r5, [sp, #612]
  4d6ba4:	ed8d8ae3 	fsts	s16, [sp, #908]
  4d6ba8:	e58d5268 	str	r5, [sp, #616]
  4d6bac:	ed8d8ae4 	fsts	s16, [sp, #912]
  4d6bb0:	e5cdc278 	strb	ip, [sp, #632]
  4d6bb4:	ed8daaeb 	fsts	s20, [sp, #940]
  4d6bb8:	e58d5384 	str	r5, [sp, #900]
  4d6bbc:	edcdba9d 	fsts	s23, [sp, #628]
  4d6bc0:	ed8dca9c 	fsts	s24, [sp, #624]
  4d6bc4:	edcd9ae9 	fsts	s19, [sp, #932]
  4d6bc8:	ed8d9aec 	fsts	s18, [sp, #944]
  4d6bcc:	edcd8aed 	fsts	s17, [sp, #948]
  4d6bd0:	ed8dba9b 	fsts	s22, [sp, #620]
  4d6bd4:	ebfa68f6 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4d6bd8:	eddf7af9 	flds	s15, [pc, #996]
  4d6bdc:	ee3dda27 	fadds	s26, s26, s15
  4d6be0:	eddf7aec 	flds	s15, [pc, #944]
  4d6be4:	edcd7a0b 	fsts	s15, [sp, #44]
  4d6be8:	e59d0010 	ldr	r0, [sp, #16]
  4d6bec:	e30f8dd6 	movw	r8, #64982	; 0xfdd6
  4d6bf0:	e28dbd12 	add	fp, sp, #1152	; 0x480
  4d6bf4:	e34f8fff 	movt	r8, #65535	; 0xffff
  4d6bf8:	e28bb008 	add	fp, fp, #8	; 0x8
  4d6bfc:	e30fedd2 	movw	lr, #64978	; 0xfdd2
  4d6c00:	e7960000 	ldr	r0, [r6, r0]
  4d6c04:	e30fcdd4 	movw	ip, #64980	; 0xfdd4
  4d6c08:	e18b50b8 	strh	r5, [fp, r8]
  4d6c0c:	e34fefff 	movt	lr, #65535	; 0xffff
  4d6c10:	e34fcfff 	movt	ip, #65535	; 0xffff
  4d6c14:	e59d3018 	ldr	r3, [sp, #24]
  4d6c18:	e58d0010 	str	r0, [sp, #16]
  4d6c1c:	ed8d8ae3 	fsts	s16, [sp, #908]
  4d6c20:	e59d8010 	ldr	r8, [sp, #16]
  4d6c24:	ed8d8a94 	fsts	s16, [sp, #592]
  4d6c28:	eefe7a00 	fconsts	s15, #224
  4d6c2c:	e18b70be 	strh	r7, [fp, lr]
  4d6c30:	e59d101c 	ldr	r1, [sp, #28]
  4d6c34:	e3e0e000 	mvn	lr, #0	; 0x0
  4d6c38:	e58d9240 	str	r9, [sp, #576]
  4d6c3c:	ed8d8a95 	fsts	s16, [sp, #596]
  4d6c40:	e18be0bc 	strh	lr, [fp, ip]
  4d6c44:	ed8d8a0c 	fsts	s16, [sp, #48]
  4d6c48:	e288c008 	add	ip, r8, #8	; 0x8
  4d6c4c:	e58d5098 	str	r5, [sp, #152]
  4d6c50:	e58dc024 	str	ip, [sp, #36]
  4d6c54:	ed8d8a0d 	fsts	s16, [sp, #52]
  4d6c58:	e28dcd0e 	add	ip, sp, #896	; 0x380
  4d6c5c:	e58d5244 	str	r5, [sp, #580]
  4d6c60:	e58dc264 	str	ip, [sp, #612]
  4d6c64:	edcdaae4 	fsts	s21, [sp, #912]
  4d6c68:	e58d5248 	str	r5, [sp, #584]
  4d6c6c:	ed8dba93 	fsts	s22, [sp, #588]
  4d6c70:	e3a09000 	mov	r9, #0	; 0x0
  4d6c74:	e58d7028 	str	r7, [sp, #40]
  4d6c78:	ee6d7a27 	fmuls	s15, s26, s15
  4d6c7c:	e5cd9258 	strb	r9, [sp, #600]
  4d6c80:	edcd9ae2 	fsts	s19, [sp, #904]
  4d6c84:	ed8d9ae5 	fsts	s18, [sp, #916]
  4d6c88:	edcd8ae6 	fsts	s17, [sp, #920]
  4d6c8c:	edcd8ab8 	fsts	s17, [sp, #736]
  4d6c90:	edcd8ab9 	fsts	s17, [sp, #740]
  4d6c94:	e28da028 	add	sl, sp, #40	; 0x28
  4d6c98:	e24aa004 	sub	sl, sl, #4	; 0x4
  4d6c9c:	e3a02004 	mov	r2, #4	; 0x4
  4d6ca0:	e1a0000a 	mov	r0, sl
  4d6ca4:	e3a0b001 	mov	fp, #1	; 0x1
  4d6ca8:	eec76aac 	fdivs	s13, s15, s25
  4d6cac:	eef07a00 	fconsts	s15, #0
  4d6cb0:	ee367aa7 	fadds	s14, s13, s15
  4d6cb4:	ee767ae7 	fsubs	s15, s13, s15
  4d6cb8:	ed8d7ac7 	fsts	s14, [sp, #796]
  4d6cbc:	ed8d7ac5 	fsts	s14, [sp, #788]
  4d6cc0:	edcd7ac3 	fsts	s15, [sp, #780]
  4d6cc4:	ee387a69 	fsubs	s14, s16, s19
  4d6cc8:	edcd7ac1 	fsts	s15, [sp, #772]
  4d6ccc:	edcd8aba 	fsts	s17, [sp, #744]
  4d6cd0:	edcd8abb 	fsts	s17, [sp, #748]
  4d6cd4:	ed8d9abf 	fsts	s18, [sp, #764]
  4d6cd8:	ed8d9abc 	fsts	s18, [sp, #752]
  4d6cdc:	ed8d9abd 	fsts	s18, [sp, #756]
  4d6ce0:	ed8d9abe 	fsts	s18, [sp, #760]
  4d6ce4:	ee797a88 	fadds	s15, s19, s16
  4d6ce8:	ed8d7ac6 	fsts	s14, [sp, #792]
  4d6cec:	ed8d7ac0 	fsts	s14, [sp, #768]
  4d6cf0:	edcd7ac4 	fsts	s15, [sp, #784]
  4d6cf4:	edcd7ac2 	fsts	s15, [sp, #776]
  4d6cf8:	eb1245b8 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4d6cfc:	e5940184 	ldr	r0, [r4, #388]
  4d6d00:	e28d1d0a 	add	r1, sp, #640	; 0x280
  4d6d04:	ed8d8a95 	fsts	s16, [sp, #596]
  4d6d08:	e5cdb258 	strb	fp, [sp, #600]
  4d6d0c:	e58da244 	str	sl, [sp, #580]
  4d6d10:	eb124af3 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4d6d14:	e28d1e26 	add	r1, sp, #608	; 0x260
  4d6d18:	e5940184 	ldr	r0, [r4, #388]
  4d6d1c:	eb124af0 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4d6d20:	e28d1d09 	add	r1, sp, #576	; 0x240
  4d6d24:	e5940184 	ldr	r0, [r4, #388]
  4d6d28:	eb124aed 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4d6d2c:	e28d0b01 	add	r0, sp, #1024	; 0x400
  4d6d30:	e5943000 	ldr	r3, [r4]
  4d6d34:	e280000c 	add	r0, r0, #12	; 0xc
  4d6d38:	e1a01004 	mov	r1, r4
  4d6d3c:	e5945184 	ldr	r5, [r4, #388]
  4d6d40:	e1a0e00f 	mov	lr, pc
  4d6d44:	e593f06c 	ldr	pc, [r3, #108]
  4d6d48:	e5943024 	ldr	r3, [r4, #36]
  4d6d4c:	e28dce41 	add	ip, sp, #1040	; 0x410
  4d6d50:	e3530000 	cmp	r3, #0	; 0x0
  4d6d54:	e28cc004 	add	ip, ip, #4	; 0x4
  4d6d58:	eddc7a00 	flds	s15, [ip]
  4d6d5c:	ee878aac 	fdivs	s16, s15, s25
  4d6d60:	0a000226 	beq	4d7600 <_ZN8Airplane10CreateBodyEv+0x18f0>
  4d6d64:	e1a00003 	mov	r0, r3
  4d6d68:	e5933000 	ldr	r3, [r3]
  4d6d6c:	e1a0e00f 	mov	lr, pc
  4d6d70:	e593f050 	ldr	pc, [r3, #80]
  4d6d74:	e28d2b01 	add	r2, sp, #1024	; 0x400
  4d6d78:	ee181a10 	fmrs	r1, s16
  4d6d7c:	eddf8a86 	flds	s17, [pc, #536]
  4d6d80:	e1a03000 	mov	r3, r0
  4d6d84:	e1a00005 	mov	r0, r5
  4d6d88:	edd36a08 	flds	s13, [r3, #32]
  4d6d8c:	ed937a09 	flds	s14, [r3, #36]
  4d6d90:	edd37a0a 	flds	s15, [r3, #40]
  4d6d94:	ee16ea90 	fmrs	lr, s13
  4d6d98:	ee173a10 	fmrs	r3, s14
  4d6d9c:	e58de400 	str	lr, [sp, #1024]
  4d6da0:	ee175a90 	fmrs	r5, s15
  4d6da4:	e58d3404 	str	r3, [sp, #1028]
  4d6da8:	e58d5408 	str	r5, [sp, #1032]
  4d6dac:	eb124c4d 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4d6db0:	e28d0ffd 	add	r0, sp, #1012	; 0x3f4
  4d6db4:	e1a01004 	mov	r1, r4
  4d6db8:	e5943000 	ldr	r3, [r4]
  4d6dbc:	e5945184 	ldr	r5, [r4, #388]
  4d6dc0:	e1a0e00f 	mov	lr, pc
  4d6dc4:	e593f06c 	ldr	pc, [r3, #108]
  4d6dc8:	e28d0ffa 	add	r0, sp, #1000	; 0x3e8
  4d6dcc:	e1a01004 	mov	r1, r4
  4d6dd0:	e5943000 	ldr	r3, [r4]
  4d6dd4:	eddd7afd 	flds	s15, [sp, #1012]
  4d6dd8:	ee878aa8 	fdivs	s16, s15, s17
  4d6ddc:	e1a0e00f 	mov	lr, pc
  4d6de0:	e593f06c 	ldr	pc, [r3, #108]
  4d6de4:	eddd7afb 	flds	s15, [sp, #1004]
  4d6de8:	edd46ab4 	flds	s13, [r4, #720]
  4d6dec:	ed9f7a6b 	flds	s14, [pc, #428]
  4d6df0:	e1a00005 	mov	r0, r5
  4d6df4:	e28d1e46 	add	r1, sp, #1120	; 0x460
  4d6df8:	eec77aa8 	fdivs	s15, s15, s17
  4d6dfc:	ee188a10 	fmrs	r8, s16
  4d6e00:	e58d8460 	str	r8, [sp, #1120]
  4d6e04:	ee266a87 	fmuls	s12, s13, s14
  4d6e08:	ee173a90 	fmrs	r3, s15
  4d6e0c:	e58d3464 	str	r3, [sp, #1124]
  4d6e10:	ee162a10 	fmrs	r2, s12
  4d6e14:	eb124c91 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4d6e18:	e5940184 	ldr	r0, [r4, #388]
  4d6e1c:	e28d1e32 	add	r1, sp, #800	; 0x320
  4d6e20:	eb124aaf 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4d6e24:	e59d5014 	ldr	r5, [sp, #20]
  4d6e28:	e3550000 	cmp	r5, #0	; 0x0
  4d6e2c:	1a00011a 	bne	4d729c <_ZN8Airplane10CreateBodyEv+0x158c>
  4d6e30:	e5940184 	ldr	r0, [r4, #388]
  4d6e34:	ed9f8a5a 	flds	s16, [pc, #360]
  4d6e38:	eb124b42 	bl	969b48 <_ZN6b2Body13ResetMassDataEv>
  4d6e3c:	ee796aa9 	fadds	s13, s19, s19
  4d6e40:	ed947abc 	flds	s14, [r4, #752]
  4d6e44:	e5940184 	ldr	r0, [r4, #388]
  4d6e48:	e2841f62 	add	r1, r4, #392	; 0x188
  4d6e4c:	ed848a63 	fsts	s16, [r4, #396]
  4d6e50:	ed848a64 	fsts	s16, [r4, #400]
  4d6e54:	e3a05000 	mov	r5, #0	; 0x0
  4d6e58:	ee667aa9 	fmuls	s15, s13, s19
  4d6e5c:	ee7ddaa6 	fadds	s27, s27, s13
  4d6e60:	ee777aa7 	fadds	s15, s15, s15
  4d6e64:	ee4d7aad 	fmacs	s15, s27, s27
  4d6e68:	eeb87a47 	fuitos	s14, s14
  4d6e6c:	ee676a27 	fmuls	s13, s14, s15
  4d6e70:	ed847a62 	fsts	s14, [r4, #392]
  4d6e74:	eef27a08 	fconsts	s15, #40
  4d6e78:	eec67aa7 	fdivs	s15, s13, s15
  4d6e7c:	edc47a65 	fsts	s15, [r4, #404]
  4d6e80:	eb124bb0 	bl	969d48 <_ZN6b2Body11SetMassDataEPK10b2MassData>
  4d6e84:	e59f111c 	ldr	r1, [pc, #284]	; 4d6fa8 <_ZN8Airplane10CreateBodyEv+0x1298>
  4d6e88:	e3002868 	movw	r2, #2152	; 0x868
  4d6e8c:	e3a03001 	mov	r3, #1	; 0x1
  4d6e90:	e08f1001 	add	r1, pc, r1
  4d6e94:	e3a00014 	mov	r0, #20	; 0x14
  4d6e98:	e5947184 	ldr	r7, [r4, #388]
  4d6e9c:	ebfad502 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4d6ea0:	e1a03000 	mov	r3, r0
  4d6ea4:	ed808a01 	fsts	s16, [r0, #4]
  4d6ea8:	ed808a02 	fsts	s16, [r0, #8]
  4d6eac:	e5804000 	str	r4, [r0]
  4d6eb0:	e583500c 	str	r5, [r3, #12]
  4d6eb4:	e1a00004 	mov	r0, r4
  4d6eb8:	e5835010 	str	r5, [r3, #16]
  4d6ebc:	e58730a4 	str	r3, [r7, #164]
  4d6ec0:	e5942184 	ldr	r2, [r4, #388]
  4d6ec4:	e5943000 	ldr	r3, [r4]
  4d6ec8:	e59210a4 	ldr	r1, [r2, #164]
  4d6ecc:	e1a0e00f 	mov	lr, pc
  4d6ed0:	e593f13c 	ldr	pc, [r3, #316]
  4d6ed4:	e59432dc 	ldr	r3, [r4, #732]
  4d6ed8:	e1530005 	cmp	r3, r5
  4d6edc:	da00000f 	ble	4d6f20 <_ZN8Airplane10CreateBodyEv+0x1210>
  4d6ee0:	eeb57a00 	fconsts	s14, #80
  4d6ee4:	e1a03005 	mov	r3, r5
  4d6ee8:	edd47abc 	flds	s15, [r4, #752]
  4d6eec:	eef87a67 	fuitos	s15, s15
  4d6ef0:	e59422e0 	ldr	r2, [r4, #736]
  4d6ef4:	e2833001 	add	r3, r3, #1	; 0x1
  4d6ef8:	e0822005 	add	r2, r2, r5
  4d6efc:	ee677a87 	fmuls	s15, s15, s14
  4d6f00:	edc27a0e 	fsts	s15, [r2, #56]
  4d6f04:	e59422e0 	ldr	r2, [r4, #736]
  4d6f08:	e0822005 	add	r2, r2, r5
  4d6f0c:	ed828a0f 	fsts	s16, [r2, #60]
  4d6f10:	e59422dc 	ldr	r2, [r4, #732]
  4d6f14:	e2855050 	add	r5, r5, #80	; 0x50
  4d6f18:	e1520003 	cmp	r2, r3
  4d6f1c:	cafffff1 	bgt	4d6ee8 <_ZN8Airplane10CreateBodyEv+0x11d8>
  4d6f20:	e59f2084 	ldr	r2, [pc, #132]	; 4d6fac <_ZN8Airplane10CreateBodyEv+0x129c>
  4d6f24:	e59d800c 	ldr	r8, [sp, #12]
  4d6f28:	e59d43c4 	ldr	r4, [sp, #964]
  4d6f2c:	e7962002 	ldr	r2, [r6, r2]
  4d6f30:	e7963008 	ldr	r3, [r6, r8]
  4d6f34:	e3540000 	cmp	r4, #0	; 0x0
  4d6f38:	e2822008 	add	r2, r2, #8	; 0x8
  4d6f3c:	e58d218c 	str	r2, [sp, #396]
  4d6f40:	e2833008 	add	r3, r3, #8	; 0x8
  4d6f44:	e58d2024 	str	r2, [sp, #36]
  4d6f48:	e58d3360 	str	r3, [sp, #864]
  4d6f4c:	e58d3240 	str	r3, [sp, #576]
  4d6f50:	e58d2380 	str	r2, [sp, #896]
  4d6f54:	e58d3260 	str	r3, [sp, #608]
  4d6f58:	e58d239c 	str	r2, [sp, #924]
  4d6f5c:	e58d3280 	str	r3, [sp, #640]
  4d6f60:	e58d209c 	str	r2, [sp, #156]
  4d6f64:	e58d3320 	str	r3, [sp, #800]
  4d6f68:	e58d2114 	str	r2, [sp, #276]
  4d6f6c:	e58d3340 	str	r3, [sp, #832]
  4d6f70:	0a000030 	beq	4d7038 <_ZN8Airplane10CreateBodyEv+0x1328>
  4d6f74:	e5943000 	ldr	r3, [r4]
  4d6f78:	e3a01001 	mov	r1, #1	; 0x1
  4d6f7c:	e513600c 	ldr	r6, [r3, #-12]
  4d6f80:	e0845006 	add	r5, r4, r6
  4d6f84:	e2850004 	add	r0, r5, #4	; 0x4
  4d6f88:	ebfabf3a 	bl	386c78 <__aeabi_uwrite8+0x648>
  4d6f8c:	e3500000 	cmp	r0, #0	; 0x0
  4d6f90:	0a000094 	beq	4d71e8 <_ZN8Airplane10CreateBodyEv+0x14d8>
  4d6f94:	ea000027 	b	4d7038 <_ZN8Airplane10CreateBodyEv+0x1328>
  4d6f98:	3c23d70a 	.word	0x3c23d70a
  4d6f9c:	42c80000 	.word	0x42c80000
  4d6fa0:	3c8efa35 	.word	0x3c8efa35
  4d6fa4:	00000000 	.word	0x00000000
  4d6fa8:	0086c658 	.word	0x0086c658
  4d6fac:	00002ff4 	.word	0x00002ff4
  4d6fb0:	00852a54 	.word	0x00852a54
  4d6fb4:	0086d73c 	.word	0x0086d73c
  4d6fb8:	00852a88 	.word	0x00852a88
  4d6fbc:	00852a2c 	.word	0x00852a2c
  4d6fc0:	0086d714 	.word	0x0086d714
  4d6fc4:	43480000 	.word	0x43480000
  4d6fc8:	008528f8 	.word	0x008528f8
  4d6fcc:	0086d5ac 	.word	0x0086d5ac
  4d6fd0:	008528c4 	.word	0x008528c4
  4d6fd4:	00852920 	.word	0x00852920
  4d6fd8:	0086d5d4 	.word	0x0086d5d4
  4d6fdc:	008528ec 	.word	0x008528ec
  4d6fe0:	00852948 	.word	0x00852948
  4d6fe4:	0086d5fc 	.word	0x0086d5fc
  4d6fe8:	00852914 	.word	0x00852914
  4d6fec:	00852970 	.word	0x00852970
  4d6ff0:	0086d624 	.word	0x0086d624
  4d6ff4:	0085293c 	.word	0x0085293c
  4d6ff8:	00852998 	.word	0x00852998
  4d6ffc:	0086d64c 	.word	0x0086d64c
  4d7000:	00852964 	.word	0x00852964
  4d7004:	008529c0 	.word	0x008529c0
  4d7008:	0086d674 	.word	0x0086d674
  4d700c:	0085298c 	.word	0x0085298c
  4d7010:	008529e8 	.word	0x008529e8
  4d7014:	0086d69c 	.word	0x0086d69c
  4d7018:	008529b4 	.word	0x008529b4
  4d701c:	00852a10 	.word	0x00852a10
  4d7020:	0086d6c4 	.word	0x0086d6c4
  4d7024:	008529dc 	.word	0x008529dc
  4d7028:	00852a38 	.word	0x00852a38
  4d702c:	0086d6ec 	.word	0x0086d6ec
  4d7030:	00852a04 	.word	0x00852a04
  4d7034:	00852a60 	.word	0x00852a60
  4d7038:	e59d43c0 	ldr	r4, [sp, #960]
  4d703c:	e3540000 	cmp	r4, #0	; 0x0
  4d7040:	0a000007 	beq	4d7064 <_ZN8Airplane10CreateBodyEv+0x1354>
  4d7044:	e5943000 	ldr	r3, [r4]
  4d7048:	e3a01001 	mov	r1, #1	; 0x1
  4d704c:	e513600c 	ldr	r6, [r3, #-12]
  4d7050:	e0845006 	add	r5, r4, r6
  4d7054:	e2850004 	add	r0, r5, #4	; 0x4
  4d7058:	ebfabf06 	bl	386c78 <__aeabi_uwrite8+0x648>
  4d705c:	e3500000 	cmp	r0, #0	; 0x0
  4d7060:	0a000057 	beq	4d71c4 <_ZN8Airplane10CreateBodyEv+0x14b4>
  4d7064:	e59d43bc 	ldr	r4, [sp, #956]
  4d7068:	e3540000 	cmp	r4, #0	; 0x0
  4d706c:	0a000007 	beq	4d7090 <_ZN8Airplane10CreateBodyEv+0x1380>
  4d7070:	e5943000 	ldr	r3, [r4]
  4d7074:	e3a01001 	mov	r1, #1	; 0x1
  4d7078:	e513600c 	ldr	r6, [r3, #-12]
  4d707c:	e0845006 	add	r5, r4, r6
  4d7080:	e2850004 	add	r0, r5, #4	; 0x4
  4d7084:	ebfabefb 	bl	386c78 <__aeabi_uwrite8+0x648>
  4d7088:	e3500000 	cmp	r0, #0	; 0x0
  4d708c:	0a000043 	beq	4d71a0 <_ZN8Airplane10CreateBodyEv+0x1490>
  4d7090:	e59d43b8 	ldr	r4, [sp, #952]
  4d7094:	e3540000 	cmp	r4, #0	; 0x0
  4d7098:	0a000007 	beq	4d70bc <_ZN8Airplane10CreateBodyEv+0x13ac>
  4d709c:	e5943000 	ldr	r3, [r4]
  4d70a0:	e3a01001 	mov	r1, #1	; 0x1
  4d70a4:	e513600c 	ldr	r6, [r3, #-12]
  4d70a8:	e0845006 	add	r5, r4, r6
  4d70ac:	e2850004 	add	r0, r5, #4	; 0x4
  4d70b0:	ebfabef0 	bl	386c78 <__aeabi_uwrite8+0x648>
  4d70b4:	e3500000 	cmp	r0, #0	; 0x0
  4d70b8:	0a00002f 	beq	4d717c <_ZN8Airplane10CreateBodyEv+0x146c>
  4d70bc:	e59d43d4 	ldr	r4, [sp, #980]
  4d70c0:	e3540000 	cmp	r4, #0	; 0x0
  4d70c4:	0a000007 	beq	4d70e8 <_ZN8Airplane10CreateBodyEv+0x13d8>
  4d70c8:	e5943000 	ldr	r3, [r4]
  4d70cc:	e3a01001 	mov	r1, #1	; 0x1
  4d70d0:	e513600c 	ldr	r6, [r3, #-12]
  4d70d4:	e0845006 	add	r5, r4, r6
  4d70d8:	e2850004 	add	r0, r5, #4	; 0x4
  4d70dc:	ebfabee5 	bl	386c78 <__aeabi_uwrite8+0x648>
  4d70e0:	e3500000 	cmp	r0, #0	; 0x0
  4d70e4:	0a000063 	beq	4d7278 <_ZN8Airplane10CreateBodyEv+0x1568>
  4d70e8:	e59d43d0 	ldr	r4, [sp, #976]
  4d70ec:	e3540000 	cmp	r4, #0	; 0x0
  4d70f0:	0a000007 	beq	4d7114 <_ZN8Airplane10CreateBodyEv+0x1404>
  4d70f4:	e5943000 	ldr	r3, [r4]
  4d70f8:	e3a01001 	mov	r1, #1	; 0x1
  4d70fc:	e513600c 	ldr	r6, [r3, #-12]
  4d7100:	e0845006 	add	r5, r4, r6
  4d7104:	e2850004 	add	r0, r5, #4	; 0x4
  4d7108:	ebfabeda 	bl	386c78 <__aeabi_uwrite8+0x648>
  4d710c:	e3500000 	cmp	r0, #0	; 0x0
  4d7110:	0a00004f 	beq	4d7254 <_ZN8Airplane10CreateBodyEv+0x1544>
  4d7114:	e59d43cc 	ldr	r4, [sp, #972]
  4d7118:	e3540000 	cmp	r4, #0	; 0x0
  4d711c:	0a000007 	beq	4d7140 <_ZN8Airplane10CreateBodyEv+0x1430>
  4d7120:	e5943000 	ldr	r3, [r4]
  4d7124:	e3a01001 	mov	r1, #1	; 0x1
  4d7128:	e513600c 	ldr	r6, [r3, #-12]
  4d712c:	e0845006 	add	r5, r4, r6
  4d7130:	e2850004 	add	r0, r5, #4	; 0x4
  4d7134:	ebfabecf 	bl	386c78 <__aeabi_uwrite8+0x648>
  4d7138:	e3500000 	cmp	r0, #0	; 0x0
  4d713c:	0a00003b 	beq	4d7230 <_ZN8Airplane10CreateBodyEv+0x1520>
  4d7140:	e59d43c8 	ldr	r4, [sp, #968]
  4d7144:	e3540000 	cmp	r4, #0	; 0x0
  4d7148:	0a000007 	beq	4d716c <_ZN8Airplane10CreateBodyEv+0x145c>
  4d714c:	e5943000 	ldr	r3, [r4]
  4d7150:	e3a01001 	mov	r1, #1	; 0x1
  4d7154:	e513600c 	ldr	r6, [r3, #-12]
  4d7158:	e0845006 	add	r5, r4, r6
  4d715c:	e2850004 	add	r0, r5, #4	; 0x4
  4d7160:	ebfabec4 	bl	386c78 <__aeabi_uwrite8+0x648>
  4d7164:	e3500000 	cmp	r0, #0	; 0x0
  4d7168:	0a000027 	beq	4d720c <_ZN8Airplane10CreateBodyEv+0x14fc>
  4d716c:	e28dd08c 	add	sp, sp, #140	; 0x8c
  4d7170:	e28ddb01 	add	sp, sp, #1024	; 0x400
  4d7174:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  4d7178:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4d717c:	e1a00005 	mov	r0, r5
  4d7180:	e7943006 	ldr	r3, [r4, r6]
  4d7184:	e1a0e00f 	mov	lr, pc
  4d7188:	e593f008 	ldr	pc, [r3, #8]
  4d718c:	e7943006 	ldr	r3, [r4, r6]
  4d7190:	e1a00005 	mov	r0, r5
  4d7194:	e1a0e00f 	mov	lr, pc
  4d7198:	e593f004 	ldr	pc, [r3, #4]
  4d719c:	eaffffc6 	b	4d70bc <_ZN8Airplane10CreateBodyEv+0x13ac>
  4d71a0:	e1a00005 	mov	r0, r5
  4d71a4:	e7943006 	ldr	r3, [r4, r6]
  4d71a8:	e1a0e00f 	mov	lr, pc
  4d71ac:	e593f008 	ldr	pc, [r3, #8]
  4d71b0:	e7943006 	ldr	r3, [r4, r6]
  4d71b4:	e1a00005 	mov	r0, r5
  4d71b8:	e1a0e00f 	mov	lr, pc
  4d71bc:	e593f004 	ldr	pc, [r3, #4]
  4d71c0:	eaffffb2 	b	4d7090 <_ZN8Airplane10CreateBodyEv+0x1380>
  4d71c4:	e1a00005 	mov	r0, r5
  4d71c8:	e7943006 	ldr	r3, [r4, r6]
  4d71cc:	e1a0e00f 	mov	lr, pc
  4d71d0:	e593f008 	ldr	pc, [r3, #8]
  4d71d4:	e7943006 	ldr	r3, [r4, r6]
  4d71d8:	e1a00005 	mov	r0, r5
  4d71dc:	e1a0e00f 	mov	lr, pc
  4d71e0:	e593f004 	ldr	pc, [r3, #4]
  4d71e4:	eaffff9e 	b	4d7064 <_ZN8Airplane10CreateBodyEv+0x1354>
  4d71e8:	e1a00005 	mov	r0, r5
  4d71ec:	e7943006 	ldr	r3, [r4, r6]
  4d71f0:	e1a0e00f 	mov	lr, pc
  4d71f4:	e593f008 	ldr	pc, [r3, #8]
  4d71f8:	e7943006 	ldr	r3, [r4, r6]
  4d71fc:	e1a00005 	mov	r0, r5
  4d7200:	e1a0e00f 	mov	lr, pc
  4d7204:	e593f004 	ldr	pc, [r3, #4]
  4d7208:	eaffff8a 	b	4d7038 <_ZN8Airplane10CreateBodyEv+0x1328>
  4d720c:	e1a00005 	mov	r0, r5
  4d7210:	e7943006 	ldr	r3, [r4, r6]
  4d7214:	e1a0e00f 	mov	lr, pc
  4d7218:	e593f008 	ldr	pc, [r3, #8]
  4d721c:	e7943006 	ldr	r3, [r4, r6]
  4d7220:	e1a00005 	mov	r0, r5
  4d7224:	e1a0e00f 	mov	lr, pc
  4d7228:	e593f004 	ldr	pc, [r3, #4]
  4d722c:	eaffffce 	b	4d716c <_ZN8Airplane10CreateBodyEv+0x145c>
  4d7230:	e1a00005 	mov	r0, r5
  4d7234:	e7943006 	ldr	r3, [r4, r6]
  4d7238:	e1a0e00f 	mov	lr, pc
  4d723c:	e593f008 	ldr	pc, [r3, #8]
  4d7240:	e7943006 	ldr	r3, [r4, r6]
  4d7244:	e1a00005 	mov	r0, r5
  4d7248:	e1a0e00f 	mov	lr, pc
  4d724c:	e593f004 	ldr	pc, [r3, #4]
  4d7250:	eaffffba 	b	4d7140 <_ZN8Airplane10CreateBodyEv+0x1430>
  4d7254:	e1a00005 	mov	r0, r5
  4d7258:	e7943006 	ldr	r3, [r4, r6]
  4d725c:	e1a0e00f 	mov	lr, pc
  4d7260:	e593f008 	ldr	pc, [r3, #8]
  4d7264:	e7943006 	ldr	r3, [r4, r6]
  4d7268:	e1a00005 	mov	r0, r5
  4d726c:	e1a0e00f 	mov	lr, pc
  4d7270:	e593f004 	ldr	pc, [r3, #4]
  4d7274:	eaffffa6 	b	4d7114 <_ZN8Airplane10CreateBodyEv+0x1404>
  4d7278:	e1a00005 	mov	r0, r5
  4d727c:	e7943006 	ldr	r3, [r4, r6]
  4d7280:	e1a0e00f 	mov	lr, pc
  4d7284:	e593f008 	ldr	pc, [r3, #8]
  4d7288:	e7943006 	ldr	r3, [r4, r6]
  4d728c:	e1a00005 	mov	r0, r5
  4d7290:	e1a0e00f 	mov	lr, pc
  4d7294:	e593f004 	ldr	pc, [r3, #4]
  4d7298:	eaffff92 	b	4d70e8 <_ZN8Airplane10CreateBodyEv+0x13d8>
  4d729c:	e28d1e36 	add	r1, sp, #864	; 0x360
  4d72a0:	e5940184 	ldr	r0, [r4, #388]
  4d72a4:	eb12498e 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4d72a8:	e5940184 	ldr	r0, [r4, #388]
  4d72ac:	e28d1d0d 	add	r1, sp, #832	; 0x340
  4d72b0:	eb12498b 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4d72b4:	eafffedd 	b	4d6e30 <_ZN8Airplane10CreateBodyEv+0x1120>
  4d72b8:	e3530000 	cmp	r3, #0	; 0x0
  4d72bc:	0a00011f 	beq	4d7740 <_ZN8Airplane10CreateBodyEv+0x1a30>
  4d72c0:	e1a00003 	mov	r0, r3
  4d72c4:	e5933000 	ldr	r3, [r3]
  4d72c8:	e1a0e00f 	mov	lr, pc
  4d72cc:	e593f0a4 	ldr	pc, [r3, #164]
  4d72d0:	e59d33b8 	ldr	r3, [sp, #952]
  4d72d4:	e3530000 	cmp	r3, #0	; 0x0
  4d72d8:	ed90ba02 	flds	s22, [r0, #8]
  4d72dc:	ed90aa00 	flds	s20, [r0]
  4d72e0:	edd09a01 	flds	s19, [r0, #4]
  4d72e4:	0a00010b 	beq	4d7718 <_ZN8Airplane10CreateBodyEv+0x1a08>
  4d72e8:	e1a00003 	mov	r0, r3
  4d72ec:	e5933000 	ldr	r3, [r3]
  4d72f0:	e1a0e00f 	mov	lr, pc
  4d72f4:	e593f0a4 	ldr	pc, [r3, #164]
  4d72f8:	edd07a01 	flds	s15, [r0, #4]
  4d72fc:	ee799ae7 	fsubs	s19, s19, s15
  4d7300:	edd06a00 	flds	s13, [r0]
  4d7304:	ed907a02 	flds	s14, [r0, #8]
  4d7308:	ee697aa9 	fmuls	s15, s19, s19
  4d730c:	ee3aaa66 	fsubs	s20, s20, s13
  4d7310:	ee4a7a0a 	fmacs	s15, s20, s20
  4d7314:	ee3bba47 	fsubs	s22, s22, s14
  4d7318:	ed1f7ad7 	flds	s14, [pc, #-860]
  4d731c:	ee4b7a0b 	fmacs	s15, s22, s22
  4d7320:	eef17ae7 	fsqrts	s15, s15
  4d7324:	eec79a87 	fdivs	s19, s15, s14
  4d7328:	eeb17a69 	fnegs	s14, s19
  4d732c:	eafffc70 	b	4d64f4 <_ZN8Airplane10CreateBodyEv+0x7e4>
  4d7330:	e51f0388 	ldr	r0, [pc, #-904]	; 4d6fb0 <_ZN8Airplane10CreateBodyEv+0x12a0>
  4d7334:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7338:	e51f238c 	ldr	r2, [pc, #-908]	; 4d6fb4 <_ZN8Airplane10CreateBodyEv+0x12a4>
  4d733c:	e51f338c 	ldr	r3, [pc, #-908]	; 4d6fb8 <_ZN8Airplane10CreateBodyEv+0x12a8>
  4d7340:	e08f0000 	add	r0, pc, r0
  4d7344:	e08f2002 	add	r2, pc, r2
  4d7348:	e08f3003 	add	r3, pc, r3
  4d734c:	ebfa680b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7350:	e5940024 	ldr	r0, [r4, #36]
  4d7354:	eafffaa1 	b	4d5de0 <_ZN8Airplane10CreateBodyEv+0xd0>
  4d7358:	e51f03a4 	ldr	r0, [pc, #-932]	; 4d6fbc <_ZN8Airplane10CreateBodyEv+0x12ac>
  4d735c:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7360:	e51f23a8 	ldr	r2, [pc, #-936]	; 4d6fc0 <_ZN8Airplane10CreateBodyEv+0x12b0>
  4d7364:	e51f3338 	ldr	r3, [pc, #-824]	; 4d7034 <_ZN8Airplane10CreateBodyEv+0x1324>
  4d7368:	e08f0000 	add	r0, pc, r0
  4d736c:	e08f2002 	add	r2, pc, r2
  4d7370:	e08f3003 	add	r3, pc, r3
  4d7374:	ebfa6801 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7378:	e5940024 	ldr	r0, [r4, #36]
  4d737c:	eafffa7d 	b	4d5d78 <_ZN8Airplane10CreateBodyEv+0x68>
  4d7380:	e51f0358 	ldr	r0, [pc, #-856]	; 4d7030 <_ZN8Airplane10CreateBodyEv+0x1320>
  4d7384:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7388:	e51f2364 	ldr	r2, [pc, #-868]	; 4d702c <_ZN8Airplane10CreateBodyEv+0x131c>
  4d738c:	e51f336c 	ldr	r3, [pc, #-876]	; 4d7028 <_ZN8Airplane10CreateBodyEv+0x1318>
  4d7390:	e08f0000 	add	r0, pc, r0
  4d7394:	e08f2002 	add	r2, pc, r2
  4d7398:	e08f3003 	add	r3, pc, r3
  4d739c:	ebfa67f7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d73a0:	e5940024 	ldr	r0, [r4, #36]
  4d73a4:	eafffa80 	b	4d5dac <_ZN8Airplane10CreateBodyEv+0x9c>
  4d73a8:	e51f038c 	ldr	r0, [pc, #-908]	; 4d7024 <_ZN8Airplane10CreateBodyEv+0x1314>
  4d73ac:	e3a010a6 	mov	r1, #166	; 0xa6
  4d73b0:	e51f2398 	ldr	r2, [pc, #-920]	; 4d7020 <_ZN8Airplane10CreateBodyEv+0x1310>
  4d73b4:	e51f33a0 	ldr	r3, [pc, #-928]	; 4d701c <_ZN8Airplane10CreateBodyEv+0x130c>
  4d73b8:	e08f0000 	add	r0, pc, r0
  4d73bc:	e08f2002 	add	r2, pc, r2
  4d73c0:	e08f3003 	add	r3, pc, r3
  4d73c4:	ebfa67ed 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d73c8:	e59d13c0 	ldr	r1, [sp, #960]
  4d73cc:	eafffd5e 	b	4d694c <_ZN8Airplane10CreateBodyEv+0xc3c>
  4d73d0:	e51f03c0 	ldr	r0, [pc, #-960]	; 4d7018 <_ZN8Airplane10CreateBodyEv+0x1308>
  4d73d4:	e3a010a6 	mov	r1, #166	; 0xa6
  4d73d8:	e51f23cc 	ldr	r2, [pc, #-972]	; 4d7014 <_ZN8Airplane10CreateBodyEv+0x1304>
  4d73dc:	e51f33d4 	ldr	r3, [pc, #-980]	; 4d7010 <_ZN8Airplane10CreateBodyEv+0x1300>
  4d73e0:	e08f0000 	add	r0, pc, r0
  4d73e4:	e08f2002 	add	r2, pc, r2
  4d73e8:	e08f3003 	add	r3, pc, r3
  4d73ec:	ebfa67e3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d73f0:	e59d13c4 	ldr	r1, [sp, #964]
  4d73f4:	eafffd6b 	b	4d69a8 <_ZN8Airplane10CreateBodyEv+0xc98>
  4d73f8:	e51f03f4 	ldr	r0, [pc, #-1012]	; 4d700c <_ZN8Airplane10CreateBodyEv+0x12fc>
  4d73fc:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7400:	e51f2400 	ldr	r2, [pc, #-1024]	; 4d7008 <_ZN8Airplane10CreateBodyEv+0x12f8>
  4d7404:	e51f3408 	ldr	r3, [pc, #-1032]	; 4d7004 <_ZN8Airplane10CreateBodyEv+0x12f4>
  4d7408:	e08f0000 	add	r0, pc, r0
  4d740c:	e08f2002 	add	r2, pc, r2
  4d7410:	e08f3003 	add	r3, pc, r3
  4d7414:	ebfa67d9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7418:	e59d13d0 	ldr	r1, [sp, #976]
  4d741c:	eafffcc3 	b	4d6730 <_ZN8Airplane10CreateBodyEv+0xa20>
  4d7420:	e51f0428 	ldr	r0, [pc, #-1064]	; 4d7000 <_ZN8Airplane10CreateBodyEv+0x12f0>
  4d7424:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7428:	e51f2434 	ldr	r2, [pc, #-1076]	; 4d6ffc <_ZN8Airplane10CreateBodyEv+0x12ec>
  4d742c:	e51f343c 	ldr	r3, [pc, #-1084]	; 4d6ff8 <_ZN8Airplane10CreateBodyEv+0x12e8>
  4d7430:	e08f0000 	add	r0, pc, r0
  4d7434:	e08f2002 	add	r2, pc, r2
  4d7438:	e08f3003 	add	r3, pc, r3
  4d743c:	ebfa67cf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7440:	e59d13d4 	ldr	r1, [sp, #980]
  4d7444:	eafffcd1 	b	4d6790 <_ZN8Airplane10CreateBodyEv+0xa80>
  4d7448:	e51f045c 	ldr	r0, [pc, #-1116]	; 4d6ff4 <_ZN8Airplane10CreateBodyEv+0x12e4>
  4d744c:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7450:	e51f2468 	ldr	r2, [pc, #-1128]	; 4d6ff0 <_ZN8Airplane10CreateBodyEv+0x12e0>
  4d7454:	e51f3470 	ldr	r3, [pc, #-1136]	; 4d6fec <_ZN8Airplane10CreateBodyEv+0x12dc>
  4d7458:	e08f0000 	add	r0, pc, r0
  4d745c:	e08f2002 	add	r2, pc, r2
  4d7460:	e08f3003 	add	r3, pc, r3
  4d7464:	ebfa67c5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7468:	e59d13b8 	ldr	r1, [sp, #952]
  4d746c:	eafffd06 	b	4d688c <_ZN8Airplane10CreateBodyEv+0xb7c>
  4d7470:	e51f0490 	ldr	r0, [pc, #-1168]	; 4d6fe8 <_ZN8Airplane10CreateBodyEv+0x12d8>
  4d7474:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7478:	e51f249c 	ldr	r2, [pc, #-1180]	; 4d6fe4 <_ZN8Airplane10CreateBodyEv+0x12d4>
  4d747c:	e51f34a4 	ldr	r3, [pc, #-1188]	; 4d6fe0 <_ZN8Airplane10CreateBodyEv+0x12d0>
  4d7480:	e08f0000 	add	r0, pc, r0
  4d7484:	e08f2002 	add	r2, pc, r2
  4d7488:	e08f3003 	add	r3, pc, r3
  4d748c:	ebfa67bb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7490:	e59d13bc 	ldr	r1, [sp, #956]
  4d7494:	eafffd15 	b	4d68f0 <_ZN8Airplane10CreateBodyEv+0xbe0>
  4d7498:	e51f04c4 	ldr	r0, [pc, #-1220]	; 4d6fdc <_ZN8Airplane10CreateBodyEv+0x12cc>
  4d749c:	e3a010a6 	mov	r1, #166	; 0xa6
  4d74a0:	e51f24d0 	ldr	r2, [pc, #-1232]	; 4d6fd8 <_ZN8Airplane10CreateBodyEv+0x12c8>
  4d74a4:	e51f34d8 	ldr	r3, [pc, #-1240]	; 4d6fd4 <_ZN8Airplane10CreateBodyEv+0x12c4>
  4d74a8:	e08f0000 	add	r0, pc, r0
  4d74ac:	e08f2002 	add	r2, pc, r2
  4d74b0:	e08f3003 	add	r3, pc, r3
  4d74b4:	ebfa67b1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d74b8:	e59d13c8 	ldr	r1, [sp, #968]
  4d74bc:	eafffc69 	b	4d6668 <_ZN8Airplane10CreateBodyEv+0x958>
  4d74c0:	e51f04f8 	ldr	r0, [pc, #-1272]	; 4d6fd0 <_ZN8Airplane10CreateBodyEv+0x12c0>
  4d74c4:	e3a010a6 	mov	r1, #166	; 0xa6
  4d74c8:	e51f2504 	ldr	r2, [pc, #-1284]	; 4d6fcc <_ZN8Airplane10CreateBodyEv+0x12bc>
  4d74cc:	e51f350c 	ldr	r3, [pc, #-1292]	; 4d6fc8 <_ZN8Airplane10CreateBodyEv+0x12b8>
  4d74d0:	e08f0000 	add	r0, pc, r0
  4d74d4:	e08f2002 	add	r2, pc, r2
  4d74d8:	e08f3003 	add	r3, pc, r3
  4d74dc:	ebfa67a7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d74e0:	e59d13cc 	ldr	r1, [sp, #972]
  4d74e4:	eafffc79 	b	4d66d0 <_ZN8Airplane10CreateBodyEv+0x9c0>
  4d74e8:	e59430dc 	ldr	r3, [r4, #220]
  4d74ec:	e28d9e43 	add	r9, sp, #1072	; 0x430
  4d74f0:	e28dbd11 	add	fp, sp, #1088	; 0x440
  4d74f4:	e289900c 	add	r9, r9, #12	; 0xc
  4d74f8:	e1a00003 	mov	r0, r3
  4d74fc:	e28dad11 	add	sl, sp, #1088	; 0x440
  4d7500:	e5933000 	ldr	r3, [r3]
  4d7504:	e28bb004 	add	fp, fp, #4	; 0x4
  4d7508:	e1a0e00f 	mov	lr, pc
  4d750c:	e593f044 	ldr	pc, [r3, #68]
  4d7510:	e1a01004 	mov	r1, r4
  4d7514:	e5943000 	ldr	r3, [r4]
  4d7518:	e1a02000 	mov	r2, r0
  4d751c:	e28d0e43 	add	r0, sp, #1072	; 0x430
  4d7520:	e280000c 	add	r0, r0, #12	; 0xc
  4d7524:	ed928a03 	flds	s16, [r2, #12]
  4d7528:	edd28a04 	flds	s17, [r2, #16]
  4d752c:	ed929a05 	flds	s18, [r2, #20]
  4d7530:	ed92aa00 	flds	s20, [r2]
  4d7534:	edd2aa01 	flds	s21, [r2, #4]
  4d7538:	ed92ba02 	flds	s22, [r2, #8]
  4d753c:	e1a0e00f 	mov	lr, pc
  4d7540:	e593f06c 	ldr	pc, [r3, #108]
  4d7544:	e28d0e43 	add	r0, sp, #1072	; 0x430
  4d7548:	e1a01004 	mov	r1, r4
  4d754c:	e5943000 	ldr	r3, [r4]
  4d7550:	edd99a00 	flds	s19, [r9]
  4d7554:	ee789a69 	fsubs	s19, s16, s19
  4d7558:	ed9a8a00 	flds	s16, [sl]
  4d755c:	ee388ac8 	fsubs	s16, s17, s16
  4d7560:	eddb8a00 	flds	s17, [fp]
  4d7564:	e1a0e00f 	mov	lr, pc
  4d7568:	e593f06c 	ldr	pc, [r3, #108]
  4d756c:	e28dee43 	add	lr, sp, #1072	; 0x430
  4d7570:	e28d0e43 	add	r0, sp, #1072	; 0x430
  4d7574:	e28dce43 	add	ip, sp, #1072	; 0x430
  4d7578:	e28ee004 	add	lr, lr, #4	; 0x4
  4d757c:	eddc7a00 	flds	s15, [ip]
  4d7580:	e2800008 	add	r0, r0, #8	; 0x8
  4d7584:	ee3aaa67 	fsubs	s20, s20, s15
  4d7588:	edde7a00 	flds	s15, [lr]
  4d758c:	ee798a68 	fsubs	s17, s18, s17
  4d7590:	ee7aaae7 	fsubs	s21, s21, s15
  4d7594:	edd07a00 	flds	s15, [r0]
  4d7598:	ee3bba67 	fsubs	s22, s22, s15
  4d759c:	eafffa1e 	b	4d5e1c <_ZN8Airplane10CreateBodyEv+0x10c>
  4d75a0:	e58d2014 	str	r2, [sp, #20]
  4d75a4:	ed9f7a6f 	flds	s14, [pc, #444]
  4d75a8:	eddf9a6f 	flds	s19, [pc, #444]
  4d75ac:	eafffbd0 	b	4d64f4 <_ZN8Airplane10CreateBodyEv+0x7e4>
  4d75b0:	e59f01b8 	ldr	r0, [pc, #440]	; 4d7770 <_ZN8Airplane10CreateBodyEv+0x1a60>
  4d75b4:	e3a010a6 	mov	r1, #166	; 0xa6
  4d75b8:	e59f21b4 	ldr	r2, [pc, #436]	; 4d7774 <_ZN8Airplane10CreateBodyEv+0x1a64>
  4d75bc:	e59f31b4 	ldr	r3, [pc, #436]	; 4d7778 <_ZN8Airplane10CreateBodyEv+0x1a68>
  4d75c0:	e08f0000 	add	r0, pc, r0
  4d75c4:	e08f2002 	add	r2, pc, r2
  4d75c8:	e08f3003 	add	r3, pc, r3
  4d75cc:	ebfa676b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d75d0:	e5941024 	ldr	r1, [r4, #36]
  4d75d4:	eafffa64 	b	4d5f6c <_ZN8Airplane10CreateBodyEv+0x25c>
  4d75d8:	e59f019c 	ldr	r0, [pc, #412]	; 4d777c <_ZN8Airplane10CreateBodyEv+0x1a6c>
  4d75dc:	e3a010a6 	mov	r1, #166	; 0xa6
  4d75e0:	e59f2198 	ldr	r2, [pc, #408]	; 4d7780 <_ZN8Airplane10CreateBodyEv+0x1a70>
  4d75e4:	e59f3198 	ldr	r3, [pc, #408]	; 4d7784 <_ZN8Airplane10CreateBodyEv+0x1a74>
  4d75e8:	e08f0000 	add	r0, pc, r0
  4d75ec:	e08f2002 	add	r2, pc, r2
  4d75f0:	e08f3003 	add	r3, pc, r3
  4d75f4:	ebfa6761 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d75f8:	e5941024 	ldr	r1, [r4, #36]
  4d75fc:	eafffb3d 	b	4d62f8 <_ZN8Airplane10CreateBodyEv+0x5e8>
  4d7600:	e59f0180 	ldr	r0, [pc, #384]	; 4d7788 <_ZN8Airplane10CreateBodyEv+0x1a78>
  4d7604:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7608:	e59f217c 	ldr	r2, [pc, #380]	; 4d778c <_ZN8Airplane10CreateBodyEv+0x1a7c>
  4d760c:	e59f317c 	ldr	r3, [pc, #380]	; 4d7790 <_ZN8Airplane10CreateBodyEv+0x1a80>
  4d7610:	e08f0000 	add	r0, pc, r0
  4d7614:	e08f2002 	add	r2, pc, r2
  4d7618:	e08f3003 	add	r3, pc, r3
  4d761c:	ebfa6757 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7620:	e5943024 	ldr	r3, [r4, #36]
  4d7624:	eafffdce 	b	4d6d64 <_ZN8Airplane10CreateBodyEv+0x1054>
  4d7628:	e59f0164 	ldr	r0, [pc, #356]	; 4d7794 <_ZN8Airplane10CreateBodyEv+0x1a84>
  4d762c:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7630:	e59f2160 	ldr	r2, [pc, #352]	; 4d7798 <_ZN8Airplane10CreateBodyEv+0x1a88>
  4d7634:	e59f3160 	ldr	r3, [pc, #352]	; 4d779c <_ZN8Airplane10CreateBodyEv+0x1a8c>
  4d7638:	e08f0000 	add	r0, pc, r0
  4d763c:	e08f2002 	add	r2, pc, r2
  4d7640:	e08f3003 	add	r3, pc, r3
  4d7644:	ebfa674d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7648:	e5941024 	ldr	r1, [r4, #36]
  4d764c:	eafffaa5 	b	4d60e8 <_ZN8Airplane10CreateBodyEv+0x3d8>
  4d7650:	e59f0148 	ldr	r0, [pc, #328]	; 4d77a0 <_ZN8Airplane10CreateBodyEv+0x1a90>
  4d7654:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7658:	e59f2144 	ldr	r2, [pc, #324]	; 4d77a4 <_ZN8Airplane10CreateBodyEv+0x1a94>
  4d765c:	e59f3144 	ldr	r3, [pc, #324]	; 4d77a8 <_ZN8Airplane10CreateBodyEv+0x1a98>
  4d7660:	e08f0000 	add	r0, pc, r0
  4d7664:	e08f2002 	add	r2, pc, r2
  4d7668:	e08f3003 	add	r3, pc, r3
  4d766c:	ebfa6743 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7670:	e5941024 	ldr	r1, [r4, #36]
  4d7674:	eafffac0 	b	4d617c <_ZN8Airplane10CreateBodyEv+0x46c>
  4d7678:	e59f012c 	ldr	r0, [pc, #300]	; 4d77ac <_ZN8Airplane10CreateBodyEv+0x1a9c>
  4d767c:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7680:	e59f2128 	ldr	r2, [pc, #296]	; 4d77b0 <_ZN8Airplane10CreateBodyEv+0x1aa0>
  4d7684:	e59f3128 	ldr	r3, [pc, #296]	; 4d77b4 <_ZN8Airplane10CreateBodyEv+0x1aa4>
  4d7688:	e08f0000 	add	r0, pc, r0
  4d768c:	e08f2002 	add	r2, pc, r2
  4d7690:	e08f3003 	add	r3, pc, r3
  4d7694:	ebfa6739 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7698:	e5941024 	ldr	r1, [r4, #36]
  4d769c:	eafffad6 	b	4d61fc <_ZN8Airplane10CreateBodyEv+0x4ec>
  4d76a0:	e59f0110 	ldr	r0, [pc, #272]	; 4d77b8 <_ZN8Airplane10CreateBodyEv+0x1aa8>
  4d76a4:	e3a010a6 	mov	r1, #166	; 0xa6
  4d76a8:	e59f210c 	ldr	r2, [pc, #268]	; 4d77bc <_ZN8Airplane10CreateBodyEv+0x1aac>
  4d76ac:	e59f310c 	ldr	r3, [pc, #268]	; 4d77c0 <_ZN8Airplane10CreateBodyEv+0x1ab0>
  4d76b0:	e08f0000 	add	r0, pc, r0
  4d76b4:	e08f2002 	add	r2, pc, r2
  4d76b8:	e08f3003 	add	r3, pc, r3
  4d76bc:	ebfa672f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d76c0:	e5941024 	ldr	r1, [r4, #36]
  4d76c4:	eafffaeb 	b	4d6278 <_ZN8Airplane10CreateBodyEv+0x568>
  4d76c8:	e59f00f4 	ldr	r0, [pc, #244]	; 4d77c4 <_ZN8Airplane10CreateBodyEv+0x1ab4>
  4d76cc:	e3a010a6 	mov	r1, #166	; 0xa6
  4d76d0:	e59f20f0 	ldr	r2, [pc, #240]	; 4d77c8 <_ZN8Airplane10CreateBodyEv+0x1ab8>
  4d76d4:	e59f30f0 	ldr	r3, [pc, #240]	; 4d77cc <_ZN8Airplane10CreateBodyEv+0x1abc>
  4d76d8:	e08f0000 	add	r0, pc, r0
  4d76dc:	e08f2002 	add	r2, pc, r2
  4d76e0:	e08f3003 	add	r3, pc, r3
  4d76e4:	ebfa6725 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d76e8:	e5941024 	ldr	r1, [r4, #36]
  4d76ec:	eafffa3e 	b	4d5fec <_ZN8Airplane10CreateBodyEv+0x2dc>
  4d76f0:	e59f00d8 	ldr	r0, [pc, #216]	; 4d77d0 <_ZN8Airplane10CreateBodyEv+0x1ac0>
  4d76f4:	e3a010a6 	mov	r1, #166	; 0xa6
  4d76f8:	e59f20d4 	ldr	r2, [pc, #212]	; 4d77d4 <_ZN8Airplane10CreateBodyEv+0x1ac4>
  4d76fc:	e59f30d4 	ldr	r3, [pc, #212]	; 4d77d8 <_ZN8Airplane10CreateBodyEv+0x1ac8>
  4d7700:	e08f0000 	add	r0, pc, r0
  4d7704:	e08f2002 	add	r2, pc, r2
  4d7708:	e08f3003 	add	r3, pc, r3
  4d770c:	ebfa671b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7710:	e5941024 	ldr	r1, [r4, #36]
  4d7714:	eafffa53 	b	4d6068 <_ZN8Airplane10CreateBodyEv+0x358>
  4d7718:	e59f00bc 	ldr	r0, [pc, #188]	; 4d77dc <_ZN8Airplane10CreateBodyEv+0x1acc>
  4d771c:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7720:	e59f20b8 	ldr	r2, [pc, #184]	; 4d77e0 <_ZN8Airplane10CreateBodyEv+0x1ad0>
  4d7724:	e59f30b8 	ldr	r3, [pc, #184]	; 4d77e4 <_ZN8Airplane10CreateBodyEv+0x1ad4>
  4d7728:	e08f0000 	add	r0, pc, r0
  4d772c:	e08f2002 	add	r2, pc, r2
  4d7730:	e08f3003 	add	r3, pc, r3
  4d7734:	ebfa6711 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7738:	e59d33b8 	ldr	r3, [sp, #952]
  4d773c:	eafffee9 	b	4d72e8 <_ZN8Airplane10CreateBodyEv+0x15d8>
  4d7740:	e59f00a0 	ldr	r0, [pc, #160]	; 4d77e8 <_ZN8Airplane10CreateBodyEv+0x1ad8>
  4d7744:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7748:	e59f209c 	ldr	r2, [pc, #156]	; 4d77ec <_ZN8Airplane10CreateBodyEv+0x1adc>
  4d774c:	e59f309c 	ldr	r3, [pc, #156]	; 4d77f0 <_ZN8Airplane10CreateBodyEv+0x1ae0>
  4d7750:	e08f0000 	add	r0, pc, r0
  4d7754:	e08f2002 	add	r2, pc, r2
  4d7758:	e08f3003 	add	r3, pc, r3
  4d775c:	ebfa6707 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7760:	e59d33c8 	ldr	r3, [sp, #968]
  4d7764:	eafffed5 	b	4d72c0 <_ZN8Airplane10CreateBodyEv+0x15b0>
  4d7768:	bf99999a 	.word	0xbf99999a
  4d776c:	3f99999a 	.word	0x3f99999a
  4d7770:	008527d4 	.word	0x008527d4
  4d7774:	0086d4bc 	.word	0x0086d4bc
  4d7778:	00852808 	.word	0x00852808
  4d777c:	008527ac 	.word	0x008527ac
  4d7780:	0086d494 	.word	0x0086d494
  4d7784:	008527e0 	.word	0x008527e0
  4d7788:	00852784 	.word	0x00852784
  4d778c:	0086d46c 	.word	0x0086d46c
  4d7790:	008527b8 	.word	0x008527b8
  4d7794:	0085275c 	.word	0x0085275c
  4d7798:	0086d444 	.word	0x0086d444
  4d779c:	00852790 	.word	0x00852790
  4d77a0:	00852734 	.word	0x00852734
  4d77a4:	0086d41c 	.word	0x0086d41c
  4d77a8:	00852768 	.word	0x00852768
  4d77ac:	0085270c 	.word	0x0085270c
  4d77b0:	0086d3f4 	.word	0x0086d3f4
  4d77b4:	00852740 	.word	0x00852740
  4d77b8:	008526e4 	.word	0x008526e4
  4d77bc:	0086d3cc 	.word	0x0086d3cc
  4d77c0:	00852718 	.word	0x00852718
  4d77c4:	008526bc 	.word	0x008526bc
  4d77c8:	0086d3a4 	.word	0x0086d3a4
  4d77cc:	008526f0 	.word	0x008526f0
  4d77d0:	00852694 	.word	0x00852694
  4d77d4:	0086d37c 	.word	0x0086d37c
  4d77d8:	008526c8 	.word	0x008526c8
  4d77dc:	0085266c 	.word	0x0085266c
  4d77e0:	0086d354 	.word	0x0086d354
  4d77e4:	008526a0 	.word	0x008526a0
  4d77e8:	00852644 	.word	0x00852644
  4d77ec:	0086d32c 	.word	0x0086d32c
  4d77f0:	00852678 	.word	0x00852678
