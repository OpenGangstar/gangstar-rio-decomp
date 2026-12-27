/* _ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE
 * MyHostInterface::getTexture(char const*, gameswf::TextureInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18690
 * Address: 0x005b8c00  Size: 0x38c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MyHostInterface
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18690
 * Status: analysis listing
 */

005b8c00 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE>:
  5b8c00:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5b8c04:	ed2d8b02 	vstmdb	sp!, {d8}
  5b8c08:	e24dd014 	sub	sp, sp, #20	; 0x14
  5b8c0c:	e1a07002 	mov	r7, r2
  5b8c10:	e3a05000 	mov	r5, #0	; 0x0
  5b8c14:	e1a06003 	mov	r6, r3
  5b8c18:	e58d500c 	str	r5, [sp, #12]
  5b8c1c:	e1a08000 	mov	r8, r0
  5b8c20:	ebf7626c 	bl	3915d8 <_Z17GetTextureManagerv>
  5b8c24:	e28d4008 	add	r4, sp, #8	; 0x8
  5b8c28:	e1a03005 	mov	r3, r5
  5b8c2c:	e1a02007 	mov	r2, r7
  5b8c30:	e28d500c 	add	r5, sp, #12	; 0xc
  5b8c34:	e1a01000 	mov	r1, r0
  5b8c38:	e1a00004 	mov	r0, r4
  5b8c3c:	eb067da0 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  5b8c40:	e1a01004 	mov	r1, r4
  5b8c44:	e1a00005 	mov	r0, r5
  5b8c48:	ebfb4ddb 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  5b8c4c:	e1a00004 	mov	r0, r4
  5b8c50:	ebf8ef55 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5b8c54:	e59f1300 	ldr	r1, [pc, #768]	; 5b8f5c <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x35c>
  5b8c58:	e1a00007 	mov	r0, r7
  5b8c5c:	e08f1001 	add	r1, pc, r1
  5b8c60:	ebf6e1a5 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  5b8c64:	e3500000 	cmp	r0, #0	; 0x0
  5b8c68:	0eb78a00 	fconstseq	s16, #112
  5b8c6c:	159f32ec 	ldrne	r3, [pc, #748]	; 5b8f60 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x360>
  5b8c70:	179f3003 	ldrne	r3, [pc, r3]
  5b8c74:	15933000 	ldrne	r3, [r3]
  5b8c78:	1d938a1c 	fldsne	s16, [r3, #112]
  5b8c7c:	e59d300c 	ldr	r3, [sp, #12]
  5b8c80:	e3530000 	cmp	r3, #0	; 0x0
  5b8c84:	0a00002c 	beq	5b8d3c <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x13c>
  5b8c88:	edd37a06 	flds	s15, [r3, #24]
  5b8c8c:	eef87ae7 	fsitos	s15, s15
  5b8c90:	e3530000 	cmp	r3, #0	; 0x0
  5b8c94:	ee677a88 	fmuls	s15, s15, s16
  5b8c98:	eefd7ae7 	ftosizs	s15, s15
  5b8c9c:	edc67a02 	fsts	s15, [r6, #8]
  5b8ca0:	0a000035 	beq	5b8d7c <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x17c>
  5b8ca4:	edd37a07 	flds	s15, [r3, #28]
  5b8ca8:	eef87ae7 	fsitos	s15, s15
  5b8cac:	e3530000 	cmp	r3, #0	; 0x0
  5b8cb0:	ee677a88 	fmuls	s15, s15, s16
  5b8cb4:	eefd7ae7 	ftosizs	s15, s15
  5b8cb8:	edc67a03 	fsts	s15, [r6, #12]
  5b8cbc:	0a00003e 	beq	5b8dbc <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x1bc>
  5b8cc0:	ebf75f51 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b8cc4:	e5906078 	ldr	r6, [r0, #120]
  5b8cc8:	e1a04000 	mov	r4, r0
  5b8ccc:	e590707c 	ldr	r7, [r0, #124]
  5b8cd0:	e1560007 	cmp	r6, r7
  5b8cd4:	0a000045 	beq	5b8df0 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x1f0>
  5b8cd8:	e3560000 	cmp	r6, #0	; 0x0
  5b8cdc:	0a000007 	beq	5b8d00 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x100>
  5b8ce0:	e59d000c 	ldr	r0, [sp, #12]
  5b8ce4:	e3500000 	cmp	r0, #0	; 0x0
  5b8ce8:	e5860000 	str	r0, [r6]
  5b8cec:	0a000002 	beq	5b8cfc <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0xfc>
  5b8cf0:	e2800004 	add	r0, r0, #4	; 0x4
  5b8cf4:	e3a01001 	mov	r1, #1	; 0x1
  5b8cf8:	ebf737d0 	bl	386c40 <__aeabi_uwrite8+0x610>
  5b8cfc:	e5946078 	ldr	r6, [r4, #120]
  5b8d00:	e2866004 	add	r6, r6, #4	; 0x4
  5b8d04:	e5846078 	str	r6, [r4, #120]
  5b8d08:	e59d000c 	ldr	r0, [sp, #12]
  5b8d0c:	e3500000 	cmp	r0, #0	; 0x0
  5b8d10:	15880000 	strne	r0, [r8]
  5b8d14:	0a000028 	beq	5b8dbc <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x1bc>
  5b8d18:	e2800004 	add	r0, r0, #4	; 0x4
  5b8d1c:	e3a01001 	mov	r1, #1	; 0x1
  5b8d20:	ebf737c6 	bl	386c40 <__aeabi_uwrite8+0x610>
  5b8d24:	e1a00005 	mov	r0, r5
  5b8d28:	ebf8ef1f 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5b8d2c:	e1a00008 	mov	r0, r8
  5b8d30:	e28dd014 	add	sp, sp, #20	; 0x14
  5b8d34:	ecbd8b02 	vldmia	sp!, {d8}
  5b8d38:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5b8d3c:	e59f0220 	ldr	r0, [pc, #544]	; 5b8f64 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x364>
  5b8d40:	e3a010a6 	mov	r1, #166	; 0xa6
  5b8d44:	e59f221c 	ldr	r2, [pc, #540]	; 5b8f68 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x368>
  5b8d48:	e59f321c 	ldr	r3, [pc, #540]	; 5b8f6c <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x36c>
  5b8d4c:	e08f0000 	add	r0, pc, r0
  5b8d50:	e08f2002 	add	r2, pc, r2
  5b8d54:	e08f3003 	add	r3, pc, r3
  5b8d58:	ebf6e188 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5b8d5c:	e59d300c 	ldr	r3, [sp, #12]
  5b8d60:	edd37a06 	flds	s15, [r3, #24]
  5b8d64:	eef87ae7 	fsitos	s15, s15
  5b8d68:	e3530000 	cmp	r3, #0	; 0x0
  5b8d6c:	ee677a88 	fmuls	s15, s15, s16
  5b8d70:	eefd7ae7 	ftosizs	s15, s15
  5b8d74:	edc67a02 	fsts	s15, [r6, #8]
  5b8d78:	1affffc9 	bne	5b8ca4 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0xa4>
  5b8d7c:	e59f01ec 	ldr	r0, [pc, #492]	; 5b8f70 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x370>
  5b8d80:	e3a010a6 	mov	r1, #166	; 0xa6
  5b8d84:	e59f21e8 	ldr	r2, [pc, #488]	; 5b8f74 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x374>
  5b8d88:	e59f31e8 	ldr	r3, [pc, #488]	; 5b8f78 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x378>
  5b8d8c:	e08f0000 	add	r0, pc, r0
  5b8d90:	e08f2002 	add	r2, pc, r2
  5b8d94:	e08f3003 	add	r3, pc, r3
  5b8d98:	ebf6e178 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5b8d9c:	e59d300c 	ldr	r3, [sp, #12]
  5b8da0:	edd37a07 	flds	s15, [r3, #28]
  5b8da4:	eef87ae7 	fsitos	s15, s15
  5b8da8:	e3530000 	cmp	r3, #0	; 0x0
  5b8dac:	ee677a88 	fmuls	s15, s15, s16
  5b8db0:	eefd7ae7 	ftosizs	s15, s15
  5b8db4:	edc67a03 	fsts	s15, [r6, #12]
  5b8db8:	1affffc0 	bne	5b8cc0 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0xc0>
  5b8dbc:	e59f01b8 	ldr	r0, [pc, #440]	; 5b8f7c <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x37c>
  5b8dc0:	e3a010a0 	mov	r1, #160	; 0xa0
  5b8dc4:	e59f21b4 	ldr	r2, [pc, #436]	; 5b8f80 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x380>
  5b8dc8:	e59f31b4 	ldr	r3, [pc, #436]	; 5b8f84 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x384>
  5b8dcc:	e08f0000 	add	r0, pc, r0
  5b8dd0:	e08f2002 	add	r2, pc, r2
  5b8dd4:	e08f3003 	add	r3, pc, r3
  5b8dd8:	ebf6e168 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5b8ddc:	e59d000c 	ldr	r0, [sp, #12]
  5b8de0:	e3500000 	cmp	r0, #0	; 0x0
  5b8de4:	e5880000 	str	r0, [r8]
  5b8de8:	0affffcd 	beq	5b8d24 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x124>
  5b8dec:	eaffffc9 	b	5b8d18 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x118>
  5b8df0:	e280a074 	add	sl, r0, #116	; 0x74
  5b8df4:	e1a0000a 	mov	r0, sl
  5b8df8:	eb0033f1 	bl	5c5dc4 <_ZNKSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEE13GameAllocatorIS5_EE4sizeEv>
  5b8dfc:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  5b8e00:	0a000052 	beq	5b8f50 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x350>
  5b8e04:	e1a0000a 	mov	r0, sl
  5b8e08:	eb0033ed 	bl	5c5dc4 <_ZNKSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEE13GameAllocatorIS5_EE4sizeEv>
  5b8e0c:	e1a09000 	mov	r9, r0
  5b8e10:	e1a0000a 	mov	r0, sl
  5b8e14:	eb0033ea 	bl	5c5dc4 <_ZNKSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEE13GameAllocatorIS5_EE4sizeEv>
  5b8e18:	e3500001 	cmp	r0, #1	; 0x1
  5b8e1c:	20899000 	addcs	r9, r9, r0
  5b8e20:	32899001 	addcc	r9, r9, #1	; 0x1
  5b8e24:	e1a0000a 	mov	r0, sl
  5b8e28:	eb0033e5 	bl	5c5dc4 <_ZNKSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEE13GameAllocatorIS5_EE4sizeEv>
  5b8e2c:	e1590000 	cmp	r9, r0
  5b8e30:	33e02003 	mvncc	r2, #3	; 0x3
  5b8e34:	33e0b103 	mvncc	fp, #-1073741824	; 0xc0000000
  5b8e38:	358d2004 	strcc	r2, [sp, #4]
  5b8e3c:	2a000039 	bcs	5b8f28 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x328>
  5b8e40:	e594a074 	ldr	sl, [r4, #116]
  5b8e44:	e35b0000 	cmp	fp, #0	; 0x0
  5b8e48:	e06aa006 	rsb	sl, sl, r6
  5b8e4c:	e1a0a14a 	asr	sl, sl, #2
  5b8e50:	1a00003a 	bne	5b8f40 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x340>
  5b8e54:	e09b010a 	adds	r0, fp, sl, lsl #2
  5b8e58:	0a000001 	beq	5b8e64 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x264>
  5b8e5c:	e1a01005 	mov	r1, r5
  5b8e60:	ebf8eec6 	bl	3f4980 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEC1ERKS4_>
  5b8e64:	e5949074 	ldr	r9, [r4, #116]
  5b8e68:	e1560009 	cmp	r6, r9
  5b8e6c:	01a0a00b 	moveq	sl, fp
  5b8e70:	0a000009 	beq	5b8e9c <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x29c>
  5b8e74:	e1a0a00b 	mov	sl, fp
  5b8e78:	e35a0000 	cmp	sl, #0	; 0x0
  5b8e7c:	0a000002 	beq	5b8e8c <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x28c>
  5b8e80:	e1a0000a 	mov	r0, sl
  5b8e84:	e1a01009 	mov	r1, r9
  5b8e88:	ebf8eebc 	bl	3f4980 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEC1ERKS4_>
  5b8e8c:	e2899004 	add	r9, r9, #4	; 0x4
  5b8e90:	e28aa004 	add	sl, sl, #4	; 0x4
  5b8e94:	e1570009 	cmp	r7, r9
  5b8e98:	1afffff6 	bne	5b8e78 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x278>
  5b8e9c:	e5947078 	ldr	r7, [r4, #120]
  5b8ea0:	e28aa004 	add	sl, sl, #4	; 0x4
  5b8ea4:	e1570006 	cmp	r7, r6
  5b8ea8:	0a000009 	beq	5b8ed4 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x2d4>
  5b8eac:	e35a0000 	cmp	sl, #0	; 0x0
  5b8eb0:	0a000002 	beq	5b8ec0 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x2c0>
  5b8eb4:	e1a0000a 	mov	r0, sl
  5b8eb8:	e1a01006 	mov	r1, r6
  5b8ebc:	ebf8eeaf 	bl	3f4980 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEC1ERKS4_>
  5b8ec0:	e2866004 	add	r6, r6, #4	; 0x4
  5b8ec4:	e28aa004 	add	sl, sl, #4	; 0x4
  5b8ec8:	e1570006 	cmp	r7, r6
  5b8ecc:	1afffff6 	bne	5b8eac <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x2ac>
  5b8ed0:	e5947078 	ldr	r7, [r4, #120]
  5b8ed4:	e5940074 	ldr	r0, [r4, #116]
  5b8ed8:	e1500007 	cmp	r0, r7
  5b8edc:	e1a06000 	mov	r6, r0
  5b8ee0:	0a000005 	beq	5b8efc <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x2fc>
  5b8ee4:	e1a00006 	mov	r0, r6
  5b8ee8:	e2866004 	add	r6, r6, #4	; 0x4
  5b8eec:	ebf8eeae 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5b8ef0:	e1570006 	cmp	r7, r6
  5b8ef4:	1afffffa 	bne	5b8ee4 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x2e4>
  5b8ef8:	e5940074 	ldr	r0, [r4, #116]
  5b8efc:	e3500000 	cmp	r0, #0	; 0x0
  5b8f00:	0a000001 	beq	5b8f0c <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x30c>
  5b8f04:	e3a01000 	mov	r1, #0	; 0x0
  5b8f08:	ebf74d1c 	bl	38c380 <_Z10CustomFreePvi>
  5b8f0c:	e584a078 	str	sl, [r4, #120]
  5b8f10:	e59d2004 	ldr	r2, [sp, #4]
  5b8f14:	e584b074 	str	fp, [r4, #116]
  5b8f18:	e08b3002 	add	r3, fp, r2
  5b8f1c:	e584307c 	str	r3, [r4, #124]
  5b8f20:	e59d000c 	ldr	r0, [sp, #12]
  5b8f24:	eaffff78 	b	5b8d0c <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x10c>
  5b8f28:	e3e0b103 	mvn	fp, #-1073741824	; 0xc0000000
  5b8f2c:	e159000b 	cmp	r9, fp
  5b8f30:	31a0b009 	movcc	fp, r9
  5b8f34:	e1a0310b 	lsl	r3, fp, #2
  5b8f38:	e58d3004 	str	r3, [sp, #4]
  5b8f3c:	eaffffbf 	b	5b8e40 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x240>
  5b8f40:	e59d0004 	ldr	r0, [sp, #4]
  5b8f44:	ebf74d07 	bl	38c368 <_Z11CustomAllocj>
  5b8f48:	e1a0b000 	mov	fp, r0
  5b8f4c:	eaffffc0 	b	5b8e54 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x254>
  5b8f50:	e59f0030 	ldr	r0, [pc, #48]	; 5b8f88 <_ZN15MyHostInterface10getTextureEPKcRN7gameswf12TextureInfosE+0x388>
  5b8f54:	e08f0000 	add	r0, pc, r0
  5b8f58:	eb1a0174 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5b8f5c:	00798bb8 	.word	0x00798bb8
  5b8f60:	008ce22c 	.word	0x008ce22c
  5b8f64:	00771048 	.word	0x00771048
  5b8f68:	007991f4 	.word	0x007991f4
  5b8f6c:	0077107c 	.word	0x0077107c
  5b8f70:	00771008 	.word	0x00771008
  5b8f74:	007991b4 	.word	0x007991b4
  5b8f78:	0077103c 	.word	0x0077103c
  5b8f7c:	00770fc8 	.word	0x00770fc8
  5b8f80:	0079927c 	.word	0x0079927c
  5b8f84:	00770ffc 	.word	0x00770ffc
  5b8f88:	00770f48 	.word	0x00770f48
